select json_agg(json_build_object('t',tablename,'p',policyname,'c',cmd,'q',qual,'w',with_check) order by tablename, policyname) from pg_policies where schemaname='public';
