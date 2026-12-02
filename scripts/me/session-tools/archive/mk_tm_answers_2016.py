"""Answers for BCSE 2016 Technical Paper III, Traditional Medicine (Sowa Rigpa) - the 43 items loaded as pictures by
scripts/me/load_tradmed_images_year.py (2016 run skips MCQ 12, a repeat). Written by Claude (2 Dec 2026) in its own
words from page images of the paper; ALL items to be checked by a Drungtsho.
Keys: mcq-<printed n>; saq-<printed n>; case items '<passage_group>-<passage_position>'. Each item also carries
'stem_start' = the first 40 characters of its placeholder stem in tm.sql (to match after loading).
Option index: 0 = ཀ, 1 = ཁ, 2 = ག, 3 = ང (the picture's letters; options stored as A-D in that order).
Dzongkha checked with the DDC Dzongkha-English Dictionary (2013) via dzref.py: ཨ་རུ་ར (myrobalan), བྲག་ཞུན (mineral pitch),
ཟིལ་པ (dew), སེ་འབྲུ (pomegranate), ཟངས (copper), གསེར (gold), ཞ་ནག / ཞ་རྩི (lead), ཀུན་དགའ་བོ (Ananda), སྦས་ཡུལ (sacred
hidden place), སྤོས (incense). Sowa Rigpa technical terms (སྲོག་འཛིན, ཞུ་རྗེས, etc.) are not in the DDC dictionary: they are
quoted in the spelling the paper prints.
"""
import json
import re
from collections import Counter

S = '/tmp/claude-0/-home-user/0bd4e93e-965e-5d59-8f92-3f48621e7a2f/scratchpad/t3_2016c'
OUT = f'{S}/tm_answers.json'
G1 = 'me-technical-3-tradmed2016-case1'
G2 = 'me-technical-3-tradmed2016-case2'
TXT = 'Textbook: rGyud bzhi (Four Tantras), Root / Explanatory / Instructional / Last Tantra (Men-Tsee-Khang & FTM curriculum editions) - own knowledge, not web-confirmed'
MTK = 'Men-Tsee-Khang - The Fundamental Treatise rgyud-bzhi (overview of the Root Tantra and the tree of medicine) - https://mentseekhang.org/tibetan-medical-treatise'
SAT = 'Satyori - rTsa-rgyud (The Root Tantra), chapter outline - https://satyori.com/sowa-rigpa/texts/rtsa-rgyud/'
RUBIN = 'Rubin Museum - Within and Without (Explanatory Tantra chapter 31: the healer physician) - https://rubinmuseum.org/within-and-without/'
DDC = "DDC Dzongkha-English Dictionary (2013), founder's copy via dzref.py"
PASSAGE1 = 'The Case I reading printed in the 2016 paper (Arura, king of medicines), read from the page images'
PASSAGE2 = 'The Case II reading printed in the 2016 paper (the seven medicinal sisters, the zil pa medicines), read from the page images'


def kp(*pairs):
    return [dict(point=p, marks=m) for p, m in pairs]


A = [
    # ---------------- MCQs (MCQ 12 is a repeat: not loaded) ----------------
    dict(key='mcq-1', ans=1, conf='low', src=[TXT, MTK, SAT],
         exp="The verse counts the whole tree of medicine (three roots, nine trunks, 47 branches, 224 leaves, flowers and fruits). Of the four chapters offered, chapter 2 (གླེང་སློང་, the request, which sets out the enumeration of the teaching) is the best fit. Best guess.",
         flaw="Web overviews put the full tree simile in a later Root Tantra chapter (5 or the summary chapter 6), which is not an option; the verse may be quoted from the end of chapter 2. Drungtsho must confirm."),
    dict(key='mcq-2', ans=1, conf='medium', src=[TXT],
         exp="The Root Tantra's diagnosis has three methods: seeing (མཐོང་བ), touching (pulse) and asking. Looking at the tongue and the urine with the eyes is visual examination (མཐོང་བ་ཡུལ་རིག) - option ཁ. The live 2020 question uses the same term (མཐོང་བ་ཡུལ་རིགས་ལ་བརྟག་པ)."),
    dict(key='mcq-3', ans=1, conf='high', src=[TXT],
         exp="In the Root Tantra's first chapter, the mountain Vindhya (རི་བོ་འབིགས་བྱེད) to the south of the city grows the hot-potency medicines - pomegranate (སེ་འབྲུ), black pepper, long pepper, plumbago - which cure cold diseases. Snowy mountain = cooling medicines, Gandhamadana = arura, Malaya = the six good medicines. Option ཁ."),
    dict(key='mcq-4', ans=1, conf='medium', src=[TXT],
         exp="The chapters on the body (its formation, similes, anatomy, channels, characteristics and classification) are in the Explanatory Tantra (བཤད་རྒྱུད). All options name chapter 6, so the key is the tantra: option ཁ.",
         flaw="Check the printed chapter title against the Explanatory Tantra chapter list (body characteristics / classification)."),
    dict(key='mcq-5', ans=1, conf='high', src=[TXT],
         exp="The Explanatory Tantra describes the embryo developing week by week; the body is complete and the child is born in the 38th week (བདུན་ཕྲག་སོ་བརྒྱད). Option ཁ."),
    dict(key='mcq-6', ans=2, conf='high', src=[TXT],
         exp="The anatomy chapter counts 360 bone pieces (རུས་པའི་དུམ་བུ་སུམ་བརྒྱ་དྲུག་ཅུ) in the body. Option ག."),
    dict(key='mcq-7', ans=2, conf='low', src=[TXT],
         exp="From the navel three formation channels branch: one rising to the brain (the white channel system), the black life channel (སྲོག་རྩ་ནག་པོ) in the middle, and one going down (the red/blood side). Option ག lists white, black life-channel and red. Best guess.",
         flaw="Some teachers name the three as dbu ma, ro ma and rkyang ma, which no option prints exactly; Drungtsho to confirm."),
    dict(key='mcq-8', ans=2, conf='high', src=[TXT],
         exp="The quoted lines (moves in the throat and chest, swallowing food and drink, breathing in, spitting, sneezing, belching, clearing the mind and senses, holding the mind) describe the life-sustaining rlung, སྲོག་འཛིན་རླུང. Option ག."),
    dict(key='mcq-9', ans=1, conf='medium', src=[TXT],
         exp="A large, cool, pale body, fleshy with joints not showing, upright, bearing hunger and thirst, long life, wealth, much sleep and a gentle, patient nature are the signs of a bad kan constitution - option ཁ."),
    dict(key='mcq-10', ans=0, conf='high', src=[TXT],
         exp="The three poisons born of ignorance give the three humours: desire (འདོད་ཆགས) gives rlung, anger gives mkhris pa, delusion gives bad kan. So rlung arises from desire - option ཀ."),
    dict(key='mcq-11', ans=3, conf='medium', src=[TXT],
         exp="The quoted signs (weak digestive heat, food not digested, heavy pale body, loose limbs, much saliva, much sleep) are signs of increased bad kan. In the chapter on increase and decrease, when rlung is decreased (རླུང་ཟད) the body is weak, speech poor, memory unclear and the signs of increased bad kan appear - option ང.",
         flaw="Drungtsho to confirm the stem asks 'at the decrease of which humour' (the stem picture is clear; check the option wording)."),
    dict(key='mcq-13', ans=0, conf='low', src=[TXT],
         exp="Peacock, partridge and similar ground birds belong to the meat group of birds that scratch the ground with their claws (option ཀ), not the beak-diggers, the predators or the domestic animals. Best guess from the eight meat groups.",
         flaw="The first word of option ཀ is hard to read on the scan; Drungtsho to confirm the group name and key."),
    dict(key='mcq-14', ans=2, conf='medium', src=[TXT],
         exp="Goat meat (ར་ཤ) is heavy and cool and stirs up all three humours (ཉེས་གསུམ་སློང), though it helps syphilis-like and burn conditions. Option ག."),
    dict(key='mcq-15', ans=2, conf='high', src=[TXT],
         exp="Licorice (ཤིང་མངར), grapes (རྒུན་འབྲུམ), saffron-type sweet herbs, sugar (ཀ་ར) and molasses (བུ་རམ) are the classic sweet-taste medicines - option ག."),
    dict(key='mcq-16', ans=None, conf='low', src=[TXT],
         exp="Blood-rlung (ཁྲག་རླུང, rlung mixed with disturbed blood, close to high blood pressure) is classified in the Instructional Tantra, but the number of its divisions as the paper means it could not be confirmed. No key set.",
         flaw="Key left empty: Drungtsho to set it."),
    dict(key='mcq-17', ans=0, conf='low', src=[TXT],
         exp="Heart fever is a heat disease: the urine is red-yellow with sediment (ཀུ་ཡ) and much vapour - option ཀ. Best guess from the general signs of hot urine.",
         flaw="The heart-fever chapter may give a specific urine sign; Drungtsho to confirm."),
    dict(key='mcq-18', ans=3, conf='low', src=[TXT],
         exp="Mild enema ('jam rtsi) and the strong enema (niruha) of the Last Tantra act on the large intestine: they draw disease of the intestines downward and out - option ང. Best guess.",
         flaw="The mild-enema chapter could not be checked (same gap as noted in the 2026-12-01 answer round). Drungtsho must confirm."),
    dict(key='mcq-19', ans=0, conf='low', src=[TXT],
         exp="Remaining heat of a hot disease is let out with bloodletting (གཏར) - option ཀ; moxa is for cold, compresses and baths are gentle therapies. Best guess.",
         flaw="Baths (ལུམས) are also used for leftover heat in the joints; Drungtsho to confirm."),
    dict(key='mcq-20', ans=None, conf='low', src=[TXT],
         exp="Asks how many external-therapy types are used to bring out mixed hot-cold disease; the number the paper wants (3, 4, 5 or 6) could not be confirmed (the Root Tantra counts gentle and rough therapies differently in different teachings). No key set.",
         flaw="Key left empty: Drungtsho to set it."),
    dict(key='mcq-21', ans=None, conf='low', src=[TXT],
         exp="Asks which decoction clears liver fever (options: a three-ingredient decoction, Marpo 4 decoction, Dragzhun 5 decoction, a five-ingredient decoction). The decoction chapter list was not available. No key set.",
         flaw="Key left empty: Drungtsho to set it."),
    dict(key='mcq-22', ans=None, conf='low', src=[TXT],
         exp="Asks how many decoctions there are (options 54, 65, 55, 61). The count in the decoction chapter could not be confirmed. No key set.",
         flaw="Key left empty: Drungtsho to set it."),
    dict(key='mcq-23', ans=None, conf='low', src=[TXT],
         exp="Asks how many kinds of pacifying medicine (ཞི་བྱེད་སྨན) there are; the Root Tantra lists ten forms (decoction, powder, pill, paste, medicated butter, ash, concentrate, medicinal wine, precious and herbal compounds), which is not an option (4-7). The grouping the paper uses could not be found. No key set.",
         flaw="Key left empty: Drungtsho to set it."),
    dict(key='mcq-24', ans=2, conf='medium', src=[TXT],
         exp="The pulse chapter of the Last Tantra has 13 topics; the seasonal pulse (four outer seasons with the five inner organs and five elements) is the 7th - option ག.",
         flaw="Topic numbering differs a little between teachers; Drungtsho to confirm."),
    dict(key='mcq-25', ans=3, conf='medium', src=[TXT],
         exp="The spring equinox (day and night equal) falls on the 15th of the middle spring month (དཔྱིད་ཟླ་འབྲིང་པོ) - option ང."),
    dict(key='mcq-26', ans=None, conf='low', src=[TXT],
         exp="Asks how many divisions there are in examining disease or health of a person who cannot be seen (options 5-8). Could not be confirmed. No key set.",
         flaw="Key left empty: Drungtsho to set it."),
    dict(key='mcq-27', ans=None, conf='low', src=[TXT],
         exp="Asks the two ingredients of the 'Ruta 2' decoction (costus with one of ba sha ka, arura, ma nu or ba ru) used for black-blood bleeding and colic. Could not be confirmed. No key set.",
         flaw="Key left empty: Drungtsho to set it."),
    dict(key='mcq-28', ans=2, conf='medium', src=[TXT],
         exp="In the five evacuation therapies, oil therapy (སྣུམ་འཚོས) is the preliminary that softens and loosens the disease before purging - option ག (for purgation)."),
    dict(key='mcq-29', ans=2, conf='low', src=[TXT],
         exp="Among diseases where purgation is not suitable the text lists piles (གཞང་འབྲུམ) together with weak digestive heat and the very weak - option ག. Best guess.",
         flaw="Drungtsho to confirm against the purgation chapter's list."),
    dict(key='mcq-30', ans=None, conf='low', src=[TXT],
         exp="Asks which mild purgative compound can be given even in unsuitable seasons, to the weak and to travellers. The compound named in the text (options: two Dedpon compounds, Durjed 7, Durjed Chog-phel) could not be confirmed. No key set.",
         flaw="Key left empty: Drungtsho to set it."),
    # ---------------- short answers (5 marks) ----------------
    dict(key='saq-1', conf='low', src=[TXT, RUBIN],
         model="Explanatory Tantra, chapter 31 (the physician): the six causes / qualities of a doctor are (1) intelligence - broad, steady and sharp understanding of the texts; (2) a kind mind - compassion and the wish to help all patients equally; (3) keeping the six commitments (to teacher, texts, fellow doctors, patients, medicines and instruments); (4) skill and care in body and speech (gentle, clean, honest conduct); (5) diligence in the work (study, preparing medicine, never neglecting a patient); (6) good human conduct (worldly wisdom, polite speech, fairness).",
         kp=kp(('intelligence + kind mind', 1), ('six commitments', 1), ('skilful conduct of body and speech', 1), ('diligence in the work', 1), ('good human conduct', 1)),
         flaw="Order and wording of the six as taught at KGUMSB to be confirmed by the Drungtsho."),
    dict(key='saq-2', conf='medium', src=[TXT, DDC],
         model="Mineral pitch (བྲག་ཞུན) has five kinds, named after the metal of the rock it seeps from: (1) gold (གསེར) mineral pitch, (2) silver (དངུལ), (3) copper (ཟངས), (4) iron (ལྕགས), (5) lead (ཞ་ནག). Iron mineral pitch is the commonly used one; they treat stomach, liver and kidney heat and are good for long life.",
         kp=kp(('gold', 1), ('silver', 1), ('copper', 1), ('iron', 1), ('lead', 1))),
    dict(key='saq-3', conf='low', src=[TXT, DDC],
         model="In the Root Tantra's first chapter the Medicine Buddha sat in the centre of the palace in the medicine city Tanaduk, surrounded by four retinues: gods, sages, non-Buddhists and Buddhists (inner retinue). The inner (Buddhist) retinue was led by Arya Ananda (ཀུན་དགའ་བོ) and included the great bodhisattvas Manjushri, Avalokiteshvara and Vajrapani with the other Buddhist disciples. Write each member with one line on who they are.",
         kp=kp(('the four retinues named', 1), ('inner retinue led by Ananda', 1), ('Manjushri', 1), ('Avalokiteshvara', 1), ('Vajrapani', 1)),
         flaw="The exact list and number of the inner retinue in the Root Tantra could not be checked on the web; Drungtsho must confirm or replace."),
    dict(key='saq-4', conf='low', src=[TXT],
         model="Not determined. The question asks, from the formulary 'sman sbyor ... bum bzang', the names of the three diseases helped by the compound printed as 'ཕང་དགུ་པ' (reading uncertain) and its benefits. Neither the compound nor its indications could be confirmed. Drungtsho: write the three diseases (3 marks) and the benefits (2 marks).",
         kp=kp(('first disease named', 1), ('second disease named', 1), ('third disease named', 1), ('benefits explained', 2)),
         flaw="Answer NOT written: compound name and formulary could not be identified. Drungtsho must write it."),
    # ---------------- Case I: Arura, king of medicines (5 x 10) ----------------
    dict(key=f'{G1}-1', conf='medium', src=[PASSAGE1, TXT],
         model="Origin: as the reading says, arura arose from the nectar (བདུད་རྩི) of the gods - drops of nectar fell on the earth - and grows on the mountain of medicines; by the Medicine Buddha's supreme intention and the true words of the medicine goddess's prayer it became the king of medicines, able to cure all diseases. It grows naturally in many places in Bhutan. Need: it treats all three humours and combined diseases, so it is the main ingredient of most compounds. Kinds: five - (1) victorious (རྣམ་པར་རྒྱལ་བ), (2) fearless ('jigs med), (3) nectar (bdud rtsi), (4) increasing ('phel byed), (5) drying (skem byed); each is described by its shape, colour and use (the victorious one is the best, the others for flesh, bone, skin and wounds).",
         kp=kp(('origin from the gods\' nectar / Medicine Buddha and goddess\'s prayer', 3), ('why it is needed: cures all humours', 2), ('five kinds named', 4), ('each kind described', 1)),
         flaw="The Explanatory Tantra also lists eight kinds (adding yellow, black and others); Drungtsho to confirm the expected number."),
    dict(key=f'{G1}-2', conf='high', src=[PASSAGE1, TXT],
         model="Arura has the six tastes (except salty it has five clearly; the reading says six), eight potencies, three post-digestive tastes and seventeen qualities. Six tastes: sweet (mngar), sour (skyur), salty (lan tshwa), bitter (kha), hot/pungent (tsha), astringent (bska). Three post-digestive tastes: sweet (for sweet and salty), sour (for sour), bitter (for bitter, hot and astringent). Sweet, sour and salty calm rlung; bitter, sweet and astringent calm bile; hot, sour and salty calm bad kan. The 8 potencies are heavy, oily, cool, blunt, light, rough, hot, sharp; the 17 qualities are the soft, heavy, warm ... set that opposes the twenty qualities of the humours.",
         kp=kp(('six tastes named', 4), ('three post-digestive tastes named', 3), ('what each taste / post-digestive taste does', 3))),
    dict(key=f'{G1}-3', conf='low', src=[PASSAGE1],
         model="From the reading: mother Kuntu Zangmo (ཡུམ་ཀུན་ཏུ་བཟང་མོ), for the benefit of beings, gave her command/blessing that medicines should grow; from her body arose the victorious arura, and the medicine goddess Yid-'phrog-ma, who emanated as one of the seven medicine goddesses, made the aspiration prayer. Her prayer, in short: 'By the compassion of the lama and the Three Jewels, by my pure intention and the truth of cause and effect, may the prayer be fulfilled: may the five kinds of arura grow, having the six tastes, eight potencies, three post-digestive tastes and seventeen qualities, and may they clear the three humours and the 404 diseases.'",
         kp=kp(('purpose: benefit of all beings / cure disease', 3), ('who prayed: medicine goddess Yid-\'phrog-ma', 2), ('content of the prayer: five kinds, tastes, potencies, qualities', 3), ('cure of the three humours and 404 diseases', 2)),
         flaw="Read from the picture of the reading at screen resolution; the Drungtsho should compare names and the prayer with the printed passage."),
    dict(key=f'{G1}-4', conf='low', src=[PASSAGE1, TXT],
         model="The goddess's prayer asks that arura grow on the medicine mountain (spos ngad ldan, the fragrant mountain to the north) and that five kinds of arura grow on a single tree: victorious, fearless, nectar, increasing and drying. Its parts treat different diseases: root - bone diseases, trunk - flesh, branches - channels/vessels, bark - skin, leaves - hollow organs, flowers - sense organs, fruit - solid organs (heart, lungs, liver etc.). The reading adds that arura of these kinds grows in many parts of Bhutan, a land blessed by Guru Rinpoche.",
         kp=kp(('mountain where it grows', 2), ('five kinds on one tree named', 5), ('parts of the tree and the diseases they treat', 3)),
         flaw="The exact wording of this question is long and partly unclear on the scan; Drungtsho to check what is asked."),
    dict(key=f'{G1}-5', conf='high', src=[TXT],
         model="The 404 diseases (བཞི་བརྒྱ་རྩ་བཞི) are grouped in two common ways. By cause: 101 diseases from past karma (need dharma practice and medicine), 101 diseases of this life (life-span diseases, cured with treatment), 101 diseases caused by spirits (need rituals), 101 superficial/sudden diseases (pass even without treatment, or with simple diet and behaviour). By humour: 101 rlung, 101 bile, 101 bad kan and 101 combined diseases. Arura, with all its tastes, potencies and qualities, treats diseases of all these groups.",
         kp=kp(('four groups of 101 by cause named', 4), ('what each group needs / means', 2), ('grouping by humour (rlung, bile, bad kan, combined)', 3), ('link to arura curing all', 1))),
    # ---------------- Case II: the seven medicinal sisters ('zil pa' medicines) (5 x 10) ----------------
    dict(key=f'{G2}-1', conf='low', src=[PASSAGE2],
         model="From the reading: in the degenerate age, when beings suffer many new diseases, through the compassion and blessing of the Buddhas (the protectors of the three families) for the beings of the six realms, the seven medicinal sisters of incense (སྤོས) arose as goddesses in the high alpine slate-meadow medicine valleys on the slopes of the snow mountains, from the two streams named in the reading; they are herbs that grow among the rocks and meadows of the high mountains of Bhutan and Tibet.",
         kp=kp(('arose for beings in the degenerate age', 3), ('from the Buddhas\' / deities\' blessing and compassion', 3), ('where: alpine snow-mountain meadows and rocks', 4)),
         flaw="Answer read from the picture of the reading; the exact source named in the passage (the 'two streams', the deity's palace) must be checked by the Drungtsho against the printed text."),
    dict(key=f'{G2}-2', conf='medium', src=[PASSAGE2, DDC],
         model="The reading explains the name: 'spong ri' (སྤོང་རི) - this medicine grows on rocky mountains (shining like gold on the rock face); 'zil pa' (ཟིལ་པ, dew) - its leaves are always covered with silvery dew. So the name tells where it grows and how it looks.",
         kp=kp(('meaning of the first part: grows on rocky mountain', 5), ('meaning of zil pa: leaves covered with dew', 5)),
         flaw="First syllable read as སྤོང (the question prints སྤོང་རིལ / སྤོང་རི); Drungtsho to confirm the spelling and meaning."),
    dict(key=f'{G2}-3', conf='medium', src=[PASSAGE2],
         model="The seven 'zil pa' sisters named in the reading: (1) སྤོང་རི་ཟིལ་པ (spong ri zil pa), (2) སེང་གེ་ཟིལ་པ (seng ge zil pa), (3) གཡུ་འབྲུག་ཟིལ་པ (turquoise-dragon zil pa), (4) གནམ་ལྕགས་ཟིལ་པ (sky-iron zil pa), (5) རྩི་དམར་ཟིལ་པ (rtsi dmar zil pa), (6) སྤོ་སྤྲིན་ཟིལ་པ (incense-cloud zil pa), (7) སྨྲ་བཟང་ཟིལ་པ (smra bzang zil pa). The reading also lists the seven incense goddesses by their herb names (ཟླ་ཟིལ, སྤོང་ཟིལ, གང་གཱ་ཆུང, ཧོང་ལེན, ཏིག་ཏ, བོང་དཀར, སྤང་རྩི་དོ).",
         kp=kp(('names 1-2', 3), ('names 3-4', 3), ('names 5-7', 4)),
         flaw="Names copied from the picture at screen resolution: check (5) རྩི་དམར vs ཆུ་དམར, (7) སྨྲ་བཟང vs སྨ་བཟང, and ཟླ་ཟིལ / ཏིག་ཏ in the herb list."),
    dict(key=f'{G2}-4', conf='low', src=[PASSAGE2],
         model="From the reading: when the Dharma King (Trisong Deutsen) honoured the doctors and asked for a medicine for the many diseases of the degenerate age, Guru Rinpoche was pleased and said: all diseases of the human body are included in hot and cold, and all antidote medicines are included in cool and warm; the essence of all cool medicines is the nectar called spong ri zil pa, gathered in seven medicines. He hid this teaching as a treasure for future beings and pointed out the places where they grow - the high rocky snow mountains and slate meadows (the reading names the sacred places) - and the number of the sisters, seven.",
         kp=kp(('the king\'s request', 2), ('Guru\'s teaching: all disease hot/cold, all medicine cool/warm', 3), ('essence of cool medicines = seven zil pa medicines', 3), ('places and number given', 2)),
         flaw="The question asks for the places and a number given by Guru Rinpoche; these were not readable with certainty on the scan. Drungtsho must check against the printed passage."),
    dict(key=f'{G2}-5', conf='low', src=[PASSAGE2],
         model="The reading's verse on the first sister (ཟླ་ཟིལ / lha zil) gives her 'father' and 'mother' as the places that bear her (the divine snow meadow and the slate rock where she grows), describes her golden lotus-like leaves and five-coloured flowers, and her use: a cool medicine that clears bile and fever, especially heat in the liver and gall-bladder, with the other sisters used for lung heat, poisoning, infectious fever and wounds. Write the father's and mother's names as given in the verse and her qualities in full.",
         kp=kp(('father\'s name as in the verse', 3), ('mother\'s name as in the verse', 3), ('description and medical use of the sister', 4)),
         flaw="Answer NOT reliable: the verse naming the father and mother could not be read with certainty. Drungtsho must write the names from the passage."),
]

# stems from the SQL (placeholders), for matching after loading
sql = open(f'{S}/tm.sql').read()
stems = re.findall(r"values \('ME', '(?:mcq|short_answer|passage)', '((?:[^']|'')*)'", sql)
by_key = {}
for st in stems:
    m = re.match(r'BCSE 2016, དྲི་བ་ (\d+) -', st)
    if m:
        by_key[f'mcq-{m.group(1)}'] = st
        continue
    m = re.match(r'BCSE 2016, short answer question (\d+) ', st)
    if m:
        by_key[f'saq-{m.group(1)}'] = st
        continue
    m = re.match(r'BCSE 2016, Case (I+), question (\d+) ', st)
    by_key[f"me-technical-3-tradmed2016-case{len(m.group(1))}-{m.group(2)}"] = st
assert len(by_key) == len(A) == 43, (len(by_key), len(A))
for a in A:
    a['stem_start'] = by_key[a['key']][:40]
    if 'kp' in a:
        assert sum(p['marks'] for p in a['kp']) == (5 if a['key'].startswith('saq') else 10), a['key']
    else:
        assert a['ans'] in (None, 0, 1, 2, 3), a['key']
assert len({a['stem_start'] for a in A}) == len(A), 'stem_start not unique'
json.dump(A, open(OUT, 'w'), ensure_ascii=False, indent=1)
print(len(A), 'answers ->', OUT)
print('confidence:', Counter(a['conf'] for a in A))
print('MCQ null keys:', [a['key'] for a in A if a['key'].startswith('mcq') and a['ans'] is None])
