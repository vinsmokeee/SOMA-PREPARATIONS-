-- BCSE 2023 Technical Paper III, second round (sent by the founder, 30 Nov 2026): questions that repeat questions
-- already loaded are recorded as appearances instead of being loaded twice.
insert into public.question_appearances (question_id, year, note)
select q.id, 2023, 'Also asked in BCSE 2023 Technical Paper III: ' || x.note
from (values ('gis', 'The map projection used in DRUKREF03 grid is%', 'GIS MCQ 5'),
            ('gis', 'In photogrammetry, what is an "orthophoto"?%', 'GIS MCQ 9'),
            ('gis', 'Which band combination helps users identify healthy vegetation?%', 'GIS MCQ 12'),
            ('gis', 'Which image classification technique allows the algorithm to define classes during image c%', 'GIS MCQ 21'),
            ('gis', 'The best approach for storing a large quantity of GIS dataset that need to be constantly r%', 'GIS MCQ 26'),
            ('geology', 'In a normal fault, the hanging wall%', 'Geology MCQ 9'),
            ('mechanical-engineering', 'The type of gear is used to transmit power between non-parallel, intersecting shafts is%', 'Mechanical MCQ 12'),
            ('mbbs-medicine', 'The drug of choice for treatment of Scrub typhus is%', 'MBBS MCQ 11')
     ) as x(spec, pat, note)
join public.specialisations sp on sp.code = x.spec
join public.questions q on q.specialisation_id = sp.id and q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = 'me-technical-3')
on conflict do nothing
returning question_id, year;
