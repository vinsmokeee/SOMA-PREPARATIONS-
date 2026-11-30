"""ME Technical Paper III (Subject Specialisation Paper), Law, BCSE 2021 - real paper (PDF sent by the founder).
Same layout and marks as the Law pattern set by the 2022 paper (50 MCQs x 1, 4 short answers x 5, Case I or Case II x 30),
so it is ADDED to the pattern. Case I is 10 + 10 + 10 and Case II 7 + 10 + 13 (each 30, as printed); no re-layout.
Repeats (already in the bank from 2022; recorded as 2021 appearances, not loaded again, not padded): MCQ 6 (number of
ICJ judges - 2022 MCQ 50), MCQ 18 (monism: one legal order - 2022 MCQ 7), MCQ 27 (jus in bello / jus ad bellum - 2022
MCQ 5). So this paper loads 47 MCQs.
Replaced by new MCQs (marked new):
- 9 (date of Bhutan's first Ambassador to Australia: Bhutan-specific fact not confirmed here) -> N1 (Bhutan joined the UN, 1971).
- 14 (year Bhutan announced its UN Security Council candidature for 2013-2014: not confirmed here) -> N2 (SAARC founded 1985).
- 19 (doctrine of incorporation: options b and d both describe it) -> N3 (dualism/ transformation).
- 22 (positions held by Her Majesty the Gyaltsuen: "Patron of the Environment" and so "All the above" not confirmed) -> N4
  (Constitution: the Druk Gyalpo steps down at 65).
- 29 (homicide by a minister abroad - jure imperii or gestionis: sources differ, a and c both argued) -> N5 (Arrest Warrant case).
- 33 (term of the BIMSTEC Secretary General "Mr. Tenzin Lekphell is the current": out of date and not confirmed) -> N6
  (UN Secretary-General appointed by the General Assembly on the recommendation of the Security Council).
Kept with a note: 13 (COP15 2009 declaration keyed as "remain carbon neutral", the wording of Bhutan's declaration),
24 (Dr Pema Gyamtsho, ICIMOD Director General from 2020), 25 (treaty revised in 2007), 50 (Druk Gyalpo, as worded in the
Constitution). An expert may wish to confirm these Bhutan-specific keys.
No figures.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Law): BCSE 2021, batch 1"
GROUP_TAG = "law2021"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "law"
ADDS_TO_PAPER = True  # 2022 set the Law layout; 2021 has the same layout and is added to it
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2021 Main Examination, Technical Paper III, Law", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Law"

MCQ = r"""[
{
"n": 1,
"stem": "Vienna Conference of 1961 is related to",
"opts": [
"Diplomatic intercourse and immunities.",
"Prisoners-of-war.",
"Recognition of states.",
"None of the above."
]
},
{
"n": 2,
"stem": "What is an 'internationally wrongful conduct'?",
"opts": [
"An internationally wrongful conduct is any conduct that is considered wrongful by a State.",
"An internationally wrongful conduct is a conduct considered wrongful by the Security Council.",
"An internationally wrongful conduct consists of an action or omission attributable to the State, which constitutes a breach of an international obligation of the State.",
"An internationally wrongful conduct is a conduct considered wrongful by the General Assembly."
]
},
{
"n": 3,
"stem": "In international law, when are countermeasures illegal?",
"opts": [
"All countermeasures are illegal.",
"Countermeasures are illegal only when it is in violation of a peremptory norm of international law.",
"Countermeasure is illegal only when it is disproportionate.",
"Countermeasures are illegal when inter alia are disproportionate or in violation of a peremptory norm of international law."
]
},
{
"n": 4,
"stem": "What kind of passage does qualify as “innocent passage”?",
"opts": [
"A vessel’s passage is “innocent” when it is owned by a Member of UN.",
"A vessel’s passage is considered “innocent” where it is not prejudicial to the peace, good order or security of the coastal State.",
"A vessel’s passage is “innocent” when sent by a State to spy on the activities of its enemy State.",
"No passage of a vessel can be “innocent” irrespective of its reason for entry."
]
},
{
"n": 5,
"stem": "The doctrine (also known as Tobar Doctrine) first enunciated by Carlos Tobar is related to",
"opts": [
"Non-recognition of governments.",
"Recognition of States.",
"Recognition of insurgents.",
"Recognition of protectorate."
]
},
{
"n": 6,
"stem": "The League Number of Judges of International Court of Justice is",
"opts": [
"Nine",
"Twelve",
"Fifteen",
"None of the above."
]
},
{
"n": 7,
"stem": "The doctrine of “double criminality” means",
"opts": [
"The alleged crime which extradition is being sought must be criminal in both the demanding and the requested countries.",
"The alleged criminal of whose extradition is being sought must be prosecuted in both the demanding and the requested countries.",
"The person who is extradited must be tried in both the states and may be punished only in one state.",
"The person who is extradited must be tried in one state and must be extradited to the requesting state."
]
},
{
"n": 8,
"stem": "The principle of rebus sic stantibus relates to",
"opts": [
"A state cannot use force.",
"There is no crime without law.",
"Fundamental change of circumstances.",
"Mutual agreement must be respected."
]
},
{
"n": 9,
"stem": "When was first Bhutanese Ambassador to Australia appointed?",
"opts": [
"2 July 2020",
"2 July 1990",
"2 July 2021",
"2 July 2018"
]
},
{
"n": 10,
"stem": "What is the meaning of international legal personality?",
"opts": [
"It means that only States are considered subjects of international law.",
"It means having rights and duties under international law and a capacity to enforce these by or against the relevant actor.",
"It means that an entity may challenge the authority of States.",
"It is a term that is meant to denote legal, as opposed, to physical persons under international law."
]
},
{
"n": 11,
"stem": "What are the criteria for statehood under the 1933 Montevideo Convention?",
"opts": [
"It requires that the entity in question is not an aggressor and that it is peaceful.",
"It requires recognition by the majority of other nations.",
"It requires a permanent population, a defined territory, a government and a capacity to enter into foreign relations.",
"It requires stable and indissoluble borders as well as recognition."
]
},
{
"n": 12,
"stem": "What is the declaratory theory of recognition?",
"opts": [
"Recognition is determinate for the existence of statehood.",
"Recognition is simply declaratory of statehood but not determinate.",
"Recognition is merely a declaration of interest.",
"Recognition requires a declaration by the newly created State."
]
},
{
"n": 13,
"stem": "During the Conference of Parties (COP15) in Copenhagen in December 2009, Bhutan made the declaration to",
"opts": [
"remain carbon negative.",
"reduce carbon emission by 30%.",
"remain carbon neutral.",
"maintain at least 60% of its land under forest cover."
]
},
{
"n": 14,
"stem": "Bhutan presented its candidature for a seat as a non-permanent member of the UN Security Council for the term 2013-2014 in",
"opts": [
"2000",
"2013",
"2012",
"1999"
]
},
{
"n": 15,
"stem": "Can countries rely on their domestic law as an excuse to violate their obligations under international law?",
"opts": [
"Domestic law always prevails over international law.",
"Only customary international law prevails over domestic law.",
"Obligations under international law prevail over domestic law.",
"Constitutional obligations always prevail over obligations under international law."
]
},
{
"n": 16,
"stem": "Who is entitled to request an advisory opinion of the ICJ?",
"opts": [
"Only United Nations General Assembly may request advisory opinion.",
"Only Security Council may request advisory opinion.",
"The General Assembly and the Security Council may request advisory opinions on any legal question, as well as ‘other organs of the United Nations and specialized agencies, if authorized by the General Assembly.’",
"All organs of UN and specialized agencies irrespective of the authorization of the General Assembly."
]
},
{
"n": 17,
"stem": "What is the legal nature of the Universal Declaration of Human Rights (UDHR)?",
"opts": [
"The UDHR is a UN convention on human rights.",
"The UDHR is a UN General Assembly resolution.",
"It is a UN treaty enforceable against all States.",
"It is a bilateral treaty on human rights."
]
},
{
"n": 18,
"stem": "What is the fundamental premise of monist theory?",
"opts": [
"Monism posits that international law is superior to domestic laws.",
"Monism posits that international and domestic law are part of the same legal order.",
"Monism posits that domestic laws are superior to international law.",
"Monism posits that domestic and international law never clash."
]
},
{
"n": 19,
"stem": "What does the doctrine of incorporation suggest in respect of treaties?",
"opts": [
"The doctrine of incorporation requires that all treaties undergo legislative transformation before they become domestic law.",
"The doctrine of incorporation does not require any further action at the domestic level",
"The doctrine of incorporation treats treaties as inferior to domestic law.",
"The doctrine of incorporation suggests that ratified treaties automatically pass into the sphere of domestic law."
]
},
{
"n": 20,
"stem": "What is a ‘treaty’ according to the Vienna Convention on the Law of Treaties (VCLT)?",
"opts": [
"Treaties are all agreements concluded between States, international organizations and non- State entities.",
"Treaties are agreements concluded between States in written form and governed by international law.",
"Treaties are both the written and oral agreements between States.",
"Treaties are agreements concluded between States in written form governed either by international or domestic law."
]
},
{
"n": 21,
"stem": "Which one of the following is not a source of international law?",
"opts": [
"Constitution of sovereign states",
"Treaties",
"International conventions",
"International customs"
]
},
{
"n": 22,
"stem": "Which of the following is true about the position held by Her Majesty Gyaltsuen Jetsun Pema Wangchuck?",
"opts": [
"The President of the Bhutan Red Cross Society",
"The Ozone Ambassador of the United Nations Environment Program",
"The Patron of the Environment",
"All the above"
]
},
{
"n": 23,
"stem": "The Treaty (the Pact of Paris) signed on August 27, 1928 is also known as",
"opts": [
"the Kellogg-Briand Pact.",
"the Anti-War Treaty of Non-Aggression and Conciliation.",
"the Locarno Treaty.",
"Geneva Convention."
]
},
{
"n": 24,
"stem": "The Former Opposition Leader Dr. Pema Gyamtsho became the Director General of __________________ in 2020 as the first Director General from the Region.",
"opts": [
"BIMSTEC",
"SAARC",
"ICIMOD",
"FAO"
]
},
{
"n": 25,
"stem": "The latest revision to Indo-Bhutan Friendship Treaty of 1949 was made in",
"opts": [
"2008",
"2007",
"2010",
"None of the above"
]
},
{
"n": 26,
"stem": "International humanitarian law is also known as",
"opts": [
"Law of armed conflicts.",
"Public international humanitarian law.",
"Private international law.",
"None of the above."
]
},
{
"n": 27,
"stem": "What is difference between jus in bello and jus ad bellum?",
"opts": [
"Jus in bello is law in war and jus ad bellum is law on the use of force.",
"Both jus in bello and jus ad bellum are same.",
"Jus in bello is law on the use of force and jus ad bellum is law in war.",
"None of the above."
]
},
{
"n": 28,
"stem": "What is the purpose of sovereign immunity?",
"opts": [
"The purpose of immunity is to protect foreign Heads of State from embarrassment.",
"Immunity protects a State from being invaded by another.",
"Immunity shields States from being sued in the courts of other States.",
"The purpose of immunity is to offer impunity in respect of all crimes."
]
},
{
"n": 29,
"stem": "Is the unlawful homicide committed by Minister of country X abroad an act jure imperii or jure gestionis?",
"opts": [
"Such conduct is a public act (jure imperii).",
"Such conduct never attracts immunity.",
"Such conduct is a private act (jure gestionis).",
"Such conduct is a public act but is shielded by immunity."
]
},
{
"n": 30,
"stem": "Which State ordinarily exercises jurisdiction in respect of crimes committed on board vessels?",
"opts": [
"The coastal State",
"The flag State",
"All States enjoy such jurisdiction",
"The International Tribunal for the Law of the Sea"
]
},
{
"n": 31,
"stem": "Is piracy under international (jure gentium) law subject to universal jurisdiction?",
"opts": [
"Piracy jure gentium is subject to flag State jurisdiction.",
"Piracy jure gentium is subject to universal jurisdiction.",
"Piracy jure gentium is subject to port State jurisdiction.",
"Piracy jure gentium is subject to nationality-based jurisdiction."
]
},
{
"n": 32,
"stem": "What does it mean for a State to be sovereign?",
"opts": [
"Sovereignty means being recognised by all other States.",
"Sovereignty means to be able to enter into treaties and join the UN.",
"Sovereignty means freedom to determine one's own affairs without external interference.",
"Sovereignty means possessing the right to defend oneself."
]
},
{
"n": 33,
"stem": "Mr. Tenzin Lekphell is the current Secretary General of BIMSTEC, and the term of the Secretary General is",
"opts": [
"Five years",
"Two years",
"Ten years",
"Three years"
]
},
{
"n": 34,
"stem": "How treaties are to be interpreted?",
"opts": [
"Treaties are to be interpreted in good faith in accordance with the ordinary meaning to be given to the terms of the treaty in their context and in the light of its object and purpose.",
"Treaties are to be interpreted only in accordance with the ordinary meaning of their terms.",
"Treaties are to be interpreted in accordance with the intention of the parties, as evidenced in the preparatory works of the treaty.",
"Treaties are to be interpreted only in light of its object and purpose."
]
},
{
"n": 35,
"stem": "When is a reservation considered as invalid under the law of treaties?",
"opts": [
"A reservation is invalid when the majority of the State parties objects to it.",
"A reservation is invalid only when an international tribunal says so.",
"A reservation is invalid only when is incompatible with a peremptory norm of international law (jus cogens).",
"A reservation is invalid when it is incompatible with the object and purpose of the treaty."
]
},
{
"n": 36,
"stem": "What is ‘material breach’ of the treaty?",
"opts": [
"‘Material breach’ is a ground for the invalidation of a treaty.",
"‘Material breach’ is the repudiation or a significant violation of the treaty and serves as a ground for the unilateral termination of the treaty.",
"‘Material breach’ is an insignificant violation of a treaty.",
"Material breach’ is a significant violation of the treaty which can never lead to the termination of the treaty."
]
},
{
"n": 37,
"stem": "What is required for a general rule of customary law to be formed?",
"opts": [
"Only general, widespread and consistent practice on the part of States is required.",
"The consistent practice of few States is sufficient.",
"The legal conviction that a certain practice of a State is in accordance with international law is the most significant requirement.",
"Both the elements of widespread and consistent State practice and of the opinio juris are required."
]
},
{
"n": 38,
"stem": "Where do we find the ‘general principles of law recognized by civilized nations’ (article 38 ICJ Statute)?",
"opts": [
"We look for established principles of law recognized only among the most civilised nations.",
"We look for established principles of law, which are common to all major legal systems.",
"We look for general principles of international law recognized by international courts and tribunals.",
"We look for general principles of law recognized by all nations."
]
},
{
"n": 39,
"stem": "What is the value of the Resolutions of the UN General Assembly in terms as a ‘source’ of international law?",
"opts": [
"GA Resolutions are considered as additional sources of international law and thus binding upon States.",
"GA Resolutions are equivalent to treaties.",
"GA Resolutions reflect always customary law.",
"GA Resolutions are considered as material source, in the sense that they may enunciate statements of customary law."
]
},
{
"n": 40,
"stem": "Is there any hierarchy or priority among States under international law?",
"opts": [
"Yes, the States that were the founding members of the United Nations are vested with more powers and authority.",
"Yes, the Permanent Five Members of the UN Security Council (UK, USA, France, Russia, China) are in a superior position than the other States.",
"No, all States are considered equal as sovereign States (the principle of sovereign equality, enshrined in article 2, para 1 UN Charter).",
"Whether there will be any hierarchy among States is a matter of each international organization to decide."
]
},
{
"n": 41,
"stem": "Which rule of jus cogens was the first to be accepted explicitly as such by the ICJ?",
"opts": [
"The prohibition of the use of force.",
"The prohibition of torture.",
"The prohibition of genocide.",
"The principle of self-determination."
]
},
{
"n": 42,
"stem": "What is the obligation of the peaceful settlement of disputes?",
"opts": [
"It is an obligation of conduct, that is, States have an obligation to try to resolve their disputes through peaceful means. This does not entail an obligation to resolve their disputes.",
"Entails the obligation to resolve their disputes and to resolve through peaceful means.",
"It is an obligation of results, that is, States are under a strict obligation to resolve their disputes as soon as possible.",
"None of the above"
]
},
{
"n": 43,
"stem": "Is there any hierarchy or priority among the various methods of peaceful settlement of disputes?",
"opts": [
"Yes, there is hierarchy – starting with negotiation to ICJ.",
"Legal methods prevail over other peaceful means.",
"Yes, attempt settlement through one informal means and if fails resolve through ICJ.",
"There is no hierarchy among these methods and the choice belongs to the disputing States."
]
},
{
"n": 44,
"stem": "Would a reservation to the definition of torture in the ICCPR be acceptable in contemporary practice?",
"opts": [
"This is an unacceptable reservation because it contravenes the object and purpose of the ICCPR.",
"Yes, because a State may adopt its own definition of torture.",
"Yes, because a State can become party to a treaty only by its consent.",
"This is an unacceptable reservation because it the definition of torture is universally accepted."
]
},
{
"n": 45,
"stem": "Was the use of armed force permitted prior to the United Nations Charter?",
"opts": [
"Not permitted in any circumstances.",
"Permitted without any restriction.",
"Armed force was permitted subject to few restrictions.",
"Permitted if authorized by the international court."
]
},
{
"n": 46,
"stem": "What is the meaning of “armed attack” in Article 51 UN Charter?",
"opts": [
"Includes all kinds of threat.",
"“Armed attack” includes all high intensity instances of armed force.",
"“Armed attack” includes only attack involving nuclear weapons.",
"Includes only attacks with air force."
]
},
{
"n": 47,
"stem": "What is the meaning of proportionality in relation to the options available to the victim State in relation to use of force?",
"opts": [
"The victim State may use all kinds of forces against aggressor State.",
"The victim State may not use any forces against the aggressor State.",
"The victim State may use only force(s) authorized by the Security Council.",
"The victim State may only use such means and force as it is necessary to defeat the aggressor."
]
},
{
"n": 48,
"stem": "What is the meaning of ‘secondary rules’ in the law of international responsibility?",
"opts": [
"Secondary rules are the rules that govern the legal consequences arising from a breach of the primary rules, that is, of the international obligations of the States.",
"Secondary rules are the rules that govern the help find the secondary rules.",
"Secondary rules are the rules that govern the international obligations of the States.",
"All of the above."
]
},
{
"n": 49,
"stem": "What is the function of the contiguous zone?",
"opts": [
"The contiguous zone is a zone in which the coastal State is permitted to prevent and punish infringements of customs, fiscal, immigration or sanitary laws.",
"The contiguous zone functions as security zone of the coastal State",
"The contiguous zone is a zone in which the coastal State may explore and exploit its mineral resources.",
"The contiguous zone is a zone in which the coastal State safeguards its archaeological and historical objects."
]
},
{
"n": 50,
"stem": "As per the Constitution of the Kingdom of Bhutan, who may promote goodwill and good relations with other countries by receiving state guests and undertaking state visits to other countries?",
"opts": [
"The Prime Minister",
"The Foreign Minister",
"The Druk Gyalpo",
"All of the above"
]
}
]"""

KEY = {
    1: ("a", "The 1961 Vienna Conference adopted the Vienna Convention on Diplomatic Relations, which codifies diplomatic intercourse, privileges and immunities."),
    2: ("c", "Under Article 2 of the ILC Articles on State Responsibility (2001), an internationally wrongful act is conduct (an action or omission) attributable to the State that breaches an international obligation of the State."),
    3: ("d", "Countermeasures must, among other conditions, be proportionate (ILC Articles, Article 51) and must not affect obligations under peremptory norms, the prohibition of force or fundamental human rights (Article 50)."),
    4: ("b", "UNCLOS Article 19: passage is innocent so long as it is not prejudicial to the peace, good order or security of the coastal State."),
    5: ("a", "The Tobar doctrine (1907) called for non-recognition of governments that came to power by unconstitutional means, such as a coup or revolution."),
    7: ("a", "Double (dual) criminality: extradition is granted only for conduct that is a crime under the laws of both the requesting and the requested State."),
    8: ("c", "Rebus sic stantibus: a fundamental change of circumstances may, in narrow conditions, be invoked to terminate or withdraw from a treaty (VCLT Article 62)."),
    10: ("b", "International legal personality means being a subject of international law, with rights and duties under it and the capacity to enforce them or have them enforced against it."),
    11: ("c", "Article 1 of the Montevideo Convention (1933): a permanent population, a defined territory, government and capacity to enter into relations with other States."),
    12: ("b", "Under the declaratory theory a State exists once it meets the criteria of statehood; recognition only acknowledges (declares) that fact. The constitutive theory says recognition creates the State."),
    13: ("c", "At COP15 in Copenhagen (2009) Bhutan declared that it would remain carbon neutral for all time. (Keeping at least 60% forest cover is a requirement of the Constitution.)"),
    15: ("c", "A State may not invoke its internal law as justification for failing to perform a treaty (VCLT Article 27; ILC Articles on State Responsibility, Article 32): international obligations prevail."),
    16: ("c", "UN Charter Article 96: the General Assembly or Security Council may request an advisory opinion on any legal question; other UN organs and specialised agencies may do so on legal questions within their activities if authorised by the General Assembly."),
    17: ("b", "The UDHR was adopted as UN General Assembly resolution 217 A (III) on 10 December 1948; it is not a treaty, although many of its provisions are now regarded as customary law."),
    20: ("b", "VCLT Article 2(1)(a): a treaty is an international agreement concluded between States in written form and governed by international law."),
    21: ("a", "Article 38(1) of the ICJ Statute lists conventions (treaties), custom, general principles of law, and judicial decisions and teachings; national constitutions are not a source of international law."),
    23: ("a", "The General Treaty for the Renunciation of War (Pact of Paris, 27 August 1928) is known as the Kellogg-Briand Pact. The Anti-War Treaty of Non-Aggression and Conciliation is the 1933 Saavedra Lamas Treaty."),
    24: ("c", "Dr Pema Gyamtsho became Director General of ICIMOD (International Centre for Integrated Mountain Development) in 2020, the first Director General from the Hindu Kush Himalayan region."),
    25: ("b", "The India-Bhutan Friendship Treaty of 1949 was revised and replaced by a new treaty signed in February 2007."),
    26: ("a", "International humanitarian law is also called the law of armed conflict (or the law of war, jus in bello)."),
    28: ("c", "State (sovereign) immunity shields a State from the jurisdiction of the courts of other States (par in parem non habet imperium)."),
    30: ("b", "On the high seas, and as a general rule, the flag State has jurisdiction over crimes committed on board its vessels (UNCLOS Article 92; the Lotus principle)."),
    31: ("b", "Piracy jure gentium is the classic crime of universal jurisdiction: every State may seize a pirate ship on the high seas and try the pirates (UNCLOS Article 105)."),
    32: ("c", "Sovereignty is a State's independence: the right to decide its own internal and external affairs free from outside interference."),
    34: ("a", "VCLT Article 31(1): a treaty is interpreted in good faith in accordance with the ordinary meaning of its terms in their context and in the light of its object and purpose."),
    35: ("d", "VCLT Article 19(c): a reservation is not permitted if it is incompatible with the object and purpose of the treaty (it is also barred if the treaty prohibits it)."),
    36: ("b", "VCLT Article 60: a material breach is a repudiation of the treaty not allowed by the VCLT, or the violation of a provision essential to its object or purpose; it is a ground for termination or suspension."),
    37: ("d", "Custom needs two elements: general, widespread and consistent State practice and opinio juris (acceptance as law) - North Sea Continental Shelf cases (1969)."),
    38: ("b", "General principles of law are principles common to the world's major legal systems (e.g. good faith, res judicata, estoppel), drawn from national law."),
    39: ("d", "General Assembly resolutions are recommendations, not binding sources, but they may state or contribute to the formation of customary law (material source)."),
    40: ("c", "UN Charter Article 2(1): the Organisation is based on the principle of the sovereign equality of all its Members."),
    41: ("c", "In Armed Activities on the Territory of the Congo (DRC v. Rwanda, 2006) the ICJ for the first time expressly called a norm jus cogens - the prohibition of genocide."),
    42: ("a", "Article 2(3) and 33 of the UN Charter require States to seek a solution by peaceful means; it is an obligation of conduct, not an obligation to reach a settlement."),
    43: ("d", "Article 33 of the UN Charter lists negotiation, enquiry, mediation, conciliation, arbitration, judicial settlement and others with no order of priority: States are free to choose (Manila Declaration 1982)."),
    44: ("a", "A reservation limiting the definition or prohibition of torture is incompatible with the object and purpose of the ICCPR (Human Rights Committee, General Comment 24), as the prohibition is non-derogable and jus cogens."),
    45: ("c", "Before the Charter, war was largely a lawful instrument of policy; the League Covenant (1919) and the Kellogg-Briand Pact (1928) only placed limited restrictions on it. The Charter (Article 2(4)) made the general prohibition."),
    46: ("b", "In Nicaragua v. United States (1986) the ICJ held that an 'armed attack' means the most grave forms of the use of force, as distinguished from less grave forms."),
    47: ("d", "Self-defence must be necessary and proportionate: the victim State may use only the force needed to repel the attack and end the threat (Nicaragua; Oil Platforms)."),
    48: ("a", "Primary rules set out States' obligations; secondary rules (the law of State responsibility) govern when there is a breach and its legal consequences, such as cessation and reparation."),
    49: ("a", "UNCLOS Article 33: in the contiguous zone (up to 24 nautical miles) the coastal State may prevent and punish infringements of its customs, fiscal, immigration or sanitary laws."),
    50: ("c", "The Constitution of the Kingdom of Bhutan gives this role to the Druk Gyalpo, who promotes goodwill and good relations with other countries by receiving State guests and undertaking State visits."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "Bhutan became a member of the United Nations in:", ["1962", "1971", "1981", "1985"], "b",
            "Bhutan was admitted to the United Nations on 21 September 1971."),
    new_mcq(2, T, "The South Asian Association for Regional Cooperation (SAARC), of which Bhutan is a founding member, was established in Dhaka in:", ["1971", "1985", "1997", "2004"], "b",
            "SAARC was established when its Charter was adopted at the first summit in Dhaka on 8 December 1985 by Bangladesh, Bhutan, India, Maldives, Nepal, Pakistan and Sri Lanka."),
    new_mcq(3, T, "Under the dualist approach, a treaty ratified by a State can be applied by its domestic courts only after:", [
        "It has been registered with the UN Secretariat",
        "It has been transformed into domestic law by an act of the legislature",
        "The International Court of Justice has confirmed it",
        "Every other party to the treaty has ratified it"], "b",
            "Dualism treats international and domestic law as separate systems, so a treaty must be transformed into domestic law (usually by legislation) before national courts apply it."),
    new_mcq(4, T, "Under the Constitution of the Kingdom of Bhutan, the Druk Gyalpo shall step down upon reaching the age of:", ["60 years", "65 years", "70 years", "75 years"], "b",
            "Article 2 of the Constitution provides that upon reaching the age of sixty-five years the Druk Gyalpo shall step down and hand over the Throne to the Crown Prince or Crown Princess."),
    new_mcq(5, T, "In the Arrest Warrant case (Democratic Republic of the Congo v. Belgium, 2002), the International Court of Justice held that an incumbent Minister for Foreign Affairs enjoys before the criminal courts of another State:", [
        "No immunity for acts done in a private capacity",
        "Full immunity from criminal jurisdiction and inviolability during the term of office, even for alleged war crimes",
        "Immunity only for acts done in the territory of his or her own State",
        "Immunity only if the United Nations Security Council so decides"], "b",
            "The ICJ held that a serving foreign minister enjoys full immunity from criminal jurisdiction and inviolability (immunity ratione personae) covering official and private acts, with no exception for war crimes or crimes against humanity before foreign national courts."),
    new_mcq(6, T, "Under Article 97 of the UN Charter, the Secretary-General of the United Nations is appointed by:", [
        "The Security Council alone",
        "The General Assembly upon the recommendation of the Security Council",
        "The International Court of Justice",
        "A vote of the five permanent members of the Security Council"], "b",
            "Article 97 of the UN Charter: the Secretary-General is appointed by the General Assembly upon the recommendation of the Security Council."),
    saq(1, T, "“Climate change is a human rights issue.” Explain with at least three examples of how climate change impacts human rights.",
        [("Link: climate change affects the enjoyment of rights; States' duty to protect from foreseeable harm; recognised by HRC resolutions, Paris Agreement preamble, UNGA 2022 right to a healthy environment", 1.5),
         ("At least three examples with explanation: right to life (heatwaves, floods, GLOFs, disasters), health (vector-borne disease, malnutrition), food and water (crop failure, drought, melting glaciers), housing/ property and displacement (sea-level rise, climate migrants), self-determination/ culture of indigenous and small island peoples, development and livelihoods", 2.5),
         ("Vulnerable groups and justice angle: women, children, elderly, poor, indigenous peoples hit hardest; small emitters (e.g. Bhutan, LDCs) suffer most - climate justice, intergenerational equity; Bhutan example (GLOFs, erratic monsoon)", 1)],
        """Climate change is a human rights issue because its effects - rising temperatures, extreme weather, floods, droughts, melting glaciers and sea-level rise - directly interfere with the rights that States have promised to respect, protect and fulfil. The UN Human Rights Council has adopted resolutions on human rights and climate change since 2008; the Paris Agreement (2015) says in its preamble that Parties should respect, promote and consider their human rights obligations when acting on climate change; and in 2022 the UN General Assembly recognised the right to a clean, healthy and sustainable environment.
Examples:
1. Right to life (UDHR Article 3, ICCPR Article 6): heatwaves, cyclones, floods, landslides and glacial lake outburst floods (GLOFs) kill people; States must take reasonable steps against foreseeable threats to life.
2. Right to health (ICESCR Article 12): higher temperatures spread vector-borne diseases such as malaria and dengue to new areas, increase heat stress and malnutrition, and floods contaminate water.
3. Rights to food and water (ICESCR Article 11): droughts, erratic rainfall and pests reduce harvests; melting glaciers and drying springs threaten drinking water and irrigation.
4. Right to adequate housing and freedom of movement: sea-level rise and disasters destroy homes and force displacement, creating 'climate migrants' with little legal protection; small island States may lose their territory.
5. Right to self-determination and cultural rights: indigenous and island peoples may lose their lands, livelihoods and culture.
The impact is greatest on those least responsible - the poor, women, children, the elderly, indigenous peoples and small developing countries such as Bhutan (a carbon-negative country exposed to GLOFs, landslides and erratic monsoons). It therefore raises issues of climate justice and intergenerational equity, and requires mitigation, adaptation and support (finance, technology) that protect human rights."""),
    saq(2, T, "In light of the relevant UN General Assembly resolutions and other evidence, describe Bhutan’s involvement in adoption of “the pursuit of happiness as a fundamental human goal and a universal goal” by the international community.",
        [("Background: GNH philosophy of the Fourth Druk Gyalpo (GNH more important than GNP), enshrined in the Constitution (Article 9) - Bhutan promoted it internationally", 1),
         ("UNGA resolution 65/309 'Happiness: towards a holistic approach to development' (19 July 2011), introduced by Bhutan and adopted without a vote: recognises the pursuit of happiness as a fundamental human goal, GDP does not reflect it, invites States to develop measures of happiness and well-being", 1.5),
         ("High-level meeting 'Wellbeing and Happiness: Defining a New Economic Paradigm' convened by Bhutan at UN HQ (2 April 2012); first World Happiness Report (2012)", 1),
         ("UNGA resolution 66/281 (28 June 2012): 20 March proclaimed International Day of Happiness - 'the pursuit of happiness is a fundamental human goal'; link to SDGs/ beyond-GDP; Bhutan's continued advocacy", 1.5)],
        """Bhutan's development philosophy of Gross National Happiness (GNH), articulated by His Majesty the Fourth Druk Gyalpo, who said that Gross National Happiness is more important than Gross National Product, holds that the purpose of development is the happiness and well-being of people, balancing economic growth with good governance, environmental conservation and the preservation of culture. The Constitution of 2008 (Article 9) directs the State to promote conditions that will enable the pursuit of GNH.
Bhutan carried this idea to the United Nations:
1. Resolution 65/309: Bhutan introduced a draft resolution, co-sponsored by many States, which the General Assembly adopted without a vote on 19 July 2011 under the title 'Happiness: towards a holistic approach to development'. It recognises that the pursuit of happiness is a fundamental human goal, notes that GDP was not designed to and does not adequately reflect the happiness and well-being of people, and invites Member States to develop additional measures that better capture the importance of the pursuit of happiness and well-being in development, and to share them.
2. High-level meeting: as follow-up, Bhutan convened a high-level meeting on 'Wellbeing and Happiness: Defining a New Economic Paradigm' at UN Headquarters on 2 April 2012, attended by leaders, economists and civil society; the first World Happiness Report was published for it.
3. Resolution 66/281: on 28 June 2012 the General Assembly, recognising the pursuit of happiness as a fundamental human goal and the relevance of happiness and well-being as universal goals and aspirations, proclaimed 20 March as the International Day of Happiness, first observed in 2013.
Other evidence: Bhutan's GNH Index and surveys are studied internationally; the happiness and well-being agenda contributed to the 'beyond GDP' debate and the holistic, people-centred approach of the 2030 Agenda and the Sustainable Development Goals. Bhutan was thus the main proponent of the international recognition of happiness as a development goal."""),
    saq(3, T, "Explain different techniques used for peaceful settlement of international disputes in light of the relevant source(s) of international law.",
        [("Sources: UN Charter Articles 2(3) and 33 (Chapter VI), Hague Conventions 1899/1907, Manila Declaration 1982, Friendly Relations Declaration 1970, ICJ Statute; free choice of means", 1),
         ("Diplomatic (non-binding) means explained: negotiation, good offices, mediation, enquiry (fact-finding), conciliation; with examples", 2),
         ("Legal (binding) means explained: arbitration (PCA, ad hoc - parties choose arbitrators, binding award) and judicial settlement (ICJ, ITLOS - consent via special agreement, compromissory clause, optional clause Art. 36(2)); resort to regional agencies; UN organs (Security Council, General Assembly, Secretary-General)", 2)],
        """The obligation to settle disputes peacefully is found in Article 2(3) of the UN Charter (members shall settle their international disputes by peaceful means so that international peace, security and justice are not endangered) and in Chapter VI. Article 33(1) lists the means: negotiation, enquiry, mediation, conciliation, arbitration, judicial settlement, resort to regional agencies or arrangements, or other peaceful means of the parties' own choice. Other sources are the Hague Conventions for the Pacific Settlement of International Disputes (1899 and 1907), the Friendly Relations Declaration (1970), the Manila Declaration (1982) and the Statute of the ICJ. There is no hierarchy: the parties choose the means.
Diplomatic (political) means - the parties keep control and the outcome is not binding unless they agree:
- Negotiation: direct discussion between the parties; the most common method and usually the first step (e.g. Bhutan-China boundary talks).
- Good offices: a third party (a State, the UN Secretary-General) brings the parties together without taking part in the substance.
- Mediation: a third party takes an active part, proposes solutions and helps the parties reach agreement (e.g. mediation in the Beagle Channel dispute by the Holy See).
- Enquiry (fact-finding): an impartial commission establishes disputed facts (e.g. the Dogger Bank incident, 1904).
- Conciliation: a commission examines facts and law and proposes non-binding terms of settlement.
Legal (adjudicative) means - a binding decision based on law:
- Arbitration: the parties agree to submit the dispute to arbitrators of their choice (ad hoc or through the Permanent Court of Arbitration); the award is binding (e.g. Rann of Kutch, Indus Waters Kishenganga).
- Judicial settlement: the International Court of Justice decides disputes between States that consent to its jurisdiction by special agreement, a compromissory clause in a treaty or optional clause declarations (Article 36 of the ICJ Statute); its judgments are binding (Article 94 of the Charter). Specialised courts such as ITLOS also exist.
Institutional means: regional organisations (Chapter VIII) and UN organs - the Security Council may recommend procedures or terms of settlement, and the General Assembly and Secretary-General may help."""),
    saq(4, T, "Are their differences or similarities between public international law and private international law? Explain using relevant examples.",
        [("Definitions: public international law governs relations between States and other international persons (IOs); private international law (conflict of laws) decides which country's court has jurisdiction, which law applies and recognition of foreign judgments in cases with a foreign element between private parties", 1.5),
         ("Differences: subjects (States vs individuals/ companies), sources (treaties, custom vs mainly national law of each State, plus some treaties), forums (ICJ, arbitration vs national courts), nature (one international system vs each State's own rules), subject matter - with examples (e.g. boundary dispute, use of force vs cross-border marriage, contract, divorce, inheritance)", 2.5),
         ("Similarities/ links: both deal with foreign elements and international relations, both seek order and comity; private international law increasingly harmonised by treaties (Hague Conference conventions, New York Convention 1958) so becomes part of public international law obligations", 1)],
        """Public international law is the body of rules that governs the relations between States and other subjects of international law such as international organisations (and, to a degree, individuals in human rights and international criminal law). Example: a boundary dispute between two States, the use of force, diplomatic immunity or a treaty on climate change.
Private international law (conflict of laws) is the part of a State's law that deals with private cases having a foreign element. It answers three questions: which country's court has jurisdiction, which country's law applies (choice of law) and whether a foreign judgment or award will be recognised and enforced. Example: a Bhutanese citizen marries a foreign national abroad and later seeks divorce in Bhutan; or a Bhutanese company contracts with a company in Singapore and a dispute arises.
Differences:
1. Subjects: public - States and international organisations; private - individuals, families and companies.
2. Sources: public - treaties, custom, general principles (ICJ Statute Article 38); private - mainly the national law of each State (statutes and case law), with some treaties.
3. Nature: public international law is one system common to all States; private international law differs from State to State.
4. Forums and enforcement: public - negotiation, the ICJ, international arbitration, the Security Council; private - national courts and commercial arbitration, enforced by national authorities.
5. Subject matter: public - sovereignty, territory, war and peace, human rights; private - contracts, torts, marriage, divorce, custody, succession, property with a foreign element.
Similarities and links: both deal with matters crossing national borders and promote order, comity and cooperation among States; both draw on principles such as good faith. Private international law is increasingly unified by treaties - for example the Hague Conference conventions on child abduction and service of documents and the New York Convention 1958 on arbitral awards - so that a State that ratifies such a treaty has a public international law obligation to apply its private law rules in a particular way."""),
]
C1 = """Case I
Umailing is a Buddhist country landlocked between Nubling to the North and Lholing to the South. Umailing has very good and long-standing friendship with Lholing. While Umailing and Nubling don’t have official diplomatic relations, they have been very successful in maintaining peace at their international borders. However, Nubling and Lholing share very unstainable political relationship and border confrontations between the two are very frequent. Therefore, both Nubling and Lholing consider Umailing as of a strategic importance for their security.
As the result of Covid-19 surge in Lholing, Umailing closed its borders to the South to stop importation of Covid-19 into Umailing. However, Umailing is dependent on the imports of essentials goods and commodities including rice, edible oils, cooking gas, petroleum, and others. The border closure led to the extortion and bullying of importers and exporters from Umailing by officials and citizens of Lholing at the border leading to huge losses to Umailing both economically and financially as its economic is hugely dependent on free trade between Lholing and Umailing.
Umailing was gearing for a national election. The ruling party (UNP-Umailing National Party) and (UPP-Umailing People’s Party) are contesting in the general round. UNP in its manifesto promised to initiate the establishment of diplomatic relation and open its borders to trade with Nubling. Such promises alarmed Lholing. Suddenly, anonymous social media users campaigning against UNP and supporting UPP (promising to further the friendly relationship between Umailing and Lholing) increased drastically. Lholing not only stopped exports of essential goods into Umailing, but it also started to infiltrate Umailing’s social media groups to plant suspicions against UNP, a party support by majority of the people of Umailing. There were instances where the websites, official Facebook page and social media groups operated by UNP are hacked and fake pages and groups disguised as of UNP are created to misinform the people of Umailing.
Umailing consider such cyber-attacks as a huge security concern. The Special Committee established by Umailing to investigate the unusual cyber attacks found that Lholing has recruited hackers and many individuals to join Umailing based social media groups or to create anonymous social media accounts disguising as the people of Umailing. The investigation also found that attempts are made to attack banking system, public service system and many other technology-based systems on which Umailing is dependent as one of the most ‘wired’ nation—in other words, Umailing is most digitalised country.
In light of the above security threat and means used by Lholing, Umailing is preparing to respond. You are an Attorney at the Office of the Attorney General of Umailing, who is an expert on international law and international cyber security issues. Advise Umailing on the following:"""
C2 = """Case II
In this Digital Age, the cross-border commerce and business is inevitable. The Government of Umailing entered into a contract with INFITI - a company based in Nubling for development of National Digital Identity (NDI) System. Umailing and INFITI chose to be governed by the laws of Singapore when it concerns the matters of the validity and the enforcement of this contract. Further, Umailing and INFITI signed arbitration agreement making Singapore International Arbitration Centre (SIAC) the competent jurisdiction to arbitrate matters relating to the contract in question.
INFITI failed to complete the work within agreed time and works completed partially were also of the poor quality. All negotiations between Umailing and INFITI failed, therefore, Umailing sought the intervention of SIAC as per the arbitration agreement signed between Umailing and INFITI. SIAC issued arbitral award in favour of Umailing. However, INFITI refused to honour the arbitral award stating that the contract itself was illegal as any dealings in foreign countries must be approved by the board of directors of the company according to the law of Nubling.
Umailing is seeking to enforce arbitral award in the competent court of Nubling as enforcement through Umailing was not possible due to INFITI’s refusal to respond to the court’s order in Umailing. Seeking court intervention in Nubling would turn to be very expensive if not successful. Therefore, Umailing is seeking your advice as an expert in international commercial arbitration. Both Umailing and Nubling are parties to the Convention on the Recognition and Enforcement of Foreign Arbitral Awards (New York Convention 1958). Advise on the following:"""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("law2021", 1, T, C1, items=[
    it("1. Whether cyber-attacks constitute a prohibited “use of force” under the Article 2(4) of the UN Charter?", 10,
       [("Article 2(4) rule: prohibition of the threat or use of force against territorial integrity or political independence; customary and jus cogens; 'force' traditionally armed force, not economic/ political pressure", 2),
        ("Test for cyber operations: scale and effects comparable to a kinetic attack (Tallinn Manual 2.0 Rule 69; Nicaragua) - severity, immediacy, directness, invasiveness, measurability, military character, State involvement, presumptive legality", 3),
        ("Application: hacking UNP sites, fake pages and disinformation, social media manipulation = no physical damage - not use of force, but breach of sovereignty and prohibited intervention (coercion in domaine reserve - free elections; Nicaragua); attempts on banking and public service systems could reach use-of-force threshold if they cause/ threaten serious damage or disruption comparable to an armed attack", 3),
        ("Attribution: conduct of hackers/ individuals recruited by Lholing attributable if State organs or under its instructions, direction or control (ILC Articles 4 and 8; effective control); evidence from Special Committee; conclusion", 2)],
       """Article 2(4) of the UN Charter requires all members to refrain in their international relations from the threat or use of force against the territorial integrity or political independence of any State. The rule is also customary international law and is widely regarded as jus cogens. 'Force' in Article 2(4) means armed force; economic or political pressure is not covered (this was rejected during the drafting and in the Friendly Relations Declaration, which deals with it under non-intervention).
The Charter does not mention cyber means, but the ICJ said in the Nuclear Weapons advisory opinion (1996) that Articles 2(4) and 51 apply to any use of force regardless of the weapon. The accepted test (Tallinn Manual 2.0, Rule 69, drawing on Nicaragua) is whether a cyber operation's scale and effects are comparable to those of non-cyber operations that would be a use of force. Factors: severity (death, injury, physical destruction), immediacy and directness of the harm, invasiveness, measurability of effects, military character, State involvement and whether the act is presumptively lawful. Cyber operations that cause physical damage or injury, such as disabling a power grid or dam controls, or crippling a State's financial system, can qualify.
Applying this to the facts:
(i) Hacking UNP's websites and Facebook pages, creating fake pages and planting disinformation through anonymous accounts cause no physical damage or injury; they are unlikely to amount to 'use of force'. They are, however, unlawful: they violate Umailing's sovereignty and the principle of non-intervention, since Lholing uses coercive and covert means to interfere in the choice of Umailing's political system and government - a matter in its domaine réservé (Nicaragua, 1986, paras 205-209; Friendly Relations Declaration).
(ii) The attempted attacks on the banking system, public service systems and other critical infrastructure of a highly digitalised State are more serious. If they succeeded and caused severe, widespread disruption or damage comparable to a kinetic attack (e.g. paralysis of the financial system, loss of essential services, injury or death), they could amount to a use of force under Article 2(4). Mere attempts with no significant effects would at least be a violation of sovereignty and possibly a threat of force.
(iii) Stopping exports of essential goods is economic coercion; it is not force, though it may breach trade or transit obligations and may contribute to prohibited intervention.
Attribution: Lholing is responsible only if the conduct is attributable to it - acts of its organs (ILC Articles, Article 4) or of persons acting on its instructions or under its direction or control (Article 8; 'effective control' in Nicaragua and Bosnian Genocide). The Special Committee's finding that Lholing recruited the hackers and the individuals running fake accounts would support attribution, but Umailing must gather reliable technical and other evidence.
Advice: most of the operations so far are unlawful intervention and violations of sovereignty rather than a 'use of force'; only cyber-attacks on critical systems causing serious damage would cross the Article 2(4) threshold."""),
    it("2. Can Umailing use military force in response (as self-defense) to Lholing’s cyber-attacks against Umailing?", 10,
       [("Article 51 and custom: inherent right of self-defence only 'if an armed attack occurs'; armed attack = most grave forms of force (Nicaragua); report to Security Council; until UNSC acts", 2.5),
        ("Cyber armed attack only if scale and effects reach that threshold (death, injury, serious physical damage, e.g. collapse of banking/ critical infrastructure); disinformation and hacking of party websites do not; attempts are not an armed attack; anticipatory self-defence controversial - only imminent (Caroline)", 3),
        ("Conditions even if armed attack: attribution to Lholing proved, necessity (no other means), proportionality, immediacy; response must be directed at ending the attack, not punishment/ reprisal", 2.5),
        ("Conclusion on facts: no - military force would itself breach Art. 2(4) and could make Umailing the aggressor; small landlocked State dependent on Lholing - practical risks; use lawful alternatives (see Q3)", 2)],
       """Military force is lawful under the Charter only in self-defence (Article 51) or when authorised by the Security Council (Chapter VII). Article 51 preserves the inherent right of individual or collective self-defence 'if an armed attack occurs', until the Security Council has taken the necessary measures, and measures taken must be reported immediately to the Council.
Is there an armed attack? In Nicaragua (1986) the ICJ held that an armed attack is the 'most grave form' of the use of force; not every use of force is an armed attack. A cyber operation can be an armed attack only if its scale and effects are comparable to a conventional armed attack - for example causing death or injury, or significant physical damage or destruction, or perhaps the collapse of a State's critical infrastructure (Tallinn Manual 2.0, Rule 71). On the facts, hacking UNP's websites, creating fake pages and spreading disinformation are election interference, not an armed attack. The attempts on the banking and public service systems have not (so far as the facts show) caused such grave effects. Anticipatory self-defence is contested; at most it is accepted against an imminent attack that is instant, overwhelming and leaving no choice of means (the Caroline formula) - which is not shown here.
Conditions even if there were an armed attack:
(i) Attribution: Umailing must be able to show with clear evidence that the attack is by Lholing or by groups under its effective control (Nicaragua; Oil Platforms on burden of proof).
(ii) Necessity: force must be the only reasonable means of halting the attack; peaceful and non-forcible means (cyber defences, countermeasures, Security Council) must be insufficient.
(iii) Proportionality: the response must be limited to what is needed to repel the attack and end the threat - not punishment or retaliation.
(iv) Immediacy and reporting to the Security Council.
Conclusion: on the present facts Umailing cannot lawfully use military force against Lholing. Doing so would itself breach Article 2(4), could be characterised as aggression and would give Lholing a right of self-defence. In practice it would also be disastrous for a small landlocked country dependent on Lholing for essential goods. Umailing should strengthen its cyber defences and use the lawful non-forcible responses described below; it may use force only if future cyber operations attributable to Lholing reach the level of an armed attack, and then only within necessity and proportionality."""),
    it("3. What other possible redresses or remedies can Umailing seek within the framework of international law?", 10,
       [("State responsibility: internationally wrongful act (breach of sovereignty, non-intervention, possibly trade/ transit obligations) - demand cessation, assurances of non-repetition and reparation (restitution, compensation, satisfaction) (ILC Articles 30-31, 34-37)", 3),
        ("Diplomatic and political: protest, negotiation, mediation/ good offices (friendly third States, UN Secretary-General), bring to Security Council (Arts 34-35) or General Assembly; regional fora; public attribution", 2.5),
        ("Retorsion and countermeasures: unfriendly but lawful acts (expel diplomats, cut aid/ cooperation); proportionate countermeasures including cyber countermeasures after notice, to induce compliance, not involving force (ILC Articles 49-53)", 2),
        ("Judicial/ other: ICJ if jurisdiction (consent, optional clause, compromissory clause), arbitration; trade remedies (WTO dispute settlement, transit rights of landlocked States - GATT Art. V, UNCLOS Art. 125); domestic criminal law against hackers, extradition, Budapest-type cooperation; strengthen cyber security", 2.5)],
       """1. Invoke State responsibility. Lholing's conduct, if attributable to it, breaches Umailing's sovereignty and the principle of non-intervention (and possibly treaty or customary obligations on trade and the transit rights of a landlocked State). Under the ILC Articles on State Responsibility (2001), Umailing can demand that Lholing cease the wrongful conduct and give assurances and guarantees of non-repetition (Article 30) and make full reparation for the injury (Article 31) by restitution, compensation for financially assessable damage (e.g. losses to traders and costs of repairing systems) and satisfaction (acknowledgement, apology) (Articles 34-37). It should first make a formal claim with evidence.
2. Diplomatic and political means: a formal protest and démarche; bilateral negotiations; good offices or mediation by a friendly State or the UN Secretary-General; public attribution of the attacks together with like-minded States. Umailing can bring the situation to the attention of the Security Council or the General Assembly as a situation likely to endanger international peace and security (Article 35 of the Charter), and raise it in regional organisations.
3. Retorsion: lawful but unfriendly measures such as expelling Lholing's diplomats or intelligence agents, suspending cooperation programmes, visas or aid.
4. Countermeasures: Umailing may take proportionate countermeasures - acts that would otherwise be unlawful - to induce Lholing to stop, including cyber measures to disable the infrastructure used for the attacks. They must respond to a prior wrongful act, be preceded by a demand and notice (except urgent measures), be proportionate, be reversible where possible, and must not involve the use of force or violate human rights or jus cogens (ILC Articles 49-53).
5. Judicial and quasi-judicial settlement: the dispute may be taken to the International Court of Justice if both States have accepted its jurisdiction (special agreement, optional clause declarations or a treaty clause), or to arbitration by agreement. Trade measures and harassment at the border could be raised under trade agreements or the WTO dispute settlement system if both are members, and Umailing can invoke the right of access to and from the sea and freedom of transit of landlocked States (GATT Article V; UNCLOS Article 125; any bilateral transit agreement).
6. Domestic and cooperative measures: prosecute the hackers and individuals within its jurisdiction under its criminal and cyber laws, seek mutual legal assistance or extradition, block fake accounts with the cooperation of social media companies, protect the election (election commission, public awareness), and strengthen the cyber resilience of banking and public systems with international partners (e.g. ITU, regional CERTs).
Advice: begin with evidence-based attribution, a formal claim and diplomacy, keep countermeasures proportionate and non-forcible, and use multilateral fora to build support."""),
])
Q += case("law2021", 2, T, C2, items=[
    it("1. Can the court in Nubling refuse to enforce the arbitral award for the reason described in the facts of the case? Why?", 7,
       [("Grounds for refusal limited to Article V; burden on INFITI to prove; court may not review merits; pro-enforcement bias; Article III duty to recognise and enforce", 2),
        ("INFITI's argument (lack of board approval under Nubling law) is about internal authority, not legal incapacity under V(1)(a); validity of the agreement is governed by the law chosen by the parties (Singapore), not Nubling law; INFITI should have raised it before the tribunal - waiver/ estoppel; a party cannot rely on its own internal rules to escape an obligation (good faith)", 3),
        ("Public policy (V(2)(b)) read narrowly - international public policy; a corporate approval rule is not a fundamental principle; conclusion: the court should not refuse, unless INFITI proves real incapacity under its personal law - even then 'may' refuse (discretion)", 2)],
       """No, the court should not refuse enforcement on this ground. Under Article III of the New York Convention each Contracting State must recognise arbitral awards as binding and enforce them; recognition and enforcement may be refused only on the limited grounds in Article V, which are exhaustive, interpreted narrowly, and must be proved by the party resisting enforcement (except the two grounds the court may raise itself under Article V(2)). The court cannot review the merits of the award.
INFITI's argument is that the contract was 'illegal' because Nubling law requires board approval for dealings in foreign countries. The only possible grounds are:
(i) Article V(1)(a) - incapacity of a party 'under the law applicable to them', or invalidity of the arbitration agreement under the law to which the parties subjected it. A failure to obtain internal board approval is a question of internal authority and corporate management, not legal incapacity of the company to contract; INFITI clearly had capacity to enter into contracts. The validity of the arbitration agreement is governed by the law the parties chose - the law of Singapore (and the seat of arbitration) - not Nubling law. Moreover, the arbitration agreement is separable from the main contract, so an alleged illegality of the main contract does not invalidate the agreement to arbitrate.
(ii) Article V(2)(b) - public policy of Nubling. Courts apply this narrowly to violations of the most basic notions of morality and justice (international public policy). A corporate formality is not such a principle.
In addition, INFITI took part in (or at least did not challenge) the arbitration and did not raise this objection before the tribunal or seek to set aside the award in Singapore; it is estopped from raising it now and has waived it. Good faith (and the rule that a party cannot rely on its own internal rules or wrongdoing) points the same way. Even where a ground is proved, Article V says enforcement 'may' be refused, so the court keeps a discretion. The court in Nubling should therefore enforce the award."""),
    it("2. Describe in what circumstances can arbitral award be refused recognition or enforcement under the New York Convention 1958?", 10,
       [("Article V(1), proved by the party resisting: (a) incapacity of a party or invalid arbitration agreement under the applicable law; (b) no proper notice of the appointment of the arbitrator or the proceedings, or unable to present case (due process)", 3),
        ("(c) award deals with matters beyond the scope of the submission (excess of mandate; severable parts may be enforced); (d) composition of tribunal or procedure not in accordance with the agreement or the law of the seat", 2.5),
        ("(e) award not yet binding, or set aside or suspended by a competent authority of the country where, or under whose law, it was made", 1.5),
        ("Article V(2), court on its own motion: (a) subject matter not arbitrable under the law of the enforcing country; (b) recognition or enforcement contrary to its public policy; plus Article VI adjournment; grounds exhaustive, narrow, discretionary ('may'), burden on resisting party", 3)],
       """Article V of the New York Convention sets out the only grounds on which recognition and enforcement of a foreign arbitral award may be refused. They are exhaustive, construed narrowly, and even when proved the court 'may' (not must) refuse.
Grounds that the party against whom the award is invoked must prove (Article V(1)):
(a) The parties to the arbitration agreement were, under the law applicable to them, under some incapacity, or the agreement is not valid under the law to which the parties subjected it or, failing any indication, under the law of the country where the award was made.
(b) The party was not given proper notice of the appointment of the arbitrator or of the arbitration proceedings, or was otherwise unable to present its case (violation of due process).
(c) The award deals with a difference not contemplated by or not falling within the terms of the submission to arbitration, or contains decisions beyond its scope; if the matters submitted can be separated, the part within the submission may be enforced.
(d) The composition of the arbitral authority or the arbitral procedure was not in accordance with the parties' agreement or, failing agreement, with the law of the country where the arbitration took place.
(e) The award has not yet become binding on the parties, or has been set aside or suspended by a competent authority of the country in which, or under the law of which, it was made. (Under Article VI the court may adjourn its decision if an application to set aside is pending.)
Grounds the court may raise on its own motion (Article V(2)):
(a) The subject matter of the difference is not capable of settlement by arbitration under the law of the enforcing country (non-arbitrability, e.g. certain criminal, family or insolvency matters).
(b) Recognition or enforcement would be contrary to the public policy of that country - read narrowly as the most basic notions of morality and justice (e.g. fraud, corruption, a serious breach of natural justice).
Outside these grounds the court cannot refuse enforcement or re-examine the merits; the Convention has a strong pro-enforcement bias, and Article VII lets a party rely on any more favourable national law or treaty."""),
    it("3. Assuming that the court in Nubling refuses to enforce the arbitral award for no justifiable reasons, advise what recourses Umailing can take within the framework of international law? Your advice must be based on relevant international treaties and the principles of international customary law.", 13,
       [("Breach by Nubling: courts are State organs (ILC Articles Art. 4); unjustified refusal breaches Art. III NY Convention; pacta sunt servanda (VCLT Art. 26), internal law no excuse (VCLT Art. 27); may be denial of justice under customary law - State responsibility engaged after local remedies exhausted (appeal to higher courts)", 4),
        ("Remedies under State responsibility: cessation, reparation (restitution - enforce; compensation for loss and costs); diplomatic protest and negotiation, mediation, conciliation; countermeasures (proportionate, non-forcible) or retorsion", 3),
        ("Dispute settlement: NY Convention has no compromissory clause - ICJ only with consent (special agreement, optional clause Art 36(2)) or other treaty; inter-State arbitration by agreement; any bilateral investment/ trade treaty between them", 3),
        ("Practical: enforce award in other NY Convention States where INFITI has assets (170+ parties; refusal in Nubling does not bind them); exhaust local remedies (appeal); keep award valid at the seat (Singapore); cost-benefit and relations", 3)],
       """1. First exhaust local remedies: appeal the refusal to the higher courts of Nubling. Under customary international law (local remedies rule), a claim of State responsibility for a court decision normally requires the remedies available in that State's legal system to be exhausted; the conduct of the judiciary as a whole is assessed.
2. Nubling's international responsibility. The courts of Nubling are organs of the State, so their conduct is attributable to Nubling (ILC Articles on State Responsibility, Article 4). An unjustified refusal to enforce a Convention award breaches Nubling's obligation under Article III of the New York Convention to recognise awards as binding and enforce them, subject only to Article V. Under the Vienna Convention on the Law of Treaties, every treaty in force must be performed in good faith (pacta sunt servanda, Article 26), and a State may not invoke its internal law as justification for failing to perform a treaty (Article 27). A manifestly arbitrary refusal by the courts may also be a 'denial of justice' under customary international law.
3. Consequences: Nubling must cease the wrongful act and make full reparation (ILC Articles 30-31): restitution (enforcing the award) or, failing that, compensation for the amount of the award, interest and costs (Articles 35-36), and satisfaction.
4. Diplomatic means: Umailing can make a formal diplomatic protest and claim, negotiate, and use good offices, mediation or conciliation (UN Charter Article 33). Because Umailing itself is the award creditor, it does not need diplomatic protection of a national; it claims in its own right as a State party to the Convention.
5. Judicial or arbitral settlement: the New York Convention contains no clause referring disputes to the ICJ, so the ICJ has jurisdiction only if both States consent - by a special agreement, by optional clause declarations under Article 36(2) of the ICJ Statute, or under another treaty between them (e.g. a bilateral investment, trade or dispute-settlement treaty). Inter-State arbitration can also be agreed.
6. Countermeasures and retorsion: after a demand and notice, Umailing may take proportionate, non-forcible countermeasures to induce Nubling to comply (ILC Articles 49-53), or lawful retorsion (e.g. suspending cooperation). Given the case facts (no diplomatic relations, a powerful neighbour), these must be weighed carefully.
7. Practical alternative: the award remains valid at the seat (Singapore) unless set aside there. Umailing may seek enforcement in any of the 170-plus other Contracting States where INFITI has assets, bank accounts or receivables (Articles III and V); a refusal in Nubling does not bind courts elsewhere. Asset tracing should guide where to enforce.
Advice: appeal within Nubling, then raise State responsibility diplomatically, while pursuing enforcement against INFITI's assets in other New York Convention States; go to the ICJ or arbitration only if a basis of jurisdiction exists and the cost is justified."""),
])
PATTERN = [  # BCSE 2022 Paper III Law (the latest Law Paper III on the site): 100 marks, 150 min + 15 min reading
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 50, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 4, "marks_each": 5, "answer_any": None},
    {"title": "Section B: Case study (answer either Case I or Case II)", "type": "passage", "count": 2, "marks_each": 30, "answer_any": 1},
]
