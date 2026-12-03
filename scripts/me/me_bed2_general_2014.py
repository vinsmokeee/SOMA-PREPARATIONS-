"""ME B.Ed. Paper II (English Language) for GENERAL GRADUATES (B.Ed. General / Primary and B.Ed. Secondary), BCSE 2014 -
real paper (PDF from the RCSC past-papers page: a cover sheet + all 11 numbered pages present). In 2014 RCSC numbered it
"Paper I: English for B.Ed General Graduates"; it is loaded under the latest (2025) numbering and layout and ADDED to the
paper's pattern: A essay (30, about 1000 words); B comprehension 35; C grammar and language 15; D precis 20. Exam held
5 January 2015 (BCSE 2014; 3 hours + 15 minutes reading). Passage: the story "City Girl" (a city woman unprepared for a
hurricane). Precis: about 375 words on Gandhi's unfinished work (egalitarian social order, trusteeship).
Layout changes to follow 2025:
- The 2014 paper put Comprehension first (Section A) and Writing second (Section B); they are loaded as 2025's Section B
  (comprehension) and Section A (essay). Essays: the paper asked for about 800 words marked 10/10/10; loaded with the 2025
  instruction (about 1000 words; 15/10/5). All three topics loaded (2025 offers two).
- Comprehension: 2014 had Q 1 = 15 MCQs (15) + Q 2 = six short questions (3, 2+3, 3, 4, 3, 2 = 20) = 35. All real items are
  kept and grouped into 5-mark parts so the section has 2025's shape (one 5-mark MCQ part + six 5-mark parts = 35):
  B0 = MCQs 1-5, B1 = MCQs 6-10, B2 = MCQs 11-15 (each 5 x 1); B3 = Q2-1 + Q2-6 (3 + 2 = 5); B4 = Q2-2 (2 + 3 = 5);
  B5 = Q2-3 + Q2-4 (3 + 4 -> 2 + 3); B6 = Q2-5 (3 -> 5, now also asks for advice on what to do next).
- Section C: Q 1 (MCQ) loaded as printed; Q 2 (choose from the pair in brackets) keeps the paper's two choices and adds two
  wrong ones (2018-2023 method); Q 3 ("construct a sentence using each word in the given grammatical form") is asked as
  4-option MCQs - choose the sentence that uses the word in that form - since 2025 Section C is 15 MCQs.
- Precis: the paper asked for a summary of not more than 100 words ("or one third of the length") of a 375-word extract;
  2025 asks for 150 words of a longer text. The 100-word limit is kept (150 words would be 40% of this extract); marks
  are the 2025 20.
Replaced by new questions of the same kind (marked new):
- C Q1-5 "I prefer tea ____ coffee" (to / over) - "prefer X over Y" is also accepted by current dictionaries (Oxford
  Learner's Dictionaries "prefer" https://www.oxfordlearnersdictionaries.com/definition/english/prefer ; Jakub Marian
  "Prefer to or prefer over" https://jakubmarian.com/prefer-to-or-prefer-over-which-preposition/), so two keys -> CN1
  ("senior to").
- C Q2-1 "Mother has a headache. We (are to, ought to) be quiet." - "We are to be quiet" (be + to-infinitive for an
  instruction) is also correct English, so two keys -> CN2 (phrasal verb "called off").
Kept with a note: C Q1-1 "children play ____ the street" - key (b) 'in': "in the street" is the usual phrase for being in
the roadway itself (children playing, cars) in both British and American usage (UsingEnglish forum "In/on the street"
https://www.usingenglish.com/forum/threads/in-on-the-street.288249/ ; Christian Science Monitor "Heard it on - or in? -
the street" https://www.csmonitor.com/2007/0629/p18s02-hfes.html). FLAG for the editor: 'on' is sometimes heard; confirm.
Comprehension keys from the page images: Q 14 underlines "insidiously", Q 15 underlines "given the circumstances".
No repeats: no stem, essay theme, passage or precis matches a live B.Ed. English item (bedstems.json, incl. 2018-2025) or
the 2015 paper. Closest: essay 1 (responses to student problems rest on outdated assumptions about discipline) vs the 2020
General Graduates essay (discipline - teachers' or parents' responsibility?) and the Dzongkha Graduates essay (punishment
replaced by counselling): different questions, kept.
Text repairs (printing slips): MCQ 3 option (A) loses a stray closing quotation mark (options B-D shortened with "..."); precis "brother hood" -> "brotherhood", "all one could do, was" -> "all one could do was".
Essay 3 (youth suicide) model answer follows safe-messaging practice (no methods; help-seeking stressed).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_bed2_general_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]
_h = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_bed2_general_2023.py"))

BATCH = "ME B.Ed. Paper II (General Graduates, English): BCSE 2014, batch 1"
GROUP_TAG = "bedgen2014"
PAPER = "me-bed-2"
SUBJECT = "english-language"
SUBJECT_GROUP = "bed-general-graduates"
ADDS_TO_PAPER = True
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}

PASSAGE = "Read the story given below carefully and answer the questions that follow. Use your own words in your answers as far as possible.\n\n" + """City Girl

I am a city girl at heart. I've never milked a cow - never wanted to.

I was shocked when I attended my first "pig pickin" after my husband and I moved to North Carolina from Boston. I had to avert my eyes from the huge pig, skin and head still on, splayed open across an oil drum that had been sawed in half lengthwise and fitted with hinges so it opened and closed. This, I later learned, was called a "pig cooker." Part of the pig's insides were chopped up in a pan beside it and referred to as "barbecue." Seeing all of this did not improve my appetite.

"Y'all in thuh country now, gul," the host told me happily, apparently thrilled to be the one to indoctrinate me into country living.

When, at 8 months pregnant, I volunteered to chaperone my son's strawberry picking field trip, the other mothers looked at me strangely. I thought strawberries grew on tall bushes, not low to the ground. All that squatting sent me into early labour.

You should keep these incidents in mind in order to understand my attitude when I heard a "huge hurricane" was headed toward our town. I thought back to the snowstorms forecast during my days growing up in Philadelphia. The "20 inches" predicted by the weatherman never seemed to materialize.

The local newspaper ran a long checklist of things townspeople should get to prepare for the hurricane. My neighbour, Wayne, aware that I was new to town, made a point of giving me a copy of the list. I took a cursory glance and thought nothing more of it.

While my neighbours were running around taping their windows, buying fresh batteries, and prepping their generators, I was, quite literally, sitting in my glass house playing with the kids on the floor.

The rains started at 2 o'clock in the afternoon. To my amazement, this was exactly what the weatherman had predicted. These were no ordinary rains, either. From my glass living room, I could no longer see the front lawn or the trees. The rain was as thick as a woollen curtain. By nightfall, my husband's car had begun to float out of the driveway. The water started insidiously creeping up our front steps, overturning potted plants and benches in its wake.

"This is unbelievable!" I yelled. I reached for the phone to dial Wayne. He had been born and raised in these parts; surely he would know what to do. "Wayne," I said worriedly into the receiver. "The water is coming up our front steps. It's almost to our door!"

"Ours, too," he said, quite calmly, I thought, given the circumstances.

"What should I do?"

"Put out your sandbags. It will keep the water out as long as it doesn't get too high."

"Sandbags?"

"You didn't get any?" he asked in disbelief. "They were on the list."

No, I didn't."""

PRECIS = """The work which Gandhiji had taken up was not only the achievement of political freedom but also the establishment of a social order based on truth and non-violence, unity and peace, equality and universal brotherhood and maximum freedom for all. The unfinished part of his experiment was perhaps even more difficult to achieve than the achievement of political freedom. In the political struggle the fight was against a foreign power and all one could do was either join it or wish it success and give it their moral support. In establishing a social order of the pattern there was a likely possibility of a conflict arising between groups and classes of our own people. Experience shows that man values his possessions even more than his life because in the former he sees the means for perpetuation and survival of his descendants even after his body is reduced to ashes. A new order cannot be established without changing the mind and attitude of men, for at some stage or the other, the 'haves' have to yield place to the 'have-nots' to achieve a kind of egalitarian society.

The root cause of class conflict is possessiveness or the acquisitive instinct. So long as the ideal that is to be achieved is one of securing maximum material satisfaction, possessiveness is neither suppressed nor eliminated but grows on what it feeds.

If egalitarianism is to endure, it has to be based not on the possession of the maximum material goods by a few or by all but on voluntary enlightened renunciation of those goods, which cannot be shared by others or can be enjoyed only at the expense of others. This calls for substitution of spiritual values for purely material ones. Mahatma Gandhi has shown us how the acquisitive instinct inherent in man could be transmuted by the idea of trusteeship by those who 'have' for the benefit of all those who 'have not', so that instead of leading to exploitation and conflict - it would become a means and incentive for the amelioration and progress of society respectively."""

G = "me-bed-2-bedgen2014-cp"
C, M = "passage", "mcq"
mcq, pair = _h["mcq"], _h["pair"]
MCQ_HEAD = "Choose the correct answer and write the letter, e.g. 16 (C). (5 x 1 = 5 marks)\n"

def cq(pos, stem, kp, model):
    return dict(key=f"B{pos}", real=True, type=C, marks=5, topic="Comprehension", group=G, pos=pos + 1, stem=stem + " (5 marks)", key_points=kp, model=model)

def blk(pos, stem, kp, model):  # a block of five 1-mark MCQs (the marks are already in MCQ_HEAD)
    return dict(key=f"B{pos}", real=True, type=C, marks=5, topic="Comprehension", group=G, pos=pos + 1, stem=stem, key_points=kp, model=model)

def fill(key, stem, opts, ans, exp, real=True):
    return mcq(key, "Choose the most suitable answer to complete the sentence: " + stem, opts, ans, exp, real)

def form(key, word, gform, opts, ans, exp):
    return mcq(key, f"In which sentence is the word '{word}' used correctly {gform}?", opts, ans, exp)

ESSAY = _h["ESSAY"]

Q = [
dict(key="E1", real=True, type="essay", marks=30, topic="Essay writing", stem=ESSAY + "Many of the responses to student problems in schools today are based on outdated assumptions about discipline. Do you agree? Why and why not?",
     key_points=[("Introduction: what the outdated assumptions are (obedience through fear, punishment fixes behaviour, one rule for all, behaviour separate from learning) and a clear stand", 5),
                 ("Reasons to agree: punitive responses (shouting, humiliation, suspension, extra work) treat symptoms, not causes (home problems, learning difficulties, mental health, substance use); fear damages relationships and learning; corporal punishment banned", 9),
                 ("Reasons to disagree/ balance: many schools now use counselling, positive discipline, restorative practices; clear rules and consequences are still needed", 6),
                 ("Better approaches: understanding causes, positive discipline, restorative conversations, counselling and parent partnership, engaging teaching, teacher as role model", 6),
                 ("Conclusion", 4)],
     model="""Outline (1000-word essay):
Introduction - Older ideas of discipline assume that students obey only out of fear, that punishment cures misbehaviour, and that the teacher's job is to control rather than understand. I largely agree that many school responses still rest on these assumptions.
Why I agree - Common responses - scolding in public, standing outside the class, extra cleaning, fines, suspension - deal with the behaviour but not its cause. A student who is late, rude or absent may be caring for siblings, facing problems at home, struggling to read, depressed or using drugs. Punishment humiliates, breaks the teacher-student relationship, makes students hide problems and can push them out of school. Research and policy have moved on: corporal punishment is banned in Bhutanese schools and positive discipline is promoted.
The other side - Not every school is outdated: many have counsellors, school-based guidance, wellbeing programmes and restorative practices. Students still need clear rules, fair consequences and firmness; discipline is not the same as permissiveness.
Better responses - Find out why the student behaves as they do; use positive discipline (praise, clear expectations, logical consequences); restorative conversations where the student repairs harm; refer to counsellors; work with parents; make lessons engaging so students are less disruptive; teachers model self-control and respect.
Conclusion - Discipline should mean teaching self-discipline, not inflicting pain. Responses built on understanding and respect produce lasting change in a way that fear-based ones cannot."""),
dict(key="E2", real=True, type="essay", marks=30, topic="Essay writing", stem=ESSAY + "We hear many stories about teachers getting into unethical relationships with students. What could be the causes and what would be your prevention strategies?",
     key_points=[("Introduction: what an unethical teacher-student relationship is (romantic/ sexual relationships, grooming, favouritism, exploitation) and why it is a grave breach of trust and of the teachers' code of conduct and law", 5),
                 ("Causes: misuse of power and trust, weak personal ethics, isolation and poor supervision (boarding schools, remote postings), unclear boundaries, social media contact, students' vulnerability, under-reporting and weak action", 9),
                 ("Prevention by the teacher: professional boundaries, open-door practice, no private online contact, never alone with a student in private, follow the code of conduct, report concerns", 7),
                 ("Prevention by the school/ system: ethics training, clear policies and reporting channels, child-protection education for students, supervision, swift action against offenders, counselling for victims", 6),
                 ("Conclusion", 3)],
     model="""Outline (1000-word essay):
Introduction - Teachers hold great power and trust. A romantic or sexual relationship with a student, grooming, or using a student for personal gain is an abuse of that power: it harms the child, breaks the teachers' code of conduct and is a crime when the student is a minor.
Causes - A teacher's weak moral values or misuse of authority; the closeness of boarding schools and remote postings with little supervision; blurred boundaries (private tuition, late-night chatting on social media, gifts); the vulnerability of students who seek affection or help with marks; small age gaps between young teachers and senior students; and a culture of silence in which victims fear to report and cases are hushed up.
My prevention strategies as a teacher - Keep clear professional boundaries; meet students in open places or with the door open; avoid private messaging and social media friendship with students; treat all students fairly without favourites; know and follow the code of conduct; report any concern about a colleague.
School and system - Ethics and child-protection training for all staff; clear written policies; safe, confidential reporting channels for students; age-appropriate education on rights and safe relationships; supervision in hostels; prompt investigation and firm action, including dismissal and prosecution; counselling and support for victims.
Conclusion - Parents entrust their children to us. Protecting students is every teacher's first duty, and a culture of firm boundaries and zero tolerance keeps schools safe."""),
dict(key="E3", real=True, type="essay", marks=30, topic="Essay writing", stem=ESSAY + "It is believed that there are ONLY TWO causes of youth suicide cases: parents' inappropriate guidance and the school's inappropriate youth programmes. What are your own observations about youth suicides?",
     key_points=[("Introduction: youth suicide as a serious concern in Bhutan and elsewhere; stand that it has many causes, not only two", 5),
                 ("Family and school factors acknowledged (conflict, neglect, high pressure, bullying, exam failure, weak guidance and counselling)", 6),
                 ("Other causes: mental illness (especially depression), substance abuse, relationship problems, unemployment and hopelessness, social media and cyberbullying, stigma that stops help-seeking", 8),
                 ("Prevention: recognising warning signs, talking openly, counselling and mental-health services, life skills, family-school-community partnership, safe help-seeking (counsellors, health centres, helplines)", 7),
                 ("Conclusion", 4)],
     model="""Outline (1000-word essay):
Introduction - The loss of a young person to suicide devastates families and communities, and Bhutan, like many countries, has been concerned about it. In my observation it is never caused by just two things; it usually results from several problems together.
Family and school - Parents' guidance and school programmes do matter: family conflict, neglect, harsh criticism or unrealistic expectations, bullying, academic pressure and exam failure, and too little counselling can all add to a young person's distress.
Other important causes - Mental-health conditions, especially depression, that go unrecognised; alcohol and drug use; broken relationships; unemployment and a sense of hopelessness about the future; cyberbullying and comparison on social media; loneliness; and stigma that makes young people ashamed to ask for help.
What can be done - Teach students, parents and teachers the warning signs (withdrawal, talk of hopelessness, sudden changes in behaviour); talk openly and listen without judging; strengthen school guidance and counselling and mental-health services; teach life skills and coping strategies; involve parents and communities; and make sure every young person knows where to get help - a trusted adult, the school counsellor, a health centre or a helpline.
Conclusion - Blaming only parents or schools oversimplifies a complex problem. Youth suicide can be reduced when families, schools, health services and communities work together and when asking for help is seen as a strength."""),
blk(0, PASSAGE + "\n\nQuestion I (Questions 1-5). " + MCQ_HEAD + """1. What other title might fit this passage best?
(A) "An Urban Attitude" (B) "Learning about Hurricanes" (C) "Picking Strawberries" (D) "Snow Storms that Don't Come"
2. What seems to be the author's main purpose in the first four paragraphs of this passage?
(A) to let the reader know that the narrator went into early labour (B) to let the reader know that the narrator does not like barbecue (C) to let the reader know that the narrator is unfamiliar with country life (D) to let the reader know that the narrator wants to move back to Boston
3. "I had to avert my eyes from the huge pig, skin and head still on, splayed open across half of an oil drum that had been sawed in half lengthwise." Which of the following is the best way to rewrite the sentence while keeping its original meaning as used in the story?
(A) I had to open my eyes to the huge pig, skin and head on, splayed open across an oil drum that had been sawed in half lengthwise. (B) I had to direct my eyes towards the huge pig, ... (C) I had to turn my eyes away from the huge pig, ... (D) I had to fix my eyes upon the huge pig, ...
4. As used in the story, which is the best definition for materialize?
(A) to be false (B) to increase in size (C) to become actual or real (D) to be concerned with consumer goods
5. Which literary term best applies to the following quote: "Y'all in thuh country now, gul."
(A) yarn, meaning an improbable tale (B) trait, characterized as a habit or tendency in one's personality (C) caprice, characterized as expressing fanciful or odd notions (D) vernacular, meaning the native language of people in a particular geographical area""",
   [("1 (A)", 1), ("2 (C)", 1), ("3 (C)", 1), ("4 (C)", 1), ("5 (D)", 1)],
   "1 (A)  2 (C)  3 (C)  4 (C)  5 (D)\n1: the whole story is about a city person's attitude in the country (the hurricane is only one episode). 2: the pig roast, the host's remark and the strawberry trip all show she does not know country ways. 3: 'avert' = turn away. 4: the forecast snow never became real. 5: the host speaks in the local dialect (vernacular)."),
blk(1, "Question I (Questions 6-10), on the story \"City Girl\" above. " + MCQ_HEAD + """6. Which best describes the narrator's attitude in this passage?
(A) disdainful of rural life (B) unaware of country ways (C) anxious to get back to Boston (D) wishful for her children to grow up in the city
7. As used in the middle of the story, which is the best antonym for cursory?
(A) angry and wilful (B) fast and intelligent (C) slow and deliberate (D) slow and superficial
8. What does it mean to literally do something?
(A) to think about doing something (B) to do something exactly as said (C) to do something and regret it later (D) to do something with a bad attitude
9. What message does the author convey by having the narrator wait out the storm in a glass room?
(A) It signifies how vulnerable she is. (B) It signifies the narrator's non-traditional tastes. (C) It lets the reader know that she has not taped up her windows. (D) It lets the reader know she can see everything that's going on.
10. Which best describes the use of "woollen curtain" in this passage?
(A) simile, meaning the direct comparison of two different things using "like" or "as" (B) comic relief, meaning it offers humour in a tense situation (C) personification, meaning something described as if it were human (D) satire, meaning it ridicules the weakness of an institution""",
   [("6 (B)", 1), ("7 (C)", 1), ("8 (B)", 1), ("9 (A)", 1), ("10 (A)", 1)],
   "6 (B)  7 (C)  8 (B)  9 (A)  10 (A)\n6: she is not scornful, just ignorant of country life (she did not know how strawberries grow or what sandbags were for). 7: 'cursory' = quick and superficial, so the opposite is slow and deliberate (careful). 8: 'literally' = in the exact sense of the words - she really was sitting in a glass house. 9: a glass house is the most exposed place in a storm - it shows how unprotected she is. 10: 'as thick as a woollen curtain' compares rain and a curtain using 'as' - a simile."),
blk(2, "Question I (Questions 11-15), on the story \"City Girl\" above. " + MCQ_HEAD + """11. If the story were to continue, what might reasonably happen next? I. Water might get into the house. II. The narrator might flee to Wayne's house for safety. III. The narrator might drive back to the store to get sandbags.
(A) I only (B) I and II (C) II and III (D) I, II, and III
12. Which lesson does the narrator most likely learn during the hurricane?
(A) The early bird catches the worm. (B) Marry in haste and repent at leisure. (C) An ounce of prevention is worth a pound of cure. (D) Actions speak louder than words.
13. How might the narrator have been better able to deal with her immediate problem?
(A) She could have taped her windows. (B) She could have replaced the old batteries in her appliances. (C) She could have prepped her generator. (D) She could have purchased the items from the hurricane list.
14. "The water started insidiously creeping up our front steps, overturning potted plants and benches in its wake." As used in the passage, which of the following explanations best gives the meaning of the word "insidiously"?
(A) Creeping into the house slowly (B) Causing harm gradually (C) Causing a lot of water to flow (D) Slowly overturning things
15. "'Ours, too,' he said, quite calmly, I thought, given the circumstances." The words "given the circumstances" as used in the passage refer to
(A) the condition of her mind (B) the state of the speaker (C) the condition of her house (D) the seriousness of the situation""",
   [("11 (A)", 1), ("12 (C)", 1), ("13 (D)", 1), ("14 (B)", 1), ("15 (D)", 1)],
   "11 (A)  12 (C)  13 (D)  14 (B)  15 (D)\n11: the water is at her door, so it may enter; Wayne's house is flooding too and the car is floating away, so II and III are unlikely. 12: preparing in advance (the list) would have prevented the trouble. 13: her problem is water at the door - the sandbags on the list would have kept it out. 14: 'insidiously' = in a stealthy way that does harm gradually. 15: he was calm considering how serious the flood was."),
cq(3, "Question II. 1. (a) Which do you like better, the country or the city? Why? (b) If you were the narrator, what would you have done differently?",
   [("(a) Clear preference with two or three reasons (e.g. country: clean air, close community, nature; city: services, jobs, convenience)", 3),
    ("(b) Read the hurricane checklist carefully, bought sandbags and other items, taped windows, listened to Wayne/ the forecast, prepared to leave the glass house", 2)],
   "(a) I prefer the country. The air is clean, life is quieter and less expensive, people know and help one another, and children can grow up close to nature and our traditions. Cities offer more services and jobs, but they are crowded, noisy and polluted. (b) If I were the narrator I would have taken the warning seriously: read Wayne's checklist carefully, bought sandbags, batteries and food, taped the windows and asked my experienced neighbours for advice instead of playing on the floor of a glass house."),
cq(4, "Question II. 2. What is the immediate problem of the narrator? How could she have prevented this problem? (2 + 3 marks)",
   [("Problem: flood water rising up the front steps and about to enter the house (car already floating away)", 2),
    ("Prevention: take the hurricane warning seriously; read and follow the newspaper checklist Wayne gave her; get sandbags in advance and put them out", 3)],
   "Her immediate problem is that the flood water has risen up the front steps and is about to enter the house, and she has no sandbags to keep it out (her husband's car is already floating away). She could have prevented it by taking the hurricane warning seriously instead of comparing it with the snowstorms that never came: reading the checklist that Wayne gave her, buying sandbags and the other listed items before the storm and placing the sandbags at the door in time."),
cq(5, "Question II. 3. (a) Describe some aspects of country life as seen by the narrator. (b) What are the incidents in the passage that indicate the narrator's unfamiliarity with country life? (2 + 3 marks)",
   [("(a) Country life as she sees it: pig pickin/ whole pig cooked on a 'pig cooker' called barbecue; local dialect; strawberry-picking trips; close neighbours who help; people who take weather warnings seriously and prepare", 2),
    ("(b) Incidents: shocked by the pig roast and lost her appetite; thought strawberries grew on tall bushes and went into early labour from squatting; glanced at the hurricane list and ignored it; did not know about sandbags", 3)],
   "(a) To the narrator, country life means unfamiliar customs: a 'pig pickin' where a whole pig is roasted on a 'pig cooker' and called barbecue, hosts who speak a broad local dialect, school trips to pick strawberries, and neighbours who are friendly and helpful and take weather warnings seriously, preparing carefully for storms. (b) Her unfamiliarity shows when she has to look away from the roast pig and loses her appetite; when she thinks strawberries grow on tall bushes and the squatting sends her into early labour; when she only glances at the hurricane checklist and plays with the children while neighbours prepare; and when she does not even know what sandbags are for."),
cq(6, "Question II. 4. If you were Wayne receiving the phone call from the narrator, what would your reply be? What practical advice would you give her for the rest of the night?",
   [("Calm, kind reply - reassures her, no blaming", 1),
    ("Practical advice: block the door (towels, sandbags if he can share some), move valuables, documents and electrical items up high, switch off electricity if water enters", 2),
    ("Safety: keep the children together and away from glass, keep phone/ torch ready, move to a higher or safer place or to his house if possible, call emergency services if water rises", 2)],
   "\"Don't panic - we'll get through this. I have a few extra sandbags; I'll bring some over now. Meanwhile, roll towels and blankets against the bottom of the door, lift your valuables, papers and electrical things onto the table or upstairs, and switch off the electricity if water starts coming in. Keep the children with you, away from the glass windows, and keep a torch and your phone charged. If the water keeps rising, come over to our place or call the emergency services - don't try to drive anywhere.\""),
fill("C1-1", "It can be really dangerous when children play ______ the street.", ["on", "in", "at", "up"], "B", "'In the street' is the usual phrase for being in the roadway itself (children playing, cars passing)."),
fill("C1-2", "His parents don't ______ what he does, but they can't stop him.", ["accuse of", "regret of", "approve of", "realize of"], "C", "'Approve of' = think something is good or acceptable; 'accuse' takes 'someone of something', and 'regret'/'realize' take no 'of'."),
fill("C1-3", "Dorji is away on holiday. He ______ to Nepal.", ["is gone", "is been", "has been", "has gone"], "D", "'Has gone to' = went and is still there (he is away); 'has been to' = went and came back."),
fill("C1-4", "Dema doesn't enjoy her work. She is ______ because she does the same thing every day.", ["feeling boring", "has felt boring", "bored", "felt bored"], "C", "'Bored' (-ed adjective) describes how a person feels; 'boring' describes what causes the feeling; 'is felt bored' is not English."),
fill("CN1", "Pema is senior ______ me by two years.", ["to", "than", "from", "over"], "A", "Comparative adjectives from Latin (senior, junior, superior, inferior, prior) take 'to', not 'than'.", real=False),
mcq("CN2", "Choose the correct phrasal verb to complete the sentence: \"The football match was (called off, called up) because of the heavy rain.\"", ["called off", "called up", "called on", "called out"], "A", "'Call off' = cancel; 'call up' = telephone or summon for service; 'call on' = visit; 'call out' = shout or criticise.", real=False),
mcq("C2-2", "Choose the correct phrasal verb to complete the sentence: \"The music is too loud. Please (turn it, put it) down.\"", ["turn it", "put it", "take it", "set it"], "A", "'Turn down' = reduce the volume; 'put down' = place on a surface."),
mcq("C2-3", "Choose the correct phrasal verb to complete the sentence: \"Once he has signed the agreement, he won't be able to back (out of, up of) the scheme.\"", ["out of", "up of", "off of", "down of"], "A", "'Back out of' = withdraw from an agreement or plan."),
mcq("C2-4", "Choose the correct phrasal verb to complete the sentence: \"She goes (in for, up for) yoga and spends half an hour every day standing on her head.\"", ["in for", "up for", "off for", "out for"], "A", "'Go in for' = take part in regularly, have as a hobby."),
mcq("C2-5", "Choose the correct phrasal verb to complete the sentence: \"Unfortunately he was (grown up, brought up) to believe that money was the only thing that mattered.\"", ["grown up", "brought up", "taken up", "held up"], "B", "'Bring up' = raise and educate a child; 'grow up' is intransitive and has no passive."),
form("C3-1", "kill", "as a noun", ["The lion stood guard over its kill.", "Farmers kill weeds with a hoe.", "Too much sugar can kill your appetite.", "They tried to kill time at the airport."], "A", "In (A) 'kill' follows 'its' and names the animal killed - a noun; in the others it is a verb."),
form("C3-2", "contract", "as a verb", ["The workers signed a new contract.", "Metals contract when they are cooled.", "The contract was valid for two years.", "She read the contract carefully."], "B", "In (B) 'contract' (stress on the second syllable) is the verb, meaning to become smaller; elsewhere it is the noun (an agreement)."),
form("C3-3", "beauty", "in its adjective form", ["Paro is a valley of great beauty.", "The villagers worked to beautify the temple.", "The dancers moved beautifully.", "Bumthang is a beautiful valley."], "D", "The adjective form of 'beauty' is 'beautiful'; 'beautify' is a verb, 'beautifully' an adverb and 'beauty' a noun."),
form("C3-4", "friendly", "in its noun form", ["Her friendliness made the new students feel welcome.", "The villagers were friendly to the visitors.", "He tried to befriend the lonely boy.", "They greeted us in a friendly way."], "A", "'Friendliness' is the noun formed from the adjective 'friendly'; 'befriend' is a verb and 'friendly' stays an adjective in (B) and (D)."),
form("C3-5", "match", "as a verb", ["We watched the football match on TV.", "He struck a match to light the lamp.", "Her gho and kira colours match well.", "The match was postponed."], "C", "In (C) 'match' is the verb (to go well together); in the others it is a noun (a game, a stick for fire)."),
dict(key="D1", real=True, type="descriptive", marks=20, topic="Precis writing",
     stem="Given below is an extract of approximately 375 words. Read it carefully and write a précis in not more than 100 words (about one third of the extract): in one paragraph, including the main points, with a short title. (20 marks)\n\n" + PRECIS,
     key_points=[("Suitable short title", 2), ("Gandhi's aim was not only political freedom but a just social order (truth, non-violence, equality, brotherhood, freedom); this unfinished task is harder, as it may set our own classes against each other", 5),
                 ("People value possessions above life; a new order needs a change of attitude, with the 'haves' giving way to the 'have-nots'; possessiveness (acquisitive instinct) is the root of class conflict and grows with material goals", 5),
                 ("Lasting equality needs voluntary renunciation and spiritual in place of material values; Gandhi's trusteeship turns acquisitiveness into a means for the progress of society", 4),
                 ("One paragraph, own words, within 100 words, correct language", 4)],
     model="""Title: Gandhi's Unfinished Task
Gandhi sought not only political freedom but a just social order of equality and brotherhood. This task is harder, since it may set our own classes against each other: people value property above life, so the rich must change their attitude and yield to the poor. Class conflict springs from possessiveness, which grows while material satisfaction remains the goal. Lasting equality therefore needs voluntary renunciation and spiritual values. Gandhi's trusteeship, in which the wealthy hold riches for everyone's good, turns greed into a force for social progress. (about 90 words)"""),
]
