"""ME Technical Paper I, BCSE 2012 (real questions + new replacements), round 1 of the older years. PDF sent by the founder
(exam held 12 October 2012, cover: "100 [70 marks for Part A - English & GK; 30 marks for Part B - Dzongkha]"; the
PDF is the 2012 paper, not a copy of another year). Questions join the 2025 bank (pattern from me_technical1_2025.py).
2012 layout: case study 3 x 10 (30), FOUR topical questions (any two, 10 each), 20 MCQs, Dzongkha comprehension
5 x 3 = 15, translation 15. Re-laid to the LATEST (2025) layout: the comprehension is 5 x 4 = 20; the rest matches.
Dzongkha pages (PDF pages 7-8) use the old non-Unicode DDC Uchen font: there is no usable text layer, so the page was
read from images. The translation instruction and the English tender notice were read with certainty (kept, real).
The comprehension passage (the origin of the Zhugdrel Phunsum Tshogpa ceremony at Punakha Dzong, 1637) and its
question 3 contain several words that could not be read with certainty from the scan (e.g. the term after རྟེན་འབྲེལ
in Q3 and the paragraph on the food served), so - founder's rule - the whole comprehension is REPLACED by a NEW one
of the same kind on the same theme (passage + 5 questions: meaning, occasions, opinion, word meanings, synonyms),
written by Claude in simple Dzongkha and flagged for a fluent Dzongkha reader.
Other items replaced by NEW ones of the same kind (marked new):
- Topical Q3 ("Bhutan at the moment is gearing up for the 2013 elections... four new political parties" - out of date)
  -> NB3, more political parties and the growth and stability of Bhutan's democracy.
- MCQ 5 (steam engine: Newcomen (option C) and Watt both defensible) -> N1 (Watt's separate condenser).
- MCQ 14 (Bhutan's population 'estimated' in 2012 - a changing figure; no option matches an official estimate)
  -> N2 (first Population and Housing Census, 2005).
- MCQ 18 (author of 'Off Home Shores' - not confirmed) -> N3 (author of 'The Circle of Karma').
- MCQ 19 (exact founding date of the National Women's Association - not confirmed) -> N4 (founder of RENEW).
- MCQ 20 (who invented the internet - key 'Tim Berners-Lee' is wrong: he invented the World Wide Web) -> N5
  (TCP/IP by Vinton Cerf and Robert Kahn).
Kept with a note: MCQ 7 ('recently' = China, 2010), MCQ 9 (25 years of the Montreal Protocol in 2012), Topical Q4
(SAARC 2010 meeting, stated in the question).
Repeats left out (the newer copy keeps it; year 2012 to be recorded as an appearance). Topical Q2 (breastfeeding
mothers working from home on Pedestrian Day - also a 2012 rule no longer in force) has the same theme as Technical
Paper I 2015 Topical Q3 (support for breastfeeding mothers at work: maternity leave), written this round:
('me-technical-1', 'Since 2008 Bhutan has emphasised that mothers should exclusively%', 2012, 'Technical Paper I 2012 Topical Q2')
('me-technical-1', 'Who was the first Druk Desi (temporal ruler) appointed under%', 2012, 'Technical Paper I 2012 MCQ 17')
Sources: CIA World Factbook, Bhutan (lowest point Drangeme Chhu 97 m), https://www.cia.gov/the-world-factbook/countries/bhutan/ ;
UN International Day of Peace 2012 theme, https://www.un.org/en/observances/international-day-peace
Answers and marking guides were written by Claude: please check before publishing.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_technical1_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]
CS, TOP, M, C, T = "analytical", "long_answer", "mcq", "passage", "translation"

BATCH = "ME Paper I (Technical): BCSE 2012, older years round 1"
GROUP_TAG = "2012r1"
PAPER = "me-technical-1"
SUBJECT = "language-general-knowledge"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "BCSE 2012 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2012,
          "url": "https://rcsc.gov.bt/technical-paper-1/"}
DZ = "Dzongkha: please have a fluent Dzongkha reader check it before publishing."
SCAN = "Typed from a scan - compare with the RCSC PDF."
G1, D1 = "me-technical-1-2012r1-cs", "me-technical-1-2012r1-dz"

CASE = """Read the following passage and answer ALL THREE questions.

Dorji is a 27-year old who is a foodservice manager at a casual dining restaurant in Thimphu. He is responsible for supervising and managing all employees in the back of the house. Employees working in the back of the house range in age from 16 years old to 55 years old. In addition, the employees come from diverse cultural and ethnic backgrounds. For many, neither Dzongkha nor English is their primary language.

Dorji is BTA and BAFRA certified and tries his best to keep up with food safety issues in the kitchen but he admits it's not easy. Employees receive "on the job training" about food safety basics (for example, appropriate hygiene and hand washing, time/temperature, and cleaning and sanitizing). But with high turnover of employees, training is often rushed and some new employees are put right into the job without training if it is a busy day. Eventually, most employees get some kind of food safety training. The owners of the restaurant are supportive of Dorji in his food safety efforts because they know if a food safety outbreak were ever linked to their restaurant; it would likely put them out of business. Still, the owners note there are additional costs for training and making sure food is handled safely.

One day Dorji comes to work and is rather upset even before he steps into the restaurant. Things haven't been going well at home and he was lucky to rummage through some of the dirty laundry and find a relatively clean outfit to wear for work. He admits he needs a haircut and a good hand scrubbing, especially after working on his car last evening. When he walks into the kitchen he notices several trays of uncooked meat sitting out in the kitchen area. It appears these have been sitting at room temperature for quite some time. He is frustrated and doesn't know what to do. He feels like he is beating his head against a brick wall when it comes to getting employees to practice food safety.

Dorji has taken many efforts to get employees to be safe in how they handle food. He has huge signs posted all over the kitchen with these words: KEEP HOT FOOD HOT AND COLD FOOD COLD and WASH YOUR HANDS ALWAYS AND OFTEN. All employees are given a thermometer when they start so that they can check the temperatures of the food. Hand sinks, soap, and paper towels are available for employees so that they are encouraged to wash their hands frequently."""

DZP = """༉ བཞུགས་གྲལ་ཕུན་སུམ་ཚོགས་པའི་ མཛད་སྒོ་འདི་ འབྲུག་གི་ལམ་སྲོལ་ནང་ རྟེན་འབྲེལ་བཟང་པོ་ སྒྲིག་ནིའི་དོན་ལུ་ འབད་སྲོལ་ཡོད་པའི་ མཛད་སྒོ་གལ་ཆེན་ཅིག་ཨིན། ཞབས་དྲུང་ངག་དབང་རྣམ་རྒྱལ་གྱི་ དུས་ལས་ཚུར་ དར་ཏེ་ཡོདཔ་ཨིན་ཟེར་ སླབ་སྲོལ་ཡོད།

མཛད་སྒོ་འདི་ རྒྱལ་པོའི་ ཁྲི་མངའ་གསོལ་དང་ རྫོང་དང་ ལྷ་ཁང་གསརཔ་ཚུ་གི་ རབ་གནས་ ལོ་གསར་ དེ་ལས་ གོ་གནས་གསརཔ་ ཐོབ་པའི་སྐབས་ཚུ་ནང་ འབད་སྲོལ་ཡོད། གཉེན་སྒྲིག་གི་ སྐབས་ལུ་ཡང་ འབད་ནི་ཡོད།

མཛད་སྒོའི་སྐབས་ མི་ཚུ་ གོ་གནས་དང་ རིམ་པ་ལྟར་ གྲལ་བཅད་དེ་ སྡོད་དགོཔ་ཨིན། དེ་ལས་ གསོལ་ཇ་དང་ འབྲས་དཀར་ ཤིང་ཏོག་ཚུ་ རིམ་པ་བཞིན་དུ་ དྲངས་ཏེ་ བཀྲ་ཤིས་ཀྱི་ སྨོན་ལམ་ཚུ་ བཏབ་ཨིན། ཟས་དྲངས་ཐངས་ཀྱི་ རིམ་པ་འདི་ཡང་ ལམ་སྲོལ་ལྟར་ ངེས་ཏེ་ཡོདཔ་ལས་ གུས་ཞབས་དང་ལྡནམ་སྦེ་ འབད་དགོ།

ད་རེས་ནངས་པ་ ན་གཞོན་ལེ་ཤ་ཅིག་གིས་ མཛད་སྒོ་འདི་གི་ དོན་དག་ ཧ་མ་གོཝ་ལས་ ལམ་སྲོལ་འདི་ ཉམས་སྲུང་འབད་ནིའི་དོན་ལུ་ ཕམ་དང་ སློབ་དཔོན་ཚུ་གིས་ ལམ་སྟོན་འབད་དགོཔ་ཨིན།"""

TR = """MINISTRY OF WORKS & HUMAN SETTLEMENT, THIMPHU
MoWHS/Pro-Sect/06/2012-2013/189

The Administration & Finance Division, Ministry of Works & Human Settlement invites sealed quotations from interested individual vehicle owner and firm for hiring of 22 seater coaster bus service to the Department of Human Settlement w.e.f. 15th October, 2012 to 20th October, 2012 within Thimphu, Paro and Punakha.

Tender cost: Nu. 200.00
Sale of tender document: 1/10/2012
Last date of sale of tender document: 5/10/2012
Tender submission: 08/10/2012 till 11:30 am (BST)

For further details visit our website at www.mowhs.gov.bt or Contact 02-337019 during office hours.
Administration & Finance Division"""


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


def dz(key, pos, stem, kp, model, issues=()):
    return dict(key=key, new=True, type=C, marks=4, topic="Dzongkha comprehension", issues=[DZ, *issues], group=D1,
                pos=pos, stem=stem, key_points=kp, model=model)


Q = [
dict(key="A1", real=True, type=CS, marks=10, topic="Case study", group=G1, pos=1, stem=CASE + """

Question 1 (10 marks)
What are the communication challenges and barriers Dorji faces?""",
     key_points=[("Language barriers: for many staff neither Dzongkha nor English is the first language, so signs and training may not be understood", 3),
                 ("Diversity: ages 16-55 and different cultural/ ethnic backgrounds - different habits, attitudes and ways of learning", 2),
                 ("High turnover and rushed or no training on busy days; one-way communication (signs, handing out thermometers) without checking understanding", 3),
                 ("Dorji's own state and example: upset, frustrated, untidy, dirty hands - poor role model; owners' concern about costs", 2)],
     model="""Dorji faces several communication challenges and barriers:

1. Language: many employees speak neither Dzongkha nor English as their first language, so training and the signs on the walls may be only partly understood.
2. Age and cultural differences: workers range from 16 to 55 years and come from different cultural and ethnic backgrounds. They have different habits about food and hygiene, different attitudes to authority and different ways of learning, so one message does not suit everyone.
3. High staff turnover: new people keep arriving, training is rushed, and on busy days some start work without any training. Messages never have time to sink in.
4. One-way communication: Dorji relies on posters, slogans and handing out thermometers. He does not explain why the rules matter, demonstrate them or check whether people understand and follow them, so there is no feedback.
5. Emotional and personal barriers: he comes to work upset because of problems at home and is frustrated ("beating his head against a brick wall"). In that mood he may communicate angrily or not at all.
6. Poor example: he is untidy, needs a haircut and has dirty hands after working on his car. Non-verbal communication says more than signs - staff see that the manager does not follow the rules himself.
7. Cost pressure: the owners support food safety but worry about training costs, which limits the time for proper communication."""),
dict(key="A2", real=True, type=CS, marks=10, topic="Case study", group=G1, pos=2, stem="""Question 2 (10 marks)
What solutions might Dorji consider in dealing with each of these challenges and barriers?""",
     key_points=[("Language: pictures/ symbols, signs in several languages, demonstrations, bilingual staff as interpreters", 3),
                 ("Diversity and turnover: short, regular, hands-on training for all ages; no one starts without basic training; buddy/ mentor system; checklists", 3),
                 ("Two-way communication: explain why, check understanding, feedback, daily briefings, supervision and monitoring with thermometers/ logs", 2),
                 ("Personal: manage his own stress, be a role model in hygiene and dress; make the case to owners that training costs less than an outbreak", 2)],
     model="""Dorji could deal with each barrier as follows:

1. Language: use pictures, symbols and colour codes (for example, red for raw meat), put up signs in the languages the staff speak, show rather than tell through demonstrations, and ask bilingual employees to help explain.
2. Age and cultural diversity: use short, practical, hands-on training that suits all ages; explain local food safety rules respectfully; involve senior staff as mentors for the young.
3. Turnover and rushed training: make a rule that no one works with food before a short basic induction; pair every new worker with an experienced 'buddy'; use simple checklists for each station; repeat training regularly.
4. One-way communication: hold a five-minute briefing at each shift, explain why rules matter (food poisoning can close the restaurant and put everyone out of a job), ask questions to check understanding, and invite feedback and suggestions.
5. Monitoring: keep temperature logs, supervise high-risk tasks like handling raw meat, and correct mistakes on the spot - for example, put the meat back in the cold store immediately and discuss what went wrong.
6. His own stress and example: leave home problems at the door, seek support if needed, come to work clean and properly dressed and wash his hands visibly - leading by example.
7. Owners: show them that the cost of training is much lower than the cost of an outbreak, so they support enough training time."""),
dict(key="A3", real=True, type=CS, marks=10, topic="Case study", group=G1, pos=3, stem="""Question 3 (10 marks)
What are some ways Dorji might use effective communication as a motivator for employees to follow safe food handling practices?""",
     key_points=[("Explain purpose and consequences: link safe practice to customers' health, the restaurant's survival and staff jobs", 3),
                 ("Positive reinforcement: praise, recognition (e.g. 'food safety star'), rewards, certificates", 3),
                 ("Involve and listen: two-way discussions, staff ideas, team goals, respect for every culture/ language", 2),
                 ("Lead by example and consistent, clear, friendly messages; constructive feedback instead of blame", 2)],
     model="""Effective communication can motivate employees, not just instruct them. Dorji could:

1. Explain the 'why': share real stories of food poisoning outbreaks and make clear that one outbreak could close the restaurant and cost everyone their job. People follow rules they understand.
2. Praise and recognise good practice: thank staff publicly when they follow the rules, name a 'food safety champion' each month, and give small rewards or certificates after training.
3. Make it a team goal: set shared targets such as a clean inspection by BAFRA, and celebrate when the team achieves them.
4. Listen and involve: hold regular two-way discussions, ask employees what makes safe practice difficult (for example, too few fridges or too little time) and use their ideas. People support what they help create.
5. Respect diversity: speak in simple language, use interpreters or pictures, and show respect for each employee's culture, so that everyone feels included.
6. Give constructive feedback: correct mistakes calmly and privately, explaining the right method rather than blaming.
7. Lead by example: his own clean appearance, hand washing and calm manner communicate more strongly than any poster.

Through such communication, staff feel valued and responsible, and safe food handling becomes part of the kitchen's culture."""),

top("B1", "Topical issues: gambling", """Gambling has become a serious social issue in Bhutan. Various sections of the Bhutanese Society seem to have various opinions regarding the issue. Discuss this social issue in the light of what you know and what you have heard.""",
    [("Forms and context: illegal lotteries, cards and dice, online/ cross-border betting, khuru and archery bets; views of different groups", 3),
     ("Effects: debt, family breakdown, crime, theft and embezzlement, loss of productivity, health and social harm", 4),
     ("Responses and suggestions: law enforcement, awareness, counselling, alternative recreation, community and religious role; own view", 3)],
    """Gambling in Bhutan takes many forms: card and dice games during festivals and in homes, betting on archery and khuru matches, illegal lotteries, and today online and cross-border betting.

Different views:
1. Some see small bets during festivals and sports as harmless entertainment and part of social life.
2. Others - parents, religious leaders, police and many citizens - see gambling as a growing social evil because of the harm it does.

Effects:
1. Debt and poverty: people lose savings, borrow from moneylenders and sell property.
2. Family problems: quarrels, domestic violence, neglect of children and divorce.
3. Crime: theft, fraud and embezzlement of public or company funds to pay gambling debts.
4. Loss of productivity: people miss work and lose sleep; youth drop out of school.
5. Links to alcohol and drug abuse, stress and depression.

What should be done:
1. Enforce the law against illegal gambling and online betting, including cross-border gambling.
2. Create awareness in schools, communities and the media about the risks.
3. Provide counselling for addicted gamblers and support for their families.
4. Offer young people sports, clubs and skills programmes as alternatives.
5. Involve religious and community leaders to strengthen values of contentment and hard work.

In my view, gambling should be treated as a public health and social issue, with firm law enforcement and compassion for those who are addicted."""),
top("NB3", "Topical issues: democracy", """In Bhutan's young democracy, new political parties are formed before almost every general election, while some older parties lose or disappear. Do you think having more political parties is good for the growth and stability of democracy in Bhutan?""",
    [("Clear stand", 2),
     ("Benefits: more choice for voters, competition of ideas and policies, accountability of government and opposition, wider participation", 4),
     ("Risks and conditions: division in a small society, regionalism and personal loyalties, election costs, unstable parties; need for clean campaigns, ECB rules, informed voters; conclusion", 4)],
    """In my view, more political parties are good for Bhutan's democracy, provided they compete on ideas and follow the rules.

Benefits:
1. Choice: voters can choose among different policies and leaders instead of only two.
2. Competition of ideas: parties have to study national problems - jobs, the economy, health, education - and offer better solutions.
3. Accountability: if the ruling party fails, voters can replace it; a strong opposition and active new parties keep the government alert.
4. Participation: new parties bring new people, including young and women candidates, into politics.

Risks:
1. Division: in a small, close-knit society, party politics can split families and villages; Bhutan's leaders have often warned against this.
2. Personality and regional loyalties may replace policies.
3. Weak parties that form only before elections may not survive or may make unrealistic promises; campaigns are costly.

What is needed: the Election Commission's rules on finance and conduct, the two-round system (primary round and general election) that produces a clear government and opposition, informed voters who judge parties on their pledges and record, and parties that remain united as Bhutanese after the election.

Conclusion: a healthy number of serious parties strengthens democracy; the quality of parties matters more than the number.""", real=False),
top("B4", "Topical issues: regional security", """Members of SAARC have pledged to step up a coordinated action against the common menace of terrorism, including steps to apprehend or extradite persons connected with acts of terrorism and facilitate real-time intelligence sharing. The meeting of the Interior Ministers of the South Asian Association for Regional Cooperation, held on June 27, 2010 in Islamabad, Pakistan, also resolved to step up cooperation in real time intelligence-sharing and to consider Pakistan's proposal for creation of SAARCPOL, an institution on the lines of Interpol.
How useful would such a co-operation be with regard to Bhutan's contributions and needs to curb terrorist activities in the region?""",
    [("Bhutan's needs: small country, porous southern border, past experience of militants (ULFA/ NDFB/ KLO camps, Operation All Clear 2003), cross-border crime, drugs and arms", 4),
     ("Usefulness: intelligence sharing, extradition, training and capacity of RBP, coordinated border control, SAARCPOL like Interpol", 3),
     ("Bhutan's contributions and limits: commitment to SAARC conventions, cooperation with India, peaceful values; limits - SAARC divisions, trust, resources; conclusion", 3)],
    """Such cooperation would be very useful for Bhutan.

Bhutan's needs:
1. Bhutan is small, with limited security forces and a long, porous southern border.
2. Indian militant groups (ULFA, NDFB and KLO) once set up camps in southern Bhutan; Bhutan had to remove them by military action in December 2003 (Operation All Clear), at a cost in lives. Bombings in southern Bhutan later showed the continuing threat.
3. Cross-border crime - smuggling of arms, drugs and people - can fund terrorism.

How SAARC cooperation helps:
1. Real-time intelligence sharing lets Bhutan know of threats early.
2. Extradition and arrest agreements mean criminals cannot hide in a neighbouring country.
3. A body like SAARCPOL could train the Royal Bhutan Police, share databases and coordinate operations, as Interpol does.
4. Joint border management reduces illegal movement.

Bhutan's contribution: Bhutan has signed SAARC conventions on terrorism, cooperates closely with India on border security, never allows its soil to be used against neighbours, and promotes peace and dialogue.

Limits: political tension between some SAARC members slows cooperation, and trust and resources are limited.

Conclusion: even with these limits, regional cooperation multiplies the strength of a small country like Bhutan and is in its national interest."""),

mcq("C1", "Grand Central Terminal, Park Avenue, New York is the world's", ["largest railway station", "highest railway station", "longest railway station", "none of the above"], 0, "Grand Central Terminal has the most platforms (44) of any railway station in the world and is usually called the largest."),
mcq("C2", "For which of the following disciplines is Nobel Prize awarded?", ["Physics and Chemistry", "Physiology or Medicine", "Literature, Peace and Economics", "All of the above"], 3, "Nobel Prizes are given for Physics, Chemistry, Physiology or Medicine, Literature and Peace; the Economics prize (in memory of Alfred Nobel) was added in 1968."),
mcq("C3", "From the following, choose the set in which names of Secretary-Generals of the UNO are arranged in correct chronological order", ["U Thant, Kurt Waldheim, Dag Hammarskjoeld, Trygve Lie.", "Trygve Lie, Dag Hammarskjoeld, U Thant, Kurt Waldheim.", "Trygve Lie, U Thant , Dag Hammarskjoeld, Kurt Waldheim.", "U Thant, Dag Hammarskjoeld, Trygve Lie, Kurt Waldheim."], 1, "Trygve Lie (1946-52), Dag Hammarskjold (1953-61), U Thant (1961-71), Kurt Waldheim (1972-81)."),
mcq("C4", "The 2008 Olympic Games was held in", ["China", "Greece", "Italy", "France"], 0, "The 2008 Summer Olympics were held in Beijing, China."),
mcq("C6", "In 1981, which Mumbai born British writer won the Booker Prize for his novel 'Midnight's Children'?", ["Salman Rushdie", "V.S.Naipaul", "Arundhati Roy", "Kiran Desai"], 0, "Salman Rushdie, born in Bombay (Mumbai) in 1947, won the 1981 Booker Prize for Midnight's Children."),
mcq("C7", "Which country has recently ordered its TV channels not to use any English acronyms, (such as GDP for gross domestic product) in a bid to preserve the purity of its language?", ["Bhutan", "Nepal", "Thailand", "China"], 3, "In 2010 China's broadcasting regulator told TV stations to stop using English abbreviations such as NBA and GDP."),
mcq("C8", "The permanent SAARC Secretariat is located in", ["New Delhi", "Kathmandu", "Colombo", "Maldives"], 1, "The SAARC Secretariat was set up in Kathmandu, Nepal, in 1987."),
mcq("C9", "Bhutan celebrated ____________successful years of the Montreal Protocol in Thimphu recently.", ["24", "25", "26", "27"], 1, "The Montreal Protocol was signed in 1987, so 2012 marked 25 years (celebrated on Ozone Day, 16 September 2012)."),
mcq("C10", "The 2018 FIFA World Cup would be held in", ["France", "Russia", "Qatar", "Netherlands"], 1, "The 2018 FIFA World Cup was held in Russia (Qatar hosted 2022)."),
mcq("C11", "The first World Cup in cricket was held in", ["1975", "1976", "1983", "1980"], 0, "The first Cricket World Cup was played in England in 1975 and won by the West Indies."),
mcq("C12", "The UN theme for the 2012 International Day of Peace is", ["Sustainable Peace", "Sustainable Future", "Sustainable Peace for a Sustainable Future.", "None of the above"], 2, "The 2012 theme (21 September) was 'Sustainable Peace for a Sustainable Future'."),
mcq("C13", "Which is the lowest point in Bhutan?", ["Kuru Chu", "Drangme Chu", "Ammo Chu", "Thimphu Chu"], 1, "Drangme Chhu, at about 97 m above sea level near the Indian border, is Bhutan's lowest point (CIA World Factbook)."),
mcq("C15", "Which mountain range dominates the landscape of Bhutan?", ["Caucasus Mountains", "Black Mountains", "Himalayas", "Alps"], 2, "Bhutan lies on the southern slopes of the eastern Himalayas. (Bhutan's Black Mountains are a range within the Himalayan system, not the dominant range.)"),
mcq("C16", "The country known as the Land of Morning Calm is", ["Korea", "Thailand", "Singapore", "Bhutan"], 0, "Korea is called the Land of the Morning Calm (from the old name Joseon)."),
new("N1", "James Watt's most important improvement to the steam engine, patented in 1769, was", ["the separate condenser", "the steam turbine", "the internal combustion chamber", "the railway locomotive"], 0, "Watt added a separate condenser to Newcomen's engine, so the cylinder stayed hot and far less fuel was wasted."),
new("N2", "In which year did Bhutan conduct its first Population and Housing Census?", ["1995", "2000", "2005", "2010"], 2, "The first Population and Housing Census of Bhutan (PHCB) was held in 2005; the second was in 2017."),
new("N3", "'The Circle of Karma', the first novel in English by a Bhutanese woman, was written by", ["Kunzang Choden", "Karma Ura", "Dorji Penjore", "Chador Wangmo"], 0, "Kunzang Choden's novel The Circle of Karma was published in 2005."),
new("N4", "RENEW, the Bhutanese non-profit organisation that supports victims of domestic and gender-based violence, was founded in 2004 by", ["Her Majesty Gyalyum Sangay Choden Wangchuck", "Her Majesty Gyalyum Dorji Wangmo Wangchuck", "Her Majesty Gyaltsuen Jetsun Pema Wangchuck", "Ashi Kesang Choden Wangchuck"], 0, "RENEW (Respect, Educate, Nurture and Empower Women) was founded by Her Majesty Gyalyum Sangay Choden Wangchuck in 2004."),
new("N5", "TCP/IP, the basic communication protocols that make the internet work, were developed in the 1970s by", ["Tim Berners-Lee and Robert Cailliau", "Vinton Cerf and Robert Kahn", "Bill Gates and Paul Allen", "Charles Babbage and Ada Lovelace"], 1, "Vinton Cerf and Robert Kahn designed TCP/IP and are often called the 'fathers of the internet'; Tim Berners-Lee later invented the World Wide Web, which runs on the internet."),

dz("D1", 1, DZP + """

ལྟག་གི་ཡིག་རྒྱུགས་ལྷག་ཞིནམ་ལས་ དྲི་བ་ལྔའི་ལན་བྲིས། (སྐུགས་ ༤x༥=༢༠)
༡- བཞུགས་གྲལ་ཕུན་སུམ་ཚོགས་པའི་ མཛད་སྒོ་འདི་ ག་ཅིའི་དོན་ལུ་ འབད་སྲོལ་ཡོདཔ་སྨོ? (༤)""",
   [("རྟེན་འབྲེལ་བཟང་པོ་ སྒྲིག་ནིའི་དོན་ལུ།", 2), ("ལམ་སྲོལ་ནང་ མཛད་སྒོ་གལ་ཆེན་ཅིག་ / ཞབས་དྲུང་གི་དུས་ལས་ དར་ཡོདཔ།", 2)],
   "བཞུགས་གྲལ་ཕུན་སུམ་ཚོགས་པའི་ མཛད་སྒོ་འདི་ འབྲུག་གི་ལམ་སྲོལ་ནང་ རྟེན་འབྲེལ་བཟང་པོ་ སྒྲིག་ནིའི་དོན་ལུ་ འབད་སྲོལ་ཡོདཔ་ཨིན། ཞབས་དྲུང་ངག་དབང་རྣམ་རྒྱལ་གྱི་ དུས་ལས་ཚུར་ དར་ཡོད་པའི་ མཛད་སྒོ་གལ་ཆེན་ཅིག་ཨིན།"),
dz("D2", 2, """༢- ཡིག་རྒྱུགས་ནང་ལྟར་ མཛད་སྒོ་འདི་ དུས་སྐབས་ ག་ཅི་ཚུ་ནང་ འབད་སྲོལ་ཡོདཔ་སྨོ? དུས་སྐབས་ བཞི་བྲིས། (༤)""",
   [("དུས་སྐབས་ བཞི་ (ཁྲི་མངའ་གསོལ། རྫོང་དང་ལྷ་ཁང་གི་ རབ་གནས། ལོ་གསར། གོ་གནས་གསརཔ་ཐོབ་པའི་སྐབས། གཉེན་སྒྲིག) - རེ་ལུ་ ༡", 4)],
   "རྒྱལ་པོའི་ ཁྲི་མངའ་གསོལ། རྫོང་དང་ ལྷ་ཁང་གསརཔ་ཚུ་གི་ རབ་གནས། ལོ་གསར། གོ་གནས་གསརཔ་ ཐོབ་པའི་སྐབས། གཉེན་སྒྲིག་གི་སྐབས། (ག་རུང་ བཞི)"),
dz("D3", 3, """༣- བཞུགས་གྲལ་ཕུན་སུམ་ཚོགས་པའི་ ལམ་སྲོལ་འདི་ ད་རེས་ནངས་པའི་ དུས་ཚོད་ནང་ ཉམས་སྲུང་འབད་དགོཔ་ཡོད་མེད་ཀྱི་ ཁྱོད་རའི་ཁ་ཐུག་ལས་ རྒྱབ་སྐྱོར་ ཡང་ན་ རྒྱབ་འགལ་གྱི་ བསམ་འཆར་ཐུང་ཀུ་ཅིག་བྲིས། (༤)""",
   [("བསམ་འཆར་ གསལ་ཏོག་ཏོ།", 1), ("རྒྱུ་མཚན་ ཉུང་མཐའ་ གཉིས་ (ལམ་སྲོལ་དང་ ངོ་རྐྱེན། རྟེན་འབྲེལ། གུས་ཞབས། ན་གཞོན་ལུ་ སློབ་སྟོན།)", 2), ("ཡིག་སྡེབ་དང་ བརྡ་སྤྲོད་ ཀྲིག་ཀྲི།", 1)],
   "ངེ་གི་བསམ་འཆར་ལུ་ བཞུགས་གྲལ་ཕུན་སུམ་ཚོགས་པའི་ ལམ་སྲོལ་འདི་ ཉམས་སྲུང་འབད་དགོཔ་ཨིན། དེ་འབདཝ་ད་ འ་ནི་འདི་ འབྲུག་གི་ ངོ་རྐྱེན་དང་ ལམ་སྲོལ་ ཁྱད་པར་ཅན་ཅིག་ཨིནམ་ལས་ ང་བཅས་ར་གི་ ངོས་འཛིན་ ཉམས་སྲུང་འབད་ཚུགས། མཛད་སྒོ་འདི་ནང་ གུས་ཞབས་དང་ གྲལ་རིམ་ཚུ་ སྦྱོང་ཚུགས་ནི་དང་ རྟེན་འབྲེལ་བཟང་པོ་ སྒྲིག་ཚུགས། ན་གཞོན་ཚུ་ལུ་ དོན་དག་ ཧ་གོ་ཚུགསཔ་སྦེ་ ཕམ་དང་ སློབ་དཔོན་ཚུ་གིས་ སློབ་སྟོན་འབད་དགོ།"),
dz("D4", 4, """༤- འོག་གི་ཚིག་གསུམ་གྱི་ གོ་དོན་བྲིས། (༤)
༡- རྟེན་འབྲེལ།  ༢- རབ་གནས།  ༣- གྲལ་བཅད།""",
   [("རྟེན་འབྲེལ - བཀྲ་ཤིས་པའི་ ལྟས་ / རྒྱུ་རྐྱེན་ ལེགས་ཤོམ་ འཛོམས་པ། (auspicious connection/ sign)", 2), ("རབ་གནས - ལྷ་ཁང་ རྟེན་ཚུ་ བྱིན་གྱིས་རློབ་པའི་ མཛད་སྒོ། (consecration)", 1), ("གྲལ་བཅད - གྲལ་ཐིག་ ཀྲིག་ཀྲི་སྦེ་ སྡོད་པ། (sit in rows)", 1)],
   "རྟེན་འབྲེལ - ལཱ་ཅིག་གི་ འགོ་ལུ་ བཀྲ་ཤིས་པའི་ ལྟས་དང་ རྒྱུ་རྐྱེན་ ལེགས་ཤོམ་ འཛོམས་པ། རབ་གནས - ལྷ་ཁང་ ཡང་ན་ རྟེན་གསརཔ་ཚུ་ བྱིན་གྱིས་རློབ་པའི་ མཛད་སྒོ། གྲལ་བཅད - རིམ་པ་ལྟར་ གྲལ་ཐིག་ ཀྲིག་ཀྲི་སྦེ་ སྡོད་པ།"),
dz("D5", 5, """༥- འོག་གི་ཚིག་ཚུ་གི་ རྣམ་གྲངས་ གོང་གི་ཡིག་རྒྱུགས་ནང་ལས་ འཚོལ་ཏེ་བྲིས། (༤)
༡- གོ་རིམ།  ༢- ཁག་ཆེ།  ༣- སྲུང་སྐྱོབ།  ༤- ཉེ་ཆར།""",
   [("གོ་རིམ → རིམ་པ། ཁག་ཆེ → གལ་ཆེན། སྲུང་སྐྱོབ → ཉམས་སྲུང་། ཉེ་ཆར → ད་རེས་ནངས་པ། (ཚིག་རེ་ལུ་ ༡)", 4)],
   "གོ་རིམ = རིམ་པ། ཁག་ཆེ = གལ་ཆེན། སྲུང་སྐྱོབ = ཉམས་སྲུང་། ཉེ་ཆར = ད་རེས་ནངས་པ།", issues=["Synonyms: a Dzongkha teacher should confirm the expected words."]),
dict(key="T1", real=True, type=T, marks=15, topic="Translation: English to Dzongkha", issues=[DZ, SCAN + " (Instruction line only; the English notice has a text layer.)", "The official Dzongkha name of the Ministry of Works and Human Settlement in the model answer should be confirmed."], stem="""འོག་གི་དབྱིན་སྐད་ནང་ཡོད་པའི་ རིན་བསྡུར་གསལ་བསྒྲགས་འདི་ གོ་དོན་ཚངམ་འབད་ རྫོང་ཁའི་ནང་ སྐད་སྒྱུར་འབད། (སྐུགས་ ༡༥)

""" + TR,
     key_points=[("གོ་དོན་ཚངམ་ - དོན་ཚན་ཆ་ཚང་ (ལས་སྡེ། ཀོས་ཊར་ བཱསི་ མི་ ༢༢ བཞུགས་ས་ གླ་ཁར་ལེན་ནི། ཚེས་གྲངས་ ༡༥-༢༠/༡༠/༢༠༡༢ དང་ ས་གནས་ གསུམ། རིན་བསྡུར་ཡིག་ཆའི་ གོང་ཚད་དང་ ཚེས་གྲངས། འབྲེལ་བ་འཐབ་ས།)", 8),
                 ("མིང་ ཨང་གྲངས་ ཚེས་གྲངས་ ཀྲིག་ཀྲི། གསལ་བསྒྲགས་ཀྱི་ བཀོད་རིས།", 3),
                 ("ཡིག་སྦྱོར་དང་ བརྡ་སྤྲོད།", 4)],
     model="""ལཱ་གཡོག་དང་ མི་སྡོད་ཁྱིམ་གཞིས་ ལྷན་ཁག ཐིམ་ཕུ།
MoWHS/Pro-Sect/06/2012-2013/189

ལཱ་གཡོག་དང་ མི་སྡོད་ཁྱིམ་གཞིས་ ལྷན་ཁག་གི་ བདག་སྐྱོང་དང་ དངུལ་རྩིས་ སྡེ་ཚན་གྱིས་ མི་སྡོད་ཁྱིམ་གཞིས་ ལས་ཁུངས་ཀྱི་དོན་ལུ་ སྤྱི་ཟླ་ ༡༠ པའི་ ཚེས་ ༡༥ ལས་ ༢༠ ཚུན་ ཐིམ་ཕུ་ སྤ་རོ་ སྤུ་ན་ཁ་ ནང་ མི་ ༢༢ བཞུགས་ཚུགས་པའི་ ཀོས་ཊར་ བཱསི་ ཞབས་ཏོག་ གླ་ཁར་ ལེན་ནིའི་དོན་ལུ་ དོ་སྣང་ཡོད་མི་ སྣུམ་འཁོར་བདག་པོ་ རང་རྐྱང་དང་ ཚོང་སྡེ་ཚུ་ལས་ ཁ་བཀབ་ཡོད་པའི་ རིན་བསྡུར་ ཞུ་ཡིག་ ཞུ་དོ་ཡོད།

རིན་བསྡུར་ཡིག་ཆའི་ གོང་ཚད། དངུལ་ཀྲམ་ ༢༠༠།༠༠
རིན་བསྡུར་ཡིག་ཆ་ བཙོང་ནིའི་ ཚེས་གྲངས། ༡/༡༠/༢༠༡༢
རིན་བསྡུར་ཡིག་ཆ་ བཙོང་ནིའི་ མཇུག་གི་ ཚེས་གྲངས། ༥/༡༠/༢༠༡༢
རིན་བསྡུར་ བཙུགས་ནིའི་ ཚེས་གྲངས། ༠༨/༡༠/༢༠༡༢ ཆུ་ཚོད་ ༡༡:༣༠ (འབྲུག་གི་ ཚད་ལྡན་ དུས་ཚོད) ཚུན།

ཁ་གསལ་ཧེང་བཀལ་གྱི་དོན་ལུ་ ང་བཅས་ཀྱི་ ཡོངས་འབྲེལ་ www.mowhs.gov.bt ལུ་ བལྟ་ ཡང་ན་ ཡིག་ཚང་གི་ ཆུ་ཚོད་ནང་ ༠༢-༣༣༧༠༡༩ ལུ་ འབྲེལ་བ་ འཐབ།
བདག་སྐྱོང་དང་ དངུལ་རྩིས་ སྡེ་ཚན།"""),
]
