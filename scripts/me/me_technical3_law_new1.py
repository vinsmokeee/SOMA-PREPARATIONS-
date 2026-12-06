"""ME Technical Paper III (Subject Specialisation Paper), Law: NEW questions, batch 1.
Written by Claude (not from a real paper) to close the last gap of fresh Law mocks: 9 MCQs on criminal law, contract, tort,
procedure, civil-law doctrines and public international law. The three Bhutan-law facts (Penal Code 2004 grading, felony
threshold, Civil and Criminal Procedure Code 2001) were checked on the web (source in ai_review.issues; search summaries only,
the Code texts could not be opened). Every item is marked new, flagged for editors, and records no past-paper appearance.
Everything is in Claude's own words. Answer keys: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, new_mcq = _c["RUBRIC"], _c["STANDARD"], _c["new_mcq"]

BATCH = "ME Paper III (Technical, Law): new questions, batch 1"
GROUP_TAG = "lawnew1"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "law"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Law"
S_PC = "Source: Penal Code of Bhutan 2004, WIPO Lex https://www.wipo.int/wipolex/en/legislation/details/10980 ; Civil and Criminal Procedure Code of Bhutan 2001, WIPO Lex https://www.wipo.int/wipolex/en/legislation/details/5225 (search summaries only)"
T = TOPIC

# (stem, [correct option first, then three wrong], explanation, issues)
_M = [

 ("In Bhutan's Penal Code 2004, offences are classified into four grades. Which of the following lists them correctly, from the gravest?", ["felony, misdemeanour, petty misdemeanour, violation", "felony, tort, delict, infraction", "murder, theft, fraud, assault", "major, medium, minor, trivial"],
  "The Penal Code of Bhutan 2004 grades offences as felonies, misdemeanours, petty misdemeanours and violations.", [S_PC]),
 ("Under the Penal Code of Bhutan 2004, an offence is a felony if it is designated as one and carries a minimum sentence of:", ["three years' imprisonment", "one year's imprisonment", "six months' imprisonment", "ten years' imprisonment"],
  "The Code treats offences carrying a minimum term of three years as felonies (a fourth-degree felony is three years to under five).", [S_PC]),
 ("The principal Bhutanese statute that sets out the procedure for civil and criminal cases and the jurisdiction of the courts is the:", ["Civil and Criminal Procedure Code of Bhutan 2001", "Thrimzhung Chenmo 1959", "Land Act 2007", "Tshogdu Act 1953"],
  "The Civil and Criminal Procedure Code 2001 (amended in 2011 and 2021) governs procedure in the courts.", [S_PC]),
 ("In law, the Latin maxim 'actus non facit reum nisi mens sit rea' means that:", ["an act is not criminal unless accompanied by a guilty mind", "everyone is presumed innocent", "no one may be punished twice for the same act", "the law does not care for trifles"],
  "Criminal liability usually needs both a guilty act (actus reus) and a guilty mind (mens rea).", []),
 ("Under the law of contract, an agreement without lawful consideration is generally:", ["void for want of consideration", "always valid", "valid only if oral", "valid only for minors"],
  "Consideration is the price of a promise; a bare promise without it is usually not enforceable, with limited exceptions.", []),
 ("The tort of negligence requires the claimant to prove duty of care, breach of the duty and:", ["damage caused by the breach", "intention to harm", "a written contract", "a criminal conviction"],
  "Duty, breach and resulting damage (causation and remoteness) are the elements of negligence.", []),
 ("The doctrine of 'res judicata' prevents:", ["the same matter between the same parties being tried again after final decision", "a court from hearing any appeal", "a judge from giving reasons", "evidence being given orally"],
  "A final judgment on the merits bars a second suit on the same cause between the same parties.", []),
 ("Under the law of the sea (UNCLOS), the territorial sea of a coastal State extends up to a limit of:", ["12 nautical miles from the baselines", "3 nautical miles from the coast", "200 nautical miles from the baselines", "24 nautical miles from the baselines"],
  "UNCLOS Article 3 allows each State to set its territorial sea up to 12 nautical miles; 24 is the contiguous zone and 200 the exclusive economic zone.", []),
 ("A writ of habeas corpus is issued to:", ["produce a detained person before the court to test the lawfulness of detention", "order a public official to perform a public duty", "stop a lower court acting beyond its powers", "transfer a case to a higher court"],
  "Habeas corpus ('you should have the body') protects personal liberty against unlawful detention; the duty-compelling writ is mandamus.", []),
]
assert len(_M) == 9, len(_M)


def _rot(i, o):
    k = (i * 3 + i // 4) % 4
    ok = o[0]; rest = o[1:]
    return rest[:k] + [ok] + rest[k:], "abcd"[k]


Q = []
for i, (s, o, e, iss) in enumerate(_M):
    o2, l2 = _rot(i, list(o))
    Q.append(new_mcq(i + 1, T, s, o2, l2, e, issues=iss))

PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 50, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 4, "marks_each": 5, "answer_any": None},
    {"title": "Section B: Case study (answer either Case I or Case II)", "type": "passage", "count": 2, "marks_each": 30, "answer_any": 1},
]
