"""ME Technical Paper I, BCSE 2015 (real questions). PDF sent by the founder (exam held 09 October 2015; cover:
"100 [70 marks for Part A - English & GK; 30 marks for Part B - Dzongkha]"; 10 pages, all present).
Questions join the 2025 bank (ADDS_TO_PAPER; PATTERN/RUBRIC from me_technical1_2025.py, the latest layout).

Layout: case study (3 x 10) and MCQ (20 x 1) already match 2025. 2015 had FOUR topical questions (any two).
Dzongkha 2015: comprehension ka 4 x 2 (8), kha 6 sentences x 0.5 (3), ga 6 synonyms x 0.5 (3) = 14 (the paper prints
15); re-marked to the latest layout 12 + 4 + 4 = 20 (see FIT at the end), as was done for 2019. Translation: 15 single
terms x 1 = 15, same marks as the latest paper (kept as a term list, as printed).
The Dzongkha pages' text layer drops every stacked letter; the passage and questions were typed from the page images
(300-500 dpi) - compare with the RCSC PDF.

Left out / replaced:
- Section II Q2 (youth unemployment: is the PDP government doing enough?) - same theme as a live question (repeat
  tuple below) and tied to the 2013-18 government. Left out.
- Section II Q3 (maternity leave: should it be extended from three to six months?) - out of date: the RCSC extended it
  to six months from 1 March 2016. Replaced by NEW B3 (same theme, evaluate the 2016 extension).
  Source: RCSC press release via NCWC, "Maternity Leave, Paternity Leave and baby feeding break extended from March 1,
  2016" https://www.ncwc.gov.bt/notifications/135
- Section II Q4 (hydropower) - named "the present PDP government" and a 2015 export share; replaced by NEW B4, the
  same question without the dated details.
- MCQ 3 (tentacles of a squid: a squid has 8 arms and 2 tentacles, so 'ten' and the strict answer 'two' conflict) and
  MCQ 19 (filly becomes a mare at four in most uses, five in some racing rules) - more than one defensible key.
  Replaced by NEW N1, N2 of the same kind.
Kept as printed: MCQ 10 (Navratilova 1982-87; William Renshaw's six were in the 1880s, so the key is clear).

Repeat tuple (the newer live question keeps it; this 2015 copy is left out):
('me-technical-1', '%Given the rising concerns surrounding youth unemployment in Bhutan%', 2015, 'Technical Paper I 2015 Section II Q2')
Checked against the live Technical Paper I stems and the 2014, 2016 and 2018 papers of this round (2016's case study is
a different excerpt of 'Why Nations Fail' - Korea, not Nogales - so not a repeat).
Answers and marking guides were written by Claude: please check before publishing.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_technical1_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]
CS, TOP, M, C, T = "analytical", "long_answer", "mcq", "passage", "translation"

BATCH = "ME Paper I (Technical): BCSE 2015, round 1"
GROUP_TAG = "2015r1"
PAPER = "me-technical-1"
SUBJECT = "language-general-knowledge"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "BCSE 2015 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2015,
          "url": "https://rcsc.gov.bt/technical-paper-1/"}
DZ = "Dzongkha: please have a fluent Dzongkha reader check it before publishing."
SCAN = ("Typed from the page image (the PDF text layer drops all stacked letters) - compare with the RCSC PDF. "
        "Readings to confirm: བསོད་སྡེ་ཅན། ཚིག་ལུ་མནོན་ཡོད་མི། རང་བཙམ་ཟུང་།")
G1, D1 = "me-technical-1-2015r1-cs", "me-technical-1-2015r1-dz"

CASE = """Read the following passage and answer ALL THREE questions.

The city of Nogales is cut in half by a fence. If you stand by it and look north, you'll see Nogales, Arizona, located in Santa Cruz County. The income of the average household there is about $30,000 a year. Most teenagers are in school, and the majority of the adults are high school graduates. Despite all the arguments people make about how deficient the U.S. health care system is, the population is relatively healthy, with high life expectancy by global standards. Many of the residents are above age sixty-five and have access to Medicare. It's just one of the many services the government provides that most take for granted, such as electricity, telephones, a sewage system, public health, a road network linking them to other cities in the area and to the rest of the United States, and, last but not least, law and order. The people of Nogales, Arizona, can go about their daily activities without fear for life or safety and not constantly afraid of theft, expropriation, or other things that might jeopardize their investments in their businesses and houses. Equally important, the residents of Nogales, Arizona, take it for granted that, with all its inefficiency and occasional corruption, the government is their agent. They can vote to replace their mayor, congressmen, and senators; they vote in the presidential elections that determine who will lead their country. Democracy is second nature to them.

Life south of the fence, just a few feet away, is rather different. While the residents of Nogales, Sonora, live in a relatively prosperous part of Mexico, the income of the average household there is about one-third that in Nogales, Arizona. Most adults in Nogales, Sonora, do not have a high school degree, and many teenagers are not in school. Mothers have to worry about high rates of infant mortality. Poor public health conditions mean it's no surprise that the residents of Nogales, Sonora, do not live as long as their northern neighbors. They also don't have access to many public amenities. Roads are in bad condition south of the fence. Law and order is in worse condition. Crime is high, and opening a business is a risky activity. Not only do you risk robbery, but getting all the permissions and greasing all the palms just to open is no easy endeavor. Residents of Nogales, Sonora, live with politicians' corruption and ineptitude every day.

In contrast to their northern neighbors, democracy is a very recent experience for them. Until the political reforms of 2000, Nogales, Sonora, just like the rest of Mexico, was under the corrupt control of the Institutional Revolutionary Party, or Partido Revolucionario Institucional (PRI). How could the two halves of what is essentially the same city be so different? There is no difference in geography, climate, or the types of diseases prevalent in the area, since germs do not face any restrictions crossing back and forth between the United States and Mexico. Of course, health conditions are very different, but this has nothing to do with the disease environment; it is because the people south of the border live with inferior sanitary conditions and lack decent health care.

But perhaps the residents are very different. Could it be that the residents of Nogales, Arizona, are grandchildren of migrants from Europe, while those in the south are descendants of Aztecs? Not so. The backgrounds of people on both sides of the border are quite similar. After Mexico became independent from Spain in 1821, the area around "Los dos Nogales" was part of the Mexican state of Vieja California and remained so even after the Mexican-American War of 1846-1848. Indeed, it was only after the Gadsden Purchase of 1853 that the U.S. border was extended into this area. It was Lieutenant N. Michler who, while surveying the border, noted the presence of the "pretty little valley of Los Nogales." Here, on either side of the border, the two cities rose up. The inhabitants of Nogales, Arizona, and Nogales, Sonora, share ancestors, enjoy the same food and the same music, and, we would hazard to say, have the same "culture."

Of course, there is a very simple and obvious explanation for the differences between the two halves of Nogales that you've probably long since guessed: the very border that defines the two halves. Nogales, Arizona, is in the United States. Its inhabitants have access to the economic institutions of the United States, which enable them to choose their occupations freely, acquire schooling and skills, and encourage their employers to invest in the best technology, which leads to higher wages for them. They also have access to political institutions that allow them to take part in the democratic process, to elect their representatives, and replace them if they misbehave. In consequence, politicians provide the basic services (ranging from public health to roads to law and order) that the citizens demand. Those of Nogales, Sonora, are not so lucky. They live in a different world shaped by different institutions. These different institutions create very disparate incentives for the inhabitants of the two Nogaleses and for the entrepreneurs and businesses willing to invest there. These incentives created by the different institutions of the Nogaleses and the countries in which they are situated are the main reason for the differences in economic prosperity on the two sides of the border.

Why are the institutions of the United States so much more conducive to economic success than those of Mexico or, for that matter, the rest of Latin America? The answer to this question lies in the way the different societies formed during the early colonial period. An institutional divergence took place then, with implications lasting into the present day. To understand this divergence we must begin right at the foundation of the colonies in North and Latin America."""

DZP = """༉ ཁ་ཙ་གི་ཉི་མ་འབྲུག་ཨིན་པས།། ད་རེས་ཀྱི་ཉི་མ་དཔལ་ཨིན་པས།། འགྲུབ་སྦྱོར་དཔལ་གཉིས་ཕུན་སུམ་ཚོགས།། དེ་བཟུམ་གྱི་དུས་སྐབས་བཟང་པོ་སྒྲིག་པའི་དུས་ལུ་ རྗེ་འགྲོ་བའི་མགོན་པོ་གཙང་པ་རྒྱ་རས་ཀྱི་ཞལ་ལས། ལེགས་པའི་ཕྱོགས་སུ་རྟེན་འབྲེལ་བཟང་པོར་སྒྲིག། ཕུན་སུམ་ཚོགས་པ་རང་གིས་བྱེད་པས་ཆོག། གསུང་དོ་བཟུམ་འབད་ དྲིན་ཅན་གྱི་རྩ་བའི་བླ་མ། ཡི་དམ་དཔའ་བོ་མཁའ་འགྲོ། སྲུང་མ་དམ་ཅན་རྒྱ་མཚོ་ཚུ་གིས་བསྐོར་ཏེ་ འགྲོ་བ་ལྷ་དང་བཅས་པའི་སྐྱབས་མགོན་དམ་པ་ཚུ་ མཆོད་ཁྲི་པད་མའི་སྟེང་ལུ་ དཀྱིལ་འཁོར་གྱི་བཀྱག་མ་སྒྲིབ། མར་མེ་གི་མདངས་མ་ཉམས། སྤོས་ཀྱི་དྲི་མ་ཡལ། ཁྲ་ཆེམ་ཆེ་བཞུགས་པའི་སྐུ་མདུན་ལུ་ དམ་ཚིག་གསེར་གྱི་བརྒྱུད་པ་ལུ་ གཡའ་ཡི་དྲི་མས་མ་གོས་པར་བླ་སློབ་དང་། རྒན་རབས་གོ་ཤེས་ཉན་ཤེས། གཟི་བརྗིད་ཆེ་ཏོག་ཏོ། བསོད་སྡེ་ཅན། ཚིག་ལུ་མནོན་ཡོད་མི་ཚུ་གིས་གྲལ་གྱི་མདུན་མགུ་མནན།

ན་ཚོད་རན་མི། འཇིག་རྟེན་གྱི་བྱ་བ་གཱ་ནི་ལུ་ཡང་སྦྱང་བ་ཐོབ་ཐོབ། སོ་ནམས་དང་བཟོ་རིགས་བཅུ་གསུམ་གྱི་ལཱ་ལུ་ངོམ་ནི་མེད་པར་ སྙིང་རུས་བསྐྱེད་མི་སྐལ་ལྡན་ཕོ་མོ་ཚུ་གིས་གཡས་གྲལ་བཅད། འཇིག་རྟེན་འདོད་དགུའི་གཏམ་ལུ་ཡེངས། ལང་ཚོ་དར་ལུ་བབས། མཛེས་འདོད་ཀྱི་སྒེག་ཆོས་ཅན། མིག་གི་རྣམ་འགྱུར་དང་ཁའི་སླབ་ཐངས་ཡང་སྐྱེངས་མི་ རིགས་རུས་ཡོན་ཏན་ སྟོབས་མངའ་ཐང་གི་འདྲེགས་ཏེ་སྤྱོད་མི་ ཕོ་གསར་མོ་གསར་ཚུ་གིས་གཡོན་གྲལ་བཅད།

ལུས་ལ་ན་ཚ་མེད། སེམས་ལུ་སྡུག་བསྔལ་མེད། ཨོག་ཁང་ཕྱུགས་ཀྱི་གང་། བར་ཐོག་འབྲུ་གིས་གང་། སྟེང་ཐོག་མི་གིས་གང་། མི་བརྒྱུད་ཆུ་ལས་རིང་། མི་ཚེས་ཉི་ཟླ་མཉམ། ཕྱུག་མཛོད་རྣམ་ཐོས་སྲས་དང་མཉམ་སྟེ། སྣང་བ་གུ་ཡངས། དགའ་བ་དང་སྐྱིད་པ་འབད་འཛོམས་ཏེ་ཡོད་པའི་སྐབས་འདི་ལུ་ རྟེན་འབྲེལ་ཕུན་སུམ་ཚོགས་པའི་ལོ་རྒྱུས་ཟུར་ཙམ་ཞུ་ནི་འདི་གིས་ ཕོ་བཟང་གེ་སར་རྒྱལ་པོའི་སྤྲུལ་པ་ མིང་པོ་ "ལྷག་ལས་དབང་པོ་" དང་ མོ་བཟང་སེང་ལྕམ་འབྲུག་མོའི་སྤྲུལ་པ་ ངོ་མིང་ "ཡིད་འོང་དཔལ་འཁྱིལ་" གཉིས་མཐུན་ལམ་ རྒྱུ་ནོར་ལོངས་སྤྱོད། བུ་བརྒྱུད། བྱ་བ་ལམ་འགྲོ། ཆོས་དང་འཇིག་རྟེན་ལ་སོགས་ཀྱི་བྱ་བ་གཱ་ནི་རང་བཙམ་ཟུང་གོང་ནས་གོང་དུ་འཕེལ་བའི་ཐབས་རྟེན་འབྲེལ་ཞུ་བ་ལགས་སོ།།"""


def mcq(key, stem, opts, ans, exp):
    return dict(key=key, real=True, type=M, topic="General knowledge", stem=stem, opts=opts, ans=ans, exp=exp)


def new(key, stem, opts, ans, exp):
    return dict(key=key, new=True, type=M, topic="General knowledge", stem=stem, opts=opts, ans=ans, exp=exp)


def top(key, topic, stem, kp, model, real=True, issues=None):
    d = dict(key=key, type=TOP, marks=10, topic=topic, stem=stem + " (10 marks)", key_points=kp, model=model)
    d.update(real=True) if real else d.update(new=True)
    if issues:
        d["issues"] = issues
    return d


Q = [
dict(key="A1", real=True, type=CS, marks=10, topic="Case study", group=G1, pos=1, stem=CASE + """

Question 1 (10 marks)
How do the two cities (the city of Nogales, Arizona and the city of Nogales, Sonora) differ despite the fact that these two cities are separated just by a fence?""",
     key_points=[("Income and education: household income in Sonora about one-third of Arizona; most adults in Arizona are high-school graduates and teenagers in school, unlike Sonora", 3),
                 ("Health and public services: Arizona - healthy, long-lived, Medicare, electricity, sewage, roads; Sonora - high infant mortality, shorter lives, poor roads and amenities", 3),
                 ("Law and order and business: Arizona - safe, investments secure; Sonora - high crime, risky to open a business, permits and bribes", 2),
                 ("Government: Arizona - democracy is second nature, government is the people's agent; Sonora - corruption and ineptitude, democracy only since 2000 (PRI rule)", 2)],
     model="""Although only a fence separates them, the two halves of Nogales differ in almost every aspect of life.

1. Income: the average household in Nogales, Arizona earns about $30,000 a year; in Nogales, Sonora it earns only about one-third of that.
2. Education: in Arizona most teenagers are in school and most adults have finished high school; in Sonora most adults have no high-school degree and many teenagers are out of school.
3. Health: Arizona's people are relatively healthy with high life expectancy, and the elderly have Medicare. In Sonora mothers worry about high infant mortality, sanitation and health care are poor, and people do not live as long.
4. Public services: Arizona has electricity, telephones, sewage, public health and good roads that residents take for granted; Sonora lacks many amenities and its roads are bad.
5. Law and order and business: people in Arizona live without fear for their safety or their investments. In Sonora crime is high, and opening a business means risking robbery and getting many permissions and paying bribes.
6. Government: for Arizona's residents the government is their agent; they can vote out mayors, congressmen, senators and the president, and democracy is second nature. Sonora's residents live daily with corrupt and inept politicians, and democracy came only after the political reforms of 2000 ended the PRI's control.

In short, the north enjoys prosperity, security and accountable government; the south does not."""),
dict(key="A2", real=True, type=CS, marks=10, topic="Case study", group=G1, pos=2, stem="""Question 2 (10 marks)
How could the two halves (city of Nogales, Arizona in the north and the city of Nogales, Sonora in the south) of what is essentially the same city be so different? What are the reasons for the differences?""",
     key_points=[("Not geography, climate or disease: same location and germs cross freely; health differs only because of sanitation and care", 2),
                 ("Not people or culture: shared ancestors, food, music and culture; area was Mexican until the Gadsden Purchase (1853)", 2),
                 ("The real reason - the border and its institutions: US economic institutions (free choice of jobs, schooling and skills, investment in technology, higher wages)", 3),
                 ("US political institutions (democracy, accountability, voting out leaders) so politicians provide services; different incentives for people and investors; roots in colonial history", 3)],
     model="""The authors first rule out the usual explanations.

1. Geography, climate and disease: the two halves share the same location and climate, and germs cross the border freely. Health differs only because the south has poorer sanitation and health care.
2. People and culture: the residents are not different peoples. Both sides share ancestors, food, music and, the authors suggest, culture. The area was Mexican until the Gadsden Purchase of 1853 extended the US border into it.

The real reason is the border itself, because it decides which institutions people live under:
3. Economic institutions: in the United States people can choose their occupations freely, get schooling and skills, and employers are encouraged to invest in the best technology, which raises wages. Property and investments are secure.
4. Political institutions: US citizens take part in democracy, elect their representatives and remove them if they misbehave, so politicians must provide public health, roads and law and order. In Mexico, corrupt one-party (PRI) rule lasted until 2000.
5. Incentives: these different institutions create very different incentives for residents, entrepreneurs and investors, which is the main cause of the gap in prosperity.

The authors trace these institutional differences back to how the colonies of North and Latin America were founded."""),
dict(key="A3", real=True, type=CS, marks=10, topic="Case study", group=G1, pos=3, stem="""Question 3 (10 marks)
In your opinion why are the institutions of the United States so much more conducive to economic success than institutions in Bhutan or, for that matter, the rest of the countries in the world?""",
     key_points=[("Features of US institutions: secure property rights, rule of law and contract enforcement, free markets and easy entry for new businesses", 3),
                 ("Political side: checks and balances, accountable elected leaders, free press, independent courts; rewards for innovation, education and finance (venture capital)", 3),
                 ("Comparison with Bhutan: strengths (stable, low-corruption governance, Constitution, free education and health) and limits (small private sector, permits and red tape, access to credit, hydropower dependence)", 3),
                 ("Own opinion/ conclusion with suggestions", 1)],
     model="""In my opinion, US institutions favour economic success because they are inclusive: they give most people both the opportunity and the incentive to work, invest and innovate.

1. Secure property rights and the rule of law: people and firms know their land, houses, businesses and ideas (patents) are protected, and contracts are enforced by courts. This encourages long-term investment.
2. Open markets: it is relatively easy to start a business and compete; finance such as banks and venture capital is available, so new ideas reach the market.
3. Accountable politics: power is divided among the president, Congress, independent courts and states, and leaders can be voted out. A free press exposes wrongdoing. Politicians therefore have to provide roads, schools and law and order.
4. Education and innovation: universities, research and freedom of movement attract talent from all over the world.

Bhutan: Bhutan has many strengths - a stable democracy under the Constitution, low corruption by regional standards, free education and health care, and policies guided by GNH. But its economy depends heavily on hydropower and the government; the private sector is small; getting licences and permits can be slow; access to credit and markets is limited; and many young people prefer government jobs to entrepreneurship.

Conclusion: no country's institutions are perfect, and the US also has inequality and political division. But Bhutan could learn by simplifying business rules, protecting property and contracts, strengthening courts and the media, and supporting innovation and private enterprise."""),

top("B1", "Topical issues: language policy", """Bhutan has over 20 distinct native languages, but only Dzongkha is taught formally in the school along with English as a second language. At the same time, the government expresses concern about other native languages being on the verge of extinction. Do you think it is time that Bhutan should consider reforming language education policy? Evaluate the pros and cons of including other native languages in the general education curriculum.""",
    [("Clear stand on reforming the policy", 2),
     ("Pros: preserves endangered languages, culture, oral literature and identity; children learn better in their mother tongue early on; respects diversity", 3),
     ("Cons: national unity and Dzongkha as national language; cost, lack of teachers, scripts and materials; heavier curriculum; many small languages; mobility of families", 3),
     ("Balanced conclusion/ practical suggestions (documentation, optional or early-grade use, community classes, Dzongkha Development Commission work)", 2)],
    """Bhutan's many native languages - such as Tshangla (Sharchopkha), Lhotshamkha, Khengkha, Bumthangkha, Kurtoepkha, Lakha, Brokpa and Monpa - carry the culture of their communities, but several are spoken by only a few thousand people or fewer and are being lost as children switch to Dzongkha and English.

My view: Bhutan should reform its policy carefully - not by making every language a school subject, but by giving them a place in education and the community.

Pros of including native languages:
1. Preservation: teaching a language is one of the best ways to keep it alive, with its songs, stories, rituals and knowledge of nature.
2. Better learning: research shows children understand concepts faster when early lessons use their mother tongue, and then learn other languages more easily.
3. Identity and respect: it values every community and strengthens pride in diversity within the nation.

Cons:
1. National unity: Dzongkha, the national language, helps unite the country; too many school languages could weaken it.
2. Practical limits: most native languages have no standard script, textbooks or trained teachers; preparing them would be costly.
3. Load on students: the curriculum is already heavy with Dzongkha, English and other subjects.
4. Mixed classrooms: in towns, one class may have speakers of many languages, and families move often.

Conclusion and suggestions: keep Dzongkha and English as the main languages, but document and record endangered languages, allow local languages in early grades or as optional clubs and community classes, train local teachers, and use radio, video and apps. This balances unity with the protection of Bhutan's linguistic heritage."""),
top("B3", "Topical issues: maternity leave", """Since 2008 Bhutan has emphasised that mothers should exclusively breastfeed their babies for the first six months. In March 2016 the Royal Civil Service Commission extended maternity leave for civil servants from three months to six months (and paternity leave from five to ten working days). Evaluate the benefits and the costs of this change for families, employers and the country. Should the same leave be given to women working in the private sector?""",
    [("Context: extension from 1 March 2016 to support six months' exclusive breastfeeding (low exclusive-breastfeeding rate)", 2),
     ("Benefits: child health and nutrition (immunity, less stunting and illness), mother's health and bonding, family wellbeing, long-term human capital, gender support, GNH", 3),
     ("Costs: absence and workload for offices and schools, cost of substitutes, possible bias against hiring women, especially in private firms", 3),
     ("Clear opinion on the private sector with reasons and practical suggestions", 2)],
    """In March 2016 the RCSC extended maternity leave for civil servants from three to six months and paternity leave from five to ten working days. The aim was to let mothers exclusively breastfeed for six months, as WHO recommends; at the time only about half of Bhutanese babies were exclusively breastfed.

Benefits:
1. Child health: breast milk gives complete nutrition and immunity, reducing infections, diarrhoea and stunting; healthy children learn better and become productive adults.
2. Mother's health and bonding: mothers recover fully after delivery and bond with their babies, lowering stress and postnatal depression.
3. Family and society: longer paternity leave lets fathers share care. In the long run healthier children reduce health costs and build human capital, in line with GNH.
4. Gender equality: women need not choose between career and child, which helps keep skilled women in the workforce.

Costs:
1. Offices, schools and hospitals lose staff for longer, so colleagues carry extra work or substitutes must be hired.
2. The government bears the cost of paid leave.
3. Some employers may hesitate to hire young women.

Private sector: I believe women in the private sector deserve similar protection, because every Bhutanese baby has the same needs. However, small firms cannot bear six months' pay alone. The government could share the cost through a social insurance fund, offer tax incentives, or allow a mix of paid and unpaid leave and flexible or part-time work after three months, with crèches and feeding breaks at the workplace.

Conclusion: the benefits for children and the nation outweigh the costs, provided workloads are planned and the cost is shared fairly.""",
    real=False, issues=["NEW: replaces 2015 Section II Q3, which asked whether leave should be extended to six months - done from 1 March 2016. Source: RCSC press release (NCWC), https://www.ncwc.gov.bt/notifications/135"]),
top("B4", "Topical issues: hydropower and the economy", """Hydropower is considered one of the backbones of Bhutan's economy. Successive governments have invested a huge share of the country's resources in building new hydropower projects, and most of the electricity generated is exported to India. However, concerns are being expressed within Bhutan: whether the economy depends too much on one source (hydropower) and one market; whether hydropower creates the kind and number of jobs Bhutan needs; and whether projects put large areas of land and natural habitat at risk. Should the Bhutan government shift its economic sustenance to other sectors?""",
    [("Stand: diversify rather than abandon hydropower; why hydropower matters (revenue, exports, clean energy, cheap power for industry)", 3),
     ("Concerns: over-dependence on one source and market, large debts and project delays/ cost overruns, few long-term jobs for Bhutanese, environmental and social impacts, dry-season shortages", 4),
     ("Other sectors with examples: agriculture, tourism, cottage and small industries, mining, ICT/ digital, solar and green industries; conclusion", 3)],
    """I believe Bhutan should not abandon hydropower but should steadily diversify so that it is no longer the only pillar of the economy.

Why hydropower matters: it is Bhutan's largest export and a major source of government revenue; it pays for free education and health care; it is clean, renewable energy that helps Bhutan remain carbon-negative; and it gives domestic industries cheap electricity.

The concerns are real:
1. Dependence on one source and one market: most surplus power is sold to India, so prices and demand depend on one buyer, and output falls in the dry winter months when rivers are low.
2. Debt and delays: projects are financed largely by loans, so hydropower makes up a large part of Bhutan's external debt; geological problems and cost overruns (as at Punatsangchhu) delay returns.
3. Jobs: construction employs many foreign workers, and once a plant runs it needs only a small skilled staff, while youth unemployment remains high.
4. Environment and society: dams and tunnels affect rivers, forests, fish and farmland, and climate change may alter river flows.

Other sectors to develop: high-value organic agriculture and agro-processing; sustainable high-value tourism; cottage and small industries and handicrafts; responsible mining; ICT and digital services; and new green ventures such as solar power and the planned Gelephu Mindfulness City.

Conclusion: hydropower should fund this diversification. Revenue can be invested in skills, entrepreneurship, infrastructure and other sectors that create jobs, so that the economy becomes more resilient.""",
    real=False, issues=["NEW: the 2015 Section II Q4 without its dated details ('the present PDP government', the 2015 export share). Facts in the answer are general - check figures if added."]),

mcq("C1", "Vodka, Galliano and orange juice are used to make which classic cocktail?", ["Harvey Wallbanger", "Boulevardier", "Margarita", "Bloody Mary"], 0, "A Harvey Wallbanger is a screwdriver (vodka and orange juice) topped with the Italian liqueur Galliano."),
mcq("C2", "Which children's classic book was written by Anna Sewell?", ["Famous classics for girls", "A best loved library", "Black Beauty", "A treasury of classic stories"], 2, "Anna Sewell wrote Black Beauty (1877), told from the point of view of a horse."),
mcq("C4", "Which river forms the eastern section of the border between England and Scotland?", ["Avon", "Tweed", "Tees", "Tyne"], 1, "The River Tweed forms part of the eastern Anglo-Scottish border before reaching the sea at Berwick-upon-Tweed."),
mcq("C5", "If cats are feline, what are sheep?", ["Bovidae", "Amphibia", "Arachnida", "Ovine"], 3, "'Ovine' is the adjective for sheep, as 'feline' is for cats (Bovidae is the family name, not the adjective)."),
mcq("C6", "For which fruit is the US state of Georgia famous?", ["Blueberry", "Grapes", "Peach", "Kiwi"], 2, "Georgia is known as 'the Peach State'."),
mcq("C7", "Which is the financial centre and main city of Switzerland?", ["Basel", "Zurich", "Geneva", "Bern"], 1, "Zurich is Switzerland's largest city and financial centre; Bern is the federal city (seat of government)."),
mcq("C8", "In which city was Martin Luther King assassinated in 1968?", ["Alabaster, Alabama", "Casa Grande, Arizona", "Memphis, Tennessee", "Bennett, Colorado"], 2, "Martin Luther King Jr. was shot on 4 April 1968 at the Lorraine Motel in Memphis, Tennessee."),
mcq("C9", "What is the word used to describe an animal/plant that is both male and female?", ["Hermaphrodite", "Transgender", "Intersex", "Androgynous"], 0, "An organism with both male and female reproductive organs (e.g. earthworms, many flowering plants) is a hermaphrodite."),
mcq("C10", "Who won six consecutive Wimbledon singles titles in the 1980s?", ["Jimmy Connors", "John McEnroe", "Martina Navratilova", "William Renshaw"], 2, "Martina Navratilova won six Wimbledon singles titles in a row, 1982-1987 (William Renshaw's six were in the 1880s)."),
mcq("C11", "In which country did the Mau Mau uprising (1952-60) occur?", ["Britain", "South Africa", "Cuba", "Kenya"], 3, "The Mau Mau uprising was a revolt against British colonial rule in Kenya."),
mcq("C12", "What does a numismatist study or collect?", ["Coins", "Teddy bears", "Stamps", "Post cards"], 0, "Numismatics is the study and collection of coins, banknotes and medals (stamp collecting is philately)."),
mcq("C13", "Which guitarist is known as Slow-hand?", ["Augus Young", "Jimmy Page", "Eric Clapton", "Buddy Guy"], 2, "'Slowhand' is the nickname of the English guitarist Eric Clapton."),
mcq("C14", "What is infant whale commonly called?", ["Cub", "Pup", "Calf", "Fawn"], 2, "A young whale is called a calf."),
mcq("C15", "Which term, usually applied to legal evidence, means 'at first sight'?", ["Docket", "Plaintiff", "Depositions", "Prima Facie"], 3, "'Prima facie' is Latin for 'at first sight' - evidence sufficient unless rebutted."),
mcq("C16", "What do the British call the vegetables that Americans call zucchini?", ["Marrow", "Pumpkin", "Courgettes", "Aubergine"], 2, "Zucchini are called courgettes in British English (aubergine is the British word for eggplant)."),
mcq("C17", "In which Dickens novel was Miss Havisham jilted on her wedding day?", ["A House to Let", "The Magic Fishbone", "Mrs Lirriper", "Great Expectations"], 3, "Miss Havisham, jilted at the altar, appears in Great Expectations (1861)."),
mcq("C18", "What is an otter's home called?", ["Holt", "Den", "Nest", "Coop"], 0, "An otter's den is called a holt (or couch)."),
mcq("C20", "The South Asian Association for Regional Cooperation (SAARC) was established on:", ["8 December 1985", "18 December 1985", "8 December 1975", "18 December 1975"], 0, "SAARC was founded in Dhaka on 8 December 1985 (SAARC Charter Day)."),
new("N1", "What is a young kangaroo called?", ["Cub", "Joey", "Kit", "Foal"], 1, "A baby kangaroo (and of other marsupials such as koalas and wallabies) is called a joey."),
new("N2", "What is a group of lions called?", ["A pack", "A herd", "A pride", "A school"], 2, "Lions live in social groups called prides."),

dict(key="D1", real=True, type=C, marks=8, topic="Dzongkha comprehension", issues=[DZ, SCAN], group=D1, pos=1, stem=DZP + """

ཡིག་རྒྱུགས་འདི་ལྷག་སྟེ་ འོག་གི་དྲི་བའི་ལན་ ཀ་ ཁ་ ག་ གསུམ་གྱི་ལན་ག་ར་བྲིས། (སྐུགས་ ༡༥)

ཀ༽ དྲི་བའི་ལན་འབྲི་ནི། (སྐུགས་ ༨)
༡ འགྲོ་བ་ལྷ་དང་བཅས་པའི་སྐྱབས་མགོན་དམ་པ་ཚུ་ ཟེརཝ་ད་ ག་དང་ག་ར་ཚུདཔ་སྨོ? (༢)
༢ གྲལ་གྱི་མདུན་མགོ་མནན་མི་ག་དང་ག་ར་ཨིན་ན? (༢)
༣ གཡས་གྲལ་བཅད་མི་དང་ གཡོན་གྲལ་བཅད་མི་གི་བར་ན་ ཁྱད་པར་ག་ཅི་འདུག? (༢)
༤ ཆོས་དང་འཇིག་རྟེན་གྱི་ལཱ་ལེགས་ཤོམ་འགྱོ་བཅུག་ཟེར་ སྨོན་ལམ་འདི་ག་ལུ་བཏབ་མས? (༢)""",
     key_points=[("༡ དྲིན་ཅན་གྱི་རྩ་བའི་བླ་མ། ཡི་དམ། དཔའ་བོ་མཁའ་འགྲོ། སྲུང་མ་དམ་ཅན་རྒྱ་མཚོ་ཚུ།", 2),
                 ("༢ བླ་སློབ་དང་ རྒན་རབས་གོ་ཤེས་ཉན་ཤེས་ གཟི་བརྗིད་ཆེ་ བསོད་སྡེ་ཅན་ ཚིག་ལུ་མནོན་ཡོད་མི་ཚུ།", 2),
                 ("༣ གཡས་གྲལ - ན་ཚོད་རན་ འཇིག་རྟེན་གྱི་ལཱ་ལུ་སྦྱང་བ་ཐོབ་ སྙིང་རུས་ཅན་གྱི་ སྐལ་ལྡན་ཕོ་མོ། གཡོན་གྲལ - ལང་ཚོ་དར་བབས་ འདོད་དགུའི་གཏམ་ལུ་ཡེངས་ མཛེས་འདོད་སྒེག་ཆོས་ཅན་ རིགས་རུས་ཡོན་ཏན་ལུ་འདྲེགས་མི་ ཕོ་གསར་མོ་གསར།", 2),
                 ("༤ ཕོ་བཟང་ ལྷག་ལས་དབང་པོ་ དང་ མོ་བཟང་ ཡིད་འོང་དཔལ་འཁྱིལ་ (ཆུང་མ་བསྡེབ་མི་ཟུང་) གཉིས་ལུ།", 2)],
     model="""༡ སྐྱབས་མགོན་དམ་པ་ཚུ་ ཟེརཝ་ད་ དྲིན་ཅན་གྱི་ རྩ་བའི་བླ་མ་དང་ ཡི་དམ་ དཔའ་བོ་མཁའ་འགྲོ་ དེ་ལས་ སྲུང་མ་དམ་ཅན་ རྒྱ་མཚོ་ཚུ་ ཚུདཔ་ཨིན།
༢ གྲལ་གྱི་ མདུན་མགོ་ མནན་མི་ཚུ་ བླ་སློབ་དང་ རྒན་རབས་ གོ་ཤེས་ཉན་ཤེས་ཅན་ གཟི་བརྗིད་ཆེ་ཏོག་ཏོ་ བསོད་སྡེ་ཅན་ ཚིག་ལུ་ མནོན་ཡོད་མི་ཚུ་ ཨིན།
༣ གཡས་གྲལ་བཅད་མི་ཚུ་ ན་ཚོད་རན་ཏེ་ འཇིག་རྟེན་གྱི་ ལཱ་ལུ་ སྦྱང་བ་ཐོབ་ཡོད་མི་ སོ་ནམས་དང་ བཟོ་རིགས་ཀྱི་ ལཱ་ལུ་ སྙིང་རུས་བསྐྱེད་མི་ སྐལ་ལྡན་ ཕོ་མོ་ཚུ་ཨིན། གཡོན་གྲལ་བཅད་མི་ཚུ་ ལང་ཚོ་ དར་ལུ་བབས་ཏེ་ འདོད་དགུའི་ གཏམ་ལུ་ཡེངས་མི་ མཛེས་འདོད་ཀྱི་ སྒེག་ཆོས་ཅན་ རིགས་རུས་ཡོན་ཏན་དང་ སྟོབས་ལུ་ འདྲེགས་མི་ ཕོ་གསར་ མོ་གསར་ཚུ་ཨིན། (རྒན་ཤོས་ ཉམས་མྱོང་ཅན་ དང་ གཞོན་ནུ་ ལང་ཚོ་ཅན་གྱི་ ཁྱད་པར།)
༤ སྨོན་ལམ་འདི་ ཕོ་བཟང་ གེ་སར་རྒྱལ་པོའི་ སྤྲུལ་པ་ ལྷག་ལས་དབང་པོ་ དང་ མོ་བཟང་ སེང་ལྕམ་འབྲུག་མོའི་ སྤྲུལ་པ་ ཡིད་འོང་དཔལ་འཁྱིལ་ གཉིས་ལུ་ བཏབ་ཨིན།"""),
dict(key="D2", real=True, type=C, marks=3, topic="Dzongkha comprehension", issues=[DZ, SCAN], group=D1, pos=2, stem="""ཁ༽ འོག་གི་མིང་ཚིག་ཚུ་ བརྗོད་ཚིག་བཟོ་ནི། ཡིག་རྒྱུགས་ནང་ལས་འབྲི་མི་ཆོག། (སྐུགས་ ༦x༠.༥=༣)
༡- གཟི་བརྗིད། ༢- མངའ་ཐང་། ༣- རྣམ་འགྱུར། ༤- རྟེན་འབྲེལ། ༥- དཀྱིལ་འཁོར། ༦- ཕྱུག་མཛོད།""",
     key_points=[("ཚིག་ ༦ ལུ་ བརྗོད་ཚིག་ ཀྲིག་ཀྲི་ (ཚིག་རེ་ལུ་ ༠.༥) - ཡིག་རྒྱུགས་ནང་ལས་ འདྲ་བཤུས་མེན་པ།", 3)],
     model="""༡ ཚེས་བཅུའི་ཉིནམ་ རྫོང་ཆེན་འདི་ གཟི་བརྗིད་ཆེ་ཏོག་ཏོ་སྦེ་ མཐོང་ཡི།
༢ རྒྱལ་པོ་གི་ མངའ་ཐང་ ཆེ་ཏོག་ཏོ་ཡོདཔ་ལས་ མི་སེར་ཚུ་ སྐྱིད་ཏོག་ཏོ་སྦེ་ སྡོདཔ་ཨིན།
༣ ཁོ་གི་ མིག་གི་ རྣམ་འགྱུར་ལས་ ཁོ་ དགའ་ཏོག་ཏོ་ ཡོདཔ་ ཤེས་ཚུགས།
༤ ལོ་གསརཔ་གི་ ཉིནམ་ རྟེན་འབྲེལ་གྱི་དོན་ལུ་ དཀར་ཕུད་ ཕུལ་ཡི།
༥ བླ་མ་གིས་ ལྷ་ཁང་ནང་ དཀྱིལ་འཁོར་ བཞེངས་ཏེ་ སྒྲུབ་མཆོད་ གནང་ཡི།
༦ ལཱ་ཤུལ་ ལེགས་ཤོམ་ ཐོན་མི་ ཚོང་པ་དེ་ ཕྱུག་མཛོད་ཅན་ཅིག་ ལུ་ འགྱུར་ཡི།"""),
dict(key="D3", real=True, type=C, marks=3, topic="Dzongkha comprehension", issues=[DZ, SCAN, "Item ༣ (རྒྱུ་ནོར): the passage uses རྒྱུ་ནོར་ལོངས་སྤྱོད་ itself; ལོངས་སྤྱོད་ (DDC Dictionary p.181) is accepted - a Dzongkha teacher should confirm the expected word."], group=D1, pos=3, stem="""ག༽ འོག་གི་མིང་ཚིག་ཚུ་གི་ གོ་དོན་ཆ་འདྲཝ་ཚུ་ ཡིག་རྒྱུགས་ནང་ལས་འཚོལ་ཏེ་བྲིས། (སྐུགས་ ༦x༠.༥=༣)
༡- གདོང་ཁར། ༢- བསོད་ནམས་ཅན། ༣- རྒྱུ་ནོར། ༤- བརྩོན་འགྲུས། ༥- ཚོས་གཞི་མ་ཡལ། ༦- ངག་གི་བཤད་པ།""",
     key_points=[("གདོང་ཁར → མདུན་ (སྐུ་མདུན་ / མདུན་མགུ)། བསོད་ནམས་ཅན → བསོད་སྡེ་ཅན། རྒྱུ་ནོར → ལོངས་སྤྱོད (to confirm)། བརྩོན་འགྲུས → སྙིང་རུས། ཚོས་གཞི་མ་ཡལ → མདངས་མ་ཉམས། ངག་གི་བཤད་པ → ཁའི་སླབ་ཐངས (ཚིག་རེ་ལུ་ ༠.༥)", 3)],
     model="གདོང་ཁར = མདུན་ (སྐུ་མདུན་ལུ)། བསོད་ནམས་ཅན = བསོད་སྡེ་ཅན། རྒྱུ་ནོར = ལོངས་སྤྱོད (to confirm)། བརྩོན་འགྲུས = སྙིང་རུས (DDC Dictionary p.312, p.747)། ཚོས་གཞི་མ་ཡལ = མདངས་མ་ཉམས། ངག་གི་བཤད་པ = ཁའི་སླབ་ཐངས (DDC Dictionary p.1035)།"),
dict(key="T1", real=True, type=T, marks=15, topic="Translation: English to Dzongkha", issues=[DZ, "Terms checked in the DDC Dzongkha-English Dictionary (2013); pages in the model answer."], stem="""དྲི་བ་གཉིས་པ། སྐད་སྒྱུར། (སྐུགས་ ༡༥)
འོག་གི་དབྱིན་སྐད་ནང་ཡོད་པའི་མིང་ཚིག་ཚུ་ རེ་རེ་བཞིན་དུ་ རྫོང་ཁའི་ཐོག་ལུ་ སྐད་སྒྱུར་འབད་དེ་བྲིས། (༡x༡༥=༡༥)
1- Emergency
2- Eminent jurist
3- Encroachment
4- Ensure
5- Entitled
6- Election commission
7- Election campaign
8- Election commissioner
9- Election petition
10- Election schedule
11- Electoral law
12- Election
13- Efficient
14- Efficiency
15- Effectiveness""",
     key_points=[("Terms 1-5 (Emergency, Eminent jurist, Encroachment, Ensure, Entitled) correctly rendered, 1 each", 5),
                 ("Terms 6-12 (election terms) correctly rendered, 1 each", 7),
                 ("Terms 13-15 (Efficient, Efficiency, Effectiveness) correctly rendered with correct spelling, 1 each", 3)],
     model="""1 Emergency = གློ་བུར་ཉེན་འཚུབ། (ཡང་ན་ ཚབས་རྡོལ།) (p.131, p.757)
2 Eminent jurist = ཁྱད་ལྡན་ཁྲིམས་ཀྱི་མཁས་མཆོག (p.76)
3 Encroachment = ཚུལ་མིན་བདག་བཟུང་། (ཡང་ན་ ཧམ་འཛུལ།) (p.764, p.1065)
4 Ensure = ངེས་བརྟན་བཟོ་བ། (p.206)
5 Entitled = ཐོབ་བདེན་བདེན། (p.368)
6 Election commission = བཙག་འཐུ་ལྷན་ཚོགས།
7 Election campaign = བཙག་འཐུའི་བརྡ་སྐུལ་ཁྱབ་སྤེལ། (campaign p.471)
8 Election commissioner = བཙག་འཐུའི་ལྷན་འཛིན། (commissioner p.1077)
9 Election petition = བཙག་འཐུའི་ཞུ་ཡིག (petition p.814)
10 Election schedule = བཙག་འཐུའི་གཏན་འབེབས་ལས་རིམ། (schedule p.321)
11 Electoral law = བཙག་འཐུའི་ཁྲིམས། (p.724)
12 Election = བཙག་འཐུ།
13 Efficient = འཇོན་ཚད་ལྡན་པ། (ཡང་ན་ འཇོན་ཏོག་ཏོ།) (p.274)
14 Efficiency = འཇོན་ཚད། (p.274)
15 Effectiveness = ཕན་ནུས། (ཡང་ན་ དོན་སྨིན།) (p.560, p.408)"""),
]

# ---- Founder rule (21 Nov 2026): older-year questions follow the marks of the LATEST paper (2025: Dzongkha
# comprehension 20, translation 15). The parts below are re-marked to fit; key points are scaled to match and the
# original marks are noted in the stem.
FIT = {'D1': 12, 'D2': 4, 'D3': 4}
for _q in Q:
    if _q["key"] in FIT:
        _old, _new = _q["marks"], FIT[_q["key"]]
        _kp = [(p, round(m * _new / _old * 2) / 2) for p, m in _q["key_points"]]
        _kp[0] = (_kp[0][0], _kp[0][1] + _new - sum(m for _, m in _kp))
        _q.update(marks=_new, key_points=_kp, stem=_q["stem"] + "\n\n(Marks: %s - set to the latest RCSC layout; the 2015 paper gave %s.)" % (_new, _old))
