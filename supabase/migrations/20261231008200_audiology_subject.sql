-- Audiology and Speech Language Pathology becomes a Technical Paper III subject (founder, 19 Dec 2026: "We will do one
-- by one"; sent the four papers RCSC has: BCSE 2019, 2020, 2021 and 2022, and set this subject's target at 5 fresh mocks).
-- The Paper II group is Merit Guide's proposal (RCSC does not publish the grouping), like the other medical subjects.
-- Its questions get the editor desk tag 'sp-audiology' automatically (public.question_desks); the desk row is added here.
-- Undo: delete from public.editor_desks where code = 'sp-audiology'; delete from public.specialisations where code = 'audiology';
insert into public.specialisations (id, category_id, code, name, subject_group_id, verification_status, review_note,
                                    is_active, sort_order, list_source, offered_years)
select 'c4e8a2b6-1d3f-4b7a-8e9c-2a5d6f7e8b9c', c.id, 'audiology', 'Audiology and Speech Language Pathology', g.id, 'unverified',
       'Paper II group "Medical Science" proposed by Merit Guide (RCSC does not publish the grouping): confirm or change it.',
       true, 49, 'BCSE 2019-2022 Paper III (papers on rcsc.gov.bt)',
       array[2019, 2020, 2021, 2022]
from public.exam_categories c, public.subject_groups g
where c.code = 'technical' and g.code = 'medical-science'
on conflict (code) do nothing;
insert into public.editor_desks (code, name, description, sort_order, kind)
values ('sp-audiology', 'Audiology and Speech Language Pathology', 'Paper III subject', 249, 'subject')
on conflict (code) do nothing;
