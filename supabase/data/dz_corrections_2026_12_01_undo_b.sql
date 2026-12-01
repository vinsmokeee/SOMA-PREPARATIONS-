-- UNDO of the matching dz_corrections file: restores the text as it was before (only run if a correction must be reverted).
begin;
update public.questions set stem = $dz$སྟོང་ས་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།

ཁོ་ ཕྱི་དྲོ་ ཁྱིམ་ལས་ ཐོན་ཡི། ཕྱི་རུ་ ཁྱིམ་ནང་ ______ ཡི།

(Fill the blank with the opposite: “He went OUT of the house in the afternoon. In the evening he ___ the house.”)$dz$, explanation = $dz$The opposite of ཐོན (go out) is ཛུལ (go in).$dz$, model_answer = null, alternative_answers = null, key_points = $dz$[]$dz$::jsonb where id = '33378039-df18-492a-af4c-23fa7a07b344';
update public.question_options set body = $dz$ལོང$dz$ where id = '8d1c01c8-760e-434f-a64c-124fb2f7e44d';
update public.question_options set body = $dz$ཉལ$dz$ where id = '629721fb-92a7-4efc-88d3-0371a6a5b40c';
update public.question_options set body = $dz$ཛུལ$dz$ where id = '6603a4f7-5fde-4fa3-ac8a-e7abab4895ba';
update public.question_options set body = $dz$ཐོན$dz$ where id = '27442bb1-54b1-4e50-92aa-69e667730071';
update public.questions set stem = $dz$ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the passage and answer the question.)

སྙན་ཞུ།
ཟླ་ ༡༡ པའི་ ཚེས་ ༡༥ ལུ་ ང་བཅས་རའི་ སློབ་གྲྭ་གིས་ ཆུ་ཁ་ གཙང་སྦྲ་གི་ ལས་འགུལ་ཅིག་ འགོ་འདྲེན་ འབད་ཡི། ལས་འགུལ་འདི་ནང་ སློབ་ཕྲུག་ ༣༠༠ དང་ སློབ་དཔོན་ ༢༠ ཞུགས་ཡི། ཁོང་ཚུ་གིས་ ཆུ་ཚོད་ གསུམ་གྱི་ནང་འཁོད་ ཆུ་ཁ་ལས་ གད་རྙིགས་ཀྱི་ ཁུག་མ་ ༡༥༠ བསྡུ་ཡི། ལས་འགུལ་འདི་གི་ དམིགས་དོན་འདི་ ཆུ་ཁ་ གཙང་སྦྲ་ བཞག་ནི་དང་ མི་ཚུ་ལུ་ གད་རྙིགས་ ས་ཁར་ མ་བཀོ་ནིའི་ གོ་བ་ སྤེལ་ནི་ ཨིན།

ལས་འགུལ་འདི་ ནམ་ འབད་ཡི་ག?

(When was the campaign held?)$dz$, explanation = $dz$On the 15th day of the 11th month.$dz$, model_answer = null, alternative_answers = null, key_points = $dz$[]$dz$::jsonb where id = 'e67d4e6c-c271-4328-a9bd-accfa051c4cb';
update public.question_options set body = $dz$ཟླ་ ༡༢ པའི་ ཚེས་ ༡༥$dz$ where id = '27ffa098-a149-47a5-9277-873150d73d9f';
update public.question_options set body = $dz$ཟླ་ ༣ པའི་ ཚེས་ ༢༠$dz$ where id = '29d6f671-8ff0-4f2b-8513-f61f4a845d43';
update public.question_options set body = $dz$ཟླ་ ༡༥ པའི་ ཚེས་ ༡༡$dz$ where id = 'ce0a41e3-ac3a-4606-aafd-f515b1129261';
update public.question_options set body = $dz$ཟླ་ ༡༡ པའི་ ཚེས་ ༡༥$dz$ where id = '91a5b6ce-b4ff-4903-b0f2-91ba5676c225';
update public.questions set stem = $dz$ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the passage and answer the question.)

སྙན་ཞུ།
ཟླ་ ༡༡ པའི་ ཚེས་ ༡༥ ལུ་ ང་བཅས་རའི་ སློབ་གྲྭ་གིས་ ཆུ་ཁ་ གཙང་སྦྲ་གི་ ལས་འགུལ་ཅིག་ འགོ་འདྲེན་ འབད་ཡི། ལས་འགུལ་འདི་ནང་ སློབ་ཕྲུག་ ༣༠༠ དང་ སློབ་དཔོན་ ༢༠ ཞུགས་ཡི། ཁོང་ཚུ་གིས་ ཆུ་ཚོད་ གསུམ་གྱི་ནང་འཁོད་ ཆུ་ཁ་ལས་ གད་རྙིགས་ཀྱི་ ཁུག་མ་ ༡༥༠ བསྡུ་ཡི། ལས་འགུལ་འདི་གི་ དམིགས་དོན་འདི་ ཆུ་ཁ་ གཙང་སྦྲ་ བཞག་ནི་དང་ མི་ཚུ་ལུ་ གད་རྙིགས་ ས་ཁར་ མ་བཀོ་ནིའི་ གོ་བ་ སྤེལ་ནི་ ཨིན།

ལས་འགུལ་ནང་ སློབ་ཕྲུག་ ག་དེམ་ཅིག་ ཞུགས་ཡི་ག?

(How many students took part?)$dz$, explanation = $dz$300 students (and 20 teachers).$dz$, model_answer = null, alternative_answers = null, key_points = $dz$[]$dz$::jsonb where id = '79013ada-0dce-4458-be8c-5738e52dc348';
update public.question_options set body = $dz$༣༠༠$dz$ where id = 'a5a34fb5-8cff-4638-b70d-17bf42dc7685';
update public.question_options set body = $dz$༢༠$dz$ where id = '60e0173d-0459-4489-811b-1c9dc9361f87';
update public.question_options set body = $dz$༡༥༠$dz$ where id = 'c2330b12-7375-4ce2-9e7f-6814803eee3b';
update public.question_options set body = $dz$༣$dz$ where id = '7e032d5b-8921-42e3-8f32-a4492c99caef';
update public.questions set stem = $dz$ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the passage and answer the question.)

སྙན་ཞུ།
ཟླ་ ༡༡ པའི་ ཚེས་ ༡༥ ལུ་ ང་བཅས་རའི་ སློབ་གྲྭ་གིས་ ཆུ་ཁ་ གཙང་སྦྲ་གི་ ལས་འགུལ་ཅིག་ འགོ་འདྲེན་ འབད་ཡི། ལས་འགུལ་འདི་ནང་ སློབ་ཕྲུག་ ༣༠༠ དང་ སློབ་དཔོན་ ༢༠ ཞུགས་ཡི། ཁོང་ཚུ་གིས་ ཆུ་ཚོད་ གསུམ་གྱི་ནང་འཁོད་ ཆུ་ཁ་ལས་ གད་རྙིགས་ཀྱི་ ཁུག་མ་ ༡༥༠ བསྡུ་ཡི། ལས་འགུལ་འདི་གི་ དམིགས་དོན་འདི་ ཆུ་ཁ་ གཙང་སྦྲ་ བཞག་ནི་དང་ མི་ཚུ་ལུ་ གད་རྙིགས་ ས་ཁར་ མ་བཀོ་ནིའི་ གོ་བ་ སྤེལ་ནི་ ཨིན།

ཁོང་ཚུ་གིས་ ཆུ་ཚོད་ ག་དེམ་ཅིག་ ལཱ་ འབད་ཡི་ག?

(For how many hours did they work?)$dz$, explanation = $dz$Within three hours (ཆུ་ཚོད་ གསུམ).$dz$, model_answer = null, alternative_answers = null, key_points = $dz$[]$dz$::jsonb where id = 'e9eee5eb-8666-4c97-925b-8d9d41cb513d';
update public.question_options set body = $dz$གཉིས$dz$ where id = 'dcf39984-c294-44b6-b701-42ff28dda3f7';
update public.question_options set body = $dz$ལྔ$dz$ where id = '384004f7-6279-4760-ad71-c02b56d120b5';
update public.question_options set body = $dz$གསུམ$dz$ where id = 'd481d451-5c4c-4f54-b46c-faeeaab4a466';
update public.question_options set body = $dz$བཅུ$dz$ where id = '5269961b-771c-427e-bdfa-0de4aca8db8c';
update public.questions set stem = $dz$ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the passage and answer the question.)

སྙན་ཞུ།
ཟླ་ ༡༡ པའི་ ཚེས་ ༡༥ ལུ་ ང་བཅས་རའི་ སློབ་གྲྭ་གིས་ ཆུ་ཁ་ གཙང་སྦྲ་གི་ ལས་འགུལ་ཅིག་ འགོ་འདྲེན་ འབད་ཡི། ལས་འགུལ་འདི་ནང་ སློབ་ཕྲུག་ ༣༠༠ དང་ སློབ་དཔོན་ ༢༠ ཞུགས་ཡི། ཁོང་ཚུ་གིས་ ཆུ་ཚོད་ གསུམ་གྱི་ནང་འཁོད་ ཆུ་ཁ་ལས་ གད་རྙིགས་ཀྱི་ ཁུག་མ་ ༡༥༠ བསྡུ་ཡི། ལས་འགུལ་འདི་གི་ དམིགས་དོན་འདི་ ཆུ་ཁ་ གཙང་སྦྲ་ བཞག་ནི་དང་ མི་ཚུ་ལུ་ གད་རྙིགས་ ས་ཁར་ མ་བཀོ་ནིའི་ གོ་བ་ སྤེལ་ནི་ ཨིན།

གད་རྙིགས་ཀྱི་ ཁུག་མ་ ག་དེམ་ཅིག་ བསྡུ་ཡི་ག?

(How many bags of rubbish did they collect?)$dz$, explanation = $dz$150 bags.$dz$, model_answer = null, alternative_answers = null, key_points = $dz$[]$dz$::jsonb where id = '4a25d387-3321-4a67-b2b1-2d93ce9a16be';
update public.question_options set body = $dz$༢༠$dz$ where id = '7e5bf979-b1a5-46a8-a0a3-b4f4d079ef51';
update public.question_options set body = $dz$༡༥༠$dz$ where id = '6dc2fff7-aa48-4200-88a6-da2e3d79536f';
update public.question_options set body = $dz$༡༥$dz$ where id = 'cd2909f9-75ae-40e0-8d52-dafddd1a9f70';
update public.question_options set body = $dz$༣༠༠$dz$ where id = '170af650-acb4-4459-88f2-a902283859c3';
update public.questions set stem = $dz$ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།

(Read the passage and answer the question.)

སྙན་ཞུ།
ཟླ་ ༡༡ པའི་ ཚེས་ ༡༥ ལུ་ ང་བཅས་རའི་ སློབ་གྲྭ་གིས་ ཆུ་ཁ་ གཙང་སྦྲ་གི་ ལས་འགུལ་ཅིག་ འགོ་འདྲེན་ འབད་ཡི། ལས་འགུལ་འདི་ནང་ སློབ་ཕྲུག་ ༣༠༠ དང་ སློབ་དཔོན་ ༢༠ ཞུགས་ཡི། ཁོང་ཚུ་གིས་ ཆུ་ཚོད་ གསུམ་གྱི་ནང་འཁོད་ ཆུ་ཁ་ལས་ གད་རྙིགས་ཀྱི་ ཁུག་མ་ ༡༥༠ བསྡུ་ཡི། ལས་འགུལ་འདི་གི་ དམིགས་དོན་འདི་ ཆུ་ཁ་ གཙང་སྦྲ་ བཞག་ནི་དང་ མི་ཚུ་ལུ་ གད་རྙིགས་ ས་ཁར་ མ་བཀོ་ནིའི་ གོ་བ་ སྤེལ་ནི་ ཨིན།

ལས་འགུལ་འདི་གི་ དམིགས་དོན་ ག་ཅི་སྨོ?

(What was the aim of the campaign?)$dz$, explanation = $dz$To keep the river clean and teach people not to throw rubbish on the ground.$dz$, model_answer = null, alternative_answers = null, key_points = $dz$[]$dz$::jsonb where id = 'a77fcc3d-6510-4df3-b41d-b94dc9de8b8b';
update public.question_options set body = $dz$ཆུ་ཁ་ལས་ ཉ་ འཛིན་ནི$dz$ where id = '6afee85b-002a-4f8c-aef6-29887a9fb417';
update public.question_options set body = $dz$སློབ་ཕྲུག་ཚུ་ལུ་ ཆུ་རྐྱལ་ སློབ་ནི$dz$ where id = '2d7985cc-0703-451d-802a-103c5da706a9';
update public.question_options set body = $dz$ཆུ་ཁ་གི་ ཟམ་ བཟོ་ནི$dz$ where id = 'df66584e-dbb0-4394-860c-f40c133a58ae';
update public.question_options set body = $dz$ཆུ་ཁ་ གཙང་སྦྲ་ བཞག་ནི་དང་ གད་རྙིགས་ ས་ཁར་ མ་བཀོ་ནིའི་ གོ་བ་ སྤེལ་ནི$dz$ where id = '90f77421-0f8f-4dd9-9068-b79305a1d6bb';
update public.questions set stem = $dz$“ཕྱིས་ཕྱགས” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?

(Which word has the same meaning as “ཕྱིས་ཕྱགས”?)$dz$, explanation = $dz$“ཕྱིས་ཕྱགས” (rubbish, waste) and “གད་རྙིགས” have the same meaning.$dz$, model_answer = null, alternative_answers = null, key_points = $dz$[]$dz$::jsonb where id = '3d2cc8fc-8016-4b1c-a986-3ffa544f9509';
update public.question_options set body = $dz$གད་རྙིགས$dz$ where id = 'bf0b87db-685a-44b4-af32-d66b410dbff0';
update public.question_options set body = $dz$གོ་ལ$dz$ where id = 'cb7ce5ff-0c7c-4fb9-8733-138426592bea';
update public.question_options set body = $dz$ཟས$dz$ where id = '9a0747f7-8cd6-4b00-92f5-9ef448b3629d';
update public.question_options set body = $dz$ཤིང$dz$ where id = 'c7564c56-36be-4b38-b12c-c131621b8050';
update public.questions set stem = $dz$“དཔའ་བོ” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?

(Which word has the same meaning as “དཔའ་བོ”?)$dz$, explanation = $dz$“དཔའ་བོ” (hero, brave person) and “དཔའ་བཅན” have the same meaning.$dz$, model_answer = null, alternative_answers = null, key_points = $dz$[]$dz$::jsonb where id = '96668daa-ed36-42a3-b449-ca434e2abf22';
update public.question_options set body = $dz$སྡར་མ$dz$ where id = '94cf3285-eb0b-4601-aaed-3dfabf6b3d7c';
update public.question_options set body = $dz$ཞན་པ$dz$ where id = '27fa52d4-3cbe-4843-9d54-3151bf9720b8';
update public.question_options set body = $dz$དཔའ་བཅན$dz$ where id = 'be441086-a2da-49f6-bfcc-b28ccfa42b5b';
update public.question_options set body = $dz$བླུན་པོ$dz$ where id = 'c1b2e7c5-6bad-40eb-b710-82555fba833e';
update public.questions set stem = $dz$“ཤོག་ངོས” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?

(Which word has the same meaning as “ཤོག་ངོས”?)$dz$, explanation = $dz$“ཤོག་ངོས” (page) and “ཤོག་ལྷེ” have the same meaning.$dz$, model_answer = null, alternative_answers = null, key_points = $dz$[]$dz$::jsonb where id = 'ff5a604c-4f22-4047-b57e-1d7a9782f22a';
update public.question_options set body = $dz$ཡིག་སྣོད$dz$ where id = 'fb81399a-db11-4e27-ad24-0dc949ae496b';
update public.question_options set body = $dz$ཤོག་སྒྲིལ$dz$ where id = 'afd6a279-90c8-4154-b26a-2e6c059b8518';
update public.question_options set body = $dz$སྨྱུ་གུ$dz$ where id = '0ed9e17d-9079-4f25-93c5-4ef07407b2ea';
update public.question_options set body = $dz$ཤོག་ལྷེ$dz$ where id = '5dc9ca98-8d70-4f47-9c5e-16dc3d331311';
commit;
