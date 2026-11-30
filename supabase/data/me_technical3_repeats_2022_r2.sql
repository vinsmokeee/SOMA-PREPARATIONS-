-- BCSE 2022 Technical Paper III, second round (sent by the founder, 30 Nov 2026): questions that repeat questions
-- already loaded (2023-2025) are recorded as appearances instead of being loaded twice.
insert into public.question_appearances (question_id, year, note)
select q.id, 2022, 'Also asked in BCSE 2022 Technical Paper III: ' || x.note
from (values
            ('mechanical-engineering', 'The time of flight (t) of a projectile on an upward inclined plane is given by:%', 'Mechanical Engineering MCQ 5'),
            ('geology', 'The point on the Earth''s surface directly above the origin of an earthquake%', 'Geology MCQ 2'),
            ('mining', 'The mining terminology, exploitation or winning is%', 'Mining MCQ 3'),
            ('mining', 'Grab sampling consists in%', 'Mining MCQ 24'),
            ('mining', 'CASE I%3. When an accident takes place in a mine area, what is lessee or the mines%', 'Mining Case II Q3'),
            ('medical-laboratory-technology', 'Method of sterilization used for glass wares and test tubes is:%', 'Medical Laboratory Technology MCQ 7'),
            ('medical-laboratory-technology', 'All the following causes systemic errors in the laboratory quality control system EXCEPT:%', 'Medical Laboratory Technology MCQ 22'),
            ('medical-laboratory-technology', 'CASE II%One of the district laboratory in-charges established%In the control chart shown%', 'Medical Laboratory Technology Case II Q2 (= 2023 Case II Q3)'),
            ('medical-laboratory-technology', 'Case II: Internal quality control%3. Use the diagram (normal Gaussian%', 'Medical Laboratory Technology Case II Q3 (= 2025 Case II Q3)'),
            ('medical-laboratory-technology', 'Case II: Internal quality control%4. Four frequency distributions of repeated%', 'Medical Laboratory Technology Case II Q3 (= 2025 Case II Q4)')
     ) as x(spec, pat, note)
join public.specialisations sp on sp.code = x.spec
join public.questions q on q.specialisation_id = sp.id and q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = 'me-technical-3')
on conflict do nothing
returning question_id, year;
