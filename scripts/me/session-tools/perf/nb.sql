select count(*) from public.questions where ai_review ? 'batch' and ai_review->>'batch' is null;
