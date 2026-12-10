-- "First N students at the launch price" (founder, 10 Dec 2026).
-- A package can have a launch price (promo_price) for its first `promo_seats` buyers. When the seats are used up,
-- the normal price applies by itself. Each package has its own count (PE and ME separately).
--
-- A seat is used by an order made at the launch price that is still alive: paid, awaiting verification, refunded
-- (the seat is not given back), or unpaid but not yet expired (the seat is held while the student pays).
-- Cancelled and expired unpaid orders give the seat back. Renewals never use a seat and pay the normal price.

alter table public.packages add column if not exists promo_seats int check (promo_seats is null or promo_seats > 0);
alter table public.orders add column if not exists launch_seat boolean not null default false;
create index if not exists orders_launch_seat_idx on public.orders (package_id) where launch_seat;

create or replace function public.package_launch_taken(_package_id uuid)
returns int language sql stable security definer set search_path = '' as $$
  select count(*)::int from public.orders o
  where o.package_id = _package_id and o.launch_seat
    and (o.status in ('awaiting_verification', 'paid', 'refunded')
         or (o.status = 'pending_payment' and o.expires_at > now()))
$$;
revoke all on function public.package_launch_taken(uuid) from public, anon, authenticated;

-- The price a NEW buyer pays right now (launch price while dates and seats allow it).
create or replace function public.package_price(_p public.packages)
returns numeric language sql stable security definer set search_path = '' as $$
  select case when _p.promo_price is not null
                and (_p.promo_starts_at is null or _p.promo_starts_at <= now())
                and (_p.promo_ends_at is null or _p.promo_ends_at > now())
                and (_p.promo_seats is null or public.package_launch_taken(_p.id) < _p.promo_seats)
              then _p.promo_price else _p.price end
$$;

-- Public: the launch offer of every package on sale (slug, seats and how many are left). Read-only, no personal data.
create or replace function public.packages_launch_offers()
returns table (slug text, promo_price numeric, promo_seats int, seats_left int)
language sql stable security definer set search_path = '' as $$
  select p.slug, p.promo_price, p.promo_seats, greatest(p.promo_seats - public.package_launch_taken(p.id), 0)
  from public.packages p
  where p.status in ('available', 'coming_soon') and p.promo_price is not null and p.promo_seats is not null
    and (p.promo_starts_at is null or p.promo_starts_at <= now()) and (p.promo_ends_at is null or p.promo_ends_at > now())
$$;
revoke all on function public.packages_launch_offers() from public;
grant execute on function public.packages_launch_offers() to anon, authenticated;

-- Price preview for checkout: renewals pay the normal price when the launch price is seat-limited.
create or replace function public.quote_order(_package_id uuid, _code text default null)
returns jsonb language plpgsql stable security definer set search_path = '' as $$
declare _p public.packages%rowtype; _sub numeric; _c record; _renewal boolean;
begin
  select * into _p from public.packages where id = _package_id and status = 'available';
  if _p.id is null then raise exception 'PACKAGE_NOT_AVAILABLE' using errcode = 'P0001'; end if;
  _renewal := exists (select 1 from public.entitlements where user_id = auth.uid() and package_id = _p.id and status = 'active'
                       and revoked_at is null and (ends_at is null or ends_at > now()));
  _sub := case when _renewal and _p.promo_seats is not null then _p.price else public.package_price(_p) end;
  select * into _c from public.coupon_check(_code, _p, auth.uid(), _sub);
  return jsonb_build_object('subtotal', _sub, 'discount', coalesce(_c.discount, 0), 'total', _sub - coalesce(_c.discount, 0),
                            'coupon_ok', _c.coupon_id is not null, 'message', _c.message,
                            'launch', (not _renewal) and _p.promo_seats is not null and _sub = _p.promo_price and _sub < _p.price);
end;
$$;
revoke all on function public.quote_order(uuid, text) from public, anon;
grant execute on function public.quote_order(uuid, text) to authenticated;

create or replace function public.create_order(_package_id uuid, _code text default null)
returns uuid
language plpgsql
security definer
set search_path = ''
as $$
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
  select * into _p from public.packages where id = _package_id and status = 'available'
    and (sale_starts_at is null or sale_starts_at <= now()) and (sale_ends_at is null or sale_ends_at > now());
  if _p.id is null then raise exception 'PACKAGE_NOT_AVAILABLE' using errcode = 'P0001'; end if;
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

  insert into public.orders (user_id, package_id, amount, subtotal, discount, coupon_id, kind, expires_at, status, launch_seat)
  values (_uid, _p.id, _sub - coalesce(_c.discount, 0), _sub, coalesce(_c.discount, 0), _c.coupon_id,
          case when _renewal then 'renewal' else 'new' end, now() + make_interval(hours => _hours), 'pending_payment', _seat)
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
$$;
revoke all on function public.create_order(uuid, text) from public, anon;
grant execute on function public.create_order(uuid, text) to authenticated;
