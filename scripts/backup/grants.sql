-- Writes the table, view and sequence permissions of the API roles (anon, authenticated, service_role) in schema
-- public as GRANT statements. The live project got most of them from Supabase's DEFAULT PRIVILEGES, which a NEW
-- project no longer applies the same way, so a restore must re-create them exactly (found by the 7 Dec 2026
-- real-project drill: students got "permission denied for table profiles"). Used by backup.sh -> grants.sql.
-- Row security still decides which rows each user sees; these are only the table-level permissions.
select format('revoke all on %s from anon, authenticated, service_role;', format('%I.%I', n.nspname, c.relname))
from pg_class c join pg_namespace n on n.oid = c.relnamespace
where n.nspname = 'public' and c.relkind in ('r', 'v', 'm', 'S', 'p')
union all
select format('grant %s on %s to %I;', string_agg(a.privilege_type, ', ' order by a.privilege_type), format('%I.%I', n.nspname, c.relname), r.rolname)
from pg_class c join pg_namespace n on n.oid = c.relnamespace
cross join lateral aclexplode(c.relacl) a
join pg_roles r on r.oid = a.grantee
where n.nspname = 'public' and c.relkind in ('r', 'v', 'm', 'S', 'p') and r.rolname in ('anon', 'authenticated', 'service_role')
group by n.nspname, c.relname, r.rolname
union all
-- column permissions (e.g. students may only update notifications.read_at)
select format('grant %s (%I) on %I.%I to %I;', a.privilege_type, att.attname, n.nspname, c.relname, r.rolname)
from pg_attribute att join pg_class c on c.oid = att.attrelid join pg_namespace n on n.oid = c.relnamespace
cross join lateral aclexplode(att.attacl) a
join pg_roles r on r.oid = a.grantee
where n.nspname = 'public' and att.attacl is not null and r.rolname in ('anon', 'authenticated', 'service_role');
