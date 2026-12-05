"""Traditional Medicine Technical Paper III of an OLDER year (Dzongkha) as extra DRAFT questions shown as pictures
(same method as load_tradmed_2025_images.py, which stays the only script that writes the layout/blueprint).

Why pictures: the RCSC PDF's Dzongkha fonts (DDC Uchen / Wangdi29 / Tsuig_04, CID without a Unicode map) extract as
digits and punctuation only, so the text cannot be copied, and retyping 14 pages of Uchen risks spelling errors.
Each question is cut out of the page as a picture and shown above a short stem; MCQ options are the letters ཀ ཁ ག ང.
Each case is one tall picture (case heading, story and its five questions, joined across pages) shared by its five
parts, as in 2025.

This script ONLY adds the year's questions (with a question_appearances row for the year) under its own BATCH; it never
deletes or writes paper_blueprint_sections, and never touches the 2025 batch or public/papers/me/tm2025/.

Positions: the question numbers' y (PDF points, from `pdftotext -bbox-layout` and an ink scan of the left margin, because
the font maps no ༢ - numbers like ༢༢ do not extract) are listed per year in LAYOUT and were checked on the page images.

2016 (exam 2 October 2016; US Letter pages 612 x 792): already in the latest layout - Section A Part I 30 MCQ x 1 (pages
2-8), Part II 4 short answers x 5 (page 9), Section B choose Case I (a reading on Arura, the king of medicines - its
history and benefits, pages 9-11, 5 x 10) or Case II (a reading: the legend of the seven medicinal sisters, the
'zil pa' medicines (title as printed: སྤོའི་བུ་མོ་སྨན་བདུན་གྱི་རྟོག་བརྗོད), pages 11-14, 5 x 10). Nothing re-marked. No
figures in the paper.
  2016 run: ... TradMed.pdf 2016 out.sql 12  (MCQ 12 - the bile-disturbance signs verse - repeats the live 2020/2021
  MCQ 'ཆུ་གི་མདོག་དམར་སེར་དྲི་དུགས་...': not loaded, recorded as a 2016 appearance; 29 MCQ + 4 short answers + both cases).

2015 (exam 11 October 2015; US Letter pages 612 x 792): already in the latest layout - Section A Part I 30 MCQ x 1 (pages
2-9; MCQs 12, 19, 23 and 27 run over onto the next page and are joined from two pieces, `mcq_cont`), Part II 4 short
answers x 5 (page 10), Section B choose Case I (a reading on grum bu - growths/tumours - pages 10-12, five questions x 10
as printed: 1.1 + 1.2 = 5 + 5, 3.1 + 3.2 = 7 + 3) or Case II (a reading on stomach disorders, pages 13-15, 5 x 10).
Nothing re-marked. No figures. The PDF text is only partly Unicode (questions 5, 6, 14, 18, 19, 24, 25, 26 and the case
paragraphs do not extract), so all items are pictures.
  2015 run: ... TradMed.pdf 2015 out.sql 10  (MCQ 10 - the bile-disturbance signs verse - repeats the live 2020/2021 MCQ).

2013 (exam 14 October 2013; US Letter pages 612 x 792): already in the latest layout - Section A Part I 30 MCQ x 1 (pages
2-9; MCQs 7, 11 and 20 run over onto the next page and are joined from two pieces, `mcq_cont`), Part II 4 short answers
x 5 (page 10), Section B choose Case I (a patient's case record on a disease treated with Sowa Rigpa medicine and
external therapies, with a medicine-treatment and follow-up record, pages 10-14, 5 questions) or Case II (a reading on
khrag rlung - blood-wind, high blood pressure - pages 15-21, 5 questions). The paper prints no marks per case question,
only 50 for the case, so each question is 10 (as 2025). Nothing re-marked. No figures. Question numbers with ༦ and ༩ do
not extract (only ༽), so those positions were taken from the page images.
  2013 run: ... TradMed.pdf 2013 out.sql <repeats>  (see the repeat check in docs/HANDOVER.md).

2012 (exam 14 October 2012; a SCAN - one 200-dpi JPEG per page, 612 x 844 pt, 9 pages, all present): Section A Part I
30 MCQ x 1 (pages 2-6; options numbered ༡ ༢ ༣ ༤, not ཀ ཁ ག ང - `opt_labels`), Part II 4 short answers x 5 (page 7),
Section B 20 short questions x 5, 'answer any 10' (50 marks, pages 7-9). No case studies, so Section B is re-laid to the
latest layout as two 50-mark sets of 10 questions (questions 1-10 = Case I, 11-20 = Case II, 5 marks each, with a note in
each stem) - as the 2023/2024 Section B lists were stored as one 50-mark passage set. Positions were read from the page
images (an ink scan of each text line, checked by eye); the scan sits further right on odd pages, so each page has its
own (left, right, bottom) in `pages`, every crop 528 pt wide. No figures in the paper.
  2012 run: ... TradMed.pdf 2012 out.sql  (no item repeats a live question - checked against the 2013/2015/2016 pictures and
  the typed 2018-2025 stems; MCQ 16 asks the same fact as the 2013 picture MCQ 2 - the first medicine compounded at the
  first indigenous dispensary - with different options, so it is kept).

2010 (exam 24 November 2010; US Letter pages 612 x 792, 19 pages, all present; text layer in Uchen fonts that extract
only in part): Section A Part I 30 MCQ x 1 (pages 2-10), Part II 4 short answers x 5 (page 11) - as the latest layout.
Section B (pages 12-19) prints two research write-ups ('read the two and answer one', 50 marks): Case I a research proposal
on the diagnostic methods (བརྟག་ཐབས) used in Sowa Rigpa practice (pages 12-16) and Case II a practical (action) research on
teaching the cool/ warm/ neutral nature and the toxic medicines (བསིལ་དྲོད་སྙོམས་པ་བཟི་སྨན) to student physicians (pages
17-19). Each case prints only three questions and no marks per question, so each is re-laid to the latest 50-mark case
as 17 + 17 + 16 marks (`marks` given as a list; noted in each stem). No figures. Question-number positions came from
`pdftotext -bbox-layout` (all 34 extract) and were checked on the page images.
  2010 run: ... TradMed.pdf 2010 out.sql 23  (MCQ 23 - the Instructional Tantra signs of a tumour in the place of bile -
  repeats the live 2013 picture MCQ 25 with a different option set: not loaded, recorded as a 2010 appearance; 29 MCQ + 4
  short answers + both cases. Checked against the 2012/2013/2015/2016 pictures (their answer notes) and the typed
  2018-2025 stems. Short answer 3 (the gates of examination) asks more than the 2016 picture MCQ 2 on the three methods
  of diagnosis, so it is kept.)

Usage: python3 -I scripts/me/load_tradmed_images_year.py <paper.pdf> <year> <out.sql> [repeat MCQ numbers, e.g. 4,8]
         [repeat short answers / whole cases, e.g. saq1,case2]
  writes webp files under public/papers/me/tm<year>/ (repeats left out are not cut).
Answers are written separately (Claude, flagged for a Drungtsho) and applied after loading.
"""
import json
import os
import re
import subprocess
import sys
import tempfile

from PIL import Image

pdf, YEAR, out_path = sys.argv[1], int(sys.argv[2]), sys.argv[3]
SKIP = {int(x) for x in sys.argv[4].split(',')} if len(sys.argv) > 4 and sys.argv[4] else set()
SKIP_PARTS = {x.strip() for x in sys.argv[5].split(',')} if len(sys.argv) > 5 and sys.argv[5] else set()
assert all(re.fullmatch(r'saq\d+|case[12]', x) for x in SKIP_PARTS), SKIP_PARTS
DPI = 150
OUT_DIR = f'public/papers/me/tm{YEAR}'
BATCH = f"ME Paper III (Technical, Traditional Medicine): BCSE {YEAR} - questions as pictures"
SOURCE = {"title": f"BCSE {YEAR} Main Examination, Technical Paper III, Traditional Medicine", "year": YEAR, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TM2010_NOTE = ("\n\n(Layout: the 2010 paper prints three questions for each case and no marks per question; set to the latest "
               "RCSC layout of 50 marks per case as 17 + 17 + 16 marks.)")
TM2012_NOTE = ("\n\n(Layout: the 2012 paper's Section B gave 20 questions of 5 marks and asked for any 10 (50 marks). Set to the "
               "latest RCSC layout as two sets of 10 questions - questions 1-10 are Case I, questions 11-20 are Case II; answer all 10 of the set you choose.)")
RUBRIC = [("Content", "Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.", 12),
          ("Application", "Applies the idea to the case or question with examples or steps.", 5),
          ("Expression", "Clear, organised answer in good Dzongkha.", 3)]

LAYOUT = {
    2010: dict(
        left=104, right=512, bottom=722,
        mcq={1: (2, 239.3), 2: (2, 409.4), 3: (2, 579.5), 4: (3, 71.3), 5: (3, 241.3), 6: (3, 411.5), 7: (3, 581.6),
             8: (4, 71.3), 9: (4, 217.1), 10: (4, 387.2), 11: (4, 557.2), 12: (5, 71.3), 13: (5, 217.1), 14: (5, 362.9),
             15: (5, 533.0), 16: (6, 71.3), 17: (6, 241.3), 18: (6, 411.5), 19: (6, 581.6), 20: (7, 71.3), 21: (7, 241.3),
             22: (7, 484.4), 23: (8, 71.3), 24: (8, 314.3), 25: (8, 508.6), 26: (9, 71.3), 27: (9, 289.9), 28: (9, 533.0),
             29: (10, 71.3), 30: (10, 314.3)},
        saq={1: (11, 95.5), 2: (11, 144.1), 3: (11, 192.7), 4: (11, 241.3)},
        saq_end=(11, 270.0),
        # each case prints three questions without marks: 17 + 17 + 16 = 50 (latest layout: 50 per case)
        cases={1: dict(segments=[(12, 64.0, 722.0), (13, 64.0, 722.0), (14, 64.0, 722.0), (15, 64.0, 722.0), (16, 64.0, 220.0)],
                       qs=[1, 2, 3], marks=[17, 17, 16], note=TM2010_NOTE),
               2: dict(segments=[(17, 64.0, 722.0), (18, 64.0, 722.0), (19, 64.0, 722.0)],
                       qs=[1, 2, 3], marks=[17, 17, 16], note=TM2010_NOTE)},
    ),
    2012: dict(
        # a scan (one 200-dpi JPEG per page, 612 x 844 pt): the text sits further right on odd pages, so each page has
        # its own (left, right, bottom); every crop keeps the same width (528 pt) so pieces join cleanly
        left=50, right=578, bottom=765,
        pages={2: (50, 578, 765), 3: (84, 612, 722), 4: (50, 578, 768), 5: (84, 612, 725), 6: (50, 578, 770),
               7: (84, 612, 725), 8: (50, 578, 770), 9: (84, 612, 722)},
        opt_labels=['༡', '༢', '༣', '༤'],  # the 2012 paper numbers the options 1-4, not ཀ ཁ ག ང
        mcq={1: (2, 208.7), 2: (2, 276.9), 3: (2, 382.5), 4: (2, 515.9), 5: (2, 591.8), 6: (2, 668.1), 7: (3, 74.8),
             8: (3, 156.9), 9: (3, 273.5), 10: (3, 383.4), 11: (3, 501.5), 12: (3, 611.9), 13: (4, 124.2), 14: (4, 234.6),
             15: (4, 344.6), 16: (4, 451.6), 17: (4, 527.9), 18: (4, 607.6), 19: (5, 78.6), 20: (5, 152.6), 21: (5, 251.4),
             22: (5, 381.5), 23: (5, 451.6), 24: (5, 589.4), 25: (6, 130.0), 26: (6, 239.0), 27: (6, 317.7), 28: (6, 397.4),
             29: (6, 507.3), 30: (6, 616.7)},
        saq={1: (7, 169.4), 2: (7, 210.6), 3: (7, 249.5), 4: (7, 287.9)},
        saq_end=(7, 330.0),
        # Section B printed 20 questions x 5, answer any 10: two sets of 10 (questions 1-10, 11-20), 5 marks each
        cases={1: dict(segments=[(7, 498.0, 690.0), (8, 127.0, 440.0)], qs=list(range(1, 11)), marks=5, note=TM2012_NOTE),
               2: dict(segments=[(8, 440.0, 728.0), (9, 74.0, 215.0)], qs=list(range(11, 21)), marks=5, note=TM2012_NOTE)},
    ),
    2016: dict(
        left=62, right=560, bottom=716,
        # MCQ n -> (page, y of the question number)
        mcq={1: (2, 199.5), 2: (2, 423.0), 3: (2, 563.0), 4: (3, 53.0), 5: (3, 193.0), 6: (3, 333.0), 7: (3, 473.0),
             8: (4, 53.0), 9: (4, 193.0), 10: (4, 361.0), 11: (4, 501.0), 12: (5, 53.0), 13: (5, 221.0), 14: (5, 333.0),
             15: (5, 445.0), 16: (5, 585.0), 17: (6, 53.0), 18: (6, 249.0), 19: (6, 417.0), 20: (6, 529.0), 21: (7, 53.0),
             22: (7, 165.0), 23: (7, 277.0), 24: (7, 389.0), 25: (7, 529.0), 26: (8, 53.0), 27: (8, 165.0), 28: (8, 277.0),
             29: (8, 389.0), 30: (8, 529.0)},
        saq={1: (9, 94.0), 2: (9, 162.0), 3: (9, 203.5), 4: (9, 300.5)},
        saq_end=(9, 378.0),
        # each case: picture segments (page, y0, y1) joined top to bottom; the numbers of its five questions
        cases={1: dict(segments=[(9, 451.0, 716.0), (10, 52.0, 716.0), (11, 52.0, 392.0)], qs=[1, 2, 3, 4, 5]),
               2: dict(segments=[(11, 398.0, 716.0), (12, 52.0, 716.0), (13, 52.0, 676.0), (14, 50.0, 300.0)], qs=[1, 2, 3, 4, 5])},
    ),
    2015: dict(
        left=62, right=560, bottom=695.5,
        mcq={1: (2, 158.4), 2: (2, 292.8), 3: (2, 446.4), 4: (2, 581.3), 5: (3, 71.5), 6: (3, 228.5), 7: (3, 362.9),
             8: (3, 519.8), 9: (4, 71.5), 10: (4, 228.5), 11: (4, 408.0), 12: (4, 587.0), 13: (5, 138.7), 14: (5, 295.7),
             15: (5, 468.5), 16: (6, 71.5), 17: (6, 205.9), 18: (6, 385.9), 19: (6, 603.8), 20: (7, 138.7), 21: (7, 273.1),
             22: (7, 409.4), 23: (7, 568.3), 24: (8, 228.5), 25: (8, 362.9), 26: (8, 497.3), 27: (8, 625.4), 28: (9, 138.7),
             29: (9, 295.7), 30: (9, 430.1)},
        # questions that continue on the next page: MCQ n -> further pieces (page, y0, y1)
        mcq_cont={12: [(5, 62.0, 125.0)], 19: [(7, 62.0, 125.0)], 23: [(8, 62.0, 222.0)], 27: [(9, 62.0, 125.0)]},
        saq={1: (10, 116.2), 2: (10, 183.4), 3: (10, 228.5), 4: (10, 295.7)},
        saq_end=(10, 398.0),
        cases={1: dict(segments=[(10, 453.0, 695.5), (11, 62.0, 695.5), (12, 62.0, 568.0)], qs=[1, 2, 3, 4, 5]),
               2: dict(segments=[(13, 62.0, 695.5), (14, 62.0, 568.0), (15, 62.0, 322.0)], qs=[1, 2, 3, 4, 5])},
    ),
    2013: dict(
        left=62, right=560, bottom=720,
        mcq={1: (2, 153.8), 2: (2, 319.6), 3: (2, 532.7), 4: (3, 75.3), 5: (3, 312.1), 6: (3, 454.2), 7: (3, 596.4),
             8: (4, 137.8), 9: (4, 266.2), 10: (4, 503.0), 11: (4, 640.8), 12: (5, 146.4), 13: (5, 312.1), 14: (5, 454.2),
             15: (5, 596.4), 16: (6, 75.3), 17: (6, 217.4), 18: (6, 359.5), 19: (6, 501.5), 20: (6, 643.6), 21: (7, 146.4),
             22: (7, 406.8), 23: (7, 549.0), 24: (8, 75.3), 25: (8, 241.1), 26: (8, 454.2), 27: (9, 75.3), 28: (9, 217.4),
             29: (9, 359.5), 30: (9, 525.3)},
        mcq_cont={7: [(4, 62.0, 125.0)], 11: [(5, 62.0, 130.0)], 20: [(7, 62.0, 125.0)]},
        saq={1: (10, 112.8), 2: (10, 167.3), 3: (10, 194.5), 4: (10, 221.8)},
        saq_end=(10, 270.0),
        cases={1: dict(segments=[(10, 290.0, 720.0), (11, 62.0, 720.0), (12, 62.0, 720.0), (13, 62.0, 720.0), (14, 62.0, 356.0)],
                       qs=[1, 2, 3, 4, 5]),
               2: dict(segments=[(15, 62.0, 720.0), (16, 62.0, 720.0), (17, 62.0, 720.0), (18, 62.0, 720.0), (19, 62.0, 720.0),
                                 (20, 62.0, 720.0), (21, 62.0, 480.0)], qs=[1, 2, 3, 4, 5])},
    ),
}
L = LAYOUT[YEAR]
LEFT, RIGHT, BOTTOM = L['left'], L['right'], L['bottom']
# a scanned paper (2012) shifts left/right between odd and even pages: page -> (left, right, bottom)
PAGE = L.get('pages', {})
OPTS = L.get('opt_labels', ['ཀ', 'ཁ', 'ག', 'ང'])


def q(s):
    return 'null' if s is None else "'" + str(s).replace("'", "''") + "'"


tmp = tempfile.mkdtemp()
pages = {}


def page_img(p):
    if p not in pages:
        subprocess.run(['pdftoppm', '-f', str(p), '-l', str(p), '-r', str(DPI), '-png', '-singlefile', pdf, f'{tmp}/p{p}'], check=True)
        pages[p] = Image.open(f'{tmp}/p{p}.png').convert('L')
    return pages[p]


def cut(p, y0, y1):
    k = DPI / 72
    left, right, _ = PAGE.get(p, (LEFT, RIGHT, BOTTOM))
    im = page_img(p).crop((int(left * k), int(y0 * k), int(right * k), int(y1 * k)))
    # trim blank rows at the bottom (no empty space or page footer)
    px = im.load()
    bottom = im.height
    while bottom > 10 and all(px[x, bottom - 1] > 235 for x in range(0, im.width, 2)):
        bottom -= 1
    return im.crop((0, 0, im.width, min(im.height, bottom + 12)))


def save(im, name):
    os.makedirs(OUT_DIR, exist_ok=True)
    path = f'{OUT_DIR}/{name}.webp'
    im.save(path, 'WEBP', quality=80)
    return '/' + path.removeprefix('public/')


def end_of(lst, n, page_end):
    p, y = lst[n]
    nxt = lst.get(n + 1)
    return nxt[1] - 6 if nxt and nxt[0] == p else page_end


items = []
mcq, saq = L['mcq'], L['saq']
assert sorted(mcq) == list(range(1, 31)) and sorted(saq) == [1, 2, 3, 4]
for n in sorted(mcq):
    if n in SKIP:
        continue
    p, y = mcq[n]
    im = cut(p, y - 2, end_of(mcq, n, PAGE.get(p, (LEFT, RIGHT, BOTTOM))[2]))
    if n in L.get('mcq_cont', {}):  # the question runs over onto the next page: join the pieces
        pieces = [im] + [cut(cp, y0, y1) for cp, y0, y1 in L['mcq_cont'][n]]
        im = Image.new('L', (pieces[0].width, sum(x.height for x in pieces)), 255)
        yy = 0
        for x in pieces:
            im.paste(x, (0, yy))
            yy += x.height
    img = save(im, f'mcq{n:02d}')
    items.append(dict(type='mcq', marks=1, n=n, image=img, opts=OPTS,
                      stem=f'BCSE {YEAR}, དྲི་བ་ {n} - Read the question and its options in the picture, then choose {OPTS[0]}, {OPTS[1]}, {OPTS[2]} or {OPTS[3]}.'))
for n in sorted(saq):
    if f'saq{n}' in SKIP_PARTS:
        continue
    p, y = saq[n]
    end = end_of(saq, n, L['saq_end'][1])
    img = save(cut(p, y - 2, end), f'saq{n}')
    items.append(dict(type='short_answer', marks=5, n=n, image=img,
                      stem=f'BCSE {YEAR}, short answer question {n} (Section A, 5 marks): read the question in the picture and write your answer.'))
for c, cs in L['cases'].items():
    if f'case{c}' in SKIP_PARTS:
        continue
    parts = [cut(p, y0, y1) for p, y0, y1 in cs['segments']]
    tall = Image.new('L', (parts[0].width, sum(x.height for x in parts)), 255)
    y = 0
    for x in parts:
        tall.paste(x, (0, y))
        y += x.height
    img = save(tall, f'case{c}')
    mks = cs.get('marks', 10)  # marks per question (2012: 10 questions x 5; 2010: a list, 17 + 17 + 16)
    for j, n in enumerate(cs['qs']):
        mk = mks[j] if isinstance(mks, list) else mks
        items.append(dict(type='passage', marks=mk, group=f'me-technical-3-tradmed{YEAR}-case{c}', pos=j + 1, image=img,
                          stem=f'BCSE {YEAR}, Case {"I" * c}, question {n} (choose Case I or Case II; {mk} marks): read the case and question {n} in the picture and write your answer.' + cs.get('note', '')))


def rubric(marks):
    rows = [(l, d, round(mx * marks / 20 * 2) / 2) for l, d, mx in RUBRIC]
    rows = [r for r in rows if r[2] > 0]
    rows[0] = (rows[0][0], rows[0][1], rows[0][2] + marks - sum(r[2] for r in rows))
    return rows


paper = "(select id from public.exam_papers where code = 'me-technical-3')"
subject = "(select id from public.subjects where slug = 'subject-specialisation')"
spec = "(select id from public.specialisations where code = 'drungtsho')"
out = [f'-- {BATCH}', 'begin;',
       # Re-running deletes this batch's drafts: do NOT re-run once answers have been applied or edited.
       f"delete from public.questions where specialisation_id = {spec} and paper_id = {paper} and status = 'draft' and ai_review ->> 'batch' = {q(BATCH)};"]
# No paper_blueprint_sections here: the layout is the latest paper's (load_tradmed_2025_images.py).
review = {'verdict': 'needs_expert', 'issues': ['Question shown as a picture of the RCSC paper (the PDF font cannot be copied as text). A Drungtsho must check the answer before publishing.'],
          'batch': BATCH, 'source': SOURCE}
for x in items:
    out.append(f"""with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', {q(x['type'])}, {q(x['stem'])}, '[]'::jsonb, {subject}, {paper}, 'standard', {x['marks']}, {60 if x['type'] == 'mcq' else x['marks'] * 108},
    'historical_official', 'draft', {q(json.dumps(review, ensure_ascii=False))}::jsonb, {q(x.get('group'))}, {x.get('pos') or 'null'}, {spec}, {q(x['image'])})
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, {YEAR} from nq)""")
    if x['type'] == 'mcq':
        vals = ', '.join(f"({q('ABCD'[i])}, {q(o)}, false, {i + 1})" for i, o in enumerate(x['opts']))
        out.append(f"insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values {vals}) as v(label, body, ok, pos);")
    else:
        vals = ', '.join(f"({q(l)}, {q(d)}, {mx}, {i + 1})" for i, (l, d, mx) in enumerate(rubric(x['marks'])))
        out.append(f"insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values {vals}) as v(l, d, m, p);")
out.append('commit;')
open(out_path, 'w').write('\n'.join(out) + '\n')
n_mcq = sum(x['type'] == 'mcq' for x in items)
n_saq = sum(x['type'] == 'short_answer' for x in items)
print(f'{len(items)} questions ({n_mcq} MCQ, {n_saq} short answers, {len(items) - n_mcq - n_saq} case parts; skipped MCQs {sorted(SKIP)}, parts {sorted(SKIP_PARTS)}) ->', out_path)
