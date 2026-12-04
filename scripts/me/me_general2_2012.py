"""ME General Paper II (English Language and General Knowledge), BCSE 2012 - real questions (PDF sent by the founder;
exam held 13 October 2012; cover sheet + 10 pages, all present). The PDF is a scan with no text layer: every real item was
typed from the page images and carries the note "Typed from a scan - compare with the RCSC PDF." Same layout as the
latest (2025) paper: Section A case study 4 x 10, Section B any 2 of 4 x 10, Section C any 2 of 4 x 10, Section D 20 MCQ
x 1 - so no marks were changed (no re-layout needed). Joins the 2025 bank (pattern from me_general2_2025.py). Stems
checked against the live database and me_general2_2013.py.

Repeats (left out; the live question or the 2013 question keeps the appearance):
('me-general-2', 'The participation of women in politics is still negligible in Bhutan.%', 2012, 'General Paper II 2012 Section B Q1')
('me-general-2', 'The International Day of Democracy is observed on:', 2012, 'General Paper II 2012 Section D Q5')
('me-general-2', 'Who is Ngawang Pem?', 2012, 'General Paper II 2012 Section D Q10')
(B1 - name the KCD Productions campaign "La, Aum Lyonchhen" and its benefits for women in politics - has the same theme
as 2013 Section C Q1, encouraging women in politics; D10 - first woman Dzongdag - asks the same fact as the live
'Who is Ngawang Pem?'.)

Replaced by new questions of the same kind (marked new; facts checked on the web, sources in each item's issues note):
- Section C Q1 (comment on the Tobacco Control Act 2010 ban on sale and purchase - out of date: the Tobacco Control
  (Amendment) Act 2021 lifted the sales ban) -> C1n, the 2021 change.
- Section D Q1 (most gold medals at London 2012 - flawed: Michael Phelps and Missy Franklin both won four) -> N1, Phelps
  becoming the most decorated Olympian at London 2012.
- Section D Q12 (not a constitutional post - flawed: the Chief Justice of the High Court is also named in the
  Constitution, Article 21) -> N2, the Article that establishes the Anti-Corruption Commission.
- Section D Q16 (how many women "are there" in the National Assembly - out of date) -> N3, women elected in 2008.
- Section D Q17 (Ban Ki-moon "the present" Secretary General - out of date) -> N4, the same fact with his years.
Kept with checks: D3 (Liberation War Honour, 27 March 2012 - The Bhutanese); D9 (Council of Ministers 1968 - sources
also date the elected Lhengye Zhungtshog to 1999, which is not an option); D19 (14 May 2010 - Order of Queen Salote
Tupou III list); D20 ('Democracy Up-Close' written by Leki Dorji - Election Commission of Bhutan); D4 (Burj Khalifa still
the tallest in 2026; Jeddah Tower unfinished); C3 (Pedestrian Day was later cut back and lifted - noted in the answer).
Misprints corrected: 'Until today very member' -> every member; a garbled line about the Speaker and Chief Whip
(words dropped in the paper) restored as two officers; 'Tawakel Karman' -> Tawakkol Karman, 'Aung Sun Suu Kyi' -> Aung San
Suu Kyi, 'Dorris Lessing' -> Doris Lessing, 'Upclose' -> Up-Close, 'Centre fro' -> Centre for.
Answers and marking guides were written by Claude: please check before publishing.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_general2_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]
CS, TOP, SUBJ, MCQ = "analytical", "long_answer", "descriptive", "mcq"

BATCH = "ME Paper II (General): BCSE 2012, batch 2"
GROUP_TAG = "2012b2"
PAPER = "me-general-2"
SUBJECT = "english-general-knowledge"
MIN_WORDS = 150
ADDS_TO_PAPER = True
SOURCE = {"title": "BCSE 2012 Main Examination, General category, Paper II", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}
G = "me-general-2-2012b2-a"
SCAN = "Typed from a scan - compare with the RCSC PDF."

PASSAGE = """Read the article below and answer ALL FOUR questions that follow.

Buddhism and Politics (K. Sri Dhammananda)

The Buddha came from a warrior caste and was naturally brought into association with kings, princes and ministers. Despite His origin and association, He never resorted to the influence of political power to introduce His teaching, nor allowed His Teaching to be misused for gaining political power. But today, many politicians try to drag the Buddha's name into politics by introducing Him as a communist, capitalist, or even an imperialist. They have forgotten that the new political philosophy as we know it really developed in the West long after the Buddha's time. Those who try to make use of the good name of the Buddha for their own personal advantage must remember that the Buddha was the Supremely Enlightened One who had gone beyond all worldly concerns.

There is an inherent problem of trying to intermingle religion with politics. The basis of religion is morality, purity and faith, while that for politics is power. In the course of history, religion has often been used to give legitimacy to those in power and their exercise of that power. Religion was used to justify wars and conquests, persecutions, atrocities, rebellions, destruction of works of art and culture. When religion is used to pander to political whims, it has to forego its high moral ideals and become debased by worldly political demands.

The thrust of the Buddha Dharma is not directed to the creation of new political institutions and establishing political arrangements. Basically, it seeks to approach the problems of society by reforming the individuals constituting that society and by suggesting some general principles, through which the society can be guided towards greater humanism, improved welfare of its members, and more equitable sharing of resources.

There is a limit to the extent to which a political system can safeguard the happiness and prosperity of its people. No political system, no matter how ideal it may appear to be, can bring about peace and happiness as long as the people in the system are dominated by greed, hatred and delusion. In addition, no matter what political system is adopted, there are certain universal factors which the members of that society will have to experience: the effects of good and bad karma, the lack of real satisfaction or everlasting happiness in the world characterized by dukkha (un-satisfactoriness), anicca (impermanence), and anatta (egoless-ness). To the Buddhist, nowhere in Samsara is there real freedom, not even in the heavens or the world of Brahma.

Although a good and just political system which guarantees basic human rights and contains checks and balances to the use of power is an important condition for a happy society, people should not fritter away their time by endlessly searching for the ultimate political system where men can be completely free, because complete freedom cannot be found in any system but only in minds which are free. To be free, people will have to look within their own minds and work towards freeing themselves from the chains of ignorance and craving. Freedom in the truest sense is only possible when a person uses Dharma to develop his character through good speech and action and to train his mind so as to expand his mental potential and achieve his ultimate aim of enlightenment.

While recognizing the usefulness of separating religion from politics and the limitations of political systems in bringing about peace and happiness, there are several aspects of the Buddha's teaching, which have close correspondence to the political arrangements of the present day. Firstly, the Buddha spoke about the equality of all human beings long before the western societies talked about Democracy & Human Rights, and that classes and castes are artificial barriers erected by society. The only classification of human beings, according to the Buddha, is based on the quality of their moral conduct. Secondly, the Buddha encouraged the spirit of social co-operation and active participation in society. This spirit is actively promoted in the political process of modern societies. Thirdly, since no one was appointed as the Buddha's successor, the members of the Order were to be guided by the Dharma and Vinaya, or in short, the Rule of Law. Until today every member of the Sangha is to abide by the Rule of Law which governs and guides their conduct.

Fourthly, the Buddha encouraged the spirit of consultation and the democratic process. This is shown within the community of the Order in which all members have the right to decide on matters of general concern. When a serious question arose demanding attention, the issues were put before the monks and discussed in a manner similar to the democratic parliamentary system used today. This self-governing procedure may come as a surprise to many to learn that in the assemblies of Buddhists in India 2500 years and more ago are to be found the rudiments of the parliamentary practice of the present day. A special officer similar to 'Mr. Speaker' was appointed to preserve the dignity of the assembly; another officer, similar to the Parliamentary Chief Whip, was also appointed to see if the quorum was secured. Matters were put forward in the form of a motion, which was open to discussion. In some cases it was done once, in others three times, thus anticipating the practice of Parliament in requiring that a bill be read a third time before it becomes law. If the discussion showed a difference of opinion, it was to be settled by the vote of the majority through balloting.

The Buddhist approach to political power is the moralization and responsible use of public power. In the Jataka stories, the Buddha gave 10 rules for Good Government, known as Dasa Raja Dharma. These ten rules can be applied even today by any government, which wishes to rule the country peacefully.

According to these rules a ruler must: (i) be liberal and avoid selfishness, (ii) maintain a high moral character, (iii) be prepared to sacrifice one's own pleasure for the well-being of the subjects, (iv) be honest and maintain absolute integrity, (v) be kind and gentle, (vi) lead a simple life for the subjects to emulate, (vii) be free from hatred of any kind, (viii) exercise non-violence, (ix) practise patience, and (x) respect public opinion to promote peace and harmony.

However, this does not mean that Buddhists cannot or should not get involved in the political process, which is a social reality. The lives of the members of a society are shaped by laws and regulations, economic arrangements allowed within a country, institutional arrangements, which are influenced by the political arrangements of that society. Nevertheless, if a Buddhist wishes to be involved in politics, he should not misuse religion to gain political powers, nor is it advisable for those who have renounced the worldly life to lead a pure, religious life to be actively involved in politics.

(c) K. Sri Dhammananda"""


def cs(key, n, q, kp, model):
    return dict(key=key, real=True, type=CS, marks=10, topic="Case study and comprehension", group=G, pos=n,
                stem=PASSAGE + "\n\n" + q, key_points=kp, model=model, issues=[SCAN])


def mcq(key, topic, stem, opts, ans, exp, extra=None):
    return dict(key=key, real=True, type=MCQ, topic=topic, stem=stem, opts=opts, ans="abcd".index(ans), exp=exp,
                issues=[SCAN] + ([extra] if extra else []))


def new_mcq(key, topic, stem, opts, ans, exp, issue):
    return dict(key=key, new=True, type=MCQ, topic=topic, stem=stem, opts=opts, ans="abcd".index(ans), exp=exp, issues=[issue])


def top(key, topic, stem, kp, model):
    return dict(key=key, real=True, type=TOP, marks=10, topic=topic, stem=stem + " (10 marks)", key_points=kp, model=model, issues=[SCAN])


def subj(key, topic, stem, kp, model, new_issue=None):
    d = dict(key=key, type=SUBJ, marks=10, topic=topic, stem=stem + " (10 marks)", key_points=kp, model=model)
    if new_issue:
        d.update(new=True, issues=[new_issue])
    else:
        d.update(real=True, issues=[SCAN])
    return d


Q = [
cs("A1", 1, """Question 1 (10 Marks)
Why do you think that there is an inherent problem in trying to intermingle religion with politics? Explain by drawing relevant examples from the political systems around the world today.""",
   [("The inherent problem from the passage: religion rests on morality, purity and faith; politics on power; religion used to legitimise rulers, wars, persecution; religion debased when it serves political whims", 4),
    ("Relevant present-day examples (e.g. sectarian conflicts in the Middle East, extremist groups using religion, religious nationalism in elections, theocratic states restricting freedoms, communal riots)", 4),
    ("Own reasoning/ conclusion, e.g. Bhutan's Constitution keeps religion above politics (Article 3)", 2)],
   """Religion and politics stand on different foundations. The author points out that religion is based on morality, purity and faith, while politics is about gaining and using power. When the two are mixed, power usually wins: religion is used to make rulers look legitimate and to justify wars, conquests, persecution, atrocities and even the destruction of art and culture. In serving political needs, religion has to give up its high moral ideals and becomes debased.

There are further problems. Religious beliefs are absolute, so political disagreements framed in religious terms become struggles between "right" and "wrong" that are hard to compromise. Mixing the two also tends to divide citizens along faith lines and threatens the rights of minorities.

Examples from today:
- In parts of the Middle East, such as Iraq, Syria and Yemen, political struggles have taken on sectarian Sunni-Shia forms, prolonging violence.
- Extremist groups such as ISIS and the Taliban have used religion to justify seizing power and denying basic rights, especially to women.
- In several democracies, parties appeal to religious majorities to win votes, which can deepen communal tension and sometimes lead to riots.
- Theocratic systems may limit freedoms of belief and expression for those who do not share the official faith.

Bhutan shows a wiser path. Article 3 of the Constitution says religious institutions and personalities shall remain above politics, and monks and religious figures do not vote or contest elections. This protects both the purity of the Dharma and the fairness of democracy, as the author recommends."""),
cs("A2", 2, """Question 2 (10 Marks)
"...people should not fritter away their time by endlessly searching for the ultimate political system where men can be completely free, because complete freedom cannot be found in any system but only in minds which are free". What do you understand by this statement? Elaborate.""",
   [("Meaning: a just system with rights and checks is important, but no political system can give complete freedom or happiness; true freedom is inner - freedom from greed, hatred, delusion, ignorance and craving", 4),
    ("Elaboration from the passage: universal factors in any system (karma, dukkha, anicca, anatta); no real freedom anywhere in samsara; freedom through Dharma - good speech and action, training the mind, enlightenment", 4),
    ("Own example/ application (e.g. rich free societies with stress and unhappiness; GNH balancing outer and inner well-being)", 2)],
   """The statement means that changing the political system can improve life, but it cannot by itself make people truly free or happy.

The author accepts that a good and just system - one that guarantees human rights and has checks and balances on power - is an important condition for a happy society. But he warns against spending our energy endlessly looking for a "perfect" system that will make everyone completely free. Whatever system we choose, people will still face the same basic realities: the results of their good and bad karma, and a world marked by dukkha (unsatisfactoriness), anicca (impermanence) and anatta (no permanent self). In Buddhist terms, there is no complete freedom anywhere in samsara.

Real freedom, therefore, is inner freedom. A person who is ruled by greed, hatred and delusion is a prisoner even in the freest country, while a person who has disciplined his mind can be at peace even in difficult conditions. To become free, we must look into our own minds and loosen the chains of ignorance and craving. This is done by following the Dharma: developing character through right speech and action, training the mind, and working towards enlightenment.

We can see this today. Many wealthy democracies enjoy great political freedom, yet suffer from stress, depression, addiction and loneliness. Bhutan's philosophy of Gross National Happiness reflects the author's view: good governance and development matter, but they must be balanced with spiritual and psychological well-being. In short, society should build a fair system - and individuals should free their own minds."""),
cs("A3", 3, """Question 3 (10 Marks)
While it is important to separate religion from politics, yet there are still some aspects of Buddha's teachings that have a close correspondence to the modern political systems and arrangements. Discuss.""",
   [("Equality of all human beings; castes and classes artificial; people judged by moral conduct - corresponds to democracy and human rights", 2),
    ("Social co-operation and active participation - corresponds to citizen participation in modern politics", 2),
    ("No successor; Sangha guided by Dharma and Vinaya - the Rule of Law", 2),
    ("Consultation and democratic process in the Sangha: officers like the Speaker and Chief Whip, quorum, motions read up to three times like bills, majority vote by ballot", 3),
    ("Dasa Raja Dharma / own comment or Bhutanese link", 1)],
   """The author argues that although religion should stay out of politics, many ideas in the Buddha's teaching match the best features of modern political systems.

1. Equality: long before Western societies spoke of democracy and human rights, the Buddha taught that all human beings are equal and that caste and class are artificial barriers made by society. People should be judged only by their moral conduct. This is the foundation of modern equality before the law.

2. Participation: the Buddha encouraged social cooperation and active participation in community life - the same spirit modern democracies promote through voting, civil society and public debate.

3. Rule of law: the Buddha appointed no successor; the Sangha was to be guided by the Dharma and the Vinaya. Every monk is still bound by these rules, which is the essence of the rule of law rather than rule by a person.

4. Consultation and democratic procedure: in the Sangha all members had a right to decide matters of common concern. The early assemblies had an officer like the Speaker to keep order and dignity and another like the Chief Whip to ensure a quorum. Proposals were put as motions, sometimes read three times - just as a bill is read three times in Parliament - and disagreements were settled by majority vote through ballot.

5. Good governance: the ten royal virtues (Dasa Raja Dharma) - honesty, integrity, non-violence, patience, a simple life and respect for public opinion - describe the ideal modern leader.

Bhutan reflects this blend: our democracy keeps religion above politics, yet its values of integrity, compassion and service draw deeply on Buddhist teaching."""),
cs("A4", 4, """Question 4 (10 Marks)
Critically discuss the "Buddhist approach to politics" in the context of modern day political systems and political practices.""",
   [("Explains the Buddhist approach: moralisation and responsible use of public power; Dasa Raja Dharma - ten qualities of a ruler; reform of individuals; Buddhists may take part in politics but must not misuse religion, and renunciates should stay out", 4),
    ("Relevance to modern politics: integrity and anti-corruption, servant leadership, non-violence, respect for public opinion, checks on power; Bhutan's GNH and Constitution (religion above politics)", 3),
    ("Critical view: idealistic - modern politics is competitive and driven by interests; virtues need institutions, laws and accountability to enforce them; risk of religious nationalism even in Buddhist countries; conclusion", 3)],
   """The Buddhist approach to politics is the moralisation and responsible use of public power. Its model is the ten rules of good government, the Dasa Raja Dharma: a ruler should be generous and unselfish, of high moral character, ready to sacrifice personal pleasure for the people, honest and of absolute integrity, kind and gentle, living simply, free from hatred, non-violent, patient, and respectful of public opinion. Buddhism seeks to improve society mainly by reforming individuals. It accepts that Buddhists may take part in politics, but they must never misuse religion to gain power, and those who have renounced worldly life should stay out of politics.

Relevance today: modern politics suffers from corruption, abuse of power, populism, hate speech and violence. The ten rules speak directly to these problems - integrity against corruption, simplicity against luxury and privilege, non-violence and freedom from hatred against divisive politics, and respect for public opinion as the basis of democracy. Bhutan applies the approach through Gross National Happiness, the emphasis on good governance and the constitutional rule that religion remains above politics.

Critical view: the approach is idealistic. Modern politics is competitive and shaped by parties, money and interest groups; good leaders cannot be guaranteed by moral teaching alone. That is why modern systems rely on institutions - elections, courts, audit, anti-corruption bodies and a free press - to check rulers, whatever their personal virtue. History also shows that Buddhist-majority countries are not free of religious nationalism or political violence, as in Myanmar and Sri Lanka, when religion is drawn into politics.

In conclusion, the Buddhist approach is best seen not as a political system but as an ethical guide: combined with strong democratic institutions, its values can make politics more honest and humane."""),

top("B2", "Topical issues: heritage and disasters", """The tragic loss of Wangdiphodrang Dzong to fire on June 24, 2012 sent shockwaves across the Kingdom and made every Bhutanese realize the vulnerability of such religious structures to natural disasters. Suggest some practical intervention strategies that the Government can take to mitigate and avoid the recurrence of such fire hazards and tragedies.""",
 [("Prevention: safe electrical wiring and regular inspection, control of butter lamps and incense (separate fire-safe lamp houses), ban on open fires/ smoking, fire-resistant treatment of timber, fire breaks around dzongs", 4),
  ("Preparedness and response: fire detection and alarm systems, extinguishers, hydrants and water storage, trained fire wardens among monks and staff, fire drills, access roads for fire engines, better-equipped fire services", 4),
  ("Protecting heritage: inventory and digital records of relics, safe storage, insurance/ disaster plans, building codes for heritage sites; conclusion", 2)],
 """The fire that destroyed the 374-year-old Wangduephodrang Dzong in June 2012 showed how vulnerable our timber-and-earth heritage buildings are. (The dzong has since been rebuilt and was reconsecrated in 2022, but the loss must never be repeated.) Practical strategies:

Prevention:
1. Make electricity safe: rewire old dzongs and lhakhangs with proper fire-rated wiring, circuit breakers and regular inspection by qualified electricians - faulty wiring is a common cause of fires.
2. Control flames: keep butter lamps and incense in separate, fire-proof lamp houses with metal or stone fittings, and never leave them unattended.
3. Treat timber with fire-retardant coatings where this does not harm the art, and keep fire breaks clear of dry grass and firewood around the buildings.

Preparedness and response:
4. Install smoke and heat detectors, alarms, fire extinguishers and hydrants, and build water tanks or reservoirs near every dzong.
5. Train monks, caretakers and staff as fire wardens and hold regular fire drills.
6. Strengthen the fire service: more fire engines and trained personnel in each dzongkhag, and roads wide enough for them to reach heritage sites quickly.

Protecting what is inside:
7. Prepare an inventory with photographs and digital records of relics, statues and scriptures, and plan how to evacuate the most precious items quickly.
8. Adopt building codes and a disaster management plan for every heritage site, including insurance.

With these measures, combined with awareness among the public and religious communities, Bhutan can protect its dzongs for future generations."""),
top("B3", "Topical issues: economy", """The Bhutanese public was taken aback when the rupee crunch hit the Bhutanese economy in the early part of 2012. In May 2012, Professor Joseph Stiglitz, a Nobel laureate provided some comfort and confidence when he stated that it is a "misnomer" to describe the current issue of rupee crunch in Bhutan as a "crisis". However the situation hasn't improved much and the government has not been able to devise a strategy to salvage the economy from this problem. Discuss the possible causes of this crisis and suggest potential measures to salvage the Bhutanese economy from this problem.""",
 [("Causes: heavy imports from India (fuel, vehicles, construction materials, consumer goods) far above rupee earnings; rapid credit growth/ easy bank loans for housing, vehicles and consumption; hydropower construction imports and loan repayments; limited exports; ngultrum pegged to rupee", 5),
  ("Measures: control credit and imports (temporary restrictions on vehicle imports and housing loans, as RMA did), boost exports and import substitution (agriculture, cottage industries), save fuel/ promote electric vehicles, attract rupee inflows (tourism, investment), complete hydropower projects, prudent fiscal policy, financial literacy", 5)],
 """The rupee crunch meant that Bhutan did not have enough Indian rupees to pay for its imports from India, even though the ngultrum is pegged one-to-one to the rupee.

Possible causes:
1. Rising imports: almost all fuel, vehicles, construction materials, food and consumer goods come from India. Rapid growth and rising incomes pushed imports well above rupee earnings.
2. Credit boom: banks lent heavily for housing, construction, vehicles and personal consumption. This borrowed money was spent largely on Indian goods, draining rupee reserves.
3. Hydropower construction: big projects import huge amounts of materials and services from India, and rupee loans must be repaid.
4. Narrow exports: apart from electricity and a few minerals and industrial products, Bhutan exports little, and electricity earnings come in only after projects are complete.

Measures:
1. Slow down rupee outflows in the short term - for example by restricting credit for vehicles and construction and temporarily limiting vehicle imports, steps the Royal Monetary Authority and government actually took in 2012.
2. Increase exports and produce more at home: support farming, agro-processing, cottage industries and manufacturing so that we import less food and goods.
3. Reduce fuel imports through electric vehicles, better public transport and energy efficiency, using our own hydropower.
4. Earn more rupees from tourism, services and foreign direct investment, and complete hydropower projects on time.
5. Prudent fiscal and monetary policy, with spending matched to earnings, plus financial literacy so people save more and borrow wisely.

Stiglitz was right that this was a manageable imbalance rather than a collapse, but it was an important warning that Bhutan must diversify its economy and live within its means."""),
top("B4", "Topical issues: education", """In an attempt to curb the disciplinary problems in school and to transform schools into safe haven of learning, the Ministry of Education has recently introduced the "Zero Tolerance Policy". Critique this policy in the light of its benefits and repercussions.""",
 [("Benefits: clear rules and consistent consequences; deters serious offences (violence, substance abuse, bullying, weapons); protects the safety and learning of the majority; supports teachers' authority; parents reassured", 4),
  ("Repercussions: harsh, one-size-fits-all punishments; expulsion pushes youth out of school and towards crime/ unemployment; ignores root causes (family problems, peer pressure, mental health); fairness and due process concerns; little room for counselling and second chances", 4),
  ("Balanced critique/ suggestions: combine firm rules with counselling, restorative discipline, parent involvement, graded responses; conclusion", 2)],
 """A zero tolerance policy means that certain serious offences - such as violence, bullying, substance abuse, carrying weapons or vandalism - are punished with fixed, strict penalties regardless of circumstances.

Benefits:
1. Clear rules: students know exactly which behaviour is unacceptable and what the consequences will be.
2. Deterrence: strict, consistent punishment discourages serious misconduct and gang behaviour.
3. Safety: removing violent or drug-dealing students protects the majority, so schools become safe places for learning.
4. Support for teachers and reassurance for parents, who want their children to study in a disciplined environment.

Repercussions:
1. One size fits all: the policy can treat a first-time mistake the same as repeated violence, which is unfair.
2. Pushing students out: suspension or expulsion may leave young people idle, without education, and more likely to fall into drugs or crime - the very problems the policy aims to prevent.
3. Ignoring root causes: indiscipline often comes from family problems, poverty, peer pressure or mental health issues that punishment alone does not solve.
4. Fear and mistrust: students may hide problems rather than seek help, and the relationship between teachers and students can become cold.

My view: firm rules are necessary, but discipline should aim to correct, not only to punish. Zero tolerance should apply to genuinely dangerous acts, while other cases should be handled with graded responses, counselling, restorative practices, parent involvement and community service. Bhutan's values of compassion and the role of school counsellors support such a balanced approach, which keeps schools safe without giving up on any child."""),

subj("C1n", "Subjective: law and public health", """In June 2021, during the COVID-19 pandemic, Parliament passed the Tobacco Control (Amendment) Act, which came into force in July 2021. It lifted Bhutan's long-standing ban on the sale and purchase of tobacco products in the country, mainly to stop smuggling across the borders, while smoking in public places remains restricted.

Comment on this change. Do you think lifting the sales ban was the right decision for Bhutan?""",
 [("Background: Bhutan banned tobacco sales from 2004; the Tobacco Control Act 2010 made sale and purchase illegal (personal imports with 100% taxes); the 2021 amendment allowed sales through licensed shops because smuggling during COVID-19 risked spreading the virus", 3),
  ("Arguments for the change: ban was widely evaded through a black market; smuggling and risk of infection; revenue and control through licensing; harsh penalties on ordinary users; adults' choice", 3),
  ("Arguments against: easier access may raise smoking, especially among youth; health costs; weakens Bhutan's image as a tobacco-free leader; need for stronger awareness, taxes and enforcement", 3),
  ("Reasoned personal conclusion", 1)],
 """Bhutan was famous as the first country to ban the sale of tobacco, from 2004. The Tobacco Control Act 2010 made the sale and purchase of tobacco illegal; people could only import small amounts for their own use after paying heavy taxes. The 2021 amendment changed this. During the COVID-19 pandemic, tobacco was being smuggled from India through porous borders, and smugglers crossing the border could have brought the virus with them. Parliament therefore allowed tobacco products to be sold through licensed outlets, while production in Bhutan and smoking in public places remain restricted.

Arguments for the change:
1. The ban did not stop use; it created a black market, high prices and smuggling.
2. Smuggling during the pandemic was a direct public-health threat.
3. Legal, licensed sale lets the state control quality, collect taxes and know who sells what.
4. The old law punished ordinary users heavily, which many people saw as too harsh.

Arguments against:
1. Easier and cheaper access may increase smoking and chewing, especially among young people.
2. Tobacco causes cancer, heart and lung disease, raising health-care costs for a free health system.
3. Bhutan loses part of its image as a global leader in tobacco control.

In my opinion, the change was a practical response to a real problem, because a ban that is widely broken does not protect health and only rewards smugglers. But it must be matched by strong measures: high taxes, strict licensing, no sales to minors, clear health warnings, smoke-free public places and awareness programmes in schools. The goal should still be a healthier, tobacco-free Bhutan, pursued through education and regulation rather than prohibition alone.""",
 new_issue="New question replacing Section C Question 1 of the 2012 paper (comment on the 2010 Act's ban on selling and buying tobacco - out of date). Sources: Wikipedia, 'Tobacco Control Act of Bhutan 2010', https://en.wikipedia.org/wiki/Tobacco_Control_Act_of_Bhutan_2010; Daily Bhutan, 'Selling and buying of tobacco products are no longer illegal in Bhutan', https://www.dailybhutan.com/article/selling-and-buying-of-tobacco-products-are-no-longer-illegal-in-bhutan"),
subj("C2", "Subjective: youth and culture", """One of the goals of the National Youth Policy is "To develop qualities of citizenship, pride in our national identity, foster unity, practice a culture of non-violence, build a strong sense of social justice and dedication to national and community service amongst all sections of the youth." However, we see an increasing frequency of youth related violence, youth who increasingly prefer to go out in western clothes and love imitating the characters of western celebrities and spend their weekends partying and dancing to the tune of western rap songs and hip-hop music. Discuss what the government and the Bhutanese society at large could do to deter the youth from such western influence and instead instill in them the values that this particular goal of the National Youth Policy strives to achieve.""",
 [("Government measures: values education and culture in the curriculum, driglam namzha, Dzongkha and traditional arts; youth centres, sports and creative outlets; volunteering and national service (De-suung); support for local music, film and media; employment and skills programmes; enforcement against violence and substance abuse", 4),
  ("Society's role: parents as role models and spending time with children; community and religious institutions, elders, festivals; media and local artists making Bhutanese culture attractive; peer leaders", 4),
  ("Balanced view: not all western influence is bad - the aim is to keep values while being open; conclusion", 2)],
 """Western influence is not harmful in itself - music, fashion and ideas travel across the world. The concern is when imitation replaces our own values and leads to violence, substance abuse and loss of identity. The aim should be to help youth be confident Bhutanese who can choose wisely from the world.

What the government can do:
1. Strengthen values education: make citizenship, driglam namzha, Dzongkha, history and the meaning of GNH engaging parts of the school curriculum, not just exam subjects.
2. Provide healthy alternatives: youth centres, sports facilities, music and art clubs, and safe venues where young people can spend weekends productively.
3. Promote national service: De-suung training, scouting and volunteering build discipline, unity and dedication to community.
4. Support Bhutanese creative industries: fund local film, music (including modern rigsar and fusion), fashion and digital content so that Bhutanese culture feels modern and exciting.
5. Address root causes: skills training and jobs for youth, counselling, and firm action against drugs and violence.

What society can do:
1. Parents must be role models, spend time with their children and talk with them instead of only scolding.
2. Communities, monasteries and elders can involve youth in tshechus, community projects and cultural activities, explaining their meaning.
3. Media and local celebrities can present positive Bhutanese role models.
4. Young leaders and peer educators can influence their friends more effectively than adults.

By combining openness to the world with pride in our identity, Bhutan can raise youth who wear jeans on Saturday and a gho or kira with dignity on Monday, and who live by the values of non-violence, unity and service that the National Youth Policy seeks."""),
subj("C3", "Subjective: environment and policy", """The Royal Government of Bhutan launched the Pedestrian Day coinciding with the World Environment Day on June 5, 2012 with an objective to reduce carbon emission and carbon footprint. The Bhutanese public's response to the introduction of this maiden initiative has been a divided one. Express your thoughts and opinions on this initiative.""",
 [("Objectives and merits: less fuel use and emissions, cleaner air, awareness of environment, walking/ cycling and health, less congestion, saving rupees on fuel imports, symbolic leadership", 4),
  ("Problems/ criticisms: inconvenience for workers, the sick, elderly and those living far; losses to businesses and taxis; poor public transport and footpaths; imposed without enough consultation; limited real impact on emissions", 4),
  ("Personal opinion and suggestions (better public transport, consultation, voluntary car-free days) - note it was reduced to a monthly day in December 2012 and later lifted except on 5 June", 2)],
 """The Pedestrian Day, launched on 5 June 2012, closed the core areas of Thimphu and other towns to private vehicles on Tuesdays, with exceptions for emergency services, buses and bicycles.

Merits:
1. Environment: fewer vehicles meant less fuel burned, cleaner air and lower carbon emissions, in line with Bhutan's commitment to remain carbon neutral.
2. Awareness: it reminded people that the growing number of cars is a real problem and encouraged walking and cycling.
3. Health and community: walking is good exercise, and car-free streets were safer and more pleasant for families.
4. Economy: less fuel use saved Indian rupees, which were scarce during the 2012 rupee shortage.

Problems:
1. Inconvenience: civil servants and others living far from town, the sick, the elderly and parents with small children found it hard to move about.
2. Business losses: shopkeepers, taxi drivers and other businesses reported falling income.
3. Weak alternatives: public transport, footpaths and cycle lanes were not adequate, so people were asked to give up cars without a good substitute.
4. Limited impact: one day a week in a few towns made only a small difference to national emissions, and the decision was made with little public consultation.

My opinion: the aim was good and the initiative showed vision, but the timing and method were poor. Such a policy works only when people have good public transport and accept the change voluntarily. That is why the government reduced it to one Sunday a month from December 2012 and later lifted it, keeping 5 June as a car-free day. A better approach is to invest in buses, safe footpaths and electric vehicles, and to hold voluntary car-free days that people enjoy rather than resent."""),
subj("C4", "Subjective: human-wildlife conflict", """The problem of Human Wildlife Conflict has been an issue in some of the places in Bhutan, where wildlife depredation of crops have been ranked as the leading factor for substantial amount of food grain losses. Some people from these places also attribute the rural urban migration to this factor. What can be done to mitigate this problem whereby the farmers are able to reap the full harvest of their crops and at the same time the country's policy and initiative of maintaining the protected areas and biological corridors to strengthen conservation is achieved?""",
 [("Protecting crops: electric/ solar fencing (community fencing), guarding huts and early-warning devices, chain-link fences, community crop guarding, changing crops near forests to ones animals avoid", 4),
  ("Supporting farmers: crop and livestock insurance or compensation schemes, subsidies, alternative livelihoods, farm mechanisation and irrigation to raise yields", 3),
  ("Conservation side: habitat improvement inside forests (water holes, fruit trees), land-use planning and buffer zones, research on animal movement, awareness, involving communities in protected area management and benefit-sharing (eco-tourism); conclusion", 3)],
 """Bhutan protects more than half its land as parks and biological corridors, and its forest cover is about 70 percent. This success means more wild animals, and farmers living near forests lose crops to wild pigs, monkeys, deer, porcupines, elephants and bears. Solutions must protect both livelihoods and wildlife.

Protecting crops:
1. Electric fencing: solar-powered electric fences, built for whole villages or clusters of fields, have greatly reduced crop losses where they are maintained well.
2. Guarding and deterrents: community crop guarding on a rota, guard huts, alarms, lights and noise devices, and chain-link or stone walls around small plots.
3. Smart cropping: growing crops that animals dislike (such as some spices or tea) near the forest edge and staple crops nearer the village.

Supporting farmers:
4. Insurance and compensation: community-based crop and livestock insurance or endowment funds, topped up by government and conservation partners, so that losses do not ruin families.
5. Higher productivity and alternatives: irrigation, machinery, better seeds and off-farm jobs reduce dependence on a few vulnerable fields.

Conservation side:
6. Improve habitat inside forests - water holes, natural food plants and fire management - so animals have less reason to raid fields.
7. Land-use planning and buffer zones that keep settlements and new farms out of key corridors.
8. Involve communities in managing protected areas and share benefits through eco-tourism, homestays and payment for ecosystem services, so villagers gain from wildlife.

With these combined measures, farmers can harvest their crops and Bhutan can keep its conservation policy - proving that people and wildlife can share the landscape."""),

mcq("D2", "General knowledge: awards", "Three women were awarded the 2011 Nobel Peace Prize jointly as recognition for their non-violent struggle for the safety of women and women's rights to full participation in peace building work. Which of the following is not part of the 2011 Nobel Laureate?", ["Ellen Johnson Sirleaf of Liberia", "Tawakkol Karman of Yemen", "Aung San Suu Kyi of Myanmar", "Leymah Gbowee of Liberia"], "c", "The 2011 Peace Prize went to Ellen Johnson Sirleaf, Leymah Gbowee and Tawakkol Karman; Aung San Suu Kyi received the Peace Prize in 1991."),
mcq("D3", "General knowledge: Bhutan history", "In which year did the Bangladeshi Government award the Bangladesh Liberation War Honour to the Third Druk Gyalpo Jigme Dorji Wangchuck?", ["1971", "1965", "2003", "2012"], "d", "Bangladesh conferred the honour posthumously on 27 March 2012 in Dhaka, recognising that Bhutan was the first country to recognise Bangladesh in December 1971.",
    "Source: The Bhutanese, 'Third Druk Gyalpo honored by Bangladesh', https://thebhutanese.bt/?p=990"),
mcq("D4", "General knowledge: world", "Which of the following buildings is the tallest building in the world?", ["Burj Khalifa in Dubai", "Leaning Tower of Pisa in Italy", "Petronas Twin Towers in Malaysia", "Tokyo Sky Tree in Japan"], "a", "The Burj Khalifa (828 m, opened 2010) is the tallest building; the Tokyo Skytree is a broadcast tower, not a building, and the Petronas Towers were tallest from 1998 to 2004.",
    "Still the tallest completed building in 2026 (Jeddah Tower not yet finished) - recheck if a taller building opens."),
mcq("D6", "General knowledge: Bhutan royal family", "When was Her Majesty Gyaltsuen Jetsun Pema Wangchuck born?", ["June 2, 1990", "June 4, 1990", "June 4, 1991", "May 2, 1990"], "b", "Her Majesty the Gyaltsuen was born on 4 June 1990 in Thimphu."),
mcq("D7", "General knowledge: awards", "Three Presidents of the United States of America received the Nobel Peace Prize Award while serving in office and one received the Nobel Peace Prize Award only after he was out of office. Who was this President?", ["Theodore Roosevelt", "Woodrow Wilson", "Barack Obama", "Jimmy Carter"], "d", "Jimmy Carter won in 2002, more than 20 years after leaving office; Roosevelt (1906), Wilson (1919) and Obama (2009) won while in office."),
mcq("D8", "General knowledge: literature", "Who among the following writers was the winner of The Nobel Prize in Literature for 2011?", ["Doris Lessing", "Mario Vargas Llosa", "Tomas Tranströmer", "Arundhati Roy"], "c", "Swedish poet Tomas Tranströmer won in 2011; Lessing won in 2007, Vargas Llosa in 2010, and Arundhati Roy won the Booker Prize, not the Nobel."),
mcq("D9", "General knowledge: Bhutan history", "In which year was the Lhengye Zhungtshog, the Cabinet established?", ["1972", "1968", "1961", "1953"], "b", "The Third Druk Gyalpo set up the first Council of Ministers in 1968 with the National Assembly's support; the elected Lhengye Zhungtshog of the Fourth King's reforms followed in 1998-1999. 1953 is the founding of the National Assembly.",
    "Sources: Wikipedia, 'Council of Ministers (Bhutan)', https://en.wikipedia.org/wiki/Cabinet_of_Bhutan (also gives 1999 for the reformed Lhengye Zhungtshog, which is not an option)."),
mcq("D11", "General knowledge: Constitution of Bhutan", "Which article of the Constitution of the Kingdom of Bhutan deals with the Institution of Monarchy?", ["Article 2", "Article 11", "Article 16", "Article 5"], "a", "Article 2 is 'The Institution of Monarchy'; Article 5 is Environment, Article 11 the National Council and Article 16 Public Campaign Financing."),
mcq("D13", "General knowledge: regional organisations", "Which of the following countries is the newest member country of SAARC?", ["Maldives", "Afghanistan", "Pakistan", "Bangladesh"], "b", "Afghanistan joined SAARC in April 2007 as its eighth member; the other seven are founding members (1985)."),
mcq("D14", "General knowledge: literature", "The name of the writer who wrote the Harry Potter series is:", ["David Foster Wallace", "J.K Rowling", "Jennifer Egan", "F. Scott Fitzgerald"], "b", "J. K. Rowling wrote the seven Harry Potter novels (1997-2007)."),
mcq("D15", "General knowledge: world politics", "Willard Mitt Romney, the Republican Party nominee for the President of the United States of America in the 2012 election was the governor of:", ["Massachusetts", "California", "New York", "New Orleans"], "a", "Mitt Romney was Governor of Massachusetts from 2003 to 2007; New Orleans is a city, not a state."),
mcq("D18", "General knowledge: world affairs", "The code name of the US Military Operation that killed Osama Bin Laden is:", ["Operation Desert Storm", "Operation Neptune Spear", "Operation Odyssey Dawn", "Operation Freedom Falcon"], "b", "Operation Neptune Spear killed Osama bin Laden in Abbottabad, Pakistan, on 2 May 2011; Desert Storm was the 1991 Gulf War and Odyssey Dawn the 2011 Libya operation."),
mcq("D19", "General knowledge: Bhutan royal family", "Which of the following countries awarded the Knight Grand Cross of the Order of Queen Sālote Tupou III to His Majesty King Jigme Khesar Namgyal Wangchuck in 2010?", ["The Kingdom of Tonga", "The Kingdom of Thailand", "The United Kingdom", "Republic of India"], "a", "The Order of Queen Salote Tupou III is an order of the Kingdom of Tonga; His Majesty received its Knight Grand Cross on 14 May 2010.",
    "Source: Wikipedia, 'Order of Queen Salote Tupou III', https://en.wikipedia.org/wiki/Order_of_Queen_S%C4%81lote_Tupou_III"),
mcq("D20", "General knowledge: Bhutan democracy", "\"Democracy Up-Close: A documentary study of Bhutan's first Local Government Elections\" is the product of work done by:", ["Institute of Management Studies", "Lekey Dorji & Associates", "Centre for Bhutan Studies", "Centre for Research Initiative"], "b", "The study of the 2011 local government elections was written by Leki (Lekey) Dorji and launched by the Election Commission of Bhutan as a sequel to its book on the 2008 parliamentary elections.",
    "Source: Election Commission of Bhutan, 'Democracy Up-Close: A documentary study of Bhutan's first Local Government Elections', https://www.ecb.bt/democracy-up-close-a-documentary-study-of-bhutans-first-local-government-elections/"),

# ---- new questions of the same kind, replacing real MCQs left out (written by Claude; check before publishing)
new_mcq("N1", "General knowledge: sports", "At the 2012 London Olympics, which swimmer became the most decorated Olympian of all time, passing Larisa Latynina's record of 18 medals?", ["Usain Bolt", "Missy Franklin", "Michael Phelps", "Allison Schmitt"], "c",
        "Michael Phelps won four golds and two silvers in London, taking his total to 22 Olympic medals; he finished his career with 28.",
        "New question replacing Section D Question 1 of the 2012 paper ('maximum gold medals in 2012' - flawed: Phelps and Missy Franklin each won four golds). Source: Olympics.com, 'Michael Phelps', https://olympics.com/en/athletes/michael-phelps"),
new_mcq("N2", "General knowledge: Constitution of Bhutan", "Which Article of the Constitution of the Kingdom of Bhutan establishes the Anti-Corruption Commission?", ["Article 24", "Article 25", "Article 26", "Article 27"], "d",
        "Article 27 is the Anti-Corruption Commission; Article 24 is the Election Commission, 25 the Royal Audit Authority and 26 the Royal Civil Service Commission.",
        "New question replacing Section D Question 12 of the 2012 paper ('not a constitutional post' - flawed: the Chief Justice of the High Court is also provided for in the Constitution, Article 21). Source: Constitution of the Kingdom of Bhutan (2008), Constitute Project, https://www.constituteproject.org/constitution/Bhutan_2008"),
new_mcq("N3", "General knowledge: Bhutan democracy", "How many women were elected to the National Assembly in Bhutan's first parliamentary elections of 2008?", ["Two", "Four", "Six", "Ten"], "b",
        "Four women, all from the DPT, won National Assembly seats in March 2008; ten women sat in the whole Parliament, counting the National Council.",
        "New question replacing Section D Question 16 of the 2012 paper ('how many women parliamentarians are there' - out of date). Sources: IFES ElectionGuide, Bhutan National Assembly 2008, https://digest.electionguide.org/elections/id/424/; BBS on the 'La, Aum Lyonchhen' campaign (10 women and 62 men in Parliament), https://www.bbs.bt/news/?p=17215"),
new_mcq("N4", "General knowledge: United Nations", "Ban Ki-moon, who served as Secretary-General of the United Nations from 2007 to 2016, is a national of:", ["North Korea", "South Korea", "China", "Japan"], "b",
        "Ban Ki-moon, a former Foreign Minister of the Republic of Korea (South Korea), was the eighth UN Secretary-General; António Guterres succeeded him in 2017.",
        "New question replacing Section D Question 17 of the 2012 paper ('the present Secretary General' - out of date). Source: United Nations, 'Former Secretaries-General: Ban Ki-moon', https://www.un.org/sg/en/content/ban-ki-moon"),
]
