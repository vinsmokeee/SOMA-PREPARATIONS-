select relname tbl, n_live_tup rows, pg_size_pretty(pg_total_relation_size(relid)) size, seq_scan, idx_scan,
  seq_tup_read, round(seq_tup_read::numeric/greatest(seq_scan,1)) rows_per_seq
from pg_stat_user_tables where schemaname='public' order by seq_tup_read desc limit 18;
