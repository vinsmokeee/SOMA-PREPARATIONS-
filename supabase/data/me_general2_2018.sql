-- ME Paper II (General): BCSE 2018, batch 2: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'case-study-and-comprehension', 'Case study and comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'english-grammar', 'English: grammar' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-bhutan-economy', 'General knowledge: Bhutan economy' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-bhutan-languages', 'General knowledge: Bhutan languages' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-bhutan-population', 'General knowledge: Bhutan population' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-constitution-of-bhutan', 'General knowledge: Constitution of Bhutan' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-awards', 'General knowledge: awards' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-books', 'General knowledge: books' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-environment', 'General knowledge: environment' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-inventions', 'General knowledge: inventions' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-literature', 'General knowledge: literature' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-measurement', 'General knowledge: measurement' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-numbers', 'General knowledge: numbers' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-words', 'General knowledge: words' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-world-capitals', 'General knowledge: world capitals' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-world-economy', 'General knowledge: world economy' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'general-knowledge-world-organisations', 'General knowledge: world organisations' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'subjective-gnh-and-social-change', 'Subjective: GNH and social change' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'subjective-ldc-graduation', 'Subjective: LDC graduation' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'subjective-family-and-youth', 'Subjective: family and youth' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'subjective-governance-and-equity', 'Subjective: governance and equity' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'topical-issues-global-risks-and-disasters', 'Topical issues: global risks and disasters' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'topical-issues-local-government', 'Topical issues: local government' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'topical-issues-national-policies', 'Topical issues: national policies' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-general-knowledge'), 'topical-issues-unemployment', 'Topical issues: unemployment' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Read the article below and answer ALL FOUR questions that follow.

The Rest of the West (An excerpt from the book: Can Asians Think?)

Let me begin with two Arab proverbs. One says, "The man who speaks about the future lies even when he tells the truth." Another says, "For every glance behind us, we have to look twice to the future." These two Arab proverbs capture well that challenge I face in this lecture. I am going to address the future, not the past, and all discussions of the future are inherently perilous.

My thesis is relatively simple: that the 21st century will be fundamentally different from the 19th and 20th centuries. By the end of the century, we will return, in terms of the balance of civilizations, to the world we saw somewhere between AD 1000 and AD 1500. I don''t know exactly when these great changes will manifest themselves clearly. I hope that they will emerge clearly in the next 25 years, while I have a chance to be around to witness them. But even if they do not happen in the next decade or so, I remain confident that great change will occur this century. I feel this deeply in my bones.

My underlying premise is that the West has played an unusually dominant role in world history for the past two centuries or more. Many history books have made this point. One such classic is The Rise of the West, by William H. McNeill. Another historian, J.M. Roberts, has this to say in his Triumph of the West:

It seems reasonable to expect agreement that the course of "modern" history ... has been increasingly dominated by first the Europeans and then the Western civilization which was its successor. By "dominated" I mean two things were going on. One was that the history of the rest of the globe was changed forever and irreversibly by the actions of the men of the West. The other was that it changed in a particular direction; it was overwhelmingly a matter of other cultures taking up Western ideas, goals and values, not the reverse.

So, to summarise world history crudely, for most of the past 200 years, Western populations have been subjects of world history while the rest of the world have been objects.

As a consequence of dominating the world for two centuries or more, the West has spun several layers of influence around the globe, which in one way or another perpetuate that domination. Curiously, most Western minds cannot see the layers of Western influence because they have spent most of their lives above these layers. Those who live under them know how extensive and deep they are, and those who, like me, have travelled from beneath the layers to climb over them can perhaps see both sides of the picture. And only this transition that I have made in my life has emboldened me to make the outrageous claims that I will make here.

A small personal anecdote may help explain what life was like under the layers. Forty-six years ago, when I went to school for the first time in Singapore, then a British colony, I once asked my classmate, Morgan, where he wanted to be when he grew up. He replied, "London, of course." I asked why. He replied, "Because in London the streets are paved with gold." This was how mighty and strong London appeared to be in our young minds. British colonial rule has long gone, but that removed only one layer of Western influence. Other layers remain.

The main conclusion I wish to draw is that sometime in the 21st century, we will see what I will call the "Rest of the West". There is a deliberate double entendre in my use of the word "Rest": to connote both passivity and remainder.

Having said that my subject will be the rest of the West, let me quickly add that I do not belong to the Western school of declinists. I do not foresee the decline and fall of Western civilisation for a long time more. But what is likely to end is its domination of the world. I see this as neither happy nor a sad conclusion. I have argued many times previously that for the past few centuries, the West has borne the primary burden of advancing human civilisation. The huge leaps in science and technology have resulted in huge increases in the standard and quality of life for much of mankind, as well as the significant new ideas in social and political philosophy that have generated revolutionary ideas of freedom and equality for all men, have all emerged from Western societies. Mankind today would have been in a sorry state if the West had not transformed itself into the most dynamic civilisation on earth. But since it has carried the burden of advancing mankind''s fortunes for several centuries, perhaps it is time that we gave the West a rest.

At the same time, I would like to send a message of hope to the five-sixths of the world''s population who live outside the West. If my thesis is proven correct, then the two centuries during which they have essentially been passengers on the bus will end. In this coming century, if they learn the lessons of history well, they may finally get the opportunity to be co-drivers of the global bus. And, to be honest, my reason for choosing this topic was precisely to send out this message of hope. Most living in the West do not appreciate or understand the feelings among many in the Third World that they are essentially second-class citizens of our globe. They need to believe that they too can become first-class citizens.

One key lesson of history is that change has never been easy or smooth. Often it has been difficult or turbulent. To capture some of the difficulties of the process of change, I am going to borrow the Hegelian/Marxist dialectical concept of change - that change takes place in a process of thesis, anti-thesis and synthesis. My thesis will be that even today the world continues to be dominated by the West. My anti-thesis will be about the forces bringing about the end of Western domination and my synthesis will be about the Rest of the West. The image I mentioned, of a world still covered by layers of Western influence, will describe my thesis. My anti-thesis will describe how these layers will retreat from the globe and my synthesis will, I hope, give a glimpse of the world to come when these layers retreat.

Question 1
According to the author, how will the 21st century be different from the 19th and 20th century? (10 marks)', 'The author contrasts the last two centuries with the one now beginning.

In the 19th and 20th centuries the West played an "unusually dominant role" in world history. Quoting J.M. Roberts, he says the history of the rest of the globe was changed by the actions of Western men, and other cultures took up Western ideas, goals and values, not the reverse. Crudely put, Western peoples were the subjects of history and the rest of the world were its objects. This domination left layers of influence around the globe - colonial rule, as in his school days in British Singapore where a classmate believed London''s streets were paved with gold, and other layers that remain even after colonialism ended. The non-Western five-sixths of humanity were "passengers on the bus".

The 21st century, he argues, will be fundamentally different. Western civilisation will not decline or fall, but its domination of the world will end. The balance of civilisations will return to something like the world of AD 1000-1500, when several civilisations stood side by side. The rest of the world, if they learn the lessons of history, will become "co-drivers of the global bus" and first-class citizens of the globe. He calls this the "Rest of the West": the West will rest after carrying the burden of advancing mankind, and it will be one part of the remainder of the world rather than its master.

He admits that the timing is uncertain and that such change is usually difficult and turbulent, but he is confident it will happen this century.', null, '[{"point": "The 19th and 20th centuries: unusually dominant West; the West the ''subjects'' of history and the rest ''objects''; other cultures took up Western ideas, goals and values; layers of Western influence (colonial example of Singapore/ London)", "marks": 4}, {"point": "The 21st century: Western domination (not Western civilisation) will end; return to the balance of civilisations of AD 1000-1500; the rest of the world become co-drivers of the ''global bus'', first-class citizens - the ''Rest of the West''", "marks": 4}, {"point": "Clear contrast in own words, noting the author''s caution (change uncertain in timing, turbulent; not a ''declinist'' view)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'case-study-and-comprehension'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2018, batch 2", "source": {"title": "BCSE 2018 Main Examination, General category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-2-2018b2-a', 1, null, null, null, null)
  returning id
)
insert into me_q select 'A1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'A1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'A1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Read the article below and answer ALL FOUR questions that follow.

The Rest of the West (An excerpt from the book: Can Asians Think?)

Let me begin with two Arab proverbs. One says, "The man who speaks about the future lies even when he tells the truth." Another says, "For every glance behind us, we have to look twice to the future." These two Arab proverbs capture well that challenge I face in this lecture. I am going to address the future, not the past, and all discussions of the future are inherently perilous.

My thesis is relatively simple: that the 21st century will be fundamentally different from the 19th and 20th centuries. By the end of the century, we will return, in terms of the balance of civilizations, to the world we saw somewhere between AD 1000 and AD 1500. I don''t know exactly when these great changes will manifest themselves clearly. I hope that they will emerge clearly in the next 25 years, while I have a chance to be around to witness them. But even if they do not happen in the next decade or so, I remain confident that great change will occur this century. I feel this deeply in my bones.

My underlying premise is that the West has played an unusually dominant role in world history for the past two centuries or more. Many history books have made this point. One such classic is The Rise of the West, by William H. McNeill. Another historian, J.M. Roberts, has this to say in his Triumph of the West:

It seems reasonable to expect agreement that the course of "modern" history ... has been increasingly dominated by first the Europeans and then the Western civilization which was its successor. By "dominated" I mean two things were going on. One was that the history of the rest of the globe was changed forever and irreversibly by the actions of the men of the West. The other was that it changed in a particular direction; it was overwhelmingly a matter of other cultures taking up Western ideas, goals and values, not the reverse.

So, to summarise world history crudely, for most of the past 200 years, Western populations have been subjects of world history while the rest of the world have been objects.

As a consequence of dominating the world for two centuries or more, the West has spun several layers of influence around the globe, which in one way or another perpetuate that domination. Curiously, most Western minds cannot see the layers of Western influence because they have spent most of their lives above these layers. Those who live under them know how extensive and deep they are, and those who, like me, have travelled from beneath the layers to climb over them can perhaps see both sides of the picture. And only this transition that I have made in my life has emboldened me to make the outrageous claims that I will make here.

A small personal anecdote may help explain what life was like under the layers. Forty-six years ago, when I went to school for the first time in Singapore, then a British colony, I once asked my classmate, Morgan, where he wanted to be when he grew up. He replied, "London, of course." I asked why. He replied, "Because in London the streets are paved with gold." This was how mighty and strong London appeared to be in our young minds. British colonial rule has long gone, but that removed only one layer of Western influence. Other layers remain.

The main conclusion I wish to draw is that sometime in the 21st century, we will see what I will call the "Rest of the West". There is a deliberate double entendre in my use of the word "Rest": to connote both passivity and remainder.

Having said that my subject will be the rest of the West, let me quickly add that I do not belong to the Western school of declinists. I do not foresee the decline and fall of Western civilisation for a long time more. But what is likely to end is its domination of the world. I see this as neither happy nor a sad conclusion. I have argued many times previously that for the past few centuries, the West has borne the primary burden of advancing human civilisation. The huge leaps in science and technology have resulted in huge increases in the standard and quality of life for much of mankind, as well as the significant new ideas in social and political philosophy that have generated revolutionary ideas of freedom and equality for all men, have all emerged from Western societies. Mankind today would have been in a sorry state if the West had not transformed itself into the most dynamic civilisation on earth. But since it has carried the burden of advancing mankind''s fortunes for several centuries, perhaps it is time that we gave the West a rest.

At the same time, I would like to send a message of hope to the five-sixths of the world''s population who live outside the West. If my thesis is proven correct, then the two centuries during which they have essentially been passengers on the bus will end. In this coming century, if they learn the lessons of history well, they may finally get the opportunity to be co-drivers of the global bus. And, to be honest, my reason for choosing this topic was precisely to send out this message of hope. Most living in the West do not appreciate or understand the feelings among many in the Third World that they are essentially second-class citizens of our globe. They need to believe that they too can become first-class citizens.

One key lesson of history is that change has never been easy or smooth. Often it has been difficult or turbulent. To capture some of the difficulties of the process of change, I am going to borrow the Hegelian/Marxist dialectical concept of change - that change takes place in a process of thesis, anti-thesis and synthesis. My thesis will be that even today the world continues to be dominated by the West. My anti-thesis will be about the forces bringing about the end of Western domination and my synthesis will be about the Rest of the West. The image I mentioned, of a world still covered by layers of Western influence, will describe my thesis. My anti-thesis will describe how these layers will retreat from the globe and my synthesis will, I hope, give a glimpse of the world to come when these layers retreat.

Question 2
"I have argued many times previously that for the past few centuries, the West has borne the primary burden of advancing human civilization".

How did the West bear the primary burden of advancing human civilization? What is the inference of the use of the phrase ''primary burden'' in the sentence? (10 marks)', 'How the West bore the burden: according to the author, almost all the major advances of the last few centuries came from Western societies. The huge leaps in science and technology - in medicine, industry, transport and communication - raised the standard and quality of life for much of mankind. Equally important, Western social and political philosophy produced revolutionary ideas of freedom and equality for all, which shaped democracy and human rights around the world. He goes as far as saying that mankind would be "in a sorry state" if the West had not made itself the most dynamic civilisation on earth.

Inference of "primary burden": a burden is a heavy load or duty. By calling it the "primary" burden, the author means that the West carried the main share of the work of moving humanity forward, while the rest of the world contributed relatively little during this period and mostly received the results. The phrase is generous to the West - it recognises effort and responsibility rather than only power - but it also prepares his argument. Anyone who has carried a heavy load for a long time deserves to put it down; so "perhaps it is time that we gave the West a rest". The phrase therefore implies that the other five-sixths of the world should now share the load and become co-drivers of human progress.', null, '[{"point": "How: huge leaps in science and technology that raised the standard and quality of life for much of mankind; new ideas in social and political philosophy - freedom and equality for all; the West became the most dynamic civilisation on earth", "marks": 5}, {"point": "Inference of ''primary burden'': the West carried the main responsibility/ load (it was hard work, a duty, done largely alone); the rest contributed little in this period; implies it has earned a rest and others should now share the load - links to the pun ''give the West a rest''", "marks": 4}, {"point": "Answer in own words, both parts addressed", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'case-study-and-comprehension'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2018, batch 2", "source": {"title": "BCSE 2018 Main Examination, General category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-2-2018b2-a', 2, null, null, null, null)
  returning id
)
insert into me_q select 'A2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'A2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'A2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Read the article below and answer ALL FOUR questions that follow.

The Rest of the West (An excerpt from the book: Can Asians Think?)

Let me begin with two Arab proverbs. One says, "The man who speaks about the future lies even when he tells the truth." Another says, "For every glance behind us, we have to look twice to the future." These two Arab proverbs capture well that challenge I face in this lecture. I am going to address the future, not the past, and all discussions of the future are inherently perilous.

My thesis is relatively simple: that the 21st century will be fundamentally different from the 19th and 20th centuries. By the end of the century, we will return, in terms of the balance of civilizations, to the world we saw somewhere between AD 1000 and AD 1500. I don''t know exactly when these great changes will manifest themselves clearly. I hope that they will emerge clearly in the next 25 years, while I have a chance to be around to witness them. But even if they do not happen in the next decade or so, I remain confident that great change will occur this century. I feel this deeply in my bones.

My underlying premise is that the West has played an unusually dominant role in world history for the past two centuries or more. Many history books have made this point. One such classic is The Rise of the West, by William H. McNeill. Another historian, J.M. Roberts, has this to say in his Triumph of the West:

It seems reasonable to expect agreement that the course of "modern" history ... has been increasingly dominated by first the Europeans and then the Western civilization which was its successor. By "dominated" I mean two things were going on. One was that the history of the rest of the globe was changed forever and irreversibly by the actions of the men of the West. The other was that it changed in a particular direction; it was overwhelmingly a matter of other cultures taking up Western ideas, goals and values, not the reverse.

So, to summarise world history crudely, for most of the past 200 years, Western populations have been subjects of world history while the rest of the world have been objects.

As a consequence of dominating the world for two centuries or more, the West has spun several layers of influence around the globe, which in one way or another perpetuate that domination. Curiously, most Western minds cannot see the layers of Western influence because they have spent most of their lives above these layers. Those who live under them know how extensive and deep they are, and those who, like me, have travelled from beneath the layers to climb over them can perhaps see both sides of the picture. And only this transition that I have made in my life has emboldened me to make the outrageous claims that I will make here.

A small personal anecdote may help explain what life was like under the layers. Forty-six years ago, when I went to school for the first time in Singapore, then a British colony, I once asked my classmate, Morgan, where he wanted to be when he grew up. He replied, "London, of course." I asked why. He replied, "Because in London the streets are paved with gold." This was how mighty and strong London appeared to be in our young minds. British colonial rule has long gone, but that removed only one layer of Western influence. Other layers remain.

The main conclusion I wish to draw is that sometime in the 21st century, we will see what I will call the "Rest of the West". There is a deliberate double entendre in my use of the word "Rest": to connote both passivity and remainder.

Having said that my subject will be the rest of the West, let me quickly add that I do not belong to the Western school of declinists. I do not foresee the decline and fall of Western civilisation for a long time more. But what is likely to end is its domination of the world. I see this as neither happy nor a sad conclusion. I have argued many times previously that for the past few centuries, the West has borne the primary burden of advancing human civilisation. The huge leaps in science and technology have resulted in huge increases in the standard and quality of life for much of mankind, as well as the significant new ideas in social and political philosophy that have generated revolutionary ideas of freedom and equality for all men, have all emerged from Western societies. Mankind today would have been in a sorry state if the West had not transformed itself into the most dynamic civilisation on earth. But since it has carried the burden of advancing mankind''s fortunes for several centuries, perhaps it is time that we gave the West a rest.

At the same time, I would like to send a message of hope to the five-sixths of the world''s population who live outside the West. If my thesis is proven correct, then the two centuries during which they have essentially been passengers on the bus will end. In this coming century, if they learn the lessons of history well, they may finally get the opportunity to be co-drivers of the global bus. And, to be honest, my reason for choosing this topic was precisely to send out this message of hope. Most living in the West do not appreciate or understand the feelings among many in the Third World that they are essentially second-class citizens of our globe. They need to believe that they too can become first-class citizens.

One key lesson of history is that change has never been easy or smooth. Often it has been difficult or turbulent. To capture some of the difficulties of the process of change, I am going to borrow the Hegelian/Marxist dialectical concept of change - that change takes place in a process of thesis, anti-thesis and synthesis. My thesis will be that even today the world continues to be dominated by the West. My anti-thesis will be about the forces bringing about the end of Western domination and my synthesis will be about the Rest of the West. The image I mentioned, of a world still covered by layers of Western influence, will describe my thesis. My anti-thesis will describe how these layers will retreat from the globe and my synthesis will, I hope, give a glimpse of the world to come when these layers retreat.

Question 3
Using cues from the last paragraph of the article, explain in your own words the terms, ''thesis'', ''anti-thesis'' and ''synthesis'' with examples. (10 marks)', 'The author borrows the dialectical idea of change (associated with Hegel and Marx): change happens when an existing idea meets its opposite and the conflict produces something new.

Thesis - the starting position or the way things are. In the article the thesis is that the world is still dominated by the West and covered by layers of Western influence. Example from everyday life: a village that has always farmed only by hand.

Anti-thesis - the opposite force or idea that challenges the thesis. In the article it is the set of forces bringing Western domination to an end, so that the layers of influence retreat - for example the economic rise of Asian countries and their growing confidence. Example: new machinery and young people who want faster, less tiring work challenge the old way of farming.

Synthesis - the new situation that comes out of the struggle and keeps something of both sides. In the article this is the "Rest of the West": a world in which the West remains strong but is one civilisation among equals, and the rest become co-drivers. Example: the village adopts power tillers while keeping traditional seed varieties and labour-sharing customs.

The synthesis then becomes a new thesis, and the process continues. The author uses the idea to show that change is rarely smooth; it comes through tension and is often turbulent.', null, '[{"point": "Thesis: a starting idea or existing situation - in the article, the world still dominated by the West/ covered by layers of Western influence; with an example", "marks": 3}, {"point": "Anti-thesis: the opposing idea or force that challenges the thesis - forces ending Western domination, layers retreating (rise of Asia etc.); with an example", "marks": 3}, {"point": "Synthesis: the new situation that combines/ resolves the two - the ''Rest of the West'', a balanced world where the West remains but no longer dominates; with an example", "marks": 3}, {"point": "Own words; notes it is the Hegelian/Marxist dialectic and that change is difficult/ turbulent", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'case-study-and-comprehension'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2018, batch 2", "source": {"title": "BCSE 2018 Main Examination, General category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-2-2018b2-a', 3, null, null, null, null)
  returning id
)
insert into me_q select 'A3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'A3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'A3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Read the article below and answer ALL FOUR questions that follow.

The Rest of the West (An excerpt from the book: Can Asians Think?)

Let me begin with two Arab proverbs. One says, "The man who speaks about the future lies even when he tells the truth." Another says, "For every glance behind us, we have to look twice to the future." These two Arab proverbs capture well that challenge I face in this lecture. I am going to address the future, not the past, and all discussions of the future are inherently perilous.

My thesis is relatively simple: that the 21st century will be fundamentally different from the 19th and 20th centuries. By the end of the century, we will return, in terms of the balance of civilizations, to the world we saw somewhere between AD 1000 and AD 1500. I don''t know exactly when these great changes will manifest themselves clearly. I hope that they will emerge clearly in the next 25 years, while I have a chance to be around to witness them. But even if they do not happen in the next decade or so, I remain confident that great change will occur this century. I feel this deeply in my bones.

My underlying premise is that the West has played an unusually dominant role in world history for the past two centuries or more. Many history books have made this point. One such classic is The Rise of the West, by William H. McNeill. Another historian, J.M. Roberts, has this to say in his Triumph of the West:

It seems reasonable to expect agreement that the course of "modern" history ... has been increasingly dominated by first the Europeans and then the Western civilization which was its successor. By "dominated" I mean two things were going on. One was that the history of the rest of the globe was changed forever and irreversibly by the actions of the men of the West. The other was that it changed in a particular direction; it was overwhelmingly a matter of other cultures taking up Western ideas, goals and values, not the reverse.

So, to summarise world history crudely, for most of the past 200 years, Western populations have been subjects of world history while the rest of the world have been objects.

As a consequence of dominating the world for two centuries or more, the West has spun several layers of influence around the globe, which in one way or another perpetuate that domination. Curiously, most Western minds cannot see the layers of Western influence because they have spent most of their lives above these layers. Those who live under them know how extensive and deep they are, and those who, like me, have travelled from beneath the layers to climb over them can perhaps see both sides of the picture. And only this transition that I have made in my life has emboldened me to make the outrageous claims that I will make here.

A small personal anecdote may help explain what life was like under the layers. Forty-six years ago, when I went to school for the first time in Singapore, then a British colony, I once asked my classmate, Morgan, where he wanted to be when he grew up. He replied, "London, of course." I asked why. He replied, "Because in London the streets are paved with gold." This was how mighty and strong London appeared to be in our young minds. British colonial rule has long gone, but that removed only one layer of Western influence. Other layers remain.

The main conclusion I wish to draw is that sometime in the 21st century, we will see what I will call the "Rest of the West". There is a deliberate double entendre in my use of the word "Rest": to connote both passivity and remainder.

Having said that my subject will be the rest of the West, let me quickly add that I do not belong to the Western school of declinists. I do not foresee the decline and fall of Western civilisation for a long time more. But what is likely to end is its domination of the world. I see this as neither happy nor a sad conclusion. I have argued many times previously that for the past few centuries, the West has borne the primary burden of advancing human civilisation. The huge leaps in science and technology have resulted in huge increases in the standard and quality of life for much of mankind, as well as the significant new ideas in social and political philosophy that have generated revolutionary ideas of freedom and equality for all men, have all emerged from Western societies. Mankind today would have been in a sorry state if the West had not transformed itself into the most dynamic civilisation on earth. But since it has carried the burden of advancing mankind''s fortunes for several centuries, perhaps it is time that we gave the West a rest.

At the same time, I would like to send a message of hope to the five-sixths of the world''s population who live outside the West. If my thesis is proven correct, then the two centuries during which they have essentially been passengers on the bus will end. In this coming century, if they learn the lessons of history well, they may finally get the opportunity to be co-drivers of the global bus. And, to be honest, my reason for choosing this topic was precisely to send out this message of hope. Most living in the West do not appreciate or understand the feelings among many in the Third World that they are essentially second-class citizens of our globe. They need to believe that they too can become first-class citizens.

One key lesson of history is that change has never been easy or smooth. Often it has been difficult or turbulent. To capture some of the difficulties of the process of change, I am going to borrow the Hegelian/Marxist dialectical concept of change - that change takes place in a process of thesis, anti-thesis and synthesis. My thesis will be that even today the world continues to be dominated by the West. My anti-thesis will be about the forces bringing about the end of Western domination and my synthesis will be about the Rest of the West. The image I mentioned, of a world still covered by layers of Western influence, will describe my thesis. My anti-thesis will describe how these layers will retreat from the globe and my synthesis will, I hope, give a glimpse of the world to come when these layers retreat.

Question 4
What is the significance of the Arab proverb: "The man who speaks about the future lies even when he tells the truth" in the essay? (10 marks)', 'The proverb means that no one can know the future. When someone speaks about what will happen, he cannot prove it at the moment he speaks; so even if his words later come true, they were only a guess, not knowledge, when he said them. In that sense he "lies even when he tells the truth".

Its significance in the essay:
1. It sets the tone. The author''s whole lecture is a prediction - that Western domination will end in the 21st century. By quoting the proverb he openly admits that "all discussions of the future are inherently perilous" and that his thesis cannot be proven now.
2. It shows humility and builds trust. He later admits he does not know exactly when the great changes will appear and calls his own claims "outrageous". The proverb prepares the reader to judge his argument as a reasoned forecast rather than a certainty.
3. It is balanced by the second proverb - "For every glance behind us, we have to look twice to the future" - which says that despite the risk we must think about the future. Together they justify his attempt.
4. Choosing Arab proverbs, from a non-Western culture, to open an essay about the rise of the non-Western world is itself a hint of his theme: wisdom does not come only from the West.
5. As an opening device it catches the reader''s attention.', null, '[{"point": "Meaning of the proverb: the future is unknown, so any prediction cannot be proved when it is made - even a forecast that later comes true is not ''truth'' when spoken", "marks": 3}, {"point": "Significance in the essay: the author is about to predict the future (end of Western domination); he admits the risk (''all discussions of the future are inherently perilous''), shows humility, prepares the reader for ''outrageous claims'' and admits he does not know when the changes will come", "marks": 4}, {"point": "Further significance: an Arab (non-Western) source opens an essay about non-Western civilisations; paired with the second proverb about looking twice to the future; engages the reader; effective opening", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'case-study-and-comprehension'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2018, batch 2", "source": {"title": "BCSE 2018 Main Examination, General category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-2-2018b2-a', 4, null, null, null, null)
  returning id
)
insert into me_q select 'A4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'A4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'A4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'A4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'In the 2018 State of the Nation report, the former prime minister of Bhutan reported that the local government was given more fiscal autonomy and decision making. In fact, every dzongkhag was provided Nu. 70 Million each year, which supported economic development projects and activities creating 8,200 jobs in the dzongkhags (Kuensel, June 29, 2018).

Discuss the advantages and disadvantages of giving both fiscal and decision-making autonomy to the local government in Bhutan. (10 marks)', 'Fiscal decentralisation means giving local governments their own budgets and the power to decide how to spend them. Bhutan''s Constitution (Article 22) and the Local Government Act aim at this, and annual grants such as the Nu 70 million per dzongkhag mentioned in the report were meant to put it into practice.

Advantages:
1. Local leaders know local needs - a farm road, an irrigation channel or a water scheme - better than planners in Thimphu, so money goes where it matters.
2. Projects move faster because approval does not have to travel to the centre and back.
3. People participate in planning through the gewog and dzongkhag tshogdu, which builds ownership and care of assets.
4. Local spending creates local jobs and business, as the 8,200 jobs reported show, and helps reduce rural-urban migration.
5. It develops local leadership and makes elected leaders directly accountable to voters.

Disadvantages:
1. Many gewogs lack skilled engineers, accountants and planners, so projects may be poorly designed or delayed.
2. More money and power at local level can mean misuse, favouritism in contracts and corruption, as audit reports have sometimes found.
3. Funds may be spread thinly on many small, scattered projects instead of a few important ones, and may not match national priorities.
4. Spending may be shaped by politics, especially near elections.

Conclusion: the benefits outweigh the risks if autonomy comes with capacity building, clear guidelines, public disclosure of budgets, regular audits by the Royal Audit Authority and monitoring of results.', null, '[{"point": "Advantages: decisions closer to the people and their real needs; faster delivery without waiting for central approval; local ownership and participation (Constitution Art. 22, Local Government Act); local jobs and enterprise; balanced regional development; builds local leadership and accountability to voters", "marks": 4}, {"point": "Disadvantages: limited capacity in planning, procurement and financial management; risk of misuse, corruption, favouritism and elite capture; scattered small projects and duplication; weak coordination with national priorities; populist spending before elections", "marks": 4}, {"point": "Balanced conclusion with safeguards (training, audits by RAA, ACC, transparency, clear guidelines, monitoring of results)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'topical-issues-local-government'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2018, batch 2", "source": {"title": "BCSE 2018 Main Examination, General category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'B1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'B1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'According to the Population and Housing Census of Bhutan (PHCB) 2017, while the unemployment rate in 19 districts has decreased in the last 13 years, in Thimphu''s case, it increased from 5.4% in 2005 to 6% in 2017.

What factors contributed to the increase in the unemployment rate in Thimphu? (10 marks)', 'Several factors explain why unemployment rose in Thimphu while it fell in most other dzongkhags.

1. Rural-urban migration: Thimphu is the capital and holds most ministries, corporations, colleges, banks and private firms. Young people from all over the country come to the city hoping for jobs, so the number of job seekers grows faster than the number of jobs.
2. Concentration of educated youth: graduates finish college and stay in Thimphu to prepare for the BCSE and other recruitment tests, attend interviews and register with the labour ministry. Many are counted as unemployed while they search.
3. Too few jobs: the private sector is small and the civil service cannot absorb everyone. Hydropower and construction create jobs mainly outside the city and many of them are taken by foreign workers.
4. Skills mismatch and job preferences: many graduates have general degrees while employers need technical skills. Many youth prefer secure, white-collar government jobs and are reluctant to take blue-collar, farm or private-sector work.
5. Cost of living and family support: young people can live with relatives while waiting for a "good" job instead of taking any job, so periods of unemployment become longer.

In rural districts, by contrast, most people are counted as employed in farming. To reduce urban unemployment Bhutan needs private-sector growth, technical and vocational training, support for start-ups, dignity of labour and development of other regions.', null, '[{"point": "Migration: rural-urban migration of youth and job seekers to the capital, where offices, colleges and services are concentrated; returnees and graduates register and wait there", "marks": 3}, {"point": "Labour market: limited private sector and few new jobs compared with the number of graduates; civil service saturated; mismatch of skills and jobs; preference for white-collar/ government work and reluctance to take blue-collar or rural jobs", "marks": 4}, {"point": "Other factors: rising education levels (more graduates who are ''unemployed while searching''), high cost of living, small industrial base, dependence on hydropower/ construction; conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'topical-issues-unemployment'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2018, batch 2", "source": {"title": "BCSE 2018 Main Examination, General category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'B2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'B2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'The verbal battle on BBS between the political representatives seem rather farfetched especially with regard to certain policies and issues such as Bhutan''s self-sufficiency and the reduction of the gap between the rich and the poor. If you were in the political set up that have these policies in the manifesto, why would you or wouldn''t support such policies? (10 marks)', 'If I were in a party with these policies in its manifesto, I would support them - but only in a realistic, measurable form, not as slogans.

Self-sufficiency: Bhutan imports most of its rice, cooking oil, meat and many vegetables, mainly from India, which drains rupee reserves and makes us vulnerable when borders close or prices rise. Producing more of our own food would improve food security, create rural jobs and reduce dependence. However, full self-sufficiency is not realistic: arable land is less than three percent of the country, holdings are small and steep, wildlife destroys crops, and young people are leaving farms. I would therefore support targeted self-sufficiency - vegetables, eggs, dairy, some rice and maize - through irrigation, farm mechanisation, electric fencing, markets and minimum support prices.

Reducing the gap between rich and poor: this follows the Constitution (Article 9 asks the State to minimise inequalities of income) and the values of GNH. Large inequality causes resentment, crime and loss of social harmony. Practical tools include fair and progressive taxation, free education and health care, rural roads and electricity, skills training, support for small businesses and land kidu for the landless.

Why the debates seem far-fetched: parties often promise results without saying how they will pay for them or measure progress. I would insist that every such promise in our manifesto has a cost, a funding source and a time-bound target, so that voters can hold us accountable.', null, '[{"point": "A clear stand (support, oppose, or support with conditions) stated at the start", "marks": 1}, {"point": "Arguments on self-sufficiency: food security, rupee shortage and import dependence, rural livelihoods, sovereignty; but small land holdings, terrain, wildlife damage, labour shortage, cost - realistic targets (import substitution in vegetables, eggs, dairy)", "marks": 4}, {"point": "Arguments on narrowing the rich-poor gap: GNH and constitutional duty (Art. 9), social harmony; tools - progressive taxation, rural infrastructure, education and health, employment, land kidu; risk of populist promises without funding", "marks": 4}, {"point": "Conclusion: support only realistic, funded, measurable policies", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'topical-issues-national-policies'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2018, batch 2", "source": {"title": "BCSE 2018 Main Examination, General category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'B3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'B3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Extreme weather events and natural disasters are the likeliest global risks to occur in 2018, according to experts surveyed by the World Economic Forum. Almost 1,000 global experts and decision-makers were surveyed on their views on the most significant risks that face the world. The risks ranged from the diverse categories of economic, environmental, geopolitical, societal and technological. (Published 4:11 AM ET Wed, 17 Jan 2018 Updated 12:20 PM ET Thu, 18 Jan 2018, https://www.cnbc.com/2018/01/17/world-entering-critical-period-of-intensified-risks-in-2018-wef-says.html)

Which of the global risks cited by the experts surveyed by WEF pose a threat to Bhutan too? Do you think Bhutan is prepared to face such a threat? (10 marks)', 'Of the global risks listed by the WEF experts, environmental risks are the most serious for Bhutan.

Risks that threaten Bhutan:
1. Extreme weather and climate change: heavy monsoon rains cause floods, flash floods and landslides that cut roads and damage homes and farms; warmer temperatures melt glaciers and raise the danger of glacial lake outburst floods (GLOFs) along the Punatsangchhu and other rivers; dry winters bring forest fires and water shortages.
2. Natural disasters: Bhutan lies in a seismic zone (the 2009 and 2011 earthquakes damaged many buildings and dzongs).
3. Economic risks: dependence on hydropower and imports and a high debt level make the economy vulnerable to shocks.
4. Technological and societal risks: cyber attacks on growing online services, and pandemics, as COVID-19 later showed.

Is Bhutan prepared? Partly. Strengths include the Disaster Management Act 2013 and a Department of Disaster Management, disaster plans in dzongkhags and schools, GLOF early warning systems and the artificial lowering of Thorthormi lake, the National Center for Hydrology and Meteorology, building codes, and trained De-suung volunteers who respond quickly.

Weaknesses remain: limited money, equipment and specialists; construction on river banks and unstable slopes; weak enforcement of building codes; scattered rural settlements that are hard to reach; and low public awareness.

Bhutan is better prepared than many developing countries, but it must invest more in risk mapping, early warning, resilient infrastructure, insurance and community drills.', null, '[{"point": "Risks relevant to Bhutan: extreme weather and climate change (floods, flash floods, landslides, glacial lake outburst floods, windstorms, forest fires, drought), earthquakes; economic risks (debt, dependence on hydropower/ imports); cyber attacks; pandemics", "marks": 4}, {"point": "Preparedness - strengths: Disaster Management Act 2013 and Department of Disaster Management, dzongkhag disaster plans, GLOF early warning systems and lowering of Thorthormi lake, De-suung volunteers, building codes, Hydromet services", "marks": 3}, {"point": "Gaps and stand: limited funds and equipment, weak enforcement of building codes, unplanned construction near rivers, rural remoteness, low public awareness; suggestions and conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'topical-issues-global-risks-and-disasters'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2018, batch 2", "source": {"title": "BCSE 2018 Main Examination, General category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'B4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'B4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'On November 5, 2015, the then Prime Minister, Tshering Tobgay made this comment to The Straits Times, a Singapore newspaper: "People in Bhutan are getting happier as living standards improve, but social isolation is increasing in the remote kingdom that famously prioritises "gross national happiness" over wealth".

Do you agree or disagree with the prime minister''s comment? Justify your stance. (10 marks)', 'I agree with the Prime Minister''s comment.

Happiness rising with living standards: over the last decades, roads, electricity, mobile networks, clean water, schools and health centres have reached almost every gewog. Incomes have risen, life expectancy has increased and poverty has fallen. The national GNH surveys showed the overall GNH Index rising between 2010 and 2015, and more people were classed as happy. Better living standards remove daily hardships and give people time and security, which naturally supports wellbeing.

Growing social isolation: at the same time, development has changed how people live together. Young people migrate to towns and abroad, leaving the elderly alone in villages and creating empty houses (gungtong). Families in towns are smaller, neighbours are often strangers, and people spend more time with phones and television than with each other. Fewer people take part in community work, festivals and volunteering, and the GNH survey noted weakening community vitality and sense of belonging. Problems such as loneliness, depression, substance abuse and suicide among youth are signs of this isolation.

So the two trends exist side by side: material life is better, but social bonds are weaker. To keep happiness growing, Bhutan must strengthen community and family ties - through support for the elderly, community centres, youth programmes and balanced regional development - so that progress does not leave people alone.', null, '[{"point": "Clear stance (agree, disagree or partly agree)", "marks": 1}, {"point": "Evidence that people are getting happier with better living standards: roads, electricity, health, education, income, GNH survey results (GNH index rose between 2010 and 2015)", "marks": 4}, {"point": "Evidence of growing social isolation: urbanisation, nuclear families, elderly left in villages (gungtong), less community participation, screen time, youth problems; GNH survey showed declining community vitality/ sense of belonging", "marks": 4}, {"point": "Conclusion and suggestion", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'subjective-gnh-and-social-change'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2018, batch 2", "source": {"title": "BCSE 2018 Main Examination, General category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'Single parenting has become almost a socially accepted phenomenon especially in urban Bhutan. The children brought up thus usually have trouble attending schools, adjusting to social norms and often get labelled as delinquent youth of the country. According to your own assessment of the country''s development, what can the government do to address this issue? (10 marks)', 'Single-parent families in towns result from divorce, separation, abandonment by one parent, unplanned pregnancies and the death of a spouse. Many single parents, mostly mothers, struggle with income, housing and childcare, so children may be left without supervision, feel stressed or ashamed, and sometimes fall into bad company. It is unfair, however, to label all such children as delinquent; many do very well with the right support.

What the government can do:
1. Enforce child support: make sure the absent parent pays the child support required under the Marriage Act, through quicker court procedures and deduction from salaries.
2. Financial and social support: targeted kidu or allowances for poor single parents, affordable housing, and free or subsidised day-care and after-school centres so parents can work.
3. Jobs and skills: skills training, flexible work arrangements and priority in employment programmes for single parents.
4. Support in schools: trained counsellors in every school, scholarships and free stationery and uniforms, and early identification of children who are absent or struggling.
5. Youth services: youth centres, sports, mentoring and volunteer programmes, working with the National Commission for Women and Children and CSOs such as RENEW and Nazhoen Lamtoen.
6. Prevention and awareness: family-life and sexuality education, pre-marriage counselling and public campaigns against stigma.

With such support, combined with the care of extended families and communities, children of single parents can grow up as responsible citizens.', null, '[{"point": "Causes and effects briefly: divorce, separation, abandonment, unplanned pregnancies, death; financial hardship, less supervision, emotional stress, stigma", "marks": 2}, {"point": "Government measures - support: child support enforcement (Marriage Act), financial help, affordable childcare/ day-care, housing, flexible work, maternity provisions; skills and jobs for single parents", "marks": 4}, {"point": "Government measures - children: school counsellors, scholarships/ free education, youth centres, mentoring, NCWC and CSOs (RENEW, Nazhoen Lamtoen), awareness against stigma, family life and sex education", "marks": 3}, {"point": "Conclusion (not all children of single parents are delinquent; family and community role)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'subjective-family-and-youth'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2018, batch 2", "source": {"title": "BCSE 2018 Main Examination, General category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which food item takes its name from the French for ''twice cooked''?', null, '''Biscuit'' comes from the Old French ''bescuit'', from Latin ''bis coctus'', meaning twice cooked.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-words'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2018, batch 2", "source": {"title": "BCSE 2018 Main Examination, General category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'D1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chocolate', false, 1), ('B', 'Doughnut', false, 2), ('C', 'Biscuit', true, 3), ('D', 'Cake', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the capital of Vietnam?', null, 'Hanoi is the capital; Ho Chi Minh City is the largest city.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-world-capitals'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2018, batch 2", "source": {"title": "BCSE 2018 Main Examination, General category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'D2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hanoi', true, 1), ('B', 'Haiphong', false, 2), ('C', 'Ho Chi Minh', false, 3), ('D', 'Da Nang', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who invented the first mobile phone?', null, 'Martin Cooper of Motorola made the first handheld mobile phone call in 1973.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-inventions'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2018, batch 2", "source": {"title": "BCSE 2018 Main Examination, General category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'D3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Steve Jobs', false, 1), ('B', 'Lee Byung-chul', false, 2), ('C', 'Arnele Harris', false, 3), ('D', 'Martin Cooper', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the singular form of ''Indices''?', null, '''Indices'' (also ''indexes'') is the plural of ''index''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'english-grammar'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2018, batch 2", "source": {"title": "BCSE 2018 Main Examination, General category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'D4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Indicant', false, 1), ('B', 'Indie', false, 2), ('C', 'Indic', false, 3), ('D', 'Index', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'As of 30 May 2017, Bhutan''s population of the Bhutanese nationals is', null, 'The Population and Housing Census of Bhutan 2017 counted 735,553 people on 30 May 2017, of whom 681,720 were Bhutanese and 53,833 non-Bhutanese (NSB, PHCB 2017 National Report).', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-bhutan-population'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2018, batch 2", "source": {"title": "BCSE 2018 Main Examination, General category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'D6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '681,553', false, 1), ('B', '735,720', false, 2), ('C', '681,720', true, 3), ('D', '735,553', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to the 2017 National Population and Housing Census of Bhutan, the unemployment rate in Bhutan is', null, 'PHCB 2017 counted 8,137 unemployed in a labour force of 340,236 - a rate of 2.4% (Thimphu had the highest, 6%).', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-bhutan-economy'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2018, batch 2", "source": {"title": "BCSE 2018 Main Examination, General category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'D7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5.4%', false, 1), ('B', '3.1%', false, 2), ('C', '2.4%', true, 3), ('D', '4.1%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Name the person after whom the month July is named.', null, 'July was renamed in honour of Julius Caesar, who was born in that month.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-words'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2018, batch 2", "source": {"title": "BCSE 2018 Main Examination, General category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'D10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Julie Andrews', false, 1), ('B', 'Julius Caesar', true, 2), ('C', 'Julian Moore', false, 3), ('D', 'Juliet Jones', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many dozens are there in a gross?', null, 'A gross is 144, which is 12 dozen.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-numbers'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2018, batch 2", "source": {"title": "BCSE 2018 Main Examination, General category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'D11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '9', false, 1), ('B', '6', false, 2), ('C', '12', true, 3), ('D', '3', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What quantity you would be measuring in cubic metres?', null, 'Cubic metres measure volume; square metres measure area and metres measure length or perimeter.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-measurement'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2018, batch 2", "source": {"title": "BCSE 2018 Main Examination, General category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'D12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Volume', true, 1), ('B', 'Perimeter', false, 2), ('C', 'length', false, 3), ('D', 'Area', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Asian financial crisis that started in 1997, started in Thailand and was known in Thailand as', null, 'In Thailand the 1997 crisis, which began with the collapse of the baht, was nicknamed the ''Tom Yum Goong crisis'' after the spicy Thai soup.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-world-economy'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2018, batch 2", "source": {"title": "BCSE 2018 Main Examination, General category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'D14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Great Thai Spillover', false, 1), ('B', 'The Tom Yum Financial Crisis', false, 2), ('C', 'The Great Thailand financial crisis', false, 3), ('D', 'The Tom Yum Goong Crisis', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What was the theme of the 2018 World Earth Day?', null, 'Earth Day 2018 (22 April) had the theme ''End Plastic Pollution'' (Earth Day Network).', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-environment'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2018, batch 2", "source": {"title": "BCSE 2018 Main Examination, General category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'D15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Plastic Pollution: A Menace', false, 1), ('B', 'Save Mother Earth from Plastic', false, 2), ('C', 'No to Plastic', false, 3), ('D', 'End Plastic Pollution', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who created the character "Sancho Panza"?', null, 'Sancho Panza is Don Quixote''s squire in Miguel de Cervantes'' novel ''Don Quixote''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-literature'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2018, batch 2", "source": {"title": "BCSE 2018 Main Examination, General category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'D20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Kipling', false, 1), ('B', 'Cervantes', true, 2), ('C', 'George Eliot', false, 3), ('D', 'Shelley', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'A political leader once asked of the policies of an outgoing government: "Are they all equally happy? Do they have equal opportunities? Are the policies fair for all Bhutanese?"

In your opinion, what must any elected government in Bhutan do to be able to answer "yes" to these three questions? (10 marks)', 'The three questions go to the heart of Gross National Happiness. In my opinion no government can make every citizen equally happy, but it can create conditions in which every Bhutanese has a fair chance to be happy. To do that it must:

1. Make wellbeing the measure of success. Policies should be screened against GNH, and progress measured not only by GDP but by health, mental health, community vitality, culture and the environment, using regular GNH surveys. Services that affect wellbeing directly - free health care, care for the elderly, mental health support - must reach everyone.

2. Give equal opportunities. Quality education and skills training must be available in remote gewogs as well as in Thimphu; roads, internet and electricity must connect rural areas; the private sector must grow so that youth find jobs at home; credit and markets must be open to farmers and small businesses; and women, persons with disabilities and remote communities need targeted support.

3. Make policies fair. Decisions should follow the rule of law, be transparent, merit-based and free of favouritism and corruption. Budgets must be shared fairly between dzongkhags, and people should be consulted before major policies are made. Article 9 of the Constitution already asks the State to minimise inequalities of income and concentration of wealth.

If a government does these things and reports honestly on results, it can at least say that every Bhutanese has an equal chance - which is the realistic meaning of "equally happy".', null, '[{"point": "Equal happiness: GNH-based policies and screening, wellbeing beyond income (health, mental health, community, culture, environment), measuring through GNH surveys", "marks": 3}, {"point": "Equal opportunities: quality education and skills everywhere, rural infrastructure, jobs and private sector, access to credit, support to women, persons with disabilities and remote communities", "marks": 3}, {"point": "Fair policies: rule of law, transparent and merit-based decisions, consultation, fair distribution of resources between regions, anti-corruption; honest view that ''equal'' happiness is an ideal", "marks": 3}, {"point": "Personal opinion and conclusion", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'subjective-governance-and-equity'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question replacing Section C Question 2 of the 2018 paper (asked whether a party ''coming into power in 2018'' could address the issues - out of date). Same three questions, asked of any government. Constitution Article 9 (State policy: GNH, minimise inequality): https://www.constituteproject.org/constitution/Bhutan_2008"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2018, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C2n', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'C2n';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'C2n';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'C2n';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'C2n';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'Bhutan graduated from the United Nations'' Least Developed Country (LDC) category on 13 December 2023. Some people feared that the graduation did not match the real socio-economic situation of the Kingdom.

What are your personal observations about Bhutan''s graduation from the LDC status and the current socio-economic situation of the country? (10 marks)', 'Bhutan became the seventh country to leave the LDC category, on 13 December 2023. This is a real achievement, but it also brings challenges.

Why Bhutan graduated: the UN uses three criteria - income, human assets and economic and environmental vulnerability. Bhutan has met the income and human assets thresholds for years: income per person rose with hydropower, and health and education indicators improved greatly (near-universal primary enrolment, falling child and maternal deaths). The 13th Five-Year Plan (2024-2029) serves as the smooth transition strategy, and some international support measures continue until 2028.

Concerns: many people feel the label "developing" hides real weaknesses. Bhutan remains highly vulnerable: it is landlocked, its economy depends on hydropower and imports, the private sector is small, and climate risks such as floods and GLOFs are high. Youth unemployment and the emigration of skilled people to Australia and elsewhere have increased. After graduation, Bhutan gradually loses some grants, cheap loans and trade preferences, while debt is already high.

Opportunities: graduation signals confidence to investors and partners, encourages self-reliance and can attract foreign investment, including through initiatives such as the Gelephu Mindfulness City. It also pushes the country to diversify into tourism, ICT, agriculture and manufacturing.

My observation is that graduation was deserved on paper, but the economy is not yet resilient. Its success will depend on creating jobs at home, diversifying the economy and managing debt carefully.', null, '[{"point": "Why Bhutan graduated: met income and human assets criteria (GNI per capita, health, education); 13th Five-Year Plan as smooth transition strategy; support measures continue to 2028", "marks": 3}, {"point": "Concerns: loss of concessional aid, grants and trade preferences; economic vulnerability (hydropower dependence, small private sector, landlocked, climate risk); youth unemployment and emigration; rising debt", "marks": 4}, {"point": "Opportunities and personal view: confidence and credit rating, investment, Gelephu Mindfulness City, diversification; balanced conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'subjective-ldc-graduation'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question replacing Section C Question 3 of the 2018 paper (graduation ''in the next three years'' - out of date). Source: UN-OHRLLS, ''Bhutan becomes seventh country to graduate out of Least Developed Country category'', https://www.un.org/ohrlls/node/2710; UN DESA, ''Bhutan graduates from LDC status'', https://www.un.org/development/desa/dpad/2023/bhutan-graduates-from-ldc-status"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2018, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C3n', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked, with correct and relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'C3n';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'C3n';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary; clear sentences.', 2.0, 3 from me_q where key = 'C3n';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points, brief introduction and conclusion.', 1.5, 4 from me_q where key = 'C3n';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to the Population and Housing Census of Bhutan 2017, the literacy rate of Bhutan was', null, 'PHCB 2017 put literacy at 71.4%, up from 59.5% in the 2005 census.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-bhutan-population'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question replacing an out-of-date or uncertain item of the 2018 paper. Source: NSB, PHCB 2017 National Report, https://www.nsb.gov.bt/download/5006; BBS, ''Bhutan''s population increases by 16% in the last 12 years'', https://www.bbs.bt/news/?p=98571"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2018, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '81.5%', false, 1), ('B', '71.4%', true, 2), ('C', '60.5%', false, 3), ('D', '59.5%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under the Constitution of the Kingdom of Bhutan, the minimum age at which a citizen gets the right to vote is', null, 'Article 23 provides that every citizen who has attained eighteen years of age, is registered in the civil registry of the constituency for at least a year and is not otherwise disqualified, has the right to vote.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-constitution-of-bhutan'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question replacing an out-of-date or uncertain item of the 2018 paper. Source: Constitution of the Kingdom of Bhutan 2008, Article 23, https://www.constituteproject.org/constitution/Bhutan_2008"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2018, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '18 years', true, 1), ('B', '25 years', false, 2), ('C', '16 years', false, 3), ('D', '21 years', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Chief Election Commissioner and the Election Commissioners of Bhutan hold office for', null, 'Article 24(3) of the Constitution: a term of five years or until they attain the age of sixty years, whichever is earlier.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-constitution-of-bhutan'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question replacing an out-of-date or uncertain item of the 2018 paper. Source: Constitution of Bhutan Article 24(3), via International IDEA, https://www.idea.int/node/7085"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2018, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'five years or until the age of 60, whichever is earlier', true, 1), ('B', 'seven years or until the age of 65, whichever is earlier', false, 2), ('C', 'five years or until the age of 65, whichever is earlier', false, 3), ('D', 'three years or until the age of 60, whichever is earlier', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Khengkha is mainly spoken in which dzongkhag of Bhutan?', null, 'Khengkha is the language of Kheng, the region that today forms most of Zhemgang dzongkhag.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-bhutan-languages'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question replacing an out-of-date or uncertain item of the 2018 paper. Source: Wikipedia, ''Kheng language'', https://en.wikipedia.org/wiki/Kheng_language"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2018, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gasa', false, 1), ('B', 'Zhemgang', true, 2), ('C', 'Samtse', false, 3), ('D', 'Haa', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who wrote the novel ''The God of Small Things''?', null, 'Arundhati Roy''s ''The God of Small Things'' won the Booker Prize in 1997.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-books'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question replacing an out-of-date or uncertain item of the 2018 paper. Source: The Booker Prizes, ''The God of Small Things'', https://thebookerprizes.com/the-booker-library/books/the-god-of-small-things"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2018, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Arundhati Roy', true, 1), ('B', 'Kiran Desai', false, 2), ('C', 'Jhumpa Lahiri', false, 3), ('D', 'Taslima Nasrin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Kalinga Prize for the popularisation of science is awarded by', null, 'UNESCO has awarded the Kalinga Prize since 1952 (first winner Louis de Broglie), from a donation by Biju Patnaik of the Kalinga Foundation Trust, Odisha, India.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-awards'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question replacing an out-of-date or uncertain item of the 2018 paper. Source: UNESCO, ''Kalinga Prize for the Popularization of Science'', https://en.unesco.org/prizes/kalinga; Wikipedia, ''Kalinga Prize'', https://en.wikipedia.org/wiki/Kalinga_Prize"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2018, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the World Health Organization', false, 1), ('B', 'UNICEF', false, 2), ('C', 'the Nobel Foundation', false, 3), ('D', 'UNESCO', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Where is the headquarters of the Organization of the Petroleum Exporting Countries (OPEC)?', null, 'OPEC was founded in Baghdad in 1960; its secretariat was in Geneva for five years and has been in Vienna, Austria, since September 1965.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-world-organisations'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question replacing an out-of-date or uncertain item of the 2018 paper. Source: Britannica, ''OPEC'', https://www.britannica.com/topic/OPEC; OPEC press release, https://www.opec.org/pr-detail/445-01-sep-2015.html"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2018, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Baghdad', false, 1), ('B', 'Vienna', true, 2), ('C', 'Geneva', false, 3), ('D', 'Riyadh', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Bhutanese Ngultrum is pegged at par (one to one) with', null, 'Since it was introduced in 1974 the Ngultrum has been pegged at par with the Indian rupee.', '[]'::jsonb, (select id from public.subjects where slug = 'english-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-general-knowledge') and t.slug = 'general-knowledge-bhutan-economy'), (select id from public.exam_papers where code = 'me-general-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question replacing an out-of-date or uncertain item of the 2018 paper. Source: Royal Monetary Authority of Bhutan, https://www.rma.org.bt"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (General): BCSE 2018, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the Nepalese rupee', false, 1), ('B', 'the US dollar', false, 2), ('C', 'the Indian rupee', true, 3), ('D', 'the Chinese yuan', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
commit;
