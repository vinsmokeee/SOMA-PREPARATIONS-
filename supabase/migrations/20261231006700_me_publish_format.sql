-- ME publish format guard (founder, 13 Dec 2026): as in the real RCSC paper, an ME multiple-choice question has exactly 4 options
-- and every ME question has marks above 0. Checked when a question becomes published (one by one, in bulk or by import).
create or replace function public.check_question_allocation()
returns trigger
language plpgsql
set search_path = ''
as $$
declare _scope text; _spec_group uuid;
begin
  if new.stage <> 'ME' or new.status <> 'published' or new.origin is not distinct from 'current_affairs' then return new; end if;
  if new.paper_id is null then raise exception 'ALLOCATION: an ME question needs its paper' using errcode = 'P0001'; end if;
  select bank_scope into _scope from public.exam_papers where id = new.paper_id;
  if _scope = 'specialisation' and new.specialisation_id is null then
    raise exception 'ALLOCATION: a subject-paper question needs its specialisation' using errcode = 'P0001';
  end if;
  if _scope = 'subject_group' and new.specialisation_id is null and new.subject_group_id is null then
    raise exception 'ALLOCATION: a group-paper question needs its subject group' using errcode = 'P0001';
  end if;
  if new.specialisation_id is not null and new.subject_group_id is not null then
    select subject_group_id into _spec_group from public.specialisations where id = new.specialisation_id;
    if _spec_group is distinct from new.subject_group_id then
      raise exception 'ALLOCATION: the specialisation is not in that subject group' using errcode = 'P0001';
    end if;
  end if;
  if tg_op = 'UPDATE' and old.status is distinct from 'published' then
    if coalesce(new.marks, 0) <= 0 then
      raise exception 'FORMAT: an ME question needs marks above 0' using errcode = 'P0001';
    end if;
    if new.question_type = 'mcq' and (select count(*) from public.question_options o where o.question_id = new.id) <> 4 then
      raise exception 'FORMAT: an ME multiple-choice question has exactly 4 options, as in the real paper' using errcode = 'P0001';
    end if;
  end if;
  return new;
end;
$$;
