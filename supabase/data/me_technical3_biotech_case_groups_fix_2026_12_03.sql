-- Biotechnology 2015 and 2018 (questions-only loader) were run with tag 'biotech2015'/'biotech2018', and the loader adds
-- the year itself, so their case groups were named 'biotech20152015-case1' etc. Rename to the normal form
-- ('biotech2015-case1'); only the group label of these draft case questions changes (3 Dec 2026).
begin;
update public.questions set passage_group = replace(passage_group, 'biotech20152015', 'biotech2015') where passage_group like 'me-technical-3-biotech20152015-case_';
update public.questions set passage_group = replace(passage_group, 'biotech20182018', 'biotech2018') where passage_group like 'me-technical-3-biotech20182018-case_';
commit;
select passage_group, count(*) from public.questions where passage_group ~ '^me-technical-3-biotech20(15|18)' group by 1 order by 1;
