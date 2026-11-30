select round(sum(heap_blks_hit)*100.0/nullif(sum(heap_blks_hit)+sum(heap_blks_read),0),2) table_cache_hit_pct,
 (select round(sum(idx_blks_hit)*100.0/nullif(sum(idx_blks_hit)+sum(idx_blks_read),0),2) from pg_statio_user_indexes) index_cache_hit_pct
from pg_statio_user_tables;
