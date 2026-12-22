"""Apply finished Dzongkha MCQ batches, one SQL call per batch (the one-row loader hit the API rate limit).
Run from anywhere; reads /tmp/dzmcq/{in,out}. Same writes and checks as ../load_mcq_fixes.py."""
import json, os, re, subprocess, sys, time
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))
from load_mcq_fixes import q, sql, TODAY, VERDICTS

os.chdir('/tmp/dzmcq')
T = re.compile('[\u0F00-\u0FFF]')
def mostly_dz(t):
    t = t or ''
    dz = len(re.findall('[\u0F00-\u0FFF]', t)); la = len(re.findall('[A-Za-z]', t))
    return dz > la
done = set(open('done.txt').read().split()) if os.path.exists('done.txt') else set()
for f in sorted(os.listdir('out')):
    b = f[:-5]
    if b in done:
        continue
    if time.time() - os.path.getmtime('out/' + f) < 30:
        print(b, 'still being written'); continue
    try:
        out = json.load(open('out/' + f)); inp = {r['id']: r for r in json.load(open('in/' + f))}
        assert set(r['id'] for r in out) == set(inp), 'id mismatch'
        stmts, bad = [], []
        for r in out:
            s = inp[r['id']]; qid = r['id']
            labels = [o['label'] for o in s['opts']]
            assert r['verdict'] in VERDICTS, (qid, r['verdict'])
            if r.get('new_stem') and (not T.search(r['new_stem']) or s['has_figure']):
                bad.append((qid, 'stem'))
            for k in ('new_stem', 'new_explanation'):
                if r.get(k) and re.search(r"\*\*[A-Za-z]|(^|\n)#{1,6} ", r[k]):
                    bad.append((qid, 'markdown'))
            if r.get('new_options'):
                if [o['label'] for o in r['new_options']] != labels or any(not str(o['body']).strip() for o in r['new_options']):
                    bad.append((qid, 'options'))
                elif any(T.search(o['body']) and not T.search(n['body']) for o, n in zip(s['opts'], r['new_options'])):
                    bad.append((qid, 'option lost Dzongkha'))
            if r.get('new_key') and r['new_key'] not in labels:
                bad.append((qid, 'key'))
            if r.get('new_explanation') and mostly_dz(s['explanation']) and not T.search(r['new_explanation']):
                bad.append((qid, 'explanation language'))
            if r['verdict'] == 'ok':
                continue
            sets = []
            if r.get('new_stem'): sets.append('stem = ' + q(r['new_stem']))
            if r.get('new_explanation'): sets.append('explanation = ' + q(r['new_explanation']))
            review = {'checked': TODAY, 'verdict': r['verdict'], 'confidence': r.get('confidence', ''), 'note': (r.get('note') or '')[:900]}
            sets.append("ai_review = coalesce(ai_review, '{}'::jsonb) || jsonb_build_object('mcq_check', " + q(json.dumps(review, ensure_ascii=False)) + '::jsonb)')
            stmts.append('update questions set ' + ', '.join(sets) + ' where id = ' + q(qid) + " and question_type = 'mcq' and stage::text = 'ME'")
            for o in (r.get('new_options') or []):
                old = next(x for x in s['opts'] if x['label'] == o['label'])
                if o['body'].strip() != old['body'].strip():
                    stmts.append('update question_options set body = ' + q(o['body']) + ' where question_id = ' + q(qid) + ' and label = ' + q(o['label']))
            if r.get('new_key'):
                stmts.append('update question_options set is_correct = (label = ' + q(r['new_key']) + ') where question_id = ' + q(qid))
        if bad:
            print(b, 'REJECTED', bad); continue
        if stmts:
            sql('; '.join(stmts))
        ids = ','.join(q(i) for i in inp)
        chk = sql("select question_id, count(*) filter (where is_correct) k, string_agg(label, '') filter (where is_correct) keys "
                  "from question_options where question_id in (%s) group by 1" % ids)
        keys = {c['question_id']: c for c in chk}
        for r in out:
            assert keys[r['id']]['k'] == 1, (r['id'], 'key count', keys[r['id']])
            if r.get('new_key'):
                assert keys[r['id']]['keys'] == r['new_key'], (r['id'], 'key not applied')
    except (Exception, SystemExit) as e:
        print(b, 'LOAD FAILED', str(e)[:300]); continue
    open('done.txt', 'a').write(b + '\n')
    v = {}
    for r in out: v[r['verdict']] = v.get(r['verdict'], 0) + 1
    print(b, ' '.join('%s=%d' % kv for kv in sorted(v.items())), flush=True)
    time.sleep(3)
print('done', len(set(open('done.txt').read().split())), 'of 39')
