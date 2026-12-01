"""Dzongkha corrections found by checking the bank against the founder's DDC dictionary and The Grammar of Dzongkha
(1 Dec 2026, docs/DZONGKHA_REFERENCE.md). Writes SQL that updates only the changed fields.

usage: apply_fixes.py <bank.json> <out.sql> <changes.json>

Rules: every replacement below was judged one by one in context. Questions that TEST Dzongkha language (spelling,
particles, honorifics, opposites, synonyms, word usage, grammar) keep their stems and wrong options untouched, because
those may show wrong forms on purpose; only their explanations, model answers, key points and correct options change.
"""
import json, re, sys

TIB = 'ཀ-ྼ'
LANG_TOPICS = {'Grammar and spelling', 'Particles (ཚིག་ཕྲད)', 'Word usage', 'Vocabulary', 'Honorific words (ཞེ་ས)',
               'Opposites (འགལ་མིང)', 'Synonyms', 'Antonyms', 'Grammar MCQ', 'Grammar', 'Language and spelling',
               'Grammar in use', 'Verb tenses'}

# (old, new, reason) - plain substring replacements
SUBS = [
    # letters added or dropped by the RCSC fonts (Traditional Medicine papers and others copied from RCSC PDFs)
    ('ལྕྨེ', 'ལྕེ', 'extra stacked MA (tongue)'),
    ('འགྲྲོ', 'འགྲོ', 'doubled RA-subscript'),
    ('གྲྲོས', 'གྲོས', 'doubled RA-subscript'),
    ('བཟྱི', 'བཟི', 'extra YA-subscript'),
    ('ཐྱིག', 'ཐིག', 'extra YA-subscript'),
    ('མཐྱིལ', 'མཐིལ', 'extra YA-subscript'),
    ('འཐྱིབས', 'འཐིབས', 'extra YA-subscript'),
    ('ཐྱིམ་ཕུག', 'ཐིམ་ཕུག', 'extra YA-subscript'),
    ('ཟྱིང', 'ཟིང', 'extra YA-subscript'),
    ('ཁྱབྱ', 'ཁྱབ', 'extra YA-subscript'),
    ('ཉིན་བསར', 'ཉིན་བསྟར', 'dropped TA (DDC dictionary: ཉིན་བསྟར)'),
    ('འཕལ་', 'འཕྲལ་', 'dropped RA-subscript (immediately)'),
    ('ལོངས་སོད', 'ལོངས་སྤྱོད', 'dropped PA+YA'),
    ('སོད་ལམ', 'སྤྱོད་ལམ', 'dropped PA+YA'),
    ('དབངས', 'དབྱངས', 'dropped YA-subscript (vowel / melody)'),
    ('ཐུབ་བསན', 'ཐུབ་བསྟན', 'dropped TA'),
    ('བོ་གྲོས', 'བློ་གྲོས', 'dropped LA-subscript'),
    ('བོ་བསན', 'བོ་བསྟན', 'dropped TA'),
    ('པ་བསན', 'པ་བསྟན', 'dropped TA'),
    ('བརམས', 'བརྩམས', 'dropped TSA (composed)'),
    ('ཁ་པར་ཁེར', 'ཁ་པར་ཁྱེར', 'dropped YA-subscript (carry)'),
    ('བྱིན་གྱིས་རོབས', 'བྱིན་གྱིས་རློབས', 'dropped LA'),
    ('བདག་གིས་བཟོག་པར', 'བདག་གིས་བཟློག་པར', 'dropped LA'),
    ('སྡེ་སྤ་བཀོང', 'སྡེ་སྤ་བཀྲོང', 'dropped RA-subscript'),
    ('སོད་ཆེན་རིམ་གྱིས', 'སྣོད་ཆེན་རིམ་གྱིས', 'dropped NA (vessel)'),
    ('ལྡནམ་འབད་ སོད་ཚུགས', 'ལྡནམ་འབད་ སྡོད་ཚུགས', 'dropped DA (live)'),
    ('དུས་ཕོགས་གསུམ', 'དུས་ཕྱོགས་གསུམ', 'dropped YA-subscript'),
    ('དཔྱེ་ཅིག', 'དཔེ་ཅིག', 'extra YA-subscript'),
    ('གནས་སངས', 'གནས་སྟངས', 'dropped TA'),
    ('ཚིས་པ་དྲུག', 'ཚིགས་པ་དྲུག', 'dropped GA (vertebra)'),
    ('རྩི་ཡི་བཙུད་མར', 'རྩི་ཡི་བཅུད་མར', 'wrong letter (essence)'),
    ('དཔེ་སྤྲུན', 'དཔེ་སྐྲུན', 'wrong letter (publication)'),
    ('གད་རྙིགས', 'གད་སྙིགས', 'wrong letter (garbage: སྙིགས, DDC dictionary ཕྱགས་སྙིགས)'),
    # missing tsheg between syllables
    ('ཧཡེ', 'ཧ་ཡེ', 'missing tsheg'),
    ('རྡོརྗེ', 'རྡོ་རྗེ', 'missing tsheg'),
    ('ཐབསཨིན', 'ཐབས་ཨིན', 'missing tsheg'),
    ('རྟགསཨིན', 'རྟགས་ཨིན', 'missing tsheg'),
    ('བཅསཀྱི', 'བཅས་ཀྱི', 'missing tsheg'),
    ('སྦེཡོདཔ', 'སྦེ་ཡོདཔ', 'missing tsheg'),
    ('ཞིགསྐྱེལ', 'ཞིག་སྐྱེལ', 'missing tsheg'),
    ('གཅིགཉེར', 'གཅིག་ཉེར', 'missing tsheg'),
    ('མཚམསདང', 'མཚམས་དང', 'missing tsheg'),
    ('རྣམསབཀོད', 'རྣམས་བཀོད', 'missing tsheg'),
    ('ནུགགཉིས', 'ནུག། གཉིས', 'missing shad'),
    ('ཚུགསས་', 'ཚུགས་', 'doubled SA'),
    # Claude's own notes: Lopen is written སློབ་དཔོན
    ('ལོ་པོན', 'སློབ་དཔོན', 'spelling of Lopen'),
    # genitive / ergative endings (Grammar of Dzongkha p. 103 and p. 169)
    ('གཞི་སྒྱུར་ཀྱི', 'གཞི་སྒྱུར་གྱི', 'after ར: གྱི'),
    ('ལྟ་སྐོར་ཀྱི', 'ལྟ་སྐོར་གྱི', 'after ར: གྱི'),
    ('པ་ཊེལ་གིས', 'པ་ཊེལ་གྱིས', 'after ལ: གྱིས'),
    ('མེ་ལོང་ནང་གྱི', 'མེ་ལོང་ནང་གི', 'after ང: གི'),
    ('གཤམ་འཁོད་གི', 'གཤམ་འཁོད་ཀྱི', 'after ད: ཀྱི'),
    ('ཚེ་རྣམ་ཀྱིས', 'ཚེ་རྣམ་གྱིས', 'after མ: གྱིས'),
    ('གངས་ཐིག་ཀྱི', 'གངས་ཐིག་གི', 'after ག: གི'),
    ('གར་ནག་གྱི་མིང་གྱི', 'གར་ནག་གི་མིང་གི', 'after ག, ང: གི'),
    ('བཏང་གྱི་མིང', 'བཏང་གི་མིང', 'after ང: གི'),
    ('ཆ་ཁྱབ་གིས', 'ཆ་ཁྱབ་ཀྱིས', 'after བ: ཀྱིས'),
    ('གཙོ་འཛིན་གིས', 'གཙོ་འཛིན་གྱིས', 'after ན: གྱིས'),
    ('ངན་སོང་གྱི', 'ངན་སོང་གི', 'after ང: གི'),
    ('བྱ་ཚིག་ཀྱི', 'བྱ་ཚིག་གི', 'after ག: གི'),
]
# per question: (question id, field or option id, old, new, reason)
SPECIFIC = [
    ('31eac3d6-eb71-4426-9940-7cb17b0ad6f9', 'opt', 'སོལ་ཇ', 'གསོལ་ཇ', 'honorific of tea is གསོལ་ཇ (DDC dictionary p. 1052)'),
    ('31eac3d6-eb71-4426-9940-7cb17b0ad6f9', 'explanation', 'the honorific word for tea is སོལ་ཇ.',
     'the honorific word for tea is གསོལ་ཇ (DDC Dzongkha-English Dictionary, p. 1052).', 'honorific of tea'),
]
SPECIFIC += [
    ('33378039-df18-492a-af4c-23fa7a07b344', 'opt', 'ཛུལ', 'འཛུལ', 'enter is spelt འཛུལ (DDC dictionary: འཛུལ, opposite འཐོན)'),
    ('33378039-df18-492a-af4c-23fa7a07b344', 'explanation', 'is ཛུལ (go in)', 'is འཛུལ (go in) (DDC Dzongkha-English Dictionary)', 'enter'),
    ('3d2cc8fc-8016-4b1c-a986-3ffa544f9509', 'stem', 'ཕྱིས་ཕྱགས', 'ཕྱགས་སྙིགས', 'garbage is ཕྱགས་སྙིགས (DDC dictionary)'),
    ('3d2cc8fc-8016-4b1c-a986-3ffa544f9509', 'explanation', 'ཕྱིས་ཕྱགས', 'ཕྱགས་སྙིགས', 'garbage'),
    ('96668daa-ed36-42a3-b449-ca434e2abf22', 'opt', 'དཔའ་བཅན', 'དཔའ་རྩལ་པ', 'DDC dictionary: དཔའ་རྩལ་པ = hero, brave warrior'),
    ('96668daa-ed36-42a3-b449-ca434e2abf22', 'explanation', '“དཔའ་བཅན” have the same meaning.', '“དཔའ་རྩལ་པ” have the same meaning (DDC Dzongkha-English Dictionary).', 'hero'),
    ('ff5a604c-4f22-4047-b57e-1d7a9782f22a', 'opt', 'ཤོག་ལྷེ', 'ཤོག་ལེབ', 'page is ཤོག་ལེབ (DDC dictionary)'),
    ('ff5a604c-4f22-4047-b57e-1d7a9782f22a', 'explanation', '“ཤོག་ལྷེ” have the same meaning.', '“ཤོག་ལེབ” have the same meaning (DDC Dzongkha-English Dictionary).', 'page'),
]
SHAD = re.compile(f'([{TIB}])་(།)')  # tsheg before shad is written only after ང


def fix_text(t, allow_shad=True):
    notes = []
    for old, new, why in SUBS:
        if old in t:
            n = t.count(old)
            t = t.replace(old, new)
            notes.append(f'{old} -> {new} x{n} ({why})')
    if allow_shad:
        t2 = SHAD.sub(lambda m: m.group(0) if m.group(1) == 'ང' else m.group(1) + m.group(2), t)
        if t2 != t:
            notes.append('tsheg before shad removed')
            t = t2
    return t, notes


rows = json.load(open(sys.argv[1], encoding='utf-8'))
sql, changes = ['begin;'], []


def lit(s):
    tag = '$dz$'
    assert tag not in s
    return f'{tag}{s}{tag}'


for x in rows:
    lang = (x.get('topic') or '') in LANG_TOPICS
    qset, notes = {}, []
    for f in ('stem', 'explanation', 'model_answer', 'alternative_answers'):
        t = x.get(f)
        if not t:
            continue
        if lang and f == 'stem':
            nt, nn = t, []
            for qid, fld, old, new, why in SPECIFIC:
                if qid == x['id'] and fld == 'stem' and old in nt:
                    nt = nt.replace(old, new); nn.append(f'{old} -> {new} ({why})')
            if nt != t:
                qset[f] = nt; notes += [f'{f}: {n}' for n in nn]
            continue
        nt, nn = fix_text(t)
        for qid, fld, old, new, why in SPECIFIC:
            if qid == x['id'] and fld == f and old in nt:
                nt = nt.replace(old, new); nn.append(f'{old} -> {new} ({why})')
        if nt != t:
            qset[f] = nt; notes += [f'{f}: {n}' for n in nn]
    if x.get('key_points'):
        kp = json.dumps(x['key_points'], ensure_ascii=False)
        nkp, nn = fix_text(kp)
        if nkp != kp:
            qset['key_points'] = nkp; notes += [f'key_points: {n}' for n in nn]
    opt_updates = []
    for o in x.get('opts') or []:
        t = o['body'] or ''
        if lang and not o['ok']:
            continue  # wrong options of language questions may be wrong on purpose
        nt, nn = fix_text(t)
        for qid, fld, old, new, why in SPECIFIC:
            if qid == x['id'] and fld == 'opt' and o['ok'] and nt == old:
                nt = new; nn.append(f'{old} -> {new} ({why})')
        if nt != t:
            opt_updates.append((o['id'], nt)); notes += [f'option: {n}' for n in nn]
    if not qset and not opt_updates:
        continue
    if qset:
        sets = ', '.join((f'{k} = {lit(v)}::jsonb' if k == 'key_points' else f'{k} = {lit(v)}') for k, v in qset.items())
        sql.append(f"update public.questions set {sets} where id = '{x['id']}';")
    for oid, body in opt_updates:
        sql.append(f"update public.question_options set body = {lit(body)} where id = '{oid}';")
    changes.append({'id': x['id'], 'status': x['status'], 'batch': x.get('batch'), 'topic': x.get('topic'), 'notes': notes})
sql.append('commit;')
open(sys.argv[2], 'w', encoding='utf-8').write('\n'.join(sql) + '\n')
json.dump(changes, open(sys.argv[3], 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
print(len(changes), 'questions changed;', sum(1 for c in changes if c['status'] == 'published'), 'published')
