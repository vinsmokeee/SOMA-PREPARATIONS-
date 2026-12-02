"""ME Technical Paper III (Subject Specialisation Paper), Law, BCSE 2016 - real paper (exam held 2 October 2016; PDF sent
by the founder). Same layout and marks as the Law pattern set by the 2022 paper (50 MCQs x 1, 4 short answers x 5, Case I
or Case II x 30), so it is ADDED to the pattern. Case I is 5 + 10 + 5 + 5 + 5 and Case II 5 + 5 + 5 + 5 + 10 (each 30,
as printed); no re-layout. Case II question 5 sub-parts i.-iv. written as (i)-(iv).
Repeats (already in the bank; recorded as 2016 appearances, not loaded again, not padded): MCQ 3 (ICJ located at the
Peace Palace, The Hague - live 2022 MCQ); MCQ 6 (which is NOT a main organ of the UN - live 2020 MCQ 'NOT a principal
organ of UN'); MCQ 8 (ICJ judges' term, 9 years - live 2022 MCQ, 15 judges for 9 years); MCQ 14 (CRC: a child is a
person below 18 - live 2018 MCQ). So Part I has 46 MCQs.
Similar topic kept (not the same question): MCQ 1 (formal sources of international law, positive form - the live 2018 and
2021 MCQs ask which is NOT a source), MCQ 11 (purpose of WIPO - the only similar live item is the Claude-written 2018 new
MCQ N5, so the real RCSC item is kept), MCQ 17 (CEDAW adopted by the General Assembly - the live 2022 new MCQ asks the
year), MCQ 42 (Article 4 membership open to peace-loving States - the live 2020 MCQ asks whether only States may join),
Case II question 1 (define the high seas - the live 2020 MCQ asks which statement about the high seas is true), Case II
question 5(i) (piracy - the live 2021 MCQ asks about universal jurisdiction), short answer 4 (why the UDHR was adopted;
its 1-mark part 'who championed it' overlaps the live 2018 MCQ on the chair of the drafting Commission, but the question
as a whole differs).
Replaced by new MCQs (marked new):
- 12 ('fourth and current' Director General of WIPO, Francis Gurry: out of date - Daren Tang since October 2020) -> N1
  (Berne Convention).
- 15 (CRC Article 9: option b says 'against the will of the child'; Article 9(1) says against the will of the parents,
  with an exception for the child's best interests - no correct option) -> N2 (Article 9 exception).
- 16 (countries that have not ratified the CRC 'Somalia, South Sudan and the United States': wrong even in 2016 - South
  Sudan ratified in January 2015 and Somalia in October 2015; only the United States remains) -> N3.
- 21 (obligation on ratifying CEDAW: option a 'to recognise discrimination and inequality against women' is garbled and
  the other options are nonsense - no clearly correct option) -> N4 (CEDAW Article 18 reports to the Committee).
- 24 (UNEP 'requires to practise climate neutrality': ambiguous wording, no single defensible key) -> N5 (UNEP
  headquarters in Nairobi).
- 28 ('President Franklin Roosevelt ... on December 10, 1948': wrong - F. D. Roosevelt died in 1945; it was Eleanor
  Roosevelt who called the UDHR the international Magna Carta) -> N6 (the same quotation, correctly attributed).
- 49 (UNEP Executive Director 'has elected' Erik Solheim: out of date - he resigned in 2018) -> N7 (who nominates the
  UNEP Executive Director).
Fixes to the PDF: MCQ 4 and 7 '24th'/'10th'; MCQ 11 'one of the seventeen specialized agencies' -> 'a specialized agency'
(the count differs between sources and over time); MCQ 22 'The latest country to become a member ... on 29th July 2016'
-> 'Which country became the 164th member ... on 29 July 2016?' (no longer the latest: Comoros and Timor-Leste joined in
2024); MCQ 34 'Article 41' -> 'Article 4' (Article 4 of the CBD is 'Jurisdictional scope'; Article 41 is the depositary);
MCQ 38 option a reworded to the UNCLOS Article 111(1) list (internal waters, archipelagic waters, territorial sea or
contiguous zone); short answer 4 'adopted in 1945' -> 'adopted in 1948'.
Facts checked on the web (my own words): Bhutan is still negotiating WTO accession (Working Party met again 9 July 2026),
so it remains an observer (MCQ 29) - WTO news 'acc_09jul26_455' (https://www.wto.org/english/news_e/news26_e/acc_09jul26_455_e.htm),
The Bhutanese 'Bhutan resumes WTO accession process' (https://thebhutanese.bt/?p=42944); CEDAW non-parties are the United
States, Iran, Somalia, Sudan, Palau and Tonga (MCQ 20) - Congressional Research Service report R40750
(https://www.everycrsreport.com/reports/R40750.html), IWRAW Asia Pacific list (https://cedaw.iwraw-ap.org/cedaw/state-and-non-state-parties-to-cedaw/);
Contract Act of Bhutan 2013 covers form, competent parties, object, consideration and consent (ADB Law and Policy Reform
summary, https://lpr.adb.org/resource/contract-act-bhutan-2013); estoppel is recognised in the Civil and Criminal
Procedure Code of Bhutan, section 155 (quoted in a High Court judgment found by search; judiciary.gov.bt and wipo.int
could not be opened from this session).
For an expert to confirm (flagged in the Case I notes): the section numbers and exact wording of the Contract Act 2013
on oral contracts and essential elements, whether a contract to sell land must be in writing or registered (Land Act
2007, National Land Commission transfer rules), and the use of section 155 of the Civil and Criminal Procedure Code for
estoppel; the model answers state the general principles and do not cite section numbers that could not be confirmed.
No figures.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Law): BCSE 2016, batch 1"
GROUP_TAG = "law2016"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "law"
ADDS_TO_PAPER = True  # 2022 is the latest Law paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2016 Main Examination, Technical Paper III, Law", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Law"

MCQ = r"""[
{
"n": 1,
"stem": "The formal sources of the international law under the jurisdiction of the United Nations Organization (UNO) are specified under",
"opts": [
"Domestic customs, judicial decisions of the respective Supreme Courts.",
"Treaties, international customs, general principles of law recognized around the world.",
"Advisory views and opinions of the International Court of Justice.",
"Jurisprudential theories coined and formulated by eminent jurists."
]
},
{
"n": 2,
"stem": "The International Court of Justice (ICJ) was established as one of the main organs of the United Nations Organization mainly to",
"opts": [
"give advisory opinions on legal questions referred to it by non-member states.",
"settle, in accordance with international law, legal disputes submitted by States.",
"give advisory opinions on legal questions referred to it by countries which are proposing to join the UNO.",
"scrutinize the non-member countries applying to join the UNO."
]
},
{
"n": 3,
"stem": "The International Court of Justice established by the UNO is located at",
"opts": [
"New York, the United States of America",
"Geneva, Switzerland",
"The Peace Palace in The Hague, Netherlands",
"San Francisco, the United States of America"
]
},
{
"n": 4,
"stem": "One of the rationale for the establishment of the United Nations Organization on 24 th October 1945 is",
"opts": [
"due to consequence of the World War I.",
"to maintain international peace and security.",
"due to the establishment of NATO.",
"thwart the cold war."
]
},
{
"n": 5,
"stem": "The United Nations Organization gets its financial supports to meet the operational costs of the UNO from",
"opts": [
"voluntary contributions from its member states.",
"mandatory contributions from its member states.",
"voluntary contributions from all the countries of the world.",
"mandatory contributions from all the countries of the world."
]
},
{
"n": 6,
"stem": "Which one of following is not among the six main organs of the UNO?",
"opts": [
"The Security Council",
"The Trusteeship Council",
"The General Assembly",
"The European Human Rights Commission"
]
},
{
"n": 7,
"stem": "The Universal Declaration of Human Rights (UDHR) was proclaimed on 10 th December 1948 as a common standard of achievements for all peoples and all nations by",
"opts": [
"The General Assembly of the United Nations",
"The Security Council of the United Nations",
"The Trusteeship Council of the United Nations",
"The Economic and Social Council"
]
},
{
"n": 8,
"stem": "The International Court of Justice composed of 15 judges and the judges are elected by the General Assembly to the office for a term of",
"opts": [
"five years",
"six years",
"eight years",
"nine years"
]
},
{
"n": 9,
"stem": "One of the purposes of the establishing the United Nations Organization is",
"opts": [
"to continue waging war against those nations committed crimes against humanities during the World War I.",
"to enable the member states to adopt individual national approaches to settle the international disputes.",
"to maintain the international peace, security and prevent further wars in the world.",
"to review the principles of the League of Nations."
]
},
{
"n": 10,
"stem": "The World Trade Organization (WTO) which is the world trade body deals with",
"opts": [
"the trade among the SAARC countries so that trade flows as smoothly and freely.",
"the trade among the ASEAN countries so that trade flows as smoothly and freely.",
"the trade G20 countries so that trade flows as smoothly and freely.",
"the global rules of trade between nations so that trade flows as smoothly and freely."
]
},
{
"n": 11,
"stem": "The World Intellectual Property Organization (WIPO) is one of the seventeen specialized agencies of the United Nations and it seeks to",
"opts": [
"promote the protection of intellectual property in the United States.",
"promote the protection of intellectual property among the NATO countries.",
"promote the protection of intellectual property throughout the world.",
"promote the protection of intellectual property in the Europe."
]
},
{
"n": 12,
"stem": "Mr. Francis Gurry, the fourth and current Director-General of the World Intellectual Property Organization (WIPO) is",
"opts": [
"an American national",
"an English national",
"an Australian national",
"a Swedish national"
]
},
{
"n": 13,
"stem": "The UN Convention on the Rights of the Child sets out",
"opts": [
"the basic rights of the government against the children.",
"mutual rights of the children and the government.",
"the basic rights of the children and the obligations of governments to fulfil those rights.",
"the rights of the children and women."
]
},
{
"n": 14,
"stem": "In accordance with the Convention on the Rights of the Child, a child means every human being",
"opts": [
"below the age of eighteen years",
"below the age of seventeen years",
"below the age of sixteen years",
"below the age of fifteen years"
]
},
{
"n": 15,
"stem": "Article 9 of the Convention on the Rights of the Child stipulates that the States Parties shall ensure",
"opts": [
"that a child can be separated from the parents against the will of the child.",
"that a child shall not be separated from the parents against the will of the child.",
"that there is no intervention from the government on the rights of the child.",
"None of the above."
]
},
{
"n": 16,
"stem": "The Convention on the Rights of the Child is the most rapidly and widely ratified human rights treaty in history and the only countries that have not ratified the treaty are",
"opts": [
"Somalia, South Sudan, and the United States",
"Bhutan, Bangladesh and Nepal",
"Australia, France and Germany",
"Italy, Poland and the United Kingdom"
]
},
{
"n": 17,
"stem": "The Convention on the Elimination of all Forms of Discrimination Against Women (CEDAW) is an international treaty, known as the international bill of rights for all women was adopted in",
"opts": [
"1979 by the United Nations’ Security Council",
"1979 by the United Nations’ Trusteeship Council",
"1979 by the United Nations’ Economic & Social Council",
"1979 by the United Nations’ General Assembly"
]
},
{
"n": 18,
"stem": "By accepting the CEDAW, the member-states have committed themselves to undertake series of measures to end discrimination against women in all forms, including one of them given below:",
"opts": [
"To abolish all discriminatory laws and adopt appropriate ones prohibiting discrimination against women",
"To abolish all discriminatory laws and adopt appropriate ones prohibiting discrimination against men",
"To abolish all discriminatory laws and adopt appropriate ones prohibiting discrimination against all citizens",
"To abolish all discriminatory laws and adopt appropriate ones prohibiting discrimination against all senior citizens"
]
},
{
"n": 19,
"stem": "The countries which have formally ratified or acceded to the Convention on the Elimination of all Forms of Discrimination Against Women are",
"opts": [
"legally not bound to put its provisions into practice.",
"legally bound to put its provisions into practice.",
"partially bound to put its provisions into practice.",
"None of the above."
]
},
{
"n": 20,
"stem": "The countries that have not ratified the Convention on the Elimination of all Forms of Discrimination Against Women (CEDAW) are",
"opts": [
"Bhutan, Bangladesh, India and Maldives.",
"United States, Iran, Somalia, Sudan, Palau and Tonga.",
"Nepal, Pakistan, Japan and China.",
"Thailand, Cambodia, the Philippines and Malaysia."
]
},
{
"n": 21,
"stem": "Upon ratification of the CEDAW Convention by the respective member-states, states are under an obligation",
"opts": [
"to recognise discrimination and inequality against women.",
"not to recognise discrimination and inequality against humanity.",
"not to commit themselves to do certain things and not do certain things.",
"not to recognise the need for State actions."
]
},
{
"n": 22,
"stem": "The latest country to become a member of the World Trade Organization on 29th July 2016 is",
"opts": [
"Afghanistan",
"Bangladesh",
"Bhutan",
"Maldives"
]
},
{
"n": 23,
"stem": "The United Nations Environment Programme (UNEP) is the lead UN programme which is concerned with",
"opts": [
"the global environment",
"the global economy",
"the global industrial development",
"the global financial issues"
]
},
{
"n": 24,
"stem": "The United Nations Environment Programme (UNEP) not only promotes climate neutrality, but it also",
"opts": [
"requires to practise climate neutrality.",
"does not obligate practising climate neutrality.",
"promotes full industrial developments.",
"All of the above."
]
},
{
"n": 25,
"stem": "The fundamental human rights are a generally regarded set of legal protections that gives the individuals",
"opts": [
"the alienable rights.",
"the conditional rights.",
"the inalienable rights.",
"the contestable rights."
]
},
{
"n": 26,
"stem": "Which one of the following is not the basic human rights and freedom?",
"opts": [
"The civil and political rights",
"The right to life and liberty",
"The right to freedom of thought, speech and expression",
"The right to crimes"
]
},
{
"n": 27,
"stem": "The international human rights laws prohibit practices such as",
"opts": [
"torture, slavery, summary execution without trial, and arbitrary detention or exile.",
"criminal trial in the courts.",
"basic civil trial in the court.",
"fundamental rights of citizens."
]
},
{
"n": 28,
"stem": "The President, Franklin Roosevelt of the United States on December 10, 1948, while the General Assembly was adopting the Universal Declaration of Human Rights in the UNO declared that the Universal Declaration of Human Rights as",
"opts": [
"The UN Magna Carta for all mankind.",
"The international Magna Carta for all mankind.",
"The Magna Carta of the United States.",
"The Magna Carta of the western world."
]
},
{
"n": 29,
"stem": "Which one of the following countries sits as an observer government in the World Trade Organization (WTO)?",
"opts": [
"Australia",
"Bhutan",
"Canada",
"Denmark"
]
},
{
"n": 30,
"stem": "Which of the following does not result from the global climate change?",
"opts": [
"Loss of sea ice",
"Rise of heat waves and droughts",
"Rise of sea levels",
"Tsunami"
]
},
{
"n": 31,
"stem": "Since the human-induced warming is superimposed on the naturally varying climate, the temperature rise",
"opts": [
"will not be uniform across the globe.",
"will be uniform across the globe.",
"will improve across the globe.",
"will not lengthen the frost-free season."
]
},
{
"n": 32,
"stem": "The climate change and its negative effects on the mother earth is",
"opts": [
"responsibility of a few selective countries only.",
"collective responsibility of all the countries.",
"responsibility of the Security Council.",
"responsibility of the rich countries only."
]
},
{
"n": 33,
"stem": "As per Article 1 of the Convention on the Biological Diversity, one of the main objectives is",
"opts": [
"Conservation of biological diversity and sustainable use of its components.",
"Full exploitation of all the biological components.",
"Unequitable sharing of the benefits arising out of the utilization of genetic resources.",
"Random deployment of technologies into biodiversity areas."
]
},
{
"n": 34,
"stem": "According to the Article 41 of the Convention on the Biological Diversity, the conventions have the jurisdiction over",
"opts": [
"a contracting party.",
"all UN member states.",
"all the countries of the world, irrespective of their membership status in the UNO.",
"the five permanent members of the Security Council."
]
},
{
"n": 35,
"stem": "The Convention on International Trade in Endangered Species deals with wild Fauna and Flora and its objective is to ensure",
"opts": [
"that international trade in specimens of wild animals does not threaten their survival.",
"that international trade in specimens of plants does not threaten their survival.",
"that international trade in specimens of both wild animals and plants does not threaten their survival.",
"that international trade in specimens of sea animals does not threaten their survival."
]
},
{
"n": 36,
"stem": "The public international law has jurisdiction over the structure and conduct of",
"opts": [
"Individuals only",
"Sovereign states, including multinational entities and individuals",
"Non-member states of the UNO",
"Multinational entities only"
]
},
{
"n": 37,
"stem": "The legal framework composed of conventions, protocols, model laws, legal guides, uniform documents, case laws, practices and customs which regulate relationships between individuals in an international context is called:",
"opts": [
"The Public International Law",
"The Private International Law",
"The Law of the Sea",
"The Law of the Criminology"
]
},
{
"n": 38,
"stem": "As per the law of the sea, a state’s right of hot pursuit shall commence when the offending vessel is",
"opts": [
"within the national waters and the territorial sea of contiguous zone of the pursuing state.",
"within the international waters and sea.",
"within the waters and sea of a third state.",
"within the international waters and within the waters of a third state."
]
},
{
"n": 39,
"stem": "As per the international marine law, the hot pursuit of a foreign ship may be undertaken when the competent authorities of the coastal state has",
"opts": [
"a good and convincing reason to believe that the ship has violated the laws of that State.",
"some partial knowledge that the ship has violated the law of that State.",
"a full knowledge that the ship causes no danger to the State.",
"a pre-determination to capture the ship of the particular country."
]
},
{
"n": 40,
"stem": "The doctrine of hot pursuit shall be in compliance with if the pursuit is",
"opts": [
"uninterrupted, necessary and reasonable.",
"interrupted and unwarranted.",
"motivated with malafide intention of pursuing state.",
"intended to wage an unprovoked war against another state."
]
},
{
"n": 41,
"stem": "Article 2 (1) of the Charter of the United Nations Organization states that",
"opts": [
"some member-states are less sovereign and has lesser powers.",
"all the member-states are sovereign and equal.",
"some member-states are more sovereign and also have higher powers.",
"five permanent members are more sovereign and have higher powers."
]
},
{
"n": 42,
"stem": "According to Article 4 of the UN Charter, the membership to the United Nations Organization is open",
"opts": [
"to all the peace-loving states which accept the obligations enshrined in the Charter.",
"only to specific states which accept the obligations enshrined in the Charter.",
"to rich states which have abundant natural resources.",
"to states involved in the World War II."
]
},
{
"n": 43,
"stem": "The General Assembly of the United Nations Organization is composed of",
"opts": [
"Five permanent members of the Security Council",
"Fifteen non-permanent members of the Security Council",
"All the members of the United Nations Organization",
"All the countries of the world, irrespective of their membership"
]
},
{
"n": 44,
"stem": "The Chief Executive of the United Nations Organization is",
"opts": [
"The Director-General of the WHO",
"The Secretary-General of the UNO",
"The Director-General of WTO",
"The Director-General of WIPO"
]
},
{
"n": 45,
"stem": "Which of the following is not the main goal of the Convention on Biodiversity?",
"opts": [
"Conservation of biological diversity",
"Sustainable use of its components",
"Fair and equitable sharing of benefits arising from genetic resources",
"Excessive use of genetic resources by the member states for industrial development"
]
},
{
"n": 46,
"stem": "According to the Private International Law in divorce cases, wherein a court is attempting to distribute marital property, if the divorcing couple is local and the property is local, then the court applies",
"opts": [
"its domestic law lex fori.",
"the Public International Law.",
"the Human Rights Law.",
"None of the above."
]
},
{
"n": 47,
"stem": "The International Court of Justice at Peace Palace in The Hague has",
"opts": [
"jurisdiction to try individuals accused of war crimes or crimes against humanity.",
"no jurisdiction to try individuals accused of war crimes or crimes against humanity.",
"prosecutor able to initiate criminal proceedings against the accused of war crimes.",
"All of the above."
]
},
{
"n": 48,
"stem": "The judgments delivered by the International Court of Justice in disputes between the States are",
"opts": [
"Binding upon the parties concerned",
"Non-binding upon the parties concerned",
"Conditional on the parties concerned",
"Partially binding upon the parties concerned"
]
},
{
"n": 49,
"stem": "Based on the nomination of the Secretary-General, the UN General Assembly has elected_________________________for the post of Executive Director of the United Nations Environment Programme (UNEP) for a four-year term.",
"opts": [
"Mr. Erik Solheim of Norway",
"Mr. David Cameron of the United Kingdom",
"Ms. Angela Merkel of Germany",
"Mr. Francois Hollande of France"
]
},
{
"n": 50,
"stem": "The term “trade mark” denotes",
"opts": [
"a symbol, word, or words legally registered or established by use as representing a company or product.",
"the exclusive and assignable legal right, given to the originator for a fixed number of years, to print, publish, perform, film, or record literary, artistic, or musical material.",
"the exclusive right conferred by a patent.",
"the automatic birth-right given to a citizen."
]
}
]"""

KEY = {
    1: ("b", "Article 38(1) of the ICJ Statute: treaties, international custom and general principles of law recognised by civilized nations (with judicial decisions and teachings as subsidiary means)."),
    2: ("b", "Article 38(1) of the ICJ Statute: the Court's function is to decide, in accordance with international law, disputes submitted to it by States; it also gives advisory opinions to UN organs and agencies (not to States)."),
    4: ("b", "Article 1(1) of the UN Charter: the first purpose of the UN is to maintain international peace and security."),
    5: ("b", "Article 17 of the Charter: the expenses of the Organization are borne by the Members as apportioned (assessed) by the General Assembly - binding contributions; voluntary contributions fund many funds and programmes on top of this."),
    7: ("a", "The UN General Assembly proclaimed the UDHR in Paris on 10 December 1948 (resolution 217 A)."),
    9: ("c", "Article 1(1) of the Charter: to maintain international peace and security, and to that end take collective measures to prevent and remove threats to the peace."),
    10: ("d", "The WTO deals with the global rules of trade between nations so that trade flows as smoothly, predictably and freely as possible."),
    11: ("c", "Article 3 of the WIPO Convention: to promote the protection of intellectual property throughout the world."),
    13: ("c", "The CRC sets out the civil, political, economic, social and cultural rights of children and the obligations of States to respect and fulfil them."),
    17: ("d", "CEDAW was adopted by the UN General Assembly on 18 December 1979 (resolution 34/180)."),
    18: ("a", "Article 2 of CEDAW: States undertake to embody equality in their laws, abolish discriminatory laws and adopt laws prohibiting discrimination against women."),
    19: ("b", "States that ratify or accede to CEDAW are legally bound to put its provisions into practice and to report regularly to the CEDAW Committee."),
    20: ("b", "The UN member States that are not parties to CEDAW are the United States, Iran, Somalia, Sudan, Palau and Tonga; Bhutan, Bangladesh, India and Maldives are all parties."),
    22: ("a", "Afghanistan became the 164th WTO member on 29 July 2016."),
    23: ("a", "UNEP, set up in 1972 after the Stockholm Conference, is the leading global environmental authority of the UN."),
    25: ("c", "Human rights are inalienable: they belong to every person and cannot be taken away or given up, except in specific situations and by due process."),
    26: ("d", "Civil and political rights, the right to life and liberty and freedom of thought and expression are human rights; there is no 'right to crimes'."),
    27: ("a", "International human rights law prohibits torture, slavery, summary execution and arbitrary detention or exile (e.g. UDHR Articles 4, 5, 9; ICCPR)."),
    29: ("b", "Bhutan applied to join the WTO in 1999 and is still an observer negotiating accession; Australia, Canada and Denmark are full members."),
    30: ("d", "A tsunami is caused by undersea earthquakes, landslides or volcanic eruptions, not by climate change; sea-ice loss, heat waves and sea-level rise are climate change effects."),
    31: ("a", "Because warming is added to natural variability and regional factors, temperature rise is not uniform - e.g. land and the Arctic warm faster than the oceans."),
    32: ("b", "Climate change is a common concern of humankind and a collective responsibility of all States (UNFCCC: common but differentiated responsibilities)."),
    33: ("a", "Article 1 of the CBD: conservation of biological diversity, sustainable use of its components, and fair and equitable sharing of benefits from genetic resources."),
    34: ("a", "Article 4 of the CBD (Jurisdictional scope): the Convention applies in relation to each Contracting Party - in areas within its national jurisdiction and to activities under its control."),
    35: ("c", "CITES aims to ensure that international trade in specimens of wild animals and plants does not threaten their survival."),
    36: ("b", "Public international law governs the conduct of sovereign States and international organisations, and to some extent individuals (human rights, international crimes)."),
    37: ("b", "Private international law (conflict of laws) regulates private relationships across borders - jurisdiction, applicable law and recognition of foreign judgments."),
    38: ("a", "UNCLOS Article 111(1): hot pursuit must begin when the foreign ship (or one of its boats) is within the internal waters, archipelagic waters, territorial sea or contiguous zone of the pursuing State."),
    39: ("a", "UNCLOS Article 111(1): the competent authorities must have good reason to believe that the ship has violated the laws and regulations of that State."),
    40: ("a", "Hot pursuit may continue outside the territorial sea only if it has not been interrupted (Article 111(1)); any force used must be necessary and reasonable (I'm Alone, M/V Saiga No. 2)."),
    41: ("b", "Article 2(1) of the Charter: the Organization is based on the principle of the sovereign equality of all its Members."),
    42: ("a", "Article 4(1) of the Charter: membership is open to all peace-loving States which accept the obligations of the Charter and are able and willing to carry them out."),
    43: ("c", "Article 9 of the Charter: the General Assembly consists of all the Members of the United Nations."),
    44: ("b", "Article 97 of the Charter: the Secretary-General is the chief administrative officer of the Organization."),
    45: ("d", "The CBD's three goals are conservation, sustainable use and fair and equitable benefit-sharing; excessive use of genetic resources is the opposite."),
    46: ("a", "With no foreign element, the court simply applies its own law, the law of the forum (lex fori)."),
    47: ("b", "The ICJ decides disputes between States only; individuals accused of war crimes are tried by the International Criminal Court or other criminal tribunals."),
    48: ("a", "Articles 59 and 60 of the ICJ Statute and Article 94 of the Charter: a judgment is final and binding on the parties to the case."),
    50: ("a", "A trade mark is a sign (symbol, word, logo) registered or established by use that distinguishes the goods or services of one business from others; option b describes copyright."),
}

FIX = {
    4: {"stem": "One of the rationales for the establishment of the United Nations Organization on 24th October 1945 is"},
    7: {"stem": "The Universal Declaration of Human Rights (UDHR) was proclaimed on 10th December 1948 as a common standard of achievement for all peoples and all nations by"},
    11: {"stem": "The World Intellectual Property Organization (WIPO) is a specialized agency of the United Nations, and it seeks to"},
    22: {"stem": "Which country became the 164th member of the World Trade Organization on 29th July 2016?"},
    34: {"stem": "According to Article 4 of the Convention on Biological Diversity, the provisions of the Convention apply in relation to"},
    38: {"opts": ["within the internal waters, the archipelagic waters, the territorial sea or the contiguous zone of the pursuing state.", "within the international waters and sea.", "within the waters and sea of a third state.", "within the international waters and within the waters of a third state."]},
}

T = TOPIC
ISS1 = ["Bhutan-specific law written by Claude from general contract-law principles and web summaries: an expert should confirm the Contract Act of Bhutan 2013 provisions (essential elements, oral contracts, remedies), whether an agreement to sell land must be in writing or registered with the National Land Commission (Land Act 2007), and the use of estoppel under section 155 of the Civil and Criminal Procedure Code. No section numbers are cited where they could not be confirmed."]
ISS2 = ["Answers follow the UN Convention on the Law of the Sea 1982 (Articles 86, 87, 92, 95, 110, 111) and the Geneva Convention on the High Seas 1958; written by Claude - please check."]
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "The Berne Convention (1886), administered by WIPO, deals with the protection of:", ["Literary and artistic works (copyright)", "Patents and industrial designs", "New varieties of plants", "Trade in endangered species"], "a",
            "The Berne Convention for the Protection of Literary and Artistic Works covers copyright, with protection arising automatically without registration; patents and designs fall under the Paris Convention (1883)."),
    new_mcq(2, T, "Under Article 9 of the Convention on the Rights of the Child, a child may be separated from his or her parents against their will only when:", ["Competent authorities, subject to judicial review, decide that separation is necessary for the best interests of the child", "The child reaches the age of twelve years", "The government decides so for any administrative reason", "The parents move to another country for work"], "a",
            "Article 9(1) CRC: no separation against the parents' will except when competent authorities subject to judicial review determine, under applicable law and procedures, that it is necessary for the best interests of the child (e.g. abuse or neglect)."),
    new_mcq(3, T, "Which UN member State has signed but not ratified the Convention on the Rights of the Child?", ["The United States of America", "Somalia", "India", "Bhutan"], "a",
            "The CRC (1989) is the most widely ratified human rights treaty; Somalia and South Sudan ratified in 2015, leaving the United States as the only UN member that has not ratified it. Bhutan ratified in 1990."),
    new_mcq(4, T, "Under Article 18 of CEDAW, States Parties undertake to submit regular reports on the measures they have adopted to give effect to the Convention for consideration by the:", ["Committee on the Elimination of Discrimination against Women", "International Court of Justice", "UN Security Council", "International Criminal Court"], "a",
            "Article 18: reports are submitted, through the UN Secretary-General, to the CEDAW Committee within one year of entry into force and then at least every four years; the Committee issues concluding observations."),
    new_mcq(5, T, "The headquarters of the United Nations Environment Programme (UNEP) is in:", ["Nairobi, Kenya", "Geneva, Switzerland", "New York, USA", "Vienna, Austria"], "a",
            "UNEP, created in 1972 after the Stockholm Conference, is based in Nairobi - the first UN programme headquartered in a developing country."),
    new_mcq(6, T, "When the General Assembly adopted the Universal Declaration of Human Rights on 10 December 1948, the chair of the drafting Commission on Human Rights said that it might well become the 'international Magna Carta for all men everywhere'. Who was she?", ["Eleanor Roosevelt", "Indira Gandhi", "Margaret Thatcher", "Golda Meir"], "a",
            "Eleanor Roosevelt, widow of President Franklin D. Roosevelt (who died in 1945), chaired the Commission on Human Rights and championed the UDHR."),
    new_mcq(7, T, "The Executive Director of the United Nations Environment Programme (UNEP) is elected by the UN General Assembly for a four-year term on the nomination of the:", ["UN Secretary-General", "UN Security Council", "President of the International Court of Justice", "Director-General of the WTO"], "a",
            "Under General Assembly resolution 2997 (XXVII) of 1972, the UNEP Executive Director is elected by the General Assembly on the nomination of the Secretary-General, for a four-year term."),
    saq(1, T, """Answer the following on legal systems.
a) Give three differences between the common law system and the civil law system. (3 marks)
b) Name one country that practises the civil law system. (1 mark)
c) Name one country that practises the common law system. (1 mark)""",
        [("a) Any three, 1 each: source of law - judicial precedent/ case law (stare decisis) vs codified statutes/ codes; role of judges - make law through precedent vs apply and interpret the code; procedure - adversarial (lawyers lead, judge as umpire, juries) vs inquisitorial (judge investigates); origin - English law vs Roman law (Corpus Juris, Napoleonic Code); legal reasoning inductive from cases vs deductive from code; scholarly writing more influential in civil law (3)", 3),
         ("b) A civil law country, e.g. France, Germany, Italy, Spain, Japan, China, Switzerland (1)", 1),
         ("c) A common law country, e.g. United Kingdom (England and Wales), United States, India, Australia, Canada, Bangladesh (1)", 1)],
        """a) Differences:
1. Main source of law - in the common law system, judicial decisions (case law) are a primary source and lower courts are bound by the decisions of higher courts (stare decisis); in the civil law system the main source is comprehensive written codes and statutes enacted by the legislature, and judicial decisions are not formally binding.
2. Role of the judge - common law judges develop and make law through precedent; civil law judges apply and interpret the code and are not seen as law-makers.
3. Procedure - common law trials are adversarial: the parties' lawyers present evidence and examine witnesses while the judge acts as a neutral umpire (sometimes with a jury); civil law trials are inquisitorial: the judge actively investigates, questions witnesses and directs the case, mostly on written records.
4. Origin and reasoning - common law grew from English customary law and court decisions and reasons from case to case; civil law grew from Roman law (Justinian's Corpus Juris Civilis) and the Napoleonic and German codes and reasons from general principles in the code; legal scholars' writings are more influential in civil law.
b) Civil law country: France (also Germany, Italy, Spain, Japan, Switzerland).
c) Common law country: the United Kingdom (England and Wales) (also the United States, India, Australia, Canada)."""),
    saq(2, T, "State two main reasons why the International Court of Justice is so important for the UN member States. (2.5 x 2)",
        [("Reason 1, any one explained: peaceful settlement of legal disputes between States by binding judgments in accordance with international law (Charter Articles 33, 92-94; Statute Article 38), avoiding force and maintaining peace (2.5)", 2.5),
         ("Reason 2, any one explained: advisory opinions to the General Assembly, Security Council and authorised agencies; development and clarification of international law (e.g. Reparation for Injuries, Nicaragua, Corfu Channel); equality of large and small States before the law; all members are parties to its Statute (2.5)", 2.5)],
        """1. Peaceful settlement of disputes: the ICJ is the principal judicial organ of the UN (Charter Article 92) and all UN members are automatically parties to its Statute (Article 93). States can submit legal disputes - over borders, maritime areas, treaties, the use of force or the treatment of nationals - to an impartial court of 15 judges, which decides them according to international law (Statute Article 38). Its judgments are final and binding (Article 94 of the Charter, Articles 59-60 of the Statute), so States have a lawful alternative to force, which helps maintain international peace and security and allows small States such as Bhutan to stand equal to powerful ones before the law (e.g. Nicaragua v. United States, The Gambia v. Myanmar).
2. Advisory opinions and development of international law: the General Assembly, the Security Council and authorised UN organs and specialised agencies may ask the Court for advisory opinions on legal questions (Charter Article 96). Through its opinions and judgments (e.g. Reparation for Injuries 1949 - legal personality of the UN; Reservations to the Genocide Convention 1951; Corfu Channel 1949; Chagos 2019) the Court clarifies and develops international law, guides the work of the UN and its members, and promotes the rule of law in international relations."""),
    saq(3, T, "Write four main points on why the United Nations Environment Programme (UNEP) is important to the entire world. (1.25 x 4)",
        [("Any four, 1.25 each: leading global environmental authority that sets the global environmental agenda; monitors and assesses the state of the environment and provides science (Global Environment Outlook, emissions gap reports, IPCC co-founder with WMO); develops international environmental law and hosts treaty secretariats (CBD, CITES, Basel, Stockholm, Minamata, Montreal/ Vienna ozone); helps countries, especially developing ones, build capacity and policies; promotes sustainable development, green economy, climate action and pollution control; coordinates UN environmental activities and convenes the UN Environment Assembly (5)", 5)],
        """1. Global environmental leadership: UNEP, set up in 1972 after the Stockholm Conference and based in Nairobi, is the leading global environmental authority of the UN. It sets the global environmental agenda and, through the UN Environment Assembly of all member States, brings governments together to act on shared problems that no country can solve alone.
2. Science and early warning: it monitors and assesses the state of the world's environment and gives policy-makers reliable data (Global Environment Outlook, Emissions Gap Report; with the WMO it set up the Intergovernmental Panel on Climate Change in 1988).
3. International environmental law: it has led the negotiation of major treaties and hosts their secretariats - e.g. the Vienna Convention and Montreal Protocol on the ozone layer, CITES, the Convention on Biological Diversity, the Basel, Rotterdam, Stockholm and Minamata conventions.
4. Support to countries and sustainable development: it helps governments, especially developing and least developed countries such as Bhutan, build capacity, write environmental laws and policies, access finance (e.g. as a Global Environment Facility agency) and move to a green, low-carbon economy - on climate change, biodiversity loss, pollution and waste - in line with the Sustainable Development Goals."""),
    saq(4, T, """Answer the following on the Universal Declaration of Human Rights.
a) Briefly explain why the Universal Declaration of Human Rights was adopted in 1948 by the UN member States. (4 marks)
b) Who was the person who championed the Universal Declaration of Human Rights? (1 mark)""",
        [("a) Reasons, any four, 1 each: reaction to the atrocities of the Second World War and the Holocaust; Charter (Preamble, Articles 1(3), 55, 56) promised human rights but did not define them; a common standard of achievement for all peoples and nations; recognition of inherent dignity and equal, inalienable rights as foundation of freedom, justice and peace; prevent tyranny and future wars; basis for later binding treaties (ICCPR, ICESCR) (4)", 4),
         ("b) Eleanor Roosevelt, chair of the UN Commission on Human Rights (with René Cassin, John Humphrey, P. C. Chang, Charles Malik) (1)", 1)],
        """a) The UDHR was adopted by the UN General Assembly in Paris on 10 December 1948 (resolution 217 A). Reasons:
1. The horrors of the Second World War - the Holocaust, genocide, mass killings and other atrocities - showed that States could not be left free to treat their people as they wished; the world wanted to say 'never again'.
2. The UN Charter (1945) made respect for human rights one of the UN's purposes (Preamble, Articles 1(3), 55 and 56) but did not list or define those rights; the Declaration filled that gap.
3. To set 'a common standard of achievement for all peoples and all nations' - recognising that the inherent dignity and the equal and inalienable rights of all members of the human family are the foundation of freedom, justice and peace in the world.
4. To prevent tyranny and oppression and so prevent future conflicts, linking human rights with international peace and security; and to provide the foundation for later binding treaties - the ICCPR and ICESCR (1966), which with the UDHR form the International Bill of Human Rights - and for national constitutions.
b) Eleanor Roosevelt, widow of US President Franklin D. Roosevelt and chair of the UN Commission on Human Rights, which drafted the Declaration (with René Cassin, John Humphrey, P. C. Chang and Charles Malik)."""),
]

C1 = """Case I
On 1st May 2016, Mr. Pema Wangdi and Mr. Karma Tshering verbally entered into a contract for the sale and purchase of a plot of land measuring 50 decimals on the outskirts of Olakha owned by Mr. Karma Tshering. Mr. Karma Tshering valued his entire 50-decimal plot of land at Nu. 5,000,000.00 (Nu. 100,000.00 per decimal) and informed Mr. Pema Wangdi about the price. Mr. Karma Tshering agreed to transfer the land ownership in the name of Mr. Pema Wangdi by 25th July 2016, and accordingly Mr. Pema Wangdi consented to make the entire payment to Mr. Karma Tshering on 25th July 2016 in the Secretariat of the National Land Commission in the presence of officials of the National Land Commission. Since Mr. Pema Wangdi and Mr. Karma Tshering were good family and childhood friends, and based on the trust and good faith reposed in each other, they did not execute a written contract to this effect.
Mr. Tshering Samdrup, a common friend of Mr. Pema Wangdi and Mr. Karma Tshering, witnessed the entire process which transpired between them. Mr. Pema Wangdi made a series of follow-up actions with the local authorities concerned to obtain the necessary documents and complete the necessary formalities before the final transaction. Mr. Pema Wangdi borrowed a sum of Nu. 5,000,000.00 from the Bank of Bhutan at an interest rate of 9.5% per annum, to be repaid within 10 years from the date of borrowing.
On 25th July 2016, Mr. Karma Tshering failed to report to the Secretariat of the National Land Commission as agreed on 1st May 2016. When he was contacted on the phone by the Chief Land Record Officer of the National Land Commission and by Mr. Pema Wangdi to report to the office to complete the formality of signing the final documents, Mr. Karma Tshering flatly denied having reached such a contractual agreement with Mr. Pema Wangdi. Mr. Pema Wangdi is totally confused and is contemplating taking legal action against Mr. Karma Tshering in a court of law. Mr. Tshering Samdrup, who witnessed the entire process of negotiation and the consensus reached between Mr. Pema Wangdi and Mr. Karma Tshering on 1st May 2016, confirms that Mr. Karma Tshering agreed to sell his land to Mr. Pema Wangdi for a total price of Nu. 5,000,000.00.
As Mr. Pema Wangdi's lawyer, how will you answer the following questions?"""

C2 = """Case II
An Italian cargo ship, with its designated flag registered with the Indian maritime counterpart, was navigating to the port of Bali, Indonesia on 15th May 2016 through the Indian Ocean with 50 people on board. The ship was on the high seas of the Indian Ocean, well within the limits of international waters. The Government of India did not receive any information from the Government of Italy indicating that its cargo ship was travelling through waters belonging to India. The Italians too did not provide any information to the Indian Government, since a number of ships carrying cargo pass through the Indian Ocean every day to the Far East and back to the West through the Arabian Sea.
Meanwhile, the Indian navy, which was carrying out its regular patrolling within the limits of its water boundary in the Indian Ocean, suspected the ship to be a warship and chased it for about 50 miles to the south. However, due to some technical problems, the Indian navy ship could not capture the said ship. On the day after the incident, the Italian Government, through its envoy in New Delhi, made a strong protest against the unwarranted action against its civilian cargo ship. Based on the navy report, the Government of India said in its defence that it did not receive any information on a cargo ship plying through its boundary, and that its action was well within the ambit of the doctrine of hot pursuit and protected by the international law of the sea.
The matter could not be resolved amicably through the diplomatic channels of the two countries because of an ongoing maritime case between Italy and India that gave rise to several questions and issues. The Italian Government is contemplating taking the matter to the International Court of Justice in The Hague.
In light of the above passage, answer the following questions, citing the relevant conventions and legal principles to support your answers."""

def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, issues=ISS1, items=[
    it("1. Can Mr. Pema Wangdi invoke the doctrine of estoppel in this case to prove that Mr. Karma Tshering had actually agreed on 1st May 2016 to sell his land to him for a consideration of Nu. 100,000.00 per decimal?", 5,
       [("Estoppel explained: a rule that stops a party from denying a representation/ promise on which the other party relied to his detriment; recognised in Bhutanese procedure (Civil and Criminal Procedure Code) and general principles of equity (1.5)", 1.5),
        ("Application: Karma's representation (price Nu. 100,000 per decimal, transfer by 25 July), Pema's reliance and detriment (Nu. 5 million loan at 9.5%, follow-up with authorities, NLC appointment) - so yes, estoppel can be pleaded to stop Karma denying it (2)", 2),
        ("Limit: estoppel is mainly a shield/ rule of evidence - it does not by itself prove or create the contract; Pema must still prove the agreement with evidence (witness, conduct, NLC contact) and the court decides (1.5)", 1.5)],
       """Estoppel is a rule of evidence and equity: when one person, by words or conduct, makes a clear representation or promise and another person reasonably relies on it and changes his position to his detriment, the first person is prevented (estopped) from later denying the truth of that representation. Bhutanese courts apply the principle (it is reflected in the Civil and Criminal Procedure Code - a party is prevented by his own act from claiming a right inconsistent with it).
Here Karma Tshering represented that he would sell his 50-decimal plot at Nu. 100,000 per decimal (Nu. 5,000,000) and transfer it by 25 July 2016. Relying on that, Pema Wangdi borrowed Nu. 5,000,000 from the Bank of Bhutan at 9.5% interest, did follow-up work with local authorities and arranged completion at the National Land Commission. So yes, Pema can plead estoppel to stop Karma from going back on his representation and denying the price and the agreement.
However, estoppel is not itself proof and does not create a contract where none existed; it is mainly a shield. Pema must still prove the representation and agreement by evidence - Tshering Samdrup's testimony, the NLC officials' contact, his loan and preparatory acts. The court will weigh that evidence; estoppel then prevents Karma from contradicting what he led Pema to believe."""),
    it("2. Explain how you will legally invoke and make use of the doctrine of estoppel to stop Mr. Karma Tshering from denying that he agreed with Mr. Pema Wangdi to sell his land.", 10,
       [("Elements to prove: (i) clear and unambiguous representation/ promise by Karma; (ii) intended or reasonably expected reliance; (iii) actual reliance by Pema; (iv) detriment/ change of position; (v) unconscionable/ unjust for Karma to resile (3)", 3),
        ("Evidence for each element: witness Tshering Samdrup; Karma's agreement to appear at NLC on 25 July; NLC Chief Land Record Officer's call; Pema's follow-up with authorities and documents; bank loan agreement Nu. 5 million at 9.5% for 10 years; dates showing loan taken after the promise (3)", 3),
        ("Procedure: file a civil suit (specific performance/ damages) in the Dzongkhag Court; plead estoppel in the plaint and as a reply to Karma's denial; produce documents and witness; argue promissory/ equitable estoppel and good faith (2)", 2),
        ("Relief sought: order to execute the transfer (specific performance) or, failing that, compensation for loss - interest on the loan, expenses, and costs; possibly an injunction stopping sale of the land to others (2)", 2)],
       """Step 1 - Plead the case: file a civil suit for breach of contract in the competent (Dzongkhag) court against Karma Tshering, asking for specific performance (transfer of the land on payment of Nu. 5,000,000) or damages, and an interim injunction stopping him from selling or mortgaging the plot to anyone else. In the plaint, and in reply to his denial, expressly plead estoppel: having made the promise and induced Pema to act on it, Karma is estopped from denying the agreement.
Step 2 - Prove the elements of estoppel:
(i) A clear and unambiguous representation - Karma's oral promise of 1 May 2016 to sell the 50 decimals at Nu. 100,000 per decimal and transfer them at the NLC on or before 25 July 2016.
(ii) Intended reliance - Karma knew Pema would arrange the money and paperwork; he agreed to the NLC appointment for completion.
(iii) Actual reliance - Pema took a Nu. 5,000,000 loan from the Bank of Bhutan at 9.5% a year for 10 years and did follow-up work with local authorities to obtain documents.
(iv) Detriment - he now pays interest on a large loan he would not have taken, spent time and money on formalities, and lost other opportunities.
(v) Unconscionability - it would be unjust to allow Karma to go back on his word after Pema acted on it.
Step 3 - Evidence: the testimony of Tshering Samdrup, the independent witness to the negotiation and agreement; the Chief Land Record Officer of the NLC, who called Karma to complete the transfer (showing an appointment existed); the bank loan documents and dates (loan taken after 1 May for exactly Nu. 5,000,000); records of applications and documents obtained from local authorities; any phone records or messages.
Step 4 - Argue the law: courts do not allow a person to approbate and reprobate (blow hot and cold); the agreement was made in good faith and Karma's conduct led Pema to change his position. Estoppel stops Karma from relying on the lack of a written document to deny the promise.
Step 5 - Remedies: specific performance (land is unique, so money alone is inadequate) on payment of the price; or compensation for loss - interest paid on the loan, expenses and costs of the case. (Note: if the law requires a sale of land to be in writing and registered, estoppel may still support compensation even where the transfer itself cannot be ordered.)"""),
    it("3. Does Mr. Pema Wangdi have a case against Mr. Karma Tshering? How would you strengthen your contention that the verbal contractual obligation was reached on the principle of 'good faith and trust'?", 5,
       [("Yes, he has an arguable case: oral contract with offer, acceptance, agreed price and date, consideration, capacity and free consent - an oral contract can be valid; breach by refusal to transfer (2)", 2),
        ("Strengthen with good faith: parties' long friendship and trust explains why nothing was written; good faith and fair dealing in performing contracts; Karma's conduct (agreeing to NLC appointment) shows intention; Pema's performance readiness (loan ready) (2)", 2),
        ("Evidence and remedy: witness, NLC record, loan; seek specific performance/ damages; note weakness - land transfer formalities may need writing/ registration, so burden of proof is on Pema (1)", 1)],
       """Yes, Pema Wangdi has an arguable case. A contract does not always need to be in writing: an oral agreement is a contract if it has an offer and acceptance, agreed terms (50 decimals, Nu. 100,000 per decimal, total Nu. 5,000,000, transfer and payment at the NLC by 25 July 2016), lawful consideration, competent parties, free consent and an intention to create legal relations. All appear present, and Karma's refusal to complete is a breach.
To strengthen the good-faith argument: (1) explain that the parties were childhood and family friends, so it was natural to rely on each other's word without a written document - the absence of writing reflects trust, not the absence of agreement; (2) the law expects parties to perform contracts in good faith and not to take advantage of the other's trust; (3) Karma's own conduct - agreeing to complete at the NLC in front of officials - shows he intended to be bound; (4) Pema acted in good faith and was ready and willing to perform, having arranged the full price through a bank loan; (5) the independent witness confirms the agreement.
Weakness to manage: the burden of proving an oral contract is on Pema, and the transfer of land must follow National Land Commission procedures (written sale deed and registration), so he should also claim compensation in the alternative."""),
    it("4. Can Mr. Pema Wangdi strengthen his argument by pleading that Mr. Tshering Samdrup witnessed what Mr. Karma Tshering verbally agreed? Briefly explain with reasons.", 5,
       [("Yes: oral contract is proved by oral evidence; an independent eyewitness to offer, acceptance, price and date is direct, admissible evidence (2)", 2),
        ("Weight: witness is a common friend of both - neutral, no interest; testimony on oath, can be cross-examined; corroborated by circumstantial evidence (loan, NLC appointment, follow-ups) (2)", 2),
        ("Limits: court assesses credibility; one witness may be challenged (memory, bias); writing/ registration rules for land may limit what oral evidence can achieve (1)", 1)],
       """Yes. Where a contract is made orally, it can only be proved by oral and circumstantial evidence, and the testimony of a person who saw and heard the agreement being made is direct and admissible evidence.
Reasons it helps: (1) Tshering Samdrup witnessed the whole negotiation and the consensus on 1 May 2016 - the land, the price (Nu. 100,000 per decimal, Nu. 5,000,000 in total) and the completion date; (2) he is a common friend of both parties, so he is a neutral, independent witness with no personal interest in the outcome, which gives his evidence credibility; (3) he will testify on oath and can be cross-examined, and his account is corroborated by other facts - the NLC appointment and the Chief Land Record Officer's call, Pema's bank loan of exactly Nu. 5,000,000 and his follow-up work with the authorities; (4) together these make Pema's version more probable than Karma's bare denial, which is the civil standard of proof.
Limits: the court will test his credibility (memory, friendship, consistency), and if the law requires a land sale agreement to be in writing and registered, the witness proves the promise for estoppel and compensation rather than guaranteeing a transfer order."""),
    it("5. What are the main five ingredients that make a contract legally valid and binding upon the parties?", 5,
       [("Any five, 1 each: offer and acceptance (agreement - meeting of minds); lawful consideration; capacity/ competent parties (age of majority, sound mind, not disqualified); free consent (no coercion, undue influence, fraud, misrepresentation, mistake); lawful object (not illegal, immoral or against public policy); intention to create legal relations; certainty of terms and possibility of performance; legal formalities where the law requires writing or registration (5)", 5)],
       """1. Offer and acceptance (agreement): a clear offer by one party and an unconditional acceptance by the other, so that there is a meeting of minds on the same terms.
2. Lawful consideration: something of value given in exchange - here the price of Nu. 5,000,000 for the land; it must be lawful.
3. Competent parties (capacity): the parties must be of the age of majority, of sound mind and not disqualified by law from contracting.
4. Free consent: consent must not be obtained by coercion, undue influence, fraud, misrepresentation or mistake.
5. Lawful object: the purpose of the agreement must not be illegal, immoral, fraudulent or against public policy.
Also: intention to create legal relations, certain and possible terms, and any legal formality required (e.g. writing and registration for certain transactions such as the transfer of land). These elements reflect the Contract Act of Bhutan 2013, which deals with form, competent parties, object, consideration and consent."""),
])
Q += case(GROUP_TAG, 2, T, C2, issues=ISS2, items=[
    it("1. Define the term 'high seas' as per international and maritime law.", 5,
       [("Definition: UNCLOS Article 86 - all parts of the sea not included in the EEZ, territorial sea or internal waters of a State, or archipelagic waters of an archipelagic State (Geneva Convention on the High Seas 1958 Article 1: all parts not in territorial sea or internal waters) (2.5)", 2.5),
        ("Legal status: open to all States, coastal or land-locked; no State may claim sovereignty (Article 89); reserved for peaceful purposes (Article 88); freedoms under Article 87; exclusive flag-State jurisdiction (Article 92); res communis (2.5)", 2.5)],
       """Under Article 86 of the UN Convention on the Law of the Sea 1982 (UNCLOS), the high seas are all parts of the sea that are not included in the exclusive economic zone, the territorial sea or the internal waters of a State, or in the archipelagic waters of an archipelagic State. (The earlier Geneva Convention on the High Seas 1958, Article 1, defined them as all parts of the sea not in the territorial sea or internal waters.)
Legal status: the high seas are open to all States, whether coastal or land-locked (Article 87); no State may validly claim sovereignty over any part of them (Article 89); they are reserved for peaceful purposes (Article 88); every State enjoys the freedoms of the high seas - navigation, overflight, laying submarine cables and pipelines, fishing, scientific research and building artificial islands - with due regard to others; and ships on the high seas are subject to the exclusive jurisdiction of their flag State, except in cases provided by treaty or UNCLOS (Article 92). In the case, the Italian ship was on the high seas, beyond India's maritime zones."""),
    it("2. What do you understand by the 'doctrine of hot pursuit'?", 5,
       [("Meaning: right of a coastal State to pursue a foreign ship that has violated its laws within its waters and arrest it on the high seas (UNCLOS Article 111; Geneva 1958 Article 23) - exception to flag-State exclusive jurisdiction (2)", 2),
        ("Basis/ purpose: lets the coastal State enforce its laws; customary law (I'm Alone 1935, M/V Saiga No. 2 1999) (1.5)", 1.5),
        ("Key conditions summarised: begins within internal waters/ territorial sea/ contiguous zone/ EEZ for relevant laws, good reason to believe, uninterrupted, by warships/ military or authorised government ships/ aircraft, signal to stop, ends on entering territorial sea of own or third State (1.5)", 1.5)],
       """The doctrine of hot pursuit is the right of a coastal State to chase a foreign ship that has violated its laws and regulations within its maritime zones, and to continue the chase onto the high seas and arrest the ship there. It is an exception to the rule that on the high seas a ship is subject only to the jurisdiction of its flag State (UNCLOS Article 92).
It is a long-standing rule of customary international law, codified in Article 23 of the Geneva Convention on the High Seas 1958 and Article 111 of UNCLOS 1982, and applied in cases such as the I'm Alone (Canada v. United States, 1935) and M/V Saiga (No. 2) (ITLOS, 1999).
Its purpose is to stop offenders escaping the coastal State's enforcement simply by fleeing to the high seas. The pursuit must begin while the foreign ship is within the pursuing State's internal waters, archipelagic waters, territorial sea or contiguous zone (or the EEZ/ continental shelf for laws applicable there), the authorities must have good reason to believe that it has broken their laws, the chase must be continuous and uninterrupted, and it ends when the ship enters the territorial sea of its own or a third State."""),
    it("3. What are the rules that must be followed by a State while chasing a foreign ship?", 5,
       [("Start and grounds: good reason to believe a violation of its laws; pursuit begins when the ship (or its boats) is in internal waters, archipelagic waters, territorial sea or contiguous zone (contiguous zone only for rights it protects; EEZ/ continental shelf for laws applicable there) (Article 111(1)-(2), (4)) (1.5)", 1.5),
        ("Signal: visual or auditory signal to stop given at a distance enabling it to be seen or heard; pursuit only after that (Article 111(4)) (1)", 1),
        ("Uninterrupted pursuit; ceases when ship enters territorial sea of its own or a third State (Article 111(1), (3)) (1)", 1),
        ("Only warships, military aircraft or clearly marked authorised government ships/ aircraft (Article 111(5)); force only if necessary and reasonable; compensation for unjustified stop or arrest (Article 111(8)) (1.5)", 1.5)],
       """Article 111 of UNCLOS sets the rules:
1. Grounds: the competent authorities of the coastal State must have good reason to believe that the foreign ship has violated its laws and regulations.
2. Where it starts: the pursuit must begin when the foreign ship or one of its boats is within the internal waters, archipelagic waters, territorial sea or contiguous zone of the pursuing State (in the contiguous zone only for violation of the rights the zone protects - customs, fiscal, immigration, sanitary), or in the EEZ or above the continental shelf for violations of laws applicable there. The pursuing ship need not itself be in that zone when the order to stop is given.
3. Signal to stop: pursuit may begin only after a visual or auditory signal to stop has been given at a distance that enables it to be seen or heard by the foreign ship (radio messages alone have been treated as insufficient).
4. Continuity: the pursuit must not be interrupted; it may continue on the high seas only while uninterrupted.
5. End: the right ceases as soon as the ship enters the territorial sea of its own State or of a third State.
6. Who may pursue: only warships or military aircraft, or other ships or aircraft clearly marked and identifiable as on government service and authorised to do so.
7. Use of force: only as a last resort and no more than necessary and reasonable (I'm Alone, M/V Saiga No. 2).
8. Liability: if a ship is stopped or arrested outside the territorial sea where hot pursuit was not justified, the pursuing State must compensate for any loss or damage (Article 111(8))."""),
    it("4. The Italian Government states 'that the right of vessels of all nations to navigate freely on the high seas is fundamental under the law of the sea'. Do you think the Government of Italy is well within the law in making this statement?", 5,
       [("Yes: freedom of navigation on the high seas - UNCLOS Articles 87 and 90 (every State has the right to sail ships flying its flag on the high seas), Article 89 no sovereignty; Geneva 1958 Article 2; customary law (1.5)", 1.5),
        ("Flag-State exclusive jurisdiction (Article 92); no prior notice needed for passage on high seas; interference only by right of visit (Article 110) or valid hot pursuit (Article 111) (1.5)", 1.5),
        ("Application: ship was on the high seas from the start, no violation in India's zones, suspicion of being a warship is no ground (warships have immunity, Article 95), no signal recorded - hot pursuit not valid; India's chase interfered with navigation; Italy may seek ICJ settlement if jurisdiction exists; India may raise that freedom is exercised with due regard (2)", 2)],
       """Yes, Italy's statement correctly states the law. Freedom of navigation is the first of the freedoms of the high seas under Article 87 of UNCLOS (and Article 2 of the Geneva Convention on the High Seas 1958) and is part of customary international law. Every State, coastal or land-locked, has the right to sail ships flying its flag on the high seas (Article 90); no State may subject any part of the high seas to its sovereignty (Article 89); and ships there are subject to the exclusive jurisdiction of their flag State (Article 92). A ship on the high seas does not need to inform or obtain the permission of any coastal State.
Other States may interfere with a foreign merchant ship on the high seas only in narrow cases: the right of visit under Article 110 (piracy, slave trade, unauthorised broadcasting, a ship without nationality, or a ship of the same nationality as the warship), valid hot pursuit under Article 111, or powers given by treaty.
Applying this: the Italian cargo ship was on the high seas throughout; there is no allegation that it violated India's laws while in India's internal waters, territorial sea, contiguous zone or EEZ, and no signal to stop is reported. Suspecting it to be a warship is not a ground for pursuit (foreign warships in fact enjoy complete immunity on the high seas, Article 95), and India's lack of prior information is irrelevant because no notice is required. So India's chase was not a lawful hot pursuit and interfered with Italy's freedom of navigation. India could only argue that the freedom must be exercised with due regard to the interests of other States. Italy may seek settlement through UNCLOS dispute procedures or the ICJ, provided both States have accepted its jurisdiction."""),
    it("""5. Explain in one to three sentences each of the following phrases, based on the paragraph given below:
'Except where acts of interference derive from powers conferred by treaty, a warship which encounters on the high seas a foreign ship, other than a ship entitled to complete immunity, is not justified in boarding it unless there is reasonable ground for suspecting that:'
(i) The ship is engaged in piracy (2 marks)
(ii) The ship is engaged in the slave trade (2 marks)
(iii) The ship is engaged in unauthorised broadcasting and the flag State of the warship has jurisdiction under Article 109 of the Convention on the Law of the Sea (3 marks)
(iv) The ship is without nationality (3 marks)""", 10,
       [("(i) Piracy (Article 101: illegal acts of violence, detention or depredation for private ends by a private ship against another ship on the high seas): every State may seize a pirate ship and try the pirates - universal jurisdiction (Articles 100, 105, 110(1)(a)) (2)", 2),
        ("(ii) Slave trade: every State must prevent and punish transport of slaves in its ships; any slave taking refuge on any ship is free (Article 99); warship may board on suspicion (Article 110(1)(b)) (2)", 2),
        ("(iii) Unauthorised broadcasting from the high seas (radio/ TV intended for the general public, contrary to international regulations, Article 109(2)); only States with jurisdiction under Article 109(3) - flag State, State of registration of the installation, State of nationality of the person, States receiving the broadcasts or suffering interference - may board, arrest and seize (3)", 3),
        ("(iv) Ship without nationality (stateless: not flying any flag, or sailing under two or more flags and using them by convenience - Article 92(2)): enjoys protection of no State, so any warship may board to verify and may exercise jurisdiction; also ship refusing to show flag or of the warship's own nationality (Article 110(1)(d)-(e)) (3)", 3)],
       """The paragraph is the right of visit, Article 110 of UNCLOS (Article 22 of the Geneva Convention on the High Seas 1958): as an exception to flag-State jurisdiction, a warship may board a foreign merchant ship on the high seas only on reasonable suspicion of the following; if the suspicion proves unfounded and the ship committed no act justifying it, the ship must be compensated for any loss.
(i) Piracy - piracy means illegal acts of violence, detention or depredation committed for private ends by the crew or passengers of a private ship against another ship, persons or property on the high seas (Article 101). Piracy is a crime against all nations (hostis humani generis), so every State may board, seize a pirate ship and try the pirates in its courts (universal jurisdiction, Articles 100 and 105).
(ii) Slave trade - every State must take effective measures to prevent and punish the transport of slaves in ships flying its flag, and any slave who takes refuge on board any ship is free (Article 99). A warship may therefore board a foreign ship it reasonably suspects of carrying slaves, to verify and stop the trade.
(iii) Unauthorised broadcasting - this means radio or television broadcasts from a ship or installation on the high seas intended for reception by the general public, contrary to international regulations (excluding distress calls) (Article 109(2)). Only a warship of a State that has jurisdiction under Article 109(3) - the flag State of the ship, the State of registry of the installation, the State of nationality of the person broadcasting, or a State where the broadcasts can be received or whose authorised radio communications suffer interference - may board, arrest the persons and seize the equipment.
(iv) Ship without nationality - every ship must sail under the flag of one State only; a ship with no flag, or one that sails under two or more flags using them as convenient, may be treated as a ship without nationality (Article 92(2)). Such a stateless ship enjoys the protection of no State, so any warship may board it to verify its status and may exercise jurisdiction over it; the right of visit also applies when a ship flying a foreign flag or refusing to show its flag is in reality of the same nationality as the warship (Article 110(1)(e))."""),
])

PATTERN = [  # BCSE 2022 Paper III Law (the latest Law Paper III on the site): 100 marks, 150 min + 15 min reading
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 50, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 4, "marks_each": 5, "answer_any": None},
    {"title": "Section B: Case study (answer either Case I or Case II)", "type": "passage", "count": 2, "marks_each": 30, "answer_any": 1},
]
