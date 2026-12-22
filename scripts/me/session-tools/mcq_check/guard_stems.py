"""Neutralise stem rewrites on questions whose figure IS attached.

Helpers cannot see images in the export, so some rewrote a stem to "restore" data
that the student already sees in the attached figure. That would make a working
question worse, so any such rewrite is dropped and the stem left as it was.
Safe to re-run: it only ever turns stem_wrong into ok.
"""
import json, glob, subprocess, os

ids = {}
for p in sorted(glob.glob('out/b*.json')):
    try: rows = json.load(open(p))
    except Exception: continue
    for r in rows:
        if r.get('verdict') == 'stem_wrong' and r.get('new_stem'):
            ids.setdefault(r['id'], []).append(p)
if not ids:
    print('no stem rewrites pending'); raise SystemExit

lst = "','".join(ids)
sql = (f"select id::text id from questions where id in ('{lst}') "
       "and image_url is not null and btrim(image_url) <> ''")
out = subprocess.run(['python3','/tmp/run.py',sql], capture_output=True, text=True).stdout
has_image = {r['id'] for r in json.loads(out)}

changed = 0
for qid in has_image:
    for p in set(ids[qid]):
        rows = json.load(open(p))
        for r in rows:
            if r['id'] == qid and r.get('verdict') == 'stem_wrong':
                r['verdict'] = 'ok'; r['new_stem'] = None
                r['note'] = (r.get('note') or '') + ' [coordinator: figure IS attached; stem left unchanged.]'
                changed += 1
        json.dump(rows, open(p,'w'), ensure_ascii=False)
print(f'stem rewrites pending: {len(ids)}; on questions WITH a figure: {len(has_image)}; neutralised: {changed}')
