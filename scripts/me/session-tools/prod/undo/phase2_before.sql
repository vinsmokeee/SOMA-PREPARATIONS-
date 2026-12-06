-- Live definitions saved 6 Dec 2026 before Phase 2 (run this file to undo the function changes).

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
    'Payment ' || _o.reference || ' is confirmed. Access ' || case when _end is null then 'has no end date.' else 'lasts until ' || to_char(_end at time zone 'Asia/Thimphu', 'DD Mon YYYY') || '.' end,
    '/dashboard/subscription', 'order-paid-' || _o.id::text);
  return _ent;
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
  select count(*) into _mine from public.coupon_redemptions where coupon_id = _c.id and user_id = _uid and status = 'used';
  if _mine >= _c.per_user_limit then return query select null::uuid, 0::numeric, 'You have already used this code.'::text; return; end if;
  return query select _c.id,
    least(_subtotal, round(case when _c.kind = 'percent' then _subtotal * _c.value / 100 else _c.value end, 2)),
    null::text;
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

CREATE OR REPLACE FUNCTION public.guard_profile_status()
 RETURNS trigger
 LANGUAGE plpgsql
 SET search_path TO ''
AS $function$
begin
  if (new.account_status is distinct from old.account_status or new.restricted_reason is distinct from old.restricted_reason
      or new.restricted_at is distinct from old.restricted_at)
     and auth.uid() is not null and not public.has_permission('users.manage') then
    raise exception 'Only administrators can change account status';
  end if;
  return new;
end;
$function$;

CREATE OR REPLACE FUNCTION public.record_payment_event(_provider text, _event_id text, _type text, _payload jsonb, _signature_ok boolean, _tx_id uuid)
 RETURNS boolean
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
begin
  insert into public.payment_events (provider, event_id, event_type, payload, signature_ok, transaction_id)
  values (_provider, _event_id, _type, _payload, _signature_ok, _tx_id)
  on conflict (provider, event_id) do nothing;
  return found;
end;
$function$;

CREATE OR REPLACE FUNCTION public.review_manual_payment(_tx_id uuid, _approve boolean, _note text DEFAULT NULL::text)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare _t public.payment_transactions%rowtype; _o public.orders%rowtype;
begin
  if not public.has_permission('payments.verify') then raise exception 'Missing permission' using errcode = '42501'; end if;
  select * into _t from public.payment_transactions where id = _tx_id for update;
  if _t.id is null or _t.provider <> 'manual' then raise exception 'TRANSACTION_NOT_FOUND' using errcode = 'P0002'; end if;
  if _t.status <> 'submitted' then raise exception 'ALREADY_REVIEWED' using errcode = 'P0001'; end if;
  select * into _o from public.orders where id = _t.order_id;
  update public.payment_transactions set reviewed_by = auth.uid(), reviewed_at = now(), review_note = nullif(btrim(coalesce(_note, '')), '')
  where id = _t.id;
  if _approve then
    perform public.activate_order(_o.id, _t.id, auth.uid());
  else
    if _note is null or char_length(btrim(_note)) < 3 then raise exception 'NOTE_REQUIRED' using errcode = 'P0001'; end if;
    update public.payment_transactions set status = 'rejected' where id = _t.id;
    update public.orders set status = 'pending_payment', expires_at = greatest(coalesce(expires_at, now()), now() + interval '48 hours') where id = _o.id;
    perform public.notify(_o.user_id, 'payment_rejected', 'Payment ' || _o.reference || ' could not be verified',
      'Reason: ' || btrim(_note) || ' You can submit the payment details again from your subscription page.', '/dashboard/subscription', 'tx-rejected-' || _t.id::text);
  end if;
end;
$function$;

CREATE OR REPLACE FUNCTION public.submit_manual_payment(_order_id uuid, _payer_reference text, _proof_path text, _amount numeric)
 RETURNS uuid
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare _o public.orders%rowtype; _id uuid; _dup boolean;
begin
  if coalesce((public.setting('payments.config') ->> 'manual_enabled')::boolean, true) is not true then
    raise exception 'MANUAL_DISABLED' using errcode = 'P0001';
  end if;
  select * into _o from public.orders where id = _order_id and user_id = auth.uid() for update;
  if _o.id is null then raise exception 'ORDER_NOT_FOUND' using errcode = 'P0002'; end if;
  if _o.status <> 'pending_payment' then raise exception 'ORDER_NOT_PAYABLE' using errcode = 'P0001'; end if;
  if _o.expires_at is not null and _o.expires_at < now() then raise exception 'ORDER_EXPIRED' using errcode = 'P0001'; end if;
  if _payer_reference is null or char_length(btrim(_payer_reference)) < 4 or char_length(_payer_reference) > 120 then
    raise exception 'REFERENCE_REQUIRED' using errcode = 'P0001';
  end if;
  if _proof_path is not null and split_part(_proof_path, '/', 1) <> auth.uid()::text then
    raise exception 'INVALID_PROOF' using errcode = 'P0001';
  end if;
  _dup := exists (select 1 from public.payment_transactions where lower(payer_reference) = lower(btrim(_payer_reference))
                  and status in ('submitted', 'succeeded'));
  insert into public.payment_transactions (order_id, provider, amount, status, payer_reference, proof_path, raw)
  values (_o.id, 'manual', coalesce(_amount, _o.amount), 'submitted', btrim(_payer_reference), _proof_path,
          jsonb_build_object('duplicate_reference', _dup, 'amount_entered', _amount))
  returning id into _id;
  update public.orders set status = 'awaiting_verification', provider = 'manual' where id = _o.id;
  return _id;
end;
$function$;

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

