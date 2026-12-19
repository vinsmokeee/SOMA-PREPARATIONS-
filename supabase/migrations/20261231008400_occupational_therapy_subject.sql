-- Occupational Therapy (rehabilitation) as a Technical Paper III subject (founder, 19 Dec 2026: sent the BCSE 2018,
-- 2020, 2021 and 2022 papers; 2019 sent on 2 Dec 2026). RCSC lists it as 'Occupational Technology' but the papers are
-- headed 'Subject Specialisation Paper for OCCUPATIONAL THERAPY'. It is NOT OT Technology (Operation Theatre).
insert into public.specialisations (id, category_id, code, name, subject_group_id, verification_status, review_note, is_active, sort_order, list_source, offered_years)
select 'e6a0c4d8-3f5b-4d9c-8a1e-4c7f8b9a0d1e', c.id, 'occupational-therapy', 'Occupational Therapy', g.id, 'unverified',
       'Paper II group "Medical Science" proposed by Merit Guide (RCSC does not publish the grouping): confirm or change it. RCSC lists the subject as "Occupational Technology".',
       true, 51, 'BCSE 2018-2022 Paper III (papers on rcsc.gov.bt)', array[2018, 2019, 2020, 2021, 2022]
from public.exam_categories c, public.subject_groups g where c.code = 'technical' and g.code = 'medical-science' on conflict (code) do nothing;

insert into public.editor_desks (code, name, description, sort_order, kind)
values ('sp-occupational-therapy', 'Occupational Therapy', 'Paper III subject', 251, 'subject') on conflict (code) do nothing;
