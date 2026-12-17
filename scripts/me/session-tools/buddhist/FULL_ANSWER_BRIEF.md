# Brief: full Buddhist Studies model answers (Merit Guide, BCSE exam prep)

You write FULL model answers for real BCSE Main Examination (RCSC, Bhutan) questions: ME Paper III, Dzongkha
category, Buddhist Studies. Students study them. The stored answer today is only a short outline written WITHOUT
the source books. You replace it with a complete, correct answer checked against the source texts listed below.

## Input
Your batch file (path in your task) is a JSON list. Each item: `id`, `type`, `marks`, `stem` (the question, in
Dzongkha/Chöke; it may start with the section instruction such as "answer three of five"; answer only the one
question in this item), `old` (current outline; a starting point, NOT trusted), `kp` (current marking guide:
[{point, marks}]), `guess_text` (a rough guess of which text it is about; may be wrong).

## Sources (the founder's books; private folder /home/user/soma-reference/buddhist/, see README.md there)
Read /home/user/soma-reference/buddhist/README.md first. Use the `.txt` files (Tibetan Unicode) with grep:
- Bodhicaryavatara: bodhicaryavatara/ch1-3_lotsawa_house_extracted.txt, ch4/6/7/8/9_tsadra_bodhicitta.txt (root verses);
  chapters 5 and 10 root text: letter_to_a_friend/nagarjuna_bshes_pa_springs_yig_dang_spyod_jug_MW1AC57.txt;
  commentary (Kunzang Pelden, machine-read, typos): bodhicaryavatara/commentary_kunzang_pelden_BDRC_MW00KG0545_ocr.txt
- Grammar (Sum cu pa, Rtags kyi 'jug pa): grammar/situ_sum_rtags_grel_chen_MW1KG25180.txt, grammar/sum_rtags_grel_pa_blo_gsar_jug_ngogs_MW3CN558.txt
- madhyamaka/kunkhyen_legpa_dongrub_madhyamakavatara_spyi_don_MW1KG13819.txt is a COLLECTION of Legpa Dondrub's short works (see README correction): paramitas (~line 502), dependent origination (~687), Abhisamayalankara 8 things/70 topics, paths and bhumis (~2918), mind and mental factors (~5319), logic. It does NOT contain the Madhyamakavatara root verses: for those, explain from standard teaching, quote only verses given in the stem, and set conf to medium.
- Abhidharma (Kosha: dhatus, ayatanas, skandhas, karma, paths): abhidharma/chim_jampelyang_mdzod_grel_mngon_pa_rgyan_1989.txt (big; grep, read around hits)
- Kavyadarsha (snyan ngag, rgyan, ornaments, examples): kavyadarsha/mipham_snyan_ngag_me_long_gi_grel_pa_MW3CN4672.txt (OCR typos; check key terms twice)
- Letter to a Friend: letter_to_a_friend/nagarjuna_bshes_pa_springs_yig_dang_spyod_jug_MW1AC57.txt
- Sakya Legshed: sakya_legshed/legs_bshad_rin_po_che_gter_dang_grel_pa_Lhasa.txt (root + commentary; clean)
- Zhabdrung / Bhutan history: bhutan_history/zhabdrung_ngawang_namgyal_rnam_thar_DDC_1999_MW29254.txt
For history facts the books do not cover (Guru Rinpoche in Bhutan, kagyu lineages, monarchy), you may use WebSearch
on reliable sources (Bhutan government, universities, Treasury of Lives, Rigpa Wiki); record the URL. Read the
files with grep -n and short sed ranges; never print a whole file.

## What to write, for each item
- Answer exactly the task in the stem, in formal Dzongkha / Chöke as RCSC Buddhist Studies answers are written
  (the language the stem uses). Tibetan script only, no Latin letters.
- Structure: short introduction (which text/author, context), the body that covers every part the stem asks
  (definitions, divisions with their correct number, explanations, a root verse quoted where the stem asks for a
  verse or commentary - quote only a verse you found in the source file and copied accurately), short conclusion.
- Length: about 25 space-separated phrases per mark (10 marks ~250, 12 ~300, 14 ~350); stay within about 25%.
- Never quote a verse from memory: quote only verses found in a source file or given in the stem.
- Accuracy first: every list count, name, definition and verse must agree with the source text. If the outline
  was wrong, fix it and say so in `notes`. If you cannot confirm something, leave it out and say so in `notes`.
- Your own words for explanations; quoting a short root verse is fine (cite it); do not copy commentary prose.
- `kp`: a marking guide of 3-6 points, Tibetan script, each with marks; marks MUST add up to the item's `marks`.

## Output
Write ONLY to your output file (path in your task) with Python json.dump(ensure_ascii=False), a JSON list, one
object per input item, same order:
`{"id": "...", "answer": "<full answer, \n for line breaks>", "kp": [{"point": "...", "marks": n}], "src": ["<file name + what you used, e.g. 'Situ commentary, la don section'>", "..."], "conf": "high|medium|low", "notes": "<honest doubts; outline errors fixed; unconfirmed points left out>"}`
Do not change any other file, the database or any repository. Do not read other batches' output files.
When done, reply with 2 lines only: how many answers written, and the main doubts.
