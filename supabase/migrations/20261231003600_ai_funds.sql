-- AI funds ledger (founder, 6 Dec 2026): record the money added to the Anthropic account and read how much is left.
-- Append-only: a wrong entry is corrected by a new "balance" entry (the balance read from the Anthropic console).
create table public.ai_funds (
  id          bigint generated always as identity primary key,
  kind        text not null check (kind in ('added', 'balance')),
  amount_usd  numeric(10, 2) not null check (amount_usd >= 0 and amount_usd <= 1000000),
  note        text check (note is null or char_length(note) <= 300),
  created_by  uuid default auth.uid(),
  created_at  timestamptz not null default now(),
  check (kind <> 'added' or amount_usd > 0)
);
create index ai_funds_created_idx on public.ai_funds (created_at desc);
alter table public.ai_funds enable row level security;
revoke update, delete, truncate on public.ai_funds from public, anon, authenticated;
create policy ai_funds_read on public.ai_funds for select to authenticated
  using ((select public.has_permission('ai.run')) or (select public.has_permission('settings.manage')));
create policy ai_funds_insert on public.ai_funds for insert to authenticated
  with check ((select public.has_permission('settings.manage')) and created_by = (select auth.uid()));
create trigger audit_ai_funds after insert on public.ai_funds for each row execute function public.audit_row_change();

-- Everything the page needs to work out the balance: the starting point, the money added since, and the tokens used since.
create or replace function public.admin_ai_funds()
returns jsonb
language plpgsql
stable
security definer
set search_path = ''
as $$
declare
  _bal public.ai_funds%rowtype;
  _first public.ai_funds%rowtype;
  _at timestamptz;
  _amount numeric := 0;
  _added numeric := 0;
begin
  if not (public.has_permission('ai.run') or public.has_permission('settings.manage')) then
    raise exception 'Missing permission ai.run or settings.manage' using errcode = '42501';
  end if;
  select * into _bal from public.ai_funds where kind = 'balance' order by created_at desc, id desc limit 1;
  select * into _first from public.ai_funds where kind = 'added' order by created_at, id limit 1;
  if _bal.id is not null and (_first.id is null or _bal.id > _first.id) then
    _at := _bal.created_at; _amount := _bal.amount_usd;
    select coalesce(sum(amount_usd), 0) into _added from public.ai_funds where kind = 'added' and id > _bal.id;
  elsif _first.id is not null then
    _at := _first.created_at; _amount := 0;
    select coalesce(sum(amount_usd), 0) into _added from public.ai_funds where kind = 'added' and id >= _first.id;
  else
    return jsonb_build_object('has_baseline', false, 'entries', '[]'::jsonb, 'since', '[]'::jsonb, 'last28', '[]'::jsonb);
  end if;
  return jsonb_build_object(
    'has_baseline', true,
    'baseline_at', _at,
    'baseline_amount', _amount,
    'added_since', _added,
    'entries', coalesce((select jsonb_agg(e order by e.created_at desc, e.id desc) from (
        select f.id, f.kind, f.amount_usd, f.note, f.created_at from public.ai_funds f order by f.created_at desc, f.id desc limit 30) e), '[]'::jsonb),
    'since', coalesce((select jsonb_agg(t) from (
        select coalesce(model, 'unknown') as model, sum(coalesce(input_tokens, 0)) as tin, sum(coalesce(output_tokens, 0)) as tout
        from public.ai_jobs where created_at >= _at group by 1) t), '[]'::jsonb),
    'last28', coalesce((select jsonb_agg(t) from (
        select coalesce(model, 'unknown') as model, sum(coalesce(input_tokens, 0)) as tin, sum(coalesce(output_tokens, 0)) as tout
        from public.ai_jobs where created_at >= now() - interval '28 days' group by 1) t), '[]'::jsonb)
  );
end;
$$;
revoke all on function public.admin_ai_funds() from public, anon;
grant execute on function public.admin_ai_funds() to authenticated, service_role;
