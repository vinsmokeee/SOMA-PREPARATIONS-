"""ME General Paper III (Bhutan: socio-political institutions; socio-economic development since 1961), BCSE 2010 -
real paper (PDF sent by the founder; 4 pages in the PDF: cover + 3 numbered pages, numbered 1-4 with the cover as 1;
the cover says "5 (Five) pages including the front page", but all 12 questions (Part A Q1-Q5, Part B Q6-Q12) are
present and the last page ends with Q12, so nothing seems missing; text layer intact, no graphs or tables; exam held
24 November 2010; 3 hours + 15 minutes reading). The header reads "Civil Service Common Examination (CSCE) 2010", but it
is the BCSE 2010 General Paper III and is loaded as 2010. Checked against the live 2011-2025 papers: not a copy of any.
Joins the 2025 bank (pattern from me_general3_2025.py, ADDS_TO_PAPER).
Layout: 5 questions in Part A (any 2) and 7 in Part B (any 3), 20 marks each. Re-layout to the 2025 style:
  - A1 was printed 6 + 7 + 7; a) and b) are repeats and c) is out of date, so the whole question is replaced by a new
    one of the same kind (local government, 10 + 10; see below).
  - A2 was printed 5 + 7.5 + 7.5; b) is a repeat, so a) is loaded as a) re-marked 5 -> 10 and c) as b) re-marked
    7.5 -> 10.
  - A5 is a single 20-mark essay, loaded as printed.
  - B6 keeps its printed 5 + 15 marks; B8 and B12 are 10 + 10 as printed.
  - B11 was printed as a single part "a)" (20 marks: constraints and recommendations); split into a) constraints (10)
    and b) recommendations, including the role of outsourcing named in the stem (10).
Repeats (left out; the newer live question keeps the appearance):
('me-general-3', 'b) Clause 1 of the Article 22 of the constitution of Bhutan states%', 2010, 'General Paper III 2010 Part A Q1 a)')
('me-general-3', '"Local Government is not the lowest Level of Government%a) In your opinion, why should the local government remain apolitical%', 2010, 'General Paper III 2010 Part A Q1 b)')
('me-general-3', 'Scholars consider Bhutan%s democracy to be unique and term it%', 2010, 'General Paper III 2010 Part A Q2 b)')
('me-general-3', 'Article 22, clause 1 of the Constitution of the Kingdom of Bhutan states%a) Narrate the key milestones%', 2010, 'General Paper III 2010 Part A Q2 b)')
('me-general-3', 'Lama Jangchub Tsondru, root teacher of Jigme Namgyel, foretold%', 2010, 'General Paper III 2010 Part A Q3')
('me-general-3', 'b) The role of mass media is extremely crucial for the strengthening of the democratic%', 2010, 'General Paper III 2010 Part A Q4 a)')
('me-general-3', 'a) The role of modern media is extremely crucial for strengthening the democratic process%', 2010, 'General Paper III 2010 Part A Q4 b)')
('me-general-3', 'a) Despite its importance in making Bhutan%s democracy ever vibrant%', 2010, 'General Paper III 2010 Part A Q4 b)')
('me-general-3', 'Rapid rural-urban migration has led to the growth of towns%c) Suggest strategies%', 2010, 'General Paper III 2010 Part B Q7 a)')
('me-general-3', 'During the fourth SAARC ministers%b) Unchecked rural-urban migration%', 2010, 'General Paper III 2010 Part B Q7 b)')
('me-general-3', 'a) Explain what Foreign Direct Investment (FDI) is, and discuss the benefits%', 2010, 'General Paper III 2010 Part B Q9 a)')
('me-general-3', 'b) The need for Foreign Direct Investment (FDI) was long recognized in Bhutan%', 2010, 'General Paper III 2010 Part B Q9 b)')
('me-general-3', 'In pursuit of Bhutan%s %High Value, Low Volume% tourism policy, and to differentiate%', 2010, 'General Paper III 2010 Part B Q10 a)')
  - A1 a) (structure and composition of the tiers of local government) = BCSE 2016 A3 b) (structure of the layers of
    local governments, powers and functions). A1 b) (rationale of Article 22(17): local government candidates and
    members shall not belong to a party) = BCSE 2011 A5 a) (why local government should remain apolitical).
  - A2 b) (democratic and political reforms of the Fourth King before 2008) = BCSE 2023 A (home-grown democracy
    nurtured by the Monarchs) and BCSE 2018 A a) (milestones of decentralisation envisioned by the Fourth King).
  - A3 (significance of the enthronement of Ugyen Wangchuck on 17 December 1907, 20 marks) = BCSE 2024 A3 (events that
    led the people to install Trongsa Penlop Ugyen Wangchuck as the First Hereditary Monarch, 20 marks).
  - A4 a) (branches of government; media as the fourth branch) = BCSE 2020 A b) (role of mass media in strengthening
    democracy); A4 b) (how Bhutanese media fulfil these roles; constraints) = BCSE 2024 A2 a) (four functions of the
    media) and BCSE 2022 A3 a) (constraints of media organisations).
  - B7 a) (balanced regional development and government activities) = 2025 bank B4s c) (strategies to promote balanced
    regional development); B7 b) (how it reduces rural-urban migration) = BCSE 2015 B b) (measures to reverse
    rural-urban migration).
  - B9 a) (what FDI is; factors that raise inflows) = BCSE 2016 B2 a) (what FDI is; benefits and risks); B9 b) (RGoB FDI
    policy under the EDP 2010) = BCSE 2016 B2 b) (why FDI is hard to attract and what RGoB should do). B9 b) is also out of date
    (the EDP 2010 and FDI Policy 2010 have been replaced).
  - B10 a) (high value, low impact/volume tourism policy) = BCSE 2023 B (HVLV policy and the USD 200 SDF).
Replaced by new items of the same kind (marked in the question's issues):
  - A1 (whole question new, on local government): the real c) ("local government elections ... have not been conducted
    even now") is out of date - the first local government elections under the Constitution were held in 2011 - and
    a), b) are repeats. New a): why the first LG elections slipped from 2008 to 2011 (the real c) asked as history);
    new b): women's low representation in local government and how to raise it.
Left out, not replaced: B10 b) (functions of the Tourism Council of Bhutan) is out of date - the TCB lost its
autonomous status in November 2022 and became the Department of Tourism under the Ministry of Industry, Commerce and
Employment (Civil Service Reform Act 2022); with B10 a) a repeat, a new tourism question would only repeat the live
tourism items (BCSE 2023, BCSE 2022, BCSE 2015 a)-b)), so B10 is not loaded.
Kept as their own questions (different ask): A2 a) (reasons the Fourth King gave for introducing democracy; BCSE 2012 A3
asks about the 2006 abdication) and A2 b) (printed c): challenges for the future of democracy; a live question asks how to
keep the Tsa-Wa-Sum strong despite party divisions - BCSE 2022); A5 (Article 3(3), religion above politics; BCSE 2016 A a) asks about
Article 3(2), the Druk Gyalpo as protector of all religions); B6 (Article 14(6), recurrent expenditure met from internal
resources; BCSE 2011 B5 a) asks for revenue options to cut donor dependence, BCSE 2012 B2 b) how far Bhutan has moved
to self-reliance - B6 asks for definitions and for both sides, revenue and expenditure control); B8 (the SAARC
Development Fund; BCSE 2018 B asks about the BBIN MVA); B11 (private sector constraints; close to a NEW part in the
2012 module on industrial constraints, but this is the real RCSC question, so it is kept); B12 (career counselling,
soft skills and skills mismatch; BCSE 2012 B5 b) asks why skills levels are low).
Dated stems kept, as history that can still be answered: B8 (the Prime Minister's remark at the 16th SAARC Summit,
Thimphu, April 2010).
Flagged for the editor: A1 (new; women's shares in LG are best reconciled figures: 7.6% in 2011, 11.4% in 2016, about
12% in 2021 - please check against ECB results); A2 a) (the King's reasons are summarised from secondary accounts, not a
verbatim royal address); B8 (SDF history dates confirmed; no capital figure given because sources conflict).
Sources: Constitution of the Kingdom of Bhutan 2008 (Constitute Project) https://www.constituteproject.org/constitution/Bhutan_2008.pdf ;
2011 Bhutanese local elections (Wikipedia) https://en.wikipedia.org/wiki/2011_Bhutanese_local_elections ; Local
Government Act of Bhutan 2009 (FAOLEX) https://faolex.fao.org/en/documents/LEX-FAOC220038/local-government-act-of-bhutan-2009-btn-2009 ;
NCWC, Study on Women's Political Participation in 2011 Local Government Election https://www.ncwc.gov.bt/publications/Study%20on%20Womens%20Political%20Participation%20in%202011%20Local%20Government%20Election.pdf ;
Asia News Network, Gender gap in Bhutan's political representation https://asianews.network/gender-gap-in-bhutans-political-representation-continues-to-widen/ ;
International IDEA, Women leading the way: preparing Bhutan's local government elections https://www.idea.int/news/women-leading-way-preparing-bhutans-2027-local-government-elections ;
Druk Asia, A Modern History of Bhutan https://drukasia.com/bhutan/modern-history ; Journal of Bhutan Studies 37, Causes
and Conditions of Bhutan's Democratic Transition https://www.bhutanstudies.org.bt/publicationFiles/JBS/JBS%2037%20/04%20Causes%20and%20Conditions%20of%20Bhutan%E2%80%99s%20Democratic%20Transition.pdf ;
SAARC Development Fund history (Zenodo) https://zenodo.org/records/8118477/files/History-SAARC-Development-Fund.pdf ;
ADB, SAARC overview https://www.adb.org/who-we-are/partners/saarc/overview ; RCSC, Enactment of the Civil Service Reform
Act https://rcsc.gov.bt/wp-content/uploads/2023/01/Enactment-of-CSR-Act.pdf ; BBS, Tourism Council of Bhutan renamed
Department of Tourism https://www.bbs.bt/tourism-council-of-bhutan-renamed-department-of-tourism .
Model answers and marking guides were written by Claude: please check before publishing.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_general3_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]
A, B = "long_answer", "analytical"

BATCH = "ME Paper III (General): BCSE 2010, batch 3"
GROUP_TAG = "2010b3"
PAPER = "me-general-3"
SUBJECT = "bhutan-institutions-development"
ADDS_TO_PAPER = True
SOURCE = {"title": "BCSE 2010 Main Examination, General category, Paper III", "year": 2010, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}

Q = [
dict(key="A1", new=True, type=A, topic="Local government",
 issues=["New question (marked new). Replaces BCSE 2010 Part A Q1: its a) (structure of local government) repeats BCSE 2016 Part A Q3 b), its b) (why local government must be non-party) repeats BCSE 2011 Part A Q5 a), and its c) ('local government elections ... have not been conducted even now') is out of date: they were held in 2011. New a) asks the real c) as history.",
         "Editor: please check the women's shares (7.6% in 2011, 11.4% in 2016, about 12% in 2021) against the ECB results. Sources: Wikipedia, 2011 Bhutanese local elections https://en.wikipedia.org/wiki/2011_Bhutanese_local_elections ; NCWC study on women's participation in the 2011 LG election https://www.ncwc.gov.bt/publications/Study%20on%20Womens%20Political%20Participation%20in%202011%20Local%20Government%20Election.pdf ; Asia News Network https://asianews.network/gender-gap-in-bhutans-political-representation-continues-to-widen/ ; International IDEA https://www.idea.int/news/women-leading-way-preparing-bhutans-2027-local-government-elections"],
 stem="""Article 22 of the Constitution states that "power and authority shall be decentralized and devolved to elected local governments to facilitate the direct participation of the people in the development and management of their own social, economic and environmental well-being."

a) Local government elections were expected soon after the first parliamentary elections of 2008, but the first local government elections under the Constitution were held only in 2011. Explain the main reasons for this delay and what it teaches about building new democratic institutions. (10 marks)

b) Women remain a small minority of elected local leaders (gups, mangmis and tshogpas) in Bhutan. Discuss the reasons for their low representation and suggest measures to increase it. (10 marks)""",
 key_points=[("a) Legal framework first: a new Local Government Act had to be passed by the new Parliament (enacted 2009) and made consistent with the Constitution; questions on its constitutionality and amendments took time", 4),
             ("a) Demarcation and delimitation: thromde (municipal) boundaries and the classification of towns had to be settled; gewog/ chiwog demarcation for constituencies", 3),
             ("a) Preparation and lessons: rules, voter registration and civic education by the ECB; lesson - institutions need a sound legal base, consultation and careful sequencing, even at the cost of delay", 3),
             ("b) Reasons: traditional gender roles and household/ farm workload, lower education and literacy among older rural women, lack of confidence and experience, family and community attitudes, functional literacy test and eligibility rules, few role models", 5),
             ("b) Measures: awareness and civic education, leadership and capacity training for women (e.g. by NCWC and civil society), family and community support, mentoring by elected women, flexible support (childcare), media role models; debate on quotas/ reserved seats; a reasoned view", 5)],
 model="""a) The 2008 parliamentary elections were followed by a long gap before the first local government (LG) elections under the Constitution, which were held in stages in 2011. The main reasons were:
1. Legal framework: the new Parliament first had to pass a Local Government Act that matched the Constitution. The Local Government Act of Bhutan was enacted in September 2009, and questions about whether some of its provisions were consistent with the Constitution, raised by the Election Commission and others, had to be resolved and amended.
2. Demarcation: the boundaries of thromdes (towns) and the classification of towns had to be decided, and gewogs and chiwogs had to be delimited as constituencies. Disputes with landowners and local communities slowed this.
3. Preparation: the Election Commission needed rules, voter rolls and civic education for elections that, for the first time, had to be fully non-party.
Lesson: new democratic institutions need a clear legal basis, consultation and careful sequencing. A delay is better than elections held on a weak or unconstitutional foundation, though long delays also leave local bodies without elected mandates and should be kept short.

b) Women hold only a small share of elected local posts: about 7.6 percent in 2011, rising to about 11 percent in 2016 and around 12 percent in 2021.
Reasons:
1. Traditional roles: women carry most of the household, childcare and farm work, leaving little time for public office.
2. Education and confidence: many older rural women have less formal education; some lack confidence to speak in public or contest against men.
3. Attitudes: families and communities often see leadership as a male role and may not encourage women to stand.
4. Eligibility and experience: rules such as the functional literacy and skills test, and the lack of earlier experience in public roles, keep some women out.
5. Few role models and weak networks of support.
Measures:
1. Civic education to change attitudes in families and communities, using the media and schools.
2. Leadership and capacity training for potential women candidates, as done by the National Commission for Women and Children and civil society groups.
3. Mentoring by women already in office and recognition of their work as role models.
4. Practical support such as childcare and shared household work so that women can serve.
5. Debate on temporary special measures such as reserved seats; many argue for building capacity first, but a quota could speed up change.
My view: greater women's participation will make local government more representative of the people it serves, so these measures deserve priority."""),

dict(key="A2", real=True, type=A, topic="Transition to democracy",
 issues=["Re-laid out: printed 5 + 7.5 + 7.5. Part b) (democratic and political reforms of the Fourth King before 2008) is left out as a repeat of BCSE 2023 Part A (home-grown democracy nurtured by the Monarchs) and BCSE 2018 Part A a) (milestones of decentralisation); part a) is re-marked 5 -> 10 and part c) is loaded as b), re-marked 7.5 -> 10.",
         "Editor: a) summarises the King's reasons from secondary accounts (draft Constitution published March 2005, consultations in all 20 dzongkhags; the people's concern that it was too early). Sources: Druk Asia https://drukasia.com/bhutan/modern-history ; Journal of Bhutan Studies 37 https://www.bhutanstudies.org.bt/publicationFiles/JBS/JBS%2037%20/04%20Causes%20and%20Conditions%20of%20Bhutan%E2%80%99s%20Democratic%20Transition.pdf"],
 stem="""With the launching of party politics in March 2008, Bhutan became the world's youngest democracy. One of the interesting aspects about Bhutan's political transition is that it represents a royal directive by the monarchy rather than a proposed change by the public. Many Bhutanese were caught in disbelief and grief and pleaded to His Majesty the Fourth Druk Gyalpo to revert his decisions to introduce democracy. But His Majesty the King insisted on introducing democracy.

a) Discuss the reasons that His Majesty the Fourth Druk Gyalpo offered in favour of introducing democracy. (10 marks)

b) In your opinion, what are some potential challenges for the future of democracy in Bhutan? Discuss at least three challenges. (10 marks)""",
 key_points=[("a) The nation's future should not depend on one person who comes to the throne by birth; a system is needed that works whatever the qualities of a future monarch", 3),
             ("a) Best to introduce democracy while the country is peaceful, stable and secure, by choice, rather than under pressure or in crisis", 3),
             ("a) People must take responsibility for their own future; participation and accountability; a political system for a small country's security and sovereignty in a changing world", 2),
             ("a) Context: drafting from 2001, draft published 2005 and consulted in all 20 dzongkhags; people's concern that it was too early; the monarchy keeps a role (Constitution)", 2),
             ("b) Challenge 1 explained, e.g. divisive party politics and regionalism straining unity and the Tsa-Wa-Sum", 3.5),
             ("b) Challenge 2 explained, e.g. voter apathy/ low turnout, weak civic awareness, few parties and party financing, small pool of candidates", 3.5),
             ("b) Challenge 3 explained, e.g. corruption and nepotism, misinformation, economic challenges (youth unemployment, debt) testing public trust; reasoned conclusion", 3)],
 model="""a) When the people pleaded with His Majesty not to introduce democracy, the King explained his reasons in many meetings during the consultations on the draft Constitution (published in March 2005 and discussed in all 20 dzongkhags):
1. The future of the nation should not depend on one person. A king comes to the throne by birth, not by merit; the country could one day have a ruler who is not capable or who does not act in the people's interest. A democratic system with checks and balances protects the nation whatever happens.
2. The right time is when the country is at peace. It is wiser to introduce democracy calmly and by choice, when the country is stable, secure and the monarchy enjoys the people's trust, than to have it forced on the nation through conflict or crisis, as in many other countries.
3. The people must own their future. In a democracy the people choose their leaders and hold them accountable, so they share responsibility for the nation's progress, security and sovereignty.
4. A small country in a changing world needs a strong, legitimate political system supported by all its citizens to protect its sovereignty and identity.
His Majesty also ensured that the monarchy would continue as the Head of State and a symbol of unity within a democratic constitutional monarchy.

b) Potential challenges:
1. Divisive politics: party competition in small, close-knit communities can create divisions between families, villages and regions, and regionalism could weaken national unity and the bond of the Tsa-Wa-Sum.
2. Participation: low voter turnout, especially among people living away from their constituency, limited civic awareness, and a small pool of capable candidates and parties weaken democracy. Party financing is difficult in a small economy.
3. Integrity: corruption, nepotism and misuse of public resources could erode public trust; independent bodies like the ACC and Royal Audit Authority must remain strong.
4. Misinformation: social media can spread rumours and personal attacks during elections.
5. Delivery: if elected governments cannot address youth unemployment, debt and migration, people may lose faith in democracy.
Conclusion: these challenges can be met through civic education, strong independent institutions, a responsible media and citizens who see democracy, as His Majesty the King has said, as a responsibility rather than a gift."""),

dict(key="A5", real=True, type=A, topic="Religion and politics",
 issues=["Kept: Article 3(3) (religion above politics); BCSE 2016 Part A a) asks about Article 3(2) (the Druk Gyalpo as protector of all religions). Source: Constitution of Bhutan 2008 https://www.constituteproject.org/constitution/Bhutan_2008.pdf"],
 stem=""""Religious institutions and personalities shall remain above politics." (Clause 3 of Article 3 of the Constitution). In your opinion, what rationale must be behind this clause? Explain. (20 marks)""",
 key_points=[("Context: Article 3 - Buddhism the spiritual heritage; religious institutions promote it while keeping religion separate from politics; Druk Gyalpo protector of all religions; history of the dual system (chhoesi) replaced by a secular democratic state", 4),
             ("Protecting the sanctity and respect of religion: monks and lamas serve all people; partisan politics would drag them into rivalry and lower their standing", 4),
             ("Unity and harmony: religious leaders have great influence; using it for parties would divide communities and could set faith against faith or followers against each other", 4),
             ("Free and fair elections: prevents use of religious authority, blessings or fear to sway voters; voters decide freely; equality of all religions and citizens", 4),
             ("Separation of roles: religion guides values (spiritual heritage, GNH) while elected leaders govern and are accountable; own view and conclusion", 4)],
 model="""Article 3 of the Constitution recognises Buddhism as the spiritual heritage of Bhutan, makes religious institutions and personalities responsible for promoting that heritage while ensuring that religion remains separate from politics, and declares that they shall remain above politics. In practice this has been applied so that monks and other religious personalities do not take part in party politics or elections. The reasons behind the clause include:

1. Respect for religion: Bhutanese deeply revere the Zhung Dratshang, lamas and monks. Their role is to serve the spiritual needs of everyone, whatever their political views. If they joined party competition, they would become rivals in a contest that has winners and losers, and the respect and trust they enjoy would suffer.

2. National unity and harmony: religious figures have great influence over their followers. If they supported parties, communities could split along religious or sectarian lines, or followers of one lama could be set against followers of another. In a small country, unity is vital for security and sovereignty.

3. Free and fair elections: voters must choose freely. Religious authority could be used to pressure or frighten voters - for example by suggesting that voting a certain way brings merit or misfortune. Keeping religion above politics protects the voter's free choice and the equality of all citizens and all faiths.

4. Separation of roles: in the past, the dual system (chhoesi) combined religious and secular authority. Bhutan's modern democracy keeps religion as the source of values - compassion, GNH, cultural identity - while elected leaders govern and are held accountable through elections. Each institution is stronger when it stays in its own role.

5. Protection of religion from politics: political quarrels, scandals and the need to compromise could damage the image and independence of religious institutions; staying above politics protects them.

Conclusion: the clause does not mean religion is unimportant. It places religion above the competition of politics, so that it can remain a unifying force and a moral guide for the whole nation, while democracy works freely and fairly."""),

dict(key="B6", real=True, type=B, topic="Public finance and self-reliance",
 issues=["Kept: BCSE 2011 Part B Q5 a) asks for revenue options to reduce donor dependence and BCSE 2012 Part B Q2 b) how far Bhutan has moved to self-reliance; this question asks for the definitions under Article 14(6) and for both the revenue and the spending side. Printed marks 5 + 15 kept. Source: Constitution of Bhutan 2008 https://www.constituteproject.org/constitution/Bhutan_2008.pdf"],
 stem="""Article 14, clause 6 of the Constitution of the Kingdom of Bhutan states that "The Government shall ensure that the cost of recurrent expenditures is met from the internal resources of the country".

a) What do you understand by the terms 'recurrent' (expenditure) and 'internal resources'? State three different types of recurrent expenditures. (5 marks)

b) In your opinion, what should the Royal Government of Bhutan do to maintain the recurrent expenditures at par with or below the available internal resources? (15 marks)""",
 key_points=[("a) Recurrent expenditure: regular, day-to-day spending to run government that creates no lasting asset, repeated every year (as against capital expenditure on roads, buildings)", 1.5),
             ("a) Internal resources: the country's own domestic revenue - tax (income taxes, sales tax/ GST, excise, customs) and non-tax (dividends, hydropower profits and royalties, fees) - excluding grants and borrowing", 1.5),
             ("a) Any three types: pay and allowances, travel, operations and maintenance, utilities and supplies, interest payments, current grants/ subsidies, retirement benefits", 2),
             ("b) Raise revenue: widen the tax base and reform taxes, better collection and fewer exemptions, hydropower and SOE dividends, tourism and resource revenues", 5),
             ("b) Control recurrent spending: right-size the civil service and agencies, control allowances, travel and vehicles, efficient procurement, digital services, review subsidies, maintenance planning, avoid recurrent costs from new projects", 6),
             ("b) Grow the economy and plan: private sector and jobs to enlarge the base, debt management (interest is recurrent), medium-term fiscal framework, fiscal rules and monitoring; reasoned conclusion", 4)],
 model="""a) Recurrent expenditure is the regular, day-to-day spending needed to run the government and its services, repeated every year and not creating a lasting asset - unlike capital expenditure on roads, buildings and hydropower plants. Internal resources are the revenues the country raises itself: tax revenue (corporate and business income tax, personal income tax, sales tax or GST, excise and customs duties) and non-tax revenue (dividends and profits of state-owned enterprises and hydropower, royalties, fees and charges). Grants and loans are external resources.
Three types of recurrent expenditure: (1) pay and allowances of civil servants; (2) operation and maintenance, travel, utilities and office supplies; (3) interest payments on public debt (others: current grants and subsidies, retirement benefits).

b) The Constitution requires recurrent costs to be met from our own revenue so that day-to-day government does not depend on donors. To keep recurrent spending at or below internal resources, the Government should:
Raise internal resources:
1. Widen the tax base and reform taxes - a broad consumption tax, fewer exemptions, stronger tax administration and digital systems to cut evasion.
2. Complete hydropower projects on time and improve the efficiency of state-owned enterprises so that they pay more dividends and taxes.
3. Earn more from high value tourism and from mining and other natural resources managed sustainably.
4. Support the private sector, cottage and small industries and exports so that incomes, jobs and the tax base grow.
Control recurrent spending:
1. Keep the civil service lean and productive; avoid creating new agencies and posts without need; merge overlapping bodies.
2. Control allowances, travel, vehicles, meetings and workshops; set clear expenditure ceilings for each agency.
3. Use transparent, competitive procurement and digital services to reduce running costs.
4. Review and target subsidies to those who need them.
5. Before approving any capital project, estimate the recurrent cost it will create (staff, maintenance) and budget for it.
6. Manage debt prudently, since interest payments are recurrent expenditure.
Planning and discipline: use a medium-term fiscal framework, fiscal rules and regular monitoring by the Ministry of Finance and Parliament.
Conclusion: a combination of more domestic revenue and disciplined recurrent spending will keep Bhutan within its constitutional rule and move it towards self-reliance."""),

dict(key="B8", real=True, type=B, topic="Regional cooperation: SAARC Development Fund",
 issues=["Kept: BCSE 2018 Part B asks about the BBIN MVA, not the SDF. Dated stem kept as history (the Prime Minister's remark at the opening of the SDF Secretariat during the 16th SAARC Summit, Thimphu, 28 April 2010). Editor: no capital figure is given because sources conflict. Sources: SDF history (Zenodo) https://zenodo.org/records/8118477/files/History-SAARC-Development-Fund.pdf ; ADB, SAARC overview https://www.adb.org/who-we-are/partners/saarc/overview"],
 stem=""""The important role of SAARC Development Fund (SDF) is building a strong and dynamic SAARC through poverty alleviation and promotion of economic integration among our countries," said the Honourable Prime Minister of Bhutan during the opening of the SDF at the 16th SAARC Summit held in Thimphu.

a) Briefly outline the formation and functions of the SDF. (10 marks)

b) How does the SDF help the member countries in building a strong and dynamic economy through poverty alleviation and economic integration? (10 marks)""",
 key_points=[("a) Formation: earlier SAARC funds (SAARC Fund for Regional Projects and SAARC Regional Fund) merged into the South Asian Development Fund (1996); 13th Summit, Dhaka (2005) decided to reconstitute it as the SDF; Charter signed at the 15th Summit, Colombo (August 2008); Secretariat in Thimphu inaugurated at the 16th Summit (28 April 2010)", 4),
             ("a) Governance: Governing Council of the Finance Ministers of member states; Board of Directors; CEO and Secretariat in Thimphu; funded by contributions of member states (India the largest)", 3),
             ("a) Functions: umbrella financing mechanism for SAARC regional/ sub-regional projects through three windows - Social (poverty alleviation, health, education, women and children), Economic, Infrastructure (energy, transport, telecommunications, environment, tourism)", 3),
             ("b) Poverty alleviation: social window projects in member states - livelihoods, health, education, women's empowerment, rural communities; finance for small enterprises", 4),
             ("b) Economic integration: infrastructure and economic window projects that link countries (energy, transport, trade facilitation), regional value chains, cross-border projects; complements SAFTA", 4),
             ("b) Benefits for Bhutan and limits: Secretariat in Thimphu, projects in Bhutan; limited size of fund and slow SAARC cooperation; reasoned view", 2)],
 model="""a) Formation: SAARC first set up the SAARC Fund for Regional Projects and the SAARC Regional Fund. In 1996 these were merged into the South Asian Development Fund. At the 13th SAARC Summit in Dhaka in November 2005 the leaders decided to reconstitute it as the SAARC Development Fund (SDF), an umbrella financing mechanism for SAARC projects. The SDF Charter was signed at the 15th Summit in Colombo in August 2008, and the SDF Secretariat was inaugurated in Thimphu on 28 April 2010 during the 16th SAARC Summit hosted by Bhutan.
Governance: the SDF is governed by a Governing Council of the Finance Ministers of the member states, with a Board of Directors and a Chief Executive Officer heading the Secretariat in Thimphu. It is financed mainly by contributions of member states, with India the largest contributor.
Functions: the SDF finances regional and sub-regional projects through three windows: (1) the Social Window - poverty alleviation, health, education, women and children, and community development; (2) the Economic Window - productive sectors, trade and small and medium enterprises; (3) the Infrastructure Window - energy, power, transport, telecommunications, environment and tourism.

b) How the SDF helps:
Poverty alleviation:
1. Social window projects support livelihoods, skills, health, education and the empowerment of women in poor communities of all member states.
2. Finance for small and medium enterprises creates jobs and incomes.
3. Projects carried out in several countries at once spread good practices across the region.
Economic integration:
1. Infrastructure projects in energy, transport and telecommunications physically link member countries, lowering the cost of trade.
2. Support for trade, small enterprises and regional value chains helps countries benefit from regional agreements such as the South Asian Free Trade Area.
3. Cross-border projects - for example in power trade - build interdependence and trust.
A stronger, integrated regional economy makes each member, especially small landlocked states like Bhutan, less vulnerable and more competitive. Bhutan also gains from hosting the Secretariat.
Limits: the fund is small compared with the region's needs, and progress depends on political cooperation within SAARC, which has often been slow. Even so, the SDF is a practical, South Asian-owned tool for poverty reduction and integration."""),

dict(key="B11", real=True, type=B, topic="Private sector development",
 issues=["Re-laid out: printed as a single part 'a)' of 20 marks (constraints and recommendations); split into a) constraints (10) and b) recommendations, with the outsourcing named in the stem (10). Kept: close to a NEW part in the 2012 module (constraints on industrial development), but this is the real RCSC question."],
 stem="""In any developed or developing economy, the private sector plays a vital role both in terms of development and employment generation. Outsourcing is one of the main avenues where the private sector can play an active role. It is being reported that the private sector in Bhutan is heavily constrained.

a) Identify the constraints faced by the private sector in Bhutan. (10 marks)

b) Offer your recommendations for the development of the private sector in Bhutan, including the role of outsourcing. (10 marks)""",
 key_points=[("a) Market and geography: small domestic market, landlocked, high transport costs, dependence on imports, competition from Indian firms", 2.5),
             ("a) Finance: limited access to credit, high collateral and interest, rupee shortages at times, small capital market", 2.5),
             ("a) Skills and labour: shortage of skilled and willing workers, reliance on foreign labour, preference of graduates for civil service jobs, weak entrepreneurial culture", 2.5),
             ("a) Business environment: licensing and approvals, regulations, land access, limited infrastructure and utilities, competition from state-owned enterprises and the government's large role", 2.5),
             ("b) Business environment and finance: simplify rules and online services, access to land, credit guarantee/ priority sector lending, venture and SME finance, stable rupee reserves", 3.5),
             ("b) Skills and enterprise: TVET and entrepreneurship training, incubation, start-up support, changing attitudes to private jobs, social protection for private workers", 3),
             ("b) Outsourcing and partnerships: government outsources services (maintenance, cleaning, catering, IT, construction supervision) and uses PPPs; SOEs withdraw from areas the private sector can serve; export promotion and value chains", 3.5)],
 model="""a) Constraints on the private sector:
1. Small market and location: Bhutan's domestic market is small, the country is landlocked, and transport costs are high, so firms find it hard to reach economies of scale or compete with larger Indian firms.
2. Access to finance: loans require high collateral and carry high interest; small and new businesses struggle to get credit; at times, shortages of Indian rupees have restricted imports of inputs; the capital market is small.
3. Skills and labour: there is a shortage of skilled and semi-skilled workers willing to work in construction, manufacturing and services, so firms rely on foreign workers, while many graduates prefer secure government jobs. The culture of entrepreneurship and risk-taking is still weak.
4. Business environment: obtaining licences, approvals, land and utilities can take time; regulations may be complex; infrastructure such as industrial estates, roads and reliable logistics is limited.
5. Role of the state: the government and state-owned enterprises dominate many areas of the economy and sometimes compete directly with private firms.

b) Recommendations:
1. Improve the business environment: simplify licensing and approvals, provide online services, make land and industrial estates available, and keep policies stable and predictable.
2. Improve access to finance: credit guarantee schemes (such as the National Credit Guarantee Scheme of 2020), priority sector lending, SME and start-up finance, and prudent management of rupee reserves.
3. Build skills and enterprise: strengthen TVET, entrepreneurship training and business incubation; improve wages, working conditions and social protection in the private sector so that young people value private jobs.
4. Outsourcing: the government should outsource services that the private sector can provide efficiently - maintenance of buildings and roads, cleaning, catering, security, IT services, printing, construction supervision and consultancy - which creates business and jobs while reducing recurrent costs. Public-private partnerships can be used for larger projects.
5. Reduce crowding out: state-owned enterprises should withdraw from areas where private firms can operate and compete on equal terms.
6. Markets: promote exports and regional value chains (agro-processing, handicrafts, ICT services) and use trade agreements to reach larger markets.
With these steps, the private sector can become the engine of growth and employment, as the Economic Development Policy intends."""),

dict(key="B12", real=True, type=B, topic="Employment: career guidance and skills mismatch",
 issues=["Kept: BCSE 2012 Part B Q5 b) asks why skills levels are low; this question asks about career counselling, soft skills and ways to reduce the skills mismatch."],
 stem="""Career and counselling programmes must be strengthened to inform the youth on the labour market situation and help job seekers choose the necessary field of study. "Soft skills" - traits such as positive work ethics, good attitude, desire to learn and be trained, hard work, consistency and no job hopping - were in short supply among job seekers in Bhutan. Today Bhutanese employers look for personal responsibility, teamwork and multi-tasking, and it is often said that most Bhutanese job seekers do not live up to the expectations of employers.

a) How do career counselling programmes and soft skills help our job seekers get into the right kind of job, so that they can decide on their field of study and apply their skills? (10 marks)

b) The skills mismatch, a major concern in Bhutan, could be tackled with a more hands-on approach of combining formal education with work-based training. Briefly elaborate this statement by suggesting ways and means to reduce the skills mismatch in Bhutan. (10 marks)""",
 key_points=[("a) Career counselling: information on the labour market and growing sectors, matching interests and abilities with courses, realistic expectations, early guidance in schools, avoiding crowded fields", 4),
             ("a) Soft skills: work ethic, attitude, teamwork, communication, responsibility make job seekers employable and help them keep and grow in jobs; employers value them as much as degrees", 4),
             ("a) Link: right choice of study + soft skills = better job match, less unemployment and job hopping", 2),
             ("b) Meaning: skills mismatch - graduates' skills do not match jobs available; combining classroom learning with practical work (dual/ work-based learning)", 2),
             ("b) Ways: apprenticeships and internships, industry involvement in curricula, expanded and modernised TVET, on-the-job training schemes, employer partnerships", 5),
             ("b) Supporting measures: labour market information system, career guidance, recognition of skills/ certification, valuing blue-collar jobs, entrepreneurship and self-employment; reasoned conclusion", 3)],
 model="""a) Career counselling gives students and job seekers information about the labour market - which sectors are growing, which jobs are in short supply and which fields are already crowded - and helps them match their interests and abilities with the right course of study. Guidance should start in schools, before students choose streams and colleges, so that they do not all crowd into the same general degrees. It also helps job seekers form realistic expectations about pay and type of work and know where and how to apply.
Soft skills - a positive work ethic, good attitude, willingness to learn, hard work, reliability, teamwork, communication and responsibility - make a person employable. Employers often say that they can teach technical skills but not attitude. Job seekers with soft skills perform well in interviews, keep their jobs, grow in their careers and avoid frequent job hopping.
Together, the right choice of study and strong soft skills mean young people enter jobs that suit them and that the economy needs, reducing unemployment and the gap between employers' expectations and job seekers' behaviour.

b) The skills mismatch means that many graduates have qualifications that do not match the jobs available, while employers cannot find people with the practical skills they need, and many jobs are filled by foreign workers. Combining formal education with work-based training - learning in the classroom and practising in real workplaces - is a proven way to close the gap.
Ways and means:
1. Apprenticeships and internships: make supervised work placements part of TVET and college courses, with incentives for employers to take trainees.
2. Industry involvement: let employers help design curricula and assessment so that courses teach what workplaces need.
3. Strengthen TVET: modernise technical institutes, train instructors, and offer courses in construction, hospitality, ICT, agriculture and manufacturing.
4. On-the-job training schemes for unemployed graduates, run with the private sector and government agencies.
5. Labour market information: collect and publish data on skills in demand and guide students and training institutes accordingly.
6. Certification and recognition of skills, so that skilled workers earn respect and better pay.
7. Change attitudes: promote the dignity of blue-collar and private sector work, and support entrepreneurship and self-employment.
Conclusion: when education, training institutes and employers work together, young Bhutanese will leave school and college ready for real jobs."""),
]
