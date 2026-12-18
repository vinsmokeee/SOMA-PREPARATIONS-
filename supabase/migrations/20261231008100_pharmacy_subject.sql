-- Pharmacy becomes a Technical Paper III subject (founder, 18 Dec 2026: "Make a subject in merit guide as well.
-- In ME by Subject make pharmacy subject so me and the editors can edit"). RCSC set a Pharmacy Paper III in
-- 2010-2013, 2015, 2016 and 2018-2023 (not in 2024 or 2025); the founder sent all twelve papers.
-- The Paper II group is Merit Guide's proposal (RCSC does not publish the grouping), like the other medical subjects.
-- Its questions get the editor desk tag 'sp-pharmacy' automatically (public.question_desks); the desk row is added here.
-- Undo: delete from public.editor_desks where code = 'sp-pharmacy'; delete from public.specialisations where code = 'pharmacy';
insert into public.specialisations (id, category_id, code, name, subject_group_id, verification_status, review_note,
                                    is_active, sort_order, list_source, offered_years)
select 'b7d3c1a2-5e4f-4a6b-9c8d-0f1e2d3c4b5a', c.id, 'pharmacy', 'Pharmacy', g.id, 'unverified',
       'Paper II group "Medical Science" proposed by Merit Guide (RCSC does not publish the grouping): confirm or change it.',
       true, 43, 'BCSE 2010-2023 Paper III (not set in 2024 or 2025)',
       array[2010, 2011, 2012, 2013, 2015, 2016, 2018, 2019, 2020, 2021, 2022, 2023]
from public.exam_categories c, public.subject_groups g
where c.code = 'technical' and g.code = 'medical-science'
on conflict (code) do nothing;

insert into public.editor_desks (code, name, description, sort_order, kind)
values ('sp-pharmacy', 'Pharmacy', 'Paper III subject', 248, 'subject')
on conflict (code) do nothing;
