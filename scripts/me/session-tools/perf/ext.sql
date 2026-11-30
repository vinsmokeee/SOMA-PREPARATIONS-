select (select json_agg(extname) from pg_extension) ext,
 (select stats_reset from pg_stat_statements_info) reset,
 (select count(*) from pg_stat_statements) n,
 version() v, current_setting('shared_buffers') sb, current_setting('max_connections') mc,
 (select pg_size_pretty(pg_database_size(current_database()))) dbsize;
