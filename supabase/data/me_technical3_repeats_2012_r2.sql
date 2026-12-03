-- BCSE 2012 Technical Paper III round 2: questions that repeat ones already in the bank, recorded as 2012 appearances (not loaded twice). The IT 3 Years items repeat the 2012 IT 4 Years paper (load that first). Mechanical MCQs 15 and 20 are the same question.
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, 2012, 'Also asked in BCSE 2012 Technical Paper III: ' || x.note
from (values
('geology', 'In the northern hemisphere, morning shadows point to the west direction%', 'Geology MCQ 4'),
('geology', 'The Himalayan Mountain range was formed as a result of the collision%', 'Geology MCQ 21'),
('geology', 'The age of earth is estimated as%', 'Geology MCQ 23'),
('ict', 'The minimum size of a TCP header is:%', 'ICT IT 3 Years MCQ 2'),
('ict', 'Which of the following is TRUE when the SYN flag bit in a TCP header i%', 'ICT IT 3 Years MCQ 3'),
('ict', 'Which of the following TCP segment fields takes care of flow control%', 'ICT IT 3 Years MCQ 4'),
('ict', 'In an IPv4 header, the fields Destination Address and Protocol represe%', 'ICT IT 3 Years MCQ 6'),
('ict', 'The spectrum of a signal is:%', 'ICT IT 3 Years MCQ 7'),
('ict', 'The following are all signal transmission impairments EXCEPT%', 'ICT IT 3 Years MCQ 8'),
('ict', 'Which of the following guided transmission media is not affected by el%', 'ICT IT 3 Years MCQ 9'),
('ict', 'Microwave frequencies are frequencies falling in the range%', 'ICT IT 3 Years MCQ 10'),
('ict', 'IEEE 802.11 is a:%', 'ICT IT 3 Years MCQ 11'),
('ict', 'Which of the following is not a UML behavioural diagram%', 'ICT IT 3 Years MCQ 12'),
('ict', 'A fork in a UML activity diagram depicts%', 'ICT IT 3 Years MCQ 13'),
('ict', 'Encapsulation in OOP means:%', 'ICT IT 3 Years MCQ 14'),
('ict', 'Which of the following is the most advanced data transmission techniqu%', 'ICT IT 3 Years MCQ 30'),
('ict', 'Part II, question 2. Transmission Control Protocol (TCP) is said to be a connect%', 'ICT IT 3 Years short answer 2'),
('food-science', 'The enzyme responsible for enzymatic browning of cut apples and potato%', 'Food Science MCQ 13'),
('food-science', 'CASE I%Knowledge of food components%4. You wish to produce a juice with a final sugar%', 'Food Science MCQ 18'),
('mbbs-medicine', 'A creamy and fishy odour vaginal discharge is seen in:%', 'MBBS MCQ 9'),
('mbbs-medicine', 'Which one of the following is a feature of true labour pain?%', 'MBBS MCQ 11'),
('mechanical-engineering', 'A bolt with nominal diameter 24mm and the 2mm pitch can be specified a%', 'Mechanical Engineering MCQ 1'),
('mechanical-engineering', 'The castings produced by forcing molten metal under pressure into a pe%', 'Mechanical Engineering MCQ 3'),
('mechanical-engineering', 'An electrochemical energy converter that converts the chemical energy%', 'Mechanical Engineering MCQ 5'),
('mechanical-engineering', 'The modulus of elasticity for mild steel is approximately%', 'Mechanical Engineering MCQ 7'),
('mechanical-engineering', 'Centrifugal force acting on the rim causes _________________ on the fl%', 'Mechanical Engineering MCQ 9'),
('mechanical-engineering', 'The maximum normal stress theory is used for%', 'Mechanical Engineering MCQ 15 and MCQ 20'),
('mechanical-engineering', 'A leaf spring in automobiles is used.%', 'Mechanical Engineering MCQ 18'),
('mechanical-engineering', 'In levers, the leverage is the ratio of%', 'Mechanical Engineering MCQ 21'),
('mechanical-engineering', 'Slenderness ratio is the ratio of%', 'Mechanical Engineering MCQ 22'),
('mechanical-engineering', 'Efficiency of self-locking or overhauling screw is%', 'Mechanical Engineering MCQ 24'),
('mechanical-engineering', 'The groove angle of the pulley for V-belt is usually:%', 'Mechanical Engineering MCQ 25'),
('mechanical-engineering', 'If a job of diameter “D” cm is revolving at a speed of “N” r.p.m, cutt%', 'Mechanical Engineering MCQ 28'),
('mechanical-engineering', 'Four stroke engine requires:%', 'Mechanical Engineering MCQ 30'),
('law', 'Private international law, also known as %of laws, aims to resolve disputes%', 'Law MCQ 2'),
('law', 'The Judges of the International Court of Justice (ICJ) who are elected by the United%', 'Law MCQ 11'),
('law', 'The Universal Declaration of Human Rights was adopted in%', 'Law MCQ 16'),
('law', 'What is the first article in the Universal Declaration of Human Rights?%', 'Law MCQ 17'),
('law', 'Under the Convention on the Rights of the Child, a child is%', 'Law MCQ 19'),
('law', 'The Convention on International Trade in Endangered Species deals with wild Fauna%', 'Law MCQ 23'),
('law', 'The latest revision to Indo-Bhutan Friendship Treaty of 1949 was made in%', 'Law MCQ 31'),
('law', 'Who elects non-permanent members of the Security Council and for a term of how many%', 'Law MCQ 45'),
('law', 'Which of the following is true when it concerns to the voting system in the General%', 'Law MCQ 46'),
('law', 'The World Intellectual Property Organization (WIPO) is a specialized agency of the United%', 'Law MCQ 48')
) as x(spec, pat, note)
join public.specialisations sp on sp.code = x.spec
join public.questions q on q.specialisation_id = sp.id and q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = 'me-technical-3')
on conflict do nothing returning question_id, year;
commit;
