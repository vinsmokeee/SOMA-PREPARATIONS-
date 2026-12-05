"""Build supabase/data/answers_tm_2010_<date>.sql for the BCSE 2010 Traditional Medicine picture questions.
Questions are found by batch + stem (no live ids needed), so the file runs after load_tradmed_images_year.py's SQL."""
import json, sys
out = sys.argv[1]
YEAR = 2010
BATCH = f"ME Paper III (Technical, Traditional Medicine): BCSE {YEAR} - questions as pictures"
OPTS = ['ཀ', 'ཁ', 'ག', 'ང']
PIC = "Question shown as a picture of the RCSC paper (the PDF font cannot be copied as text). A Drungtsho must check the answer before publishing."
NOTE2010 = ("\n\n(Layout: the 2010 paper prints three questions for each case and no marks per question; set to the latest RCSC layout of 50 "
            "marks per case as 17 + 17 + 16 marks.)")
PAGE = f"The question as printed in the {YEAR} paper (page image)"
TANTRA = "Textbook: rGyud bzhi (Four Tantras), Root / Explanatory / Instructional / Last Tantra (Men-Tsee-Khang & FTM curriculum editions) - own knowledge, not web-confirmed"
RES = "General research-methods texts (aims, methods, sampling, ethics, validity) - own knowledge"
NOKEY = "Key left empty: the stem could not be read and answered with certainty from the picture; the Drungtsho should set the key."


def mstem(n):
    return f'BCSE {YEAR}, དྲི་བ་ {n} - Read the question and its options in the picture, then choose ཀ, ཁ, ག or ང.'


def sstem(n):
    return f'BCSE {YEAR}, short answer question {n} (Section A, 5 marks): read the question in the picture and write your answer.'


def cstem(c, n, mk):
    return (f'BCSE {YEAR}, Case {"I" * c}, question {n} (choose Case I or Case II; {mk} marks): read the case and question {n} '
            f'in the picture and write your answer.' + NOTE2010)


M = {  # n: (answer index or None, explanation, confidence, flaw)
    1: (3, "Last Tantra, seasonal pulse: in winter (the 72 days of the water element) the kidney pulse leads and beats soft and slow "
           "(འཇམ་ལ་དལ་བ); spring - liver pulse thin and taut, summer - heart pulse full and long, autumn - lung pulse short and rough. "
           "Option ང (winter).", "medium", None),
    2: (None, "Asks which omen one of the seven wondrous pulses (ངོ་མཚར་རྩ་བདུན) shows when a sign of the fire-element pulse is felt "
              "(options: an enemy coming, wealth coming, a guest coming, endless suffering). " + NOKEY, "low",
        "The stem could not be read with certainty; the Drungtsho should set the key."),
    3: (None, "Asks which fever a pulse described as thin, hard and taut indicates (options: epidemic fever རིམས་ཚད, disturbed fever "
              "འཁྲུགས་ཚད, spreading fever འགྲམས་ཚད, infectious གཉན). The books give close descriptions for these pulses. " + NOKEY, "low",
        "Pulse descriptions of the fever types overlap in the sources; the Drungtsho should set the key."),
    4: (0, "A pulse that beats big (full), hard and fast is the pulse of fully developed fever (རྒྱས་ཚད) - the hot disease at its peak; "
           "hidden, chronic and empty fevers give a sunken, thin or empty pulse. Option ཀ.", "medium", None),
    5: (3, "A pulse that keeps changing, is unstable and stops at irregular, uncertain intervals is the spirit (གདོན) pulse; the death "
           "pulse stops at regular intervals. Option ང.", "medium", None),
    6: (2, "Urine with a rainbow-like, many-coloured sheen (འཇའ་ཚོན་གྱི་མདངས) is the urine of poisoning (དུག་གི་ནད). Option ག.",
        "medium", None),
    7: (None, "Asks which disease the quoted appearance of the urine's bubbles/ froth indicates (options: blood disease, two others, "
              "and blood-bile disease). " + NOKEY, "low", "The stem could not be read with certainty; the Drungtsho should set the key."),
    8: (None, "Asks what a particular kind of urine sediment (ཀུ་ཡ) is a sign of (options: cold disease, pus, lung disease, kidney "
              "disease). " + NOKEY, "low", "The stem could not be read with certainty; the Drungtsho should set the key."),
    9: (1, "Of the death urines, urine with no colour change, no vapour and no smell - like plain water - shows the cold death urine "
           "(the heat of life is gone); the hot death urine is dark red with strong smell and vapour. Option ཁ. Best guess.", "low",
        "Best guess from the general signs of death urine; the Drungtsho should confirm."),
    10: (None, "Asks, for the spirit urine (གདོན་ཆུ), which class of spirit is shown by the reflection described in the stem (options: "
               "four classes of harm-doers). " + NOKEY, "low", "The stem could not be read with certainty; the Drungtsho should set the key."),
    11: (None, "Bloodletting: asks where the vessels named in the stem are located (four body sites as options). " + NOKEY, "low",
         "Bloodletting vessel sites not confirmed; the Drungtsho should set the key."),
    12: (None, "Bloodletting: asks which vessel is let for the disease named in the stem (options: a heart-lung vessel, the bile "
               "vessel, a vessel on the upper body, the ru thung vessel). " + NOKEY, "low",
         "Bloodletting vessel not confirmed; the Drungtsho should set the key."),
    13: (None, "Bloodletting: asks which vessel is let for liver and blood disease (four vessel names as options). " + NOKEY, "low",
         "Bloodletting vessel not confirmed; the Drungtsho should set the key."),
    14: (None, "Bloodletting: asks which vessel is let for the bile and eye disease named in the stem (four vessel names). " + NOKEY,
         "low", "Bloodletting vessel not confirmed; the Drungtsho should set the key."),
    15: (None, "Bloodletting: asks which vessel is let for the upper-body disease named in the stem (four vessel names). " + NOKEY,
         "low", "Bloodletting vessel not confirmed; the Drungtsho should set the key."),
    16: (1, "Trembling, sadness and confusion are signs of rlung in the heart (སྙིང་རླུང); moxa for it is placed on the heart's "
            "secret point (སྙིང་གི་གསང). Option ཁ. Best guess.", "low", "Best guess; the Drungtsho should confirm the point the paper wants."),
    17: (None, "Moxibustion: asks which secret point (གསང་མིག) is burnt for the heart-related disorder named in the stem (options: the "
               "life-channel point, the life-channel-and-heart point, the point between the white and black of the sternum, the heart "
               "point). " + NOKEY, "low", "Moxa point not confirmed; the Drungtsho should set the key."),
    18: (None, "Moxibustion: asks which point is burnt for the disease named in the stem (four point names). " + NOKEY, "low",
         "Moxa point not confirmed; the Drungtsho should set the key."),
    19: (None, "Moxibustion: asks which point is burnt for the intestinal disease named in the stem (four point names). " + NOKEY, "low",
         "Moxa point not confirmed; the Drungtsho should set the key."),
    20: (None, "Moxibustion: asks which vertebra (the 14th, 15th, 16th or 17th) is burnt for the intestinal cold-wind disease with "
               "diarrhoea named in the stem (the 16th is usually given for the large intestine and the 17th for the small intestine). "
               + NOKEY, "low", "Vertebra not confirmed; the Drungtsho should set the key."),
    21: (1, "Instructional Tantra, rlung diseases: the quoted signs (the neck and back pulled, the body bending backwards, jaw "
            "locked) describe rlung that bends the body backwards (རླུང་ནད་རྣམ་ཕྱིར་དགྱེ). Option ཁ. Best guess.", "low",
         "Best guess; the stem could not be read in full; the Drungtsho should confirm."),
    22: (None, "Instructional Tantra, bile diseases: asks which bile disorder the quoted signs show (options: four kinds of bile "
               "disorder, such as bile spread into the flesh or the channels). " + NOKEY, "low",
         "The stem could not be read with certainty; the Drungtsho should set the key."),
    24: (None, "Instructional Tantra, oedema ('or): asks which kind of 'or (rlung, bile, blood or bad kan) the quoted signs show. "
               + NOKEY, "low", "The stem could not be read with certainty; the Drungtsho should set the key."),
    25: (0, "Instructional Tantra, fever with a humour: the quoted signs (empty, fast pulse, shivering, yawning, sleeplessness, "
            "pains that move) are those of fever combined with rlung (རླུང་ཚད་དང་ལྡན་པ). Option ཀ. Best guess.", "low",
         "Best guess; the Drungtsho should confirm."),
    26: (0, "Instructional Tantra, spreading fever ('grams tshad): the quoted signs of a disturbed mind, confused talk and anxiety "
            "point to fever spread to the heart (ཚ་བ་སྙིང་ལ་འགྲམས་པ). Option ཀ. Best guess.", "low",
         "Best guess; the Drungtsho should confirm."),
    27: (None, "Instructional Tantra, infectious fever (gnyan): asks which gnyan disease the quoted signs show (four kinds as "
               "options). " + NOKEY, "low", "The stem could not be read with certainty; the Drungtsho should set the key."),
    28: (1, "Instructional Tantra, cham pa (cold/ influenza): the quoted signs - cough, itching in the lungs, trouble at night, and the "
            "warning that it can turn into chronic lung disease - fit the lung cold (གློ་ཆམ). Option ཁ. Best guess.", "low",
         "Best guess; the Drungtsho should confirm."),
    29: (None, "Instructional Tantra, head diseases: asks which kind of ya ma disease (ya ma of the head, white, black or "
               "mottled) the quoted signs show. " + NOKEY, "low", "The stem could not be read with certainty; the Drungtsho should set the key."),
    30: (None, "Instructional Tantra, white-channel (nerve) diseases: asks where the disease has fallen (to the head, the chest, the "
               "limbs, or the combined form) from the quoted signs. " + NOKEY, "low",
         "The stem could not be read with certainty; the Drungtsho should set the key."),
}

S = {  # n: (model, key points [(point, marks)], confidence, flaw)
    1: ("The question asks: when disease is examined through the causes that give rise to it (སློང་བ་རྒྱུ), how many bases of "
        "examination are there and what are they. In the Explanatory Tantra disease is known from its causes in two parts: (i) the "
        "causes (རྒྱུ) - the distant cause, ignorance with the three poisons (desire, anger, delusion), and the near causes, the three "
        "humours rlung, mkhris pa and bad kan; (ii) the conditions (རྐྱེན) that arouse them - season/ time (དུས), spirits (གདོན), diet "
        "(ཟས) and behaviour (སྤྱོད་ལམ). By asking which of these were present the physician learns which humour is disturbed.",
        [("Number of bases as the Tantra gives them", 1), ("Causes: distant (ignorance, three poisons) and near (three humours)", 2),
         ("Conditions: season, spirits, diet, behaviour", 2)], "low",
        "The exact division the paper wants (number and names) could not be confirmed; the Drungtsho should check."),
    2: ("The question asks how many divisions the objects of examination (བརྟག་པའི་ཡུལ) have. The objects examined are: the tongue, "
        "eyes, complexion and the urine (examined by seeing), the pulse and the body's heat, cold, swellings and tender points "
        "(examined by touching), and the patient's account of causes, onset, place and nature of pain, diet and behaviour and what "
        "helped or harmed (examined by asking).",
        [("Number of divisions as the Tantra gives them", 1), ("Objects of seeing: tongue, urine (eyes, complexion)", 1.5),
         ("Objects of touching: pulse (body heat, swellings)", 1.5), ("Objects of asking: causes, onset, symptoms, diet/ behaviour", 1)],
        "low", "The exact division the paper wants could not be confirmed; the Drungtsho should check."),
    3: ("There are three gates (methods) of examination in the Root Tantra: (1) seeing (མཐོང་བ) - looking at the tongue and the urine "
        "(also the eyes, complexion and body build); (2) touching (རེག་པ) - reading the pulse (and feeling heat, cold and swellings); "
        "(3) asking (དྲི་བ) - asking about the causes and conditions, the place and time of onset, the nature of the symptoms, and the "
        "diet and behaviour that helped or harmed.",
        [("Three gates", 1), ("Seeing: tongue and urine", 1.5), ("Touching: pulse", 1), ("Asking: causes, onset, symptoms, diet/ behaviour", 1.5)],
        "medium", None),
    4: ("The question asks how many ways of examining (བརྟག་ཚུལ) there are. The Explanatory Tantra knows disease in three ways: (i) by "
        "the cause that gives rise to it (རྒྱུ་ - the humour and its arousing conditions); (ii) by its signs (རྟགས་ - general and "
        "particular signs found by seeing, touching and asking); (iii) by what helps and harms (ཕན་གནོད་ - the effect of diet, "
        "behaviour and trial medicines, used when the signs are unclear).",
        [("Number of ways as the Tantra gives them", 1), ("By the cause", 1.5), ("By the signs", 1.5), ("By what helps and harms", 1)],
        "low", "The exact division the paper wants could not be confirmed; the Drungtsho should check."),
}

C = {  # (case, q): (marks, model, kp, confidence, flaw)
    (1, 1): (17, "Question: can this research meet its objectives? Partly. Strengths: the general aim (to find out whether Sowa Rigpa "
             "practitioners diagnose correctly and consistently) is clear; the specific objectives are linked to it (how patients are "
             "spoken to, whether the methods taught in the Tantras are used, how long an examination takes, which of seeing, touching "
             "and asking is used most, use of machines, agreement between two physicians and with modern diagnosis); and the methods "
             "(questionnaires and interviews with about 50 drungtshos and menpas at the national and district hospitals, observation "
             "of examinations, and computer analysis) can collect data on most of them. Weaknesses: the specific objectives are too "
             "many and some are vague or are statements of opinion (for example judging whether the physician speaks with anger or "
             "compassion, or whether diagnosis is 'complete'), so they are hard to measure; there are no clear measures (a checklist "
             "of the Tantra's steps, a definition of a correct diagnosis); the sample is small and chosen by convenience; and "
             "self-reported answers by physicians about their own practice may be biased. Comparing two physicians on the same "
             "patient and comparing with biomedical diagnosis is useful but needs a planned design. So the study can meet the "
             "objectives only if they are reduced to a few measurable ones and each is matched with a tool.",
             [("Judgement: partly achievable, with reasons", 3), ("Strengths: clear general aim, objectives tied to it", 4),
              ("Methods match some objectives (interviews, observation, analysis)", 4),
              ("Weaknesses: too many/ vague objectives, no measures, small convenience sample, self-report bias", 4),
              ("Improvements suggested", 2)], "medium",
             "Model written from the case text and general research methods; the Drungtsho/ examiner should check the reading of the case."),
    (1, 2): (17, "Question: are the ethics in this study important/ adequate? Ethics are very important here because the study looks "
             "into patients and practising physicians. The proposal says it will follow normal research rules, record information "
             "honestly, let people join and leave the interviews freely without pressure, state the aims clearly, not use the study "
             "for personal financial gain, not use other people's published work without permission, keep information confidential, "
             "share useful results and thank participants, and avoid bias by sex or ethnic group. These are good points. Missing or "
             "weak: written informed consent from patients and physicians; approval of an ethics committee (in Bhutan the Research "
             "Ethics Board of Health) and of the hospital; how patient privacy is kept when examinations are observed; anonymous coding "
             "and safe storage of data; how physicians whose diagnosis is found poor are protected from harm; and any conflict of "
             "interest of the researcher. With these added the ethics would be adequate.",
             [("Ethics important: patients and practitioners involved", 3), ("Points already in the proposal (voluntary, honesty, confidentiality, no gain, credit, no bias)", 5),
              ("Missing: informed consent, ethics committee approval (REBH), privacy in observation", 5), ("Data protection, harm to participants, conflict of interest", 4)],
             "medium", "The name of the Bhutan ethics board (Research Ethics Board of Health) is from general knowledge; the examiner should confirm."),
    (1, 3): (16, "Question: is the proposal well-founded? It has a sound reason (background): correct diagnosis is the base of correct "
             "treatment, and a wrong diagnosis makes the disease worse and treatment fail, so studying how diagnosis is done in "
             "Sowa Rigpa is worth doing. It has the usual parts - background, general and specific objectives, methods, data "
             "collection, analysis, expected benefits and ethics. It is weak because it gives no review of earlier work or of what "
             "the Tantras teach on diagnosis in measurable form, no research questions or hypotheses, no exact sample size "
             "calculation or sampling method, no tools (questionnaire, observation checklist) or pilot test, no time plan or budget, "
             "and the analysis is only described as computer analysis. So it is a reasonable first draft but needs these parts "
             "before it can be accepted.",
             [("Rationale is sound (diagnosis is the base of treatment)", 4), ("Has the main parts of a proposal", 3),
              ("Gaps: literature review, research questions, sampling, tools/ pilot, analysis plan, time and budget", 7), ("Overall judgement", 2)],
             "medium", None),
    (2, 1): (17, "Question: were all the research methods used fully? No. This is an action (practical) research by a teacher with 10 "
             "intern physicians from February 2010. Used: a baseline test on 2/3/2010, teaching methods (memory aids from medicine "
             "names, e.g. compounds named Se-'bru are warm and Tikta and Gya-kyi are cool; grouping medicines into four groups - cool, "
             "warm, neutral and potent/ toxic; questions, tables and fill-in exercises; teaching by disease - blood and bile medicines "
             "cool, bad kan and cold medicines warm), and repeat tests (second, third and final analysis) with percentages. Missing or "
             "weak: no clear statement of the problem and objectives; only 10 students, no comparison group; the tests are not "
             "described (number of items, whether the same test was repeated - a learning effect), results of the 2nd and 3rd "
             "analyses are given only as totals; no tables of raw scores, no statistics; no reflection and planning cycle written "
             "out; no ethics or consent; no references. So the methods were only partly used.",
             [("Judgement: methods only partly used", 2), ("What was done: baseline test, teaching strategies, repeated tests", 5),
              ("Missing: objectives/ problem statement, comparison group, test description, raw data and statistics", 6),
              ("Missing: action-research cycle (reflect, plan), ethics, references", 4)], "medium", None),
    (2, 2): (17, "Question: what are the objectives of the research? They are not written as a separate section, but from the text: (1) "
             "to help the 10 intern physicians tell apart and remember the nature of medicines - cool (more or less), warm (great, "
             "medium, small), neutral (balanced) and potent/ toxic (བཟི་སྨན); (2) to help them know which medicine to give for which "
             "disease (cool medicines for blood and bile/ hot disease, warm for bad kan and cold disease, neutral for white-channel "
             "disease, tumours and rlung); (3) to help them give medicines at the right time of day - cool medicines at midday and "
             "midnight to calm bile heat, warm medicines in the evening and morning to keep stomach heat against bad kan, and "
             "nourishing warm medicine at dusk and dawn for rlung; (4) to improve their scores through better teaching methods "
             "and to make them careful with toxic medicines.",
             [("Objectives not stated - inferred from the text", 2), ("Classify and remember cool/ warm/ neutral/ toxic medicines", 5),
              ("Match medicines to diseases", 4), ("Give medicines at the right time of day (reasons)", 4), ("Improve learning and safety with toxic medicines", 2)],
             "medium", None),
    (2, 3): (16, "Question: what are the real findings? Baseline (2/3/2010): cool medicines 49.34%, warm 53.17%, neutral at most 19.94%, "
             "knowing whether a medicine is toxic 95.19%, and linking the cool/ warm class with how to give it 54.44%. After teaching: "
             "overall 65.59% in the first analysis and 75% in the second. Final analysis: cool/ warm distinction 77% (a gain of "
             "40.52), toxic or not 98% (gain 2.81; 99.37% at the end), giving medicines at the right times 99% (gain 44.56). The "
             "neutral group stayed the lowest, because neutral medicines are safe whenever they are given, so students paid less "
             "attention. So the teaching methods clearly improved learning, most for cool/ warm and timing, little for toxic "
             "medicines which were already well known. (The figures do not all agree - for example 95.19 + 2.81 = 98 but the end "
             "figure is also given as 99.37 - which a good report should explain.)",
             [("Baseline figures", 4), ("Intermediate results (65.59%, 75%)", 3), ("Final results and gains", 5),
              ("Neutral lowest and why; overall conclusion", 3), ("Notes inconsistencies", 1)], "high", None),
}

lit = lambda s: '$ans$' + s + '$ans$'
SPEC = "(select id from public.specialisations where code = 'drungtsho')"
PAPER = "(select id from public.exam_papers where code = 'me-technical-3')"


def where(stem):
    return f"specialisation_id = {SPEC} and paper_id = {PAPER} and ai_review ->> 'batch' = {lit(BATCH)} and stem = {lit(stem)}"


def sets(conf, flaw, src):
    note = f"Answer written by Claude (5 Dec 2026, facts checked on the web where noted): the Drungtsho expert must check it before publishing. Sources: {'; '.join(src)}"
    if flaw:
        note += f" Question problem: {flaw}"
    fn = f"Claude confidence {conf}" + (f"; {flaw}" if flaw else '') + '.'
    return [f"ai_review = jsonb_set(coalesce(ai_review,'{{}}'::jsonb), '{{issues}}', {lit(json.dumps([PIC, note], ensure_ascii=False))}::jsonb)",
            'flagged = true', f"flag_note = {lit(fn)}"]


sql = [f"-- BCSE {YEAR} Traditional Medicine Paper III (picture questions): answers written by Claude (5 Dec 2026), all flagged for the Drungtsho; "
       f"{sum(v[0] is None for v in M.values())} MCQ keys left for the Drungtsho. Questions are found by batch + stem (run after the "
       f"{YEAR} picture questions are loaded).", 'begin;']
n = 0
for k, (ans, exp, conf, flaw) in M.items():
    st = mstem(k); w = where(st)
    if ans is not None:
        sql.append(f"update public.question_options set is_correct = (position = {ans + 1}) where question_id = (select id from public.questions where {w});")
    sql.append(f"update public.questions set {', '.join(sets(conf, flaw, [PAGE, TANTRA]) + ['explanation = ' + lit(exp)])} where {w};"); n += 1
for k, (model, kp, conf, flaw) in S.items():
    assert abs(sum(m for _, m in kp) - 5) < 1e-9, k
    kpj = json.dumps([{'point': p, 'marks': float(m)} for p, m in kp], ensure_ascii=False)
    sql.append(f"update public.questions set {', '.join(sets(conf, flaw, [PAGE, TANTRA]) + ['model_answer = ' + lit(model), 'key_points = ' + lit(kpj) + '::jsonb'])} where {where(sstem(k))};"); n += 1
for (c, q), (mk, model, kp, conf, flaw) in C.items():
    assert abs(sum(m for _, m in kp) - mk) < 1e-9, (c, q)
    kpj = json.dumps([{'point': p, 'marks': float(m)} for p, m in kp], ensure_ascii=False)
    sql.append(f"update public.questions set {', '.join(sets(conf, flaw, [PAGE.replace('page image', 'case text'), RES]) + ['model_answer = ' + lit(model), 'key_points = ' + lit(kpj) + '::jsonb'])} where {where(cstem(c, q, mk))};"); n += 1
sql.append(f"""do $chk$ begin
  if (select count(*) from public.questions where specialisation_id = {SPEC} and ai_review ->> 'batch' = {lit(BATCH)}
      and coalesce(explanation, model_answer) is not null and flagged) <> {n} then
    raise exception 'answers_tm_{YEAR}: expected {n} answered questions in the batch';
  end if;
end $chk$;""")
sql.append('commit;')
open(out, 'w', encoding='utf-8').write('\n'.join(sql) + '\n')
print(n, 'questions;', sum(v[0] is None for v in M.values()), 'MCQ keys left empty')
