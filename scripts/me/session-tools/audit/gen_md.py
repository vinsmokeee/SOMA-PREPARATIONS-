import json,sys
from collections import Counter
A='/tmp/audit/'
S=json.load(open(A+'report/stats.json'))
bank={json.loads(l)['id']:json.loads(l) for l in open(A+'bank.jsonl')}
ver=json.load(open(A+'merged.json'))
fx=json.load(open(A+'fix_all.json'))
applied=json.load(open(A+'applied.json')) if len(sys.argv)>1 else None
V=S['verdicts']; P=S['published']; T=S['total']
def n(k): return V.get(k,0)
nonmeta={x['id'] for x in fx if x['src']!='meta'}
err_human=[i for i in ver if ver[i]['v']=='error' and i not in nonmeta]
ca=[i for i in ver if bank[i]['o']=='current_affairs']
L=[]
w=L.append
w("# ME question bank: quality audit (December 2026)\n")
w("Audit of every Main Examination (ME) question in the Merit Guide bank, published and unpublished, including every question used by the 10 fresh mocks of each paper. Audit date: 6 December 2026.\n")
w("Full per-question list: [`docs/me-audit-2026-12/findings.csv`](me-audit-2026-12/findings.csv) (one row for every question that is not plain \"correct\", with the finding, the evidence and whether a fix was applied). The scripts and working files are in `scripts/me/session-tools/audit/`.\n")
w("## 1. Summary\n")
w("| | Questions | of which published |\n|---|---:|---:|")
rows=[('Total questions audited',T,sum(P.values())),
('Correct (no problem found)',n('ok'),P.get('ok',0)),
('Confirmed errors',n('error'),P.get('error',0)),
('Potential errors needing verification',n('potential'),P.get('potential',0)),
('Duplicates / near-duplicates',n('dup'),P.get('dup',0)),
('Needs a subject expert (answer could not be settled)',n('review'),P.get('review',0)),
('Picture questions (figure not visible to the auditor; answer not checked)',n('img'),P.get('img',0))]
for a,b,c in rows: w(f"| {a} | {b:,} | {c:,} |")
w("")
hr=n('review')+n('potential')+n('img')+len(err_human)
w(f"**Questions requiring human review: {hr:,}** = {n('potential'):,} potential errors + {n('review'):,} expert-decision items + {n('img'):,} picture questions + {len(err_human)} confirmed errors that could not be corrected safely without the original paper or an expert (listed in section 4).\n")
w(f"Status of the bank: {', '.join(f'{k} {v:,}' for k,v in sorted(S['status'].items(),key=lambda x:-x[1]))}. Origin: {S['origin'].get('historical_official',0):,} questions transcribed from real RCSC papers and {S['origin'].get('ai_variation',0):,} AI-written questions" + (f", plus {S['origin'].get('current_affairs',0)} current-affairs questions." if S['origin'].get('current_affairs') else ".")+"\n")
w("## 2. How the audit was done\n")
w("1. **Automatic checks on every question** (`autocheck.py`, `neardup.py`): every MCQ has exactly one correct option; options are not empty or repeated; marks add up (key points against the question's marks); arithmetic in explanations; exact and near-duplicate stems (word-shingle similarity) inside each paper and specialisation; text from the paper's page header or the next question glued into an option; doubled marks labels; floating-point glitches such as `3.5000000000000004`; \"All/None of the above\" options that are not last.")
w("2. **Expert review of every question, one by one**: the bank was split into 143 chunks of about 270 questions (the last one holds the 208 current-affairs questions) (grouped by paper and subject, shared case texts kept together). Each chunk was read in full by a reviewer agent working as a subject examiner against a fixed brief (`brief.md`): factual accuracy, answer key, calculations, wording, grammar and spelling, Dzongkha spelling (checked against the DDC Dzongkha-English Dictionary 2013 and The Grammar of Dzongkha 2019), model answers and marking schemes, syllabus fit, and agreement between stem, options, key and explanation. AI-written content was not assumed to be correct. Facts specific to Bhutan were checked on the web (official sources first: laws, RCSC, ministries, BBS, Ramsar, WHO, IEC). Each reviewer gave one verdict per question with the evidence.")
w("3. **Verification by the lead auditor**: every proposed correction was checked against the live database text before use; disputed answer-key changes were re-checked against sources (section 5). Where the evidence was not conclusive the item was marked for human review instead of being changed.")
w("4. **Mocks**: the mocks are drawn live from the same bank by paper blueprint, so auditing every question covers every question of all 10 fresh mocks of every paper. The blueprints (sections, counts, marks) were compared with the latest RCSC papers (section 7).\n")
w("## 3. Confirmed errors by kind\n")
w("A question can have more than one kind.\n")
w("| Kind | Confirmed errors | Potential errors | Expert review |\n|---|---:|---:|---:|")
names={'consistency':'Key/options/explanation disagree','language':'Grammar and spelling','transcription':'Transcription from the paper (glued text, lost symbols, typos)','model_answer':'Model answer','fact':'Factual accuracy','marking':'Marking scheme / marks','key':'Wrong or missing answer key','dzongkha':'Dzongkha spelling and grammar','math':'Calculation','ambiguity':'Ambiguous or badly worded','syllabus':'Outside the ME syllabus','dup':'Duplicate'}
C=S['cats']
for k in sorted(names,key=lambda k:-(C.get('error',{}).get(k,0))):
    w(f"| {names[k]} | {C.get('error',{}).get(k,0)} | {C.get('potential',{}).get(k,0)} | {C.get('review',{}).get(k,0)} |")
w("")
w("### By paper\n")
w("| Paper | Audited | Correct | Errors | Potential | Duplicates | Expert review | Pictures |\n|---|---:|---:|---:|---:|---:|---:|---:|")
for p,c in sorted(S['papers'].items()):
    w(f"| {p} | {sum(c.values()):,} | {c.get('ok',0):,} | {c.get('error',0)} | {c.get('potential',0)} | {c.get('dup',0)} | {c.get('review',0)} | {c.get('img',0)} |")
w("")
w("## 4. Problems found across many questions\n")
meta=sum(1 for x in fx if x['src']=='meta')
w(f"- **\"All of the above\" / \"None of the above\" not in the last place** (835 questions). After the papers were loaded the stored option order was changed, so in many questions \"All of the above\" sits at A or B, before the options it refers to. Fix: reworded to \"All of these\" / \"None of these\" (same meaning, reads correctly in any position); {meta} options changed. The other 44 already read \"All of these\" / \"None of these\" (fine in any position) or say \"Both the above\" in a four-option question; those few are listed for an editor.")
w("- **Options that name other options by letter** (\"Both (a) and (c)\", \"Option c fails...\"). The reorder broke these letters in several questions and in explanations. Fixed wherever the intended options were clear from the content; listed for review otherwise.")
w("- **Text glued into options** from the paper's page header or from the next question's instruction (for example \"Helium SECTION C: Physics\"). Removed.")
w("- **Doubled marks labels** in stems: \"(4 marks) (4 marks)\" (49 stems). Removed the repeat.")
w("- **Floating-point glitch**: one shared case text printed \"3.5000000000000004%\" in 4 questions. Changed to 3.5%.")
w("- **Dzongkha marks breakdown after rescaling**: some Dzongkha items say \"(6x0.5=3)\" in the stem while the question is worth 4 marks. Not changed (the paper's marks must be confirmed); listed for review.")
w("- **Out-of-date names and facts** in AI-written explanations: BAFRA became BFDA in 2023 (32 questions mention BAFRA, many are historical papers where the old name is correct); IUCN status changes; India has been the most populous country since 2023. Clear cases fixed; the rest listed.")
w("- **Traditional Medicine (Sowa Rigpa)**: many MCQs from the historical papers have no answer key or a \"best guess\" key. These need the Drungtsho and are listed as expert review.")
w("- **24 published questions still carry internal notes** such as \"(to be confirmed)\" or \"Claude: check\" in the explanation or marking scheme. They are listed for an editor.")
w("- **Picture questions**: 275 questions depend on a figure the auditor could not see, so their keys were not checked.\n")
w(f"### Confirmed errors that were not corrected ({len(err_human)})\n")
w("These are real errors, but the correct text could not be confirmed without the original paper or an expert, so nothing was changed:\n")
w("| Question | Status | Paper / subject | Problem |\n|---|---|---|---|")
for i in sorted(err_human,key=lambda i:(bank[i]['paper'],bank[i]['spec'] or '')):
    q=bank[i]; w(f"| `{i}` | {q['st']} | {q['paper']} {q['spec'] or ''} | {ver[i].get('note','').replace('|','/')[:220]} |")
w("")
w("## 5. Answer keys changed\n")
w("Each change was checked against a source before it was applied.\n")
w("| Question | Status | Old key → new key | Reason and source |\n|---|---|---|---|")
keys=[('de7ab8b3','C → A','Dzongkha: པད་མ ends in an open syllable, so the agent marker is གིས (Grammar of Dzongkha p.103, p.169).'),
('af7fdefa','B → A','India has been the most populous country since 2023 (UN DESA World Population Prospects).'),
('e7523216','D → C','A large fin with weak dihedral makes the spiral mode less stable (spiral divergence); standard flight-dynamics result.'),
('b22777d7','B → A','IEC 60601-1:2005 earth leakage limit for Class I equipment, normal condition, is 5 mA (the 0.5 mA figure is the older edition).'),
('79de8fa6','D → C','SALT triage: a patient who passes all four checks (obeys commands, pulse, no respiratory distress, bleeding controlled) is Delayed; Expectant is only for patients who fail a check (Lerner et al., 2008).'),
('81538ba5','A → B','Glasgow Coma Scale: eyes to pain 2 + inappropriate words 3 + withdraws from pain 4 = 9.'),
('0fb86a79','D (True) → B (False)','Bhutan has no enacted Spatial Planning Act; the Spatial Planning Bill is still a draft (BBS: bbs.bt, \"MoWHS asked to revisit the Spatial Planning Bill\"; \"MoWHS to present the Spatial Planning Bill during the winter session\").')]
for p,c,r in keys:
    i=[k for k in bank if k.startswith(p)][0]; w(f"| `{i}` | {bank[i]['st']} | {c} | {r} |")
w("")
w("## 6. Duplicates\n")
w(f"{n('dup')} questions are exact or near copies of another question in the same paper and subject (the other question's id is in the `duplicate_of` column of the CSV). {P.get('dup',0)} of them are published. Following the rules, **no duplicate was deleted**: repeats of real RCSC questions are kept as appearances, and an editor should decide whether to retire the AI-written copies.\n")
w("## 7. Mock layout and format (RCSC)\n")
w("- Every paper has 10 fresh mocks (checked with `mock_gap.sql`; result in section 9).")
w("- The blueprints follow the latest RCSC paper of each kind. Points for an editor, not changed (changing the exam structure was outside this audit):")
w("  - Technical Paper I blueprint totals 105 marks, exactly as printed on the 2025 RCSC paper.")
w("  - Traditional Medicine Technical Paper II totals 97 marks.")
w("  - A few blueprint sections ask for questions of a mark value the pool barely has: B.Ed Paper I (5 vs 10 marks), General Paper II case parts (10 vs 40), Traditional Medicine descriptive (3 questions at 4 marks), EMR (10 vs 20). The mocks still build, but these sections draw from a small pool.\n")
w("## 8. What an editor or expert should look at first\n")
w("1. The confirmed errors in section 4 that were not corrected (most are published).")
w(f"2. The {P.get('potential',0)} published potential errors (CSV: status = published, verdict = potential).")
w("3. Traditional Medicine items marked review (Drungtsho).")
w("4. Bhutan law and regulation facts marked review (the auditor could not confirm the current rule).")
w("5. Picture questions (verdict = img).\n")
if applied: 
    w("## 9. Corrections applied and integrity checks\n")
    w(applied['md'])
open(A+'report/ME_AUDIT_2026-12.md','w').write('\n'.join(L))
print(len(L),len(err_human))
