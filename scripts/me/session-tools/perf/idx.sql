select i.relname idx, s.idx_scan, pg_size_pretty(pg_relation_size(i.oid)) size, pg_get_indexdef(i.oid) def
from pg_index x join pg_class i on i.oid=x.indexrelid join pg_class t on t.oid=x.indrelid
left join pg_stat_user_indexes s on s.indexrelid=i.oid
where t.relname in ('questions','question_options','exam_questions','attempt_answers','evaluations','profiles') order by t.relname, s.idx_scan desc;
