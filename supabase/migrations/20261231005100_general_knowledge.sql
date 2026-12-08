-- General Knowledge notes for ME students (founder, 5 Dec 2026; started 8 Dec 2026).
-- Short notes: one fact + a one-line explanation, on Bhutan and the world. Written in Merit Guide's own words, facts checked
-- against official sources (recorded per note). Every note starts as a draft; only staff with resources.manage see drafts;
-- students never read the table: they get published notes through gk_notes_for_me(), and only with ME Premium (or staff).
-- Not audit-logged on purpose (bulk loads would bloat audit_logs).
create table public.gk_notes (
  id           uuid primary key default gen_random_uuid(),
  scope        text not null check (scope in ('Bhutan', 'World')),
  topic        text not null check (topic in ('history', 'government', 'geography', 'world_affairs', 'science')),
  fact         text not null check (char_length(btrim(fact)) between 10 and 300),
  explanation  text not null check (char_length(btrim(explanation)) between 10 and 500),
  source_title text,
  source_url   text check (source_url is null or source_url ~* '^https://'),
  status       public.content_status not null default 'draft',
  ai_review    jsonb not null default '{}'::jsonb,
  verified_by  uuid references auth.users (id) on delete set null,
  published_at timestamptz,
  created_at   timestamptz not null default now(),
  updated_at   timestamptz not null default now(),
  check (status <> 'published' or (verified_by is not null and published_at is not null))
);
create unique index gk_notes_fact_uniq on public.gk_notes (lower(btrim(fact)));
create index gk_notes_status_topic_idx on public.gk_notes (status, topic, created_at);
create index gk_notes_verified_by_idx on public.gk_notes (verified_by);
create trigger gk_notes_updated_at before update on public.gk_notes for each row execute function public.set_updated_at();

alter table public.gk_notes enable row level security;
create policy gk_notes_staff_read on public.gk_notes for select to authenticated using ((select public.has_permission('resources.manage')));
create policy gk_notes_staff_insert on public.gk_notes for insert to authenticated with check ((select public.has_permission('resources.manage')));
create policy gk_notes_staff_update on public.gk_notes for update to authenticated
  using ((select public.has_permission('resources.manage'))) with check ((select public.has_permission('resources.manage')));
create policy gk_notes_staff_delete on public.gk_notes for delete to authenticated using ((select public.has_permission('resources.manage')));

-- Students: published notes only, with ME Premium (or staff testing).
create or replace function public.gk_notes_for_me()
returns jsonb
language plpgsql
stable
security definer
set search_path = ''
as $$
begin
  if (select auth.uid()) is null then raise exception 'NOT_SIGNED_IN' using errcode = '42501'; end if;
  if not (public.has_stage_access('ME') or (select public.has_permission('resources.manage')) or (select public.has_permission('exams.manage'))) then
    return jsonb_build_object('locked', true, 'notes', '[]'::jsonb);
  end if;
  return jsonb_build_object('locked', false, 'notes', coalesce((
    select jsonb_agg(jsonb_build_object('id', n.id, 'scope', n.scope, 'topic', n.topic, 'fact', n.fact, 'explanation', n.explanation,
                                         'source_title', n.source_title, 'source_url', n.source_url) order by n.topic, n.scope, n.created_at, n.id)
    from public.gk_notes n where n.status = 'published'), '[]'::jsonb));
end;
$$;
revoke all on function public.gk_notes_for_me() from public, anon;
grant execute on function public.gk_notes_for_me() to authenticated;
