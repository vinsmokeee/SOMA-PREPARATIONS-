-- "First 2 buyers at the launch price" (10 Dec 2026). Uses 2 seats so the test stays small.
begin;
select tests.create_user('seat-a@test.bt', 'A') as a \gset
select tests.create_user('seat-b@test.bt', 'B') as b \gset
select tests.create_user('seat-c@test.bt', 'C') as c \gset
select tests.create_user('seat-boss@test.bt') as boss \gset
insert into public.user_roles (user_id, role) values (:'boss', 'super_admin');
update public.packages set status = 'available', price = 1199, promo_price = 999, promo_seats = 2, promo_starts_at = null, promo_ends_at = null,
  until_exam = false, access_days = 30, renewable = false, sale_starts_at = null, sale_ends_at = null where slug = 'pe-premium';
-- ME has its own count (not touched by PE sales)
update public.packages set status = 'available', price = 2399, promo_price = 1999, promo_seats = 2, promo_starts_at = null, promo_ends_at = null,
  until_exam = false, access_days = 30, sale_starts_at = null, sale_ends_at = null where slug = 'me-premium';
select id as pe from public.packages where slug = 'pe-premium' \gset
select id as me from public.packages where slug = 'me-premium' \gset

set local role authenticated;
select tests.login(:'a');
select tests.assert((select seats_left from public.packages_launch_offers() where slug = 'pe-premium') = 2, 'public offer shows 2 seats left');
select tests.assert(((public.quote_order(:'pe')) ->> 'total')::numeric = 999, 'first quote is the launch price');
select public.create_order(:'pe') as oa \gset
select tests.assert((select amount from public.orders where id = :'oa') = 999 and (select launch_seat from public.orders where id = :'oa'), 'A pays 999 and holds a seat');
-- Re-making the same order does not use a second seat (the old open order is replaced)
select public.create_order(:'pe') as oa2 \gset
select tests.assert((select seats_left from public.packages_launch_offers() where slug = 'pe-premium') = 1, 'A holds only one seat');

select tests.login(:'b');
select public.create_order(:'pe') as ob \gset
select tests.assert((select amount from public.orders where id = :'ob') = 999, 'B pays 999');
select tests.assert((select seats_left from public.packages_launch_offers() where slug = 'pe-premium') = 0, 'no seats left');

select tests.login(:'c');
select tests.assert(((public.quote_order(:'pe')) ->> 'total')::numeric = 1199, 'C is quoted the normal price');
select public.create_order(:'pe') as oc \gset
select tests.assert((select amount from public.orders where id = :'oc') = 1199 and not (select launch_seat from public.orders where id = :'oc'), 'C pays 1199, no seat');
-- ME is separate
select tests.assert(((public.quote_order(:'me')) ->> 'total')::numeric = 1999, 'ME launch price is still open');

-- A cancelled order gives the seat back
select tests.login(:'b');
select public.cancel_my_order(:'ob');
select tests.assert((select seats_left from public.packages_launch_offers() where slug = 'pe-premium') = 1, 'cancelled order frees the seat');
select tests.login(:'c');
select public.create_order(:'pe') as oc2 \gset
select tests.assert((select amount from public.orders where id = :'oc2') = 999, 'C now gets the freed seat');

-- An unpaid order that has expired gives the seat back; a paid one never does
reset role;
update public.orders set expires_at = now() - interval '1 hour' where id = :'oc2';
select tests.assert(public.package_launch_taken(:'pe') = 1, 'expired unpaid order frees its seat');
update public.orders set status = 'paid' where id = :'oa2';
update public.orders set expires_at = now() - interval '1 hour' where id = :'oa2';
select tests.assert(public.package_launch_taken(:'pe') = 1, 'a paid order keeps its seat');
update public.orders set status = 'refunded' where id = :'oa2';
select tests.assert(public.package_launch_taken(:'pe') = 1, 'a refunded order keeps its seat');

-- Students cannot call the counting function
set local role authenticated;
select tests.login(:'a');
select tests.assert_fails(format($$select public.package_launch_taken(%L)$$, :'pe'), 'students cannot call the seat counter');
-- No seat limit set: the launch price follows the dates only
reset role;
update public.packages set promo_seats = null where slug = 'pe-premium';
select tests.assert(public.package_price((select p from public.packages p where slug = 'pe-premium')) = 999, 'no seat limit: launch price stays');
rollback;
