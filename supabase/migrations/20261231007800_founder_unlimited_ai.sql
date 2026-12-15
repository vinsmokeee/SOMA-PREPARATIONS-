-- The super administrator is exempt from the per-student AI limits (15 a day, daily money share, 100 markings) so the founder can test
-- properly (founder, 15 Dec 2026). The pause, the whole-platform daily budget and the 6-at-a-time limit still apply to everyone.
CREATE OR REPLACE FUNCTION public.ai_gate(_user uuid, _kind text)
 RETURNS jsonb
 LANGUAGE plpgsql
 STABLE SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare _l jsonb := public.ai_limits(); _day timestamptz := public.ai_day_start(); _n int;
  _boss boolean := exists (select 1 from public.user_roles where user_id = _user and role = 'super_admin');
begin
  if coalesce((_l ->> 'paused')::boolean, false) then
    return jsonb_build_object('reason', 'paused', 'next_at', null);
  end if;
  if _kind = 'evaluation' and not _boss then
    select count(*) into _n from public.evaluations
    where requested_by = _user and method = 'ai_feedback' and status in ('in_progress', 'completed') and started_at >= _day;
    if _n >= (_l ->> 'per_student_daily')::int then
      return jsonb_build_object('reason', 'daily_limit', 'next_at', _day + interval '1 day');
    end if;
  end if;
  -- One student cannot use more than their share of the day's AI money (counts every kind of AI work).
  if not _boss and public.ai_student_spend_today(_user) >= (_l ->> 'per_student_daily_usd')::numeric then
    return jsonb_build_object('reason', 'student_spend', 'next_at', _day + interval '1 day');
  end if;
  if public.ai_spend_today() >= public.ai_daily_cap_usd() then
    return jsonb_build_object('reason', 'spend_cap', 'next_at', _day + interval '1 day');
  end if;
  if public.ai_running_now() >= (_l ->> 'max_concurrent')::int then
    return jsonb_build_object('reason', 'busy', 'next_at', now() + interval '1 minute');
  end if;
  return null;
end;
$function$
;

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
  _boss boolean;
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
  -- The super administrator (the founder) has no marking limit, for testing (founder, 15 Dec 2026).
  select exists (select 1 from public.user_roles where user_id = _uid and role = 'super_admin') into _boss;
  if _boss then _limit := 100000; end if;
  return jsonb_build_object('limit', _limit, 'used', _used, 'remaining', greatest(_limit - _used, 0), 'plan', case when _paid then 'me' else 'free' end);
end;
$function$
;
