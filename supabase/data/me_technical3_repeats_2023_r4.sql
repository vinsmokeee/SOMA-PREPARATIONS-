-- BCSE 2023 Technical Paper III, fourth round (sent by the founder, 30 Nov 2026): questions that repeat questions
-- already loaded are recorded as appearances instead of being loaded twice.
insert into public.question_appearances (question_id, year, note)
select q.id, 2023, 'Also asked in BCSE 2023 Technical Paper III: ' || x.note
from (values ('urban-planning', 'As per the Bhutan Building Regulation 2018, the maximum allowable floor in rural areas is%', 'Urban Planning MCQ 2'),
            ('urban-planning', 'The agency mandated to formulate policies related to housing and function as a Tenancy Aut%', 'Urban Planning MCQ 3'),
            ('urban-planning', 'The formula for calculating the Indicative Contribution Ratio (ICR) for land pooling is%', 'Urban Planning MCQ 6'),
            ('urban-planning', 'Under the Spatial Planning Framework, the tiers of spatial plans in Bhutan as per hierarch%', 'Urban Planning MCQ 7'),
            ('urban-planning', 'The time horizon for a Structure Plan for implementation and review is%', 'Urban Planning MCQ 8'),
            ('urban-planning', 'Buffers of water courses, natural drainage and other sensitive areas shall be categorized%', 'Urban Planning MCQ 10'),
            ('urban-planning', 'The founder of the Garden City Movement is%', 'Urban Planning MCQ 14'),
            ('urban-planning', 'The formula to calculate FAR is%', 'Urban Planning MCQ 16'),
            ('urban-planning', 'Traditional Neighborhood Development (TND) means being able to walk somewhere within%', 'Urban Planning MCQ 21'),
            ('urban-planning', 'For the National Land Use Plan for Bhutan, for an urban area the%', 'Urban Planning MCQ 26'),
            ('urban-planning', 'The total land area of Bhutan is%', 'Urban Planning MCQ 27'),
            ('urban-planning', 'The percentage of urban population of Bhutan in 2017 was%', 'Urban Planning MCQ 28'),
            ('urban-planning', 'In Bhutan, the maximum limit of land pooling usually adopted is%', 'Urban Planning MCQ 29'),
            ('urban-planning', 'Gentrification is a process of urban development in which%', 'Urban Planning MCQ 30'),
            ('urban-planning', 'What are the different land mobili%ation techniques adopted in Bhutan for urban development?%', 'Urban Planning short answer 4 a)')
     ) as x(spec, pat, note)
join public.specialisations sp on sp.code = x.spec
join public.questions q on q.specialisation_id = sp.id and q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = 'me-technical-3')
on conflict do nothing
returning question_id, year;
