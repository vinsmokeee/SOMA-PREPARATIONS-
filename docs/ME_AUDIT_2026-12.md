# ME question bank: quality audit (December 2026)

Audit of every Main Examination (ME) question in the Merit Guide bank, published and unpublished, including every question used by the 10 fresh mocks of each paper. Audit date: 6 December 2026.

Full per-question list: [`docs/me-audit-2026-12/findings.csv`](me-audit-2026-12/findings.csv) (one row for every question that is not plain "correct", with the finding, the evidence and whether a fix was applied). The scripts and working files are in `scripts/me/session-tools/audit/`.

## 1. Summary

| | Questions | of which published |
|---|---:|---:|
| Total questions audited | 38,368 | 7,168 |
| Correct (no problem found) | 36,657 | 6,881 |
| Confirmed errors | 342 | 59 |
| Potential errors needing verification | 527 | 140 |
| Duplicates / near-duplicates | 254 | 57 |
| Needs a subject expert (answer could not be settled) | 313 | 29 |
| Picture questions (figure not visible to the auditor; answer not checked) | 275 | 2 |

**Questions requiring human review: 1,149** = 527 potential errors + 313 expert-decision items + 275 picture questions + 34 confirmed errors that could not be corrected safely without the original paper or an expert (listed in section 4).

Status of the bank: awaiting_review 30,116, published 7,168, draft 899, ai_generated 185. Origin: 22,634 questions transcribed from real RCSC papers and 15,526 AI-written questions, plus 208 current-affairs questions.

## 2. How the audit was done

1. **Automatic checks on every question** (`autocheck.py`, `neardup.py`): every MCQ has exactly one correct option; options are not empty or repeated; marks add up (key points against the question's marks); arithmetic in explanations; exact and near-duplicate stems (word-shingle similarity) inside each paper and specialisation; text from the paper's page header or the next question glued into an option; doubled marks labels; floating-point glitches such as `3.5000000000000004`; "All/None of the above" options that are not last.
2. **Expert review of every question, one by one**: the bank was split into 143 chunks of about 270 questions (the last one holds the 208 current-affairs questions) (grouped by paper and subject, shared case texts kept together). Each chunk was read in full by a reviewer agent working as a subject examiner against a fixed brief (`brief.md`): factual accuracy, answer key, calculations, wording, grammar and spelling, Dzongkha spelling (checked against the DDC Dzongkha-English Dictionary 2013 and The Grammar of Dzongkha 2019), model answers and marking schemes, syllabus fit, and agreement between stem, options, key and explanation. AI-written content was not assumed to be correct. Facts specific to Bhutan were checked on the web (official sources first: laws, RCSC, ministries, BBS, Ramsar, WHO, IEC). Each reviewer gave one verdict per question with the evidence.
3. **Verification by the lead auditor**: every proposed correction was checked against the live database text before use; disputed answer-key changes were re-checked against sources (section 5). Where the evidence was not conclusive the item was marked for human review instead of being changed.
4. **Mocks**: the mocks are drawn live from the same bank by paper blueprint, so auditing every question covers every question of all 10 fresh mocks of every paper. The blueprints (sections, counts, marks) were compared with the latest RCSC papers (section 7).

## 3. Confirmed errors by kind

A question can have more than one kind.

| Kind | Confirmed errors | Potential errors | Expert review |
|---|---:|---:|---:|
| Key/options/explanation disagree | 131 | 104 | 24 |
| Grammar and spelling | 106 | 64 | 1 |
| Transcription from the paper (glued text, lost symbols, typos) | 60 | 95 | 3 |
| Model answer | 46 | 65 | 96 |
| Factual accuracy | 41 | 90 | 77 |
| Marking scheme / marks | 25 | 26 | 6 |
| Wrong or missing answer key | 21 | 16 | 138 |
| Dzongkha spelling and grammar | 18 | 19 | 8 |
| Calculation | 18 | 9 | 1 |
| Ambiguous or badly worded | 17 | 173 | 5 |
| Duplicate | 1 | 0 | 0 |
| Outside the ME syllabus | 0 | 5 | 0 |

### By paper

| Paper | Audited | Correct | Errors | Potential | Duplicates | Expert review | Pictures |
|---|---:|---:|---:|---:|---:|---:|---:|
| me-bed-1 | 586 | 530 | 12 | 21 | 5 | 18 | 0 |
| me-bed-2 | 541 | 526 | 10 | 4 | 1 | 0 | 0 |
| me-bed-3 | 1,001 | 971 | 16 | 10 | 2 | 2 | 0 |
| me-dzongkha-1 | 434 | 409 | 6 | 14 | 4 | 1 | 0 |
| me-dzongkha-2 | 299 | 287 | 3 | 7 | 2 | 0 | 0 |
| me-dzongkha-3 | 184 | 151 | 6 | 16 | 0 | 11 | 0 |
| me-general-1 | 174 | 137 | 14 | 21 | 0 | 2 | 0 |
| me-general-2 | 676 | 634 | 6 | 14 | 15 | 7 | 0 |
| me-general-3 | 248 | 238 | 1 | 7 | 0 | 2 | 0 |
| me-technical-1 | 463 | 416 | 16 | 28 | 0 | 3 | 0 |
| me-technical-2 | 7,207 | 6,880 | 50 | 104 | 91 | 81 | 1 |
| me-technical-3 | 26,555 | 25,478 | 202 | 281 | 134 | 186 | 274 |

## 4. Problems found across many questions

- **"All of the above" / "None of the above" not in the last place** (835 questions). After the papers were loaded the stored option order was changed, so in many questions "All of the above" sits at A or B, before the options it refers to. Fix: reworded to "All of these" / "None of these" (same meaning, reads correctly in any position); 790 options changed. The other 44 already read "All of these" / "None of these" (fine in any position) or say "Both the above" in a four-option question; those few are listed for an editor.
- **Options that name other options by letter** ("Both (a) and (c)", "Option c fails..."). The reorder broke these letters in several questions and in explanations. Fixed wherever the intended options were clear from the content; listed for review otherwise.
- **Text glued into options** from the paper's page header or from the next question's instruction (for example "Helium SECTION C: Physics"). Removed.
- **Doubled marks labels** in stems: "(4 marks) (4 marks)" (49 stems). Removed the repeat.
- **Floating-point glitch**: one shared case text printed "3.5000000000000004%" in 4 questions. Changed to 3.5%.
- **Dzongkha marks breakdown after rescaling**: some Dzongkha items say "(6x0.5=3)" in the stem while the question is worth 4 marks. Not changed (the paper's marks must be confirmed); listed for review.
- **Out-of-date names and facts** in AI-written explanations: BAFRA became BFDA in 2023 (32 questions mention BAFRA, many are historical papers where the old name is correct); IUCN status changes; India has been the most populous country since 2023. Clear cases fixed; the rest listed.
- **Traditional Medicine (Sowa Rigpa)**: many MCQs from the historical papers have no answer key or a "best guess" key. These need the Drungtsho and are listed as expert review.
- **24 published questions still carry internal notes** such as "(to be confirmed)" or "Claude: check" in the explanation or marking scheme. They are listed for an editor.
- **Picture questions**: 275 questions depend on a figure the auditor could not see, so their keys were not checked.

### Confirmed errors that were not corrected (34)

These are real errors, but the correct text could not be confirmed without the original paper or an expert, so nothing was changed:

| Question | Status | Paper / subject | Problem |
|---|---|---|---|
| `1f401184-53ce-4be1-a6c4-68d87fa6bbdf` | awaiting_review | me-bed-1  | Task asks for lines of 9 syllables, but two lines of the model verse have only 8 syllables. |
| `854c6fba-d871-4070-9477-c9ac1513162d` | awaiting_review | me-bed-1  | The question asks for two examples with the secondary suffix ད (ད་དྲག), but both model examples (བསྒྲུབས, ལྷགས) use the secondary suffix ས. |
| `e3c62a59-4dbc-4ddc-9cf0-a2ccee01a75e` | awaiting_review | me-dzongkha-3  | Model answer and key points are a generic English template (definitions and classifications from Kavyadarsha, identifying ornaments in quoted verses). They do not fit this question, which asks for two praise shlokas to a |
| `f3508477-a252-4e87-89b8-23eef5df9dda` | awaiting_review | me-general-1  | AI question on transitive/intransitive verbs is badly built: the key gives forms not among the offered options (༣ 'བྲིས' for options བྲི/འབྲི; ༥ 'བགོས' for options བགོ/འགོ), and several pairs are not transitive/intransit |
| `a25a7202-389a-4c0e-9a63-a0c2ba9e1d26` | awaiting_review | me-technical-1  | Stem still says (6x0.5=3) and the key point says 0.5 per word, but the question and key point are worth 4 marks; 6 x 0.5 = 3, not 4. |
| `b5a3173d-7458-4c35-8a26-18fb7912f60d` | published | me-technical-1  | Stem says (6x0.5=3) and the key point awards 0.5 per word, but the question/key point total is 4 marks; 6 x 0.5 = 3. |
| `be5d0a7d-88c9-4a72-8799-3a9a16ef42af` | awaiting_review | me-technical-1  | Key point asks for three points at 1 mark each (རེ་ལུ་ ༡) but awards 4 marks; 3 x 1 = 3. |
| `ccde1217-e833-4482-a81b-7c8f9cd324b1` | awaiting_review | me-technical-1  | Stem says (6x0.5=3) and key point gives 0.5 per word, but total is set to 4 marks; 6 x 0.5 = 3. |
| `dc1b4a92-e8cc-4623-8945-d7714d699b77` | awaiting_review | me-technical-1  | Stem says (6x0.5=3) and key point gives 0.5 per word, but total is set to 4 marks; 6 x 0.5 = 3. Also the passage the words must be found in is not stored with the question. |
| `dff4ed23-3c3c-412b-ad94-2417923c39c7` | awaiting_review | me-technical-1  | Stem says (6x0.5=3) and key point gives 0.5 per word, but total is set to 4 marks; 6 x 0.5 = 3. |
| `e644b3ab-fe23-40e1-931d-d467118f5ea9` | published | me-technical-1  | Stem says (4x0.5=2) and key point gives 0.5 each, but the question/key point total is 3 marks; 4 x 0.5 = 2. |
| `f435928b-38f8-45d0-9ee4-31015f5776ba` | published | me-technical-1  | Stem says (6x0.5=3) and key point gives 0.5 per word, but total is set to 4 marks; 6 x 0.5 = 3. |
| `f9ff8dc4-509a-4212-93e7-c4e2e43561d0` | awaiting_review | me-technical-1  | Stem says (6x0.5=3) and key point gives 0.5 per word, but total is set to 4 marks; 6 x 0.5 = 3. |
| `9e0357bf-972f-4df3-9025-5c093168e654` | awaiting_review | me-technical-2  | Option C reads 'both (b) and (c)', which refers to itself; the option order/labels are broken (original order probably differed). Key D is still the correct answer. |
| `c00b61cb-8812-4366-9fff-ce105de705c8` | awaiting_review | me-technical-2  | Option A reads '(a) and (b)', which refers to itself; option order/labels are broken. Key C is still correct. |
| `49b4a7e4-53d1-43a5-8bec-38dd28a313a9` | published | me-technical-2  | Greek letters (alpha/beta) were lost in transcription: options read '(1-)' and 'is .', so the options are unreadable and the key cannot be checked (if the last option was 'type II error is beta', it would be correct, not |
| `be377dcb-5c17-43b4-95dc-6d39f6b1293f` | published | me-technical-3 agriculture | Matching question has no lists: the stem does not give items A-D (centres) or 1-4 (mandates), so the question cannot be answered and the key cannot be checked. Lists must be restored from the paper (or a figure attached) |
| `a866049e-a1d6-46ea-b1e2-353ea38fdeff` | published | me-technical-3 beautification-officer | Options A and D are identical ('US $ 70 - 80 billion'), so one option is a transcription error; check the original paper for the intended fourth option. The key (US$50-60 billion) also needs a source, because market-rese |
| `ab0875b7-d353-434d-b182-f2519a205dae` | published | me-technical-3 clinical-counselling | Stem contains both part a) screening tools (5 marks) and part b) psychoeducation plan (5 marks), but the item is worth 5 marks and the model answer and key points cover only part b); part a) is unanswered |
| `8f07c00c-383b-41ca-82ac-7a5b51f006e7` | draft | me-technical-3 drungtsho | Placeholder item, not a question: stem says question 6 is missing, options are 'Option A-D' and no key. Must not be served to students. |
| `9e9dc3ce-7054-43f5-99b4-ff89fe7d7e67` | draft | me-technical-3 drungtsho | Explanation treats ཨན་སྟོང as the crown point, but ཨན་སྟོང is the suprasternal hollow (other items in this chunk, e.g. 85eb834d and 7befa1e8, use it so). Key rests on this mistake; golden-needle point must be set by a Dr |
| `3f96cccc-f588-4b58-abce-43abfb098ca5` | published | me-technical-3 environmental-science | Three options are not statements of the Polluter Pays Principle: A (precautionary principle), B (uniformity of environmental protection) and D (cooperation) are separate NEPA 2007 principles; only C describes polluter pa |
| `68e0f3ca-ea7d-43e6-8e4c-f312a43fbecf` | awaiting_review | me-technical-3 environmental-science | Options 'A and B only' (option A) and 'A, B, and C' (option C) refer to option letters that no longer match their contents (option A refers to itself), so they are meaningless in this order. Key D is correct, but the let |
| `5686346a-6304-4580-b670-117a9ae2b466` | awaiting_review | me-technical-3 food-and-nutrition | Model answer and key point say protein/carb/fat are close to the 18:55:27 prescription, but the plan gives protein 12% of energy (48 g vs 76 g prescribed, 63%), carbohydrate 62%, fat 21%; protein is well short |
| `5c41aba7-e928-4dec-a7d1-f108ed1177fc` | awaiting_review | me-technical-3 food-and-nutrition | Model answer concludes the plan stays close to targets, but energy is only 1558 kcal = 74% of 2100 kcal (deficit ~540 kcal); for a CKD patient where energy must stay adequate this is inadequate and should be flagged for  |
| `2613b3d0-f92e-428a-b576-7ac99f6348cb` | awaiting_review | me-technical-3 law | Keyed option A reads 'Both (a) and (b)' but is itself in position A; the intended pair (research/quasi-management functions and peacekeeping support) are now options B and D, so the letter references no longer match the  |
| `90ebda50-5a38-439b-a45a-d46f6274147a` | awaiting_review | me-technical-3 library-science | First word of the stem is misspelt 'escribe' (missing D). |
| `9d4ade70-548a-47bd-9627-d5be9b469124` | awaiting_review | me-technical-3 library-science | In DDC the 'rule of application' means classing a work on interrelated subjects with the subject acted upon, not 'with the subject it is most about rather than its parts'; the keyed option's gloss is wrong and the stem's |
| `afcf67ba-38b4-476f-9159-daf69b3337cf` | awaiting_review | me-technical-3 library-science | First word of the stem is misspelt 'escribe' (missing D). |
| `3c857bfa-eae6-405a-b5c2-16fbe357aa4e` | awaiting_review | me-technical-3 mechatronic-engineering | Stem is incomplete: it refers to 'the same load and gearbox' but gives no load speed or gear ratio, so 4000 rpm cannot be worked out from the question (the explanation assumes 1000 rpm and a 4:1 ratio that are not stated |
| `4f7fee92-bf39-4de0-95bf-24dc21a6feb0` | awaiting_review | me-technical-3 mechatronic-engineering | A+ B+ A- B- has no overlapping (opposing) signals: a1 commands B+ (not A-) and b1 commands A-, so with double-solenoid 5/2 valves it runs directly. The model answer's claim that 'a1 stays on while A has to retract' and t |
| `ce2a23ba-5ff6-4033-8fa5-952edbc0114f` | awaiting_review | me-technical-3 mechatronic-engineering | Stem says 'the same robot' but gives no wheel speeds; standalone question lacks data (depends on another item, vr=0.6, vl=0.4). |
| `3ad58d94-785a-490d-bd2d-15b9194e59a0` | draft | me-technical-3 microbiology | Options A and D are both 'IgG', so two options are identical and both correct; option D was probably a different class (e.g. IgM) in the paper. |
| `7f85aed1-4262-467e-96c1-9a2c84111d7f` | draft | me-technical-3 microbiology | Options A and D are identical ('Fluorescence microscope'); one distractor was mistranscribed (perhaps 'Phase contrast microscope' or 'Electron microscope'). Key C (dark field) is correct. |

## 5. Answer keys changed

Each change was checked against a source before it was applied.

| Question | Status | Old key → new key | Reason and source |
|---|---|---|---|
| `de7ab8b3-3001-44fd-a044-b2683a892f6a` | awaiting_review | C → A | Dzongkha: པད་མ ends in an open syllable, so the agent marker is གིས (Grammar of Dzongkha p.103, p.169). |
| `af7fdefa-aaa1-464d-aa59-9c856fc63720` | awaiting_review | B → A | India has been the most populous country since 2023 (UN DESA World Population Prospects). |
| `e7523216-c37a-4db0-8031-6c0fafbdd15e` | awaiting_review | D → C | A large fin with weak dihedral makes the spiral mode less stable (spiral divergence); standard flight-dynamics result. |
| `b22777d7-3402-4784-bbf2-e05f01d46ba2` | awaiting_review | B → A | IEC 60601-1:2005 earth leakage limit for Class I equipment, normal condition, is 5 mA (the 0.5 mA figure is the older edition). |
| `79de8fa6-20e2-413a-a2d0-bacb03dc2731` | awaiting_review | D → C | SALT triage: a patient who passes all four checks (obeys commands, pulse, no respiratory distress, bleeding controlled) is Delayed; Expectant is only for patients who fail a check (Lerner et al., 2008). |
| `81538ba5-cfcc-4f48-acb0-b12a8f5d4160` | awaiting_review | A → B | Glasgow Coma Scale: eyes to pain 2 + inappropriate words 3 + withdraws from pain 4 = 9. |
| `0fb86a79-9de5-40bf-9d18-25c1835a0b21` | published | D (True) → B (False) | Bhutan has no enacted Spatial Planning Act; the Spatial Planning Bill is still a draft (BBS: bbs.bt, "MoWHS asked to revisit the Spatial Planning Bill"; "MoWHS to present the Spatial Planning Bill during the winter session"). |

## 6. Duplicates

254 questions are exact or near copies of another question in the same paper and subject (the other question's id is in the `duplicate_of` column of the CSV). 57 of them are published. Following the rules, **no duplicate was deleted**: repeats of real RCSC questions are kept as appearances, and an editor should decide whether to retire the AI-written copies.

## 7. Mock layout and format (RCSC)

- Every paper has 10 fresh mocks (checked with `mock_gap.sql`; result in section 9).
- The blueprints follow the latest RCSC paper of each kind. Points for an editor, not changed (changing the exam structure was outside this audit):
  - Technical Paper I blueprint totals 105 marks, exactly as printed on the 2025 RCSC paper.
  - Traditional Medicine Technical Paper II totals 97 marks.
  - A few blueprint sections ask for questions of a mark value the pool barely has: B.Ed Paper I (5 vs 10 marks), General Paper II case parts (10 vs 40), Traditional Medicine descriptive (3 questions at 4 marks), EMR (10 vs 20). The mocks still build, but these sections draw from a small pool.

## 8. What an editor or expert should look at first

1. The confirmed errors in section 4 that were not corrected (most are published).
2. The 140 published potential errors (CSV: status = published, verdict = potential).
3. Traditional Medicine items marked review (Drungtsho).
4. Bhutan law and regulation facts marked review (the auditor could not confirm the current rule).
5. Picture questions (verdict = img).

## 9. Corrections applied and integrity checks

Applied to the live database on 6 December 2026: **1,149 changes to 1,098 questions** (803 awaiting_review, 280 published, 12 draft, 3 ai_generated).

| What changed | Changes |
|---|---:|
| option text | 865 |
| stem | 92 |
| explanation | 83 |
| model answer | 74 |
| key points | 28 |
| key | 7 |

| Where the change came from | Changes |
|---|---:|
| All/None of the above reworded | 790 |
| reviewer finding, checked | 353 |
| doubled marks label / 3.5% glitch | 6 |

How it was done (safe and reversible):
- Only text replacements, answer-key flags and marking schemes were updated. **No question, option, student answer, mark or history was deleted, and every question ID and link stays the same.** No status was changed (nothing was published or unpublished), and the website's design, code and database structure were not touched.
- Each change replaced the exact old text only where that text was still there, so nothing could be overwritten by mistake. A full test run (rolled back) came first: all changes applied cleanly.
- The database's own audit trail recorded the old value of every change, so any change can be undone. The question version number went up on every changed question.
- The full list of changes, with old and new text, is in [`me-audit-2026-12/fixes_applied.json`](me-audit-2026-12/fixes_applied.json).

Integrity checks after the changes:
- Every changed question still exists, has a stem, and every changed MCQ has exactly one correct option and all its options.
- Fresh mocks (`mock_gap.sql`): every paper and subject still has at least 10 fresh mocks, and nothing is missing.
- Speed check (`perf/health.sql`, warm run): pages are within limits, except the training plan (603 ms, limit 600; known since round 2 and on the launch checklist).
- Database size: **489 MB** (free plan limit 500 MB). Updates leave old row copies that the database reuses, so it should not grow much further. The audit log alone is 280 MB. **Supabase Pro is needed now**, before any more content is added.
- Lint, type checks, unit tests, database tests and the website build ran in the GitHub check on the pull request (no website code changed).
