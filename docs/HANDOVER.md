# Handover — read this first in a new conversation

Last updated: 2026-12-02. This note lets a new Claude session continue the work
without the previous chat. Keep it up to date at the end of every working session.

## Start here next session (updated 29 Nov 2026, renamed to Merit Guide)

- **Staying fast over time (1 Dec 2026):** test `supabase/tests/99_perf_guard.sql` (RLS must use `(select ...)`; every FK of a student-growth table needs an index), migration 20261231003000 (15 indexes, live), `scripts/me/session-tools/perf/health.sql` (limits + baselines), weekly scheduled check (Mondays 03:17 UTC, push notification; replaces the size-only check) and "Keep it fast" rules in CLAUDE.md. See `docs/PERFORMANCE_AUDIT.md` section 9. Query statistics were reset on 1 Dec 2026 (old top-query history saved in `scripts/me/session-tools/loadtest/results/`).

- **NEXT: Technical Paper III 2018 (founder's screenshot of the RCSC 2018 list, 2 Dec 2026): 30 papers, 27 loadable.** Not on Merit Guide (founder to decide): Audiology and Speech Language Pathology, Occupational Therapy, Pharmacy. Plan (about 10 per round, work without asking, one merge link per round): R1 Agriculture, Animal Science, Architecture, Biomedical, Dental Surgery, Electrical, Environmental Science, Food Technology (= Food Science), Forestry, Geology; R2 Horticulture, ICT, Law, MBBS, Mechanical, Medical Laboratory Technology, Mining, Nursing, Nutrition and Dietetics, Veterinary Science; R3 Urban Planning, Traditional Medicine (questions + Claude answers, flagged), Radiology, Public Health, Physiotherapy, Optometry, Biotechnology (questions only; Claude may write answers, flagged). Same flow as 2019 (`/tmp/.../t3_2019c/BRIEF.md` pattern: brief for helpers, repeats checked with `repchk.sql`, `localload.sh`, `liveload.sh`, audit, health check). Editors' e-mails come only after all questions are loaded (founder, 2 Dec 2026).
- **Older years of ALL papers (founder, 2 Dec 2026: "all subjects and entries have papers till 2010; some are missing from the RCSC website itself").** Bank today: General I-III and Technical I from 2019, Dzongkha category from 2020 (Paper III from 2021), B.Ed from 2021, Technical II 2010-2025 (partly), Technical III 2025-2015 (2015 round 1 done, 2017 does not exist on RCSC, 2014 follows 2015 on the RCSC page). After Technical Paper III 2015 (rounds 2-3) and 2014..2010: ask the founder for screenshots of the RCSC lists for the older years of General I-III, Technical I, Technical II, Dzongkha category and B.Ed, load what exists, skip what the RCSC site lacks (missing-papers rule), then the 15-fresh-mock writing.

- **Technical Paper III 2015, round 1 loaded (2 Dec 2026, drafts, 10 papers, 468 parts + 28 repeat appearances; exam 11 Oct 2015).** Agriculture (49; 5 repeats; 1 MCQ replaced; cases split into marked parts), Animal Science (58; 2025 Animal Science layout - SAQ x 6 with 2 new, cases regrouped into 4 long answers; 3 repeats; 12 MCQs replaced - unconfirmable/outdated Bhutan facts), Architecture (43; 2 repeats; 10 MCQs replaced (unconfirmable Bhutanese terms); 3 figures), Biomedical (44; 3 case repeats, cases re-marked to 50; 7 MCQs replaced; figure), Biotechnology (35 via `load_questions_only.py` year 2015; MCQ 30 repeat; **all 35 answered** `answers_biotech_2015_2026_12_02.sql`, low-confidence MCQs 10 and 22 flagged (MCQ 22 key out of date - wheat genome 2018); Case I Q3 table missing in the RCSC paper - NCERT data added with a note), Civil (48; Case 1 c) repeat of 2025; 4 MCQs replaced; 4 figures; design assumptions flagged), Dentistry (49; 3 repeats; 6 MCQs replaced incl. outdated MVP prophylaxis), Electrical (66; no repeats; 3 MCQs replaced incl. 2015 tariff; 3 figures; street-light mounting height 6 m assumed), ECE (37; 5 repeats of 2019; 5 MCQs replaced; 2 figures), Environment Science (39; 5 repeats; 2 MCQs replaced; Cartagena date fixed). Repeats `supabase/data/me_technical3_repeats_2015_r1.sql` (28 patterns). **Speed fix:** the health check showed the editor-desk counts (`desk_counts`, founder/editors only) at ~800 ms average because row security was evaluated per question; migration `20261231003400_desk_counts_fast.sql` makes it check the desk once (`my_desks()`) and count as owner -> 2-28 ms per desk; test `99_editor_desks.sql` extended (student gets no counts); applied live and recorded in schema_migrations. Audit: only the 2 known leftovers; health all OK; database 338 MB. **Next 2015:** round 2 (Forestry, Geology, Horticulture, IT 3 Years, IT 4 Years, Law, MBBS, Mechanical, MLT, Nursing), round 3 (Nutrition, Public Health, Radio Technology, Statistics, Traditional Medicine, Urban Planning, Veterinary Science).

- **NEXT: Technical Paper III 2015 (founder's screenshot, 2 Dec 2026): 29 papers, 27 loadable.** Skipped (not on Merit Guide): Pharmacy, MBBS+Sp. in Comprehensive General Medicine. IT 3 Years and IT 4 Years both go under the `ict` specialisation (the `ict-3-years`/`ict-4-years` codes have no Paper III questions or pattern). Radio Technology = Radiology; Environment Science = Environmental Science. Plan: R1 Agriculture, Animal Science, Architecture, Biotechnology, Biomedical, Civil, Dentistry, Electrical & Electronics, Electronics & Communications, Environment Science; R2 Forestry, Geology, Horticulture, IT 3 Years, IT 4 Years, Law, MBBS, Mechanical, Medical Lab Technology, Nursing; R3 Nutrition & Dietetics, Public Health, Radio Technology, Statistics, Traditional Medicine, Urban Planning, Veterinary Science. BCSE 2014 follows on the RCSC page.

- **Technical Paper III 2016 COMPLETE - round 3 loaded (2 Dec 2026, drafts, 3 papers, 125 parts + 8 repeat appearances).** Statistics (45; the PDF is a scanned image - typed from page images, all values legible; MCQ 29 replaced (sign test options all about ranks); Case 2 split into 5 working steps; t-table figure), Urban Planning (37; 6 repeats; 9 MCQs replaced (out-of-date Bhutan Building Rules 2002, road classes, unconfirmable facts); Paro LAP layout figure; new MCQs N1/N5 flagged by `supabase/data/flags_urban_2016_2026_12_02.sql`), Traditional Medicine (43 picture questions: the PDF's Dzongkha font has no Unicode map, so each question is a picture in `public/papers/me/tm2016/` via new `scripts/me/load_tradmed_images_year.py` (older years as extra drafts, never touches the 2025 blueprint); MCQ 12 repeat (tags both live copies); **answers written** `answers_tm_2016_2026_12_02.sql`, 35 of 43 - MCQs 16/20/21/22/23/26/27/30 left for the Drungtsho, short answer 4 and Case II Q5 only partly answered; all flagged). **2016 totals:** 23 papers, 1,052 parts, 108 repeat appearances. Repeats `supabase/data/me_technical3_repeats_2016_r3.sql`. Audit: only the 2 known leftovers; health OK; database 335 MB. **Next:** BCSE 2015 list (founder sends screenshots), then older years; missing-subjects decision; the 15-fresh-mock writing.

- **Technical Paper III 2016, round 2 loaded (2 Dec 2026, drafts, 10 papers, 486 parts + 65 repeat appearances).** ICT (46; no repeats; 3 MCQs replaced - incl. undefined-behaviour C printf), Law (63; 4 repeats; 7 MCQs replaced - out-of-date WIPO/UNEP heads, wrong Roosevelt attribution, CRC ratifications; UDHR year fixed; Case I contract/estoppel FLAGGED), MBBS (61; 5 repeats; 3 MCQs replaced; Lente/Ultralente insulin question updated to current insulins), MLT (28 only - all 4 short answers and Case II (= 2025 Case II, 5 rows) repeat; Case I re-marked 10/8/8/10/7/7; 6 MCQs replaced; smear figure), Mechanical (44; 5 repeats; 4 MCQs replaced incl. soap-bubble key; stress-concentration figure and tables), Nursing (55; 2 repeats; 7 MCQs replaced; sublingual nifedipine noted as outdated), Nutrition (47; cases halved to 25; 8 MCQs replaced - survey figures not matching NNS/BMIS), OT Technology (47; real operation-theatre paper; 27 MCQs only - not padded to 50; 2 capnogram figures; 3 repeats), Physiotherapy (51; 12 repeats of 2022; 5 MCQs replaced), Radiology (44; 11 repeats; 4 MCQs replaced; cases re-marked). Repeats `supabase/data/me_technical3_repeats_2016_r2.sql` (60 patterns; MLT Case II = 5 rows, Physio SA 3 = 2 rows). Audit: only the 2 known leftovers; health OK; database 334 MB. **Next 2016:** round 3 (Statistics, Traditional Medicine, Urban Planning).

- **Technical Paper III 2016, round 1 loaded (2 Dec 2026, drafts, 10 papers, 441 parts + 35 repeat appearances; exam 2 Oct 2016).** Agriculture (34; 6 repeats; 8 MCQs replaced - e.g. stem said 4 agro-ecological zones (Bhutan has 6); cases are single 50-mark essays; wheat-flower figure), Animal Science (55; 2025 Animal Science layout - SAQs x 6 with 2 new, cases regrouped into 4 long answers x 20; 5 repeats; 7 MCQs replaced; pedigree figure), Architecture (39; 4 repeats; 8 MCQs replaced (unconfirmable Bhutan building rules, Tourism Council now Department of Tourism); SAQ 4 rabsey labels missing in the paper -> new king-post truss SAQ; 5 figures), Chemistry (45; SAQ 3 repeat; MCQ 29 replaced), Civil (47; no repeats; MCQ 4 replaced; 3 figures; Case 2 Manning n read as 0.011, uplift neglected - FLAGGED), Dentistry = Dental Surgery (57; MCQ 7 repeat; 6 MCQs replaced; cases grouped into 8 questions each), Electrical (52; MCQs re-typed from the PDF; MCQ 15 repeat; 3 MCQs replaced; ladder figure; case assumptions in docstring), Environmental Science (37; 4 repeats; 3 MCQs replaced; Nagoya ratification 2013 confirmed), Geology (36; Case I = live case and 8 more repeats; MCQs 11 and 18 replaced (joint-symbol key unconfirmable); Case II report split 6/6/12/14/12), Horticulture (39; 4 repeats; 4 MCQs replaced - EDP 2010, 16 vs 17 essential elements). Kept real RCSC items where the only similar live item was a Claude-written new MCQ (Electrical MCQ 14, Env Sci MCQ 17, Dental MCQs 8/15). Repeats `supabase/data/me_technical3_repeats_2016_r1.sql` (35 patterns, each exactly 1 live row). Audit: only the 2 known leftovers; health OK (subject check 920 ms cold, OK on re-run); database 332 MB. **Next 2016:** round 2 (ICT, Law, MBBS, MLT, Mechanical, Nursing, Nutrition, OT Technology, Physiotherapy, Radiology), round 3 (Statistics, Traditional Medicine, Urban Planning).

- **NEXT: Technical Paper III 2016 (founder's screenshot, 2 Dec 2026; RCSC has no 2017 papers, and 2015 follows 2016).** 25 papers, 23 loadable. Skipped (not on Merit Guide): Pharmacy, MBBS+Ophthalmology (no ophthalmology specialisation). Plan: R1 Agriculture, Animal Science, Architecture, Chemistry, Civil Engineering, Dentistry (= Dental Surgery), Electrical & Electronics, Environmental Science, Geology, Horticulture; R2 ICT, Law, MBBS, Medical Lab Technology, Mechanical, Nursing, Nutrition & Dietetics, OT Technology (check the paper is Operation Theatre, not Occupational Therapy), Physiotherapy, Radiology; R3 Statistics, Traditional Medicine (questions + answers, flagged), Urban Planning.

- **Technical Paper III 2018 COMPLETE - round 3 loaded (2 Dec 2026, drafts, 7 papers, 323 parts + 57 repeat appearances).** Urban Planning (37; 5 repeats; 3 MCQs replaced incl. MoWHS -> Ministry of Infrastructure and Transport; Thromde criteria SAQ 4 FLAGGED), Radiology (28; heavy repeats - Case II dropped, CSF half moved to a short answer, Case I re-marked 16/14/20), Physiotherapy (60; 10 repeats; cases re-marked to 50; 6 MCQs replaced), Optometry (63; no repeats; 10 MCQs replaced; SAQ 2 abbreviations paired a-e), Public Health (66; no repeats; 12 MCQs replaced; figure `tech3-publichealth-2018-nutrient-table.png`), Traditional Medicine (33: 11 MCQs, 3 short answers re-marked to 5, Case I 13 items, Case II 6 items incl. 33-mark prescription form; 19 MCQs + short answer 4 repeat 2021; figures `tech3-drungtsho-2018-{chest,spine,skull}.png`; `load_drungtsho_questions.py` reads 2018 (FIX_2018, Tibetan-bracket marks), 2019-2022 output byte-identical; **answers written** `supabase/data/answers_tm_2018_2026_12_02.sql`, 32 of 33, MCQ 12 left for the Drungtsho, all flagged), Biotechnology (36, `load_questions_only.py` year 2018, input `scripts/me/session-tools/archive/biotech2018_questions.json`; no repeats; **30 MCQ answers written** (`answers_biotech_2018_2026_12_02.sql`, 4 flagged incl. MCQ 6 where helicase is not an option); the 4 short answers and 2 case answers were then written by the main session at the founder's request (`answers_biotech_2018_written_2026_12_02.sql`; a helper had been stopped by the safety check; the cases are flagged, Case II Q5 Biosafety Act 2015 provisions to check) - all 36 answered). Repeats `supabase/data/me_technical3_repeats_2018_r3.sql` (57 patterns, each exactly 1 live row). Audit: only the 2 known leftovers; health OK; database 330 MB. **2018 totals:** 3 rounds, 23 papers, 966 parts, 190 repeat appearances (4 PDFs sent as 2018 were the 2019 papers). Expert notes: Drungtsho - SAQ 3 skull figure suggests the live answer to "three འདུས་སོ" (crown/navel/sole guess) may be wrong. **Next:** older years (2017/2016 lists - founder sends screenshots), missing subjects decision, then the 15-fresh-mock writing.

- **Technical Paper III 2018, round 2 loaded (2 Dec 2026, drafts, 10 papers, 434 parts + 66 repeat appearances; exam 7 Oct 2018).** Horticulture (42; no repeats; 6 MCQs replaced), ICT (47; no repeats; figure `tech3-ict-2018-tree.png`; 3 MCQs replaced), Law (54; 50-MCQ pattern, 9 repeats, 9 MCQs replaced - out-of-date WIPO/WTO heads, Bhutan relations count; Penal Code s.393-395/430-431 and Marriage Act answers FLAGGED), MBBS (50; no repeats; 3 MCQs replaced; doses flagged), Mechanical (36; 9 repeats; figure `tech3-mechanical-2018-relief-valve.png`; MCQ 17 printed key wrong -> replaced; Case II split 10/15/10/15), MLT (34; Case I = live IQC case, 5 MCQ repeats; 8 MCQs replaced; Case II split 5 x 10), Mining (42; 8 repeats; 10 MCQs replaced - Bhutan facts out of date; one new SAQ; Case I re-marked 12/8/7/9/9), Nursing (49; 6 repeats; 5 MCQs replaced; Case II re-marked), Nutrition (49; 2025 layout - cases halved to 25 each; 6 MCQs replaced), Veterinary (31; 22 repeats incl. 17 MCQs; 2 new SAQs for the 6-question layout; Section B regrouped to 3 x 20; Case II Q2 HS recorded on the live (Claude-written) 2022 SAQ 5). Repeats `supabase/data/me_technical3_repeats_2018_r2.sql` (60 patterns; MLT Case I, Vet SAQ 4 and Case II Q2 cover 3 rows each). Audit: only the 2 known leftovers; health OK (subject check 1,213 ms cold, OK on re-run); database 328 MB. Blocked hosts this round (facts from search snippets only): wipo.int, asianlii.org, judiciary.gov.bt, thebhutanese.bt. **Next 2018:** round 3 (Urban Planning, Traditional Medicine, Radiology, Public Health, Physiotherapy, Optometry, Biotechnology - the founder confirmed the 2018 Biotechnology paper exists).

- **Technical Paper III 2018, round 1 loaded (2 Dec 2026, drafts, 6 papers, 209 parts + 67 repeat appearances).** The founder sent 10 PDFs; Agriculture, Animal Science, Architecture and Biomedical were the 2019 papers again (dated 13 Oct 2019, already loaded) - skipped (missing-papers rule). Loaded: Dental Surgery ("Dentistry"; only 11 parts - almost the whole paper repeats later years, incl. both cases = the 2025 cases; 7 MCQs replaced; figure `tech3-dental-2018-mouth.png`, answer oral lichen planus FLAGGED), Electrical (44; figures `tech3-electrical-2018-{phasor,gate}.png`; 3 MCQs replaced; Case II hydropower assumptions flagged), Environmental Science (38; 3 MCQs replaced), Food Technology = Food Science (46; 2025 Food layout, short answers re-marked to 4 with one new; 4 MCQs replaced), Forestry (34; 8 MCQs replaced incl. Forest Act 1995 -> 2023, Dozam CF year), Geology (36; Case II = live case, dropped; 5 MCQs replaced; Case I split 8/6/16/12/8). Modules `scripts/me/me_technical3_*_2018.py`; repeats `supabase/data/me_technical3_repeats_2018_r1.sql` (51 patterns; the two Dentistry case patterns cover all questions of the 2025 cases, 7 + 11 rows). Audit: only the 2 known leftovers; health OK (subject check 866 ms cold, 195 ms re-run); database 325 MB. **Next 2018:** round 2 (Horticulture, ICT, Law, MBBS, Mechanical, MLT, Mining, Nursing, Nutrition, Veterinary), round 3 (Urban, Traditional Medicine, Radiology, Public Health, Physiotherapy, Optometry, Biotechnology).

- **Missing papers rule (founder, 2 Dec 2026): "If papers are not there, leave it. We have older years. You just work on what's there."** If RCSC has no real paper for a year/subject (e.g. the 2018 Agriculture, Animal Science, Architecture and Biomedical files the founder sent were the 2019 papers again, dated 13 Oct 2019), do not ask for them again: skip, note it here, and carry on with what exists. 2018 round 1 therefore = Dental, Electrical, Environmental Science, Food Technology, Forestry, Geology (6 papers).
- **PE fresh mocks (2 Dec 2026):** 4 sections x 25 MCQ per 100-question mock. Published now: Dzongkha 156, Data Interpretation 175, English 191, Aptitude 196 -> 6 fresh mocks per student. If all PE MCQs are published (Aptitude 830, English 829, Dzongkha 829, Data Interpretation 815) -> 32 fresh mocks.

- **Technical Paper III 2019 COMPLETE - round 3 loaded (2 Dec 2026, drafts, 10 papers, 439 parts + 69 repeat appearances).** MLT (31; 9 MCQs replaced - no/two right options; figure `tech3-mlt-2019-lj-chart.png`), Radiology (28; Case I mostly repeats - Q4 moved to Part II, Case II re-marked to 50), Nursing (46; 7 MCQs replaced), Physiotherapy (66; Case I lab table `tech3-physio-2019-labs.png`; 7 MCQs replaced), Nutrition (42; 2025 layout, cases re-marked to 25 each; 5 MCQs replaced incl. out-of-date protein restriction and ATP values), Public Health (67; 6 MCQs replaced - unconfirmable Bhutan plan figures), Mining (47; map `tech3-mining-2019-map.png`; 8 MCQs replaced, one new SAQ, Case II re-marked), Statistics (47; figures `tech3-statistics-2019-{boxplot,iq-histogram}.png`; all keys checked by calculation), Urban Planning (38; 9 MCQs replaced), Traditional Medicine (27: 21 MCQs + Case I; 9 MCQs, all 4 short answers and Case II = 2022 Case II are repeats; figures `tech3-drungtsho-2019-{points,pulse}.png`, form reuses the 2022 picture). `load_drungtsho_questions.py` reads 2019 (figure range, case 1.1-1.6 marks, FIX_2019 font repairs, optional 5th arg to skip repeated short answers/cases; 2020-2022 output byte-identical). **Traditional Medicine answers written** (`supabase/data/answers_tm_2019_2026_12_02.sql`, 22 of 27; MCQs 12, 16, 17, 23, 25 left for the Drungtsho; all 27 flagged). **Occupational Technology 2019 NOT loaded:** the paper is Occupational THERAPY (rehabilitation), not OT Technology (Operation Theatre); module `me_technical3_ottech_2019.py` kept ready for an Occupational Therapy specialisation if the founder adds one. Repeats `supabase/data/me_technical3_repeats_2019_r3.sql` (69 patterns, each matched exactly 1 live row). Flagged for experts: MLT Case I chart readings, Case II dengue kit; Radiology MCQs 6/27, short answer 3a possible repeat; Nursing MCQs 5/12, Case II; Physio Case I lab units, MCQs 8/10; Nutrition Case I hypernatraemia as printed, feed values; Public Health Case I Q5 PCV schedule, Q7 primaquine, Q8 targets; Mining SAQ 3a map reading, Case II assumed bench data; Urban MCQ 23, Case II land pooling procedure; Traditional Medicine all (moxa points, case diagnosis). Audit: only the 2 known leftovers. Health check all OK, database 324 MB. **Next:** 2019 is done; older years / missing subjects (founder decides Occupational Therapy, Pharmacy, Fishery, Audiology, Genetics, Forensic, Dairy, Renal), then the 15-fresh-mock writing.

- **Technical Paper III 2019, round 2 loaded (2 Dec 2026, drafts, 10 papers, 406 parts).** Environmental Science (38), Food Technology = Food Science (49; Part II re-laid to 5 SAQ x 4 with one new SAQ), Forestry (34; figure `tech3-forestry-2019-table-fig.png`), GIS (23; Case I repeat of 2021 dropped, one case only), Geology (36; figure `tech3-geology-2019-fold-symbols.png`), Horticulture (39), ICT (45), Law (60; 50-MCQ pattern, 9 MCQs replaced: out-of-date UN/WTO facts), MBBS (41), Mechanical (41). Modules `scripts/me/me_technical3_*_2019.py`; repeats `supabase/data/me_technical3_repeats_2019_r2.sql` (56 patterns, each matched exactly 1 live row). Facts checked on the web this round (sources in the module docstrings): DoFPS World Ranger Day, Bhutan latitude, NBC biodiversity plan 1997, Royal Flower Exhibition 2019, JDWNRH antenatal tests, Red Cross Act 2016, UNCAC ratification 2016. Flagged for experts: Forestry Case I readings and pine die-back causes; Geology MCQ 18 symbol and Case I reserve figures; Horticulture MCQs 2/22/26/29 and apple/kiwi figures; Environmental Science MCQ 20 (Forest Act 1969); Food MCQ 22 (cold shortening); MBBS drug doses and MCQ 19; Mechanical MCQs 4/14/24; Law Case I treaty article and Case II Article 9/18. Health check after the load: all OK (one cold-cache reading of the subject check, 1,175 ms, was 165 ms on re-run). **Next: round 3** (Medical Laboratory Technology, Mining, Nursing, Nutrition and Dietetics, Occupational Technology, Physiotherapy, Public Health, Radiology, Statistics, Traditional Medicine, Urban Planning).

- **Technical Paper III 2019, round 1 loaded (1 Dec 2026, drafts, 10 papers, 422 parts).** Aeronautical (45; figure `tech3-aero-2019-resistors.png`), Agricultural Engineering (30; mostly repeats of 2021/2025), Agriculture (42), Animal Science (56; re-laid to the 2025 pattern: any 5 of 6 SAQ x 6, any 2 of 4 long answers x 20; 12 MCQs repeat, not padded; SAQ 4/5/6 are new), Architecture (34; figure `tech3-arch-2019-site.png`), Biomedical (43), Clinical Counselling (49), Dental Surgery (only 17: the 2019 paper is the original of later repeats), Electrical (66; figures `tech3-elec-2019-{gate,power,switch,currents,loads}.png`), ECE (40; figures `tech3-ece-2019-{switch,cmos,symbols}.png`). Modules `scripts/me/me_technical3_*_2019.py`; repeats `supabase/data/me_technical3_repeats_2019_r1.sql` (93 patterns, each checked to match exactly 1 live row; Animal Science MCQ 24 matches the live Veterinary question). **Builder limit: `build_me_questions.py` only reads sub-parts a) to e) of a question; an f) part is silently dropped (found by the audit: parts totalled 4 instead of 5) - merge parts so none goes past e), and keep each part letter once in the model answer.** Two drafts reloaded because of it (Electrical SAQ 2, Animal Science long answer 3). Flagged for experts: Architecture Bhutanese-terms and building-rule MCQs (13 replaced), Case II road direction in the plot figure; Biomedical SAQ 1 and ECG wave values; Counselling model answers (general knowledge); Dental MCQ 11/24/25/28; Electrical SAQ 1 load labels (small print), Case I Q5/Q8/Q9 assumptions; ECE MCQ 5 (CMOS gate) and MCQ 26 (symbol figure); Agriculture Case I Q3 (rice self-sufficiency, general); Animal Science SAQ 1 (vaccines), long answer 3 (illustrative prices), SAQ 4-6 (new); Agricultural Engineering Case I Q1 (velocity ratio), Case II (cost assumptions); Aeronautical MCQ 2 (resistor key), SAQ 4a. **Next: round 2** (Environmental, Food Technology, Forestry, GIS, Geology, Horticulture, ICT, Law, MBBS, Mechanical), then round 3.
- **Dzongkha reference books (resent by the founder 1 Dec 2026; keep for the whole project):** see docs/DZONGKHA_REFERENCE.md and the rule in CLAUDE.md. Search tool `scripts/me/session-tools/dzref.py`. The PDFs are stored in the private GitHub repository `vinsmokeee/soma-reference` (folder `dzongkha/`, 1 Dec 2026). The grammar is also free at https://escholarship.org/uc/item/1h4211k0.

- **Deploy safety (2 Dec 2026):** GitHub check `.github/workflows/checks.yml` runs on every PR (lint, types, unit, DB tests with Postgres 16, fixture build); merge only when green. After each merge Claude watches the Vercel status of main and reports failures. See CLAUDE.md "Deploys must never silently fail".
- **Vercel build limit (1-2 Dec 2026):** the Hobby plan stopped production builds ("build-rate-limit") after many pushes on 1 Dec, so PRs #220-#230 were merged but not deployed; on 2 Dec the build said "Deployment has failed" (log not reachable from the session; Vercel host blocked). The custom `ignoreCommand` added on 1 Dec was REMOVED on 2 Dec as a suspect (it diffed against `VERCEL_GIT_PREVIOUS_SHA`, which may be missing from Vercel's shallow clone, making the command error). `vercel.json` now only turns off preview builds for `claude/*` branches. If the site is out of date: Vercel → Deployments → newest → Redeploy; ask the founder for a screenshot of the error lines if it fails.

- **Microbiology and Biotechnology answers written (1 Dec 2026, founder: "you can also write answers ... I know you can do it").** 209 of the 215 questions now have answers (Microbiology 89 MCQ + 12 short + 6 case; Biotechnology 90 + 12 + 6), still DRAFTS. Written by four helpers from textbook knowledge; they did NOT search the web (source lists empty), so Claude web-checked only the two Bhutan/rabies cases (sources in their notes). `ai_review.issues` says "Answer written by Claude ... the <subject> expert must check it"; **93 questions are flagged** (not high confidence or a flawed question). 6 questions have no answer because the question itself is flawed or missing (Microbiology 5: gene transfer, cytochrome, energy-yielding reaction, prokaryotic membrane, attenuation; Biotechnology 1: the placeholder question 19 for the expert to write). Script `scripts/me/session-tools/apply_answers.py` (reads the exported question JSON and the helpers' output files, builds SQL); briefs in the scratchpad. The experts still verify on the Microbiology / Biotechnology desks; only the founder publishes.

- **Answers written for every unanswered question (1 Dec 2026, founder: "use textbook knowledge, search google ... write answers for all those questions without answers").** Of 351 questions without answers, 307 now have answers (all still drafts, flagged where not certain; every Traditional Medicine answer flagged for the Drungtsho): PE Dzongkha picture questions 2010/2011 (41, checked with the DDC dictionary), Traditional Medicine MCQs (141 of 185) and written (119 of 119), plus the 6 flawed Microbiology/Biotechnology questions (options repaired, noted; Biotechnology Q19 replaced by a new question). **44 Traditional Medicine MCQs still have no answer**: the facts could not be found (Bhutan Sowa Rigpa disease codes, spirit-water directions, the mild-enema chapter, some points and vessels, the empty slot for 2020 Q6) - the Drungtsho must give the keys. Most Traditional Medicine answers are low or medium confidence (web sources on the Gyud-zhi are thin). Helpers also listed likely repeated TM questions (noted in each question's flag note). SQL: `supabase/data/answers_*_2026_12_01*.sql`; script `scripts/me/session-tools/apply_answers.py`.

- **15 FRESH MOCKS PER ME PAPER PER SUBJECT (founder, 1 Dec 2026: "after loading all the questions PDF").** Measured on 1 Dec 2026 with `scripts/me/session-tools/mock_gap.sql` (counts every non-rejected question): about **28,161 question groups are still missing** (23,754 MCQs, 2,487 short answers, 1,101 passages, rest essays/long/descriptive/analytical/translation). By paper: Technical Paper III 19,280 (about 400 per subject: ~335 MCQs; 30 MCQs per mock), Technical Paper II 5,797 (8 groups), B.Ed Paper III 1,400, B.Ed I/II 651, Dzongkha category 515, General 308, Technical Paper I 210. The bottleneck is almost always MCQs (real papers give ~30 MCQs per subject per year, ~6 fresh mocks from 6 years). Founder (1 Dec 2026): write the questions AND the answers, and use the web for facts (see CLAUDE.md). Plan: (1) finish loading all papers (content freeze end of February 2027); (2) write new questions subject by subject, most-taken subjects first, in the style of the real papers, each marked new and flagged so editors check it; written answers carry model answers and marking guides; never write Microbiology/Biotechnology/Drungtsho answers; (3) re-run mock_gap.sql after every batch and report the gap per paper; (4) every new question goes through the editor desks before publishing. Until then mocks still work (they reuse the least-seen questions).

- **LAUNCH DEADLINE (founder, 1 Dec 2026): PE and ME start in the middle of 2027; the complete website must be live before that.** Target launch 30 April 2027; timeline in docs/LAUNCH_CHECKLIST.md (content freeze end of February; set up SMTP, domain, payments, legal in March). Remind the founder of the next step at the start of every session.

- **Editor desks (1 Dec 2026, founder):** `/editor` (migration 20261231003100). Six desks: Dzongkha, Drungtsho (Traditional Medicine), English, Microbiology, Biotechnology (migration 20261231003200), PE; `questions.desks` (set by trigger `set_question_desks`, rules in `question_desks()`), `questions.flagged` + `flag_note` (backfilled from the loading notes where Claude was unsure: 298 + 1 Dzongkha item). Editors are NOT staff: `editor_assignments` gives them read/edit/verify on their desk only (RLS via `(select public.my_desks())`); publishing stays with `questions.publish` (founder). Tabs: Flagged, Needs answers (no correct option / model answer), To review, Verified, Published, All (`desk_questions`, `desk_counts`). **Give access by e-mail:** Admin → Editors (`/admin/editors`) or SQL `select public.grant_editor_desk('email', 'dzongkha|drungtsho|english|microbiology|biotechnology|pe')` run as the founder; an e-mail without an account becomes an invitation claimed at sign-up. The founder's account is super_admin, so it sees every desk. Test `supabase/tests/99_editor_desks.sql`. When the founder sends "name@x.com - Dzongkha editor": grant it (no need to ask).

- **Dzongkha bank check done (1 Dec 2026, founder asked before more PDFs):** all 1,815 Dzongkha questions checked against the founder's dictionary and grammar; 169 corrected live (7 published). Details, tools and the list for a Dzongkha reader: docs/DZONGKHA_REFERENCE.md ("Bank check"). Repaired dictionary text stored in the private repo `vinsmokeee/soma-reference` (`dzongkha/dictionary.tagged.txt`).

- **NEXT: Technical Paper III 2019 (plan agreed 1 Dec 2026).** RCSC 2019 list = 36 papers (founder screenshots). Only Civil is loaded. Skip Audiology, Fishery, Forensic, Pharmacy (not on site). 'Occupational Technology' (#29) goes under OT Technology as in 2025 (flag for founder). Rounds: R1 Aeronautical, Agricultural Eng, Agriculture, Animal Science, Architecture, Biomedical, Clinical Counselling, Dental, Electrical, Electronics; R2 Environmental, Food Technology (= Food Science), Forestry, GIS, Geology, Horticulture, ICT, Law, MBBS, Mechanical; R3 Med Lab, Mining, Nursing, Nutrition, Occupational Technology, Physiotherapy, Public Health, Radiology, Statistics, Traditional Medicine (questions only), Urban Planning. Work without asking; one merge link per round.

- **REMINDER FOR THE FOUNDER - "editor dashboard" (founder asked, 1 Dec 2026).** Whenever the founder talks about the
  editor dashboard (or editors/ experts reviewing questions), remind them that some drafts still need people to add
  questions and answers, because Claude did not write them: Microbiology and Biotechnology Paper III (all years -
  questions only, no answers), Traditional Medicine/ Drungtsho Paper III (all years - questions only; 2025 picture
  questions; 2020 MCQ 6 is a blank item to write), and the blank placeholder items (Biotechnology 2025 MCQ 19). Also
  Dzongkha Paper III poetics answers (a lopen must check). Find them in /admin/questions, filter Draft.

- **REMIND THE FOUNDER TO UPGRADE SUPABASE TO PRO AT 400 MB (founder asked, 1 Dec 2026).** Free plan limit is 500 MB; the DB was
  255 MB on 1 Dec 2026 (audit_logs 148 MB of it, mostly before/after copies of questions from the paper loads). A weekly
  scheduled check (Mondays 03:17 UTC, push notification) measures it; ALSO check the size at the start of every session
  (`pg_database_size`, via `scripts/me/session-tools/q.sh`) and tell the founder at once if it is 400 MB or more. Trimming
  the audit log (bulky before/after copies older than 30 days) is possible only if the founder says "trim the logs".

- **Expected users and compute plan (founder, 1 Dec 2026):** ~2,000 students on PE and a few more on ME per year
  (4,000-5,000 graduates a year; Technical students skip PE; ME only after passing PE), logging in at different times,
  busiest near exam dates. **The Supabase organisation is on the FREE plan (founder's screenshot, 1 Dec 2026)** - free
  has a 500 MB database limit (DB was 245 MB, audit_logs 148 MB of it), no daily backups and pauses when idle; recommended
  moving to Pro (~$25/month) before launch. The load test ran on this free instance (~300 active students). Then: stay on
  the included Micro compute during the private preview; Large (~$110/month, dedicated CPU)
  from public launch; raise to XL (~$210) for the last 3-4 weeks before each PE/ME exam if Supabase CPU stays high,
  then lower again (hourly billing). Re-run the load test after any size change.

- **Load test done (1 Dec 2026) - see `docs/LOAD_TEST_REPORT.md`.** Micro handles ~20 page views/s (~300 active
  students); breaking point between 250 and 500; more connections make it collapse (CPU + 1 GB memory). 200 test
  accounts were used and fully removed (before/after counts and checksums identical). Precomputed student summaries
  LIVE (migrations 20261231002800 + 002900: my_me_progress / practice_options cached with user + content version
  stamps; test 99_student_summaries.sql; undo script scripts/me/session-tools/perf/undo_student_summaries.sql).
  Founder decides the compute size (recommendation: Large/XL before launch, 4XL-8XL for 5,000 simultaneous; re-test
  after any upgrade with scripts/me/session-tools/loadtest/). Next code step: make my_training cheaper (28% of DB time).
  The founder said: do not resume 2021 papers until this report is reviewed.

- **Performance fixes LIVE (1 Dec 2026; founder: "Do what's best ... 5000 students"):** see `docs/PERFORMANCE_AUDIT.md`
  sections 7-8. Migrations 20261231002300-002700 applied live (entry_fits memo + reset trigger, 105 RLS rules evaluated
  once per query, practice_options single pass, admin review index, my_me_progress(_paper)). Verified on live data for
  every account before applying: 0 differing results; all accounts' slow calls 41.7 s -> 2.3 s. Code: pages ask for their
  own stage/paper only; header loads the Supabase browser library lazily. NEXT for 5,000 simultaneous students:
  founder to decide on a Supabase compute upgrade; then cache per-student summaries; then a load test with test
  accounts. Measuring scripts: `scripts/me/session-tools/perf/`. Environment allows the live site + Supabase host.

- **Progress follows the current subject (founder, 1 Dec 2026, migration 20261231002200, applied live):** the founder's
  staff account showed Paper III mocks (1%) and "5 answers marked, 6%" on a subject whose papers are not ready yet, because
  `my_me_progress()` counted all ME answers and mocks by paper only. Now only answers to questions that fit the current
  entry (`entry_fits`) and mocks whose questions all fit it (`exam_fits_me`) count, so a subject not yet attempted shows
  zero. Nothing is deleted; switching back shows the old progress. Test `supabase/tests/99_me_progress_subject.sql`.
  (Students are locked to one subject once confirmed, so this mostly affected staff who switch subjects.)

- **Working style (founder, 30 Nov 2026): never ask, just work.** Keep going on your own, post short progress reports, and at the end send ONE merge link plus a plain-words report. Only ask before anything destructive. PR #205 (2022 Paper III round 3) is merged. **Next:** 2021 Paper III is complete (rounds 1-4, see below); next is 2020.
  **RCSC 2021 Paper III list (37, founder's screenshot 30 Nov 2026):** Aeronautics & Avionic, Agricultural Engineering,
  Agriculture, Architecture, Audiology*, Biotechnology (questions only), Civil (already loaded), Clinical Counselling,
  Dentistry, Electrical, ECE, Environmental Science, Food Science, Forestry, Genetics Engineering*, GIS, Geology,
  Horticulture, ICT, Law, MBBS, Mechanical, Meteorology & Climate, Microbiology (questions only), Mining, Nursing,
  Nutrition and Dietetics, Occupational Therapy*, Optometry, Pharmacy*, Physiotherapy, Public Health, Radiodiagnosis,
  Statistics, Traditional Medicine (questions only), Urban Planning, Veterinary Science (* not on Merit Guide yet - later,
  with the new subjects). No Animal Science, Biomedical or Chemistry in 2021. 32 to load. Round 1 asked for (30 Nov):
  Aeronautics, Agricultural Engineering, Agriculture, Architecture, Biotechnology, Clinical Counselling, Dentistry,
  Electrical, ECE, Environmental Science.

- **Technical Paper III 2023, round 4 loaded (30 Nov 2026, drafts, 186 parts) - 2023 now complete except Meteorology.** Founder sent Biotechnology, Traditional Medicine, Urban Planning, Veterinary Science, Water Engineering and Instrumentation again (identical file to round 3 - nothing new). **Meteorology 2023 is not on the RCSC page (founder, 30 Nov 2026) - 2023 Paper III is complete.** Biotechnology and Traditional Medicine are QUESTIONS ONLY (founder rule; an expert/ Drungtsho adds answers): `scripts/me/load_questions_only.py` now takes a year argument (older years only add questions, the 2025 layout is untouched; input JSON in `scripts/me/session-tools/archive/biotech2023_questions.json`; MCQs 8 and 23 had identical stems - a short topic tag was added); `scripts/me/load_drungtsho_questions.py` now also reads the 2023 layout (Q2 parts ka-nga re-marked to 4 x 5 with a note; Section B keeps its printed marks, which total 50; Q10 head-bloodletting figure `public/papers/me/tech3-drungtsho-2023-head.png`). Full modules `scripts/me/me_technical3_{urban,veterinary,water}_2023.py`. Vet re-laid to the 2025 layout (SAQs re-marked to 6 + two new; each 50-mark case split into two 20-mark questions). **Water 2023 largely repeats Water 2025 word for word** (27 MCQs, SAQ 1 = 2025 Section B Q1, Section B Q2-Q5): recorded as appearances and NOT padded with invented questions - only the 8 new items are loaded. Repeats file `supabase/data/me_technical3_repeats_2023_r4.sql` (51 rows: Urban 14 MCQs + SAQ 4a, Vet MCQs 22/28/29/30 = Animal Science 2023 questions, Water 32). Urban: 23 new MCQs (14 repeats + 9 unconfirmable/ ambiguous). **Next:** 2022 Paper III (32 subjects on the RCSC list), about 10 PDFs per round.
- **Technical Paper III 2023, round 3 loaded (30 Nov 2026, drafts awaiting review, 10 papers, 474 parts).** Founder sent Physiotherapy, Mining, Nursing, OT Technology, MLT, Public Health, Survey Engineering, Nutrition & Dietetics, Optometry and Instrumentation & Control (instead of Meteorology). Modules `scripts/me/me_technical3_{physio,mining,nursing,ottech,mlt,publichealth,survey,nutrition,optometry,ice}_2023.py` + SQL; docstrings list fixes and replaced items. Re-laid to latest layouts: Mining (5 SAQ x 5 all compulsory; cases 50 -> 45, parts 10 -> 9), Survey (4 SAQ x 5 -> 5 x 4 with one new SAQ), OT (4 SAQ x 5 -> 3 x 10; cases 30 -> 20), Public Health (Part II 2 x 10 -> 4 x 5; unconfirmable NEWARS counts/ years left out, one new SAQ). Case parts grouped (marks unchanged) for Physiotherapy and Optometry. Repeats recorded (`supabase/data/me_technical3_repeats_2023_r3.sql`, 22 rows): Physio MCQ 30; Mining MCQs 3, 11, 21, 22, 23, 26; Public Health MCQ 13; Survey MCQs 13, 21, 25, 29 and 28 (that stem is in the GIS bank - appearance recorded on the GIS question); Nutrition MCQ 26; MLT MCQ 5; ICE short answers 1, 3 and the whole of Case II (= ICE 2024 Case II) - replaced by new SAQs (SCADA, 4-20 mA) and a new Case II (small hydropower plant), all marked new. Figures `public/papers/me/tech3-{ot,mlt}-2023-*`. To check by an expert: Mining SAQ 4 (restoration bond formula), Mining Case I Q1 (assumed densities), MLT SAQ 3 (analyser part names), Public Health Case I Q2 c/e (PHEIC list, IHR focal point). **Next:** rest of 2023 - Meteorology, Traditional Medicine, Urban Planning, Veterinary Science, Water Engineering, Bio Technologist (6 left on Merit Guide); then 2022.
- **Technical Paper III 2023, round 2 loaded (30 Nov 2026, drafts awaiting review, 10 papers, 451 parts).** Founder sent Emergency Medical Response, Environmental Science, Food Science, Forestry, GIS, Geology, Horticulture, ICT, MBBS, Mechanical. Modules `scripts/me/me_technical3_{emr,envsci,foodsci,forestry,gis,geology,horticulture,ict,mbbs,mechanical}_2023.py` (ADDS_TO_PAPER, latest layouts; EMR, Food Science and ICT keep their own 2025 layouts) + SQL; docstrings list fixes and replaced MCQs. Re-marked/ grouped: MBBS short answer 3 printed 6 marks (b re-marked 3 -> 2), MBBS Case I twelve small questions grouped into 5 parts; GIS and Mechanical Case I and Geology Case II are single 50-mark questions (as printed). Repeats recorded as 2023 appearances (`supabase/data/me_technical3_repeats_2023_r2.sql`, 8 rows): GIS MCQs 5, 9, 12, 21, 26; Geology MCQ 9; Mechanical MCQ 12; MBBS MCQ 11. Figures `public/papers/me/tech3-horti-2023-mushroom.jpg`, `tech3-mech-2023-composite-bar.png`. EMR Section B Q2 "40C" read as 4 °C. **Next:** rest of 2023 Paper III - 15 left on Merit Guide (MLT, Mining, Meteorology, Nursing, Nutrition, OT, Optometry, Physiotherapy, Public Health, Survey, Traditional Medicine, Urban Planning, Veterinary Science, Water Engineering, Bio Technologist; Dairy, Fishery, Pharmacy, Renal skipped) - ask for the next 10 PDFs.
- **Technical Paper III 2023, round 1 loaded (29 Nov 2026, drafts awaiting review, 10 papers, 482 parts).** Founder sent Aeronautical, Agriculture, Animal Science, Architecture, Biomedical, Chemistry, Clinical Counselling, Dentistry (= Dental Surgery), Electrical, ECE. Modules `scripts/me/me_technical3_{aeronautical,agriculture,animalsci,architecture,biomedical,chemistry,counselling,dental,electrical,ece}_2023.py` (ADDS_TO_PAPER, latest layouts) + SQL; each docstring lists fixes and replaced MCQs (no single defensible answer or unconfirmable Bhutan facts). Re-marked to the latest layout: Agriculture Part II 2 x 10 -> 4 x 5 (split, wording kept); Animal Science -> 2025 layout (6 SAQ x 6, any 5; four 20-mark long answers grouped from the two 50-mark cases; two new SAQs); Dental Case II's 12 small questions grouped into 6 parts. Repeats recorded as 2023 appearances, not loaded (`supabase/data/me_technical3_repeats_2023_r1.sql`, 7 rows): ECE MCQ 10, Agriculture MCQ 20 and 30, Animal Science SAQ 3 (biosecurity), Architecture MCQ 15 and 30, Electrical MCQ 15. Figures in `public/papers/me/tech3-{aero,arch,dent,elec}-2023-*` (Dental Case I is the paper's lip photograph). Illustrative figures to check: Animal Science layer-farm costs; Electrical Case I Q1 installed capacity list. New helper `scripts/me/session-tools/t3check.py <module> <mcq.json>` (fills `__MCQ__`, builds, exact clashes + NEAR >0.75 against live stems of the same specialisation from `$S/spstems.json`); NOTE its short output hides build errors - read the "questions in N parts" line. **Builder pitfall:** a stem that starts "a) ..." on its first line (e.g. "Section B, question 4. a) ...") loses part a) silently; put a lead-in line before "a)". Counselling 2023 B4 was hit and fixed live (draft replaced by its two parts); the known Counselling 2025 audit leftover (B2, 5 marks) has the same cause - fix the same way when the founder agrees. **Next:** rest of 2023 Paper III: 29 left on the RCSC list, 25 once Dairy, Fishery, Pharmacy and Renal (not on Merit Guide) are skipped - ask for the next 10 PDFs.
- **Technical Paper III - older years (started 29 Nov 2026).** RCSC sets a different set of Paper III subjects each year (founder: 41 one year, 33 another), so the founder will send screenshots of each year's RCSC subject list; compare them with the bank (query in this session: question_appearances years per specialisation) before asking for PDFs. Of the 18 subjects without 2024, only Instrumentation and Control Engineering had a 2024 paper on RCSC; it is loaded (`me_technical3_ice_2024.py`, 39 parts; 4 repeats of 2025 recorded in `supabase/data/me_technical3_repeats_ice_2024.sql`; 5 flawed MCQs replaced). Founder's screenshots of the RCSC Technical Paper III lists (29 Nov 2026), compared with the bank: 2023 COMPLETE (Meteorology 2023 is not on the RCSC page - founder, 30 Nov 2026; Dairy, Fishery, Pharmacy, Renal skipped - not on Merit Guide), 2022: 32 (33 listed), 2021: 36 (37), 2020: 36, 2019: 35 - about 178 papers. Subjects on RCSC lists but NOT on Merit Guide (founder to decide add/ map/ skip): Dairy Technology (2023), Fishery Science (2023, 2020, 2019), Pharmacy (2019-2023), Renal Technologist (2023), Audiology and Speech Language Pathology (2019-2022), Occupational Therapy (2020-2022; differs from OT = Operation Theatre), Genetics Engineering (2021), Forensic Science (2019), 'Questions for Endo' (2020, dental specialist). Name matches used: Dentistry = Dental Surgery, OT Technologist = OT Technology (Operation Theatre), Radiodiagnosis = Radiology, Traditional Medicine = Drungtsho, Meteorology & Climate = Meteorology/Hydrology, Food Technology (2019) = Food Science, Bio Technologist = Biotechnology (questions only, as Microbiology). Order agreed: newest year first, ~10 PDFs per round.
- **B.Ed. 2021 complete (29 Nov 2026, drafts awaiting review, 76 parts).** Modules `scripts/me/me_bed2_general_2021.py` (English, General Graduates; 2021 Section B Q II had seven questions 2+2+6+5x4 - Q1 and Q2 joined and Q3 re-marked to 5 to match 2025's 6 x 5), `me_bed1_general_2021.py`, `me_bed1_dzongkha_2021.py` (Dzongkha; font damage repaired with dz_fix plus per-paper fixes; NOTE: when stripping stray spaces inside syllables use only letter-letter matches, not after a tsheg, or the word spaces disappear). Repeats recorded as 2021 appearances (`supabase/data/me_bed_repeats_2021.sql`): 2023 MCQs K1 (ངོ་བོ་ཙམ) and K3 (negative particles). B.Ed. status now: 2021, 2023, 2024 (Dzongkha Graduates), 2025 all loaded; 2022 loaded except English for General Graduates (skipped - RCSC upload error). Next: any B.Ed. 2020/2019 papers on the RCSC page, and Dzongkha category 2019 if RCSC has it; then the mass send-back-to-review for editors.
- **B.Ed. 2022 (three papers) and 2021 English for Dzongkha Graduates loaded (29 Nov 2026, drafts awaiting review, 97 parts).** Modules `scripts/me/me_bed2_dzongkha_2022.py`, `me_bed2_dzongkha_2021.py` (English, Dzongkha Graduates), `me_bed1_general_2022.py`, `me_bed1_dzongkha_2022.py` (Dzongkha). Same 2025 numbering rule as 2023 (English = me-bed-2, Dzongkha = me-bed-1). Repeats recorded as 2022 appearances (`supabase/data/me_bed_repeats_2021_2022.sql`): the 2023 phrasal-verb item (convict / make up), the 2025 General Dzongkha essay on teacher favouritism, the 2023 negative-particle MCQ. The Dzongkha Graduates' 2022 Dzongkha paper is classical grammar: most of Q2 (ka)/(kha)/(ga) was replaced by new items (listed in the docstring). **B.Ed. 2022 English for General Graduates is SKIPPED (founder, 29 Nov 2026): RCSC uploaded the Dzongkha Graduates paper under that link, so the real paper is not available.** Next PDFs: B.Ed. 2021 English for General Graduates, Dzongkha for Dzongkha Graduates, Dzongkha for General Graduates; any B.Ed. 2020/2019 on the RCSC page; Dzongkha category 2019 if RCSC has it.
- **B.Ed. 2023 (all four papers) and Dzongkha category Paper II 2020 loaded (29 Nov 2026, drafts awaiting review, 121 parts).** Modules `scripts/me/me_bed2_dzongkha_2023.py`, `me_bed2_general_2023.py` (English), `me_bed1_general_2023.py`, `me_bed1_dzongkha_2023.py` (Dzongkha), `me_dzongkha2_2020.py`; all take PATTERN/RUBRIC from their 2025 module and are ADDS_TO_PAPER. **In 2021-2023 RCSC numbered B.Ed. English as Paper I and Dzongkha as Paper II; they are loaded under the 2025 numbering (Dzongkha = me-bed-1, English = me-bed-2).** RCSC publishes the B.Ed. Teacher Aptitude Test (Paper III) for 2025 only and no B.Ed. General Graduates papers for 2024 (founder's screenshot of the RCSC page); Dzongkha category Paper III 2020 does not exist. Replaced items (marked new) are listed in each module's docstring. Dzongkha Graduates Dzongkha 2023 PDF font drops letters: dz_fix plus manual fixes (dz_fix turns ལྷོ into ལྷ - undone). Dzongkha 2020 Paper II current affairs Q7 and Q8 are the same questions as General Paper III 2020 (unique stems), so new items replace them there. **Next PDFs:** B.Ed. 2022 (4 papers) and 2021 (4 papers), any B.Ed. 2020/2019 the RCSC page lists, and Dzongkha category 2019 (Papers I-III) if RCSC has them.
- **Home page exam illustration is OMR style (founder, 29 Nov 2026):** `ExamPreview` in `src/app/(site)/page.tsx` now shows shading circles (B shaded) and the "Sketch your answer" tip, like the real PE exam room. All live PE exams (mock, sample, practice, revision) already have `omr_mode` on.
- **ME scores page shown at half size on iPhone (founder, 29 Nov 2026) - fixed.** Cause: `AccuracyBars` labels (`truncate` in a flex row) still gave their full width to the page's min-content size, so a long ME subject ("Bhutan: socio-political institutions and socio-economic development") made the page ~570px wide and iPhone zoomed out. Now label `w-0 min-w-0 flex-1 truncate`, detail wraps (max 50%). `AccuracyTrend` svg is CSS width 100% in a `min-w-0` figure (its first draw was 640px). E2E width checks now compare with the device width (`page.viewportSize()`), because on phones a too-wide page also widens `window.innerWidth`, which hid the problem. Helper: `scripts/me/session-tools/find-wide-elements.js <path>` (needs `next start -p 3123`) prints the min-content chain that makes a page too wide.
- **"Verified by our team" card (founder, 29 Nov 2026, for student trust):** added to About Merit Guide on the student home (`src/components/student/exam-info.tsx`, after "What we teach"). Wording is kept true: question bank items are human-verified before publishing; current-affairs notes are checked automatically (M7 auto-publish rules), so the card says so. If the auto-publish rule changes, update the card.
- **REMIND THE FOUNDER AFTER PROJECT COMPLETION (founder asked, 29 Nov 2026): set up custom SMTP in Supabase before launch.** Auth e-mails (sign-up confirmation, password reset) use Supabase's built-in sender, which allows only a few e-mails per hour and cannot be edited (they do not name Soma or Merit Guide). With custom SMTP, paste `supabase/templates/*.html` wording (Merit Guide) but keep the live link `{{ .ConfirmationURL }}`, not the repo's token_hash link (see the sign-in loop fix below). The Supabase project is still named "Soma Preparation" (only the founder sees it; optional rename in Project Settings → General).
- **Renamed SOMA Academy → Merit Guide (founder, 29 Nov 2026).** All site text, AI prompts, notification e-mails and tests say "Merit Guide" (`src/config/site.ts` name/shortName; logo text "Merit Guide"; footer group "Merit Guide"). Tagline was the SOMA acronym ("Study. Observe. Master. Advance.") - now "Your guide to the BCSE." (founder may change it); About page paragraph about the acronym replaced. Migration 20261231002100 (applied live): rewrites database functions whose messages named Soma, new order numbers start `MG-` (old `SOMA-` numbers stay; Refunds page says so), and updates reference wording (cycle/source/category notes, package terms, Paper II group notes, payment instructions, the in-house practice passages' "written by Merit Guide"). History left as it was (sent notifications, audit logs, old orders). Internal keys keep "soma" (localStorage keys, `answer_source = 'soma'`, file names `soma-logo*.png`, repo name, `SOMA_PUBLIC_DATA`). New logo (founder's PNG, 29 Nov): `public/brand/merit-logo.png` (as supplied), `merit-logo-256.png` + `src/app/icon.png` + `src/app/apple-icon.png` (empty border trimmed only; apple-icon on white). The founder's "Merit Guide" banner image is `public/brand/merit-guide-wordmark.jpg` (white border trimmed), shown by `<Wordmark />` (`src/components/brand/logo.tsx`) on a white card in the footer and on the About page. Header text: "Merit" dark, "Guide" orange like the banner. Old soma-logo files removed. **Auth e-mails:** the live project uses Supabase's default templates (no Soma wording, not editable without custom SMTP) - see the SMTP reminder above.
- **Dzongkha category 2020-2022 round loaded (29 Nov 2026, drafts awaiting review, 110 parts).** Paper I 2020 + 2021, Paper II 2021, Paper III 2021 + 2022. Modules `scripts/me/me_dzongkha1_{2020,2021}.py`, `me_dzongkha2_2021.py`, `me_dzongkha3_{2021,2022}.py` + SQL + repeats `supabase/data/me_dzongkha1_repeats_2020_2021.sql`, `me_dzongkha3_repeats_2021_2022.sql` (6 appearances: P-I 2021 Q5(a)3 and 7 = 2024; P-I 2020 Q5(b)10 = 2025; P-III 2022 Q1a = 2024 Q1b; P-III 2021 Q1a and Q3a = 2024). Marks match the latest layout; Paper II 2021 offered 3 essays and 3 letters (all loaded). Uncertain GK/current-affairs items replaced by new ones (listed in docstrings). **Font faults:** Paper I 2021 adds a subjoined TSA before the vowel O in most syllables - new `dz_fix.fix_extra_tsa` (run before `fix`), then dropped letters repaired; Paper I 2020 drops letters (Chöke translation read from the page image); Paper II 2021 translation had a few dropped letters (dz_fix wrongly turns རོ་སོག into རོ་སྲོག - kept by hand). Paper I 2021 Q2 letter place name "སོང་སྒོར" could not be confirmed. **Dzongkha category now covers 2020-2025** except Paper II 2020 and Paper III 2020 (not received). **Next to ask:** Dzongkha category Paper II 2020, Paper III 2020, then B.Ed 2019-2023.
- **Dzongkha category BCSE 2022 and 2023 loaded (29 Nov 2026, drafts awaiting review, 115 parts).** Founder sent Paper I 2022 + 2023, Paper II 2022 + 2023 and Paper III 2023. Modules `scripts/me/me_dzongkha1_{2022,2023}.py`, `me_dzongkha2_{2022,2023}.py`, `me_dzongkha3_2023.py` (ADDS_TO_PAPER, batch names "... BCSE 20xx, batch 1") + SQL + `supabase/data/me_dzongkha1_repeats_2022_2023.sql`. Marks already match the latest (2025) layout. Layout differences kept (more choice, same marks): Paper II 2022 offered 3 essays and 3 letters; Paper III 2023 Q4 offered 4 questions (any 3) instead of 5. Uncertain items replaced by new ones of the same kind (listed in each module docstring): Paper I GK many (16 short + 5 MCQ new over both years, written in Dzongkha), Paper II current affairs 2022 Q3/7/8 and 2023 Q1/9. Repeats recorded as appearances, not loaded: 2022 P-I Q5(a)4 (Dochula chortens = 2025), Q5(a)10 (interim government = 2024), 2023 P-I Q5(b)10 (dorje and bell = 2025). These PDFs had an intact font (dz_fix only made 3 small fixes; one misfire "སྒྲུབླ་ཆེན" undone). Paper III poetics answers are frames only - a lopen must complete them. **Next to ask the founder for:** Dzongkha category Paper III 2022, then Dzongkha category 2019-2021 (Papers I-III), then B.Ed 2019-2023.
- **BCSE 2019 General Papers I, II, III and Technical Paper I loaded (29 Nov 2026, drafts awaiting review, 93 parts).** Founder sent the four PDFs. Modules `scripts/me/me_general{1,2,3}_2019.py`, `me_technical1_2019.py` (ADDS_TO_PAPER) + SQL. Batches "ME Paper I (General, Dzongkha): BCSE 2019, batch 2", "ME Paper II (General): BCSE 2019, batch 2", "ME Paper III (General): BCSE 2019, batch 2", "ME Paper I (Technical): BCSE 2019, batch 7". All General papers already match the latest layout (no marks changed). Technical Paper I Dzongkha comprehension 9/3/3 re-marked to 12/4/4 (= 20, as for 2021/2022). MCQs left out as uncertain and replaced by new ones of the same kind: General II Q3, 5, 7, 9, 13, 17 (N1-N6); Technical I Q2, 3, 10, 11, 14, 16 (N1-N6). General III Part B Q7 has two census graphs, cropped and stacked into `public/papers/me/gen3-2019-census-graphs.png` (`scripts/me/session-tools/crop2019/`). No exact repeats of questions already in the bank (hashcheck + stem search); similar topics in later years are kept as their own questions. The Technical I 2019 PDF stores some Dzongkha stacks as private-use code points: new `dz_fix.fix_pua`. General Paper I 2019 cover says writing time 3 hours (evidence for the open 3 h vs 3 h 45 min question). New helper `scripts/me/session-tools/liveload.sh` (live-only load after localload.sh). Local test DB: if psql refuses the password, run `su postgres -c "psql -c \"alter user postgres password 'postgres'\""` and `npm ci` before lint/typecheck. **Next to ask the founder for:** 2018 (or older) General Papers I-III and Technical Paper I if they exist, otherwise move on to the Dzongkha category, B.Ed and Paper III specialisations (2019-2024).
- **Editors will re-check the whole bank (founder, 29 Nov 2026).** The founder has a team of editors who will correct every question and answer. Decision: FIRST finish loading all old papers, THEN send every published question back to `awaiting_review` in one go (29 Nov: 7,776 published, 93 published exams). Mocks and practice sets will be empty until the editors approve the questions again; that is fine, because no real students have access yet (only the founder's team). Before doing it, ask the founder how many editors there are, whether each gets certain subjects, and whether editors may publish or only correct. Check how the status trigger and the "exam needs all questions published" rule react to a mass unpublish, and never delete students' answers, marks or history.
- **New name and logo: SOMA Academy (founder, 25 Nov 2026).** Main name "SOMA Academy" (`siteConfig.name`); short name "Soma"/"SOMA" is fine in sentences. Tagline from the logo: "Study. Observe. Master. Advance." The founder's logo (PNG, transparent background) is `public/brand/soma-logo.png` (as supplied); header logo `soma-logo-256.png` and app icons `src/app/icon.png`, `apple-icon.png` are the same image with only the empty border trimmed (apple-icon on white: iPhones need a solid icon). Every "Soma Preparations" in the code, emails, AI prompts and docs was changed; the live database and Supabase sign-up emails had no old name in content. Old migration file comments keep the old name (history).
- **Fresh-mock count (25 Nov 2026, `scripts/me/session-tools/mock-count/`):** published now -> after publishing drafts. General: Paper I 0 -> 6 (Dzongkha check pending), II 6, III 8; Technical I 5; Technical II: Engineering 11, Medical Science 6 -> 13, Statistics 7, ICT 6, Bio Science 5, Conservator/Nursing 1, Traditional Medicine 0 -> 1; Technical III: Civil 7, all others 1-2; Dzongkha category 0-1 -> 2; B.Ed 0-1 -> 1-2; PE about 5 (Dzongkha 126 published MCQs / 25 per mock). Target is 15 per paper (raised from 10 on 28 Nov 2026).
- **STANDING RULE - save everything, always (founder, 25 Nov 2026).** After every finished piece of work: commit + push + PR, update this file, and copy scratchpad-only helpers into `scripts/me/session-tools/`. Nothing may live only in the scratchpad.
- **PAUSED 25 Nov 2026 (founder's weekly limit) - resume Saturday.** Everything up to PR #151 is merged: General Papers I-III 2020 and 2021 are live as drafts. **Next to ask the founder for:** 2019 General Papers I, II and III, and 2019 Technical Paper I; after that the Dzongkha category, B.Ed and Paper III specialisations for older years (rough count left for 2019-2025 ~290 papers: General 9 before this round, Technical Paper I 2019, Dzongkha 15, B.Ed 28, Paper III ~238). The session helper scripts (loaders, audit, crop) are saved in `scripts/me/session-tools/` (see its README - fix the scratchpad paths first). Commit/push needs the founder's "Commit and push" (auto mode blocks it otherwise); do git add, commit and push as separate commands.

- **Waiting on the founder:** (1) a fluent Dzongkha check of ME Paper I (General) drafts, then publish batch "ME Paper I (General, Dzongkha): BCSE 2025 + similar, batch 1"; (2) Paper I writing time: cover says 3 h 45 min, instruction says 3 h (site uses 3 h).
- **Live and published:** ME General Paper III (42 parts) and Paper II (60) for Administrative / Finance / PGDE; mocks with reading time, choosing questions, one part per screen, MCQ section, Retry my mistakes, Exam Room badges.
- **Dzongkha category (20 Nov, drafts):** Paper II English & Current Affairs (33: essay 1 of 2 ×25, letter 1 of 2 ×20, comprehension passage A–D 5×4, translation Dz→En 25, 10 current-affairs MCQs; real CA Q3–6, Q8 left out) and Paper I Dzongkha & GK (44: essay 1 of 2 ×20, formal writing 1 of 2 ×15, comprehension 5×3, translation Chöke→Dzongkha 20, GK (a) 10×2 short, (b) 10×1 MCQ; uncertain items left out). Both 15 min reading (migrations 20261226000100/0200). Founder began publishing Paper II items. **RCSC Dzongkha PDFs use a font that drops letters (སློབ→སོབ, རྫོང→རོང, སྲོལ→སོལ, བླ་མ→བ་མ):** `scripts/me/dz_fix.py` repairs known words; it was also applied in place to General Paper I and Dzongkha Paper II drafts (they had copied the damaged spellings). Always run new Dzongkha text through it, then list remaining `Xོ` syllables to eyeball. **Dzongkha Paper III (Buddhist Studies) loaded (16 real questions only, drafts):** Bodhicaryāvatāra 1 of 2 ×10, Letter to a Friend 1 of 2 ×10, Poetics any 3 of 5 ×10, Madhyamakāvatāra/Kośa any 3 of 5 ×12, Chöjung 1 of 2 ×14; types essay/descriptive/analytical/long_answer/short_answer; reading 15 min (migration 20261226000300). Model answers are outlines; poetics items marked 'Claude NOT sure' — a lopen must check. A similar second set waits for that check.
- **Medical Science Paper II 2019-2023 loaded (23 Nov 2026, drafts awaiting review):** `scripts/me/me_technical2_medsci_{2019..2023}.py` (written with the scratchpad helper `medwrite.py` from parsed PDFs) + `supabase/data/me_technical2_medsci_*.sql` + `me_technical2_repeats_medsci_2019_2023.sql` (32 appearances: repeats across years and of BCSE 2024 questions). Real MCQs 45/48/55/57/57 (2019→2023) + 63 new MCQs replacing left-out ones; 43 short answers (5 new, replacing diagram-labelling questions whose figures cannot be read). Batches "ME Paper II (Technical, Medical Science): BCSE 20xx, batch 1". 2022 MCQ 64 stem says 'capacitance' (Engineering 2022 has the same stem). Once published, Medical Science Paper II reaches about 6 mocks (SAQs are the limit: 63/10).
- **ICT Paper II 2019-2023 loaded (23 Nov 2026, drafts awaiting review):** `scripts/me/me_technical2_ict_{2019..2023}.py` (scratchpad helper `ictwrite.py`) + SQL + `me_technical2_repeats_ict_2019_2023.sql` (21 appearances; most of 2022 Part I repeats in 2023). Real MCQs 63/61/59/55/66 (2019→2023) + 24 new; 44 short answers as printed (2022-2023 have 7 questions of 4-5 marks, 2019-2021 10 x 3). Figures cropped from the papers to `public/papers/me/tech2-ict-*.png` (flowchart, testing, inheritance, hypervisor, AND gate, cubes, Venn, two HTML tables); code and fractions retyped from page images. Once published ICT Paper II reaches about 6 mocks (MCQs are the limit).
- **Bio Science Paper II 2019-2023 loaded (23 Nov 2026, drafts awaiting review):** `scripts/me/me_technical2_bioscience_{2019..2023}.py` (scratchpad helper `biowrite.py`) + SQL + `me_technical2_repeats_bioscience_2019_2023.sql` (111 rows, 108 matched live; the other 3 point at questions left out everywhere). RCSC repeats this paper heavily: about 100 of the 350 MCQs repeat across years or BCSE 2024/2025. Real MCQs 37/37/43/52/49 (2019→2023) + 25 new; 46 short answers. No figures in these papers. Once published Bio Science Paper II reaches about 5 mocks (MCQs are the limit).
- **Diagram questions are kept, with the photo from the actual paper (founder, 23 Nov 2026: diagram questions repeat).** Render the PDF page (`pdftoppm -r 300`), crop the figure to `public/papers/me/<paper>-<year>-<name>.png` (max 1000 px wide), set `image` on the question, and read the labels; flag any label you are not sure of in `issues`. Never drop a diagram question just because the PDF text has no labels - look at the page image. Medical Science 2019/2022/2023 diagram questions are in `me_technical2_medsci_{2019,2022,2023}_diagrams.py` (same batches).
- **Today's plan follows the subject (founder, 23 Nov 2026, migration 20261231001800):** Today's plan = short daily practice, renewed each Bhutan day, own subject only. `daily_plans.entry_key` (pathway|category|specialisation|Paper II group); `ensure_today_plan` remakes today's plan if the key changed and nothing in it was started. ME items are named after the subject ("Quick practice: Civil Engineering", "Weekly test: …"). `src/components/training/plan-day.tsx` shows the Bhutan date under "Today's plan" and refreshes the page when the day changes while Soma is open. The wrong-subject plan the founder saw (22 Nov) was made at 00:07 BT, before the strict-allocation fix went live (~01:35 BT). **Open item: 3,000-student readiness check** (founder postponed it, 22 Nov) — load-test a copy, time pages, add indexes, size Supabase/Vercel plans before a big launch.
- **ME subject confirmation (founder, 22 Nov 2026, migration 20261231001700):** an ME Premium student with a chosen subject sees a "Subject confirmation" pop-up on the ME home (`src/components/student/confirm-subject.tsx`) before any paper opens. "Yes" calls `confirm_me_entry(category, specialisation)` and sets `profiles.entry_confirmed_at`; "No" goes back to the subject picker. The lock (`guard_profile_entry`) now depends on `entry_confirmed_at` (not on having Premium) and also covers the Paper II group; only staff (`users.manage`, Admin → Security) can change a confirmed subject. A trigger on `exam_attempts` refuses ME attempts from an unconfirmed Premium student (`ENTRY_NOT_CONFIRMED`). The 3 live Premium accounts on 22 Nov were not back-filled: they get the pop-up on their next visit. SQL tests that start ME attempts set `entry_confirmed_at` in their setup.
- **AI drafts page is sorted into sections (founder, 22 Nov 2026):** `/admin/ai/review` first shows one tile per subject (the batch name before the colon, e.g. "ME Paper III (Technical, Civil Engineering)") plus "Other AI drafts and variations" (no batch). Tapping a tile (`?section=`) shows that section's batch cards (publish buttons, "Show only this batch" → `&batch=`), the All/Flagged/Passed filters and its drafts (oldest first, up to 400). Keep naming batches "<subject>: <year>, batch N" so they land in the right section.
- **ME English answers are typed only (founder, 22 Nov 2026, migration 20261231001600, to cut handwriting-reading cost):** `public.upload_allowed(stage, type, stem)` (mirrored in `src/lib/exam/upload.ts`) — ME non-MCQ: Dzongkha script in the stem (and not "into English") → upload allowed; stem asks to draw/sketch/diagram/calculate/compute/determine/derive/prove/solve/evaluate/design/find/show that/graph/plot → allowed; otherwise typed only. Other stages unchanged. Enforced by `set_answer_mode` (`UPLOAD_NOT_ALLOWED`) and a BEFORE INSERT trigger on `answer_pages`; `get_attempt_paper` returns `upload_allowed`; the exam room hides "Upload handwritten" and the results page hides "Upload handwritten pages" for typed-only questions. Old handwritten answers keep their pages. Live split (22 Nov): Technical III ~270 of ~1,230 written parts keep upload (calculations/drawings).
- **Staff accounts are never subject-locked (founder, 23 Nov 2026).** The founder's admin account (super_admin, has ME Premium) must switch freely between subjects to check every subject's questions. Pages use `can(user, "users.manage")`: no confirmation pop-up, "Change entry" always shown, the welcome form unlocked, paper pages open without confirmation. The database already exempted staff (`guard_profile_entry` and `require_confirmed_me_entry`). Questions still follow the account's current subject (entry_fits has no staff bypass), so to check a subject, switch to it. All other Premium students stay locked after confirming.
- **Every PE exam uses OMR shading (25 Nov 2026, founder):** practice sets ("What to practise next", Retry mistakes, quick practice, today's plan, revision) were created with `omr_mode` off, so they showed tap-to-choose options. Migration 20261231002000 switched all PE exams on and adds trigger `exams_pe_always_omr` so any new or edited PE exam is always OMR (ME unchanged). Test 99_pe_always_omr. Applied live.
- **General Papers I, II and III for BCSE 2020 and 2021 loaded (24 Nov 2026, drafts awaiting review):** founder sent all six. All already match the latest (2025) layout, so no marks were changed (Paper I essay 30, letter 20, précis 10, language 5+5, comprehension 5x3, translation 15; Paper II case study 4x10, topical 2 of 4, subjective 2 of 4, 20 MCQ; Paper III Part A any 2 of 5, Part B any 3 of 7, 20 marks each - Part B stems had no printed marks, "(20 marks)" added). Modules `scripts/me/me_general{1,2,3}_{2020,2021}.py` (ADDS_TO_PAPER) + SQL + `supabase/data/me_general2_repeats_2021.sql` (2021 Paper II MCQ 5, three branches of government = BCSE 2023; appearance recorded, matched live). Paper II left out and replaced by new MCQs: 2020 Q7, Q20 (N1, N2); 2021 Q1, Q12, Q13, Q15, Q17 and repeat Q5 (N1-N6). Paper III 2021 is a scan typed from page images; its growth-trend chart is cropped to `public/papers/me/gen3-2021-growth-trend.png` (values also typed in the stem). 2020 Paper III A4 b) (media and democracy) resembles BCSE 2024 A2 a) but asks a different thing - kept. Paper I Dzongkha text repaired with dz_fix plus hand fixes (ཚིག་སྦྱོར, རིག་རྩལ, ཉམས་མྱོང, སླབ, སྤྲོད/སྡོད, ཨོ་རྒྱན, རིམ་བྱོན, དཔལ་འབྱོར ...); the language questions with deliberate errors were only font-repaired; every Dzongkha answer is Claude's and flagged for a fluent reader (kinship/ clothing items in 2020 Q4 a) and some 2021 Q4 items especially). Live General bank now: Paper I 70, Paper II 306, Paper III 107 (top-level rows). Audit clean.
- **Medical Science Paper II 2010-2018 loaded (24 Nov 2026, drafts awaiting review):** founder sent 2010 (CSCE), 2011, 2012, 2013, 2015, 2016 and 2018 (older papers say 'Medical Group' / 'Medical & Health Group' - checked: same paper). No 2014 or 2017 received; Nursing and Conservator Paper II exist only for 2025 (founder checked RCSC). `scripts/me/me_technical2_medsci_{2010,2011,2012,2013,2015,2016,2018}.py` (scratchpad helpers `med3write.py`, `t2json.py`, `saqrep.py`; 2010, 2012 and 2018 are scans typed from page images) + SQL + `me_technical2_repeats_medsci_2010_2018.sql` (62 appearances, all matched live - RCSC repeats many MCQs and short answers from these years in 2019-2024). Same layout as 2025 (70 MCQ x 1 + 10 short answers x 3), so no marks changed; every year has exactly 70 MCQs and 30 marks of short answers. Repeated short answers (MDR-TB, ALD, oral health, heart/ear/teeth diagrams, DNA-RNA, menstrual cycle, Ohm's law, noble gases, molarity) were replaced by new short answers of the same kind (marked new). Pictures `public/papers/me/tech2-medsci-{2011,2013,2015,2016,2018}-*.png`; diagram label keys read from small scans carry an issue note to confirm. Questions already live in another subject group (plant cell walls, hydrogenation catalyst, greenhouse gas) were reworded slightly so Medical Science gets its own copy. Live Medical Science Paper II bank now 1,108 rows; after publishing, about 13 mocks without repeats. Audit clean. Note for the local test DB: after a container restart, run `service postgresql start` and recreate `tv@test.bt` before `t2load.sh`.
- **Engineering Paper II 2010-2016 loaded (24 Nov 2026, drafts awaiting review):** founder sent BCSE 2010, 2011, 2012, 2013, 2015 and 2016 (RCSC has no 2019/2020 Engineering Paper II; 2014 not received). `scripts/me/me_technical2_engineering_{2010,2011,2012,2013,2015,2016}.py` (scratchpad helpers `engwrite.py`, `e2parse.py`; 2010 and 2012 are scans and 2011/2015 convert badly, so those questions were typed from the page images) + SQL + `me_technical2_repeats_engineering_2010_2016.sql` (3 appearances: 2013 MCQ 65 = BCSE 2023; 2010 MCQs 34, 35 = BCSE 2016). These papers already match the latest (2025) layout - 70 MCQ x 1 in four sections + 10 short answers x 3 - so no marks were changed. Real MCQs 66/67/66/67/66/67 (2010→2016) + 21 new; 60 short answers; 13 pictures `public/papers/me/tech2-eng-{2010..2016}-*.png`. Left-out MCQs listed in each module header. Two stems already live in other subject groups (bleaching powder - Bio Science 2019; solar cells - Bio Science 2022) were reworded slightly so Engineering students get their own copy. Live Engineering Paper II bank now 906 rows. Audit clean.
- **Statistics Paper II 2019-2023 loaded (23 Nov 2026, drafts awaiting review):** `scripts/me/me_technical2_statistics_{2019..2023}.py` (scratchpad helper `statwrite.py`, crop helper `statcrop.py`) + SQL + `me_technical2_repeats_statistics_2019_2023.sql` (14 appearances: twelve 2019 MCQs repeat 2020, 2020 MCQ 37 repeats 2021, 2023 MCQ 23 is the Statistics Paper III 2024 question). Built to the 2025 layout from the start (standing rule): 2021-2023 Part II re-cut as 5-mark questions plus one new 5-mark question each; 2019-2020 (10 x 3) set to 5 marks each, multi-part questions split in proportion. 21 charts, plots and tables cropped to `public/papers/me/tech2-stat-{2019..2023}-*.png`; formulas and tables retyped. Unclear MCQs left out (listed in each module header) and every gap filled with a new MCQ, so each year has 70. Real MCQs 52/61/63/65/66 (2019→2023) + 43 new; 38 short answers. Live bank now 554 rows for Statistics Paper II. Audit clean. `tools/t2load.sh` now confirms the test student's subject (subject lock).
- **STANDING RULE - every paper follows the LATEST year's layout, format and marking (founder, 23 Nov 2026: "Don't let me tell you again").** When loading any older paper, check it against the latest paper of that subject/ group: same sections, same number of questions AND the same marks per question. If an older paper's marks differ (e.g. ICT Paper II 2019-2021 had 10 x 3-mark short answers but 2025 has 6 questions = 30, used as 6 x 5), scale each question to the latest marks - key points, the marks shown in the stem, rubric criteria and estimated time - before loading, and say so in the module header. After every load, run the audit query (pattern marks_each vs. marks in the bank, multi-part questions counted as one) and fix any mismatch. Example fix: `supabase/data/me_technical2_ict_marks_2025_layout.sql` (all 59 ICT Paper II short answers set to 5 marks, applied live 23 Nov 2026; generated by scratchpad `ict5.py`). Note: ICT module files still show the printed marks; the data file is applied after them.
- **Before saying a paper/ subject is missing (founder, 22 Nov 2026):** check ALL questions in the database - drafts and `awaiting_review` included, not only published/ live ones or the repo's module files (`scripts/me/load_*` loaders too). Query by specialisation/ paper/ year.
- **Whole passages only in mocks (20 Nov, migration 20261227000100):** the founder publishes drafts one by one; a passage/case-study group is used in mocks only when none of its questions is still waiting (`me_group_complete`). Practice is unchanged.
- **Technical Paper I 2025 loaded (20 Nov, 47 drafts; PDF sent by founder because rcsc.gov.bt now shows a 'Security Notice'/resets connections to Claude — do not work around it, ask the founder for PDFs):** case study (3×10, all), topical any 2 of 3 ×10, 20 GK MCQs (17 real + 8 new; Q13/18/20 left out), Dzongkha comprehension ka 8 + kha 4 + ga 3 + nga 5, translation En→Dz 15; reading 15 min (migration 20261227000200). Printed section marks add to 105 though the cover says 100 (founder told). This PDF's font ADDS a subjoined YA before ོ (སོན→སྱོན): `dz_fix.fix_extra_ya`.
- **Technical Paper I 2020-2024 loaded (20 Nov, 135 real-only drafts, batches 2-6):** modules `me_technical1_<year>.py` with `ADDS_TO_PAPER = True` (builder then keeps the 2025 pattern and skips the per-section count check; PATTERN/RUBRIC shared from the 2025 module). 2020 Dzongkha comprehension NOT loaded (PDF font lost most letters). Uncertain GK items left out per year (listed in each module docstring). `dz_fix.join_lines` joins wrapped PDF lines (Tibetan without spaces); the `ས་སོང→ས་སྟོང` rule is now word-bounded (it had broken ཉམས་སོང and ལག་ཤེས་སྦྱོང་བརྡར; fixed live in General Paper I).
- **Gotcha - two links between exams and exam_attempts (fixed 20 Nov):** `exams.retry_of_attempt` (migration 20261225000100) made PostgREST embeds between `exams` and `exam_attempts` ambiguous, so pages using `exams(...)` from an attempt (written answer page, test history, exam state) and `exam_attempts(count)` (admin exams) got an error and showed "Page not found". Always embed with the hint `exams!exam_attempts_exam_id_fkey(...)` / `exam_attempts!exam_attempts_exam_id_fkey(...)`. Before adding any new foreign key, grep for embeds between the two tables.
- **Launch plan (founder, 20 Nov):** no students until the whole project is built and tested. Only the founder and a few friends on the project test it. After that the founder buys a domain and publishes. Until then, drafts and work in progress are fine to load live; the specialist checks (Dzongkha, lopen, Drungtsho) are still needed before the public launch.
- **Repeated questions (21 Nov 2026, migration 20261231000200):** `question_appearances (question_id, year)` records every year RCSC asked a question (backfilled from `ai_review.source.year`; `build_me_questions.py` adds the year for each real question it loads). **When loading older years: if a question repeats an existing one (same or nearly same wording), do NOT load a duplicate - insert a `question_appearances` row for the existing question** (match by `content_hash` or by reading the stems). Students see a "Repeated question: asked by RCSC N times" label on results; `pick_me_groups` gives repeated questions a higher chance in mocks; founder's list at /admin/questions/repeated (`repeated_questions()`). Load older papers newest year first.
- **Sign-in loop fix (21 Nov 2026, migration 20261231000100):** two countries in a day (BT/IN border networks) no longer forces device confirmation (`security.config.max_countries_24h`, default 2); e-mail device and password-reset links use the implicit flow read by `/auth/link`, so they work in any browser or mail app. The Supabase e-mail templates still use `{{ .ConfirmationURL }}` (changing them needs dashboard permission).
- **Technical Paper III 2025 (20 Nov, drafts, founder sending ~49 PDFs in batches of 10):** Paper III has a pattern per specialisation (migration 20261230000100: `paper_blueprint_sections.specialisation_id`, `my_specialisation()`, `paper_sections_for_me` prefers specialisation → subject group → shared; reading 15 min; test 99_me_spec_patterns). Subject `subject-specialisation` (20261230000200). Loader: `SPECIALISATION`; modules `me_technical3_<spec>_2025.py` with shared `technical3_common.py` (STANDARD pattern 30 MCQ + 4 SAQ×5 + 1 of 2 case studies ×50; own patterns for Animal Science, Cardiology, Clinical Counselling). Batch 1 loaded: Aeronautical, Agriculture Engineering, Animal Science, Architecture (site plan picture), Automobile (3 pictures), Cardiology, Civil, Clinical Counselling. **Biotechnology set aside** (PDF kept in scratchpad; not loaded). Batch 2 loaded: Environmental Science, GIS, Electronics & Communication, Dental Surgery, Electrical (4 pictures), Food Science (own pattern: 5 SAQ × 4), Emergency Medical Response (ECG picture; own Section B 20+20+10), Conservator, Geology (Case I: the paper's FoS 0.86 doesn't follow from its data - noted). No duplicate PDFs in batch 2. MCQs with unconfirmable keys are replaced by new ones (marked new). Batch 3 loaded: Instrumentation & Control, ICT (own pattern: Part II 6 SAQs = one 20-mark group), Mechanical (weld picture), Mechatronic (own: Part II 5 SAQs group; Section B one 50-mark question per case), Horticulture, Mining (own: Part II 5×5 = 25, Section B 45; Bhutan mining-law/ERB/royalty answers flagged for expert check), MBBS, Medical Laboratory Technology (LJ chart + Gaussian pictures). **Microbiology and Biotechnology: questions only.** The safety check stopped Claude writing their answers (twice for Microbiology), so `scripts/me/load_questions_only.py` copies the question text from the parsed PDFs as DRAFTS with no answers (MCQ options all unmarked, no model answers); the founder's expert adds answers in /admin/questions (filter Draft), then Submit → Verify → Publish. Biotechnology 2025 has no MCQ 19: a blank MCQ placeholder keeps 30 marks. Claude must not try to write these answers again. Batch 4 loaded: Physiotherapy, Optometry (cross-cylinder picture), Neurology (own: Section B two compulsory 25-mark questions), Survey Engineering (own: Part II 5×4, Section B any 2 of 3 × 25), Public Health (epi-curve and causes-of-death pictures), Nursing, OT Technologist (own: 50 MCQ, 3 SAQ × 10, Case 20; linked to specialisation `occupational-therapy-technology` - the paper is Operation Theatre Technologist, founder to confirm), Statistics (survey figure), Nutrition & Dietetics (own: Part II six SAQs as one 20-mark group; Section B two compulsory × 25). Batch 5 (21 Nov): 2025 - Veterinary Science (own: Part II any 5 of 6 × 6, Section B any 2 of 4 × 20), Water Engineering (own: Section B any 5 of 6 × 10; channel and sewer pictures), Urban Planning (18 Bhutan-rule MCQ keys FLAGGED, batch name says check first). 2024 (first older-year papers) - Chemistry, Biomedical Engineering, Beautification Officer (6 flagged), and Bio Science **Paper II** 2024 (`ADDS_TO_PAPER`; MCQs 2 and 34 repeat 2025 MCQs 45 and 20, so they were not loaded again - year 2024 added in question_appearances). **Traditional Medicine (Drungtsho): questions only, Drungtsho to add answers** (Claude cannot give reliable Sowa Rigpa keys). 2024: `scripts/me/load_drungtsho_questions.py` copies the clean PDF text (20 MCQ, 6 short answers = 30, 10 long = 50). 2025: the PDF's DDC_Uchen font has no Unicode map (text garbled, same for any copy), so `scripts/me/load_tradmed_2025_images.py` cuts each question out of the page as a webp picture (`public/papers/me/tm2025/`, positions from `pdftotext -bbox-layout`); stems are short placeholders, MCQ options are ཀ ཁ ག ང; 30 MCQ, 4 short answers x 5, choose Case I or II x 50 (the 2025 layout is the current pattern). 2025 MCQs 8 and 9 repeat 2024 MCQs 2 and 6: year 2025 recorded on the 2024 (text) questions; the 2025 picture versions are duplicates the Drungtsho may archive. Batch 6 (21 Nov, founder: the last Paper III PDFs for this round; all four are BCSE **2024** papers, no 2025 ones received for these): Radiology (MCQs 11, 16, 27 replaced), Forestry (MCQs 4, 14, 16, 29, 30 replaced; keys for 3, 12, 24, 28 FLAGGED as Bhutan figures; Case I diameter-class picture; PDF parse fixed for stray numbers), Geology 2024 (MCQs 5, 8, 16 replaced; MCQ 14 fault picture; report-style cases, one item per report section; no repeats of 2025, but landslide/ slope-stability case is a repeated topic), Meteorology and Climate Studies (spec `meteorology-hydrology`; MCQs 7, 13, 16, 23 replaced; pressure map and box plot pictures). Pictures `public/papers/me/tech3-{geo,met,forest}-2024-*.png`. No repeated questions found against the 3504 live ME questions. Agriculture 2024 loaded next (spec `agriculture`; MCQs 13, 26, 28, 29 replaced - unconfirmed Bhutan figures; keys 10 and 27 FLAGGED; MCQ 14 option spelt Zoraptera). Repeated topic: human-wildlife conflict (Agriculture 2024 Case II, General Paper III 2025, Technical Paper I 2021). Founder (21 Nov): if a 2025 paper is missing, use 2024 back to 2010; if a paper has no matching subject on Soma, tell the founder (add new / map to similar / skip) - never guess. 198 older historical_official questions have no source year, so no question_appearances row yet. Drawing answers are uploaded as photos.
- **B.Ed. 2025 loaded (20 Nov, drafts, 5 PDFs from founder):** Papers I and II differ by graduate type, so two internal (inactive) subject groups `bed-general-graduates` (B.Ed. General/Primary + Secondary) and `bed-dzongkha-graduates` (B.Ed. Dzongkha) are set from the student's B.Ed. type (migration 20261229000100; papers me-bed-1/2 group-scoped). All three papers 3 h + 15 min reading, 100 marks (migration 20261229000200 sets Paper III's time, which was missing). Modules: `me_bed1_general_2025` (22 parts) and `me_bed1_dzongkha_2025` (26) - Dzongkha, font-damaged text repaired, every item flagged "Dzongkha teacher MUST check" (grammar answers are best attempts); `me_bed2_general_2025` (25) and `me_bed2_dzongkha_2025` (23) - English: essay 1 of 2, comprehension passage group, 15 grammar MCQs, précis; `me_bed3_2025` (100 MCQs, 4 sections of 25; 9 chart pictures `public/papers/me/bed3-2025-*.png`; 13 unclear/flawed real items replaced by new ones). Loader script takes `PAPER`, `CAT`, `SPEC` for the mock check.
- **Layout audit (21 Nov, founder: every paper in the latest RCSC layout):** a live audit compares each question group's type and marks with the latest pattern (`paper_blueprint_sections`). Fixed: Technical Paper I 2021/2022/2024 Dzongkha comprehension 15 -> 20 and 2023 translation 10 -> 15 (FIT block at the end of `me_technical1_<year>.py`, updated live in place, rubric rebuilt, original marks noted in the stem); Traditional Medicine Paper III 2024 (drafts, updated in place): six single 5-mark short answers and Section B as one 50-mark set (passage, 10 x 5) offered as Case I/II - `load_drungtsho_questions.py` now builds that and no longer overwrites the 2025 layout; migration 20261231000300: mocks never pick current-affairs practice questions (test 99_mocks_rcsc_format). Remaining differences are the 2025 papers' own printed marks (ICT Paper II SAQs 3/6, Traditional Medicine Paper II three 4-mark items, one 5-mark Clinical Counselling question) - correct as RCSC printed them.
- **Questions not chosen (21 Nov, founder: save AI cost):** in "answer any N" mocks the result page marks the questions the student did not choose "Question not chosen during exam" with no upload/evaluate actions; migration 20261231000400 (`question_not_chosen`, `attempt_unchosen_questions`) makes `ensure_written_answer`, `begin_transcription` and `request_answer_evaluation` refuse them (QUESTION_NOT_CHOSEN). Applied live; tested in 99_me_personal_practice.
- **Technical Paper III 2024, batch 7 (22 Nov, drafts):** founder sent 8 of the 10 requested 2024 PDFs (no 2024 Water Engineering or Horticulture; Mechatronic is a new subject - 2025 only). Modules `scripts/me/me_technical3_{survey,civil,electrical,ict,animalsci,mechanical,architecture,ece}_2024.py` (ADDS_TO_PAPER, fitted to each subject's 2025 layout: Survey short answers re-marked 5 -> 4; ICT Part II kept as one 20-mark group; Animal Science short + long answers as in 2025). 348 drafts loaded live, each tagged to its own specialisation only. Replaced MCQs (answers not confirmable): Survey 1; Civil 25; ICT 5, 22; Animal Science 14, 16, 24; Mechanical 9, 12, 16, 28; Architecture 9, 12, 19, 20, 26, 28, 29, 30 (traditional Bhutanese terms/pictures - an architect may restore them with keys); E&C 20, 24. Repeats of 2025 not loaded again, year 2024 recorded (`supabase/data/me_technical3_repeats_2024_batch7.sql`): Survey MCQs 4, 7, 19 and Case 1 (= 2025 Case III); Electrical MCQs 4, 13. FLAGGED: Electrical Case II Q1 (name of Bhutan's wiring regulation); Animal Science long answer 2 (illustrative dairy prices). Pictures `public/papers/me/tech3-{civil,ee,mech,arch}-2024-*`. Next batches the founder was given: 2024 Paper III batch 2 (Automobile, Food Science, Instrumentation, Environmental Science, Mining, Agriculture Engineering, Veterinary, Aeronautical, Conservator, GIS), then batch 3, 4, Paper II groups, General 2021.
- **Technical Paper III 2024, batch 8 (22 Nov, drafts):** of batch 2 the founder found only Food Science, Aeronautical/Avionic and Environmental Science for 2024 (Automobile, Instrumentation, Mining, Agriculture Engineering, Veterinary, Conservator, GIS: try older years). Modules `scripts/me/me_technical3_{foodsci,aeronautical,envsci}_2024.py` (ADDS_TO_PAPER, 2025 layouts; Food Science short answers re-marked 5 -> 4). 135 drafts live (42 + 49 parts + 44), each tagged to its own specialisation only; no repeats of live questions. Replaced: Food Science MCQs 7, 11 (MCQ 14 options fixed); Aeronautical MCQ 5 (two correct options; MCQs 4 and 9 re-typed, 9 with `public/papers/me/tech3-aero-2024-springs.png`); Environmental Science MCQs 19, 20, 22, 24, 30 and short answers 1 (Bhutan Climate Fund), 3 (Bhutan Waste Bank) - Bhutan facts not confirmable. Env Case II Q1 had no marks printed: given 10. FLAGGED: Food Science Case I Q4 (BFDA organic labelling). Picture `public/papers/me/tech3-food-2024-tetrapak.jpg`.
- **Technical Paper III 2024, batch 9 (22 Nov, drafts):** founder now goes year by year (finish 2024, then 2023; a subject missing in a year is left for another year). Sent 7 of 10: Nursing, Nutrition & Dietetics, Urban Planning, Statistics, Clinical Counselling, Public Health, MLT (no 2024 EMR, Dental, Optometry). Modules `scripts/me/me_technical3_{nursing,nutrition,urban,statistics,counselling,publichealth,mlt}_2024.py` (ADDS_TO_PAPER, 2025 layouts; Public Health Part II re-marked 6/3/2/9 -> 4 x 5; Counselling Section B q1 parts a+b merged - builder splits only a-e). 319 drafts live, each tagged to its own specialisation, Paper III only. Repeats of 2025 not loaded, 2024 recorded (`supabase/data/me_technical3_repeats_2024_batch9.sql`): Urban MCQs 1, 2, 4, 9, 10, 14, 15, 20, 24, 30; Nutrition MCQs 4, 10, 11 and Part II 3, 5 (replaced by new short answers so Part II stays 20). Replaced (no single defensible answer or unconfirmable Bhutan facts): Nursing MCQ 12, 26; Nutrition 6, 13, 15, 25; Urban 3, 5, 6, 7, 18, 21, 22, 23, 29 and short answer 1; Statistics 11; Counselling 1, 16, 19, 24; Public Health 7, 9, 12, 18, 23, 25; MLT 1, 5, 7, 11, 15, 18, 22, 25. Pictures `public/papers/me/tech3-{urban,stat,mlt}-2024-*`. Remaining 2024: batch 10 (Physiotherapy, OT, MBBS, Cardiology, Neurology), batch 11 (Paper II groups), batch 12 (Dzongkha category and B.Ed papers); then 2023.
- **Technical Paper III 2024, batch 10 (22 Nov, drafts) - last 2024 Paper III:** founder sent MBBS, Physiotherapy and Drungtsho (Traditional Medicine); no 2024 OT, Cardiology, Neurology. Modules `scripts/me/me_technical3_{mbbs,physio}_2024.py` (ADDS_TO_PAPER, 2025 layouts). 118 drafts live (MBBS 58, Physiotherapy 60), Paper III, own specialisation only. MBBS MCQs 3 and 10 repeated (reworded) in 2025: not loaded, 2024 recorded (`supabase/data/me_technical3_repeats_2024_batch10.sql`). Replaced: MBBS 2, 13, 18, 19, 27, 30 (guidelines differ); Physiotherapy 9, 14, 25, 27. FLAGGED: MBBS Case II xi (four NTCP targets). **Drungtsho 2024 and 2025 were already loaded on 21 Nov as question-only drafts (80, `scripts/me/load_drungtsho_questions.py`, commit efa4b97)** - the founder re-sent the same 2024 PDF; nothing new to load. A Drungtsho adds the answers. Still missing for 2024 Paper III (try older years): Agriculture Engineering, Automobile, Conservator, GIS, Horticulture, Instrumentation, Mining, Veterinary, Water, EMR, Dental, Optometry, OT, Cardiology, Neurology. Next for 2024: batch 11 (Paper II groups), batch 12 (Dzongkha category and B.Ed).
- **Technical Paper II 2024, batch 11 (22-23 Nov, drafts):** founder sent Medical Science, Statistics, Engineering, ICT, Traditional Medicine and Bio Science (Bio Science 2024 was already loaded - same paper; no 2024 Conservator or Nursing). Modules `scripts/me/me_technical2_{medsci,statistics,engineering,ict}_2024.py` (ADDS_TO_PAPER, own subject group only): Medical Science 80, Statistics 79 parts, Engineering 81 parts, ICT 79 parts, all `awaiting_review`. `technical2_common.build_q` now passes MCQ pictures (`image`). Replaced (no single defensible answer/ no correct option/ unconfirmable): Medical Science MCQs 5 (same stem as MLT Paper III 2024 MCQ 4 - stems are unique), 8, 23, 24, 25, 26, 28, 35, 42, 44, 45, 60, 62, 65, 66, 69 and Part II Q4 (ear diagram labels unclear), Q5 (BHSQA counts); Statistics 18, 32, 37, 47, 50, 59, 69, 70 (Part II 10-mark true/false split into two 5-mark questions = 2025's 6 x 5); Engineering 2, 14, 22, 39, 48, 52, 53 (maths retyped from page images; typo fixes listed in the module); ICT 70 (5G year). ICT Part II kept as printed (7 questions = 30 marks vs 2025's 6). Pictures `public/papers/me/tech2-{stat,eng}-2024-*`. **Traditional Medicine Paper II 2024: question-only drafts (40: 30 MCQ, 3 short-answer sets re-marked to 5, 7 written re-marked to 3, changed marks noted in each stem)** via new `scripts/me/load_tradmed2_questions.py` (Paper II version of the Drungtsho loader; text repaired with dz_fix) - accuracy first: a Drungtsho adds the answers (the 2025 Paper II has Claude's best-guess answers, flagged). Next for 2024: batch 12 (Dzongkha category and B.Ed papers); then 2023.
- **Dzongkha category and B.Ed (Dzongkha graduates) 2024, batch 12 (23 Nov, drafts) - 2024 is now complete:** founder sent 5 PDFs. Modules `scripts/me/me_dzongkha{1,2,3}_2024.py`, `me_bed1_dzongkha_2024.py`, `me_bed2_dzongkha_2024.py` (ADDS_TO_PAPER, 2025 layouts, own paper/subject group only). Live, all `awaiting_review`: Dzongkha Paper I 30, Paper II 19, Paper III (Buddhist Studies) 16, B.Ed Paper I (Dzongkha) 26 parts, B.Ed Paper II (English) 23. Dzongkha text repaired from the letter-dropping PDF font with dz_fix plus per-paper fixes; dz_fix misfires 'བདེ་བ་ཆེན་པོ' -> 'བདེ་བླ་ཆེན་པོ' and 'ཨཔ་རོ་རྗེ' -> 'ཨསྤ་རྡོ་རྗེ' were corrected (0 corrupted questions live). Replaced (answer could not be confirmed or stem clashed): Dzongkha I GK(a) 8, 9, 10 and GK(b) 2, 4; Dzongkha II current affairs 4, 7, 9 (one new replacement was itself swapped because its UN-1971 stem was identical to a General Paper II question); B.Ed II Section C III-4; B.Ed I Q2 (ka) 1, (kha) 1, 3, 4, (ga) 3. Buddhist Studies Q3 poetics answers are only a frame. Every Dzongkha answer is Claude's and is flagged for a fluent Dzongkha teacher/Lopen. Still missing for 2024 (try older years): Paper III Agriculture Engineering, Automobile, Conservator, GIS, Horticulture, Instrumentation, Mining, Veterinary, Water, EMR, Dental, Optometry, OT, Cardiology, Neurology; Paper II Conservator, Nursing; B.Ed General-graduate papers and B.Ed Paper III. Next: 2023 (its B.Ed numbering is swapped: Paper I English -> `me-bed-2`, Paper II Dzongkha -> `me-bed-1`).
- **Engineering Technical Paper II 2021-2023 (23 Nov, drafts; round 2 of subject-by-subject):** founder sent 2021, 2022, 2023 (no 2019/2020 Engineering Paper II on RCSC). Modules `scripts/me/me_technical2_engineering_{2021,2022,2023}.py` (ADDS_TO_PAPER, Engineering group only, 70 MCQ + 10 x 3 SAQ each), all `awaiting_review`. Mathematics retyped from page images. Left out and replaced: 2023 MCQs 19, 29, 44, 46, 48, 50, 57; 2022 MCQs 6, 10, 13, 19, 22, 33, 35, 48, 67 (MCQ 18 struck out on the paper itself, not loaded); 2021 MCQ 16 - reasons at the top of each module. No repeats across 2021-2025. Pictures `public/papers/me/tech2-eng-{2021,2022,2023}-*.png`. Once published, Engineering Paper II reaches 5 different mocks (350 MCQ, 50 SAQ).
- **Mock target (founder, 23 Nov; raised to 15 on 28 Nov 2026):** at least **15 different full mocks per paper** (Paper I, II and III separately) for every subject/ group - 45 per student for the 45-day ME Premium. Plan: (1) load every RCSC past paper subject by subject (founder sends ~5 PDFs per round); (2) then generate new RCSC-style questions (drafts, human-verified before publishing) only where a paper is still below 15 mocks. Measure with the "different mocks per paper" query: for each `paper_blueprint_sections` row, published items of that type (passage groups counted once) / question_count, minimum over the paper's sections. Status 23 Nov: Technical Paper I 5; Paper II 1-2 per group; Paper III 1-2 per subject (Civil 7 once its drafts are published).
- **Wrong-subject papers fixed (23 Nov, migration 20261231001500):** founder saw papers of other subjects (e.g. Dental Surgery not getting its own paper). Cause: "Start mock" reopened a still-running mock of the same paper even after the subject changed (the reopen was added in the pause fixes, PR #131); question tags and the picker were right. Now `exam_fits_me(exam)` guards the reopen, the Paused exam list and the "paused mock blocks new mocks" rule. Verified on live by simulating every technical and B.Ed subject (rolled back): each gets only its own Paper III and its own Paper II group. Test `99_mock_subject_switch.sql`. Also renamed specialisation `occupational-therapy-technology` to "OT Technology (Operation Theatre)" - its RCSC paper is the Operation Theatre technologist paper. Subjects with no published Paper III (only drafts awaiting review): Agriculture, Biotechnology, Microbiology, Drungtsho (Paper II too); B.Ed Dzongkha graduates Paper I/II - they get "not enough questions" until the founder publishes the drafts. When checking allocation, always test with a fresh subject switch, not only with tags.
- **Founder's new way of working (23 Nov):** one subject at a time, back through the years (founder sends about 5 PDFs per round; Claude picks which). Round 1 = Civil Engineering Paper III 2019-2023; round 2 planned = Paper II Engineering 2019-2023.
- **Civil Engineering Technical Paper III 2019-2023 (23 Nov, drafts):** modules `scripts/me/me_technical3_civil_{2019,2020,2021,2022,2023}.py` (ADDS_TO_PAPER, 2025 layout, Civil only), all `awaiting_review`: 2019 41, 2020 41, 2021 48, 2022 41, 2023 41. Repeats loaded once, from the latest year; earlier years recorded in `supabase/data/me_technical3_repeats_civil_2019_2023.sql` (7). Replaced MCQs (unclear key, misprint, unreadable figure) are listed at the top of each module; several GATE-style MCQs had image-only options, retyped. Data errors handled and noted: 2020 SAQ3 density 17.5 read as 1.75 Mg/m3; 2019 Case 2 weir crest 505.50 read as 500.50 m. FLAGGED: 2020 Case II (wind on the bus-stand roof) - drawing dimensions illegible, model answer gives method and pressures only; a structural engineer must complete the member sizes. Pictures `public/papers/me/tech3-civil-{2019..2023}-*.png`. Supabase access: the old token stopped working (23 Nov); the founder made a new project-scoped token (Database + Migrations read & write, no expiry) and saved it as the environment's api.supabase.com network secret.
- **Pause exam fixes (23 Nov, founder tested on the phone):** (1) the 'Please don't cheat' reminder never showed - the pause server action refreshes the route, so the exam page switched to its 'This exam is paused' card and unmounted the reminder. Now Pause goes straight to `/dashboard/paused?stage=..&paused=1` and the Paused exam page shows the reminder (`src/components/student/just-paused-note.tsx`, ~6 s or tap 'OK, I understand', then the flag is removed); same from the choose-questions screen. (2) Paused exam listed running exams too - `my_paused_exams()` now returns paused ones only. (3) Pressing 'Start mock' again for a paper with a running mock built a new mock each time (three Paper 3 mocks were left running) - `start_paper_mock` now reopens the running one. Migration 20261231001400 (applied live); tests 99_pause_exam, 99_me_personal_practice, e2e 'Pause exam'. Pause works on every timed exam (PE and ME, all papers); untimed practice has no timer, so no Pause.
- **No Bio Science Paper III (22 Nov, founder checked every year's papers):** specialisation `bio-science` switched off (migration 20261231001300; no students, questions or pattern). Bio Science stays a Technical Paper II subject group (Agriculture, Forestry, Food Science, ...). 47 Paper III specialisations offered.
- **Question allocation is the backbone (22 Nov, founder: "agriculture subject papers shouldn't be seen in medical or Dzongkha ... we cannot afford to make mistakes there"):** audit found every published ME question correctly tagged (Paper III by specialisation, Paper II by subject group, matching topics) and every picker using `entry_fits`. Migration 20261231001200: `entry_fits` no longer exempts staff (the founder's super_admin account saw every subject mixed; the student area now follows the account's own entry for everyone, admin pages unaffected); last-minute summary and notebook filtered by entry (the notebook no longer shows another entry's notes; the earlier merge-by-paper-number was reverted); trigger `questions_allocation` refuses publishing an ME question without its paper / specialisation (Paper III) / subject group (Paper II) or with a specialisation outside its group; also fixed the last-minute key past-paper list (alias clash made it fail for premium students). Test 99_allocation (admin with Medical entry, Medical, Agriculture and Dzongkha students). Never add a staff bypass to the student area again.
- **Pause exam (22 Nov, founder):** every timed exam has a Pause button next to the timer (`exam-room.tsx`); answers are saved, then `pause_attempt` stores the seconds left and the timer stops. Migration 20261231001000: paused attempts are never closed for time (`close_if_expired`), triggers refuse answers/pages/submission while paused (ATTEMPT_PAUSED) and refuse starting another `kind = 'mock'` exam while one is paused (PAUSED_EXAM_EXISTS: "Finish your paused exam first"); `resume_attempt` sets a new deadline = now + seconds left; time spent leaves out paused time (migration 20261231001100: Continue also moves `started_at` forward by the pause, so reading time on "answer any N" papers is kept). The "choose your questions" screen has the same Pause button (`components/exam/pause-button.tsx`). Grey "Paused exam" tile + page `/dashboard/paused` (`my_paused_exams`, also lists exams still running). Opening a paused exam shows its Continue button. The "Continue where you left off" box was removed from the PE and ME home (founder). Home tiles: ME = My answers, Paused exam / My scores, Current affairs / Last-minute summary, Your notebook; PE = My scores, Current affairs / OMR, Paused exam / Last-minute summary, Your notebook. No time limit on a pause (founder decision); instead, after pausing, a 4-second "Please don't cheat, this is a practice exam" message shows before the Paused exam page.
- **Your notebook (22 Nov, founder):** brown tile (same size as the others) on the PE and ME home (`exam-flow.tsx`), page `/dashboard/notebook?stage=PE|ME` (`src/components/student/notebook.tsx`). Migration 20261231000800 `my_notebook(stage)`: every multiple-choice question answered correctly in a submitted test/practice, plus ME written answers AI-marked at 60% or more (best mark shown, model answer included); one note per question; only the student's own; nothing they have not already seen in a result. PE grouped by subject; ME: first a choice of Paper I/II/III (the student's papers), then that paper's notes grouped by topic (migration 20261231000900; each ME paper has only one broad subject). One box per paper number: notes from an earlier entry's paper go under the same number (`notebookPapers`/`notesForPaper`). The PE "Question of the Day" tile was merged into "Current affairs" (same page).
- **Time warnings (22 Nov, founder approved):** timed papers show a banner at 30, 10, 5 and 1 minutes left (`dueTimeWarnings` in `src/lib/exam/logic.ts`; skipped if the paper was opened later than that point), and the timer turns orange at 10 minutes and red at 5. Auto-submit at time-up and the 15-minute photo window are unchanged.
- **Sections in RCSC order (22 Nov, founder: "Should be in sequence Section 1, 2, 3, 4 or Part 1, 2, 3 ... check this on all papers"):** the Practise buttons on each ME paper page now follow the paper's sections (`typesInPaperOrder` in `paper-home.tsx`; they were alphabetical by question type). Every live pattern (`paper_blueprint_sections.sort_order`) was checked and is already in sequence. Migration 20261231000700: current-affairs questions are no longer listed or picked as a section of a paper (they showed as an extra "Short answers" in General Paper II); they stay in News.
- **AI cost controls (21 Nov, founder: "If it helps then okay. But shouldn't have any problem to the students"):** migration 20261231000500: the first handwriting reading + 2 re-reads per answer are free (`evaluation.config.free_rereads`), each further re-read uses one AI evaluation; an improved answer uses one (once per evaluation). Recorded in `ai_allowance_uses`, counted by `my_evaluation_allowance`, refunded by the server if the AI work fails. Students can always correct transcribed text by hand for free. Half-price batch marking of mocks was tried and REJECTED by the founder ("People don't like waiting for hours"): migration 20261231000600 makes all marking instant again; `evaluations.delivery/batch_id/batch_submitted_at` are unused leftovers. Do not propose delayed marking again. Founder (21 Nov): "Accuracy is priority" - keep marking at full effort on the top model; do not lower effort or switch the marking model to save cost.
- **Latest-layout rule for loaders:** only the module of a subject's LATEST paper sets its pattern; every older-year module must set `ADDS_TO_PAPER = True` (Geology 2024 had overwritten the 2025 label - fixed). Subjects whose latest paper is 2024 (Agriculture, Chemistry, Biomedical, Beautification, Radiology, Forestry, Meteorology): 2024 sets the layout; 2023 and older must use ADDS_TO_PAPER.
- **General category 2022-2024 loaded (21 Nov, real questions only, awaiting review; `ADDS_TO_PAPER` into the 2025 banks):** Paper II `me_general2_{2024,2023,2022}.py` (32 each; uncertain or time-bound GK MCQs left out and REPLACED by new ones of the same kind, keys N1..N9, so every year keeps 20 MCQs); Paper III `me_general3_{2024,2023,2022}.py` (10/9/12 questions, 2022 and 2024 offered 5 Part A questions); Paper I Dzongkha `me_general1_{2024,2023}.py` (same six-question layout as 2025; text copied from the PDFs with dz_fix plus per-paper fixes, model answers by Claude flagged for a Dzongkha reader; generator scripts in scratchpad `tools/p1parts.py`, `tools/p1emit.py`). **Founder rule (21 Nov): older-year questions always follow the format and marks of the LATEST paper; left-out questions are replaced by new ones of the same kind.** 2022 Paper I used an older layout (essay 20, letter 15, comprehension 15, translation from Choekey 20, GK 30): `me_general1_2022.py` loads its 2 essays at 30, 2 letters at 20 (original marks noted in the stem) and the comprehension (5 x 3); the Choekey translation and the GK section are not loaded (no such sections in the latest paper). Reloading a module does not delete its earlier rows: delete the unpublished batch first (check exam_questions does not use it). No word-for-word repeats; repeated topics: tourism SDF (P2 2022 C1, P3 2023 B1, P3 2022 B1), emigration/attrition (P2 2022 B3, P2 2023 C2, P3 2023 B5), LDC graduation (P3 2022 B3, P3 2023 B4), youth unemployment (P3 2022 B6, P3 2024 B2), community vitality (P3 2023 A1, P3 2024 A5), media and democracy (P3 2022 A3, P3 2024 A2), Ugyen Wangchuck and the monarchy (P3 2022 A4, P3 2024 A3), NCDs/health (P2 2023 C4, P2 2024 A).
- **Technical Paper II 2025 (20 Nov, drafts, PDFs from founder):** one module per subject group `scripts/me/me_technical2_<group>_2025.py` (shared `technical2_common.py`; parser in scratchpad `tools/t2parse.py`). Loaded: Bio Science 80, Medical Science 80 (2 diagram questions with pictures in `public/papers/me/`), Engineering 81 (maths retyped from page images), ICT 76, Conservator 79 (Part II any 6 of 9), Statistics 79, Nursing 100 (3 topic sections, 150 min). Uncertain MCQs left out and replaced by new ones of the same kind (listed in each module). **Traditional Medicine loaded (67 drafts, founder had no Drungtsho):** every answer is Claude's best guess on a specialist Gyud-zhi paper and carries a 'Drungtsho MUST check' issue; written answers are outlines; never publish before a Drungtsho checks. Migration 20261228000100: pattern + timing per subject group (`paper_group_settings`, `paper_blueprint_sections.subject_group_id/topic_slug`, `paper_sections_for_me`, `my_subject_group`, `paper_fits_me` - fixes Technical II/III mocks that could never start). Loader: `SUBJECT_GROUP`, `GROUP_TIMING`, pattern `topic`, question `image`, decimal part marks.
- **Next work:** load the other ME categories from https://rcsc.gov.bt/bcse-past-question-papers/ (Technical, then B.Ed.), then older years 2024 → 2010 per category; PE batch 6+ toward 3,000 later.
- Follow the founder's standing rules below (automatic follow-on changes with the checklist; changes apply to current users immediately; DB updates without asking, except destructive ones).

## Where we stopped (18 Nov 2026)

- **ME entry (founder + RCSC examination board, 20 Nov):** Administrative, Finance and PGDE share the same common papers → first ME screen shows one box "PGDE and Services" (`/dashboard/me?cat=services`) that opens the three. Other boxes: Dzongkha, B.Ed., Technical. (UI only; categories unchanged in the DB.)
- **B.Ed. three sections (founder, 20 Nov):** B.Ed. General / Primary, B.Ed. Secondary, B.Ed. Dzongkha (specialisations of `bed`; migration 20261216000100, applied live). Paper I same for all; Paper II "Subject Paper" is subject-wise with the same pattern (subjects come from the RCSC PDFs as they are loaded); Paper III Teacher Aptitude Test for all.
- **ME is Premium only (founder, 20 Nov):** no Free plan for ME. Without ME Premium, /dashboard/me shows the student's papers locked (titles from `exam_papers`) and "Join ME Premium" (`MeLocked`). Migration 20261215000100 (applied live): AI evaluations for free accounts = 0 (Admin → Evaluations can change it), no free ME samples or exams. PE keeps Free.
- **ME question loading (from 20 Nov):** RCSC past papers are fetched by Claude from https://rcsc.gov.bt/bcse-past-question-papers/ (founder approved; use `rcsc.gov.bt`, not `www.`; PDFs stay in the scratchpad, never committed). Batch module per paper in `scripts/me/` (pattern, rubric, real questions with `real=True`, similar ones with `parent`), built by `scripts/me/build_me_questions.py` into `supabase/data/*.sql` (checks: key points add up to the marks, enough questions per pattern section). Real questions: origin `historical_official`, year only in `ai_review.source` (never shown). Loaded as `awaiting_review` with `ai_review.batch`; the founder publishes with the batch button (the review page now lists every batch question). **Done: 2025 General Paper III (9 real + 9 similar, pattern Part A any 2 of 4, Part B any 3 of 5, 20 marks each).** **One part per screen (founder, 20 Nov):** the builder splits each question into one row per part (a)/(b)/(c) (marks from "(N marks)", key points by letter prefix, rubric scaled), linked by `passage_group` and ordered by `passage_position`; a shared introduction is repeated in each part's stem and folded in the exam room. Practice gives one part; mocks pick whole questions with all parts (`pick_me_groups`, migration 20261221000100). Live: the 18 combined Paper III questions were archived and replaced by 42 parts (`supabase/data/me_general3_2025_parts.sql`, approval carried over). **2025 General Paper II loaded (20 Nov, drafts):** case study (explicit `group`, 4 questions sharing the article; a new Soma practice case study too), topical (any 2 of 4), subjective (any 2 of 4), 20 MCQs (16 real + 20 new; real D6, D8, D13, D15 and C2 left out: picture/diagram or answer not certain). Mixed papers (migration 20261223000100): MCQ sections in mocks (auto-marked), mock total = paper total when questions are chosen (`attempt_total_for_choice` trigger), mock % adds MCQ marks. The choose screen also lists sections answered in full. **2025 General Paper I (Dzongkha) loaded (20 Nov, drafts, 26 parts):** essay (1 of 2, 30), formal writing (1 of 2, 20), précis (10), language and spelling (parts a+b, 10), comprehension (passage + 5×3), translation (15); types essay / long_answer / descriptive / short_answer / passage / translation; reading 15 min (migration 20261224000100). Essay and letter model answers are outlines. **Every Paper I item carries a "fluent Dzongkha check" issue; grammar Q4 answers especially need a Dzongkha teacher.** Open question for the founder: Paper I cover says writing time 3 h 45 min but instruction 1 says 3 hours (site keeps 3 h). Next: other categories (Dzongkha, Technical, B.Ed.) and older years.
- **Choose your questions, like the exam hall (founder, 20 Nov):** mocks with "answer any N" sections open on the whole question paper (`ChoosePaper`, `src/lib/exam/choice.ts`): a big amber notice with per-part counters, a "Choose this question" button per question, "Start writing" locked until each part has exactly N. Reading time from `exam_papers.reading_minutes` (15 for General Papers II and III, from the 2025 papers) is added to the mock's time and shown as an amber "Reading" timer. Then only the chosen questions are written, one part per screen; "Question paper" in the exam room's top bar reopens the paper to read again or change the choice. DB: `exam_questions.choice_group/choose_any/section_order`, `exam_attempts.chosen_groups`, `choose_mock_questions()` (migrations 20261222000100/0200, applied live).
- **Personal ME practice (founder, 20 Nov):** students never browse the ME bank (`/dashboard/written` redirects students to /dashboard/me; staff keep the list). Paper page type buttons → `start_paper_practice(paper, type)`: a question the student has not seen, preferring ones fewest other students have had (`pick_me_questions`). Mock paper → `start_paper_mock(paper)`: a personal exam (owner = student, kind mock) built from `paper_blueprint_sections` (the paper's RCSC pattern: sections, type, count, marks each, "answer any N"); time/marks from `exam_papers`. No pattern or too few questions → no mock button (`paper_mock_ready`). **When loading ME PDFs: insert the pattern into `paper_blueprint_sections` and fill the bank (300–500+ per paper).** Migration 20261219000100 (applied live).
- **Resume exactly where left off (founder, 20 Nov; PE and ME):** reopening an unfinished test opens the question last open on that device (`soma:attempt:<id>:pos` in localStorage), else the first unanswered one (`src/lib/exam/resume.ts`). Answers are saved on the server; the timer keeps running from the original deadline.
- **ME home has no "Start here / Your first written answer" box (founder, 20 Nov):** the paper cards are the way in; the coloured box shows only to continue an unfinished ME paper ("Continue where you left off").
- **ME "Retry my mistakes" (founder, 20 Nov):** on an ME mock result, `MeResultPanel` shows "Fix your mistakes" with skipped / wrong (MCQ) / below-half-marks (AI-marked written) counts and a "Retry my mistakes (N)" button → `start_me_retry()` builds an untimed personal practice (`exams.retry_of_attempt`) with only those questions (chosen questions only). Not-yet-marked written answers are reported, not included. A retry's result shows "Before → Now" per question (`me_retry_compare`). ME results end with "Back to Paper N" (paper page) instead of "Back to menu". Migration 20261225000100 (applied live).
- **Scores and history per exam (founder, 20 Nov):** My scores (`/dashboard/analytics`) and test history (`/dashboard/history`) show one exam only: `?stage=PE|ME`, else the exam the student is in (`lastStage`). `forStage()` in `src/lib/analytics.ts` filters subjects, topics, tests and recomputes totals. ME scores also show `MeOverall` (papers) and the written-answer section; PE never shows ME and vice versa. Tiles and result pages link with the right stage.
- **No Question of the Day in ME (founder, 20 Nov):** ME students keep the current-affairs news; the QOTD box is hidden on the current-affairs page when the student's exam is ME, the ME daily plan no longer adds it (`ensure_today_plan`, migration 20261220000100, applied live), and the ME Premium feature reads "Current affairs: daily Bhutan and world news". PE unchanged.
  Follow-up migration 20261220000200 (applied live) removed the QOTD from ME plans already made for today. Open: the ME daily plan's written item still picks by the student's own attempts only; switch it to `pick_me_questions` once ME questions are loaded.
- **No subject-group step for Technical (founder, 20 Nov):** after the specialisation the entry is complete; the Paper II group comes from `specialisations.subject_group_id` (Soma's proposed grouping, marked unverified with a review note; admins change it in Exam structure). Migration 20261218000100 (applied live) also cleared `profiles.subject_group_id` so everyone follows the specialisation.
- **ME paper page + overall progress (founder, 20 Nov):** paper card → `/dashboard/me/paper/[paperId]` (`PaperHome`, ME Premium only; Mock paper first, then Practise, then My progress): Practise by question type (→ `/dashboard/written?paper=&type=`), Mock paper (latest published `kind='mock'` exam for the paper; time/marks shown when `exam_papers.duration_minutes/max_marks` are set), "My mock papers" list with ↑/↓, My progress (answers marked, average of the last 10 marked answers, Strong ≥70% / Work on <50% by question type and topic, ≥2 answers). ME home: `MeOverall` below the cards = papers combined with `weightage_percent`, bars per paper, "Focus next" (biggest weighted gap or not started). Data: `my_me_progress()` (migration 20261217000100, applied live). No reset; no past papers or years shown to students.
- **"Exam Room" badge (founder, 20 Nov):** each Paper I/II/III card shows a small "EXAM ROOM" badge (door icon) next to the paper name, on every category (locked cards too).
- **Paper I / II / III cards (founder, 20 Nov — replaces the "no Paper words" rule below for the ME home):** after choosing their entry, students see "Your papers": Paper I, II, III in one charcoal colour (`PaperCards`, `PAPER_CARD`, founder chose charcoal), different from the ME rose. Subtitle = paper title from the DB (descriptions to be improved once ME PDFs arrive). Premium: tap → `/dashboard/written?paper=<id>`; without Premium: locked → Join ME Premium.
- **No "Paper I/II/III" words for students (founder, 20 Nov):** until the founder sends real ME papers, student screens and the public ME page do not name Paper I/II/III ("Subject group" instead of "Paper II group"). Admin screens still use the paper names. Text only; nothing in the DB changed.

- **Founder admin account has complimentary PE Premium until ~20 Dec 2026 and ME Premium until ~19 Dec 2026** (for testing; entitlement notes "Founder testing of PE Premium" / "… ME Premium").

- **Passages shown once (20 Nov, live):** `get_attempt_paper` returns `passage_group` (migration `20261214000100`);
  `src/lib/exam/passages.ts` folds the shared passage on later questions ("Same passage as Question N · tap to read it
  again"). Applies to all existing passage questions. Preview: `/dev/exam-preview?sample=passage`.
- **Dzongkha passages (founder, 20 Nov):** from batch 6 make each Dzongkha passage a DIFFERENT text type, like the real
  PE (notice, letter, short news report, story, speech), longer and with detail/meaning/main-idea questions. The
  batch 4–5 passages (Karmo's family, Bumthang tshechu) stay.

- **PE format (RCSC) - founder rule 30 Nov: every PE question follows the real paper's format, style and marking.**
  Taken from the official 2010 and 2011 papers (the only PE papers RCSC published; `source_documents`):
  - Paper: 100 MCQs, 4 options, 1 mark each (100 marks). Time 150 min is from a search listing, not yet confirmed.
    Negative marking: not stated anywhere we have - do not invent it.
  - **English 25:** 1 passage × 5, then about 5 grammar, 5-7 vocabulary (usage, word pairs, word meanings), 5 synonyms
    (word in CAPITALS in a sentence), 5 antonyms.
  - **Logic / Aptitude 25:** a spread - ordering and ranking, percentages, letter/number series, number patterns,
    analogies, word puzzles, logical puzzles, counting, fractions, ratio, quantitative comparison, directions, time,
    general awareness (2-3), one figure-series picture.
  - **Data Interpretation 25:** mostly reading real-looking charts and tables (bar 5-7, line 5-6, tables 4-5,
    pie/distance-time/scatter), plus a few averages/statistics, choosing the right graph, 1-2 figure series.
  - **Dzongkha 25 - all in Dzongkha, options ཀ ཁ ག ང, no English answers:** 5 comprehension (one passage),
    5 synonyms (མིང་གཞན), 5 antonyms (འགལ་མིང), 5 word usage (fill the blank with the right word, often honorific usage),
    5 grammar and spelling (particles, grammar rules).
  - From batch 7 each batch is one complete PE paper of 100 (25 per section) in this mix. Dzongkha passage text type
    changes each batch (batch 6 notice; next a letter). English glosses in brackets may stay to help reviewers, but
    no question may test English meaning of a Dzongkha word.

- **Technical Paper III 2020 COMPLETE - round 3 loaded (1 Dec 2026, drafts, 11 papers, 518 parts).** Physiotherapy (64),
  Public Health (63; figure `tech3-ph-2020-covid-tests.png`), Nursing (52; figures `tech3-nursing-2020-{ecg,oxygen}.png`),
  Optometry (51; figure `tech3-optom-2020-visual-field.png`), Traditional Medicine (47 questions-only drafts; pulse figure
  `tech3-drungtsho-2020-pulse.png` for MCQs 16-17; the paper has no MCQ 6 -> blank item for the Drungtsho; 7 repeat MCQs
  skipped), Aeronautical (44; figures `tech3-aero-2020-{switches,logic,symbol}.png`), Statistics (43; figures
  `tech3-stat-2020-{boxplot,histogram}.png`; 12 MCQs replaced - wrong/missing printed answers), Urban Planning (41; figure
  `tech3-urban-2020-transect.png`), Agriculture (38), Radiology (38), Veterinary Science (37; 2025 layout, mostly repeats).
  Modules `scripts/me/me_technical3_*_2020.py`. Repeats `supabase/data/me_technical3_repeats_2020_r3.sql` (57 patterns incl.
  Traditional Medicine). `load_drungtsho_questions.py` now reads the 2020 layout ('(ཁ)' answer example over two lines,
  figure instruction between MCQs, part-marked short answers, cases without a lead line, missing question numbers) - 2021
  and 2022 output checked byte for byte unchanged. 2020 totals: 3 rounds + Civil (loaded earlier), 172 repeat
  appearances. Flagged for experts: Physio Case I score misprints (Trunk Control 25/25, Fugl-Meyer), Case II stage/
  modality; Public Health SAQ 1c GeneXpert, Case II contact tracing; Nursing MCQ 22 ECG key, SAQ 4 device labels (low-res);
  Optometry MCQs 3/8/9/23, Case I lens powers, field read as right eye; Statistics MCQs 10/11 and Case I printed means
  removed (wrong in the paper); Urban MCQs 6/22; Agriculture MCQs 13/18, SAQ 4c certification; Radiology MCQs 7/18, Case
  II Q3 possible repeat; Aeronautical Case I Bhutan aircraft/licence examples; Vet ND schedule and anaesthetic doses.
  **Next:** 2019 Paper III (founder's screenshot of the RCSC 2019 list) and the missing-subjects decision (Pharmacy,
  Audiology, Occupational Therapy, Genetics, Fishery, Dairy, Renal, Forensic).

- **Technical Paper III 2020, round 2 loaded (1 Dec 2026, drafts awaiting review, 10 papers, 401 parts).** GIS (24; most
  of the paper repeats later years), Geology (36; figure `tech3-geology-2020-contour-beds.png`), Horticulture (43), ICT (48;
  figures `tech3-ict-2020-{routers,uml}.png`), Law (56), MBBS (57), Mechanical (36; figures `tech3-mech-2020-{mitre-gears,
  stress-cycle}.png`), MLT (35; figure `tech3-mlt-2020-hb-lj-chart.png`), Microbiology (29 questions-only drafts; MCQ 5 is a
  repeat), Mining (37; figure `tech3-mining-2020-boxcut.png`). Modules `scripts/me/me_technical3_*_2020.py`. Repeats
  `supabase/data/me_technical3_repeats_2020_r2.sql` (56 patterns). `load_questions_only.py` now (1) skips repeated MCQs listed
  under "repeats" in the input JSON instead of adding a blank "write a question" item (one such blank draft, created by
  mistake minutes earlier and never used, was removed), and (2) puts the YEAR in case-group names - Microbiology 2020 and
  2021 had shared a case group; fixed live by `supabase/data/me_technical3_questions_only_case_groups_fix.sql` (labels only).
  Flagged for experts: ICT Case II Q7 (172.16.7.0/22 is not a /22 boundary), ICT UML labels (low resolution), MLT LJ chart
  readings and SARS-CoV-2 tests used in Bhutan, Law Bhutan keys (MCQs 22/23/25/38/44/50) and Case II Art 33 details, MBBS
  drug doses, Geology SAQ 3 (no reserve figures) and Case I illustrative figures, Mining Case I PFS assumptions, Horticulture
  Bhutan keys (MCQs 5/14/16), Mechanical SAQ 3a reading. **Next 2020 round 3:** Nursing, Optometry, Physiotherapy, Public
  Health, Radiology, Statistics, Traditional Medicine (questions only), Urban Planning, Veterinary Science, Aeronautical;
  then round 4: Agriculture.

- **Technical Paper III 2020, round 1 loaded (1 Dec 2026, drafts awaiting review, 10 papers, 416 parts).** Animal Science
  (2025 layout: 6 SAQ x 6 incl. new bloat/Newcastle/brucellosis, four 20-mark long answers from the broiler and piggery
  cases), Architecture (figures `tech3-arch-2020-{mcq30,site}.png`), Biomedical, Chemistry (8 structure figures
  `tech3-chem-2020-*.png`), Clinical Counselling (Section B re-laid to eight 10-mark questions), Dental Surgery (mostly
  repeats: 22 parts), Electrical, ECE (figures `tech3-ece-2020-{comparator,diodes}.png`), Environmental Science, Forestry.
  Modules `scripts/me/me_technical3_{animalsci,architecture,biomedical,chemistry,counselling,dental,electrical,ece,envsci,
  forestry}_2020.py`. Repeats `supabase/data/me_technical3_repeats_2020_r1.sql` (59 appearances; Dental 2020 Case II = the
  2023/2025 lip-blister case, 7 parts). Flagged for experts: Animal Science illustrative costs, MCQs 1/4/28; Architecture
  Case I Dzongkha names, Case II UV-2 reading, MCQs 5/28; Biomedical SAQ 1, MCQs 8/12/26; Chemistry SAQ 4b (0.5 N from
  0.1 N impossible), Case I Q5 stock assumed 1000 ppm, MCQ 23; Counselling B8 suicide-intervention steps, MCQs 6/7;
  Dental Case I NYHA-vs-AHA prophylaxis wording, MCQ 25; Electrical MCQs 5/13/22/25, Case I design assumptions; ECE MCQs
  5/8/10; Env Sci park zones, MCQs 5/6/30; Forestry Case I altitude band misprint, MCQs 17/20. **Next 2020 round 2:** GIS,
  Geology, Horticulture, ICT, Law, MBBS, Mechanical, MLT, Microbiology (questions only), Mining.

- **RCSC 2020 Paper III list (37, founder's screenshot 1 Dec 2026):** Animal Science, Architecture, Audiology*, Biomedical,
  Chemistry, Civil (ALREADY LOADED), Clinical Counselling, Dental Surgery, Electrical, ECE, Environmental Science,
  Fishery*, Forestry, GIS, Geology, Horticulture, ICT, Law, MBBS, Mechanical, MLT, Microbiology (questions only), Mining,
  Nursing, Occupational Therapy*, Optometry, Pharmacy*, Physiotherapy, Public Health, Radiology, Statistics, Traditional
  Medicine (questions only), Urban Planning, Veterinary Science, 'Questions for Endo' (founder: skip), Aeronautical,
  Agriculture. (* not on Merit Guide yet.) 31 to load. Round 1 asked for (1 Dec): Animal Science, Architecture,
  Biomedical, Chemistry, Clinical Counselling, Dental Surgery, Electrical, ECE, Environmental Science, Forestry.
  Round 2: GIS, Geology, Horticulture, ICT, Law, MBBS, Mechanical, MLT, Microbiology, Mining. Round 3: Nursing,
  Optometry, Physiotherapy, Public Health, Radiology, Statistics, Traditional Medicine, Urban Planning, Veterinary
  Science, Aeronautical. Round 4: Agriculture.

- **Technical Paper III 2021 COMPLETE - round 4 loaded (1 Dec 2026, drafts awaiting review, 2 papers, 90 parts).** Urban
  Planning (40 parts: 11 real + 14 new MCQs - most replaced items asked Bhutan rules/standards that could not be confirmed;
  figures `public/papers/me/tech3-urban-2021-{land-use-model,thimphu-map,lhuentse-map}.png`) and Veterinary Science
  (50 parts, 2025 layout: 20 MCQs, 6-mark SAQs with two new (anthrax, babesiosis), 4 long questions x 20 built from the
  CNVR and microchipping/registration cases). Modules `scripts/me/me_technical3_{urban,veterinary}_2021.py`. Repeats
  `supabase/data/me_technical3_repeats_2021_r4.sql` (18 appearances: Urban 5, Vet 11 items incl. both parts of the 2022
  strangles question). 2021 totals: 41 papers' worth across 4 rounds, 137 repeat appearances. Flagged for experts: Urban
  MCQs 2/16, SAQ 1b/2b, Case II place details, Thimphu map is low resolution; Vet MCQ 10, SAQ 1c (IBD days), SAQ 2a
  doses, Bhutan CNVR/ear-notch/microchip-site/registration details. **Next:** 2020 Paper III - ask the founder for the
  RCSC 2020 list screenshot, then ~10 PDFs per round; then the missing subjects decision (Pharmacy, Audiology, OT,
  Genetics, Fishery, Dairy, Renal, Forensic).

- **Technical Paper III 2021, round 3 loaded (1 Dec 2026, drafts, 10 papers, 466 parts).** Microbiology (QUESTIONS ONLY,
  36 drafts; input `scripts/me/session-tools/archive/microbio2021_questions.json`), Traditional Medicine (QUESTIONS ONLY,
  45 drafts; `scripts/me/load_drungtsho_questions.py` now reads the 2021 case wording and takes an optional 4th argument
  of repeat MCQ numbers to skip - 2021 used `4,8,9,11,17,23,24,30`), Mining, Nursing, Nutrition and Dietetics,
  Optometry, Physiotherapy, Public Health, Radiodiagnosis, Statistics. Modules
  `scripts/me/me_technical3_{mining,nursing,nutrition,optometry,physio,publichealth,radiology,statistics}_2021.py`
  (4 helper agents; brief `t3_2021c/BRIEF.md`; helper `scripts/me/session-tools/fillmcq.py`). Figures
  `public/papers/me/tech3-{mining,stat}-2021-*.png`. Repeats `supabase/data/me_technical3_repeats_2021_r3.sql`
  (45 appearances): Radiology 13, Physio 10, Traditional Medicine 8 MCQs, Mining 7, Optometry 6 rows (3 items), Nutrition
  1, Statistics 1. Re-layouts: Mining -> 5 SAQ (one new) and cases 45; Nutrition cases -> two compulsory 25-mark cases;
  Radiology, Optometry, Physio cases re-marked to 50 after repeats were dropped; Statistics Part II (one ANOVA problem)
  -> 4 x 5. Replaced MCQs (marked new): Mining 18 (mostly Bhutan rule details - expert review), Nutrition 10, Public
  Health 8, Optometry 7 left out/6 new (MCQ 10 instrument photo unidentified), Statistics 6, Physio 5, Radiology 5,
  Nursing 4. Public Health Case I Q2 blanks a-f replaced (Bhutan TB figures unconfirmable). Flagged for experts:
  Mining Case I map readings and Case II estimates; Optometry Case II acuities read from spreadsheet-date misprints;
  Statistics MCQ 12 expected frequencies, Case II units; Radiology MCQs 2/20/26/28 and heavy Case II re-marking;
  Public Health Case II COVID dates, SAQ 3 (90-90-90 is the 2020 target); Physio burn % and drugs; Nursing Case II
  calcium dosing; Nutrition menu calorie estimates. **Next 2021 (2 left on Merit Guide):** Urban Planning, Veterinary
  Science. Then 2020 Paper III (founder's screenshot of the RCSC 2020 list needed) and the missing subjects decision.

- **Technical Paper III 2021, round 2 loaded (30 Nov 2026, drafts awaiting review, 10 papers, 447 parts).** Food Science,
  Forestry, GIS, Geology, Horticulture, ICT, Law, MBBS, Mechanical, Meteorology & Climate. Modules
  `scripts/me/me_technical3_{foodsci,forestry,gis,geology,horticulture,ict,law,mbbs,mechanical,meteorology}_2021.py`
  (5 helper agents; brief `t3_2021b/BRIEF.md` in the session scratchpad). Figures `public/papers/me/tech3-{gis,horti,ict,
  mech}-2021-*.png`. Repeats `supabase/data/me_technical3_repeats_2021_r2.sql` (32 appearances): MBBS 13 (5 MCQs, 3 Case I,
  5 Case II), GIS 6, Forestry 6, Law 3, Mechanical 2, Horticulture 1, ICT 1. Re-layouts: Food Science short answers -> 2025
  layout 5 x 4 (re-marked + one new SAQ); MBBS Case I and II and Horticulture Case II re-marked to 50 after repeats were
  dropped (MBBS Case II: 7 remaining questions re-marked, deeper key points). Replaced MCQs (marked new): MBBS 12, Forestry
  7, Geology 7, Law 6, GIS 5, Horticulture 5, Mechanical 5, Food Science 3, Meteorology 3, ICT 2. Flagged for experts:
  MBBS drug doses (MgSO4, anti-D, labetalol), Case I diagnosis (no gestational age), SAQ 3a; Law MCQs 13/24/25/50
  (Bhutan keys); Geology SAQ 2-3 and Case I reserve figures, MCQs 20/22/25; Forestry Case II Q4 (PES pilots), Case I
  die-back causes, MCQs 5/21; Horticulture MCQs 2/5/9/25 and Bhutan case answers; ICT Part II Q1 (RMA-Ripple),
  Case II IP plans; Meteorology MCQ 24, Case I Q1 (Cyclone Aila); Mechanical MCQs 12-14, Case II overlaps 2022
  Industry 4.0; Food Science MCQs 6/29; GIS MCQ 16. **Next 2021 round (12 left):** Microbiology (questions only),
  Mining, Nursing, Nutrition and Dietetics, Optometry, Physiotherapy, Public Health, Radiodiagnosis, Statistics,
  Traditional Medicine (questions only), Urban Planning, Veterinary Science.

- **Technical Paper III 2021, round 1 loaded (30 Nov 2026, drafts awaiting review, 10 papers, 428 parts).** Aeronautics &
  Avionic, Agricultural Engineering, Agriculture, Architecture, Biotechnology (QUESTIONS ONLY, 36 drafts via
  `scripts/me/load_questions_only.py ... 2021`, input `scripts/me/session-tools/archive/biotech2021_questions.json`),
  Clinical Counselling, Dentistry, Electrical, ECE, Environmental Science. Modules
  `scripts/me/me_technical3_{aeronautical,agriengg,agriculture,architecture,counselling,dental,electrical,ece,envsci}_2021.py`
  (5 helper agents; brief in the session scratchpad `t3_2021a/BRIEF.md`). Figures `public/papers/me/tech3-{aero,arch,
  dent,ece,elec}-2021-*.png`. Repeats `supabase/data/me_technical3_repeats_2021_r1.sql` (33 patterns, 42 appearances):
  Dental 2021 mostly repeats 2022/2023 (10 MCQs, SAQs 1 and 4, BOTH cases) so only 23 parts loaded; Agricultural
  Engineering 8; Environmental Science 3; Aero, Agriculture, Counselling, Electrical 1 each. Re-layouts: Counselling
  Section B (Case I or II x 50) -> 2025 five-compulsory x 10 layout as seven 10-mark questions; Electrical and ECE cases'
  many small questions grouped into themed parts (printed marks kept); Env Sci and AgriEngg Case I re-marked after a
  repeat was dropped. Replaced MCQs (marked new): AgriEngg 11, Dental 9, Architecture 6, ECE 5, Counselling 4,
  Env Sci 4, Agriculture 4, Aero 3, Electrical 2. Flagged for experts: Env Sci Case II model answers (Bhutan Acts/
  policies with years, as of 2021); AgriEngg Case II Q1 costing and SAQ 3 friction factor; Electrical Case I part 5 (two
  readings accepted), Case II 415 V and meter-test time, MCQs 4/6/13/25/28/29; ECE MCQs 10/18/19; Aero MCQs 11/28;
  Architecture MCQ 1 (Thagzo), SAQ 1 kachen part names; Dental SAQ 3 tongue photo; Counselling MCQs 3/16/27.
  **Next 2021 rounds (22 left):** Food Science, Forestry, GIS, Geology, Horticulture, ICT, Law, MBBS, Mechanical,
  Meteorology & Climate, Microbiology (questions only), Mining, Nursing, Nutrition and Dietetics, Optometry,
  Physiotherapy, Public Health, Radiodiagnosis, Statistics, Traditional Medicine (questions only), Urban Planning,
  Veterinary Science.

- **Technical Paper III 2022, round 3 loaded (30 Nov 2026, drafts awaiting review, 10 papers, 452 parts) - 2022 Paper III
  is now COMPLETE for every subject on Merit Guide.** Statistics, Nutrition and Dietetics, Water Engineering, Public Health,
  Traditional Medicine (QUESTIONS ONLY, 48 items), Radiology, Optometry, Physiotherapy, MBBS, Veterinary Science. Modules
  `scripts/me/me_technical3_{statistics,nutrition,water,publichealth,radiology,optometry,physio,mbbs,veterinary}_2022.py`;
  Drungtsho via `scripts/me/load_drungtsho_questions.py` (new 2022 layout branch: Case I or Case II, each 50; Case II Q1
  form figure `public/papers/me/tech3-drungtsho-2022-form.png`). Other figures `public/papers/me/tech3-{ph-2022-pertussis-
  table, stat-2022-dotplot, stat-2022-histogram, stat-2022-scatterplots, optom-2022-pal}.png`. Repeats file
  `supabase/data/me_technical3_repeats_2022_r3.sql` (57 appearances: Water 27, Vet 8, MBBS 6, Physio 5, Nutrition 4,
  Optometry 4, Radiology 2, Public Health 1). Water 2022 mostly repeats later Water papers - only 12 items loaded, not
  padded. Re-layouts to the latest year: MBBS and Optometry cases re-marked to 50; Nutrition cases -> two compulsory
  25-mark cases and one new Part II SAQ (double burden of malnutrition) to keep Part II at 20 (added live by
  `supabase/data/me_technical3_nutrition_2022_partii_fix.sql`); Radiology Case I re-marked; Vet SAQs -> 6 x 6 (new ones
  added) and long questions 3 x 20. Replaced (marked new): MBBS 8 MCQs, Physio 10, Optometry 7, Public Health 3, Radiology
  3, Stats 2, Vet 2, Nutrition 1, Water 6 MCQs + SAQs. Flagged for experts: Public Health SAQ 3 c/d (same measure twice),
  MCQs 24-25; Radiology MCQs 10/21/22/28, SAQ 1b/2b; MBBS SAQ 1 (Bhutan EPI schedule), Case II Q7 (TB regimen), MCQ 28;
  Nutrition MCQ 27 ("and/or"), juice panel figures; Optometry MCQs 8/22/30; Physio MCQs 3/10/23/29 and Case II details;
  Stats MCQ 9; Vet gid (yak age), NCAH FMD tests, FMD species; Water Section B Q4 velocity. Audit clean (only the two
  known 2025 leftovers). **Next:** 2021 Paper III (founder sends ~10 PDFs per round), then add the missing subjects
  (decision below) with their papers.

- **Technical Paper III 2022, round 2 loaded (30 Nov 2026, drafts awaiting review, 9 papers, 429 parts).** Geology,
  Mining, Horticulture, Nursing, ICT, Mechanical, MLT, Meteorology & Climate, and **Law (FIRST Law Paper III on the
  site - it sets the Law pattern: 50 MCQ × 1, 4 SAQ × 5, Case I or II × 30; RCSC has not set Law since 2022)**. Modules
  `scripts/me/me_technical3_{geology,mining,horticulture,nursing,ict,mechanical,mlt,meteorology,law}_2022.py` (5 helper
  agents; brief in the session scratchpad: same rules as round 1). Figures `public/papers/me/tech3-{geology-2022-fold-
  symbols, mech-2022-network, met-2022-co2-graph, met-2022-station-model, met-2022-enso-effects}.png`. Repeats file
  `supabase/data/me_technical3_repeats_2022_r2.sql` (10 appearances). Re-layouts: Mining SAQs +1 new and cases re-marked
  to 45; MLT Case II Q2-Q3 repeat 2023/2025 so Case II Q1 (IQC calculations) re-marked 20 → 50 (unusual - expert to
  review); ICT Part II has 3 SAQs (10+5+5) in its 20-mark group. Flagged for experts: Law SAQ 3 (Bhutan abstained on
  UNGA ES-11/3), Mining law/royalty model answers (illustrative rates, no penalty amounts), Geology MCQ 11 map symbols,
  Meteorology station-model reading ("7.5" and 4 oktas), Mechanical SAQ 4 (Fanning vs Darcy factor), Nursing MCQ 14.
  **RCSC 2022 Paper III list (33, founder's screenshot 30 Nov):** Agriculture, Animal Science, Audiology*, Biomedical,
  Chemistry, Civil, Clinical Counselling, Dentistry, Environmental Science, Food Science, Forestry, GIS, Geology,
  Horticulture, ICT, Law, MBBS, Mechanical, MLT, Meteorology & Climate, Mining, Nursing, Nutrition and Dietetics,
  Occupational Therapy*, Optometry, Pharmacy*, Physiotherapy, Public Health, Radiology, Statistics, Traditional Medicine,
  Veterinary Science, Water Engineering (* not on Merit Guide yet - see decision below). All of these on Merit Guide
  are now loaded for 2022 (round 3 above).

- **DECISION (founder, 30 Nov 2026): ADD the missing Paper III subjects to Merit Guide.** Subjects RCSC set that are not
  on the site yet: Pharmacy (2019-2023), Fishery Science (2019, 2020, 2023), Dairy Technology (2023), Renal Technologist
  (2023), Audiology and Speech Language Pathology (2019-2022), Occupational Therapy (2020-2022; NOT the same as OT =
  Operation Theatre Technology), Genetics Engineering (2021), Forensic Science (2019). ('Questions for Endo', 2020, a
  dental specialist paper: founder said NO - skip it.) Plan: add each as a specialisation (with its subject group, like the
  existing ones - read docs/DATABASE.md first) TOGETHER with its papers, so no student picks a subject with an empty
  bank; ask the founder for those PDFs (newest year first) after the 2022 round of existing subjects.

- **Technical Paper III 2022, round 1 loaded (30 Nov 2026, drafts awaiting review, 10 papers, 417 parts).** Founder sent
  Environmental Science, Animal Science, GIS, Clinical Counselling, Food Science, Biomedical Engineering, Dentistry
  (= Dental Surgery), Agriculture, Forestry, Chemistry. Modules `scripts/me/me_technical3_{envsci,animalsci,gis,
  counselling,foodsci,biomedical,dental,agriculture,forestry,chemistry}_2022.py` (written by 5 parallel helper agents
  from the 2023 module of the same subject; ADDS_TO_PAPER, PATTERN = the 2023 module's). Figures:
  `public/papers/me/tech3-foodsci-2022-lamb-cuts.png` (SAQ 1), `tech3-chem-2022-aromatic.png` (MCQ 8 structures).
  Repeats file `supabase/data/me_technical3_repeats_2022_r1.sql` (40 patterns → 51 appearances; Dental Cases I and
  II repeat 2025/2023 in full, so Dental 2022 loads only 24 MCQs + 2 SAQs). Re-layouts: Agriculture 3 SAQs (7/6/7) →
  4 × 5; Animal Science SAQs 5 → 6 (+2 new) and cases → four 20-mark long answers (+1 new; Case II Q1-4 left out -
  unconfirmable Bhutan centre mandates); Counselling Section B 15/15/15/5 → five × 10; Food Science SAQs → 4-mark
  (pattern 5 × 4, one SAQ repeat not padded, +1 new); Biomedical Case I Q2 = 2023 SAQ 4 (repeat) so Q1 and Q5 re-marked
  5 → 10 to keep 50. Many MCQs replaced by new ones (unconfirmable Bhutan figures, two right options) - listed in each
  module docstring. Flagged for experts: Biomedical SAQ 2 (wheelchair "not medical equipment" = True as the paper
  intends), Agriculture Case I Q1 (five agroecosystem properties, Conway), Forestry Case II Q4 (carbon-neutral pledge in
  NDC), Animal Science MCQ 27 (no AI vaccination in poultry). Next: 2022 round 2 (about 22 more subjects; Civil done).

- **PE TARGET RAISED TO 30 FRESH MOCKS (founder, 30 Nov 2026).** One batch (100 Qs, one passage per language) = one
  more fresh mock, so batches 19-30 are needed. Same rules every batch (RCSC layout, 2-3 real-data DI charts, Dzongkha
  text type changes each batch). Checks: `python3 scripts/me/session-tools/pe/pe_clash.py <N>` (exact/last-line clashes
  vs all live PE stems, parents, answer spread) and `--words w1 w2 ...` to see whether a word is already used;
  verify live with `scripts/me/session-tools/pe/verify_batch.sql` (replace BATCH). **Always grep older chart scripts
  too: batch 19's first pie was identical to batch 8's.**
- **PE TARGET OF 30 FRESH MOCKS REACHED with batch 31 (30 Nov 2026)** (15 after batch 16, +1 per batch). Batches 7-31
  are drafts awaiting review (founder publishes after the Dzongkha check); batch 6 is already published. Live PE batch
  questions: 2,860 across 28 batch names. For more, continue from b32 with the same tools and rules.
- **PE batch 31 LOADED AS DRAFTS (30 Nov; awaiting review) → 30 FRESH MOCKS (target met):** REAL DI (7): `b31-growth`
  real GDP growth 2024 7.84% (revised) and 2025 8.52%, electricity sector +27.16% (NSB National Accounts Statistics
  2026, reported by Kuensel/ANN; MoF cites the same drivers); `b31-youth` youth unemployment 2022 28.6% and 2025
  18.0%, youth = 45.1% of all unemployed (NSB Labour Force Survey reports). Not used: 2025 overall annual
  unemployment (not found), Q2 2025 rate (2.9% vs 2.7% by NSB product). Illustrative: pocket-money pie, town
  distance table, row-rule grid, plus-sign figure series. English passage `soma-b31-english` (rhododendrons; about 46
  kinds; Lamperi festival). Dzongkha: INTERVIEW `soma-b31-dzongkha` (reporter and farmer) - **needs a Dzongkha
  speaker's check**.
- **PE batch 30 LOADED AS DRAFTS (30 Nov; awaiting review) → 29 FRESH MOCKS:** REAL DI (8): `b30-primary` National Assembly primary round 2023 votes PDP 133,217, BTP
  61,331, DPT 46,694, DNT 41,106, DTT 30,814 (total 313,162) and `b30-shares` published shares 42.53 / 19.58 / 14.91 /
  13.12 / 9.83%, turnout 63% (ECB declaration, 1 Dec 2023; IDSA reproduces it). Not used: Wikipedia's 65.60%
  primary turnout (conflicts with ECB's 63%). Illustrative: valley temperature line, canteen sales table, fraction
  series, L-shaped dots. English passage `soma-b30-english` (history of paper; Bhutanese deh-sho from Daphne bark).
  Dzongkha: BOOK REVIEW `soma-b30-dzongkha` (fictional book) - **needs a Dzongkha speaker's check**.

- **PE batch 29 LOADED AS DRAFTS (30 Nov; awaiting review) → 28 FRESH MOCKS (target 30):** REAL DI (7): `b29-nc`
  National Council election 2023 turnout 54.64% (ECB declaration of results; highest NC turnout) plus NC = 20 elected
  + 5 eminent members (Constitution, Art. 11); `b29-sdf` Sustainable Development Fee revenue Q3 2024 USD 4.70 m and
  Q4 2024 USD 12.10 m (NSB Socio-Economic Indicators Q4 2024, Department of Tourism estimates). Not used: 2018/2013 NC
  turnout (not found), Q4 2024 tourist count ("over 49,000" - imprecise). Illustrative: two-shop bicycle line, hotel
  rates table, column-sum grid, joined-dots figure series. English passage `soma-b29-english` (bamboo). Dzongkha:
  HEALTH NOTICE `soma-b29-dzongkha` (hand-washing, boiled water) - **needs a Dzongkha speaker's check**. Next Dzongkha
  text type (b30, last for the 30-mock target): a poem or a book review.

- **PE batch 28 LOADED AS DRAFTS (30 Nov; awaiting review) → 27 FRESH MOCKS (target 30):** REAL DI (8): `b28-civil`
  civil servants 28,406 (31 Dec 2023, 40.03% women) and 30,159 (31 Dec 2025: 17,523 men, 12,636 women; 24,689
  regular, 5,470 contract) (RCSC Civil Service Statistics 2023, 2025); `b28-mobile` mobile subscribers 762,975
  (2020-21), 766,882 (2021-22), 868,781 (2024-25) (BICMA annual reports). Not used: 2024 civil-service split (only a
  secondary source), World Bank-style mobile/internet counts (differ from BICMA). Illustrative: farm land-use pie,
  bus-seat table, sum squares, pentagon dot figure series. English passage `soma-b28-english` (how a compass works).
  Dzongkha: TRAVEL ACCOUNT `soma-b28-dzongkha` (Thimphu to Bumthang) - **needs a Dzongkha speaker's check**. Next
  Dzongkha text type (b29): a poem, a public health notice or a book review.

- **PE batch 27 LOADED AS DRAFTS (30 Nov; awaiting review) → 26 FRESH MOCKS (target 30):** REAL DI (8): `b27-roads`
  road network 2020 18,355.62 km - farm roads 61%, national highways 15%, dzongkhag roads 11%, others 13% (RGoB
  national report to the UN, 2022); `b27-crops` 2023 paddy 40,804 t (NSB IALC 2023; Business Bhutan, down 0.6%) and
  potato 37,749 t (Business Bhutan, up 21%; FAO). Not used: 2024 school/teacher totals (NSB, Wikipedia and MoESD
  differ), maize tonnage (not found). Illustrative: library-borrowing line, water-bill slab table, opposite-sum wheel,
  doubling-dots figure series. English passage `soma-b27-english` (why we sleep). Dzongkha: MEETING MINUTES
  `soma-b27-dzongkha` (gewog meeting) - **needs a Dzongkha speaker's check**. Next Dzongkha text type (b28): a poem,
  a public notice about health, or a travel account.

- **PE batch 26 LOADED AS DRAFTS (30 Nov; awaiting review) → 25 FRESH MOCKS (target 30):** REAL DI (7):
  `b26-poverty` 2022 poverty rate 12.4%, poverty line Nu 6,204 per person a month (NSB Poverty Analysis Report 2022;
  BBS), about 97,000 poor (World Bank), richest 20% consume about 4x the poorest 20% (The Bhutanese, from PAR 2022);
  `b26-pop2425` NSB projected population 2024 777,224 / 2025 784,043. Not used: 2017 poverty rate (8.2% not found;
  World Bank's 28% → 11.6% uses another method), vital statistics (2024 report figures not seen). Illustrative:
  reservoir line, books-read table, row-difference grid, circle-sectors figure series. English passage
  `soma-b26-english` (history of money; ngultrum 1974, pegged 1:1 to the rupee). Dzongkha: FABLE (the thirsty crow)
  `soma-b26-dzongkha` - **needs a Dzongkha speaker's check**. Next Dzongkha text type (b27): a poem or a minutes/
  meeting report.

- **PE batch 25 LOADED AS DRAFTS (30 Nov; awaiting review) → 24 FRESH MOCKS (target 30):** REAL DI (7): `b25-pop`
  population 2017 census 727,145, NSB projections 2025 784,043 and 2047 883,866 (NSB; The Bhutanese), 0-14 share
  26% → 17%; `b25-pop2025` projected 2025 males 407,663 / females 376,380 (NSB Socio-Economic Indicators Q2 2025).
  Not used: UN 2025 estimates (796,682 / 800,000 - NSB official used), 2023 export commodities (sources disagree).
  Illustrative: school-captain votes pie, town temperatures table, square pairs, clock figure series. English
  passage `soma-b25-english` (Hillary and Tenzing, Everest 8,848.86 m). Dzongkha: THANK-YOU LETTER
  `soma-b25-dzongkha` - **needs a Dzongkha speaker's check**. Founder asked (30 Nov) whether charts are per question:
  each chart is its own PNG and each question shows one picture (several questions may share one chart, as in RCSC);
  the stacked previews are only Claude's scratchpad checks. Next Dzongkha text type (b26): a poem or folk tale.

- **PE batch 24 LOADED AS DRAFTS (30 Nov; awaiting review) → 23 FRESH MOCKS (target 30):** REAL DI (7):
  `b24-reserves` external reserves USD 603 m (Jan 2024), 854 m (Jan 2025) (RMA via Business Bhutan) and 1,116 m
  (Dec 2025, RMA via Trading Economics); `b24-power` 2023 electricity sales Nu 25.17 bn = exports 16.9 + domestic
  8.27 (Druk Green Power, reported by Kuensel). Not used: Business Bhutan's Nu 23.8 bn "exports" (different basis),
  hospital counts. Illustrative: boys/girls double bar, courier-charge table, cross-sum figures, moving shaded square
  figure series. English passage `soma-b24-english` (why the sea is salty). Dzongkha: SELF-INTRODUCTION
  `soma-b24-dzongkha` - **needs a Dzongkha speaker's check**. Next Dzongkha text type (b25): a poem, folk tale or
  a thank-you letter.

- **PE batch 23 LOADED AS DRAFTS (30 Nov; awaiting review) → 22 FRESH MOCKS (target 30):** REAL DI (7):
  `b23-doctors` physicians 2020 336 / 2024 411 and `b23-per10k` 2024 doctors 5.3 / nurses 20 per 10,000 people (MoH
  Annual Health Bulletin 2025, reported by Bhutan Today). Not used: hospital/BHU counts (no current official total
  found), dzongkhag populations (not confirmed), Paro airport passengers (single unofficial source). Illustrative:
  electricity-bill line, guest-house table, row-sum grid, stick-squares figure series. English passage
  `soma-b23-english` (tectonic plates, Himalayas, earthquakes). Dzongkha: TELEPHONE CONVERSATION `soma-b23-dzongkha`
  (booking a room) - **needs a Dzongkha speaker's check**. Next Dzongkha text type (b24): a poem or a folk tale.

- **PE batch 22 LOADED AS DRAFTS (30 Nov; awaiting review) → 21 FRESH MOCKS (target 30):** REAL DI (8): `b22-lfs`
  unemployment all workers / youth: Q4 2024 3.12% / 17.7% (NSB Q4 LFS; The Bhutanese), Q3 2025 3.2% / 17.8% (NSB Q3
  2025 LFS); `b22-phpa` Punatsangchhu-II capacity online: Dec 2024 340 MW, Mar 2025 510, May 680, Jul 850, Aug 1,020
  (6 units x 170 MW; Embassy of India Thimphu; BBS). Not used: national installed capacity after PHPA-II ("over 3,500"
  vs "around 3,600" MW), 2025 GDP growth 8.52% (one news source only). Illustrative: school-day pie, vegetable-price
  table, tea/coffee Venn diagram, triangle-grid figure series. English passage `soma-b22-english` (bats and
  echolocation). Dzongkha: WEATHER FORECAST `soma-b22-dzongkha` - **needs a Dzongkha speaker's check**. Next
  Dzongkha text type (b23): a poem, a folk tale or a telephone conversation.

- **PE batch 21 LOADED AS DRAFTS (30 Nov; awaiting review) → 20 FRESH MOCKS (target 30):** REAL DI (7): `b21-plan`
  13th Five Year Plan outlay Nu 512,283 m = current 267,283 + capital 245,000 (BBS; Business Bhutan; UN DESA; the
  draft-plan split in The Bhutanese differs - final figures used); `b21-gdppc` GDP per person 2023 Nu 323,083 / 2024
  Nu 360,267 and 2024 GDP about Nu 280 bn (NSB National Accounts Statistics 2025). Not used: 2023 GDP growth (4.60 vs
  4.63 by source). Illustrative: rice-sales bar chart, bus schedule table, corner-product triangles, dot-square
  figure series. English passage `soma-b21-english` (Fleming and penicillin). Dzongkha: INSTRUCTIONS
  `soma-b21-dzongkha` (how to make suja) - **needs a Dzongkha speaker's check**. Next Dzongkha text type (b22): a
  poem or a weather forecast. Local-load note: re-running a batch SQL locally fails on content_hash (already loaded).

- **PE batch 20 LOADED AS DRAFTS (30 Nov; awaiting review) → 19 FRESH MOCKS (target 30):** REAL DI (9):
  `b20-inflation` annual CPI inflation 2021 7.35% / 2022 5.64% / 2023 4.23% / 2024 2.82% (NSB; NSB 2024 figure via
  ANN/Kuensel; World Bank shows 2.76% for 2024 - official NSB used); `b20-trade` 2023 goods exports Nu 52.9 bn /
  imports Nu 108.4 bn / deficit Nu 55.5 bn (MoF Bhutan Trade Statistics, reported by BBS); students per teacher
  155,159 ÷ 10,158 (NSB Socio-Economic Indicators Q2 2024; a news report says 156,272/10,096 - official used). Not
  used: vehicle totals (no dated official figure), NSB goods-and-services trade deficit (different scope).
  Illustrative: student-numbers line, marks table, doubling wheel, rotating-arrow figure series. English passage
  `soma-b20-english` (time zones, Greenwich 1884). Dzongkha: JOB ADVERTISEMENT `soma-b20-dzongkha` (drivers wanted)
  - **needs a Dzongkha speaker's check**. Next Dzongkha text type (b21): a poem or a weather forecast/ instructions.

- **PE batch 19 LOADED AS DRAFTS (30 Nov; awaiting review) → 18 FRESH MOCKS:** REAL DI (8): `b19-sex` 2017 census
  males 380,453 / females 346,692 (NSB PHCB 2017), `b19-urban` urban share 30.9% (2005) / 37.8% (2017) (NSB census;
  NSB rural-urban brief; World Bank), population density 727,145 ÷ 38,394 km² ≈ 19/km². Not used: labour-force
  youth unemployment (2022 vs 2023 series not comparable). Illustrative: school-grant pie, temperature line,
  multiplication grid, polygon figure series. English passage `soma-b19-english` (phases of the Moon). Dzongkha:
  REPORT `soma-b19-dzongkha` (school river clean-up) - **needs a Dzongkha speaker's check**. Next Dzongkha text type
  (b20): a poem or an advertisement/ announcement.

- **PE batch 18 LOADED AS DRAFTS (30 Nov; awaiting review) - full RCSC layout, with real data → 17 FRESH MOCKS:**
  REAL DI (8 questions): `b18-gnh` GNH Index 2010 0.743 / 2015 0.756 / 2022 0.781 and `b18-happy` share of people
  counted as happy 2010 40.9% / 2022 48.1% (Centre for Bhutan & GNH Studies, 2022 GNH results press release; OPHI).
  Not used: 2024 student/teacher totals (NSB quarterly 155,159/10,158 vs news 156,272/10,096 - sources differ).
  Illustrative: library visitors bar chart, six-month rainfall table, number pyramid, staircase figure series.
  English passage `soma-b18-english` (glacial lakes and GLOFs; Lunana 1994). Aptitude incl. GNH has 9 domains.
  Dzongkha: PROVERB-BASED passage `soma-b18-dzongkha` (ཆུ་ཐིགས་ རེ་རེ་ བསགས་པས་ རྒྱ་མཚོ་ ཆགས) + synonyms,
  antonyms, word usage, grammar and spelling - **needs a Dzongkha speaker's check**. 17 items were reworded because
  they matched live PE stems (older batches). After publishing b7-b18: about 1,977 PE questions; 17 passages per
  language → **17 fresh full mocks**. Next Dzongkha text type (b19 if wanted): a short poem or a report.

- **PE batch 17 LOADED AS DRAFTS (30 Nov; awaiting review) - full RCSC layout, with real data → 16 FRESH MOCKS:**
  REAL DI (9 questions): `b17-turnout` National Council/ general-round voter turnout 2013 66.13% / 2018 71.46% /
  2024 65.6% (ECB; BBS; Business Bhutan) and a registered voters/ votes cast table 2018 438,663 / 313,473 and 2024
  498,135 / 326,775 (ECB; BBS; Business Bhutan). Aptitude: Gelephu Mindfulness City ~1,000 km² ≈ 2.5% of Bhutan
  (CNBC; The Diplomat). Illustrative: apple-crate bar chart, gewog grant pie, magic square, shaded-sector figure
  series. English passage `soma-b17-english` (vaccines: Jenner 1796, memory cells, herd immunity). Dzongkha:
  BIOGRAPHY of the Third King `soma-b17-dzongkha` (born 1928, throne 1952, National Assembly 1953, UN 1971) +
  synonyms, antonyms, word usage, grammar and spelling - **needs a Dzongkha speaker's check**. After publishing
  b7-b17: about 1,877 PE questions + current affairs; 16 passages per language → **16 fresh full mocks**.
  Next Dzongkha text type (b18 if wanted): a poem or a proverb-based passage.

- **PE batch 16 LOADED AS DRAFTS (30 Nov; awaiting review) - full RCSC layout, with real data → 15 FRESH MOCKS:**
  REAL DI (9 questions): `b16-tourism` line 2019 315,599 / 2023 103,066 / 2024 145,065 / 2025 209,376 (NSB; The
  Bhutanese; Tashel Melong 2025); `b16-budget` appropriation FY 2025-26 Nu 138.5 bn (The Bhutanese, BBS) and FY
  2026-27 Nu 153.3 bn (The Bhutanese ×2), FY 2025-26 estimated spending Nu 119.2 bn (MoF). Not used: monthly 2025
  arrivals (January differs 4,951 vs 5,676), PHCB 2017 literacy/urban % (not found in two sources). Illustrative:
  canteen price table, gewog land-use pie, dot-rectangle figure. English passage `soma-b16-english` (leap years:
  Caesar 46 BCE, Gregory XIII 1582). Aptitude incl. dot-path figure series and Bhutan's national symbols. Dzongkha:
  DIARY passage `soma-b16-dzongkha` (black-necked cranes at Phobjikha) + synonyms, antonyms, word usage, grammar and
  spelling - **needs a Dzongkha speaker's check**. After publishing everything: English 445 (15 passages), Aptitude
  450, DI 428, Dzongkha 454 (15 passages) = 1,777 + 213 current affairs = 1,990; **15 fresh full mocks** (target met).

- **PE fresh-mock count (30 Nov, after batch 15):** a premium PE mock = 100 MCQs, 25 per section; English and Dzongkha
  each take exactly ONE whole passage (5) + 20 single questions (`create_mock_test`). Counting published + waiting:
  English 420 (352 single, 14 passages), Aptitude 425, DI 403, Dzongkha 429 (359 single, 14 passages) = 1,677, plus
  213 current-affairs practice (not a mock section) = 1,890. Fresh full mocks: now (published only) 4 (Dzongkha has 4
  passages); after publishing everything 14 - limited by the 14 English/Dzongkha passages (Aptitude 17, DI 16, singles
  17). One more batch (batch 16) gives the 15th passage in each language → 15 fresh mocks.

- **PE batch 15 LOADED AS DRAFTS (30 Nov; awaiting review) - full RCSC layout, with real data:** 100 = 25 × 4.
  REAL DI (10 questions): `b15-elections` National Assembly seats 2013 PDP 32 / DPT 15, 2018 DNT 30 / DPT 17,
  2024 PDP 30 / BTP 17 (Wikipedia; Al Jazeera; IFES ElectionGuide; ECB) - 2008 left out (45/2 vs 44/3 in sources);
  hydropower commissioning table Chhukha 336 MW 1988, Kurichhu 60 MW 2002, Tala 1,020 MW 2007, Dagachhu 126 MW 2015,
  Mangdechhu 720 MW 2019 (DGPC; Embassy of India). REAL in Aptitude: 20 dzongkhags, 205 gewogs; Parliament: National
  Council 25 (20 elected + 5 eminent), National Assembly 47. Illustrative: school-captain pie, savings line graph,
  product-triangle figure. English passage `soma-b15-english` (why the sky is blue). Aptitude incl. hexagon figure
  series. Dzongkha: ESSAY on GNH `soma-b15-dzongkha` (Fourth King; four pillars) - same topic as the real 2011 passage
  - + synonyms, antonyms, word usage, grammar and spelling - **needs a Dzongkha speaker's check**.
  **PE target reached (with drafts):** founder published batch 6 (live PE published: English 191, Aptitude 196, DI 175,
  Dzongkha 156); waiting drafts English 229, Aptitude 229, DI 228, Dzongkha 273 → after publishing ≈ 420 / 425 / 403 /
  429, all above the 375 target (15 mocks × 25). Next: founder publishes batches 7-15; then ask whether to keep
  writing PE (bigger pool) or switch to ME 2022 papers.

- **PE batch 14 LOADED AS DRAFTS (30 Nov; awaiting review) - full RCSC layout, with real data:** 100 = 25 × 4.
  REAL DI (10 questions): `b14-election` 2024 National Assembly general round (9 Jan 2024) PDP 30 / BTP (Bhutan
  Tendrel Party) 17 of 47 seats, votes 54.98% / 45.02%, turnout 326,775 of 498,135 = 65.6% (ECB results; Al Jazeera;
  IDEA; Wikipedia); tourism table 2019 315,599 (NSB) / 2024 145,065 (The Bhutanese) / 2025 209,376, India share ~73%
  (2019) and ~62% (2025) (Tashel Melong 2025), ~65% (2024). Not used: 2019 regional/international split (NSB tables
  use different definitions). Illustrative: museum bar chart, day-temperature line graph, corner-numbers figure.
  English passage `soma-b14-english` (Great Wall visible-from-space myth; Yang Liwei 2003). Aptitude incl. clock
  figure series. Dzongkha: INVITATION passage `soma-b14-dzongkha` (housewarming) + synonyms, antonyms, word usage,
  grammar and spelling - **needs a Dzongkha speaker's check**. PE drafts waiting: batches 6-14 (920).

- **PE batch 13 LOADED AS DRAFTS (30 Nov; awaiting review) - full RCSC layout, with real data:** 100 = 25 × 4.
  REAL DI (10 questions): `b13-ages` 2005 census age groups 0-14 209,959 / 15-64 395,278 / 65+ 29,745 (sum 634,982),
  urban 30.9% (NSB PHCB 2005 report); SDF table USD 100 adult / USD 50 child 6-<12 / free under 6 / Indian Nu 1,200
  per night, cut from USD 200 in 2023 (Department of Tourism press release; CNBC; Skift). REAL in Aptitude: the
  Constitution's 60% minimum forest cover (Article 5). Not used: FY 2025-26 revenue (Nu 70.5 / 73.2 / 74.5 bn in
  different reports), education totals (only AES 2023 figures found), forest-cover % (69.71 vs ~71-72 in sources).
  Illustrative: optional-subjects bar chart, bean-plant line graph, number-grid figure. English passage
  `soma-b13-english` (history of zero: Babylon, Brahmagupta 628 CE, Fibonacci 1202). Aptitude incl. alternating-
  circles figure series. Dzongkha: DIALOGUE passage `soma-b13-dzongkha` (trip to Taktshang) + synonyms, antonyms,
  word usage, grammar and spelling - **needs a Dzongkha speaker's check**. PE drafts waiting: batches 6-13 (820).

- **PE batch 12 LOADED AS DRAFTS (30 Nov; awaiting review) - full RCSC layout, with real data:** 100 = 25 × 4.
  REAL DI (10 questions, source on chart/table + in explanation): `b12-hydro` installed capacity Tala 1,020 /
  Mangdechhu 720 / Chhukha 336 (4 × 84) / Dagachhu 126 / Kurichhu 60 MW (DGPC Corporate Profile 2024; Wikipedia;
  Embassy of India) - Basochhu left out (64 vs 40 MW in different sources); census table 2005 634,982 (M 333,595,
  F 301,387) and 2017 735,553, Thimphu 92,928 → 138,736 (NSB PHCB 2005/2017; Kuensel; BBS). Not used: 2017
  male/female split (sources disagree). Illustrative: rice-price line graph, 24-hour-day pie, number-pyramid figure.
  English passage `soma-b12-english` (the takin). Aptitude incl. divided-circle figure series. Dzongkha: DESCRIPTION
  passage `soma-b12-dzongkha` (Punakha Dzong: Zhabdrung, 1637, Pho Chhu/Mo Chhu, second-oldest dzong, Je Khenpo's
  winter seat) + synonyms, antonyms, word usage, grammar and spelling - **needs a Dzongkha speaker's check**.
  PE drafts now waiting: batches 6-12 (720 questions). Next: batch 13.

- **PE batch 11 LOADED AS DRAFTS (30 Nov; awaiting review) - full RCSC layout, with real data:** 100 = 25 × 4.
  REAL DI (9 questions, source on chart + in explanation): `b11-markets` arrivals by market 2024 India 94,280 / other
  50,785 → 2025 India 130,299 / other 79,077 (Tashel Melong 2025 shares 62%/38%, numbers via Daily Bhutan; 2024 via The
  Bhutanese; both sum to the year totals); `b11-budget` FY 2025-26 estimated expenditure recurrent Nu 58,481.2 m /
  capital Nu 60,730.1 m / total Nu 119,211.3 m (MoF Budget Report FY 2025-26 + The Bhutanese). Not used: the
  appropriation (Nu 138,500.7 m) and the revised Nu 139.6 bn - different measures, kept out to avoid confusion.
  Illustrative: health-centre line graph, football league table, triangle-number figure series. English passage
  `soma-b11-english` (why leaves change colour). Aptitude incl. shape-cycle figure series. Dzongkha: APPLICATION LETTER
  for leave `soma-b11-dzongkha` + synonyms, antonyms, word usage, grammar and spelling - **needs a Dzongkha speaker's
  check**. PRs are now opened with `gh api -X POST repos/vinsmokeee/SOMA-PREPARATIONS-/pulls` (the GitHub MCP tool
  was retired); title/body go in files in the scratchpad. Next: batch 12 (Dzongkha passage: a notice again or a
  poem-like folk saying), 2-3 more real-data charts.

- **PE batch 10 LOADED AS DRAFTS (30 Nov; awaiting review) - full RCSC layout, FIRST WITH REAL DATA:** 100 = 25 × 4.
  REAL DI (9 questions, source printed on chart + in each explanation): `b10-tourists` arrivals 103,066 (2023) /
  145,065 (2024) / 209,376 (2025) - Department of Tourism Tashel Melong 2025 + The Bhutanese; 2024 target 150,000
  (The Bhutanese, BBS); `b10-markets` 2024 India 94,280 / others 50,785 (The Bhutanese + Daily Bhutan; sums to the
  total). Checked but NOT used: dzongkhag populations (Paro/Samtse had one source only; citypopulation.de is
  blocked here); GDP growth 2023 (sources disagree: 4.0/4.1/4.63). Illustrative: library line graph, data-plan
  table, border-squares figure series. English passage `soma-b10-english` (printing: Bi Sheng ~1040, Jikji 1377,
  Gutenberg ~1440). Aptitude incl. rotating-F figure series. Dzongkha: SPEECH passage `soma-b10-dzongkha`
  (principal at annual day) + synonyms, antonyms, word usage, grammar and spelling - **needs a Dzongkha speaker's
  check**. Next: batch 11 (Dzongkha passage: notice/letter/news/story/speech cycle repeats - next a letter of
  application), with 2-3 more real-data charts.

- **Review page fix (30 Nov):** founder saw "No drafts waiting in this section" under the pe-batch-6/7 cards. The
  list matched only "<section>:%" batch names (ME style), so colon-less PE batches showed nothing (card count was
  right). `src/app/admin/ai/review/page.tsx` now uses an exact match when the section is itself a batch name.
- **PE real data (founder, 30 Nov):** from batch 10, 2-3 DI charts per batch use REAL Bhutan figures from news
  (Kuensel, BBS, The Bhutanese, Business Bhutan) or official reports (NSB, Department of Tourism "Tashel Melong",
  Ministry of Finance). Rules: a figure is used only if found in an official report or two news sources (official
  report wins if they differ); the chart and question name the source and year; anything unconfirmed stays
  "illustrative". Example checked: tourists 103,066 (2023), 145,065 (2024), 209,376 (2025) - Department of Tourism.

- **PE batch 9 LOADED AS DRAFTS (30 Nov; awaiting review) - full RCSC layout, 100 = 25 × 4:** English passage
  `soma-b9-english` (honeybee waggle dance, von Frisch Nobel 1973) ×5 + grammar, vocabulary, synonyms, antonyms 5 each.
  Aptitude 25 incl. shaded-quarter figure series (`b9-quarters`). DI 25: cranes bar chart, two-shop sales line graph,
  exam-results pie, vegetable-price table, mean/mode, average speed, choosing graphs, matchstick figure series
  (`b9-sticks`). Dzongkha 25 all in Dzongkha: STORY passage `soma-b9-dzongkha` (མཐུན་པ་སྤུན་བཞི, the Four Harmonious
  Friends) ×5, synonyms 5, antonyms 5 (2 in sentences), word usage 5, grammar and spelling 5 - **needs a Dzongkha
  speaker's check**. 55 twins, all parents resolve. Founder (30 Nov): will publish batches 6-9 all together later.
  Next: batch 10 (Dzongkha passage: a speech).

- **PE batch 8 LOADED AS DRAFTS (30 Nov; awaiting review) - full RCSC layout, 100 = 25 × 4:** English passage
  `soma-b8-english` (tragedy of the commons, Hardin 1968 / Ostrom Nobel 2009) ×5 + grammar, vocabulary, synonyms,
  antonyms 5 each. Aptitude 25 incl. shapes figure series (`b8-shapes`). DI 25: rice/maize bar chart, internet-users
  line graph, family-income pie, Thimphu–Phuentsholing bus timetable table, mean/median, choosing graphs, squares
  figure series (`b8-squares`). Dzongkha 25 all in Dzongkha: NEWS REPORT passage `soma-b8-dzongkha` (forest fire) ×5,
  synonyms 5, antonyms 5 (2 in sentences), word usage 5 (honorific/humble verbs), grammar and spelling 5 - **needs a
  Dzongkha speaker's check**. 55 twins, all parents resolve. Script `new_pe_batch8.py`, charts `charts_batch8.py`.
  Founder: MERGE first (pictures), then publish. Next: batch 9 (Dzongkha passage: a short story).

- **PE batch 7 LOADED AS DRAFTS (30 Nov; awaiting review) - first batch in the full RCSC layout:** one complete PE
  paper of 100 (25 per section, 1 mark each). English: passage `soma-b7-english` (serial position effect) ×5, grammar 5,
  vocabulary 5, synonyms 5 (CAPITALS), antonyms 5. Aptitude 25 incl. one figure-series picture (`b7-arrows`). DI 25:
  hotel bar chart, taxi distance-time graph, travel pie, electricity table, median/means, choosing graphs, dot
  figure series (`b7-dots`). Dzongkha 25 all in Dzongkha: letter passage `soma-b7-dzongkha` ×5, synonyms (མིང་གཞན) 5,
  antonyms 5 (2 in sentences, as in 2011), word usage 5 (honorific verbs), grammar and spelling 5 - **needs a
  Dzongkha speaker's check**. 60 twins, all parents resolve live. Script `new_pe_batch7.py`, charts
  `charts_batch7.py` → `public/papers/soma/b7-*.png`. Founder: MERGE first (pictures), then publish with the batch
  card. Next: batch 8 in the same layout (Dzongkha passage: a short news report).

- **PE batch 6 LOADED AS DRAFTS (30 Nov; awaiting review):** 120 = 30 English (passage `soma-b6-english` ×5, planning
  fallacy), 30 Aptitude, 30 DI (charts `charts_batch6.py` → `public/papers/soma/b6-*.png`: hydropower, rainfall, budget
  pie, saplings, cooperative; plus an exam-results table), 30 Dzongkha (passage `soma-b6-dzongkha` is a NOTICE - first of
  the different text types; 8 honorifics, 8 opposites, 9 particles ཚིག་ཕྲད - **needs a Dzongkha speaker's check**; no DDC page
  numbers cited this time). Founder (30 Nov): "questions must be like RCSC PE" - the 9 easy English-answer
  word-meaning items were swapped live for 9 genitive/ergative particle items (`scripts/me/session-tools/archive/pe_batch6_vocab_to_particles_swap.sql`).
  From batch 7: no English-answer Dzongkha vocabulary; more Dzongkha grammar; add a few picture-pattern puzzles (real paper has them). 55 twins; parents checked live (all resolve). Batch `pe-batch-6`. Founder: MERGE first
  (charts), then publish with the batch card on /admin/ai/review. Target 375 per PE subject (15 mocks × 25); after
  batch 6 ≈ Aptitude 196, English 191, DI 175, Dzongkha 156. Next: batch 7 (Dzongkha passage = a letter).

- **PE batch 5 PUBLISHED (20 Nov; live PE total 604: Aptitude 166, English 161, DI 145, Dzongkha 126, CA 6):** 120, same structure as batch 4 (passages `soma-b5-english`,
  `soma-b5-dzongkha`; charts `charts_batch5.py` → `public/papers/soma/b5-*.png`; 59 twins). Batch `pe-batch-5`.
  Founder must MERGE before publishing (chart images). Then live total ≈ 604.

- **PE batch 4 PUBLISHED (20 Nov; live PE total 484: Aptitude 136, English 131, DI 115, Dzongkha 96, CA 6):** 120 = 30 English (passage `soma-b4-english` ×5), 30 Aptitude, 30 DI
  (charts drawn by `scripts/past-papers/charts_batch4.py` → `public/papers/soma/b4-*.png`), 30 Dzongkha (passage
  `soma-b4-dzongkha` ×5 — needs a Dzongkha speaker). 66 linked as twins of real 2010/2011 questions. Batch name
  `pe-batch-4`; founder publishes with the batch card after merging (chart images ship with the merge).
  Difficulty enum is foundation | standard | advanced (not "hard"). Next: batch 5 with the same mix and new twins.
  **Answer positions:** use a SEEDED RANDOM shuffle per question (see `_balance` in new_pe_batch4.py) — never a cyclic A-B-C-D pattern (founder spotted it). Batch 4 live drafts were re-ordered to match.

- **3,000-question plan (founder, 20 Nov):** batches of ~120 (30 English incl. ONE passage ×5 Qs, 30 Aptitude, 30 DI with
  chart pictures, 30 Dzongkha incl. ONE passage ×5 Qs), all BCSE-style: twins of real 2010/2011 questions + new ones of
  the same types; Bhutanese context; chart data marked illustrative. Set `BATCH = "pe-batch-N"` in the batch module.
- **Batch publish (live):** `question_batches_waiting()`, `publish_question_batch(batch)` (migration `20261212000100`);
  cards on /admin/ai/review "Publish this whole batch".
- **Passages (live):** `questions.passage_group` / `passage_position` (migration `20261213000100`). Full mock tests take
  one whole passage per language section; free 25-question tests leave passages out. Past papers grouped as
  `bcse-2010-english`, `bcse-2011-english`, `bcse-20xx-dzongkha`.

- **Results page fix (20 Nov):** "Take this test again" pointed personal exams (qotd-/practice-/mock- slugs, not in the
  catalogue) to a 404. Now hidden for personal tests; free PE students get a "Join Premium" note; "Back to menu" →
  `/dashboard/pe?scores=1`, which shows a "Check your score below" pop-up (`scores-hint.tsx`). 404 button → /dashboard.
- **My scores "What to practise next" (20 Nov):** "Practise 10" silently failed for free accounts (FREE_DAILY_LIMIT). Free PE now sees the list + a Premium note (no buttons); QuickPractice shows a message on freeLimit.

- **END OF DAY 19 Nov (Bhutan):** all work merged (PRs up to #61) and live. Founder will continue tomorrow in this chat.
  Next options: PE batch 4 (more Dzongkha + DI), ME papers (founder confirming categories with RCSC), founder feedback.

- **Last-minute summary (founder, 19 Nov; APPLIED LIVE):** button "Last-minute summary →" on the exam-eve / exam-day
  card opens `/dashboard/last-minute` (`src/components/student/last-minute-summary.tsx`). Data from RPC
  `my_last_minute_summary(stage)` (migration `20261209000100`, test `99_last_minute_summary.sql`): section accuracy,
  the student's mistakes (past-paper first) with answers, and for Premium up to 15 unseen past-paper questions.
- **Feature lists updated (19 Nov, live):** OMR shading, OMR sketch practice, exam countdown and last-minute summary added to package features (migration `20261210000100`), Why Premium / About cards (`exam-info.tsx`), free points, public /pe and /packages pages.

- **OMR shading (founder, 19 Nov; APPLIED LIVE):** real PE answers are pencil-shaded circles read by a scanner. Mock tests
  (`exams.omr_mode`, set by `create_mock_test`) now use finger-shaded circles (`src/components/exam/omr-bubble.tsx`,
  judged by `src/lib/exam/omr.ts`: ≥60% filled, ≤12% outside). `attempt_answers.mark_quality` ('good'|'too_light'|'outside');
  `save_answer` gained `_mark_quality`; `finalize_attempt` scores bad shading 0 and counts it unanswered
  (migration `20261208000100_omr_shading.sql`, test `99_omr_shading.sql`). Coach + result review explain uncounted answers.
  No shading feedback during tests (founder, 19 Nov): only the results coach reveals it. "Erase" button. New page `/dashboard/omr-practice`. PE home tiles: My scores, Current affairs, Question of the Day,
  OMR sketch practice (Practice / Mock tests tiles removed — founder's choice). Tile colours (founder, final): My scores pink, OMR grey "Practise your shading for the RCSC PE", QOTD blue, Current affairs purple. Practice/QOTD stay tap-to-answer.
  Dev preview: `/dev/exam-preview?omr=0` for tap mode. Starting a mock first shows a "Practise OMR shading first?" pop-up (mock-cta.tsx StartButton; "Don't show this again" kept in localStorage `soma-omr-reminder-off`).

- **STANDING PERMISSION (founder, 19 Nov 2026):** "From this time onwards, no need to ask permission for database
  update. Do on your own." → apply live migrations / question loads after tests pass, then tell the founder.
  Still tell them before anything destructive (deleting data, removing published content).

- **Exam-day countdown (19 Nov, founder request):** migration `20261207000100_exam_dates.sql` adds `profiles.pe_exam_date`,
  `me_exam_date` (student-entered; RCSC changes dates yearly — never hardcode). Pop-up + chip (top right) in
  `src/components/app/exam-countdown.tsx` (asks until the date for the student's exam is set; "Later" hides it for the
  session), action `src/app/dashboard/exam-date-actions.ts`, helpers `src/lib/student/countdown.ts` (Bhutan days).
  PE and ME are separate: `pickCountdown()` — /dashboard/pe uses only the PE date, /dashboard/me only the ME date (asks for it if missing). Copy kept in localStorage so the public site header shows it when signed out. **APPLIED LIVE 19 Nov.** Good-luck card the day before and on exam day (`examDayNote` in countdown.ts; previews `exam-eve`, `exam-day`).

- **QOTD repeat fix (18 Nov):** `dailyFeatures` in `src/lib/ca/pipeline.ts` now skips questions already used in
  `ca_daily` and looks back 14 days if needed. 17 and 18 Nov both got the COP31 question (18 Nov row left as is
  unless founder approves replacing it). **Open issue:** CA question supply is low (6 published) — triage batches
  fail with a generic "AI request failed"; the error message now includes the cause, check `ai_jobs.error_message`.
  **Cause found 19 Nov:** the model returned a category not in `CA_CATEGORY_SLUGS`, failing the whole triage batch.
  Fixed with `.catch("other")` / `.catch("world")` in `triageSchema` (unit test `ca-triage-schema.test.ts`). 19 Nov QOTD was new (repeat fix works).

- **PE batch 3 WRITTEN (18 Nov):** 60 = 20 English, 20 Aptitude, 10 DI, 10 Dzongkha (no CA: current affairs come from the news pipeline) in `scripts/past-papers/new_pe_batch3.py` → `supabase/data/new_pe_batch3.sql`. **All 60 PUBLISHED 18 Nov.** Live PE published: Aptitude 106, English 101, DI 85, Dzongkha 66, CA 6 = 364. Next: batch 4 (more Dzongkha + DI).

- **Colours follow the page (PR #49, merged 18 Nov):** `src/components/app/exam-theme-root.tsx` sets data-exam from the
  path (/dashboard/pe → PE orange, /dashboard/me → ME maroon, else profile). Exam chooser cards are now forms
  (`chooseExamAction`) that save the pathway. Founder's friend tested a free PE test successfully (25 questions).

- **One exam at a time (founder, 18 Nov):** PE first, ME months later for those who qualify — nobody prepares for
  both at once. "Both" removed from the welcome form; choosing PE/ME replaces the old choice; mock-test and
  past-paper pages have no All/PE/ME switch and open on the profile's exam (`src/lib/student/default-stage.ts`).
  Merged via PR #48 (no DB change). 2 old profiles still say "both" (treated as ME).

- **Latest (18 Nov, end of day):** PE batch 2 all published. Live PE MCQs published: Aptitude 86, English 81, DI 75,
  Dzongkha 56, CA 6 = 304 (goal ~500). Option shuffle live. **Next: "Start PE batch 3"** — proposed 60 =
  15 English, 15 Aptitude, 10 DI, 15 Dzongkha, 5 current affairs (founder has not confirmed the mix yet).
  Remember: make every stem unique (content_hash is on the stem only).

- **PE batch 2 WRITTEN (18 Nov):** 60 questions (20 English, 20 Aptitude, 20 DI) in `scripts/past-papers/new_pe_batch2.py`
  (answers re-computed by `check_batch2()`; correct answers spread evenly over A–D) → `supabase/data/new_pe_batch2.sql`.
  **LOADED LIVE 18 Nov as 60 drafts** (2 stems reworded: content_hash is on the stem only, so generic stems like "Which sentence is correct?" clash across batches — always make stems unique).
- Dzongkha batch 1: all 54 published (review page only showed 50 — fixed with a "N drafts waiting" note).
- **Option shuffle BUILT (18 Nov):** migration `20261206000100_shuffle_options.sql` (helper `attempt_options`, per-attempt order from md5(attempt id + option id); letters re-assigned A–D; picture-letter / "only/both/neither/all of the above" options keep order), test `99_shuffle_options.sql`. **APPLIED LIVE 18 Nov** after founder approval (version 20261206000100).
- (Old note) answer options were NOT shuffled (`exams.shuffle_options` exists but is unused). Batch 1 PE has
  B as the correct answer 28/60 times (D only 3). Proposed fix (needs founder approval): shuffle option order per
  attempt in the paper function, or reorder batch 1 options live.

0. **Founder direction (18 Nov):** the only official PE papers are 2010 and 2011 (already loaded). All further PE
   questions must be written by Claude, modelled on those papers, so premium students have "endless" practice.
   Goal ~500 published PE questions, then a regular batch. ME papers: founder will send all of them after
   confirming the real categories with RCSC. Next: "Start PE batch 2". 54 Dzongkha drafts still awaiting the founder's publish.

1. **Founder sent two Dzongkha reference books** (18 Nov) for writing Dzongkha questions:
   - *Dzongkha–English Dictionary*, 2nd ed., © Dzongkha Development Commission 2013 (1180 pages).
   - *The Grammar of Dzongkha* (Karma Tshering & George van Driem, Himalayan Linguistics, 2019; 720 pages),
     licence **CC BY-NC-ND 4.0 — no commercial use, no derivatives**.
   - **They are NOT in the repo** (the GitHub repo is public and both are copyrighted). In the same chat
     session they are at `/root/.claude/uploads/1e5440e4-299a-59c5-8896-aa7b23e5c884/795d0da8-PP-XII-Dzongkha-English-Dictionary.pdf`
     and `.../4dc21deb-eScholarship_UC_item_1h4211k0.pdf`; if missing, ask the founder to send them again.
   - Use them only as **reference**: write our own questions (word meanings, particles, spelling, sentence
     order, grammar rules). Do not copy example sentences or pages from the grammar book into the app.
     The founder said words may be copied from the dictionary (single words/meanings are fine).
   - Text layer: grammar book reads fine; the dictionary text layer **drops stacked letters** (e.g.
     བསླབ་བ comes out as བསབ་བ) — always check Dzongkha spelling against the page image (`pdftoppm -png -r 150 -f N -l N`).
2. **Dzongkha batch 1 WRITTEN (18 Nov):** 54 questions in `scripts/past-papers/new_dz_batch1.py` → `supabase/data/new_dz_batch1.sql`
   (17 honorific ཞེ་ས, 17 opposites འགལ་མིང, 8 word meanings, 12 genitive/ergative particles; each cites the dictionary
   printed page = PDF page − 13). Test-loaded OK. **LOADED LIVE 18 Nov as 54 drafts (awaiting_review)** after founder approval; founder said a speaker checked. Remaining: founder publishes in /admin/ai/review. (Old note:
   "Yes, load the new questions"; then load via Management API (as batch 1 PE), founder publishes in /admin/ai/review
   after a Dzongkha speaker checks. Dictionary parsing tip: in `pdftotext` (non-layout) output, \uf041 = OPP, \uf062 = HON,
   \uf044 = synonym, \uf069 = other spelling.
   Original plan for this step: Dzongkha questions batch 1 (~40, BCSE PE Dzongkha style as in the 2010/2011 papers), as a
   new module like `scripts/past-papers/new_pe_batch1.py` with `sec: 'dzongkha'` → `build_new_questions.py`
   → test load locally → ask founder "Yes, load the new questions" → founder publishes. Mark them clearly:
   **a fluent Dzongkha speaker must check before publishing.**
3. Then PE batch 2 (~60 English/Aptitude/DI); ME past papers when sent; on-hold three-paper layout (below).

## Earlier stop (17 Nov 2026, evening)

1. **Next task:** PE question batch 2 (another ~60 English/Aptitude/DI), same method as batch 1
   (`scripts/past-papers/new_pe_batch1.py` → `build_new_questions.py` → load as drafts → founder publishes in
   /admin/ai/review: "Select all that passed" → "Approve and publish", 50 per page).
2. **Founder will send:** Dzongkha–English dictionary PDFs (for Dzongkha questions) and ME past papers
   (RCSC pages: General, Dzongkha, Technical I/II/III, B.Ed., CSCE 2009).
3. **On hold:** three paper sections + automatic Paper II groups (see "ON HOLD" below) until the founder confirms
   the specialisation → Paper II grouping with RCSC.
4. **Drafts waiting:** 48 Dzongkha past-paper questions (need a Dzongkha speaker), 26 less-certain past-paper
   questions (status revision_requested) to recheck.
5. Live DB changes always need the founder's explicit "yes, apply"; publishing must be done by the founder.

## The founder and how to work with them

- Non-technical; works on an iPhone. Wants **step-by-step**, **one step at a time**,
  plain words, short messages. Sends screenshots. Does not want jargon or long options lists.
- Build and test first; show screenshots; then one pull request to merge. Avoid many small PRs.
  Database updates no longer need approval (standing permission, 19 Nov; see above); tell the founder
  before anything destructive (deleting data, removing published content).
- **STANDING RULE (founder, 20 Nov 2026): follow-on changes are automatic.** When the founder asks for a
  change, also update everything connected to it without being told (other screens, wording, package
  feature lists, daily plan, tests, docs, previews), and list briefly what else changed. Still ask first
  when a related change is a real business decision (prices, rules, removing content) or deletes data.
- **STANDING RULE (founder, 20 Nov 2026): changes apply immediately to everyone, including students part-way.**
  Every change must also update existing data that would otherwise keep the old behaviour: today's daily
  plans, saved choices, queued items, cached pages (revalidate), unfinished practice. Check "what already
  exists for current users?" for every change and fix it in the same migration. Never delete a student's
  answers, marks or history; for a test already in progress, change what is safe and apply the rest from
  the next step.
- **Checklist for EVERY founder change (founder, 20 Nov 2026, after having to ask twice):** before sending the
  PR, check and fix in the same PR: (1) everything that uses what changed (screens, buttons, links, daily
  plan, tests); (2) current users' existing data and half-finished work; (3) whether PE and ME both need it;
  (4) wording everywhere (package features, help text, previews, docs); (5) anything now broken or
  pointless because of the change. Then list briefly what else changed.
- Do not ask the founder to publish/unpublish content during development.
- Always give direct links (GitHub PR, site pages, Supabase/Vercel settings pages).
- Never invent RCSC exam rules; mark unconfirmed values ("from the founder's brief").
- No guaranteed-success claims. AI content needs human review (except current affairs, see CLAUDE.md).

## Accounts and services

| Service | Detail |
| --- | --- |
| Site | https://soma-preparations.vercel.app (private: access code in Vercel env `SITE_ACCESS_CODE`, Production only) |
| Code | GitHub `vinsmokeee/SOMA-PREPARATIONS-`; work branch `claude/soma-bcse-platform-sr39ur`; founder merges PRs on `main` |
| Hosting | Vercel team `soma-9932`, project `soma-preparations` (Hobby plan) |
| Database | Supabase project `ihmyqurrogrodtodxfef` (free plan). Migrations applied through the Management API; then set the version in `supabase_migrations.schema_migrations` |
| AI | Anthropic API key in Vercel (`ANTHROPIC_API_KEY`); prepaid credit, auto-reload off; current-affairs budget $0.50/day |
| Email | **No email service yet** (Supabase built-in: 2/hour, owner only). "Confirm email" is **OFF** (founder's choice): sign-up needs no email; emails only for new-device checks and password reset |
| Payments | Manual + T Bank QR (admin approval); sandbox gateway for tests; no bank gateway yet |

The founder's master plan audit is a Claude Doc: "Soma Master Plan — Audit and Roadmap".

## What is built (all live)

M1–M8 (site, exam engine, imports, practice/analytics, AI written-answer marking,
AI question drafts, current affairs with 3-hourly scheduler, payments/subscriptions/security),
private preview mode, and master-plan phases:

- **Phase 1 Exam architecture:** General/Technical/Dzongkha pathways (B.Ed hidden), 31
  specialisations (duplicates flagged), Paper II groups (unlinked until verified), per-paper
  settings with source, PE four sections, cut-off history (reference only), entry-based
  delivery, PE Nu 699 / ME Nu 799 (ME "coming soon"), ME final-result note.
- **Phase 3 Daily training:** daily plan, 30-day cycle, spaced revision, weekly/fortnightly
  tests, monthly mock, streaks with rest days, badges, reminders, admin page.
- **Phase 4 AI variations:** variations of verified questions, independent AI check,
  review queue with batch approve/reject, origin labels for students. Runs in the background.
- **New student look (PR #29, merged):** home → choose PE or ME → (ME: choose entry) → Free or
  Premium → the exam's own home. Returning students go straight back to their exam. Top bar:
  profile left, logo centre, bell right. Bottom tabs follow the exam. PE is saffron, ME maroon
  (`data-exam="ME"` in `globals.css`). Preview with sample data: `/dev/home-preview?screen=…`
  (fixture build only).
- **Results:** coloured score card, last year's cut-off as a reference, section bars and a rule-based
  "Your coach" card (`src/lib/exam/coach.ts`): marks lost per section, tips, pace (too fast /
  out of time), skip advice.
- **Mock tests:** Free gets one PE test per Bhutan day (`start_attempt`). Premium makes a new
  test each time (`create_mock_test`), with about 1 in 10 questions the student got wrong
  before. ME Free gets 3 AI marks. Free PE: one practice OR mock test a day in total
  (daily plan and Question of the Day not counted). Migrations `20261127000100`,
  `20261128000100` and `20261129000100` are applied live.
- **Student pages (PR #30, #31):** Back button on every student page, coloured PE / ME switch button,
  coloured public packages page, maroon ME entry boxes, About Soma + benefits below the PE/ME
  choice, "Why go Premium?" below Free/Premium. Payment wording is left out until the founder confirms it.
- **PR #32 (merged):** bottom bar is Home + News only; no PE/ME button (Back on an exam home goes to
  the PE/ME choice; "Change exam" is in the profile menu); ME "Change entry" link; "Free · see
  Premium" badge; News page has a "Practise with the news" box on top (now purple), news below.
- **PR #33/#34 (merged):** founder's logo (public/brand/soma-logo.png, never crop or alter; resized
  copies for header and icons). Each news area shows today's or latest stories, empty areas hidden.
  `ca.config.allow_single_source` = true (founder chose Yes). Device rule (migration `20261130000100`,
  live): new-device risk counts kinds of device ("Safari on iPhone"), not browser cookies, because
  in-app browsers (Gmail, Messenger) on one phone each get a cookie. The device e-mail link only
  works in the browser that requested it (PKCE): tell the founder to press-hold, copy, paste.
- **Past papers (PR #35, merged; loaded live):** BCSE 2010 + 2011 PE, 198 questions as `awaiting_review`
  drafts (origin `historical_official`, linked to `historical_papers`). Pictures under `public/papers/` via
  `questions.image_url` (migration `20261201000100`). Dzongkha shown as pictures of the original print;
  only 9 Dzongkha answers chosen (2010), 41 need a Dzongkha speaker. 4 low-confidence items flagged in the
  review comments. Source data and scripts: `scripts/past-papers/`. Next: founder reviews and publishes,
  then generate twisted/similar/new questions (goal ~500) and ME changes the founder will list.
- **ME structure (PR #36/#37, merged; migration `20261202000100` live):** six categories all offered;
  Education Service (B.Ed.) with General / Dzongkha graduate types (separate Paper I and II, shared III);
  Technical Paper I = "Languages and General Knowledge"; BCSE 2025 Paper III list (48) selectable, CSCE 2009
  list (31) kept inactive for old papers (`list_source`, `offered_years`); students choose their Paper II group
  (`profiles.subject_group_id`, 8 RCSC 2025 groups; spec→group mapping not published). Unclassified ME content
  is never served. 124 past-paper PE questions published; 48 Dzongkha + 26 less-certain remain drafts.
  Next: founder sends ME past papers (RCSC pages: General, Dzongkha, Technical I/II/III, B.Ed., CSCE 2009).
- **Speed (PR #38):** `vercel.json` runs functions in hnd1 (Tokyo) next to the Supabase DB (ap-northeast-1);
  pages were slow when functions ran in iad1. Founder confirmed it is fast now.
- **ON HOLD (founder confirming with RCSC):** "three paper sections per entry + Paper II group set automatically
  from the specialisation" (commit 8df8bd3, PR #39 closed unmerged; reverted on the branch). Restore by reverting
  the "Put on hold" commit once the founder confirms the specialisation → Paper II grouping. The live site keeps
  the previous flow (student chooses the Paper II group).
- **Free PE (PR #41, live; migration `20261205000100`):** free accounts get ONE 25-question test a day (about 6 per
  section) from the whole published PE bank, then "Join Premium"; the daily allowance is shared with practice sets
  (`free_pe_used_today`). Premium: full 100-question mock tests, unlimited.
- **Question of the Day (PR #40, live; migration `20261204000100`):** one question per Bhutan day; the News page shows
  "already answered" with a link to the result; blank time-outs start again; 10 minutes allowed.
- **New PE questions:** batch 1 (60, Claude-written; 13 twists linked to past papers) published by the founder via
  /admin/ai/review. Data: `scripts/past-papers/new_pe_batch1.py` → `build_new_questions.py` → `supabase/data/`.
  PE published MCQs now: Aptitude 66, English 61, DI 55, Dzongkha 2. Next: more batches (goal ~500); Dzongkha
  questions once the founder sends the Dzongkha–English dictionary PDFs (need a Dzongkha speaker to check).

See `docs/ROADMAP.md` for detail.

## Open items (in order)

1. **Founder is testing the new student look on the live site** and will send changes. Show
   **screenshots first** (a `/dev/home-preview` screen plus Playwright on an iPhone profile), then
   one PR. Vercel preview links need a Vercel login, so screenshots are the reliable way.
   Inner pages (practice, exams list, written) still use the older layout with the new colours.
2. **Founder's change list** — they will send more changes after testing with friends.
3. **Phase 2 (old papers):** waiting for PDFs (PE, Technical, General, Dzongkha ME samples).
   Then Dzongkha–English dictionary/reference books.
4. **Content:** only a handful of published questions; plans are short until papers/variations are added.
5. **Before launch: see docs/LAUNCH_CHECKLIST.md (the full list, kept up to date).** Short version: real email service (Brevo or Resend), email check before payment,
   one real QR test payment, Vercel Pro + Supabase Pro (~$45/month), domain, policy blanks
   and legal check, confirm RCSC facts (paper marks/durations, PE exemptions, Paper II groups),
   final launch checks (Phase 6), logo.
6. Phase 5 (batch PDF processing, pattern reports) after Phase 2.
7. Two old current-affairs questions say "According to the note…" / "According to The Hindu
   report…" — to archive later (ids 3d4b2b6e-…, 672bb8d3-…).

## Working rules for the code

See `CLAUDE.md`. Checks before any PR: lint, typecheck, unit, SQL (`npm run test:db`, needs a
local PostgreSQL), build with `SOMA_PUBLIC_DATA=fixture`, Playwright.
