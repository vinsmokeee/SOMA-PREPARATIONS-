-- Flag two new Urban Planning 2016 MCQs whose Bhutan rule could not be checked against the law text (2 Dec 2026).
update public.questions set flagged = true,
  flag_note = 'New MCQ by Claude: the Bhutan rule (Local Government Act 2009/2014 or Bhutan Building Regulation 2018) could not be checked against the law text; urban planner to confirm.'
where ai_review->>'batch' like '%Urban Planning%BCSE 2016%'
  and (stem like 'Under the Local Government Act of Bhutan 2009 (as amended in 2014), a Thromde is declared by%'
    or stem like 'In the Bhutan Building Regulation 2018, which body grants a building permit%')
returning left(stem,40);
