begin;
create temp table _c(n int);
with u as (update questions set
 model_answer = replace(model_answer, 'ཞབས་དྲུང་ གི་ རྣམ་ཐར་ (༡༩༩༩) ལྟར་ སྔ་ཕྱི་ ཐེངས་ བཞི་ བྱོན། ཆོས་འབྱུང་ ནང་ གཙོ་བོ་ ཐེངས་ གཉིས་ གསལ་པོ་ བཤད་ ཡོད།', 'སྤྱིར་བཏང་ ཐེངས་ གསུམ་ བྱོན་ ཟེར་ བཤད་སྲོལ་ ཡོད། (ཡིག་ཚང་ ལ་ལོ་ ནང་ མི་འདྲཝ་ཡོད། ཞབས་དྲུང་ གི་ རྣམ་ཐར་ (༡༩༩༩) ལྟར་ ཐེངས་ བཞི། ཆོས་འབྱུང་ ནང་ གཙོ་བོ་ ཐེངས་ གཉིས་ གསལ་པོ་ བཤད།)'),
 key_points = replace(key_points::text, 'རྣམ་ཐར་ ལྟར་ ཐེངས་ བཞི', 'སྤྱིར་ ཐེངས་ གསུམ། ཡིག་ཚང་ ལ་ལོ་ ནང་ ཐེངས་ གཉིས་ ཡང་ན་ བཞི')::jsonb,
 ai_review = ai_review || jsonb_build_object('issues', coalesce(ai_review->'issues','[]'::jsonb) || to_jsonb('Count of Guru Rinpoche''s visits revised by Claude (17 Dec 2026) after the founder''s check: now leads with the commonly taught three visits (Kuensel via Buddhistdoor, citing the Kathang Sheldrak: https://teahouse.buddhistdoor.net/?p=18599), noting the Zhabdrung biography (4) and Gendun Rinchen''s chos byung (2). Lopon to confirm.'::text))
 where id='15fdf4e9-7d5e-40e3-987e-588b873b41d8' and status<>'published' and model_answer like '%ཐེངས་ བཞི་ བྱོན། ཆོས་འབྱུང་%' returning 1) insert into _c select count(*) from u;
with u as (update questions set
 model_answer = replace(model_answer, 'ཞབས་དྲུང་ གི་ རྣམ་ཐར་ ལྟར་ གུ་རུ་ རིན་པོ་ཆེ་ ཐེངས་ བཞི་ བྱོན་ཏེ་', 'གུ་རུ་ རིན་པོ་ཆེ་ སྤྱིར་ ཐེངས་ གསུམ་ (ཞབས་དྲུང་ གི་ རྣམ་ཐར་ ལྟར་ ཐེངས་ བཞི) བྱོན་ཏེ་'),
 ai_review = ai_review || jsonb_build_object('issues', coalesce(ai_review->'issues','[]'::jsonb) || to_jsonb('Count of Guru Rinpoche''s visits revised by Claude (17 Dec 2026) after the founder''s check: commonly taught three visits (https://teahouse.buddhistdoor.net/?p=18599, Kathang Sheldrak), Zhabdrung biography four kept in brackets. Lopon to confirm.'::text))
 where id='601a8666-2acb-41d1-ba27-377e4a7f4c64' and status<>'published' and model_answer like '%ལྟར་ གུ་རུ་ རིན་པོ་ཆེ་ ཐེངས་ བཞི་%' returning 1) insert into _c select count(*) from u;
with u as (update questions set
 model_answer = replace(model_answer, '(ཆོས་འབྱུང་ ལྟར་ ཁྲི་རབས་ ང་བདུན)', '(སྤྱིར་ ཁྲི་རབས་ ང་བཞི་ ཟེར་ བརྩི། ཆོས་འབྱུང་ ལྟར་ ང་བདུན)'),
 ai_review = ai_review || jsonb_build_object('issues', coalesce(ai_review->'issues','[]'::jsonb) || to_jsonb('Number of Desis revised by Claude (17 Dec 2026) after the founder''s check: commonly counted 54 (last Desi Choley Yeshe Ngodub = 54th: https://en.wikipedia.org/wiki/Yeshe_Ngodub), Gendun Rinchen''s chos byung count of 57 kept in brackets. Lopon to confirm.'::text))
 where id='e0a59826-bcf4-43c1-b619-f22972c68f1d' and status<>'published' and model_answer like '%ཁྲི་རབས་ ང་བདུན)%' returning 1) insert into _c select count(*) from u;
select json_build_object('updated',(select sum(n) from _c));
commit;
