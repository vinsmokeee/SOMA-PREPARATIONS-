-- ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'computer-science-engineering', 'Computer Science & Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'computer-science-engineering') is null then raise exception 'unknown specialisation computer-science-engineering'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on sorting.

a) Show the array [5, 1, 4, 2, 8] after each pass of bubble sort (stop when it is sorted) and state the total number of swaps. (2 marks)', 'a) Bubble sort compares adjacent pairs and swaps them if they are out of order. Pass 1: [1, 4, 2, 5, 8]. Pass 2: [1, 2, 4, 5, 8]. The array is sorted after pass 2 (the next pass makes no swap). The total number of swaps = 4, which is the number of inversions in the array.', null, '[{"point": "Pass 1: [1, 4, 2, 5, 8]; pass 2: [1, 2, 4, 5, 8]; pass 3: [1, 2, 4, 5, 8]; sorted after pass 2 (no swaps in later pass); total swaps = 4 (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns1', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS1a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on sorting.

b) State the best-case and worst-case time complexity of merge sort and of quick sort (first element as pivot). (2 marks)', 'b) Merge sort always divides the array into halves and merges them, so its best, average and worst cases are all O(n log n). Quick sort is O(n log n) in the best and average cases, but the worst case is O(n^2), for example when the array is already sorted and the first element is always chosen as the pivot.', null, '[{"point": "Merge sort: O(n log n) in all cases; quick sort: best O(n log n), worst O(n^2) (when the array is already sorted/ pivot is always extreme) (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns1', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS1b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on sorting.

c) What is a stable sorting algorithm? Name one stable and one unstable algorithm. (1 mark)', 'c) A sort is stable if records with equal keys appear in the output in the same order as in the input. Merge sort and insertion sort (and bubble sort) are stable; quick sort, selection sort and heap sort are in general not stable.', null, '[{"point": "Equal keys keep their original relative order; stable: merge sort/ insertion sort/ bubble sort; unstable: quick sort/ selection sort/ heap sort (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns1', 3, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS1c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on binary search trees.

a) Insert the keys 50, 30, 70, 20, 40, 60, 80, 35 in this order into an empty binary search tree. Write the preorder, inorder and postorder traversals. (3 marks)', 'a) The tree has 50 as the root; 30 and 70 are its children; 20 and 40 are children of 30; 60 and 80 are children of 70; and 35 is the left child of 40. Preorder (root, left, right): 50 30 20 40 35 70 60 80. Inorder (left, root, right): 20 30 35 40 50 60 70 80. Postorder (left, right, root): 20 35 40 30 60 80 70 50.', null, '[{"point": "Preorder: 50 30 20 40 35 70 60 80 (1 mark)", "marks": 1}, {"point": "Inorder: 20 30 35 40 50 60 70 80 (1 mark)", "marks": 1}, {"point": "Postorder: 20 35 40 30 60 80 70 50 (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns2', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS2a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on binary search trees.

b) What is the height of the tree (number of edges on the longest path from the root)? (1 mark)', 'b) The longest path is 50 - 30 - 40 - 35, which has 3 edges, so the height is 3.', null, '[{"point": "Height = 3 (path 50-30-40-35) (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns2', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS2b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on binary search trees.

c) Why does the inorder traversal of a binary search tree give the keys in sorted order? (1 mark)', 'c) In a binary search tree every key in the left subtree is smaller than the node and every key in the right subtree is larger. Inorder traversal visits the left subtree first, then the node, then the right subtree, so at each node the smaller keys come out before it and the larger keys after it; the whole sequence is therefore in ascending order.', null, '[{"point": "Left subtree keys < node < right subtree keys; inorder visits left, node, right recursively, so keys come in ascending order (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns2', 3, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS2c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on hashing.

a) A hash table of size 7 uses the hash function h(k) = k mod 7 and linear probing. Insert the keys 23, 14, 9, 30, 16, 7 in this order and show the final table. (3 marks)', 'a) 23 mod 7 = 2; 14 mod 7 = 0; 9 mod 7 = 2; 30 mod 7 = 2; 16 mod 7 = 2; 7 mod 7 = 0. Placing the keys in order: 23 goes to index 2; 14 goes to 0; 9 hashes to 2, which is occupied, so it moves to 3; 30 hashes to 2, then 3, so goes to 4; 16 hashes to 2, then 3, 4, so goes to 5; 7 hashes to 0 (occupied), then 1 which is free. Final table: [0] 14, [1] 7, [2] 23, [3] 9, [4] 30, [5] 16, [6] empty.', null, '[{"point": "Table (index: key): 0: 14, 1: 7, 2: 23, 3: 9, 4: 30, 5: 16, 6: - (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns3', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS3a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on hashing.

b) Calculate the load factor of the table. (1 mark)', 'b) Load factor = 6/7 = 0.86; with a load factor this high, linear probing causes clusters and long searches, so the table should be enlarged.', null, '[{"point": "Load factor = number of keys/ table size = 6/7 = 0.86 (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns3', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS3b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on hashing.

c) Name one other method of collision resolution and say how it works. (1 mark)', 'c) In separate chaining, every slot of the table holds a linked list; all keys that hash to the same index are added to that list, so the number of keys can exceed the table size. Double hashing uses a second hash function to find the step of the probe sequence.', null, '[{"point": "Separate chaining: each slot holds a linked list of keys with the same hash value; or quadratic probing/ double hashing (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns3', 3, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS3c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on database normalisation.
Consider the relation R(A, B, C, D, E) with the functional dependencies A -> B, B -> C, AC -> D and D -> E.

a) Find the closure of A and state the candidate key of R. (2 marks)', 'a) Closure of A: start with {A}; A -> B adds B; B -> C adds C; AC -> D adds D; D -> E adds E. So A+ = {A, B, C, D, E}, which contains every attribute, and A is a candidate key. It is the only one, since no other attribute appears on the right-hand side of a dependency that has not got A in its chain (B+ = {B, C}, D+ = {D, E}).', null, '[{"point": "A+ = {A, B, C, D, E}, so A determines every attribute; A is the only candidate key (B+ = {B, C}, D+ = {D, E} are not keys) (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns4', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS4a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on database normalisation.
Consider the relation R(A, B, C, D, E) with the functional dependencies A -> B, B -> C, AC -> D and D -> E.

b) What is the highest normal form among 1NF, 2NF, 3NF and BCNF that R satisfies? Give the reason. (2 marks)', 'b) The relation is in 2NF because the candidate key has a single attribute, so no non-key attribute can depend on part of the key. It is not in 3NF, because B -> C and D -> E are dependencies of non-prime attributes on a non-key attribute (transitive dependencies on A). So the highest normal form satisfied is 2NF.', null, '[{"point": "2NF: key A is a single attribute so there is no partial dependency; not 3NF because B -> C and D -> E have non-prime attributes depending on non-key attributes (transitive dependencies) (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns4', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS4b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on database normalisation.
Consider the relation R(A, B, C, D, E) with the functional dependencies A -> B, B -> C, AC -> D and D -> E.

c) Decompose R into 3NF relations. (1 mark)', 'c) Decomposition in 3NF: R1(A, B) with A -> B; R2(B, C) with B -> C; R3(A, C, D) with AC -> D; R4(D, E) with D -> E. Each relation is in 3NF, the decomposition is lossless because R1 contains the key A, and all dependencies are preserved.', null, '[{"point": "R1(A, B), R2(B, C), R3(A, C, D) [or R3(A, D)], R4(D, E); each in 3NF (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns4', 3, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS4c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on transactions.

a) State the four ACID properties of a transaction with a one-line meaning of each. (2 marks)', 'a) Atomicity: a transaction is executed completely or not at all. Consistency: it takes the database from one valid state to another valid state, keeping all rules (constraints). Isolation: the effect of concurrent transactions is as if they had run one after the other. Durability: once committed, the changes survive crashes and power failures.', null, '[{"point": "Atomicity: all or nothing; Consistency: moves database from one valid state to another; Isolation: concurrent transactions do not interfere; Durability: committed changes survive failure (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns5', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS5a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on transactions.

b) Consider the schedule S: R1(A) W1(A) R2(A) W2(A) R2(B) W2(B) R1(B) W1(B), where Ri and Wi are reads and writes of transaction Ti. Draw the precedence graph and decide whether S is conflict serialisable. (2 marks)', 'b) The precedence graph has a node for each transaction and an edge Ti -> Tj when an operation of Ti conflicts with, and comes before, an operation of Tj (same item, at least one write). On item A, W1(A) comes before R2(A) and W2(A), giving T1 -> T2. On item B, W2(B) comes before R1(B) and W1(B), giving T2 -> T1. The graph contains the cycle T1 -> T2 -> T1, so the schedule is not conflict serialisable; it is not equal to either serial order T1 then T2 or T2 then T1.', null, '[{"point": "Edges: T1 -> T2 (W1(A) before R2(A)) and T2 -> T1 (W2(B) before R1(B)); the graph has a cycle, so S is NOT conflict serialisable (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns5', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS5b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS5b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on transactions.

c) What is the ''lost update'' problem? (1 mark)', 'c) In a lost update, transaction T1 and T2 both read the same value (for example a balance of 100); T1 adds 10 and writes 110, then T2 adds 20 to the value it read earlier and writes 120; the update of T1 is overwritten and lost. Locking or a suitable isolation level prevents it.', null, '[{"point": "Two transactions read the same item and both write back, so the update by the first is overwritten and lost (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns5', 3, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS5c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS5c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on CPU scheduling.
Four processes arrive and need CPU bursts as follows: P1 (arrival 0 ms, burst 8 ms), P2 (1, 4), P3 (2, 9) and P4 (3, 5).

a) Calculate the waiting time of each process and the average waiting time under first-come first-served (FCFS) scheduling. (2 marks)', 'a) FCFS runs the processes in the order of arrival: P1 from 0 to 8, P2 from 8 to 12, P3 from 12 to 21, P4 from 21 to 26. Waiting time = start time - arrival time: P1 = 0 ms, P2 = 7 ms, P3 = 10 ms, P4 = 18 ms. Average = 35/4 = 8.75 ms.', null, '[{"point": "FCFS order P1, P2, P3, P4; waiting: P1 = 0, P2 = 7, P3 = 10, P4 = 18; average = 35/4 = 8.75 ms (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns6', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS6a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS6a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS6a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS6a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on CPU scheduling.
Four processes arrive and need CPU bursts as follows: P1 (arrival 0 ms, burst 8 ms), P2 (1, 4), P3 (2, 9) and P4 (3, 5).

b) Calculate the average waiting time under non-preemptive shortest-job-first (SJF) and state the order of execution. (2 marks)', 'b) With non-preemptive SJF, P1 runs first (it is the only process at time 0) until 8; then the shortest of the waiting jobs is chosen: P2 (4), P4 (5), then P3 (9). Order: P1, P2, P4, P3. Waiting times: P1 = 0 ms, P2 = 7 ms, P4 = 9 ms, P3 = 15 ms. Average = 31/4 = 7.75 ms.', null, '[{"point": "SJF order P1, P2, P4, P3; waiting: P1 = 0, P2 = 7, P4 = 9, P3 = 15; average = 31/4 = 7.75 ms (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns6', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS6b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS6b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS6b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS6b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on CPU scheduling.
Four processes arrive and need CPU bursts as follows: P1 (arrival 0 ms, burst 8 ms), P2 (1, 4), P3 (2, 9) and P4 (3, 5).

c) Which algorithm gives the smaller average waiting time here and what is the disadvantage of SJF? (1 mark)', 'c) SJF gives the smaller average (7.75 against 8.75 ms). Its disadvantage is that it needs to know (or estimate) the next burst length and long processes may wait for ever (starvation) if short jobs keep arriving.', null, '[{"point": "SJF is smaller; disadvantage: starvation of long jobs and the burst time must be known/ estimated (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns6', 3, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS6c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS6c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on virtual memory.
A process has the page reference string 7 0 1 2 0 3 0 4 2 3 0 3 2 and is given 3 frames, initially empty.

a) Count the page faults under FIFO replacement. (2 marks)', 'a) FIFO replaces the page that has been in memory longest. With 3 frames the faults occur at the references number 1, 2, 3, 4, 6, 7, 8, 9, 10, 11 (the page entering is 7, 0, 1, 2, 3, 0, 4, 2, 3, 0), so the count is 10 page faults out of 13 references.', null, '[{"point": "FIFO page faults = 10 (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns7', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS7a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS7a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS7a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS7a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on virtual memory.
A process has the page reference string 7 0 1 2 0 3 0 4 2 3 0 3 2 and is given 3 frames, initially empty.

b) Count the page faults under LRU replacement. (2 marks)', 'b) LRU replaces the page not used for the longest time, so it keeps the recently used pages 0, 3 and 2 in memory; the count is 9 page faults.', null, '[{"point": "LRU page faults = 9 (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns7', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS7b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS7b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS7b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS7b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on virtual memory.
A process has the page reference string 7 0 1 2 0 3 0 4 2 3 0 3 2 and is given 3 frames, initially empty.

c) What is Belady''s anomaly? (1 mark)', 'c) Belady''s anomaly is the unexpected increase of page faults when the number of frames is increased. It can happen with FIFO (for example for the string 1 2 3 4 1 2 5 1 2 3 4 5, which has 9 faults with 3 frames and 10 with 4 frames), but never with LRU, which is a stack algorithm.', null, '[{"point": "With FIFO, giving a process MORE frames can increase the number of page faults (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns7', 3, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS7c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS7c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on disk scheduling.
A disk has cylinders 0 to 199. The head is at cylinder 53 and the queue of requests is 98, 183, 37, 122, 14, 124, 65, 67.

a) Calculate the total head movement under FCFS. (1 mark)', 'a) FCFS serves the requests in the order given: |98-53| + |183-98| + |37-183| + |122-37| + |14-122| + |124-14| + |65-124| + |67-65| = 640 cylinders.', null, '[{"point": "FCFS = 640 cylinders (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns8', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS8a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS8a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on disk scheduling.
A disk has cylinders 0 to 199. The head is at cylinder 53 and the queue of requests is 98, 183, 37, 122, 14, 124, 65, 67.

b) Calculate the total head movement under SSTF and give the order of service. (2 marks)', 'b) SSTF always serves the request closest to the head: the order is 65, 67, 37, 14, 98, 122, 124, 183, and the total movement is 236 cylinders.', null, '[{"point": "SSTF order 65, 67, 37, 14, 98, 122, 124, 183; total = 236 cylinders (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns8', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS8b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS8b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS8b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS8b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on disk scheduling.
A disk has cylinders 0 to 199. The head is at cylinder 53 and the queue of requests is 98, 183, 37, 122, 14, 124, 65, 67.

c) Calculate the head movement under SCAN if the head first moves toward the higher cylinders up to 199 and then reverses. (2 marks)', 'c) In SCAN (elevator) the head moves up from 53 serving 65, 67, 98, 122, 124 and 183 on the way to 199 (distance 146), then reverses and serves 37 and 14 on the way down to the lowest request 14 (distance 185). Total = 146 + 185 = 331 cylinders.', null, '[{"point": "SCAN: 53 up to 199 = 146, then down to 14 = 185; total = 331 cylinders (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns8', 3, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS8c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS8c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS8c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS8c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on IP addressing.
A network 172.16.0.0/16 is to be divided into subnets that each can hold at least 500 hosts.

a) Find the subnet mask in dotted form and the number of usable hosts per subnet. (2 marks)', 'a) For 500 hosts we need 9 host bits, because 2^9 - 2 = 510 is at least 500 while 2^8 - 2 = 254 is not. The prefix length is 32 - 9 = 23, so the mask is 255.255.254.0 and each subnet has 510 usable addresses. (From a /16 this gives 128 subnets.)', null, '[{"point": "9 host bits needed (2^9 - 2 = 510 >= 500): prefix /23, mask 255.255.254.0, usable hosts = 510 (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns9', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS9a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS9a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS9a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS9a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on IP addressing.
A network 172.16.0.0/16 is to be divided into subnets that each can hold at least 500 hosts.

b) Give the network address, the first and last usable address and the broadcast address of the first two subnets. (2 marks)', 'b) Subnet 1: network 172.16.0.0/23, first usable 172.16.0.1, last usable 172.16.1.254, broadcast 172.16.1.255; Subnet 2: network 172.16.2.0/23, first usable 172.16.2.1, last usable 172.16.3.254, broadcast 172.16.3.255.', null, '[{"point": "subnet 1: network 172.16.0.0, usable 172.16.0.1 to 172.16.1.254, broadcast 172.16.1.255; subnet 2: network 172.16.2.0, usable 172.16.2.1 to 172.16.3.254, broadcast 172.16.3.255 (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns9', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS9b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS9b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS9b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS9b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on IP addressing.
A network 172.16.0.0/16 is to be divided into subnets that each can hold at least 500 hosts.

c) To which subnet does the host 172.16.5.200 belong? (1 mark)', 'c) Each /23 spans two values in the third octet. 172.16.5.200 has third octet 5, which falls in the range 4-5, i.e. the subnet 172.16.4.0/23 (the third subnet of the 128).', null, '[{"point": "172.16.5.200 lies in subnet 172.16.4.0/23 (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns9', 3, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS9c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS9c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on routing.
A network has routers A to F with link costs: A-B 4, A-C 2, B-C 1, B-D 5, C-D 8, C-E 10, D-E 2, D-F 6, E-F 3.

a) Use Dijkstra''s algorithm to find the least-cost path and cost from A to F. (3 marks)', 'a) Starting at A (cost 0), the routers are settled in order of least cost: C (2), B (3, via C), D (8, via B), E (10, via D), F (13, via E). The final costs from A are A = 0, B = 3, C = 2, D = 8, E = 10, F = 13. The least-cost path to F is A - C - B - D - E - F, with a total cost of 13. (The route through C and E directly, A-C-E-F, would cost 2 + 10 + 3 = 15, which is higher.)', null, '[{"point": "Distances from A: A = 0, B = 3, C = 2, D = 8, E = 10, F = 13 (1 mark)", "marks": 1}, {"point": "Shortest path A to F = A - C - B - D - E - F with cost 13 (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns10', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS10a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS10a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS10a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS10a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on routing.
A network has routers A to F with link costs: A-B 4, A-C 2, B-C 1, B-D 5, C-D 8, C-E 10, D-E 2, D-F 6, E-F 3.

b) Differentiate distance-vector from link-state routing in two points. (2 marks)', 'b) In distance-vector routing (for example RIP) each router tells only its neighbours the distances it knows to all destinations, the tables change step by step, convergence is slow and there is a risk of the count-to-infinity problem. In link-state routing (for example OSPF) each router floods information about its own links to all routers, every router builds the same map of the network and computes the shortest paths with Dijkstra''s algorithm, so convergence is faster, but more memory and processing are used.', null, '[{"point": "Distance vector: routers share their whole table with neighbours only, slow convergence, count-to-infinity (e.g. RIP); link state: every router floods its link states to all, builds a full map and runs Dijkstra, faster convergence, more memory (e.g. OSPF) (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns10', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS10b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS10b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS10b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS10b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on object-oriented programming.
Study the Python program below.
class Account:
    def __init__(self, owner, balance=0):
        self.owner = owner
        self._balance = balance
    def deposit(self, amt):
        self._balance += amt
        return self._balance
    def fee(self):
        return 10
    def __str__(self):
        return f"{self.owner}:{self._balance}"
class Savings(Account):
    def fee(self):
        return 0
    def add_interest(self, r):
        self._balance += self._balance * r / 100
accs = [Account("Dorji", 500), Savings("Pema", 1000)]
for a in accs:
    a.deposit(100)
    print(a, a.fee())
accs[1].add_interest(5)
print(accs[1])

a) Write the output of the program. (2 marks)', 'a) The output is (program run with Python 3):
Dorji:600 10
Pema:1100 0
Pema:1155.0
Both accounts get 100 added; the plain Account charges a fee of 10 and the Savings object a fee of 0 because its method overrides the base method. The interest of 5% on 1100 is 55, so the balance becomes 1155.0 (a float because of the division).', null, '[{"point": "Dorji:600 10 / Pema:1100 0 / Pema:1155.0 (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns11', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS11a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS11a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS11a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS11a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on object-oriented programming.
Study the Python program below.
class Account:
    def __init__(self, owner, balance=0):
        self.owner = owner
        self._balance = balance
    def deposit(self, amt):
        self._balance += amt
        return self._balance
    def fee(self):
        return 10
    def __str__(self):
        return f"{self.owner}:{self._balance}"
class Savings(Account):
    def fee(self):
        return 0
    def add_interest(self, r):
        self._balance += self._balance * r / 100
accs = [Account("Dorji", 500), Savings("Pema", 1000)]
for a in accs:
    a.deposit(100)
    print(a, a.fee())
accs[1].add_interest(5)
print(accs[1])

b) Name the OOP concepts shown by (i) the class Savings, (ii) the method fee in Savings and (iii) the leading underscore of _balance. (2 marks)', 'b) (i) Savings extends Account, which is inheritance: it reuses owner, balance, deposit and the string method. (ii) Savings.fee has the same name and parameters as Account.fee but a different body: this is method overriding and gives run-time polymorphism, because a.fee() calls the version that belongs to the real object in the loop. (iii) The underscore in _balance marks the attribute as internal to the class; it is an example of encapsulation (data hiding by convention in Python), and outside code should use deposit() instead.', null, '[{"point": "(i) inheritance; (ii) overriding/ polymorphism (the same call a.fee() gives different behaviour by object type); (iii) encapsulation (convention for a non-public attribute) (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns11', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS11b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS11b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS11b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS11b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on object-oriented programming.
Study the Python program below.
class Account:
    def __init__(self, owner, balance=0):
        self.owner = owner
        self._balance = balance
    def deposit(self, amt):
        self._balance += amt
        return self._balance
    def fee(self):
        return 10
    def __str__(self):
        return f"{self.owner}:{self._balance}"
class Savings(Account):
    def fee(self):
        return 0
    def add_interest(self, r):
        self._balance += self._balance * r / 100
accs = [Account("Dorji", 500), Savings("Pema", 1000)]
for a in accs:
    a.deposit(100)
    print(a, a.fee())
accs[1].add_interest(5)
print(accs[1])

c) Differentiate method overloading from method overriding. (1 mark)', 'c) Overloading means several methods with the same name but different parameter lists in the same class, chosen by the arguments (supported directly in Java and C++, not in Python). Overriding means a subclass redefines a method that it inherits, with the same signature, and the version called depends on the object at run time.', null, '[{"point": "Overloading: same method name with different parameters in the same class (resolved at compile time/ by arguments); overriding: a subclass gives a new body to an inherited method with the same signature (resolved at run time) (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns11', 3, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS11c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS11c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on C pointers.
Study the C program below and answer.
#include <stdio.h>
int main() {
    int a[] = {10, 20, 30, 40, 50};
    int *p = a + 1;
    printf("%d %d %d\n", *p, *(p + 2), p[-1]);
    p++;
    printf("%d ", *p++);
    printf("%d ", *p);
    printf("%d\n", (int)(p - a));
    *p += 5;
    for (int i = 0; i < 5; i++) printf("%d ", a[i]);
    return 0;
}

a) Write the output of the program. (3 marks)', 'a) Output (the program was compiled and run with gcc):
20 40 10
30 40 3
10 20 30 45 50
Explanation: p = a + 1 points to 20, so *p = 20, *(p + 2) = 40 and p[-1] = a[0] = 10. After p++ the pointer is at a[2] = 30; *p++ prints 30 and then moves p to a[3]; *p prints 40; p - a = 3 elements. Then *p += 5 changes a[3] from 40 to 45, so the array prints as 10 20 30 45 50.', null, '[{"point": "Line 1: 20 40 10 (1 mark); line 2: 30 40 3 (1 mark); line 3: 10 20 30 45 50 (1 mark)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns12', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS12a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS12a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS12a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS12a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on C pointers.
Study the C program below and answer.
#include <stdio.h>
int main() {
    int a[] = {10, 20, 30, 40, 50};
    int *p = a + 1;
    printf("%d %d %d\n", *p, *(p + 2), p[-1]);
    p++;
    printf("%d ", *p++);
    printf("%d ", *p);
    printf("%d\n", (int)(p - a));
    *p += 5;
    for (int i = 0; i < 5; i++) printf("%d ", a[i]);
    return 0;
}

b) Explain the meaning of the expression p[-1]. (1 mark)', 'b) In C, p[i] is defined as *(p + i), so p[-1] is *(p - 1), the element just before the one p points to (a[0] when p points to a[1]).', null, '[{"point": "p[-1] is the same as *(p - 1): the element before the one p points to (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns12', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS12b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS12b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on C pointers.
Study the C program below and answer.
#include <stdio.h>
int main() {
    int a[] = {10, 20, 30, 40, 50};
    int *p = a + 1;
    printf("%d %d %d\n", *p, *(p + 2), p[-1]);
    p++;
    printf("%d ", *p++);
    printf("%d ", *p);
    printf("%d\n", (int)(p - a));
    *p += 5;
    for (int i = 0; i < 5; i++) printf("%d ", a[i]);
    return 0;
}

c) What does the pointer difference p - a give? (1 mark)', 'c) Subtracting two pointers into the same array gives the number of array elements between them (a value of type ptrdiff_t), not the number of bytes; here p - a = 3.', null, '[{"point": "The number of elements (not bytes) between the two pointers (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns12', 3, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS12c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS12c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on recursion.

a) Write a recursive function fact(n) in C or Python that returns n! and trace fact(4), showing the sequence of calls and returns. (2 marks)', 'a) Python: def fact(n): return 1 if n <= 1 else n * fact(n - 1). Trace: fact(4) calls 4 * fact(3); fact(3) calls 3 * fact(2); fact(2) calls 2 * fact(1); fact(1) returns 1 (the base case). Then the calls return in reverse order: fact(2) = 2 * 1 = 2; fact(3) = 3 * 2 = 6; fact(4) = 4 * 6 = 24.', null, '[{"point": "Function: fact(n) = 1 if n <= 1 else n * fact(n-1); trace: fact(4) -> 4*fact(3) -> 3*fact(2) -> 2*fact(1) -> returns 1, then 2, 6, 24 (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns13', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS13a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS13a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS13a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS13a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on recursion.

b) For the recursive function fib(n) = n if n < 2, otherwise fib(n-1) + fib(n-2), how many function calls are made in computing fib(6)? What is the value? (2 marks)', 'b) The value is fib(6) = 8. Counting every call (run by a program that counted the calls) there are 25 calls, since the number of calls C(n) = C(n-1) + C(n-2) + 1; the many repeated calls (fib(2) is computed several times) show why this method takes exponential time.', null, '[{"point": "fib(6) = 8; number of calls = 25 (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns13', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS13b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS13b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS13b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS13b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on recursion.

c) State one problem of deep recursion and one way to avoid it. (1 mark)', 'c) Every call uses stack space, so a very deep recursion (for example 100000 levels) can cause a stack overflow. It can be avoided by writing the algorithm as a loop, or by storing results already computed (memoisation) to avoid repeated calls.', null, '[{"point": "Stack overflow/ memory use; use iteration or tail-call/ memoisation (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns13', 3, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS13c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS13c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Boolean algebra.
A function of four variables is F(A, B, C, D) = sum of minterms m(0, 2, 5, 7, 8, 10, 13, 15).

a) Draw (describe) the Karnaugh map and group the ones. (2 marks)', 'a) Place the eight minterms on a four-variable map (rows AB in the order 00, 01, 11, 10; columns CD in the order 00, 01, 11, 10). The ones are at minterms 0, 2, 8 and 10 (the four corners, which are adjacent cyclically) and at minterms 5, 7, 13 and 15 (the central 2 x 2 block). Each set is a group of four ones.', null, '[{"point": "K-map (rows AB = 00, 01, 11, 10; columns CD = 00, 01, 11, 10): ones at the four corners and the middle: groups of 4 -- the four corners (cells 0, 2, 8, 10) and the central 2 x 2 block (cells 5, 7, 13, 15) (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns14', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS14a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS14a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS14a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS14a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Boolean algebra.
A function of four variables is F(A, B, C, D) = sum of minterms m(0, 2, 5, 7, 8, 10, 13, 15).

b) Write the minimal sum-of-products expression. (2 marks)', 'b) The corner group has B = 0 and D = 0 in every cell, so it is B''D''. The central group has B = 1 and D = 1, so it is BD. The minimal expression is F = B''D'' + BD. (A program that tested all 16 combinations confirmed that F = 1 exactly when B = D; the minterms where B = D are 0, 2, 5, 7, 8, 10, 13, 15.)', null, '[{"point": "F = B''D'' + BD (corner quad = B''D''; middle quad = BD) (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns14', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS14b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS14b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS14b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS14b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Boolean algebra.
A function of four variables is F(A, B, C, D) = sum of minterms m(0, 2, 5, 7, 8, 10, 13, 15).

c) What logic gate is equivalent to this function of B and D? (1 mark)', 'c) F = B''D'' + BD is true when B and D are equal, which is the XNOR (equivalence) gate of B and D; A and C do not affect the output.', null, '[{"point": "XNOR of B and D (output 1 when B = D) (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns14', 3, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS14c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS14c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on number systems.

a) Convert the decimal number 156 to binary and to hexadecimal. (2 marks)', 'a) 156 = 128 + 16 + 8 + 4 = 10011100 in binary. Grouping in fours, 1001 1100 = 9C in hexadecimal (9 = 1001, C = 1100).', null, '[{"point": "156 = 10011100 in binary = 9C in hexadecimal (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns15', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS15a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS15a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS15a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS15a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on number systems.

b) Write the 8-bit two''s complement representation of -45. (2 marks)', 'b) +45 in 8 bits is 00101101. To get -45 invert all the bits (11010010) and add 1, giving 11010011. Check: 11010011 is 256 - 45 = 211 as an unsigned number.', null, '[{"point": "+45 = 00101101; invert = 11010010; add 1 = 11010011 (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns15', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS15b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS15b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS15b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS15b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on number systems.

c) What happens when the signed 8-bit numbers 127 and 1 are added? (1 mark)', 'c) 127 is 01111111 and 1 is 00000001; the sum is 10000000, which in two''s complement is -128. Two positive numbers have given a negative result, because the true sum 128 is outside the range -128 to +127 of 8 bits; this is an overflow, detected because the carry into the sign bit differs from the carry out of it.', null, '[{"point": "0111 1111 + 0000 0001 = 1000 0000, which is -128 in two''s complement: overflow (the result is wrong because the range is -128 to 127) (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns15', 3, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS15c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS15c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on cache memory.
A direct-mapped cache of 16 KB uses 32-byte blocks and a 32-bit byte address.

a) How many bits are used for the block offset, the index and the tag? (3 marks)', 'a) The block has 32 = 2^5 bytes, so 5 bits select the byte within the block (offset). The cache holds 16 KB/32 B = 16384/32 = 512 = 2^9 lines, so 9 bits are the index. The remaining bits form the tag: 32 - 9 - 5 = 18 bits.', null, '[{"point": "Offset = log2(32) = 5 bits; lines = 16384/32 = 512, index = 9 bits; tag = 32 - 9 - 5 = 18 bits (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns16', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS16a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS16a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS16a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS16a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on cache memory.
A direct-mapped cache of 16 KB uses 32-byte blocks and a 32-bit byte address.

b) The cache access time is 2 ns, the main memory access time is 100 ns and the hit ratio is 95%. Calculate the effective access time, assuming that on a miss the memory is accessed after the cache. (2 marks)', 'b) On a hit (95%) the time is 2 ns; on a miss (5%) the cache is checked first and then the memory, so the time is 2 + 100 = 102 ns. EAT = 0.95 x 2 + 0.05 x 102 = 1.90 + 5.10 = 7.00 ns, which is far lower than the 100 ns of memory alone.', null, '[{"point": "EAT = 0.95 x 2 + 0.05 x (2 + 100) = 7.00 ns (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns16', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS16b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS16b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS16b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS16b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on compilers.

a) List the phases of a compiler in order. (2 marks)', 'a) The phases are: lexical analysis (the scanner converts the characters into tokens), syntax analysis (the parser builds the parse tree according to the grammar), semantic analysis (type checking and similar rules), intermediate code generation, code optimisation, and code generation, supported by the symbol table and error handling.', null, '[{"point": "Lexical analysis, syntax analysis (parsing), semantic analysis, intermediate code generation, code optimisation, code generation (with symbol table and error handler throughout) (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns17', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS17a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS17a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS17a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS17a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on compilers.

b) Break the statement  total = price * 3 + tax;  into tokens, naming the type of each token, and state the number of tokens. (2 marks)', 'b) The tokens are: total | = | price | * | 3 | + | tax | ;. The identifiers are total, price and tax; the operators are =, * and +; 3 is an integer constant; and ; ends the statement. The number of tokens is 8.', null, '[{"point": "Tokens: total | = | price | * | 3 | + | tax | ;; 8 tokens: identifiers total, price, tax; operators =, *, +; constant 3; separator ; (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns17', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS17b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS17b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS17b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS17b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on compilers.

c) Give one example each of a lexical error and a syntax error. (1 mark)', 'c) A lexical error is a character sequence that matches no token, such as the number 3.4.5 or the symbol @ in a C program; a syntax error is a sequence of valid tokens that does not follow the grammar, for example a missing semicolon or the unbalanced bracket in x = (3 + 4;.', null, '[{"point": "Lexical: an illegal character or malformed number such as 3.4.5 or a stray @; syntax: missing semicolon or unbalanced bracket, e.g. x = (3 + 4; (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns17', 3, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS17c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS17c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on automata.

a) Design a deterministic finite automaton (DFA) over the alphabet {0, 1} that accepts all strings ending in 01. Give the states and the transition table. (3 marks)', 'a) The automaton remembers whether the string seen so far ends in nothing useful (q0), in 0 (q1) or in 01 (q2). Transition table (state: on 0, on 1): q0: q1, q0; q1: q1, q2; q2: q1, q0. The start state is q0 and the only accepting state is q2. Reason: after a 0 we are always in q1 (a possible beginning of 01); a 1 in q1 completes 01 and gives q2; from q2 a 0 starts a new possible 01 (q1) and a 1 breaks the pattern (q0).', null, '[{"point": "States q0 (start, no progress), q1 (last symbol 0), q2 (last two symbols 01, accepting); transitions: q0: 0->q1, 1->q0; q1: 0->q1, 1->q2; q2: 0->q1, 1->q0 (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns18', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS18a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS18a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS18a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS18a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on automata.

b) State whether the DFA accepts each of: 01, 1101, 0110, 1001, 0001, 100. (1 mark)', 'b) 01 is accepted; 1101 is accepted; 0110 is rejected; 1001 is accepted; 0001 is accepted; 100 is rejected (checked by simulating the DFA).', null, '[{"point": "01: accepted; 1101: accepted; 0110: rejected; 1001: accepted; 0001: accepted; 100: rejected (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns18', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS18b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS18b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on automata.

c) Differentiate a DFA from an NFA in one point. (1 mark)', 'c) In a DFA there is exactly one transition from each state on each input symbol; an NFA may have several possible transitions, or none, for a symbol (and may also have epsilon moves). Every NFA can be converted into an equivalent DFA, so both recognise exactly the regular languages.', null, '[{"point": "DFA has exactly one move for each state and symbol; NFA may have several or none (and epsilon moves); both accept the same class of languages (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns18', 3, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS18c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS18c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on web application security.
A login page builds the query  "SELECT * FROM users WHERE name = ''" + name + "'' AND pass = ''" + pass + "''".

a) A user types  '' OR 1=1 --   as the name. Write the query that is produced and explain what happens. (2 marks)', 'a) The text is inserted directly into the query, giving: SELECT * FROM users WHERE name = '''' OR 1=1 -- '' AND pass = ''secret''. The quote typed by the user ends the name string, OR 1=1 is always true, and the two dashes begin a comment, so the rest of the line (the password test) is ignored. The query returns every row of the table, so the attacker is logged in without knowing a password; when this query was run on a small SQLite table it returned both users. This is SQL injection.', null, '[{"point": "Query: SELECT * FROM users WHERE name = '''' OR 1=1 -- '' AND pass = ''secret''; the quote closes the name string, OR 1=1 is always true and -- starts a comment, so the password test is ignored and every row is returned (attacker logs in without a password) (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: OWASP SQL Injection Prevention Cheat Sheet (parameterised queries) https://cheatsheetseries.owasp.org/cheatsheets/SQL_Injection_Prevention_Cheat_Sheet.html (search summary only)", "Source: OWASP Cross-Site Request Forgery Prevention Cheat Sheet https://cheatsheetseries.owasp.org/cheatsheets/Cross-Site_Request_Forgery_Prevention_Cheat_Sheet.html (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns19', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS19a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS19a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS19a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS19a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on web application security.
A login page builds the query  "SELECT * FROM users WHERE name = ''" + name + "'' AND pass = ''" + pass + "''".

b) State how the vulnerability is prevented. (1 mark)', 'b) Use parameterised queries (prepared statements) in which the values are sent separately from the SQL text, so that the input is always treated as data (the same test with a parameterised query returned no rows). Also validate input, hash the passwords and give the database account only the rights it needs.', null, '[{"point": "Parameterised queries (prepared statements) with bound values; input validation, least-privilege database account (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: OWASP SQL Injection Prevention Cheat Sheet (parameterised queries) https://cheatsheetseries.owasp.org/cheatsheets/SQL_Injection_Prevention_Cheat_Sheet.html (search summary only)", "Source: OWASP Cross-Site Request Forgery Prevention Cheat Sheet https://cheatsheetseries.owasp.org/cheatsheets/Cross-Site_Request_Forgery_Prevention_Cheat_Sheet.html (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns19', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS19b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS19b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on web application security.
A login page builds the query  "SELECT * FROM users WHERE name = ''" + name + "'' AND pass = ''" + pass + "''".

c) Differentiate cross-site scripting (XSS) from cross-site request forgery (CSRF). (2 marks)', 'c) In cross-site scripting an attacker places a script in a page (for example in a comment) which then runs in the victim''s browser with the rights of the site, so it can steal the session cookie or change the page; it is prevented by encoding output, validating input and a content security policy. In cross-site request forgery the attacker tricks the browser of a logged-in user into sending a request (for example to transfer money) to the site, which trusts the browser''s cookie; it is prevented by anti-CSRF tokens and SameSite cookies.', null, '[{"point": "XSS: attacker''s script is injected in a page and runs in the victim''s browser (steals cookies, changes page); CSRF: attacker makes the victim''s logged-in browser send an unwanted request to a site that trusts it; defences: output encoding/ CSP versus anti-CSRF tokens/ SameSite cookies (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: OWASP SQL Injection Prevention Cheat Sheet (parameterised queries) https://cheatsheetseries.owasp.org/cheatsheets/SQL_Injection_Prevention_Cheat_Sheet.html (search summary only)", "Source: OWASP Cross-Site Request Forgery Prevention Cheat Sheet https://cheatsheetseries.owasp.org/cheatsheets/Cross-Site_Request_Forgery_Prevention_Cheat_Sheet.html (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns19', 3, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS19c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS19c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS19c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS19c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on software testing.
A form accepts an age between 18 and 60 (both included) for a licence.

a) Using boundary value analysis, list the test values and the expected result for each. (2 marks)', 'a) Boundary value analysis tests values at and next to each boundary: 17 (just below the lower limit, invalid, reject), 18 (lower limit, valid), 19 (just above, valid), 59 (just below the upper limit, valid), 60 (upper limit, valid) and 61 (just above, invalid, reject). Errors usually occur at the boundaries, such as writing > 18 for >= 18.', null, '[{"point": "Test values 17 (invalid), 18 (valid), 19 (valid), 59 (valid), 60 (valid), 61 (invalid) (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns20', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS20a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS20a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS20a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS20a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on software testing.
A form accepts an age between 18 and 60 (both included) for a licence.

b) A function has one ''if'', one ''else if'' and one ''while'' loop (three decision points) in its control flow. Calculate its cyclomatic complexity and state what it means. (2 marks)', 'b) Cyclomatic complexity V(G) = number of decision points + 1 = 3 + 1 = 4 (the same as E - N + 2P for the flow graph). It is the number of linearly independent paths through the function, so at least four test cases are needed to execute each independent path; a value above about 10 is generally considered complex and hard to test.', null, '[{"point": "V(G) = number of decision points + 1 = 3 + 1 = 4 (equivalently E - N + 2); it is the number of independent paths, so at least 4 test cases are needed for path coverage (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns20', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS20b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS20b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS20b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS20b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on software testing.
A form accepts an age between 18 and 60 (both included) for a licence.

c) Differentiate black-box testing from white-box testing. (1 mark)', 'c) In black-box testing the tester checks the outputs for given inputs against the specification without knowing the code (for example equivalence classes and boundary values). In white-box testing the tester uses knowledge of the code to design tests that cover statements, branches or paths.', null, '[{"point": "Black box: tests behaviour from specification without code; white box: tests internal structure (paths, branches, statements) using the code (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-ns20', 3, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NS20c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS20c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 1: Appointment booking for a district hospital
A district hospital wants a mobile and web application so that patients can book out-patient appointments with doctors instead of standing in a queue from early morning. The hospital has 2 departments to start with, each doctor sees patients in 30-minute slots, and the same slot must never be given to two patients. Patients register with their name and mobile number, can see free slots, book, cancel and view their bookings, and receive an SMS reminder. Many villagers have slow mobile connections. On the busiest morning about 3000 patients are expected to open the application between 8:00 and 8:30 and each will send about 6 requests (login, search, view slots, book, confirm and view). A server can handle 20 requests per second, and the peak rate is assumed to be five times the average rate over the half hour.

Design the REST interface of the system: list the resources, the HTTP methods and URLs for registering, listing free slots, booking, cancelling and viewing appointments, with the status codes returned for success and for the double-booking error, and show a sample JSON request for booking. (10 marks)', 'Resources are patients, doctors, their slots and appointments. Interface: POST /patients registers a patient (201 Created with the new id); GET /doctors/1/slots?date=2027-03-01 returns the free slots (200 OK); POST /appointments books a slot (201 Created, with the appointment in the answer); GET /patients/7/appointments lists the bookings of a patient (200 OK); DELETE /appointments/15 (or PATCH to set the status to cancelled) cancels one (204 No Content or 200). A request to book a slot that has just been taken returns 409 Conflict with a message; invalid data gives 400 Bad Request, an unknown id 404 Not Found, and a missing or wrong login 401 or 403. A sample booking request: POST /appointments with the JSON body {"doctor_id": 1, "slot": "2027-03-01T09:00"}; the patient is identified from the login token rather than the body, so that a user cannot book for others. The methods follow their normal meaning (GET is safe, DELETE and PUT are idempotent, POST creates a new resource).', null, '[{"point": "Resources: patients, doctors, slots/ appointments; URLs such as /patients, /doctors/{id}/slots, /appointments, /appointments/{id}", "marks": 3}, {"point": "Methods: POST /patients (201 Created); GET /doctors/{id}/slots?date= (200); POST /appointments (201); DELETE or PATCH /appointments/{id} (200/204); GET /patients/{id}/appointments (200)", "marks": 3}, {"point": "Errors: 409 Conflict for a slot already booked, 400 for invalid data, 404 not found, 401/403 for authentication", "marks": 2}, {"point": "Sample JSON body for booking, e.g. {\"doctor_id\": 1, \"slot\": \"2027-03-01T09:00\"} with patient from the token", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: IETF RFC 9110, HTTP Semantics (methods, status codes 200, 201, 400, 404, 409) https://www.rfc-editor.org/rfc/rfc9110 (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case1', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC1Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 1: Appointment booking for a district hospital
A district hospital wants a mobile and web application so that patients can book out-patient appointments with doctors instead of standing in a queue from early morning. The hospital has 2 departments to start with, each doctor sees patients in 30-minute slots, and the same slot must never be given to two patients. Patients register with their name and mobile number, can see free slots, book, cancel and view their bookings, and receive an SMS reminder. Many villagers have slow mobile connections. On the busiest morning about 3000 patients are expected to open the application between 8:00 and 8:30 and each will send about 6 requests (login, search, view slots, book, confirm and view). A server can handle 20 requests per second, and the peak rate is assumed to be five times the average rate over the half hour.

Design a relational schema for the system, with the keys and the constraint that stops two patients from getting the same slot. Write SQL to (i) list the free slots of doctor 1 on a given day from a list of the day''s slots, and (ii) count the appointments of each doctor. Explain why the constraint in the database, not only the program, is needed for the busiest morning. (20 marks)', 'Schema: DOCTOR(doctor_id PK, name, dept); PATIENT(patient_id PK, name, phone); APPOINTMENT(appt_id PK, doctor_id FK to doctor, patient_id FK to patient, slot, status, with UNIQUE(doctor_id, slot)). The unique constraint is the rule ''one doctor, one slot, one booking''. In a test on a small database (SQLite), inserting a second booking for doctor 1 at 09:00 failed with an integrity error, and the program should turn this error into the answer 409 Conflict.
(i) Free slots for doctor 1 (day''s slots are in a table or list): SELECT s.slot FROM day_slots s WHERE s.slot NOT IN (SELECT slot FROM appointment WHERE doctor_id = 1 AND status = ''booked''); in the test it returned: 2027-03-01 10:00.
(ii) Appointments of each doctor: SELECT d.name, COUNT(a.appt_id) FROM doctor d LEFT JOIN appointment a ON a.doctor_id = d.doctor_id GROUP BY d.doctor_id, d.name; the test gave Dr Tshering: 2, Dr Choden: 1.
The constraint must be in the database because, on the busiest morning, thousands of requests arrive together; a program that first checks whether the slot is free and then inserts the booking can let two requests pass the check at the same moment and both insert. The database applies the unique rule atomically, so one request wins and the other is refused. A cancelled booking should either be deleted or have the unique rule apply only to ''booked'' rows, so that the slot becomes free again.', null, '[{"point": "Tables with keys: doctor(doctor_id PK, name, dept), patient(patient_id PK, name, phone), appointment(appt_id PK, doctor_id FK, patient_id FK, slot, status) (5 marks)", "marks": 5}, {"point": "Unique constraint on (doctor_id, slot): second insert fails (integrity error), which the program turns into 409 (4 marks)", "marks": 4}, {"point": "(i) SQL with NOT IN/ NOT EXISTS or LEFT JOIN on appointment (3 marks)", "marks": 3}, {"point": "(ii) SQL with LEFT JOIN, GROUP BY and COUNT (3 marks)", "marks": 3}, {"point": "Reason: many users book at the same time, so a check in the program followed by an insert (check-then-act) can let two requests pass; database constraint/ transaction is atomic; cancellations set status/ delete row to free the slot (5 marks)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: IETF RFC 9110, HTTP Semantics (methods, status codes 200, 201, 400, 404, 409) https://www.rfc-editor.org/rfc/rfc9110 (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case1', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC1Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 1: Appointment booking for a district hospital
A district hospital wants a mobile and web application so that patients can book out-patient appointments with doctors instead of standing in a queue from early morning. The hospital has 2 departments to start with, each doctor sees patients in 30-minute slots, and the same slot must never be given to two patients. Patients register with their name and mobile number, can see free slots, book, cancel and view their bookings, and receive an SMS reminder. Many villagers have slow mobile connections. On the busiest morning about 3000 patients are expected to open the application between 8:00 and 8:30 and each will send about 6 requests (login, search, view slots, book, confirm and view). A server can handle 20 requests per second, and the peak rate is assumed to be five times the average rate over the half hour.

Estimate the server capacity needed for the busiest morning: calculate the average and peak request rate and the number of servers (with one spare). Suggest three ways of reducing the load and of making the system usable on slow mobile connections, and name the types of testing to be done before the launch. (20 marks)', 'Average request rate = 3000 patients x 6 requests / 1800 seconds = 10 requests per second. With a peak five times the average, the peak is 50 requests per second. One server handles 20 requests per second, so 50/20 = 2.5, which is rounded up to 3 servers; one additional server is kept as a spare for failure, so 4 servers behind a load balancer are needed (the database must also be able to handle the load, since all servers use it).
To reduce the load, the list of doctors and the free slots can be cached for a few seconds, static files can be served from a cache, database indexes on doctor and slot make each query fast, and limits on the rate of requests per user stop repeated clicks. For slow connections the application should send small compressed responses, need as few calls as possible, show a clear message and repeat a failed request safely (the booking returns the same result if repeated), and also offer an SMS or telephone way to book.
Tests before the launch: unit tests of each function; integration and API tests of the whole booking flow; a load and stress test with about 3000 simulated users to confirm the 4-server estimate; a security test (login, input checks); a usability test with ordinary villagers and hospital staff; and an acceptance test by the hospital.', null, '[{"point": "Average rate = 3000 x 6/1800 s = 10 requests/s (4 marks)", "marks": 4}, {"point": "Peak = 5 x 10 = 50 requests/s; servers = 50/20 = 2.5, so 3; plus one spare = 4 (5 marks)", "marks": 5}, {"point": "Reducing load: caching of doctor lists and free slots, a queue/ appointment windows, CDN for static files, database indexes and connection pooling, limiting request rate (4 marks)", "marks": 4}, {"point": "Slow connection: small compressed responses (JSON), few requests, offline-friendly forms, SMS/ USSD fallback, retry with the same idempotent request (3 marks)", "marks": 3}, {"point": "Testing: unit, integration, API tests, load/ stress test with 3000 simulated users, security test, usability test with villagers, acceptance test (4 marks)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: IETF RFC 9110, HTTP Semantics (methods, status codes 200, 201, 400, 404, 409) https://www.rfc-editor.org/rfc/rfc9110 (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case1', 3, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC1Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 2: Stock and sales system of a farmers'' cooperative
A farmers'' cooperative in a Dzongkhag buys potatoes, vegetables and dairy products from 300 member farmers, stores them in two godowns and sells them to traders and to the hospital and schools. At present the stock is written in registers, so stock-outs, spoiled stock and disputes about payments to farmers are frequent. The manager wants a computer system that records purchases from farmers (with grade and weight), stock in each godown, sales with invoices, payments to farmers and reports of stock and profit each month. The cooperative has one clerk who can use a computer, an internet connection that is unreliable, and a limited budget. The cooperative''s board wants to know whether the project pays for itself.

Prepare the requirements of the system: list three functional and three non-functional requirements, identify the users (actors) and draw (describe) the use case diagram naming the main use cases. (10 marks)', 'Functional requirements: (1) record each purchase from a farmer with the member number, product, grade, weight and price; (2) maintain the stock of each godown and record transfers and spoilage; (3) prepare invoices for sales and update the stock; (4) calculate and record payments to farmers; (5) produce a monthly report of stock, sales and profit; (6) warn when the stock of an item is low. Non-functional requirements: the system must work without the internet (store data locally and synchronise later), must be easy for a clerk to learn, must protect data with passwords, roles and regular backup, must print invoices and reports, and must fit the cooperative''s budget. Actors: the clerk (enters data), the manager (approves payments, sees reports), the farmer (can receive a payment SMS or see his own account), the buyer (receives the invoice) and the board or auditor (reads reports). Use case diagram: the actors are drawn outside a system boundary linked to the use cases Record Purchase, Manage Stock, Issue Invoice, Pay Farmer, Generate Report and Manage Users; Issue Invoice includes Update Stock, and Pay Farmer includes Check Balance; Generate Report extends to a Low Stock Alert.', null, '[{"point": "Functional (any three): record purchase from a farmer, record stock movement between godowns, issue invoice for sale, record payment to farmer, monthly stock/ profit report, alert at low stock", "marks": 3}, {"point": "Non-functional (any three): works offline/ with poor internet, easy to use for a clerk with little training, backup and security (roles), response time, local language/ printed invoices, low cost", "marks": 3}, {"point": "Actors: clerk, manager, farmer (view-only/ SMS), buyer/ trader (invoice), board/ auditor", "marks": 2}, {"point": "Use cases and relationships (include/ extend) described", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case2', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC2Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 2: Stock and sales system of a farmers'' cooperative
A farmers'' cooperative in a Dzongkhag buys potatoes, vegetables and dairy products from 300 member farmers, stores them in two godowns and sells them to traders and to the hospital and schools. At present the stock is written in registers, so stock-outs, spoiled stock and disputes about payments to farmers are frequent. The manager wants a computer system that records purchases from farmers (with grade and weight), stock in each godown, sales with invoices, payments to farmers and reports of stock and profit each month. The cooperative has one clerk who can use a computer, an internet connection that is unreliable, and a limited budget. The cooperative''s board wants to know whether the project pays for itself.

Choose and justify a suitable software development model for this project, draw (describe) a class diagram with at least four classes, attributes and relationships, and write a test plan with five test cases for the ''Issue Invoice'' feature. (20 marks)', 'Model: an incremental (agile) approach is best. The cooperative has limited money and its staff have not used a computer system before, so they cannot state every need in advance; delivering a first working version of purchases and stock after a few weeks, then invoices and payments, allows the users to give feedback and the cooperative to benefit early, while a strict waterfall plan would delay any use until the end and make changes costly.
Class diagram: Farmer (member_no, name, village, phone); Product (product_id, name, unit, grade); Purchase (purchase_id, date, weight, price_per_kg) linked to one Farmer and one Product (a farmer has many purchases); Godown (godown_id, name) with Stock (godown, product, quantity); Sale (invoice_no, date, buyer) with many SaleLine (product, quantity, rate) - each line refers to one Product; Payment (payment_id, date, amount) linked to one Farmer.
Test cases for Issue Invoice: (1) a normal sale of 50 kg of potatoes in stock - the invoice is printed with the correct total; (2) a sale of more than the available stock - rejected with a message; (3) a quantity of zero or a negative number - rejected; (4) a sale of two products with a discount - the total is calculated correctly; (5) after the sale the stock of the godown is reduced by exactly the quantity sold; (6) the invoice number is unique and cannot be reused. Each test lists the input and the expected result and is repeated after every change (regression test).', null, '[{"point": "Model: incremental or agile (prototype first), because the users are not sure of needs, small budget, early benefit; waterfall unsuitable; reasons given", "marks": 6}, {"point": "Class diagram: Farmer, Product, Purchase, Godown/ Stock, Sale/ Invoice, Payment with attributes and multiplicities (Farmer 1-* Purchase; Sale 1-* SaleLine; SaleLine *-1 Product)", "marks": 7}, {"point": "Test cases for Issue Invoice, e.g. normal sale; quantity more than stock (rejected); zero/ negative quantity; invoice total calculation with discount; stock reduced after sale; repeat invoice number prevented", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case2', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC2Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 2: Stock and sales system of a farmers'' cooperative
A farmers'' cooperative in a Dzongkhag buys potatoes, vegetables and dairy products from 300 member farmers, stores them in two godowns and sells them to traders and to the hospital and schools. At present the stock is written in registers, so stock-outs, spoiled stock and disputes about payments to farmers are frequent. The manager wants a computer system that records purchases from farmers (with grade and weight), stock in each godown, sales with invoices, payments to farmers and reports of stock and profit each month. The cooperative has one clerk who can use a computer, an internet connection that is unreliable, and a limited budget. The cooperative''s board wants to know whether the project pays for itself.

The development cost is Nu 450,000, the yearly running cost Nu 60,000 and the yearly benefit (fewer losses and disputes, saved time) Nu 210,000. Calculate the payback period, the net present value over 5 years at a discount rate of 10% and the return on investment, and advise the board. Also state four risks to the project and how to reduce each. (20 marks)', 'Net yearly benefit = 210,000 - 60,000 = Nu 150,000. Payback period = cost/net yearly benefit = 450,000/150,000 = 3.0 years. NPV = -450,000 + the present value of five equal yearly benefits of 150,000 discounted at 10%: 136,364 + 123,967 + 112,697 + 102,452 + 93,138 = 568,618, so NPV = 118,618 ngultrum, which is positive. ROI over five years = (150,000 x 5 - 450,000)/450,000 x 100 = 67%. Advice: because the NPV is positive and the investment is recovered in about 3.0 years, within the useful life of 5 years, the project is worth doing, provided the benefit estimates are checked with the manager and the system is built step by step so that the cost does not run above the budget.
Risks and actions: (1) the staff do not accept or cannot use the system - train the clerk and involve the manager from the start; (2) loss of data from a computer failure - daily backup to a second disk and weekly copy elsewhere; (3) unreliable internet - design the system to work offline and synchronise; (4) cost and time overruns - incremental delivery with a fixed budget for each part; (5) wrong data entry - checks on weights and prices and review of reports.', null, '[{"point": "Net yearly benefit = 210,000 - 60,000 = Nu 150,000; payback = 450,000/150,000 = 3.0 years", "marks": 5}, {"point": "NPV = -450,000 + sum of 150,000/(1.10)^t for t = 1 to 5 = Nu 118,618 (positive)", "marks": 6}, {"point": "ROI over 5 years = (150,000 x 5 - 450,000)/450,000 = 67%", "marks": 3}, {"point": "Advice: accept if benefits are realistic, since NPV positive and payback within about 3 years (less than the 5-year life); check assumptions", "marks": 2}, {"point": "Risks with reduction: user resistance (training), data loss (backup), unreliable internet (offline design), cost overrun (incremental delivery), wrong data entry (validation)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case2', 3, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC2Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 3: A community ICT centre
A Gewog is setting up an ICT centre in a rented building with a computer lab of 60 computers, an office and library with 25 computers, and a guest Wi-Fi for 12 devices. An ISP will provide one 2 Mbps link by a wireless radio link to a router at the centre. The IT officer has been given the private address block 192.168.50.0/24 and must divide it efficiently so that space is left for growth. The router connects the three networks and a point-to-point link to a second router that will be placed later in the Gewog office. Users complain at present that when many people download large files the internet becomes very slow, and that students sometimes cannot browse although the Wi-Fi shows ''connected''.

Use variable-length subnet masking (VLSM) to allocate the 192.168.50.0/24 block: give each of the three networks (lab, office and library, guest Wi-Fi) and a point-to-point link a suitable subnet, with the network address, mask, usable range and broadcast address. Work from the largest requirement. (10 marks)', 'The largest network is allocated first so that the blocks fit together without gaps. Number of host bits = the smallest n such that 2^n - 2 is at least the number of hosts: 60 hosts needs 6 bits (62 usable), 25 hosts needs 5 bits (30 usable), 12 hosts needs 4 bits (14 usable), and the point-to-point link needs 2 hosts, so 2 bits (2 usable). Allocation (computed by a program, and checked):
Computer lab: 192.168.50.0/26 (mask 255.255.255.192), usable 192.168.50.1 to 192.168.50.62, broadcast 192.168.50.63
Office and library: 192.168.50.64/27 (mask 255.255.255.224), usable 192.168.50.65 to 192.168.50.94, broadcast 192.168.50.95
Guest Wi-Fi: 192.168.50.96/28 (mask 255.255.255.240), usable 192.168.50.97 to 192.168.50.110, broadcast 192.168.50.111
Router link: 192.168.50.112/30 (mask 255.255.255.252), usable 192.168.50.113 and 192.168.50.114, broadcast 192.168.50.115. The remaining addresses from 192.168.50.116 to 192.168.50.255 are left unused for growth.', null, '[{"point": "Sizes: 60 hosts needs 6 host bits (/26, 62 usable); 25 needs 5 bits (/27, 30 usable); 12 needs 4 bits (/28, 14 usable); link needs 2 bits (/30, 2 usable) (3 marks)", "marks": 3}, {"point": "Allocation table: Computer lab: 192.168.50.0/26, usable 192.168.50.1 - 192.168.50.62, broadcast 192.168.50.63; Office and library: 192.168.50.64/27, usable 192.168.50.65 - 192.168.50.94, broadcast 192.168.50.95; Guest Wi-Fi: 192.168.50.96/28, usable 192.168.50.97 - 192.168.50.110, broadcast 192.168.50.111; link 192.168.50.112/30 (5 marks)", "marks": 5}, {"point": "Mask in dotted form: /26 = 255.255.255.192, /27 = 255.255.255.224, /28 = 255.255.255.240; /30 = 255.255.255.252; free space remains for growth (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case3', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC3Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC3Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 3: A community ICT centre
A Gewog is setting up an ICT centre in a rented building with a computer lab of 60 computers, an office and library with 25 computers, and a guest Wi-Fi for 12 devices. An ISP will provide one 2 Mbps link by a wireless radio link to a router at the centre. The IT officer has been given the private address block 192.168.50.0/24 and must divide it efficiently so that space is left for growth. The router connects the three networks and a point-to-point link to a second router that will be placed later in the Gewog office. Users complain at present that when many people download large files the internet becomes very slow, and that students sometimes cannot browse although the Wi-Fi shows ''connected''.

Describe how the router should be configured to give the three networks internet access (addressing, DHCP, NAT, default route and filtering) and how the Wi-Fi should be planned (channels, security and the separation of guest users). (20 marks)', 'Each of the three networks is connected to its own router interface (or to a VLAN on a switch) and the router interface takes the first usable address of the subnet as the default gateway for the hosts. A DHCP server (on the router) is configured for each subnet with an address pool, excluding the addresses reserved for the gateway, printers and servers, and a sensible lease time (for example a short lease of a few hours for the guest network). Network address translation with port address translation (NAT overload) on the interface to the ISP lets all the private addresses share the single public address, and a default route (0.0.0.0/0) to the ISP''s gateway sends all unknown destinations to the internet. Access control lists or firewall rules stop the guest network from reaching the office, library and lab networks, allow only replies into the centre from the outside, and log blocked traffic. The Wi-Fi uses channels 1, 6 and 11 for nearby access points on 2.4 GHz so that they do not overlap, WPA2 or WPA3 with a strong passphrase, and a separate guest SSID on its own VLAN or subnet; the access points are placed so that the signal covers the building evenly, and the number of users on each is limited. To protect the 2 Mbps link, quality-of-service rules or per-user limits and a caching proxy server can be used so that large downloads do not use all of the bandwidth.', null, '[{"point": "Router interfaces: each subnet gets the first usable address as the gateway (e.g. lab gateway .1); DHCP pool per subnet with excluded addresses for servers/ printers and lease time", "marks": 5}, {"point": "NAT (PAT) so that private addresses share one public address of the ISP; default route 0.0.0.0/0 to the ISP", "marks": 4}, {"point": "Access control lists/ firewall: guest cannot reach office/ library/ lab; block unneeded inbound traffic; log", "marks": 4}, {"point": "Wi-Fi: channels 1, 6 and 11 on 2.4 GHz to avoid overlap, WPA2/WPA3 with strong key, separate guest SSID/ VLAN, access point placement, limit users/ bandwidth", "marks": 4}, {"point": "Bandwidth management: quotas/ QoS to stop large downloads from blocking others; caching proxy", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case3', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC3Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC3Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC3Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC3Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 3: A community ICT centre
A Gewog is setting up an ICT centre in a rented building with a computer lab of 60 computers, an office and library with 25 computers, and a guest Wi-Fi for 12 devices. An ISP will provide one 2 Mbps link by a wireless radio link to a router at the centre. The IT officer has been given the private address block 192.168.50.0/24 and must divide it efficiently so that space is left for growth. The router connects the three networks and a point-to-point link to a second router that will be placed later in the Gewog office. Users complain at present that when many people download large files the internet becomes very slow, and that students sometimes cannot browse although the Wi-Fi shows ''connected''.

A student downloads a 500 MB file over the 2 Mbps link, and the usable throughput is 80% of the link speed. Calculate the download time (1 MB = 8 x 10^6 bits). Then give a step-by-step method that the IT officer should use to find out why a student who is ''connected'' to the Wi-Fi cannot browse, naming the commands used. (20 marks)', 'The usable speed is 2000 kbps x 0.8 = 1600 kbps, i.e. 1.6 Mbps. The file of 500 MB has 500 x 8 = 4000 megabits = 4000000 kilobits. Time = 4000000/1600 = 2500 seconds, which is 41.7 minutes or about 0.7 hours. A single large download can therefore occupy the whole link for over an hour, which explains the slowness and the need for bandwidth limits.
Troubleshooting from the student''s device towards the internet: (1) look at the device''s address (ipconfig or ip a): an address beginning with 169.254 means that no DHCP answer arrived, so the DHCP pool may be exhausted or the DHCP service is down; (2) ping the default gateway (the router''s address in the subnet) to test the local network; (3) ping a public IP address such as 8.8.8.8 to test routing, NAT and the ISP link without DNS; (4) ping or browse a name such as a website to test DNS - if the IP works but the name fails, the DNS server setting is wrong; (5) use tracert (traceroute) to see at which hop the packets stop; (6) check the router, the access point, cables and the status of the radio link, and the browser''s proxy setting. Typical causes in this centre are a full DHCP pool (fixed by a larger pool and shorter lease times), a wrong DNS server, a saturated link or an ISP outage. Findings and the fix are recorded for future reference.', null, '[{"point": "Usable rate = 2000 kbps x 0.8 = 1600 kbps = 1.6 Mbps; file = 500 x 8 = 4000 megabits = 4000000 kilobits", "marks": 4}, {"point": "Time = 4000000/1600 = 2500 s = 41.7 minutes (about 0.7 hours)", "marks": 4}, {"point": "Troubleshooting order: check the device IP (ipconfig/ ip a): a 169.254.x.x address means DHCP failed; check the gateway with ping; ping an outside IP such as 8.8.8.8 (tests routing/ NAT); ping a name (tests DNS); tracert to find the failing hop; check the router/ access point status, cabling, DNS server setting, proxy settings", "marks": 8}, {"point": "Possible causes and fix: DHCP pool exhausted (enlarge/ shorten leases), wrong DNS, ISP link down, saturated link; documents results", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case3', 3, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC3Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC3Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC3Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC3Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 4: Online examination for a college
A college wants to hold its internal and entrance examinations online in a computer laboratory and, for students at home, over the internet. About 1200 candidates sit an examination of 90 minutes at the same time. The system shows questions one by one (some randomly chosen from a question bank), saves each candidate''s answers automatically every 30 seconds, and marks the objective questions at once. All candidates log in during the 5 minutes before the start. Past problems with paper examinations were leakage of question papers and impersonation. Management is worried that the system may fail in the middle of an examination, and that candidates in remote villages with a weak internet may lose their work.

Estimate the load on the system: the request rate caused by logins during the 5-minute window and by the automatic saving during the examination, and the volume of answer data stored (each save is 2 KB). Explain what the figures mean for the design. (10 marks)', 'Login load: 1200 candidates in 300 seconds is 1200/300 = 4 logins per second on average; the load is likely to be higher in the last minute, so the system must be tested at several times this rate. Saving load: every candidate sends a save every 30 seconds, so 1200/30 = 40 save requests per second for all 90 minutes. Each candidate makes 5400/30 = 180 saves; the data stored is 1200 x 180 x 2 KB = 432,000 KB, about 422 MB, which is small. The design must therefore concentrate on handling many short writes at a steady rate and the login peak, not on the storage size: use a database with indexes on candidate and question, avoid heavy processing during saves, give the login a queue or staggered start times, and test the system with a load test before the examination.', null, '[{"point": "Login rate = 1200/300 s = 4 logins per second on average (peak higher at the start)", "marks": 3}, {"point": "Save rate = 1200/30 = 40 requests per second throughout the examination", "marks": 3}, {"point": "Saves per candidate = 5400/30 = 180; data = 1200 x 180 x 2 KB = 432,000 KB = 422 MB", "marks": 2}, {"point": "Meaning: steady write load needs a database designed for many small writes; login peak needs capacity/ queueing; data volume is small; test with load test", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case4', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC4Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC4Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC4Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC4Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 4: Online examination for a college
A college wants to hold its internal and entrance examinations online in a computer laboratory and, for students at home, over the internet. About 1200 candidates sit an examination of 90 minutes at the same time. The system shows questions one by one (some randomly chosen from a question bank), saves each candidate''s answers automatically every 30 seconds, and marks the objective questions at once. All candidates log in during the 5 minutes before the start. Past problems with paper examinations were leakage of question papers and impersonation. Management is worried that the system may fail in the middle of an examination, and that candidates in remote villages with a weak internet may lose their work.

Design the architecture to keep the system available during the examination. Calculate the availability of (i) one component with 99% availability against two such components in parallel, and (ii) a chain of web server (99.9%), application server (99.5%) and database (99%) in series, with and without duplicating each. State the yearly downtime in hours for (ii). Describe how the design deals with a failure in the middle of an examination and a candidate''s lost connection. (20 marks)', '(i) A single component with 99% availability is unavailable 1% of the time. Two independent components in parallel fail only if both fail: unavailability = 0.01 x 0.01 = 0.0001, so availability = 99.99%. (ii) In a series, all components must work, so availability is the product: 0.999 x 0.995 x 0.99 = 0.9841 = 98.41%, which means the system is down for (1 - 0.9841) x 8760 = 140 hours a year; the weakest component, the database, dominates. If every component is duplicated in parallel, the availability of each becomes 100.000%, 99.997%, 99.990%, and the product is 99.987%, a downtime of only 1.10 hours a year. (These calculations assume that failures are independent.)
Design: use a load balancer in front of at least two web/application servers, a primary database with a standby replica and automatic failover, backup power (UPS and generator) in the examination hall, and a monitoring screen. During the examination answers are saved on the server every 30 seconds and also kept in the candidate''s browser; the remaining time is calculated on the server, so that if the connection is lost the candidate can log in again and continue from the saved point; the invigilator may grant extra time for a documented interruption, and all events are logged.', null, '[{"point": "(i) Single = 99%; two in parallel = 1 - (1 - 0.99)^2 = 99.99% (4 marks)", "marks": 4}, {"point": "(ii) Series = 0.999 x 0.995 x 0.99 = 98.41%, downtime = 140 hours a year (5 marks)", "marks": 5}, {"point": "(ii) Each duplicated = product of (1 - (1 - a)^2) = 99.987%, downtime = 1.10 hours a year (4 marks)", "marks": 4}, {"point": "Design: load balancer with several web/ application servers; database primary with replica and automatic failover; autosave to the server and also in the browser; resume at the same question with remaining time kept on the server; generator/ UPS; extra time rule and incident log (5 marks)", "marks": 5}, {"point": "Lost connection: client stores answers locally and retries; the server keeps the timer; candidate re-logs in and continues; invigilator can extend time with log (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case4', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC4Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC4Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC4Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC4Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 4: Online examination for a college
A college wants to hold its internal and entrance examinations online in a computer laboratory and, for students at home, over the internet. About 1200 candidates sit an examination of 90 minutes at the same time. The system shows questions one by one (some randomly chosen from a question bank), saves each candidate''s answers automatically every 30 seconds, and marks the objective questions at once. All candidates log in during the 5 minutes before the start. Past problems with paper examinations were leakage of question papers and impersonation. Management is worried that the system may fail in the middle of an examination, and that candidates in remote villages with a weak internet may lose their work.

Describe the security measures to ensure the integrity of the examination: protection of the question bank, authentication and prevention of impersonation, prevention of cheating during the test, and protection of results and candidates'' data. (20 marks)', 'Question bank: the questions are stored encrypted, and all traffic uses HTTPS (TLS). Only authorised setters can enter or view them, each with a personal account and an audit log of every access, so that leakage can be traced. Questions are released to the candidates'' screens only at the start of the examination, and each candidate gets a random selection and order from a large bank, so that copying from a neighbour has little value. Authentication: every candidate has a unique credential and a one-time password sent to a registered phone or checked by the invigilator against a photo identity card; only one active session per candidate is allowed and, for the hall tests, only the laboratory''s IP addresses are accepted. Preventing cheating: the examination browser runs in a restricted full-screen mode that blocks copy and paste, other applications and screen sharing; the time limit is enforced on the server; the order of questions and options is shuffled; invigilators monitor the hall (and for home candidates webcam proctoring may be used with their consent); and the log of events such as leaving the window is reviewed. Results and data: after the examination closes the answer records are locked and a hash (or digital signature) of the result file is stored so that any later change can be detected; marks can be corrected only by an authorised officer with a logged reason; backups are kept; and candidates'' personal data and recordings are kept only as long as needed, with access limited, in line with data protection rules. A written incident procedure covers suspected leakage or system attack.', null, '[{"point": "Question bank: encrypted at rest and in transit (HTTPS/ TLS), access only for authorised setters with roles and audit log, release of questions only at the start, randomised order and selection from a large bank", "marks": 5}, {"point": "Authentication: unique credentials, MFA/ OTP, photo ID check by the invigilator, session limited to one device, IP restriction for in-hall tests", "marks": 5}, {"point": "Cheating prevention: locked-down browser/ kiosk mode, disable copy/ paste, time limit, shuffle questions/ options, monitoring/ proctoring, logs of tab switching, plagiarism checks for text answers", "marks": 5}, {"point": "Results and data: integrity (digital signature/ hash, no editing after closing), backups, access control, data protection (retain only what is necessary), incident response", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case4', 3, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC4Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC4Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC4Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC4Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 5: Sensors for a vegetable-growing valley
A group of farmers in a valley wants to use low-cost sensors to decide when to irrigate their polyhouses and fields. Each sensor node measures soil moisture, air temperature and humidity every 10 minutes and sends the readings to a gateway about 2 km away on a hill, from where they reach a cloud server by the mobile network. The nodes are powered by a 2400 mAh battery; the mobile network is weak in some places; farmers use a mobile phone app to see the readings and to receive an alert when the soil is dry. Node data: the node sleeps at 0.02 mA and is active for 5 seconds every 600 seconds (10 minutes), using 80 mA when active. For the analysis, data on the daily evaporation (mm) was collected at different temperatures: 18 C: 2.1 mm; 21 C: 2.8 mm; 24 C: 3.4 mm; 27 C: 4.3 mm; 30 C: 5.0 mm; 33 C: 5.8 mm.

Draw (describe) the layered architecture of this IoT system, from the sensor to the farmer''s phone, and name a suitable communication technology for the sensor-to-gateway link and the protocol for the gateway-to-cloud link, giving reasons. Show how MQTT topics could be organised for the system. (10 marks)', 'Layers: (1) the sensing layer has the soil-moisture, temperature and humidity sensors connected to a small microcontroller; (2) the network layer carries the data over a low-power wide-area radio such as LoRa, which can cover a distance of the order of kilometres with a very small power use and is suitable for the short messages involved, whereas Wi-Fi would not reach 2 km and uses much more power; (3) the gateway on the hill collects the messages and sends them on, storing them temporarily if the mobile network is down; (4) the cloud layer has a message broker, a database and the analysis and alert rules; (5) the application layer is the phone app. From the gateway to the cloud the protocol is MQTT, a light publish/subscribe protocol that works well on weak connections and has quality-of-service levels 0, 1 and 2 for delivery guarantees. Topics could be arranged like a folder tree: farm/F12/node03/soil_moisture, farm/F12/node03/temperature; the app subscribes with wildcards, for example farm/F12/+/soil_moisture to receive the soil moisture from all nodes of a farm, and an alert topic farm/F12/alerts is used for dry-soil messages.', null, '[{"point": "Layers: sensing (soil moisture, temperature, humidity sensors + microcontroller), network (LoRa/ low-power radio to gateway), gateway (collects, buffers), cloud (broker, database, analytics), application (phone app, alerts)", "marks": 4}, {"point": "Link: LoRa/ low-power wide-area (range of kilometres, low power, low data) vs Wi-Fi (short range, high power); gateway to cloud over mobile network using MQTT (lightweight publish/ subscribe)", "marks": 3}, {"point": "Topics: e.g. farm/<farm_id>/<node_id>/soil_moisture; subscribers use wildcards (farm/+/+/soil_moisture); alert topic", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: OASIS, MQTT Version 3.1.1/5.0 (publish/subscribe, QoS 0, 1, 2) https://mqtt.org/mqtt-specification/ (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case5', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC5Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC5Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC5Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC5Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 5: Sensors for a vegetable-growing valley
A group of farmers in a valley wants to use low-cost sensors to decide when to irrigate their polyhouses and fields. Each sensor node measures soil moisture, air temperature and humidity every 10 minutes and sends the readings to a gateway about 2 km away on a hill, from where they reach a cloud server by the mobile network. The nodes are powered by a 2400 mAh battery; the mobile network is weak in some places; farmers use a mobile phone app to see the readings and to receive an alert when the soil is dry. Node data: the node sleeps at 0.02 mA and is active for 5 seconds every 600 seconds (10 minutes), using 80 mA when active. For the analysis, data on the daily evaporation (mm) was collected at different temperatures: 18 C: 2.1 mm; 21 C: 2.8 mm; 24 C: 3.4 mm; 27 C: 4.3 mm; 30 C: 5.0 mm; 33 C: 5.8 mm.

Calculate the average current of a node and the expected battery life in days. Suggest three ways to extend it. Then use the evaporation data to fit a straight line (least squares) of evaporation (y) against temperature (x), predict the evaporation at 28 degrees C and give the coefficient of determination. (20 marks)', 'Average current = (active current x active time + sleep current x sleep time)/period = (80 x 5 + 0.02 x 595)/600 = (400 + 11.9)/600 = 0.686 mA. Battery life = capacity/average current = 2400/0.686 = 3496 hours, i.e. 146 days (about 4.9 months), ignoring self-discharge and temperature effects, which shorten it in practice. Ways to extend the life: reduce the active time (send a smaller message, wake the radio only briefly), report less often when the soil is far from dry, keep the node in deep sleep between readings, add a small solar panel or a larger battery, and choose low-power sensors.
Regression: x = temperature, y = evaporation. Mean x = 25.50, mean y = 3.900. Sxy = sum of (x - mean x)(y - mean y) = 39.00, Sxx = 157.5; slope = Sxy/Sxx = 0.2476 mm per degree; intercept = mean y - slope x mean x = -2.414. The line is y = -2.414 + 0.2476x. At 28 C: y = -2.414 + 0.2476 x 28 = 4.52 mm. The coefficient of determination R^2 = Sxy^2/(Sxx x Syy) = 0.998, so temperature explains about 100% of the variation in evaporation in these data. The line should be used only within the range of temperatures observed (18 to 33 C), and wind, humidity and sunshine also affect evaporation.', null, '[{"point": "Average current = (80 x 5 + 0.02 x 595)/600 = 0.686 mA", "marks": 4}, {"point": "Life = 2400/0.686 = 3496 hours = 146 days (about 4.9 months)", "marks": 3}, {"point": "Extending: shorter active time/ faster radio, longer reporting interval when the soil is wet, deep sleep, larger or solar-charged battery, efficient sensors", "marks": 3}, {"point": "Regression: mean x = 25.50, mean y = 3.900; slope = Sxy/Sxx = 39.00/157.5 = 0.2476 mm per degree; intercept = -2.414", "marks": 4}, {"point": "Prediction at 28 C = -2.414 + 0.2476 x 28 = 4.52 mm; R^2 = 0.998 (very strong linear relation)", "marks": 4}, {"point": "Caution: only within the range of data, other factors such as wind and humidity", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: OASIS, MQTT Version 3.1.1/5.0 (publish/subscribe, QoS 0, 1, 2) https://mqtt.org/mqtt-specification/ (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case5', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC5Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC5Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC5Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC5Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 5: Sensors for a vegetable-growing valley
A group of farmers in a valley wants to use low-cost sensors to decide when to irrigate their polyhouses and fields. Each sensor node measures soil moisture, air temperature and humidity every 10 minutes and sends the readings to a gateway about 2 km away on a hill, from where they reach a cloud server by the mobile network. The nodes are powered by a 2400 mAh battery; the mobile network is weak in some places; farmers use a mobile phone app to see the readings and to receive an alert when the soil is dry. Node data: the node sleeps at 0.02 mA and is active for 5 seconds every 600 seconds (10 minutes), using 80 mA when active. For the analysis, data on the daily evaporation (mm) was collected at different temperatures: 18 C: 2.1 mm; 21 C: 2.8 mm; 24 C: 3.4 mm; 27 C: 4.3 mm; 30 C: 5.0 mm; 33 C: 5.8 mm.

Discuss the practical problems of deploying and maintaining the system in the valley (power, connectivity, weather, theft, calibration) with a measure for each, and the security and privacy measures needed for the IoT devices and the farmers'' data. (20 marks)', 'Power: batteries need replacement or solar charging; the node is designed to sleep most of the time and the battery state is reported so that replacement is planned before the node dies. Connectivity: the gateway stores the data when the mobile network is down and sends it later, the radio link uses low data rates for long range, and critical alerts can also be sent by SMS. Weather and physical damage: nodes are put in sealed, waterproof, dust-proof enclosures, mounted firmly with lightning and surge protection, and out of the reach of animals; theft is discouraged by hidden mounting and an alert if the node stops reporting. Calibration: soil moisture sensors drift and differ with soil type, so they are calibrated against a manual measurement at the start and checked every season. Security: every device has its own key and no default password; the data between node, gateway and cloud is encrypted (for example TLS for MQTT, and the network keys of LoRaWAN); firmware updates are signed; and the gateway is on a protected network. Privacy: farm location, crop and yield data belong to the farmers, who should give consent to its use, see only their own data (role-based access), and have it backed up; the contract with the cloud provider should state where the data is stored and who can use it. Training of farmers and a local technician keep the system working.', null, '[{"point": "Power: batteries/ solar; low-power design; schedule of replacement; Connectivity: gateway buffering, LoRa, retry, SMS fall back", "marks": 5}, {"point": "Weather/ physical: waterproof enclosure (IP rating), mounting, lightning protection, animals; theft: tamper alert/ hidden mounting; calibration of soil moisture sensors with periodic checks and drift correction", "marks": 5}, {"point": "Security: unique device keys/ credentials, no default passwords, encrypted communication (TLS/ LoRaWAN keys), secure firmware updates, network segmentation", "marks": 5}, {"point": "Privacy and data governance: farm location and yield data belong to farmers, consent, role-based access, backup, cloud agreement; training of farmers", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: OASIS, MQTT Version 3.1.1/5.0 (publish/subscribe, QoS 0, 1, 2) https://mqtt.org/mqtt-specification/ (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case5', 3, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC5Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC5Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC5Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC5Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 6: Sharing a multi-user server
A college computing centre runs a Linux server that is used by 60 students for programming practice and by the staff for the college''s results database. At the end of a term the server becomes very slow: some programs seem to be starved of the CPU, the server begins to swap heavily when many users run large programs, and twice a week two programs wait for each other and never finish (the administrator has to kill them). The administrator wants to understand the causes and choose better policies.
Data for the analysis: (i) three processes P1, P2 and P3, all arriving at time 0 in this order, need CPU bursts of 10, 5 and 8 ms, and the system uses round robin with a time quantum of 4 ms. (ii) The server uses 32-bit logical addresses, 4 KB pages and 4-byte page-table entries, a TLB with a hit ratio of 90%, a TLB lookup time of 10 ns and a memory access time of 100 ns. (iii) For the deadlock problem, there are 3 resource types with available vector (3, 3, 2) and for processes P0 to P4 the allocation and maximum matrices are: P0: allocation (0, 1, 0), maximum (7, 5, 3); P1: allocation (2, 0, 0), maximum (3, 2, 2); P2: allocation (3, 0, 2), maximum (9, 0, 2); P3: allocation (2, 1, 1), maximum (2, 2, 2); P4: allocation (0, 0, 2), maximum (4, 3, 3).

Draw the Gantt chart for round robin with a quantum of 4 ms for P1, P2 and P3, and calculate the turnaround time and waiting time of each process and the averages. Explain the effect of a very small and of a very large quantum. (10 marks)', 'Round robin gives each process the CPU for at most one quantum in turn. Gantt chart (process, start - end in ms): P1 0-4, P2 4-8, P3 8-12, P1 12-16, P2 16-17, P3 17-21, P1 21-23. Completion times: P2 = 17, P3 = 21, P1 = 23. Turnaround time = completion time - arrival time (0): P2 = 17 ms, P3 = 21 ms, P1 = 23 ms; average = 20.33 ms. Waiting time = turnaround time - burst: P2 = 12 ms, P3 = 13 ms, P1 = 13 ms; average = 12.67 ms. A very small quantum makes the process switching happen so often that the time spent in context switches (which do no useful work) becomes large; a very large quantum makes round robin behave like first-come first-served, so short interactive jobs wait a long time for a response.', null, '[{"point": "Gantt chart: P1 0-4, P2 4-8, P3 8-12, P1 12-16, P2 16-17, P3 17-21, P1 21-23", "marks": 3}, {"point": "Turnaround (completion - arrival): P2 = 17, P3 = 21, P1 = 23; average = 20.33 ms", "marks": 2}, {"point": "Waiting (turnaround - burst): P2 = 12, P3 = 13, P1 = 13; average = 12.67 ms", "marks": 3}, {"point": "Very small quantum: too many context switches, overhead high; very large quantum: behaves like FCFS, poor response time for short jobs", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case6', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC6Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC6Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC6Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC6Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 6: Sharing a multi-user server
A college computing centre runs a Linux server that is used by 60 students for programming practice and by the staff for the college''s results database. At the end of a term the server becomes very slow: some programs seem to be starved of the CPU, the server begins to swap heavily when many users run large programs, and twice a week two programs wait for each other and never finish (the administrator has to kill them). The administrator wants to understand the causes and choose better policies.
Data for the analysis: (i) three processes P1, P2 and P3, all arriving at time 0 in this order, need CPU bursts of 10, 5 and 8 ms, and the system uses round robin with a time quantum of 4 ms. (ii) The server uses 32-bit logical addresses, 4 KB pages and 4-byte page-table entries, a TLB with a hit ratio of 90%, a TLB lookup time of 10 ns and a memory access time of 100 ns. (iii) For the deadlock problem, there are 3 resource types with available vector (3, 3, 2) and for processes P0 to P4 the allocation and maximum matrices are: P0: allocation (0, 1, 0), maximum (7, 5, 3); P1: allocation (2, 0, 0), maximum (3, 2, 2); P2: allocation (3, 0, 2), maximum (9, 0, 2); P3: allocation (2, 1, 1), maximum (2, 2, 2); P4: allocation (0, 0, 2), maximum (4, 3, 3).

Calculate the number of pages in a logical address space, the size of a single-level page table for one process, and the effective memory access time with the TLB (a TLB miss needs one extra memory access to read the page table). Why does the server begin to swap heavily, and what is thrashing? Suggest how to reduce it. (20 marks)', 'A 4 KB page has 12 offset bits, so a 32-bit logical address has 32 - 12 = 20 bits of page number, which means 2^20 = 1,048,576 pages. A single-level page table needs one entry per page: 1,048,576 x 4 bytes = 4 MB for every process, which is too much to keep for 60 users; so a two-level (hierarchical) page table, in which only the used parts are allocated, or an inverted page table is used. Effective access time with the TLB: on a hit (90%) the time is 10 + 100 = 110 ns; on a miss (10%) it is 10 + 100 (page table) + 100 (data) = 210 ns. EAT = 0.9 x 110 + 0.1 x 210 = 120 ns.
Swapping and thrashing: when the total memory needed by the running programs is bigger than the RAM, the operating system moves pages to the disk and brings them back when needed. If the memory given to a process is less than its working set (the pages it uses regularly), it faults all the time; the processes spend nearly all their time waiting for the disk, so the CPU utilisation falls even though the load is high. This is thrashing. It can be reduced by adding RAM, limiting the memory and number of processes each user can run (quotas and a limit on active users), suspending some processes so that the others have their full working sets, and using a faster disk for swap.', null, '[{"point": "Page offset = 12 bits; page number = 32 - 12 = 20 bits; pages = 2^20 = 1,048,576", "marks": 4}, {"point": "Page table size = 1,048,576 x 4 bytes = 4 MB per process; so multi-level paging or an inverted table is used", "marks": 4}, {"point": "EAT = 0.9 x (10 + 100) + 0.1 x (10 + 2 x 100) = 120 ns", "marks": 4}, {"point": "Swapping: total memory demand of processes exceeds RAM, pages are moved to disk; thrashing: processes spend more time paging than executing, CPU use falls, because working sets do not fit in memory", "marks": 5}, {"point": "Remedies: more RAM, limit number of active users/ memory per user (ulimit/ quotas), working-set based allocation/ local replacement, load control/ suspend processes, faster disk/ SSD", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case6', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC6Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC6Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC6Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC6Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 6: Sharing a multi-user server
A college computing centre runs a Linux server that is used by 60 students for programming practice and by the staff for the college''s results database. At the end of a term the server becomes very slow: some programs seem to be starved of the CPU, the server begins to swap heavily when many users run large programs, and twice a week two programs wait for each other and never finish (the administrator has to kill them). The administrator wants to understand the causes and choose better policies.
Data for the analysis: (i) three processes P1, P2 and P3, all arriving at time 0 in this order, need CPU bursts of 10, 5 and 8 ms, and the system uses round robin with a time quantum of 4 ms. (ii) The server uses 32-bit logical addresses, 4 KB pages and 4-byte page-table entries, a TLB with a hit ratio of 90%, a TLB lookup time of 10 ns and a memory access time of 100 ns. (iii) For the deadlock problem, there are 3 resource types with available vector (3, 3, 2) and for processes P0 to P4 the allocation and maximum matrices are: P0: allocation (0, 1, 0), maximum (7, 5, 3); P1: allocation (2, 0, 0), maximum (3, 2, 2); P2: allocation (3, 0, 2), maximum (9, 0, 2); P3: allocation (2, 1, 1), maximum (2, 2, 2); P4: allocation (0, 0, 2), maximum (4, 3, 3).

(i) State the conditions necessary for deadlock. (ii) Using the data given, calculate the need matrix and use the Banker''s algorithm to decide whether the system is in a safe state, giving a safe sequence if one exists. (iii) Decide whether a request by P1 for (1, 0, 2) can be granted at once. (iv) Write the pseudo-code for a producer and a consumer sharing a bounded buffer using semaphores. (20 marks)', '(i) Deadlock needs all four conditions together: mutual exclusion (a resource is held by one process at a time), hold and wait (a process holds resources while waiting for more), no pre-emption (resources cannot be taken away) and circular wait (a cycle of processes each waiting for a resource held by the next).
(ii) Need = Maximum - Allocation: P0 (7, 4, 3); P1 (1, 2, 2); P2 (6, 0, 0); P3 (0, 1, 1); P4 (4, 3, 1). Banker''s algorithm: work = Available = (3, 3, 2). P1 needs (1, 2, 2), which is at most work, so P1 can finish; work becomes (3, 3, 2) + (2, 0, 0) = (5, 3, 2). Continuing in the same way (a process whose need is at most the work vector runs to completion and returns its allocation) the safe sequence found by a program is P1 -> P3 -> P0 -> P2 -> P4, so the state is safe.
(iii) The request (1, 0, 2) by P1 is not more than its need (1, 2, 2) and not more than the available (3, 3, 2). If it is granted, available becomes (2, 3, 0), the allocation of P1 becomes (3, 0, 2) and its need (0, 2, 0); testing again gives a safe sequence P1 -> P3 -> P0 -> P2 -> P4, so the request can be granted immediately.
(iv) Shared: buffer of N slots; semaphore empty = N (free slots), full = 0 (filled slots), mutex = 1. Producer: repeat { produce item; wait(empty); wait(mutex); put item in buffer; signal(mutex); signal(full) }. Consumer: repeat { wait(full); wait(mutex); take item from buffer; signal(mutex); signal(empty); consume item }. The order of the two waits matters: waiting on mutex before empty or full can cause a deadlock.', null, '[{"point": "(i) Mutual exclusion, hold and wait, no preemption, circular wait (all four together)", "marks": 3}, {"point": "(ii) Need = maximum - allocation: P0 (7, 4, 3); P1 (1, 2, 2); P2 (6, 0, 0); P3 (0, 1, 1); P4 (4, 3, 1)", "marks": 4}, {"point": "(ii) Safe sequence found: P1 -> P3 -> P0 -> P2 -> P4; so the state is safe", "marks": 4}, {"point": "(iii) Request (1,0,2) is within need of P1 and within available; pretend to allocate: available becomes (2, 3, 0); safe sequence still exists (P1 -> P3 -> P0 -> P2 -> P4), so it can be granted", "marks": 4}, {"point": "(iv) Semaphores empty = N, full = 0, mutex = 1; producer: wait(empty), wait(mutex), add item, signal(mutex), signal(full); consumer: wait(full), wait(mutex), remove item, signal(mutex), signal(empty)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case6', 3, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC6Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC6Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC6Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC6Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 7: A ransomware attack on an office
On Monday morning staff of a government agency found that the files on the office file server and on many computers had been renamed and could not be opened, and a message demanded payment in cryptocurrency within 3 days. The IT officer found that an employee had opened an e-mail attachment on Friday evening, that the server was running an old, unpatched operating system, that all staff could read and write all shared folders, and that the only backup was an external disk permanently connected to the server (which was also encrypted). The student results database is on a separate server that is still working but is on the same network. The head of the agency asks for a report and a plan to prevent the attack from happening again.

Describe, in the order of the incident-handling life cycle, the actions that the IT officer should take now, and say what should NOT be done. (10 marks)', 'Following the usual incident-handling life cycle (preparation, detection and analysis, containment/eradication/recovery, post-incident activity): Detection and analysis - confirm that it is ransomware, list the infected computers, find how it entered (the e-mail attachment opened on Friday), and write down times and observations as evidence. Containment - immediately disconnect the infected computers and the file server from the network by taking out cables or disabling Wi-Fi, isolate the results database from the network and check it, disable the affected user accounts and change administrator passwords, and stop any copying of backups to infected disks. Eradication and recovery - remove the malware and rebuild the affected machines from clean installation media, patch the systems, restore data from a clean backup and reconnect step by step while watching for new infections. Post-incident - report to the head of the agency and to the national computer incident response team, review what failed and update the plan and training. What should not be done: do not pay the ransom without advice from the authorities because payment does not guarantee recovery and encourages attackers; do not restore from an infected backup; and do not delete evidence.', null, '[{"point": "Preparation (already lacking) and Detection and analysis: confirm scope, identify the infected machines and the entry point (e-mail), note times, collect evidence", "marks": 3}, {"point": "Containment: disconnect infected computers and the server from the network (unplug cable/ switch off Wi-Fi), do not shut off to lose memory evidence if forensic work is needed; isolate the results database, change passwords", "marks": 3}, {"point": "Eradication and recovery: identify and remove malware, rebuild systems from clean installations, restore data from clean backups, patch, then reconnect gradually with monitoring", "marks": 2}, {"point": "Post-incident: report to the agency head and the national incident response team, lessons learned; do not pay the ransom without advice (no guarantee), do not use infected backups", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: NIST SP 800-61 Rev. 2, Computer Security Incident Handling Guide (preparation; detection and analysis; containment, eradication and recovery; post-incident activity) https://csrc.nist.gov/pubs/sp/800/61/r2/final (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case7', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC7Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC7Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC7Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC7Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 7: A ransomware attack on an office
On Monday morning staff of a government agency found that the files on the office file server and on many computers had been renamed and could not be opened, and a message demanded payment in cryptocurrency within 3 days. The IT officer found that an employee had opened an e-mail attachment on Friday evening, that the server was running an old, unpatched operating system, that all staff could read and write all shared folders, and that the only backup was an external disk permanently connected to the server (which was also encrypted). The student results database is on a separate server that is still working but is on the same network. The head of the agency asks for a report and a plan to prevent the attack from happening again.

Prepare a risk assessment using the table of assets with likelihood (L) and impact (I) scores out of 5: Student results database: L = 4, I = 5; Office file server (documents): L = 4, I = 4; Public website: L = 3, I = 3; Staff e-mail: L = 4, I = 3; Library catalogue PC: L = 2, I = 2. Calculate the risk score (L x I) of each, rank the assets and propose two controls for each of the three highest risks. (20 marks)', 'Risk score = likelihood x impact. Student results database: 4 x 5 = 20; Office file server (documents): 4 x 4 = 16; Public website: 3 x 3 = 9; Staff e-mail: 4 x 3 = 12; Library catalogue PC: 2 x 2 = 4. Ranking from highest: Student results database (20), Office file server (documents) (16), Staff e-mail (12), Public website (9), Library catalogue PC (4). Controls for the top three. (1) Student results database (score 20): keep it on a separate network segment behind a firewall, give access only to the staff who need it (least privilege) with multi-factor authentication, take regular backups that are stored offline or cannot be changed by the server, and patch the server. (2) Office file server (score 16): update the operating system and applications, set read-write rights by group so that staff can change only their own folders, install endpoint protection that blocks ransomware behaviour, and disable macros from e-mail. (3) The staff e-mail (score 12), which is the way in for the attack: filter attachments and links, train staff to recognise phishing and report it, and require multi-factor authentication. For each risk the head of the agency decides whether to reduce, transfer, avoid or accept it, names an owner and a review date.', null, '[{"point": "Risk scores: Student results database = 4 x 5 = 20; Office file server (documents) = 4 x 4 = 16; Public website = 3 x 3 = 9; Staff e-mail = 4 x 3 = 12; Library catalogue PC = 2 x 2 = 4", "marks": 6}, {"point": "Ranking: Student results database (20) > Office file server (documents) (16) > Staff e-mail (12) > Public website (9) > Library catalogue PC (4)", "marks": 4}, {"point": "Controls for the top three: results DB - offline/ immutable backups, network segmentation, least privilege; file server - patching, restricted shares, endpoint protection; e-mail/ website - filtering of attachments, awareness training, MFA", "marks": 8}, {"point": "Acceptance/ treatment decision with owner and review date", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: NIST SP 800-61 Rev. 2, Computer Security Incident Handling Guide (preparation; detection and analysis; containment, eradication and recovery; post-incident activity) https://csrc.nist.gov/pubs/sp/800/61/r2/final (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case7', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC7Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC7Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC7Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC7Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 7: A ransomware attack on an office
On Monday morning staff of a government agency found that the files on the office file server and on many computers had been renamed and could not be opened, and a message demanded payment in cryptocurrency within 3 days. The IT officer found that an employee had opened an e-mail attachment on Friday evening, that the server was running an old, unpatched operating system, that all staff could read and write all shared folders, and that the only backup was an external disk permanently connected to the server (which was also encrypted). The student results database is on a separate server that is still working but is on the same network. The head of the agency asks for a report and a plan to prevent the attack from happening again.

Design a backup and recovery plan with a recovery point objective (RPO) of 24 hours and a recovery time objective (RTO) of 8 hours for the file server. The server holds 500 GB; a full backup is taken every Sunday, an incremental backup (about 5% of the data changes daily) on the other six days, and 4 weeks of backups are kept. Calculate the storage needed and explain the ''3-2-1'' rule and how the plan resists ransomware. (20 marks)', 'RPO is the largest amount of data (measured as time) that the office can afford to lose; with an RPO of 24 hours, a backup is needed at least once a day. RTO is the longest time that the service can be down; an RTO of 8 hours means that the restore procedure must be tested to show that the 500 GB can be recovered and the server working within that time. Storage: each daily incremental backup is about 5% of 500 GB = 25 GB. One week = one full backup + six incrementals = 500 + 6 x 25 = 650 GB. Keeping 4 weeks needs 4 x 650 = 2,600 GB, about 2.6 TB (before compression). The 3-2-1 rule means keeping at least three copies of the data (the live copy and two backups), on two different kinds of media (for example the server disk and a backup appliance or tape), with one copy kept in a different place, away from the office. To resist ransomware the plan keeps one copy offline or in a form that cannot be changed or deleted for a set period (immutable), uses a backup account whose password is not shared with ordinary administrator accounts, never leaves the backup disk permanently connected to the server (the cause of the loss in this case), and tests a full restore every quarter to prove that the RTO can be met and that the backups are clean.', null, '[{"point": "Meaning: RPO = the maximum acceptable loss of data measured in time (24 hours means backup at least daily); RTO = the maximum acceptable time to restore the service (8 hours)", "marks": 4}, {"point": "Storage: incremental = 5% of 500 = 25 GB a day; one week = 500 + 6 x 25 = 650 GB; 4 weeks = 2,600 GB (about 2.6 TB)", "marks": 6}, {"point": "3-2-1 rule: three copies of data, on two different media, one copy off-site (and preferably one offline/ immutable)", "marks": 4}, {"point": "Ransomware resistance: offline or immutable copy, separate credentials for backup system, backups not permanently connected, regular restore tests, monitoring; RTO test shows restore time within 8 hours", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: NIST SP 800-61 Rev. 2, Computer Security Incident Handling Guide (preparation; detection and analysis; containment, eradication and recovery; post-incident activity) https://csrc.nist.gov/pubs/sp/800/61/r2/final (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case7', 3, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC7Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC7Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC7Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC7Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 8: Reading and improving a booking program
A tour operator''s trainee wrote the following Python program to find the total number of rooms booked in a hotel and the hotel with the most room bookings. Each record is (hotel name, rooms booked). The operator now has about 100 000 records per month, and the program takes a very long time.
def count_bookings(records, hotel):
    n = 0
    for r in records:
        if r[0] == hotel:
            n += r[1]
    return n

def busiest(records):
    best, best_n = None, -1
    for r in records:
        total = 0
        for s in records:
            if s[0] == r[0]:
                total += s[1]
        if total > best_n:
            best, best_n = r[0], total
    return best, best_n

bookings = [("Paro", 3), ("Bumthang", 5), ("Paro", 4), ("Punakha", 2), ("Bumthang", 1)]
print(count_bookings(bookings, "Paro"))
print(busiest(bookings))

Trace the program and write the output. Explain what each function does. (10 marks)', 'The program was run with Python 3 and printed:
7
(''Paro'', 7)
Explanation: count_bookings(bookings, ''Paro'') adds the second field of every record whose hotel is Paro: 3 + 4 = 7. busiest() takes each record in turn and computes the total for that record''s hotel by scanning the whole list again: Paro = 7, Bumthang = 6, Punakha = 2; the largest total is kept, so it returns (''Paro'', 7). If two hotels tie, the first one found keeps the lead, because the test is a strict ''greater than''.', null, '[{"point": "Output line 1: 7 (Paro: 3 + 4 = 7) (3 marks)", "marks": 3}, {"point": "Output line 2: (''Paro'', 7) (Bumthang 5 + 1 = 6; Paro 7; Punakha 2; Paro has the highest total) (3 marks)", "marks": 3}, {"point": "count_bookings: sums the rooms booked for one hotel by one pass over the list (2 marks)", "marks": 2}, {"point": "busiest: for each record, re-adds all records of the same hotel (nested loops) and keeps the largest total; returns (hotel, total) (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case8', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC8Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC8Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC8Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC8Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 8: Reading and improving a booking program
A tour operator''s trainee wrote the following Python program to find the total number of rooms booked in a hotel and the hotel with the most room bookings. Each record is (hotel name, rooms booked). The operator now has about 100 000 records per month, and the program takes a very long time.
def count_bookings(records, hotel):
    n = 0
    for r in records:
        if r[0] == hotel:
            n += r[1]
    return n

def busiest(records):
    best, best_n = None, -1
    for r in records:
        total = 0
        for s in records:
            if s[0] == r[0]:
                total += s[1]
        if total > best_n:
            best, best_n = r[0], total
    return best, best_n

bookings = [("Paro", 3), ("Bumthang", 5), ("Paro", 4), ("Punakha", 2), ("Bumthang", 1)]
print(count_bookings(bookings, "Paro"))
print(busiest(bookings))

Find the time complexity of count_bookings and of busiest in terms of the number of records n. Estimate the number of basic steps for n = 100,000 and explain why the program is slow. Rewrite busiest so that it runs in O(n) time using a dictionary, and show that your version gives the same answer for the data. (20 marks)', 'count_bookings has one loop that visits each record once, so its time is O(n). busiest has a loop inside a loop; for every record (n times) it scans all n records, so the number of steps is about n x n and the time is O(n^2). For n = 100,000 this is 10,000,000,000 comparisons, about ten billion, while one pass over the list takes only 100,000 steps; this is why the program takes so long.
Improved version (one pass, with a dictionary that keeps the total of each hotel):
def busiest(records):
    totals = {}
    for hotel, rooms in records:
        totals[hotel] = totals.get(hotel, 0) + rooms
    return max(totals.items(), key=lambda kv: kv[1])
The loop visits each record once and a dictionary update takes constant time on average, so the time is O(n) and the extra space is O(h) for the h different hotels. For the data above the new version gives (''Paro'', 7), the same as the original program (the original returns the first hotel in the case of a tie; the new max also returns the first one inserted).', null, '[{"point": "count_bookings: one loop, O(n); busiest: nested loops over the same list, O(n^2)", "marks": 5}, {"point": "For n = 100,000: n^2 = 10,000,000,000 comparisons (10 billion) for busiest against 100,000 for a single pass; so the program takes very long", "marks": 4}, {"point": "Improved code: totals = {}; for hotel, rooms in records: totals[hotel] = totals.get(hotel, 0) + rooms; return max(totals.items(), key=lambda kv: kv[1])", "marks": 6}, {"point": "Complexity O(n) time and O(h) extra space (h = number of hotels); result for the data = (''Paro'', 7) same as the original", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case8', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC8Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC8Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC8Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC8Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 8: Reading and improving a booking program
A tour operator''s trainee wrote the following Python program to find the total number of rooms booked in a hotel and the hotel with the most room bookings. Each record is (hotel name, rooms booked). The operator now has about 100 000 records per month, and the program takes a very long time.
def count_bookings(records, hotel):
    n = 0
    for r in records:
        if r[0] == hotel:
            n += r[1]
    return n

def busiest(records):
    best, best_n = None, -1
    for r in records:
        total = 0
        for s in records:
            if s[0] == r[0]:
                total += s[1]
        if total > best_n:
            best, best_n = r[0], total
    return best, best_n

bookings = [("Paro", 3), ("Bumthang", 5), ("Paro", 4), ("Punakha", 2), ("Bumthang", 1)]
print(count_bookings(bookings, "Paro"))
print(busiest(bookings))

Discuss how you would test the improved program (give five test cases, including special cases), how you would handle bad data such as a negative number of rooms or a missing hotel name, and how you would store the records so that the monthly totals are available without reading all the records again. (20 marks)', 'Test cases: (1) the data in the question, expecting (''Paro'', 7); (2) an empty list - the function should not crash (max of an empty dictionary raises an error, so the code should return None or a message); (3) a single record; (4) two hotels with equal totals, to confirm the rule used for ties; (5) names written with different capitals or spaces (for example ''paro '' and ''Paro''), which should be treated as one hotel after cleaning; (6) a very large generated list to confirm that the running time is acceptable; (7) zero or negative room numbers. Bad data: the data should be checked when it is entered: the hotel name must be non-empty and from the list of known hotels, rooms must be a positive whole number; invalid records are rejected or written to an error log, not silently added, and exceptions are handled so that one bad record does not stop the whole run. Storage: instead of reading a file with 100 000 records every time, store the bookings in a database table such as booking(booking_id, hotel_id, booking_date, rooms), with an index on hotel_id and date, and get the answer by SQL: SELECT hotel_id, SUM(rooms) AS total FROM booking WHERE booking_date BETWEEN ... GROUP BY hotel_id ORDER BY total DESC LIMIT 1; a summary table of monthly totals can be updated with each booking, or by a nightly job. The code should be kept under version control, with comments and a code review by a colleague.', null, '[{"point": "Test cases: normal data; empty list; one record; tie between two hotels; a hotel name with different capital letters/ spaces; large data for time; negative or zero rooms", "marks": 6}, {"point": "Bad data: validate when records enter (rooms must be positive integers, hotel non-empty from a list of known hotels), reject or log errors, do not crash (exceptions), clean names (strip, case)", "marks": 6}, {"point": "Storage: a database table booking(hotel_id, month, rooms) with an index; summary table of monthly totals updated with each booking or by a scheduled job; SQL: SELECT hotel, SUM(rooms) ... GROUP BY hotel ORDER BY 2 DESC LIMIT 1", "marks": 6}, {"point": "Documentation and version control/ code review", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case8', 3, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC8Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC8Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC8Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC8Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 9: A data warehouse for an electricity utility
An electricity distribution utility keeps monthly meter readings and bills for each customer in its billing system (an operational database). Managers ask questions such as ''How many units were used in each district this quarter, by customer type?'' and ''How is demand growing from year to year?'', and the billing database becomes slow when these reports are run. The utility decides to build a data warehouse. The warehouse will hold the facts of electricity use (units in kWh and amount billed in ngultrum) for each district, month and customer type (household or commercial). A small sample of the warehouse (first quarter) is: dimension tables dim_district(district_id, district, region), dim_month(month_id, month, quarter), dim_cust(type_id, ctype) and fact table fact_usage(district_id, month_id, type_id, units_kwh, amount_nu). Yearly total demand (GWh) of the utility for five years: 2020: 118; 2021: 126; 2022: 133; 2023: 142; 2024: 149.

Explain why the utility needs a data warehouse and not just reports from the billing database. Draw (describe) the star schema of the sample, naming the fact and dimension tables, the keys and the measures, and say what ETL means for this project. (10 marks)', 'The billing database is designed for online transaction processing: thousands of small, fast updates such as bills and payments. Reports that scan years of data for all customers compete for the same resources and make billing slow. A data warehouse is a separate store, organised by subject (electricity use), integrating data from several systems, keeping history over time and not changed by daily transactions, with a structure suited to analytical queries (OLAP). Star schema: the central fact table fact_usage holds one row for each district, month and customer type with the measures units_kwh and amount_nu, which can be added up; its foreign keys district_id, month_id and type_id point to the dimension tables dim_district (district, region), dim_month (month, quarter) and dim_cust (customer type). Queries join the fact table to the dimensions and group by dimension attributes. ETL stands for extract, transform and load: data are extracted from the billing and meter systems, transformed (cleaned, duplicates and wrong readings removed, codes and units made consistent, and summarised to the level of the warehouse), and loaded into the warehouse at a scheduled time, usually at night.', null, '[{"point": "Reason: billing database is for fast transactions (OLTP), many small updates; analysis over history needs scanning many rows and slows billing; warehouse is subject-oriented, integrated, time-variant, non-volatile and structured for OLAP queries", "marks": 4}, {"point": "Star schema: fact_usage in the centre with foreign keys district_id, month_id, type_id to three dimension tables; measures units_kwh, amount_nu (additive)", "marks": 3}, {"point": "ETL: extract from billing and meter systems, transform (clean, remove duplicates, convert codes, check units, aggregate) and load into the warehouse on a schedule", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case9', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC9Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC9Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC9Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC9Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 9: A data warehouse for an electricity utility
An electricity distribution utility keeps monthly meter readings and bills for each customer in its billing system (an operational database). Managers ask questions such as ''How many units were used in each district this quarter, by customer type?'' and ''How is demand growing from year to year?'', and the billing database becomes slow when these reports are run. The utility decides to build a data warehouse. The warehouse will hold the facts of electricity use (units in kWh and amount billed in ngultrum) for each district, month and customer type (household or commercial). A small sample of the warehouse (first quarter) is: dimension tables dim_district(district_id, district, region), dim_month(month_id, month, quarter), dim_cust(type_id, ctype) and fact table fact_usage(district_id, month_id, type_id, units_kwh, amount_nu). Yearly total demand (GWh) of the utility for five years: 2020: 118; 2021: 126; 2022: 133; 2023: 142; 2024: 149.

Write SQL queries for (i) total units and amount by district, highest units first, (ii) total units by region and customer type, and (iii) the average tariff (amount per unit) of each district with more than 20 000 kWh in total. Show the results that your queries give for the sample data. (20 marks)', 'The queries were run on the sample data in SQLite.
(i) SELECT d.district, SUM(f.units_kwh) AS units, SUM(f.amount_nu) AS amount FROM fact_usage f JOIN dim_district d ON d.district_id = f.district_id GROUP BY d.district_id, d.district ORDER BY units DESC; Result: Thimphu: 118500 kWh, Nu 567,000; Paro: 43700 kWh, Nu 205,400; Mongar: 28300 kWh, Nu 119,200.
(ii) SELECT d.region, c.ctype, SUM(f.units_kwh) FROM fact_usage f JOIN dim_district d ON d.district_id = f.district_id JOIN dim_cust c ON c.type_id = f.type_id GROUP BY d.region, c.ctype ORDER BY d.region, c.ctype; Result: East Commercial: 2000 kWh; East Household: 26300 kWh; West Commercial: 41200 kWh; West Household: 121000 kWh.
(iii) SELECT d.district, ROUND(SUM(f.amount_nu) * 1.0 / SUM(f.units_kwh), 2) AS tariff FROM fact_usage f JOIN dim_district d ON d.district_id = f.district_id GROUP BY d.district_id, d.district HAVING SUM(f.units_kwh) > 20000 ORDER BY tariff DESC; Result: Thimphu: Nu 4.78 per kWh; Paro: Nu 4.7 per kWh; Mongar: Nu 4.21 per kWh. HAVING is used because the condition is on an aggregate (a total) that exists only after grouping; the sums are divided as totals, not by averaging the monthly rates, so that large months count more.', null, '[{"point": "(i) SELECT d.district, SUM(f.units_kwh), SUM(f.amount_nu) FROM fact_usage f JOIN dim_district d ... GROUP BY d.district_id ORDER BY 2 DESC; result: Thimphu: 118500 kWh, Nu 567,000; Paro: 43700 kWh, Nu 205,400; Mongar: 28300 kWh, Nu 119,200", "marks": 7}, {"point": "(ii) join to dim_district and dim_cust, GROUP BY region, ctype; result: East Commercial: 2000 kWh; East Household: 26300 kWh; West Commercial: 41200 kWh; West Household: 121000 kWh", "marks": 7}, {"point": "(iii) SUM(amount)/SUM(units) with HAVING SUM(units) > 20000; result: Thimphu: 4.78 Nu/kWh; Paro: 4.7 Nu/kWh; Mongar: 4.21 Nu/kWh", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case9', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC9Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC9Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC9Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC9Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 9: A data warehouse for an electricity utility
An electricity distribution utility keeps monthly meter readings and bills for each customer in its billing system (an operational database). Managers ask questions such as ''How many units were used in each district this quarter, by customer type?'' and ''How is demand growing from year to year?'', and the billing database becomes slow when these reports are run. The utility decides to build a data warehouse. The warehouse will hold the facts of electricity use (units in kWh and amount billed in ngultrum) for each district, month and customer type (household or commercial). A small sample of the warehouse (first quarter) is: dimension tables dim_district(district_id, district, region), dim_month(month_id, month, quarter), dim_cust(type_id, ctype) and fact table fact_usage(district_id, month_id, type_id, units_kwh, amount_nu). Yearly total demand (GWh) of the utility for five years: 2020: 118; 2021: 126; 2022: 133; 2023: 142; 2024: 149.

Use the yearly demand data to fit a straight line (least squares) of demand against the year (x = year - 2020), forecast the demand for 2025, and calculate R^2. Discuss the limits of the forecast and four data-quality problems that the ETL must handle. (20 marks)', 'Let x = year - 2020 (0 to 4) and y = demand. Mean x = 2.0, mean y = 133.6. Slope = sum of (x - mean x)(y - mean y) / sum of (x - mean x)^2 = 7.80 GWh per year; intercept = mean y - slope x mean x = 118.00. The line is y = 118.00 + 7.80x. Forecast for 2025 (x = 5): 118.00 + 7.80 x 5 = 157.0 GWh. The residuals are +0.00, +0.20, -0.60, +0.60, -0.20, so SSE = 0.80, SST = 609.2 and R^2 = 1 - SSE/SST = 0.9987: the straight line explains almost all of the variation in these five points. Limits: five points are few; the method assumes that growth continues at the same rate, and does not know about new industries, weather, changes in tariff or power cuts, so the forecast should be given as a range and revised every year. Data-quality problems that the ETL must handle: missing or estimated meter readings (rules to flag and estimate them); duplicate customers or duplicate billing records (matching keys); different codes or units in different systems (conversion tables); wrong or late dates; and totals that do not agree with the billing system, which are found by reconciling the warehouse totals with the billing totals after each load.', null, '[{"point": "Mean x = 2.0, mean y = 133.6; slope = 7.80 GWh a year; intercept = 118.00", "marks": 6}, {"point": "Forecast for 2025 (x = 5) = 118.00 + 7.80 x 5 = 157.0 GWh", "marks": 3}, {"point": "R^2 = 1 - SSE/SST = 1 - 0.80/609.2 = 0.9987", "marks": 3}, {"point": "Limits: only five points; assumes linear growth continues; ignores weather, tariff, new industries/ load shedding; give a range; update when new data come", "marks": 4}, {"point": "Data quality: missing/ estimated meter readings, duplicate customers/ records, inconsistent codes or units, wrong dates, late data; handled by validation rules, reference tables, logs and reconciliation of totals with billing", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case9', 3, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC9Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC9Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC9Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC9Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 10: Digital signatures and sign-in for an online service
A ministry plans an online portal on which citizens can apply for permits, officers can approve them with a digital signature, and the approved permit can be checked by anyone. Citizens sign in with a user name and password, but many use short passwords and some share accounts. An officer''s approval of a permit must be legally reliable and must not be changed afterwards; for example the message ''Approved: Nu 5000'' must not be changed to ''Approved: Nu 5001'' without the change being detected. The ministry also wants citizens to use their account from other government services without creating many passwords, and wants to store the passwords safely. Assume that the passwords chosen by users are random strings of 8 characters from the 62 characters a-z, A-Z and 0-9 (for the calculation).

Differentiate authentication from authorisation. Name the three factors of authentication with an example of each and explain why multi-factor authentication (MFA) is more secure. Explain in outline how single sign-on with an authorisation protocol such as OAuth 2.0/ OpenID Connect lets a citizen use one account for several services. (10 marks)', 'Authentication checks who the user is; authorisation then decides what that user may do (for example a citizen may view his own application, an officer may approve it). The three authentication factors are something the user knows (a password or PIN), something the user has (a phone that receives a one-time password, a hardware token or smart card) and something the user is (a fingerprint or face). Multi-factor authentication combines at least two different factors, so that an attacker who has guessed or stolen the password still cannot sign in without the second factor. For single sign-on, the portal sends the user to a central identity provider, where the user signs in once, perhaps with MFA; the provider returns a signed token (or a code that the portal exchanges for a token) that proves the identity and the permitted scope, and the portal trusts the token without ever seeing the password. Other government services use the same provider, so the citizen needs one account and each service can be given only the data it needs.', null, '[{"point": "Authentication: proving who you are; authorisation: deciding what an authenticated user may do (roles/ permissions)", "marks": 2}, {"point": "Factors: something you know (password/ PIN), have (phone/ token/ smart card), are (fingerprint/ face)", "marks": 3}, {"point": "MFA: needs two or more different factors, so a stolen password alone is not enough", "marks": 2}, {"point": "SSO outline: the service redirects the user to the identity provider; the user signs in once; the provider returns a signed token/ code to the service, which trusts it (no password given to the service); same session for other services", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: NIST FIPS 180-4, Secure Hash Standard (SHA-256, 256-bit digest) https://csrc.nist.gov/pubs/fips/180-4/upd1/final (search summary only)", "Source: OWASP Password Storage Cheat Sheet (salted slow hashes such as Argon2id, bcrypt) https://cheatsheetseries.owasp.org/cheatsheets/Password_Storage_Cheat_Sheet.html ; NIST SP 800-63B https://pages.nist.gov/800-63-3/sp800-63b.html (search summaries only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case10', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC10Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC10Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC10Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC10Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 10: Digital signatures and sign-in for an online service
A ministry plans an online portal on which citizens can apply for permits, officers can approve them with a digital signature, and the approved permit can be checked by anyone. Citizens sign in with a user name and password, but many use short passwords and some share accounts. An officer''s approval of a permit must be legally reliable and must not be changed afterwards; for example the message ''Approved: Nu 5000'' must not be changed to ''Approved: Nu 5001'' without the change being detected. The ministry also wants citizens to use their account from other government services without creating many passwords, and wants to store the passwords safely. Assume that the passwords chosen by users are random strings of 8 characters from the 62 characters a-z, A-Z and 0-9 (for the calculation).

Explain the steps of creating and verifying a digital signature on the approval message. Using a hash function: SHA-256 of ''Approved: Nu 5000'' is abb01eedc76e5243... and SHA-256 of ''Approved: Nu 5001'' is 1a1b60fda5f2f51a... (first 16 hexadecimal digits of each). How many of the 256 bits differ, and what property of hash functions does this show? Explain the role of the public key certificate. (20 marks)', 'Signing: the software computes a hash (message digest) of the approval message with a function such as SHA-256, which gives a fixed length of 256 bits; the digest is then signed with the officer''s private key, and the message and the signature are sent or stored together. Verification: the verifier computes the hash of the message received; using the officer''s public key, the verifier decrypts the signature to recover the digest that the officer signed; if the two digests are equal, the message has not been changed (integrity), it was signed by the owner of the private key (authenticity) and the officer cannot later deny it (non-repudiation). For the two messages, the digests are abb01eedc76e52435472625429662503d5f1e99b26a4a1e28c11df18fc957c06 and 1a1b60fda5f2f51adbb3287c393bbdc8814124729a47395cf24fe821e577e07a. Comparing the 256 bits, 130 bits differ (51%), which is about half; this shows the avalanche effect: a change of one character (5000 to 5001) changes the hash completely and unpredictably. A good hash is also one-way (the message cannot be found from the digest) and collision-resistant (it is not feasible to find two messages with the same digest), so an attacker cannot change 5000 to 5001 without the signature failing. The public key certificate, issued and signed by a trusted certifying authority, links the officer''s identity to his public key and shows its validity period; without it, an attacker could substitute his own public key and pretend to be the officer. Revoked or expired certificates are rejected.', null, '[{"point": "Signing: compute the hash (digest) of the message; encrypt/ sign the digest with the officer''s private key; send the message with the signature", "marks": 5}, {"point": "Verification: compute the hash of the received message; decrypt/ verify the signature with the officer''s public key to get the digest; the two digests must be equal; then integrity, authenticity and non-repudiation are proved", "marks": 5}, {"point": "Bits differing = 130 of 256 (51%), about half; avalanche effect: a tiny change of the input changes the output completely; also one-way, collision-resistant, fixed length (256 bits)", "marks": 5}, {"point": "Certificate: issued and signed by a trusted certifying authority; binds a public key to the identity of the officer; with validity dates and revocation, so that the verifier knows the public key is genuine", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: NIST FIPS 180-4, Secure Hash Standard (SHA-256, 256-bit digest) https://csrc.nist.gov/pubs/fips/180-4/upd1/final (search summary only)", "Source: OWASP Password Storage Cheat Sheet (salted slow hashes such as Argon2id, bcrypt) https://cheatsheetseries.owasp.org/cheatsheets/Password_Storage_Cheat_Sheet.html ; NIST SP 800-63B https://pages.nist.gov/800-63-3/sp800-63b.html (search summaries only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case10', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC10Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC10Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC10Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC10Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 10: Digital signatures and sign-in for an online service
A ministry plans an online portal on which citizens can apply for permits, officers can approve them with a digital signature, and the approved permit can be checked by anyone. Citizens sign in with a user name and password, but many use short passwords and some share accounts. An officer''s approval of a permit must be legally reliable and must not be changed afterwards; for example the message ''Approved: Nu 5000'' must not be changed to ''Approved: Nu 5001'' without the change being detected. The ministry also wants citizens to use their account from other government services without creating many passwords, and wants to store the passwords safely. Assume that the passwords chosen by users are random strings of 8 characters from the 62 characters a-z, A-Z and 0-9 (for the calculation).

Evaluate how passwords should be stored. Calculate the entropy in bits of an 8-character random password from 62 symbols and the average time to find it by brute force at 10^9 guesses per second (half the key space on average). Compare this with a random passphrase of 4 words chosen from a list of 7776 words. Explain why passwords must be stored as salted slow hashes and not as plain text or fast hashes, and list four further controls for the portal accounts. (20 marks)', 'Entropy of a random 8-character password from 62 symbols = 8 x log2(62) = 8 x 5.954 = 47.6 bits; the number of possible passwords is 62^8 = 2.183e+14. On average half of them must be tried: 2.183e+14/2 = 1.092e+14 guesses; at 10^9 guesses per second this takes 1.092e+05 seconds = 30 hours, about 1.3 days. So an attacker who has stolen a database of fast hashes could find an average random 8-character password in little more than a day. This applies only to random passwords and fast guessing; real users choose predictable passwords, which are broken far faster, and a stolen database of fast hashes can be attacked at a much higher rate than one guess per second per hash. A random passphrase of four words from a 7776-word list has 4 x log2(7776) = 51.7 bits, comparable to the 8-character password but easier to remember, and each extra word adds about 12.9 bits. Storage: a password must never be stored in plain text, because anybody who obtains the database sees all passwords; a fast hash such as plain SHA-256 is also unsuitable because attackers can try billions of guesses a second. The portal should store a salted hash made with a slow, memory-hard algorithm designed for passwords, such as Argon2id or bcrypt; the random salt, different for each user, makes identical passwords produce different hashes and defeats precomputed (rainbow) tables, while the slowness limits the guess rate of an attacker who has stolen the database. Further controls: multi-factor authentication for officers, a limit on failed attempts, rejecting passwords known to have been breached, no shared accounts, a secure password reset by verified e-mail or SMS, HTTPS for all traffic, and logging with alerts for unusual sign-ins.', null, '[{"point": "Entropy = 8 x log2(62) = 8 x 5.954 = 47.6 bits; key space = 62^8 = 2.183e+14", "marks": 5}, {"point": "Average time = 2.183e+14/2/10^9 = 1.092e+05 s = 30 hours = 1.3 days: too weak against an offline attack on fast hashes", "marks": 4}, {"point": "Passphrase 4 words = 4 x log2(7776) = 51.7 bits: about the same as the 8-character password but easier to remember; longer is stronger", "marks": 3}, {"point": "Storage: store only a salted hash from a slow (memory-hard) algorithm such as Argon2id/ bcrypt; salt prevents rainbow tables and shows equal passwords differently; slow hash limits guessing after theft of the database; plain text/ fast hash can be broken fast", "marks": 5}, {"point": "Further controls: MFA, lock-out/ rate limit, breach-password checks, no shared accounts, secure reset process, HTTPS, logging/ alerts", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: NIST FIPS 180-4, Secure Hash Standard (SHA-256, 256-bit digest) https://csrc.nist.gov/pubs/fips/180-4/upd1/final (search summary only)", "Source: OWASP Password Storage Cheat Sheet (salted slow hashes such as Argon2id, bcrypt) https://cheatsheetseries.owasp.org/cheatsheets/Password_Storage_Cheat_Sheet.html ; NIST SP 800-63B https://pages.nist.gov/800-63-3/sp800-63b.html (search summaries only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case10', 3, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC10Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC10Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC10Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC10Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 11: Managing a software project for a Dzongkhag office
A Dzongkhag administration contracts a small company to build a leave and attendance system. The project manager has listed the activities below (duration in weeks and the activities that must be finished first): A Requirements (3 weeks); B Database design (4 weeks, after A); C Interface design (5 weeks, after A); D Coding of modules (8 weeks, after B, C); E Training material (4 weeks, after C); F Testing (5 weeks, after D); G Training and deployment (3 weeks, after E, F). The system is estimated at 32 thousand lines of code (KLOC) and is of an ''organic'' type (a small team and a well understood problem). The cost of a person-month is assumed to be Nu 60,000. The manager also listed the risks with their probability and the loss if they happen: Key developer leaves (probability 0.3, loss Nu 400,000); Requirements change late (probability 0.5, loss Nu 250,000); Server delivery delayed (probability 0.2, loss Nu 150,000); Data migration errors (probability 0.4, loss Nu 200,000).

Draw (describe) the activity network, calculate the earliest and latest start and finish times of every activity, identify the critical path and the project duration, and state the slack of the activities that are not critical. (10 marks)', 'Forward pass (earliest start - earliest finish, in weeks): A 0 - 3; B 3 - 7; C 3 - 8; D 8 - 16; E 8 - 12; F 16 - 21; G 21 - 24. The project finishes at the largest earliest finish, 24 weeks. Backward pass (latest start - latest finish): A 0 - 3; B 4 - 8; C 3 - 8; D 8 - 16; E 17 - 21; F 16 - 21; G 21 - 24. Slack = latest start - earliest start. Activities with zero slack form the critical path: A - C - D - F - G, with a total of 24 weeks. The non-critical activities have slack: B Database design = 1 weeks; E Training material = 9 weeks. A delay of any critical activity delays the whole project, while the training material can slip by its slack without effect.', null, '[{"point": "Earliest start/ finish: A 0-3; B 3-7; C 3-8; D 8-16; E 8-12; F 16-21; G 21-24", "marks": 3}, {"point": "Latest start/ finish: A 0-3; B 4-8; C 3-8; D 8-16; E 17-21; F 16-21; G 21-24", "marks": 3}, {"point": "Critical path (zero slack): A - C - D - F - G; project duration = 24 weeks", "marks": 2}, {"point": "Slack: B = 1; E = 9", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Boehm, Software Engineering Economics (basic COCOMO organic mode: effort = 2.4 (KLOC)^1.05 person-months, time = 2.5 (effort)^0.38 months) as summarised at https://en.wikipedia.org/wiki/COCOMO (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case11', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC11Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC11Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC11Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC11Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 11: Managing a software project for a Dzongkhag office
A Dzongkhag administration contracts a small company to build a leave and attendance system. The project manager has listed the activities below (duration in weeks and the activities that must be finished first): A Requirements (3 weeks); B Database design (4 weeks, after A); C Interface design (5 weeks, after A); D Coding of modules (8 weeks, after B, C); E Training material (4 weeks, after C); F Testing (5 weeks, after D); G Training and deployment (3 weeks, after E, F). The system is estimated at 32 thousand lines of code (KLOC) and is of an ''organic'' type (a small team and a well understood problem). The cost of a person-month is assumed to be Nu 60,000. The manager also listed the risks with their probability and the loss if they happen: Key developer leaves (probability 0.3, loss Nu 400,000); Requirements change late (probability 0.5, loss Nu 250,000); Server delivery delayed (probability 0.2, loss Nu 150,000); Data migration errors (probability 0.4, loss Nu 200,000).

Use the basic COCOMO organic model (effort = 2.4 x (KLOC)^1.05 person-months; development time = 2.5 x (effort)^0.38 months) to estimate the effort, the development time, the average team size and the cost of the project. Comment on the result compared with the 24-week schedule above and give two limitations of COCOMO. (20 marks)', 'Effort = 2.4 x (32)^1.05 = 2.4 x 38.05 = 91.3 person-months. Development time = 2.5 x (91.3)^0.38 = 2.5 x 5.559 = 13.9 months, which is about 60 weeks. Average team size = effort/time = 91.3/13.9 = 6.6 persons. Cost = effort x cost of a person-month = 91.3 x 60,000 = Nu 5,479,866. Comment: the model says about 60 weeks of elapsed time with about 7 people, whereas the activity plan gives 24 weeks; the two should be compared and the difference explained (for example whether the plan covers the same activities and whether the people can work in parallel as the plan assumes). Limitations of basic COCOMO: the size in lines of code must be estimated at the start of the project, when it is very uncertain; and the constants come from old projects of a certain type, so they may not fit a small company, a modern language or reusable components; the basic model also ignores factors such as team experience and tool support, which the intermediate model handles with cost drivers.', null, '[{"point": "Effort = 2.4 x 32^1.05 = 91.3 person-months", "marks": 5}, {"point": "Time = 2.5 x 91.3^0.38 = 13.9 months (about 60 weeks)", "marks": 4}, {"point": "Average staff = effort/time = 6.6 persons", "marks": 3}, {"point": "Cost = 91.3 x 60,000 = Nu 5,479,866", "marks": 3}, {"point": "Comment: model time 13.9 months = 60 weeks versus 24 weeks of the plan: the plan is shorter; check assumptions, resources and overlap", "marks": 2}, {"point": "Limitations: needs a size estimate in KLOC early (hard); generic constants may not fit the organisation/ language/ tools; ignores cost drivers in the basic model", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Boehm, Software Engineering Economics (basic COCOMO organic mode: effort = 2.4 (KLOC)^1.05 person-months, time = 2.5 (effort)^0.38 months) as summarised at https://en.wikipedia.org/wiki/COCOMO (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case11', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC11Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC11Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC11Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC11Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 11: Managing a software project for a Dzongkhag office
A Dzongkhag administration contracts a small company to build a leave and attendance system. The project manager has listed the activities below (duration in weeks and the activities that must be finished first): A Requirements (3 weeks); B Database design (4 weeks, after A); C Interface design (5 weeks, after A); D Coding of modules (8 weeks, after B, C); E Training material (4 weeks, after C); F Testing (5 weeks, after D); G Training and deployment (3 weeks, after E, F). The system is estimated at 32 thousand lines of code (KLOC) and is of an ''organic'' type (a small team and a well understood problem). The cost of a person-month is assumed to be Nu 60,000. The manager also listed the risks with their probability and the loss if they happen: Key developer leaves (probability 0.3, loss Nu 400,000); Requirements change late (probability 0.5, loss Nu 250,000); Server delivery delayed (probability 0.2, loss Nu 150,000); Data migration errors (probability 0.4, loss Nu 200,000).

Calculate the risk exposure (probability x loss) of each risk and the total, rank the risks and give a mitigation for each of the two largest. Then compare an agile approach with the waterfall model for this project, and state three practices of configuration management and quality assurance that the manager should follow. (20 marks)', 'Risk exposure = probability x loss: Key developer leaves: 0.3 x 400,000 = Nu 120,000; Requirements change late: 0.5 x 250,000 = Nu 125,000; Server delivery delayed: 0.2 x 150,000 = Nu 30,000; Data migration errors: 0.4 x 200,000 = Nu 80,000. Total expected loss = Nu 355,000. Ranking: Requirements change late (Nu 125,000), Key developer leaves (Nu 120,000), Data migration errors (Nu 80,000), Server delivery delayed (Nu 30,000). Mitigation for the largest two: late requirement changes - build a prototype early, get the user to sign off each part, use a formal change-control process that assesses the effect on time and cost, and work in short iterations; key developer leaves - document the work, share knowledge between two or more team members and cross-train. Agile or waterfall: because office staff are likely to change their minds about leave and attendance rules once they see a working system, an agile approach with short iterations, early demonstrations and user feedback fits better; waterfall is suitable when requirements are fixed in advance, when detailed documentation and formal approval at each stage are needed, as for a contract with a fixed price. A mixed approach (a fixed overall plan with iterative development inside it) is often chosen in government contracts. Configuration management and quality assurance: keep all code and documents in a version-control system with baselines for each release; use a change control process for all changes; hold code reviews and test-plan reviews; track defects until they are closed; and hold regular project reviews with the Dzongkhag administration.', null, '[{"point": "Exposure: Key developer leaves = 0.3 x 400,000 = Nu 120,000; Requirements change late = 0.5 x 250,000 = Nu 125,000; Server delivery delayed = 0.2 x 150,000 = Nu 30,000; Data migration errors = 0.4 x 200,000 = Nu 80,000; total = Nu 355,000", "marks": 5}, {"point": "Ranking: Requirements change late > Key developer leaves > Data migration errors > Server delivery delayed", "marks": 2}, {"point": "Mitigation for top two: e.g. requirements - prototype, change control, short sprints; data migration - trial migration, validation checks (or key developer - documentation, pair work, cross-training)", "marks": 4}, {"point": "Agile vs waterfall: agile - changing requirements, early feedback, user involvement; waterfall - fixed scope, documentation, formal approval; choice with reasons", "marks": 4}, {"point": "Configuration management and QA: version control, change control board, baseline releases, code reviews/ inspections, test plan, defect tracking, regular reviews", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Boehm, Software Engineering Economics (basic COCOMO organic mode: effort = 2.4 (KLOC)^1.05 person-months, time = 2.5 (effort)^0.38 months) as summarised at https://en.wikipedia.org/wiki/COCOMO (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case11', 3, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC11Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC11Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC11Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC11Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 12: A ticket counter for a tourist site
A tourist site wants a simple electronic ticket counter built from digital logic. A visitor presses buttons to select the ticket type; a counter shows the visitor''s turn number on a display; and the site keeps a record of tickets in a small memory. The design team must (i) design the ''allow entry'' logic, (ii) design the turn counter, and (iii) size the memory.
(i) The gate opens (output G = 1) when at least two of the three conditions are true: P (a valid ticket is scanned), T (the time is within opening hours) and S (the staff switch is on). (ii) The turn counter counts 0, 1, 2, 3, 4, 5 and then returns to 0, driven by a clock with a pulse for each visitor, using three D flip-flops with outputs Q2 Q1 Q0 (Q2 is the most significant bit). (iii) Each ticket record has 8 bits; the memory is built from chips of 4K x 8 bits (4096 locations of 8 bits) and the controller needs 16K x 16 bits.

Write the truth table of G, obtain the minimal Boolean expression using a Karnaugh map, and draw (describe) the circuit using AND and OR gates. How many gates are needed? (10 marks)', 'Truth table (P T S -> G): 000 -> 0; 001 -> 0; 010 -> 0; 011 -> 1; 100 -> 0; 101 -> 1; 110 -> 1; 111 -> 1. So G = sum of minterms m(3, 5, 6, 7). On a three-variable Karnaugh map the ones can be grouped in three pairs: minterms 6 and 7 (P = 1, T = 1) give PT; minterms 5 and 7 (P = 1, S = 1) give PS; and minterms 3 and 7 (T = 1, S = 1) give TS. The minimal expression is G = PT + PS + TS, which is the majority function (true when at least two inputs are true). Circuit: three 2-input AND gates (P and T, P and S, T and S) whose outputs go to one 3-input OR gate, so 4 gates are needed.', null, '[{"point": "Truth table: G = 1 for PTS = 011, 101, 110, 111 (minterms 3, 5, 6, 7) and 0 for the other four rows (0, 1, 2, 4)", "marks": 3}, {"point": "K-map: three groups of two: (P, T), (P, S) and (T, S)", "marks": 3}, {"point": "Minimal expression: G = PT + PS + TS (majority function)", "marks": 2}, {"point": "Circuit: three 2-input AND gates and one 3-input OR gate = 4 gates", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case12', 1, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC12Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC12Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC12Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC12Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 12: A ticket counter for a tourist site
A tourist site wants a simple electronic ticket counter built from digital logic. A visitor presses buttons to select the ticket type; a counter shows the visitor''s turn number on a display; and the site keeps a record of tickets in a small memory. The design team must (i) design the ''allow entry'' logic, (ii) design the turn counter, and (iii) size the memory.
(i) The gate opens (output G = 1) when at least two of the three conditions are true: P (a valid ticket is scanned), T (the time is within opening hours) and S (the staff switch is on). (ii) The turn counter counts 0, 1, 2, 3, 4, 5 and then returns to 0, driven by a clock with a pulse for each visitor, using three D flip-flops with outputs Q2 Q1 Q0 (Q2 is the most significant bit). (iii) Each ticket record has 8 bits; the memory is built from chips of 4K x 8 bits (4096 locations of 8 bits) and the controller needs 16K x 16 bits.

Design the modulo-6 counter with D flip-flops: draw the state table with present and next states, derive the input equations D2, D1 and D0 (using the unused states 6 and 7 as don''t-cares), and say what happens if the counter powers up in an unused state. (20 marks)', 'State table (present state Q2Q1Q0 -> next state): 000 -> 001, 001 -> 010, 010 -> 011, 011 -> 100, 100 -> 101, 101 -> 000. States 110 and 111 are not used. D0: the least significant bit toggles at every clock: D0 = Q0''. D1: the next Q1 is 1 only when the present state is 001 or 010, which is Q1 xor Q0 when Q2 = 0, and 0 when Q2 = 1 (states 100 and 101), so D1 = Q2'' (Q1 xor Q0). D2: the next Q2 is 1 when the present state is 011 or 100; using the don''t-cares 110 and 111 to form larger groups on the Karnaugh map, D2 = Q2 Q0'' + Q1 Q0. A program tested these equations for all six states and each gave the correct next state. If the counter powers up in an unused state, the equations take 110 to 101 and 111 to 100, both valid states, so the counter corrects itself; a reset at power-on to 000 is still good practice.', null, '[{"point": "State table (Q2Q1Q0 -> next): 000 -> 001, 001 -> 010, 010 -> 011, 011 -> 100, 100 -> 101, 101 -> 000; states 110, 111 unused", "marks": 6}, {"point": "D0 = Q0'' (toggles every clock)", "marks": 3}, {"point": "D1 = Q2'' (Q1 xor Q0): the next Q1 is 1 only for present states 001 and 010", "marks": 4}, {"point": "D2 = Q2 Q0'' + Q1 Q0: the next Q2 is 1 for present states 011 and 100 (states 110, 111 as don''t-cares)", "marks": 4}, {"point": "Unused states: with these equations 110 goes to 101 and 111 goes to 100, both valid states, so the counter is self-starting (check by simulation)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case12', 2, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC12Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC12Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC12Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC12Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 12: A ticket counter for a tourist site
A tourist site wants a simple electronic ticket counter built from digital logic. A visitor presses buttons to select the ticket type; a counter shows the visitor''s turn number on a display; and the site keeps a record of tickets in a small memory. The design team must (i) design the ''allow entry'' logic, (ii) design the turn counter, and (iii) size the memory.
(i) The gate opens (output G = 1) when at least two of the three conditions are true: P (a valid ticket is scanned), T (the time is within opening hours) and S (the staff switch is on). (ii) The turn counter counts 0, 1, 2, 3, 4, 5 and then returns to 0, driven by a clock with a pulse for each visitor, using three D flip-flops with outputs Q2 Q1 Q0 (Q2 is the most significant bit). (iii) Each ticket record has 8 bits; the memory is built from chips of 4K x 8 bits (4096 locations of 8 bits) and the controller needs 16K x 16 bits.

(a) For the memory: state the number of address lines of one 4K x 8 chip, its capacity in bits and the number of such chips needed to build 16K x 16, and how the address lines are used. (b) Convert the decimal ticket number 1187 into binary, hexadecimal and BCD, and say how many 8-bit locations are needed to store a 4-digit BCD ticket number. (c) State why a ticket log is kept in non-volatile memory. (20 marks)', '(a) A 4K x 8 chip has 4096 = 2^12 locations, so it has 12 address lines, and its capacity is 4096 x 8 = 32,768 bits (4 KB). To make 16K x 16 we need 16K/4K = 4 chips in depth and 16/8 = 2 chips in width, which is 4 x 2 = 8 chips. The memory has 16K = 2^14 locations and thus 14 address lines: the lower 12 go to the address pins of all chips, and the upper 2 address lines go to a 2-to-4 decoder whose outputs select one of the four blocks (each block has two chips side by side, giving 16 bits of data).
(b) 1187 = 1024 + 128 + 32 + 2 + 1 = 10010100011 in binary; grouping in fours, 0100 1010 0011 = 4A3 in hexadecimal. In BCD each decimal digit has its own four bits: 1 = 0001, 1 = 0001, 8 = 1000, 7 = 0111, so 1187 = 0001 0001 1000 0111. A four-digit BCD number needs 16 bits, that is two 8-bit locations.
(c) A ticket log must survive power failures, so it is kept in non-volatile memory such as flash, EEPROM or battery-backed RAM; ordinary RAM would lose all the records when the power goes off.', null, '[{"point": "(a) 4K = 4096 = 2^12, so 12 address lines; capacity = 4096 x 8 = 32,768 bits (32 Kbit = 4 KB)", "marks": 4}, {"point": "(a) 16K x 16 needs (16K/4K) x (16/8) = 4 x 2 = 8 chips: 2 chips side by side per 4K block for 16 bits, 4 blocks in depth; 14 address lines: 12 go to all chips, upper 2 lines go to a 2-to-4 decoder that selects the block", "marks": 6}, {"point": "(b) 1187 = 10010100011 binary = 4A3 hexadecimal; BCD = 0001 0001 1000 0111", "marks": 6}, {"point": "(b) 4 BCD digits x 4 bits = 16 bits = 2 locations of 8 bits", "marks": 2}, {"point": "(c) Non-volatile memory (flash/ EEPROM/ battery-backed RAM) keeps the data when the power is off, so the records of tickets are not lost during power cuts", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'computer-science-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-csenew3-case12', 3, null, null, (select id from public.specialisations where code = 'computer-science-engineering'), null)
  returning id
)
insert into me_q select 'NC12Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC12Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC12Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC12Q3';
commit;
