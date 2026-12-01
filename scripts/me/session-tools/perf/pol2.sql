select tablename, policyname from pg_policies where qual like '%entry_fits%' or with_check like '%entry_fits%';
