# Student check, 19 Dec 2026 (Claude, from the code and the live database; no student login available)

**Checked:** all 111 browser tests pass (fixture build); every internal link in the site points to a real page (109 routes); live question counts; mock availability from PUBLISHED questions only (the mock builder uses only published questions: `mocks_pick_by_marks`).

## Finding 1 (important): subjects with few published questions
Students see only published questions. Fresh mocks possible from published questions today (target 10), `mock_gap.sql` with the status filter set to `published`:
- **0 mocks:** Audiology & Speech-Language Pathology, Drungtsho Paper II and Paper III, Fishery Science, Occupational Therapy (new, awaiting expert review); Dzongkha category Paper I and Paper III (whole paper).
- **1 mock:** Food Science, Forestry, GIS, Horticulture, Instrumentation & Control, MBBS, Mechatronic, Meteorology/Hydrology, Mining.
- **2 mocks:** Geology, Mechanical, Medical Laboratory Technology. **3:** Law.
- All other paper-units have 10 or more. PE: 5,426 published. Pharmacy: all 521 published.
Cause: ME has 7,735 questions awaiting review + 578 drafts; they are not visible to students until an editor checks and the founder publishes. Fix = expert review and publish (no code).

## Finding 2: nothing else broken found
Packages (PE coming soon 'Opens in 2027', ME coming soon 'Opens in 2027', combo retired), profile save, Back button rules, menu and Practice rules are covered by tests; real login behaviour still needs a phone check (list below).

## Tap-through list for the founder (phone)
1. Sign in; Home opens your last exam; menu has Home, Today's plan, Practice, Current affairs, My scores, Exam history, My profile...
2. PE: tiles open (My scores, Current affairs, OMR, Paused, Last-minute, Notebook); Start a mock; finish it; result; "Back to menu"; Back = PE/ME choice.
3. Practice (menu): PE shows PE only; with both exams a PE/ME switch shows; build a 10-question set.
4. Exam history and My scores: PE shows PE, then switch to ME and see ME.
5. ME: Paper I/II/III cards; open a paper; start a mock; result; Back = ME home.
6. My profile: change Dzongkhag and Exam year, Save, they stay.
7. Subscription: PE and ME cards show 'Opens in 2027'; no buy button.
8. Back button: from Current affairs story, from a result, from the PE home.
