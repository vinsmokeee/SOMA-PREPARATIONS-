select p.proname, pg_get_functiondef(p.oid) from pg_trigger t join pg_proc p on p.oid=t.tgfoid where t.tgname in ('questions_workflow','question_options_guard','questions_content_hash');
