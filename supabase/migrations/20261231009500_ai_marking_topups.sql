-- AI marking top-ups (founder, 25 Dec 2026): 25 / 50 / 100 extra AI markings for Nu. 299 / 499 / 799.
-- * Only students with active ME Premium can see and buy them (free and PE-only students never see them).
-- * They use the same orders and payments as packages, so a bank gateway opens them automatically (confirm_payment ->
--   activate_order); staff approval is only for manual transfers.
-- * They add markings, never access: no entitlement is made. Markings end with the ME access they were bought in.
-- * When a top-up is paid, written answers left unmarked are put in the marking queue by themselves.
-- * The packs start as "coming soon": the founder turns them to Available when the bank gateway works.

alter table public.packages add column if not exists kind text not null default 'access' check (kind in ('access', 'ai_topup'));
alter table public.packages add constraint packages_topup_check
  check (kind = 'access' or (coalesce(ai_evaluations, 0) > 0 and not includes_pe and not includes_me and not until_exam));
alter table public.packages drop constraint if exists packages_check2;
alter table public.packages add constraint packages_check2
  check (status <> 'available' or access_days is not null or access_ends_at is not null or until_exam or kind = 'ai_topup');

-- How many markings the student was promised when the order was made (a later change in Admin does not alter it).
alter table public.orders add column if not exists ai_evaluations int check (ai_evaluations is null or ai_evaluations > 0);

create table public.ai_topups (
  id          uuid primary key default gen_random_uuid(),
  user_id     uuid not null references auth.users (id) on delete cascade,
  order_id    uuid not null unique references public.orders (id) on delete cascade,   -- one order can never add twice
  evaluations int not null check (evaluations > 0),
  status      text not null default 'active' check (status in ('active', 'refunded')),
  created_at  timestamptz not null default now()
);
create index ai_topups_user_idx on public.ai_topups (user_id, created_at);
alter table public.ai_topups enable row level security;
create policy ai_topups_read on public.ai_topups for select to authenticated
  using (user_id = (select auth.uid()) or (select public.has_permission('payments.verify')));
revoke insert, update, delete on public.ai_topups from anon, authenticated;
create trigger audit_ai_topups after insert or update or delete on public.ai_topups for each row execute function public.audit_row_change();

-- Top-up packs are hidden from everyone but ME Premium students, buyers looking at their own orders, and staff.
alter policy packages_public on public.packages
  using ((kind = 'access' and status in ('available', 'coming_soon')) or (select public.has_permission('packages.manage')));
create policy packages_topup_read on public.packages for select to authenticated
  using (kind = 'ai_topup' and (
    (status in ('available', 'coming_soon') and ((select public.has_stage_access('ME')) or (select public.has_permission('payments.verify'))))
    or id in (select o.package_id from public.orders o where o.user_id = (select auth.uid()))));

-- ME Premium students; and staff who check payments, to test with the test gateway.
create or replace function public.can_buy_ai_topup() returns boolean
language sql stable security definer set search_path = '' as $$
  select public.has_stage_access('ME') or public.has_permission('payments.verify')
$$;
revoke all on function public.can_buy_ai_topup() from public, anon, authenticated;

-- The allowance of one student: the package's markings plus the top-ups bought during the same ME access.
CREATE OR REPLACE FUNCTION public.evaluation_allowance_of(_uid uuid)
 RETURNS jsonb
 LANGUAGE plpgsql
 STABLE SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare
  _cfg jsonb := public.evaluation_config();
  _since timestamptz;
  _limit int;
  _pkg_limit int;
  _used int;
  _extra int;
  _paid boolean;
  _boss boolean;
  _topup int := 0;
begin
  if _uid is null then raise exception 'NOT_SIGNED_IN' using errcode = '42501'; end if;
  select min(e.starts_at), max(p.ai_evaluations) into _since, _pkg_limit
  from public.entitlements e join public.packages p on p.id = e.package_id
  where e.user_id = _uid and e.revoked_at is null and e.status = 'active' and p.includes_me and e.starts_at <= now()
    and (e.ends_at is null or e.ends_at > now());
  _paid := _since is not null;
  _limit := case when _paid then coalesce(_pkg_limit, (_cfg ->> 'me_package_total')::int, 100)
                 else coalesce((_cfg ->> 'free_total')::int, 3) end;
  if _paid then
    select coalesce(sum(t.evaluations), 0) into _topup from public.ai_topups t
    where t.user_id = _uid and t.status = 'active' and t.created_at >= _since;
    _limit := _limit + _topup;
  end if;
  select count(*) into _used from public.evaluations ev
  where ev.requested_by = _uid and ev.method = 'ai_feedback' and ev.status not in ('failed', 'withdrawn')
    and (not _paid or ev.assigned_at >= _since);
  select count(*) into _extra from public.ai_allowance_uses u
  where u.user_id = _uid and (not _paid or u.created_at >= _since);
  _used := _used + _extra;
  -- The super administrator (the founder) has no marking limit, for testing (founder, 15 Dec 2026).
  select exists (select 1 from public.user_roles where user_id = _uid and role = 'super_admin') into _boss;
  if _boss then _limit := 100000; end if;
  return jsonb_build_object('limit', _limit, 'used', _used, 'remaining', greatest(_limit - _used, 0), 'plan', case when _paid then 'me' else 'free' end,
                            'topup', _topup, 'unlimited', _boss, 'since', _since);
end;
$function$;

revoke all on function public.evaluation_allowance_of(uuid) from public, anon, authenticated;

create or replace function public.my_evaluation_allowance() returns jsonb
language sql stable security definer set search_path = '' as $$ select public.evaluation_allowance_of(auth.uid()) $$;
revoke all on function public.my_evaluation_allowance() from public, anon;
grant execute on function public.my_evaluation_allowance() to authenticated;

-- Submitted written answers that are ready but were never marked (no markings were left), newest paper first.
create or replace function public.waiting_answers(_uid uuid, _since timestamptz)
returns table (answer_id uuid, max_score numeric)
language sql stable security definer set search_path = '' as $$
  select aa.id, coalesce(eq.marks, q.marks)
  from public.exam_attempts a
  join public.attempt_answers aa on aa.attempt_id = a.id
  join public.exam_questions eq on eq.id = aa.exam_question_id
  join public.questions q on q.id = eq.question_id
  where a.user_id = _uid and a.status <> 'in_progress' and a.submitted_at >= _since and q.question_type <> 'mcq'
    and coalesce(btrim(aa.text_answer), '') <> ''
    and (aa.answer_mode is distinct from 'handwritten' or aa.transcript_status = 'confirmed')
    and not exists (select 1 from public.evaluations ev where ev.answer_id = aa.id and ev.status <> 'withdrawn')
    and not public.question_not_chosen(a.id, aa.exam_question_id)
  order by a.submitted_at desc, a.id, eq.position
$$;
revoke all on function public.waiting_answers(uuid, timestamptz) from public, anon, authenticated;

-- Queues as many of them as there are markings left. The AI worker marks them within a minute or two (daily limits still hold).
create or replace function public.queue_waiting_answers(_uid uuid) returns int
language plpgsql security definer set search_path = '' as $$
declare _al jsonb; _left int; _n int;
begin
  perform pg_advisory_xact_lock(hashtextextended('soma-ai-user:' || _uid::text, 0));
  _al := public.evaluation_allowance_of(_uid);
  _left := (_al ->> 'remaining')::int;
  if _left <= 0 or _al ->> 'since' is null then return 0; end if;
  insert into public.evaluations (answer_id, method, status, max_score, requested_by)
  select w.answer_id, 'ai_feedback', 'queued', w.max_score, _uid
  from public.waiting_answers(_uid, (_al ->> 'since')::timestamptz) w limit _left
  on conflict do nothing;
  get diagnostics _n = row_count;
  return _n;
end;
$$;
revoke all on function public.queue_waiting_answers(uuid) from public, anon, authenticated;

-- Everything the top-up box needs; null for students who may not see it.
create or replace function public.my_ai_topup() returns jsonb
language plpgsql stable security definer set search_path = '' as $$
declare _al jsonb;
begin
  if auth.uid() is null or not public.can_buy_ai_topup() then return null; end if;
  _al := public.evaluation_allowance_of(auth.uid());
  return _al || jsonb_build_object(
    'waiting', case when _al ->> 'since' is null then 0
                    else (select count(*) from public.waiting_answers(auth.uid(), (_al ->> 'since')::timestamptz)) end,
    'packs', coalesce((select jsonb_agg(jsonb_build_object('slug', p.slug, 'name', p.name, 'price', p.price, 'markings', p.ai_evaluations,
                                                           'open', p.status = 'available') order by p.sort_order, p.ai_evaluations)
                       from public.packages p where p.kind = 'ai_topup' and p.status in ('available', 'coming_soon')), '[]'::jsonb));
end;
$$;
revoke all on function public.my_ai_topup() from public, anon;
grant execute on function public.my_ai_topup() to authenticated;

CREATE OR REPLACE FUNCTION public.quote_order(_package_id uuid, _code text DEFAULT NULL::text)
 RETURNS jsonb
 LANGUAGE plpgsql
 STABLE SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare _p public.packages%rowtype; _sub numeric; _c record; _renewal boolean;
begin
  select * into _p from public.packages where id = _package_id and (status = 'available' or (status = 'coming_soon' and kind = 'ai_topup' and public.has_permission('payments.verify')));
  if _p.id is null then raise exception 'PACKAGE_NOT_AVAILABLE' using errcode = 'P0001'; end if;
  if _p.kind = 'ai_topup' and not public.can_buy_ai_topup() then raise exception 'ME_REQUIRED' using errcode = '42501'; end if;
  _renewal := exists (select 1 from public.entitlements where user_id = auth.uid() and package_id = _p.id and status = 'active'
                       and revoked_at is null and (ends_at is null or ends_at > now()));
  _sub := case when _renewal and _p.promo_seats is not null then _p.price else public.package_price(_p) end;
  select * into _c from public.coupon_check(_code, _p, auth.uid(), _sub);
  return jsonb_build_object('subtotal', _sub, 'discount', coalesce(_c.discount, 0), 'total', _sub - coalesce(_c.discount, 0),
                            'coupon_ok', _c.coupon_id is not null, 'message', _c.message,
                            'launch', (not _renewal) and _p.promo_seats is not null and _sub = _p.promo_price and _sub < _p.price);
end;
$function$;

CREATE OR REPLACE FUNCTION public.create_order(_package_id uuid, _code text DEFAULT NULL::text)
 RETURNS uuid
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare
  _uid uuid := auth.uid();
  _p public.packages%rowtype;
  _sub numeric; _c record; _id uuid; _existing uuid; _renewal boolean; _seat boolean;
  _hours int := coalesce((public.setting('payments.config') ->> 'order_expiry_hours')::int, 72);
begin
  if _uid is null then raise exception 'NOT_SIGNED_IN' using errcode = '42501'; end if;
  if exists (select 1 from public.profiles where id = _uid and account_status = 'restricted') then
    raise exception 'ACCOUNT_RESTRICTED' using errcode = '42501';
  end if;
  select * into _p from public.packages where id = _package_id and (status = 'available' or (status = 'coming_soon' and kind = 'ai_topup' and public.has_permission('payments.verify')))
    and (sale_starts_at is null or sale_starts_at <= now()) and (sale_ends_at is null or sale_ends_at > now());
  if _p.id is null then raise exception 'PACKAGE_NOT_AVAILABLE' using errcode = 'P0001'; end if;
  if _p.kind = 'ai_topup' and not public.can_buy_ai_topup() then raise exception 'ME_REQUIRED' using errcode = '42501'; end if;
  _renewal := exists (select 1 from public.entitlements where user_id = _uid and package_id = _p.id and status = 'active'
                       and revoked_at is null and (ends_at is null or ends_at > now()));
  if _renewal and not _p.renewable then raise exception 'ALREADY_ACTIVE' using errcode = 'P0001'; end if;

  -- One open order per package: replace an unpaid one (never one awaiting verification).
  select id into _existing from public.orders where user_id = _uid and package_id = _p.id and status in ('pending_payment', 'awaiting_verification');
  if _existing is not null then
    if (select status from public.orders where id = _existing) = 'awaiting_verification' then
      raise exception 'AWAITING_VERIFICATION' using errcode = 'P0001';
    end if;
    update public.coupon_redemptions set status = 'released' where order_id = _existing and status = 'reserved';
    update public.orders set status = 'cancelled', notes = 'Replaced by a new order' where id = _existing;
  end if;

  -- 10 Dec 2026: one buyer at a time per package while the launch seats are counted, so the last seat is never given twice.
  if _p.promo_seats is not null then
    perform pg_advisory_xact_lock(hashtextextended('launch-seat:' || _p.id::text, 0));
  end if;
  _sub := case when _renewal and _p.promo_seats is not null then _p.price else public.package_price(_p) end;
  _seat := (not _renewal) and _p.promo_seats is not null and _p.promo_price is not null and _sub = _p.promo_price and _sub < _p.price;
  -- 6 Dec 2026: lock the coupon so two orders at the same moment cannot both take its last use.
  if _code is not null and btrim(_code) <> '' then
    perform 1 from public.coupons where code = upper(btrim(_code)) for update;
  end if;
  select * into _c from public.coupon_check(_code, _p, _uid, _sub);
  if _code is not null and btrim(_code) <> '' and _c.coupon_id is null then
    raise exception 'COUPON_INVALID: %', _c.message using errcode = 'P0001';
  end if;

  insert into public.orders (user_id, package_id, amount, subtotal, discount, coupon_id, kind, expires_at, status, launch_seat, ai_evaluations)
  values (_uid, _p.id, _sub - coalesce(_c.discount, 0), _sub, coalesce(_c.discount, 0), _c.coupon_id,
          case when _renewal then 'renewal' else 'new' end, now() + make_interval(hours => _hours), 'pending_payment', _seat,
          case when _p.kind = 'ai_topup' then _p.ai_evaluations end)
  returning id into _id;
  if _c.coupon_id is not null then
    insert into public.coupon_redemptions (coupon_id, user_id, order_id) values (_c.coupon_id, _uid, _id);
  end if;
  -- Fully discounted: activate straight away (no payment to verify).
  if _sub - coalesce(_c.discount, 0) <= 0 then
    perform public.activate_order(_id, null, null);
  end if;
  return _id;
end;
$function$;

CREATE OR REPLACE FUNCTION public.activate_order(_order_id uuid, _tx_id uuid, _actor uuid)
 RETURNS uuid
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare
  _o public.orders%rowtype; _p public.packages%rowtype; _e public.entitlements%rowtype; _end timestamptz; _ent uuid; _n int; _queued int;
begin
  select * into _o from public.orders where id = _order_id for update;
  if _o.id is null then raise exception 'ORDER_NOT_FOUND' using errcode = 'P0002'; end if;
  if _o.status = 'paid' then return _o.entitlement_id; end if;            -- idempotent
  if _o.status not in ('pending_payment', 'awaiting_verification', 'expired', 'failed') then
    raise exception 'ORDER_NOT_PAYABLE' using errcode = 'P0001';
  end if;
  select * into _p from public.packages where id = _o.package_id;

  -- AI marking top-up: adds markings, never access. Answers left unmarked are put in the marking queue straight away.
  if _p.kind = 'ai_topup' then
    _n := coalesce(_o.ai_evaluations, _p.ai_evaluations);
    insert into public.ai_topups (user_id, order_id, evaluations) values (_o.user_id, _o.id, _n);
    update public.orders set status = 'paid', paid_at = now() where id = _o.id;
    if _tx_id is not null then update public.payment_transactions set status = 'succeeded' where id = _tx_id; end if;
    update public.coupon_redemptions set status = 'used' where order_id = _o.id;
    _queued := public.queue_waiting_answers(_o.user_id);
    perform public.notify(_o.user_id, 'ai_topup', _n || ' AI markings added',
      'Payment ' || _o.reference || ' is confirmed.' || case when _queued = 0 then '' when _queued = 1 then ' 1 answer that was waiting is being marked now.'
        else ' ' || _queued || ' answers that were waiting are being marked now.' end,
      '/dashboard/subscription', 'order-paid-' || _o.id::text);
    return null;
  end if;

  select * into _e from public.entitlements
  where user_id = _o.user_id and package_id = _p.id and status = 'active' and revoked_at is null and (ends_at is null or ends_at > now())
  order by ends_at desc nulls first limit 1 for update;

  if _e.id is not null then
    -- Renewal: extend from the current expiry so no days are lost.
    _end := case when _p.access_days is not null then greatest(coalesce(_e.ends_at, now()), now()) + make_interval(days => _p.access_days)
                 else greatest(coalesce(_p.access_ends_at, _e.ends_at), _e.ends_at) end;
    update public.entitlements set ends_at = _end, order_id = _o.id where id = _e.id;
    _ent := _e.id;
    insert into public.subscription_events (entitlement_id, user_id, kind, detail, actor_id)
    values (_ent, _o.user_id, 'renewed', jsonb_build_object('order', _o.reference, 'ends_at', _end), _actor);
  else
    _end := case when _p.access_days is not null then now() + make_interval(days => _p.access_days) else _p.access_ends_at end;
    insert into public.entitlements (user_id, package_id, order_id, starts_at, ends_at, granted_by, source, note)
    values (_o.user_id, _p.id, _o.id, now(), _end, _actor, case when _o.kind = 'renewal' then 'renewal' else 'purchase' end, 'Order ' || _o.reference)
    returning id into _ent;
    insert into public.subscription_events (entitlement_id, user_id, kind, detail, actor_id)
    values (_ent, _o.user_id, 'created', jsonb_build_object('order', _o.reference, 'ends_at', _end), _actor);
  end if;

  update public.orders set status = 'paid', paid_at = now(), entitlement_id = _ent where id = _o.id;
  if _tx_id is not null then update public.payment_transactions set status = 'succeeded' where id = _tx_id; end if;
  update public.coupon_redemptions set status = 'used' where order_id = _o.id;
  perform public.notify(_o.user_id, 'subscription_active', 'Your ' || _p.name || ' access is active',
    'Payment ' || _o.reference || ' is confirmed. Access ' || case when _end is null and _p.until_exam then 'lasts until the end of the exam.' when _end is null then 'has no end date.' else 'lasts until ' || to_char(_end at time zone 'Asia/Thimphu', 'DD Mon YYYY') || '.' end,
    '/dashboard/subscription', 'order-paid-' || _o.id::text);
  return _ent;
end;
$function$;

CREATE OR REPLACE FUNCTION public.complete_refund(_refund_id uuid, _success boolean, _provider_ref text)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare _r public.refunds%rowtype; _o public.orders%rowtype; _total numeric; _topup boolean;
begin
  if auth.uid() is not null and not public.has_permission('payments.verify') then raise exception 'Missing permission' using errcode = '42501'; end if;
  select * into _r from public.refunds where id = _refund_id for update;
  if _r.id is null or _r.status in ('succeeded', 'failed') then return; end if;
  update public.refunds set status = case when _success then 'succeeded' else 'failed' end, provider_ref = _provider_ref, completed_at = now() where id = _r.id;
  if not _success then return; end if;
  select * into _o from public.orders where id = _r.order_id for update;
  select coalesce(sum(amount), 0) into _total from public.refunds where order_id = _o.id and status = 'succeeded';
  if _total + 0.005 >= _o.amount then
    update public.orders set status = 'refunded' where id = _o.id;
    update public.payment_transactions set status = 'refunded' where order_id = _o.id and status = 'succeeded';
    update public.ai_topups set status = 'refunded' where order_id = _o.id;
    update public.entitlements set status = 'refunded', status_reason = _r.reason where id = _o.entitlement_id;
    insert into public.subscription_events (entitlement_id, user_id, kind, detail, actor_id)
    values (_o.entitlement_id, _o.user_id, 'refunded', jsonb_build_object('amount', _total, 'reason', _r.reason), auth.uid());
  end if;
  _topup := exists (select 1 from public.ai_topups where order_id = _o.id);
  perform public.notify(_o.user_id, 'refund', 'Refund of Nu. ' || _r.amount || ' for ' || _o.reference,
    case when _total + 0.005 >= _o.amount and _topup then 'The order was fully refunded and its AI markings were removed.'
         when _topup then 'A partial refund was recorded; you keep your AI markings.'
         when _total + 0.005 >= _o.amount then 'The order was fully refunded and its access has ended.' else 'A partial refund was recorded; your access continues.' end,
    '/dashboard/subscription', 'refund-' || _r.id::text);
end;
$function$;

CREATE OR REPLACE FUNCTION public.admin_grant_subscription(_user uuid, _package_id uuid, _days integer, _source text, _note text)
 RETURNS uuid
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare _id uuid; _p public.packages%rowtype;
begin
  if not public.has_permission('payments.verify') then raise exception 'Missing permission' using errcode = '42501'; end if;
  if _source not in ('complimentary', 'promotional', 'manual') then raise exception 'INVALID_SOURCE' using errcode = 'P0001'; end if;
  if _days is null or _days < 1 or _days > 1000 then raise exception 'INVALID_DAYS' using errcode = 'P0001'; end if;
  if _note is null or char_length(btrim(_note)) < 3 then raise exception 'NOTE_REQUIRED' using errcode = 'P0001'; end if;
  select * into _p from public.packages where id = _package_id;
  if _p.id is null then raise exception 'PACKAGE_NOT_FOUND' using errcode = 'P0002'; end if;
  if _p.kind <> 'access' then raise exception 'INVALID_INPUT' using errcode = 'P0001'; end if;
  insert into public.entitlements (user_id, package_id, starts_at, ends_at, granted_by, source, note)
  values (_user, _p.id, now(), now() + make_interval(days => _days), auth.uid(), _source, _note) returning id into _id;
  insert into public.subscription_events (entitlement_id, user_id, kind, detail, actor_id)
  values (_id, _user, 'complimentary', jsonb_build_object('days', _days, 'source', _source, 'note', _note), auth.uid());
  perform public.notify(_user, 'subscription_active', 'You have been given ' || _p.name || ' access',
    'Access for ' || _days || ' days, courtesy of Merit Guide.', '/dashboard/subscription', 'grant-' || _id::text);
  return _id;
end;
$function$;

-- A gateway payment that could not be settled by itself: tell the founder once (money may have left the student's account).
create or replace function public.flag_payment_problem(_tx_id uuid, _reason text) returns void
language plpgsql security definer set search_path = '' as $$
declare _ref text; _boss uuid;
begin
  select o.reference into _ref from public.payment_transactions t join public.orders o on o.id = t.order_id where t.id = _tx_id;
  if _ref is null then return; end if;
  for _boss in select user_id from public.user_roles where role = 'super_admin' loop
    perform public.notify(_boss, 'payment_problem', 'Please check payment ' || _ref, left(_reason, 500), '/admin/commerce', 'payment-problem-' || _tx_id::text);
  end loop;
end;
$$;
revoke all on function public.flag_payment_problem(uuid, text) from public, anon, authenticated;
grant execute on function public.flag_payment_problem(uuid, text) to service_role;

insert into public.packages (slug, name, tagline, price, ai_evaluations, kind, status, sort_order, renewable, promo_allowed, terms)
select 'ai-marking-' || n, 'AI marking top-up: ' || n || ' markings', n || ' more AI markings for your written ME answers', price, n, 'ai_topup', 'coming_soon', 200 + n, false, false,
  'Top-up markings are added to the ones in your ME Premium package and can be used until your ME Premium ends. AI marks are Merit Guide''s indicative estimates, not official RCSC marks.'
from (values (25, 299), (50, 499), (100, 799)) v (n, price)
on conflict (slug) do nothing;
