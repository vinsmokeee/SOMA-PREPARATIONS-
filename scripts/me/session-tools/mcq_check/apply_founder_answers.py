import json, subprocess, time, sys

def q(s):
    return "'" + str(s).replace("'", "''") + "'"

def sql(stmt, tries=4):
    for a in range(tries):
        p = subprocess.run(['python3', '/tmp/run.py', stmt], capture_output=True, text=True)
        if not p.returncode:
            if not p.stdout.strip():
                return []
            try:
                rows = json.loads(p.stdout)
            except ValueError:
                pass
            else:
                if isinstance(rows, list):
                    return rows
        time.sleep(2 * (a + 1))
    raise SystemExit('SQL FAILED: ' + (p.stdout or p.stderr)[-300:])

def full_id(prefix):
    r = sql("select id from questions where id::text like " + q(prefix + '%'))
    assert len(r) == 1, (prefix, r)
    return r[0]['id']

NOTE = ('Answer confirmed by the founder on 22 Dec 2026, in reply to the list of '
        'questions whose answer could not be settled from public sources.')

# (prefix, new_key or None if the founder confirmed the existing key, new explanation or None)
CHANGES = [
 ('773c88e8', 'A', "Bhutan controls the outside colour of buildings so that new construction stays in keeping with traditional architecture. The permitted shades are set by the Department of Human Settlement, which issues the national building colour code. A Dzongkhag or a Thromde applies and enforces that code in its own area rather than deciding the colours itself, and the Department of Culture looks after heritage sites and the traditional arts, not the colour of ordinary buildings."),
 ('86e4dc3c', 'C', "A Yenlag Thromde is the satellite town of a Dzongkhag: smaller than a Dzongkhag Thromde and administered through the Dzongkhag or Gewog administration rather than by its own elected Thrompon. In Trashigang the Dzongkhag Thromde is Samkhar and the Yenlag Thromde is Rangjung, in Shongpu Gewog. Kanglung is best known as the seat of Sherubtse College, Khaling for its institutes, and Yonphula for the airport, but none of those three is the Dzongkhag's Yenlag Thromde."),
 ('cbdb3d52', 'B', "Cadastral mapping records the boundaries of every land parcel, so it needs one coordinate framework that is consistent for the whole country. Bhutan's cadastre is held on the national grid projection, which keeps all parcels in a single system that joins up across Dzongkhag boundaries. A separate local grid for each Dzongkhag keeps distortion small inside that Dzongkhag but the parcels do not fit together across boundaries; UTM splits Bhutan between two zones; and a plane projection ignores the curvature of the earth, so it is usable only over very small areas."),
 ('0172ad2f', 'A', "Primary industry means work that takes products straight from nature: farming, livestock, forestry, fishing and mining. Under the National Land Use Plan an area counts as urban when less than 25 percent of its people work in primary industry, because a mostly farming population means the settlement is still rural. The two options that say 'more than' reverse the test, and 50 percent is too loose a threshold to tell a town from a village."),
 ('070dd7bc', 'B', "Population density here is counted in persons per hectare (pph). Under the Spatial Planning Standards 2017 a density of 80 to 300 pph falls in the low band. The band a site falls in matters because each one carries its own requirements for plot size, road width, open space and services, so the band decides what may be built before any design work starts."),
 ('fbf5b9ff', 'C', "A mezzanine is an intermediate floor built between two main floors, covering only part of the floor below so the space stays open. The plinth area is the built-up area of the floor measured at plinth level. Under the Bhutan Building Regulation the area of a mezzanine floor shall not exceed 25 percent of the plinth area. The cap is what keeps a mezzanine a partial floor: allow much more and it becomes a full extra storey in all but name, taking light, ventilation and escape room from the floor below."),
]
CONFIRMED = ['47ee460c', 'c3e86c19', '10de96d9', 'd38ebb83', 'bfcc68ac',
             '3378028d', '719fb45f', '50335f4c', 'a438b490', '3bd4030e']

def stamp(verdict, extra=''):
    return ("ai_review = coalesce(ai_review, '{}'::jsonb) || jsonb_build_object('mcq_check', "
            + q(json.dumps({'checked': '2026-12-22', 'verdict': verdict, 'confidence': 'high',
                            'note': (NOTE + ' ' + extra).strip()}, ensure_ascii=False)) + '::jsonb)')

for prefix, newkey, expl in CHANGES:
    qid = full_id(prefix)
    before = sql("select label from question_options where question_id = " + q(qid) + " and is_correct")
    old = before[0]['label'] if before else '?'
    sql("update questions set explanation = " + q(expl) + ', '
        + stamp('key_wrong', 'Key moved from %s to %s.' % (old, newkey))
        + " where id = " + q(qid) + " and question_type = 'mcq' and stage::text = 'ME'")
    sql("update question_options set is_correct = (label = " + q(newkey) + ") where question_id = " + q(qid))
    chk = sql("select label, is_correct from question_options where question_id = " + q(qid))
    keys = [c['label'] for c in chk if c['is_correct']]
    assert keys == [newkey], (prefix, 'key not applied', keys)
    print('CHANGED %s  %s -> %s  (verified)' % (prefix, old, newkey))

for prefix in CONFIRMED:
    qid = full_id(prefix)
    sql("update questions set " + stamp('ok', 'Existing key confirmed, unchanged.')
        + " where id = " + q(qid) + " and question_type = 'mcq' and stage::text = 'ME'")
    chk = sql("select label, is_correct from question_options where question_id = " + q(qid))
    keys = [c['label'] for c in chk if c['is_correct']]
    assert len(keys) == 1, (prefix, 'key count', keys)
    print('CONFIRMED %s  key %s unchanged (verified)' % (prefix, keys[0]))
