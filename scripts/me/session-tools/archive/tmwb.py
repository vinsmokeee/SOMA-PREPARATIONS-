import json,sys
S='/tmp/claude-0/-home-user/0bd4e93e-965e-5d59-8f92-3f48621e7a2f/scratchpad/na/'
items=json.load(open(S+'tm_written_b.json'))
TXT="Textbook: rGyud bzhi (Four Tantras), Bshad rgyud / Man ngag rgyud / Phyi ma rgyud (Men-Tsee-Khang & FTM curriculum editions)"
FTM="Faculty of Traditional Medicine, Sowa Rigpa overview - https://www.ftm.edu.bt/wp-content/uploads/docs/TM Resources/Sowa Rigpa.pdf"
WIKI="Traditional Tibetan medicine (Wikipedia) - https://en.wikipedia.org/wiki/Traditional_Tibetan_medicine"
FRO="Traditional Tibetan medicine: therapeutic potential in rheumatoid arthritis (Frontiers in Pharmacology 2022) - https://www.frontiersin.org/articles/10.3389/fphar.2022.938915/full"
G84="84000 glossary: brjed byed - https://84000.co/glossary/1812"
MOX="Tibetan moxibustion handout - https://tibetanmedicine-edu.org/wp-content/uploads/2022/05/tibetan_moxibustion.pdf"
def kp(*a):
    return [{"point":p,"marks":m} for p,m in a]
O={}
def A(i,model,k,conf,src,flaw=None):
    O[items[i]['id']]=dict(model=model,kp=k,conf=conf,src=src,**({"flaw":flaw} if flaw else {}))

A(0,"Hot-disease (ཚ་བ) urine is caused by heat of mkhris-pa and blood:\n༡. Thick (བསྐ་བ): the heat cooks and dries the body fluids, so the urine becomes concentrated and thick.\n༢. Strong smell (དྲི་དུགས་པ): heat 'boils' the urine and the ripened impurities give off a strong, pungent odour.\n༣. Red colour (མདོག་དམར་བ): mkhris-pa and blood (hot, red-yellow by nature) increase and colour the urine red/red-yellow.\n༤. Thick scum/film (ཀུ་ཡ་མཐུག་པ): heat separates and ripens the nutrient-essence and fat, so a thick film/cream gathers on the surface.",
 kp(("༡ thick: heat dries/concentrates the fluid",1.25),("༢ strong smell: heat boils/ripens impurities",1.25),("༣ red colour: increased mkhris-pa and blood",1.25),("༤ thick ku-ya film: heat ripens and separates essence/fat",1.25)),
 "medium",[TXT],"Stem shows 1x4=4 marks (2024 paper); stored marks 5, so each part is scaled to 1.25.")
A(1,"Best attempt (locations of the flesh vital points, Bshad rgyud chapter on gnad):\n༡ བཤུལ་ཤ་ནག་པོ - the calf (back of the lower leg).\n༢ ནུ་ཤ་འཁོར་བ - the muscle around the breast/nipple (chest).\n༣ རྟ་ཤ - the back, on the muscle below the lower corner of the shoulder blade.\n༤ བཞག་ཤ་དཀར་ནག - the buttock/hip muscle.\n༥ འདར་ཤ་ཁུག་པ - the thigh (inner fold of the thigh/groin).",
 kp(("༡ bshul sha nag po: calf",1),("༢ nu sha 'khor ba: around the breast",1),("༣ rta sha: back below shoulder-blade corner",1),("༤ bzhag sha dkar nag: buttock/hip",1),("༥ 'dar sha khug pa: thigh fold",1)),
 "low",[TXT],"Locations are best guesses from memory; the Drungtsho must check each against the gnad chapter.")
A(2,"Best attempt (true = ཨིན, false = མེན):\n༡ ཨིན (rta sha described between the two shoulder blades/lower corner of scapula).\n༢ མེན (the 'golden spring' mkhris channel point is not placed in the lung lobes as stated).\n༣ ཨིན.\n༤ ཨིན (kidney pus-draining secret point one hand-span either side of the 14th vertebra).\n༥ ཨིན (crossing lines from navel to nipples' centre and hip corners to genitals mark the general secret point of the stomach).",
 kp(("༡ ཨིན",1),("༢ མེན",1),("༣ ཨིན",1),("༤ ཨིན",1),("༥ ཨིན",1)),"low",[TXT],"Statements are long quotations from the gnad/rtsa chapters; judgements are guesses and must be checked against the text.")
A(3,"(Picture question: when the three nyes-pa are unbalanced, increase, decrease and disturbance (འཕེལ་ཟད་འཁྲུགས) arise; what diseases do they produce?)\n- Increase (འཕེལ་བ): a nyes-pa grows beyond its normal measure and produces excess-type disease with its own signs (e.g. increased rlung: roughness, dark complexion, shivering; increased mkhris: yellow eyes/skin, heat, thirst; increased bad-kan: coldness, heaviness, low digestive heat).\n- Decrease (ཟད་པ): a nyes-pa falls below normal, its functions fail and the other two take over (decreased rlung: weak body, little speech; decreased mkhris: low heat, poor complexion; decreased bad-kan: dizziness, loose joints, palpitation).\n- Disturbance (འཁྲུགས་པ): the nyes-pa leave their own seats and paths and enter others', giving single (ཡ་རེ), paired (ལྡན་པ) and combined (འདུས་པ) diseases - in all, the source of the 404 diseases (rlung, mkhris, bad-kan and 'dus-pa diseases).",
 kp(("increase: excess-type disease with signs of the increased nyes-pa",1.5),("decrease: deficiency, function lost, others dominate",1.5),("disturbance: nyes-pa leave seat/path, invade each other",1),("gives single/paired/combined diseases - root of 404 diseases",1)),"medium",[TXT,FTM],"Question text read from the picture; check wording of 'which diseases' expected.")
A(4,"(Picture question: for preventing disease and treating disease once it has arisen, behaviour (སྤྱོད་ལམ) has three subdivisions; name them and give their meaning.)\n1. རྒྱུན་གྱི་སྤྱོད་པ (daily conduct): what to do every day - sleep, hygiene, exercise, oil massage, right speech and mind, avoiding harmful acts.\n2. དུས་ཀྱི་སྤྱོད་པ (seasonal conduct): adjusting food and behaviour to the six seasons so the nyes-pa do not accumulate or arise.\n3. གནས་སྐབས་ཀྱི་སྤྱོད་པ (occasional conduct): not suppressing or forcing the natural urges (hunger, thirst, sneezing, yawning, faeces, urine etc.), since this causes disease.",
 kp(("names the 3: daily, seasonal, occasional conduct",2),("daily conduct explained",1),("seasonal conduct explained",1),("occasional conduct (natural urges) explained",1)),"medium",[TXT,FTM],"Question read from the picture; if the intended 3 subdivisions differ, Drungtsho to correct.")
A(5,"The 16 small water-channels (chu rtsa phran bu) from the six external channels are listed in the Man ngag rgyud chapter on treating white-channel (rtsa dkar) disorders. Best attempt only: the blanks name where each channel connects (e.g. vertebra numbers, teeth, palate, armpit, fingers, joints, tendons, kidneys, seminal vesicle). The exact wording of the 12 blanks could not be confirmed.",
 kp(("blanks (1)-(2)",1),("blanks (3)-(4)",1),("blanks (5)-(6)",0.5),("blanks (7)-(8)",0.5),("blanks (9)-(10)",1),("blanks (11)-(12)",1)),"low",[TXT],
 "Could not confirm the verse; Drungtsho must fill the 12 blanks. Stem says 1.5x12=6 (arithmetically wrong: 0.5x12=6); stored marks 5, so blanks are grouped in pairs.")
A(6,"Best attempt: ༡ √ ; ༢ × ; ༣ √ ; ༤ √ (24 channels in the genitals that keep the lineage); ༥ × .",
 kp(("༡ √",1),("༢ ×",1),("༣ √",1),("༤ √",1),("༥ ×",1)),"low",[TXT],"Tick sign missing from the stem text (shows '()'); answers are guesses to be checked against the rtsa chapter.")
A(7,"According to the wound chapter (rma), a weapon wound reaching the lung through the ribs is a vital-point wound; untreated the patient is said to die within about 7 days (signs: frothy blood from mouth/wound, breathlessness).",
 kp(("identifies lung wound as fatal vital-point wound",2),("number of days (about 7)",2),("signs: frothy blood, breathlessness",1)),"low",[TXT],"Number of days not confirmed; check against Man ngag rgyud rma chapter.")
A(8,"Bad-kan-type leprosy 'glang shu' (ox-skin): skin becomes thick, hard and rough like an ox hide; pale/whitish colour; numbness and loss of feeling; itching; swelling; feeling of cold and heaviness; lesions spread slowly; oozing of yellow fluid.",
 kp(("thick, hard, rough skin like ox hide",1),("pale/whitish colour",1),("numbness/loss of sensation",1),("itching and swelling",1),("cold, heavy, slow spreading/oozing",1)),"low",[TXT],"Symptom list from general knowledge of bad-kan mdze; not confirmed against the mdze chapter.")
A(9,"The ten methods for checking purgation (sbyong byed) when hot and cold are mixed are not confirmed. Best attempt: check (1) the disease (hot/cold), (2) its seat, (3) strength of the patient, (4) digestive heat, (5) season, (6) age, (7) the medicine's potency, (8) preliminary preparation (oiling/ripening), (9) signs of correct purgation, (10) signs of excess/insufficient purgation and their remedy.",
 kp(("items 1-2",1),("items 3-4",1),("items 5-6",1),("items 7-8",1),("items 9-10",1)),"low",[TXT],"List could not be confirmed; Drungtsho must supply the text's ten.")
A(10,"The 33 'combinations' (འདུས་སོ་གསུམ) could not be confirmed. Best attempt: the text counts disease combinations of the nyes-pa with each other, with blood and chu-ser and with the seats; the Drungtsho should list the 33 as given in the text.",
 kp(("framework: combinations of nyes-pa",1),("items listed (part 1)",2),("items listed (part 2)",2)),"low",[TXT],"Could not identify the list; needs the Drungtsho.")
A(11,"ཀ) Epilepsy, བརྗེད་བྱེད (brjed byed) - signs: palpitation, dizziness, poor memory, black sweat, frothing at the mouth, teeth grinding, jerking limbs, feeling of falling into darkness. Code: as in the national Sowa Rigpa disease-code list.\nཁ) Helpful external therapies (dpyad): moxibustion (མེ་བཙའ) on the crown (spyi gtsug) and on the 1st, 6th and 7th vertebrae and heart point; oil massage; golden-needle (gser bcos) on the crown.\nག) Point: crown of the head (spyi gtsug) and heart point (6th/7th vertebra).\nང) Not allowed: bloodletting (gtar), as it increases rlung.",
 kp(("ཀ) name: brjed byed (epilepsy)",0.5),("ཀ) code given",0.5),("ཁ) moxibustion",1),("ཁ) oil massage / golden needle",1),("ག) crown & 6th/7th vertebra point",1),("ང) bloodletting not allowed",1)),"low",[TXT,G84,MOX],"Diagnosis code depends on the Bhutan Sowa Rigpa code list (not available).")
A(12,"ཀ) Greet her kindly, take history (onset, diet, behaviour), then examine by seeing (tongue, urine), touching (pulse) and asking.\nཁ) Bad-kan disease (བད་ཀན་གྱི་ནད), from weak digestive heat (bad-kan myag byed / ma zhu ba).\nག) Pulse: sunken, weak and slow (བྱིང་ཞིང་རྒྱུད་པ་བུལ).\nང) Urine: whitish/pale, little vapour, little smell, thin.\nཅ) Warming bad-kan medicines, e.g. Se-'bru 5 (སེ་འབྲུ་ལྔ་པ), Zhi-byed 6 / pomegranate-based formulas, with warm diet.",
 kp(("ཀ) approach: history + see/touch/ask",1),("ཁ) bad-kan disease",1),("ག) sunken, weak, slow pulse",1),("ང) pale urine, little vapour and smell",1),("ཅ) warming medicine e.g. Se-'bru 5",1)),"medium",[TXT],None)
grum="Diagnosis taken as གྲུམ་བུ (grum bu, chronic cold-type joint disease, like rheumatoid arthritis)."
A(13,"Helpful medicines (warming, dry chu-ser, clear joint rlung): decoction for chu-ser in joints (e.g. ru-rta / sle-tres based decoction), Gur-kum 13, Agar 35 for rlung (sleep, pain), Rinchen pills where severe, and the five-nectar medicinal bath (བདུད་རྩི་ལྔ་ལུམས).",
 kp(("chu-ser drying decoction",1),("Gur-kum 13 or similar",1),("Agar 35 for rlung",1),("precious pill for chronic case",1),("five-nectar bath",1)),"low",[TXT,FRO],grum+" Formula names to be checked.")
A(14,"Name: grum bu (གྲུམ་བུ), chronic joint disease of chu-ser with rlung/bad-kan. Signs: joints swollen and painful, tendons stiff, pain worse on moving and at night, chills, weakness and wasting, black sweat, sleepy by day and sleepless at night.",
 kp(("name: grum bu",2),("joint swelling/pain, stiffness",1),("worse at night/movement, chills, wasting",1)),"low",[TXT,FRO],grum)
A(15,"Causes: living long in damp/cold places, sleeping on wet ground; heavy, oily, sour, raw or stale food and alcohol; day sleep and lack of exercise; chu-ser and blood disturbed by rlung settling in the joints.",
 kp(("damp/cold place",1),("unsuitable food (oily, sour, alcohol)",1),("lack of exercise/day sleep",1),("chu-ser/rlung in joints",1)),"medium",[FRO,TXT],grum)
A(16,"Direct external therapies: medicinal bath (lums, e.g. five-nectar bath) and hot springs; moxibustion on the affected joints; warm compress (dugs); bloodletting from the related vessel in chronic swelling.",
 kp(("medicinal bath/hot spring",1),("moxibustion",1),("warm compress",1),("bloodletting",1)),"medium",[FRO,MOX],grum)
A(17,"Diet: warm, light, fresh food; old grains, mutton, cooked vegetables; boiled warm water; avoid yoghurt, raw/cold food, pork, fish, too much salt/sour, alcohol. Behaviour: keep warm and dry; avoid damp places and wet ground; gentle exercise; no day sleep; avoid overwork.",
 kp(("warm light food",1),("boiled warm water",1),("avoid yoghurt, cold/raw, sour, alcohol",1),("keep warm and dry",1),("gentle exercise",1),("no day sleep/overstrain",1)),"medium",[TXT,FRO],grum)
A(18,"Prescription (example): Name, age, sex, date. 1) Morning: decoction (e.g. chu-ser decoction) - 3 g boiled in 2 cups of water down to 1 cup, drink warm before breakfast, 7 days (7 doses). 2) Evening: pill (bzi sman, e.g. Gur-kum 13) - 2-3 pills crushed in warm water after dinner, 7 days. Drungtsho's name and signature.",
 kp(("patient details and date",1),("morning decoction named",1),("boiling/dose instructions",1.5),("evening pill named",1),("dose, timing, 7 days",1),("signature",0.5)),"low",[TXT],grum)
A(19,"ཀ ×  (yoghurt aggravates chu-ser/cold)\nཁ √  (cold class)\nག ×  (number of subdivisions not 7 - check)\nང √  (cooled boiled water harms cold disease)\nཅ √\nཆ √",
 kp(("ཀ ×",1),("ཁ √",1),("ག ×",1),("ང √",1),("ཅ √",1),("ཆ √",1)),"low",[TXT],grum+" Item ག uncertain.")
A(20,"Of the 404 diseases (four groups of 101 by cause), it belongs to the life-span (ཚེའི་ནད) group: diseases that are cured by treatment but kill if left untreated, as stated in the text on the classification of diseases.",
 kp(("group named",1.5),("textual reason quoted",1.5)),"low",[TXT],"Classification not confirmed; textual quote required.")
A(21,"Pulse of a cold (grang) disease with rlung: sunken (bying), weak (zhan), slow (bul), and empty. Reason: the text says cold-disease pulses are sunken, weak and slow because heat is low and bad-kan/rlung dominate.",
 kp(("sunken, weak, slow",2),("empty/rlung element",1),("text reason: cold disease",1)),"medium",[TXT],None)
A(22,"By the text, treat in order: 1) diet (ཟས), 2) behaviour (སྤྱོད་ལམ), 3) medicine (སྨན), 4) external therapy (དཔྱད) - mild (compress, bath) first then rough (moxa, bloodletting); stop or pacify first, then purge if needed.",
 kp(("diet",1),("behaviour",1),("medicine",1),("external therapy",1),("mild before rough",1)),"medium",[TXT],None)
A(23,"Point: bloodletting from the vessel next to the affected joint (e.g. ankle/knee small vessels). Preliminary: give the three-fruit decoction (འབྲས་བུ་གསུམ་ཐང) for about 3 days to separate good and bad blood, oil the body, and let blood on a suitable day.",
 kp(("point near the affected joint",1),("three-fruit decoction preliminary",1.5),("separate blood / timing",0.5)),"medium",[TXT],grum)
A(24,"Name: ཁྲག་རླུང (khrag rlung, blood-rlung) / སྟོད་འཁྲུགས (upper-body disturbance). Code: written by the national Sowa Rigpa code list.",
 kp(("name: khrag rlung",1),("code",1)),"medium",[TXT,WIKI],"Code list not available.")
A(25,"Pulse: big, full and bounding but hollow when pressed (སྦོམ་ལ་སྟོང), fast with rlung signs. Medicines: Agar 35 (ཨ་ག་རུ་སོ་ལྔ), Tsandan 18 or other sandalwood formulas, Mutig 25 / Rinchen pills for severe cases, plus moxa on crown/upper vertebrae and bloodletting where blood is excessive.",
 kp(("pulse big/bounding",2),("hollow/empty (rlung)",2),("Agar 35",1.5),("sandalwood/precious pills",1.5),("external therapy",1)),"low",[TXT,WIKI],None)
A(26,"Five: stroke (གཟའ / paralysis), heart disease, kidney disease, eye disease (vision loss), brain bleed/headache-dizziness.",
 kp(("stroke",1),("heart disease",1),("kidney disease",1),("eye disease",1),("other: brain bleed/dizziness",1)),"high",[WIKI],None)
A(27,"Diet: less salt; less fat/oily meat; more vegetables and fruit; no alcohol. Behaviour: regular exercise; avoid anger/stress; enough sleep; no smoking; keep weight down.",
 kp(("salt reduction",1),("less fat",1),("vegetables/fruit, no alcohol",1),("exercise",1),("avoid stress/anger",1),("sleep, no smoking",1)),"high",[WIKI],None)
A(28,"Headache, dizziness, neck/shoulder stiffness, red face and eyes, palpitation, tinnitus, sleeplessness, nosebleed.",
 kp(("headache",1),("dizziness",1),("neck stiffness",1),("red face/eyes",1),("palpitation/insomnia",1)),"high",[WIKI],None)
A(29,"Too much salt and fatty food; alcohol and smoking; stress/anger; lack of exercise and obesity; age/heredity and kidney disease.",
 kp(("salt/fat",1),("alcohol/smoking",1),("stress",1),("inactivity/obesity",1),("age/heredity/kidney",1)),"high",[WIKI],None)
A(30,"Danger: stroke, heart attack/heart failure, kidney failure - all can kill or disable.",
 kp(("stroke",1),("heart attack/failure",1),("kidney failure",1)),"high",[WIKI],None)
A(31,"Tongue: red, dry, rough. Urine: reddish-yellow with large bubbles. Eyes: red and bloodshot. Face: red, flushed.",
 kp(("tongue",1),("urine",1),("eyes",1),("face",1)),"medium",[TXT],None)
A(32,"It is a mixed condition: khrag (blood) is hot and rlung is cold, so khrag-rlung has both hot and cold aspects; it is usually treated as a hot-blood disorder disturbed by rlung.",
 kp(("both hot and cold",1),("reason: blood hot, rlung cold",1)),"low",[TXT],"Expected answer unclear (both or hot).")
A(33,"ཀ) √  ཁ) ×  ག) √  ང) √  ཅ) ×  ཆ) √  ཇ) √  ཉ) √  ཏ) √  ཐ) √",
 kp(("ཀ) √",1),("ཁ) ×",1),("ག) √",1),("ང) √",1),("ཅ) ×",1),("ཆ) √",1),("ཇ) √",1),("ཉ) √",1),("ཏ) √",1),("ཐ) √",1)),"medium",[WIKI],"Item ཀ wording is ambiguous.")
A(34,"Filled form for Am Ga-legmo, 50, female, 15/10/2022, Thimphu. 1.1 Diagnosis: ཆམ་པ (cham pa, influenza/common cold) with mkhris heat; code as per the Sowa Rigpa code list. 1.2 Three doses: morning decoction, midday Ga-bur 25 (camphor-25), evening Agar 35. 1.3 Morning decoction: name, 3 g boiled in 2 cups water to 1 cup, drink warm on empty stomach, 7 days. 1.4 Evening pill: name, 2-3 pills crushed in warm water after dinner, 7 days. 1.5 Cough syrup: name, 1 spoon three times a day. 1.6 Ointment: name, 'for external use only', apply on painful joints twice a day. Sign the form.",
 kp(("1.1 diagnosis",3),("1.1 code",3),("1.2 three doses named",8),("1.3 decoction instructions",4),("1.4 pill instructions",6),("1.5 cough syrup",3),("1.6 ointment",3)),"low",[TXT],"Medicine names and code to be checked.")
A(35,"Autumn (སྟོན་ཀ) — Oct 15 is in autumn, when mkhris-pa arises.",
 kp(("autumn",2),("mkhris arises",1)),"medium",[TXT],None)
A(36,"ཁ་ཁ = bitter (taste), e.g. bitter taste in the mouth.",
 kp(("meaning: bitter",2)),"high",[TXT],None)
A(37,"Hot disease (ཚ་བ).",
 kp(("hot",2)),"medium",[TXT],None)
A(38,"༡ √ ༢ √ ༣ √ ༤ × ༥ × ༦ × ༧ ×",
 kp(("༡ √",1),("༢ √",1),("༣ √",1),("༤ ×",1),("༥ ×",1),("༦ ×",1),("༧ ×",1)),"low",[TXT],None)
A(39,"Summer (དབྱར་ཀ), months 7-8 (Western calendar).",
 kp(("summer",1),("months",1)),"medium",[TXT],None)
A(40,"Head, neck, chest, arms.",
 kp(("head",1),("neck",1),("chest",1),("arms",1)),"medium",[TXT],None)
A(41,"Artery = འཕར་རྩ (beating channel), originates from the heart; vein = སྡོད་རྩ (still channel), from the liver; nerve = ཆུ་རྩ / རྩ་དཀར (white channel), from the brain via spinal cord to limbs.",
 kp(("artery: 'phar rtsa from heart",2),("vein: sdod rtsa from liver",1.5),("nerve: chu rtsa from brain",1.5)),"medium",[TXT],"Stem 2x3=6; stored 5.")
A(42,"Disease: rlung mixed with undigested bad-kan (ma zhu ba). Signs: heaviness, bloating, poor digestion. Reason: oil and ointment increase bad-kan.",
 kp(("name",2),("signs",1.5),("reason",1.5)),"low",[TXT],"Disease identity uncertain.")
A(43,"Ten times: empty stomach, before food, middle of food, after food, between meals, mixed with food, with mouthfuls, frequently, at night, before and after food.",
 kp(("1-2",1),("3-4",1),("5-6",1),("7-8",1),("9-10",1)),"medium",[TXT],None)
A(44,"Rlung headache: diet - nourishing, warm, old butter, mutton, broth; behaviour - warm, rest; medicine - Agar 35; therapy - oil massage, moxa at crown.",
 kp(("rlung type",1),("diet",1),("behaviour",1),("medicine",1),("therapy",1)),"low",[TXT],"Stem 4; stored 5.")
A(45,"Four other views: heavenly realm, Oddiyana, Mt Kailash, Bodhgaya. Own: Tanatuk — pure realm of the Medicine Buddha.",
 kp(("four views",4),("own view",1)),"low",[TXT],None)
A(46,"Bloodletting: avoid main arteries/nerves; old vs new lancets; types of lancet.",
 kp(("organ vessel",1.5),("protection",1.5),("methods/types",2)),"low",[TXT],"Term 'sod ka' unclear.")
A(47,"Eight lymph points: neck, armpits, groin, behind ears, under jaw etc. (pairs).",
 kp(("4 points",2.5),("4 points",2.5)),"low",[TXT],None)
A(48,"Chu ser: white (cold) and black (hot); progression skin->joints->channels; treat with medicines and hot spring, bath, bloodletting, moxa.",
 kp(("types/progression",2),("medicine",1.5),("therapy",1.5)),"low",[TXT],None)
A(49,"Essay: knowing white channels (nerves); misdiagnosis as gza' (stroke) by ignorant doctor; need for accurate diagnosis.",
 kp(("intro",1),("rtsa dkar",1.5),("gza' error",1.5),("conclusion",1)),"medium",[TXT],None)
A(50,"1 Galea: mgo'i rgyus shog. 2 Frontalis: dpral sha. 3 Temporalis: mur 'gram sha. 4 Occipitalis: ltag sha. 5 SCM: mjing sha.",
 kp(("1",1),("2",1),("3",1),("4",1),("5",1)),"low",[TXT],"Translations unconfirmed.")
case="Case read from picture: constipation (བཤང་འགགས)."
A(51,"Causes: rough, dry, light, bitter food; low fibre and water; suppressing urge; inactivity; ageing; cold; worry; drugs; pregnancy; rlung (thur sel) disturbance.",
 kp(("diet",3),("water/fibre",2),("urge suppression",2),("inactivity/age",2),("rlung",1)),"medium",[TXT],case)
A(52,"Thur sel rlung: located in rectum; moves in colon, bladder, genitals, thighs; expels/holds faeces, urine, semen, menses, foetus.",
 kp(("thur sel",4),("location/path",3),("function",3)),"high",[TXT],case)
A(53,"Ma zhu ba (indigestion) from failure of bad-kan myag byed, mkhris 'ju byed, me mnyam rlung.",
 kp(("name",5),("three agents",5)),"medium",[TXT],case)
A(54,"Other names: rgyu 'gags, bshang 'gags, lto ba rengs etc.",
 kp(("names",10)),"low",[TXT],case+" Names unconfirmed.")
A(55,"Harm of long laxative use: weakens digestive heat, depletes strength, rlung disorder, dehydration, dependence, intestinal damage, mineral loss, prolapse.",
 kp(("digestive heat",2),("strength",2),("rlung",2),("dehydration/minerals",2),("dependence/damage",2)),"medium",[TXT],case)
A(56,"Ya ma: chu ser/rlung in bones causing roaming pain; treat with medicine, moxa, bath.",
 kp(("definition",1),("medicine",1),("therapy",1)),"low",[TXT],"Stem 5; stored 3. Identity of ya ma uncertain.")
A(57,"Rough therapies: bloodletting, moxibustion, surgery/puncture, cauterization.",
 kp(("definition",1),("types",1),("indications",1)),"medium",[TXT],"Stem 8; stored 3.")
A(58,"Sug smel (cardamom) formula: warming, cold kidney disease, frequent urination, back pain, kidney rlung.",
 kp(("warming kidney",1),("urinary",1),("back pain/rlung",1)),"low",[TXT],"Stem 4; stored 3.")

out=[]
for x in items:
    o=O[x['id']]; s=sum(k['marks'] for k in o['kp'])
    assert abs(s-x['marks'])<1e-9,(x['id'],s,x['marks'])
    out.append({"id":x['id'],**o})
json.dump(out,open(S+'out_tm_written_b.json','w'),ensure_ascii=False,indent=1)
from collections import Counter
print(len(out),Counter(o['conf'] for o in out))
