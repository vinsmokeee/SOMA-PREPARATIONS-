"""ME General Paper III (Bhutan: socio-political institutions; socio-economic development since 1961), BCSE 2018 -
real paper (PDF sent by the founder; 4 pages, text layer intact, no graphs or tables; exam held 7 October 2018; 3 hours
+ 15 minutes reading). Joins the 2025 bank (pattern from me_general3_2025.py, ADDS_TO_PAPER).
Layout: the 2018 paper offered 5 questions in Part A (any 2) and 7 in Part B (any 3), 20 marks each, as 2019-2022 did;
the second part was misprinted "PART A" and is loaded as Part B. Marks are as printed, including the half marks
(A3 2.5 + 17.5; A5 7.5 + 12.5), which the builder supports - so no marks were changed.
Repeats (left out; the newer live question keeps the appearance):
('me-general-3', 'b) Article 2 (The Institution of Monarchy), clause 1 of the Constitution%', 2018, 'General Paper III 2018 Part A Q1 b)')
('me-general-3', "Hydropower is the mainstay of Bhutan's economy and has been driving growth%", 2018, 'General Paper III 2018 Part B Q1 b)')
('me-general-3', "Since 1961, Bhutan's development has been progressive, with commendable%", 2018, 'General Paper III 2018 Part B Q6')
('me-general-3', 'According to the National Statistics Bureau, the population of Bhutan will continue%a) What are the possible causes%', 2018, 'General Paper III 2018 Part B Q7')
  - A1 b) (Article 2(1): role and importance of Monarchy in a democratic setting) = BCSE 2021 A b) (same clause, same ask;
    also close to BCSE 2020 A b)). A new part b) of the same kind takes its place (the Third King's reforms).
  - B1 b) (should Bhutan focus too much on hydropower?) = BCSE 2022 B (pros and cons of being too dependent on
    hydropower). A new part b) takes its place (two other jewels of the economy).
  - B6 (major developmental challenges today) = BCSE 2022 B (pressing challenges that could derail development).
  - B7 (TFR 2.5 -> 1.7: reasons for falling population growth, effect on the economy, what government should do) =
    BCSE 2025 B (NSB projection: causes of falling fertility, effects, policies); also BCSE 2024 B (fertility 6.6 -> 2.0).
Replaced by new parts of the same kind (marked in the question's issues): A1 b), B1 b) - see above.
Kept as their own questions (different ask): A4 (Duar War and Treaty of Sinchula; BCSE 2019 A5 asks about all six
British missions); A5 (decentralisation milestones and 12th FYP fiscal decentralisation; BCSE 2016 A3 quotes the same
Article 22(1) but asks the structure and importance of local government); B2 (debt-to-GDP and the debt policy; BCSE 2019
B5 asks about the 35% non-hydro cap, BCSE 2024 about external debt).
Dated stems kept, as history that can still be answered: A5 (draft 12th FYP), B3 (BBIN MVA - still not ratified by
Bhutan: National Council rejected it in 2016; in 2017 Bhutan consented to its entry into force among the other three
without obligation to itself), B4 (interim budget of the 2018 election year).
Flagged for the editor: A2 (Lhanangpa's dates and Do Ngon Dzong differ between sources), A3 (SMART expansion as
reported from the Royal Address).
Sources: The Bhutanese, His Majesty's Address to the 12th Convocation of RUB https://thebhutanese.bt/his-majestys-address-to-the-12th-convocation-of-the-royal-university-of-bhutan/ ;
Treasury of Lives, Nyo Gyelwa Lhanangpa https://treasuryoflives.org/biographies/view/Nyo-Gyelwa-Lhanangpa-Sanggye-Rinchen/2789 ;
MFA press release on BBIN MVA https://www.mfa.gov.bt/press-release-260/ ; BBS "NC does not ratify BBIN" https://www.bbs.bt/nc-does-not-ratify-bbin ;
12th FYP guideline (LG capital share 30% -> 50%) https://policy.asiapacificenergy.org/sites/default/files/12th%20Five%20Year%20Plan%20%282018-2023%29%20Guideline%20%28EN%29_0.pdf ;
MoF Budget Report 2018-19 https://www.mof.gov.bt/wp-content/uploads/2018/06/br2018-19.pdf ; ADB on the FY2019 interim budget https://data.adb.org/media/4191/download ;
EDP 2016 (five jewels) https://leap.unep.org/en/countries/bt/national-legislation/economic-development-policy-edp-2016 ;
BBS, RMA priority sector lending guidelines https://www.bbs.bt/central-bank-frames-priority-sector-lending-guidelines ;
Wikipedia, Jigme Wangchuck https://en.wikipedia.org/wiki/Jigme_Wangchuck ; Local Government Act 2009 https://en.wikipedia.org/wiki/Local_Government_Act_of_Bhutan_2009 .
Model answers and marking guides were written by Claude: please check before publishing.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_general3_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]
A, B = "long_answer", "analytical"

BATCH = "ME Paper III (General): BCSE 2018, batch 2"
GROUP_TAG = "2018b2"
PAPER = "me-general-3"
SUBJECT = "bhutan-institutions-development"
ADDS_TO_PAPER = True
SOURCE = {"title": "BCSE 2018 Main Examination, General category, Paper III", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}

Q = [
dict(key="A1", real=True, type=A, topic="Monarchy: the Second and Third Kings",
 issues=["Part b) is new: the real b) (Article 2(1), role and importance of Monarchy in a democratic setting) was left out as a repeat of BCSE 2021 Part A b). Sources: Wikipedia, Jigme Wangchuck https://en.wikipedia.org/wiki/Jigme_Wangchuck ; Wikipedia, Jigme Dorji Wangchuck https://en.wikipedia.org/wiki/Jigme_Dorji_Wangchuck"],
 stem="""a) Jigme Namgyal, "The Architect of United Bhutan" created an alternative power center in the mid-19th century. It largely determined the political course of Bhutan. His son Gongsar Ugyen Wangchuck, "The Founder of Monarchy" established Hereditary Monarchy. This marked the beginning of a glorious era in the history of Bhutan. "The Consolidator" Jigme Wangchuck took charge of a fragile Kingdom which was just about 20 years old and consolidated it in full measure. In this regard, elaborate on the contributions of Jigme Wangchuck with specific reference to Jigme Wangchuck as "The Consolidator." (10 marks)

b) His Majesty the Third Druk Gyalpo Jigme Dorji Wangchuck (reigned 1952-1972) is remembered as the "Father of Modern Bhutan". Discuss the major political, social and economic reforms of his reign and explain how they prepared Bhutan for planned development and its place in the world. (10 marks)""",
 key_points=[("a) Context: took over in 1926 a young monarchy, regional power-holders (penlops, dzongpons) still strong; task was to secure the throne and central authority", 2),
             ("a) Consolidation: brought dzongs, monasteries and regional administrations under royal control; reorganised administration and revenue/ taxation; strengthened the monastic body under royal patronage; peace and stability through his reign (1926-1952)", 5),
             ("a) External: kept good relations with British India and Tibet; signed the 1949 Indo-Bhutan Treaty with independent India (non-interference in internal affairs, return of Dewangiri); prepared ground for his son's modernisation", 3),
             ("b) Political: Tshogdu (National Assembly) 1953, Royal Advisory Council (Lodoe Tshogde) 1965, Council of Ministers 1968, High Court 1968, powers shared with the people's representatives", 4),
             ("b) Social and legal: abolition of serfdom/ slavery, land reforms and ceiling, Thrimzhung Chhenmo (supreme law), modern schools and hospitals", 3),
             ("b) Economic and external: end of isolation, First Five Year Plan 1961 with Indian aid, roads (Phuentsholing-Thimphu), Colombo Plan 1962, UPU 1969, UN 1971", 3)],
 model="""a) Jigme Wangchuck succeeded his father in 1926, when the hereditary monarchy was only about twenty years old. Many regional power-holders - penlops, dzongpons and powerful families - still had their own interests, and the new throne needed to be made secure.
As "The Consolidator", he: (1) brought the dzongs, district administrations and monasteries increasingly under royal control, so that power flowed from the centre; (2) reorganised the administration and the system of revenue and taxes paid in kind and labour, making it more orderly and lighter for the people; (3) supported the Zhung Dratshang and religious institutions, which strengthened the unity of religion and state under the King; (4) kept the country peaceful and stable for more than a quarter of a century, with no civil war of the kind that had troubled Bhutan before 1907.
Externally he maintained cordial relations with British India and Tibet, and after India's independence he signed the Indo-Bhutan Treaty of 1949, under which India agreed not to interfere in Bhutan's internal affairs and returned Dewangiri. By the time of his death in 1952 the monarchy was firmly established, and his son could begin modernisation.

b) The Third King, Jigme Dorji Wangchuck, opened Bhutan to the modern world.
Political reforms: he established the National Assembly (Tshogdu) in 1953, giving the people's representatives a voice in law-making; created the Royal Advisory Council (1965) and the Council of Ministers (1968); and set up the High Court (1968), separating justice from administration. He even gave the Assembly power to remove the King by a vote of no confidence.
Social and legal reforms: he abolished serfdom and freed bonded people, gave them land, set land ceilings, reduced taxes, and introduced the Thrimzhung Chhenmo (the supreme law). Modern schools, hospitals and a national currency system began.
Economic and external reforms: he ended Bhutan's isolation and launched the First Five Year Plan in 1961 with Indian assistance, building the first motor roads (Phuentsholing-Thimphu), schools and health services. Bhutan joined the Colombo Plan (1962), the Universal Postal Union (1969) and the United Nations (1971).
These reforms created the institutions, infrastructure and international standing on which planned development and Bhutan's sovereignty rest today."""),

dict(key="A2", real=True, type=A, topic="History: Lhanangpa and the Lhapa school",
 issues=["FLAG: sources differ on dates - Nyo Gyalwa Lhanangpa (1164-1224) is said to have come to Bhutan in 1194 and to have built Do Ngon Dzong in 1216 (Treasury of Lives https://treasuryoflives.org/biographies/view/Nyo-Gyelwa-Lhanangpa-Sanggye-Rinchen/2789 ; Wikipedia Drikung Kagyu https://en.wikipedia.org/wiki/Drikung_Kagyu). Editor to confirm against Bhutanese history texts."],
 stem="""Of the many imminent Buddhist masters that sought refuge in the Paro valley beginning 12th century, the earliest to do so was Gyalwa Lhanangpa from the Lhapa school. Discuss the religious and political significance of the visit of Gyalwa Lhanangpa and the Lhapa school (20 marks)""",
 key_points=[("Who: Nyo Gyalwa Lhanangpa (1164-1224), disciple of Jigten Gonpo (Drikung Kagyu); founder of the Lhapa (Lhanang) Kagyu; came to western Bhutan about the end of the 12th century", 3),
             ("Religious significance: one of the first organised Buddhist schools in Paro and Thimphu; temples, patrons and religious estates; opened western Bhutan to Tibetan masters who followed (Phajo, Nenyingpa and others)", 6),
             ("Political significance: the Lhapa gained control of land, people and revenue in Paro/ Thimphu; built Do Ngon Dzong (forerunner of Tashichho Dzong) - early idea of the dzong as a seat of religious and political power", 5),
             ("Later history: rivalry with Phajo Drugom Zhigpo and the Drukpa who displaced them; Lhapa later joined the opposition (five lamas) against Zhabdrung and were expelled - prepared ground for Drukpa unification", 4),
             ("Conclusion/ assessment of legacy", 2)],
 model="""Gyalwa Lhanangpa (Nyo Gyalwa Lhanangpa, 1164-1224) was a disciple of Jigten Gonpo, founder of the Drikung Kagyu, and founded the Lhapa (Lhanang) branch of the Kagyu. Near the end of the 12th century he travelled south to western Bhutan and settled in the Paro valley, which made him the earliest of the Tibetan masters who sought refuge and followers there.

Religious significance:
1. The Lhapa school was one of the first organised Buddhist traditions in western Bhutan. Its lamas built temples and retreat places, gathered patrons and ordained followers, so Buddhism became an institution rather than the work of individual wandering teachers.
2. The Lhapa opened the way for later schools - the Drukpa under Phajo Drugom Zhigpo, the Nenyingpa and others - whose competition shaped the religious map of western Bhutan.
3. Religious estates and patron families created links between valleys and with Tibet.

Political significance:
1. The Lhapa gained authority over land, people and revenue in Paro and Thimphu, combining religious and worldly power - an early form of religious rule.
2. Lhanangpa is credited with building Do Ngon Dzong in Thimphu (early 13th century), on the site later used for Tashichho Dzong; it is often called one of the first dzongs, showing the dzong as a fortress and seat of power.
3. Their power led to conflict: when Phajo Drugom Zhigpo arrived in the 13th century, the Lhapa opposed him, and the Drukpa gradually displaced them through spiritual prestige and marriage alliances.
4. Centuries later the remaining Lhapa joined the five lamas (Lam Kha Nga) who opposed Zhabdrung Ngawang Namgyel; their defeat and expulsion removed a rival and helped the Drukpa unify the country.

In short, the Lhapa's arrival began the institutional history of Buddhism and religious rule in western Bhutan, and their rivalry with the Drukpa shaped the path to unification under Zhabdrung."""),

dict(key="A3", real=True, type=A, topic="Values: a SMART nation",
 issues=["FLAG: SMART as reported from the Royal Address to the 12th Convocation of the Royal University of Bhutan: Sincerity, Mindfulness, Astuteness, Resilience and Timelessness (The Bhutanese https://thebhutanese.bt/his-majestys-address-to-the-12th-convocation-of-the-royal-university-of-bhutan/). The page could not be opened directly here; editor to confirm the wording."],
 stem="""In the Royal Address at the 12th Convocation of the Royal University of Bhutan His Majesty King Jigme Khesar Namgyel Wangchuck said: "Bhutan has always been a SMART Nation. That is why we must continue to build SMART institutions, and that is why it is imperative that our people remain SMART......We must remember that these qualities will help us navigate the 21st century and build an even better place..."
a) What does the acronym SMART represent? (2.5 marks)
b) Illustrate the essence of SMART by drawing inspiration from Bhutanese anecdotes that can be emulated by all of us. (17.5 marks)""",
 key_points=[("a) Sincerity, Mindfulness, Astuteness, Resilience, Timelessness (0.5 each)", 2.5),
             ("b) Sincerity: example such as the Kings' selfless service, kidu, the Fourth King leading troops in 2003, honest service of civil servants", 3.5),
             ("b) Mindfulness: example such as GNH policy, environmental conservation (60% forest cover in the Constitution), Driglam Namzha and care in speech and action", 3.5),
             ("b) Astuteness: example such as Bhutan keeping its independence through wise diplomacy (treaties of 1910, 1949, UN membership 1971), careful opening to tourism (high value, low volume)", 3.5),
             ("b) Resilience: example such as defeating invasions under Zhabdrung, rebuilding after the 2009 earthquake and 2011 storm, De-suung service during COVID-19", 3.5),
             ("b) Timelessness: example such as dzongs, values of tha damtshig and ley jumdrey, Zhabdrung's institutions still serving; how we can emulate them; conclusion", 3.5)],
 model="""a) SMART stands for Sincerity, Mindfulness, Astuteness, Resilience and Timelessness.

b) The essence of SMART can be seen in Bhutan's own history and people.
Sincerity: our Kings have served the nation with complete sincerity - the Fourth King personally led the operation in 2003 to remove militants from Bhutanese soil, and His Majesty the King walks to remote villages to grant land and other kidu. Sincere civil servants who serve without expecting reward follow this example.
Mindfulness: Bhutan has been mindful of the long-term effects of its choices. The Constitution requires at least 60 percent forest cover for all time, and GNH asks every policy to consider wellbeing, culture and the environment, not only income. In daily life Driglam Namzha teaches care in speech, dress and conduct.
Astuteness: a small country between two giants, Bhutan kept its independence through wise diplomacy - the treaties of 1910 and 1949, membership of the United Nations in 1971, and a careful 'high value, low volume' approach to tourism, so it opened to the world without losing itself.
Resilience: under Zhabdrung, Bhutan repeatedly defeated larger Tibetan forces; in recent times communities rebuilt after the 2009 earthquake and 2011 windstorm, and Desuups and frontline workers kept the country safe during COVID-19.
Timelessness: institutions and values that have lasted for centuries - dzongs that still house the monastic body and administration, tha damtshig and ley jumdrey, and the bond of Tsawa Sum - show that what is built on sound values does not age.
How we can emulate them: by being honest in our work, thinking of consequences before we act, learning and adapting with wisdom, not giving up in difficulty, and building institutions and habits that will serve future generations."""),

dict(key="A4", real=True, type=A, topic="History: the Duar War and the Treaty of Sinchula",
 issues=["Sources: Wikipedia, Duar War https://en.wikipedia.org/wiki/Duar_War ; Wikipedia, Treaty of Sinchula https://en.wikipedia.org/wiki/Treaty_of_Sinchula . Close to BCSE 2019 A5 (all six British missions) but asks about the Duar War and the treaty, so kept."],
 stem="""Ashley Eden visited Bhutan in 1864 to resolve problems arising from a long series of "depredations" committed by the Bhutanese in the Duars and to negotiate a treaty which could regularize future relations. Discuss the circumstances that led to the Duar war and bring out some of the salient features of the treaty signed in the aftermath of the war between Bhutan and British India. (20 marks)""",
 key_points=[("Background: the duars (gateways) as fertile lowlands held by Bhutan; British annexation of the Assam duars (1841) for a small annual payment; border raids and counter-claims", 4),
             ("Internal strife in Bhutan (rivalry among penlops and dzongpons, civil war of the 1860s) - no single authority to negotiate", 3),
             ("Eden mission 1864: harsh reception at Punakha, forced to sign an agreement returning the Assam duars; British rejected it and declared war (November 1864)", 4),
             ("War 1864-65: British took the duars; Bhutanese resistance (e.g. Dewangiri, under Jigme Namgyel); ended by treaty", 2),
             ("Treaty of Sinchula (11 November 1865): Bhutan ceded the Bengal and Assam duars and Dewangiri; British annual allowance of up to Rs 50,000; extradition of criminals, free trade, British arbitration of disputes with Cooch Behar and Sikkim; perpetual peace", 5),
             ("Significance: loss of fertile land, but Bhutan's independence kept; basis for later treaties (1910, 1949)", 2)],
 model="""Circumstances leading to the Duar War:
1. The duars - the eighteen 'gateways' of fertile lowland along the plains of Bengal and Assam - had long been held by Bhutan and were an important source of revenue. As the British East India Company expanded in Assam and Bengal, the two sides came into constant contact.
2. In 1841 the British annexed the Assam duars, paying Bhutan an annual compensation. Disputes over land, revenue and the return of runaway subjects continued, and the British accused Bhutanese officials of raids, kidnapping and looting ('depredations'), while Bhutan complained of British encroachment.
3. Bhutan was weakened by internal strife: the penlops and dzongpons competed for power, and in the early 1860s civil war broke out, so there was no single authority with whom the British could settle matters.
4. In 1864 the British sent Ashley Eden to Punakha to demand redress and a treaty. He was treated with great discourtesy and forced to sign an agreement returning the Assam duars to Bhutan. On his return the British repudiated it and, in November 1864, declared war.

The war (1864-65): British forces occupied the duars. Bhutanese forces resisted and recaptured Dewangiri for a time under the Trongsa Penlop Jigme Namgyel, but the British returned with reinforcements and Bhutan agreed to negotiate.

Salient features of the Treaty of Sinchula (11 November 1865):
- Perpetual peace and friendship between the British Government and Bhutan.
- Bhutan ceded the Bengal and Assam duars and the territory of Dewangiri to the British.
- In return the British agreed to pay Bhutan an annual allowance not exceeding Rs 50,000 (raised to Rs 1,00,000 by the Treaty of Punakha, 1910).
- Both sides agreed to surrender criminals who fled across the border.
- Free trade between the two territories without duties.
- Disputes between Bhutan and Cooch Behar or Sikkim were to be referred to the British for arbitration.
- British subjects held in Bhutan were to be released.

Significance: Bhutan lost its most fertile land and became dependent on the subsidy, but it was never colonised; relations were placed on a treaty footing, which later led to the Treaty of Punakha (1910) and the 1949 treaty with independent India."""),

dict(key="A5", real=True, type=A, topic="Decentralisation and local government",
 issues=["Sources: parliament.bt (DYT 1981, GYT 1991) https://parliament.bt/uploads/topics/17151441236223.pdf ; Local Government Act 2009 https://en.wikipedia.org/wiki/Local_Government_Act_of_Bhutan_2009 ; 12th FYP guideline (LG capital share from 30% to 50%) https://policy.asiapacificenergy.org/sites/default/files/12th%20Five%20Year%20Plan%20%282018-2023%29%20Guideline%20%28EN%29_0.pdf . Stem refers to the draft 12th FYP (2018-2023) - kept as history."],
 stem="""Article 22, clause 1 of the Constitution of the Kingdom of Bhutan states: "Power and authority shall be decentralized and devolved to Elected Local Governments to facilitate the direct participation of the people in the development and management of their own social, economic and environmental well-being." Accordingly, the draft 12th Five Year Plan aims to further strengthen decentralization by increasing the capital share of the Local Government to 50% with the aspiration to take us to His Majesty's vision of a democratic and responsible society.
a) Narrate the key milestones in the history of decentralization envisioned by His Majesty the Fourth King. (7.5 marks)
b) Discuss the two benefits and two challenges of the major fiscal decentralization that is planned to happen in the 12th Five Year Plan. (12.5 marks)""",
 key_points=[("a) Dzongkhag Yargay Tshogdu (DYT) 1981 and Gewog Yargay Tshogchung (GYT) 1991 - planning and decisions at dzongkhag and gewog level", 3),
             ("a) 1998: executive powers devolved to an elected Council of Ministers; DYT and GYT Chathrims 2002 (more powers to local bodies)", 2),
             ("a) Constitution 2008 (Article 22), Local Government Act 2009, first LG elections 2011; annual capital grants to LGs", 2.5),
             ("b) Benefit 1: plans match local needs and priorities, faster decisions and delivery, greater people's participation and ownership", 3),
             ("b) Benefit 2: accountability of local leaders, balanced regional development, capacity built in LGs", 3),
             ("b) Challenge 1: limited capacity of LGs in planning, procurement, engineering and financial management; risk of poor quality and delays", 3.5),
             ("b) Challenge 2: risk of misuse/ corruption and elite capture, weak monitoring, coordination with central agencies, small fragmented projects; suggestions (training, audit, clear guidelines)", 3)],
 model="""a) Key milestones in decentralisation under His Majesty the Fourth King:
1. 1981: Dzongkhag Yargay Tshogdu (district development committees) were established in all dzongkhags, letting people's representatives plan and decide development activities in their districts.
2. 1991: Gewog Yargay Tshogchung (block development committees) were set up, bringing planning down to the gewog level.
3. 1998: His Majesty devolved full executive powers to an elected Council of Ministers, transferring authority from the Throne to elected representatives.
4. 2002: the DYT and GYT Chathrims gave these bodies more legal powers, and gups came to be elected directly.
5. The process culminated in the Constitution of 2008 (Article 22), the Local Government Act 2009 and the first local government elections in 2011, together with annual capital grants given to local governments.

b) The 12th Five Year Plan raised the local governments' share of the capital budget from about 30 percent in the 11th Plan to 50 percent.
Benefits:
1. Development that matches local needs: gewogs and dzongkhags know their own priorities - farm roads, irrigation, water supply - and can decide and act quickly, increasing people's participation and ownership.
2. Accountability and balance: elected local leaders answer directly to voters for how money is spent, and resources reach every gewog, supporting balanced regional development and building LG capacity.
Challenges:
1. Capacity: many local governments lack engineers, planners, procurement and finance staff, so a large budget may lead to delays, poor quality work and unspent funds.
2. Misuse and weak oversight: more money at local level raises the risk of corruption, favouritism and many small scattered projects; coordination with central agencies and monitoring may be weak.
These can be addressed through training, deploying technical staff, clear guidelines, audits and social accountability (public notice boards, community monitoring)."""),

dict(key="B1", real=True, type=B, topic="Economy: the five jewels",
 issues=["Part b) is new: the real b) (should Bhutan focus too much on hydropower?) was left out as a repeat of BCSE 2022 Part B (pros and cons of dependence on hydropower). Source for the five jewels: Economic Development Policy 2016 https://leap.unep.org/en/countries/bt/national-legislation/economic-development-policy-edp-2016"],
 stem="""Hydropower is one of the jewels of the Bhutanese economy and it has been driving the economic growth since the commissioning of Chhukha Hydropower project in 1986. Over the years, growth trends show that commissioning of hydropower projects is followed with spikes in GDP growth, indicating the predominant role of hydropower in the economy.

a) Name FIVE jewels of the economy? (5 marks)
b) Choose any TWO jewels other than hydropower. For each, discuss its potential to diversify Bhutan's economy and create jobs, and the main constraints that hold it back. (15 marks)""",
 key_points=[("a) Hydropower, Agriculture, Tourism, Cottage and Small Industries (CSI), Mining (1 each)", 5),
             ("b) Jewel 1 potential: e.g. agriculture - employment for many rural people, food self-sufficiency, organic/ niche exports, agro-processing; or tourism - foreign exchange, jobs in services, links to crafts and farms", 4),
             ("b) Jewel 1 constraints: e.g. small fragmented land, wildlife damage, labour shortage, market access; or seasonality, concentration in the west, high costs", 3.5),
             ("b) Jewel 2 potential: e.g. CSI - entrepreneurship, local jobs, import substitution; or mining - minerals (dolomite, gypsum, coal), revenue, industry", 4),
             ("b) Jewel 2 constraints: e.g. finance, skills, small market for CSIs; environment, community impacts, governance and fair sharing for mining", 3.5)],
 model="""a) The five jewels of the economy identified in the Economic Development Policy are: (1) Hydropower, (2) Agriculture, (3) Tourism, (4) Cottage and Small Industries (CSI), and (5) Mining.

b) Two jewels other than hydropower:
1. Agriculture
Potential: agriculture still employs the largest share of the workforce, especially in rural areas. Commercial farming, irrigation and mechanisation can raise incomes and reduce food imports; organic and niche products (red rice, cordyceps, mushrooms, cardamom, oranges, apples) and agro-processing can earn exports and create rural jobs, slowing rural-urban migration.
Constraints: small and scattered landholdings on steep slopes, human-wildlife conflict, shortage of farm labour as young people migrate, limited irrigation, weak market access and high transport costs, and climate risks. Remedies include farm roads and irrigation, crop insurance, cooperatives, cold storage and better links to markets.

2. Cottage and Small Industries
Potential: CSIs make up the great majority of businesses. They create local jobs, use local materials and skills (textiles, handicrafts, food processing, furniture, services), replace imports, spread development to all dzongkhags and build a culture of entrepreneurship among youth and women.
Constraints: limited access to finance and collateral, a small domestic market, lack of skills and technology, high input and transport costs, and complex regulation. Support such as priority sector lending, the CSI Development Bank, business incubation, skills training and simpler licensing can help.

Developing these jewels alongside hydropower will make the economy broader, create more jobs and reduce vulnerability to shocks in a single sector."""),

dict(key="B2", real=True, type=B, topic="Public debt",
 issues=["Close to BCSE 2019 B5 (debt-to-GDP and the 35% non-hydro cap) and BCSE 2024 B (external debt), but asks about the debt policy and the implications of a high ratio, so kept. The 115% figure is the stem's 2018 figure."],
 stem="""According to RMA's Report as cited by Kuensel in its 30th August issue, the country's debt to GDP ratio is reported to have touched 115%. What do you understand by debt to GDP ratio? Discuss some characteristic of the country's debt policy and highlight the possible implication of high debt to GDP ratio to the country. (20 marks)""",
 key_points=[("Meaning: total (public) debt as a percentage of GDP; shows the debt burden relative to the size of the economy and ability to repay", 4),
             ("Bhutan's debt: mostly external, mostly hydropower loans (largely from India), self-liquidating through electricity exports", 3),
             ("Characteristics of the debt policy (Public Debt Policy 2016): borrow for productive purposes, prefer grants and concessional loans, non-hydro debt capped (35% of GDP) and debt-service limits, debt sustainability analysis, Ministry of Finance as manager, transparency", 6),
             ("Implications of a high ratio: repayment burden on revenue and reserves, less room for social spending, risk of debt distress if projects are delayed/ cost overruns (e.g. Punatsangchhu), exchange-rate risk, credit rating, burden on future generations", 5),
             ("Conclusion: ratio high but largely hydropower-backed; prudent management", 2)],
 model="""The debt-to-GDP ratio is a country's total debt - here public debt - expressed as a percentage of its Gross Domestic Product. It compares what the country owes with what it produces in a year, and so indicates its ability to repay without harming growth. A ratio of 115 percent means that public debt was larger than one year's total output.

Bhutan's debt is unusual: most of it is external, and the largest part consists of loans for hydropower projects, mainly from the Government of India. These loans are expected to be 'self-liquidating', repaid from the sale of electricity to India once the projects are commissioned.

Characteristics of the debt policy (Public Debt Policy 2016):
1. Borrowing only for productive purposes and development priorities, not for consumption.
2. Preference for grants, then concessional loans with low interest and long maturity.
3. Limits for non-hydropower debt (35 percent of GDP) and for the burden of debt service, so that budget-financed debt stays sustainable.
4. Regular debt sustainability analysis and risk assessment.
5. The Ministry of Finance manages public debt centrally, with reporting to Parliament for transparency.

Possible implications of a high debt-to-GDP ratio:
1. Debt servicing takes a large share of revenue and foreign reserves, leaving less for health, education and infrastructure.
2. If hydropower projects are delayed or face cost overruns (as with Punatsangchhu I and II), repayments may start before revenue flows, creating stress.
3. Exchange-rate risk on loans in foreign currencies and pressure on Indian rupee reserves.
4. A high ratio may raise borrowing costs and affect credit ratings and confidence.
5. Future generations bear the burden if borrowing is not productive.
Conclusion: Bhutan's ratio looks alarming, but most debt is backed by hydropower income. The country must still manage it prudently - completing projects on time, limiting non-hydro borrowing, raising domestic revenue and diversifying the economy."""),

dict(key="B3", real=True, type=B, topic="Regional cooperation: BBIN MVA",
 issues=["Status checked: Bhutan has not ratified the BBIN MVA; the National Council rejected it in 2016 and in 2017 Bhutan consented to its entry into force among Bangladesh, India and Nepal without obligation to Bhutan (MFA https://www.mfa.gov.bt/press-release-260/ ; BBS https://www.bbs.bt/nc-does-not-ratify-bbin)."],
 stem="""Realizing the importance of regional cooperation for development, Bhutan became a member of South Asian Association for Regional Cooperation and Bay of Bengal Initiative for Multi-Sectoral Technical and Economic Cooperation. Bhutan also signed the Bangladesh, Bhutan, India, and Nepal Motor Vehicle Agreement (BBIN MVA), but, it has not yet ratified the agreement.
a) What is the rationale behind the signing of BBIN MVA? (5 marks)
b) In your opinion, should Bhutan ratify BBIN MVA and why? (15 marks)""",
 key_points=[("a) Signed 2015 (Thimphu) to allow passenger, personal and cargo vehicles to move across the four countries; seamless connectivity, cheaper and faster trade and transit, tourism, people-to-people links, access to ports for landlocked Bhutan", 5),
             ("b) Arguments for ratifying: trade and transit (Bangladesh ports, markets), lower transport costs, tourism, regional integration and goodwill, Bhutanese transporters gain access", 5),
             ("b) Arguments against: heavy traffic of foreign vehicles, pollution and road damage, environmental and carbon-neutral commitments, competition to Bhutanese truckers, security, revenue and capacity issues; National Council rejected it (2016); 2017 consent for others to proceed", 6),
             ("b) Own reasoned position (e.g. ratify later with safeguards: quotas, permits, environmental fees) and conclusion", 4)],
 model="""a) The BBIN Motor Vehicles Agreement was signed in Thimphu in June 2015 to regulate passenger, personal and cargo vehicle traffic among Bangladesh, Bhutan, India and Nepal. Its rationale is seamless sub-regional connectivity: vehicles could cross borders without trans-shipment, cutting transport time and cost, boosting trade, transit and tourism, and strengthening people-to-people ties. For landlocked Bhutan it promised easier access to Bangladesh's markets and ports.

b) Arguments for ratifying:
1. Trade and transit: Bhutanese trucks could carry exports (boulders, ferro-alloys, fruit) directly to Bangladesh and its ports, lowering costs.
2. Tourism and travel: easier movement of tourists and Bhutanese travellers.
3. Regional integration and goodwill with neighbours, supporting Bhutan's foreign policy.
4. Bhutanese transport operators could also gain business.
Arguments against:
1. Volume: Bhutan's small road network could be crowded by large numbers of foreign trucks and buses from big neighbours.
2. Environment: more vehicles mean pollution, road damage and a threat to Bhutan's carbon-neutral commitment.
3. Economy: Bhutanese truckers could lose out to cheaper foreign operators; revenue from fees may not cover the cost of road maintenance.
4. Security and capacity to regulate vehicles, drivers and goods.
For these reasons the National Council rejected the agreement in 2016, and in 2017 Bhutan allowed it to enter into force among the other three countries without any obligation to itself.
My view: Bhutan should not ratify it in its present form, but should remain open. It could join later once safeguards are agreed - limits on the number of vehicles, permits for specific routes and entry points, environmental fees, and protection for Bhutanese operators - so that it gains the benefits of connectivity without harming its environment and economy."""),

dict(key="B4", real=True, type=B, topic="Fiscal policy: the 2018 interim budget",
 issues=["Kept as history (2018 election year). Facts: the 2018-19 budget passed before the election covered current expenditure for the year and capital expenditure only for spill-over and critical activities; the new government revised it and approved the 12th FYP. Sources: MoF Budget Report 2018-19 https://www.mof.gov.bt/wp-content/uploads/2018/06/br2018-19.pdf ; ADB https://data.adb.org/media/4191/download"],
 stem="""The National Assembly limited the capital budget of Fiscal Year 2018-19 to on-going and critical activities only. Discuss the rationale and economic cost of such a decision. (20 marks)""",
 key_points=[("Context: 2018 was an election year and the end of the 11th FYP; interim budget - full current budget, capital budget only for spill-over and critical activities", 4),
             ("Rationale: respect the mandate of the incoming government; let it set priorities and approve the 12th FYP; avoid election-year spending; fiscal discipline and continuity of essential services", 6),
             ("Economic cost: fall in capital spending, slowdown in construction and related businesses, lower GDP growth, delays in projects and services, unemployment for workers/ contractors, idle capacity", 7),
             ("Assessment: cost temporary and acceptable for democratic accountability; suggestions (quick approval by new government, planning ahead)", 3)],
 model="""Context: 2018 was an election year in Bhutan and also the last year of the 11th Five Year Plan. Following established practice, the outgoing government had Parliament pass an interim budget for FY 2018-19: the current budget (salaries, operations) for the whole year, but capital expenditure only for ongoing (spill-over) and critical activities. The new government, formed in November 2018, was to revise the budget and approve the 12th Five Year Plan.

Rationale:
1. Democratic mandate: an outgoing government should not commit large sums to new projects that the next government, chosen by the people, may not want. The new government needs room to fund its pledges and priorities.
2. Plan transition: the 12th FYP had not yet been approved, so new activities could not be properly planned and budgeted.
3. Avoiding election-year spending: limiting new projects prevents spending that could be seen as influencing voters.
4. Fiscal discipline and continuity: essential services and ongoing works continue, while new commitments wait.

Economic cost:
1. Capital expenditure fell sharply (the ADB estimated FY2019 capital spending at about half of the previous year), and government spending is a major driver of Bhutan's economy.
2. The construction sector and related businesses - contractors, suppliers of materials, transport - lost work, and many workers faced reduced employment.
3. GDP growth slowed, and lower activity reduced tax revenue.
4. New schools, roads, health facilities and other services were delayed, so citizens waited longer for benefits.
5. A rush of spending later in the year may lower quality.

Assessment: the decision had a real short-term economic cost, but it protected democratic accountability and orderly planning. The cost can be reduced if the new government approves its budget and plan quickly and if ministries prepare projects in advance so that work can start as soon as funds are released."""),

dict(key="B5", real=True, type=B, topic="Finance: priority sector lending",
 issues=["Sources: BBS, Central bank frames priority sector lending guidelines https://www.bbs.bt/central-bank-frames-priority-sector-lending-guidelines ; The Bhutanese, PSL guideline launched https://thebhutanese.bt/psl-guideline-launched/"],
 stem="""What do you understand by the term 'priority sector lending' or PSL. Discuss possible priority sector areas in the country and the likely effects of good priority sector lending to our economy. (20 marks)""",
 key_points=[("Meaning: directing a share of bank credit, often at preferential rates, to sectors important for national development but under-served by normal lending; in Bhutan RMA PSL guidelines (after the 2016 National Day Royal Address), lending targets and rate ceilings, PSL Council", 5),
             ("Priority sectors: agriculture and livestock, agro-processing, cottage and small industries (manufacturing/ production and services), rural enterprises, import substitution and export products, possibly tourism services and IT", 6),
             ("Good effects: jobs and self-employment (youth), rural incomes, diversification away from hydropower and imports, import substitution and rupee/ foreign exchange savings, balanced regional development, financial inclusion", 6),
             ("Conditions/ risks: proper appraisal to avoid bad loans, support with skills and markets, monitoring; conclusion", 3)],
 model="""Priority sector lending (PSL) means directing a portion of bank and financial institution credit, often at lower interest rates and easier terms, to sectors that are important for national development but do not get enough credit under normal commercial lending. In Bhutan, following His Majesty's Royal Address on the 109th National Day (2016), the Royal Monetary Authority framed PSL guidelines that set lending targets and preferential rate ceilings for loans to agricultural and non-agricultural cottage and small industries, monitored by a Priority Sector Lending Council.

Possible priority sectors:
1. Agriculture and livestock - commercial farming, dairy, poultry, piggery, fisheries, horticulture.
2. Agro-processing and food products - adding value to local produce.
3. Cottage and small manufacturing - furniture, textiles, handicrafts, construction materials.
4. Small service businesses - repair workshops, rural tourism services such as farm stays, transport, IT services.
5. Import-substituting and export-oriented products.

Likely effects of good PSL on the economy:
1. Employment: credit lets young people and rural residents start enterprises, creating self-employment and jobs.
2. Rural development: higher farm and rural incomes reduce poverty and slow rural-urban migration.
3. Economic diversification: growth spreads beyond hydropower and construction to agriculture and small industry.
4. Import substitution and foreign exchange: local production of food and goods reduces imports and pressure on rupee and dollar reserves.
5. Balanced regional development and financial inclusion of people who had little access to banks.
6. Better use of credit: lending shifts away from housing, vehicles and trade towards productive sectors.
Conditions: PSL works only if loans are carefully appraised and supported by skills training, technology, insurance and market access; otherwise it can create bad loans. With good design and monitoring, PSL can be a powerful tool for a self-reliant economy."""),
]
