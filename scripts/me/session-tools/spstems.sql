select sp.code as spec, q.stem as s from public.questions q join public.specialisations sp on sp.id=q.specialisation_id
where q.paper_id=(select id from public.exam_papers where code='me-technical-3') and q.status<>'archived';
