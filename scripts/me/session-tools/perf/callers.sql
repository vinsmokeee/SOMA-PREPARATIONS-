select p.proname, p.prosecdef definer, (length(p.prosrc)-length(replace(p.prosrc,'entry_fits','')))/10 n_calls
from pg_proc p join pg_namespace n on n.oid=p.pronamespace where n.nspname='public' and p.prosrc like '%entry_fits%' order by 1;
