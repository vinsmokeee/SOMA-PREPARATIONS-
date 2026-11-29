"""ME General Paper III (Bhutan: socio-political institutions; socio-economic development since 1961), BCSE 2019 -
real questions only (PDF sent by the founder, 29 Nov 2026; exam held October 2019). Joins the 2025 bank (pattern from
me_general3_2025.py). Same layout as the latest papers: 5 questions in Part A (any 2) and 7 in Part B (any 3), 20 marks
each - so no marks were changed. Part A Q4, Q5 and Part B Q2-Q5 had no printed part marks; "(20 marks)" is as printed.
Part B Q7 has two census graphs (age groups 2005/2017 and population by dzongkhag 2005/2017), cropped from the paper
into one picture: /papers/me/gen3-2019-census-graphs.png.
Topics close to later papers but asked differently, so kept as their own questions: Pema Lingpa (2023 A2 a), Zhabdrung's
dual system (2022 A2 a), LDC graduation (2023 B4), youth unemployment (2022 B6, 2024 B2), public debt (2024 B5),
Kidu (2025 A2 a).
Model answers and marking guides were written by Claude: please check before publishing.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_general3_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]
A, B = "long_answer", "analytical"

BATCH = "ME Paper III (General): BCSE 2019, batch 2"
GROUP_TAG = "2019b2"
PAPER = "me-general-3"
SUBJECT = "bhutan-institutions-development"
ADDS_TO_PAPER = True
SOURCE = {"title": "BCSE 2019 Main Examination, General category, Paper III", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}

Q = [
dict(key="A1", real=True, type=A, topic="Monarchy and Kidu", stem="""Article 2, Section 16 of the Constitution of the Kingdom of Bhutan states: The Druk Gyalpo, in exercise of His Royal Prerogatives, may: b) Grant citizenship, land kidu and other kidus;
a) Explain what is meant by the term 'kidu' as it is understood by the people? (5 marks)
b) Discuss some of the main kidus granted to the people by His Majesty the King Jigme Khesar Namgyel Wangchuck since his enthronement in November 2008 which have led people to refer to him as the "Kidui Pham"? (15 marks)""",
 key_points=[("a) Meaning: kidu = welfare, wellbeing and relief granted by the King to the people (ki = happiness, du = suffering - removing suffering, bringing happiness); traditional right of the people to petition the King; royal prerogative under Article 2(16)(b)", 3),
             ("a) How people understand it: the King as protector and parent who cares for the poor, sick, elderly, orphans and victims of disaster; bond of trust between King and people", 2),
             ("b) Land kidu: land kidu and resettlement for landless families, regularising excess land and issuing thram across dzongkhags (national land kidu programme)", 4),
             ("b) Citizenship kidu and kidu for vulnerable people: monthly kidu allowances for the elderly, disabled and destitute; kidu for orphans and students' education (Royal kidu scholarships); medical kidu", 4),
             ("b) Disaster and emergency kidu: relief after 2009 earthquake, 2011 storm, fires (e.g. Wamrong, Chamkhar), floods; Gyalpoi Tozey and De-suung; COVID-19 relief kidu (Druk Gyalpo's Relief Kidu, 2020) where relevant", 4),
             ("b) Why 'Kidui Pham' (father of kidu): personal visits to remote villages, direct contact with people, continuous and inclusive care; conclusion", 3)],
 model="""a) Kidu means welfare or relief granted by His Majesty the King to the people. The word combines 'ki' (happiness) and 'du' (suffering): kidu removes suffering and brings happiness. Traditionally every Bhutanese could petition the King directly for help, and the King, as protector of the people, responded. Article 2(16)(b) of the Constitution makes it a royal prerogative to grant citizenship, land kidu and other kidus. To the people, kidu expresses the parental care of the King for the poor, sick, elderly, orphans and victims of misfortune, and the deep bond of trust between King and people.

b) Since his coronation in November 2008, His Majesty King Jigme Khesar Namgyel Wangchuck has granted kidu on an unprecedented scale:
1. Land kidu: His Majesty travelled to dzongkhags across the country to grant land kidu to landless and poor families, resettle them on fertile land, regularise excess land and issue land ownership certificates (thram) - one of the largest land reforms in Bhutan's history.
2. Citizenship kidu: many people with unresolved citizenship status were granted citizenship and identity cards.
3. Kidu for the vulnerable: monthly kidu allowances for elderly people without support, persons with disabilities and destitute families; scholarships and education kidu for children of poor families and orphans; medical kidu for treatment.
4. Disaster relief: His Majesty personally led relief after the 2009 earthquake, the 2011 windstorm, floods and town fires, providing shelter, materials and rebuilding. Gyalpoi Tozey and the De-suung programme, which trains citizens to serve in emergencies, also reflect this care.
5. Personal touch: His Majesty walks to remote villages, meets people in their homes and listens to their problems directly.
Because his care reaches every corner of the country and every kind of need, the people affectionately call him "Kidui Pham" - the father of kidu."""),
dict(key="A2", real=True, type=A, topic="History and democracy: Pema Lingpa and GNH", stem="""a) He is the most well-known and influential person produced by Bhutan in its entire history. He is revered as the spiritual father of the country, treasure revealer and a cultural hero. Elucidate and explain some of the salient legacies of Terton Pema Lingpa (1450-1521) that shaped the religious institution and the cultural identity of the people of Bhutan. (10 marks)
b) His Majesty the King pronounced the mandates of successive governments to translate the "solemn pledge" that the Constitution symbolized: "Henceforth, our responsibilities will always be first and foremost the peace and tranquility of the nation, the sovereignty and security of our country, the fulfilling of the vision of Gross National Happiness, and the strengthening of this new system of democracy." In your opinion, how can you deepen and strengthen the institution of democracy in accordance with the national goal of maximizing and realizing Gross National Happiness (GNH). Explain. (10 marks)""",
 key_points=[("a) Religious legacy: treasure revealer (terma) - Mebar Tsho; revived Guru Rinpoche's legacy; Peling tradition of teachings, rituals and incarnations (Gangtey, Sungtrul, Thugsey); temples (Tamzhing, Kunzangdrak)", 4),
             ("a) Cultural legacy: sacred mask dances (e.g. Peling Ging Sum) performed in tshechus; arts, metal casting, architecture; songs and literature", 3),
             ("a) Social/ political legacy: noble families descended from him, including the Wangchuck dynasty; identity of Bhutan as a sacred land", 3),
             ("b) Strengthening democratic institutions: independent constitutional bodies (ECB, ACC, RAA, judiciary), free media, active civil society, effective local government, rule of law", 4),
             ("b) Linking to GNH: GNH screening of policies, good governance as a pillar, participation and voter education, ethical leadership and parties putting national interest first, unity and the Tsawa Sum", 4),
             ("b) Personal role/ conclusion: informed voting, responsible use of social media, service as civil servant", 2)],
 model="""a) Terton Pema Lingpa (1450-1521), born in Chel, Tang valley of Bumthang, is one of the five great terton kings.
Religious legacy: he discovered many treasures (terma) hidden by Guru Rinpoche - most famously at Mebar Tsho (the Burning Lake), where he entered the water holding a burning lamp and emerged with a treasure. His discoveries revived the stories and teachings of Guru Rinpoche in Bhutan. He founded the Peling tradition, whose teachings, rituals and empowerments are practised today; his line of incarnations (Peling Sungtrul, Thugsey and the Gangtey Trulku) continues. He built Tamzhing Lhakhang and other temples.
Cultural legacy: he composed sacred mask dances (cham), such as the Peling Ging Sum, performed in tshechus across the country; he was a skilled metal craftsman and artist whose statues and works survive; his songs and writings enriched literature.
Social legacy: noble families (choeje) of central and eastern Bhutan, including the Wangchuck dynasty, trace their descent from him. His life made Bhutan a sacred hidden land (beyul) and is central to Bhutanese identity.

b) The Constitution and His Majesty's words tie democracy to GNH. Democracy can be deepened in the following ways:
1. Strong, independent institutions: the judiciary, Election Commission, Anti-Corruption Commission and Royal Audit Authority must work without fear or favour, upholding the rule of law.
2. Free and responsible media and an active civil society to inform citizens and hold leaders accountable.
3. Effective local government: decentralisation gives communities a voice in planning, which is the heart of participation.
4. Informed participation: voter education, high turnout, voting for capable candidates rather than on personal ties or regionalism.
5. Ethical leadership: parties should compete on policies, avoid divisive campaigning and put the national interest and the Tsawa Sum first.
6. GNH-based policy: every policy screened with GNH tools so that good governance, sustainable development, culture and environment are balanced.
As citizens, we strengthen democracy by voting wisely, respecting different views, using social media responsibly and, as civil servants, serving with integrity."""),
dict(key="A3", real=True, type=A, topic="History and governance: Zhabdrung and Parliament", stem="""a) Zhabdrung Rinpoche Ngawang Namgyel was the Head of the Theocratic State that he himself had created. The Portuguese Jesuit - Father Cacella wrote: "He was the King and at the same time the Chief Lama". Appraise Zhabdrung Rinpoche's dual system of the government designated as the choe-sid nyidhen whereby the religious and political rule coalesced into a natural union with the person of Zhabdrung as its ultimate arbiter. (10 marks)
b) Article 10, clause 1 of the Constitution of the Kingdom of Bhutan states: "There shall be a Parliament for Bhutan in which all legislative powers under this Constitution are vested and which shall consist of the Druk Gyalpo, the National Council and the National Assembly". Describe the composition of Bhutan's parliament and its general powers and functions. (10 marks)""",
 key_points=[("a) The system: Zhabdrung as supreme head; Je Khenpo heading the monastic body (choe) and Druk Desi heading secular administration (sid); Penlops and Dzongpons; dzongs as centres of both", 4),
             ("a) Achievements: unified the country, distinct Drukpa identity, legal code (Tsa Yig), monastic body, dzongs, defence against Tibetan invasions", 4),
             ("a) Appraisal: strengths and weaknesses (after Zhabdrung, rivalry and civil strife among Desis and Penlops until monarchy in 1907); legacy today", 2),
             ("b) Composition: Druk Gyalpo; National Council - 25 members (20 elected, one per dzongkhag, and 5 eminent members nominated by the Druk Gyalpo); National Assembly - maximum 55 members elected from constituencies (currently 47); five-year terms", 4),
             ("b) Powers and functions: make laws, approve budget and taxes, oversee the government, ratify treaties, safeguard sovereignty and the interests of the people; NA - government formed from majority party, motions of no confidence; NC - house of review, non-partisan", 4),
             ("b) Procedure: money bills in NA, other bills in either house, joint sitting to resolve disagreement, Royal assent", 2)],
 model="""a) Zhabdrung Ngawang Namgyel (1594-1651) came to Bhutan in 1616 and unified the country under a dual system of government (choe-sid nyiden). He was the supreme head of both. Under him, the Je Khenpo led the monastic body (choe) and the Druk Desi ran the secular administration (sid). Regional governors (Penlops of Trongsa, Paro and Daga) and district officers (Dzongpons) administered the regions from dzongs, which served as both monasteries and administrative centres.
Strengths: the system unified scattered valleys into one state with a distinct Drukpa identity; created the Zhung Dratshang; gave a written legal code (Tsa Yig) based on Buddhist principles; built dzongs such as Punakha, Simtokha and Trongsa; and defended the country against Tibetan invasions.
Weaknesses: the system depended on Zhabdrung himself. After his death (kept secret for decades), rivalry among Desis and Penlops caused frequent civil wars until Ugyen Wangchuck became the first King in 1907.
Its legacy remains in the Je Khenpo's position, dzong administration and the harmony of religion and state in Bhutan.

b) Composition: Parliament consists of the Druk Gyalpo, the National Council and the National Assembly.
- National Council: 25 members - 20 elected, one from each dzongkhag, and 5 eminent members nominated by the Druk Gyalpo. Members are non-partisan and serve five-year terms. It is the house of review.
- National Assembly: a maximum of 55 members elected from constituencies through political parties (currently 47). The party with a majority forms the government; the other forms the opposition. Term of five years.
Powers and functions: Parliament makes and amends laws; approves the budget, taxes and public spending; ensures that the government safeguards national interests and fulfils the aspirations of the people through questions, debates, committees and review of policy; ratifies international treaties; and can impeach constitutional office holders. Money and financial bills originate only in the National Assembly; other bills may start in either house. A bill passed by one house goes to the other; disagreements are resolved in a joint sitting. Bills become law after the Royal assent. The National Assembly can pass a motion of no confidence in the government."""),
dict(key="A4", real=True, type=A, topic="Tsawa Sum and national unity", stem="""His Majesty the King always mentions about the need to maintain a sacred bond between the three important entities - the King, Country and People (Tsawa Sum) to strengthen our nation even as we advance into modern economy and democracy. In your opinion, how can you ensure that the sacred bond between the King, Country and People remains ever strong, vibrant and uncorrupted as we advance into modern economy and democracy? Please discuss. (20 marks)""",
 key_points=[("Meaning of Tsawa Sum and the sacred bond (trust between King and people; country as shared home)", 3),
             ("Threats from modernisation and democracy: party politics and divisions, materialism and individualism, corruption, regionalism, misuse of social media, migration, erosion of values and culture", 5),
             ("Ways to keep it strong - leadership and institutions: Monarchy above politics, constitutional bodies, rule of law, anti-corruption, fair elections", 4),
             ("Ways - citizens and society: education in values (Driglam Namzha, history), national service (De-suung, Gyalpoi Tozey), unity over party, responsible media, balanced development so all share benefits", 5),
             ("Personal commitment as citizen/ civil servant and conclusion", 3)],
 model="""Tsawa Sum - the King, the Country and the People - are the three roots of the nation. The sacred bond rests on the trust and gratitude of the people towards the Kings, who have always put the country first, and on each citizen's duty to protect the sovereignty and wellbeing of the nation.

Threats in a modern economy and democracy:
- Party politics can divide families and villages and tempt people to place party above nation.
- Materialism, individualism and consumerism can weaken values of community, gratitude and service.
- Corruption and nepotism erode public trust.
- Regional or ethnic appeals and false information on social media can sow division.
- Rapid urbanisation and migration abroad loosen ties to community and country.

How to keep the bond strong, vibrant and uncorrupted:
1. The Monarchy above politics: the Constitution keeps the King as Head of State and symbol of unity, guiding the nation beyond party interests.
2. Strong institutions and rule of law: an independent judiciary, the ACC, RAA and ECB ensure fairness and fight corruption, so people trust the system.
3. Fair and clean elections: parties should compete on ideas, avoid divisive campaigns and reconcile after elections.
4. Education in values and history: schools should teach the history of the Kings, Driglam Namzha, GNH values and civic duties so the young understand why Tsawa Sum matters.
5. National service: programmes such as De-suung, Gyalpoi Tozey and volunteerism build a sense of duty and unity.
6. Inclusive development: when all regions and groups share in growth, there is no room for grievance.
7. Responsible media and social media use.

As a citizen and future civil servant, I would serve with integrity, place national interest above personal or party interest, and respect others' views. If each of us does so, the sacred bond of Tsawa Sum will remain strong as Bhutan modernises."""),
dict(key="A5", real=True, type=A, topic="History: relations with British India", stem="""Bhutan intervened in a succession feud to the throne of Cooch Behar and supported a candidate to ascend to the throne. One of the other claimants to the throne sought the support of the British East India by promising them half of the revenue of Cooch Behar annually and to bear all the military expenses besides accepting to be their protectorate. This consequently led to the Battle of Cooch Behar. It was the first contact between the British and Bhutanese. Since then, as many as six British political missions visited Bhutan.
Analyze the purpose and outcome of each Political Missions of British India to Bhutan and illustrate how it largely defined Bhutan as an independent state. (20 marks)""",
 key_points=[("Background: Cooch Behar war 1772-73, Bhutanese defeat, Panchen Lama's mediation, Anglo-Bhutan treaty of 1774", 2),
             ("George Bogle (1774) and Alexander Hamilton (1775, 1777): trade and route to Tibet, duars (Ambari Falakata, Jalpesh); results limited, friendly relations", 4),
             ("Samuel Turner (1783): trade with Tibet, met the Desi; little commercial result", 2),
             ("Pemberton (1838): settle duars disputes, frontier and trade; failed - British annexed Assam duars (1841)", 3),
             ("Ashley Eden (1864): demands over duars, humiliated; Duar War 1864-65, Treaty of Sinchula 1865 - loss of duars for annual subsidy", 4),
             ("Claude White (1905 - and 1907 coronation): friendly relations, knighthood of Ugyen Wangchuck, support to monarchy; Treaty of Punakha 1910 - British non-interference in internal affairs", 3),
             ("How these defined Bhutan as an independent state: never colonised, treaties between two parties, recognised borders, internal autonomy", 2)],
 model="""Background: In 1772 Bhutan supported its candidate in a succession dispute in Cooch Behar. A rival claimant appealed to the East India Company under Warren Hastings, offering half the revenue and protectorate status. British troops drove the Bhutanese out (1772-73). Through the mediation of the Panchen Lama of Tibet, a peace treaty was signed in 1774 and Bhutan returned to its pre-1730 borders. This was Bhutan's first contact with the British.

The political missions:
1. George Bogle (1774): sent by Hastings to open trade with Tibet through Bhutan. He was received cordially by Desi Zhidar's successor, but Bhutan refused to open its route to British traders; only limited trade by Bhutanese merchants was allowed.
2. Alexander Hamilton (1775 and 1777): to settle claims over the duars of Ambari Falakata and Jalpesh and promote trade. He recommended that these lands be restored to Bhutan, and they were later returned; relations remained friendly.
3. Samuel Turner (1783): to congratulate the new Panchen Lama and reopen trade with Tibet; he passed through Bhutan and met the Desi, but achieved little commercially.
4. R. B. Pemberton (1838): to settle disputes over the duars, frontier raids and trade. Bhutan's internal strife meant no agreement; in 1841 the British annexed the Assam duars, paying Bhutan an annual compensation.
5. Ashley Eden (1864): to settle border disputes on British terms. Eden was treated harshly and forced to sign a document, which the British rejected. This led to the Duar War (1864-65). By the Treaty of Sinchula (1865) Bhutan ceded the Bengal and Assam duars in return for an annual subsidy of Rs 50,000.
6. John Claude White (1905, and again for the coronation of 1907): a friendly mission which presented the insignia of Knight Commander (KCIE) to Ugyen Wangchuck, recognised his leadership and supported the establishment of the hereditary monarchy in 1907. This led to the Treaty of Punakha (1910), in which the British agreed not to interfere in Bhutan's internal affairs and Bhutan agreed to be guided by British advice in external affairs.

How they defined Bhutan as an independent state: unlike its neighbours, Bhutan was never colonised. Relations were conducted through treaties between two governments (1774, 1865, 1910); borders with British India were fixed; internal administration remained entirely Bhutanese; and British recognition of the Wangchuck monarchy strengthened national unity. These foundations allowed Bhutan to sign the 1949 treaty with independent India and join the United Nations in 1971 as a sovereign nation."""),

dict(key="B1", real=True, type=B, topic="LDC graduation and development", stem="""According to the Committee for Development Policy of the United Nations Economic and Social Council, Bhutan met the graduation criteria at the two consecutive triennial reviews in 2015 and 2018. As such, Bhutan will graduate from the Least Developed Country (LDC) category in 2023.
a) What are the criteria for LDC graduation? (5 marks)
b) Discuss the implications of Bhutan's graduation from the LDC category on its socio-economic development. (15 marks)""",
 key_points=[("a) Three criteria: Gross National Income (GNI) per capita; Human Assets Index (HAI - health and education); Economic Vulnerability Index (EVI)", 3),
             ("a) Rule: meet the thresholds of at least two criteria (or income at twice the threshold) at two consecutive triennial reviews; Bhutan met GNI and HAI", 2),
             ("b) Positive implications: recognition of progress, improved credit rating and investor confidence, national pride, step towards developed status", 4),
             ("b) Negative: loss of concessional loans and grants (e.g. IDA terms), loss of trade preferences (duty-free access e.g. EU EBA after transition), loss of LDC funds and support (travel, technical assistance), higher borrowing costs", 6),
             ("b) Bhutan remains vulnerable (EVI not met; hydropower dependence, small market, climate risk); smooth transition strategy and diversification needed", 5)],
 model="""a) The UN Committee for Development Policy uses three criteria:
1. Income: Gross National Income (GNI) per capita (three-year average).
2. Human Assets Index (HAI): health and education indicators such as under-five mortality, maternal mortality, stunting, literacy and secondary school enrolment.
3. Economic Vulnerability Index (EVI): exposure to economic and environmental shocks (instability of exports and agriculture, disasters, remoteness).
A country is recommended for graduation when it meets the thresholds of at least two criteria (or has income at least twice the threshold) at two consecutive triennial reviews. Bhutan met the income and human assets criteria in 2015 and 2018, but not the vulnerability criterion.

b) Implications of graduation (Bhutan graduated on 13 December 2023):
Positive:
- International recognition of Bhutan's progress in income, health and education, and national pride.
- Improved image, credit rating and confidence of investors and partners.
- A step towards becoming a high-income, developed nation, encouraging self-reliance.
Challenges:
- Loss of concessional finance: grants and soft loans (e.g. World Bank IDA terms, ADB) become fewer and costlier, raising borrowing costs.
- Loss of LDC-specific trade preferences, such as duty-free, quota-free access under the EU's Everything But Arms scheme after the transition period, which may hurt exports.
- Loss of LDC support measures - dedicated funds (e.g. LDC Fund for climate adaptation), technical assistance and travel support for meetings.
- Development partners may reduce aid, while needs for infrastructure, social services and climate adaptation remain high.
- Bhutan remains economically vulnerable: it depends on hydropower and tourism, has a small market, imports most goods and is exposed to climate disasters - the EVI criterion was never met.
Way forward: a smooth transition strategy, diversification of the economy, private-sector growth, better domestic revenue, prudent debt management and new partnerships, so that graduation becomes a stepping stone rather than a setback."""),
dict(key="B2", real=True, type=B, topic="Economic diversification and CSIs", stem="""BEFIT is being organized biennially and the theme of BEFIT 2019 is "Catalyzing CSI to drive Economic Diversification" in the country. What does BEFIT stand for and discuss the importance of CSI for economic diversification? (20 marks)""",
 key_points=[("BEFIT = Bhutan Economic Forum for Innovative Transformation; CSI = Cottage and Small Industries; purpose of the forum", 3),
             ("Why diversification is needed: dependence on hydropower and tourism, narrow base, imports, youth unemployment", 4),
             ("Importance of CSIs: employment (especially rural and youth), use of local resources and skills, new products and sectors (agro-processing, crafts, ICT, services), import substitution and exports, balanced regional development, entrepreneurship, women's participation", 8),
             ("Challenges of CSIs and support needed: access to finance, markets, skills, technology, regulations; policies (CSI Policy, CSI Development Bank, Priority Sector Lending, start-up centres)", 5)],
 model="""BEFIT stands for the Bhutan Economic Forum for Innovative Transformation. It is a biennial forum organised by the government (Ministry of Economic Affairs with partners) that brings together policy makers, businesses, entrepreneurs and development partners to discuss how to transform and diversify Bhutan's economy. CSI stands for Cottage and Small Industries.

Why diversification is needed: Bhutan's growth depends heavily on hydropower and tourism, and on public spending. The private sector is small, most goods are imported, and youth unemployment is rising. A narrow economy is vulnerable to shocks.

Importance of CSIs for diversification:
1. Employment: CSIs make up over 90 percent of businesses and employ many people; they can absorb jobseekers, especially youth and rural people.
2. Use of local resources: agro-processing (dairy, fruit, spices, mushrooms), handicrafts and textiles, and natural products add value to local raw materials.
3. New sectors: CSIs open new areas - food processing, organic products, tourism services, ICT and creative industries - spreading growth beyond hydropower.
4. Import substitution and exports: local production of food, furniture and building materials reduces imports and the rupee shortage; niche products can be exported.
5. Balanced regional development: CSIs can be set up in rural dzongkhags, reducing rural-urban migration.
6. Entrepreneurship and innovation: CSIs nurture a culture of enterprise and self-employment, including for women.
7. They link with large industries and tourism as suppliers.

Challenges and support: CSIs face difficulty in accessing finance and collateral, small domestic markets, lack of skills and technology, high transport costs and complex regulations. The CSI Policy, the Cottage and Small Industries Development Bank, Priority Sector Lending, start-up and incubation centres, business licensing reforms and skills training help them. With such support, CSIs can be a key driver of a diversified, resilient economy."""),
dict(key="B3", real=True, type=B, topic="Development achievements and challenges", stem="""Guided by the philosophy of GNH, Bhutan has progressed well and enhanced the livelihood of its people. The development story is highly commendable going by socio-economic indicators. However, the development has not come free of socio-economic issues and challenges. Discuss some of the key achievements and challenges of Bhutan's socio-economic development. (20 marks)""",
 key_points=[("Achievements - economic: steady GDP growth since planned development in 1961, hydropower, rising per capita income, poverty reduced, infrastructure (roads, electricity, telecom), LDC graduation", 5),
             ("Achievements - social and environment: free health care and education, life expectancy and literacy up, maternal/ child mortality down, forest cover, culture preserved, democracy", 5),
             ("Challenges: youth unemployment, rural-urban migration and gungtong, debt and hydropower dependence, trade deficit and rupee shortage, inequality, NCDs and drug/ alcohol abuse, urban problems, climate change", 7),
             ("Conclusion: GNH balance and ways forward", 3)],
 model="""Since the First Five-Year Plan in 1961, Bhutan has developed rapidly under the guidance of GNH.

Key achievements:
1. Economic growth: GDP has grown steadily, driven by hydropower, construction, tourism and services. Per capita income has risen many times, and Bhutan met the criteria to graduate from the LDC category.
2. Infrastructure: a national road network, near-universal electricity, mobile and internet coverage, and airports connect the country.
3. Poverty reduction: poverty fell from about 23 percent (2007) to about 8 percent (2017).
4. Health: free primary health care; life expectancy has risen to about 70 years; maternal and child mortality and infectious diseases have fallen sharply.
5. Education: free education; near-universal primary enrolment; literacy has risen greatly; tertiary institutions have expanded.
6. Environment and culture: over 70 percent forest cover, carbon negative status, and preservation of culture and traditions.
7. Governance: peaceful transition to constitutional democracy in 2008.

Key challenges:
1. Youth unemployment and a mismatch between education and jobs.
2. Rural-urban migration, leaving gungtong (empty houses) and fallow land in villages and putting pressure on towns.
3. High public debt and dependence on hydropower; a narrow economic base and a small private sector.
4. Large trade deficit and periodic shortages of Indian rupees.
5. Income inequality between urban and rural areas and among dzongkhags.
6. Social problems: rising non-communicable diseases, drug and alcohol abuse, crime and erosion of traditional values.
7. Urban problems: housing, waste, water and traffic.
8. Climate change and disasters, such as glacial lake outburst floods.

Conclusion: Bhutan's development is a success story, but its challenges call for economic diversification, job creation, balanced regional development and continued commitment to the balance that GNH demands."""),
dict(key="B4", real=True, type=B, topic="State-owned enterprises and the private sector", stem="""Government has formed a taskforce to relook into the role of State-Owned Enterprises (SOEs) in the beginning of this year. SOEs currently operate with social as well as commercial mandates and some SOEs directly compete with the private sector. Define SOEs and should the government encourage the establishment of SOEs in the country? (20 marks)""",
 key_points=[("Definition: enterprises owned (wholly or majority) and controlled by the government, operating commercially; in Bhutan under DHI and the Ministry of Finance; examples (BPC, Bhutan Telecom, Druk Air, NRDCL, STCBL, FCB, DGPC)", 4),
             ("Arguments for SOEs: strategic sectors and natural resources, large investment the private sector cannot make, social mandates (rural services, price stability), revenue to the state, early development role", 6),
             ("Arguments against/ concerns: crowding out the private sector, unfair competition and advantages, inefficiency, losses and burden on budget, mixed social and commercial mandates, governance", 6),
             ("Own position with conditions (SOEs only in strategic or market-failure areas, clear mandates, divest where private sector can operate, compensate social obligations) and conclusion", 4)],
 model="""State-Owned Enterprises (SOEs) are companies that are owned wholly or mostly by the government and controlled by it, but which run commercial activities. In Bhutan they are held mainly by Druk Holding and Investments (DHI) and the Ministry of Finance. Examples include Bhutan Power Corporation, Druk Green Power Corporation, Bhutan Telecom, Drukair, Natural Resources Development Corporation (NRDCL), State Trading Corporation of Bhutan and the Food Corporation of Bhutan.

Arguments for SOEs:
1. Strategic sectors such as hydropower, aviation, telecommunications and natural resources need state control for national security and to keep benefits for the nation.
2. Large investments and long payback periods are beyond the capacity of Bhutan's small private sector.
3. Social mandates: SOEs supply services in remote areas, ensure timber and food supply at fair prices and stabilise markets.
4. Profits and dividends add to government revenue.
5. In the early stages of development, SOEs built industries where no private firms existed.

Arguments against / concerns:
1. Some SOEs compete directly with private businesses (e.g. trading, construction materials, IT services), crowding out entrepreneurs.
2. They may enjoy unfair advantages - easier credit, government contracts, land and guarantees.
3. Some are inefficient or loss-making, and their losses burden the budget.
4. Mixed social and commercial mandates blur accountability.
5. They may slow private-sector growth, which Bhutan needs for jobs and diversification.

My view: the government should not encourage new SOEs in general. It should create them only in strategic sectors or where markets fail, with clear, separate and compensated social mandates and good corporate governance. Where the private sector can do the job, the government should divest, form partnerships or act as regulator and facilitator. The taskforce's review is a good step towards a level playing field."""),
dict(key="B5", real=True, type=B, topic="Public debt and the economy", stem="""The Public Debt Policy 2016 states that the non-hydropower loan should be capped at 35% of the portfolio. Recently, Hon'ble Prime Minister suggested to relook at the cap in view of Bhutan being eligible for concessional loan. What does debt-to-GDP indicate and should the government limit the non-hydropower loan to 35%? (20 marks)""",
 key_points=[("Debt-to-GDP: total (public) debt as a percentage of GDP; indicates ability to repay, debt sustainability and risk; Bhutan's ratio is high (over 100%) mainly due to hydropower loans that are self-liquidating", 5),
             ("Arguments for keeping the 35% cap: prudence, avoid debt distress, repayment burden on revenue, protect credit rating, future generations, rupee/ currency risk", 6),
             ("Arguments for relaxing: concessional loans are cheap and long-term; financing infrastructure, social sectors and diversification; LDC graduation will reduce access later; capital spending boosts growth", 6),
             ("Own position: flexible but prudent limit, borrow for productive projects, debt-sustainability analysis, revenue growth; conclusion", 3)],
 model="""The debt-to-GDP ratio is a country's total debt (here, public debt) expressed as a percentage of its Gross Domestic Product. It indicates how large the debt is compared with the size of the economy and therefore the country's ability to repay without harming growth. A rising ratio signals greater risk of debt distress; investors and lenders use it to judge creditworthiness. Bhutan's ratio is very high (above 100 percent of GDP), but most of the debt is for hydropower projects, which are self-financing because electricity exports to India repay the loans. Non-hydropower debt, by contrast, must be repaid from the government budget, which is why the Public Debt Policy 2016 capped it at 35 percent.

Arguments for keeping the 35 percent cap:
1. Prudence: debt must be repaid from limited domestic revenue; heavy repayments squeeze spending on health and education.
2. Avoiding a debt trap and protecting Bhutan's credit rating.
3. Exchange-rate risk on loans in foreign currencies, and fairness to future generations.

Arguments for relaxing the cap:
1. Bhutan was still eligible for concessional loans - low interest, long maturity - which are cheaper than most other sources; after LDC graduation such access would shrink.
2. The country needs investment in infrastructure, education, health and economic diversification, which tax revenue alone cannot finance.
3. Productive investment raises growth and revenue, which can lower the ratio over time.

My view: the cap should not be rigid but should be revised carefully, based on a debt-sustainability analysis. Bhutan may borrow more on concessional terms only for productive, high-return projects, with strong project selection, transparency and efforts to raise domestic revenue. A flexible but prudent limit balances development needs with fiscal safety."""),
dict(key="B6", real=True, type=B, topic="Employment and youth", stem=""""The country's working-age (15 years and above) population is 537,728 persons. Out of these, 340,236 persons (63.3%) are economically active, while the remaining 197,492 persons are economically inactive. The labour force participation rate for females is 52.2% and 73.1% for males. A total of 8,137 persons in the labour force are unemployed, which translates to an unemployment rate of 2.4% for the country. At 6.0%, Thimphu Dzongkhag has the highest unemployment rate, while Gasa Dzongkhag has the lowest (below 1%). On the other hand, the youth (persons 15-24 years of age) unemployment rate is 10.6%. The female youth unemployment rate is 12.9%..." - Population and Housing Census of Bhutan, 2017.
a) Discuss reasons for high unemployment rate amongst youth and measures to reduce it. (10 marks)
b) Discuss reasons for high urban unemployment in Bhutan and recommend measure to reduce it. (10 marks)""",
 key_points=[("a) Reasons: mismatch between education and labour market, preference for white-collar/ civil service jobs, limited private-sector jobs, small economy, lack of experience and skills, negative attitude to blue-collar and farm work, more graduates each year", 5),
             ("a) Measures: TVET and skills, career guidance, entrepreneurship and start-up support, internships and employment schemes, private-sector growth, dignity of labour, agriculture/ CSI opportunities", 5),
             ("b) Reasons: rural-urban migration in search of jobs and services, concentration of jobseekers in Thimphu, limited urban jobs, high cost of living, jobseekers waiting for preferred jobs, few industries", 5),
             ("b) Measures: balanced regional development and jobs in dzongkhags (industrial estates, CSIs), rural opportunities (commercial farming, agro-processing), better rural services, decentralising institutions, urban skill and self-employment programmes", 5)],
 model="""a) Reasons for high youth unemployment (10.6 percent, 12.9 percent for young women):
1. Mismatch between what schools and colleges teach and the skills employers need.
2. A strong preference for white-collar and civil service jobs, which are limited; many young people wait for them.
3. A small private sector and narrow economy create few new jobs, while thousands of graduates and school leavers enter the market each year.
4. Lack of work experience and soft skills.
5. Negative attitudes towards blue-collar, technical and farm work, so many such jobs go to foreign workers.
Measures: expand and improve TVET and link curricula to industry; provide career guidance in schools; support entrepreneurship through start-up loans, incubation and business training; run internship and guaranteed employment programmes; promote private-sector growth and CSIs; and promote dignity of labour through awareness and better wages and conditions in technical jobs.

b) Reasons for high urban unemployment (Thimphu 6 percent, Gasa below 1 percent):
1. Rural-urban migration: young people move to towns in search of jobs, education and better services, so jobseekers concentrate in Thimphu and Phuentsholing.
2. In rural areas most people work on family farms and are counted as employed, while in towns people depend on wage jobs.
3. Urban jobs are limited, and jobseekers prefer to wait for suitable office jobs rather than take available work.
4. Few industries and businesses are located in towns other than the main centres.
5. High urban living costs make low-paid jobs unattractive.
Measures: balanced regional development - industrial estates, CSIs and services in other dzongkhags; making farming attractive through commercial agriculture, irrigation, farm roads, markets and agro-processing; improving rural services so people need not migrate; decentralising agencies and investments; and offering urban jobseekers skills training, self-employment support and placement services."""),
dict(key="B7", real=True, type=B, topic="Population and migration", image="/papers/me/gen3-2019-census-graphs.png", stem="""The graphs below are extracted from the Population and Housing census of 2017. Study the graphs below and answer the following questions. (See the picture: the first graph shows the population by age group - 0-14: 33.1% in 2005 and 26% in 2017; 15-64: 62.3% and 68%; 65+: 4.7% and 5.9%. The second graph shows the population of each dzongkhag in 2005 and 2017.)
a) Discuss socioeconomic implication of the demographic characteristics presented in the graph above and suggest policy changes the government may have to adopt to suit the changing circumstances. (12 marks)
b) Discuss the graph below from the perspective of migration and suggest ways to alter the existing situation (8 marks)""",
 key_points=[("a) Reading the graph: children 0-14 fell from 33.1% to 26%, working age 15-64 rose from 62.3% to 68%, elderly 65+ rose from 4.7% to 5.9% - falling fertility, longer life", 3),
             ("a) Implications: demographic dividend (large workforce) if jobs exist, otherwise unemployment; fewer children - school enrolment falls/ consolidation; ageing - more elderly care, NCDs, pensions; lower dependency ratio now", 5),
             ("a) Policy changes: job creation and skills for the workforce, private sector, elderly care and social protection/ pensions, health care for ageing, family and population policy (support for families), school planning", 4),
             ("b) Reading the graph: Thimphu grew most (98,678 to 138,736), also Paro, Wangdue, Punakha, Dagana, Pemagatshel, Sarpang; declines in Trashigang (51,134 to 45,518), Chukha, Samdrup Jongkhar, Lhuentse, Zhemgang; Mongar, Trashi Yangtse almost flat - rural-urban and east-to-west migration", 4),
             ("b) Ways to alter: balanced regional development, jobs and services in the east and rural areas, industrial estates/ dry ports, rural infrastructure and farming incentives, decentralisation, addressing gungtong", 4)],
 model="""a) The first graph shows that between 2005 and 2017 the share of children (0-14 years) fell from 33.1 to 26 percent, the working-age population (15-64) rose from 62.3 to 68 percent, and the elderly (65 and above) rose from 4.7 to 5.9 percent. This reflects falling fertility (fewer births per woman) and longer life expectancy.
Implications:
1. Demographic dividend: a large working-age population can boost economic growth and savings - but only if there are enough productive jobs; otherwise it becomes youth unemployment and frustration.
2. Lower dependency ratio for now, which frees resources for investment.
3. Fewer children: school enrolment in many areas will fall, leading to small and under-used schools.
4. Ageing: a growing elderly population needs health care (especially for non-communicable diseases), pensions and care, while traditional family support weakens with migration.
5. In the long run, a shrinking young population may mean labour shortages.
Policy changes: create jobs and skills (TVET, private-sector growth, entrepreneurship) to use the dividend; plan schools (consolidation, central schools) and teachers accordingly; expand social protection, pensions and elderly care services and geriatric health care; consider family-friendly policies (maternity and paternity leave, childcare) to support families; and use population data in all planning.

b) The second graph shows population change by dzongkhag. Thimphu grew the most, from 98,678 to 138,736, followed by Paro, Wangdue Phodrang, Punakha, Sarpang, Dagana and Pemagatshel. Several eastern and rural dzongkhags lost population - Trashigang fell from 51,134 to 45,518, Samdrup Jongkhar from 39,961 to 35,079, Chukha from 74,387 to 68,968, Lhuentse and Zhemgang also fell - while Mongar and Trashi Yangtse barely changed. This shows strong rural-urban migration and movement from the east to the west and to Thimphu, in search of jobs, education and services, resulting in gungtong and fallow land in villages and congestion in towns.
Ways to alter the situation: balanced regional development with industries, CSIs, dry ports and services in eastern and rural dzongkhags; better rural roads, water, electricity, internet, schools and health care; making farming profitable through irrigation, mechanisation, markets and processing; decentralising government agencies and institutions; and incentives for young people to stay or return to villages."""),
]
