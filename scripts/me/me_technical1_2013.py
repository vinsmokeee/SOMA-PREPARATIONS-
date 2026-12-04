"""ME Technical Paper I, BCSE 2013 (real questions + new replacements), round 1 of the older years. PDF sent by the founder
(exam held 12 October 2013, cover: "100 [70 marks for Part A - English & GK; 30 marks for Part B - Dzongkha]"; the
PDF is the 2013 paper, not a copy of another year). Questions join the 2025 bank (pattern from me_technical1_2025.py).
2013 layout: case study 3 x 10 (30), FOUR topical questions (any two, 10 each), 20 MCQs, Dzongkha comprehension
5 x 3 = 15, translation 15. Re-laid to the LATEST (2025) layout: the comprehension is re-marked 5 x 4 = 20 (see FIT at
the end; key points scaled); everything else already matches.
The Dzongkha text layer of this PDF (DDC_Uchen with a Unicode map) was compared with the page images and matches.
Replaced by NEW items of the same kind (marked new):
- Topical Q1 (the "present PDP government" and its Prime Minister's grievance hearings - a 'current' office-holder
  that is out of date) -> N-B1, the same issue (direct grievance hearings by leaders) without naming a government.
- MCQ 6 (first India joint co-ordinated patrol in the Andaman Sea - India-Indonesia patrols began in 2002, the 2013
  'first' was with Myanmar, which is not an option: no correct key) -> N1 (Palk Strait).
- MCQ 10 (Sport of Kings - horse racing and polo are both called that: two keys) -> N2 (first modern Olympics).
- MCQ 13 (first airline to let flyers surf the net - claims differ, not confirmable) -> N3 (World Wide Web at CERN).
Kept with a note: MCQ 2 (NIST 2013 ytterbium record was for stability), MCQ 4 (Croatia was the 28th EU member in 2013;
the UK left in 2020), MCQ 7 (worded in the present tense in 2013), MCQ 9 ('died recently' = 2010), MCQ 16 ('as of 2012';
Malala Yousafzai, 17, became the youngest laureate in 2014), Topical Q2 (describes the 2013 YDMSS policy).
Repeats left out (the newer copy keeps it; year 2013 to be recorded as an appearance). MCQ 19 (host of the 2016
Summer Olympics) is the same question as Technical Paper I 2016 N3 (a new item written this round):
('me-technical-1', 'The 2016 Summer Olympic Games were held in', 2013, 'Technical Paper I 2013 MCQ 19')
('me-technical-1', 'Which continent has the highest number of countries?', 2013, 'Technical Paper I 2013 MCQ 5')
Sources checked: Election Commission of Bhutan, National Assembly Elections 2013 report (turnout 66.1%),
https://www.ecb.bt/rnp/election.pdf ; Muenselling Institute history (school started 23 Feb 1973),
https://muensellinginstitute.edu.bt/Aboutus/Document/history.htm ; NIST, 'NIST Ytterbium Atomic Clocks Set Record for
Stability' (Aug 2013), https://www.nist.gov/news-events/news/2013/08/nist-ytterbium-atomic-clocks-set-record-stability
Answers and marking guides were written by Claude: please check before publishing. Dzongkha answers need a fluent
Dzongkha reader's check.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_technical1_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]
CS, TOP, M, C, T = "analytical", "long_answer", "mcq", "passage", "translation"

BATCH = "ME Paper I (Technical): BCSE 2013, older years round 1"
GROUP_TAG = "2013r1"
PAPER = "me-technical-1"
SUBJECT = "language-general-knowledge"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "BCSE 2013 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2013,
          "url": "https://rcsc.gov.bt/technical-paper-1/"}
DZ = "Dzongkha: please have a fluent Dzongkha reader check it before publishing."
G1, D1 = "me-technical-1-2013r1-cs", "me-technical-1-2013r1-dz"

CASE = """Read the following passage and answer ALL THREE questions.

This passage details the life and career of Althea Gibson, an African-American pioneer in the sport of tennis.

Today, watching Venus and Serena Williams dominate the sport of women's tennis with their talent and flair, it is hard to imagine that just over fifty years ago African-American tennis players were barred from competing on the grandest stages of their sport. Jackie Robinson broke the color barrier in Major League Baseball in 1947, but the walls that kept African-Americans from playing professional sports did not come tumbling down overnight. Almost four years passed from Jackie Robinson's major league debut until a female African-American made a similar impact upon the sport of women's tennis. That woman's name was Althea Gibson.

Althea Gibson was born on a cotton farm on August 25, 1927, in Silver, South Carolina. The early stages of the Great Depression forced her sharecropper father to move the family from the bucolic Silver to the urban bustle of New York City when she was just three years old. As a child growing up in the Harlem section of the Manhattan, Althea found she had an affinity for athletics. Basketball and paddle tennis were her favorite sports, and she excelled at both. In fact, her talent at paddle tennis was so remarkable that in 1939 she won her age group at the New York City paddle tennis championships. Shortly after, a very good friend of Althea's suggested that she try lawn tennis. She showed an incredible aptitude for the sport and her play caught the attention of members of the predominately African-American Harlem Cosmopolitan Tennis Club, who helped her raise money to become a member. At the age of fourteen, Althea took her first real tennis lesson at the club under the tutelage of one-armed tennis coach Fred Johnson. She would never look back.

A year later in 1942, the major governing body for African-American tennis tournaments—the American Tennis Association (ATA)—sponsored the New York Girls Singles Championship at Althea's club. With her aggressive and dominating style of play, she won the title easily. It was her first of what was to be many victories, on and off the court.

Althea dropped out of high school shortly after winning the New York Girls Championship. She found the classes boring and wanted to concentrate on tennis. Her decision raised many eyebrows amongst members of the ATA, who had hoped that she would become one of the sport's new stars. She was encouraged to leave New York City and move to Wilmington, North Carolina to live with the family of Hubert Eaton, a wealthy doctor who was active in the African-American tennis community. Dr. Eaton welcomed Althea into his family. He not only offered her guidance with her tennis career, he also convinced her to finish the remaining three years of high school. While living with the Eaton family in Wilmington, she would travel around the country to compete in ATA tournaments. By the time she graduated in 1949, Althea had already won the first two of what would be ten consecutive ATA national titles. She was regarded by many as one of the most impressive young talents in the female game, but because of segregation she was not permitted to practice on any of the public courts in Wilmington. She was also yet to be invited to any of the major segregated tournaments.

By early 1950 Althea was making some headway. She was the first African American to play in the national indoor tournament, where she finished second. Althea believed her two national championships and her strong showing at the indoor tournament was proof that she was one of female tennis's elite players. She and the ATA tried to lobby the United States Lawn Tennis Association (USLTA) for an invitation to the 1950 U.S. Nationals, but despite the ATA's efforts and Althea's obvious merit, the USLTA failed to extend her an invitation.

Not every member of the USLTA was pleased with the organization's decision. Former U.S. National and Wimbledon champion Alice Marble wrote a scathing editorial in the July 1950 issue of American Lawn Tennis magazine criticizing the USLTA's segregationist stance. Ms. Marble wrote, "The entrance of (African-Americans) into national tennis is as inevitable as it has proven in baseball, in football, or in boxing; there is no denying so much talent…If Althea Gibson represents a challenge to the present crop of players, then it's only fair that they meet this challenge on the courts." The editorial caused a national uproar that quickly led the USLTA to finally extend Althea an invitation to play in the 1950 U.S. Nationals tournament. This invitation would open many doors for Althea, and the following year she was the first African American to compete at Wimbledon.

It took a few years for Althea to adjust to the world-class level of play. She won her first major tournament in 1956 and would dominate the sport for the next five years, winning six doubles titles and a total of eleven Grand Slam events including the U.S. Nationals and Wimbledon twice. Yet even at the height of her career as an international tennis champ, Althea was forced to endure discrimination. She was often refused hotels rooms and reservations at restaurants simply because of her skin color.

Althea once said that her extraordinary success was the product of being "game enough to take a lot of punishment along the way." The pioneering example set by Althea Gibson paved the way for future generations of African-American tennis players, and proved that beyond her tennis glory she was a true champion of the human spirit."""

DZP = """འོག་གི་ཡིག་བཤད་པ་འདི་ ལྷག་ཞིནམ་ལས་ དྲི་བ་༥བཀོད་ཡོད་མི་ཚུ་གི་ལན་བྲིས།

དཔྱེ་གཏམ་ཟེར་མི་འདི་ རང་གིས་བཤད་པའི་གཏམ་འདི་ གཞན་གྱིས་ཡིད་ཆེས་བསྐྱེད་ཚུགསཔ་ བཟོ་ནིའི་དོན་ལུ་ ཧེ་མའི་ཕམ་རྒན་ཤོས་ཚུ་གིས་ ཚིག་ཉུང་སུ་ཅིག་ནང་ དོན་ཕུན་སུམ་ཚོགསཔ་འབད་ སླབ་ནི་ཡོད་པའི་གཏམ་ཅིག་ དཔྱེ་འབད་བཞག་སྟེ་ སླབ་སྲོལ་ཡོད་མི་ལུ་གོཝ་ཨིན། བདེན་ཁུངས་མེད་པའི་ གཏམ་ཅིག་ཨིན་རུང་ དེ་ནང་ལུ་དཔྱེ་གཏམ་ཚུ་བཙུགས་ཏེ་ སླབ་ཚུགས་པ་ཅིན་ དེ་ཡང་བདེན་ཁུངས་ཡོད་པའི་ གཏམ་བཟུམ་ཅིག་སྦེ་ མཐོང་ནིའི་ཁྱད་པར་ཚུ་ཡོདཔ་ཨིན།

དཔྱེ་གཏམ་འདི་ བློ་གི་རྒྱན་ཆའམ་ གཏམ་གྱི་རྒྱན་ཆ་ཅིག་འབདཝ་ལས་ བློ་གི་བར་ན་ དཔྱེ་གཏམ་བཙུགས་ཏེ་སླབ་དགོཔ་འདི་ ཁག་ཆེཝ་ཨིན། ཨིན་རུང་ དྲག་རང་དྲགན་ ཨའི་གི་ཨོམ་ཡང་དུག་ལུ་འགྱུར། ཟེར་དོ་བཟུམ་ བློ་གི་བར་ན་ དཔྱེ་གཏམ་དྲག་རང་དྲག་པ་ཅིན་ གཞན་གྱིས་ཧ་མ་གོཝ་འགྱོ་ནི་དང་ དོན་དག་འབྱང་ནིའི་ ཉེན་ཁ་ཚུ་ཡོདཔ་ཨིན།

དཔྱེ་གཏམ་འདི་ སྔ་ལོང་པའི་མི་གནགཔ་འཛོམས་ས་དང་། ཁྲིམས་དང་འབྲེལ་བའི་བློ་སླབ་ས། གསལ་བཤད་འབད་ས། མི་རྒན་ཤོས་འཛོམས་ས། རྫོང་ཁ་ལེགས་ཤོམ་འབད་ ཤེས་མི་ཚུ་འཛོམས་ས་ལུ་ བློ་གི་བར་ན་ དུམ་གྲ་རེ་བཙུགས་ཏེ་སླབ་པ་ཅིན་ བྱ་ཆི་ཆི་དང་ འོས་འབབ་ཆེ་ཏོག་ཏོ་མཐོང་ནི་ཨིན། དེ་འབདཝ་ད་ དཔྱེ་གཏམ་འདི་ ན་གཞོན་ཚུ་འཛོམས་ས་དང་ དཔྱེ་གཏམ་ཧ་མ་གོ་མི་ཚུ་འཛོམས་ས་ དེ་ལས་བློ་སླབ་ནི་གི་ དུས་ཚོད་ལེ་ཤ་མེད་ས་ཚུ་ནང་ལུ་ དཔྱེ་གཏམ་འདི་ ལག་ལེན་འཐབ་ནི་དྲགས་པ་ཅིན་ བློ་ཧ་མི་གོ་ནི་དང་ ཉན་མི་ཚུ་ རྩིག་མུག་ལང་པའི་ གཞི་ལུ་འགྱོ་ནིའི་ ཉེན་ཁ་ཚུ་ཡོདཔ་ཨིན།

བློ་གི་བར་ན་ དཔྱེ་གཏམ་བཙུགས་ཏེ་སླབ་ད་ བརྗོད་དོན་བརྡ་སྤྲོད་འབད་ནི་དང་ གཞན་གྱིས་ཡིད་ཆེས་བསྐྱེད་ནི་ལུ་ རྒྱབ་སྐྱོར་སྦོམ་རང་འབདཝ་ལས་བརྟེན་ཏེ་དང་། དཔྱེ་གཏམ་བཙུགས་ཏེ་སླབ་པའི་ཚིག་འདི་ རྣ་བར་ཧནམ་མ་ཚད་ ཚིག་གི་ནུས་པ་ཡང་ ཆེ་ཏོག་ཏོ་འགྱོཝ་ལས་བརྟེན་ཏེ་ སྙན་རྩོམ་གྱི་གྲངས་སུ་ བརྩིཝ་ཨིན་པས་ལགས།"""

TR = """The dream of opening a hair salon for Pinga from Dorokha might not remain a dream anymore. The 15-year-old teenager is already enrolled in a 'hair dressing' village skill development training programme that the Ministry of Labour and Human Resources is conducting since August 13.

Holding a hair dryer, which he said, was seeing and using for the first time, Pinga seemed happy that he was learning to use the machine. He added, "If I can open a salon, it will be good income for me in my village".

Pinga, who dropped school after class VIII because of domestic problem, cut his own hair, his family members', friends' and some villagers' as well."""


def mcq(key, stem, opts, ans, exp, issues=None):
    d = dict(key=key, real=True, type=M, topic="General knowledge", stem=stem, opts=opts, ans=ans, exp=exp)
    if issues:
        d["issues"] = issues
    return d


def new(key, stem, opts, ans, exp):
    return dict(key=key, new=True, type=M, topic="General knowledge", stem=stem, opts=opts, ans=ans, exp=exp)


def top(key, topic, stem, kp, model, real=True, issues=None):
    d = dict(key=key, type=TOP, marks=10, topic=topic, stem=stem + " (10 marks)", key_points=kp, model=model)
    d.update(real=True) if real else d.update(new=True)
    if issues:
        d["issues"] = issues
    return d


Q = [
dict(key="A1", real=True, type=CS, marks=10, topic="Case study", group=G1, pos=1, stem=CASE + """

Question 1 (2+8=10 marks)
What is the main purpose of the passage? Mention four story elements that support the main purpose of the passage.""",
     key_points=[("Main purpose: to tell the story of Althea Gibson as a pioneer who broke the colour barrier in women's tennis and to celebrate her courage and spirit (paving the way for later African-American players)", 2),
                 ("Four supporting story elements, 2 marks each, e.g.: humble rural birth and move to Harlem; early talent (paddle tennis 1939, first lesson at 14, ATA title 1942); Dr Eaton's support and ten ATA titles yet barred from public courts; USLTA refusal and Alice Marble's editorial leading to the 1950 U.S. Nationals invitation; first African American at Wimbledon (1951) and eleven Grand Slam titles; continued discrimination (hotels, restaurants) and her 'game enough' quote", 8)],
     model="""Main purpose: the passage tells the life story of Althea Gibson to show how she became the first African-American woman to break the colour barrier in top-level tennis, and to praise her as "a true champion of the human spirit" who paved the way for later players such as Venus and Serena Williams.

Story elements that support this purpose:
1. Humble beginnings: she was born on a cotton farm in Silver, South Carolina, and her sharecropper father moved the family to Harlem during the Great Depression.
2. Early talent and support: she won the New York City paddle tennis championship for her age group in 1939, the Harlem Cosmopolitan Tennis Club raised money for her membership, she took her first lesson at fourteen and won the ATA New York Girls title in 1942.
3. Barriers of segregation: although she won ten consecutive ATA national titles and Dr Hubert Eaton helped her finish school, she was not allowed to practise on public courts in Wilmington and was not invited to the major tournaments; the USLTA refused to invite her to the 1950 U.S. Nationals.
4. The breakthrough: Alice Marble's editorial caused a national uproar, the USLTA invited her to the 1950 U.S. Nationals, and in 1951 she became the first African American to play at Wimbledon.
5. Success despite discrimination: from 1956 she won eleven Grand Slam events, including Wimbledon and the U.S. Nationals twice, while still being refused hotel rooms and restaurant tables because of her colour.

(Any four elements, clearly linked to the purpose, earn full marks.)"""),
dict(key="A2", real=True, type=CS, marks=10, topic="Case study", group=G1, pos=2, stem="""Question 2 (10 marks)
What does Gibson's quote, "game enough to take a lot of punishment along the way," suggest about her character?""",
     key_points=[("Meaning of the quote: she was willing and brave enough ('game') to endure hardship, insult and defeat ('punishment') to reach her goal", 3),
                 ("Character traits named: courage, resilience/ perseverance, determination, mental toughness, dignity/ patience in the face of discrimination", 4),
                 ("Evidence from the passage: segregation and exclusion from courts and tournaments, refused hotel rooms and restaurants even as a champion, years of adjustment before her first major win", 3)],
     model="""In sport, a person who is "game" is willing to try and to keep going. By saying she was "game enough to take a lot of punishment along the way", Gibson means that her success came from accepting hardship, insults and setbacks without giving up.

The quote suggests that she was:
1. Courageous - she was ready to enter a sport where African Americans were not welcome.
2. Resilient and persevering - she kept playing and winning ATA titles even though segregation stopped her from practising on public courts in Wilmington and from entering the major tournaments.
3. Determined and patient - when the USLTA refused to invite her to the 1950 U.S. Nationals, she and the ATA kept pressing for her right to play; it then took her a few years at world level before she won her first major title in 1956.
4. Mentally tough and dignified - even as a world champion she was refused hotel rooms and restaurant reservations because of her skin colour, yet she did not let this stop her.

So the quote shows a modest, tough and determined person who saw suffering as the price of success and was willing to pay it - which is why the author calls her "a true champion of the human spirit"."""),
dict(key="A3", real=True, type=CS, marks=10, topic="Case study", group=G1, pos=3, stem="""Question 3 (10 marks)
Mention a word in the passage that relates to something rural in sense. Give three instances or contexts of why this word relates to something rural in the life of Althea Gibson.""",
     key_points=[("The word 'bucolic' (in 'the bucolic Silver'), meaning rural, of the countryside/ pastoral life", 4),
                 ("Three instances, 2 marks each: born on a cotton farm; in Silver, a small country place in South Carolina; father was a sharecropper (farm work); contrast with the 'urban bustle' of New York City", 6)],
     model="""The word is "bucolic", used in the phrase "from the bucolic Silver to the urban bustle of New York City". Bucolic means rural - relating to the countryside, farms and a quiet pastoral life.

Three contexts that show why the word relates to the rural part of Althea Gibson's life:
1. She was born on a cotton farm - farm life is the heart of the countryside.
2. Her father was a sharecropper, a tenant farmer who worked someone else's land for a share of the crop, so the family lived by farming.
3. Silver, South Carolina, was a small country place; the author deliberately contrasts "bucolic Silver" with "the urban bustle" of New York City, where the family moved when she was three.

(Other acceptable answers: 'farm' or 'cotton farm', if explained with three rural contexts; 'bucolic' is the expected word.)"""),

top("NB1", "Topical issues: governance", """Some governments take public services and grievance hearings directly to the people - for example, the Prime Minister or ministers travelling to villages and towns to hear people's grievances in person, as a way of 'taking the government to the doorsteps of the people'. Supporters call it caring and accountable governance; critics call such hearings cheap publicity, a sign of weak systems and 'political drama'. What are your personal views?""",
    [("Clear personal view (support, oppose or balanced)", 2),
     ("Arguments for: accountability and accessibility, quick relief, leaders learn ground realities, trust in democracy, reaching remote and poor citizens", 3),
     ("Arguments against: populism/ publicity, bypasses and weakens institutions (local government, agencies, courts), not sustainable, raises expectations, cost and time of leaders", 3),
     ("Conclusion/ suggestions: strengthen systems (G2C services, local government, grievance redress), use hearings to fix the system, not cases one by one", 2)],
    """In my view, leaders hearing grievances directly can be good governance if it is used to improve the system, but it becomes drama if it replaces the system.

Why it helps:
1. It makes government accessible, especially to poor, elderly and rural people who cannot travel to Thimphu or fill in forms.
2. Leaders see the real problems - roads, water, land, jobs - and can order quick action.
3. It shows accountability and builds trust in democracy, which matters in a young democracy like Bhutan.

Why critics worry:
1. If problems are solved only when a minister arrives, it means the normal institutions - dzongkhag and gewog administrations, agencies and courts - are not working.
2. Deciding cases one by one can bypass rules and fairness, and may favour those who shout loudest.
3. It can be used for publicity before elections and raises expectations that cannot all be met; leaders' time is also limited.

My suggestions: record every grievance, find the common causes and fix the rules or services behind them; strengthen local government and online services (such as G2C) so that people get help without waiting for a visit; and publish follow-up results so the hearings are seen to deliver.

Conclusion: direct hearings are useful as a check on the system, not a substitute for it.""", real=False),
top("B2", "Topical issues: youth and drugs", """The Royal Bhutan Police and other stakeholders concerned have come up with a policy to curb youth getting into drug business and drug abuse. The policy is known as YDMSS (Youth Delinquent Monitoring Support System). All the Principals of all the schools in the Kingdom have access to the database created by this programme via a password that is allotted to each principal. If any child is reflected in the YDMSS database schools are not to give admission to the child concerned.

This leads one to think of YDMSS as a great misnomer for a well intentioned policy. Would you agree with this statement or not? Give your reasons for agreeing or disagreeing with the statement.""",
    [("Clear stand (agree or disagree) with the meaning of 'misnomer' explained: the name promises 'support' but the rule (no admission) punishes", 2),
     ("Reasons (if agreeing): denying education pushes youth further into drugs and crime, labels and stigmatises, privacy concerns, against the right to education and GNH; support should mean counselling and rehabilitation", 5),
     ("Balance/ alternatives: monitoring has value to protect other students; suggest counselling, rehabilitation, conditional admission, confidentiality, parents and community", 3)],
    """I agree that YDMSS, as described, is a misnomer for a well-intentioned policy.

The name speaks of a "Monitoring Support System", so one expects the system to support young people who have gone astray. But the rule that schools must refuse admission to any child in the database works as a punishment, not as support.

Reasons:
1. Refusing education removes the one place where a young person could be guided, kept busy and given hope. Out of school, he or she is more likely to return to drugs, peddling and crime.
2. It labels a child for life. A mistake made at 15 should not close every school door; this stigma also hurts the family.
3. A database open to every principal raises privacy concerns and the risk of misuse.
4. It goes against the right to education and the GNH idea that every citizen should be helped to reach his or her potential.

At the same time, the police are right to want to protect other students from drug peddlers. A better policy would keep the monitoring but add real support: counselling, rehabilitation and life-skills programmes; admission on conditions such as regular counselling and drug tests; strict confidentiality; and working with parents and communities.

So the aim is good, but unless the 'support' part is real, the name does not fit the policy.""", issues=["Describes the YDMSS policy as it was in 2013; answer on the policy as described."]),
top("B3", "Topical issues: youth and mental health", """There has been a spate of suicide cases recently in Bhutan. Some of those committing suicide were as young as 11 years and even younger. Some believe that this is because of the law of Karma and others believe that it is due to urbanization and related problems. What according to you may be the reasons for these recent suicide incidents?""",
    [("Personal and psychological causes: depression and untreated mental illness, low self-esteem, stress, substance abuse", 3),
     ("Social causes linked to urbanisation: breakdown of family support, parents' conflicts/ divorce, neglect, academic pressure and exam failure, unemployment, bullying and social media, loss of community", 4),
     ("View on karma vs social causes and suggestions: counselling, awareness, helplines, family and school support, reducing stigma", 3)],
    """Belief in karma may help some people accept suffering, but it does not explain why suicides rose quickly in a short time, or why children are involved. In my view the main reasons are social and psychological, many of them linked to rapid urbanisation and change.

1. Mental health problems: depression, anxiety and other illnesses often go unnoticed and untreated, and stigma stops people from seeking help.
2. Family problems: in towns, nuclear families, working parents, divorce, domestic violence and alcohol abuse at home leave children without the support that the extended family and village once gave.
3. Pressure to succeed: heavy competition in examinations, fear of failure and parents' high expectations put great stress on students.
4. Unemployment and frustration among young people, and debt among adults.
5. Substance abuse, which worsens depression and impulsive behaviour.
6. Bullying, broken relationships and harmful content on social media.
7. Lack of counsellors, helplines and open talk about feelings.

What can be done: school counsellors and life-skills education, awareness to remove stigma, helplines, training teachers and parents to notice warning signs, safe recreation for youth, and strong community and religious institutions that give people a sense of belonging. Suicide is preventable when people get help in time.""", issues=["Sensitive topic: the guide treats suicide as preventable and points to help; editors may add the current national helpline."]),
top("B4", "Topical issues: environment and forests", """Quite often we make blanket statements or generalized conclusions that people are the cause of deforestation. While that is true, unfortunately all people around the world are not the same, and it also follows that some are more responsible for deforestation than others.
Often, in forests of the Amazon, Africa, or Asia, forest protection schemes have been promoted that go against certain sections of the community and its people and cultures, rather than work with them.

Is this true with reference to the government's efforts in preserving our natural resources especially the forests of Bhutan?""",
    [("Clear stand on whether Bhutan's conservation works against or with communities", 2),
     ("Evidence that Bhutan works with people: Constitution (at least 60% forest cover), community forests, user rights, buffer zones and integrated conservation and development in parks, payment and benefits, religious/ cultural values", 4),
     ("Tensions: restrictions on timber, grazing, shifting cultivation (tseri), human-wildlife conflict, people living inside protected areas; suggestions", 4)],
    """In Bhutan the statement is only partly true: conservation has mostly worked with communities, though some people have borne real costs.

How Bhutan works with its people:
1. The Constitution requires at least 60% of the country to remain under forest for all time, and conservation is part of GNH, so it is a shared national value rather than something imposed from outside.
2. Community forestry lets local groups manage nearby forests and use timber and non-wood products sustainably.
3. People continue to live inside many protected areas; park plans allow grazing, collection of firewood and medicinal plants, and support development such as roads, schools and income projects.
4. Rural households get subsidised timber for houses, and Buddhist beliefs about sacred mountains, lakes and forests support protection.

Where the statement holds:
1. Bans and limits on shifting cultivation (tseri), cattle grazing and some forest products affected farmers and herders.
2. Protected wildlife damages crops and kills livestock, so farmers pay a price for conservation and some leave their fields fallow.
3. Rules and permits can be slow, and benefits such as tourism income do not always reach the villages that protect the forest.

Suggestions: fair compensation and insurance for wildlife damage, more community forests and benefit-sharing, payment for ecosystem services, and involving villagers in planning. Bhutan's model shows conservation succeeds best when people are partners, not obstacles."""),

mcq("C1", "Which day has been declared as the, \"International Day of Sports for Development and Peace\", by the UN?", ["6th June", "6th May", "6th April", "6th October"], 2, "In August 2013 the UN General Assembly proclaimed 6 April as the International Day of Sport for Development and Peace."),
mcq("C2", "Which of the following elements was used to make the world's most precise clock by the USA?", ["Uranium", "Lithium", "Caesium", "Ytterbium"], 3, "In August 2013 NIST (USA) reported ytterbium optical-lattice clocks with a record stability of about 1 part in 10^18. (Caesium is the element of the older standard clocks.)", issues=["NIST's 2013 record was for stability; press reports called it the most precise clock. Source: https://www.nist.gov/news-events/news/2013/08/nist-ytterbium-atomic-clocks-set-record-stability"]),
mcq("C3", "Tin Bigha Corridor is a strip of land on the borders of India and _________?", ["Nepal", "Bangladesh", "Bhutan", "Sri Lanka"], 1, "The Tin Bigha Corridor in West Bengal, leased by India to Bangladesh, links Bangladesh's Dahagram-Angarpota enclave to the mainland."),
mcq("C4", "Name the 28th member of the EUROPIAN UNION?", ["Croatia", "Turkey", "Greece", "Serbia"], 0, "Croatia joined on 1 July 2013 as the 28th member state. (After the UK left in 2020 the EU has 27 members.)"),
mcq("C7", "The Nobel Laureate who is fighting to liberate the people of Myanmar is _______.", ["Corazon Aquino", "Benazir Bhutto", "Aung San Suu Kyi", "Winnie Mandela"], 2, "Aung San Suu Kyi received the Nobel Peace Prize in 1991 for her non-violent struggle for democracy in Myanmar. (Worded in 2013; she was detained again after the 2021 coup.)"),
mcq("C8", "Which of the following is called the Mother of Parliaments?", ["The German Parliament", "The American Parliament", "The French Parliament", "The British Parliament"], 3, "The British Parliament is called the Mother of Parliaments (John Bright's phrase), as many parliaments were modelled on it."),
mcq("C9", "Name the inventor of ATM (Automated Teller Machine) who died recently.", ["John Shepherd Barron", "Leszek Miller", "Ada E. Yonuth", "Willard S. Boyal"], 0, "John Shepherd-Barron led the team that installed the first cash machine at Barclays, Enfield, London in 1967; he died in 2010."),
mcq("C11", "Whose teachings inspired the French Revolution?", ["Locke", "Rousseau", "Hegel", "Plato"], 1, "Jean-Jacques Rousseau's ideas of popular sovereignty and the social contract inspired the revolutionaries of 1789."),
mcq("C12", "D-Day is the day when __________.", ["Germany declared war on Britain", "US dropped the atom bomb on Hiroshima", "Allied troops landed in Normandy", "Germany surrendered to the allies"], 2, "D-Day, 6 June 1944, was the Allied landing on the beaches of Normandy, France."),
mcq("C14", "The National Institute for the Visually Impaired located in Khaling, Trashigang was established as the first school for the blind in Bhutan. Which year was it established?", ["1973", "1975", "1963", "1965"], 0, "The school (now Muenselling Institute) opened on 23 February 1973 with three students. Source: https://muensellinginstitute.edu.bt/Aboutus/Document/history.htm"),
mcq("C15", "Which nation became the first team to qualify for 2014 World Cup finals in Brazil?", ["The Netherlands", "Spain", "Republic of Korea", "Japan"], 3, "Japan qualified on 4 June 2013, the first team after hosts Brazil."),
mcq("C16", "As of 2012, the five youngest Noble Laureates were all within Physics. Amongst them, the age of the youngest Noble Laureate was:", ["20 years", "25 years", "30 years", "35 years"], 1, "Lawrence Bragg shared the 1915 Physics prize at 25. (Since 2014 the youngest laureate is Malala Yousafzai, 17, Peace.)"),
mcq("C17", "Who is popularly known as the 'Missile Man of India'?", ["Dr. C.V. Raman", "Dr. Hargobind Khurana", "Dr. S. Chandra Sekhar", "Dr. A.P.J. Abdul Kalam"], 3, "Dr A.P.J. Abdul Kalam led India's missile programme (Agni, Prithvi) and was later President of India."),
mcq("C18", "_____ is the percentage of the total registered voters, who casted their vote during the Second Parliamentary Elections 2013 of National Assembly Members.", ["66.1%", "67.1%", "71.1%", "72.1%"], 0, "The ECB reported 66.1% turnout (252,485 of 381,790 registered voters) in the 2013 National Assembly general election. Source: https://www.ecb.bt/rnp/election.pdf"),
mcq("C20", "Where is the General Secretariat of Amnesty International located?", ["Paris", "New York", "London", "Geneva"], 2, "Amnesty International's International Secretariat is in London."),
new("N1", "Which strait separates India from Sri Lanka?", ["Strait of Malacca", "Palk Strait", "Strait of Hormuz", "Bab-el-Mandeb"], 1, "The Palk Strait lies between Tamil Nadu (India) and the Jaffna district of Sri Lanka."),
new("N2", "In which city were the first modern Olympic Games held in 1896?", ["Paris", "London", "Athens", "Rome"], 2, "The first modern Olympic Games were held in Athens, Greece, in April 1896."),
new("N3", "The World Wide Web was invented in 1989 by Tim Berners-Lee while he was working at", ["CERN", "NASA", "MIT", "IBM"], 0, "Tim Berners-Lee proposed and built the World Wide Web at CERN, the European physics laboratory near Geneva, in 1989-1990."),

dict(key="D1", real=True, type=C, marks=3, topic="Dzongkha comprehension", issues=[DZ], group=D1, pos=1, stem=DZP + """

འོག་གི་དྲི་བ་ལྔའི་ལན་བྲིས། (སྐུགས་ ༣x༥=༡༥)
༡- དཔྱེ་གཏམ་འདི་ གནས་སྟངས་ ག་ཅི་བཟུམ་ཅིག་ནང་ ལག་ལེན་འཐབ་དགོཔ་ཨིན་པས་གོ? (༣)""",
     key_points=[("མི་རྒན་ཤོས་ དང་ རྫོང་ཁ་ལེགས་ཤོམ་ཤེས་མི་ཚུ་ འཛོམས་ས་ དང་ ཁྲིམས་དང་འབྲེལ་བའི་བློ་ གསལ་བཤད་འབད་ས་ཚུ་ནང་ (ཚད་ལྡན་སྦེ་ བློ་གི་བར་ན་ དུམ་གྲ་རེ)", 2),
                 ("ན་གཞོན་ དང་ དཔྱེ་གཏམ་ཧ་མ་གོ་མི་ཚུ་ འཛོམས་ས་ དང་ དུས་ཚོད་མེད་སར་ ལག་ལེན་ དྲགས་པ་ མ་འཐབ།", 1)],
     model="""དཔྱེ་གཏམ་འདི་ སྔ་ལོང་པའི་མི་ཚུ་ འཛོམས་ས་དང་ ཁྲིམས་དང་འབྲེལ་བའི་ བློ་སླབ་ས་ གསལ་བཤད་འབད་ས་ མི་རྒན་ཤོས་ཚུ་ འཛོམས་ས་ དེ་ལས་ རྫོང་ཁ་ལེགས་ཤོམ་འབད་ ཤེས་མི་ཚུ་ འཛོམས་ས་ལུ་ བློ་གི་བར་ན་ དུམ་གྲ་རེ་ བཙུགས་ཏེ་ ལག་ལེན་འཐབ་དགོཔ་ཨིན། ན་གཞོན་ཚུ་ འཛོམས་ས་དང་ དཔྱེ་གཏམ་ ཧ་མ་གོ་མི་ཚུ་ འཛོམས་ས་ དེ་ལས་ དུས་ཚོད་ ལེ་ཤ་མེད་སར་ དྲགས་པ་ ལག་ལེན་ མ་འཐབ་ནི།"""),
dict(key="D2", real=True, type=C, marks=3, topic="Dzongkha comprehension", issues=[DZ, "Any correct proverb used naturally in a sentence earns the marks."], group=D1, pos=2, stem="""༢- བློ་གི་བར་ན་ དཔྱེ་གཏམ་བཙུགས་ཏེ་སླབ་ཐངས་ཀྱི་དཔེ་ཅིག་བྲིས། (༣)""",
     key_points=[("དཔྱེ་གཏམ་ ངོ་མ་ཅིག་ (དཔེར་ན་ ཐིགས་པ་བསགས་ན་ རྒྱ་མཚོ།)", 1),
                 ("དཔྱེ་གཏམ་འདི་ བློ་གི་བར་ན་ གོ་དོན་དང་མཐུན་པར་ བཙུགས་ཏེ་ ཚིག་གྲུབ་ ཀྲིག་ཀྲི།", 2)],
     model="""དཔེར་ན་ "ཕྲུག་གུ་ཚུ་ ཉིན་བསར་ དངུལ་ ཆུང་ཀུ་རེ་ བསག་སྟེ་བཞག་པ་ཅིན་ ཐིགས་པ་བསགས་ན་ རྒྱ་མཚོ། ཟེར་དོ་བཟུམ་ ཤུལ་ལས་ ཕན་ཐོགས་ཆེ་བའི་ དངུལ་ སྦོམ་ཅིག་ འཐོབ་འོང་།" (ཡང་ན་ ལྟག་གི་ཡིག་རྒྱུགས་ནང་ལས་ "དྲག་རང་དྲགན་ ཨའི་གི་ཨོམ་ཡང་ དུག་ལུ་འགྱུར།" ཟེར་མི་ བློ་ནང་ བཙུགས་ཏེ།)"""),
dict(key="D3", real=True, type=C, marks=3, topic="Dzongkha comprehension", issues=[DZ], group=D1, pos=3, stem="""༣- ནུས་པ། སྙན་རྩོམ། ཡིད་ཆེས། ཟེར་བའི་ཚིག་༣གྱི་ གོ་དོན་འགྲེལ་བཤད་བྲིས། (༣)""",
     key_points=[("ནུས་པ - ཤུགས་ / སྟོབས་ / ཕན་ནུས། (strength, power, effect)", 1),
                 ("སྙན་རྩོམ - ཚིག་ མཛེས་ཏོག་ཏོ་ དང་ རྣ་བར་སྙན་པའི་ རྩོམ་ (literary/ poetic composition)", 1),
                 ("ཡིད་ཆེས - བློ་གཏད་ / བདེན་པར་ ངོས་ལེན། (trust, belief)", 1)],
     model="""ནུས་པ - ཤུགས་ཡང་ན་ སྟོབས། ཚིག་གི་ནུས་པ་ཟེར་མི་ ཚིག་གིས་ ཉན་མི་ལུ་ ཕོག་ཚུགས་པའི་ ཤུགས་ལུ་གོཝ་ཨིན།
སྙན་རྩོམ - ཚིག་ མཛེས་ཏོག་ཏོ་དང་ རྣ་བར་ སྙན་པའི་ རྩོམ་ ཡང་ན་ ཚིགས་བཅད།
ཡིད་ཆེས - གཏམ་ ཡང་ན་ མི་ཅིག་ལུ་ བདེན་པར་ ངོས་ལེན་ཏེ་ བློ་གཏད་ཚུགསཔ།"""),
dict(key="D4", real=True, type=C, marks=3, topic="Dzongkha comprehension", issues=[DZ, "Synonyms: a Dzongkha teacher should confirm the expected words, especially for བཅུད་དོན and མཛེས་ཏོག་ཏོ།"], group=D1, pos=4, stem="""༤- འོག་གི་ཚིག་ཚུ་དང་ཆ་འདྲ་བའི་མིང་ཚིག་ གོང་གི་ཡིག་རྒྱུགས་ནང་ལས་འཚོལ་ཏེ་བྲིས། (༣)
༡- གལ་ཆེ།  ༢- ཉམས་སུ་བླང་།  ༣- ཆ་གནས་ཡོད།  ༤- བཅུད་དོན།  ༥- ཆ་བཞག་བསྐྱེད།  ༦- མཛེས་ཏོག་ཏོ།""",
     key_points=[("གལ་ཆེ → ཁག་ཆེ། ཉམས་སུ་བླང → ལག་ལེན་འཐབ། ཆ་གནས་ཡོད → བདེན་ཁུངས་ཡོད། བཅུད་དོན → བརྗོད་དོན། ཆ་བཞག་བསྐྱེད → ཡིད་ཆེས་བསྐྱེད། མཛེས་ཏོག་ཏོ → བྱ་ཆི་ཆི (ཚིག་རེ་ལུ་ ༠.༥)", 3)],
     model="གལ་ཆེ = ཁག་ཆེ། ཉམས་སུ་བླང = ལག་ལེན་འཐབ། ཆ་གནས་ཡོད = བདེན་ཁུངས་ཡོད། བཅུད་དོན = བརྗོད་དོན། ཆ་བཞག་བསྐྱེད = ཡིད་ཆེས་བསྐྱེད། མཛེས་ཏོག་ཏོ = བྱ་ཆི་ཆི།"),
dict(key="D5", real=True, type=C, marks=3, topic="Dzongkha comprehension", issues=[DZ], group=D1, pos=5, stem="""༥- དཔྱེ་གཏམ་སླབ་སྲོལ་འདི་ ཉམས་སྲུང་འབད་དགོཔ་ཡོད་མེད་ཀྱི་ བསམ་འཆར་ཅིག་ བྲིས། (༣)""",
     key_points=[("བསམ་འཆར་ གསལ་ཏོག་ཏོ་ (ཉམས་སྲུང་འབད་དགོ / མི་དགོ)", 1),
                 ("རྒྱུ་མཚན་ (སྐད་ཡིག་དང་ ལམ་སྲོལ་ ཉམས་སྲུང་། ཕམ་རྒན་གྱི་ ཤེས་རབ། ཚིག་གི་ནུས་པ།) དང་ ཐབས་ལམ་ (སློབ་གྲྭ། བརྡ་བརྒྱུད་ལམ།)", 2)],
     model="""ངེ་གི་བསམ་འཆར་ལུ་ དཔྱེ་གཏམ་སླབ་སྲོལ་འདི་ ཉམས་སྲུང་འབད་དགོཔ་ཨིན། དཔྱེ་གཏམ་འདི་ ཕམ་རྒན་ཚུ་གི་ ཤེས་རབ་དང་ ཉམས་མྱོང་ ཚིག་ཉུང་སུ་ནང་ བསྡུ་ཡོད་མི་ཅིག་ཨིནམ་དང་ རྫོང་ཁའི་ ཚིག་གི་ནུས་པ་ ཆེ་ཏོག་ཏོ་ བཟོཝ་ཨིན། དེ་མེད་པ་ཅིན་ ང་བཅས་ར་གི་ སྐད་ཡིག་དང་ ལམ་སྲོལ་ཡང་ ཉམས་འགྱོ་ནི་ཨིན། དེ་འབདཝ་ལས་ སློབ་གྲྭ་ནང་ སློབ་སྟོན་འབད་ནི་ དང་ ཕམ་ཚུ་གིས་ ཕྲུག་གུ་ཚུ་ལུ་ སླབ་ནི་ བརྡ་བརྒྱུད་ལམ་ཐོག་ལས་ དར་ཁྱབ་གཏང་ནི་ཚུ་ འབད་དགོཔ་ཨིན། ཨིན་རུང་ ཚད་ལྡན་དང་ དུས་སྐབས་དང་འཁྲིལ་ཏེ་ ལག་ལེན་འཐབ་དགོ།"""),
dict(key="T1", real=True, type=T, marks=15, topic="Translation: English to Dzongkha", issues=[DZ], stem="""འོག་གི་དབྱིན་སྐད་ནང་ཡོད་པའི་ ལོ་རྒྱུས་འདི་ རྫོང་ཁའི་ནང་ སྐད་སྒྱུར་འབད། (ཀུན་གསལ་གསར་ཤོག་ལས) (སྐུགས་ ༡༥)
(སྐད་སྒྱུར་གྱི་དྲི་བའི་ལན་འདི་ དབྱེ་ཞིབ་འབད་བའི་སྐབས་ལུ་ ཚིག་དོན་ཕོག་མ་ཕོག་དང་ ཡིག་སྦྱོར་ འབྲི་བཀོད་ཚུ་ལུ་ བལྟ་སྟེ་ དབྱེ་ཞིབ་འབད་ནི་ཨིན།)

""" + TR,
     key_points=[("ཚིག་དོན་ཕོག་མ་ཕོག - དོན་ཚན་ཆ་ཚང་ (པིང་གའི་རྨི་ལམ། སྦྱོང་བརྡར་ལས་རིམ་དང་ ལྷན་ཁག ཚེས་གྲངས། སྐྲ་སྐམ་འཕྲུལ་ཆས། ཁོ་གི་གཏམ། སློབ་གྲྭ་བཞག་སྟེ་ སྐྲ་བཏོགཔ།)", 7),
                 ("མིང་དང་ ལས་སྡེའི་མིང་ (ལཱ་གཡོག་དང་མི་ཁུངས་གོང་འཕེལ་ལྷན་ཁག) དང་ ཨང་གྲངས་ ཀྲིག་ཀྲི།", 3),
                 ("ཡིག་སྦྱོར་དང་ འབྲི་བཀོད་ བརྡ་སྤྲོད།", 5)],
     model="""རྡོ་རོ་ཁ་ལས་ པིང་ག་གི་ སྐྲ་བཟོ་ཁང་ཅིག་ ཁ་ཕྱེ་ནིའི་ རྨི་ལམ་འདི་ ད་ལས་ཕར་ རྨི་ལམ་རྐྱངམ་ཅིག་སྦེ་ ལུས་ནི་མེདཔ་འོང་། ལོ་ ༡༥ ལང་མི་ ན་གཞོན་འདི་ ལཱ་གཡོག་དང་ མི་ཁུངས་གོང་འཕེལ་ ལྷན་ཁག་གིས་ ཟླ་ ༨ པའི་ ཚེས་ ༡༣ ལས་ འགོ་བཙུགས་ཏེ་ འགོ་འདྲེན་འཐབ་དོ་པའི་ 'སྐྲ་བཟོ་' གཡུས་ཚན་ ལཱ་རིགས་གོང་འཕེལ་ སྦྱོང་བརྡར་ ལས་རིམ་ནང་ ཧེ་མ་ལས་ར་ ཐོ་བཀོད་འབད་དེ་ཡོད།

ཁོ་གིས་ ཐེངས་དང་པ་ མཐོང་སྟེ་ ལག་ལེན་འཐབ་དོ་ཟེར་ སླབ་མི་ སྐྲ་སྐམ་འཕྲུལ་ཆས་ཅིག་ ལག་པར་ འཛིན་ཏེ་ པིང་ག་ འཕྲུལ་ཆས་འདི་ ལག་ལེན་འཐབ་ཐངས་ སྦྱོང་དོ་ཡོདཔ་ལུ་ དགའ་བ་བཟུམ་ཅིག་ མཐོངམ་ཨིན། ཁོ་གིས་ "ང་གིས་ སྐྲ་བཟོ་ཁང་ཅིག་ ཁ་ཕྱེ་ཚུགས་པ་ཅིན་ ངེ་གི་ གཡུས་ནང་ ང་ལུ་ འོང་འབབ་ ལེགས་ཤོམ་ཅིག་ འཐོབ་འོང་།" ཟེར་ ཁ་སྐོང་ སླབ་ཅི།

ནང་གི་ དཀའ་ངལ་ལས་བརྟེན་ཏེ་ འཛིན་རིམ་ ༨ པའི་ ཤུལ་ལས་ སློབ་གྲྭ་ བཞག་མི་ པིང་ག་གིས་ རང་གི་ སྐྲ་དང་ ནང་མི་ཚུ་ ཆ་རོགས་ཚུ་ དེ་ལས་ གཡུས་མི་ ལ་ལུ་གི་ སྐྲ་ཡང་ བཏོག་སྟེ་ཡོད།"""),
]

# ---- Founder rule (21 Nov 2026): older-year questions follow the marks of the LATEST paper (2025: Dzongkha
# comprehension 20, translation 15). The five 3-mark comprehension items are re-marked to 4 each (= 20); key points
# are scaled to match and the original marks are noted in the stem.
FIT = {'D1': 4, 'D2': 4, 'D3': 4, 'D4': 4, 'D5': 4}
for _q in Q:
    if _q["key"] in FIT:
        _old, _new = _q["marks"], FIT[_q["key"]]
        _kp = [(p, round(m * _new / _old * 2) / 2) for p, m in _q["key_points"]]
        _kp[0] = (_kp[0][0], _kp[0][1] + _new - sum(m for _, m in _kp))
        _q.update(marks=_new, key_points=_kp, stem=_q["stem"] + "\n\n(Marks: %s - set to the latest RCSC layout; the 2013 paper gave %s.)" % (_new, _old))
