"""ME Technical Paper III (Subject Specialisation Paper), Law, BCSE 2015 - real paper ('for Law graduates'; exam held 11
October 2015; PDF sent by the founder). Same layout and marks as the Law pattern set by the 2022 paper (50 MCQs x 1, 4
short answers x 5, Case I or Case II x 30), so it is ADDED to the pattern. Case I is 2 + 5 + 12 + 6 + 5 and Case II
2 + 8 + 5 + 5 + 5 + 5 (each 30, as printed); no re-layout. Short answer 1 printed '(2+1.5+1.5)': written as parts a)-c)
with those marks. The automatic parse failed; the MCQs were parsed again from the text and checked against the PDF.
Repeats (already in the bank; recorded as 2015 appearances, not loaded again, not padded): MCQ 20 (declaratory theory of
recognition - live 2021 MCQ 'What is the declaratory theory of recognition?'); MCQ 25 (year Bhutan abolished capital
punishment, 2004 - live 2020 MCQ); MCQ 26 (the ICC created by the Rome Statute - live 2019 MCQ 'The International
Criminal Court is established by ___ on July 17, 1998'). So Part I has 47 MCQs.
Similar topic kept (not the same question): MCQ 5 (which are the formal sources - live items ask where they are listed or
which is NOT a source); MCQ 9 and MCQ 30 (statehood/ Montevideo - live items are short answers on the criteria); MCQ 19
(fundamental change of circumstances = rebus sic stantibus; the live 2021 MCQ asks the reverse, what rebus sic stantibus
relates to - kept, but the main session may treat it as a repeat); MCQ 24 (which is NOT a result of the Earth Summit -
the live 2019 MCQ asks which is an outcome, answer 'all of the above'); MCQ 29 (ICJ jurisdiction based on consent - the
live item asks the most prominent means of consent); short answer 4 (differences AND similarities of common law and civil
law - the live 2016 short answer asks three differences and example countries); short answer 2 (Bhutan dualist or monist
- the live item is an MCQ on when a treaty becomes law of the Kingdom).
Replaced by new MCQs (marked new):
- 10, 11 and 12 (when international law binds 'most' or 'all' nations; when it is 'only effective'; whether its rules
  come from 'many sovereign entities' or a 'horizontal relationship' - textbook-quiz items whose keys depend on one
  author's wording; more than one option is arguable) -> N1 (Article 102 registration of treaties), N2 (VCLT adopted
  1969), N3 (persistent objector).
- 28 (election of ICJ judges: the Security Council votes without distinction between permanent and non-permanent members
  (Statute Article 10(2)), but whether that makes it 'a procedural matter' is arguable - c or d) -> N4 (absolute majority
  in both the General Assembly and the Security Council).
- 34 (least frequent method of selecting judges worldwide: depends on one textbook's classification; no single defensible
  key) -> N5 (stare decisis).
- 48 (the 'only three countries' that have not ratified the CRC 'USA, Somalia and South Sudan': wrong on the exam date -
  South Sudan ratified in January 2015 and Somalia on 1 October 2015; only the United States remains) -> N6 (Committee on
  the Rights of the Child monitors the CRC).
Fixes to the PDF: MCQ 1 'synonymous to' -> 'synonymous with'; MCQ 18 option a 'general principals' -> 'general
principles'; MCQ 19 'Jus ad bello' -> 'Jus ad bellum'; MCQ 21 'Identify statement' -> 'Identify the statement'; MCQ 24
stem 'The Following are all results ...:' made a NOT question ('... EXCEPT:') and option b given its real name ('...
Fauna and Flora in their Natural State', the London Convention of 1933).
Facts checked on the web (my own words): Bhutan's Copyright Act 2001 has free-use exceptions for quotation (with source
and author named) and reproduction for information (WIPO limitations survey, https://wipo.int/export/sites/www/copyright/en/docs/limitations/bt.pdf;
WIPO Lex BT003, https://www.wipo.int/wipolex/en/legislation/details/5213); defamation is a criminal offence under sections
317-320 of the Penal Code of Bhutan 2004, punishable by fine and up to three years' imprisonment (CIVICUS Monitor,
https://monitor.civicus.org/explore/bhutan-urged-repeal-criminal-defamation-laws-during-human-right-council-review/;
The Bhutanese, 'Defamation Law in Bhutan: Some Reflections', https://thebhutanese.bt/?p=26901).
For an expert to confirm (flagged in the case notes): Case I - the Bhutanese copyright position on interviews, employer
ownership of works made in employment and the exact exceptions (section numbers not cited); Case II - whether a
Bhutanese court would treat the claim as criminal, civil or both, the defences in the Penal Code, and the source of
parliamentary privilege in Bhutan (Constitution/ National Assembly and National Council Acts - no article numbers cited
because they could not be confirmed). Short answer 2 cites Constitution Article 10(25) (treaties become law on
ratification by Parliament unless inconsistent with the Constitution) as already used in the live 2018/ 2019 modules.
No figures.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Law): BCSE 2015, batch 1"
GROUP_TAG = "law2015"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "law"
ADDS_TO_PAPER = True  # 2022 is the latest Law paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2015 Main Examination, Technical Paper III, Law", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Law"

MCQ = r"""[
{
"n": 1,
"stem": "‘International law’ is synonymous to:",
"opts": [
"International humanitarian law",
"Law of Nations",
"Human rights",
"Customary law"
]
},
{
"n": 2,
"stem": "Which of the following is not associated with the UNO?",
"opts": [
"ILO",
"WHO",
"ASEAN",
"All of the above"
]
},
{
"n": 3,
"stem": "Hugo Grotius popularly known as father of International Law was born in:",
"opts": [
"France",
"Sweden",
"England",
"Holland"
]
},
{
"n": 4,
"stem": "What are countervailing measures?",
"opts": [
"Measures which a State may initiate against another State when that other State has legally subsidised any of its domestic industries",
"Measures which a national government may initiate against another State when that other State has not subsidised any of its domestic industries",
"Measures which a State may initiate against another State when that other State has illegally subsidised any of its domestic industries",
"Measures which a national government may initiate against another State when that other State has not illegally subsidised any its domestic industries"
]
},
{
"n": 5,
"stem": "Which are the formal sources of international law?",
"opts": [
"Treaties, custom and general principles of law",
"Custom, treaties and judicial decisions",
"General Assembly resolutions",
"All of the above"
]
},
{
"n": 6,
"stem": "The closely guarded formula for making Coca-Cola is an example of what type of IP?",
"opts": [
"Patent",
"Trade Secret",
"Trademark",
"Copyright"
]
},
{
"n": 7,
"stem": "Where can you test nuclear weapons, allowable by international law?",
"opts": [
"Antarctica",
"Corfu channel",
"The Moon",
"None of the above"
]
},
{
"n": 8,
"stem": "What is the first article in the Universal Declaration of Human Rights?",
"opts": [
"Everyone has the right to life, liberty and security of person",
"No one shall be subjected to torture or to cruel, inhuman or degrading treatment or punishment",
"All human beings are born free and equal in dignity and rights",
"All are equal before the law and are entitled without any discrimination to equal protection of the law"
]
},
{
"n": 9,
"stem": "Which of these is not a recognized criterion for statehood?",
"opts": [
"Defined territory",
"Government",
"An army",
"Permanent population"
]
},
{
"n": 10,
"stem": "International Law is a field of law which differs from the internal, or domestic, law of a nation. It clearly binds the community of nations:",
"opts": [
"Under only the Monist theory on the relationship between international and municipal law",
"Under only the Dualist theory on the relationship between international and municipal law",
"When most nations consider it a part of the mutual expectations in their relations with each other",
"Only when all nations consider it a part of the mutual expectations in their relations with each other"
]
},
{
"n": 11,
"stem": "International Law is only effective:",
"opts": [
"Absent supreme executive, legislative, and judicial bodies",
"Because there are supreme executive, legislative, and judicial bodies",
"When all nations apply it in their international relations",
"When enough nations apply it in their international relations"
]
},
{
"n": 12,
"stem": "The rules of International Law are derived from:",
"opts": [
"One sovereign entity",
"Many sovereign entities",
"A vertical relationship between those who govern and those who are governed by it",
"A horizontal, or equal, relationship between the governing bodies of International Law and those of each individual nation"
]
},
{
"n": 13,
"stem": "The term “source of International Law” unquestionably includes:",
"opts": [
"A regional custom",
"An international custom, for which there is sufficient evidence of its existence",
"A regional treaty",
"All international treaties"
]
},
{
"n": 14,
"stem": "There is a hierarchy among the ICJ Statute’s Article 38 sources of International Law, in that:",
"opts": [
"Those listed first take precedence over those listed later",
"Treaties, the first listed source, necessarily carry more weight than any other source",
"Any sources not therein listed are necessarily secondary to those listed in Article 38",
"Some Article 38 sources are designated as “subsidiary” sources"
]
},
{
"n": 15,
"stem": "State X and State Y enter into a treaty, creating mutual obligations under International Law. State X’s Supreme Court subsequently determines that this treaty violates the State X Constitution. Under International Law:",
"opts": [
"State X need not comply with its treaty obligations",
"State X must comply with its treaty obligations",
"The domestic tribunals of State X need not apply International Law",
"The domestic tribunals of State X may choose between the application of the State X law and International Law."
]
},
{
"n": 16,
"stem": "Codification of international law was first attempted in 1789 by:",
"opts": [
"Abbe Gregoire",
"Czar Nicholas",
"Bentham",
"Hugo Grotius"
]
},
{
"n": 17,
"stem": "State X is a small area on the Mediterranean Sea. It is not a part of either France or Italy. It is not a member of the United Nations. X possesses international personality:",
"opts": [
"If it is a State",
"Only if it ultimately attains UN membership",
"If it is both a State and it becomes a member of an international organization",
"Regardless of whether it is a State or not"
]
},
{
"n": 18,
"stem": "Which of the following statement is false?",
"opts": [
"In determining whether a common State practice is International Law, all of the following sources may be examined: a) custom; b) general principals of law; c) judicial decisions; and d) learned treatises by qualified jurists",
"A state may not rely on its own domestic law as a defense to a breach of International Law",
"“Public” International Law deals with relations between States, while “private” International Law deals with relations between individuals that may be affected by State treaties",
"International Law is not really law that binds State relations because there is no international legislative body"
]
},
{
"n": 19,
"stem": "In the treaty law, a fundamental change in the circumstance is:",
"opts": [
"Jus cogens",
"Pacta sunt servanda",
"Rebus sic stantibus",
"Jus ad bello"
]
},
{
"n": 20,
"stem": "As per declaratory theory of recognition:",
"opts": [
"A State is created through recognition by other States",
"State is created through recognition by International Organisation",
"A State comes into existence as soon as it acquires all the attributes of statehood",
"None of the above"
]
},
{
"n": 21,
"stem": "Identify statement which is not related to res communis:",
"opts": [
"Consists of the high seas",
"Consists of the outer space",
"Not capable of being placed under sovereignty",
"Consists of the air space"
]
},
{
"n": 22,
"stem": "The maximum limit of the contiguous zone is ___________ nautical miles from the territorial sea baselines.",
"opts": [
"12",
"24",
"200",
"100"
]
},
{
"n": 23,
"stem": "Which one of the following is not a multilateral treaty on outer space?",
"opts": [
"Agreement on the Rescue of Astronauts, the Return of Astronauts and the Return of Objects Launched into Outer Space",
"Convention on International Liability for Damage Caused by Space Objects",
"Chicago Convention on International Civil Aviation",
"Agreement Governing the Activities of States on the Moon and Other Celestial Bodies."
]
},
{
"n": 24,
"stem": "The Following are all results of the Rio UN Conference on Environment and Development popularly known as the Earth Summit:",
"opts": [
"Agenda 21",
"The Convention relative to the Preservation of Fauna and Flora in their Natural Habitat",
"The Convention on Biological Diversity",
"The Framework Convention on Climate Change"
]
},
{
"n": 25,
"stem": "When did Bhutan abolish capital punishment?",
"opts": [
"2000",
"1999",
"2001",
"2004"
]
},
{
"n": 26,
"stem": "The International Criminal Court is created by:",
"opts": [
"Berne Convention",
"Chicago Convention",
"The Rome Statute",
"New York Convention"
]
},
{
"n": 27,
"stem": "Which of these is true about International Court of Justice and Permanent Court of International Justice?",
"opts": [
"PCIJ was formed under the covenant of league of nations",
"ICJ succeeds PCIJ",
"Statute of ICJ is based on the statute of PCIJ",
"All of the above"
]
},
{
"n": 28,
"stem": "What is true about the voting process for the election of members of ICJ?",
"opts": [
"Only the permanent members of the Security Council participate in the voting",
"It is a procedural matter",
"Both permanent and non-permanent members of the Security Council participate in voting",
"Both (b) & (c)"
]
},
{
"n": 29,
"stem": "Jurisdiction of the ICJ is based on:",
"opts": [
"Consent of the parties",
"Sovereignty of United Nations",
"Veto power of permanent members of security council",
"Statute of ICJ"
]
},
{
"n": 30,
"stem": "Which document establishes the “state as a person of international law”?",
"opts": [
"1968 Hartford Convention on the Obligations of States",
"1933 Montevideo Convention on the Rights and Duties of States",
"Peace of Westphalia, 1648",
"Statute of the International Criminal Court"
]
},
{
"n": 31,
"stem": "According to the United Nations Charter in the General Assembly, voting is on the basis of:",
"opts": [
"One vote for each member state",
"Human rights record",
"Geographic regional bloc",
"Percentage of the UN budget that the member state provides"
]
},
{
"n": 32,
"stem": "How many states signed the UN Charter when it was first established in 1945?",
"opts": [
"39",
"51",
"191",
"72"
]
},
{
"n": 33,
"stem": "The International Criminal Court has jurisdiction over the following crimes, with the exception of:",
"opts": [
"Genocide",
"Terrorism",
"War crimes",
"Crimes against humanity"
]
},
{
"n": 34,
"stem": "The least frequent method by which judges are selected worldwide is:",
"opts": [
"Election",
"Appointment",
"Career path",
"Merit appointments"
]
},
{
"n": 35,
"stem": "A judge explains to the courtroom observers that she has sentenced a convicted murderer to death in order to prevent others from committing an offence. What punishment justification is the judge offering?",
"opts": [
"Rehabilitation",
"Specific deterrence",
"Incapacitation",
"General deterrence"
]
},
{
"n": 36,
"stem": "UNHCR, the UN Refugee Agency, protects and assists",
"opts": [
"People displaced by war and persecution",
"People who want to work or study overseas",
"People who lost their homes in natural disaster",
"All of the above"
]
},
{
"n": 37,
"stem": "What is the legal definition of a refugee?",
"opts": [
"A person who has been persecuted in their own country",
"A person who has come to another country to claim asylum",
"A person who has a well-founded fear of persecution in their own country",
"None of the above"
]
},
{
"n": 38,
"stem": "Private international law, also known as __________________ of laws, aims to resolve disputes between parties from different jurisdictions.",
"opts": [
"Contrast",
"Conflict",
"Concession",
"Resolution"
]
},
{
"n": 39,
"stem": "________________ is the reference of a dispute to an impartial (third) person chosen by the parties who agree in advance to abide by the award issued after the hearing.",
"opts": [
"Mediation",
"Litigation",
"Arbitration",
"Negotiation"
]
},
{
"n": 40,
"stem": "Contracting parties will often include a clear__________________ clause that states which laws a court should apply in case of dispute.",
"opts": [
"Termination",
"Choice of law",
"Assignment",
"Jurisdiction"
]
},
{
"n": 41,
"stem": "What does CEDAW stand for?",
"opts": [
"Convention on the Elimination of All Forms of Discrimination against Women",
"Convention on the Elimination of Discrimination against Women",
"Convention on Ending Discrimination against Women",
"All of the above"
]
},
{
"n": 42,
"stem": "CEDAW applies to:",
"opts": [
"Women only",
"Girls and women of all ages",
"Adolescent girls and women only",
"Women of 18 years and above"
]
},
{
"n": 43,
"stem": "Which human rights agreements describe girls’ rights:",
"opts": [
"Convention on the Rights of the Child",
"Convention on the Elimination of All Forms of Discrimination against Women",
"Universal Declaration of Human Rights",
"All of the above"
]
},
{
"n": 44,
"stem": "Regarding marriage, CEDAW says:",
"opts": [
"Marriage can take place at any age, if parents of the bride and groom agree",
"Governments should specify a minimum age for marriage",
"If local customs and traditions are followed, marriages do not need to be registered",
"None of the above"
]
},
{
"n": 45,
"stem": "The Optional Protocol to CEDAW:",
"opts": [
"Is an international agreement",
"Allows girls and women to bring complaints to the attention of the CEDAW Committee",
"Further protects the rights of girls and women.",
"All of the above"
]
},
{
"n": 46,
"stem": "Which of these is NOT a need?",
"opts": [
"Food",
"Shelter",
"Computer",
"Water"
]
},
{
"n": 47,
"stem": "Why do children need a separate convention for their human rights?",
"opts": [
"Because other human rights treaties do not apply to them",
"Because human rights and children’s rights are separate issues",
"Because children and young people have distinct needs and require special protection to ensure their rights are upheld",
"All of the above"
]
},
{
"n": 48,
"stem": "Which are the only three countries that have not ratified the UN Convention on the Rights of the Child",
"opts": [
"Serbia, USA and the Democratic Republic of the Congo",
"South Sudan, Switzerland, Venezuela",
"USA, Somalia and South Sudan",
"USA, South Sudan and Bhutan"
]
},
{
"n": 49,
"stem": "The act by which a state, in compliance with a formal demand or request, surrenders to another state an alleged offender or fugitive criminal who has sought refuge in the territory of the first state, in order to stand trial or complete prison term is called:",
"opts": [
"Extraction",
"Deportation",
"Extradition",
"Extraterritoriality"
]
},
{
"n": 50,
"stem": "The minimum requirements for obtaining a patent are that the invention must be:",
"opts": [
"Novel",
"Non-obvious or include an inventive step",
"Useful or capable of industrial application",
"All of the above."
]
}
]"""

KEY = {
    1: ("b", "'Law of Nations' (jus gentium, droit des gens) is the older name for international law; the term 'international law' was coined by Bentham in 1789."),
    2: ("c", "ASEAN is a regional organisation of South-East Asian States; the ILO and WHO are UN specialised agencies."),
    3: ("d", "Hugo Grotius (1583-1645), author of De Jure Belli ac Pacis (1625), was born in Delft in Holland (the Dutch Republic)."),
    4: ("c", "Countervailing duties/ measures are taken by an importing State to offset subsidies (prohibited or actionable under the WTO Agreement on Subsidies and Countervailing Measures) given by another State that injure its domestic industry."),
    5: ("a", "Article 38(1) of the ICJ Statute: treaties, custom and general principles of law are the formal sources; judicial decisions and teachings are only 'subsidiary means'; General Assembly resolutions are not a formal source."),
    6: ("b", "A trade secret protects confidential business information (like the Coca-Cola formula) for as long as it is kept secret; a patent would have required public disclosure."),
    7: ("d", "Nuclear tests are banned in Antarctica (Antarctic Treaty 1959), on the Moon (Outer Space Treaty 1967, Moon Agreement) and under water/ in the atmosphere (Partial Test Ban Treaty 1963), which covers the Corfu Channel."),
    8: ("c", "UDHR Article 1: 'All human beings are born free and equal in dignity and rights.' Option a is Article 3, b Article 5 and d Article 7."),
    9: ("c", "The Montevideo Convention (1933), Article 1: permanent population, defined territory, government and capacity to enter into relations with other States; an army is not required."),
    13: ("b", "Article 38(1)(b) of the ICJ Statute names 'international custom, as evidence of a general practice accepted as law'; regional custom and treaties bind only certain States, and not all treaties are sources of general law."),
    14: ("d", "Article 38(1)(d) calls judicial decisions and the teachings of highly qualified publicists 'subsidiary means' for determining rules of law; otherwise there is no formal hierarchy."),
    15: ("b", "A State may not invoke its internal law, even its constitution, as justification for failure to perform a treaty (VCLT Article 27; Article 46 allows invalidity only for a manifest violation of a rule of fundamental importance on competence)."),
    16: ("c", "Jeremy Bentham, who coined the term 'international law' in 1789, proposed a codification of the whole of international law at that time."),
    17: ("a", "International personality follows from statehood; UN membership or membership of any organisation is not required (e.g. Switzerland was not a UN member until 2002)."),
    18: ("d", "International law is binding law; the lack of a central legislature does not deprive it of legal force - States accept and comply with it, and courts apply it."),
    19: ("c", "Rebus sic stantibus (VCLT Article 62) - a fundamental change of circumstances may be invoked, in narrow conditions, to terminate or withdraw from a treaty."),
    21: ("d", "Res communis areas (high seas, outer space) cannot be placed under any State's sovereignty; the airspace above a State's territory is under its complete and exclusive sovereignty (Chicago Convention Article 1)."),
    22: ("b", "UNCLOS Article 33(2): the contiguous zone may not extend beyond 24 nautical miles from the baselines of the territorial sea."),
    23: ("c", "The Chicago Convention (1944) governs international civil aviation; the others are UN outer space treaties (Rescue Agreement 1968, Liability Convention 1972, Moon Agreement 1979)."),
    24: ("b", "The 1992 Rio Earth Summit produced Agenda 21, the Rio Declaration, the Forest Principles and opened the CBD and UNFCCC for signature; the 1933 London Convention on fauna and flora is far older."),
    27: ("d", "The PCIJ was set up under Article 14 of the League of Nations Covenant; the ICJ (1945) succeeded it, and the ICJ Statute is based on the PCIJ Statute."),
    29: ("a", "The ICJ's contentious jurisdiction rests on the consent of the States parties - by special agreement, a compromissory clause, optional clause declarations (Article 36(2)) or forum prorogatum."),
    30: ("b", "The Montevideo Convention on the Rights and Duties of States (1933), Article 1, states that 'the State as a person of international law' should possess the four qualifications of statehood."),
    31: ("a", "UN Charter Article 18(1): each member of the General Assembly has one vote."),
    32: ("b", "The UN had 51 original members: 50 States signed the Charter at San Francisco on 26 June 1945 and Poland signed later in 1945."),
    33: ("b", "Rome Statute Article 5: genocide, crimes against humanity, war crimes and the crime of aggression; terrorism as such is not within the ICC's jurisdiction."),
    35: ("d", "General deterrence aims to discourage other people in society from offending; specific deterrence aims to discourage the offender himself."),
    36: ("a", "UNHCR's mandate is to protect and assist refugees and others forcibly displaced by war, conflict and persecution (and stateless people); not people moving to work or study."),
    37: ("c", "1951 Refugee Convention Article 1A(2): a refugee is a person outside his or her country owing to a well-founded fear of being persecuted for reasons of race, religion, nationality, membership of a particular social group or political opinion."),
    38: ("b", "Private international law is also called the conflict of laws: it decides which court has jurisdiction, which law applies and whether foreign judgments are recognised."),
    39: ("c", "Arbitration: the parties refer the dispute to an impartial arbitrator they choose and agree in advance to be bound by the award; a mediator only helps the parties settle."),
    40: ("b", "A choice of law (governing law) clause states which legal system governs the contract; a jurisdiction clause chooses the court."),
    41: ("a", "CEDAW = Convention on the Elimination of All Forms of Discrimination against Women (1979)."),
    42: ("b", "CEDAW protects all women and girls, whatever their age; its Committee treats discrimination against girls (e.g. child marriage, education) as covered."),
    43: ("d", "Girls' rights are set out in the CRC (as children), CEDAW (as females) and the UDHR (as human beings)."),
    44: ("b", "CEDAW Article 16(2): the betrothal and marriage of a child has no legal effect, and States must specify a minimum age for marriage and make registration of marriages compulsory."),
    45: ("d", "The Optional Protocol (1999) is a separate treaty that lets individuals or groups submit complaints to the CEDAW Committee and allows inquiries, giving further protection."),
    46: ("c", "Food, shelter and water are basic needs for survival; a computer is useful but not a basic need."),
    47: ("c", "Children have particular needs and vulnerabilities (care, development, protection from exploitation) that call for special protection, although general human rights treaties also apply to them."),
    49: ("c", "Extradition is the formal surrender of an accused or convicted person by one State to another at its request, usually under a treaty."),
    50: ("d", "Patentability requires novelty, an inventive step (non-obviousness) and industrial applicability (usefulness) (TRIPS Article 27(1))."),
}

FIX = {
    1: {"stem": "‘International law’ is synonymous with:"},
    18: {"opts": ["In determining whether a common State practice is International Law, all of the following sources may be examined: a) custom; b) general principles of law; c) judicial decisions; and d) learned treatises by qualified jurists",
                  "A state may not rely on its own domestic law as a defense to a breach of International Law",
                  "“Public” International Law deals with relations between States, while “private” International Law deals with relations between individuals that may be affected by State treaties",
                  "International Law is not really law that binds State relations because there is no international legislative body"]},
    19: {"opts": ["Jus cogens", "Pacta sunt servanda", "Rebus sic stantibus", "Jus ad bellum"]},
    21: {"stem": "Identify the statement which is not related to res communis:"},
    24: {"stem": "All of the following are results of the Rio UN Conference on Environment and Development, popularly known as the Earth Summit, EXCEPT:",
         "opts": ["Agenda 21", "The Convention relative to the Preservation of Fauna and Flora in their Natural State",
                  "The Convention on Biological Diversity", "The Framework Convention on Climate Change"]},
}

T = TOPIC
ISS1 = ["Bhutan-specific copyright points written by Claude from general copyright principles and WIPO summaries of the Copyright Act of the Kingdom of Bhutan 2001: an expert should confirm how the Act treats interviews/ spoken words, employer ownership of works made in employment, and the quotation and information exceptions (section numbers deliberately not cited)."]
ISS2 = ["Bhutan-specific defamation points written by Claude: defamation is an offence under sections 317-320 of the Penal Code of Bhutan 2004 (fine and up to three years' imprisonment); an expert should confirm whether a civil claim for compensation also lies, the defences recognised, and the legal source of parliamentary privilege (Constitution/ National Assembly Act/ National Council Act) - article numbers not cited."]
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Under Article 102 of the UN Charter, every treaty entered into by a member of the United Nations shall, as soon as possible, be:",
            ["Registered with the Secretariat and published by it", "Approved by the Security Council", "Ratified by the General Assembly", "Deposited with the International Court of Justice"], "a",
            "Article 102(1) requires registration with, and publication by, the UN Secretariat; under Article 102(2) an unregistered treaty cannot be invoked before any UN organ."),
    new_mcq(2, T, "The Vienna Convention on the Law of Treaties, which codifies the rules on the making, interpretation and termination of treaties between States, was adopted in:",
            ["1969", "1945", "1958", "1986"], "a",
            "The VCLT was adopted on 23 May 1969 and entered into force in 1980; the 1986 Vienna Convention covers treaties involving international organisations."),
    new_mcq(3, T, "Under the 'persistent objector' rule, a State that has clearly and consistently objected to a new rule of customary international law while the rule was forming:",
            ["Is not bound by that rule, unless it is a peremptory norm", "Is bound by it like every other State", "Is bound only after ten years", "Must withdraw from the United Nations"], "a",
            "Customary law binds all States, but a State that objected persistently from the start of the rule's formation is exempt from it (Anglo-Norwegian Fisheries case, 1951); this does not apply to jus cogens."),
    new_mcq(4, T, "The fifteen judges of the International Court of Justice are elected by:",
            ["An absolute majority in both the General Assembly and the Security Council, voting independently",
             "The Security Council alone, subject to the veto",
             "A two-thirds majority of the General Assembly alone",
             "The sitting judges of the Court"], "a",
            "ICJ Statute Articles 4, 8 and 10: the General Assembly and Security Council vote separately, a candidate needs an absolute majority in both, and in the Council there is no distinction between permanent and non-permanent members (no veto)."),
    new_mcq(5, T, "The doctrine under which courts follow the legal principles laid down by higher courts in earlier cases with similar facts is known as:",
            ["Stare decisis", "Res judicata", "Ultra vires", "Obiter dictum"], "a",
            "Stare decisis ('to stand by things decided') is the doctrine of binding precedent central to common law systems; res judicata bars re-litigating a case already decided between the same parties."),
    new_mcq(6, T, "The implementation of the Convention on the Rights of the Child by States Parties is monitored by:",
            ["The Committee on the Rights of the Child", "The UNICEF Executive Board", "The International Court of Justice", "The UN Security Council"], "a",
            "CRC Articles 43-44: States Parties report periodically to the Committee on the Rights of the Child, a body of independent experts, which issues concluding observations."),
    saq(1, T, """Explain the differences between signature, ratification and accession with regard to the law of treaties.
a) Signature (2 marks)
b) Ratification (1.5 marks)
c) Accession (1.5 marks)""",
        [("a) Signature: authenticates the agreed text (VCLT Article 10); for treaties subject to ratification it expresses willingness to proceed and does not bind the State to the treaty, but creates an obligation not to defeat its object and purpose (Article 18); signature binds only where the treaty or parties so provide (Article 12)", 2),
         ("b) Ratification: the international act by which a State that signed confirms its consent to be bound (Articles 2(1)(b), 14), after domestic approval (in Bhutan, Parliament), by exchange or deposit of the instrument (Article 16)", 1.5),
         ("c) Accession: consent to be bound by a State that did not sign, usually after the treaty is closed for signature or in force (Article 15); same legal effect as ratification, one step", 1.5)],
        """a) Signature: once a treaty's text is negotiated and adopted, signature by authorised representatives authenticates the text as final (VCLT Article 10). Where the treaty is subject to ratification - the usual case for multilateral treaties - signature does not make the State a party or bind it to the treaty's provisions; it shows the State's intention to consider becoming a party. It does, however, oblige the State to refrain from acts that would defeat the object and purpose of the treaty until it makes clear that it will not become a party (Article 18). In some treaties (often bilateral or simple agreements) signature itself expresses consent to be bound, if the treaty provides or the parties agree (Article 12).
b) Ratification: the international act by which a State that has signed establishes on the international plane its consent to be bound (Articles 2(1)(b) and 14). It follows the State's internal procedure (e.g. approval by Parliament - in Bhutan under Article 10(25) of the Constitution) and is completed by exchanging instruments (bilateral) or depositing the instrument of ratification with the depositary (multilateral) (Article 16). The treaty then binds the State once it enters into force.
c) Accession: the act by which a State that did not sign the treaty becomes a party to it, usually after the signature period has closed or after the treaty has entered into force (Article 15). It has the same legal effect as signature plus ratification, but it is done in a single step by depositing an instrument of accession."""),
    saq(2, T, "Explain whether Bhutan is a dualist or a monist country in light of the relevant provisions of the Constitution of Bhutan.",
        [("Explains monism (one legal order; treaties apply directly in domestic law) and dualism (two separate orders; treaties need an act of the legislature to take effect domestically)", 1.5),
         ("Article 10(25): international conventions, covenants, treaties, protocols and agreements entered into by the Kingdom are deemed law of the Kingdom only upon ratification by Parliament, unless inconsistent with the Constitution", 1.5),
         ("Article 1: the Constitution is the supreme law - a treaty inconsistent with it does not become law; laws must conform to it", 1),
         ("Conclusion: Bhutan is essentially dualist (needs Parliament's act before a treaty is domestic law), with a monist feature - once ratified the treaty becomes law without separate implementing legislation (a 'modified dualist' approach)", 1)],
        """Monism treats international law and national law as one legal order, so a treaty binding on the State applies directly in its courts (e.g. the Netherlands). Dualism treats them as two separate orders, so a treaty binds the State internationally but has effect inside the country only when the legislature turns it into domestic law (e.g. the United Kingdom, India).
Bhutan's Constitution (2008) answers the question in Article 10(25): international conventions, covenants, treaties, protocols and agreements entered into by the Kingdom are deemed to be law of the Kingdom only upon ratification by Parliament, unless they are inconsistent with the Constitution. Article 1 makes the Constitution the supreme law of the State, so a treaty that conflicts with it cannot become law.
So a treaty signed by the Government does not by that fact become domestic law; an act of the legislature (Parliament's ratification) is required, and the Constitution prevails over treaties. This is the essence of dualism. But once Parliament ratifies, the treaty is 'deemed to be law' directly, without a separate implementing statute - a feature of monism. Bhutan is therefore best described as a dualist country with a monist element in incorporation (a modified or soft dualist approach)."""),
    saq(3, T, "Can the human rights set forth in the UN International Covenant on Civil and Political Rights be derogated?",
        [("Yes, under Article 4, in a time of public emergency which threatens the life of the nation and is officially proclaimed", 1),
         ("Conditions: only to the extent strictly required by the situation; not inconsistent with other international obligations; no discrimination solely on race, colour, sex, language, religion or social origin", 1.5),
         ("Procedure: immediately inform other States Parties through the UN Secretary-General of the provisions derogated and reasons, and of the end of the derogation (Article 4(3))", 1),
         ("Non-derogable rights (Article 4(2)): life (6), torture (7), slavery and servitude (8(1),(2)), imprisonment for inability to fulfil a contract (11), non-retroactivity of criminal law (15), recognition as a person before the law (16), freedom of thought, conscience and religion (18)", 1.5)],
        """Yes, but only some rights, and only in strict conditions. Article 4 of the ICCPR allows a State Party to take measures derogating from its obligations:
1. Situation: only in a time of public emergency which threatens the life of the nation and the existence of which is officially proclaimed (e.g. war, serious internal disorder, a major disaster).
2. Limits: the measures must be only to the extent strictly required by the exigencies of the situation (necessity and proportionality, temporary), must not be inconsistent with the State's other obligations under international law, and must not involve discrimination solely on the ground of race, colour, sex, language, religion or social origin.
3. Procedure: the State must immediately inform the other States Parties, through the UN Secretary-General, of the provisions it has derogated from and the reasons, and inform them again when the derogation ends (Article 4(3)).
4. Non-derogable rights: Article 4(2) forbids any derogation from Article 6 (right to life), 7 (freedom from torture or cruel, inhuman or degrading treatment), 8(1) and (2) (slavery and servitude), 11 (no imprisonment merely for inability to fulfil a contract), 15 (no retroactive criminal law), 16 (recognition as a person before the law) and 18 (freedom of thought, conscience and religion). The Human Rights Committee (General Comment 29) adds that some other guarantees, such as fair-trial essentials and humane treatment of detainees, cannot in practice be suspended. Derogation also differs from the ordinary limitation clauses in some articles (e.g. 12, 19, 21, 22), which allow restrictions for public order, health or morals at all times."""),
    saq(4, T, "Describe the differences and similarities between the common law and the civil law system.",
        [("Differences: main source - judicial precedent/ stare decisis vs comprehensive written codes; role of the judge - law-maker through precedent vs applies/ interprets the code", 1.5),
         ("Differences: procedure - adversarial (lawyers lead, judge umpire, juries) vs inquisitorial (judge investigates, written procedure); origin - English customary law vs Roman law and the Napoleonic/ German codes; weight of scholarly writing", 1.5),
         ("Similarities: both protect rights and justice, rely on legislation (statutes are important in common law too), courts interpret law and give reasoned judgments, appeal systems, rule of law and independent judiciary", 1.5),
         ("Convergence: common law countries codify more and civil law courts follow settled case law (jurisprudence constante); examples of each system", 0.5)],
        """Differences:
1. Sources of law - in the common law system (England, the USA, India, Australia) judicial decisions are a primary source and lower courts are bound by higher courts' decisions (stare decisis); in the civil law system (France, Germany, Japan, most of Europe and Latin America) the main source is comprehensive written codes enacted by the legislature, and decisions do not formally bind other courts.
2. Role of the judge - common law judges make and develop law through precedent; civil law judges apply and interpret the code and are not regarded as law-makers.
3. Procedure - common law trials are adversarial: the parties' lawyers present evidence and cross-examine while the judge is a neutral umpire, sometimes with a jury; civil law trials are inquisitorial: the judge directs the investigation and questioning, mostly on written files, and juries are rare.
4. Origin and method - common law grew from English customary law and court decisions and reasons from case to case; civil law comes from Roman law (Justinian's Corpus Juris Civilis) and the Napoleonic and German codes and reasons from general principles in the code, with legal scholars' writings carrying great weight.
Similarities: both aim at justice, certainty and the protection of rights under the rule of law; both have legislatures that make statutes, which are a major source in common law countries too; both have independent courts that interpret the law, give reasoned judgments and have systems of appeal; and both recognise constitutions as supreme law.
The systems are converging: common law countries codify more and more law, while civil law courts give weight to consistent case law (jurisprudence constante). Many countries are mixed systems."""),
]

C1 = """Case 1
BBS is a national television broadcaster which owns and operates the popular website bbs.bt. It publishes a variety of news and entertainment content.
Your friend Karma has been working full time as a digital content producer at BBS for the last twelve months. He reports to the Head of Content, Phuntsho, and his job includes creating multi-media news stories.
In May 2015 the famous rock star Ugyen Pandey releases his much-anticipated new album "Yueki Bum". To promote the new album Pandey Pvt Ltd (Ugyen Pandey's recording company) makes a series of music videos in which Ugyen Pandey performs songs from the album. Pandey Pvt Ltd uploads these videos onto Ugyen Pandey's YouTube Channel. Note that Pandey Pvt Ltd produced "Yueki Bum" and owns the rights to the sound recording.
Phuntsho learnt that Ugyen Pandey will soon be traveling around Bhutan to perform, and arranges for Karma to interview Ugyen Pandey in his luxury hotel suite at the Tashi Taj. The interview goes well with Ugyen Pandey providing many insights about his new album and his plans for a national tour.
Karma goes home and stays up all night writing his article, which he is sure will impress his boss.
The article contains Karma's interview with Ugyen Pandey which he reproduces word for word. Karma decides to make his article more appealing by adding some footage from the music videos on Ugyen Pandey's YouTube Channel. He downloads four of the most popular videos and then edits them into 45-second clips which he then joins together. Karma intends that the "mash-up" will be accessible via a button displayed on the website in a box in the centre of the article.
Unfortunately all of Karma's content is rejected by Phuntsho on the grounds that the publication will expose bbs.bt to the risk of serious legal action.
Karma comes to you seeking advice as to whether Phuntsho is correct in his assessment. Will publication of Karma's content expose bbs.bt to the risk of legal action?"""

C2 = """Case 2
Nima is a PGDNL trainee at the Royal Institute of Management. The Institute provides a bulletin board area on the Institute intranet for students to share information and interact with teachers. The bulletin board is only accessible to students who have a password. The Institute does not moderate the bulletin board, and Nima is horrified to find several false postings from her ex-classmate, Dawa, accusing her of bribing her Constitutional Law lecturer into giving her high marks. Nima is very concerned that these accusations may ruin her prospects of getting a job in Bhutan. Dorji, another student, reposts Dawa's posts on Facebook where they are seen by over 300 of Dorji's friends. Advise Nima by answering the following questions."""

Q += case(GROUP_TAG, 1, T, C1, issues=ISS1, items=[
    ("1. Is information in an interview protected by copyright law?", 2,
     [("Information, facts and ideas as such are not protected - only their original expression in a fixed form (idea-expression rule); anyone may report what was said in substance (1)", 1),
      ("The words of the interview may be protected as a literary work once recorded/ written - Pandey's own spoken words and Karma's write-up/ transcript (owned by BBS as his employer) (1)", 1)],
     """Copyright protects the original expression of ideas, not the ideas, facts or information themselves. So the information Ugyen Pandey gave - facts about his album and his tour plans - is not protected, and anyone may report it in his or her own words.
However, the particular words of an interview can be protected as a literary work once they are recorded or written down: Ugyen Pandey's own spoken sentences may give him copyright in his expression, and Karma's notes, transcript and article are his original literary work (owned by BBS as his employer). Reproducing the interview word for word therefore touches copyright, although, as discussed below, an interview given to a journalist for publication carries an implied licence to publish it."""),
    ("2. Identify the possible copyrights and their owners.", 5,
     [("Musical works and lyrics of the songs - composer/ lyricist (Ugyen Pandey or the songwriters) or their publisher (1)", 1),
      ("Sound recordings of 'Yueki Bum' - Pandey Pvt Ltd, the producer (stated) (1)", 1),
      ("Music videos (audiovisual/ cinematographic works) - Pandey Pvt Ltd as maker/ producer (1)", 1),
      ("Performers' (related) rights of Ugyen Pandey in his performances; Pandey's rights in his spoken words in the interview (1)", 1),
      ("Karma's article, transcript and edited mash-up - works made in the course of employment, so economic rights belong to BBS (subject to his contract); the mash-up is a derivative of others' works (1)", 1)],
     """1. Musical works and lyrics of the songs - owned by the composer and lyricist (Ugyen Pandey if he wrote them, or other songwriters) or by a music publisher to whom they assigned the rights.
2. Sound recordings of 'Yueki Bum' - owned by Pandey Pvt Ltd, which produced the album and owns the rights to the sound recording.
3. The music videos - audiovisual (cinematographic) works whose maker and owner is Pandey Pvt Ltd, which made and uploaded them; they include the music and recordings above.
4. Performers' rights - Ugyen Pandey has related (neighbouring) rights in his recorded performances in the videos, and possibly copyright in his own words in the interview.
5. Karma's article, interview transcript and edited mash-up - Karma created them in the course of his full-time employment, so the economic rights normally belong to his employer BBS (subject to his employment contract), while Karma keeps moral rights. The mash-up, however, is built from other people's works, so it cannot be used without their permission."""),
    ("3. What are the three key steps involved in testing copyright infringement? See whether Karma's work passes all three tests.", 12,
     [("Step 1 - does copyright subsist: original work/ protected subject matter, fixed, protected in Bhutan (Copyright Act 2001, Berne Convention); identify owner. Applied: songs, recordings, videos protected; interview words arguably protected (3)", 3),
      ("Step 2 - has an exclusive right been exercised in the whole or a substantial part: reproduction, adaptation, communication/ making available to the public; substantiality is quality not just quantity. Applied: downloading = reproduction, editing four 45-second clips = adaptation of the most popular/ recognisable parts, button on bbs.bt = communication to the public (4)", 4),
      ("Step 3 - done without the owner's licence and no exception applies. Applied: no licence from Pandey Pvt Ltd/ composers; YouTube upload is not a licence to download and re-publish (platform terms forbid it); entertainment mash-up is not needed for news (3)", 3),
      ("Conclusion: mash-up fails all three tests -> infringement risk for BBS; interview: word-for-word reproduction but implied licence/ consent to publish -> low risk (2)", 2)],
     """A copyright infringement claim is tested in three steps:
Step 1 - Does copyright subsist, and who owns it? The material must be a work or other protected subject matter (literary, musical, artistic or audiovisual work, sound recording, performance) that is original and fixed in some form, and protected in Bhutan (under the Copyright Act of the Kingdom of Bhutan 2001; works of other Berne Convention countries are also protected). Applied: the songs, the sound recordings and the music videos clearly are protected and owned by Pandey Pvt Ltd and the songwriters; Ugyen Pandey's words in the interview are arguably protected once recorded.
Step 2 - Has the defendant done an act within the owner's exclusive rights, in relation to the whole or a substantial part of the work? The exclusive rights include reproduction, adaptation and communication or making available to the public. 'Substantial' is judged by quality, not just quantity - a short but important, recognisable part can be substantial. Applied: Karma downloaded four videos (reproduction), cut them into 45-second clips of the most popular material and joined them into a mash-up (reproduction and adaptation of substantial parts), and intended to make it available on bbs.bt through a button (communication to the public). The interview was reproduced word for word - the whole of it.
Step 3 - Was it done without the owner's licence and without the protection of an exception? Applied: neither Pandey Pvt Ltd nor the songwriters gave a licence. Putting videos on YouTube is not permission to download, edit and re-publish them on another website; YouTube's terms of service in fact forbid downloading except where YouTube allows it. A promotional mash-up for entertainment is not a quotation or a use needed for reporting news, so the exceptions are unlikely to cover it. For the interview, Ugyen Pandey agreed to be interviewed by a journalist knowing that it would be published, so there is an implied licence (consent) to publish it.
Conclusion: the mash-up passes all three tests of infringement - so publishing it would expose bbs.bt to a real risk of legal action (injunction, damages, removal, possibly offences under the Act) by Pandey Pvt Ltd, the songwriters and the performer. The interview passes steps 1 and 2 but most probably fails step 3 because of the implied licence, so it carries a low risk."""),
    ("4. Identify and explain the defences that may be available to bbs.bt.", 6,
     [("Licence/ consent: express or implied - strong for the interview (agreed to be interviewed for publication); none for the videos (1.5)", 1.5),
      ("Fair use/ fair dealing for reporting news, criticism or review with acknowledgement - weak for an entertainment mash-up of four videos (1.5)", 1.5),
      ("Quotation exception under the Copyright Act 2001 - short part, compatible with fair practice, source and author named - may cover short extracts, not 45-second clips of four videos (1.5)", 1.5),
      ("Insubstantial part/ incidental use; linking or embedding the official video instead of copying; innocent infringement only reduces damages (1.5)", 1.5)],
     """1. Licence or consent - a defence if the owner agreed, expressly or by implication. Strong for the interview: Ugyen Pandey gave the interview to a BBS journalist for publication, so publishing it (accurately) is impliedly licensed. There is no licence for the music videos.
2. Fair use/ fair dealing for reporting current events, criticism or review - many laws allow use of a work for news reporting or review if it is fair and the source is acknowledged. A short extract shown to report on the new album could qualify, but a stand-alone mash-up of four popular videos is entertainment, takes substantial parts and competes with the original, so the defence is weak.
3. Quotation - the Copyright Act of the Kingdom of Bhutan 2001 allows quotation of a short part of a published work in another work, if it is compatible with fair practice, no more than the purpose justifies and the source and author are named. Short quotations from the songs or a brief clip within a review might be covered; four 45-second clips joined together are unlikely to be.
4. Use of an insubstantial part or incidental inclusion - not available here, because the clips are the most recognisable parts.
5. Linking or embedding - linking to or embedding the official YouTube videos (rather than copying them) generally avoids reproduction by BBS and is the safer course.
6. Innocent infringement - not a full defence; at most it may reduce damages."""),
    ("5. Summarise your advice to Karma.", 5,
     [("Phuntsho is right about the mash-up: high risk of infringement (reproduction, adaptation, communication of substantial parts without licence; no defence) (1.5)", 1.5),
      ("Options: obtain a licence from Pandey Pvt Ltd/ songwriters, or embed/ link the official YouTube videos, or use a short clip in a genuine news review with acknowledgement (1.5)", 1.5),
      ("Interview: low risk - implied consent to publish; confirm it was on the record, quote accurately, attribute; facts can be reported freely (1)", 1),
      ("Karma's work belongs to BBS; follow editorial/ legal clearance before publishing (1)", 1)],
     """1. Phuntsho is right about the music-video mash-up. Downloading, editing and re-publishing substantial parts of four music videos owned by Pandey Pvt Ltd (and containing the songwriters' works and Ugyen Pandey's performances) without permission is very likely to infringe copyright, and no defence would clearly protect it. Publishing it would expose bbs.bt to legal action.
2. To use the footage lawfully, Karma should get a licence from Pandey Pvt Ltd (and the music owners), or embed or link to the official videos on Ugyen Pandey's YouTube channel, or use only a short clip in a genuine news report or review of the album with full acknowledgement.
3. The interview is low risk: the facts may be reported freely, and Ugyen Pandey's consent to an interview for publication gives an implied licence to publish his words. Karma should confirm that everything was on the record, quote accurately and credit him.
4. As Karma made the article in the course of his job, it belongs to BBS; he should follow BBS's editorial and legal clearance before publication. With the mash-up removed or licensed, the article can go ahead."""),
])
Q += case(GROUP_TAG, 2, T, C2, issues=ISS2, items=[
    ("1. Does Nima have any legal remedy? Against whom? And for what?", 2,
     [("Yes - for defamation (libel: false written statements imputing a crime, bribery) (0.5)", 0.5),
      ("Against Dawa (author/ original publisher) and Dorji (republisher on Facebook); possibly the Institute as host of the board once told and it fails to remove (1)", 1),
      ("Remedies: compensation/ damages, removal and injunction, apology/ correction; criminal complaint (0.5)", 0.5)],
     """Yes. The postings falsely accuse Nima of bribery - a crime - and so are defamatory of her (written, so libel). She has a remedy against Dawa, who wrote and published the posts, and against Dorji, who republished them on Facebook to over 300 people. The Royal Institute of Management, as the host of the bulletin board, might also be liable if it fails to remove the posts after being told of them (it does not moderate the board, so it may have an innocent-dissemination defence until then). She can seek removal of the posts, an injunction, an apology or correction and compensation for damage to her reputation, and/ or file a criminal complaint for defamation."""),
    ("2. If Nima files a case in the court, what test would the court apply to determine the claim generally?", 8,
     [("Defamatory meaning: would the words lower her in the estimation of right-thinking members of society, or expose her to hatred, contempt or ridicule? Accusation of bribery/ crime is defamatory (2)", 2),
      ("Reference: the words identify Nima (named) (1.5)", 1.5),
      ("Publication to at least one third person: students on the board; 300 Facebook friends (1.5)", 1.5),
      ("Falsity and fault/ intent: the statements are false; in Bhutan's Penal Code the offence turns on communicating false or distorted information intending to harm reputation; malice (1.5)", 1.5),
      ("No defence applies; harm/ damage - imputing a crime is actionable without proof of special damage, effect on her job prospects relevant to compensation (1.5)", 1.5)],
     """The court would ask whether all the elements of defamation are proved and whether any defence applies:
1. Defamatory statement - would the words tend to lower Nima in the estimation of right-thinking members of society generally, or expose her to hatred, contempt or ridicule, or make people shun her? An accusation that she bribed her lecturer for high marks imputes a criminal offence and dishonesty, which is plainly defamatory.
2. Reference to the claimant - the words must refer to Nima; here she is named, so ordinary readers would identify her.
3. Publication - the statement must be communicated to at least one person other than Nima. Posting on the bulletin board read by students, and Dorji's repost to over 300 Facebook friends, are publications.
4. Falsity and fault - the statements are false (as stated). Under the Penal Code of Bhutan 2004 defamation is committed by communicating false or distorted information about a person with intent to harm his or her reputation, so the court would also consider Dawa's knowledge and intention (malice).
5. Damage and absence of defence - in libel, and especially where a crime is imputed, damage to reputation is presumed and need not be proved; the effect on her job prospects goes to the amount of compensation. Finally, the court asks whether the defendant can rely on any defence (truth, honest opinion, privilege, consent, innocent dissemination). If the elements are proved and no defence applies, the claim succeeds."""),
    ("3. In the Bhutanese context, will it be a civil or a criminal case?", 5,
     [("Defamation is a criminal offence under the Penal Code of Bhutan 2004 (sections 317-320), punishable with fine and imprisonment (up to three years) - so it can be a criminal case, prosecuted on complaint (2)", 2),
      ("The victim can also claim compensation/ damages (civil remedy) - in the criminal case or a civil suit under the Civil and Criminal Procedure Code (1.5)", 1.5),
      ("Reasoned conclusion: mainly criminal in Bhutan, with civil compensation possible; mention of criticism/ calls to decriminalise and media law (1.5)", 1.5)],
     """In Bhutan defamation is a criminal offence. The Penal Code of Bhutan 2004 (sections 317-320) makes it an offence to harm another person's reputation by communicating false or distorted information about him or her, punishable by a fine and imprisonment of up to three years. So Nima can lodge a complaint and the case can proceed as a criminal case against Dawa and Dorji.
At the same time, the injury is to a private person's reputation, and Bhutanese courts can award compensation to the victim - within the criminal case or in a civil suit for damages under the Civil and Criminal Procedure Code. So Nima may pursue it as a criminal case, a civil claim for compensation, or both.
In practice, because the Penal Code defines defamation as an offence, the case would most likely be criminal, with compensation ordered for Nima. (Bhutan has been urged, e.g. at its UN Universal Periodic Review, to decriminalise defamation and deal with it as a civil wrong; the position should be checked against current law.)"""),
    ("4. Can Nima have a legal remedy against Dorji?", 5,
     [("Yes - every repetition/ republication of a defamatory statement is a fresh publication; the repeater is liable as if he made it ('tale-bearers are as bad as tale-makers') (2)", 2),
      ("Reposting on Facebook to 300+ people = publication to a wider audience, aggravating harm; no truth or privilege defence; he chose to repost, so innocent dissemination does not apply (2)", 2),
      ("Remedies: removal, apology, compensation, criminal complaint (1)", 1)],
     """Yes. In defamation law every repetition of a defamatory statement is a new publication, and a person who repeats it is liable just as the original author is ('tale-bearers are as bad as tale-makers'); it is no defence to say that one was only repeating what someone else had said.
Dorji deliberately reposted Dawa's false accusations on Facebook, where more than 300 people saw them - a wider audience than the password-protected bulletin board - so he increased the harm to Nima's reputation and her job prospects. He cannot rely on truth (the posts are false), on privilege (there was no duty to pass them on) or on innocent dissemination (he chose to publish them). Nima can therefore ask him to remove the posts and apologise, and if he does not, file a complaint and claim compensation against him as well as against Dawa."""),
    ("5. If Nima and Dawa were Parliamentarians, and if Nima was accused of a past bribery incident during a parliamentary proceeding, would it make any difference?", 5,
     [("Yes - parliamentary privilege: freedom of speech in Parliament; anything said by members in the course of parliamentary proceedings is absolutely privileged (2)", 2),
      ("So Dawa could not be sued or prosecuted for defamation for what Dawa said in the proceedings, even if false or malicious (1.5)", 1.5),
      ("Limits/ remedy: privilege covers only the proceedings - repeating it outside Parliament (press, social media) is not protected; Nima's remedy is through the Speaker/ Chairperson, rules of procedure and ethics/ disciplinary process, and reply in the House (1.5)", 1.5)],
     """Yes, it would make a big difference. Members of Parliament enjoy parliamentary privilege - freedom of speech and debate in Parliament - so that they can speak freely on public matters. In Bhutan, members of the National Assembly and National Council have freedom of speech and immunity for what they say in the proceedings of Parliament (following the tradition of Article 9 of the English Bill of Rights 1689).
Statements made in the course of parliamentary proceedings are therefore absolutely privileged: Nima could not sue or prosecute Dawa for defamation over an accusation made during the proceedings, even if it were false or malicious.
The privilege is limited to the proceedings. If Dawa repeated the accusation outside Parliament - to the press, on social media or at a public meeting - it would not be protected. Inside Parliament, Nima's remedies are political and procedural: raise a point of order or personal explanation, ask the Speaker or Chairperson to have unparliamentary or unfounded remarks withdrawn or expunged, and use the House's rules of procedure, ethics or privileges process to discipline a member who abuses the privilege."""),
    ("6. What are the general defences against such legal claims?", 5,
     [("Truth/ justification - the statement is substantially true (1)", 1),
      ("Fair comment/ honest opinion on a matter of public interest, based on true facts, without malice (1)", 1),
      ("Absolute privilege (parliamentary and judicial proceedings) and qualified privilege (duty-interest communications, fair and accurate reports), lost by malice (1.5)", 1.5),
      ("Consent of the claimant; innocent dissemination (host/ distributor without knowledge); also apology/ offer of amends and limitation of time as mitigation (1.5)", 1.5)],
     """1. Truth (justification) - if the defendant proves that the statement is true or substantially true, there is no defamation; here the posts are false, so this fails.
2. Fair comment/ honest opinion - an honestly held opinion on a matter of public interest, based on true facts and made without malice, is protected; an accusation of bribery is a statement of fact, not opinion.
3. Absolute privilege - statements in parliamentary proceedings, in judicial proceedings (by judges, lawyers, witnesses) and certain official communications cannot be the basis of a claim at all.
4. Qualified privilege - statements made in good faith by a person with a legal, social or moral duty to someone with a corresponding interest (e.g. a complaint to the RIM Director about suspected cheating, a reference), and fair and accurate reports of public proceedings; the defence is lost if the defendant acted with malice.
5. Consent - the claimant agreed to the publication.
6. Innocent dissemination - a distributor or host (such as the Institute running an unmoderated board) who did not know and had no reason to know of the defamatory content, and removes it promptly when told.
Also relevant: an apology, correction or offer of amends (which reduces damages), and the time limit for bringing a claim. The Penal Code of Bhutan also lists its own defences to the offence, which should be checked."""),
])

PATTERN = [  # BCSE 2022 Paper III Law (the latest Law Paper III on the site): 100 marks, 150 min + 15 min reading
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 50, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 4, "marks_each": 5, "answer_any": None},
    {"title": "Section B: Case study (answer either Case I or Case II)", "type": "passage", "count": 2, "marks_each": 30, "answer_any": 1},
]
