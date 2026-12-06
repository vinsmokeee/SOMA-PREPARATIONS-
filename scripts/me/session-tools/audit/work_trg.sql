select tgname, tgrelid::regclass from pg_trigger where not tgisinternal and tgrelid in ('public.questions'::regclass,'public.question_options'::regclass);
