select r.rolname, s.calls, round(s.mean_exec_time::numeric,1) mean_ms, round(s.max_exec_time::numeric,0) max_ms,
  round(s.total_exec_time::numeric/1000,1) total_s, s.rows, round((s.shared_blks_hit+s.shared_blks_read)::numeric/greatest(s.calls,1)) blks_per_call,
  left(regexp_replace(s.query,'\s+',' ','g'),170) q
from pg_stat_statements s join pg_roles r on r.oid=s.userid
where r.rolname in ('authenticated','anon','authenticator','service_role')
order by s.total_exec_time desc limit 40;
