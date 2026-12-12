# Dzongkha reference books (founder's standing instruction, 1 Dec 2026)

The founder gave Claude three PDFs to help with every Dzongkha question and answer in this project, and asked that they
be kept until the end of the project. **Use them for all Dzongkha work:** PE Dzongkha items, ME Dzongkha papers (General
Paper I, Dzongkha category, B.Ed. Dzongkha), spellings, honorifics, opposites, particles, translations and model answers.

| File | Book | Licence | Page offset |
|---|---|---|---|
| `dictionary.pdf` | *Dzongkha-English (Pocket) Dictionary*, 2nd ed., Dzongkha Development Commission (DDC), Thimphu 2013, ISBN 978-99936-15-21-7, 1180 pages | © DDC, all rights reserved | printed page = PDF page - 13 |
| `grammar.pdf` | Karma Tshering & George van Driem, *The Grammar of Dzongkha*, revised and expanded, Himalayan Linguistics 2019, 720 pages | CC BY-NC-ND 4.0; free at <https://escholarship.org/uc/item/1h4211k0> | printed page = PDF page - 10 |

The founder sent two copies of the grammar (one with the eScholarship cover page); they are the same book.

## Where the PDFs are kept

- **Not in this repository:** it is public, so the books must never be committed here (or under `public/`).
- **Private copy (stored 1 Dec 2026): GitHub `vinsmokeee/soma-reference` (private), folder `dzongkha/`**:
  `dictionary.pdf`, `grammar.pdf`, `grammar-with-cover.pdf`. To use them in a session: `add_repo` vinsmokeee/soma-reference,
  `git clone --depth 1 https://github.com/vinsmokeee/soma-reference /home/user/soma-reference`, then
  `mkdir -p <scratchpad>/dzref && cp /home/user/soma-reference/dzongkha/{dictionary.pdf,grammar.pdf,dictionary.clean.txt,dictionary.tagged.txt,grammar.txt,relations.json} <scratchpad>/dzref/`.
  Keep that repository private.
- **The grammar can always be downloaded again** from the eScholarship link above.
- If no copy can be found, ask the founder to send them again. Do not work from memory.

## How to use them

Put the PDFs in `<scratchpad>/dzref/` as `dictionary.pdf` and `grammar.pdf` (or set `DZREF`), then:

```
python3 scripts/me/session-tools/dzref.py dict <Dzongkha word or English>   # entries with printed page
python3 scripts/me/session-tools/dzref.py gram <term>                       # grammar passages with printed page
python3 scripts/me/session-tools/dzref.py page dict|gram <pdf page>          # page image (PNG) to look at
```

- **Use `dictionary.tagged.txt`, not the PDF's own text.** The PDF's font maps 16 stacked glyphs wrongly (it gives
  རོང་ཁ for རྫོང་ཁ, drops འི, སླ, སྤྱ, རྩ ...). Each glyph was checked by eye on rendered sheets and in word contexts
  (1 Dec 2026) and repaired by `scripts/me/session-tools/dz/clean_dict.py` (glyph ids in `FIX`). The marks are
  written out: [HON] honorific of the word, [HONFORM] the word itself is honorific, [OPP] opposite, [SYN] synonym,
  [ALSO] other spelling, [SHORT] short form. Rare glyphs (used 1-2 times) were not repaired. Two-column pages can
  mix neighbouring entries, so read a match in context or on the page image. The grammar's text is clean.
- Cite the printed page in explanations, e.g. "Source: DDC Dzongkha-English Dictionary, p. 22."
- A fluent Dzongkha speaker still checks Dzongkha items before they are published (founder's rule).

## Rules checked in the books (Claude's summary)

- **Genitive ending (of) and ergative ending (by):** same spelling rule for both (Grammar, p. 103; ergative p. 169):
  - after ན མ ར ལ: གྱི / གྱིས
  - after ག ང: གི / གིས
  - after ད བ ས: ཀྱི / ཀྱིས
  - after some vowel-final words: འི (e.g. ངའི), others take གི (e.g. ཁོ་གི).
- **Honorific speech:** Dzongkha has a separate honorific vocabulary for people of rank and for respect (Grammar
  ch. 8 section 4, p. 399). The dictionary marks honorific forms with HON, e.g. རྐང་པ (leg, foot) → honorific ཞབས
  (p. 22).
- Chapters worth knowing: script ch. 2 (p. 11); spelling and pronunciation ch. 3 (p. 27); pronouns, cases and the verbs
  'to be' ch. 4 (p. 97); numerals p. 130; ergative and present tenses ch. 5 (p. 169); past tenses and conjunctions ch. 6
  (p. 243); infinitive, future and the Bhutanese calendar ch. 7 (p. 315); imperative, honorifics, fixed expressions and
  proverbs ch. 8 (p. 375).

## Earlier use

PE Dzongkha batch 1 (18 Nov 2026, `scripts/past-papers/new_dz_batch1.py`) was written from these two books:
honorifics, opposites and meanings with dictionary pages, and the genitive and ergative particle rules.

## Bank check (1 Dec 2026, founder: "go through all questions in Dzongkha and correct the mistakes")

Tools in `scripts/me/session-tools/dz/`: `check_bank.py` (syllables found in neither book, letters dropped or added
by the RCSC fonts, genitive/ergative spelling rule, tsheg before shad), `apply_fixes.py` (the corrections, each judged
in context), plus the glyph tools used to repair the dictionary (`glyphs.py`, `sheets.py`, `zoom.py`, `ctx*.py`,
`seq.py`, `clean_dict.py`).

- Checked: all 1,815 questions with Dzongkha text (PE and ME, all statuses): stems, options, explanations, model
  answers and key points.
- **Corrected live: 169 questions** (7 published). SQL with every change: `supabase/data/dz_corrections_2026_12_01_a.sql`
  and `_b.sql`; undo files `_undo_a.sql`, `_undo_b.sql` restore the old text if ever needed. Main groups: RCSC font
  damage in Traditional Medicine papers (ལྕྨེ→ལྕེ, འགྲྲོ→འགྲོ, བཟྱི→བཟི, ཐྱིག→ཐིག, འཐྱིབས→འཐིབས ...), dropped letters
  (ཉིན་བསར→ཉིན་བསྟར, འཕལ→འཕྲལ, དབངས→དབྱངས, བརམས→བརྩམས, བོ་གྲོས→བློ་གྲོས, གད་རྙིགས→གད་སྙིགས ...), missing tsheg
  (རྡོརྗེ→རྡོ་རྗེ, ཧཡེ→ཧ་ཡེ ...), 13 genitive/ergative endings, tsheg before shad, Claude's notes ལོ་པོན→སློབ་དཔོན, and
  five practice answers (honorific tea གསོལ་ཇ, enter འཛུལ, page ཤོག་ལེབ, hero དཔའ་རྩལ་པ, garbage ཕྱགས་སྙིགས).
- Verified and fine: the 71 fill-in-the-particle answers follow the grammar rule; ~300 honorific/opposite/synonym
  answers have no pair that the dictionary contradicts.
- Left as they are on purpose: wrong options and stems of language questions (they show wrong forms on purpose), names
  and foreign words (ཌི་ཇི་ཊཱལ, ཀོ་ཝིཌ ...), classical/Buddhist and Traditional Medicine terms not in a pocket dictionary,
  Sowa Rigpa disease codes (ཅཀ༠༣, ཇཚ ༠༠ ...), and dotted blanks (་་་་་་).
- **For a Dzongkha reader (not confirmable in the books):** བཅིན used as 'because' in 8 practice answers; ཕམ་གིས
  (Dzongkha 'parents'); TM wording མྱོག, ཕོ་རྩ་བོང་རྨེད, ཐེས་པོ / ཐེང་པོ, འཕོད་ཆུང, བརྒྱ་དཔྱའ (percent); the two
  ambiguous double tsheg in ག་ནི་་བ and རུང་བ་་ངོས་འཛིན.


## Known wrong words (fixed 12 Dec 2026)
- "སྟོང་ས་" (as in "སྟོང་ས་ནང་ …", fill in the blank) is WRONG. Correct word: "ས་སྟོང་" (founder, 12 Dec 2026). 364 live questions (204 published) and 586 places in the loading scripts were corrected. Do not write the wrong order in new questions. Other words that merely contain these letters are fine (སྟོང་སྐྱུག་, སྟོང་སུབས་, སྟོང་སྦེ་, སྟོང་སྒྲེག་).
