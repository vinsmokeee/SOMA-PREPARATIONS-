create or replace function public.entry_fits(_stage public.exam_stage, _paper uuid, _category uuid, _spec uuid, _group uuid)
returns boolean
language sql
stable
as $$
  select coalesce(
    auth.uid() is null
    or _stage is not distinct from 'PE'::public.exam_stage
    or (
      not (_paper is null and _category is null and _spec is null and _group is null)
      and (_category is null or _category is not distinct from
            (select p.entry_category_id from public.profiles p where p.id = auth.uid()))
      and (_spec is null or _spec is not distinct from
            (select p.specialisation_id from public.profiles p where p.id = auth.uid()))
      and (_group is null or _group is not distinct from
            (select coalesce(p.subject_group_id, sp.subject_group_id) from public.profiles p
               left join public.specialisations sp on sp.id = p.specialisation_id where p.id = auth.uid()))
      and (_paper is null or (
            exists (select 1 from public.exam_paper_categories pc
                    where pc.paper_id = _paper
                      and pc.category_id = (select p.entry_category_id from public.profiles p where p.id = auth.uid()))
            and coalesce((
              select case x.bank_scope
                       when 'specialisation' then
                         (select p.specialisation_id from public.profiles p where p.id = auth.uid()) is not null
                       when 'subject_group' then
                         (select coalesce(p.specialisation_id, p.subject_group_id, sp.subject_group_id) from public.profiles p
                            left join public.specialisations sp on sp.id = p.specialisation_id where p.id = auth.uid()) is not null
                       else true end
              from public.exam_papers x where x.id = _paper), true)))
    ), false);
$$;
