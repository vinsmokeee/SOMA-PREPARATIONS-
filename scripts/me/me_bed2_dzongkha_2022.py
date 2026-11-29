"""ME B.Ed. Paper II (English Language) for DZONGKHA GRADUATES, BCSE 2022 - real paper (PDF sent by the founder, 29 Nov 2026).
In 2022 RCSC numbered this paper "Paper I: English for B.Ed. Dzongkha Graduates"; it is loaded under the latest (2025)
numbering and layout and ADDED to the paper's pattern: A essay any 1 of 3 (30, about 800 words); B comprehension - Q I 15 MCQ
(15) + Q II 4 x 5 (20) = 35; C language and grammar 15 (Q I MCQ, Q II phrasal verbs, Q III homonyms - asked as 4-option MCQs as
in 2025); D precis 20 (100 words). Exam held 7 October 2022.
Repeat (recorded as an appearance, not loaded again): C Q II-1 "The convict is trying to (make up/ make out) the stories" is the
2023 item -> supabase/data/me_bed_repeats_2021_2022.sql. So Section C has 14 items here.
Replaced by new questions of the same kind (marked new):
- B Q I 6 ('socially distanced' - none of metaphor/ personification/ oxymoron/ euphemism clearly fits), 8 (narrative/
  argumentative/ expository: more than one defensible), 10 (odd one out: more than one defensible), 14 (author's intention: no
  option matches the passage well), 15 (meaning of 'normalization': no option is right) -> new items 6, 8, 10, 14, 15.
- C Q III-1 ("communicate ... communication" are not homonyms) -> CN1.
Phrasal-verb items keep the paper's two choices and add two distractors.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_bed2_dzongkha_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]
_h = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_bed2_dzongkha_2023.py"))

BATCH = "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2022, batch 1"
GROUP_TAG = "beddzo2022"
PAPER = "me-bed-2"
SUBJECT = "english-language"
SUBJECT_GROUP = "bed-dzongkha-graduates"
ADDS_TO_PAPER = True
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2022 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}

PASSAGE = "Read the passage below and answer the questions that follow.\n\n" + """Kids getting older younger: Are children growing up too fast?

(By Katie Bishop)

Social media, pampering parents, increased pressure to succeed - 'kids these days' deal with a lot. But is it making them grow up faster or slower than previous generations?

Kids these days don't get to be kids anymore, say the adults who remember a childhood free from the rules, oversight and digital pressures today's young people navigate. In some ways, it may be true. The average parent allows their child a smartphone at age 10, opening up a world inaccessible to previous generations, with unlimited access to news, social media and other privileges previously reserved for adults, forcing them into emotional maturity before they reach adulthood.

There's a term for it: 'KGOY' or 'kids getting older younger', meaning children are more savvy than previous generations.

Rooted in marketing, the idea is because of KGOY, kids have greater brand awareness, so products should be advertised to children rather than their parents. The theory has been around since the noughties, and ever since, experts have attempted to prove out the early demise of childhood by pointing to causes ranging from the age at which they get a smartphone, to the fact that kids are now watching more adult television programmes, to the problem of teenage girls being pressured to think about their appearance due to greater exposure to beauty ideals on social media.

Yet though many worry that kids may seem to be growing up too quickly, there's also evidence that they could, in fact, be maturing more slowly. Gen Z are consistently reaching traditional markers of adulthood such as finishing education and leaving home later than previous generations, and studies have shown that teenagers are engaging in 'adult' activities such as having sex, dating, drinking alcohol, going out without their parents and driving much later than previous generations. Technology may be exposing kids more, making them intellectually savvier. Yet whether they are actually growing up more quickly may be a matter of perspective. It may also be time to update what we think of as the milestones of maturation, and what it really means to grow up fast. What is childhood?

To understand how we measure growing up, it's important to think about what most people mean by "childhood" and "adulthood". Excluding biological measures such as when children hit puberty, our understanding of childhood is largely a social construction. People have different views of what it means depending on when and where they've grown up, making it difficult to measure or quantify. In most countries, people are considered adults from the age of 18, but this varies. In Japan, you are legally a child until you are 20, while in other countries such as Iran, individuals as young as nine years old can be treated as adults in law. Definitions of childhood have also varied historically: in the 19th Century, it was common for children under the age of 10 to work, and the idea of being a "teenager" didn't really exist until the 1940s. Before then, adolescents were simply seen to transition straight from childhood to adulthood.

How, then, do we understand the idea of growing up more quickly - and is it really the case? "The basic stages of children's development aren't changing," says Shelley Pasnik, senior vice president and director of the Center for Children and Technology, a research group based at the Education Development Center, New York. "The external world is constantly shifting, but children's cognitive and emotional milestones stay the same.

And Pasnik points out, it's difficult to measure and quantify the idea of "growing up" in a social and cultural sense. There are so many cross-cultural, linguistic and developmental aspects to childhood that it's almost impossible to pinpoint any one thing as being the primary influence on how quickly children grow and age.

There's also evidence people tend to idealise their own childhood, imagining it as a more carefree and happy time. It's possible adults who complain that children today are maturing more rapidly may well be comparing them to a skewed and nostalgic view of their own youth that doesn't quite compare to reality.

'Media-delivered ideas'

"What has changed is [kids'] exposure to information," says Pasnik, "through video platforms to caregiver phones; social media platforms and interactive speakers with unlimited capacity to push content." Children are now constantly getting what Pasnik calls "media-delivered ideas" - content aimed at adults and viewed mostly over the internet - much sooner than previous generations. "There is increased exposure to violent or sexual content at a younger age, which causes a desensitization and normalization, because children's brains aren't fully developed to process this in a way that an adult brain can," says Dr Willough Jenkins, an inpatient director of psychiatry at Rady Children's Hospital, San Diego. "Of course, part of the exposure is to other people, too. Children can communicate with strangers without supervision, which leads to an increased risk of cyberbullying or adult conversations that they are not equipped to handle."

There is increased exposure to violent or sexual content at a younger age, which causes a desensitization and normalization - Willough Jenkins

All of this, says Pasnik, can lead to children confronting adult realities before they are developmentally ready to do so - something that is often interpreted as 'growing up too quickly'. Jenkins is quick to point out, however, that technology is neither bad nor good, and that there's plenty of scaremongering around youth's increased access to social media. It's an oft-cited anecdote that in previous generations parents worried about their children watching television, and now social media has become the new societal ill for people to fear.

In fact, exposure to content not available to previous generations can be a good thing. Technology enables children to independently seek knowledge and to think critically, due to their access to a wider range of sources. For children in remote areas, the ability to find more knowledge and social connections outside their immediate family can be invaluable, as can accessing support and community for minority groups.

Or staying young longer?

Technology is far from the only social force affecting how children develop, and at what pace. Over the past few decades, parenting has become more intensive in the US and many other countries, and children today can expect more structured play, extracurricular activities and parental than previous generations.

The topic of how this affects children is hotly debated - one argument is that heightened expectations placed on children to optimise their time in adult-like ways lead to unnecessary stress (and a loss of an important, carefree stage of childhood), while another argument is that they lead to a generation of pampered young adults unable to think for themselves (and a prolonged and unhealthy childhood). "There's been quite a bit of discussion especially in recent years, about children's lives becoming more institutionalized and controlled," says William Corsaro, a professor emeritus of sociology at Indiana University. He points to hovering parents and children's involvement in extracurricular activities and lessons outside school, and to "overstate" fears about children's safety and lower birth rates (meaning fewer at-home playmates) as factors that make children mature more slowly. This theory is echoed by Jean Twenge in her 2017 book iGen. Based on a survey of 11 million US- based young people, Twenge argued that kids born after 1995 are, contrary to much popular wisdom, growing up more slowly, engaging in milestones traditionally considered "adult" far later than their older counterparts.

This is, in part, because smartphones allow children to socialize from their own home, making them less likely to engage in activities such as drinking with peers or sex, but she also points to an evolutionary idea known as 'life history theory', which classifies maturation of species into "slow" and "fast" strategies - the safer the environment, the more slowly they have to mature. Today, in an age of low birth-rates and high life-expectancies, children tend to be closer to their parents and grow up in a safer environment, and thus can mature more slowly. This means that they aren't pushed towards independence in the same way that children growing up in a fast maturation environment - what previous generations experienced - might be.

In an age of low birth-rates and high life-expectancies, children tend to be closer to their parents and grow up in a safer environment, and thus can mature more slowly

Although something of a wildcard, the pandemic also seems to be exacerbating this trend. Children stayed at home instead of going to school, weren't able to travel to attend university and were furloughed from the jobs that offered a first taste of independence. By most traditional measures they were unable to grow up at the rate that children just a few years ahead of them had done - yet by other measures they were exposed to uncomfortable truths and social responsibilities such as mask-wearing that forced them to confront the adult world more quickly.

A matter of perspective

Though evidence indicates that in a cultural and social sense children aren't growing up any more quickly than they ever have, this may be to do with how we understand what it means to grow up. Viewed one way, children really are growing up more slowly, seemingly kept young by a socially distanced and digital world where their parents are their closest real-life companions. Viewed another way, children are simply showing how it looks to mature in today's world. In fact it could be easy to argue that a broader view of life outside a hometown and local friendship circles given by technology, or an ability to navigate an online world, is just as valid a set of milestones and markers of growing up as having sex, drinking, driving and moving out of the family home.

Ultimately there are many factors that influence the rate at which children mature, and the circumstances are highly individual. Our understanding of where childhood ends and adulthood begins - and the line that separates them - is blurry, and subjective. Society isn't static - it's constantly evolving, and so what childhood looks and feels like is constantly evolving too. Getting 'older' might seem more complicated these days, but kids don't know the difference, just as their parents didn't know a life without the internet or television or telephones - or whatever it was their own parents worried was making them grow up too fast or slow."""
PRECIS = """There is an enemy beneath our feet - an enemy more deadly for his complete impartiality. He recognizes no national boundaries, no political parties. Everyone in the world is threatened by him. The enemy is the earth itself. When an earthquake strikes, the world trembles. The power of a quake is greater than anything man himself can produce. But today scientists are directing a great deal of their effort into finding some way of combating earthquakes, and it is possible that at some time in the near future mankind will have discovered a means of protecting itself from earthquakes.

An earthquake strikes without warning. When it does, its power is immense. If it strikes a modern city, the damage it causes is as great as if it has struck a primitive village. Gas mains burst, explosions are caused and fires are started. Underground railways are wrecked. Buildings collapse, bridges fall, dams burst, gaping crevices appear in busy streets. If the quake strikes at sea, and huge tidal waves sweep inland. If it strikes in mountain regions, avalanches roar down into the valley.

Consider the terrifying statistics from the past 1755: Lisbon, capital of Portugal - the city destroyed entirely and 450 killed. 1970: Peru: 50,000 killed. In 1968 an earthquake struck Alaska. As this is a relatively underpopulated part, only a few people were killed. But it is likely that this was one of the most powerful quakes ever to have hit the world. Geologists estimate that during the tremors, the whole of the state moved over 80 feet farther west into the Pacific Ocean. Imagine the power of something that can move an entire subcontinent! This is the problem that the scientists face. They are dealing with forces so immense that man cannot hope to resist them. All that can be done is to try to pinpoint just where the earthquake will strike and work from there. At least some precautionary measures can then be taken to save lives."""

G = "me-bed-2-beddzo2022-cp"
C, M = "passage", "mcq"
mcq, pv, hom = _h["mcq"], _h["pv"], _h["hom"]

def cq(pos, stem, kp, model, marks=5):
    return dict(key=f"B{pos}", real=True, type=C, marks=marks, topic="Comprehension", group=G, pos=pos + 1, stem=stem + f" ({marks} marks)", key_points=kp, model=model)

ESSAY = _h["ESSAY"]
MCQS = """Question I (15 x 1 = 15 marks). Write the letter of the correct answer, e.g. 1 (C).
1. All the following are true EXCEPT (A) Increased exposure to the content in the social media leads kids being insensitive. (B) Restrictive and structured environments help children grow faster these days. (C) Pandemic is also a cause for taking away children's independence. (D) Kids of today are getting older at a very young age.
2. "The theory has been around since the noughties." The meaning of the word 'noughties' is (A) first misbehaviour done in a life (B) first decade of the century (C) first few years of childhood (D) first few years of marriage
3. According to the author, children's lives are now institutionalized because (A) they love playing in an organised manner. (B) they make the system. (C) their activities are organized and designed by parents. (D) they are exposed to media which gives a wider perspective.
4. 'Technology may be exposing kids more, making them intellectually savvier. Yet whether they are actually growing up more quickly may be a matter of perspective.' The overall tone of the above lines is (A) pessimistic. (B) optimistic. (C) sceptical. (D) frustrating.
5. "- the safer the environment, the more slowly they have to mature." The above line means (A) Safety of the environment is proportional to maturity. (B) Safe environment is equivalent to maturity of a child. (C) Safer the environment, lower the maturity of a child. (D) Safer environment ensures greater physical growth of a child.
6. (New question) According to Jean Twenge's book iGen, kids born after 1995 are (A) growing up faster than earlier generations. (B) growing up more slowly than earlier generations. (C) growing up at exactly the same pace. (D) skipping adolescence altogether.
7. According to the author, teenage girls feel pressured to live up to ideals of beauty because of (A) parental influence (B) influence of social media (C) luxurious lifestyle (D) socio-economic growth
8. (New question) According to Shelley Pasnik, what has really changed for children today? (A) Their cognitive and emotional milestones. (B) Their exposure to information. (C) The age at which they reach puberty. (D) The legal age of adulthood.
9. "...they were exposed to uncomfortable truths and social responsibilities such as mask-wearing that forced them to confront the adult world quicker." The antonym of the word 'confront' is (A) oppose (B) meet (C) avoid (D) attack
10. (New question) Which of the following does the passage give as a BENEFIT of technology for children? (A) It forces them into emotional maturity. (B) It helps children in remote areas find knowledge and social connections. (C) It stops them from communicating with strangers. (D) It makes them leave home earlier.
11. "Society isn't static - it's constantly evolving, and so what childhood looks and feels like is constantly evolving too." The word 'static' is an example of (A) verb (B) adverb (C) adjective (D) noun
12. "The pandemic also seems to be exacerbating this trend." The synonym of the word 'exacerbate' is (A) amplify (B) simplify (C) beautify (D) nullify
13. According to the author, the subjectivity pertaining to the slim difference between childhood and adulthood is closely associated with (A) evolving society (B) mindset of children (C) biological differences (D) parental care
14. (New question) In Japan, according to the passage, a person is legally a child until the age of (A) 9 (B) 16 (C) 18 (D) 20
15. (New question) The word 'desensitization' in "which causes a desensitization and normalization" means (A) becoming more easily upset. (B) becoming less sensitive or shocked over time. (C) becoming physically weaker. (D) becoming more alert to danger."""
KEY = "1 B, 2 B, 3 C, 4 C, 5 C, 6 B, 7 B, 8 B, 9 C, 10 B, 11 C, 12 A, 13 A, 14 D, 15 B"

Q = [
dict(key="E1", real=True, type="essay", marks=30, topic="Essay writing", stem=ESSAY + "Private sectors must equally take part in the growth and development of economy of a country. Argue.",
     key_points=[("Introduction: role of the private sector and a clear stand (it must share equally with the government)", 4),
                 ("Arguments: job creation for youth, innovation and efficiency, revenue and taxes, reduces dependence on the state and on imports, diversifies the economy beyond hydropower", 9),
                 ("Bhutanese context and examples: CSI/ cottage and small industries, tourism, agriculture, IT; government policies (Economic Development Policy, GMC, credit access)", 9),
                 ("Challenges and what is needed: small market, access to finance, skills, regulation; partnership (PPP) with government", 5), ("Conclusion", 3)],
     model="""Outline (800-word essay):
Introduction - A country's economy grows fastest when the government and the private sector work as equal partners. In Bhutan, where the government has long been the main employer, a strong private sector is essential.
Arguments - The private sector creates jobs, which Bhutan urgently needs as many young graduates look for work or leave the country. Private businesses bring innovation, efficiency and competition, pay taxes that fund public services, and help diversify the economy beyond hydropower and imports.
Bhutanese context - Cottage and small industries, tourism, agriculture and food processing, construction and IT all depend on private enterprise. Government initiatives such as the Economic Development Policy, easier credit and Gelephu Mindfulness City aim to make the private sector an engine of growth.
Challenges - A small domestic market, limited access to finance, shortage of skills and complex regulations hold private firms back. These can be addressed through public-private partnerships, simpler rules, skills training and fair access to credit.
Conclusion - Development cannot rest on the government alone; the private sector must take an equal share for Bhutan to become a self-reliant, prosperous nation."""),
dict(key="E2", real=True, type="essay", marks=30, topic="Essay writing", stem=ESSAY + "Is a lesser interesting job with better pay and benefits a good choice? Argue.",
     key_points=[("Introduction and clear stand", 4), ("Arguments for: financial security, family responsibilities, debt, benefits, stability and work-life balance; meaning can be found outside work", 9),
                 ("Arguments against/ counterpoints: job satisfaction, motivation, mental health, growth, productivity and long-term happiness (GNH)", 9),
                 ("Balanced judgement with Bhutanese examples (emigration for pay, civil service vs private jobs)", 5), ("Conclusion", 3)],
     model="""Outline (800-word essay):
Introduction - Many people today must choose between a job they love and a less interesting one that pays better. I argue that a better-paid job can be a sensible choice, provided it does not destroy one's well-being.
For - Good pay and benefits bring financial security, let people support their families, pay loans and save for the future, and often give stable hours and better work-life balance. Many Bhutanese go abroad for exactly these reasons. Passion and meaning can also be found outside work - in family, community service, hobbies and faith.
Against - A job with no interest can lead to boredom, low motivation, stress and poor performance. Job satisfaction contributes to happiness and mental health, which GNH values above income. Interesting work also gives chances to grow and contribute.
Judgement - The best choice depends on one's circumstances: when responsibilities are heavy, better pay may be wiser; when needs are met, meaningful work matters more. One can also move towards more meaningful work over time.
Conclusion - A less interesting but better-paid job is not 'selling out'; it is a good choice when it secures our needs and leaves room for meaning in life."""),
dict(key="E3", real=True, type="essay", marks=30, topic="Essay writing", stem=ESSAY + "Young minds are likely to lose the sense of values that their parents had with the change in time. Discuss.",
     key_points=[("Introduction: values (respect, compassion, honesty, driglam namzha, tha damtshig, ley jumdrey) and the claim", 4),
                 ("Why values may be lost: modernisation, urbanisation, social media and foreign culture, materialism, busy parents, nuclear families, peer pressure", 9),
                 ("Counterpoint: youth also hold new positive values (environment, equality, volunteering - e.g. De-suung); values change rather than vanish", 7),
                 ("How to preserve values: family role models, value education in schools, religion and community, media", 7), ("Conclusion", 3)],
     model="""Outline (800-word essay):
Introduction - Bhutanese parents grew up with strong values: respect for elders, compassion, honesty, tha damtshig and ley jumdrey, and driglam namzha. Many fear that young people are losing these values as times change.
Why values may weaken - Rapid modernisation and urban life, constant exposure to foreign culture through social media and TV, growing materialism, busy parents with little time for children, nuclear families without grandparents, and peer pressure all pull young people away from traditional values. Rising problems such as substance abuse and disrespect are often cited as signs.
Counterpoint - Values are not simply being lost; they are changing. Many youth care strongly about the environment, equality and service, as seen in De-suung volunteers and youth groups. They express respect and compassion in new ways.
Preserving values - Parents must model the values they want to see; schools should teach values through Educating for GNH; monasteries, community elders and media can reinforce them; youth should be given responsibility and voice.
Conclusion - Change in time need not mean loss of values if families, schools and communities pass them on actively."""),
cq(0, PASSAGE + "\n\n" + MCQS, [(x, 1) for x in KEY.split(", ")],
   "Answers: " + KEY + "\n1: the passage says structured, controlled childhoods make children mature MORE SLOWLY, so (B) is false. 5: in a safer environment children mature more slowly. 14: 'In Japan, you are legally a child until you are 20.'", marks=15),
cq(1, "Question II. 1) According to the author, \"Kids are getting older younger\". Do you agree? Justify your stand with any two reasons.",
   [("Clear stand", 1), ("Two reasons from the passage or own experience (e.g. early smartphones and exposure to adult content vs. reaching adult milestones later, protective parenting, safer environments)", 4)],
   "I partly agree. On one hand, children get smartphones at around ten and are exposed to news, social media and adult content much earlier, so they know about adult realities and become 'savvy' younger. On the other hand, the passage shows that in many ways they grow up more slowly: they finish education, leave home and take on adult activities later, because parents protect them closely and life is safer. So children today grow up faster in knowledge but slower in independence."),
cq(2, "Question II. 2) Suggest any two ways how social media contributes to rob the childhood in the Bhutanese society.",
   [("Way 1 explained in Bhutanese context (e.g. replaces outdoor play, traditional games and family time)", 2.5),
    ("Way 2 explained (e.g. early exposure to violent/ sexual/ adult content, cyberbullying, pressure about appearance and status, addiction affecting sleep and studies)", 2.5)],
   "First, social media takes the place of play and family time: many Bhutanese children now spend hours on phones instead of playing khuru, degor or football, helping in the fields or listening to grandparents' stories, so they miss the carefree, active side of childhood. Second, it exposes children too early to adult content - violence, sexual material, rumours and pressure about looks and possessions - and to cyberbullying by strangers, forcing them to face adult worries before they are ready."),
cq(3, "Question II. 3) How are we similar to and different from the author's perspective? Cite any one similarity and a difference.",
   [("One similarity explained (e.g. Bhutanese children also get phones early; parents worry about technology)", 2.5),
    ("One difference explained (e.g. in Bhutan children still take responsibilities early - farm work, caring for siblings, boarding school - and extended families; less 'intensive parenting' in rural areas)", 2.5)],
   "Similarity: as in the author's account, Bhutanese children now get smartphones early and are exposed to social media and adult content, and Bhutanese parents too worry that their children are 'growing up too fast'. Difference: unlike the over-protected children described by the author, many Bhutanese children, especially in rural areas, still take on adult responsibilities early - helping on the farm, looking after younger siblings or living in boarding schools - and grow up in extended families rather than with parents as their only close companions."),
cq(4, "Question II. 4) Social construction and parents can play a pivotal role in protecting the childhood. Suggest any two ways.",
   [("Way 1 (e.g. parents set limits on screen time, supervise online activity and spend quality time)", 2.5),
    ("Way 2 (e.g. society/ schools create safe spaces for play, age-appropriate content rules, awareness and digital literacy, community activities)", 2.5)],
   "First, parents can set clear limits on screen time, use parental controls, talk openly with children about what they see online and spend quality time with them through play, stories and outings, so that children enjoy a balanced childhood. Second, society can protect childhood by providing safe playgrounds and youth programmes, enforcing rules on age-appropriate content and advertising, and teaching digital literacy in schools, so that children use technology wisely without being pushed into adult worries too early."),
mcq("C1-1", "He asked me what I ______ with the paintbrush.", ["have been doing", "had done", "have done", "will do"], "B", "Reported speech in the past takes the past perfect: 'had done'."),
mcq("C1-2", "I have no experience, so I'm ______ a disadvantage when it comes to job interviews.", ["at", "for", "with", "in"], "A", "The fixed phrase is 'at a disadvantage'."),
mcq("C1-3", "\"Sweet are the uses of adversity, which, like the toad, ugly and venomous, wears yet a precious jewel in his head.\" The above is an example of", ["an interrogative sentence.", "a declarative sentence.", "an imperative sentence.", "an exclamatory sentence."], "B",
    "It states an idea (with inverted word order), so it is declarative."),
mcq("C1-4", "\"To eat a sumptuous and healthy meal is my desire that I live by.\" The phrase 'To eat' (with its object) is the", ["verb", "subject", "adjective", "predicate"], "B", "The infinitive phrase 'To eat a sumptuous and healthy meal' is the subject of 'is'."),
mcq("C1-5", "Choose the correct sentence (the cat and the mouse).", ["Having jumped up, the cat pounced.", "The cat pounced when the mouse jumped up.", "Having jumped up, the cat pounced the mouse.", "Having up jumped the cat, the mouse pounced."], "B",
    "(B) is clear and grammatical; 'pounce' needs 'on' before an object, and (A)/(D) are unclear or ungrammatical."),
pv("C2-2", "The convention was ______ due to the pandemic.", "called up", "called off", "called in", "called on", "B"),
pv("C2-3", "The speaker ______ on me.", "hung off", "hung up", "hung out", "hung around", "B"),
pv("C2-4", "Seldon had an emotional ______ today in the gathering.", "breakdown", "break off", "breakout", "break-in", "A"),
pv("C2-5", "We'll ______ with this computer until we buy a new one.", "get to", "get by", "get over", "get across", "B"),
dict(hom("CN1", "Please book the hall for Friday, and bring the book you borrowed.", "book", verb_first=True), real=False, new=True),
hom("C3-2", "The set up of the house for the new couple was elegantly done but later it was set on fire by the miscreants.", "set"),
hom("C3-3", "There is too much polish on the brass but they need to polish the decor.", "polish"),
hom("C3-4", "Do not water the lawn as there is enough water.", "water", verb_first=True),
hom("C3-5", "His naive conduct as an intern made others conduct well.", "conduct"),
dict(key="D1", real=True, type="descriptive", marks=20, topic="Precis writing",
     stem="Read the information given below carefully and write a précis in not more than 100 words: in one paragraph, including the main points, with a short title. (20 marks)\n\n" + PRECIS,
     key_points=[("Suitable short title", 2), ("Earthquakes are an impartial enemy threatening everyone, more powerful than anything man makes; scientists seek ways to combat them", 5),
                 ("They strike without warning and cause huge damage in cities and villages alike: fires, collapses, burst dams, tidal waves, avalanches; examples (Lisbon 1755, Peru 1970, Alaska)", 5),
                 ("Forces too immense to resist; scientists can only try to predict where quakes strike so that precautions can save lives", 4),
                 ("One paragraph, own words, within 100 words, correct language", 4)],
     model="""Title: The Enemy Beneath Our Feet
Earthquakes are an impartial enemy that threatens everyone, regardless of nation or politics, and their power exceeds anything man can produce. They strike without warning and devastate modern cities as badly as villages: gas mains burst, fires break out, buildings, bridges and dams collapse, and tidal waves or avalanches follow. History records terrible losses, as in Lisbon in 1755 and Peru in 1970, while the 1968 Alaska quake moved the whole state westward. Since such forces cannot be resisted, scientists are trying to predict where earthquakes will strike so that precautions can save lives. (96 words)"""),
]
