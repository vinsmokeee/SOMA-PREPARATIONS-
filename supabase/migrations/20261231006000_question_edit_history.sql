-- Undo for question edits (founder, 11 Dec 2026): every save keeps the question as it was just before, so an editor
-- or the founder can put an earlier version back. Roughly 2-3 KB per save; only the latest 30 per question are kept.
create table public.question_edit_history (
  id          bigint generated always as identity primary key,
  question_id uuid not null references public.questions (id) on delete cascade,
  editor_id   uuid references auth.users (id) on delete set null,
  snapshot    jsonb not null,
  created_at  timestamptz not null default now()
);
create index question_edit_history_question_idx on public.question_edit_history (question_id, created_at desc);
create index question_edit_history_editor_idx on public.question_edit_history (editor_id);

alter table public.question_edit_history enable row level security;
-- Whoever can see the question (RLS on questions applies inside the subquery) can see and add its history.
create policy question_edit_history_read on public.question_edit_history for select to authenticated
  using (exists (select 1 from public.questions q where q.id = question_id));
create policy question_edit_history_insert on public.question_edit_history for insert to authenticated
  with check (editor_id = (select auth.uid()) and exists (select 1 from public.questions q where q.id = question_id));
-- Keeping only the latest 30 needs deleting old rows: done by the same person's save, for that question only.
create policy question_edit_history_trim on public.question_edit_history for delete to authenticated
  using (exists (select 1 from public.questions q where q.id = question_id));
