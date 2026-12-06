-- Production readiness, phase 2 (6 Dec 2026): database hardening. Additive: function replacements only,
-- no data changes. Undo: scripts/me/session-tools/prod/undo/phase2_before.sql (live definitions before this).
--  1. touch_session reads the session id and "verified by e-mail" from the signed login token (auth.jwt()),
--     not from the caller, so the account-sharing checks cannot be switched off by calling it directly.
--  2. Coupons: the coupon row is locked while an order is created; a student's open (reserved) orders count
--     towards the per-student limit.
--  3. profiles.is_active can only be changed by staff (like account_status).

-- Sign-in methods in the login token: true when the user signed in with an e-mail link or code in the last 24 h
-- (same rule as verifiedByEmail in src/lib/auth/device.ts).
create or replace function public.jwt_verified_by_email()
returns boolean
language sql
stable
set search_path = ''
as $$
  select coalesce(bool_or(a ->> 'method' in ('otp', 'magiclink', 'email/signup')
                          and (a ->> 'timestamp') ~ '^[0-9]+$'
                          and (a ->> 'timestamp')::bigint > extract(epoch from now())::bigint - 86400), false)
  from jsonb_array_elements(case when jsonb_typeof(auth.jwt() -> 'amr') = 'array' then auth.jwt() -> 'amr' else '[]'::jsonb end) a;
$$;
revoke all on function public.jwt_verified_by_email() from public, anon;
grant execute on function public.jwt_verified_by_email() to authenticated, service_role;

CREATE OR REPLACE FUNCTION public.touch_session(_session_id uuid, _device_key text, _label text, _country text, _user_agent text, _verified_method boolean)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare
  _uid uuid := auth.uid();
  _cfg jsonb := public.setting('security.config');
  _dev public.user_devices%rowtype;
  _s public.user_sessions%rowtype;
  _new_device boolean := false;
  _devices int; _countries int; _failed int; _elevated int; _over int; _revoked int := 0;
  _verify boolean := false;
  r record;
begin
  if _uid is null or _session_id is null then return jsonb_build_object('status', 'none'); end if;
  -- 6 Dec 2026: never trust the caller for these. The session must be the one in the signed login
  -- token, and "verified by an e-mail link" is read from the token's sign-in methods (amr), so a student
  -- calling this function directly cannot switch off the account-sharing checks.
  if (auth.jwt() ->> 'session_id') is not null and (auth.jwt() ->> 'session_id') is distinct from _session_id::text then
    return jsonb_build_object('status', 'none');
  end if;
  _verified_method := public.jwt_verified_by_email();
  if exists (select 1 from public.profiles where id = _uid and account_status = 'restricted') then
    return jsonb_build_object('status', 'restricted');
  end if;
  if _device_key !~ '^[0-9a-f]{64}$' then _device_key := encode(sha256(convert_to(_session_id::text, 'UTF8')), 'hex'); end if;
  _country := case when _country ~ '^[A-Z]{2}$' then _country else null end;

  select * into _s from public.user_sessions where id = _session_id;
  if _s.id is not null then
    if _s.revoked_at is not null then return jsonb_build_object('status', 'revoked', 'reason', _s.revoked_reason); end if;
    if _s.verification_required and _verified_method then
      update public.user_sessions set verification_required = false where id = _s.id;
      update public.user_devices set trusted = true where id = _s.device_id;
      insert into public.login_events (user_id, kind, device_id, country) values (_uid, 'verified', _s.device_id, _country);
      _s.verification_required := false;
    end if;
    if _s.last_seen_at < now() - interval '5 minutes' then
      update public.user_sessions set last_seen_at = now(), country = coalesce(_country, country) where id = _s.id;
      update public.user_devices set last_seen = now(), last_country = coalesce(_country, last_country) where id = _s.device_id;
    end if;
    return jsonb_build_object('status', case when _s.verification_required then 'verify' else 'ok' end);
  end if;

  -- First sight of this session: device, sign-in record, limits, risk.
  select * into _dev from public.user_devices where user_id = _uid and device_key = _device_key;
  if _dev.id is null then
    insert into public.user_devices (user_id, device_key, label, last_country, trusted)
    values (_uid, _device_key, left(_label, 120), _country, coalesce(_verified_method, false)) returning * into _dev;
    _new_device := true;
  else
    update public.user_devices set last_seen = now(), last_country = coalesce(_country, last_country), revoked_at = null,
      trusted = trusted or coalesce(_verified_method, false) where id = _dev.id returning * into _dev;
  end if;
  insert into public.user_sessions (id, user_id, device_id, country, user_agent) values (_session_id, _uid, _dev.id, _country, left(_user_agent, 300))
  on conflict (id) do nothing;
  insert into public.login_events (user_id, kind, device_id, country) values (_uid, case when _new_device then 'new_device' else 'sign_in' end, _dev.id, _country);

  -- Risk signals (never a single-signal suspension).
  -- Count kinds of device (e.g. "Safari on iPhone"), not browser cookies: the
  -- Gmail, Messenger and Safari browsers on one phone each get their own cookie
  -- but are the same phone.
  select count(distinct coalesce(label, id::text)) into _devices from public.user_devices where user_id = _uid
    and first_seen > now() - make_interval(days => coalesce((_cfg ->> 'new_device_window_days')::int, 7));
  select count(distinct country) into _countries from public.login_events where user_id = _uid and country is not null and created_at > now() - interval '24 hours';
  select count(*) into _failed from public.login_events where user_id = _uid and kind = 'sign_in_failed' and created_at > now() - interval '1 hour';
  if not _dev.trusted and not coalesce(_verified_method, false) and (_devices > coalesce((_cfg ->> 'max_devices_per_window')::int, 4) or _countries > coalesce((_cfg ->> 'max_countries_24h')::int, 2)
                           or _failed >= coalesce((_cfg ->> 'failed_login_threshold')::int, 8)) then
    _verify := true;
    update public.user_sessions set verification_required = true where id = _session_id;
    insert into public.login_events (user_id, kind, device_id, country, detail)
    values (_uid, 'risk_elevated', _dev.id, _country, jsonb_build_object('devices_recent', _devices, 'countries_24h', _countries, 'failed_1h', _failed));
    select count(*) into _elevated from public.login_events where user_id = _uid and kind = 'risk_elevated' and created_at > now() - interval '30 days';
    if _elevated >= coalesce((_cfg ->> 'flag_after_elevated_events')::int, 3)
       and not exists (select 1 from public.security_flags where user_id = _uid and status = 'open') then
      insert into public.security_flags (user_id, kind, detail)
      values (_uid, 'possible_account_sharing', jsonb_build_object('elevated_events_30d', _elevated, 'devices_recent', _devices, 'countries_24h', _countries));
    end if;
  end if;

  -- Concurrent-session limit: sign out the oldest sessions beyond the limit.
  select count(*) - coalesce((_cfg ->> 'max_concurrent_sessions')::int, 2) into _over from public.user_sessions
  where user_id = _uid and revoked_at is null and last_seen_at > now() - interval '14 days';
  if _over > 0 then
    for r in select id from public.user_sessions where user_id = _uid and revoked_at is null and id <> _session_id
             and last_seen_at > now() - interval '14 days' order by last_seen_at asc limit _over loop
      perform public.end_session(r.id, 'Signed out because the account was used on another device (device limit).');
      _revoked := _revoked + 1;
    end loop;
    insert into public.login_events (user_id, kind, device_id, detail) values (_uid, 'session_limit', _dev.id, jsonb_build_object('signed_out', _revoked));
    perform public.notify(_uid, 'security', 'Signed out on another device',
      'Your account was opened on a new device, so the oldest session was signed out. If this was not you, change your password.', '/dashboard/security', null, true);
  end if;
  if _new_device and not _verify then
    perform public.notify(_uid, 'security', 'New sign-in to your Merit Guide account',
      'If this was not you, change your password and sign out other devices.', '/dashboard/security', null, false);
  end if;
  return jsonb_build_object('status', case when _verify then 'verify' else 'ok' end, 'signed_out_others', _revoked);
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
  _sub numeric; _c record; _id uuid; _existing uuid; _renewal boolean;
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

  _sub := public.package_price(_p);
  -- 6 Dec 2026: lock the coupon so two orders at the same moment cannot both take its last use.
  if _code is not null and btrim(_code) <> '' then
    perform 1 from public.coupons where code = upper(btrim(_code)) for update;
  end if;
  select * into _c from public.coupon_check(_code, _p, _uid, _sub);
  if _code is not null and btrim(_code) <> '' and _c.coupon_id is null then
    raise exception 'COUPON_INVALID: %', _c.message using errcode = 'P0001';
  end if;

  insert into public.orders (user_id, package_id, amount, subtotal, discount, coupon_id, kind, expires_at, status)
  values (_uid, _p.id, _sub - coalesce(_c.discount, 0), _sub, coalesce(_c.discount, 0), _c.coupon_id,
          case when _renewal then 'renewal' else 'new' end, now() + make_interval(hours => _hours), 'pending_payment')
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

CREATE OR REPLACE FUNCTION public.coupon_check(_code text, _package packages, _uid uuid, _subtotal numeric)
 RETURNS TABLE(coupon_id uuid, discount numeric, message text)
 LANGUAGE plpgsql
 STABLE SECURITY DEFINER
 SET search_path TO ''
AS $function$
#variable_conflict use_column
declare _c public.coupons%rowtype; _used int; _mine int;
begin
  if _code is null or btrim(_code) = '' then return query select null::uuid, 0::numeric, null::text; return; end if;
  select * into _c from public.coupons where code = upper(btrim(_code));
  if _c.id is null or not _c.is_active then return query select null::uuid, 0::numeric, 'This code is not valid.'::text; return; end if;
  if _c.starts_at is not null and _c.starts_at > now() then return query select null::uuid, 0::numeric, 'This code is not active yet.'::text; return; end if;
  if _c.ends_at is not null and _c.ends_at <= now() then return query select null::uuid, 0::numeric, 'This code has expired.'::text; return; end if;
  if not _package.promo_allowed then return query select null::uuid, 0::numeric, 'Codes cannot be used for this package.'::text; return; end if;
  if _c.package_ids is not null and not (_package.id = any (_c.package_ids)) then return query select null::uuid, 0::numeric, 'This code does not apply to this package.'::text; return; end if;
  if _c.user_id is not null and _c.user_id is distinct from _uid then return query select null::uuid, 0::numeric, 'This code is not valid.'::text; return; end if;
  select count(*) into _used from public.coupon_redemptions where coupon_id = _c.id and status in ('reserved', 'used');
  if _c.max_redemptions is not null and _used >= _c.max_redemptions then return query select null::uuid, 0::numeric, 'This code has been fully used.'::text; return; end if;
  -- 6 Dec 2026: an open (reserved) order counts too, so one student cannot hold the same code on several orders.
  select count(*) into _mine from public.coupon_redemptions where coupon_id = _c.id and user_id = _uid and status in ('reserved', 'used');
  if _mine >= _c.per_user_limit then return query select null::uuid, 0::numeric, 'You have already used this code.'::text; return; end if;
  return query select _c.id,
    least(_subtotal, round(case when _c.kind = 'percent' then _subtotal * _c.value / 100 else _c.value end, 2)),
    null::text;
end;
$function$;

CREATE OR REPLACE FUNCTION public.guard_profile_status()
 RETURNS trigger
 LANGUAGE plpgsql
 SET search_path TO ''
AS $function$
begin
  if (new.account_status is distinct from old.account_status or new.restricted_reason is distinct from old.restricted_reason
      or new.restricted_at is distinct from old.restricted_at
      or new.is_active is distinct from old.is_active)
     and auth.uid() is not null and not public.has_permission('users.manage') then
    raise exception 'Only administrators can change account status';
  end if;
  return new;
end;
$function$;
