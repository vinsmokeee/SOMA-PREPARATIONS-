-- BCSE 2010 Technical Paper III round 3 (last 5 papers): questions that repeat ones already in the bank, recorded as 2010 appearances (not loaded twice).
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, 2010, 'Also asked in BCSE 2010 Technical Paper III: ' || x.note
from (values
('environmental-science', 'Biotic Environment includes%', 'Environmental Science MCQ 1'),
('environmental-science', 'Sanctuaries are established to _______________.%', 'Environmental Science MCQ 12'),
('environmental-science', 'Red data book contains data of%', 'Environmental Science MCQ 15'),
('nursing', 'Answer the following questions on wounds.%b) List down three purposes of wound care%', 'Nursing Case I Q8'),
('ict', 'Which subset of Structured Query Language is used to create and modify%', 'IT 4 Years MCQ 7'),
('ict', 'Binary search requires that the list to be searched is ______.%', 'IT 4 Years MCQ 9'),
('ict', 'The ______ determines whether a project should go forward.%', 'IT 4 Years MCQ 10'),
('ict', 'Which of the following is a correct association (relationship) of a use case%', 'IT 4 Years MCQ 12'),
('ict', 'Coupling in OOP means ______.%', 'IT 4 Years MCQ 13'),
('ict', 'The actions in a Java class are called ______.%', 'IT 4 Years MCQ 16'),
('ict', 'What is an overloaded constructor?%', 'IT 4 Years MCQ 17'),
('ict', 'A class which can use all the features of an established class is%', 'IT 4 Years MCQ 19'),
('ict', 'A DNS query uses the following protocol and port combination.%', 'IT 4 Years MCQ 20'),
('ict', 'The Boolean expression A >= B is equivalent to which of the following%', 'IT 4 Years MCQ 21'),
('ict', 'The do...while loop is ideal for loop structures that%', 'IT 4 Years MCQ 22'),
('ict', 'When the encryption key cannot be calculated from the decryption key%', 'IT 4 Years MCQ 23'),
('ict', 'What is the primary purpose of an Iterator object?%', 'IT 4 Years MCQ 24'),
('ict', 'Part II, question 1. Answer the following on web services.%', 'IT 4 Years short answer 1'),
('ict', 'Part II, question 2. Write a C program to produce a multiplication table%', 'IT 4 Years short answer 2'),
('ict', 'Case II: Khephen Company invoices%2. Provide an E-R model%', 'IT 4 Years Case II Q1'),
('ict', 'Case II: Khephen Company invoices%5. From your E-R model%', 'IT 4 Years Case II Q2'),
('optometry', 'CASE II%10-year-old male child%working principle of a retinoscope%', 'Optometry Case II Q6')
) as x(spec, pat, note)
join public.specialisations sp on sp.code = x.spec
join public.questions q on q.specialisation_id = sp.id and q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = 'me-technical-3')
on conflict do nothing returning question_id, year;
commit;
