"""Write answers (written by Claude, 1 Dec 2026) into questions that have none (Microbiology, Biotechnology, Traditional
Medicine, PE Dzongkha picture questions). The export may carry an "expert" field (who must check the answer).

usage: apply_answers.py <all.json export> <out_*.json files...> -o <out.sql> [--note "..."]

MCQ item   : {id, ans: 0-3 | null, exp, conf, src, flaw?}   -> marks the option at position `ans` correct, sets explanation
Written    : {id, model, kp:[{point, marks}], conf, src, flaw?} -> model_answer + key_points (marks must add up)
Every changed question: the 'Answers not written by Soma' note is replaced by 'Answer written by Claude (date): the
<subject> expert must check it', with the sources; conf != high, a flaw, or no answer -> flagged (flag_note).
The statuses are not changed (drafts stay drafts; editors verify, the founder publishes). Writes SQL only.
"""
import json, re, sys

args = sys.argv[1:]
out = args[args.index('-o') + 1]
files = [a for i, a in enumerate(args) if a.endswith('.json') and (i == 0 or args[i - 1] != '-o')]
base = {x['id']: x for x in json.load(open(files[0]))}
items = [it for f in files[1:] for it in json.load(open(f))]
lit = lambda s: '$ans$' + s + '$ans$'
sql, problems, n = ['begin;'], [], 0
for it in items:
    q = base.get(it['id'])
    if not q:
        problems.append((it['id'], 'unknown id')); continue
    issues = [i for i in (q['issues'] or []) if 'Answers not written by Soma' not in i]
    expert = q.get('expert') or ('Microbiology' if q['spec'] == 'microbiology' else 'Biotechnology')
    src = it.get('src') or []
    srctxt = ' Sources: ' + '; '.join(str(s) for s in src) if src else ''
    flag = it.get('conf', 'low') != 'high' or bool(it.get('flaw')) or it.get('ans', 0) is None or expert == 'Drungtsho'  # all Sowa Rigpa answers flagged
    note = f"Answer written by Claude (1 Dec 2026, facts checked on the web where noted): the {expert} expert must check it before publishing.{srctxt}"
    if it.get('flaw'):
        note += f" Question problem: {it['flaw']}"
    issues.append(note)
    flag_note = (f"Claude confidence {it.get('conf', 'low')}" + (f"; {it['flaw']}" if it.get('flaw') else '') + '.') if flag else None
    sets = [f"ai_review = jsonb_set(coalesce(ai_review,'{{}}'::jsonb), '{{issues}}', {lit(json.dumps(issues, ensure_ascii=False))}::jsonb)"]
    if flag:
        sets += ['flagged = true', f"flag_note = {lit(flag_note)}"]
    if q['question_type'] == 'mcq':
        opts = sorted(q['opts'], key=lambda o: o['pos'])
        if it.get('ans') is None:
            problems.append((it['id'], 'no answer: ' + str(it.get('flaw')))); sets.append(f"explanation = {lit(it.get('exp', ''))}")
            sql.append(f"update public.questions set {', '.join(sets)} where id = '{q['id']}';"); continue
        if not 0 <= it['ans'] < len(opts) or not it.get('exp'):
            problems.append((it['id'], 'bad ans/exp')); continue
        sets.append(f"explanation = {lit(it['exp'])}")
        sql.append(f"update public.question_options set is_correct = false where question_id = '{q['id']}';")
        sql.append(f"update public.question_options set is_correct = true where id = '{opts[it['ans']]['id']}';")
    else:
        kp = it.get('kp') or []
        total = round(sum(float(k['marks']) for k in kp), 2)
        if not it.get('model') or abs(total - float(q['marks'])) > 0.01:
            problems.append((it['id'], f"kp marks {total} != {q['marks']} or no model")); continue
        sets.append(f"model_answer = {lit(it['model'])}")
        sets.append(f"key_points = {lit(json.dumps([{'point': k['point'], 'marks': float(k['marks'])} for k in kp], ensure_ascii=False))}::jsonb")
    sql.append(f"update public.questions set {', '.join(sets)} where id = '{q['id']}';")
    n += 1
sql.append('commit;')
open(out, 'w', encoding='utf-8').write('\n'.join(sql) + '\n')
print(n, 'questions answered;', len(problems), 'problems')
for p in problems:
    print('  PROBLEM', p)
