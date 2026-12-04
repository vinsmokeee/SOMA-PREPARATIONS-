"""ME Dzongkha category Paper II (English Language and Current Affairs), BCSE 2010 - real paper (PDF sent by the founder for
the Dzongkha category older-years round 3, Dec 2026). Exam held 23 November 2010; 3 hours + 15 minutes reading. Pages: 8 of 8
present (the running header misprints "ENGLISH LANDUAGE").
Layout: re-laid out to the latest (2025) paper and ADDED to its pattern: Section I essay any 1 (25), Section II letter
any 1 (20), Section III comprehension 20, Section IV translation Dzongkha -> English (25), Section V current affairs 10 MCQ
x 1. 2010 offered 3 essays and 2 letters - all are loaded. 2010's "Part I / Part II" split is dropped (2025 numbers the
sections I-V). Re-marking: 2010's comprehension was Question A (5 x 1), B (5) and C (10 x 1: ten words from the passage
matched with their OPPOSITES in a box); C is SPLIT into Question C (words 1-5) and Question D (words 6-10), 5 marks each,
each with the five box words that belong to its half, so the section matches 2025's A/B/C/D 5 each. Options are written
a)-d) as in 2010. The instruction to write MCQ answers on a separate answer sheet is dropped (the app records the choice).
Changed inside a kept item: Question C word 3 "Marvel" (its only partner in the box, "Nonchalant", is not a true opposite
of the noun 'marvel' as used in "our marvels of science" - a doubtful key) -> "Bountiful" (also from the passage) with
"Scarce" in the box; noted on the item.
Printing slips corrected: passage "descendents" -> "descendants"; A4 "Our progress on science and technology go" -> "Our
progress in science and technology goes"; essay 3 question mark; CA Q4 "Stephen Hawkings" -> "Stephen Hawking"; CA Q6
"Lyonchhoen" -> "Lyonchhen"; CA Q8 title capitalised as published ("What Makes You Not a Buddhist"); CA Q9 "the G20 Summit
of 2010" -> "the G20 Summit in November 2010" (there were two 2010 summits: Toronto, Canada, June - not an option - and
Seoul, November; key (c) unchanged); CA Q1 lightly tidied (same key).
Translation (Section IV): the National Council's agreement (2009) during two days of deliberation on the Civil Service Bill
2009 that the judiciary and constitutional bodies be kept independent, outside the executive and the legislature. The PDF's
Dzongkha text layer drops every stacked letter, so the passage was TYPED FROM THE PAGE IMAGE (pdftoppm -r 400/600, page 6;
doubtful syllables zoomed): typed from a scan - compare with the RCSC PDF. Readings checked on the image: ཁྲི་འགན་ལྡན་པའི་
(as printed; the usual word is འགན་ཁྲི 'accountability'), ལྷན་སྡེ, མ་བརྩི་བར་, དཔྱད་ཡིག་, ཉིན་གྲངས་ ༢ ཀྱི་རིང་, ཤུལ་ལུ་,
ངན་ལྷད་བཀག་སྡོམ་ལྷན་ཚོགས, རྩིས་ཞིབ་དབང་འཛིན.
Replaced by new questions of the same kind (marked new):
- Current affairs Q2 (SAARC Goodwill Ambassador for HIV/AIDS and TB: an office-holder, out of date) -> V11 (where the SAARC
  Tuberculosis and HIV/AIDS Centre is); Q3 (poorest dzongkhag in the Poverty Analysis Report 2007: the PAR 2007 names
  Zhemgang, Samtse, Monggar and Lhuentse together as high-poverty dzongkhags and the ranking could not be confirmed) -> V12
  (the agency that publishes the Poverty Analysis Reports); Q10 (the "second private security firm" in Bhutan: could not be
  confirmed) -> V13 (year Bhutan joined the United Nations; worded "Bhutan was admitted as a member ... in the year" because
  the question form matched a live question of another paper word for word).
Kept items checked: Design for Change, a student design-thinking movement founded in India in 2009 (Kiran Bir Sethi) and
taken up by Bhutanese schools from 2010 (DFC 2010 international contest); The Grand Design (2010) by Stephen Hawking and
Leonard Mlodinow; UNDP Human Development Report 2010, Norway ranked first; PM Jigmi Y. Thinley's proposal of happiness as the
ninth MDG at the UN MDG summit, 20 September 2010 (Global Voices, 25 Sep 2010,
https://globalvoices.org/2010/09/25/bhutan-happiness-as-a-millennium-development-goal/); 2010 Commonwealth Games, Delhi:
Australia topped the medal table (177 medals); What Makes You Not a Buddhist (2007) by Dzongsar Jamyang Khyentse; G20 Seoul
Summit, 11-12 November 2010.
Not repeats (checked): the live essay on banning alcohol to control crime is a different question from E1 (youth drinking);
the live letters on a dairy processing unit and youth crime differ from L1/E2.
Sources for the new items: SAARC Tuberculosis and HIV/AIDS Centre, Thimi, Bhaktapur, Nepal (https://www.saarctb.org/; set
up in 1992 as the SAARC Tuberculosis Centre, renamed STAC in 2005); National Statistics Bureau of Bhutan, Poverty Analysis
Reports (https://www.nsb.gov.bt/); United Nations, Member States (https://www.un.org/en/about-us/member-states; Bhutan
admitted 21 September 1971).
Repeats: none (checked against the live Dzongkha-category stems and the 2011 paper of this round).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_dzongkha2_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]
E, L, C, T, M = "essay", "long_answer", "passage", "translation", "mcq"

BATCH = "ME Paper II (Dzongkha category): BCSE 2010, batch 1"
GROUP_TAG = "2010b1"
PAPER = "me-dzongkha-2"
SUBJECT = "english-language-current-affairs"
ADDS_TO_PAPER = True
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2010 Main Examination, Dzongkha category, Paper II", "year": 2010, "url": "https://rcsc.gov.bt/question-papers/"}
DZ_ISSUE = "Dzongkha text: please have a fluent Dzongkha reader check it before publishing."
SCAN_ISSUE = ("Typed from a scan - compare with the RCSC PDF (its text layer drops stacked letters; typed from the page image): "
              "check every syllable, especially ཁྲི་འགན (as printed; usually འགན་ཁྲི), མ་བརྩི་བར, དཔྱད་ཡིག and ཀྱི after ༢.")
GRP = "me-dzongkha-2-2010b1-s3-cp"

TRANSLATION = """༉ འབྲུག་གི་རྩ་ཁྲིམས་ཆེན་མོའི་དགོངས་དོན་དང་འཁྲིལ་ རྒྱལ་ཁབ་ནང་ རྩ་ཁྲིམས་ཅན་གྱི་གཙུག་སྡེ་ཚུ་ ཁྲི་འགན་ལྡན་པའི་རྣམ་གཞག་གི་ཐོག་ལས་ སྒྲིང་སྒྲིང་བཟོ་ཐབས་ལུ་དམིགས་ཏེ་ འཛིན་སྐྱོང་ལྷན་སྡེ་དང་ཁྲིམས་བཟོ་ལྷན་སྡེ་མ་བརྩི་བར་ དྲང་ཁྲིམས་ལྷན་སྡེ་དང་ རྩ་ཁྲིམས་ཅན་གྱི་གཙུག་སྡེ་ཚུ་ རང་དབང་ཅན་གྱི་གཙུག་སྡེ་བཞག་དགོཔ་སྦེ་ རྒྱལ་ཡོངས་ཚོགས་སྡེ་གིས་ རྒྱལ་གཞུང་ཞི་གཡོག་ལྷན་ཚོགས་ཀྱི་དཔྱད་ཡིག་ ༢༠༠༩ ཅན་མའི་གུ་ཉིན་གྲངས་ ༢ ཀྱི་རིང་ གྲོས་བསྡུར་གནང་པའི་ཤུལ་ལུ་གྲོས་འཆམ་བྱུང་ཡི།

རང་དབང་གི་རྩ་ཁྲིམས་ཅན་གྱི་གཙུག་སྡེ་དེ་ཡང་ དྲང་ཁྲིམས་ལྷན་སྡེ་དང་འབྲུག་གི་བཙག་འཐུ་ལྷན་ཚོགས་ ངན་ལྷད་བཀག་སྡོམ་ལྷན་ཚོགས་ དེ་ལས་ རྒྱལ་གཞུང་རྩིས་ཞིབ་དབང་འཛིན་ཨིན་པས།"""

PASSAGE = """The following passage is a declaration from the 'Tree of Life' by His Holiness the XIV Dalai Lama. Read it carefully and answer ALL the questions that follow.
(Marks will be awarded for your ability to understand, analyze and express thoughts clearly)

Peace and the survival of life on earth as we know it are threatened by human activities which lack a commitment to humanitarian values.

Destruction of nature and natural resources results from ignorance, greed and lack of respect for the earth's living things. This lack of respect extends even to earth's human descendants, the future generations who will inherit a vastly degraded planet if world peace does not become a reality, and destruction of the natural environment continues at the present rate.

Our ancestors viewed the earth as rich and bountiful, which it is. Many people in the past also saw nature as inexhaustibly sustainable, which we now know is the case if we care for it.

It is not difficult to forgive destruction in the past which resulted from ignorance. Today, however, we have access to more information, and it is essential that we re-examine ethically what we have inherited, what we are responsible for and what we will pass on to coming generations.

Clearly this is a pivotal generation. Global communication is possible, yet confrontations more often than meaningful dialogues for peace take place. Our marvels of science and technology are matched if not outweighed by many current tragedies, including human starvation in some parts of the world, and extinction of other life forms.

Exploration of outer space takes place at the same time as the earth's own oceans, seas and fresh water areas grow extremely polluted, and their life forms are still largely unknown or misunderstood. Many of the earth's habitats, animals, plants, insects and even micro-organisms that we know are rare and may not be known at all by future generations. We have the capability and the responsibility; we must act before it is too late."""

E_INSTR = """Write an essay of 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar.)
"""
L_INSTR = "Write a letter of at least 150 words on the following situation. Marks will be awarded for correct layout, appropriate language and content."


def ca(key, topic, stem, opts, ans, exp, new=False, src=None):
    d = dict(key=key, real=not new, new=new, type=M, topic=topic, stem=stem, opts=opts, ans="abcd".index(ans), exp=exp)
    if src:
        d["issues"] = ["Source: " + src]
    return d


Q = [
dict(key="E1", real=True, type=E, marks=25, topic="Essay: youth and health", stem=E_INSTR + """
A recent health survey found that Bhutanese youth account for more than half of those who consume alcohol. Discuss and provide your views on how to address this problem. (25 marks)""",
     key_points=[("Introduction: the problem stated and why youth drinking is serious", 4),
                 ("Causes: easy availability and cheap alcohol, social and cultural acceptance (ara, festivals), peer pressure, unemployment and boredom, family problems, advertising", 6),
                 ("Effects: health (liver disease is a leading cause of death), accidents, violence and crime, school failure, family breakdown", 5),
                 ("Solutions: enforce the legal drinking age and bar hours, taxes, family and school role, youth centres and sports, counselling and rehabilitation, community and religious leaders, role models", 7),
                 ("Conclusion; organisation, style and accuracy", 3)],
     model="""Introduction: Alcohol has long been part of Bhutanese social life, but a health survey showing that young people make up more than half of all drinkers is alarming. When the young drink heavily, the cost falls on their health, their families and the future of the nation.
Causes: Alcohol is cheap and easy to find; bars are everywhere in towns, and ara is brewed in many homes. Drinking is accepted at festivals, rituals and family gatherings, so children grow up seeing it as normal. Peer pressure, the wish to look grown-up, unemployment and boredom push many young people towards bars. Some drink to escape family problems or stress about studies and jobs.
Effects: Alcohol-related liver disease is among the leading causes of death in Bhutan. Drunk driving causes road accidents, and many fights, thefts and cases of domestic violence involve alcohol. Students who drink lose interest in studies, and young workers lose their jobs, which in turn breaks families.
Solutions: First, the law must be enforced: shops and bars must not sell alcohol to anyone under the legal age, and opening hours and licences must be checked. Higher taxes can make alcohol less attractive. Parents should set an example by not drinking in front of children or offering them alcohol. Schools should teach the dangers of alcohol through counselling and life-skills lessons. The government and communities should give youth better choices: sports facilities, youth centres, skills training and jobs. Those already dependent need counselling and rehabilitation without shame. Religious leaders and well-known personalities can also speak out against harmful drinking.
Conclusion: Youth drinking is not only a personal problem but a national one. With strict enforcement, caring families, good schools and real opportunities, we can help our young people choose a healthier path."""),
dict(key="E2", real=True, type=E, marks=25, topic="Essay: youth and society", stem=E_INSTR + """
The gang culture among the youth is a growing menace which must be eliminated. Do you think that adequate measures are being taken by the concerned authorities? If not, what other measures could be adopted to address the issue? (25 marks)""",
     key_points=[("Introduction and a clear answer to 'are measures adequate?'", 4),
                 ("Causes of gangs: unemployment and idleness, broken families, peer pressure and the need to belong, alcohol and drugs, influence of films and media, migration to towns", 5),
                 ("Present measures and their limits: police patrols and arrests, school counselling, youth centres - mostly reactive, limited reach", 6),
                 ("Further measures: family and community role, skills and jobs, sports and arts, mentoring, counselling and rehabilitation, school-police partnership, media", 7),
                 ("Conclusion; organisation, style and accuracy", 3)],
     model="""Introduction: In our towns, groups of young people fighting, bullying and committing petty crimes have become a worrying sight. Gang culture threatens public safety and the future of the youth involved. The authorities have taken some steps, but in my view these are not yet enough.
Why youth join gangs: Many young people who have left school or cannot find jobs have too much free time. Some come from broken families and find in a gang the sense of belonging and protection they miss at home. Peer pressure, alcohol and drugs, and the glamour of gangsters in films and on the internet also play a part. Migration to towns has weakened the close watch that village communities once kept on their children.
Present measures: The police have increased patrols, arrested gang members and held awareness programmes in schools. Schools have counsellors, and youth centres and sports facilities have been opened in some towns. These are useful, but they mostly react after the problem appears and reach only a part of the youth.
Further measures: Prevention must begin at home: parents need to spend time with their children and know their friends. Schools should identify students at risk early and work with counsellors and the police. More important still, young people need purpose: skills training, apprenticeships, jobs and opportunities to start small businesses. Sports, music, arts and volunteer programmes give them positive ways to belong. Former gang members who have changed could act as mentors, and offenders should receive counselling and rehabilitation, not only punishment. Communities, religious leaders and the media can help by speaking out and setting good examples.
Conclusion: Gang culture can be eliminated only if the whole society works together. Police action must be combined with care, opportunity and guidance, so that young people find in their families and communities what they now seek in gangs."""),
dict(key="E3", real=True, type=E, marks=25, topic="Essay: disaster management", stem=E_INSTR + """
The police have warned that the hazard of fire is very high and several Bhutanese towns and villages are fire-prone. What are the preventive strategies that you would put in place to prevent such tragedies as the Wamrong and Chamkhar fires? (25 marks)""",
     key_points=[("Introduction: why towns and villages are fire-prone (wooden and closely built houses, electrical faults, bukharis, dry winters, wind)", 4),
                 ("Building and planning: fire-resistant materials, space between buildings, fire exits, building codes, wiring standards and inspections", 6),
                 ("Preparedness: fire hydrants and water tanks, extinguishers, trained fire brigades and volunteers, access roads for fire engines, early warning", 6),
                 ("Awareness and behaviour: safe use of bukharis, butter lamps, LPG and electricity; drills in schools and offices; forest-fire precautions", 6),
                 ("Conclusion; organisation, style and accuracy", 3)],
     model="""Introduction: Fires such as those that destroyed much of Wamrong and Chamkhar towns left many families homeless and businesses ruined in a few hours. Many of our towns and villages are at risk because houses are built of wood and close together, winters are dry and windy, and we use bukharis, butter lamps, gas and old electrical wiring. Preventing such tragedies needs action on several fronts.
Safer buildings and planning: Town plans must leave enough space between buildings and wide access roads for fire engines. New buildings should use fire-resistant materials where possible and have fire exits, and building codes should be enforced. Electrical wiring must be installed by licensed electricians and inspected regularly, since short circuits cause many fires.
Preparedness: Every town should have working fire hydrants, water storage tanks and a trained fire service with enough vehicles. Shops, hotels, offices and schools should keep fire extinguishers and smoke alarms, and staff should know how to use them. Villages far from fire stations should form trained volunteer fire groups with simple equipment, and early warning by siren or phone must reach everyone quickly.
Awareness and safe habits: Most fires start from carelessness. People should never leave bukharis, butter lamps, incense or cooking fires unattended, should check gas cylinders and switch off appliances before leaving home, and should not overload electrical sockets. Schools and offices should hold fire drills, and the media and local leaders should run campaigns especially in the dry season. Farmers should take care when burning fields to avoid forest fires that may spread to settlements.
Conclusion: Fire can destroy in minutes what took generations to build. With better planning, preparedness and above all careful habits, we can protect our towns and villages from another Wamrong or Chamkhar."""),
dict(key="L1", real=True, type=L, marks=20, topic="Letter writing: formal letters", stem=L_INSTR + """

You are a retired civil servant living in a remote village in one of the Dzongkhags. Write a letter to the Gup requesting him to help you process your proposal to form a milk cooperative/Tshogpa in order to generate cash income for the farmers in your village. Share with him your ideas on how the milk will be collected, transported and marketed. Inform him that you are willing to devote time and effort towards this venture. (20 marks)""",
     key_points=[("Formal letter layout addressed to the Gup with subject line", 4),
                 ("Introduction of yourself and the proposal (milk cooperative/ tshogpa, members, cash income)", 4),
                 ("Plan: collection (collection point, times, testing), transport (vehicle/ farm road, cold chain), marketing (dairy plant, town, butter and cheese)", 7),
                 ("Request for help with registration and support; commitment of your time; at least 150 words", 5)],
     model="""Dorji Tshering (retired civil servant)
Village: Kheng Nyakhar, Zhemgang
20 November 2010

The Gup
Nangkor Gewog
Zhemgang Dzongkhag

Subject: Request for help to form a milk cooperative in our village

Dear Gup,

As you know, after retiring from the civil service I returned to our village two years ago. I have seen that almost every household keeps cows, but most of the milk is used at home or wasted, and families earn very little cash. I propose that we form a milk cooperative (tshogpa) so that our farmers can earn a regular income.

Twenty-five households have already agreed to join. Milk would be collected every morning at a collection point near the community lhakhang, where it will be measured and tested and the amount recorded for each member. A member with a pick-up truck has agreed to carry the milk in clean cans along the farm road to the dairy collection centre in town. We will sell fresh milk to the dairy and to schools, and turn the surplus into butter and cheese for the weekend market.

I humbly request you to help us register the cooperative with the concerned authorities, put our proposal to the gewog and dzongkhag livestock offices for training and equipment, and support the improvement of the farm road.

I am willing to give my time and experience to keep the records and accounts and to manage the cooperative until it can run on its own.

Thank you for your kind support.

Yours sincerely,
(Signature)
Dorji Tshering"""),
dict(key="L2", real=True, type=L, marks=20, topic="Letter writing: formal letters", stem=L_INSTR + """

You are the manager of a private cultural dance troupe in Thimphu. Write a letter to the Secretary of the Department of Culture requesting his assistance in exploring financial support for the purpose of participating in a cultural festival abroad. Be specific about the country you wish to travel to and provide details about your company. In addition, highlight your objectives and the benefits from such cultural exchange programmes for the country and for the company. (20 marks)""",
     key_points=[("Formal letter layout, correct addressee and subject", 4),
                 ("Details of the troupe (name, year founded, members, repertoire, past performances) and the festival (country, dates, invitation)", 5),
                 ("Objectives and benefits for the country (promotion of culture, tourism, diplomacy, GNH) and the company (exposure, income, skills)", 7),
                 ("Clear request (help to find sponsors/ grants, letter of support, costs estimated), polite close; at least 150 words", 4)],
     model="""Manager
Druk Zhungdra Cultural Troupe
Post Box 123, Thimphu
18 November 2010

The Secretary
Department of Culture
Ministry of Home and Cultural Affairs
Thimphu

Subject: Request for assistance in seeking financial support to take part in a cultural festival in Japan

Dear Sir,

Druk Zhungdra Cultural Troupe is a private company registered in 2005. Our 18 dancers and musicians perform mask dances, zhungdra and boedra songs, and folk dances at hotels, festivals and official functions in Bhutan, and we have performed in India and Nepal.

We have been invited to perform at an international folk festival in Japan in April 2011. The organisers will provide accommodation, but we must pay our own air fares and other travel costs, estimated at Nu 1.2 million, which our small company cannot afford.

Our objectives are to present Bhutan's unique culture to an international audience, to learn from performers of other countries and to build links for future exchanges. Such programmes promote Bhutan as a tourist destination, strengthen friendship between our peoples, which is especially valuable with Japan, a long-standing development partner, and support the preservation of our culture, a pillar of Gross National Happiness. For our company, the exposure will raise our standards and bring new invitations and income, allowing us to employ more young artists.

I therefore request your kind assistance in exploring financial support from the Department, other agencies or sponsors, and in providing a letter of support. I enclose our company profile, the invitation letter and a cost estimate.

Yours faithfully,
(Signature)
Karma Wangmo, Manager"""),
dict(key="S3A", real=True, type=C, marks=5, topic="Comprehension", group=GRP, pos=1, stem=PASSAGE + """

Question A (5 x 1 = 5 marks)
Each question below is followed by four responses. Write the correct option against each question, for example 6 (b).
1. According to the author, life on earth is threatened by:
a) human beings who devour other living beings  b) nuclear activities  c) human activities which lack humanitarian values  d) poverty and hunger
2. What usually happens instead of a meaningful dialogue for peace?
a) Conflict and disagreements among nations  b) Significant actions and change among nations  c) Effective decisions  d) Policies that make a positive difference
3. Which is the most correct statement from the following?
a) The earth is infinitely rich and bountiful.  b) Mankind can reap the earth's resources freely and lavishly.  c) The earth is rich and bountiful if we use its resources sustainably.  d) The earth is capable of replenishing itself without our help.
4. Our progress in science and technology goes hand in hand with:
a) peace and stability in the world  b) tragic and overriding socio-economic issues  c) survival of the earth's life forms  d) none of the above
5. The key message from the passage is:
a) All is well in the world.  b) The need to adopt an ethical and responsible approach.  c) Humankind are well informed and take responsible actions.  d) Destruction is a way of life and cannot be avoided.""",
     key_points=[("1 (c)", 1), ("2 (a)", 1), ("3 (c)", 1), ("4 (b)", 1), ("5 (b)", 1)],
     model="""1 (c)  2 (a)  3 (c)  4 (b)  5 (b)
1: the first sentence: "human activities which lack a commitment to humanitarian values".
2: "confrontations more often than meaningful dialogues for peace take place".
3: nature is "inexhaustibly sustainable ... if we care for it".
4: our marvels of science "are matched if not outweighed by many current tragedies, including human starvation".
5: we must "re-examine ethically" and act responsibly "before it is too late"."""),
dict(key="S3B", real=True, type=C, marks=5, topic="Comprehension", group=GRP, pos=2, stem="""Question B (5 marks)
What in your opinion are the main environmental challenges facing Bhutan and how would you address these challenges?""",
     key_points=[("Two or three real challenges (waste in towns, climate change - glacial lakes/ GLOFs, erratic rain, forest fires; human-wildlife conflict; pressure from roads, hydropower, mining and urbanisation; water shortages, vehicle emissions)", 3),
                 ("A sensible way to address each (waste segregation and recycling, enforcing laws, EIAs, early warning and lake lowering, community forestry, electric vehicles, awareness), linked to the passage's call for ethical responsibility", 2)],
     model="""Bhutan is often praised as a carbon-negative country with over 70 percent forest cover, but it faces real environmental challenges.
First, waste: towns such as Thimphu and Phuentsholing produce more plastic and household waste every year, and much ends up in rivers and on roadsides. This can be addressed by waste segregation at home, recycling, fines for littering and fewer single-use plastics.
Second, climate change: glaciers are melting and glacial lakes may burst (GLOFs), while rainfall has become erratic, hurting farmers. We need early warning systems, the lowering of dangerous lakes and climate-resilient farming.
Third, development pressure: roads, hydropower projects, mining and the growth of towns cut forests, cause landslides and pollute rivers, and vehicle numbers keep rising. Every project should have a strict environmental assessment, and clean transport such as electric vehicles should be promoted.
As the passage says, we must act ethically and responsibly now, so that our children inherit a healthy country."""),
dict(key="S3C", real=True, type=C, marks=5, topic="Comprehension", group=GRP, pos=3,
     issues=["Word 3 changed: the paper's 'Marvel' (box partner 'Nonchalant', not a true opposite of the noun in 'our marvels of science') was replaced by 'Bountiful' (from the passage) with 'Scarce' in the box."],
     stem="""Question C (5 x 1 = 5 marks)
Given below are five words selected from the passage 'Tree of Life' that you have just read. For each word, pick a word from the box that has the OPPOSITE meaning, for example 11 (a).
1. Humanitarian  2. Degrade  3. Bountiful  4. Pivotal  5. Confrontation
Box: a) acquiescence  b) scarce  c) unfeeling  d) insignificant  e) enhance""",
     key_points=[("1 Humanitarian - (c) unfeeling", 1), ("2 Degrade - (e) enhance", 1), ("3 Bountiful - (b) scarce", 1),
                 ("4 Pivotal - (d) insignificant", 1), ("5 Confrontation - (a) acquiescence", 1)],
     model="""1 (c) unfeeling - humanitarian = caring about human welfare.
2 (e) enhance - degrade = make worse; enhance = make better.
3 (b) scarce - bountiful = plentiful.
4 (d) insignificant - pivotal = of central importance.
5 (a) acquiescence - confrontation = open opposition; acquiescence = quiet acceptance."""),
dict(key="S3D", real=True, type=C, marks=5, topic="Comprehension", group=GRP, pos=4, stem="""Question D (5 x 1 = 5 marks)
Given below are five more words selected from the passage 'Tree of Life'. For each word, pick a word from the box that has the OPPOSITE meaning, for example 11 (a).
1. Inexhaustible  2. Extinction  3. Survival  4. Rare  5. Ethical
Box: a) death  b) unscrupulous  c) limited  d) common  e) being""",
     key_points=[("1 Inexhaustible - (c) limited", 1), ("2 Extinction - (e) being", 1), ("3 Survival - (a) death", 1),
                 ("4 Rare - (d) common", 1), ("5 Ethical - (b) unscrupulous", 1)],
     model="""1 (c) limited - inexhaustible = that can never be used up.
2 (e) being - extinction = dying out completely; being = existence.
3 (a) death - survival = staying alive.
4 (d) common - rare = seldom found.
5 (b) unscrupulous - ethical = morally right; unscrupulous = without moral principles."""),
dict(key="T1", real=True, type=T, marks=25, topic="Translation: Dzongkha to English", issues=[DZ_ISSUE, SCAN_ISSUE], stem="""Read the following passage carefully and translate it into English.
(Marks will be awarded for clarity in expression, accuracy in translation, and correctness of spelling, grammar and punctuation) (25 marks)

""" + TRANSLATION,
     key_points=[("Accuracy: the meaning of both sentences kept (the National Council agreed, after two days of deliberation on the Civil Service Bill 2009, that the judiciary and constitutional bodies be independent, not under the executive and legislature)", 10),
                 ("Completeness: all details (in keeping with the Constitution; to strengthen constitutional bodies through accountability; executive and legislature; Bill 2009; two days; the four independent bodies - judiciary, Election Commission, Anti-Corruption Commission, Royal Audit Authority)", 6),
                 ("Clarity and natural English; correct names of institutions", 5),
                 ("Correct spelling, grammar and punctuation", 4)],
     model="""In keeping with the spirit of the Constitution of Bhutan, and with the aim of strengthening the constitutional bodies in the country through a system of accountability, the National Council, after deliberating for two days on the Royal Civil Service Commission's Civil Service Bill 2009, agreed that the judiciary and the constitutional bodies should be kept as independent bodies, and not be counted under the executive and the legislature.

The independent constitutional bodies are the Judiciary, the Election Commission of Bhutan, the Anti-Corruption Commission and the Royal Audit Authority."""),
ca("V1", "Current affairs: education", "Which student-driven initiative, taken up by Bhutanese schools from 2010, encourages students to act on something that bothers them?", ["Education for GNH", "Design for Change", "Change with a Meaning", "Education and Change"], "b",
   "Design for Change, a design-thinking movement founded in India in 2009 by Kiran Bir Sethi, asks children to 'feel, imagine, do and share' a change; Bhutanese schools joined its 2010 contest."),
ca("V4", "Current affairs: books", "Which famous British scientist wrote the book 'The Grand Design' (2010)?", ["Isaac Newton", "Rowan Williams", "Stephen Hawking", "Douglas Adams"], "c",
   "The Grand Design (2010) was written by Stephen Hawking with Leonard Mlodinow."),
ca("V5", "Current affairs: world", "According to the UN Human Development Index 2010, which country enjoyed the best quality of life?", ["Switzerland", "Norway", "Bhutan", "Australia"], "b",
   "The UNDP Human Development Report 2010 ranked Norway first, followed by Australia."),
ca("V6", "Current affairs: Bhutan and the UN", "During the UN High Level Plenary Meeting on the Millennium Development Goals (MDGs) in New York in September 2010, Lyonchhen Jigmi Y. Thinley proposed to include", ["wellbeing targets under Goal 1, 'Halving Extreme Poverty and Hunger'", "happiness as the ninth MDG", "labour participation targets under Goal 3, 'Gender Equality and Empowerment'", "living standards as the ninth MDG"], "b",
   "On 20 September 2010 the Prime Minister proposed that happiness be included as the ninth Millennium Development Goal."),
ca("V7", "Current affairs: sports", "Which country won the most medals at the 2010 Commonwealth Games in Delhi?", ["Canada", "India", "Australia", "England"], "c",
   "Australia topped the 2010 Commonwealth Games medal table with 177 medals (74 gold); India was second."),
ca("V8", "Current affairs: books", "Who is the author of the book 'What Makes You Not a Buddhist'?", ["Dzongsar Jamyang Khyentse Rinpoche", "Sogyal Rinpoche", "Chatral Rinpoche", "Dungse Thinley Norbu Rinpoche"], "a",
   "What Makes You Not a Buddhist (2007) was written by Dzongsar Jamyang Khyentse Rinpoche."),
ca("V9", "Current affairs: international organisations", "Which country hosted the G20 Summit in November 2010?", ["England", "Japan", "Republic of Korea", "United States of America"], "c",
   "The G20 Seoul Summit was held on 11-12 November 2010 (the June 2010 summit was in Toronto, Canada)."),
# ---- new questions of the same kinds (see the docstring)
ca("V11", "Current affairs: regional organisations", "In which country is the SAARC Tuberculosis and HIV/AIDS Centre (STAC) located?", ["Bhutan", "Nepal", "Sri Lanka", "Bangladesh"], "b",
   "STAC, set up in 1992 as the SAARC Tuberculosis Centre and renamed in 2005, is at Thimi, Bhaktapur, near Kathmandu, Nepal.", new=True,
   src="SAARC Tuberculosis and HIV/AIDS Centre, https://www.saarctb.org/"),
ca("V12", "Current affairs: Bhutan institutions", "Which agency publishes Bhutan's official Poverty Analysis Reports and national statistics?", ["Royal Monetary Authority", "National Statistics Bureau", "Royal Audit Authority", "Centre for Bhutan Studies and GNH Research"], "b",
   "The National Statistics Bureau (NSB) is the central statistical agency; it publishes the Poverty Analysis Reports (PAR 2007, 2012, 2017, 2022).", new=True,
   src="National Statistics Bureau of Bhutan, https://www.nsb.gov.bt/"),
ca("V13", "Current affairs: Bhutan foreign relations", "Bhutan was admitted as a member of the United Nations in the year", ["1961", "1971", "1981", "1985"], "b",
   "Bhutan was admitted to the United Nations on 21 September 1971.", new=True,
   src="United Nations, Member States, https://www.un.org/en/about-us/member-states"),
]
