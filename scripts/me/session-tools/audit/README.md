# Full-check helpers (first used 29 Dec 2026)

All three run inside one transaction that ends in `rollback`: nothing they do stays in the database.

- `access_test.sql`: acts as an outsider, a free student and a premium student and tries to read and change what they must not
  (questions, options, other students' data, roles, packages, staff functions). Every line must say blocked / 0 rows.
- `every_subject_mock.sql`: sets one ME test student to each subject in turn and starts a mock for each of its three papers.
  Replace `__OFF__` and `__LIM__` (8 subjects at a time keeps each call short). Reports started / the error, the number of items
  against the paper layout, the marks a student can get against the paper total, and the time taken.
- `pe_journey.sql`: one PE mock from start to result as a premium student: build, open (answers must be hidden), save,
  result before submit (must be refused), submit, result, save after submit (must be refused), notebook, scores.
