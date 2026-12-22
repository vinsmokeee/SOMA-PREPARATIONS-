"""Apply checked MCQ corrections to the live database.

Usage: python3 load_mcq_fixes.py <out/bNNN.json> <in/bNNN.json>

Only rows whose verdict is not "ok" are written. Every write is validated first:
the id must exist and be an ME mcq, a new key must name an existing option label,
new options must keep the same labels, and exactly one option stays correct.
Marks, status, question type and student history are never touched.
"""
import json, re, subprocess, sys, time

RUN = '/tmp/run.py'
TODAY = '2026-12-22'
VERDICTS = {'ok', 'key_wrong', 'option_wrong', 'stem_wrong', 'explanation_wrong', 'flag'}


def q(s):
    return "'" + s.replace("'", "''") + "'"


def sql(statement, tries=4):
    """Run one statement and return its rows.

    The database occasionally answers with an error string instead of a row
    list. That used to reach the caller as a str and crash the verification
    below *after* the update had already been applied, leaving the batch
    unverified. So a non-list answer is treated as a transient failure and
    retried; only if it never becomes a list do we stop.
    """
    last = None
    for attempt in range(tries):
        p = subprocess.run(['python3', RUN, statement], capture_output=True, text=True)
        if p.returncode:
            last = 'exit %d: %s' % (p.returncode, p.stderr[-300:])
        else:
            if not p.stdout.strip():
                return []
            try:
                rows = json.loads(p.stdout)
            except ValueError as e:
                last = 'bad JSON: %s: %s' % (e, p.stdout[-300:])
            else:
                if isinstance(rows, list):
                    return rows
                last = 'not a row list: %r' % (rows,)
        time.sleep(2 * (attempt + 1))
    raise SystemExit('SQL FAILED after %d tries: %s' % (tries, last))


def main(out_path, in_path):
    out = json.load(open(out_path))
    inp = {r['id']: r for r in json.load(open(in_path))}
    assert set(r['id'] for r in out) == set(inp), 'id mismatch with the input batch'

    changes = []
    for r in out:
        assert r['verdict'] in VERDICTS, (r['id'], r['verdict'])
        src = inp[r['id']]
        labels = [o['label'] for o in src['opts']]
        for field in ('new_stem', 'new_explanation'):
            if r.get(field):
                assert not re.search(r"\*\*[A-Za-z]|(^|\n)#{1,6} ", r[field]), (r['id'], field)
        if r.get('new_key'):
            assert r['new_key'] in labels, (r['id'], 'key not an option label')
        if r.get('new_options'):
            assert [o['label'] for o in r['new_options']] == labels, (r['id'], 'option labels changed')
            assert all(str(o.get('body', '')).strip() for o in r['new_options']), (r['id'], 'empty option')
        if r['verdict'] != 'ok':
            changes.append(r)

    if not changes:
        print('no changes')
        return

    for r in changes:
        src = inp[r['id']]
        qid = r['id']
        sets = []
        if r.get('new_stem'):
            sets.append('stem = ' + q(r['new_stem']))
        if r.get('new_explanation'):
            sets.append('explanation = ' + q(r['new_explanation']))
        review = {'checked': TODAY, 'verdict': r['verdict'], 'confidence': r.get('confidence', ''),
                  'note': (r.get('note') or '')[:900]}
        sets.append("ai_review = coalesce(ai_review, '{}'::jsonb) || jsonb_build_object('mcq_check', "
                    + q(json.dumps(review, ensure_ascii=False)) + '::jsonb)')
        stmts = ['update questions set ' + ', '.join(sets) + ' where id = ' + q(qid)
                 + " and question_type = 'mcq' and stage::text = 'ME'"]
        if r.get('new_options'):
            for o in r['new_options']:
                old = next(x for x in src['opts'] if x['label'] == o['label'])
                if str(o['body']).strip() != str(old['body']).strip():
                    stmts.append('update question_options set body = ' + q(o['body'])
                                 + ' where question_id = ' + q(qid) + ' and label = ' + q(o['label']))
        if r.get('new_key'):
            stmts.append('update question_options set is_correct = (label = ' + q(r['new_key'])
                         + ') where question_id = ' + q(qid))
        sql('; '.join(stmts))

        # verify: exactly one correct option, and it is the intended one.
        #
        # Only a write that touched the options or the key can break which
        # option is correct. When this row only stamped ai_review (a 'flag'
        # with nothing to change) a bad key count was already there before we
        # ran, so aborting would block every other question in the batch for a
        # fault we did not cause. Report it and carry on instead.
        chk = sql('select label, is_correct from question_options where question_id = ' + q(qid))
        keys = [c['label'] for c in chk if c['is_correct']]
        touched_options = bool(r.get('new_options') or r.get('new_key'))
        if touched_options:
            assert len(keys) == 1, (qid, 'key count', keys)
            if r.get('new_key'):
                assert keys[0] == r['new_key'], (qid, 'key not applied', keys)
        elif len(keys) != 1:
            print('WARNING pre-existing key count %d on %s (not caused by this load)'
                  % (len(keys), qid))

    print('changed %d of %d' % (len(changes), len(out)))


if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2])
