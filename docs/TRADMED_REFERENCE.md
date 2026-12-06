# Traditional Medicine (Sowa Rigpa) textbooks - founder's reference (6 Dec 2026)

The founder sent eight Faculty of Traditional Medicine (Khesar Gyalpo University of Medical Sciences of Bhutan) textbooks
in Dzongkha/Choeke, "like the Dzongkha-English dictionary: a reference for you. Save them, do not delete."
**Use them for ALL Traditional Medicine work** (Paper II, Paper III Drungtsho, Dzongkha answers): write questions and
answers in your own words from the books, record the book title in `ai_review.issues`, never copy text, and still flag
everything for a Drungtsho. The faculty page listing them: ftm.edu.bt, "Text Book Materials" (the site is blocked from the
cloud container; the founder sends the PDFs).

## Where they are kept
- **Not in this public repository.** Private copy: GitHub `vinsmokeee/soma-reference` (private), folder `tradmed/`
  (committed 6 Dec 2026). Use: `add_repo` vinsmokeee/soma-reference, clone to `/home/user/soma-reference`, copy the PDFs to
  the scratchpad. Keep that repository private. If no copy is found, ask the founder to resend.
- Text layer: the PDFs use the DDC_Uchen font, which drops letters in `pdftotext` output. Recover text with
  `scripts/me/session-tools/dz/dec.py <pdf> <page>` (reads glyph names) or read the page images.

## The books (from the contents pages)
| File | Pages | Content |
|---|---|---|
| `Tsawa_do_and_druba_lue.pdf` | 112 | Root Tantra, the body: how the body forms (7-33), its divisions, seats of the humours (35-55), signs (55-68), functions (68-71). Best source for basics. |
| `Jorwa_mengi_ned.pdf` | 87 | Compounding medicines: tastes and potencies (1-10), formulation rules (10-64), medicine types and methods (64-71). |
| `Zhejed_mengi_dho.pdf` | 90 | Explanatory material on medicine preparations: decoctions (3-12), powders (13-38), pills (39-46), butters, ashes, wines (70-74) and more. |
| `Tshadpa_Sowa.pdf` | 77 | Healing of hot (fever) disorders: types, signs, treatment. |
| `Chajed_and_Thamal.pdf` | 37 | Six general chapters (foundations; treatment). |
| `Dung_dang_gaypa_rotsawa.pdf` | 106 | Seven disorder groups; chapter 6 on rejuvenation ("ro-tsa"). |
| `Doen_noed_sowa.pdf` | 61 | Spirit-related disorders and organ disorders (kidney, stomach, etc.). |
| `Doed_ney.pdf` | 66 | Spirit-related ("gdon") disorders, five chapters. |

Recovered text of Tsawa, Jorwa, Zhejed and Tshadpa is in the same private repo, `tradmed/text/*.txt` (page markers `=== PDF page N`); search it first.

Titles are the founder's file names; the content notes come from the contents pages only and were not yet read in full.
