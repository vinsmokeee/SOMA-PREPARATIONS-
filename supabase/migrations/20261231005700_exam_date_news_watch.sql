-- Exam-date news watch (founder, 8 Dec 2026). The RCSC site blocks automated access, so we never read it.
-- Instead a news search feed collects articles about the BCSE / civil service examination, and a daily check
-- tells every super admin when an article looks like a date announcement or change. It ONLY NOTIFIES:
-- it never changes a date and never tells students anything. The founder checks the official notice and edits Exam structure.
-- No AI is used (plain word matching), so it costs nothing and cannot invent a date.

-- 1. One extra news source (same collector as current affairs; inactive sources are skipped there as usual).
insert into public.ca_sources (name, base_url, kind, priority, check_interval_hours, is_active, feed_url, method, area, country, tier, full_text_allowed, notes)
values ('Google News — BCSE and RCSC exam notices', 'https://news.google.com/rss/search?q=bcse-exam-watch', 'news', 50, 6, true,
  'https://news.google.com/rss/search?q=%28BCSE+OR+%22Civil+Service+Examination%22+OR+%22Royal+Civil+Service+Commission%22%29+Bhutan+when:14d&hl=en-IN&gl=IN&ceid=IN:en',
  'rss', 'bhutan', 'BT', 'established', false, 'Used by the exam-date news watch (headlines only). Founder, 8 Dec 2026.')
on conflict (base_url) do nothing;

-- 2. Remember which articles already raised a notice (one notice per article, ever).
create table public.exam_news_alerts (
  article_id  uuid primary key references public.ca_articles (id) on delete cascade,
  created_at  timestamptz not null default now()
);
alter table public.exam_news_alerts enable row level security;
revoke all on public.exam_news_alerts from anon, authenticated;

-- 3. The check. An article counts when its headline/snippet mentions the exam AND a date-style word.
create or replace function public.exam_dates_news_check()
returns int language plpgsql security definer set search_path = '' as $$
declare _a record; _u uuid; _n int := 0; _dates text;
begin
  select coalesce(string_agg(coalesce(c.name, 'BCSE') || ': PE ' || coalesce(c.pe_date::text, 'not set') || ', ME ' || coalesce(c.me_start_date::text, 'not set') || ' to ' || coalesce(c.me_end_date::text, 'not set'), '; '), 'no exam year set')
    into _dates from (select name, pe_date, me_start_date, me_end_date from public.exam_cycles order by year desc limit 1) c;
  for _a in
    select a.id, a.title, a.url from public.ca_articles a
    where a.retrieved_at > now() - interval '8 days'
      and not exists (select 1 from public.exam_news_alerts x where x.article_id = a.id)
      and (a.title || ' ' || coalesce(a.snippet, '')) ~* '(bcse|rcsc|royal civil service|bhutan civil service|bhutan.{0,40}civil service exam)'
      and (a.title || ' ' || coalesce(a.snippet, '')) ~* 'exam'
      and (a.title || ' ' || coalesce(a.snippet, '')) ~* '(postpon|prepon|resched|new date|dates? (announced|changed|revised)|will be held|to be held|scheduled for|schedule|called off|cancel)'
    order by a.retrieved_at desc limit 5
  loop
    insert into public.exam_news_alerts (article_id) values (_a.id);
    for _u in select distinct user_id from public.user_roles where role = 'super_admin' loop
      perform public.notify(_u, 'system', 'Exam date news: please check',
        left(_a.title, 200) || ' - ' || _a.url || ' | Our dates now: ' || _dates || '. Check the official RCSC notice, then update Exam structure if it changed.',
        '/admin/exam-structure', 'examnews-' || _a.id, true);
    end loop;
    _n := _n + 1;
  end loop;
  return _n;
end;
$$;
revoke all on function public.exam_dates_news_check() from public, anon, authenticated;
