select s.slug sub, q.stem s from public.questions q join public.subjects s on s.id=q.subject_id where q.stage='PE';
