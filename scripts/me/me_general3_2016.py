"""ME General Paper III (Bhutan: socio-political institutions; socio-economic development since 1961), BCSE 2016 -
real paper (PDF sent by the founder; 5 pages, text layer intact, no graphs or tables; exam held 2 October 2016; 3 hours
+ 15 minutes reading). Joins the 2025 bank (pattern from me_general3_2025.py, ADDS_TO_PAPER).
Layout: the 2016 paper called its parts "Part I" and "Part II" and offered 5 questions (any 2) and 7 questions (any 3),
20 marks each; loaded as Part A and Part B as in 2025. Marks are as printed. Re-layout: Part A Q3 was printed as
a) 6 + b) i. 6 + b) ii. 8; the sub-parts b) i./ii. are loaded as parts b) and c) (same marks), and the Article 22(1)
quotation is kept in part b).
Repeats (left out; the newer live question keeps the appearance):
('me-general-3', 'a) Father Cacella wrote: "He was the King and at the same time the Chief Lama", combining%', 2016, 'General Paper III 2016 Part A Q2 b)')
('me-general-3', 'Globally, the most popular yardstick for development is Gross Domestic Product%', 2016, 'General Paper III 2016 Part B Q1 b)')
('me-general-3', 'Small and Medium Enterprises (SMEs) have a huge potential%', 2016, 'General Paper III 2016 Part B Q3')
  - A2 b) (Zhabdrung's challenges in forming the Choesi Nyiden and its powers and functions) = BCSE 2022 A a)
    (Zhabdrung as architect of the political system and his dual system; also close to BCSE 2019 A3 a)). A new part
    b) of the same kind takes its place (the Tibetan invasions under Zhabdrung).
  - B1 b) (should GNH take precedence over GDP?) = BCSE 2020 B (pros and cons of GNH as the yardstick of development).
    A new part b) takes its place (the changing roles of the State and the private sector).
  - B3 (significance and challenges of SMEs, with solutions) = BCSE 2020 B (challenges of SMEs and ways to address them).
Replaced by new parts of the same kind (marked in the question's issues):
  - A2 b), B1 b): repeats, see above.
  - B2 a) "Examine critically the various facets of the Economic Development Policy (EDP) of the Kingdom of Bhutan
    2010" - out of date: the EDP 2010 was replaced by the revised EDP adopted in 2016 (FDI Network/ ESCAP note
    https://escap-artnet-p.azurewebsites.net/sites/default/files/fdi/meeting-documents/2018-12/Investment%20Policy%20Changes%20%28Bhutan%29%20-%207th%20FDI%20Network-Nov%202017.pdf ;
    UNEP LEAP, EDP 2016 https://leap.unep.org/en/countries/bt/national-legislation/economic-development-policy-edp-2016)
    -> new a) on what FDI is and its benefits and risks, which leads into the real b) on FDI bottlenecks.
Kept as their own questions (different ask): A1 (Guru Rinpoche's legacy; BCSE 2021 A asks about Bhutan as a beyul);
A3 a) (Article 3(2): Druk Gyalpo as protector of all religions; BCSE 2024 A b) is Article 2(2), upholder of the
Chhoe-sid); A3 b)-c) (local government structure and importance; BCSE 2018 A5 quotes the same Article 22(1) but asks
milestones and fiscal decentralisation); A4 b) (ley judrey and tha damtshig under modernisation; BCSE 2024 A asks about
social cohesion and community vitality); B4 a) (where the jobs will come from; BCSE 2019/2022/2024 youth unemployment
items ask reasons, implications and interventions).
Dated stems kept, as history that can still be answered: A5 (birth of the Gyalsey, 5 February 2016), B6 (the 2016 draft
Social Protection Policy - the model answer says what exists today without claiming the policy was adopted), B7
(suicide figures as quoted from Kuensel and WHO).
Flagged for the editor: A2 (Phajo's dates and the years of the Tibetan invasions differ between sources).
Sources: Wikipedia, Phajo Drugom Zhigpo https://en.wikipedia.org/wiki/Phajo_Drugom_Zhigpo ; Military history of
Bhutan https://en.wikipedia.org/wiki/Military_history_of_Bhutan ; Battle of Five Lamas https://en.wikipedia.org/wiki/Second_Battle_of_Simtokha_Dzong ;
VOA, Bhutan celebrates royal baby by planting 108,000 trees https://www.voanews.com/a/bhutan-celebrates-royal-baby-by-planting-108000-trees/3240095.html ;
Local Government Act 2009 https://en.wikipedia.org/wiki/Local_Government_Act_of_Bhutan_2009 ; ISSA country profile Bhutan
https://www.issa.int/sites/default/files/documents/2025-10/Bhutan.pdf ; Business Bhutan, NPPF Bill to be tabled in 2027
https://businessbhutan.bt/na-speaker-directs-finance-ministry-to-table-nppf-bill-in-2027-summer-session/ ; UN, SDGs
https://sdgs.un.org/goals .
Model answers and marking guides were written by Claude: please check before publishing.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_general3_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]
A, B = "long_answer", "analytical"

BATCH = "ME Paper III (General): BCSE 2016, batch 2"
GROUP_TAG = "2016b2"
PAPER = "me-general-3"
SUBJECT = "bhutan-institutions-development"
ADDS_TO_PAPER = True
SOURCE = {"title": "BCSE 2016 Main Examination, General category, Paper III", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}

Q = [
dict(key="A1", real=True, type=A, topic="History: Guru Rinpoche's legacy",
 stem="""Guru Rinpoche, also known as Padmasambhava, is a great historical and religious figure in Bhutan embodying almost all of the country's religious, cultural and historical traditions. This year - the Fire Male Monkey Year 2016 (trelo) - is the Birth Year (thrung lo) of Guru Rinpoche and is celebrated with many propitious events to honour Guru Rinpoche and his legacy.
Critically evaluate how Guru Rinpoche's legacy contributed towards shaping cultural identity and the spiritual life of the people of Bhutan. (20 marks)""",
 key_points=[("Who and when: 8th-century tantric master; came to Bumthang at the invitation of the Sindhu Raja (Sendha Gyab), subdued local spirits, healed the king - Kurjey; visits to Paro Taktsang, Singye Dzong and other sites", 4),
             ("Spiritual life: spread of Vajrayana/ Nyingma Buddhism; sacred sites and pilgrimage; terma hidden for later tertons (Pema Lingpa, Dorji Lingpa); prayers (Vajra Guru mantra), rituals and devotion", 6),
             ("Cultural identity: tshechus on the tenth day honour him; mask dances (Guru Tshengye), thongdrels; art, architecture and place names; values of compassion and non-violence; Bhutan as a beyul", 6),
             ("Critical evaluation: legends and history mixed, sources late; but his legacy unites Bhutanese across regions and schools; relevance today", 4)],
 model="""Guru Rinpoche (Padmasambhava), the 8th-century tantric master from Oddiyana, is regarded as the 'second Buddha' in the Himalayas. According to tradition he came to Bumthang at the invitation of the Sindhu Raja (Sendha Gyab), whose life force had been seized by a local deity. Guru Rinpoche subdued the deity, restored the king's health and left his body imprint at Kurjey. He also meditated at Paro Taktsang, Singye Dzong in Lhuentse and many other places.

Contribution to spiritual life:
1. He firmly established Vajrayana Buddhism in Bhutan and converted local spirits into protectors of the Dharma, blending older beliefs into Buddhism.
2. The sites he blessed became centres of pilgrimage and practice; Taktsang and Kurjey remain among the holiest places in the country.
3. He concealed treasures (terma) to be revealed later; Bhutanese tertons such as Pema Lingpa and Dorji Lingpa revealed them, renewing teachings for later generations and founding lineages still practised today.
4. Prayers to him, especially the Vajra Guru mantra, and rituals in his honour are part of daily religious life in homes and lhakhangs.

Contribution to cultural identity:
1. Tshechus are held on the tenth day of the month to commemorate his deeds; their mask dances, including the Guru Tshengye (eight manifestations), and the display of great thongdrels gather whole communities.
2. Art, sculpture, architecture and place names across the country recall him, making the landscape itself a sacred geography.
3. His teachings of compassion, discipline and respect for all beings underpin values that shape Bhutanese conduct and care for nature.
4. The belief that Bhutan is a sacred hidden land (beyul) blessed by him gives the nation a shared identity across regions and schools.

Critical evaluation: much of what we know comes from later biographies and terma literature in which history and legend are mixed, and some accounts are hard to verify. Yet the historical question matters less than the living legacy: Guru Rinpoche is honoured by all Buddhist schools in Bhutan, and his legacy unites the people, sustains festivals and pilgrimage, and gives Bhutan its identity as a land of the Dharma. Celebrating his birth year in 2016 shows that this legacy remains strong."""),

dict(key="A2", real=True, type=A, topic="History: Phajo and the Zhabdrung era",
 issues=["Part b) is new: the real b) (Zhabdrung's challenges in forming the Zhung Choesi Nyiden, its powers and functions) was left out as a repeat of BCSE 2022 Part A a).",
         "FLAG: Phajo's dates vary between sources (1184-1251 or 1208-1276; arrival in Bhutan 1222 or 1224), and the years of the Tibetan invasions under Zhabdrung differ (1629/1631, 1634, 1639, 1644, 1648-49). Sources: Wikipedia, Phajo Drugom Zhigpo https://en.wikipedia.org/wiki/Phajo_Drugom_Zhigpo ; Military history of Bhutan https://en.wikipedia.org/wiki/Military_history_of_Bhutan ; Second Battle of Simtokha Dzong https://en.wikipedia.org/wiki/Second_Battle_of_Simtokha_Dzong"],
 stem="""a) In Bhutanese history, Phajo Drukgom Zhigpo is deeply revered as a pioneering and dynamic Drukpa leader. His life and deeds are intimately linked with the initial spread of the Drukpa Kagyud tradition in Bhutan. Discuss how Phajo Drukgom Zhigpo used his position as religious leader to establish influence and authority in western Bhutan, which subsequently had widespread implications for the formation of a unified country. (10 marks)

b) During his rule, Zhabdrung Ngawang Namgyel's young state had to defend itself against repeated invasions from Tibet. Discuss how these invasions were repelled and explain how the victories helped to unify and strengthen the new Drukpa state. (10 marks)""",
 key_points=[("a) Phajo: Drukpa master from Ralung sent south in the 13th century following a prophecy; settled in Thimphu (Tango, Dodedrak area); won over or defeated rivals such as the Lhapa through spiritual prestige", 3),
             ("a) Building influence: married a local woman (Sonam Peldon), his sons and daughter settled in different valleys; patron families/ choeje lines; monasteries and estates - network of Drukpa followers", 4),
             ("a) Implications: western Bhutan became Drukpa; his descendants invited and supported Zhabdrung in 1616, providing the base for unification", 3),
             ("b) The invasions: Tsang Desi forces (around 1629-1639, Battle of the Five Lamas 1634 at Simtokha with local allies) and Mongol-Tibetan forces of the Ganden Phodrang (1640s, e.g. 1644, 1648-49) - all repelled", 4),
             ("b) How repelled: dzongs as fortresses (Simtokha, Punakha, Paro), local militia, knowledge of terrain, leadership and religious authority of Zhabdrung", 3),
             ("b) Results: rivals (Lam Kha Nga) defeated, Zhabdrung's authority accepted, national identity apart from Tibet, captured relics/ armour displayed; consolidation of the dual system", 3)],
 model="""a) Phajo Drugom Zhigpo, a Drukpa master trained in Ralung, came to western Bhutan in the 13th century following a prophecy that he would spread the Drukpa teachings in the south. He settled in the Thimphu valley, meditating at places such as Tango and Dodedrak.
How he built influence: the Lhapa school already held power in Paro and Thimphu, and Phajo overcame its lamas through his spiritual prestige and, according to tradition, contests of power, so that patrons turned to him. He married a local woman, Khandro Sonam Peldon, and their sons and daughter were placed in different valleys of western Bhutan, where they founded family lines (choeje) and religious estates loyal to the Drukpa. Monasteries and patrons created a network of followers.
Implications: western Bhutan became a Drukpa stronghold. Phajo's descendants and the families he founded later welcomed Zhabdrung Ngawang Namgyel in 1616 and supported him, giving him the base from which he unified the country.

b) Zhabdrung's arrival in 1616 angered the ruler of Tsang (the Tsang Desi), who claimed authority over the Drukpa. Tsang forces invaded several times in the 1620s and 1630s; in 1634, in the Battle of the Five Lamas around Simtokha, the Tibetan army allied with local rival lamas (Lam Kha Nga) was defeated. After the Ganden Phodrang government came to power in Tibet with Mongol support, joint Mongol-Tibetan armies invaded in the 1640s (notably 1644 and again in 1648-49) and were also repelled.
How the invasions were repelled: Zhabdrung built dzongs such as Simtokha, Punakha and Paro Rinpung as fortresses; local militia fought on home terrain, using narrow valleys and passes; and Zhabdrung's spiritual authority inspired loyalty.
How the victories helped: rival lamas and local lords who sided with Tibet were defeated, so Zhabdrung's authority was accepted throughout western Bhutan; the people developed a shared identity distinct from Tibet; captured armour and weapons were kept in dzongs as symbols of victory; and the dual system of government, the monastic body and the dzong administration were consolidated. The wars therefore helped turn scattered valleys into one Drukpa state."""),

dict(key="A3", real=True, type=A, topic="Constitution: religion and local government",
 issues=["Re-layout: printed as a) 6 + b) i. 6 + b) ii. 8; loaded as parts a), b) and c) with the same marks."],
 stem="""a) Clause 2 of the Article 3 of the constitution of Bhutan states, "The Druk Gyalpo is the protector of all religions of Bhutan". In your opinion, what could be the possible rationale behind this clause? Please explain. (6 marks)

b) Clause 1 of the Article 22 of the constitution of Bhutan states, "Power and authority shall be decentralized and devolved to elected Local Governments to facilitate the direct participation of the people in the development and management of their own social, economic and environmental well-being." Describe the structure of various layers of Local Governments, and their powers and functions. (6 marks)

c) In your opinion, how is Local Government important for the success of democracy and development? Please discuss. (8 marks)""",
 key_points=[("a) Rationale: Bhutan has several faiths (Buddhism, Hinduism, others); the King as Head of State and symbol of unity stands for all citizens; freedom of religion (Article 7), harmony and peace; prevents discrimination and conflict", 6),
             ("b) Structure: Dzongkhag Tshogdu (district council), Gewog Tshogde (gewog council), Thromde Tshogde (municipal council); members - gups, mangmis, tshogpas, thrompons, representatives", 3),
             ("b) Powers and functions: plan and approve local development, budgets and taxes/ fees, local by-laws/ rules, oversee implementation, natural resources and environment, services such as water, roads, sanitation (LG Act 2009)", 3),
             ("c) Democracy: grassroots participation, elected leaders accountable to people, training ground for leaders, voice of communities", 4),
             ("c) Development: plans fit local needs, faster delivery and ownership, balanced regional development, efficient use of resources; challenges and conclusion", 4)],
 model="""a) Bhutan is predominantly Buddhist, but it is also home to Hindus and people of other faiths. The Druk Gyalpo, as Head of State and symbol of unity, belongs to all citizens. Making him the protector of all religions ensures that every faith is respected and protected, which supports the freedom of religion guaranteed in Article 7, prevents discrimination, and keeps religious harmony and national unity - essential for a small, diverse nation. It also reflects the traditional role of Bhutanese rulers as patrons of religion, now extended to all faiths.

b) Under the Constitution and the Local Government Act 2009, local government has three kinds of bodies:
- Dzongkhag Tshogdu (district council): made up of the gups and mangmis of all gewogs and a representative of the dzongkhag thromde; it is the highest decision-making body in the dzongkhag.
- Gewog Tshogde (gewog council): headed by the gup with the mangmi and elected tshogpas of each chiwog.
- Thromde Tshogde (municipal council): headed by an elected thrompon with elected representatives.
Powers and functions: they approve local development plans and budgets, levy local taxes and fees, frame rules and regulations, oversee the implementation of development activities, manage local natural resources and the environment, and provide services such as water supply, farm roads, sanitation and waste management.

c) Importance for democracy: local government lets people take part directly in decisions about their own communities; elected local leaders are close to and answerable to the people; it trains citizens and leaders in democratic practice; and it gives communities a voice in national planning.
Importance for development: local plans reflect local needs and priorities; projects are delivered faster and owned by communities, so they are maintained; resources reach every gewog, supporting balanced regional development; and local knowledge makes spending efficient.
Challenges remain - limited capacity, resources and coordination - but a strong local government is the foundation of a participatory democracy and of development that truly serves the people."""),

dict(key="A4", real=True, type=A, topic="Culture: identity and values under modernisation",
 stem="""a) His Majesty the King, our 5th Druk Gyalpo, always stresses that given Bhutan's geo-political location, we should always be mindful of the need to maintain and cultivate our distinct cultural identity. His Majesty's wise words should be in the forefront of our minds and reflected in our daily activities. In your opinion, why should Bhutan maintain its own distinct cultural identity? Please explain. (10 marks)

b) Under modernization people have been exposed to many new influences and ways of thinking from outside our traditional culture. With the trend towards urban living, society can seem more fragmented and less caring these days. Discuss how best to accommodate the good aspects of modernization while at the same time safeguarding our traditional values of ley judrey and tha damtshig which down through the years have provided the foundation for a harmonious and caring society. (10 marks)""",
 key_points=[("a) Sovereignty and security: a small country between large neighbours; distinct identity strengthens claim to separate nationhood and unity", 4),
             ("a) Social and economic reasons: unity and social cohesion, pride and belonging, GNH pillar (culture), tourism and Brand Bhutan; examples (Dzongkha, gho/ kira, Driglam Namzha, architecture, festivals)", 4),
             ("a) Danger of globalisation and cultural erosion; conclusion", 2),
             ("b) Meaning: ley judrey (cause and effect, karma) and tha damtshig (sacred commitment, loyalty, gratitude); good aspects of modernisation (education, health, technology, rights)", 3),
             ("b) Ways: family and school value education, role models, religious institutions, community activities and festivals, media and social media for positive content, laws and policies (GNH screening), volunteerism and care for elders", 5),
             ("b) Balance: adopt the useful, filter the harmful; personal commitment; conclusion", 2)],
 model="""a) Bhutan should maintain its distinct cultural identity for several reasons:
1. Sovereignty and security: Bhutan is a small country between two large neighbours. Its distinct language, dress, religion, architecture and customs show that it is a separate nation with its own history. In the past, as His Majesty reminds us, identity has been a key part of our security.
2. Unity: a shared identity - Dzongkha, the gho and kira, Driglam Namzha, the dzong and the tshechu - binds people of different regions and languages into one nation.
3. Pride and belonging: identity gives citizens confidence and a sense of belonging, which helps them resist harmful outside influences.
4. GNH and economy: preservation of culture is a pillar of GNH; Bhutan's unique culture also supports high-value tourism and 'Brand Bhutan'.
Globalisation, television, the internet and migration can erode culture quickly, so conscious effort is needed in daily life to keep it alive.

b) Ley judrey is the belief in cause and effect (karma): good actions bring good results and harmful ones bring suffering. Tha damtshig is the sacred bond of commitment, loyalty and gratitude - to parents, teachers, friends, the community and the Tsawa Sum. Together they made Bhutanese society caring and harmonious.
Modernisation brings real goods - education, health care, technology, communication and opportunities - but also individualism and less time for family and community.
How to accommodate both:
1. Families should teach values by example, spend time together and care for elders.
2. Schools should integrate value education, history and mindfulness, while teaching modern knowledge.
3. Religious institutions and community leaders can explain these values in ways young people relate to.
4. Community activities - festivals, volunteering, De-suung, neighbourhood groups in towns - rebuild bonds in urban areas.
5. Media and social media can spread positive stories and content in Dzongkha.
6. Policies screened through GNH can protect family and community life.
The aim is to take what is useful from modernisation and filter out what is harmful. If each of us practises gratitude, honesty and care for others, modern Bhutan can remain a caring society."""),

dict(key="A5", real=True, type=A, topic="Monarchy: the Gyalsey",
 issues=["Sources: VOA, Bhutan celebrates royal baby by planting 108,000 trees https://www.voanews.com/a/bhutan-celebrates-royal-baby-by-planting-108000-trees/3240095.html"],
 stem=""""The Gyalsey is not just the Prince of The King and The Gyaltsuen, but a son to all the Bhutanese people." (His Majesty the King)
The birth of Gyalsey marked the unfolding of a new era and promising future for the country and its people. Discuss the significance of the birth of the Prince His Royal Highness Gyalsey Jigme Namgyel Wangchuck to the Bhutanese people and country. (20 marks)""",
 key_points=[("Facts: born 5 February 2016 to Their Majesties; heir to the throne; born in the Fire Male Monkey year, the birth year of Guru Rinpoche - seen as auspicious", 4),
             ("Continuity of the monarchy: hereditary succession under Article 2 of the Constitution; stability and security for the nation; the Monarchy as symbol of unity", 5),
             ("Bond of Tsawa Sum: 'a son to all Bhutanese'; nationwide celebrations, prayers, 108,000 trees planted by the people; strengthens the bond between King and people", 5),
             ("Hope and future: a new generation of leadership, continuity of the vision of GNH, democracy and kidu; national pride and identity", 4),
             ("Conclusion and personal reflection", 2)],
 model="""His Royal Highness the Gyalsey Jigme Namgyel Wangchuck was born on 5 February 2016 to His Majesty King Jigme Khesar Namgyel Wangchuck and Her Majesty Gyaltsuen Jetsun Pema Wangchuck. His birth in the Fire Male Monkey year, the birth year of Guru Rinpoche, was regarded as especially auspicious.

Significance for the country:
1. Continuity of the Monarchy: under Article 2 of the Constitution the Throne passes to the eldest child of the King. The birth of an heir secures the succession of the Wangchuck dynasty, which has given Bhutan peace, stability and unity since 1907.
2. Stability and security: in a small country, a clear and secure succession gives confidence that the institution at the heart of the nation will continue, safeguarding sovereignty.
3. Symbol of unity: the Monarchy stands above politics as the symbol of the unity of the Kingdom and its people; the Gyalsey represents the next generation of that unity.

Significance for the people:
1. 'A son to all Bhutanese': His Majesty's words express the special bond between the Royal Family and the people. Across the country people offered prayers and celebrated; volunteers and households planted 108,000 trees to mark his birth, each tree carrying a prayer for his wellbeing - joining love for the Monarchy with care for the environment.
2. Strengthening the Tsawa Sum: the joy shared by the whole nation renewed the bond between King, Country and People.
3. Hope for the future: the Gyalsey's birth gave the people confidence that the vision of GNH, democracy, kidu and service to the people, carried by the Kings, will continue into a new generation.
4. National pride and identity: such national events bring people of all regions and backgrounds together.

Conclusion: the birth of the Gyalsey was not only a joyful family event but a moment of national significance, ensuring continuity, unity and hope. As citizens we can honour it by serving the nation and building a future worthy of the next generation."""),

dict(key="B1", real=True, type=B, topic="Development approach since the 1960s",
 issues=["Part b) is new: the real b) (should GNH take precedence over GDP?) was left out as a repeat of BCSE 2020 Part B (pros and cons of GNH as the yardstick of development)."],
 stem="""a) Compare the Bhutanese socio-economic development approach of the 1960s with that of the present days. (10 marks)

b) In the early decades of planned development, the State built and ran most of the economy. Explain how the roles of the State and of the private sector in Bhutan's development have changed since the 1960s, and why a strong private sector is now considered essential. (10 marks)""",
 key_points=[("a) 1960s: end of isolation, First FYP 1961 fully funded by India; basic infrastructure (roads, schools, health), centralised planning by government, subsistence economy, few institutions", 4),
             ("a) Present: GNH-guided plans (13th FYP), decentralised planning with LGs, hydropower and services economy, private sector and FDI, ICT, LDC graduation (2023), self-reliance and sustainability, climate", 4),
             ("a) Common thread and comparison (continuity of five-year planning, values; shift from aid to self-reliance)", 2),
             ("b) Earlier: State as builder, owner and employer - public works, state enterprises (trading, banking, power, transport), civil service as main job source; private sector almost absent", 3),
             ("b) Change: private sector engine of growth policy, EDP and FDI policies, privatisation/ corporatisation (DHI 2007), CSIs, PSL; State as regulator and facilitator", 4),
             ("b) Why essential: jobs for youth (civil service cannot absorb), diversification, innovation, revenue, reduced dependence on aid and hydropower", 3)],
 model="""a) Development approach in the 1960s: Bhutan ended its isolation and began planned development with the First Five Year Plan in 1961, financed entirely by the Government of India. The priority was basic infrastructure - the first motor roads (such as Phuentsholing to Thimphu), schools, hospitals and communication - in a largely subsistence farming economy. Planning was centralised in government, with few institutions and almost no private sector.
Present-day approach: development is guided by Gross National Happiness and the Five Year Plans (now the 13th FYP), balancing economic growth with culture, environment and good governance. Planning is decentralised, with local governments controlling a large share of the capital budget. The economy is driven by hydropower, services, tourism and construction; the private sector and foreign investment are encouraged; ICT and digital services are expanding; and Bhutan graduated from the LDC category in 2023 and aims at self-reliance and high income.
Comparison: the five-year planning cycle and the commitment to people's welfare continue, but the approach has moved from aid-financed basic needs to self-reliance, from central to decentralised decisions, and from growth alone to GNH-guided sustainable development.

b) Earlier role of the State: in the 1960s-1980s the State built roads and schools, owned and ran most enterprises (trading, banking, power, transport, timber), and the civil service was the main source of modern jobs. There was hardly any private sector to do these things.
How roles have changed: since the 1990s policy has called the private sector the 'engine of growth'. Many state activities were corporatised or privatised, state enterprises were placed under Druk Holding and Investments (2007), and policies on economic development, FDI, cottage and small industries and priority sector lending aim to help private firms grow. The State increasingly acts as policy-maker, regulator and facilitator rather than direct producer.
Why a strong private sector is essential: the civil service cannot absorb the thousands of young people entering the job market each year; private enterprise brings innovation and diversification beyond hydropower; it broadens the tax base for self-reliance; and it uses local resources and talent more efficiently. Without it Bhutan would remain dependent on aid, hydropower and public spending."""),

dict(key="B2", real=True, type=B, topic="Foreign direct investment",
 issues=["Part a) is new: the real a) (critically examine the Economic Development Policy 2010) was out of date - the EDP 2010 was replaced by the revised EDP adopted in 2016 (UNEP LEAP https://leap.unep.org/en/countries/bt/national-legislation/economic-development-policy-edp-2016)."],
 stem="""a) Explain what Foreign Direct Investment (FDI) is, and discuss the benefits and the risks it brings to a small economy like Bhutan. (10 marks)

b) The need for Foreign Direct Investment (FDI) was long recognized in Bhutan, given the lack of capital and expertise and the need to create employment and generate income. Critically explain why it is difficult for the country to attract the FDIs. What do you think the Royal Government should do to resolve the FDI bottlenecks? (10 marks)""",
 key_points=[("a) Meaning: investment by a foreign company/ person to own or control a business in Bhutan (joint venture or fully owned), as opposed to aid, loans or portfolio investment; examples (hotels, ICT, manufacturing)", 3),
             ("a) Benefits: capital, technology and know-how, jobs and skills, exports and foreign exchange, competition and quality, linkages with local firms, tax revenue", 4),
             ("a) Risks: profit repatriation and pressure on reserves, crowding out local firms, environmental and cultural impact, foreign control of resources", 3),
             ("b) Difficulties: small market, landlocked and high transport costs, rugged terrain, limited skilled labour, restrictive/ unclear rules and approvals, land and licensing issues, limited infrastructure, policy inconsistency, perception of a closed economy", 5),
             ("b) Solutions: clear and stable FDI policy and one-window service, easier land/ approvals, incentives (Fiscal Incentives), infrastructure (industrial parks, dry ports), skills, promotion abroad, focus on niche sectors aligned with GNH", 5)],
 model="""a) Foreign Direct Investment (FDI) is investment by a foreign company or individual to establish, buy or hold a lasting controlling interest in a business in Bhutan - for example a joint venture with a Bhutanese partner or a fully foreign-owned company in hotels, ICT, manufacturing or education. Unlike aid or loans, the investor owns the business and shares its risks.
Benefits for Bhutan: it brings capital the country lacks; transfers technology, management skills and international standards; creates jobs and trains Bhutanese workers; can increase exports and foreign exchange earnings; adds competition and better services; links local suppliers to bigger markets; and adds tax revenue.
Risks: profits and dividends sent abroad can strain foreign reserves; large foreign firms may crowd out small Bhutanese businesses; investment in sensitive sectors can harm the environment or culture; and foreign control of land and natural resources raises concerns about sovereignty. A good policy must therefore choose sectors carefully.

b) Why FDI is difficult to attract:
1. Small domestic market and low purchasing power.
2. Landlocked location, mountainous terrain and high transport and logistics costs.
3. Shortage of skilled labour and dependence on imported workers, with limits on foreign workers.
4. Rules and procedures: many approvals, unclear or changing policies, delays in licensing and difficulty in obtaining land.
5. Limited infrastructure - industrial land, reliable logistics, finance.
6. A perception abroad that Bhutan is closed and that policy may change.
What the government should do:
1. Keep a clear, stable and transparent FDI policy and offer a one-window service with time-bound approvals.
2. Make industrial land available in industrial parks and special economic zones, with ready infrastructure and dry ports.
3. Offer targeted incentives for priority sectors (ICT, agro-processing, high-end tourism, education, health, clean energy) in line with GNH.
4. Invest in skills so investors find capable Bhutanese workers.
5. Promote Bhutan actively to investors and simplify foreign exchange rules for repatriation.
These steps would turn Bhutan's strengths - stability, clean energy, low corruption, a unique brand - into an attractive investment climate."""),

dict(key="B4", real=True, type=B, topic="Employment and the SDGs",
 issues=["Sources: UN, The 17 Goals https://sdgs.un.org/goals . Part a) differs from the youth unemployment items of BCSE 2019, 2022 and 2024 (it asks where the jobs will come from), so kept."],
 stem="""a) While we flaunt Bhutan's demographic dividend, we face a huge youth unemployment problem. Where will the jobs that Bhutan desperately need come from? Explain. (10 marks)

b) The Sustainable Development Goals (SDGs), otherwise known as the Global Goals for next 15 years, build on the Millennium Development Goals (MDGs). In what ways are the SDGs different from the MDGs? Explain why the SDGs represent a remarkable opportunity for Bhutan. (10 marks)""",
 key_points=[("a) Demographic dividend: large working-age population - benefit only if there are productive jobs; civil service cannot absorb all", 2),
             ("a) Sources of jobs: private sector and CSIs, agriculture and agro-processing (commercial farming), tourism and hospitality, construction and manufacturing, ICT/ digital and creative industries, green jobs (renewable energy, forestry), self-employment and start-ups", 6),
             ("a) What is needed: skills/ TVET, finance, dignity of labour, replacing foreign workers with trained Bhutanese", 2),
             ("b) Differences: 17 goals/ 169 targets vs 8 goals; universal (all countries) vs developing countries; sustainability, inequality, climate, peace and institutions; 'leave no one behind'; made through wide consultation; financing and partnerships", 5),
             ("b) Opportunity for Bhutan: close fit with GNH and FYPs (Bhutan helped shape the agenda), environment and climate goals, recognition and partnerships, data and monitoring, finance for development", 5)],
 model="""a) A demographic dividend - a large working-age population - helps an economy grow only if young people find productive work. The civil service and state enterprises cannot absorb the thousands who enter the job market each year, so the jobs must come from elsewhere:
1. The private sector and cottage and small industries: manufacturing, agro-processing, construction materials, furniture, handicrafts and services.
2. Agriculture made modern and commercial: high-value crops, dairy, poultry, fisheries and organic niche products, with processing and marketing jobs.
3. Tourism and hospitality: guides, hotels, homestays, transport, crafts and food.
4. ICT, digital and creative industries: software, business process outsourcing, content, media and design.
5. Green jobs: renewable energy, forestry, waste management and climate-resilient infrastructure.
6. Construction and hydropower-related work now largely done by foreign workers, which trained Bhutanese can take up.
7. Self-employment and start-ups supported by credit and incubation.
To create these jobs, Bhutan needs skills and TVET matched to the market, access to finance, a better business climate and a culture that respects all kinds of work.

b) Differences between the SDGs and the MDGs:
1. Scope: the MDGs (2000-2015) had 8 goals focused mainly on poverty, health and education; the SDGs (2016-2030) have 17 goals and 169 targets covering economic, social and environmental development.
2. Universality: the MDGs applied mainly to developing countries; the SDGs apply to all countries.
3. Sustainability and new areas: the SDGs include climate action, oceans, cities, energy, inequality, decent work, peace, justice and strong institutions.
4. 'Leave no one behind': the SDGs aim to reach the poorest and most excluded.
5. Process: the SDGs were prepared through wide consultation with governments and civil society, and emphasise partnerships and financing.
Why an opportunity for Bhutan: the SDGs closely match GNH - balancing growth, social wellbeing, environment and good governance - so Bhutan can integrate them into its Five Year Plans; they give global recognition to Bhutan's approach and environmental leadership; they open partnerships and finance for climate, energy and social programmes; and they push better data and monitoring for evidence-based policy."""),

dict(key="B5", real=True, type=B, topic="Sustainable economy: organic farming, hydropower, ecotourism",
 stem="""Bhutan has undertaken three vital tasks of promoting sustainable economy for the future in the form of (1) organic farming, (2) sustainable energy production through hydropower development, and (3) sustainable ecotourism. Discuss some major challenges in achieving these tasks and suggest ways to overcome those challenges. (20 marks)""",
 key_points=[("Organic farming: challenges - lower yields, pests and diseases, small fragmented farms, labour shortage, wildlife damage, certification and markets, food self-sufficiency; ways - research, organic inputs, certification and branding, market links, farmer support", 7),
             ("Hydropower: challenges - geology and cost overruns/ delays, debt, dependence on one buyer, climate change and river flows, environmental and social impacts; ways - careful studies, mixed financing, diversified markets, small/ run-of-river and other renewables (solar, wind), basin management", 7),
             ("Ecotourism: challenges - seasonality, concentration in the west, carrying capacity and waste, leakage of benefits, skills and infrastructure, balancing numbers; ways - spread to east and south, community-based tourism, waste and quality standards, HVLV policy", 6)],
 model="""1. Organic farming
Challenges: without chemical fertilisers and pesticides, yields can fall and pests and diseases are harder to control; farms are small and on steep land; there is a shortage of farm labour as young people migrate; wild animals destroy crops; certification is costly; and markets for organic produce at a fair premium are limited. There is also tension with the goal of food self-sufficiency.
Ways to overcome: research on organic methods and seeds; local production of compost, bio-fertilisers and bio-pesticides; a national certification and brand for Bhutanese organic produce; cooperatives and market links, including exports of niche products; and protection against wildlife (electric fencing, insurance). A phased approach, beginning with suitable crops and areas, is more realistic than a sudden switch.

2. Hydropower
Challenges: difficult geology has caused delays and huge cost overruns (as at Punatsangchhu); projects are financed largely by loans, raising public debt; Bhutan depends mainly on one buyer, India; climate change may change river flows and glacial melt and increases the risk of glacial lake outburst floods; and projects affect rivers, forests and communities.
Ways to overcome: thorough geological and environmental studies before construction; strong project management; a mix of financing, including joint ventures and private investment; new markets such as Bangladesh; run-of-river design and watershed protection; and diversification into other renewables such as solar and wind.

3. Sustainable ecotourism
Challenges: most visitors come in spring and autumn and stay in the western dzongkhags; popular sites face crowding, waste and pressure on water; much tourist spending may leak to a few operators in the capital; rural areas lack infrastructure and trained people; and Bhutan must balance revenue with its 'high value, low volume' principle.
Ways to overcome: promote eastern, central and southern Bhutan and off-season festivals and trekking; build community-based tourism, homestays and local guiding so benefits reach villages; set carrying capacities, waste rules and quality standards; improve roads, domestic flights and facilities; and train young people for tourism jobs.

Together these three tasks express Bhutan's commitment to an economy that grows without destroying its environment and culture; overcoming their challenges needs research, investment, community participation and consistent policy."""),

dict(key="B6", real=True, type=B, topic="Social protection",
 issues=["Kept as history (2016 draft Social Protection Policy). The model answer does not claim the policy or a pension act was adopted. Facts checked: NPPF still runs under its 2002 rules; a dedicated NPPF Bill is to be tabled in 2027; the Private Provident Fund began in 2021 with limited uptake (Business Bhutan https://businessbhutan.bt/na-speaker-directs-finance-ministry-to-table-nppf-bill-in-2027-summer-session/ ; ISSA https://www.issa.int/sites/default/files/documents/2025-10/Bhutan.pdf)."],
 stem="""The Ministry of Labour and Human Resources has recently drafted a Social Protection Policy to promote economic security for workforce in the private sector. The draft policy proposes six social protection schemes, namely unemployment insurance, retirement scheme for the national workforce, pension schemes for the private sector, workers' compensation, disability insurance and support for older persons living in poverty.
a) In your opinion, is there the need for a social protection policy when we claim that we have a rich institution of extended family system and community vitality that serves as informal social protection mechanisms? (10 marks)
b) Among the six proposed social protection schemes, which according to you are three most important schemes and why? (10 marks)""",
 key_points=[("a) Informal protection: extended family and community support, kidu - valuable but weakening", 2),
             ("a) Why a formal policy is needed: nuclear families, urbanisation and migration, wage work in the private sector, ageing population, risks of accidents, unemployment and disability, informal support uneven; private sector workers lack pensions; makes private jobs attractive", 6),
             ("a) Balance: formal schemes complement, not replace, family and community; affordability", 2),
             ("b) Three schemes chosen with sound reasons (e.g. pension for private sector/ national workforce - old-age security, attract youth to private jobs; workers' compensation - construction and industrial accidents; support for poor elderly - most vulnerable)", 8),
             ("b) Feasibility and financing (contributions, NPPF, government) and conclusion", 2)],
 model="""a) Bhutan's extended families and close-knit communities have long protected people in old age, illness and misfortune, and His Majesty's kidu supports the most vulnerable. These are precious. However, a formal social protection policy is still needed:
1. Families are changing: young people move to towns and abroad, households become nuclear, and many elderly people in villages live alone (gungtong).
2. More people now work for wages in the private sector, where income stops with job loss, accident or old age; unlike civil servants, most private workers have had no pension.
3. The population is ageing as fertility falls and life expectancy rises.
4. Informal support is uneven - poor families cannot support their members however willing they are.
5. Security in private jobs would make them more attractive to young jobseekers who now wait for government jobs.
Formal schemes should complement, not replace, family and community care, and must be affordable and well designed.

b) Three most important schemes:
1. Pension scheme for the private sector (retirement savings for the national workforce): it gives old-age security to the growing private workforce and makes private employment attractive. Coverage of the private sector is still low today - the Private Provident Fund began only in 2021 and few workers have joined - so this remains a priority.
2. Workers' compensation: construction, hydropower, mining and industry carry high risks of injury and death; compensation protects workers and their families and encourages safety standards.
3. Support for older persons living in poverty: the poorest elderly, especially those without family support, are the most vulnerable; a basic allowance protects their dignity.
Unemployment and disability insurance are also valuable but can be introduced later as the economy and contribution base grow. Financing should combine contributions from employers and workers with government support, managed by a reliable institution such as the NPPF."""),

dict(key="B7", real=True, type=B, topic="Health: suicide prevention",
 issues=["Figures are those quoted in the stem (Kuensel, 11 September 2015; WHO 2012)."],
 stem="""The country of Gross National Happiness (GNH) is ironically turning into a country with incredibly high suicide rate. The Kuensel reported that on average, 73 suicide deaths occurred in a year in Bhutan between 2009 and 2013 (September 11, 2015). Suicide death ranked among the top six leading causes of deaths in Bhutan; it was the 15th leading cause of deaths worldwide in 2012 (WHO). Suicide deaths in Bhutan outnumbered the combined deaths due to tuberculosis, malaria and HIV, and 87% of suicide deaths occurred among the productive age groups (15 and 40 years).
a) Discuss the leading risk factors and possible social, moral and economic implications of suicide deaths in Bhutan (10 marks)
b) What crucial interventions would you suggest to prevent suicides in the Bhutanese population? (10 marks)""",
 key_points=[("a) Risk factors: mental illness (depression), alcohol and drug abuse, family and relationship problems, domestic violence, unemployment and financial stress/ debt, academic pressure, isolation and migration, stigma and limited mental health services, easy access to means", 5),
             ("a) Implications: loss of productive young lives and economic output, grief and trauma for families, orphans, social stigma, moral/ spiritual questions (Buddhist view of precious human life), contradiction with GNH image", 5),
             ("b) Interventions: national suicide prevention plan and coordination; mental health services and counsellors in schools and communities; helplines; reducing alcohol and drug abuse; gatekeeper training (teachers, monks, health workers, Desuups); reducing stigma; responsible media reporting; support for at-risk groups (unemployed, students, victims of violence); restricting means; data and research", 10)],
 model="""a) Leading risk factors:
1. Mental health problems, especially depression, often untreated.
2. Alcohol and drug abuse, which is closely linked to impulsive acts.
3. Family and relationship problems, divorce and domestic violence.
4. Unemployment, debt and financial stress.
5. Academic pressure and failure among students.
6. Social isolation from migration and weakening family and community ties.
7. Stigma about seeking help, and limited mental health services and counsellors, especially in rural areas.
Implications:
Social: families suffer lasting grief and trauma; children lose parents; communities are shaken, and stigma can isolate bereaved families.
Moral and spiritual: in Buddhist belief a precious human life is rare and should not be wasted; suicide raises deep questions about our values and care for one another, and contradicts the image of a happy GNH society.
Economic: since most deaths occur among people aged 15-40, the country loses productive workers, skills and investment in education; families lose breadwinners and may fall into poverty.

b) Crucial interventions:
1. A national suicide prevention plan coordinated by the health ministry with other agencies, schools, religious bodies and CSOs.
2. Expanded mental health services: counsellors in schools and colleges, trained health workers in every dzongkhag, and integration of mental health into primary care.
3. Helplines and crisis support available at any time.
4. Gatekeeper training for teachers, parents, monks, Desuups and community leaders to recognise warning signs and refer people.
5. Reducing alcohol and drug abuse through regulation, treatment and awareness.
6. Fighting stigma so that seeking help is seen as normal.
7. Responsible media reporting that avoids sensational coverage and shares information about help.
8. Support for at-risk groups - the unemployed, students facing exams, victims of violence and those in debt.
9. Restricting access to means such as pesticides and medicines.
10. Better data and research to target interventions.
With care from families, communities and institutions, many suicides can be prevented."""),
]
