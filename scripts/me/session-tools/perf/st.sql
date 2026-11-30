select status, count(*), count(*) filter (where ai_review ? 'batch') with_batch from public.questions group by 1;
