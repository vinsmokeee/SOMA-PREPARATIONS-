begin;
-- Performance guard (founder, 1 Dec 2026: "make sure it doesn't get slow over time"). Two rules that, if broken by a
-- future change, made the site slower as the question bank and the student count grew. A failure here is not a style
-- complaint: it is the slowdown the performance audit (docs/PERFORMANCE_AUDIT.md) removed, coming back.

-- 1. Security rules must evaluate permission checks once per query, not once per row:
--    write (select public.has_permission('x')) and (select auth.uid()), never the bare call.
select tests.assert((select count(*) = 0 from pg_policies
  where schemaname = 'public'
    and regexp_replace(coalesce(qual, '') || ' ' || coalesce(with_check, ''),
                       '\(\s*SELECT\s+(public\.)?[a-z_.]+\([^)]*\)', '', 'gi') ~ '(has_permission|is_staff|is_super_admin|has_any_package|has_role)\(|auth\.uid\(\)'),
  'RLS policies call has_permission()/is_staff()/auth.uid() once per row: wrap them as (select ...): '
  || coalesce((select string_agg(tablename || '.' || policyname, ', ') from pg_policies
       where schemaname = 'public'
         and regexp_replace(coalesce(qual, '') || ' ' || coalesce(with_check, ''),
                            '\(\s*SELECT\s+(public\.)?[a-z_.]+\([^)]*\)', '', 'gi') ~ '(has_permission|is_staff|is_super_admin|has_any_package|has_role)\(|auth\.uid\(\)'), ''));

-- 2. Tables that grow with students need an index on every foreign key (a full scan per lookup would grow with them).
create temp table pg_missing as
select c.conrelid::regclass::text as tbl, c.conname
from pg_constraint c
where c.contype = 'f' and c.connamespace = 'public'::regnamespace
  and c.conrelid::regclass::text in ('attempt_answers', 'exam_attempts', 'exam_questions', 'evaluations', 'login_events',
      'user_sessions', 'daily_plans', 'daily_plan_items', 'revision_queue', 'notifications', 'entitlements',
      'training_stats', 'achievements', 'answer_pages')
  and not exists (select 1 from pg_index i where i.indrelid = c.conrelid and i.indisvalid
                  and (string_to_array(i.indkey::text, ' ')::int2[])[1:cardinality(c.conkey)] = c.conkey);
-- known and accepted (low volume, rarely looked up by this column): who assigned/granted something
delete from pg_missing where conname ~ '(assigned_by|granted_by|requested_by|created_by|verified_by|reviewed_by)_fkey$';
select tests.assert((select count(*) = 0 from pg_missing),
  'foreign keys without an index on a table that grows with students: ' || coalesce((select string_agg(tbl || ' ' || conname, ', ') from pg_missing), ''));
rollback;
