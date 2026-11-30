"""ME Technical Paper III (Subject Specialisation Paper), Law, BCSE 2022 - real paper (PDF sent by the founder).
First Law Paper III on the site, so this module SETS the Law pattern (PATTERN below = the paper's own layout):
Section A Part I 50 MCQs x 1 mark; Part II 4 short answers x 5 marks; Section B two case studies of 30 marks each
(answer either Case I or Case II). Each case has 7 questions whose marks add up to 30 (Case I 5+4+4+4+3+5+5, Case II
4+5+5+4+4+3+5), so the paper's "answer the questions of your choice" means all questions of the chosen case; no re-layout.
MCQs replaced by new ones of the same kind (marked new):
- 3 (Bhutan's vote on suspending Russia from the Human Rights Council: Bhutan-specific fact not confirmed here) -> N1 (Human Rights Council).
- 21 (exact wording of the CEDAW Committee's concluding observations on Bhutan's 8th-9th reports cannot be confirmed) -> N2 (CEDAW).
- 23 (name/year of Bhutan's treaty-making rules cannot be confirmed) -> N3 (Constitution: treaties become law on ratification by Parliament).
- 26 ("closing of airspace": options a and b both describe it) -> N4 (Chicago Convention, airspace sovereignty).
- 41 (option b names the case "Russia v. Ukraine"; the real case is Ukraine v. Russian Federation) -> N5 (The Gambia v. Myanmar).
Kept with a note in the explanation: 27 (Calvo doctrine, keyed as in the usual textbook statement), 47 (Corfu Channel:
the parties were the United Kingdom of Great Britain and Northern Ireland and Albania).
Short answer 3 asks for Bhutan's stand on the vote: the model answer says Bhutan abstained - an expert must confirm this
against the UN voting record of General Assembly resolution ES-11/3 (7 April 2022) before publishing.
No repeats (no Law Paper III questions were live before). No figures.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Law): BCSE 2022, batch 1"
GROUP_TAG = "law2022"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "law"
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2022 Main Examination, Technical Paper III, Law", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Law"

MCQ = r"""
[
{
"n": 1,
"stem": "In military strategy, “War of Attrition” means",
"opts": [
"waging war to gain territory.",
"sustained process of war intending to wear down the opponent.",
"belligerence.",
"military intervention[s]."
]
},
{
"n": 2,
"stem": "Which Convention defines a child as “every human being below the age of eighteen years”?",
"opts": [
"United Nations Convention on the Rights of the Child, 1989",
"The Geneva Convention, 1949",
"International Convention for the Protection of All Persons from Enforced Disappearance, 2006",
"Universal Declaration of Human Rights, 1948"
]
},
{
"n": 3,
"stem": "In suspending the Russian Federation from U.N. Human Rights Council, Bhutan:",
"opts": [
"Voted in favour",
"Voted against",
"Abstained",
"None of the above"
]
},
{
"n": 4,
"stem": "“Crime of aggression” is covered in the:",
"opts": [
"Vienna Convention on the Law of Treaties, 1969",
"Rome Statute of the International Criminal Court,1998",
"International Covenant on Civil and Political Rights,1966",
"The United Nations Charter,1945"
]
},
{
"n": 5,
"stem": "Which of the following best explains Jus ad bellum and Jus in bello?",
"opts": [
"Jus ad bellum refers to the conditions under which States may resort to war or to the use of armed force in general and Jus in bello regulates the conduct of parties engaged in an armed conflict",
"Jus ad bellum is declaration of war and Jus in bello is a strategy how war can be fought.",
"Jus ad bellum is the Responsibility to Protect (R2P) and Jus in bello is the weaponization of states.",
"All of the above"
]
},
{
"n": 6,
"stem": "What is UDHR, 1948 document?",
"opts": [
"A political document",
"A constitutional rights document",
"A human rights document",
"A freedom document"
]
},
{
"n": 7,
"stem": "The theory of “monism” specifies international and national law as:",
"opts": [
"No international law can become a national law unless is legislated by the Parliament",
"International law and domestic law are facets of same phenomenon",
"International law and domestic laws are disconnected",
"International laws and national laws are two separate laws"
]
},
{
"n": 8,
"stem": "The International Covenant on Civil and Political Rights [1966] states that “All peoples have right to self-determination.” Here, self-determination means:",
"opts": [
"Right of the people of a state to determine the sovereignty and political status of that state without any interference",
"Determination of nationality",
"Make the place of living by your own will",
"None of the above"
]
},
{
"n": 9,
"stem": "In the Rome Statute of the International Criminal Court [1998], Crime against humanity is best expressed by:",
"opts": [
"Extermination",
"Killing members of the group",
"Deliberately inflicting on the group conditions of life calculated to bring physical destruction",
"All of the above"
]
},
{
"n": 10,
"stem": "In the Russian-Ukraine war, the castration and killing of a Ukrainian soldier by its enemy is an example of:",
"opts": [
"Genocide",
"War crime",
"Brutal war tactics",
"Complete aggression"
]
},
{
"n": 11,
"stem": "The Universal Periodic Report [UPR], the periodicity of the review for the first cycle will be:",
"opts": [
"Three years",
"Four years",
"Two years",
"Five Years"
]
},
{
"n": 12,
"stem": "In refugee law, the principle of Non-Refoulement means:",
"opts": [
"No state shall expel or return or extradite a person to another State where there are substantial grounds that [he or she] might be put in danger",
"Not giving asylum",
"Expelling a refugee to the State it has come from",
"None of the above"
]
},
{
"n": 13,
"stem": "In the maritime law, every State has the right to establish the breadth of its territorial sea up to a limit not exceeding:",
"opts": [
"12 nautical miles, measured from baselines determined in accordance with the United Nations Convention on the Law of the Sea [1982]",
"14 nautical miles, measured from baselines determined in accordance with the United Nations Convention on the Law of the Sea [1982]",
"15 nautical miles, measured from baselines determined in accordance with the United Nations Convention on the Law of the Sea [1982]",
"16 nautical miles, measured from baselines determined in accordance with the United Nations Convention on the Law of the Sea [1982]"
]
},
{
"n": 14,
"stem": "The passage of Chinese warships carrying out military drills in Taiwan Strait is not an example of:",
"opts": [
"Innocent passage",
"Aggressive passage",
"Show of military power",
"All of the above"
]
},
{
"n": 15,
"stem": "Jus gentium is also called as:",
"opts": [
"Law of nations",
"Law of a country",
"Public law",
"Human rights"
]
},
{
"n": 16,
"stem": "A hot war is",
"opts": [
"a violent conflict with many of the worst burdens borne by civilians.",
"war with burning international contentions.",
"a war fought in a hot place.",
"war through use of ideas."
]
},
{
"n": 17,
"stem": "“Humanitarian Corridor” is an important pathway to secure the life and transit of people. Here, “Human Corridor” refers to",
"opts": [
"corridor constructed to allow war.",
"specific routes and logistical methods agreed upon by all relevant parties to allow the safe passage of humanitarian goods and/or people from one point to another in an area of active fighting.",
"shelter from war.",
"shelter made with a corridor composed of human beings."
]
},
{
"n": 18,
"stem": "NATO stands for:",
"opts": [
"Non-Aligned Treaty Organization",
"North Atlantic Treaty Organization",
"North Artic Treaty Organization",
"None of the above"
]
},
{
"n": 19,
"stem": "Climate Change is a phenomenon that directs the development of new Justice ideas called as:",
"opts": [
"Green Justice",
"Climate Justice",
"Paris Agreement",
"Environmental law"
]
},
{
"n": 20,
"stem": "“Concluding Observations” of the UN Treaty Bodies is a public document that contain",
"opts": [
"progress achieved by the reviewed State, the Committee’s main areas of concern and recommendations to the State to improve the implementation of the State.",
"observations by the Human Rights Committee.",
"observation Document published by the United Nations in Geneva.",
"All of the above"
]
},
{
"n": 21,
"stem": "Which of the following is not the Concluding Observations on the combined Eighth and Ninth Reports of Bhutan in relation to Convention on the Elimination of All Forms of Discrimination against Women?",
"opts": [
"Develop a clear plan and adequate budget for the implementation of the Domestic Violence Prevention Act 2013",
"Continue to enhance the capacities of the Royal Bhutan Police and other law enforcement agencies to prevent and respond to cases of gender-based violence against women and girls",
"Legalize the termination of pregnancies including in the case of risk for the health of the woman and severe impairment of the foetus and decriminalize it in all other cases; and ensure that medically safe modern methods of abortion are available and accessible",
"Provide safe working conditions for all Bhutanese woman"
]
},
{
"n": 22,
"stem": "The four general principles of Convention on the Rights of the Child (CRC) are;",
"opts": [
"Respect, Educate, Nurture and Empower Children",
"Non-Discrimination, Best interest of the Child, The Right to Survival and Development, and Views of the Child",
"Non-Discrimination, Best interest of the Child, Views of the Child and Violence against the Child",
"Right to Health, Right to Education, Right to Family Life and Right to Play"
]
},
{
"n": 23,
"stem": "In Bhutan, a set of procedure followed by all agencies to propose, initiate, formulate, sign and implement treaties is regulated by?",
"opts": [
"Legislative Rules of Procedure, 2017",
"Rules of Procedure for Treaty Making, 2016",
"Rules of Procedure of the National Council of Bhutan, 2016",
"Rules of Procedure for Legislative Impact Assessment 2020"
]
},
{
"n": 24,
"stem": "The Latin term Amicus Curiae stands for:",
"opts": [
"A friend of the Court",
"A friend of the Prosecutor",
"A friend of the Defence Counsel",
"A friend of the Accused."
]
},
{
"n": 25,
"stem": "Lex lata in international law means:",
"opts": [
"The law which is being sought to establish; the law to be proposed; the law as it ‘ought’ to be",
"The law which is presently in force; the law as it ‘is’",
"Body of law",
"Anticipate the law before the legislators has laid it down"
]
},
{
"n": 26,
"stem": "“Closing of airspace” as a result of international conflict entail:",
"opts": [
"Aircrafts are prohibited from flying over or entering certain areas and this is mainly due to safety concerns for all aircrafts [crews and passengers onboard] and also to those who are also situated on the ground level",
"Refers to any region of airspace where it has been established that certain aircraft cannot fly",
"The military forces would engage directly with any planes spotted in those skies and shoot at them if necessary",
"None of the above"
]
},
{
"n": 27,
"stem": "What is mean by Calvo Doctrine in international law?",
"opts": [
"The state is not responsible for the losses suffered by aliens during the civil war",
"The state is responsible for the losses suffered by aliens during the civil war",
"The state may be responsible for the losses suffered by aliens during the civil war",
"None of the above"
]
},
{
"n": 28,
"stem": "The International Court of Justice is located at:",
"opts": [
"Vienna, Austria",
"Peace Palace in The Hague, Netherlands",
"United States of America",
"Geneva"
]
},
{
"n": 29,
"stem": "The infamous Rwanda Genocide,1994 involved two groups of people called as:",
"opts": [
"Hutu and Rwanda people",
"Hutu and Tutsis",
"Tutsis and Tutsis",
"Hutu and Hutu"
]
},
{
"n": 30,
"stem": "Today, besides armed conflict, “hacktivism” is gaining popularity. This is related to:",
"opts": [
"Urban warfare",
"Cyberwarfare",
"Community warfare",
"All of the above"
]
},
{
"n": 31,
"stem": "When a State conquers another State with the conquering State establishing sovereignty over the conquered State. This is called as:",
"opts": [
"Lease",
"Annexation",
"Cession",
"Accretion"
]
},
{
"n": 32,
"stem": "The Climate Agreement in which the USA withdrew under the Presidency of Donald Trump was:",
"opts": [
"Climate Conference",
"Paris Agreement",
"Conference of Parties (COP) 23",
"Conference of Parties (COP) 27"
]
},
{
"n": 33,
"stem": "The Sustainable Development Goals (SDG) are a global call to action to end poverty, protect the earth’s environment and climate, and ensure that people everywhere can enjoy peace and prosperity. Here, SDG 16 pertains to:",
"opts": [
"No Poverty",
"Quality Education",
"Peace, Justice and Strong Institutions",
"Climate Action"
]
},
{
"n": 34,
"stem": "The fundamental principle that ensures that States are bound to fulfill in good faith the obligations assumed by them under the treaties is called as:",
"opts": [
"Object of the treaty",
"Accession",
"Pacta sunt servanda",
"Declarations"
]
},
{
"n": 35,
"stem": "The term ______________________refers to the procedure whereby the text of a treaty is established as definitive.",
"opts": [
"Authentication",
"Correction of errors",
"Deposit",
"Exchange of Letters"
]
},
{
"n": 36,
"stem": "__________________________is a set of rules that seek for humanitarian reasons to limit the effects of armed conflict.",
"opts": [
"Law of Peace",
"International Humanitarian Law (IHL)",
"Treatment of protected Persons",
"Treaty Contracts"
]
},
{
"n": 37,
"stem": "Which of the following best explains the term “aggression”?",
"opts": [
"Using force by one army to another group of armies in the same country",
"Use of armed forces by the State against the sovereignty, territorial integrity or political independence of another state",
"Guerrilla warfare",
"Threat to peace"
]
},
{
"n": 38,
"stem": "The People’s Republic of China released a “White Paper” on Taiwan. A “White Paper” is:",
"opts": [
"An authoritative report or guide that often addresses issues and how to solve them",
"A White Book",
"An official document sponsored by the Crown",
"A declaration of war"
]
},
{
"n": 39,
"stem": "The Child Care and Protection Act of Bhutan, 2011 is based on which Convention?",
"opts": [
"United Nations Convention on the Rights of the Child,1989",
"The Riyadh Guidelines, 1990",
"Tokyo Rules, 1990",
"Beijing Rules, 1985"
]
},
{
"n": 40,
"stem": "Recently, the United Nations adopted “Access to Clean and Healthy Environment” as",
"opts": [
"Universal Health Right",
"Universal Human Right",
"Universal Access Right",
"Universal Environmental Right"
]
},
{
"n": 41,
"stem": "In March 2022, International Court of Justice delivered its Order on the request for the indication of provisional measures in the case concerning Allegations of Genocide under the Convention on the Prevention and Punishment of the Crime of Genocide. The issue is in between:",
"opts": [
"Myanmar v. Junta",
"Russia v. Ukraine",
"Armenia v. Azerbaijan",
"Democratic Republic of Congo v. Uganda"
]
},
{
"n": 42,
"stem": "The Seat of the European Court of Human Rights is located at:",
"opts": [
"The Hague, the Netherlands",
"Strasbourg, France",
"Vienna, Austria",
"Geneva, Switzerland"
]
},
{
"n": 43,
"stem": "Each aircraft engaged in international navigation shall bear its appropriate nationality and registration marks. This requirement is stipulated in which of the following Convention?",
"opts": [
"The Chicago Convention, 1944",
"The Tokyo Convention, 1963",
"The Montreal Convention, 1999",
"Cape Town Treaty, 2001"
]
},
{
"n": 44,
"stem": "Courts of mixed composition and jurisdiction, encompassing both national and international aspects, usually operating within the jurisdiction where the crimes occurred is an example of which of the following Courts?",
"opts": [
"Royal Courts of Justice",
"Hybrid Courts",
"International Criminal Court",
"All of the above"
]
},
{
"n": 45,
"stem": "The full range of processes and mechanisms associated with a society’s attempt to come to terms with a legacy of large-scale past abuses, in order to ensure accountability, serve justice and achieve reconciliation. Which form of Justice does the above statement describe?",
"opts": [
"Post-conflict Justice",
"Transitional Justice",
"Economic Justice",
"Social Justice"
]
},
{
"n": 46,
"stem": "Which of the following is not a Weapon of Mass Destruction (WMD)?",
"opts": [
"Nuclear Weapons",
"Chemical Weapons",
"Biological weapons",
"T- 72"
]
},
{
"n": 47,
"stem": "In the Corfu Channel Case, which of the following countries were involved?",
"opts": [
"United Kingdom, Northern Ireland and Russia",
"United Kingdom, Northern Ireland and Albania",
"Russia and United Kingdom",
"United States and United Kingdom"
]
},
{
"n": 48,
"stem": "The Rome Statute of the Criminal Court, 1998 states one of the General Principles of Criminal Law as “nullum crimen sine lege.” This mean",
"opts": [
"a person convicted by the court may be punished only in accordance with the statute.",
"a person shall not be criminally liable or responsible unless the conduct in question constitutes, at the time it takes place, crime in the jurisdiction of the Court.",
"no person shall be criminally responsible under this Statute for conduct prior to the entry of the Statute.",
"None of the above"
]
},
{
"n": 49,
"stem": "A delivery of a person from one state to another as provided in a treaty, Convention or national legislation is:",
"opts": [
"Surrender",
"Extradition",
"Enforced Disappearance",
"All of the above"
]
},
{
"n": 50,
"stem": "The Judges of the International Court of Justice (ICJ) who are elected by the United Nation’s General Assembly upon recommendation of the Security Council is composed of",
"opts": [
"9 judges for the term of 15 years.",
"15 judges for the term of 10 years.",
"15 judges for the term of 9 years.",
"9 judges for the term of 10 years."
]
}
]
"""

KEY = {
    1: ("b", "A war of attrition is a strategy of wearing down the enemy by continuous losses of personnel and materiel until it can no longer fight."),
    2: ("a", "Article 1 of the UN Convention on the Rights of the Child (1989) defines a child as every human being below the age of eighteen years, unless majority is attained earlier under the applicable law."),
    4: ("b", "The crime of aggression is one of the four crimes within the jurisdiction of the ICC under the Rome Statute (defined by the Kampala amendment, Article 8 bis). The UN Charter speaks of 'acts of aggression', not a crime."),
    5: ("a", "Jus ad bellum governs when States may lawfully resort to force (UN Charter); jus in bello (international humanitarian law) governs how hostilities are conducted, whatever the cause of the war."),
    6: ("c", "The Universal Declaration of Human Rights (1948) is the foundational international human rights document adopted by the UN General Assembly."),
    7: ("b", "Monism treats international law and domestic law as parts of one single legal order; dualism treats them as separate systems (options a, c and d describe dualism)."),
    8: ("a", "Common Article 1 of the ICCPR and ICESCR: all peoples may freely determine their political status and freely pursue their economic, social and cultural development, without outside interference."),
    9: ("a", "Extermination is listed as a crime against humanity in Article 7 of the Rome Statute; killing members of a group and inflicting conditions of life calculated to destroy it are acts of genocide (Article 6)."),
    10: ("b", "Torture, mutilation and killing of a captured or surrendered soldier is a grave breach of the Geneva Conventions and a war crime."),
    11: ("b", "Human Rights Council resolution 5/1 (2007) set the periodicity of the Universal Periodic Review for the first cycle at four years."),
    12: ("a", "Non-refoulement (Refugee Convention 1951, Article 33; Convention against Torture, Article 3) forbids returning a person to a State where they face a real risk of persecution, torture or other serious harm."),
    13: ("a", "Article 3 of UNCLOS 1982: the territorial sea may extend up to 12 nautical miles from the baselines."),
    14: ("a", "Under UNCLOS Article 19, passage is innocent only if it is not prejudicial to the peace, good order or security of the coastal State; military exercises with weapons are not innocent passage."),
    15: ("a", "Jus gentium (Roman 'law of nations') is the historical root of the term 'law of nations', i.e. international law."),
    16: ("a", "A 'hot war' is an actual armed conflict with active fighting, as opposed to a 'cold war' of tension without direct fighting; civilians bear much of its burden."),
    17: ("b", "A humanitarian corridor is a temporary demilitarised route agreed by the parties to let humanitarian aid in and civilians out of an area of active fighting."),
    18: ("b", "NATO is the North Atlantic Treaty Organization, created by the North Atlantic (Washington) Treaty of 1949."),
    19: ("b", "Climate justice frames climate change as an ethical and legal issue of fairness: those least responsible are often most affected."),
    20: ("a", "Concluding observations, adopted after a treaty body reviews a State report, set out positive aspects (progress), the Committee's principal concerns and its recommendations to the State."),
    22: ("b", "The CRC Committee identifies four general principles: non-discrimination (Art. 2), best interests of the child (Art. 3), right to life, survival and development (Art. 6) and respect for the views of the child (Art. 12)."),
    24: ("a", "Amicus curiae means 'friend of the court': a person or body, not a party, who assists the court with information or expertise."),
    25: ("b", "Lex lata is the law as it is (in force); lex ferenda is the law as it ought to be or is proposed."),
    27: ("a", "In the usual textbook statement of the Calvo doctrine, a State is not responsible for losses suffered by aliens in a civil war; aliens are treated like nationals and must use the local courts, without diplomatic intervention by their own State."),
    28: ("b", "The ICJ, the principal judicial organ of the UN, sits at the Peace Palace in The Hague, the Netherlands."),
    29: ("b", "In the 1994 Rwandan genocide, Hutu extremists killed hundreds of thousands of Tutsi (and moderate Hutu)."),
    30: ("b", "Hacktivism is the use of hacking (defacing websites, data leaks, denial-of-service attacks) for political ends - part of cyber conflict."),
    31: ("b", "Annexation is the acquisition of territory by a State through force (conquest) and the extension of its sovereignty over it; it is unlawful under modern international law."),
    32: ("b", "The USA announced its withdrawal from the Paris Agreement (2015) under President Trump; the withdrawal took effect in November 2020."),
    33: ("c", "SDG 16 is Peace, Justice and Strong Institutions."),
    34: ("c", "Pacta sunt servanda (Vienna Convention on the Law of Treaties, Article 26): every treaty in force binds the parties and must be performed in good faith."),
    35: ("a", "Under Article 10 of the Vienna Convention on the Law of Treaties, authentication is the procedure by which the text of a treaty is established as authentic and definitive."),
    36: ("b", "International humanitarian law (law of armed conflict) limits the effects of armed conflict by protecting those not or no longer fighting and restricting means and methods of warfare."),
    37: ("b", "UN General Assembly resolution 3314 (1974): aggression is the use of armed force by a State against the sovereignty, territorial integrity or political independence of another State."),
    38: ("a", "A white paper is an authoritative official report that sets out a government's position on an issue and how it proposes to deal with it."),
    39: ("a", "The Child Care and Protection Act of Bhutan 2011 gives effect to Bhutan's obligations under the UN Convention on the Rights of the Child, which Bhutan ratified in 1990; the other options are UN guidelines/ rules, not conventions."),
    40: ("b", "UN General Assembly resolution 76/300 (July 2022) recognised the right to a clean, healthy and sustainable environment as a human right."),
    42: ("b", "The European Court of Human Rights sits in Strasbourg, France."),
    43: ("a", "Article 20 of the Chicago Convention on International Civil Aviation (1944) requires every aircraft in international air navigation to bear its nationality and registration marks."),
    44: ("b", "Hybrid (mixed) courts combine national and international judges and law, usually sitting where the crimes happened (e.g. Special Court for Sierra Leone, Extraordinary Chambers in Cambodia)."),
    45: ("b", "This is the UN definition of transitional justice (trials, truth commissions, reparations, institutional reform)."),
    46: ("d", "The T-72 is a battle tank (conventional weapon); nuclear, chemical and biological weapons are weapons of mass destruction."),
    47: ("b", "The Corfu Channel case (ICJ, 1949) was between the United Kingdom of Great Britain and Northern Ireland and Albania; option (b) lists these parties."),
    48: ("b", "Article 22 of the Rome Statute (nullum crimen sine lege): no criminal responsibility unless the conduct, at the time it takes place, is a crime within the Court's jurisdiction. Option (a) is nulla poena sine lege (Art. 23), option (c) non-retroactivity (Art. 24)."),
    49: ("b", "Extradition is the formal surrender of a person by one State to another, under a treaty or law, for trial or punishment."),
    50: ("c", "Article 3 and 13 of the ICJ Statute: 15 judges, elected by the General Assembly and the Security Council for nine-year terms (one third every three years)."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "The UN Human Rights Council, which can suspend a member committing gross and systematic violations of human rights, was established in 2006 to replace the:",
            ["UN Commission on Human Rights", "Trusteeship Council", "Human Rights Committee", "Office of the High Commissioner for Human Rights"], "a",
            "UN General Assembly resolution 60/251 (2006) created the Human Rights Council in place of the Commission on Human Rights; the same resolution lets the General Assembly suspend a member by a two-thirds majority."),
    new_mcq(2, T, "The Convention on the Elimination of All Forms of Discrimination against Women (CEDAW) was adopted by the UN General Assembly in:",
            ["1966", "1979", "1989", "1993"], "b",
            "CEDAW was adopted in 1979 and entered into force in 1981; its Committee reviews State reports and issues concluding observations."),
    new_mcq(3, T, "Under the Constitution of the Kingdom of Bhutan, an international convention or treaty entered into by Bhutan becomes law of the Kingdom:",
            ["As soon as the Government signs it", "Upon ratification by Parliament, unless it is inconsistent with the Constitution", "When the United Nations registers it", "Only when the Supreme Court approves it"], "b",
            "The Constitution (Article 10) provides that conventions, covenants, treaties and agreements entered into by Bhutan are deemed law of the Kingdom only upon ratification by Parliament, unless inconsistent with the Constitution."),
    new_mcq(4, T, "Under the Chicago Convention on International Civil Aviation (1944), every State has complete and exclusive sovereignty over:",
            ["The airspace above its territory", "All airspace up to 200 nautical miles from its coast", "International air routes used by its airlines", "The airspace of its neighbours during an armed conflict"], "a",
            "Article 1 of the Chicago Convention recognises that every State has complete and exclusive sovereignty over the airspace above its territory - which is why a State may close its airspace."),
    new_mcq(5, T, "In the case brought before the International Court of Justice in 2019 under the Genocide Convention concerning the treatment of the Rohingya, the parties are:",
            ["The Gambia v. Myanmar", "Bangladesh v. Myanmar", "Ukraine v. Russian Federation", "Bosnia and Herzegovina v. Serbia and Montenegro"], "a",
            "The Gambia filed the case against Myanmar in November 2019; the ICJ ordered provisional measures in January 2020."),
    saq(1, T, "Provide the context of “Food and Energy Security” in light of Russia - Ukraine War.",
        [("Food: Russia and Ukraine are major exporters of wheat, maize, barley, sunflower oil; Russia/ Belarus of fertilisers; blockade of Black Sea ports, mined fields, damaged storage - supply cut and price spike, worst for import-dependent poor countries (Africa, Middle East, South Asia)", 2),
         ("Energy: Russia a leading exporter of oil, gas and coal; sanctions, cut gas supplies to Europe, price rise; fuel and transport costs feed into food prices and inflation", 1.5),
         ("Responses/ legal angle: Black Sea Grain Initiative (UN and Türkiye, July 2022), right to food (ICESCR Art. 11), starvation of civilians prohibited in IHL; impact on Bhutan - imported fuel, food and fertiliser prices, inflation", 1.5)],
        """Russia and Ukraine are among the world's biggest exporters of wheat, maize, barley and sunflower oil, and Russia (with Belarus) is a leading exporter of fertilisers. The war that began on 24 February 2022 blocked Ukraine's Black Sea ports, damaged farms, silos and infrastructure, left fields mined and unharvested, and sanctions and insurance problems disrupted Russian exports. World food prices reached record highs in 2022, hitting hardest the import-dependent and poor countries of Africa, the Middle East and Asia, where millions were pushed into hunger. High fertiliser prices also threatened future harvests.
Energy security: Russia is a major supplier of oil, natural gas and coal, especially to Europe. Sanctions, the cut in Russian gas supplies and the damage to pipelines raised oil and gas prices sharply; Europe had to look for new suppliers and save energy. High fuel prices raise the cost of transport, farming and fertiliser, so the energy crisis and the food crisis fed each other and drove global inflation.
Responses: the UN and Türkiye brokered the Black Sea Grain Initiative (July 2022) to let Ukrainian grain be shipped; countries released stocks and the UN called for exemptions for food and fertiliser. Legally, the right to adequate food (Universal Declaration Article 25, ICESCR Article 11) and the rule of international humanitarian law against starving civilians and attacking objects indispensable to their survival are engaged.
For Bhutan, which imports all its fuel and much of its food grain and edible oil, the war meant higher fuel and food prices and inflation, showing the need for food self-sufficiency and renewable (hydropower-based) energy."""),
    saq(2, T, "What is Collective Security of the United Nations Charter? Elucidate its drawback and failures in the present global context.",
        [("Meaning: threat to/ breach of peace against one is treated as a concern of all; States renounce force (Art. 2(4)) and the Security Council (Chapter VII, Arts. 39-42) decides on measures - sanctions, armed force; self-defence Art. 51 until UNSC acts", 2),
         ("Drawbacks: veto of five permanent members (Art. 27(3)) paralyses the Council when a P5 member or ally is involved; no standing UN army (Art. 43 agreements never made); depends on political will and national interests; selective action", 1.5),
         ("Failures/ present context: Russia's veto on Ukraine (2022), Syria, Rwanda 1994, Srebrenica 1995, Iraq 2003 without authorisation, Israel-Palestine; calls for Security Council reform", 1.5)],
        """Collective security is the system under which the security of each State is the concern of all: an act of aggression or a threat to peace against one member is treated as an attack on the community of nations, and all respond together. In the UN Charter, members give up the threat or use of force against other States (Article 2(4)) and give the Security Council primary responsibility for maintaining international peace and security (Article 24). Under Chapter VII the Council determines the existence of a threat to the peace, breach of the peace or act of aggression (Article 39) and may order non-military measures such as economic sanctions (Article 41) or military action (Article 42); members must carry out its decisions (Article 25). Article 51 preserves individual and collective self-defence until the Council acts.
Drawbacks: (1) the veto of the five permanent members (Article 27(3)) means the system cannot work against a permanent member or its allies; (2) the Article 43 agreements to place national forces at the Council's disposal were never concluded, so there is no standing UN force; (3) action depends on the political will and national interests of members and is selective; (4) the Council's membership reflects 1945, not today's world.
Failures in the present context: Russia vetoed the Security Council resolution on its own invasion of Ukraine in February 2022, so the matter went to the General Assembly, whose resolutions are only recommendations; repeated vetoes have blocked action on Syria; the UN failed to prevent the Rwandan genocide (1994) and Srebrenica (1995); the 2003 invasion of Iraq took place without Council authorisation; and divisions persist over Israel-Palestine and Myanmar. These failures have strengthened calls for reform of the Security Council and the veto (e.g. the 2022 General Assembly 'veto initiative' requiring a debate whenever a veto is cast)."""),
    saq(3, T, "Which nation was recently suspended from the United Nations Human Rights Council and why? What was the stand of Bhutan in this decision and why?",
        [("The Russian Federation, suspended by UN General Assembly resolution ES-11/3 on 7 April 2022 (93 in favour, 24 against, 58 abstentions)", 1.5),
         ("Why: gross and systematic violations of human rights and IHL in Ukraine (reports of killings of civilians in Bucha, etc.); GA may suspend a Council member by two-thirds majority under resolution 60/251", 1.5),
         ("Bhutan's stand (abstained - expert to confirm) and reasons: wait for impartial investigation, preference for dialogue and diplomacy, non-alignment and friendly relations with all, small-state concern about precedent while upholding UN Charter, sovereignty and territorial integrity", 2)],
        """The Russian Federation was suspended from its membership of the UN Human Rights Council by UN General Assembly resolution ES-11/3, adopted on 7 April 2022 at the emergency special session on Ukraine, by 93 votes in favour, 24 against and 58 abstentions.
Why: resolution 60/251, which created the Council, allows the General Assembly by a two-thirds majority of those present and voting to suspend a member that commits gross and systematic violations of human rights. The resolution expressed grave concern at the human rights and humanitarian crisis in Ukraine, in particular reports of gross and systematic violations of human rights and of international humanitarian law by Russia, including the killing of civilians discovered in Bucha and other towns after Russian forces withdrew. Russia became the first permanent member of the Security Council to be suspended from the Council; the only earlier suspension was Libya in 2011. Russia then announced it was leaving the Council.
Bhutan's stand: Bhutan abstained in this vote (to be confirmed against the UN voting record). Reasons: Bhutan has consistently voted for resolutions upholding the UN Charter, the sovereignty and territorial integrity of Ukraine and the protection of civilians, but on suspension it preferred to wait for the outcome of an independent and impartial investigation into the allegations before a punitive decision; as a small, non-aligned country it values dialogue and diplomacy, keeps friendly relations with all States, and is cautious about decisions that could polarise the UN and set precedents for its human rights bodies. Candidates who explain any recorded stand with sound reasons consistent with Bhutan's foreign policy should get credit.""",
        issues=["Model answer says Bhutan abstained on UNGA resolution ES-11/3 (7 April 2022): confirm against the UN voting record."]),
    saq(4, T, "The “Beirut Blast” was the largest non-nuclear explosions in history. It damaged over half the city and killed at least 218 people, including nationals of Lebanon, Syria, Egypt, Ethiopia, Bangladesh, Philippines, Pakistan, Palestine, the Netherlands, Canada, Germany, France, Australia, and the United States, no one has been held accountable. Recently, UN experts called on the United Nations Human Rights Council to launch an international investigation on the matter. Specifically mention if the United Nations Human Rights Council can initiate an independent international investigation on the blasts. Does it infringe national sovereignty? Critically analyze the limitations and risks Lebanon may face, if this international investigation is carried out?",
        [("Yes: the Human Rights Council can, by resolution, set up an independent fact-finding mission or commission of inquiry on serious human rights situations (right to life, right to an effective remedy) - e.g. Syria, Myanmar; mandate fact-finding, not prosecution", 1.5),
         ("Sovereignty: not a breach in itself - fact-finding and recommendations, no coercive powers; Lebanon has accepted human rights treaties and UN membership; ideally with Lebanon's consent/ cooperation; complements, does not replace, domestic courts; but seen as interference by some", 1.5),
         ("Limitations/ risks: needs Lebanon's consent for access to sites, evidence, witnesses; cannot compel or prosecute (no enforcement); political/ sectarian tensions and obstruction (domestic probe stalled, judge blocked); immunities of officials; evidence lost over time; cost and delay; risk of politicisation, instability, damage to trust in national judiciary; foreign states' interests", 2)],
        """On 4 August 2020 about 2,750 tonnes of ammonium nitrate stored for years in a warehouse at Beirut port exploded, killing more than 200 people, injuring thousands and leaving many homeless. The domestic investigation has been repeatedly blocked: the lead judge was suspended by legal challenges from the politicians he summoned, and no one has been held accountable.
Can the Human Rights Council act? Yes. The Human Rights Council, as the UN's main intergovernmental human rights body, can by a resolution adopted by its members establish an independent international fact-finding mission or commission of inquiry into a situation of serious human rights concern, as it has done for Syria, Myanmar and Ukraine. The blast engages the State's duty to protect the right to life and the victims' right to truth, justice and an effective remedy (ICCPR Articles 6 and 2(3)). Such a mission investigates and reports facts and responsibility and makes recommendations; it does not prosecute anyone.
Sovereignty: in principle it does not infringe sovereignty. Lebanon is a UN member and party to the ICCPR and has accepted that human rights are a matter of international concern; a fact-finding mission has no coercive power, works best with the consent and cooperation of the State, and complements rather than replaces Lebanese courts. However, if it is imposed without Lebanon's consent, some groups will portray it as foreign interference in a domestic criminal matter.
Limitations and risks for Lebanon: (1) without the government's consent the mission may be denied entry, access to the port, documents and officials; (2) it cannot compel witnesses, arrest or punish - its findings depend on Lebanon or other States to act; (3) the deep political and sectarian divisions that stalled the domestic probe may lead to obstruction, protests or even violence; (4) senior officials may claim immunity; (5) evidence may already have been lost after years of delay; (6) the investigation could be seen as politicised or used by foreign powers for their own interests, and may further weaken public trust in Lebanon's judiciary; (7) findings that implicate powerful actors could destabilise a fragile government and economy. On the other hand, it may be the only realistic route to truth and accountability for the victims of many nationalities."""),
]
C1 = """Case I
Russia and Ukraine are engaging in a very “destructive war” since 24 February 2022. After many prolonged months of uncontrolled aggression on the part of Russia, the Russia Federation (RF) still has not “formally declared war” on Ukraine. However, Ukraine has alleged “gross human rights violations” including an unverified castration and killing of Ukrainian soldier. In this international conflict, series of international legal terminologies such as “war crime,” “crime of aggression,” “human rights violations,” “laws of war” “genocide” and “crimes against humanity” became the mainstay of media reporting. In reference to the above developments:"""
C2 = """Case II
Ms. Dechen is a roadside worker employed by the Department of Roads (DOR) in Lingmethang, Monggar. She is part of the National Work Force (NWF) tasked with critical responsibilities of ensuring road safety with a motto - maintain the nation’s road to prosperity. Road improvement and maintenance is intricately seen to be hazardous work. It is perceived to endanger workers’ physical safety, health, and overall well-being.
Undoubtedly, from a geographical standpoint, the difficult topography coupled with the extreme climatic conditions across the country is viewed to make the road maintenance activities challenging and the life of the road workers harsh and debilitating. All-round the year, the mountainous terrain with deep and narrow valleys, steep cliffs, heavy monsoon are visually identified to be the hallmark of life associated with our roadside workers. Typically, like Ms. Dechen, life for a roadside worker is tough, tiring, arduous and economically unsustainable.
In light of the above, Ms. Dechen wants to approach the High Court of Bhutan under Article 7 (11) arguing that “A Bhutanese citizen shall have right to equal pay for work of equal value.” You are approached to advise and represent her case- thus imploring to argue and convince the Court to constitutionally uphold her prayers so that the Court passes an “Order” on the basis principles of “quantum meruit.”"""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("law2022", 1, T, C1, items=[
    it("1. Briefly explain the various human rights violations reported as a result of Russian aggression on Ukraine soil?", 5,
       [("Right to life: killings of civilians and summary executions (Bucha, Irpin), indiscriminate shelling of homes, hospitals, schools, Mariupol theatre", 1.5),
        ("Torture, ill-treatment and sexual violence against civilians and prisoners of war; arbitrary detention and enforced disappearances", 1.5),
        ("Forced deportation/ transfer incl. children; destruction of property, energy and water infrastructure (rights to housing, health, food, water); displacement of millions; restrictions on expression in occupied areas", 2)],
       """Reports by the UN Human Rights Monitoring Mission in Ukraine, the Independent International Commission of Inquiry on Ukraine (set up by the Human Rights Council in March 2022) and the OSCE describe:
- Violations of the right to life: thousands of civilians killed, including summary executions of civilians in Bucha and other towns near Kyiv, and deaths from indiscriminate shelling and missile strikes on residential areas, hospitals, schools and the Mariupol drama theatre where civilians sheltered.
- Torture and ill-treatment of civilians and prisoners of war, and sexual and gender-based violence, including rape, by members of the armed forces.
- Arbitrary detention and enforced disappearance of local officials, journalists and activists in occupied areas.
- Unlawful deportation and forcible transfer of civilians, including children, to Russia or Russian-held territory.
- Attacks on energy, water and heating infrastructure in winter, affecting the rights to health, housing, food, water and an adequate standard of living; millions displaced as refugees or internally displaced persons.
- Restrictions on freedom of expression, assembly and information in occupied areas.
Some violations by Ukrainian forces (e.g. ill-treatment of prisoners of war) were also documented; the alleged castration and killing of a soldier, if verified, would be torture and a war crime."""),
    it("2. Define “war crime” and illustrate with various examples of it in relation to the above conflict.", 4,
       [("Definition: serious violation of international humanitarian law (laws and customs of war) in an armed conflict entailing individual criminal responsibility - grave breaches of Geneva Conventions 1949, Rome Statute Art. 8", 1.5),
        ("Examples: wilful killing of civilians/ POWs, torture and mutilation (castration case), deliberate or indiscriminate attacks on civilians and civilian objects (hospitals, theatre, energy grid), rape, unlawful deportation of children (ICC arrest warrant 2023), pillage, use of human shields", 2.5)],
       """A war crime is a serious violation of the laws and customs of war (international humanitarian law) committed during an international or non-international armed conflict, for which the individual who commits or orders it bears personal criminal responsibility. War crimes include the grave breaches of the four Geneva Conventions of 1949 and Additional Protocol I, and the acts listed in Article 8 of the Rome Statute of the ICC.
Examples alleged in the Russia-Ukraine conflict: wilful killing of civilians (Bucha); torture, mutilation and killing of captured soldiers - the reported castration and killing of a Ukrainian prisoner of war, if verified, would be torture, mutilation and wilful killing of a person hors de combat; intentionally directing attacks against civilians and civilian objects, such as hospitals, schools, the Mariupol theatre and the energy grid, and indiscriminate shelling of cities; rape and sexual violence; pillage of property; and the unlawful deportation and transfer of Ukrainian children, for which the ICC issued arrest warrants in March 2023 against President Putin and Russia's Commissioner for Children's Rights."""),
    it("3. Explain what is mean by “international conflict” and mention “how international conflicts” have the transboundary repercussions.", 4,
       [("International armed conflict: resort to armed force between two or more States, whether or not war is declared or recognised (Common Article 2, Geneva Conventions) - so Russia-Ukraine is an international armed conflict even without a formal declaration", 1.5),
        ("Transboundary effects: refugees (millions to Europe), food and energy crisis, inflation and supply chains, sanctions, nuclear safety risk (Zaporizhzhia), environmental damage, arms race/ NATO expansion, cyber attacks, strain on UN and multilateralism, effects on small states like Bhutan", 2.5)],
       """An international (armed) conflict is a conflict in which two or more States resort to armed force against each other. Under Common Article 2 of the Geneva Conventions, the Conventions apply to all cases of declared war or any other armed conflict between States, even if the state of war is not recognised by one of them, and to occupation. The Russia-Ukraine conflict is therefore an international armed conflict, and the full law of armed conflict applies, even though Russia has called it a 'special military operation' and has not formally declared war. A non-international conflict, by contrast, is between a State and organised armed groups or between such groups.
Transboundary repercussions: international conflicts spread beyond the fighting States. The war in Ukraine caused the largest refugee movement in Europe since the Second World War; it disrupted grain, fertiliser and energy exports, causing a global food and energy crisis and inflation felt as far away as Africa and South Asia, including higher fuel prices in Bhutan; sanctions and counter-sanctions disrupted trade and finance; fighting around the Zaporizhzhia nuclear plant raised the risk of a radiological disaster across borders; there were cyber attacks and disinformation campaigns; neighbours increased military spending and Finland and Sweden joined NATO; and the paralysis of the Security Council weakened confidence in the multilateral system."""),
    it("4. What is “genocide”? Argue if there is a genocide in Ukraine.", 4,
       [("Definition (Genocide Convention 1948 Art. II; Rome Statute Art. 6): listed acts (killing, serious harm, conditions of life, preventing births, forcibly transferring children) committed with intent to destroy, in whole or in part, a national, ethnical, racial or religious group as such", 1.5),
        ("Argument: Ukraine's claims (rhetoric denying Ukrainian identity, mass killings, deportation of children - a listed act) and ICJ case Ukraine v. Russia; but special intent (dolus specialis) is hard to prove; ICJ March 2022 order did not decide genocide; war crimes/ crimes against humanity easier to establish; balanced conclusion - not yet established by a court", 2.5)],
       """Genocide, defined in Article II of the Convention on the Prevention and Punishment of the Crime of Genocide (1948) and Article 6 of the Rome Statute, means any of the following acts committed with intent to destroy, in whole or in part, a national, ethnical, racial or religious group, as such: killing members of the group; causing serious bodily or mental harm to members of the group; deliberately inflicting conditions of life calculated to bring about its physical destruction; imposing measures intended to prevent births; and forcibly transferring children of the group to another group.
Is there genocide in Ukraine? Arguments for: Ukraine and some scholars point to official Russian statements denying that Ukrainians are a separate nation, mass killings of civilians, attacks on cities, and the forcible transfer and 're-education' of Ukrainian children - one of the five listed acts. Arguments against or for caution: genocide requires a special intent (dolus specialis) to destroy the group as such, which is very difficult to prove; killings in war, even mass killings, are not genocide unless that intent is shown. In Ukraine v. Russian Federation, Ukraine actually asked the ICJ to declare that there was no genocide by Ukraine to justify Russia's invasion; the Court's provisional measures order of 16 March 2022 ordered Russia to suspend military operations but did not find that genocide had occurred. The UN Commission of Inquiry has found war crimes and possible crimes against humanity but has not concluded that genocide is established.
Conclusion: serious war crimes and possible crimes against humanity are well documented; genocide is alleged and some acts (transfer of children) fall within the definition, but until a competent court finds the specific intent, it cannot be said to be legally established."""),
    it("5. What is “crime against humanity”? In light of this statement, argue if the “international instruments” such as the Rome Statute and United Nations Charter are functional international instruments.", 3,
       [("Definition (Rome Statute Art. 7): listed acts (murder, extermination, deportation, torture, rape, persecution, enforced disappearance, etc.) committed as part of a widespread or systematic attack directed against any civilian population, with knowledge of the attack; in peace or war", 1),
        ("Argument: functional in part - ICC investigation and arrest warrants (2023), ICJ order, UNGA resolutions, HRC Commission of Inquiry; but limited - Russia not party to Rome Statute and does not surrender suspects, no ICC police, veto blocks UNSC referral and Chapter VII action, ICJ order ignored; conclusion with reasons", 2)],
       """A crime against humanity, under Article 7 of the Rome Statute, is any of the listed acts - murder, extermination, enslavement, deportation or forcible transfer of population, imprisonment, torture, rape and sexual violence, persecution, enforced disappearance, apartheid and other inhumane acts - committed as part of a widespread or systematic attack directed against any civilian population, with knowledge of the attack. Unlike genocide, no intent to destroy a group is needed, and unlike war crimes it can be committed in peace as well as war.
Are the instruments functional? Partly. The Rome Statute has worked to the extent that the ICC Prosecutor opened an investigation in Ukraine (Ukraine had accepted the Court's jurisdiction) and the Court issued arrest warrants, including against President Putin in March 2023; the UN Charter allowed the General Assembly to condemn the aggression (resolution ES-11/1, 2 March 2022) and suspend Russia from the Human Rights Council, and the ICJ ordered provisional measures. But their effectiveness is limited: Russia is not a party to the Rome Statute and will not surrender suspects, and the ICC has no police of its own; the Security Council, which should enforce the Charter and could refer the situation to the ICC, is blocked by Russia's veto; the ICJ's order to suspend military operations was ignored; and General Assembly resolutions are not binding. The instruments therefore function as standards and as tools for documentation and future accountability, but not as an effective means of stopping the crimes now."""),
    it("6. Identify the “international response lapses” in the Russia-Ukraine Conflict", 5,
       [("Failure of prevention: warnings since 2014 (Crimea annexation, Donbas, Minsk agreements) not acted on; diplomacy failed before Feb 2022", 1),
        ("Security Council paralysed by Russian veto; no Chapter VII action; GA resolutions non-binding", 1),
        ("Enforcement gaps: ICJ order ignored; ICC cannot arrest; no special tribunal for aggression yet; sanctions uneven and evaded", 1.5),
        ("Divided response: many States abstained or kept trade (energy); humanitarian access, protection of civilians and POWs inadequate; slow and politicised aid; little attention to Global South food impacts", 1.5)],
       """Lapses in the international response include:
1. Failure of prevention: the annexation of Crimea in 2014 and the conflict in Donbas drew limited consequences, the Minsk agreements were not implemented, and diplomacy and early warning failed to prevent the full-scale invasion in February 2022.
2. A paralysed Security Council: Russia, a permanent member and the aggressor, vetoed the draft resolution of 25 February 2022, so no binding Chapter VII measures were taken; the General Assembly could only recommend.
3. Weak enforcement of judicial decisions: Russia ignored the ICJ's provisional measures order of 16 March 2022 to suspend military operations; the ICC cannot arrest suspects without State cooperation; and the crime of aggression cannot be tried at the ICC against nationals of a non-party State without a Security Council referral, so a separate special tribunal had to be negotiated.
4. Uneven sanctions: many States did not join sanctions or continued to buy Russian energy; sanctions were evaded through third countries.
5. Divided international community: large numbers of States abstained in General Assembly votes; responses were seen as selective compared with other conflicts.
6. Protection gaps: civilians, prisoners of war and children were not adequately protected, humanitarian access to occupied and besieged areas (e.g. Mariupol) was limited, and the global food and energy shock on poorer countries was addressed late (Black Sea Grain Initiative only in July 2022, later abandoned by Russia)."""),
    it("7. Identify the “status” of collaboration among the international community in response to international conflicts.", 5,
       [("Positive collaboration: UNGA resolutions with large majorities, coordinated sanctions (EU, US, UK, G7), military/ financial/ humanitarian aid, hosting refugees (EU temporary protection), Black Sea Grain Initiative (UN-Türkiye), prisoner exchanges mediated by third States", 2),
        ("Accountability cooperation: ICC investigation with State referrals, joint investigation teams, HRC Commission of Inquiry, ICJ cases with interventions by many States, register of damage/ special tribunal efforts", 1.5),
        ("Limits: polarisation (West vs Russia/ others), many abstentions/ neutrality in Global South, veto, competing national interests; overall collaboration strong among some, weak globally - need for UN reform and multilateralism (small states like Bhutan rely on rules-based order)", 1.5)],
       """Collaboration among the international community in response to international conflicts is active but uneven.
Areas of strong collaboration: (1) Political - large majorities in the UN General Assembly condemned the aggression and demanded withdrawal (141 States voted for resolution ES-11/1 in March 2022). (2) Economic - the EU, USA, UK, Japan and other G7 partners coordinated sanctions, froze central bank assets and restricted trade and finance. (3) Military and financial support to Ukraine from many States. (4) Humanitarian - UN agencies, the ICRC and NGOs delivered aid; European States hosted millions of refugees under temporary protection; the UN and Türkiye brokered the Black Sea Grain Initiative; third States (e.g. Türkiye, Saudi Arabia, the UAE) mediated prisoner exchanges. (5) Accountability - an unprecedented number of States referred the situation to the ICC, joint investigation teams were formed, the Human Rights Council created a Commission of Inquiry, many States intervened in the ICJ case, and States worked on a register of damage and a special tribunal for the crime of aggression.
Limits: the international community is polarised; many States in Asia, Africa and Latin America stayed neutral or abstained and kept trading with Russia; the Security Council remains blocked by the veto; and national interests (energy, security alliances) shape responses, so collaboration is strong among like-minded States but weak at the universal level. This shows the need to strengthen the UN, reform the Security Council and respect a rules-based order - which is especially important for small States like Bhutan that depend on international law for their security."""),
])
Q += case("law2022", 2, T, C2, items=[
    it("1. Do you find a “legal standing” for a petition, why?", 4,
       [("Locus standi: she is a Bhutanese citizen directly affected, claiming her own fundamental right under Article 7(11); Article 7 gives every person the right to approach the Supreme Court or High Court to enforce these rights - so she has standing", 2),
        ("But: the claim must show a real comparator (work of equal value paid more) and a State action; fundamental rights may be reasonably restricted by law; she should first use available administrative/ grievance remedies; standing does not guarantee success", 2)],
       """Yes, Ms. Dechen has legal standing (locus standi). She is a Bhutanese citizen employed by a government department (the Department of Roads) and claims that her own fundamental right under Article 7(11) of the Constitution - the right to equal pay for work of equal value - is being denied. A person who is directly and personally affected by the alleged violation is the proper person to petition. Article 7 of the Constitution itself gives all persons the right to initiate appropriate proceedings in the Supreme Court or the High Court for the enforcement of the rights it confers, subject to the procedures prescribed by law, so the High Court is a proper forum, and her employer is the State, against which fundamental rights are directly enforceable.
However, standing only opens the door. To proceed, the petition must show a concrete grievance: that she is paid less than other workers doing work of equal value (a comparator), not merely that her work is hard and her pay is low. The Court may also expect her to have used the available administrative remedies first (a grievance to the Department of Roads or the ministry responsible for labour), and fundamental rights may be subject to reasonable restrictions imposed by law. So she has standing to petition, but the merits will depend on evidence."""),
    it("2. What is mean by Quantum Meruit? Advise if Ms. Dechen would succeed.", 5,
       [("Meaning: 'as much as he has earned' - a reasonable sum for work done or services rendered where there is no contract, the price was not fixed, the contract is void or was ended by the other party's breach (restitution/ unjust enrichment)", 2),
        ("Advice: unlikely to succeed on quantum meruit - she has a subsisting employment arrangement with a fixed wage that she accepted; quantum meruit does not rewrite an agreed wage; also it is a contract/ civil remedy, not a constitutional one", 2),
        ("Better grounds: Article 7(11) equal pay claim with comparator evidence, hazard/ risk allowance, wage revision through government pay review, occupational safety under labour law; manage her expectations", 1)],
       """Quantum meruit is Latin for 'as much as he has earned'. It is an equitable, restitutionary remedy by which a court awards a reasonable sum for work done or services rendered when there is no enforceable contract fixing the payment - for example where no price was agreed, where the contract turns out to be void, or where the other party has wrongfully ended the contract before the work was finished. Its basis is that a person should not be unjustly enriched by accepting another's work without paying a fair value for it.
Advice: Ms. Dechen is unlikely to succeed on quantum meruit. She is employed under a subsisting employment arrangement as a member of the National Work Force, with wages fixed by the government, which she has accepted and is being paid. Where a valid contract fixes the remuneration, the court will not use quantum meruit to replace the agreed wage with what it thinks is 'fair'; there is also no unjust enrichment, as she is paid what was agreed. Quantum meruit is a private-law (contract) remedy, not a ground for a constitutional order.
Her stronger argument is the constitutional right under Article 7(11) - if she can show that other workers doing work of equal value are paid more - together with claims for hazard or risk allowances, safe working conditions and wage revision through the government's pay review process. I would advise her honestly that the quantum meruit prayer should be dropped or pleaded only as an alternative."""),
    it("3. How would you argue the basis of “right to equal pay for work of equal value” in the Constitution?", 5,
       [("Text: Article 7(11) is a fundamental right of every Bhutanese citizen, directly enforceable through the High Court/ Supreme Court; supported by equality before the law and equal protection (Article 7) and non-discrimination", 1.5),
        ("Interpretation: 'work of equal value' means comparing skill, effort, responsibility and working conditions (hazard, remoteness), not identical jobs; State as employer must not pay less for work of equal value; Principles of State Policy and GNH (well-being, just conditions of work) as aids; international standards ILO Convention 100, UDHR Art. 23, ICESCR Art. 7", 2),
        ("Application: show comparator workers (other government workers or NWF elsewhere) doing work of equal or lower value for higher pay; hazardous, remote work increases value; ask Court for a declaration and order to review wages", 1.5)],
       """I would argue as follows:
1. Text and status: Article 7(11) of the Constitution guarantees every Bhutanese citizen the right to equal pay for work of equal value. It is in Article 7 (Fundamental Rights), so it is not merely a policy goal but an enforceable right, and Article 7 gives every person the right to approach the Supreme Court or High Court to enforce it. The State, as Ms. Dechen's employer, is bound to respect it.
2. Supporting provisions: the right is an expression of the guarantee in Article 7 that all persons are equal before the law and entitled to equal and effective protection of the law without discrimination. The Constitution's Principles of State Policy and the goal of Gross National Happiness direct the State to promote the well-being of its people, which supports fair and just conditions of work.
3. Meaning of 'work of equal value': the phrase goes beyond 'equal work'. Jobs need not be identical; their value is compared by objective factors - skill, effort, responsibility and working conditions. Road maintenance on steep cliffs in heavy monsoon is hazardous, physically demanding and carried out in remote places, which raises its value.
4. International standards: the principle comes from the ILO Equal Remuneration Convention, 1951 (No. 100), Article 23 of the Universal Declaration of Human Rights and Article 7 of the ICESCR, which call for fair wages and equal remuneration for work of equal value; these help the Court interpret Article 7(11).
5. Application: I would produce evidence of comparator workers (for example other government employees or workers in similar hazardous jobs) who are paid more for work of equal or lower value, and ask the Court for a declaration that the wage structure violates Article 7(11) and an order directing the government to review the NWF wages and allowances."""),
    it("4. Propose the parameter of how to assess the value of a work in relation to national priorities so that it can give Ms. Dechen a clear framework on how wages are calculated.", 4,
       [("Objective job evaluation factors: skill/ qualification and training, physical and mental effort, responsibility (public safety, equipment), working conditions (hazard, risk to life, weather, remoteness, hours)", 2),
        ("Link to national priorities and fairness: importance of road connectivity to economy/ GNH, cost of living and living wage, national minimum wage as floor, comparison with similar jobs, hazard/ risk and remote allowances, insurance and safety benefits; gender-neutral; transparent, periodic review", 2)],
       """A clear framework would use objective, gender-neutral job evaluation, as recommended by the ILO for equal pay, and link it to national priorities:
1. Skill: training, experience and technical knowledge required (e.g. operating machinery, slope protection, traffic safety).
2. Effort: physical and mental effort - heavy manual work, long hours, emergency work after landslides and floods.
3. Responsibility: the work keeps the national highways open, protecting public safety, trade and access to services; responsibility for tools, equipment and the safety of road users and co-workers.
4. Working conditions: risk to life and health (landslides, cliffs, traffic, dust), extreme weather, remoteness and separation from family - compensated by hazard, risk and remote-area allowances.
5. National priorities: roads are vital for the economy, tourism, delivery of health and education and Gross National Happiness, so the value of the work to the nation should be recognised.
6. Living standard and comparison: the wage should not be below the national minimum wage and should reflect the cost of living (a living wage), and should be comparable with other jobs scoring the same in the evaluation.
Points for each factor give a job grade; the wage for the grade plus allowances (hazard, remote, overtime) and benefits (insurance, protective equipment, provident fund) gives the pay, reviewed periodically and published so that workers know how it is calculated."""),
    it("5. What national, legal and financial limitations do you see in Ms. Dechen’s case?", 4,
       [("National/ policy: wages of government and NWF workers set by government pay policy/ pay commission - courts reluctant to fix pay (separation of powers); NWF is a large group, decision has wide effect; development priorities", 1.5),
        ("Legal: need comparator and proof of 'equal value'; fundamental rights subject to reasonable restrictions by law; quantum meruit inapplicable; whether to exhaust administrative/ labour remedies first; limited case law; she accepted terms of engagement", 1.5),
        ("Financial: limited government budget/ fiscal space, cost of raising wages for all similar workers; her own cost of litigation and lawyer fees, time; possible need for legal aid", 1)],
       """National limitations: the wages of National Work Force members are set by government pay policy, usually after a pay review, as part of the national budget and development priorities. Courts are reluctant to fix wages themselves, because that is a policy and budget decision for the executive and Parliament (separation of powers). An order for Ms. Dechen would in practice affect thousands of workers in the NWF and similar categories.
Legal limitations: she must prove 'work of equal value' with a valid comparator, which is difficult because road maintenance is not easily compared with other jobs; hard work and low pay alone do not prove unequal pay. Fundamental rights may be subject to reasonable restrictions imposed by law. Quantum meruit does not apply to an agreed wage. She may first have to use administrative and labour grievance procedures. There is little Bhutanese case law on Article 7(11) to rely on, and she accepted the terms of her engagement.
Financial limitations: the government has limited fiscal space and revenue; raising wages for all road workers would have a large budgetary impact. For Ms. Dechen herself, litigation costs money and time, she may lose wages while attending court, and she may need legal aid or pro bono help to pursue the case."""),
    it("6. Do you propose a Class Action Suit?", 3,
       [("Position with reasons: a joint/ representative petition by NWF road workers with the same grievance is better - common questions of law and fact, avoids many separate cases and inconsistent decisions, shares cost, stronger evidence, protects individual from victimisation", 2),
        ("Cautions: Bhutanese procedure has little experience of class actions - file as a joint petition by many workers or through a representative body/ public interest; need consent and authority of members; individual differences in jobs and pay", 1)],
       """Yes, I would propose a collective action, but filed in a form Bhutanese courts can accept. Ms. Dechen's grievance is shared by many roadside workers of the National Work Force across the country: the same employer, the same wage structure and the same legal question under Article 7(11). A collective petition would (1) settle common questions of law and fact in one case and avoid many separate suits and inconsistent decisions; (2) share the cost of litigation and expert evidence; (3) give the Court a fuller picture of the work and pay of the whole group; and (4) protect individual workers from victimisation.
Cautions: class action procedure is not well developed in Bhutan, so the case would be best filed as a joint petition by a number of named workers, or as a representative petition with the written authority of the workers concerned (or as a public interest matter if the Court allows). Individual differences in duties, locations and pay must be shown, and every member must agree to be represented."""),
    it("7. What are the practical judicial impediments do you foresee, if similar cases come before the Courts? How would you decide if you were handed this Case as a Judge?", 5,
       [("Impediments: separation of powers - pay is policy/ budget; lack of objective job evaluation data and comparators; little precedent on Article 7(11); risk of flood of claims and budget impact; enforcement of orders against government; delay, cost, limited legal aid and awareness among workers; judges' expertise on wage setting", 2.5),
        ("Decision as judge: hear evidence, apply Article 7(11) with objective criteria; if unequal pay for work of equal value proved - declaration and direct government to review NWF wages/ allowances within a time frame through job evaluation (not fixing the wage itself); if not proved - dismiss but may recommend hazard allowance/ safety; reject quantum meruit; reasoned, balanced judgment", 2.5)],
       """Practical judicial impediments:
- Separation of powers: wage setting is a policy and budget function of the government and Parliament; courts risk being seen as interfering if they fix pay.
- Evidence: there are no objective job evaluation studies to show what 'work of equal value' is, and comparators are hard to establish; the court lacks expertise in wage setting.
- Precedent: Article 7(11) has hardly been interpreted, so there is little guidance.
- Floodgates and budget: one decision could lead to many similar claims from other low-paid categories with large financial consequences.
- Enforcement: orders against the government depend on budget allocations and may be delayed.
- Access: workers in remote areas have little legal awareness, money or access to lawyers, and cases take time.
How I would decide as a judge: I would admit the petition since the petitioner has standing, and decide on evidence. I would interpret Article 7(11) as an enforceable right requiring the State to pay equally for work of equal value judged by objective criteria (skill, effort, responsibility, working conditions). If the evidence showed that roadside workers are paid less than comparators doing work of equal value, I would issue a declaration that the wage structure violates Article 7(11) and direct the government to carry out an objective job evaluation and revise the wages and hazard allowances within a reasonable time, rather than fixing the amount myself - respecting the separation of powers while protecting the right. If unequal pay for equal value was not proved, I would dismiss the petition, but could draw the government's attention to occupational safety and fair working conditions. I would reject the quantum meruit prayer because the remuneration is fixed by an existing arrangement. The judgment would be fully reasoned so that it guides similar cases."""),
])
PATTERN = [  # BCSE 2022 Paper III Law (first and latest Law Paper III on the site): 100 marks, 150 min + 15 min reading
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 50, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 4, "marks_each": 5, "answer_any": None},
    {"title": "Section B: Case study (answer either Case I or Case II)", "type": "passage", "count": 2, "marks_each": 30, "answer_any": 1},
]
