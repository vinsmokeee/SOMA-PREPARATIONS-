-- ME Paper II (Technical, ICT): new questions, batch 2: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'general-subject-knowledge'), 'ict-general-subject-knowledge', 'ICT: general subject knowledge' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What is database normalisation? A table Orders(OrderID, CustomerName, CustomerPhone, ProductID, ProductName, Qty) stores every order line in one table.

a) State the purpose of normalisation. (1 mark)', 'a) Normalisation organises data into related tables to remove redundancy and avoid insertion, update and deletion anomalies, so the data stay consistent and use less space.', null, '[{"point": "Reduces redundancy and update, insert and delete anomalies; keeps data consistent", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'ict-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Reviewer note: written by Claude, flagged for an ICT editor to check; standard textbook content."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, ICT): new questions, batch 2", "source": {"title": "Merit Guide new questions", "year": null, "url": null}}'::jsonb, 'me-technical-2-ictnew2-s1', 1, null, (select id from public.subject_groups where code = 'ict'), null, null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What is database normalisation? A table Orders(OrderID, CustomerName, CustomerPhone, ProductID, ProductName, Qty) stores every order line in one table.

b) Explain 1NF, 2NF and 3NF briefly. (2 marks)', 'b) First normal form (1NF): every column holds a single (atomic) value and there are no repeating groups. Second normal form (2NF): the table is in 1NF and every non-key attribute depends on the whole of the primary key, not on only a part of a composite key. Third normal form (3NF): the table is in 2NF and no non-key attribute depends on another non-key attribute (no transitive dependency).', null, '[{"point": "1NF: atomic values, no repeating groups; 2NF: 1NF plus no partial dependence of non-key attributes on part of a composite key", "marks": 1}, {"point": "3NF: 2NF plus no transitive dependence (non-key attribute depending on another non-key attribute)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'ict-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Reviewer note: written by Claude, flagged for an ICT editor to check; standard textbook content."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, ICT): new questions, batch 2", "source": {"title": "Merit Guide new questions", "year": null, "url": null}}'::jsonb, 'me-technical-2-ictnew2-s1', 2, null, (select id from public.subject_groups where code = 'ict'), null, null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 0.5, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What is database normalisation? A table Orders(OrderID, CustomerName, CustomerPhone, ProductID, ProductName, Qty) stores every order line in one table.

c) Split the table into 3NF tables, showing the primary keys. (2 marks)', 'c) In the given table the customer details depend on the order and the product name depends only on ProductID, which causes repetition. Split into: Customer(CustomerID PK, CustomerName, CustomerPhone); Product(ProductID PK, ProductName); Orders(OrderID PK, CustomerID FK); OrderLine(OrderID FK, ProductID FK, Qty) with the primary key (OrderID, ProductID). Now a customer''s phone or a product''s name is stored once only.', null, '[{"point": "Customer(CustomerID PK, CustomerName, CustomerPhone); Product(ProductID PK, ProductName)", "marks": 1}, {"point": "Orders(OrderID PK, CustomerID FK) and OrderLine(OrderID, ProductID, Qty; PK = OrderID + ProductID, both FKs)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'ict-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Reviewer note: written by Claude, flagged for an ICT editor to check; standard textbook content."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, ICT): new questions, batch 2", "source": {"title": "Merit Guide new questions", "year": null, "url": null}}'::jsonb, 'me-technical-2-ictnew2-s1', 3, null, (select id from public.subject_groups where code = 'ict'), null, null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 0.5, 2 from me_q where key = 'S1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write a C program that reads a positive integer and prints whether it is a prime number. Show the output for the input 29 and for the input 21. (5 marks)', '#include <stdio.h>
int main(void) {
    int n, i, isPrime = 1;
    printf("Enter a positive integer: ");
    scanf("%d", &n);
    if (n < 2)
        isPrime = 0;                 /* 0 and 1 are not prime */
    for (i = 2; i * i <= n; i++) {
        if (n % i == 0) {            /* a divisor was found */
            isPrime = 0;
            break;
        }
    }
    if (isPrime)
        printf("%d is a prime number\n", n);
    else
        printf("%d is not a prime number\n", n);
    return 0;
}
Output for input 29: 29 is a prime number (no divisor from 2 to 5). Output for input 21: 21 is not a prime number (21 % 3 == 0, so the loop stops at i = 3).', null, '[{"point": "Correct declarations, input with scanf and prompt/headers", "marks": 1}, {"point": "Handles numbers less than 2 as not prime", "marks": 1}, {"point": "Loop from 2 while i*i <= n (or up to n/2) testing n % i == 0, with a flag and break", "marks": 2}, {"point": "Correct output messages: 29 is prime; 21 is not prime (3 x 7)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'ict-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Reviewer note: written by Claude, flagged for an ICT editor to check; standard textbook content.", "Program compiled and run with gcc for the inputs 29 and 21."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, ICT): new questions, batch 2", "source": {"title": "Merit Guide new questions", "year": null, "url": null}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'ict'), null, null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Differentiate between symmetric-key and asymmetric-key (public-key) encryption. Give one example algorithm of each and explain how HTTPS uses both. (5 marks)', 'In symmetric-key encryption the same secret key is used to encrypt and decrypt. It is fast and suited to large amounts of data, but the two parties must share the key safely; examples are AES and DES. In asymmetric-key encryption each user has a key pair: the public key, which can be shared openly, and the private key, which is kept secret. Data encrypted with the public key can be decrypted only with the private key (and digital signatures work the other way round). It removes the need to exchange a secret in advance but is much slower; examples are RSA and elliptic-curve cryptography.
HTTPS uses TLS, which combines both. When a browser connects, the server sends a digital certificate holding its public key, which the browser checks against a trusted certificate authority. Asymmetric cryptography is used in the handshake to authenticate the server and agree a shared session key. After that, the data of the session is encrypted with the fast symmetric key (for example AES), giving confidentiality, integrity and server authentication.', null, '[{"point": "Symmetric: one shared secret key for both encryption and decryption; fast; key distribution problem; e.g. AES, DES", "marks": 1.5}, {"point": "Asymmetric: key pair, public key encrypts (or verifies) and private key decrypts (or signs); slower; no need to share a secret; e.g. RSA, ECC", "marks": 1.5}, {"point": "HTTPS/TLS: server sends a certificate with its public key; asymmetric cryptography (certificate check and key exchange) sets up a session key", "marks": 1}, {"point": "The session key then encrypts the data with fast symmetric encryption (e.g. AES); gives confidentiality, integrity and server authentication", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'ict-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Reviewer note: written by Claude, flagged for an ICT editor to check; standard textbook content."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, ICT): new questions, batch 2", "source": {"title": "Merit Guide new questions", "year": null, "url": null}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'ict'), null, null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 1.0, 3 from me_q where key = 'S3';
commit;
