-- Founder (1 Dec 2026): every package gives 45 days from the date of purchase (payment approved), then it locks.
-- PE Premium and ME Premium were already 45 days; PE + ME Premium had no access period.
update public.packages set access_days = 45 where slug = 'pe-me-premium' and access_days is distinct from 45;
