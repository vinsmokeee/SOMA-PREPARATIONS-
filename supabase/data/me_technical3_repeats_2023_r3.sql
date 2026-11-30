-- BCSE 2023 Technical Paper III, third round (sent by the founder, 30 Nov 2026): questions that repeat questions
-- already loaded are recorded as appearances instead of being loaded twice.
insert into public.question_appearances (question_id, year, note)
select q.id, 2023, 'Also asked in BCSE 2023 Technical Paper III: ' || x.note
from (values ('physiotherapy', 'A cystic swelling of the dura and arachnoid, that protrudes through the neural tube defect%', 'Physiotherapy MCQ 30'),
            ('mining', 'A FMFS report is a document containing%', 'Mining MCQ 3'),
            ('mining', 'As per the provisions of the MMMR 2002, under %Environmental restoration bond%', 'Mining MCQ 11'),
            ('mining', 'Minimum metal percentage, at which mining is profitable, is known as%', 'Mining MCQ 21'),
            ('mining', 'Ultimate Pit slope is the angle made by the imaginary line joining the%', 'Mining MCQ 22'),
            ('mining', 'Coal formation takes place in the following order%', 'Mining MCQ 23'),
            ('mining', 'What are Contours in a topographic map?%', 'Mining MCQ 26'),
            ('public-health', 'Identify a pair of cancers with a risk factors linked to infectious agents%', 'Public Health MCQ 13'),
            ('survey-engineering', 'Datum transformation require transformation parameters that define the mathematical relati%', 'Survey MCQ 13'),
            ('survey-engineering', 'In GPS, which Dilution of Precision (DOP) represents the geometric quality of the satellit%', 'Survey MCQ 21'),
            ('survey-engineering', 'What is the process of aligning geographic data to a known coordinate system called?%', 'Survey MCQ 25'),
            ('gis', 'Which of the following characteristic of a satellite imagery is most relevant fo%', 'Survey Engineering MCQ 28 (same question is in the GIS bank)'),
            ('survey-engineering', 'The unique identifier or primary key that is used to link cadastral data to Thram data is%', 'Survey MCQ 29'),
            ('nutrition-dietetics', 'Which of the following macronutrients provides the most energy per gram?%', 'Nutrition MCQ 26'),
            ('instrumentation-control-engineering', 'What is the role of a Distributed Control System (DCS) in industrial automation?%', 'ICE short answer 1'),
            ('instrumentation-control-engineering', 'Discuss the concept of feedback control and feedforward control in industrial processes.%', 'ICE short answer 3'),
            ('instrumentation-control-engineering', '%Control System Optimization for a Chemical Plant%', 'ICE Case II (all parts)'),
            ('medical-laboratory-technology', 'Kinetic method of measurement involves:%', 'MLT MCQ 5')
     ) as x(spec, pat, note)
join public.specialisations sp on sp.code = x.spec
join public.questions q on q.specialisation_id = sp.id and q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = 'me-technical-3')
on conflict do nothing
returning question_id, year;
