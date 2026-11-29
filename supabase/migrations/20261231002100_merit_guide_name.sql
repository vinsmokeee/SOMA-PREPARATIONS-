-- Founder, 29 Nov 2026: the platform is renamed from SOMA Academy to Merit Guide.
-- Rewrites the wording the database itself shows students and staff. History
-- (sent notifications, audit logs, existing order numbers) is left as it was.

-- 1. Functions whose messages name the platform.
do $$
declare
  f record;
  def text;
begin
  for f in
    select p.oid from pg_proc p join pg_namespace n on n.oid = p.pronamespace
    where n.nspname = 'public' and p.prosrc ~ '\m(SOMA|Soma)\M'
  loop
    def := pg_get_functiondef(f.oid);
    def := regexp_replace(def, '\m(SOMA|Soma) (Academy|Preparations)\M', 'Merit Guide', 'g');
    def := regexp_replace(def, '\mSoma\M', 'Merit Guide', 'g');
    execute def;
  end loop;
end $$;

-- 2. New order numbers start with MG- (existing SOMA- numbers stay valid).
alter table public.orders
  alter column reference set default ('MG-' || upper(substr(replace(gen_random_uuid()::text, '-', ''), 1, 10)));

-- 3. Reference wording shown on the site and in the admin area.
update public.exam_cycles set notes = replace(notes, 'Soma''s', 'Merit Guide''s') where notes like '%Soma%';
update public.source_documents set usage_notes = replace(usage_notes, 'Soma''s', 'Merit Guide''s') where usage_notes like '%Soma%';
update public.exam_categories set pe_rule_note = replace(pe_rule_note, 'Soma ', 'Merit Guide ') where pe_rule_note like '%Soma %';
update public.packages set terms = replace(terms, 'Soma''s', 'Merit Guide''s') where terms like '%Soma%';
update public.specialisations set review_note = replace(review_note, 'by Soma', 'by Merit Guide') where review_note like '%by Soma%';
update public.app_settings set value = replace(value::text, 'after Soma verifies', 'after Merit Guide verifies')::jsonb
  where value::text like '%after Soma verifies%';

-- 4. Practice passages written in-house (their stems credit the platform).
update public.questions set stem = replace(replace(stem, 'written by Soma)', 'written by Merit Guide)'), '(Soma གིས', '(Merit Guide གིས')
  where stem like '%written by Soma)%' or stem like '%(Soma གིས%';
