"""Answers for BCSE 2012 Technical Paper III, Traditional Medicine (Sowa Rigpa) - the 54 items loaded as pictures by
scripts/me/load_tradmed_images_year.py (2012 run: ... TradMed.pdf 2012 tm.sql - no repeats, nothing skipped).
Written by Claude (3 Dec 2026) in its own words; ALL items to be checked by a Drungtsho.
Keys: mcq-<printed n>; saq-<printed n>; Section B items '<passage_group>-<passage_position>' (Case I = Section B questions
1-10, Case II = questions 11-20; position = question number, or number - 10 for Case II). 'stem_start' = first 40 chars
of the stem in tm.sql. Option index: 0 = ༡, 1 = ༢, 2 = ༣, 3 = ༤ (the 2012 paper numbers its options).
Reading: the PDF is a scan (no text layer); every question was read from page images at 220-400 dpi.
Web (3 Dec 2026): Bhutan traditional medicine history - dispensary at Dechencholing opened 1968 by Drungtsho Pema Dorji,
the Ladakhi amchi Thupten Lekpai Lodroe and Drungtsho Sherub Jorden; moved to Kawangjangsa as the National Indigenous
Hospital in 1979; menpa training from 1971 under the 32nd National Assembly resolution (article 11) - sources: FTM
'Important Milestone' https://www.ftm.edu.bt/?p=100 and 'Development of Traditional Medicine Services'
https://www.ftm.edu.bt/?p=1851 (search summaries; the pages themselves could not be opened from this session),
Buddhistdoor https://www.buddhistdoor.net/?p=3798, Wikipedia 'Pema Dorji (doctor)'. Embryo stages: Tibetan Medicine
Education 'Tibetan Embryology' https://tibetanmedicine-edu.org/?p=3158 (fish stage weeks 5-9, 'completing the fish stage'
week 9). The formulary 'sman sbyor nus pa 'chi med bdud rtsi'i dpal ster', the 'nad rtags kun gsal snang ba gsar pa'
book and the 'nad gzhi'i gzhi rten' book could not be dated or described from the web.
Dzongkha checked in the DDC dictionary (dzref.py): བཏང་སྙོམས = equanimity, impartiality (p. 325); སྐོམ = thirst (p. 37);
ཆོས་སྐད = classical (language) (p. 259). Sowa Rigpa terms not in the pocket dictionary are quoted as printed.
"""
import json
import re
from collections import Counter

S = '/tmp/claude-0/-home-user/0bd4e93e-965e-5d59-8f92-3f48621e7a2f/scratchpad/t3_2012c'
OUT = f'{S}/tm/tm_answers_2012.json'
G1 = 'me-technical-3-tradmed2012-case1'
G2 = 'me-technical-3-tradmed2012-case2'
TXT = 'Textbook: rGyud bzhi (Four Tantras), Root / Explanatory / Instructional / Last Tantra (Men-Tsee-Khang & FTM curriculum editions) - own knowledge, not web-confirmed'
PQ = 'The question as printed in the 2012 paper (page image)'
FTM = 'FTM (Faculty of Traditional Medicine, Bhutan) milestones https://www.ftm.edu.bt/?p=100 and https://www.ftm.edu.bt/?p=1851; Buddhistdoor https://www.buddhistdoor.net/?p=3798 (web search summaries, 3 Dec 2026)'
EMB = "Tibetan Medicine Education, 'Tibetan Embryology' https://tibetanmedicine-edu.org/?p=3158"
DDC = "DDC Dzongkha-English Dictionary (2013), founder's copy via dzref.py"
NOKEY = "Key left empty: Claude could not reason to an answer from the rGyud bzhi or the web. Drungtsho to set it."


def kp(*pairs):
    return [dict(point=p, marks=m) for p, m in pairs]


A = [
    # ---------------- MCQs (1 mark) ----------------
    dict(key='mcq-1', ans=0, conf='high', src=[PQ, TXT],
         exp="Root Tantra: of the seven body constituents, rlung dwells in (moves through) the bones (རུས་པ), bile in blood and sweat, bad kan in the other constituents. Option ༡."),
    dict(key='mcq-2', ans=1, conf='high', src=[PQ, TXT],
         exp="The Root Tantra gathers the 1,200 remedies (antidotes) into four: diet, behaviour, medicine and external therapy (སྨན་དཔྱད་ཟས་སྤྱོད་བཞི). Option ༢."),
    dict(key='mcq-3', ans=2, conf='low', src=[PQ, TXT, EMB],
         exp="In the Explanatory Tantra's embryology the fish stage (ཉའི་གནས་སྐབས) begins about week 5 and is completed in week 9, which is the week usually named 'the fish stage'. Of the options (weeks 8, 6, 9, 10) the best fit is week 9 - option ༣. Best guess.",
         flaw="All options say 'month 2, week N', and the books count the stage boundaries differently; the Drungtsho should confirm which week the paper wants."),
    dict(key='mcq-4', ans=3, conf='low', src=[PQ, TXT, DDC],
         exp="Actions are virtuous, non-virtuous or neutral (ལུང་མ་བསྟན). The other name for the neutral (indifferent) state is བཏང་སྙོམས (equanimity / indifference, DDC p. 325). Option ༤. Best guess.",
         flaw="Confirm that the rGyud bzhi conduct chapter uses བཏང་སྙོམས as the synonym here."),
    dict(key='mcq-5', ans=0, conf='high', src=[PQ, TXT],
         exp="Root Tantra, chapter 1: around the medicine city Tanaduk, the mountain to the east is སྤོས་ངད་ལྡན (Fragrant mountain, with the arura forest); south Vindhya (འབིགས་བྱེད), west Malaya (མ་ལ་ཡ), north Gangchen (གངས་ཅན). Option ༡."),
    dict(key='mcq-6', ans=1, conf='low', src=[PQ, TXT],
         exp="Of the kinds of arura, the 'fearless' arura (ཨ་རུ་ར་འཇིགས་མེད) is the one described with five ridges (ཟུར་ལྔ); the victorious arura has three. Option ༢. Best guess.",
         flaw="The colour (black) and taste wording in the stem should be checked against the materia medica; another kind may be meant."),
    dict(key='mcq-7', ans=2, conf='low', src=[PQ, TXT],
         exp="The stem (read as 'ཅོང་ཞི་རིགས་ལྔ', the five kinds of calcite) describes a hard calcite like a broken horse's tooth with a smooth outside. Calcite is divided into male, female and neuter kinds; the hard, tooth-like one is the male calcite (ཕོ་ཅོང). Option ༣. Best guess.",
         flaw="The first word of the stem was read as ཅོང་ཞི (printed like ཚོད་ཞི); the description of each kind must be checked by the Drungtsho."),
    dict(key='mcq-8', ans=3, conf='low', src=[PQ, TXT],
         exp="The stem describes a hot spring arising where coal (རྡོ་སོལ) and mineral pitch (read as བྲག་ཞུན) meet, balanced for the four elements. A balanced spring of mixed origin is taken to help combined (ལྷན་འདུས) disorders. Option ༤. Best guess.",
         flaw="Stem words read with difficulty ('ཐག་ཟུན' read as བྲག་ཞུན); the Root Tantra hot-spring list (five kinds) should be checked for the exact indication."),
    dict(key='mcq-9', ans=0, conf='low', src=[PQ, TXT],
         exp="The Root Tantra is the condensed seed of the whole teaching: it is said that only the wise and sharp can understand it, while the dull cannot. Option ༡. Best guess.",
         flaw="Some commentaries assign the tantras to listeners of sharp/middle/dull faculties differently; Drungtsho to confirm."),
    dict(key='mcq-10', ans=1, conf='high', src=[PQ, TXT],
         exp="The earth element (ས) forms the solid parts of the body - flesh, bone - and the sense of smell (nose). Option ༢."),
    dict(key='mcq-11', ans=2, conf='medium', src=[PQ, TXT],
         exp="Explanatory Tantra, body measures (each by one's own handful): blood seven handfuls (as also faeces), chyle nine, bad kan three, urine four, fat two. Option ༣ (7).",
         flaw="Measure recalled from the Explanatory Tantra, not web-confirmed."),
    dict(key='mcq-12', ans=3, conf='medium', src=[PQ, TXT],
         exp="Of the seven constituents, blood (ཁྲག) moistens the body, builds flesh and sustains life (སྲོག་འཚོ). Option ༤. (Option ༣, heart, is not a constituent.)"),
    dict(key='mcq-13', ans=0, conf='low', src=[PQ, TXT],
         exp="The supporting bad kan (བད་ཀན་རྟེན་བྱེད), in the chest, supplies the water element to the body and to the other four kinds of bad kan, in accord with water. Option ༡. Best guess.",
         flaw="Part of the stem ('ཆུ་ཚ? སྐྱེད་དེ་བསིལ་བ') was hard to read; option ༣ is printed 'སྐྱེམས་བྱེད', not a standard bad kan name."),
    dict(key='mcq-14', ans=1, conf='medium', src=[PQ, TXT],
         exp="Jivaka Kumarabhrta (འཚོ་བྱེད་གཞོན་ནུ) said he was the best healer of the outer body, and the Buddha the best healer of the inner mind. Option ༢."),
    dict(key='mcq-15', ans=2, conf='low', src=[PQ],
         exp="Read as 'how much water is in our body?' (ཆུ་དཔྱ, printed like ཀྱུ་དཔྱ). About two thirds of the body is water - option ༣ (two of three parts). Best guess.",
         flaw="The key word of the stem is unclear on the scan; Drungtsho to confirm what is asked."),
    dict(key='mcq-16', ans=0, conf='low', src=[PQ, FTM],
         exp="The first government dispensary of indigenous medicine opened at Dechencholing in 1968. The BCSE 2013 paper asks the same fact (its MCQ 2) with other options; the only option the two papers share is Agar 35 (ཨ་གར་སོ་ལྔ). Option ༡. Best guess from that overlap.",
         flaw="Not confirmed from a source; the same fact is asked in the live 2013 picture MCQ 2 (key empty there) - set both together."),
    dict(key='mcq-17', ans=1, conf='low', src=[PQ, TXT],
         exp="Root Tantra, chapter 1: the Medicine Buddha's retinue is of four kinds; the gods' retinue includes the divine physicians, the Ashvin twins (སྨན་པ་ཐ་སྐར). Brahma (མེས་པོ་ཚངས་པ) leads the non-Buddhist retinue and Ananda (ཀུན་དགའ་བོ) the Buddhist one. Option ༢. Best guess.",
         flaw="Drungtsho to confirm the retinue lists; option ༡ ('མི་བཞིན་འཇུག'?) was hard to read."),
    dict(key='mcq-18', ans=None, conf='low', src=[PQ],
         exp="Asks the year the formulary 'sman sbyor nus pa 'chi med bdud rtsi'i dpal ster' was published (options 2000, 2005, 2008, 2010). A web search found only the Traditional Medicine Formulary of Bhutan listed under 2007 (not an option), so the title could not be matched.",
         flaw=NOKEY),
    dict(key='mcq-19', ans=None, conf='low', src=[PQ],
         exp="Asks which medicine was formerly on the list of medicines but is no longer made (options Se 'bru 5, Ruta 6, Agar 15, Mkhris las rnam rgyal). A Bhutan formulary fact that could not be checked.",
         flaw=NOKEY),
    dict(key='mcq-20', ans=None, conf='low', src=[PQ],
         exp="Asks to identify a 'bzi med', very warm medicine (options Zhi byed 6, Se 'bru dangs gnas(?), Brag zhun 9, Agar 35). The meaning of 'བཟི་མེད' here and the second option could not be read with certainty.",
         flaw=NOKEY),
    dict(key='mcq-21', ans=None, conf='low', src=[PQ],
         exp="Asks the year the book 'gso rig dgongs don nad rtags kun gsal snang ba gsar pa' was published (options 2005, 2009, 2008, 2007). Not found on the web.",
         flaw=NOKEY),
    dict(key='mcq-22', ans=3, conf='low', src=[PQ, TXT, DDC],
         exp="The miscellaneous diseases (ཐོར་ནད / ཕྲན་བུ་ཐོར་ཁ) of the Instructional Tantra include loss of voice, loss of appetite, thirst (སྐོམ, DDC p. 37), hiccups and breathing trouble; smallpox is a fever, kidney and heart diseases are organ diseases. Option ༤. Best guess.",
         flaw="The first words of the stem ('བདུན་པ?') were hard to read; Drungtsho to confirm."),
    dict(key='mcq-23', ans=None, conf='low', src=[PQ],
         exp="Asks who praised the author of the new 'gso rig dgongs don' book in its foreword (options a Dasho, two Lopons, a Khenpo). A Bhutan-specific fact that could not be checked.",
         flaw=NOKEY),
    dict(key='mcq-24', ans=0, conf='high', src=[PQ, FTM],
         exp="The indigenous dispensary at Dechencholing (opened 1968) was upgraded to the National Indigenous Hospital and moved to Kawangjangsa in 1979. Option ༡."),
    dict(key='mcq-25', ans=None, conf='low', src=[PQ],
         exp="Quotes signs (with bad kan, the belly swells, much ..., pale colour) and asks which 'skya rbab' (chronic dropsy-like disease of an organ: lung, liver, serum or spleen) they belong to. Not determined.",
         flaw=NOKEY),
    dict(key='mcq-26', ans=1, conf='medium', src=[PQ, TXT],
         exp="The Instructional Tantra has fifteen sections; the last (15th) is virility / aphrodisiacs (རོ་ཙ), after rejuvenation. Option ༢.",
         flaw="Confirm the section count used in the Bhutanese curriculum."),
    dict(key='mcq-27', ans=None, conf='low', src=[PQ, DDC],
         exp="Asks the main language the book 'nad gzhi'i gzhi rten' was translated into (options Dzongkha, Choekey (classical, DDC p. 259), colloquial, English). The book could not be identified.",
         flaw=NOKEY),
    dict(key='mcq-28', ans=0, conf='medium', src=[PQ, FTM],
         exp="Training of indigenous menpas began in 1971 under the 32nd session of the National Assembly (resolution, article 11). Option ༡ (32nd session; the printed number reads ༣༢).",
         flaw="The FTM source names a resolution for menpa training; whether the people's request was in the same session should be confirmed."),
    dict(key='mcq-29', ans=None, conf='low', src=[PQ],
         exp="Asks which code ('ཀང་08', 'ཀཀ་00', 'ཀང་00', 'ཀཅ་00') the 'gso rig dgongs don nad rtags' classification gives to a bad kan disease. The code system could not be found.",
         flaw=NOKEY),
    dict(key='mcq-30', ans=None, conf='low', src=[PQ],
         exp="A disease whose nature is disturbed rlung and blood, also called by another name, and asks why it is so named (options: a disease name read as 'དྲིག/རིག་ནད', grum bu, gcin snyi, chu ser). Candidates are gout (rlung-blood) and grum bu; not settled.",
         flaw=NOKEY),
    # ---------------- short answers (5 marks) ----------------
    dict(key='saq-1', conf='medium', src=[PQ, TXT],
         model="Pain or discomfort that comes right after eating points to bad kan (བད་ཀན). The Explanatory Tantra links the timing of symptoms to the three stages of digestion: right after the meal, while food is still being churned (the sweet stage), bad kan rises - heaviness, fullness, belching and pain just after eating are bad kan signs; during digestion (the sour stage) bile rises - pain while digesting is bile; after digestion, when the stomach is empty (the bitter stage), rlung rises - pain after digestion or on an empty stomach is rlung. So this patient is classed as bad kan and is treated with warm, light food and warming digestive medicine.",
         kp=kp(("answer: bad kan", 2), ("reason: stage of digestion just after food = bad kan", 2), ("contrast: during digestion bile, after digestion rlung", 1))),
    dict(key='saq-2', conf='low', src=[PQ],
         model="Not determined. The question asks for another name of the term printed as 'སྨུམ་ཚུགས' (reading uncertain). The Drungtsho should write the model answer.",
         kp=kp(("other name given correctly (Drungtsho to set)", 5)),
         flaw="The term in the question could not be identified; answer left for the Drungtsho."),
    dict(key='saq-3', conf='low', src=[PQ, TXT],
         model="The Explanatory Tantra describes the channels of existence (སྲིད་པའི་རྩ). From the brain, the 'ocean of channels', white channels branch out to the sense organs; among them a channel that clarifies the sense of hearing runs to each ear (behind the ear). It carries the subtle rlung and essence that make hearing clear; if it is damaged or blocked hearing becomes dull. So the channel that clarifies the ear sense lies in the head, going from the brain to the ear.",
         kp=kp(("arises from the brain (channels of existence / white channels)", 2), ("runs to the ear, behind the ear", 2), ("function: makes hearing clear", 1)),
         flaw="The exact place and count of this channel in the rGyud bzhi must be confirmed by the Drungtsho."),
    dict(key='saq-4', conf='medium', src=[PQ, TXT],
         model="Jivaka Kumarabhrta (འཚོ་བྱེད་གཞོན་ནུ), the king of physicians, was the son of King Bimbisara (གཟུགས་ཅན་སྙིང་པོ) of Magadha; his mother was a courtesan of Rajagriha (in the Pali story his father is Prince Abhaya, Bimbisara's son, and Bimbisara raised him). The 2012 paper itself (Section B question 14) calls Bimbisara his father. He was found as a baby, raised at the palace (hence 'kumarabhrta', raised by the prince), studied medicine at Taxila and became the Buddha's physician.",
         kp=kp(("father: King Bimbisara (gzugs can snying po)", 3), ("context: king of Magadha / mother / raised at the palace", 2)),
         flaw="Tibetan and Pali accounts differ (Bimbisara or Prince Abhaya); Drungtsho to confirm the textbook answer."),
    # ---------------- Section B, questions 1-10 (Case I, 5 marks each) ----------------
    dict(key=f'{G1}-1', conf='low', src=[PQ, TXT],
         model="The Explanatory Tantra explains defects at birth (a child born lame, deformed or with missing parts) from these causes: (i) past karma of the child; (ii) faults in the father's seed or mother's blood (disease, old age, weakness) or in the time of conception; (iii) the mother's diet and conduct in pregnancy - heavy work, falls and blows, too much hot, sour or harmful food, alcohol, suppressing urges, strong emotions; (iv) diseases of the mother and disturbed humours (rlung) in the womb, which hinder the growth of the limbs. Proper care in pregnancy prevents many of them.",
         kp=kp(("karma", 1), ("faults of seed / blood / conception", 1), ("mother's diet and conduct in pregnancy", 2), ("mother's illness / disturbed humours", 1)),
         flaw="Part of the question ('ཞ་ཡོང་དང་སྐྱུར་པོ...') was hard to read; it was taken to mean congenital deformity."),
    dict(key=f'{G1}-2', conf='low', src=[PQ, TXT],
         model="The 'support' (body) is male, female or neuter (ཕོ་མོ་མ་ནིང). The neuter (མ་ནིང) is itself divided into three: (i) a neuter with male signs (male-like neuter), (ii) a neuter with female signs (female-like neuter), and (iii) the true neuter with the signs of neither (or both). In the Explanatory Tantra's embryology, the sex of the child depends on whether seed or blood is stronger; when they are equal a neuter is born.",
         kp=kp(("three named", 3), ("short explanation of each / cause", 2)),
         flaw="The three subdivisions of neuter must be checked against the textbook wording."),
    dict(key=f'{G1}-3', conf='medium', src=[PQ, TXT],
         model="Explanatory Tantra (types of constitution): a person of bile nature is hungry and thirsty, has yellowish hair and skin, sharp intelligence, sweats and smells, is proud; such a person likes food of the sweet (མངར), bitter (ཁ) and astringent (བསྐ) tastes and cool (བསིལ) things - the tastes that calm bile.",
         kp=kp(("sweet", 1), ("bitter", 1), ("astringent", 1), ("cool foods", 1), ("reason: these calm bile", 1))),
    dict(key=f'{G1}-4', conf='medium', src=[PQ, TXT],
         model="Pain while food is being digested (during digestion) is a sign of bile (མཁྲིས་པ). Digestion goes through three stages: just after eating bad kan rises, during digestion bile rises, and after digestion rlung rises; so pain during digestion is bile, right after food bad kan, after digestion or on an empty stomach rlung.",
         kp=kp(("answer: bile", 3), ("reason: three stages of digestion", 2))),
    dict(key=f'{G1}-5', conf='low', src=[PQ, TXT],
         model="In the history of medicine (Explanatory Tantra / medical histories): the first disease in the world was indigestion (མ་ཞུ་བ / བད་ཀན་མ་ཞུ), from over-eating the 'earth essence' (ས་ཞག); the first patient was the first humans who ate it (the miracle-born beings); the first medicine was boiled hot water (ཆུ་ཁོལ / ཆུ་དྲོན) - the first remedy taught; the first physician was Brahma (ཚངས་པ), who taught that cure.",
         kp=kp(("first disease: indigestion", 2), ("first medicine: boiled water", 2), ("first physician / patient named", 1)),
         flaw="Histories differ on the first physician; Drungtsho to confirm."),
    dict(key=f'{G1}-6', conf='low', src=[PQ, TXT],
         model="In early times, when people suffered indigestion from over-eating, they were taught to drink boiled (hot) water - the first medicine - and to eat moderately and suited food, with exercise; this kept the digestive heat strong and prevented the disease.",
         kp=kp(("drinking boiled hot water", 3), ("moderate eating / exercise", 2))),
    dict(key=f'{G1}-7', conf='low', src=[PQ, TXT],
         model="The first humans in this world (born by miracle, 'shed bu') lived on meditative bliss; when they began to eat the 'earth essence / earth butter' (ས་ཞག) and then grains, from greed they ate too much, the food was heavy and their digestive heat could not digest it, so indigestion (bad kan) arose - the first disease.",
         kp=kp(("ate earth essence / grain", 2), ("greed, over-eating", 2), ("weak digestive heat -> indigestion", 1)),
         flaw="'ཤེད་བུ' taken as the first, miracle-born humans; Drungtsho to confirm the story."),
    dict(key=f'{G1}-8', conf='high', src=[PQ],
         model="The first baby born through in-vitro fertilisation ('test tube' baby) was Louise Joy Brown, born on 25 July 1978 in Oldham, England (doctors Patrick Steptoe and Robert Edwards).",
         kp=kp(("Louise Brown", 4), ("1978, England", 1))),
    dict(key=f'{G1}-9', conf='low', src=[PQ],
         model="Not fully determined. The question asks how Jivaka, by skilful means, stopped his teacher from giving a patient the wrong medicine. A general answer: Jivaka did not shame his teacher openly; he respectfully pointed out the signs of the disease and the right remedy (or quietly prepared the right medicine), so the patient was saved and the teacher accepted the correction.",
         kp=kp(("story told correctly (Drungtsho to check)", 3), ("skilful, respectful means", 2)),
         flaw="The story is not known to Claude; Drungtsho to write the model answer."),
    dict(key=f'{G1}-10', conf='low', src=[PQ],
         model="Not fully determined. The question asks what the Buddha did to pacify Jivaka's pride as a doctor. In the traditional story the Buddha showed Jivaka that his knowledge was limited - e.g. by showing him (or asking him to find) things beyond his skill, or by revealing the medicine realm - so Jivaka understood that the Buddha was the supreme physician and his pride was calmed.",
         kp=kp(("story told correctly (Drungtsho to check)", 3), ("result: pride calmed, faith in the Buddha", 2)),
         flaw="The story could not be confirmed; Drungtsho to write the model answer."),
    # ---------------- Section B, questions 11-20 (Case II, 5 marks each) ----------------
    dict(key=f'{G2}-1', conf='low', src=[PQ, FTM],
         model="The first government dispensary of indigenous medicine opened at Dechencholing, Thimphu, in 1968 under Drungtsho Pema Dorji, with the Ladakhi amchi Thupten Lekpai Lodroe and Drungtsho Sherub Jorden. The medicine first compounded is not confirmed here; the 2012 and 2013 papers both point to Agar 35 (ཨ་གར་སོ་ལྔ).",
         kp=kp(("drungtshos named", 3), ("medicine named", 2)),
         flaw="Who compounded which medicine first could not be confirmed; Drungtsho to set."),
    dict(key=f'{G2}-2', conf='medium', src=[PQ, TXT],
         model="Nagarjuna (མགོན་པོ་ཀླུ་སྒྲུབ) wrote several medical treatises; two well-known ones are 'The Hundred Prescriptions' (སྦྱོར་བ་བརྒྱ་པ, Yogashataka) and 'The Sutra of Life' (འཚོ་བའི་མདོ, Jivasutra); other works ascribed to him include 'gso dpyad 'bum' (the Hundred Thousand on healing).",
         kp=kp(("first treatise named", 3), ("second treatise named", 2)),
         flaw="Titles as known in the Tibetan canon; Drungtsho to confirm the curriculum's names."),
    dict(key=f'{G2}-3', conf='low', src=[PQ, FTM],
         model="The first institution for indigenous medicine in Bhutan was set up on the command of the Third King, Jigme Dorji Wangchuck (1967 command; dispensary 1968), led by Drungtsho Pema Dorji. (If the question means a school of arts and medicine in older times, Drungtsho to set.)",
         kp=kp(("person named", 3), ("date / context", 2)),
         flaw="'རིག་གནས་དང་སྨན་གྱི་བཟོ་གྲྭ' could mean an older institution; Drungtsho to confirm."),
    dict(key=f'{G2}-4', conf='low', src=[PQ],
         model="Not fully determined. In the story, when King Bimbisara told the young Jivaka that physicians are those who remove the pain of disease, Jivaka asked what he must learn and where to find a teacher of medicine - which led him to study medicine (at Taxila).",
         kp=kp(("question asked (Drungtsho to check)", 3), ("context of the story", 2)),
         flaw="The story could not be confirmed; Drungtsho to write the model answer."),
    dict(key=f'{G2}-5', conf='low', src=[PQ, TXT],
         model="Not fully determined (the question reads 'ཚད་པའི་ནད་གཞི་སྤྱི་ལ་མི་བུབ་ཀྱི་མིང'). Read as asking the names of the kinds of fever: the Instructional Tantra treats fevers in general and in kinds - unripe, increasing, empty, hidden, chronic and turbid fevers, then disturbed (thun), infectious (rims), smallpox, intestinal colic, throat infection (gag lhog) and cold (cham pa).",
         kp=kp(("kinds of fever named", 4), ("grouping", 1)),
         flaw="The question could not be read with certainty; Drungtsho to set the model answer."),
    dict(key=f'{G2}-6', conf='low', src=[PQ, FTM],
         model="The well-known 'Ladakh Amchi' who served at the first indigenous dispensary in Bhutan (Dechencholing, 1968) was Thupten Lekpai Lodroe (ཐུབ་བསྟན་ལེགས་པའི་བློ་གྲོས).",
         kp=kp(("real name given", 5)),
         flaw="Name from a web summary (Buddhistdoor); spelling in Dzongkha to be checked."),
    dict(key=f'{G2}-7', conf='medium', src=[PQ, TXT],
         model="Names (synonyms) for a physician: སྨན་པ (doctor), འཚོ་བྱེད (life-giver), གསོ་བྱེད (healer), ནད་སེལ (remover of disease), དྲང་སྲོང (sage), ལྷ་རྗེ (as in Tibetan usage), ཨམ་ཆི (amchi, in Ladakh/Mongolia), དྲུང་འཚོ (drungtsho, in Bhutan); the Explanatory Tantra also explains 'sman pa' as one who benefits beings and 'lha rje' as lord of the gods.",
         kp=kp(("at least four names", 4), ("explanation of one name", 1))),
    dict(key=f'{G2}-8', conf='medium', src=[PQ, TXT],
         model="Yuthog Yonten Gonpo the Elder (གཡུ་ཐོག་རྙིང་མ་ཡོན་ཏན་མགོན་པོ) was born in 708 CE (traditional date) at Stod lung (near Lhasa) in Tibet, in the time of King Trisong Detsen's father Me Agtsom; he became court physician and founded the Kongpo medical school.",
         kp=kp(("708 CE", 3), ("place / context", 2)),
         flaw="Some sources give other years; Drungtsho to confirm."),
    dict(key=f'{G2}-9', conf='medium', src=[PQ, TXT],
         model="The main disciple of Yuthog Yonten Gonpo the Younger (12th century) was Sumton Yeshe Zung (སུམ་སྟོན་ཡེ་ཤེས་གཟུངས), to whom he taught the rGyud bzhi and who wrote down and spread his teachings.",
         kp=kp(("Sumton Yeshe Zung", 4), ("role", 1))),
    dict(key=f'{G2}-10', conf='low', src=[PQ],
         model="Not determined (the question reads 'གློ་ནད་ཀྱི་ཤེ་ཐོབ་བཅུག་མི་ ནད་བུབ་ཀྱི་མིང་ག་ཅི'). It appears to ask the name of the disease group of a lung disease. The Drungtsho should write the model answer.",
         kp=kp(("name given correctly (Drungtsho to set)", 5)),
         flaw="The question could not be read with certainty."),
]

sql = open(f'{S}/tm.sql').read()
stems = re.findall(r"values \('ME', '(?:mcq|short_answer|passage)', '((?:[^']|'')*)'", sql)
by_key = {}
for st in stems:
    m = re.match(r'BCSE 2012, དྲི་བ་ (\d+) -', st)
    if m:
        by_key[f'mcq-{m.group(1)}'] = st
        continue
    m = re.match(r'BCSE 2012, short answer question (\d+) ', st)
    if m:
        by_key[f'saq-{m.group(1)}'] = st
        continue
    m = re.match(r'BCSE 2012, Case (I+), question (\d+) ', st)
    c, n = len(m.group(1)), int(m.group(2))
    by_key[f"me-technical-3-tradmed2012-case{c}-{n - 10 * (c - 1)}"] = st
assert len(by_key) == len(A) == 54, (len(by_key), len(A))
assert set(by_key) == {a['key'] for a in A}, set(by_key) ^ {a['key'] for a in A}
for a in A:
    a['stem_start'] = by_key[a['key']][:40]
    if 'kp' in a:
        assert sum(p['marks'] for p in a['kp']) == 5, a['key']
    else:
        assert a['ans'] in (None, 0, 1, 2, 3), a['key']
assert len({a['stem_start'] for a in A}) == len(A), 'stem_start not unique'
json.dump(A, open(OUT, 'w'), ensure_ascii=False, indent=1)
print(len(A), 'answers ->', OUT)
print('confidence:', Counter(a['conf'] for a in A))
print('MCQ null keys:', [a['key'] for a in A if a['key'].startswith('mcq') and a['ans'] is None])
