# PE current-affairs questions — reviewer brief (QA only, change nothing)
Each line: id, st (published / ai_generated = not yet published), s = stem, op = options (A,B,C,D in order;
"*" = marked correct), x = explanation, and the news story it was written from: t = title, d = date, sm = summary,
sn = study notes ("[same story as above]" = same story as the previous line with a story).
Check every question:
1. Key: exactly one option correct by the story; others clearly wrong. For true/false items, the statement must be
   clearly true or clearly false by the story.
2. The question must make sense to a student who has NOT seen the story or our notes: flag stems that say
   "according to the note", "the available information", "the report" without naming it, or that test what the
   summary does/does not say rather than a fact. Flag "As of <date>" facts that will be stale or wrong.
3. Facts must match the story; flag anything the story does not support. Widely known facts that contradict
   the story: flag "potential" with evidence (you may WebSearch).
4. Language; 4 options expected (true/false items have 2: flag "format" as potential only, the PE paper uses 4).
5. Near duplicates (same fact asked twice).
Verdicts (one JSON line per id, input order, appended with Bash heredoc after each piece read):
 {"id":"...","v":"ok"} | {"id":"...","v":"error|potential","c":["key|fact|wording|stale|format|language"],"note":"...","ev":"..."}
 | {"id":"...","v":"dup","of":"<id>"}
"error" only when certain. Read the file in pieces of ~30 lines. Reply at the end with counts per verdict and the
5 most serious problems. Work files only in /tmp/pe_audit_work/<chunk>/.
