"""ME Technical Paper III (Subject Specialisation Paper), Law, BCSE 2020 - real paper (PDF sent by the founder; exam held
27 February 2021). Same layout and marks as the Law pattern set by the 2022 paper (50 MCQs x 1, 4 short answers x 5,
Case I or Case II x 30), so it is ADDED to the pattern. Case I is 10 + 7 + 6 + 7 and Case II 10 + 10 + 10 (each 30, as
printed); no re-layout.
Repeats (already in the bank; recorded as 2020 appearances, not loaded again, not padded): MCQ 9 (rebus sic stantibus =
fundamental change of circumstances - 2021 MCQ 8), MCQ 32 (pacta sunt servanda - 2022 MCQ 34), MCQ 48 (non-refoulement -
2022 MCQ 12), MCQ 49 (who may request an ICJ advisory opinion, UN Charter Article 96 - 2021 MCQ 16); short answer 1
(diplomatic means of dispute settlement - contained in 2021 short answer 3 on techniques of peaceful settlement). So this
paper loads 46 MCQs and 3 short answers.
Replaced by new MCQs (marked new):
- 3 ("current" UN Resident Coordinator in Bhutan: out of date and not confirmed here) -> N1 (inviolability of mission
  premises, Vienna Convention on Diplomatic Relations Article 22).
- 14 (two basic reasons why States conclude treaties: textbook-specific, more than one option defensible) -> N2 (treaty
  void for conflict with a peremptory norm, VCLT Article 53).
- 17 (three main organs of an international organisation: options a and b both describe the same plenary/ executive/
  administrative organs) -> N3 (General Assembly important questions: two-thirds majority, UN Charter Article 18).
- 28 ("fictional theory" of subjects of international law: textbook accounts differ, key not confirmed) -> N4
  (Reparation for Injuries advisory opinion, 1949).
- 29 (agreement tabled by the government in "this year's" winter session: Bhutan current-affairs fact not confirmed)
  -> N5 (BBIN Motor Vehicles Agreement signed in Thimphu, 2015).
- 40 (contiguous zone "how many miles beyond the territorial sea": 12 nm beyond the territorial sea, or 24 nm from the
  baselines - b and c both arguable) -> N6 (exclusive economic zone up to 200 nm, UNCLOS Article 57).
- 45 (age of criminal liability raised "from 10 to": options a "12" and b "above 12" depend on the exact amended wording,
  not confirmed) -> N7 (CRC Article 40(3)(a): minimum age of criminal responsibility).
Re-worded so the item does not date: MCQ 25 (Joint Sitting of December 2020), MCQ 33 (Director-General appointed in May
2017). Typos fixed: MCQ 4 option c "Binding", MCQ 7 options b and d "Secretary-General", MCQ 47 "pacta tertiis".
Kept with a note (Bhutan-specific keys an expert may wish to confirm): 22 (resolution wording "a fundamental human goal"),
23 (second-generation rights: free education and basic health services, Article 9 - principles of State policy),
25 (December 2020 Penal Code amendment: homosexuality between adults no longer "unnatural sex"), 38 (Bhutan first to
recognise Bangladesh, 6 December 1971), 44 (death penalty abolished by royal decree in 2004), 50 (2020 UN Population
Award - the Award is given for contributions to population and reproductive health). Case II model answers cite the
Constitution by Article (Article 1 on separation of powers, Article 33 on emergencies) without sub-section numbers that
could not be confirmed here.
No figures.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Law): BCSE 2020, batch 1"
GROUP_TAG = "law2020"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "law"
ADDS_TO_PAPER = True  # 2022 set the Law layout; 2020 has the same layout and is added to it
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2020 Main Examination, Technical Paper III, Law", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Law"

MCQ = r"""[
{
"n": 1,
"stem": "On 8 January 1918, __________________ made his famous ‘fourteen points’ speech, in which he called for the creation of a ‘general association of nations . . . under specific covenants for the purpose of affording mutual guarantees of political independence and territorial integrity to great and small states alike’.",
"opts": [
"US President Abraham Lincoln",
"US President Woodrow Wilson",
"UK Prime Minister Winston Churchill",
"Emperor Nicholas I of Russia"
]
},
{
"n": 2,
"stem": "“A supranational organization is different because member states do surrender power in specific areas to the higher organization.” Which one of the following organizations is a best example of a supranational organization?",
"opts": [
"The United Nations",
"European Community",
"SAARC",
"UNDP"
]
},
{
"n": 3,
"stem": "International organizations, generally speaking, have the right to send and receive missions (jus missionis). Who is current Resident Coordinator of the UN in Bhutan?",
"opts": [
"Mr. Jürgen Nagler",
"Mr. Gerald Daly",
"Ms. Azusa Kubota",
"Mr. Will Parks"
]
},
{
"n": 4,
"stem": "Jus tractatuum in public international law is",
"opts": [
"Utmost Good Faith",
"Good faith",
"Biding obligation to treaties",
"Right to conclude treaties"
]
},
{
"n": 5,
"stem": "Article 34(1) of the ICJ Statute specifies clearly that",
"opts": [
"‘only states may be parties in cases before the Court’.",
"‘only states and international organizations may be parties in cases before the Court’.",
"‘only states and individuals may be parties in cases before the Court’.",
"‘States, international organizations and individuals may be parties in cases before the Court’."
]
},
{
"n": 6,
"stem": "The idea that international organizations, and their organs, can do only to those things for which they are empowered is best explained by which one of the following principles?",
"opts": [
"The principle of delegated power",
"The principle of empowerment",
"The principle of constituted power",
"The principle of attribution"
]
},
{
"n": 7,
"stem": "In the United Nations, the admission of a new member requires a positive recommendation by",
"opts": [
"the General Assembly and a decision by the Security Council.",
"the Security-General and a decision by the Security Council.",
"the Security Council and a decision by the General Assembly.",
"the Security-General and a decision by the General Assembly."
]
},
{
"n": 8,
"stem": "International Court of Justice in its advisory opinion on Reservations to the Genocide Convention in 1951, attempted to reconcile the aim of universality of a treaty regime with the idea of its integrity by formulating the ‘object and purpose’ test. Which one of the following statements best explains the ‘object and purpose’ test?",
"opts": [
"If the treaty is silent on reservation, states may make reservations unless they are incompatible with the object and purpose of the treaty concerned.",
"If the treaty is silent on reservation, states shall not make reservations whether they are incompatible with the object and purpose of the treaty concerned.",
"If the treaty is silent on reservation, states may make reservations irrespective of their incompatibility with the object and purpose of the treaty concerned.",
"If the treaty is silent on reservation, states may not enter into treaty without accepting all the terms and conditions"
]
},
{
"n": 9,
"stem": "In international law of treaties, which one of the following statements best explains the doctrine of rebus sic stantibus?",
"opts": [
"A party may withdraw from or terminate the treaty in question by consent between the parties.",
"A party may withdraw from or terminate the treaty in question without the consent of the other party if the treaty allows explicitly.",
"A party may withdraw from or terminate the treaty in question where there has been a fundamental change of circumstances.",
"A party may withdraw from or terminate the treaty in question if the treaty is rendered impossible by an act of God."
]
},
{
"n": 10,
"stem": "Which one of the following is TRUE about who can become a member of the United Nations?",
"opts": [
"Only states and regional groups are allowed to join UN.",
"Only states and international organizations are allowed to join UN.",
"Only states and transnational corporations are allowed to join UN.",
"Only states are allowed to join UN."
]
},
{
"n": 11,
"stem": "The ancient maxim ubi societas, ibi jus means",
"opts": [
"“the welfare of the people is the supreme law”",
"“wherever human activity is organized, there will be rules of law”",
"“justice is to be denied to nobody”",
"“there is no harm in being cautious”"
]
},
{
"n": 12,
"stem": "A Swiss philanthropist Henry Dunant, inspired the creation of",
"opts": [
"European Community",
"Human Rights Council",
"Red Cross",
"Amnesty International"
]
},
{
"n": 13,
"stem": "The term ‘international organization’ was first coined, reportedly by",
"opts": [
"Jeremy Bentham",
"The Scottish jurist James Lorimer",
"Hugo Grotius",
"Christine de Pizan"
]
},
{
"n": 14,
"stem": "Which one of the following combinations best describes two basic or underlying reasons why states concluded treaties?",
"opts": [
"One was pursuit of self-interest, the other was the pursuit of common interests.",
"One was avoidance of war, the other was pursuit of self-interest.",
"One was international cooperation, the other was creation of international organizations.",
"One was pursuit of common interest, the other was exploitation of resources."
]
},
{
"n": 15,
"stem": "The General Assembly, upon recommendation of the Security Council, may expel a member of the United Nations. Which one of the following best describes the reason for expelling a member of the UN?",
"opts": [
"The persistent violation of the principles contained in the UN Charter.",
"The persistent failure to pay the membership fee.",
"The persistent failure to settle dispute peacefully.",
"The persistent violation of international treaties."
]
},
{
"n": 16,
"stem": "The European Union is created by",
"opts": [
"London Treaty",
"Berlin Treaty",
"Manchester Treaty",
"Maastricht Treaty"
]
},
{
"n": 17,
"stem": "International Organization will generally have at least three main organs. Which one of the following combinations best explains these three main organs?",
"opts": [
"Assembly, Council and Secretariat.",
"Plenary body, executive body and administrative body.",
"General body, specialized body and secretariat body.",
"General body, managerial body and administrative body."
]
},
{
"n": 18,
"stem": "The following crimes are ‘international crimes’ explicitly included in the ICC Statute, EXCEPT",
"opts": [
"Crimes of Genocide",
"Terrorism",
"Crimes against humanity",
"Crime of aggression"
]
},
{
"n": 19,
"stem": "Which one of the following is FALSE when it concerns the sources of International Criminal Law?",
"opts": [
"The International Criminal Court shall apply the ICC Statute.",
"The International Criminal Court shall apply where appropriate applicable treaties.",
"The International Criminal Court shall not apply principles and rules of law as interpreted in its previous decisions.",
"The International Criminal Court shall apply general principles of law derived by the Court from national laws of legal systems of the World."
]
},
{
"n": 20,
"stem": "Which one of the following combinations best depicts two aspects of the principle of nullum crimen sine lege?",
"opts": [
"Non-retroactivity and clarity of the law.",
"Innocence until proven guilty and clarity of the law.",
"Due process of law and the non-retroactivity.",
"Defense of the mistake of law and the clarity of the law."
]
},
{
"n": 21,
"stem": "Genocide, as General Assembly resolution 96(1) declared, ‘is a denial of the right of existence of entire human groups, as homicide is the denial of the right to live of individual human beings.’ The special intent that is a necessary element of the crime that of intending to destroy a group, marks it out from all other international crimes. This explains why genocide has a particular seriousness, and has been referred to as the",
"opts": [
"‘Crime against humanity’",
"‘Crime against a group’",
"‘Massacre’",
"‘Crime of crimes’"
]
},
{
"n": 22,
"stem": "Every year, March 20th is celebrated as the International Happiness Day. According to the International Happiness Day Resolution adopted by the General Assembly, the pursuit of happiness is",
"opts": [
"‘the fundamental human goal’",
"‘a fundamental human goal’",
"‘a means to economic development’",
"‘a means to human development’"
]
},
{
"n": 23,
"stem": "According to Human Rights law, human rights are categorized as first, second and third generation rights. Which of the following rights guaranteed by the Bhutanese Constitution are good examples of second-generation rights?",
"opts": [
"Right to safe and healthy environment under Article 5 and right to conducive environment that allows pursuit of Gross National Happiness under Article 9.",
"Right to free education up-to tenth standard and basic health under Article 9.",
"Right against torture and degrading treatment and capital punishment under Article 7.",
"Rights of women and children against exploitation under Article 9."
]
},
{
"n": 24,
"stem": "Which one of the following is NOT an organ of WHO?",
"opts": [
"The World Health Assembly",
"The Executive Board",
"The Secretariat",
"The World Health Council"
]
},
{
"n": 25,
"stem": "The latest Joint Sitting of the Parliament decriminalized __________ between consenting adults.",
"opts": [
"unnatural sex",
"homosexuality",
"transnational sex",
"bestiality"
]
},
{
"n": 26,
"stem": "The expression “international law” was first coined by",
"opts": [
"Jeremy Bentham",
"The Scottish jurist James Lorimer",
"Hugo Grotius",
"Christine de Pizan"
]
},
{
"n": 27,
"stem": "Which of the following is NOT a convention that is drafted by UNCITRAL?",
"opts": [
"The Convention on the Limitation Period in International Sale of Goods (1974).",
"The Geneva Conventions on the Law of the Sea (1958).",
"The Convention on the Carriage of Goods by Sea (1978).",
"The United Nations Convention on Contracts for the Sales of Goods (1980)."
]
},
{
"n": 28,
"stem": "According to the fictional theory of the “subjects of international law”, which of the following is subject(s) of international law?",
"opts": [
"States only",
"Individuals only",
"States and international organizations only",
"States and individuals only"
]
},
{
"n": 29,
"stem": "During this year’s winter parliamentary session, the DNT government once again tabled the controversial _________________ for ratification.",
"opts": [
"Asian Development Bank Framework Agreement",
"BBIN Motor Vehicle Agreement",
"World Bank Framework Agreement",
"European Investment Bank (EIB) Framework Agreement"
]
},
{
"n": 30,
"stem": "Which one of the following is NOT a principal organ of UN?",
"opts": [
"The General Assembly",
"The Security Council",
"The Economic and Social Council",
"The United Nations Educational, Scientific and Cultural Organization"
]
},
{
"n": 31,
"stem": "The doctrine of Intra Vires is best understood as",
"opts": [
"“Arbitrary exercise of the powers”",
"“Inside the powers” or “within the powers”",
"“Authorized execution of the duties”",
"“Outside the powers” or “beyond the powers”"
]
},
{
"n": 32,
"stem": "In international law of treaties, pacta sunt servanda means",
"opts": [
"“Compelling law”",
"“Treaty binds the parties and only the parties”",
"“Agreement must be kept”",
"“A binding legal instrument”"
]
},
{
"n": 33,
"stem": "Who is current Director-General of WHO appointed for a five-year term by WHO member states at the Seventieth World Health Assembly in May 2017?",
"opts": [
"Dr. Tedros Adhanom Ghebreyesus",
"Dr. Margaret Chan",
"Dr. Anders Nordström",
"LEE Jong-wook"
]
},
{
"n": 34,
"stem": "At least within the UN system, an important role of the codification and progressive development of international law is played by",
"opts": [
"International Criminal Court",
"International Court of Justice",
"International Law Council",
"International Law Commission"
]
},
{
"n": 35,
"stem": "In general terms, the International Court of Justice (ICJ) can have jurisdiction in contentious proceedings between states only if those states have somehow consented thereto. The most prominent means for consenting to the Court’s jurisdiction include the conclusion of a",
"opts": [
"Compromis",
"Compromise",
"Treaty",
"Contract"
]
},
{
"n": 36,
"stem": "Which one of the following was a part of the Havana Charter establishing an International Trade Organization (ITO), but was lifted out of the Havana Charter?",
"opts": [
"WTO",
"TRIPS",
"GATT",
"WIPO"
]
},
{
"n": 37,
"stem": "In Chorzow Factory case, which court held that a violation of international law entails responsibility and the obligation to make reparation in one form or another?",
"opts": [
"The Permanent Court of International Justice",
"The International Court of Justice",
"The International Criminal Court",
"The International Tribunal"
]
},
{
"n": 38,
"stem": "According to the constitutive theory of the recognition of a state, the personality of a state is created not by fact but through recognition by other states. Which country first recognized Bangladesh as an independent state in 1971?",
"opts": [
"India",
"Pakistan",
"Bhutan",
"The United States of America"
]
},
{
"n": 39,
"stem": "Which of the following is TRUE about High Seas?",
"opts": [
"Free to the commerce and navigation of all the States.",
"Lies within the boundaries of the State.",
"Coastal State has sovereignty over High Seas.",
"It is part of the exclusive economic zone."
]
},
{
"n": 40,
"stem": "The area of contiguous zone is how many miles beyond the territorial sea?",
"opts": [
"3 nautical miles",
"12 nautical miles",
"24 nautical miles",
"200 nautical miles"
]
},
{
"n": 41,
"stem": "Property of the enemy captured at sea or in the port is referred to as",
"opts": [
"Booty",
"Consignment",
"Prize",
"Price"
]
},
{
"n": 42,
"stem": "United Nations Environment Programme (UNEP) is the product of",
"opts": [
"the United Nations Conference on the Human Environment 1972.",
"the United Nations Conference on Human Settlements 1996.",
"the United Nations Conference on Environment and Development 1992.",
"the United Nations Framework Convention on Climate Change."
]
},
{
"n": 43,
"stem": "The UN High Commissioner for Human Rights is appointed and approved by",
"opts": [
"the General Assembly and the Secretary-General respectively.",
"the Secretary-General and the General Assembly respectively.",
"the Security Council and the General Assembly respectively.",
"the General Assembly and the Security Council respectively."
]
},
{
"n": 44,
"stem": "While capital punishment or death penalty is not explicitly prohibited by the International Covenant on Civil and Political Rights (ICCPR), Bhutanese Constitution under Article 7 prohibits death penalty. However, Bhutan abolished death penalty in _________, prior to the adoption of the Constitution.",
"opts": [
"1984",
"2001",
"1999",
"2004"
]
},
{
"n": 45,
"stem": "The recent Parliament sitting by amending the relevant provisions of the Penal Code of Bhutan, raised the age of criminal liability of a child from 10 years of age to",
"opts": [
"12 years of age",
"above 12 years of age",
"15 years of age",
"below 18 years of age"
]
},
{
"n": 46,
"stem": "The first World-wide governmental conference or International Conference on Human Rights is popularly known as",
"opts": [
"Tehran Conference",
"World Conference on Human Rights",
"Vienna Conference",
"New York Conference"
]
},
{
"n": 47,
"stem": "Which one of the following statements best explains the principle of pacta tertis nec nocent nec prosunt?",
"opts": [
"Land that is legally deemed to be unoccupied or uninhabited.",
"Rights and obligations arising from a treaty are binding only to the parties to a treaty and not to a third State without its consent.",
"Wherever human activity is organized, there will be rules of law.",
"Right to conclude treaties."
]
},
{
"n": 48,
"stem": "Under international human rights law, the principle that no one should be returned to a country where they would face torture, cruel, inhuman or degrading treatment or punishment and other irreparable harm is called",
"opts": [
"Non-refoulement",
"Non-extradition",
"Non-returnability",
"Refoulement"
]
},
{
"n": 49,
"stem": "As per the UN Charter, which one of the following is FALSE about requesting the International Court of Justice (ICJ) to give an advisory opinion on any legal question?",
"opts": [
"The General Assembly may request the ICJ to give an advisory opinion.",
"Other organs of the UN and specialized agencies if authorized by the General Assembly may also request advisory opinions of the ICJ.",
"The Security Council may request the ICJ to give an advisory opinion.",
"Other organs of the UN and specialized agencies may also request advisory opinions of the ICJ without the authorization of the General Assembly if it pertains to the legal questions arising within the scope of their activities."
]
},
{
"n": 50,
"stem": "Her Majesty Gyalyum Sangay Choden Wangchuck, Queen Mother of Bhutan was recently awarded the individual laureate for the 2020 United Nations Population Award for",
"opts": [
"contributions in the fields of population and education.",
"contributions in the fields of population and reproductive health.",
"contributions in the fields of population and poverty reduction.",
"contributions in the fields of population and combatting human-trafficking."
]
}
]"""

FIX = {
    4: {"opts": ["Utmost Good Faith", "Good faith", "Binding obligation to treaties", "Right to conclude treaties"]},
    7: {"opts": ["the General Assembly and a decision by the Security Council.", "the Secretary-General and a decision by the Security Council.",
                 "the Security Council and a decision by the General Assembly.", "the Secretary-General and a decision by the General Assembly."]},
    25: {"stem": "The Joint Sitting of Parliament in December 2020, amending the Penal Code of Bhutan, decriminalised __________ between consenting adults."},
    33: {"stem": "Who was appointed Director-General of WHO for a five-year term by WHO member states at the Seventieth World Health Assembly in May 2017?"},
    47: {"stem": "Which one of the following statements best explains the principle of pacta tertiis nec nocent nec prosunt?"},
}
KEY = {
    1: ("b", "US President Woodrow Wilson's Fourteen Points (8 January 1918) - point XIV called for a general association of nations, which became the League of Nations."),
    2: ("b", "In the European Community (now the European Union) member States transfer sovereign powers in certain areas to common institutions whose decisions bind them; the UN, SAARC and UNDP are intergovernmental."),
    4: ("d", "Jus tractatuum (jus tractandi) is the right or capacity to conclude treaties, one of the attributes of international legal personality."),
    5: ("a", "Article 34(1) of the ICJ Statute: 'Only states may be parties in cases before the Court.' International organisations can only seek advisory opinions."),
    6: ("d", "Under the principle of attribution (conferral, or speciality) an international organisation may act only within the powers its members have attributed to it in its constituent instrument."),
    7: ("c", "UN Charter Article 4(2): admission is effected by a decision of the General Assembly upon the recommendation of the Security Council."),
    8: ("a", "In Reservations to the Genocide Convention (1951) the ICJ held that, where a treaty is silent, a reservation is permissible if it is compatible with the object and purpose of the treaty (now VCLT Article 19(c))."),
    10: ("d", "UN Charter Article 4(1): membership is open to all peace-loving States that accept the Charter obligations and are able and willing to carry them out."),
    11: ("b", "Ubi societas, ibi jus: where there is society, there is law - wherever human activity is organised there will be rules of law."),
    12: ("c", "Henry (Henri) Dunant's book 'A Memory of Solferino' (1862) led to the founding of the International Committee of the Red Cross (1863) and the first Geneva Convention (1864)."),
    13: ("b", "The term 'international organisation' is reported to have been first used by the Scottish jurist James Lorimer in the 1860s."),
    15: ("a", "UN Charter Article 6: a Member that has persistently violated the principles of the Charter may be expelled by the General Assembly upon the recommendation of the Security Council."),
    16: ("d", "The Treaty on European Union was signed at Maastricht in 1992 and entered into force in 1993."),
    18: ("b", "Article 5 of the Rome Statute lists genocide, crimes against humanity, war crimes and the crime of aggression; terrorism is not included as a separate crime."),
    19: ("c", "Article 21(2) of the Rome Statute says the Court MAY apply principles and rules of law as interpreted in its previous decisions, so statement c is false; the others reflect Article 21(1)."),
    20: ("a", "Nullum crimen sine lege requires that the crime is defined by law before the act (non-retroactivity) and that the definition is strictly construed and clear (lex certa/ stricta) - see Rome Statute Articles 22 and 24."),
    21: ("d", "Because of its special intent (dolus specialis) to destroy a group, genocide has been called the 'crime of crimes' (e.g. by the ICTR in Kambanda)."),
    22: ("b", "General Assembly resolution 66/281 (2012), proclaiming 20 March the International Day of Happiness, is 'conscious that the pursuit of happiness is a fundamental human goal' (wording first used in resolution 65/309, 2011)."),
    23: ("b", "Second-generation rights are economic, social and cultural rights, such as free education up to the tenth standard and free basic public health services (Article 9). a is third generation (collective/ environmental), c is first generation (civil and political)."),
    24: ("d", "Article 9 of the WHO Constitution: the World Health Assembly, the Executive Board and the Secretariat. There is no 'World Health Council'."),
    25: ("b", "In December 2020 a Joint Sitting of Parliament amended Sections 213 and 214 of the Penal Code so that homosexuality between adults is not 'unnatural sex'; the amendment came into force in 2021."),
    26: ("a", "Jeremy Bentham coined the expression 'international law' in his Introduction to the Principles of Morals and Legislation (1789), replacing 'law of nations'."),
    27: ("b", "The four 1958 Geneva Conventions on the Law of the Sea were prepared by the International Law Commission; the Limitation Convention (1974), Hamburg Rules (1978) and CISG (1980) were drafted by UNCITRAL."),
    30: ("d", "UN Charter Article 7: the principal organs are the General Assembly, Security Council, ECOSOC, Trusteeship Council, ICJ and Secretariat. UNESCO is a specialised agency."),
    31: ("b", "Intra vires means 'within the powers'; ultra vires means 'beyond the powers'."),
    33: ("a", "Dr Tedros Adhanom Ghebreyesus was elected by the Seventieth World Health Assembly in May 2017 (and re-elected in 2022). Dr Margaret Chan was his predecessor."),
    34: ("d", "The International Law Commission, set up by the General Assembly in 1947 under Article 13(1)(a) of the Charter, works on the progressive development and codification of international law."),
    35: ("a", "A compromis (special agreement) is the most common way two States consent to submit a particular dispute to the ICJ (ICJ Statute Article 36(1)); other means are compromissory clauses, optional clause declarations and forum prorogatum."),
    36: ("c", "The General Agreement on Tariffs and Trade (1947) was taken from the commercial-policy chapter of the Havana Charter and applied provisionally when the ITO never came into being."),
    37: ("a", "The Factory at Chorzów case (Germany v. Poland, 1927-1928) was decided by the Permanent Court of International Justice: a breach of an engagement involves an obligation to make reparation in an adequate form."),
    38: ("c", "Bhutan recognised Bangladesh on 6 December 1971, a few hours before India on the same day, and is regarded as the first country to recognise it."),
    39: ("a", "UNCLOS Articles 87 and 89: the high seas are open to all States, coastal or land-locked (freedom of navigation and other freedoms), and no State may claim sovereignty over them."),
    41: ("c", "Enemy ships and goods captured at sea are 'prize', adjudicated by prize courts; 'booty' is enemy movable property captured on land."),
    42: ("a", "UNEP was established by General Assembly resolution 2997 (XXVII) in December 1972, following the Stockholm Conference on the Human Environment (June 1972)."),
    43: ("b", "Under General Assembly resolution 48/141 (1993) the High Commissioner is appointed by the Secretary-General and approved by the General Assembly."),
    44: ("d", "Bhutan abolished the death penalty by royal decree in 2004; Article 7 of the Constitution (2008) states that a person shall not be subjected to capital punishment."),
    46: ("a", "The International Conference on Human Rights held in Tehran in 1968 (Proclamation of Tehran) was the first; the World Conference on Human Rights in Vienna was held in 1993."),
    47: ("b", "Pacta tertiis nec nocent nec prosunt: a treaty does not create obligations or rights for a third State without its consent (VCLT Article 34)."),
    50: ("b", "The UN Population Award honours outstanding contributions to population and reproductive health. Her Majesty, a UNFPA Goodwill Ambassador since 1999, was the 2020 individual laureate for championing sexual and reproductive health and rights and ending violence against women and children."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Under Article 22 of the Vienna Convention on Diplomatic Relations (1961), the premises of a diplomatic mission:", [
        "Are inviolable, and agents of the receiving State may not enter them without the consent of the head of the mission",
        "Are part of the territory of the sending State",
        "May be entered by the police of the receiving State with a court warrant",
        "Are inviolable only during an armed conflict"], "a",
            "Article 22: the premises of the mission are inviolable; agents of the receiving State may not enter without the head of mission's consent, and the receiving State must protect them. They do not become the sending State's territory."),
    new_mcq(2, T, "Under Article 53 of the Vienna Convention on the Law of Treaties (1969), a treaty is void if, at the time of its conclusion, it conflicts with:", [
        "A resolution of the UN General Assembly",
        "A peremptory norm of general international law (jus cogens)",
        "The domestic law of one of the parties",
        "An earlier treaty between the same parties"], "b",
            "Article 53: a treaty that conflicts with a peremptory norm (a norm accepted by the international community as a whole from which no derogation is permitted) is void."),
    new_mcq(3, T, "Under Article 18 of the UN Charter, decisions of the General Assembly on important questions (such as recommendations on peace and security and the admission of new members) are made by:", [
        "A simple majority of the members present and voting",
        "A two-thirds majority of the members present and voting",
        "Consensus of all members",
        "A two-thirds majority including the five permanent members of the Security Council"], "b",
            "Article 18(2): important questions need a two-thirds majority of members present and voting; other questions need a simple majority (Article 18(3)). Each member has one vote."),
    new_mcq(4, T, "In the Reparation for Injuries Suffered in the Service of the United Nations advisory opinion (1949), the International Court of Justice held that the United Nations:", [
        "Has no legal personality because it is not a State",
        "Is an international person capable of possessing rights and duties and of bringing an international claim",
        "Has the same rights and duties as a State",
        "Can bring claims only against its own Member States"], "b",
            "The ICJ found that the UN has international legal personality (though not the same as a State) and capacity to bring an international claim for injury to its agents, even against a non-member."),
    new_mcq(5, T, "The Motor Vehicles Agreement signed in Thimphu in June 2015 for the regulation of passenger, personnel and cargo vehicular traffic is between:", [
        "Bangladesh, Bhutan, India and Nepal (BBIN)",
        "All the member States of SAARC",
        "All the member States of BIMSTEC",
        "Bhutan and India only"], "a",
            "The BBIN Motor Vehicles Agreement was signed by the transport ministers of Bangladesh, Bhutan, India and Nepal in Thimphu on 15 June 2015."),
    new_mcq(6, T, "Under Article 57 of the UN Convention on the Law of the Sea (1982), the exclusive economic zone shall not extend beyond:", [
        "12 nautical miles from the baselines",
        "24 nautical miles from the baselines",
        "200 nautical miles from the baselines",
        "350 nautical miles from the baselines"], "c",
            "Article 57: the EEZ extends up to 200 nautical miles from the baselines from which the breadth of the territorial sea is measured (territorial sea up to 12 nm, contiguous zone up to 24 nm)."),
    new_mcq(7, T, "Under Article 40(3)(a) of the Convention on the Rights of the Child (1989), States Parties shall seek to establish:", [
        "A minimum age below which children shall be presumed not to have the capacity to infringe the penal law",
        "Life imprisonment for children only for the most serious crimes",
        "A rule that children above 12 years are tried as adults",
        "A single minimum age of criminal responsibility of 18 years for all States"], "a",
            "Article 40(3)(a) requires a minimum age of criminal responsibility; the CRC does not fix the age (the Committee on the Rights of the Child recommends at least 14). Article 37 forbids capital punishment and life imprisonment without release for offences committed under 18."),
    saq(2, T, "Define and compare the concept of first-generation, second-generation and third-generation human rights by providing examples from the rights enshrined in Bhutanese Constitution.",
        [("Definitions: the 'three generations' classification (Karel Vasak, 1977) follows liberty, equality, fraternity; first = civil and political rights, second = economic, social and cultural rights, third = collective/ solidarity rights", 1.5),
         ("Comparison: first are mostly negative (State restraint), immediately enforceable (ICCPR); second are positive, need resources, progressive realisation (ICESCR); third belong to groups/ peoples, mostly soft law; all rights indivisible and interdependent", 1.5),
         ("Bhutan examples: first - Article 7 fundamental rights (life, liberty and security; freedom of speech and expression; right to vote; equality before the law; no torture or capital punishment), justiciable; second - Article 9 principles of State policy (free education up to the tenth standard, free basic public health services, right to work), not enforceable in court; third - Article 5 environment (60% forest cover, trustee of the environment), GNH (Article 9), right to development/ peace", 2)],
        """The division of human rights into three 'generations' was proposed by Karel Vasak (1977), following the French revolutionary ideals of liberty, equality and fraternity.
First-generation rights are civil and political rights (liberty): the right to life, liberty and security of the person, freedom from torture, freedom of speech, religion and assembly, the right to vote and a fair trial (UDHR Articles 3-21, ICCPR). They mainly require the State not to interfere (negative rights) and are immediately enforceable in court.
Second-generation rights are economic, social and cultural rights (equality): the rights to work, fair wages, social security, education, health, housing and culture (UDHR Articles 22-27, ICESCR). They require positive action and resources from the State and are realised progressively.
Third-generation rights are collective or solidarity rights (fraternity): the rights to development, peace, a clean and healthy environment, self-determination and to share in the common heritage of mankind. They belong to peoples and groups and are found mostly in declarations and soft law.
Comparison: first-generation rights limit State power, second-generation rights demand State provision, and third-generation rights need cooperation among States and peoples. The classification is historical, not a ranking: the Vienna Declaration (1993) stresses that all human rights are universal, indivisible, interdependent and interrelated.
Examples from the Constitution of the Kingdom of Bhutan (2008):
- First generation - Article 7 (Fundamental Rights): the right to life, liberty and security of person; freedom of speech, opinion and expression; freedom of thought, conscience and religion; the right to vote; equality before the law; freedom from torture, cruel, inhuman or degrading treatment and from capital punishment. These are justiciable: a person may move the courts to enforce them.
- Second generation - mainly Article 9 (Principles of State Policy): the State shall provide free education to all children up to the tenth standard and free access to basic public health services, and endeavour to secure the right to work and fair conditions. These guide the State but are not enforceable in court.
- Third generation - Article 5 (Environment): the duty to conserve the environment, a minimum of 60% of the land under forest cover for all time and every Bhutanese as a trustee of the natural resources; Article 9: conditions that enable the pursuit of Gross National Happiness; and Bhutan's support for the right to development and to a healthy environment."""),
    saq(3, T, "The Kingdom of Bodhiyana and the Republic of Doklamistan are two neighbouring states. At some point of time, the Kingdom of Bodhiyana placed its armed troops at the border of the Republic of Doklamistan (however, within the territory of the Kingdom of Bodhiyana). As a result, the Republic of Doklamistan fired two ballistic missiles onto the territory of the Kingdom of Bodhiyana. The Republic of Doklamistan justifies its acts on basis of self-defense. Briefly explain if the Republic of Doklamistan’s action is justified in light of the legality of doctrine of use of force.",
        [("Rule: Article 2(4) UN Charter prohibits the threat or use of force (customary, jus cogens); only exceptions - Security Council action under Chapter VII and self-defence under Article 51", 1.5),
         ("Article 51 needs an 'armed attack' (Nicaragua: most grave form of force); deploying troops inside one's own territory is not an armed attack; anticipatory self-defence (if accepted at all) needs an imminent attack - Caroline test: necessity 'instant, overwhelming, leaving no choice of means, and no moment for deliberation'; pre-emptive force against a potential threat is unlawful", 2),
         ("Also necessity and proportionality, report to the Security Council; conclusion: missile strikes not justified - Doklamistan used unlawful force (possibly aggression, GA res 3314), engages State responsibility; Bodhiyana may act in self-defence and refer to the Security Council; dispute to be settled peacefully (Art. 2(3), 33)", 1.5)],
        """No, Doklamistan's action is not justified.
1. The rule: Article 2(4) of the UN Charter obliges all States to refrain from the threat or use of force against the territorial integrity or political independence of any State. The prohibition is also customary international law and is widely regarded as jus cogens. The Charter allows only two exceptions: enforcement action authorised by the Security Council under Chapter VII (Article 42) and the inherent right of individual or collective self-defence under Article 51.
2. Self-defence requires an 'armed attack'. Article 51 applies 'if an armed attack occurs'. In Nicaragua v. United States (1986) the ICJ described an armed attack as the most grave form of the use of force, judged by its scale and effects. Bodhiyana merely placed troops on its own side of the border. That is not an armed attack and is not even a use of force against Doklamistan; at most it might be a show of force or, if accompanied by threats, a threat of force - which allows diplomatic protest and a complaint to the Security Council, not armed retaliation.
3. Anticipatory self-defence: even States that accept it require an imminent attack, applying the Caroline test (1837): a necessity of self-defence that is 'instant, overwhelming, leaving no choice of means, and no moment for deliberation'. There is no evidence that Bodhiyana was about to attack; pre-emptive force against a possible future threat is not lawful.
4. Necessity and proportionality: self-defence must be necessary (no peaceful alternative) and proportionate, and the measures must be reported immediately to the Security Council. Firing ballistic missiles into Bodhiyana's territory in response to troop deployments fails both tests.
Conclusion: Doklamistan has itself violated Article 2(4); the missile strikes could amount to an act of aggression (General Assembly resolution 3314 (XXIX), Article 3(b): bombardment or use of weapons against the territory of another State). Doklamistan bears international responsibility and must make reparation; Bodhiyana may respond in necessary and proportionate self-defence and refer the matter to the Security Council. Both should settle the dispute peacefully (Articles 2(3) and 33)."""),
    saq(4, T, "What are the criteria for statehood and how are these criteria otherwise known as?",
        [("Article 1 of the Montevideo Convention on the Rights and Duties of States (1933): (a) a permanent population, (b) a defined territory, (c) government, (d) capacity to enter into relations with other States - each briefly explained", 3),
         ("Known as the 'Montevideo criteria' (the traditional/ objective criteria of statehood); widely accepted as customary international law", 1),
         ("Note: recognition - declaratory vs constitutive theory; other factors sometimes added: independence, legality of creation (self-determination, no unlawful use of force)", 1)],
        """The criteria for statehood are set out in Article 1 of the Montevideo Convention on the Rights and Duties of States (1933): 'The State as a person of international law should possess the following qualifications: (a) a permanent population; (b) a defined territory; (c) government; and (d) capacity to enter into relations with the other States.'
(a) Permanent population: a stable community living on the territory; no minimum size is required (e.g. Nauru, Tuvalu).
(b) Defined territory: a reasonably stable territorial base; boundaries need not be fully settled or undisputed (Israel in 1948, North Sea Continental Shelf cases).
(c) Government: an effective government exercising control over the population and territory, both internally and externally.
(d) Capacity to enter into relations with other States: independence - the State is not subject to the legal authority of another State and can conduct its own foreign relations.
These criteria are commonly known as the 'Montevideo criteria' - the traditional or objective criteria of statehood - and are generally accepted as reflecting customary international law.
In addition: under the declaratory theory a State exists once it meets these criteria, and recognition only acknowledges the fact; under the constitutive theory recognition by other States creates its legal personality. Modern practice also considers whether the entity was created lawfully (respect for self-determination, no unlawful use of force or apartheid - e.g. non-recognition of Southern Rhodesia and Northern Cyprus)."""),
]
C1 = """CASE I
Within a span of a few months, the entire mankind has been reduced to a state of disarray with the outbreak of the extremely contagious Covid-19. The panic amongst people is well-founded in light of over 100 million confirmed cases of Covid-19, and more than 2 million reported deaths. Global economy is hard-hit and social and economic inequalities are rising exponentially.
In the midst of this pandemic, many conspiracy theories are doing rounds. However, the origin of the virus is widely considered to be Pandaya Province in the Republic of Rendeveria (Rendeveria). Many suits are filed in different parts of the world in their respective domestic courts seeking damages for loss of lives and economic losses.
According to the Rendeveria Morning Post, the first case of Covid-19 was recorded on November 17, 2019 in the Pandaya Province, with five new cases reported on average per day in the weeks thereafter. Rendeveria alleged that it is the mistakes of the local Rendeverian government that gave the disease a critical month-long head start. However, there are reliable claims that Rendeverian government indeed suppressed or silenced the report of outbreak by doctors or clinicians in the Pandaya Province.
A study by the UK’s University of South Hampton indicated that had Rendeveria authorities acted three weeks earlier than they did, the geographic proliferation of the virus would have been suggestively smaller, and the number of cases would have been reduced by 95 percent. However, Rendeveria reported the case to the World Health Organization (WHO) only on 31 December 2019.
The Kingdom of Takistan (Takistan) is a neighbouring State to Rendeveria. Rendeveria was overtime able to reduce the spread of virus drastically through hard lockdowns and other measures. Takistan, a democratic constitutional monarchy founded on a strong democratic values and individual freedoms found extremely difficult to contain the virus. Takistan’s tourism business is completely stalled, hospitals are overwhelmed by Covid-19 patients, and its economy is fully stretched.
Takistan is weighing the possibility of filing the case before the International Court of Justice (ICJ) against Rendeveria claiming 15 billion USD as damages for Rendeveria’s in-action and delay in reporting the outbreak in timely manner that could have helped reduced the impact of virus.
You are the Attorney General of Takistan. Takistan government asked you to study if Takistan can legally file case against Rendeveria and succeed in its claims. Answer the following questions based on relevant treaties or conventions, case law and earlier practices."""
C2 = """CASE II
The government of the day is confronted with many challenges relating to its fight against the Covid-19 pandemic. The government had to make many decisions both popular and unpopular in its efforts to combating the pandemic. One such decision is the executive decision to import and distribute tobacco products within the country through Duty Free outlets. However, Section 11(b) of the Tobacco Control Act (Amendment Act of 2014) prohibits the sell and distribution of tobacco and tobacco products in the country. Many sections of the population have raised concerns regarding the government’s decision to distribute the tobacco products in the country. Some local governments have refused to distribute the tobacco products in their Dzongkhags both on religious ground and constitutional ground.
The People’s Democratic Party has openly challenged the government’s decision citing it as unconstitutional. However, the government and the Office of the Attorney General have maintained that the exigency of the situation of Covid-19 allows the government to distribute tobacco products to curb the illegal import and smuggling of tobacco products as a measure to combat the import of Covid-19 into Bhutan by the smugglers.
Another such decision is temporary suspension of some of the provisions of the Pay Revision Act through executive orders relating to public servants’ travel entitlements.
These issues are discussed in both mainstream media and social media. Some argued that the government violated the provisions of the Constitution, particularly provisions relating to the separation of powers. However, some argued that the government acted within its constitutional power.
Note that no state of emergency was declared as of now. In light of the above facts, answer the following questions:"""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("law2020", 1, T, C1, items=[
    it("1. Examine the potential liability of Rendeveria under the International Health Regulations (IHR). Your answer must clearly state the responsibility of Rendeveria under the WHO’s IHR and whether Rendeveria violated that responsibility, and if there are any challenges in enforcing the claim.", 10,
       [("IHR (2005): binding on WHO members under Articles 21-22 WHO Constitution; purpose - prevent and respond to international spread of disease; duties: surveillance/ core capacities, assess events (Annex 2 decision instrument), notify WHO within 24 hours of assessing an event that may constitute a PHEIC (Art. 6), share information on unexpected/ unusual events (Art. 7), keep informing and respond to WHO verification requests (Arts 6(2), 10)", 3.5),
        ("Breach: first case 17 November 2019, cases rising, clinicians silenced, notification only 31 December - failure to assess and notify within 24 hours and to share information; suppression of reports is conduct of State organs (local and central government); delay of weeks", 3),
        ("Challenges: IHR has no binding court or compensation mechanism - Art. 56 disputes by negotiation, then the WHO Director-General, arbitration only if both States accepted it; WHO Constitution Art. 75 allows ICJ referral but needs a dispute about interpretation/ application not settled by negotiation or the Health Assembly; proof of facts and of causation (Takistan's losses also from its own response); political cost; Rendeveria may deny jurisdiction", 3.5)],
       """1. The obligations. The International Health Regulations (2005) are binding on all WHO Member States, including Rendeveria and Takistan, having been adopted by the World Health Assembly under Articles 21 and 22 of the WHO Constitution. Their purpose is to prevent, protect against, control and respond to the international spread of disease in ways that avoid unnecessary interference with traffic and trade. The key duties are:
- to develop core capacities to detect, assess and report events (surveillance);
- to assess events in its territory using the decision instrument in Annex 2 and to notify WHO, through the National IHR Focal Point, within 24 hours of assessment of all events which may constitute a public health emergency of international concern (PHEIC), and to continue to communicate timely, accurate and detailed public health information (Article 6);
- to provide WHO with all relevant information on unexpected or unusual public health events, whatever their origin (Article 7);
- to respond to WHO requests for verification (Article 10).
2. Was there a breach? On the facts, the first case was recorded on 17 November 2019 and about five new cases occurred daily; a new, unexplained, clustered pneumonia is exactly the kind of unusual event the Annex 2 instrument flags. Yet Rendeveria notified WHO only on 31 December 2019, some six weeks later, and its authorities suppressed or silenced the reports of doctors. The conduct of local and central government officials is conduct of the State. Takistan can therefore argue that Rendeveria failed to assess and notify within the required time and failed to share information, in breach of Articles 6 and 7 (and the general duty of cooperation).
3. Challenges in enforcing the claim:
(i) No enforcement or compensation mechanism: the IHR contain no provision on liability or damages. Under Article 56 disputes are to be settled by negotiation or other peaceful means, then may be referred to the WHO Director-General, and go to arbitration only if both States have accepted compulsory arbitration.
(ii) ICJ jurisdiction: Article 75 of the WHO Constitution refers disputes on its interpretation or application that are not settled by negotiation or by the Health Assembly to the ICJ. Takistan would have to show that the dispute falls under the WHO Constitution (the IHR are adopted under it) and that negotiation was tried; Rendeveria would contest jurisdiction, and Rendeveria may have reservations.
(iii) Evidence: proving what Rendeveria knew and when, when the information is controlled by Rendeveria.
(iv) Causation and quantum: Takistan must show that its losses (USD 15 billion) were caused by the delay and not by the pandemic in general or its own policy choices; experts' estimates (the 95% study) are contestable.
(v) Political and diplomatic costs, and the fact that many States, not only Takistan, were affected.
Conclusion: there is an arguable breach of the IHR, but a claim for damages faces serious jurisdictional, evidential and causation obstacles."""),
    it("2. Examine if Takistan can claim that Rendeveria violated the no-harm principle? Your answer must clearly state the concept of the no-harm principle in light of the provisions of the relevant international law document(s) and case laws.", 7,
       [("Concept: sic utere tuo ut alienum non laedas - a State must not use or allow its territory to be used to cause significant harm to other States; obligation of due diligence (conduct, not result)", 1.5),
        ("Sources: Trail Smelter arbitration (1938/1941); Corfu Channel (ICJ 1949 - every State's obligation not to allow knowingly its territory to be used for acts contrary to the rights of other States); Stockholm Declaration Principle 21 and Rio Declaration Principle 2; Nuclear Weapons AO (1996); Pulp Mills (2010) - due diligence, notification and cooperation", 3),
        ("Application: Rendeveria knew of the outbreak, suppressed reports, delayed notification - failure of due diligence; significant transboundary harm to Takistan; difficulties: principle developed for environmental harm, standard of due diligence, proof of knowledge and causation; conclusion - arguable claim", 2.5)],
       """Concept. The no-harm principle (sic utere tuo ut alienum non laedas - use your own property so as not to injure that of another) is a rule of customary international law: every State must use due diligence to prevent activities within its territory or under its control from causing significant harm to other States. It is an obligation of conduct (to take reasonable, appropriate measures), not of result.
Sources:
- Trail Smelter arbitration (United States v. Canada, 1938 and 1941): no State has the right to use or permit the use of its territory in such a manner as to cause injury by fumes in or to the territory of another, when the case is of serious consequence and the injury is established by clear and convincing evidence.
- Corfu Channel case (United Kingdom v. Albania, ICJ 1949): every State's obligation not to allow knowingly its territory to be used for acts contrary to the rights of other States; Albania was liable for failing to warn of mines it knew about.
- Stockholm Declaration 1972, Principle 21, and Rio Declaration 1992, Principle 2: States have the responsibility to ensure that activities within their jurisdiction or control do not cause damage to other States.
- Legality of the Threat or Use of Nuclear Weapons (ICJ advisory opinion, 1996) confirmed this as part of general international law; Pulp Mills (Argentina v. Uruguay, ICJ 2010) linked it to due diligence and procedural duties to notify and cooperate.
Application: Rendeveria knew (or must have known) of a dangerous, spreading disease in Pandaya from November 2019, suppressed doctors' warnings and delayed notification. Like Albania in Corfu Channel, it failed to warn other States of a known danger arising in its territory, and the omission contributed to significant harm in Takistan (deaths, health system overload, economic collapse). Takistan can argue a failure of due diligence.
Difficulties: the principle was developed for environmental and physical transboundary harm and has not been applied by a court to the spread of disease; the standard of due diligence depends on what was known and possible at the time; and Takistan must prove the causal link between the delay and its specific harm. The claim is arguable but untested."""),
    it("3. Examine if Rendeveria’s delay in reporting the outbreak constitute internationally wrongful act? Explain your answer in light of the conditions or elements of an international wrongful act of a State.", 6,
       [("ILC Articles on State Responsibility (2001) Art. 1-2: every internationally wrongful act entails responsibility; two elements - conduct (act or omission) attributable to the State + breach of an international obligation in force for that State; damage not a separate element for the wrong itself", 2),
        ("Attribution: conduct of State organs at any level - central or local government, health officials (Art. 4), including ultra vires acts (Art. 7); omissions count", 2),
        ("Breach: IHR Arts 6-7 notification and information duties, no-harm due diligence; no circumstance precluding wrongfulness (force majeure, distress, necessity - not met; necessity cannot excuse); conclusion: yes, a wrongful act - consequences: cessation, reparation (Arts 30-31), subject to causation", 2)],
       """Under the ILC Articles on Responsibility of States for Internationally Wrongful Acts (2001), which largely reflect customary law, every internationally wrongful act of a State entails its international responsibility (Article 1). There is an internationally wrongful act when conduct consisting of an action or omission (a) is attributable to the State under international law, and (b) constitutes a breach of an international obligation of the State (Article 2). Damage is not a separate condition of the wrongful act, though it matters for reparation.
(a) Attribution: the conduct of any State organ - legislative, executive or judicial, central or local (Article 4) - is attributable to the State, even if the organ exceeds its authority (Article 7). The Pandaya provincial authorities and the central government officials who silenced doctors and delayed reporting are State organs; Rendeveria cannot escape by blaming 'mistakes of the local government'. An omission (failure to notify) is conduct just as much as an act.
(b) Breach of an international obligation: Rendeveria was bound by the IHR (2005) - notify WHO within 24 hours of assessing an event that may constitute a PHEIC (Article 6) and share information on unusual events (Article 7) - and by the customary no-harm/ due diligence duty. Recording cases from 17 November and notifying only on 31 December, while suppressing information, does not conform to these obligations (Article 12: a breach occurs when conduct is not in conformity with what the obligation requires).
No circumstance precluding wrongfulness applies: there was no force majeure or distress preventing notification, and necessity (Article 25) cannot justify concealment.
Conclusion: the delay is an internationally wrongful act. Rendeveria must cease it and make full reparation for the injury caused (Articles 30-31), but Takistan must still prove the causal link between the delay and the damage it claims."""),
    it("4. Assuming that Renderveria did not consent to the ICJ’s jurisdiction, which is the pre-requisite for bringing case before the ICJ, examine if the people of Takistan can file class-action suit against the State of Rendeveria before the domestic court of Takistan for damages?", 7,
       [("They can file, but the suit will likely fail: State immunity - par in parem non habet imperium; sovereign equality; customary law (Jurisdictional Immunities of the State, Germany v. Italy, ICJ 2012); UN Convention on Jurisdictional Immunities of States and Their Property 2004 (not yet in force) and national immunity laws", 2.5),
        ("Restrictive immunity: acta jure imperii (public health regulation, reporting, lockdowns - sovereign acts) immune vs acta jure gestionis (commercial) not immune; exceptions - commercial activity, territorial tort exception (UNCSI Art. 12 - act or omission must occur in whole or part in the forum State, author present there) - not met here; no human rights/ jus cogens exception (Germany v. Italy)", 2.5),
        ("Further obstacles: immunity from execution of any judgment (State property); Rendeveria may not appear; diplomatic tension; example - suits filed in some domestic courts against the State where the virus originated (one US default judgment was later attacked on immunity grounds); better routes - diplomatic claim/ espousal, negotiation, WHO mechanisms", 2)],
       """The people of Takistan can physically file such a suit, but it is very likely to be dismissed because of State immunity.
1. Principle of State immunity: under customary international law, based on the sovereign equality of States (par in parem non habet imperium - an equal has no authority over an equal), a State cannot be sued in the courts of another State without its consent. The ICJ confirmed this as customary law in Jurisdictional Immunities of the State (Germany v. Italy: Greece intervening, 2012). The UN Convention on Jurisdictional Immunities of States and Their Property (2004, not yet in force) and national statutes codify it.
2. Restrictive immunity: most States now grant immunity only for sovereign acts (acta jure imperii) and not for private or commercial acts (acta jure gestionis). Rendeveria's handling of the outbreak - disease surveillance, reporting to WHO, controlling information and imposing lockdowns - is an exercise of governmental authority, so it is covered by immunity.
3. Exceptions do not help: the commercial activity exception does not apply. The territorial tort exception (UNCSI Article 12) covers death, injury or damage caused by an act or omission occurring in whole or in part in the territory of the forum State with the author present there; Rendeveria's omissions took place in Rendeveria. In Germany v. Italy the ICJ held that even serious violations of human rights or jus cogens do not remove immunity.
4. Even if a Takistan court gave judgment, Rendeveria's property in Takistan used for public purposes (embassy, central bank assets) is immune from execution, so the judgment could not be enforced. Suits of this kind have been filed in other countries' courts against the State where the virus first appeared; they face the same immunity barrier and invite diplomatic retaliation.
5. Better routes: Takistan may espouse its nationals' claims through diplomatic protection after local remedies (normally in Rendeveria) and press a State-to-State claim by negotiation, mediation or any available WHO/ IHR mechanism, or seek a political settlement or cooperation package.
Conclusion: a class action in Takistan's domestic courts is legally possible to file but would almost certainly fail on State immunity, unless Rendeveria waives its immunity."""),
])
Q += case("law2020", 2, T, C2, items=[
    it("1. Explain the concept of the separation of powers in light of the relevant provision(s) of the Constitution of Bhutan. Do the government decisions to distribute tobacco products and suspend part of the Pay Revision Act violate the constitutional provision(s)?", 10,
       [("Concept: Montesquieu - legislative, executive and judicial powers in separate organs with checks and balances, to prevent abuse and protect rights; rule of law", 2),
        ("Constitution: Article 1 - separation of the Executive, the Legislature and the Judiciary and no encroachment on each other's powers except as the Constitution provides; Parliament makes and amends laws (Article 10, legislative procedure Article 13); Lhengye Zhungtshog exercises executive power and must act according to law (Article 20); Judiciary (Article 21) interprets laws, Supreme Court guardian of the Constitution, final authority on interpretation; Constitution supreme - laws inconsistent are void", 3.5),
        ("Application: an Act of Parliament (Tobacco Control Act as amended 2014 - sale and distribution prohibited) can be changed only by Parliament; an executive decision cannot override or suspend it - encroachment on legislative power, against rule of law; same for suspending provisions of the Pay Revision Act by executive order; exigency of Covid-19 without a proclamation of emergency gives no extra power; possible ordinances/ urgent bills, or rules under the Act if the Act allows", 3),
        ("Conclusion: both decisions likely unconstitutional (ultra vires); remedy - petition to the High Court/ Supreme Court (Article 21 jurisdiction), Parliament's oversight, government to seek amendment through Parliament; local governments' refusal and the party's challenge", 1.5)],
       """Concept. The separation of powers (Montesquieu) means that the three functions of government - making laws (legislature), carrying them out (executive) and interpreting them and deciding disputes (judiciary) - are given to separate organs, each checking the others, so that no one organ holds unlimited power and the rights of citizens and the rule of law are protected.
Constitution of Bhutan:
- Article 1 (Kingdom of Bhutan) declares the Constitution the supreme law and provides that there shall be separation of the Executive, the Legislature and the Judiciary, and that no encroachment on each other's powers is permissible except to the extent provided for by the Constitution.
- Article 10 (Parliament) vests legislative power in Parliament (the Druk Gyalpo, the National Council and the National Assembly), and Article 13 sets out the procedure for passing and amending Bills - only Parliament can make, amend or repeal an Act.
- Article 20 (The Executive) vests executive power in the Lhengye Zhungtshog, which must act in accordance with the Constitution and the laws.
- Article 21 (The Judiciary) vests judicial authority in the Royal Courts of Justice; the Supreme Court is the guardian of the Constitution and the final authority on its interpretation.
Application:
(i) Tobacco: the Tobacco Control Act, as amended in 2014, prohibits the sale and distribution of tobacco and tobacco products in the country. Importing and distributing tobacco through duty-free outlets by an executive decision is contrary to an Act of Parliament. The executive cannot suspend, waive or override a statute; to change the policy it must bring an amendment Bill to Parliament. The good intention (curbing smuggling to keep out Covid-19) does not create a legal power - no emergency had been proclaimed.
(ii) Pay Revision Act: entitlements fixed by an Act of Parliament cannot be suspended by executive orders. Unless the Act itself gives the government power to vary or suspend them, the orders are ultra vires and encroach on the legislative function; the proper course is an amendment by Parliament (an urgent Bill if needed).
Conclusion: both decisions appear to violate the constitutional separation of powers and the rule of law and are ultra vires. Affected persons, the opposition party or local governments may challenge them before the courts, which may declare them void; Parliament may also hold the government to account through questions and motions. (Whether a particular Act contains a delegated power that the government relied on would need to be checked.)"""),
    it("2. Would your answer be different if the state of emergency is declared? Explain your answer by clearly stating the procedure for declaring state of emergency and whether Covid-19 situation can be considered as one of the emergencies covered under Article 33 of the Constitution.", 10,
       [("Article 33 grounds: emergency where sovereignty, security and territorial integrity are threatened by external aggression or armed rebellion; a public emergency or calamity that threatens or affects the nation or part of it; (also financial emergency) - Covid-19 pandemic can fall under 'public emergency or calamity'", 3),
        ("Procedure: proclamation by the Druk Gyalpo on the written advice of the Prime Minister/ Lhengye Zhungtshog; laid before Parliament, approved at a Joint Sitting (held within 21 days of the motion, or the proclamation lapses); limited duration, renewed only with Parliament's approval; revocation", 3),
        ("Effect: emergency powers to the executive to take measures needed to deal with the emergency, enforcement of some Article 7 fundamental rights may be suspended; but powers limited to what is necessary and connected to the emergency; Constitution remains supreme, courts still review", 2),
        ("Answer: yes, partly different - measures to fight the pandemic (e.g. temporary orders) could be lawful under a valid proclamation; but distributing tobacco against the Tobacco Control Act and cutting allowances must be necessary for the emergency and proportionate - doubtful link; Parliament's role remains; also Disaster Management Act 2013 for disasters", 2)],
       """Yes, the answer could be partly different, but only within limits.
Grounds under Article 33 (Emergency): the Druk Gyalpo may proclaim an emergency (i) if the sovereignty, security and territorial integrity of Bhutan or any part of it is threatened by external aggression or armed rebellion; and (ii) where a public emergency or calamity exists which threatens or affects the nation as a whole or part of it. Article 33 also provides for a financial emergency where the financial stability or credit of Bhutan is threatened. A pandemic such as Covid-19 that threatens the life and health of the whole population can reasonably be treated as a 'public emergency or calamity', so Covid-19 can be covered by Article 33.
Procedure: the Druk Gyalpo proclaims the emergency on the written advice of the Prime Minister (the Lhengye Zhungtshog). The Proclamation must be laid before Parliament and approved by a joint sitting; a joint sitting must be held at the earliest date within twenty-one days from the day the motion is received, failing which the Proclamation lapses. It operates only for the period Parliament approves, may be continued only with Parliament's approval, and may be revoked by a further proclamation. (Bhutan's Disaster Management Act 2013 also provides for declaring a disaster and emergency measures under the law.)
Effect: while a Proclamation of Emergency is in operation the government may take extraordinary measures needed to deal with the emergency, and the enforcement of certain fundamental rights under Article 7 (such as freedom of movement, speech, assembly and association) may be suspended, but not all rights. Emergency powers must still be exercised for the purpose of the emergency, in good faith and proportionately; the Constitution stays supreme and the courts can review abuse.
Application: under a valid proclamation, temporary measures that are really needed to fight Covid-19 (border controls, curbs on movement, temporary reallocation of public funds and suspending travel to save resources) would stand on a much stronger legal footing, and suspending travel entitlements could be justified as an economic measure linked to the crisis if approved through the emergency process. Distributing tobacco despite the Tobacco Control Act is harder to justify: the government would have to show it is necessary and proportionate to stop Covid-19 entering through smugglers (rather than, e.g., stronger border enforcement), and the public health purpose of the Act and religious concerns weigh against it. So a declared emergency widens the government's powers but does not give it unlimited power to set aside Acts of Parliament."""),
    it("3. Assume that the Chief of Police requested the Supreme Court to cancel the bail of existing court cases (gold and other cross-border smuggling cases) to prevent the imports of Covid-19 into the country. The request claims that some of the people arrested for smuggling and released on bail are suspected of smuggling tobacco products into the country. Also assume that the Chief Justice of Bhutan accepted the request and issued an order to all the courts to automatically cancel the bails of over 60 accused. Examine the constitutional impact(s) of such order or the constitutionality of the order based on the relevant provisions of the procedural law and the Constitution of Bhutan.", 10,
       [("Bail under the Civil and Criminal Procedure Code: granted or cancelled by the court seized of the case, on an individual basis - application by the prosecution, hearing, grounds (breach of bail conditions, risk of flight, tampering, new offence); presumption of liberty and innocence", 3),
        ("Constitution Article 7 fundamental rights: right to life, liberty and security; no arbitrary arrest or detention, deprivation of liberty only in accordance with law; presumption of innocence; equal protection of the law; due process/ right to be heard and to counsel; Article 21 independence of the judiciary and judicial (not administrative) decisions", 3.5),
        ("Impact: a blanket administrative order by the Chief Justice at the request of the executive (police) cancels bail without hearing or individual reasons, based on suspicion - violates due process and natural justice, interferes with independence of trial courts, separation of powers (executive influence on judiciary), arbitrary detention; suspicion of tobacco smuggling is not a ground for cancelling bail in other cases; Covid-19 aim not rationally linked", 2.5),
        ("Conclusion: unconstitutional and void; remedy - each accused may apply to the court/ writ (habeas corpus) to the High Court/ Supreme Court; proper course - prosecution applies case by case, new offence charged separately", 1)],
       """Such an order would very likely be unconstitutional.
1. Procedural law on bail: under the Civil and Criminal Procedure Code of Bhutan, release on bail and its cancellation are judicial decisions taken by the court before which the case is pending, in each individual case. The prosecution may apply to cancel bail, the accused must be heard, and the court must give reasons based on recognised grounds - for example breach of bail conditions, a real risk of absconding, tampering with witnesses or evidence, or committing a fresh offence while on bail. Mere suspicion, without evidence tested in court, is not enough, and a suspicion of tobacco smuggling is a separate matter to be investigated and charged on its own.
2. Constitutional rights (Article 7): every person has the right to life, liberty and security of person and shall not be deprived of them except in accordance with law; no person shall be subjected to arbitrary arrest or detention; a person charged with a penal offence has the right to be presumed innocent until proven guilty according to law; all persons are equal before the law and entitled to equal and effective protection of the law; and every person has the right to consult and be represented by a counsel (due process). An automatic, blanket cancellation of bail for over 60 accused, without notice, hearing or individual reasons, deprives them of liberty arbitrarily and denies due process and the presumption of innocence.
3. Separation of powers and judicial independence (Articles 1 and 21): the Chief of Police (executive) asked the Chief Justice to cancel bail by an administrative order. Judicial decisions in pending cases belong to the trial courts, which must decide independently on the facts and law; an order by the Chief Justice directing all courts how to decide individual cases interferes with that independence, and acting on an executive request mixes the executive and judicial functions. The Chief Justice's administrative authority over the courts does not extend to deciding cases without a hearing.
4. Purpose and proportionality: the stated aim - preventing the import of Covid-19 - has no rational link with detaining persons accused of earlier gold smuggling; less restrictive means exist (bail conditions, reporting, border enforcement, health measures). No emergency had been proclaimed, and even under Article 33 such a blanket measure would need to be necessary and proportionate.
Conclusion: the order violates the Civil and Criminal Procedure Code and Article 7 fundamental rights and offends judicial independence and the separation of powers, so it is void. The accused may challenge their detention (e.g. by writ/ petition for habeas corpus to the High Court or Supreme Court under Article 21), and the proper course is for the prosecution to apply for cancellation case by case, and to charge any new offence separately."""),
])
PATTERN = [  # BCSE 2022 Paper III Law (the latest Law Paper III on the site): 100 marks, 150 min + 15 min reading
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 50, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 4, "marks_each": 5, "answer_any": None},
    {"title": "Section B: Case study (answer either Case I or Case II)", "type": "passage", "count": 2, "marks_each": 30, "answer_any": 1},
]
