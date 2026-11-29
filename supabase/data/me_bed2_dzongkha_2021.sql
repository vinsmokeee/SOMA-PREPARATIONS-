-- ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2021, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language'), 'comprehension', 'Comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language'), 'essay-writing', 'Essay writing' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language'), 'language-and-grammar', 'Language and grammar' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language'), 'precis-writing', 'Precis writing' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay in about 800 words on the following topic. (Assessed on thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5.) (30 marks)

With the change in time, punishment should be replaced by corrective measures and counselling. Do you agree with the above statement?', 'Outline (800-word essay):
Introduction - In the past, punishment - often physical - was the main way to discipline children and offenders. Today, I agree that punishment should largely give way to corrective measures and counselling.
For - Punishment may stop bad behaviour for a moment but does not address its causes: problems at home, peer pressure, substance use, learning difficulties or mental health. Counselling helps the person understand and change, while harsh punishment can cause fear, anger, low self-esteem and more rebellion. Bhutan has banned corporal punishment and placed guidance counsellors in schools, reflecting a shift to positive discipline that respects the dignity and rights of the child.
Counterpoint - Some argue that without consequences people will not take rules seriously, and that there are too few counsellors. These concerns mean that consequences should remain - but fair, non-violent and corrective, such as making amends, community service or loss of privileges.
Way forward - Positive discipline and restorative practices in schools, trained counsellors, involvement of parents, and clear, consistent rules.
Conclusion - Correction and counselling, supported by fair consequences, build responsible individuals far better than punishment alone.', null, '[{"point": "Introduction and clear stand", "marks": 4}, {"point": "Arguments for corrective measures/ counselling: address root causes, protect dignity and rights of the child, positive discipline, Bhutan''s ban on corporal punishment and school guidance counsellors, better long-term behaviour", "marks": 10}, {"point": "Counterpoints: need for consequences and accountability; counselling alone may not deter; limited counsellors; balance with fair, non-violent consequences", "marks": 8}, {"point": "Ways forward: positive discipline, restorative practices, parent involvement, trained counsellors", "marks": 5}, {"point": "Conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay in about 800 words on the following topic. (Assessed on thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5.) (30 marks)

Social Media has been a blessing with the advent of technology. However, social media has been destroying the social life of young and old even in Bhutan. Argue.', 'Outline (800-word essay):
Introduction - Social media such as Facebook, WeChat, TikTok and YouTube has spread rapidly in Bhutan. It is a blessing in many ways, but I argue that it is harming the social life of both young and old.
Blessings - It connects families with relatives working or studying abroad, spreads news and public information quickly (as during COVID-19), helps small businesses market their products, supports learning and raises funds for good causes.
Harm to social life - People sit together but look at their phones; family meals, conversations and community events are neglected; children play less outdoors; elders and youth alike become addicted; rumours and misinformation spread; cyberbullying and online quarrels damage relationships; constant comparison breeds loneliness and low self-esteem.
Balance - Set phone-free times at home, especially at meals and bedtime; spend time with family and neighbours; teach digital literacy in schools; leaders and parents should model responsible use.
Conclusion - Social media is a useful tool, but when it replaces real relationships it destroys social life; Bhutanese must use it wisely.', null, '[{"point": "Introduction and clear stand", "marks": 4}, {"point": "Blessings: communication with family abroad, information, business and marketing, education, social causes, COVID-19 updates", "marks": 7}, {"point": "How it harms social life: less face-to-face time, family meals and community events neglected, addiction, cyberbullying, misinformation, comparison and loneliness - examples from Bhutan", "marks": 10}, {"point": "Ways to balance: digital discipline, family time, awareness, schools", "marks": 6}, {"point": "Conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay in about 800 words on the following topic. (Assessed on thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5.) (30 marks)

Waste disposal has been a growing concern in Bhutan as the country leaps with growth and development. Therefore, managing waste should be an individual responsibility. Do you agree?', 'Outline (800-word essay):
Introduction - As Bhutan develops, towns grow and consumption rises, producing more plastic and other waste; landfills such as Memelakha are overflowing and littering spoils our environment. I agree that managing waste must begin as an individual responsibility, though not end there.
Individual responsibility - Every piece of waste is produced by a person. Individuals can reduce waste by refusing plastic bags and packaged goods, reuse and repair items, segregate waste at home, compost kitchen waste and never litter. The Constitution makes it the duty of every Bhutanese to protect the environment, and GNH values harmony with nature.
Collective responsibility - Individuals need support: municipalities must provide regular collection and recycling facilities, the government must enforce the Waste Prevention and Management Act, businesses should reduce packaging, and communities and schools can run clean-up and awareness campaigns.
Suggestions - Waste segregation at source, deposit schemes, fines for littering, and education from childhood.
Conclusion - Waste management succeeds only when each individual takes responsibility, supported by strong systems; individual action is the foundation.', null, '[{"point": "Introduction: waste problem in Bhutan (urbanisation, consumerism, Memelakha landfill, littering) and a clear stand", "marks": 4}, {"point": "Why individual responsibility matters: waste starts at home; reduce, reuse, recycle, segregation; behaviour change; GNH and the Constitution''s duty to protect the environment", "marks": 9}, {"point": "Why it is also collective: government infrastructure, collection, recycling, laws (Waste Prevention and Management Act), businesses (packaging), communities", "marks": 9}, {"point": "Suggestions", "marks": 5}, {"point": "Conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'E3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Read the passage below and answer the questions that follow.

OW COVID-19 CAN DAMAGE ALL FIVE SENSES

The virus that causes the disease disrupts not just smell and taste, but all the ways humans perceive the world. For some, the loss may be permanent.

Considering how sick he was, Michael Goldsmith seemed like one of the lucky ones, because he survived. After becoming severely ill with Covid-19 in March 2020, he spent 22 days on a ventilator in the ICU. Fortunately, Goldsmith''s condition improved, and he was moved to an intermediate level of care in the hospital as he recovered. That''s when he began to realize he had lost most of his hearing in his left ear.

"Anything I did hear had to be loud, and then it sounded like Charlie Brown''s teacher," says Goldsmith, now 35, referencing the nonsensical noises the teacher made in the popular cartoon show.

He also had a static sound in that ear that turned out to be tinnitus. After he fully recovered from the infection and went back to his home in Bergenfield, New Jersey, the IT security analyst and father of two saw one doctor after another, seeking relief for his hearing problems. He tried several different prescription medicines, and still he was no better off.

It''s easy to take our senses for granted - until there''s a problem with one of them. This is something many people who suffered from Covid-19 discovered when they unexpectedly lost their senses of smell and taste. More recently, though, it has become apparent that a Covid-19 infection can also affect sight, hearing, and touch.

In the short term and the long run, this virus can affect all the ways we perceive and interact with the world.

Though not life-threatening, "it''s disarming to lose any of these senses, especially as suddenly as happens in the context of this infection," says Jennifer Frontera, a professor of neurology at the NYU Grossman School of Medicine.

Diminished hearing

Like Goldsmith, many people who recovered from Covid-19 continued to experience some auditory loss. In the March issue of the International Journal of Audiology, researchers reviewed published case studies and other reports of Covid-19 symptoms, and they estimate that hearing loss has occurred in about 8 percent of patients who had Covid, while about 15 percent developed tinnitus. The mechanisms aren''t completely understood, but experts suspect the disease may affect the eustachian tube, which connects the middle ear with the throat. "With any viral infection, you can have eustachian tube dysfunction, which can lead to fluid build-up in the middle ear - this acts as a mechanical dampener on the ear drum," explains Elias Michaelides, an associate professor of otolaryngology at Rush University Medical Center in Chicago.

Once someone recovers from the illness, the eustachian tube drains and hearing returns to normal in most cases, though it can take a couple of weeks, he says. In the meantime, taking an oral decongestant and using a nasal steroid spray may help hasten drainage, says Michaelides. But if the virus damages the sensory neurons in the inner ear or cochlea, sudden hearing loss may occur, and it may be permanent. Exactly how this nerve damage happens isn''t clear, though it may have to do with Covid-19''s ability to trigger a cascade of inflammatory effects and small blood vessel damage.

Because Goldsmith''s hearing didn''t improve in his left ear after he fully recovered and tried various prescription medications, he went to see J. Thomas Roland, Jr., Chair of the department of otolaryngology - head and neck surgery at NYU Langone Health. Roland told him he was a good candidate for a cochlear implant, a small electronic device that can directly stimulate the auditory nerve and generate signals that the brain registers as sound.

"The inner ear is a very delicate organ and very susceptible to microvascular problems and inflammation, so I''m not surprised people have experienced hearing loss or tinnitus related to Covid," says Roland.

In September 2020, Goldsmith had a cochlear implant surgically placed in his left ear. It has made a world of difference, he says. "I now have 80 percent recognition of single words, and it''s even higher with full sentences in my left ear." And when the device is on, his tinnitus disappears completely. "I wish I didn''t need this," Goldsmith says, "but I''m glad I had it."

Blurred sight

Other people who''ve had Covid-19 have reported problems with their vision. A study published last year in BMJ Open Ophthalmology found that light sensitivity, sore eyes, and blurred vision are among the more common eye disorders experienced by patients. And in a study involving 400 Covid-19 patients who were hospitalized, researchers found that 10 percent had eye disorders, including conjunctivitis, vision changes, and eye irritation.

"There is definitely a viral load in the eye that causes symptoms, but that doesn''t mean it necessarily causes long-term diseases in the eye," says study co-author Shahzad I. Mian, a professor of ophthalmology and visual sciences at the University of Michigan Medical School.

Still, some doctors are finding that the SARS-CoV-2 virus can increase the risk of blood clots throughout the body, including in blood vessels in the retina, which can cause blurry vision or some degree of vision loss, explains Julia A. Haller, ophthalmologist-in-chief at the Wills Eye Hospital in Philadelphia.

If someone experiences any vision changes possibly related to Covid-19, it''s important for them to see an ophthalmologist as soon as possible, the experts say. "Some forms of vision loss are treatable with medications, depending on how much damage has occurred," Haller says.

Tingling and numbness

A person''s sense of touch also can be affected by a Covid-19 infection, since the disease has been shown to cause persistent neurologic symptoms.

In a study published in May 2021, researchers evaluated 100 people who weren''t hospitalized for Covid-19 but had ongoing symptoms. They found that 60 percent had numbness and tingling six to nine months after the onset of their illness. Sometimes these symptoms were widespread throughout the body; in other instances, they were localized to the hands and feet.

The exact mechanisms behind these stubborn symptoms aren''t well understood, but they most likely relate to local inflammation and local infection with Covid-19 virus in the nerves, explains Igor Koralnik, a professor of neurology at the Northwestern Feinberg School of Medicine and chief of the division of neuroinfectious diseases and global neurology at Northwestern Memorial Hospital in Chicago.

"In most cases, [the numbness and tingling] improves over time," he says. "Everybody goes at their own pace." And in some cases, tingling and other symptoms of neuropathy can be treated with medications like gabapentin, a drug that is used to prevent seizures and relieve nerve pain. Loss of smell and taste

Perhaps the most recognizable effect Covid-19 has on the senses is the one-two punch of lost smell and taste. Elizabeth DeFranco, a medical sales rep in Cleveland, Ohio, experienced both sensory changes shortly after developing a mild Covid-19 infection in June 2020.

"I was eating salt and vinegar potato chips, and I couldn''t taste anything," recalls DeFranco, 58. Then she realized she couldn''t smell anything, either. These losses remain with her to this day, though once in a while she gets a brief whiff of an odor like freshly cut grass.

Viral-induced smell loss existed before anyone had ever heard of Covid-19, but the percentage of people who experience smell dysfunction or loss is much higher with this virus than with other types of infections, experts say. A review of studies published in 2020 found that of 8,000 subjects with confirmed Covid-19, 41 percent experienced problems with smell and 38 percent reported problems with taste. When people who contract Covid-19 lose their sense of smell, a condition called anosmia, they lose it across the board, not just with one type of scent.

Generally speaking, there are two major types of smell loss. Conductive smell loss can occur when nasal congestion or obstruction prevents odor molecules from passing into the nasal cavity. Sensorineural smell loss involves damage or dysfunction to the olfactory neurons, which seems to be what''s happening with Covid-19.

"With Covid-19, most people don''t have a lot of nasal symptoms, and yet smell loss can be fairly severe," says Justin Turner, an associate professor of otolaryngology-head and neck surgery at Vanderbilt University Medical Center and director of the Vanderbilt Smell and Taste Center. "We believe this stems from damage to sustentacular cells that live way up in the nose and are particularly susceptible to infection by the virus."

As people recover from Covid-19, regenerating cells can spring into action and make new functional neurons, Turner explains. This allows most people to regain their sense of smell six to eight weeks after infection - but not everyone does. At that point, doctors may prescribe systemic or topical steroids and sometimes smell conditioning, which involves repeated exposure to essential oils that have different scents. It''s like the olfactory equivalent of physical therapy.

"What you''re doing is exposing the olfactory system to these odorants and helping the brain form new connections," Turner explains. "Once the damage [to neurons] has been done, we''re relying on regenerative capacity in the olfactory system to help people regain their sense of smell." Losing the sense of taste usually goes hand in hand with the loss of smell, says Michael Benninger, professor and chair of the department of otolaryngology -head and neck surgery at the Cleveland Clinic Lerner College of Medicine.

"We are not seeing people who have truly lost their sense of taste [with Covid-19 infection]. When people lose their sense of smell, their taste is diminished" - meaning, their ability to discriminate between different flavors is lost. "If the sense of smell comes back, taste comes back, too," Benninger says.

Since she recovered from Covid-19, DeFranco has tried numerous interventions - including steroid medications, antibiotics, cryotherapy, craniosacral therapy, supplements, homeopathic remedies, and smell retraining. Nothing has helped. So, she has found ways to work around these limitations to protect her safety. She installed additional smoke detectors in her home because she wouldn''t be able to smell smoke. She throws all her food out by the "best by" date and often has a neighbor smell food from her fridge to make sure it hasn''t spoiled.

The worst part: "It is very depressing to think that this anosmia could be forever. I have no enjoyment of food," she says. "I may never be able to appreciate the taste of wine or chocolate or the smell of a barbecue or cookies baking in the oven or the salt in the air when I go to the ocean. No one can really empathize unless it happens to them."

Published September 28, 2021

By Stacey Colino

https://www.nationalgeographic.com/science/article/how-covid-19-can-damage-all-five-senses

Question I (15 x 1 = 15 marks). Write the letter of the correct answer, e.g. 16 (C).
1. (New question) How long did Michael Goldsmith spend on a ventilator in the ICU? (A) 8 days (B) 15 days (C) 22 days (D) 35 days
2. "He also had a static sound in that ear that turned out to be tinnitus." The antonym of the word ''static'' is (A) continuous. (B) dynamic. (C) shrill. (D) still.
3. (New question) According to the passage, about what percentage of Covid patients developed tinnitus? (A) 8 percent (B) 10 percent (C) 15 percent (D) 41 percent
4. "I wish I didn''t need this," Goldsmith says, "but I''m glad I had it." The overall tone of these lines is (A) pessimistic. (B) optimistic. (C) exciting. (D) sad.
5. Goldsmith says, "It has made a world of difference". He says so because (A) he is able to survive from Covid-19. (B) he successfully recovers from his hearing loss. (C) he meets renowned doctors. (D) he doesn''t lose hope amidst troubles.
6. "...though once in a while she gets a brief whiff of an odour like freshly cut grass." The above line triggers (A) visual imagery. (B) auditory imagery. (C) olfactory imagery. (D) gustatory imagery.
7. (New question) What is a cochlear implant, as described in the passage? (A) A nasal spray that drains the eustachian tube. (B) A small electronic device that stimulates the auditory nerve. (C) A drug that relieves nerve pain. (D) A set of essential oils used to retrain smell.
8. All are meanings of ''susceptible'' EXCEPT (A) prone. (B) vulnerable. (C) inclined to. (D) suspect.
9. One of the after-effects of Covid-19 is blurred sight. The antonym of the word ''blurred'' is (A) unclear. (B) vague. (C) clear. (D) dim.
10. Choose the odd one out. (A) Tingling and numbness symptoms occur when affected by Covid-19. (B) Tingling can be cured by the drug gabapentin. (C) Tingling and numbness improve over time in most cases. (D) The most recognizable loss of sense is with that of smell and taste.
11. "No one can really empathize unless it happens to them." The word ''really'' is an example of (A) verb. (B) adverb. (C) adjective. (D) noun.
12. The antonym of ''regenerative'' is (A) degenerative. (B) detached. (C) reformative. (D) progressive.
13. "It''s easy to take our senses for granted..." The above line means (A) it is easy to sacrifice our senses. (B) we appreciate our senses too little. (C) we appreciate our senses wholeheartedly. (D) it is easy to deal with our senses.
14. Which of the following statements captures the essence of the passage? (A) A Covid-19 infected person undergoes various surgeries. (B) A Covid-19 infected person undergoes loss of sight and smell. (C) Covid-19 brings about loss of hearing and sense of touch. (D) A Covid-19 infected person not only loses the senses but also changes the perception.
15. The word ''diminished'' means (A) reduced. (B) different. (C) defective. (D) deliberate. (15 marks)', 'Answers: 1 C, 2 B, 3 C, 4 B, 5 B, 6 C, 7 B, 8 D, 9 C, 10 D, 11 B, 12 A, 13 B, 14 D, 15 A
1: ''he spent 22 days on a ventilator in the ICU''. 3: ''about 8 percent ... hearing loss ... about 15 percent developed tinnitus''. 10: (A)-(C) are about tingling and numbness; (D) is about smell and taste.', null, '[{"point": "1 C", "marks": 1}, {"point": "2 B", "marks": 1}, {"point": "3 C", "marks": 1}, {"point": "4 B", "marks": 1}, {"point": "5 B", "marks": 1}, {"point": "6 C", "marks": 1}, {"point": "7 B", "marks": 1}, {"point": "8 D", "marks": 1}, {"point": "9 C", "marks": 1}, {"point": "10 D", "marks": 1}, {"point": "11 B", "marks": 1}, {"point": "12 A", "marks": 1}, {"point": "13 B", "marks": 1}, {"point": "14 D", "marks": 1}, {"point": "15 A", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2021-cp', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B0', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'B0' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 8.0, 1 from me_q where key = 'B0';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 5.0, 2 from me_q where key = 'B0';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 2.0, 3 from me_q where key = 'B0';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 1) "I was eating salt and vinegar potato chips, and I couldn''t taste anything," recalls DeFranco. With reference to these lines, explain any TWO feelings you would encounter if you were in her place. (5 marks)', 'First, I would feel shocked and frightened: suddenly not tasting food I know well would make me worry that something serious was wrong with my body. Second, I would feel deeply sad and frustrated, like DeFranco, because the joy of eating - favourite foods, festival meals with family - would be gone, and no treatment seemed to help; I might also feel lonely because others cannot truly understand the loss.', null, '[{"point": "Feeling 1 named and explained (e.g. shock/ fear on suddenly losing taste)", "marks": 2.5}, {"point": "Feeling 2 named and explained (e.g. sadness/ depression at losing the enjoyment of food, worry about safety, frustration that treatments fail, loneliness)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2021-cp', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'B1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 2) What is the term used for the loss of sense of smell? Explain the types of smell loss. (5 marks)', 'Loss of the sense of smell is called anosmia. There are two main types. Conductive smell loss happens when nasal congestion or a blockage prevents odour molecules from passing into the nasal cavity. Sensorineural smell loss involves damage to or dysfunction of the olfactory neurons; this is what seems to happen with Covid-19, where the virus damages supporting (sustentacular) cells high in the nose.', null, '[{"point": "Anosmia", "marks": 1}, {"point": "Conductive smell loss: congestion/ obstruction stops odour molecules reaching the nasal cavity", "marks": 2}, {"point": "Sensorineural smell loss: damage or dysfunction of the olfactory neurons (as with Covid-19)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2021-cp', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'B2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 3) DeFranco found ways to live within her limits after being infected with Covid-19. How did she ensure her food safety? (5 marks)', 'Because she cannot smell or properly taste food, DeFranco throws out all her food by its ''best by'' date, and she often asks a neighbour to smell food from her fridge to check that it has not gone bad. (She also installed extra smoke detectors for her safety at home.)', null, '[{"point": "Throws all food out by the ''best by'' date", "marks": 2.5}, {"point": "Often asks a neighbour to smell food from her fridge to make sure it has not spoiled", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2021-cp', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'B3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 4) "In the short term and the long run, this virus can affect all the ways we perceive and interact with the world." With reference to this line, how far do you agree or disagree? Give two justifications. (5 marks)', 'I largely agree. The passage shows Covid-19 affecting every sense: Goldsmith lost most of his hearing in one ear and needed a cochlear implant, showing long-term damage to how he hears the world. DeFranco still cannot smell or taste months later, which changes how she eats, cooks, stays safe and enjoys life, while other patients suffer blurred vision and numbness for many months. However, many people recover their senses within weeks, so the effect is not permanent for everyone.', null, '[{"point": "Clear stand (agree to a large extent)", "marks": 1}, {"point": "Justification 1 from the passage (e.g. hearing loss/ tinnitus, Goldsmith''s permanent loss needing an implant)", "marks": 2}, {"point": "Justification 2 (e.g. vision problems, numbness, long-lasting anosmia changing DeFranco''s daily life and enjoyment)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2021-cp', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'B4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"I hoped that I ______ get a scholarship in India."', null, 'After a past-tense reporting verb (''hoped''), ''will'' becomes ''would''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'can', false, 1), ('B', 'would', true, 2), ('C', 'must', false, 3), ('D', 'will', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'We sympathize ______ her in her turbulent times.', null, '''Sympathize with'' someone.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'at', false, 1), ('B', 'on', false, 2), ('C', 'about', false, 3), ('D', 'with', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"Cowards die many times before their deaths." The above sentence is an example of', null, 'It makes a statement, so it is assertive (declarative).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'an imperative sentence.', false, 1), ('B', 'an assertive sentence.', true, 2), ('C', 'an interrogative sentence.', false, 3), ('D', 'an exclamatory sentence.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"He is too good to be true." The above line means', null, '''Too ... to'' = ''so ... that ... cannot''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'He is so good that it can be true.', false, 1), ('B', 'He is really good to be true.', false, 2), ('C', 'He is so good that it cannot be true.', true, 3), ('D', 'He is not so good.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the incorrect sentence.', null, 'With ''neither ... nor'' and singular subjects the verb is singular: ''demonstrates''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The news on TV is refreshing.', false, 1), ('B', 'Neither Dema nor Tobgay demonstrate the meditation skills.', true, 2), ('C', 'People have donated a great amount for the good cause of the village.', false, 3), ('D', 'Either Sonam or Tenzin will initiate the programme.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct phrasal verb to complete the sentence: We''re going to have to ______ our trip to Spain until September.', null, '''put off'' fits the meaning.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'put off', true, 1), ('B', 'put on', false, 2), ('C', 'put up', false, 3), ('D', 'put through', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct phrasal verb to complete the sentence: I ______ Pema Sedey today at the supermarket. It was great to see her.', null, '''ran into'' fits the meaning.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ran out of', false, 1), ('B', 'ran down', false, 2), ('C', 'ran over', false, 3), ('D', 'ran into', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct phrasal verb to complete the sentence: I''m so tired of Sophie ______ her engagement ring all the time.', null, '''showing off'' fits the meaning.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'showing in', false, 1), ('B', 'showing up', false, 2), ('C', 'showing off', true, 3), ('D', 'showing around', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct phrasal verb to complete the sentence: The police would not ______ to the kidnapper''s demands.', null, '''give in'' fits the meaning.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'give up', false, 1), ('B', 'give away', false, 2), ('C', 'give in', true, 3), ('D', 'give out', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct phrasal verb to complete the sentence: I thought I would ______ for a cup of coffee. Is that okay?', null, '''drop in'' fits the meaning.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'drop in', true, 1), ('B', 'drop off', false, 2), ('C', 'drop by on', false, 3), ('D', 'drop out', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"What is that little object? I object to his defamation." How is the word ''object'' used, first and then second time?', null, 'The first ''object'' names a thing (noun); the second is an action (verb).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C3-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'noun, then verb', true, 1), ('B', 'verb, then noun', false, 2), ('C', 'verb both times', false, 3), ('D', 'noun both times', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"Did you set up the display? The set-up was awesome." How is the word ''set'' used, first and then second time?', null, 'The first ''set'' is an action (verb); the second names a thing (noun).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C3-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'verb both times', false, 1), ('B', 'noun, then verb', false, 2), ('C', 'verb, then noun', true, 3), ('D', 'noun both times', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"She conflicts with the idea of digital mechanism; however, that conflict is resolved with ease later by the Chairperson." How is the word ''conflict'' used, first and then second time?', null, 'The first ''conflict'' is an action (verb); the second names a thing (noun).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C3-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'verb, then noun', true, 1), ('B', 'noun both times', false, 2), ('C', 'verb both times', false, 3), ('D', 'noun, then verb', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"They suspect him of that heinous crime, and that suspect had misguided the police." How is the word ''suspect'' used, first and then second time?', null, 'The first ''suspect'' is an action (verb); the second names a thing (noun).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C3-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'noun both times', false, 1), ('B', 'verb, then noun', true, 2), ('C', 'verb both times', false, 3), ('D', 'noun, then verb', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'Read the information given below carefully and write a précis in not more than 100 words: in one paragraph, including the main points, with a short title. (20 marks)

Although stupidity is commonly defined as ''a lack of normal intelligence'', stupid behaviour is not the behaviour of a person lacking in intelligence but the behaviour of a person not using good judgement or sense. In fact, stupidity comes from the Latin word that means ''senseless''. Therefore, stupidity can be defined as the behaviour of a person of normal intelligence who acts in a particular situation as if he or she isn''t very bright. Stupidity exists at three levels of seriousness.

First is the simple, relatively harmless level. Behaviour at this level is often amusing. It is humorous when someone places the food from a fast food restaurant on the roof of the car while unlocking the door and then drives away with the food still on the roof. We call this absent-minded. The person''s good sense or intelligence was temporarily absent. At this level, other than passing inconvenience or embarrassment, no one is injured by the stupid behaviour.

The next type-serious stupidity-is more dangerous. Practical jokes such as putting sugar in the salt shakers are at this level. The intention is humorous, but there is a chance of harm. Irresponsible advice given to others is also serious stupidity. An example is the person who plays psychiatrist on the basis of an introductory psychology course or doing a TV program on psychiatry. The intention may be to help, but if the victim really needs psychiatric help an amateur will only worsen the situation. Even worse is the third kind of stupidity. Kind people, who would never injure another living being, stupidly throw away a box of six-week-old kittens along a country road. Lacking the heart to kill the poor things, they sentence them to almost certain death from wild animals, infections, exposure or the wheels of a passing vehicle. Yet they are able to tell themselves that they will find nice homes'' or ''animals can get along in the wild''. Another example of this kind of stupidity is the successful local businessman who tries to have as many office affairs as he can get away with. He risks the loss of his business and his home. He fails to see that what he is doing is wrong. His is the true moral stupidity of a person not willing to think about the results of his actions or take responsibility for them. The common defense of a person guilty of stupidity is - ''But I didn''t think…. ''This, however, is not a proper excuse, especially when serious or harmful stupidity is involved.', 'Title: The Three Levels of Stupidity
Stupidity is not a lack of intelligence but the failure of a normally intelligent person to use good judgement; the word itself means ''senseless''. It has three levels. The first is harmless absent-mindedness, such as driving off with food left on the car roof, causing only embarrassment. The second, serious stupidity, includes practical jokes and irresponsible advice, which may cause harm. The worst is moral stupidity, like abandoning kittens on a roadside or risking family and business through affairs, where people refuse to think about consequences. Saying ''I didn''t think'' is no excuse, especially when harm results. (100 words)', null, '[{"point": "Suitable short title", "marks": 2}, {"point": "Stupidity is not lack of intelligence but failure to use good judgement (''senseless''); exists at three levels", "marks": 4}, {"point": "Level 1: simple, harmless, often amusing absent-mindedness (food on the car roof)", "marks": 3}, {"point": "Level 2: serious stupidity - practical jokes, irresponsible advice - with risk of harm", "marks": 3}, {"point": "Level 3: worst - kind people abandoning kittens, the businessman risking all; moral stupidity of not thinking about or owning the results; ''I didn''t think'' is no excuse", "marks": 4}, {"point": "One paragraph, own words, within 100 words, correct language", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'precis-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'D1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'D1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 10.0, 1 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 7.0, 2 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 3.0, 3 from me_q where key = 'D1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"We must record the meeting, because the record of the last one was lost." How is the word ''record'' used, first and then second time?', null, 'The first ''record'' is an action (verb); the second names a thing (noun).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'CN1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'noun, then verb', false, 1), ('B', 'verb both times', false, 2), ('C', 'noun both times', false, 3), ('D', 'verb, then noun', true, 4)) as v(label, body, ok, pos) where me_q.key = 'CN1';
commit;
