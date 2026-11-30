select s.calls, round(s.mean_exec_time::numeric,1) mean_ms, round(s.total_exec_time::numeric/1000,1) total_s,
  substring(regexp_replace(s.query,'\s+',' ','g') from '"public"\."([a-z_]+)"\(') fn,
  substring(regexp_replace(s.query,'\s+',' ','g') from 'FROM "public"\."([a-z_]+)"') tbl,
  left(regexp_replace(s.query,'\s+',' ','g'),600) q
from pg_stat_statements s join pg_roles r on r.oid=s.userid
where r.rolname in ('authenticated','anon') and s.mean_exec_time > 100
order by s.total_exec_time desc limit 25;
