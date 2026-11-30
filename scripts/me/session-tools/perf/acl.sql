select proname, proacl::text, pg_get_function_identity_arguments(oid) from pg_proc where proname in ('my_me_progress','practice_options','question_batches_waiting','entry_fits');
