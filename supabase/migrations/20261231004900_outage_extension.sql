-- Outage extension (founder, 8 Dec 2026; terms: "if Merit Guide is unavailable, access is extended by the same number of days").
-- Two admin functions (payments.verify only):
--   admin_extend_all_preview(_since)            -> how many active subscriptions would be extended (nothing changes)
--   admin_extend_all(_days, _since, _note, _expected) -> extends them all by _days, one history row + one notice each.
-- Targets: status 'active', not revoked, with an end date on or after _since (the day the outage started) and already started.
-- Safe against double-clicks (same days + reason within 10 minutes is refused) and against a changed list (_expected must match).
-- Undo: none needed in normal use; a mistaken extension can be shortened per student in Admin > Commerce > Subscriptions.
create or replace function public.admin_extend_all_preview(_since timestamptz)
returns int language plpgsql stable security definer set search_path = '' as $$
begin
  if not (select public.has_permission('payments.verify')) then raise exception 'Missing permission' using errcode = '42501'; end if;
  if _since is null or _since > now() or _since < now() - interval '60 days' then raise exception 'INVALID_INPUT' using errcode = 'P0001'; end if;
  return (select count(*)::int from public.entitlements e
          where e.status = 'active' and e.revoked_at is null and e.ends_at is not null and e.ends_at >= _since and e.starts_at <= now());
end;
$$;

create or replace function public.admin_extend_all(_days int, _since timestamptz, _note text, _expected int)
returns int language plpgsql security definer set search_path = '' as $$
declare _batch uuid := gen_random_uuid(); _n int; _actor uuid := (select auth.uid());
begin
  if not (select public.has_permission('payments.verify')) then raise exception 'Missing permission' using errcode = '42501'; end if;
  if _days is null or _days < 1 or _days > 30 or _note is null or char_length(btrim(_note)) < 3
     or _since is null or _since > now() or _since < now() - interval '60 days' or _expected is null then
    raise exception 'INVALID_INPUT' using errcode = 'P0001';
  end if;
  if exists (select 1 from public.subscription_events where kind = 'extended' and created_at > now() - interval '10 minutes'
             and detail ->> 'bulk' = 'true' and (detail ->> 'days')::int = _days and detail ->> 'note' = btrim(_note)) then
    raise exception 'ALREADY_DONE' using errcode = 'P0001';
  end if;
  if (select count(*) from public.entitlements e
      where e.status = 'active' and e.revoked_at is null and e.ends_at is not null and e.ends_at >= _since and e.starts_at <= now()) <> _expected then
    raise exception 'COUNT_CHANGED' using errcode = 'P0001';
  end if;
  with upd as (
    update public.entitlements e set ends_at = e.ends_at + make_interval(days => _days)
    where e.status = 'active' and e.revoked_at is null and e.ends_at is not null and e.ends_at >= _since and e.starts_at <= now()
    returning e.id, e.user_id, e.ends_at),
  ev as (
    insert into public.subscription_events (entitlement_id, user_id, kind, detail, actor_id)
    select id, user_id, 'extended', jsonb_build_object('days', _days, 'note', btrim(_note), 'bulk', true, 'batch', _batch, 'ends_at', ends_at), _actor from upd
    returning 1)
  select count(*)::int into _n from upd;
  perform public.notify(u.user_id, 'subscription_extended', 'Your access was extended by ' || _days || ' days', btrim(_note), '/dashboard/subscription', 'bulk_ext:' || _batch, true)
  from (select distinct user_id from public.subscription_events where detail ->> 'batch' = _batch::text) u;
  return _n;
end;
$$;
revoke all on function public.admin_extend_all_preview(timestamptz) from public, anon;
revoke all on function public.admin_extend_all(int, timestamptz, text, int) from public, anon;
grant execute on function public.admin_extend_all_preview(timestamptz) to authenticated;
grant execute on function public.admin_extend_all(int, timestamptz, text, int) to authenticated;
