-- Live definitions before production phase 3 (6 Dec 2026). Run to undo.
-- answer_reads
CREATE OR REPLACE FUNCTION public.answer_reads(_answer_id uuid)
 RETURNS integer
 LANGUAGE sql
 STABLE SECURITY DEFINER
 SET search_path TO ''
AS $function$
  select count(*)::int from public.ai_jobs j
  where j.kind = 'answer_transcription' and j.status = 'succeeded' and j.input ->> 'answer_id' = _answer_id::text;
$function$;

-- begin_transcription
CREATE OR REPLACE FUNCTION public.begin_transcription(_answer_id uuid)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare _aa public.attempt_answers%rowtype; _owner uuid; _paths text[]; _reads int; _done int; _free int; _charge uuid;
begin
  select aa.* into _aa from public.attempt_answers aa where aa.id = _answer_id;
  select a.user_id into _owner from public.exam_attempts a where a.id = _aa.attempt_id;
  if _aa.id is null or _owner is distinct from auth.uid() then
    raise exception 'ANSWER_NOT_FOUND' using errcode = 'P0002';
  end if;
  if public.question_not_chosen(_aa.attempt_id, _aa.exam_question_id) then
    raise exception 'QUESTION_NOT_CHOSEN' using errcode = 'P0001';
  end if;
  if exists (select 1 from public.evaluations ev where ev.answer_id = _answer_id and ev.status in ('queued', 'in_progress', 'completed')) then
    raise exception 'ANSWER_LOCKED' using errcode = 'P0001';
  end if;
  if _aa.transcript_status = 'reading' then raise exception 'ALREADY_READING' using errcode = 'P0001'; end if;
  select array_agg(storage_path order by position) into _paths from public.answer_pages where answer_id = _answer_id;
  if _paths is null then raise exception 'NO_PAGES' using errcode = 'P0001'; end if;
  -- Cost guard: at most 30 handwriting reads per student per day.
  select count(*) into _reads from public.ai_jobs where requested_by = auth.uid() and kind = 'answer_transcription'
    and created_at > now() - interval '1 day';
  if _reads >= 30 then raise exception 'RATE_LIMIT' using errcode = 'P0001'; end if;
  -- The first reading and a few re-reads of an answer are free; further re-reads use one AI evaluation.
  _free := coalesce((public.evaluation_config() ->> 'free_rereads')::int, 2);
  _done := public.answer_reads(_answer_id);
  if _done > _free then
    if (public.my_evaluation_allowance() ->> 'remaining')::int <= 0 then
      raise exception 'NO_REREADS_LEFT' using errcode = 'P0001';
    end if;
    insert into public.ai_allowance_uses (user_id, kind, answer_id) values (auth.uid(), 'reread', _answer_id) returning id into _charge;
  end if;
  update public.attempt_answers set transcript_status = 'reading' where id = _answer_id;
  return jsonb_build_object('answer_id', _answer_id, 'paths', to_jsonb(_paths), 'charge_id', _charge);
end;
$function$;

-- confirm_transcript
CREATE OR REPLACE FUNCTION public.confirm_transcript(_answer_id uuid, _text text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare _aa public.attempt_answers%rowtype; _owner uuid; _ratio numeric; _words int;
begin
  select aa.* into _aa from public.attempt_answers aa where aa.id = _answer_id for update;
  select a.user_id into _owner from public.exam_attempts a where a.id = _aa.attempt_id;
  if _aa.id is null or _owner is distinct from auth.uid() then
    raise exception 'ANSWER_NOT_FOUND' using errcode = 'P0002';
  end if;
  if _aa.transcript_status not in ('needs_review', 'confirmed') or _aa.transcript_text is null then
    raise exception 'NOTHING_TO_CONFIRM' using errcode = 'P0001';
  end if;
  if exists (select 1 from public.evaluations ev where ev.answer_id = _answer_id and ev.status in ('queued', 'in_progress', 'completed')) then
    raise exception 'ANSWER_LOCKED' using errcode = 'P0001';
  end if;
  if _text is null or btrim(_text) = '' or char_length(_text) > 60000 then
    raise exception 'INVALID_TEXT' using errcode = 'P0001';
  end if;
  _ratio := round(greatest(0, 1 - extensions.similarity(_aa.transcript_text, _text))::numeric, 3);
  _words := coalesce(array_length(regexp_split_to_array(btrim(_text), '\s+'), 1), 0);
  update public.attempt_answers
  set text_answer = _text, word_count = _words, transcript_status = 'confirmed',
      transcript_confirmed_at = now(), transcript_edit_ratio = _ratio
  where id = _answer_id;
  return jsonb_build_object('edit_ratio', _ratio, 'words', _words);
end;
$function$;

-- evaluation_usage
CREATE OR REPLACE FUNCTION public.evaluation_usage(_days integer DEFAULT 30)
 RETURNS jsonb
 LANGUAGE plpgsql
 STABLE SECURITY DEFINER
 SET search_path TO ''
AS $function$
begin
  if not (public.has_permission('evaluations.assign') or public.has_permission('reports.view')) then
    raise exception 'Missing permission' using errcode = '42501';
  end if;
  return jsonb_build_object(
    'evaluations', (select jsonb_object_agg(status, n) from (select status, count(*) n from public.evaluations
                    where method = 'ai_feedback' and assigned_at > now() - make_interval(days => _days) group by status) x),
    'open_reports', (select count(*) from public.evaluation_reports where status = 'open'),
    'problems', (select count(*) from public.evaluations where quality_status = 'problem'),
    'jobs', coalesce((select jsonb_agg(jsonb_build_object('kind', kind, 'jobs', n, 'input_tokens', i, 'output_tokens', o))
             from (select kind, count(*) n, coalesce(sum(input_tokens), 0) i, coalesce(sum(output_tokens), 0) o from public.ai_jobs
                   where created_at > now() - make_interval(days => _days) group by kind) x), '[]'::jsonb),
    'per_day', coalesce((select jsonb_agg(jsonb_build_object('day', d, 'n', n) order by d)
             from (select date_trunc('day', assigned_at)::date d, count(*) n from public.evaluations
                   where method = 'ai_feedback' and assigned_at > now() - make_interval(days => _days) group by 1) x), '[]'::jsonb)
  );
end;
$function$;

-- my_evaluation_allowance
CREATE OR REPLACE FUNCTION public.my_evaluation_allowance()
 RETURNS jsonb
 LANGUAGE plpgsql
 STABLE SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare
  _uid uuid := auth.uid();
  _cfg jsonb := public.evaluation_config();
  _since timestamptz;
  _limit int;
  _pkg_limit int;
  _used int;
  _extra int;
  _paid boolean;
begin
  if _uid is null then raise exception 'NOT_SIGNED_IN' using errcode = '42501'; end if;
  select min(e.starts_at), max(p.ai_evaluations) into _since, _pkg_limit
  from public.entitlements e join public.packages p on p.id = e.package_id
  where e.user_id = _uid and e.revoked_at is null and e.status = 'active' and p.includes_me and e.starts_at <= now()
    and (e.ends_at is null or e.ends_at > now());
  _paid := _since is not null;
  _limit := case when _paid then coalesce(_pkg_limit, (_cfg ->> 'me_package_total')::int, 100)
                 else coalesce((_cfg ->> 'free_total')::int, 3) end;
  select count(*) into _used from public.evaluations ev
  where ev.requested_by = _uid and ev.method = 'ai_feedback' and ev.status not in ('failed', 'withdrawn')
    and (not _paid or ev.assigned_at >= _since);
  select count(*) into _extra from public.ai_allowance_uses u
  where u.user_id = _uid and (not _paid or u.created_at >= _since);
  _used := _used + _extra;
  return jsonb_build_object('limit', _limit, 'used', _used, 'remaining', greatest(_limit - _used, 0), 'plan', case when _paid then 'me' else 'free' end);
end;
$function$;

-- request_answer_evaluation
CREATE OR REPLACE FUNCTION public.request_answer_evaluation(_answer_id uuid)
 RETURNS uuid
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare
  _aa public.attempt_answers%rowtype;
  _a public.exam_attempts%rowtype;
  _q public.questions%rowtype;
  _allow jsonb;
  _id uuid;
begin
  select * into _aa from public.attempt_answers where id = _answer_id;
  select * into _a from public.exam_attempts where id = _aa.attempt_id;
  if _aa.id is null or _a.user_id is distinct from auth.uid() then
    raise exception 'ANSWER_NOT_FOUND' using errcode = 'P0002';
  end if;
  if public.question_not_chosen(_aa.attempt_id, _aa.exam_question_id) then
    raise exception 'QUESTION_NOT_CHOSEN' using errcode = 'P0001';
  end if;
  perform public.close_if_expired(_a.id);
  select * into _a from public.exam_attempts where id = _aa.attempt_id;
  if _a.status = 'in_progress' then raise exception 'SUBMIT_FIRST' using errcode = 'P0001'; end if;
  select q.* into _q from public.exam_questions eq join public.questions q on q.id = eq.question_id where eq.id = _aa.exam_question_id;
  if _q.question_type = 'mcq' then raise exception 'INVALID_ANSWER_TYPE' using errcode = 'P0001'; end if;
  if _aa.answer_mode = 'handwritten' and _aa.transcript_status <> 'confirmed' then
    raise exception 'CONFIRM_TRANSCRIPT_FIRST' using errcode = 'P0001';
  end if;
  if coalesce(btrim(_aa.text_answer), '') = '' then raise exception 'EMPTY_ANSWER' using errcode = 'P0001'; end if;
  select id into _id from public.evaluations where answer_id = _answer_id and method = 'ai_feedback'
    and status in ('queued', 'in_progress', 'completed');
  if _id is not null then return _id; end if;   -- idempotent
  _allow := public.my_evaluation_allowance();
  if (_allow ->> 'remaining')::int <= 0 then raise exception 'NO_EVALUATIONS_LEFT' using errcode = 'P0001'; end if;
  insert into public.evaluations (answer_id, method, status, max_score, requested_by)
  values (_answer_id, 'ai_feedback', 'queued', coalesce((select marks from public.exam_questions where id = _aa.exam_question_id), _q.marks), auth.uid())
  returning id into _id;
  return _id;
end;
$function$;

-- request_improved_answer
CREATE OR REPLACE FUNCTION public.request_improved_answer(_evaluation_id uuid)
 RETURNS boolean
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare _ev public.evaluations%rowtype;
begin
  select * into _ev from public.evaluations where id = _evaluation_id for update;
  if _ev.id is null or not public.owns_answer(_ev.answer_id) then
    raise exception 'EVALUATION_NOT_FOUND' using errcode = 'P0002';
  end if;
  if _ev.status <> 'completed' or _ev.method <> 'ai_feedback' then raise exception 'NOT_READY' using errcode = 'P0001'; end if;
  if _ev.details ? 'improved_answer' then return false; end if;
  if _ev.improved_requested_at is not null and _ev.improved_requested_at > now() - interval '5 minutes' then return false; end if;
  if not exists (select 1 from public.ai_allowance_uses where evaluation_id = _evaluation_id and kind = 'improved_answer') then
    if (public.my_evaluation_allowance() ->> 'remaining')::int <= 0 then
      raise exception 'NO_EVALUATIONS_LEFT' using errcode = 'P0001';
    end if;
    insert into public.ai_allowance_uses (user_id, kind, answer_id, evaluation_id)
    values (auth.uid(), 'improved_answer', _ev.answer_id, _evaluation_id);
  end if;
  update public.evaluations set improved_requested_at = now() where id = _evaluation_id;
  return true;
end;
$function$;
