"""Load a Traditional Medicine (Drungtsho) Technical Paper III in Dzongkha as DRAFT questions with no answers
(founder, 21 Nov 2026). Sowa Rigpa answer keys need a Drungtsho, so the question text is copied programmatically from
the PDF text (pdftotext -layout) and the expert adds the correct options, model answers and key points in admin.

Layout read from the paper itself:
  Section A: question 1 = multiple choice (options ཀ ཁ ག ང); questions 2.. = short answers with their printed marks.
  Section B (after the line containing 'སྡེ་ཚན་ཁ་པ'): long questions with their printed marks, all compulsory.
  2022: Section B has two 50-mark case studies (ཞིབ་འཇུག་དང་པ / གཉིས་པ), choose one - stored as two case groups.
Mock layout: the latest paper's (set by load_tradmed_2025_images.py); see the founder rule below.

Usage: python3 -I scripts/me/load_drungtsho_questions.py <paper.txt> <year> <out.sql> [repeat MCQ numbers, e.g. 4,8,9]
         [repeat short answers / whole cases, e.g. saq1,saq2,case2]
  2021 and 2020: same layout as 2022 (one 50-mark case or the other); 2020 has a pulse figure for MCQs 16-17.
  2019: same layout too (30 MCQ, 4 short answers x 5, Case I or II x 50 - no re-marking needed). Figure notes give a
  range ('དྲི་བ་ ༡༢ ལས་ ༡༩ ཚུན') - body-points figure for MCQs 12-19, pulse chart for 21-23; each case's question 1
  has sub-parts '(༡.༡)'..'(༡.༦)' whose marks are added (30); both cases use the attached prescription form (same form
  as 2022, so the 2022 picture is reused). FIX_2019 repairs RCSC font damage checked on the page images.
  2019 run: ... TradMed.txt 2019 out.sql 3,5,6,10,20,24,27,29,30 saq1,saq2,saq3,saq4,case2 (9 MCQs, all four short
  answers and Case II = 2022 Case II repeat live questions: 21 MCQ + Case I loaded).
  2018: same layout, but marks in Tibetan brackets ('༼སྐུགས ༣༽'), no closing 'བཀྲིས་བདེ་ལེགས' (the attached form ends
  Section B), questions at the margin with indented parts (short answer 2's ༡༽..༥༽, Case II Q5's ༡༽..༦༽). Short answers
  print 5, 10, 3, 2 marks: each re-marked to 5 with the note (latest layout 4 x 5). Cases total 50 as printed (Case I
  13 questions, Case II 6 with a 33-mark prescription form = the 2022 form, picture reused). Short answers 1-4 use
  figures cropped from the paper (tech3-drungtsho-2018-{chest,spine,skull}.png; the printed figure instruction is put
  above the question). FIX_2018 repairs font damage checked on the page images; dotted lines become '......'.
  2018 run: ... TradMed.txt 2018 out.sql 5,6,7,8,9,11,13,14,15,17,18,20,21,23,24,25,26,27,29 saq4 (19 MCQs and short
  answer 4 repeat live questions - mostly reused in 2021: 11 MCQ + 3 short answers + both cases loaded).
"""
import json
import re
import sys

src, year, out_path = sys.argv[1], int(sys.argv[2]), sys.argv[3]
TIB = str.maketrans('༠༡༢༣༤༥༦༧༨༩', '0123456789')
BATCH = f"ME Paper III (Technical, Traditional Medicine): BCSE {year} - questions only, Drungtsho to add answers"
SOURCE = {"title": f"BCSE {year} Main Examination, Technical Paper III, Traditional Medicine", "year": year, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
RUBRIC = [("Content", "Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.", 12),
          ("Application", "Applies the idea to the case or question with examples or steps.", 5),
          ("Expression", "Clear, organised answer in good Dzongkha.", 3)]


def q(s):
    return 'null' if s is None else "'" + str(s).replace("'", "''") + "'"


def clean(block):
    lines = [re.sub(r'\s+', ' ', ln).strip() for ln in block.split('\n')]
    keep = [ln for ln in lines if ln and not re.search(r'Page \d+ of \d+|PAPER III: SUBJECT', ln)]
    return '\n'.join(keep)


def marks_of(text):
    m = re.findall(r'\(\s*སྐུགས[^)]*?([༠-༩0-9]+)\s*\)', text)
    return int(m[-1].translate(TIB)) if m else None


t = open(src).read()
# 2019 only: pdftotext damage from the RCSC font (vowel signs / subscripts doubled), each checked on the PDF page image
# ('རྩ་འཕར་བའི་གངས་ཁ': the PDF prints གྲངས་ཁ; 'གླང་ཐབསཨིན', 'སྲིནདང', 'ཡུནརིང': tsheg missing in the paper itself, added)
FIX_2019 = [('མཐྱིལ', 'མཐིལ'), ('གྲྲོ', 'གྲོ'), ('བཟྱི', 'བཟི'), ('ཟ་ཟྱི', 'ཟ་ཟི'), ('བའི་གངས་ཁ', 'བའི་གྲངས་ཁ'), ('གླང་ཐབསཨིན', 'གླང་ཐབས་ཨིན'), ('སྲིནདང', 'སྲིན་དང'), ('ཡུནརིང', 'ཡུན་རིང')]
if year == 2019:
    for a, b in FIX_2019:
        assert a in t, a
        t = t.replace(a, b)
    # a word wrapped onto a line of its own ('དོན་', 'ལྟར་', 'འཛོལ་', 'སྨན་'): join it to the lines around it
    t = re.sub(r'\n[ \t]*([^\s]{1,10}་)\n[ \t]*', r'\1', t)
# 2018 only: the same RCSC font damage, each checked on the PDF page images ('འགྲྲོ', 'བཟྱི', 'ཐྱིག'/'མཐྱིལ'/'ཐྱིམ': the
# PDF prints འགྲོ, བཟི, ཐིག, མཐིལ, ཐིམ; 'གླང་ཐབསཨིན', 'ནདཀྱིརྒྱུ': tsheg missing in the paper itself, added)
FIX_2018 = [('འགྲྲོ', 'འགྲོ'), ('བཟྱི', 'བཟི'), ('ཐྱི', 'ཐི'), ('གླང་ཐབསཨིན', 'གླང་ཐབས་ཨིན'), ('ནདཀྱིརྒྱུ', 'ནད་ཀྱི་རྒྱུ')]
if year == 2018:
    for a, b in FIX_2018:
        assert a in t, a
        t = t.replace(a, b)
    # a word wrapped onto a line of its own ('དང་', 'ག་', 'པ།'): join it to the lines around it (a space after '།')
    t = re.sub(r'\n[ \t]*([^\s]{1,10}་)\n[ \t]*', r'\1', t)
    t = re.sub(r'\n[ \t]*([^\s༠-༩]{1,10}།)\n[ \t]*', r'\1 ', t)
    t = re.sub(r'༼སྐུགས\s*\n([༠-༩]+༽)', r'༼སྐུགས \1', t)  # Case II Q6: '(marks' / '33)' split over two lines
IMAGE = {}  # item index -> image path (figures cropped from the paper)
CASES = None  # 2022 layout: [(group, [(stem, marks, image)])] - two 50-mark cases, choose one (as the 2025 layout)
MARK = r'\(\s*(?:སྐུགས་*\s*)?([༠-༩0-9]+)\s*\)'
if 'ཞིབ་འཇུག' in t and '༼དྲི་བ་གཉིས་པ།༽' in t:  # 2022 (and 2021) layout: 30 MCQ ༡༽.., 4 short answers x 5, Case I / Case II x 50
    t = re.sub(r'\n\s*\d+\s*\n', '\n', t.replace('\x0c', ''))  # page numbers and page breaks
    q2s = t.index('༼དྲི་བ་གཉིས་པ།༽')
    # the answer-sheet example is '(ཀ)' (2021/2022) or '(ཁ)' split over two lines (2020)
    mcq_block = t[re.search(r'\(\s*[ཀཁ]\s*\)\s*སྦེ་བཀོད་གནང་།', t).start():q2s]
    mcq_block = mcq_block[mcq_block.index('།'):]
    mcq_block = mcq_block[mcq_block.index('\n'):]
    # 2020: an instruction line for a figure sits between MCQs ('བཀོད་རྒྱ། འོག་གི་དཔེ་རིས་ ... དྲི་བ་ ༡༦ དང་ ༡༧ ...'):
    # take it out of the option text and put it, with the cropped figure, on the questions it names
    FIGURE_NOTE = {}
    for fm in re.finditer(r'\n\s*(བཀོད་རྒྱ།[^\n]*དཔེ་རིས[^\n]*)', mcq_block):
        rng = re.search(r'([༠-༩]+)\s*ལས་\s*([༠-༩]+)\s*ཚུན', fm.group(1))  # 2019: 'དྲི་བ་ ༡༢ ལས་ ༡༩ ཚུན་'
        nums = range(int(rng.group(1).translate(TIB)), int(rng.group(2).translate(TIB)) + 1) if rng else \
            [int(n.translate(TIB)) for n in re.findall(r'([༠-༩]+)', fm.group(1))]
        for n in nums:
            FIGURE_NOTE[n] = fm.group(1).strip()
    mcq_block = re.sub(r'\n\s*བཀོད་རྒྱ།[^\n]*དཔེ་རིས[^\n]*', '\n', mcq_block)
    mcqs = []
    for m in re.finditer(r'\n\s*([༠-༩]+)༽\s*(.*?)(?=\n\s*[༠-༩]+༽|\Z)', mcq_block, re.S):
        body = clean(m.group(2))
        n_ = int(m.group(1).translate(TIB))
        if n_ in FIGURE_NOTE:
            body = FIGURE_NOTE[n_] + '\n' + body
        parts = re.split(r'\n(?=[ཀཁགང][་༌]?\s)', '\n' + body)
        mcqs.append(dict(n=int(m.group(1).translate(TIB)), stem=parts[0].strip(), opts=[re.sub(r'^[ཀཁགང][་༌]?\s+', '', x).strip() for x in parts[1:]]))
    # A number the paper skips (2020 goes ༥༽ -> ༧༽: there is no question 6) becomes a blank MCQ for the Drungtsho to write,
    # so the paper keeps its 30 marks (same as Biotechnology 2025, load_questions_only.py).
    for n_ in sorted(set(range(1, 31)) - {x['n'] for x in mcqs}):
        print(f'question {n_} is missing from the RCSC paper: blank MCQ added for the Drungtsho to write')
        mcqs.append(dict(n=n_, stem=f'[Question {n_} is missing from the RCSC paper. Drungtsho: write a new multiple choice question here.]',
                         opts=['Option A', 'Option B', 'Option C', 'Option D']))
    mcqs.sort(key=lambda x: x['n'])
    assert [x['n'] for x in mcqs] == list(range(1, 31)) and all(len(x['opts']) == 4 for x in mcqs), [(x['n'], len(x['opts'])) for x in mcqs]
    secb = t.index('༼སྡེ་ཚན་ཁ་པ།༽')
    saqs = []
    if year == 2018:  # questions start at the margin (the parts ༡༽..༥༽ of question 2 are indented); marks '༼སྐུགས་ N༽'
        # each figure instruction ('བཀོད་རྒྱ། འོག་གི་དཔེ་རིས་ ... ༼སྐུགས N༽') sits above its question(s): taken out here; the
        # instruction is put back, as printed, on the questions with the cropped figure (SAQ_FIGURE below)
        blk = re.sub(r'\n[^\n]*བཀོད་རྒྱ།.*?༽', '\n', t[q2s:secb], flags=re.S)
        for m in re.finditer(r'\n([༠-༩]+)༽\s*(.*?)(?=\n[༠-༩]+༽|\Z)', blk, re.S):
            body = clean(m.group(2))
            saqs.append((body, int(re.findall(r'༼\s*སྐུགས[^༽]*?([༠-༩]+)\s*།?\s*༽', body)[-1].translate(TIB))))
    for m in (re.finditer(r'\n\s*([༠-༩]+)༽\s*(.*?)(?=\n\s*[༠-༩]+༽|\Z)', t[q2s:secb], re.S) if year != 2018 else []):
        body = clean(m.group(2))
        # the question's own marks: the first '(སྐུགས་ N)'; 2020 also prints the marks of each part ཀ༽..ཅ༽ after it
        own = re.findall(r'\(\s*སྐུགས་?\s*([༠-༩0-9]+)\s*\)', body)
        saqs.append((body, int((own[0] if year == 2020 else re.findall(r'སྐུགས་?\s*([༠-༩0-9]+)', body)[-1]).translate(TIB))))
    # 2018 has no closing 'བཀྲིས་བདེ་ལེགས': Section B ends where the attached prescription form starts
    b = t[secb:t.index('བཀྲིས་བདེ་ལེགས')] if year != 2018 else t[secb:t.rindex('རྒྱལ་ཡོངས་ནང་པའི་སྨན་ཁང་ལྟེ་བ།\n')]
    c2 = re.search(r'ཞིབ་འཇུག་*གཉིས་པ།', b)
    c1 = re.search(r'ཞིབ་འཇུག་*དང་པ།', b)
    case1, case2 = b[c1.end():c2.start()], b[c2.end():]
    CASES = []
    for k, (txt, lead, split) in enumerate([(case1, 'བཀོད་བརྒྱ', r'\n\s*(?=[༠-༩]+༽)'), (case2, 'གོང་གི་གནད་དོན་ཐོག་ལུ', r'\n(?=[༠-༩]+༽)')], 1):
        if year == 2018 and k == 2:  # 2018 Case II: 'བཀོད་རྒྱ། གོང་གི་གནད་དོན་ལུ་གཞི་བཞག་སྟེ་ ...'
            lead = 'བཀོད་རྒྱ། གོང་གི་གནད་དོན་ལུ'
        if year == 2018:  # questions start at the margin; Case II Q5's statements ༡༽..༦༽ are indented
            split = r'\n(?=[༠-༩]+༽)'
        if lead not in txt:  # 2021: both cases lead into their questions with 'གོང་གི་གནད་དོན་(ཐོག་)ལུ ...'
            lead = next((x for x in ('གོང་གི་གནད་དོན་ཐོག་ལུ', 'གོང་གི་གནད་དོན་ལུ') if x in txt), None)
        # 2020: no lead line - the case text (instruction + story) runs straight into question ༡༽
        cut = txt.index(lead) if lead else re.search(r'\n\s*༡༽', txt).start()
        intro = clean(txt[:cut]).replace('༉', '').strip()
        qs = [p for p in re.split(split, txt[cut:]) if re.match(r'\s*[༠-༩]+༽', p)]
        name = 'དང་པ' if k == 1 else 'གཉིས་པ'
        head = f"ཞིབ་འཇུག་{name}། (Case {'I' * k} - choose Case I or Case II)\n\n{intro}\n\n"
        items_k = []
        for p in qs:
            body = clean(p)
            # 2018 prints marks as '༼སྐུགས N༽' (Tibetan brackets)
            nums = [int(x.translate(TIB)) for x in re.findall(MARK if year != 2018 else r'༼\s*སྐུགས[་\s]*([༠-༩]+)\s*།?\s*༽', body)]
            # parts '༡.༡༽' (2022) or '(༡.༡)' (2019) carry their own marks: add them
            mk = sum(nums) if re.search(r'[༠-༩]\.[༠-༩]༽', body) or (year == 2019 and re.search(r'\([༠-༩]\.[༠-༩]\)', body)) else nums[-1]
            # the prescription form attached to the paper (2019 prints the same form as 2022, for both cases)
            img = '/papers/me/tech3-drungtsho-2022-form.png' if (body.startswith('༡༽') and (year, k) in ((2022, 2), (2019, 1), (2019, 2))) else None
            if year == 2018 and k == 2 and body.startswith('༦༽'):  # 2018 Case II Q6 fills the same form (picture reused)
                img = '/papers/me/tech3-drungtsho-2022-form.png'
            items_k.append((head + body, mk, img))
        assert sum(m for _, m, _ in items_k) == 50, (k, [m for _, m, _ in items_k])
        CASES.append((f'me-technical-3-tradmed{year}-case{k}', items_k))
    longs = []
    print(f'2022 layout: {len(mcqs)} MCQ, short answers {[m for _, m in saqs]}, cases {[[m for _, m, _ in c] for _, c in CASES]}')
elif 'དྲི་བ་དང་པ།' in t:  # 2024/2025 layout
    start = t.index('དྲི་བ་དང་པ།')                       # Section A, question 1 (MCQ)
    sec_b = re.search(r'སྡེ་ཚན་ཁ་པ', t[start:]).start() + start
    a, b = t[start:sec_b], t[sec_b:]

    # Section A question 1: numbered MCQs '༡.' .. with options on lines starting ཀ ཁ ག ང
    q2 = re.search(r'\nདྲི་བ་གཉིས་པ།', a).start()
    mcq_block, sa_block = a[:q2], a[q2:]
    mcqs = []
    for m in re.finditer(r'\n\s*([༠-༩]+)\.\s(.*?)(?=\n\s*[༠-༩]+\.\s|\Z)', mcq_block, re.S):
        body = clean(m.group(2))
        parts = re.split(r'\n(?=[ཀཁགང]་?\s)', '\n' + body)
        stem = parts[0].strip()
        opts = [re.sub(r'^[ཀཁགང]་?\s+', '', p).strip() for p in parts[1:]]
        mcqs.append(dict(n=int(m.group(1).translate(TIB)), stem=stem.strip(), opts=opts))
    assert all(len(x['opts']) == 4 for x in mcqs), [(x['n'], len(x['opts'])) for x in mcqs if len(x['opts']) != 4]


    def split_questions(block):
        pieces = re.split(r'\n(?=དྲི་བ་[^\n]{1,12}པ།)', '\n' + block)
        return [clean(p) for p in pieces if re.match(r'དྲི་བ་[^\n]{1,12}པ།', p.strip())]


    saqs = [(s, marks_of(s)) for s in split_questions(sa_block)]
    longs = [(s, marks_of(s)) for s in split_questions(b[b.index('དྲི་བ་'):])]
    longs = [(re.sub(r'\n?TASHI DELEK.*', '', s, flags=re.S), m) for s, m in longs]
    assert all(m for _, m in saqs + longs), [s[:40] for s, m in saqs + longs if not m]
    sa_total, b_total = sum(m for _, m in saqs), sum(m for _, m in longs)
    print(f'{len(mcqs)} MCQ, {len(saqs)} short answers ({sa_total} marks), {len(longs)} long questions ({b_total} marks); total {len(mcqs) + sa_total + b_total}')


else:  # 2023 layout: 30 MCQs numbered ༡༽..; 'དྲི་བ་གཉིས་པ' with parts ཀ༽ ཁ༽ ག༽ ང༽ (20); 'སྡེ་ཚན་ཁ' 10 questions (50)
    t = re.sub(r'\n\s*\d+\s*\n', '\n', t)  # page numbers
    q2s = t.index('དྲི་བ་གཉིས་པ')
    mcq_block = t[t.index('(ཀ) སྦེ་བཀོད་གནང་།'):q2s]
    mcq_block = mcq_block[mcq_block.index('\n'):]
    mcqs = []
    for m in re.finditer(r'\n\s*([༠-༩]+)༽\s*(.*?)(?=\n\s*[༠-༩]+༽|\Z)', mcq_block, re.S):
        body = clean(m.group(2).replace('༼', ''))
        parts = re.split(r'\n(?=[ཀཁགང]\s)', '\n' + body)
        mcqs.append(dict(n=int(m.group(1).translate(TIB)), stem=parts[0].strip(), opts=[re.sub(r'^[ཀཁགང]\s+', '', x).strip() for x in parts[1:]]))
    assert len(mcqs) == 30 and all(len(x['opts']) == 4 for x in mcqs), [(x['n'], len(x['opts'])) for x in mcqs]
    secb = t.index('སྡེ་ཚན་ཁ་ནང་')
    head = t[q2s:secb]
    head = head[:head.rindex('༼སྡེ་ཚན་ཁ༽')] if '༼སྡེ་ཚན་ཁ༽' in head else head
    intro = clean(head[:re.search(r'\n\s*ཀ༽', head).start()]).replace('༼', '').replace('༽', '')
    saqs = []
    for m in re.finditer(r'\n\s*([ཀཁགང])༽\s*(.*?)(?=\n\s*[ཀཁགང]༽|\Z)', head, re.S):
        body = clean(m.group(2))
        mk = re.findall(r'=\s*([༠-༩0-9.]+)\s*\)', body)
        saqs.append((f"{intro}\n{m.group(1)}༽ {body}", float(mk[-1].translate(TIB)) if mk else None))
    b = t[secb:]
    longs = []
    for m in re.finditer(r'\n\s*([༠-༩]+)༽\s*(.*?)(?=\n\s*[༠-༩]+༽|\Z)', b, re.S):
        body = re.sub(r'\n?བཀྲིས་བདེ་ལེགས.*', '', clean(m.group(2)), flags=re.S)
        mk = re.findall(r'([༠-༩0-9]+)\s*\)\s*$|=\s*([༠-༩0-9]+)\s*\)|སྐུགས\s*([༠-༩0-9]+)\s*\)', body)
        vals = [x for tup in mk for x in tup if x]
        longs.append((body, int(vals[-1].translate(TIB))))
    assert len(saqs) == 4 and len(longs) == 10 and sum(m for _, m in longs) == 50, (len(saqs), [m for _, m in longs])
    print(f'2023 layout: {len(mcqs)} MCQ, short answers {[m for _, m in saqs]}, long questions {[m for _, m in longs]}')
    IMAGE = {'long10': '/papers/me/tech3-drungtsho-2023-head.png'}


def rubric(marks):
    rows = [(l, d, round(mx * marks / 20 * 2) / 2) for l, d, mx in RUBRIC]
    rows = [r for r in rows if r[2] > 0]
    rows[0] = (rows[0][0], rows[0][1], rows[0][2] + marks - sum(r[2] for r in rows))
    return rows


# MCQs that repeat a question already in the bank are recorded as appearances (repeats SQL), never loaded twice.
SKIP = {int(x) for x in sys.argv[4].split(',')} if len(sys.argv) > 4 and sys.argv[4] else set()
if SKIP:
    print('skipped repeat MCQs:', sorted(SKIP))
# Short answers ('saqN', N = printed number) and whole cases ('caseK') that repeat items already in the bank (2019: all
# four short answers and Case II = 2022 Case II): left out, their appearance is recorded in the repeats SQL instead.
SAQ_NO = list(range(1, len(saqs) + 1))  # printed number of each short answer kept (2018 figures)
SKIP_PARTS = {x.strip() for x in sys.argv[5].split(',')} if len(sys.argv) > 5 and sys.argv[5] else set()
assert all(re.fullmatch(r'saq\d+|case[12]', x) for x in SKIP_PARTS), SKIP_PARTS
if SKIP_PARTS:
    print('skipped repeat short answers / cases:', sorted(SKIP_PARTS))
    SAQ_NO = [k for k in range(1, len(saqs) + 1) if f'saq{k}' not in SKIP_PARTS]
    saqs = [sm for k, sm in enumerate(saqs, 1) if f'saq{k}' not in SKIP_PARTS]
    if CASES:
        CASES = [c for c in CASES if f"case{c[0][-1]}" not in SKIP_PARTS]
MCQ_IMAGE = {16: '/papers/me/tech3-drungtsho-2020-pulse.png', 17: '/papers/me/tech3-drungtsho-2020-pulse.png'} if year == 2020 else {}
if year == 2019:
    MCQ_IMAGE = {**{n: '/papers/me/tech3-drungtsho-2019-points.png' for n in range(12, 20)},
                 **{n: '/papers/me/tech3-drungtsho-2019-pulse.png' for n in range(21, 24)}}
items = [dict(type='mcq', marks=1, stem=x['stem'], opts=x['opts'], image=MCQ_IMAGE.get(x['n'])) for x in mcqs if x['n'] not in SKIP]
# Founder rule (21 Nov 2026): older-year questions follow the LATEST paper's layout and marks (2025: short answers
# 5 marks each, picked singly; Section B = choose 1 of 2 sets worth 50). So each Section A short answer becomes a
# single 5-mark question, and Section B's long questions become one 50-mark set (passage group, 5 marks per question)
# that a mock can offer as Case I or II. A changed mark is noted in the stem.
NOTE = '\n\n(Marks: {new:g} - set to the latest RCSC layout; the {year} paper gave {old}.)'
def remark(s, old, new):
    return s if old == new else s + NOTE.format(new=new, old=old, year=year)
B_EACH = round(50 / len(longs), 2) if longs else 0
# 2018: short answers 1-4 use figures cropped from the paper; the printed instruction goes above the question
SAQ_FIGURE = {}
if year == 2018:
    SAQ_FIGURE = {1: ('བཀོད་རྒྱ། འོག་གི་དཔེ་རིས་འདི་ དྲི་བ་ཨང་ ༡ གི་དོན་ལུ་ཨིན།', '/papers/me/tech3-drungtsho-2018-chest.png'),
                  2: ('བཀོད་རྒྱ། འོག་གི་དཔེ་རིས་འདི་ དྲི་བ་ཨང་ ༢ ཀྱི་དོན་ལུ་ལག་ལེན་འཐབ་ནི་ཨིན།', '/papers/me/tech3-drungtsho-2018-spine.png'),
                  3: ('བཀོད་རྒྱ། འོག་གི་དཔེ་རིས་འདི་ དྲི་བ་ཨང་ ༣ དང་ ༤ གི་དོན་ལུ་ལག་ལེན་འཐབ་ནི་ཨིན།', '/papers/me/tech3-drungtsho-2018-skull.png'),
                  4: ('བཀོད་རྒྱ། འོག་གི་དཔེ་རིས་འདི་ དྲི་བ་ཨང་ ༣ དང་ ༤ གི་དོན་ལུ་ལག་ལེན་འཐབ་ནི་ཨིན།', '/papers/me/tech3-drungtsho-2018-skull.png')}
for k, (s, m) in zip(SAQ_NO, saqs):
    note, img = SAQ_FIGURE.get(k, (None, None))
    x = dict(type='short_answer', marks=5, stem=remark((note + '\n' + s) if note else s, m, 5))
    if img:
        x['image'] = img
    items.append(x)
if CASES:  # two 50-mark cases, as printed (choose one)
    for grp, its in CASES:
        items += [dict(type='passage', marks=m, stem=st, group=grp, pos=i + 1, image=img) for i, (st, m, img) in enumerate(its)]
elif sum(m for _, m in longs) == 50:  # printed marks already make the 50-mark set: keep them
    items += [dict(type='passage', marks=m, stem=s, group=f'me-technical-3-tradmed{year}-sectionb', pos=i + 1,
                   image=IMAGE.get(f'long{i + 1}')) for i, (s, m) in enumerate(longs)]
else:
    items += [dict(type='passage', marks=B_EACH, stem=remark(s, m, B_EACH), group=f'me-technical-3-tradmed{year}-sectionb', pos=i + 1) for i, (s, m) in enumerate(longs)]

if year == 2018:  # dotted lines (blanks, or a dotted gap after 'ནད་རྟགས་') come out as runs of tsheg / dashes: one '......'
    def blank(v):
        return re.sub(r' +\n', '\n', re.sub(r' {2,}', ' ', re.sub(r'(?<=་)་{2,}|-{3,}', ' ...... ', v))).strip()
    for x in items:
        x['stem'] = blank(x['stem'])
        if x.get('opts'):
            x['opts'] = [blank(o) for o in x['opts']]

paper = "(select id from public.exam_papers where code = 'me-technical-3')"
subject = "(select id from public.subjects where slug = 'subject-specialisation')"
spec = "(select id from public.specialisations where code = 'drungtsho')"
out = [f'-- {BATCH}', 'begin;',
       # Re-running deletes this batch's drafts: do NOT re-run once the Drungtsho has started adding answers.
       f"delete from public.questions where specialisation_id = {spec} and paper_id = {paper} and status = 'draft' and ai_review ->> 'batch' = {q(BATCH)};",
       ]
# The current layout for this specialisation is written by load_tradmed_2025_images.py (latest paper); this loader
# must not overwrite it.
review = {'verdict': 'needs_expert', 'issues': ['Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing.'],
          'batch': BATCH, 'source': SOURCE}
for x in items:
    out.append(f"""with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', {q(x['type'])}, {q(x['stem'])}, '[]'::jsonb, {subject}, {paper}, 'standard', {x['marks']}, {round(60 if x['type'] == 'mcq' else x['marks'] * 108)},
    'historical_official', 'draft', {q(json.dumps(review, ensure_ascii=False))}::jsonb, {q(x.get('group'))}, {x.get('pos') or 'null'}, {spec}, {q(x.get('image'))})
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, {year} from nq)""")
    if x['type'] == 'mcq':
        vals = ', '.join(f"({q('ABCD'[i])}, {q(o)}, false, {i + 1})" for i, o in enumerate(x['opts']))
        out.append(f"insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values {vals}) as v(label, body, ok, pos);")
    else:
        vals = ', '.join(f"({q(l)}, {q(d)}, {mx}, {i + 1})" for i, (l, d, mx) in enumerate(rubric(x['marks'])))
        out.append(f"insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values {vals}) as v(l, d, m, p);")
out.append('commit;')
open(out_path, 'w').write('\n'.join(out) + '\n')
print('->', out_path)
