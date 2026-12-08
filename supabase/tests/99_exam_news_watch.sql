-- Exam-date news watch: notifies super admins once per matching article, never changes a date.
begin;
select tests.create_user('en-boss@test.bt', 'Boss') as boss \gset
insert into public.user_roles (user_id, role) values (:'boss', 'super_admin');
select framework_id as fw from public.exam_cycles limit 1 \gset
insert into public.exam_cycles (code, name, year, framework_id, pe_date) values ('en-test-2095', 'EN 2095', 2095, :'fw', '2095-03-07') returning id as cyc \gset
insert into public.ca_sources (name, base_url, kind) values ('Test news', 'https://example.test/news', 'news') returning id as src \gset
insert into public.ca_articles (source_id, url, title, snippet, fingerprint) values
  (:'src', 'https://example.test/a1', 'BCSE preliminary exam postponed to March', 'RCSC announced a new date', 'a1'),
  (:'src', 'https://example.test/a2', 'Civil servants get promotion', 'RCSC announced the list', 'a2'),
  (:'src', 'https://example.test/a3', 'Weather forecast for the weekend', 'Sunny', 'a3'),
  (:'src', 'https://example.test/a4', 'UPPSC prelims exam postponed', 'Allahabad court order', 'a4');
select public.exam_dates_news_check() as n1 \gset
select tests.assert(:'n1' = 1, 'only the exam-date article raises a notice');
select tests.assert((select count(*) from public.notifications where user_id = :'boss' and title = 'Exam date news: please check') = 1, 'super admin got one notice');
select tests.assert((select body from public.notifications where user_id = :'boss' and title = 'Exam date news: please check') like '%PE 2095-03-07%', 'notice shows our current dates');
select public.exam_dates_news_check() as n2 \gset
select tests.assert(:'n2' = 0, 'the same article never notifies twice');
select tests.assert((select pe_date from public.exam_cycles where id = :'cyc') = '2095-03-07', 'no date was changed');
rollback;
