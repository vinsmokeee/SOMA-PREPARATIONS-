-- Founder, 25 Dec 2026: a package lasts from the day it is bought until the end of the exam (no longer 60 days
-- while the exam date is unknown). PE Premium: end of the PE day. ME Premium: end of the "ME ends" day.
-- Until the date is set in Exam structure, buyers simply keep access (no end date); when it is set, they get that end date.
alter table public.packages add column if not exists until_exam boolean not null default false;
alter table public.packages drop constraint if exists packages_check2;
alter table public.packages add constraint packages_check2
  check (status <> 'available' or access_days is not null or access_ends_at is not null or until_exam);

-- The end date of an "until the exam ends" package always comes from its exam's dates, never typed by hand.
create or replace function public.package_until_exam() returns trigger
language plpgsql security definer set search_path = '' as $$
declare _day date;
begin
  if new.until_exam then
    select case when new.includes_me then c.me_end_date else c.pe_date end into _day
    from public.exam_cycles c where c.id = new.cycle_id;
    new.access_days := null;
    new.access_ends_at := case when _day is null then null else ((_day + 1)::timestamp at time zone 'Asia/Thimphu') end;
  end if;
  return new;
end $$;
revoke all on function public.package_until_exam() from public, anon, authenticated;
drop trigger if exists package_until_exam on public.packages;
create trigger package_until_exam before insert or update on public.packages
  for each row execute function public.package_until_exam();

-- Buyers without an end date yet get the exam's end date once it is set (free grants without an end date stay as they are).
CREATE OR REPLACE FUNCTION public.me_access_follows_cycle()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
declare
  _end timestamptz;
  _p record;
begin
  if new.me_end_date is not distinct from old.me_end_date then return new; end if;
  _end := case when new.me_end_date is null then null else ((new.me_end_date + 1)::timestamp at time zone 'Asia/Thimphu') end;
  for _p in select id, access_ends_at, sale_ends_at from public.packages
            where cycle_id = new.id and includes_me and status <> 'retired' loop
    update public.packages set
      access_days = case when _end is null then 60 else null end,
      access_ends_at = _end,
      -- sales close when the exam ends, unless the founder set another closing time by hand
      sale_ends_at = case when sale_ends_at is null or sale_ends_at is not distinct from _p.access_ends_at then _end else sale_ends_at end
    where id = _p.id;
    -- people who already bought keep at least until the exam ends (never shortened)
    if _end is not null then
      update public.entitlements set ends_at = _end
      where package_id = _p.id and status = 'active' and revoked_at is null 
        and (ends_at < _end or (ends_at is null and source in ('purchase', 'renewal')));
    end if;
  end loop;
  return new;
end $function$;

CREATE OR REPLACE FUNCTION public.pe_sales_follow_pe_date()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
declare
  _new timestamptz;
  _old timestamptz;
  _p record;
begin
  if new.pe_date is not distinct from old.pe_date then return new; end if;
  _new := case when new.pe_date is null then null else ((new.pe_date + 1)::timestamp at time zone 'Asia/Thimphu') end;
  _old := case when old.pe_date is null then null else ((old.pe_date + 1)::timestamp at time zone 'Asia/Thimphu') end;
  for _p in select id, sale_ends_at from public.packages
            where cycle_id = new.id and includes_pe and not includes_me and status <> 'retired' loop
    update public.packages set
      sale_ends_at = case when sale_ends_at is null or sale_ends_at is not distinct from _old then _new else sale_ends_at end,
      access_days = case when _new is null then 60 else null end,
      access_ends_at = _new
    where id = _p.id;
    if _new is not null then
      update public.entitlements set ends_at = _new
      where package_id = _p.id and status = 'active' and revoked_at is null 
        and (ends_at < _new or (ends_at is null and source in ('purchase', 'renewal')));
    end if;
  end loop;
  return new;
end $function$;

-- "Lasts until the end of the exam" in the message after payment.
CREATE OR REPLACE FUNCTION public.activate_order(_order_id uuid, _tx_id uuid, _actor uuid)
 RETURNS uuid
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare
  _o public.orders%rowtype; _p public.packages%rowtype; _e public.entitlements%rowtype; _end timestamptz; _ent uuid;
begin
  select * into _o from public.orders where id = _order_id for update;
  if _o.id is null then raise exception 'ORDER_NOT_FOUND' using errcode = 'P0002'; end if;
  if _o.status = 'paid' then return _o.entitlement_id; end if;            -- idempotent
  if _o.status not in ('pending_payment', 'awaiting_verification', 'expired', 'failed') then
    raise exception 'ORDER_NOT_PAYABLE' using errcode = 'P0001';
  end if;
  select * into _p from public.packages where id = _o.package_id;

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

-- Adding days to someone without an end date must not give them one.
CREATE OR REPLACE FUNCTION public.admin_extend_subscription(_ent uuid, _days integer, _note text)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare _e public.entitlements%rowtype;
begin
  if not public.has_permission('payments.verify') then raise exception 'Missing permission' using errcode = '42501'; end if;
  if _days is null or _days < 1 or _days > 1000 or _note is null or char_length(btrim(_note)) < 3 then raise exception 'INVALID_INPUT' using errcode = 'P0001'; end if;
  update public.entitlements set ends_at = case when ends_at is null then null else greatest(ends_at, now()) + make_interval(days => _days) end where id = _ent returning * into _e;
  if _e.id is null then raise exception 'NOT_FOUND' using errcode = 'P0002'; end if;
  insert into public.subscription_events (entitlement_id, user_id, kind, detail, actor_id)
  values (_e.id, _e.user_id, 'extended', jsonb_build_object('days', _days, 'note', _note, 'ends_at', _e.ends_at), auth.uid());
  perform public.notify(_e.user_id, 'subscription_extended', 'Your access was extended by ' || _days || ' days', _note, '/dashboard/subscription', null, true);
end;
$function$;

update public.packages set until_exam = true,
  terms = case slug when 'pe-premium'
    then 'Access runs from the day your package is activated until the end of the Preliminary Examination (PE).'
    else 'Access runs from the day your package is activated until the end of the Main Examination (ME) written papers. AI scores are Merit Guide''s indicative estimates, not official RCSC marks. The written examination is one part of selection; academic marks and the interview also count toward the final result.' end
where slug in ('pe-premium', 'me-premium');
