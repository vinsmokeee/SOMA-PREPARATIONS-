-- Fishery Science becomes a Technical Paper III subject (founder, 19 Dec 2026: doing the missing subjects one by one;
-- sent the five papers RCSC has: BCSE 2011, 2012, 2019, 2020 and 2023, and set this subject's target at 5 fresh mocks).
-- The Paper II group is Merit Guide's proposal (RCSC does not publish the grouping): Bio Science, like Agriculture,
-- Animal Science, Forestry and Veterinary Science.
-- Its questions get the editor desk tag 'sp-fishery' automatically (public.question_desks); the desk row is added here.
-- Undo: delete from public.editor_desks where code = 'sp-fishery'; delete from public.specialisations where code = 'fishery';
insert into public.specialisations (id, category_id, code, name, subject_group_id, verification_status, review_note,
                                    is_active, sort_order, list_source, offered_years)
select 'd5f9b3c7-2e4a-4c8b-9f0d-3b6e7a8f9c0d', c.id, 'fishery', 'Fishery Science', g.id, 'unverified',
       'Paper II group "Bio Science" proposed by Merit Guide (RCSC does not publish the grouping): confirm or change it.',
       true, 50, 'BCSE 2011, 2012, 2019, 2020, 2023 Paper III (papers on rcsc.gov.bt)',
       array[2011, 2012, 2019, 2020, 2023]
from public.exam_categories c, public.subject_groups g
where c.code = 'technical' and g.code = 'bio-science'
on conflict (code) do nothing;
insert into public.editor_desks (code, name, description, sort_order, kind)
values ('sp-fishery', 'Fishery Science', 'Paper III subject', 250, 'subject')
on conflict (code) do nothing;
