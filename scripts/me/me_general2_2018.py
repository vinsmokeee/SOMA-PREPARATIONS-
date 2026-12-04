"""ME General Paper II (English Language and General Knowledge), BCSE 2018 - real questions (PDF sent by the founder;
exam held 6 October 2018, 9 pages, all present). Same layout as the latest (2025) paper: Section A case study 4 x 10,
Section B any 2 of 4 x 10, Section C any 2 of 4 x 10, Section D 20 MCQ x 1 - so no marks were changed (no re-layout
needed). Joins the 2025 bank (pattern from me_general2_2025.py). No question repeats one already in the bank (stems
checked against the live database and the newer 2019-2025 modules).

Replaced by new questions of the same kind (marked new; facts checked on the web, sources in each item's issues note):
- Section C Q2 (whether a party "coming into power in 2018" can address equal happiness, opportunity and fairness - out of
  date) -> C2n, the same three questions asked of any elected government.
- Section C Q3 (LDC graduation "in the next three years" - out of date: Bhutan graduated on 13 December 2023) -> C3n,
  observations after graduation.
- Section D Q5 ("the latest literacy rate" - changes) -> N1, the PHCB 2017 literacy rate, with the year in the stem.
- Section D Q8 (voter disqualification - flawed: living abroad does not by itself disqualify a voter, so the keyed answer
  is not a legal disqualification) -> N2, minimum voting age.
- Section D Q9 (qualifications of the Chief Election Commissioner - Claude could not confirm the exact list in the Election
  Act) -> N3, term of office of the Election Commission (Constitution Article 24).
- Section D Q13 (where Olekha is spoken - two correct options: Wangdue Phodrang and Trongsa) -> N4, Khengkha.
- Section D Q16 (citizenship of the author of 'Lajja' - unclear: Taslima Nasrin was born in East Pakistan, lives in India,
  holds a Swedish passport) -> N5, author of 'The God of Small Things'.
- Section D Q17 (UNESCO 'Prix Jules Verne' for a Doordarshan serial - the UNESCO link could not be confirmed) -> N6,
  UNESCO Kalinga Prize.
- Section D Q18 (OPEC members, 'all of the above' - out of date: Indonesia and Qatar have left OPEC) -> N7, OPEC
  headquarters.
- Section D Q19 (coins inscribed "This is the root of all evil" - could not be confirmed) -> N8, Ngultrum peg.
Kept, with checks: D6 (681,720 Bhutanese nationals, PHCB 2017 - NSB/Kuensel) and D7 (2.4% unemployment, PHCB 2017 -
Business Bhutan "Thimphu records highest unemployment rate"); both stems carry the census date.
Answers and marking guides were written by Claude: please check before publishing.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_general2_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]
CS, TOP, SUBJ, MCQ = "analytical", "long_answer", "descriptive", "mcq"

BATCH = "ME Paper II (General): BCSE 2018, batch 2"
GROUP_TAG = "2018b2"
PAPER = "me-general-2"
SUBJECT = "english-general-knowledge"
MIN_WORDS = 150
ADDS_TO_PAPER = True
SOURCE = {"title": "BCSE 2018 Main Examination, General category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}
G = "me-general-2-2018b2-a"

PASSAGE = """Read the article below and answer ALL FOUR questions that follow.

The Rest of the West (An excerpt from the book: Can Asians Think?)

Let me begin with two Arab proverbs. One says, "The man who speaks about the future lies even when he tells the truth." Another says, "For every glance behind us, we have to look twice to the future." These two Arab proverbs capture well that challenge I face in this lecture. I am going to address the future, not the past, and all discussions of the future are inherently perilous.

My thesis is relatively simple: that the 21st century will be fundamentally different from the 19th and 20th centuries. By the end of the century, we will return, in terms of the balance of civilizations, to the world we saw somewhere between AD 1000 and AD 1500. I don't know exactly when these great changes will manifest themselves clearly. I hope that they will emerge clearly in the next 25 years, while I have a chance to be around to witness them. But even if they do not happen in the next decade or so, I remain confident that great change will occur this century. I feel this deeply in my bones.

My underlying premise is that the West has played an unusually dominant role in world history for the past two centuries or more. Many history books have made this point. One such classic is The Rise of the West, by William H. McNeill. Another historian, J.M. Roberts, has this to say in his Triumph of the West:

It seems reasonable to expect agreement that the course of "modern" history ... has been increasingly dominated by first the Europeans and then the Western civilization which was its successor. By "dominated" I mean two things were going on. One was that the history of the rest of the globe was changed forever and irreversibly by the actions of the men of the West. The other was that it changed in a particular direction; it was overwhelmingly a matter of other cultures taking up Western ideas, goals and values, not the reverse.

So, to summarise world history crudely, for most of the past 200 years, Western populations have been subjects of world history while the rest of the world have been objects.

As a consequence of dominating the world for two centuries or more, the West has spun several layers of influence around the globe, which in one way or another perpetuate that domination. Curiously, most Western minds cannot see the layers of Western influence because they have spent most of their lives above these layers. Those who live under them know how extensive and deep they are, and those who, like me, have travelled from beneath the layers to climb over them can perhaps see both sides of the picture. And only this transition that I have made in my life has emboldened me to make the outrageous claims that I will make here.

A small personal anecdote may help explain what life was like under the layers. Forty-six years ago, when I went to school for the first time in Singapore, then a British colony, I once asked my classmate, Morgan, where he wanted to be when he grew up. He replied, "London, of course." I asked why. He replied, "Because in London the streets are paved with gold." This was how mighty and strong London appeared to be in our young minds. British colonial rule has long gone, but that removed only one layer of Western influence. Other layers remain.

The main conclusion I wish to draw is that sometime in the 21st century, we will see what I will call the "Rest of the West". There is a deliberate double entendre in my use of the word "Rest": to connote both passivity and remainder.

Having said that my subject will be the rest of the West, let me quickly add that I do not belong to the Western school of declinists. I do not foresee the decline and fall of Western civilisation for a long time more. But what is likely to end is its domination of the world. I see this as neither happy nor a sad conclusion. I have argued many times previously that for the past few centuries, the West has borne the primary burden of advancing human civilisation. The huge leaps in science and technology have resulted in huge increases in the standard and quality of life for much of mankind, as well as the significant new ideas in social and political philosophy that have generated revolutionary ideas of freedom and equality for all men, have all emerged from Western societies. Mankind today would have been in a sorry state if the West had not transformed itself into the most dynamic civilisation on earth. But since it has carried the burden of advancing mankind's fortunes for several centuries, perhaps it is time that we gave the West a rest.

At the same time, I would like to send a message of hope to the five-sixths of the world's population who live outside the West. If my thesis is proven correct, then the two centuries during which they have essentially been passengers on the bus will end. In this coming century, if they learn the lessons of history well, they may finally get the opportunity to be co-drivers of the global bus. And, to be honest, my reason for choosing this topic was precisely to send out this message of hope. Most living in the West do not appreciate or understand the feelings among many in the Third World that they are essentially second-class citizens of our globe. They need to believe that they too can become first-class citizens.

One key lesson of history is that change has never been easy or smooth. Often it has been difficult or turbulent. To capture some of the difficulties of the process of change, I am going to borrow the Hegelian/Marxist dialectical concept of change - that change takes place in a process of thesis, anti-thesis and synthesis. My thesis will be that even today the world continues to be dominated by the West. My anti-thesis will be about the forces bringing about the end of Western domination and my synthesis will be about the Rest of the West. The image I mentioned, of a world still covered by layers of Western influence, will describe my thesis. My anti-thesis will describe how these layers will retreat from the globe and my synthesis will, I hope, give a glimpse of the world to come when these layers retreat."""


def cs(key, n, q, kp, model):
    return dict(key=key, real=True, type=CS, marks=10, topic="Case study and comprehension", group=G, pos=n,
                stem=PASSAGE + "\n\n" + q, key_points=kp, model=model)


def mcq(key, topic, stem, opts, ans, exp):
    return dict(key=key, real=True, type=MCQ, topic=topic, stem=stem, opts=opts, ans="abcd".index(ans), exp=exp)


def nmcq(key, topic, stem, opts, ans, exp, src):
    return dict(key=key, new=True, type=MCQ, topic=topic, stem=stem, opts=opts, ans="abcd".index(ans), exp=exp,
                issues=["New question replacing an out-of-date or uncertain item of the 2018 paper. Source: " + src])


def top(key, topic, stem, kp, model):
    return dict(key=key, real=True, type=TOP, marks=10, topic=topic, stem=stem + " (10 marks)", key_points=kp, model=model)


def subj(key, topic, stem, kp, model):
    return dict(key=key, real=True, type=SUBJ, marks=10, topic=topic, stem=stem + " (10 marks)", key_points=kp, model=model)


Q = [
cs("A1", 1, """Question 1
According to the author, how will the 21st century be different from the 19th and 20th century? (10 marks)""",
   [("The 19th and 20th centuries: unusually dominant West; the West the 'subjects' of history and the rest 'objects'; other cultures took up Western ideas, goals and values; layers of Western influence (colonial example of Singapore/ London)", 4),
    ("The 21st century: Western domination (not Western civilisation) will end; return to the balance of civilisations of AD 1000-1500; the rest of the world become co-drivers of the 'global bus', first-class citizens - the 'Rest of the West'", 4),
    ("Clear contrast in own words, noting the author's caution (change uncertain in timing, turbulent; not a 'declinist' view)", 2)],
   """The author contrasts the last two centuries with the one now beginning.

In the 19th and 20th centuries the West played an "unusually dominant role" in world history. Quoting J.M. Roberts, he says the history of the rest of the globe was changed by the actions of Western men, and other cultures took up Western ideas, goals and values, not the reverse. Crudely put, Western peoples were the subjects of history and the rest of the world were its objects. This domination left layers of influence around the globe - colonial rule, as in his school days in British Singapore where a classmate believed London's streets were paved with gold, and other layers that remain even after colonialism ended. The non-Western five-sixths of humanity were "passengers on the bus".

The 21st century, he argues, will be fundamentally different. Western civilisation will not decline or fall, but its domination of the world will end. The balance of civilisations will return to something like the world of AD 1000-1500, when several civilisations stood side by side. The rest of the world, if they learn the lessons of history, will become "co-drivers of the global bus" and first-class citizens of the globe. He calls this the "Rest of the West": the West will rest after carrying the burden of advancing mankind, and it will be one part of the remainder of the world rather than its master.

He admits that the timing is uncertain and that such change is usually difficult and turbulent, but he is confident it will happen this century."""),
cs("A2", 2, """Question 2
"I have argued many times previously that for the past few centuries, the West has borne the primary burden of advancing human civilization".

How did the West bear the primary burden of advancing human civilization? What is the inference of the use of the phrase 'primary burden' in the sentence? (10 marks)""",
   [("How: huge leaps in science and technology that raised the standard and quality of life for much of mankind; new ideas in social and political philosophy - freedom and equality for all; the West became the most dynamic civilisation on earth", 5),
    ("Inference of 'primary burden': the West carried the main responsibility/ load (it was hard work, a duty, done largely alone); the rest contributed little in this period; implies it has earned a rest and others should now share the load - links to the pun 'give the West a rest'", 4),
    ("Answer in own words, both parts addressed", 1)],
   """How the West bore the burden: according to the author, almost all the major advances of the last few centuries came from Western societies. The huge leaps in science and technology - in medicine, industry, transport and communication - raised the standard and quality of life for much of mankind. Equally important, Western social and political philosophy produced revolutionary ideas of freedom and equality for all, which shaped democracy and human rights around the world. He goes as far as saying that mankind would be "in a sorry state" if the West had not made itself the most dynamic civilisation on earth.

Inference of "primary burden": a burden is a heavy load or duty. By calling it the "primary" burden, the author means that the West carried the main share of the work of moving humanity forward, while the rest of the world contributed relatively little during this period and mostly received the results. The phrase is generous to the West - it recognises effort and responsibility rather than only power - but it also prepares his argument. Anyone who has carried a heavy load for a long time deserves to put it down; so "perhaps it is time that we gave the West a rest". The phrase therefore implies that the other five-sixths of the world should now share the load and become co-drivers of human progress."""),
cs("A3", 3, """Question 3
Using cues from the last paragraph of the article, explain in your own words the terms, 'thesis', 'anti-thesis' and 'synthesis' with examples. (10 marks)""",
   [("Thesis: a starting idea or existing situation - in the article, the world still dominated by the West/ covered by layers of Western influence; with an example", 3),
    ("Anti-thesis: the opposing idea or force that challenges the thesis - forces ending Western domination, layers retreating (rise of Asia etc.); with an example", 3),
    ("Synthesis: the new situation that combines/ resolves the two - the 'Rest of the West', a balanced world where the West remains but no longer dominates; with an example", 3),
    ("Own words; notes it is the Hegelian/Marxist dialectic and that change is difficult/ turbulent", 1)],
   """The author borrows the dialectical idea of change (associated with Hegel and Marx): change happens when an existing idea meets its opposite and the conflict produces something new.

Thesis - the starting position or the way things are. In the article the thesis is that the world is still dominated by the West and covered by layers of Western influence. Example from everyday life: a village that has always farmed only by hand.

Anti-thesis - the opposite force or idea that challenges the thesis. In the article it is the set of forces bringing Western domination to an end, so that the layers of influence retreat - for example the economic rise of Asian countries and their growing confidence. Example: new machinery and young people who want faster, less tiring work challenge the old way of farming.

Synthesis - the new situation that comes out of the struggle and keeps something of both sides. In the article this is the "Rest of the West": a world in which the West remains strong but is one civilisation among equals, and the rest become co-drivers. Example: the village adopts power tillers while keeping traditional seed varieties and labour-sharing customs.

The synthesis then becomes a new thesis, and the process continues. The author uses the idea to show that change is rarely smooth; it comes through tension and is often turbulent."""),
cs("A4", 4, """Question 4
What is the significance of the Arab proverb: "The man who speaks about the future lies even when he tells the truth" in the essay? (10 marks)""",
   [("Meaning of the proverb: the future is unknown, so any prediction cannot be proved when it is made - even a forecast that later comes true is not 'truth' when spoken", 3),
    ("Significance in the essay: the author is about to predict the future (end of Western domination); he admits the risk ('all discussions of the future are inherently perilous'), shows humility, prepares the reader for 'outrageous claims' and admits he does not know when the changes will come", 4),
    ("Further significance: an Arab (non-Western) source opens an essay about non-Western civilisations; paired with the second proverb about looking twice to the future; engages the reader; effective opening", 3)],
   """The proverb means that no one can know the future. When someone speaks about what will happen, he cannot prove it at the moment he speaks; so even if his words later come true, they were only a guess, not knowledge, when he said them. In that sense he "lies even when he tells the truth".

Its significance in the essay:
1. It sets the tone. The author's whole lecture is a prediction - that Western domination will end in the 21st century. By quoting the proverb he openly admits that "all discussions of the future are inherently perilous" and that his thesis cannot be proven now.
2. It shows humility and builds trust. He later admits he does not know exactly when the great changes will appear and calls his own claims "outrageous". The proverb prepares the reader to judge his argument as a reasoned forecast rather than a certainty.
3. It is balanced by the second proverb - "For every glance behind us, we have to look twice to the future" - which says that despite the risk we must think about the future. Together they justify his attempt.
4. Choosing Arab proverbs, from a non-Western culture, to open an essay about the rise of the non-Western world is itself a hint of his theme: wisdom does not come only from the West.
5. As an opening device it catches the reader's attention."""),

top("B1", "Topical issues: local government", """In the 2018 State of the Nation report, the former prime minister of Bhutan reported that the local government was given more fiscal autonomy and decision making. In fact, every dzongkhag was provided Nu. 70 Million each year, which supported economic development projects and activities creating 8,200 jobs in the dzongkhags (Kuensel, June 29, 2018).

Discuss the advantages and disadvantages of giving both fiscal and decision-making autonomy to the local government in Bhutan.""",
 [("Advantages: decisions closer to the people and their real needs; faster delivery without waiting for central approval; local ownership and participation (Constitution Art. 22, Local Government Act); local jobs and enterprise; balanced regional development; builds local leadership and accountability to voters", 4),
  ("Disadvantages: limited capacity in planning, procurement and financial management; risk of misuse, corruption, favouritism and elite capture; scattered small projects and duplication; weak coordination with national priorities; populist spending before elections", 4),
  ("Balanced conclusion with safeguards (training, audits by RAA, ACC, transparency, clear guidelines, monitoring of results)", 2)],
 """Fiscal decentralisation means giving local governments their own budgets and the power to decide how to spend them. Bhutan's Constitution (Article 22) and the Local Government Act aim at this, and annual grants such as the Nu 70 million per dzongkhag mentioned in the report were meant to put it into practice.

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

Conclusion: the benefits outweigh the risks if autonomy comes with capacity building, clear guidelines, public disclosure of budgets, regular audits by the Royal Audit Authority and monitoring of results."""),
top("B2", "Topical issues: unemployment", """According to the Population and Housing Census of Bhutan (PHCB) 2017, while the unemployment rate in 19 districts has decreased in the last 13 years, in Thimphu's case, it increased from 5.4% in 2005 to 6% in 2017.

What factors contributed to the increase in the unemployment rate in Thimphu?""",
 [("Migration: rural-urban migration of youth and job seekers to the capital, where offices, colleges and services are concentrated; returnees and graduates register and wait there", 3),
  ("Labour market: limited private sector and few new jobs compared with the number of graduates; civil service saturated; mismatch of skills and jobs; preference for white-collar/ government work and reluctance to take blue-collar or rural jobs", 4),
  ("Other factors: rising education levels (more graduates who are 'unemployed while searching'), high cost of living, small industrial base, dependence on hydropower/ construction; conclusion", 3)],
 """Several factors explain why unemployment rose in Thimphu while it fell in most other dzongkhags.

1. Rural-urban migration: Thimphu is the capital and holds most ministries, corporations, colleges, banks and private firms. Young people from all over the country come to the city hoping for jobs, so the number of job seekers grows faster than the number of jobs.
2. Concentration of educated youth: graduates finish college and stay in Thimphu to prepare for the BCSE and other recruitment tests, attend interviews and register with the labour ministry. Many are counted as unemployed while they search.
3. Too few jobs: the private sector is small and the civil service cannot absorb everyone. Hydropower and construction create jobs mainly outside the city and many of them are taken by foreign workers.
4. Skills mismatch and job preferences: many graduates have general degrees while employers need technical skills. Many youth prefer secure, white-collar government jobs and are reluctant to take blue-collar, farm or private-sector work.
5. Cost of living and family support: young people can live with relatives while waiting for a "good" job instead of taking any job, so periods of unemployment become longer.

In rural districts, by contrast, most people are counted as employed in farming. To reduce urban unemployment Bhutan needs private-sector growth, technical and vocational training, support for start-ups, dignity of labour and development of other regions."""),
top("B3", "Topical issues: national policies", """The verbal battle on BBS between the political representatives seem rather farfetched especially with regard to certain policies and issues such as Bhutan's self-sufficiency and the reduction of the gap between the rich and the poor. If you were in the political set up that have these policies in the manifesto, why would you or wouldn't support such policies?""",
 [("A clear stand (support, oppose, or support with conditions) stated at the start", 1),
  ("Arguments on self-sufficiency: food security, rupee shortage and import dependence, rural livelihoods, sovereignty; but small land holdings, terrain, wildlife damage, labour shortage, cost - realistic targets (import substitution in vegetables, eggs, dairy)", 4),
  ("Arguments on narrowing the rich-poor gap: GNH and constitutional duty (Art. 9), social harmony; tools - progressive taxation, rural infrastructure, education and health, employment, land kidu; risk of populist promises without funding", 4),
  ("Conclusion: support only realistic, funded, measurable policies", 1)],
 """If I were in a party with these policies in its manifesto, I would support them - but only in a realistic, measurable form, not as slogans.

Self-sufficiency: Bhutan imports most of its rice, cooking oil, meat and many vegetables, mainly from India, which drains rupee reserves and makes us vulnerable when borders close or prices rise. Producing more of our own food would improve food security, create rural jobs and reduce dependence. However, full self-sufficiency is not realistic: arable land is less than three percent of the country, holdings are small and steep, wildlife destroys crops, and young people are leaving farms. I would therefore support targeted self-sufficiency - vegetables, eggs, dairy, some rice and maize - through irrigation, farm mechanisation, electric fencing, markets and minimum support prices.

Reducing the gap between rich and poor: this follows the Constitution (Article 9 asks the State to minimise inequalities of income) and the values of GNH. Large inequality causes resentment, crime and loss of social harmony. Practical tools include fair and progressive taxation, free education and health care, rural roads and electricity, skills training, support for small businesses and land kidu for the landless.

Why the debates seem far-fetched: parties often promise results without saying how they will pay for them or measure progress. I would insist that every such promise in our manifesto has a cost, a funding source and a time-bound target, so that voters can hold us accountable."""),
top("B4", "Topical issues: global risks and disasters", """Extreme weather events and natural disasters are the likeliest global risks to occur in 2018, according to experts surveyed by the World Economic Forum. Almost 1,000 global experts and decision-makers were surveyed on their views on the most significant risks that face the world. The risks ranged from the diverse categories of economic, environmental, geopolitical, societal and technological. (Published 4:11 AM ET Wed, 17 Jan 2018 Updated 12:20 PM ET Thu, 18 Jan 2018, https://www.cnbc.com/2018/01/17/world-entering-critical-period-of-intensified-risks-in-2018-wef-says.html)

Which of the global risks cited by the experts surveyed by WEF pose a threat to Bhutan too? Do you think Bhutan is prepared to face such a threat?""",
 [("Risks relevant to Bhutan: extreme weather and climate change (floods, flash floods, landslides, glacial lake outburst floods, windstorms, forest fires, drought), earthquakes; economic risks (debt, dependence on hydropower/ imports); cyber attacks; pandemics", 4),
  ("Preparedness - strengths: Disaster Management Act 2013 and Department of Disaster Management, dzongkhag disaster plans, GLOF early warning systems and lowering of Thorthormi lake, De-suung volunteers, building codes, Hydromet services", 3),
  ("Gaps and stand: limited funds and equipment, weak enforcement of building codes, unplanned construction near rivers, rural remoteness, low public awareness; suggestions and conclusion", 3)],
 """Of the global risks listed by the WEF experts, environmental risks are the most serious for Bhutan.

Risks that threaten Bhutan:
1. Extreme weather and climate change: heavy monsoon rains cause floods, flash floods and landslides that cut roads and damage homes and farms; warmer temperatures melt glaciers and raise the danger of glacial lake outburst floods (GLOFs) along the Punatsangchhu and other rivers; dry winters bring forest fires and water shortages.
2. Natural disasters: Bhutan lies in a seismic zone (the 2009 and 2011 earthquakes damaged many buildings and dzongs).
3. Economic risks: dependence on hydropower and imports and a high debt level make the economy vulnerable to shocks.
4. Technological and societal risks: cyber attacks on growing online services, and pandemics, as COVID-19 later showed.

Is Bhutan prepared? Partly. Strengths include the Disaster Management Act 2013 and a Department of Disaster Management, disaster plans in dzongkhags and schools, GLOF early warning systems and the artificial lowering of Thorthormi lake, the National Center for Hydrology and Meteorology, building codes, and trained De-suung volunteers who respond quickly.

Weaknesses remain: limited money, equipment and specialists; construction on river banks and unstable slopes; weak enforcement of building codes; scattered rural settlements that are hard to reach; and low public awareness.

Bhutan is better prepared than many developing countries, but it must invest more in risk mapping, early warning, resilient infrastructure, insurance and community drills."""),

subj("C1", "Subjective: GNH and social change", """On November 5, 2015, the then Prime Minister, Tshering Tobgay made this comment to The Straits Times, a Singapore newspaper: "People in Bhutan are getting happier as living standards improve, but social isolation is increasing in the remote kingdom that famously prioritises "gross national happiness" over wealth".

Do you agree or disagree with the prime minister's comment? Justify your stance.""",
 [("Clear stance (agree, disagree or partly agree)", 1),
  ("Evidence that people are getting happier with better living standards: roads, electricity, health, education, income, GNH survey results (GNH index rose between 2010 and 2015)", 4),
  ("Evidence of growing social isolation: urbanisation, nuclear families, elderly left in villages (gungtong), less community participation, screen time, youth problems; GNH survey showed declining community vitality/ sense of belonging", 4),
  ("Conclusion and suggestion", 1)],
 """I agree with the Prime Minister's comment.

Happiness rising with living standards: over the last decades, roads, electricity, mobile networks, clean water, schools and health centres have reached almost every gewog. Incomes have risen, life expectancy has increased and poverty has fallen. The national GNH surveys showed the overall GNH Index rising between 2010 and 2015, and more people were classed as happy. Better living standards remove daily hardships and give people time and security, which naturally supports wellbeing.

Growing social isolation: at the same time, development has changed how people live together. Young people migrate to towns and abroad, leaving the elderly alone in villages and creating empty houses (gungtong). Families in towns are smaller, neighbours are often strangers, and people spend more time with phones and television than with each other. Fewer people take part in community work, festivals and volunteering, and the GNH survey noted weakening community vitality and sense of belonging. Problems such as loneliness, depression, substance abuse and suicide among youth are signs of this isolation.

So the two trends exist side by side: material life is better, but social bonds are weaker. To keep happiness growing, Bhutan must strengthen community and family ties - through support for the elderly, community centres, youth programmes and balanced regional development - so that progress does not leave people alone."""),
dict(key="C2n", new=True, type=SUBJ, marks=10, topic="Subjective: governance and equity", stem="""A political leader once asked of the policies of an outgoing government: "Are they all equally happy? Do they have equal opportunities? Are the policies fair for all Bhutanese?"

In your opinion, what must any elected government in Bhutan do to be able to answer "yes" to these three questions? (10 marks)""",
     issues=["New question replacing Section C Question 2 of the 2018 paper (asked whether a party 'coming into power in 2018' could address the issues - out of date). Same three questions, asked of any government. Constitution Article 9 (State policy: GNH, minimise inequality): https://www.constituteproject.org/constitution/Bhutan_2008"],
     key_points=[("Equal happiness: GNH-based policies and screening, wellbeing beyond income (health, mental health, community, culture, environment), measuring through GNH surveys", 3),
                 ("Equal opportunities: quality education and skills everywhere, rural infrastructure, jobs and private sector, access to credit, support to women, persons with disabilities and remote communities", 3),
                 ("Fair policies: rule of law, transparent and merit-based decisions, consultation, fair distribution of resources between regions, anti-corruption; honest view that 'equal' happiness is an ideal", 3),
                 ("Personal opinion and conclusion", 1)],
     model="""The three questions go to the heart of Gross National Happiness. In my opinion no government can make every citizen equally happy, but it can create conditions in which every Bhutanese has a fair chance to be happy. To do that it must:

1. Make wellbeing the measure of success. Policies should be screened against GNH, and progress measured not only by GDP but by health, mental health, community vitality, culture and the environment, using regular GNH surveys. Services that affect wellbeing directly - free health care, care for the elderly, mental health support - must reach everyone.

2. Give equal opportunities. Quality education and skills training must be available in remote gewogs as well as in Thimphu; roads, internet and electricity must connect rural areas; the private sector must grow so that youth find jobs at home; credit and markets must be open to farmers and small businesses; and women, persons with disabilities and remote communities need targeted support.

3. Make policies fair. Decisions should follow the rule of law, be transparent, merit-based and free of favouritism and corruption. Budgets must be shared fairly between dzongkhags, and people should be consulted before major policies are made. Article 9 of the Constitution already asks the State to minimise inequalities of income and concentration of wealth.

If a government does these things and reports honestly on results, it can at least say that every Bhutanese has an equal chance - which is the realistic meaning of "equally happy"."""),
dict(key="C3n", new=True, type=SUBJ, marks=10, topic="Subjective: LDC graduation", stem="""Bhutan graduated from the United Nations' Least Developed Country (LDC) category on 13 December 2023. Some people feared that the graduation did not match the real socio-economic situation of the Kingdom.

What are your personal observations about Bhutan's graduation from the LDC status and the current socio-economic situation of the country? (10 marks)""",
     issues=["New question replacing Section C Question 3 of the 2018 paper (graduation 'in the next three years' - out of date). Source: UN-OHRLLS, 'Bhutan becomes seventh country to graduate out of Least Developed Country category', https://www.un.org/ohrlls/node/2710; UN DESA, 'Bhutan graduates from LDC status', https://www.un.org/development/desa/dpad/2023/bhutan-graduates-from-ldc-status"],
     key_points=[("Why Bhutan graduated: met income and human assets criteria (GNI per capita, health, education); 13th Five-Year Plan as smooth transition strategy; support measures continue to 2028", 3),
                 ("Concerns: loss of concessional aid, grants and trade preferences; economic vulnerability (hydropower dependence, small private sector, landlocked, climate risk); youth unemployment and emigration; rising debt", 4),
                 ("Opportunities and personal view: confidence and credit rating, investment, Gelephu Mindfulness City, diversification; balanced conclusion", 3)],
     model="""Bhutan became the seventh country to leave the LDC category, on 13 December 2023. This is a real achievement, but it also brings challenges.

Why Bhutan graduated: the UN uses three criteria - income, human assets and economic and environmental vulnerability. Bhutan has met the income and human assets thresholds for years: income per person rose with hydropower, and health and education indicators improved greatly (near-universal primary enrolment, falling child and maternal deaths). The 13th Five-Year Plan (2024-2029) serves as the smooth transition strategy, and some international support measures continue until 2028.

Concerns: many people feel the label "developing" hides real weaknesses. Bhutan remains highly vulnerable: it is landlocked, its economy depends on hydropower and imports, the private sector is small, and climate risks such as floods and GLOFs are high. Youth unemployment and the emigration of skilled people to Australia and elsewhere have increased. After graduation, Bhutan gradually loses some grants, cheap loans and trade preferences, while debt is already high.

Opportunities: graduation signals confidence to investors and partners, encourages self-reliance and can attract foreign investment, including through initiatives such as the Gelephu Mindfulness City. It also pushes the country to diversify into tourism, ICT, agriculture and manufacturing.

My observation is that graduation was deserved on paper, but the economy is not yet resilient. Its success will depend on creating jobs at home, diversifying the economy and managing debt carefully."""),
subj("C4", "Subjective: family and youth", """Single parenting has become almost a socially accepted phenomenon especially in urban Bhutan. The children brought up thus usually have trouble attending schools, adjusting to social norms and often get labelled as delinquent youth of the country. According to your own assessment of the country's development, what can the government do to address this issue?""",
 [("Causes and effects briefly: divorce, separation, abandonment, unplanned pregnancies, death; financial hardship, less supervision, emotional stress, stigma", 2),
  ("Government measures - support: child support enforcement (Marriage Act), financial help, affordable childcare/ day-care, housing, flexible work, maternity provisions; skills and jobs for single parents", 4),
  ("Government measures - children: school counsellors, scholarships/ free education, youth centres, mentoring, NCWC and CSOs (RENEW, Nazhoen Lamtoen), awareness against stigma, family life and sex education", 3),
  ("Conclusion (not all children of single parents are delinquent; family and community role)", 1)],
 """Single-parent families in towns result from divorce, separation, abandonment by one parent, unplanned pregnancies and the death of a spouse. Many single parents, mostly mothers, struggle with income, housing and childcare, so children may be left without supervision, feel stressed or ashamed, and sometimes fall into bad company. It is unfair, however, to label all such children as delinquent; many do very well with the right support.

What the government can do:
1. Enforce child support: make sure the absent parent pays the child support required under the Marriage Act, through quicker court procedures and deduction from salaries.
2. Financial and social support: targeted kidu or allowances for poor single parents, affordable housing, and free or subsidised day-care and after-school centres so parents can work.
3. Jobs and skills: skills training, flexible work arrangements and priority in employment programmes for single parents.
4. Support in schools: trained counsellors in every school, scholarships and free stationery and uniforms, and early identification of children who are absent or struggling.
5. Youth services: youth centres, sports, mentoring and volunteer programmes, working with the National Commission for Women and Children and CSOs such as RENEW and Nazhoen Lamtoen.
6. Prevention and awareness: family-life and sexuality education, pre-marriage counselling and public campaigns against stigma.

With such support, combined with the care of extended families and communities, children of single parents can grow up as responsible citizens."""),

mcq("D1", "General knowledge: words", "Which food item takes its name from the French for 'twice cooked'?", ["Cake", "Biscuit", "Chocolate", "Doughnut"], "b", "'Biscuit' comes from the Old French 'bescuit', from Latin 'bis coctus', meaning twice cooked."),
mcq("D2", "General knowledge: world capitals", "What is the capital of Vietnam?", ["Hanoi", "Da Nang", "Haiphong", "Ho Chi Minh"], "a", "Hanoi is the capital; Ho Chi Minh City is the largest city."),
mcq("D3", "General knowledge: inventions", "Who invented the first mobile phone?", ["Steve Jobs", "Arnele Harris", "Martin Cooper", "Lee Byung-chul"], "c", "Martin Cooper of Motorola made the first handheld mobile phone call in 1973."),
mcq("D4", "English: grammar", "What is the singular form of 'Indices'?", ["Indie", "Index", "Indic", "Indicant"], "b", "'Indices' (also 'indexes') is the plural of 'index'."),
mcq("D6", "General knowledge: Bhutan population", "As of 30 May 2017, Bhutan's population of the Bhutanese nationals is", ["681,553", "681,720", "735,553", "735,720"], "b", "The Population and Housing Census of Bhutan 2017 counted 735,553 people on 30 May 2017, of whom 681,720 were Bhutanese and 53,833 non-Bhutanese (NSB, PHCB 2017 National Report)."),
mcq("D7", "General knowledge: Bhutan economy", "According to the 2017 National Population and Housing Census of Bhutan, the unemployment rate in Bhutan is", ["5.4%", "4.1%", "3.1%", "2.4%"], "d", "PHCB 2017 counted 8,137 unemployed in a labour force of 340,236 - a rate of 2.4% (Thimphu had the highest, 6%)."),
mcq("D10", "General knowledge: words", "Name the person after whom the month July is named.", ["Julie Andrews", "Juliet Jones", "Julius Caesar", "Julian Moore"], "c", "July was renamed in honour of Julius Caesar, who was born in that month."),
mcq("D11", "General knowledge: numbers", "How many dozens are there in a gross?", ["3", "6", "9", "12"], "d", "A gross is 144, which is 12 dozen."),
mcq("D12", "General knowledge: measurement", "What quantity you would be measuring in cubic metres?", ["Perimeter", "Volume", "length", "Area"], "b", "Cubic metres measure volume; square metres measure area and metres measure length or perimeter."),
mcq("D14", "General knowledge: world economy", "The Asian financial crisis that started in 1997, started in Thailand and was known in Thailand as", ["The Tom Yum Goong Crisis", "The Great Thailand financial crisis", "The Great Thai Spillover", "The Tom Yum Financial Crisis"], "a", "In Thailand the 1997 crisis, which began with the collapse of the baht, was nicknamed the 'Tom Yum Goong crisis' after the spicy Thai soup."),
mcq("D15", "General knowledge: environment", "What was the theme of the 2018 World Earth Day?", ["No to Plastic", "End Plastic Pollution", "Save Mother Earth from Plastic", "Plastic Pollution: A Menace"], "b", "Earth Day 2018 (22 April) had the theme 'End Plastic Pollution' (Earth Day Network)."),
mcq("D20", "General knowledge: literature", "Who created the character \"Sancho Panza\"?", ["Shelley", "Kipling", "Cervantes", "George Eliot"], "c", "Sancho Panza is Don Quixote's squire in Miguel de Cervantes' novel 'Don Quixote'."),
# ---- new questions of the same kinds, replacing the real MCQs left out (written by Claude; check before publishing)
nmcq("N1", "General knowledge: Bhutan population", "According to the Population and Housing Census of Bhutan 2017, the literacy rate of Bhutan was", ["59.5%", "60.5%", "71.4%", "81.5%"], "c",
     "PHCB 2017 put literacy at 71.4%, up from 59.5% in the 2005 census.", "NSB, PHCB 2017 National Report, https://www.nsb.gov.bt/download/5006; BBS, 'Bhutan's population increases by 16% in the last 12 years', https://www.bbs.bt/news/?p=98571"),
nmcq("N2", "General knowledge: Constitution of Bhutan", "Under the Constitution of the Kingdom of Bhutan, the minimum age at which a citizen gets the right to vote is", ["16 years", "18 years", "21 years", "25 years"], "b",
     "Article 23 provides that every citizen who has attained eighteen years of age, is registered in the civil registry of the constituency for at least a year and is not otherwise disqualified, has the right to vote.", "Constitution of the Kingdom of Bhutan 2008, Article 23, https://www.constituteproject.org/constitution/Bhutan_2008"),
nmcq("N3", "General knowledge: Constitution of Bhutan", "The Chief Election Commissioner and the Election Commissioners of Bhutan hold office for", ["three years or until the age of 60, whichever is earlier", "five years or until the age of 60, whichever is earlier", "five years or until the age of 65, whichever is earlier", "seven years or until the age of 65, whichever is earlier"], "b",
     "Article 24(3) of the Constitution: a term of five years or until they attain the age of sixty years, whichever is earlier.", "Constitution of Bhutan Article 24(3), via International IDEA, https://www.idea.int/node/7085"),
nmcq("N4", "General knowledge: Bhutan languages", "Khengkha is mainly spoken in which dzongkhag of Bhutan?", ["Zhemgang", "Haa", "Gasa", "Samtse"], "a",
     "Khengkha is the language of Kheng, the region that today forms most of Zhemgang dzongkhag.", "Wikipedia, 'Kheng language', https://en.wikipedia.org/wiki/Kheng_language"),
nmcq("N5", "General knowledge: books", "Who wrote the novel 'The God of Small Things'?", ["Kiran Desai", "Arundhati Roy", "Jhumpa Lahiri", "Taslima Nasrin"], "b",
     "Arundhati Roy's 'The God of Small Things' won the Booker Prize in 1997.", "The Booker Prizes, 'The God of Small Things', https://thebookerprizes.com/the-booker-library/books/the-god-of-small-things"),
nmcq("N6", "General knowledge: awards", "The Kalinga Prize for the popularisation of science is awarded by", ["UNESCO", "UNICEF", "the World Health Organization", "the Nobel Foundation"], "a",
     "UNESCO has awarded the Kalinga Prize since 1952 (first winner Louis de Broglie), from a donation by Biju Patnaik of the Kalinga Foundation Trust, Odisha, India.", "UNESCO, 'Kalinga Prize for the Popularization of Science', https://en.unesco.org/prizes/kalinga; Wikipedia, 'Kalinga Prize', https://en.wikipedia.org/wiki/Kalinga_Prize"),
nmcq("N7", "General knowledge: world organisations", "Where is the headquarters of the Organization of the Petroleum Exporting Countries (OPEC)?", ["Riyadh", "Geneva", "Vienna", "Baghdad"], "c",
     "OPEC was founded in Baghdad in 1960; its secretariat was in Geneva for five years and has been in Vienna, Austria, since September 1965.", "Britannica, 'OPEC', https://www.britannica.com/topic/OPEC; OPEC press release, https://www.opec.org/pr-detail/445-01-sep-2015.html"),
nmcq("N8", "General knowledge: Bhutan economy", "The Bhutanese Ngultrum is pegged at par (one to one) with", ["the US dollar", "the Indian rupee", "the Nepalese rupee", "the Chinese yuan"], "b",
     "Since it was introduced in 1974 the Ngultrum has been pegged at par with the Indian rupee.", "Royal Monetary Authority of Bhutan, https://www.rma.org.bt"),
]
