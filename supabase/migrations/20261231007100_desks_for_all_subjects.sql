-- Editors list: also the Paper III subjects that are switched off for students but have questions waiting
-- (Law, Food and Nutrition, Library Science, Computer Science and Engineering), so their questions can be checked.
-- Their questions already carry the desk tag 'sp-<code>' (question_desks tags every Paper III subject); only the desk rows were missing.
insert into public.editor_desks (code, name, description, sort_order, kind)
select 'sp-' || s.code, s.name, 'Paper III subject', 200 + row_number() over (order by s.name), 'subject'
from public.specialisations s
where s.code not in ('microbiology', 'biotechnology', 'drungtsho')
  and exists (select 1 from public.questions q where q.specialisation_id = s.id and q.stage = 'ME')
on conflict (code) do nothing;
