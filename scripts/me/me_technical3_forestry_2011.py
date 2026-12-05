"""ME Technical Paper III (Subject Specialisation Paper), Forestry, BCSE 2011 - real paper (RCSC PDF; exam held 30 October
2011). The PDF has a text layer; all 9 pages are present (instructions, MCQs on pages 2-7, short answers on page 7, cases on
pages 8-9). No figures in this paper.
Layout: the 2011 paper already matches the latest (2024, STANDARD) layout - 30 MCQs x 1, four short answers x 5 and two
50-mark case studies (answer one); case question marks as printed (Case I 25 + 20 + 5; Case II 10 + 25 + 15). No re-layout.
MCQ repeats of questions already live for Forestry (recorded as 2011 appearances, NOT loaded and NOT padded): 11 (deciduous oak
- Quercus griffithii = 2022 MCQ 6), 19 (2 hectares = 20,000 m2 = 2023 MCQ), 28 (pine tapped for resin/ turpentine - chir pine =
2018 MCQ).
Kept although similar: MCQ 16 (bamboo flowers once in a lifetime) - the only similar live items are NEW questions Claude wrote
(2022 N3, 2023 N2), so the real RCSC item is kept; MCQ 18 (die-back in Paro/ Thimphu plantations - blue pine) - the live 2023/
2024 cases describe pine die-back and ask how to manage it, not which species; short answer 3 (Tala's plantation of dry sites in
the Wang basin) - the live pine die-back cases ask whether to keep planting on those die-back sites, in a different setting;
short answer 1 (basal area) - the live 2024 MCQ (DBH 40 cm) is a NEW question.
Tidy-ups: Case I heading "Shemgang" -> "Zhemgang"; 8 'cluster of three leave needles,' -> 'needles in clusters of three?'; 12 'Tetracentron sinensis' ->
'Tetracentron sinense' (correct name).
Replaced (marked new): 1 (Director of DoFPS in 2011 - out of date), 4 (share of protected areas and corridors - 2011 figure,
now 51.44% after later changes), 5 (Chief Forest Officer of the Wildlife Division in 2011 - out of date), 6 (year the Forest
Research Division at Taba was set up - could not be confirmed; the division has since been reorganised), 7 (number of temperate
pines in Bhutan - sources differ on P. bhutanica/ P. densata), 9 (number of territorial divisions - out of date after the 2023
restructuring), 10 (basal area of a 56 cm tree - the correct value 2,463.0 cm2 matches no option exactly; the intended
2,464.52 is wrong), 15 (bamboo used by farmers of Nobding, Sephu and Rukubji - could not be confirmed on the web), 17 (period
allowed for cordyceps collection - the rules have changed since 2004 and the current period could not be confirmed), 20
(plant for 'Dhey-kap' paper - name garbled in the paper and the answer could not be confirmed), 22 (number of White-bellied
Herons in Bhutan in 2011 - out of date), 23 (release date of a captive-bred heron - a 2011 news detail), 26 (silvicultural
system for private forests - more than one option can be defended), 27 (validity of a community forest management plan - 10
years under the 2006/2017 rules, but the 2023 Rules could not be checked), 29 (DBH 'is measured to calculate' - basal area and
volume both use it, two options defensible). 12 real + 15 new = 27 MCQs load.
Web check: MCQ 2 (first PES pilot) - BBS, 'PES pilot project ... Yakpugang Community Forest, Monggar ... in 2010',
https://www.bbs.bt/news/?p=37351 ; key d. The month (December 2010) in the stem was not confirmed - flagged. MCQ 27 checked:
UBC wiki 'Community Forest Management in Dozam, Bhutan' (10-year plans), https://wiki.ubc.ca/Course:FRST270/Wiki_Projects/Community_Forest_Management_in_Dozam_Bhutan
and the 2023 Rules listing https://leap.unep.org/en/countries/bt/national-legislation/forest-and-nature-conservation-rules-and-regulations-2023
- the current term was not found, so it was replaced. MCQ 15: BBS on yula bamboo craft, https://www.bbs.bt/news/?p=148148 -
species for these villages not confirmed, replaced.
To check by a forester: MCQ 2 (date), MCQ 25 (Quercus lamellosa as the oak of the humid forest), the Case I/ II model answers
(opinion questions - the keys give balanced points), and the 2011 statement that tseri has been phased out (still true in
policy; see the model answer).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy, json as _json
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Forestry): BCSE 2011, batch 1"
GROUP_TAG = "forest2011"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "forestry"
ADDS_TO_PAPER = True  # 2024 is the latest Forestry paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2011 Main Examination, Technical Paper III, Forestry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Forestry"

_M = [
    (1, "The present director of Department of Forest and Park Services is:", ["Mr. Dawa Tshering", "Mr. Ugyen Thinlay", "Mr. Karma Dukpa", "Mr. Sangay Thinlay"]),
    (2, "Watershed Management Division under the Department of Forest and Park Services for the first time has launched a Payment for Environmental Services (PES) pilot scheme on December 1, 2010 in:", ["Paro", "Phobjikha", "Thimphu", "Mongar"]),
    (3, "The scientific name of Lemon Grass used for extraction of Lemon Oil:", ["Cymbopogon flexuosus", "Cymbopogon bhutanicus", "Cymbopogon munroi", "None of the above"]),
    (4, "The total percentage of protected areas and biological corridors consists of:", ["42.71 %", "50.00 %", "51.50 %", "51.32 %"]),
    (5, "The present Chief Forest Officer of Wild-life Division, Department of Forest and Park Services is:", ["Dr. Sonam Wangyel Wang", "Dr. Sangay Wangchuk", "Dr. D.B. Dhital", "None of the above"]),
    (6, "Forest Research Division of the Department of Forest and Park Services was established at Taba in the year:", ["1952", "1972", "1992", "1987"]),
    (7, "How many temperate Pinus species are found in Bhutan?", ["1", "5", "4", "3"]),
    (8, "Among the different Pinus species found in Bhutan, which pine has needles in clusters of three?", ["Pinus wallichiana", "Pinus bhutanica", "Pinus roxburghii", "None of the above"]),
    (9, "How many territorial divisions are there under the Department of Forest and Park Services?", ["10", "11", "15", "12"]),
    (10, "Exbucklandia populnea tree was measured for its total height and diameter at breast height (DBH). It has a DBH of 56 cm and a total height of 27 m. Thus its total basal area was calculated as:", ["2465.00 cm2", "2357.00 cm2", "2464.52 cm2", "None of the above"]),
    (11, "One of the following Quercus species (oak) is a deciduous oak.", ["Quercus oxyodon", "Quercus semecarpifolia", "Quercus lamellosa", "Quercus griffithii"]),
    (12, "One of the following primitive plants belongs to one family, one genus and one species.", ["Tetracentron sinense", "Magnolia campbellii", "Taxus baccata", "Juniperus recurva"]),
    (13, "Science of preserving animal parts, particularly skin, as a museum specimen or trophy is called:", ["Taxidermy", "Dermatology", "Taxonomist", "Ornithology"]),
    (14, "Which of the tree species mentioned below is relatively drought resistant?", ["Tsuga dumosa", "Quercus glauca", "Pinus roxburghii", "None of the above"]),
    (15, "The farmers of Nobding, Sephu and Rukubji extensively used the following natural resource (NTFP) making bamboo products:", ["Yushania microphylla", "Thamnocalamus spathiflorus", "Borinda grossa", "Dendrocalamus sikkimensis"]),
    (16, "Bamboo flowering is a natural phenomenon and it occurs once in every:", ["Decade", "Life time", "50 years", "Alternate year"]),
    (17, "Collection of Ophiocordyceps sinensis, a high value, low volume NTFP resource was legalized in 2004 to uplift livelihood of farmers in cordyceps growing areas. For how long the farmers are allowed to collect Cordyceps?", ["1 month", "2 months", "3 months", "1.5 month"]),
    (18, "A series of die-back was observed over a decade in the plantation forest in two western Dzongkhags of Paro and Thimphu. Which tree species was affected?", ["Abies densa", "Quercus lanata", "Quercus griffithii", "Pinus wallichiana"]),
    (19, "The equivalent of 2 hectares is:", ["2000 m2", "200 m2", "20000 m2", "20 m2"]),
    (20, "The plant species used as raw materials for traditional paper making belongs to the family Thymeleaceae. The two types of paper produced are Dhey-kar and Dhey-nap. Which plant produces Dhey-kap?", ["Daphne bholua", "Daphne sureil", "Daphne involucrata", "Edgeworthia gardneri"]),
    (21, "Royal Society for Protection of Nature (RSPN) has been a key player in conservation of endangered bird in Phobjikha valley. The endangered bird is:", ["Ardea insignis", "Lophura leucomelanos", "Grus nigricollis", "Tragopan satyra"]),
    (22, "The global population of critically endangered White-bellied Heron is less than 200 and Bhutan alone has:", ["30", "26", "27", "50"]),
    (23, "The Juvenile White-bellied Heron hatched under captive breeding was 134 days old when it was released on:", ["10th September 2011", "15th September 2011", "20th September 2011", "17th September 2011"]),
    (24, "The deciduous conifer of Bhutan is:", ["Larix griffithii", "Abies densa", "Picea spinulosa", "Tsuga dumosa"]),
    (25, "One of the following Quercus species (Oak) is found in the humid forest of Bhutan Himalaya:", ["Quercus lanata", "Quercus semecarpifolia", "Quercus griffithii", "Quercus lamellosa"]),
    (26, "In a private forest, the most suitable silvicultural system will be:", ["Group selection cutting", "Strip clear cutting", "Patch cutting", "Single tree selection cutting"]),
    (27, "The validity of a Management Plan of any community forests is for", ["20 years", "15 years", "3 years", "10 years"]),
    (28, "Resin which is commercially tapped for manufacturing turpentine is mainly tapped from:", ["Blue pine", "Hemlock", "Fir", "Chirpine"]),
    (29, "Diameter at breast height (DBH) of tree above 1.3 m from the ground is measured to calculate:", ["Total height", "Basal area", "Volume", "None of the above"]),
    (30, "The widely accepted tree line of Bhutan is at:", ["3000 m a.s.l.", "2000 m a.s.l.", "5000 m a.s.l.", "4000 m a.s.l."]),
]
MCQ = _json.dumps([{"n": n, "stem": s, "opts": o} for n, s, o in _M], ensure_ascii=False)

CHECK = "Answer key not verified: Bhutan-specific forestry fact - a forester must confirm it before publishing."
KEY = {
    2: ("d", "Bhutan's first PES pilot was set up in 2010 at Yakpugang Community Forest, Mongar: the community protects the watershed of Mongar town's drinking water and the municipality pays it every year (BBS)."),
    3: ("a", "Lemongrass oil in Bhutan is distilled mainly from wild Cymbopogon flexuosus (East Indian lemongrass), an important NWFP in eastern Bhutan."),
    8: ("c", "Chir pine (Pinus roxburghii) has needles in clusters of three; blue pine (P. wallichiana) and Bhutan pine (P. bhutanica) have five."),
    12: ("a", "Tetracentron sinense is the only species of its genus, and of its own family (Tetracentraceae) in the traditional classification - a primitive, vesselless angiosperm tree."),
    13: ("a", "Taxidermy is the preparing, stuffing and mounting of animal skins for display or study."),
    14: ("c", "Chir pine grows on dry, hot, fire-prone slopes of the river valleys and is the most drought-tolerant of these; hemlock and Quercus glauca need moist sites."),
    16: ("b", "Most bamboos flower gregariously only once in their lifetime (after many years) and then die (monocarpic)."),
    18: ("d", "The die-back in the Paro-Thimphu (Pachu-Wangchu) plantations affected mainly blue pine (Pinus wallichiana), linked to dry sites and low soil moisture."),
    21: ("c", "Grus nigricollis is the Black-necked Crane, which winters in Phobjikha; RSPN runs its conservation programme there. Ardea insignis is the White-bellied Heron."),
    24: ("a", "Larix griffithii (Himalayan larch) is Bhutan's only deciduous conifer - it sheds its needles in winter."),
    25: ("d", "Quercus lamellosa is a large evergreen oak typical of the humid (wet) cool broadleaved forests; Q. griffithii and Q. lanata grow on drier sites and Q. semecarpifolia at high altitude."),
    30: ("d", "The tree line in Bhutan is generally put at about 4,000 m (locally up to about 4,500 m on sheltered slopes), above which alpine scrub and meadows take over."),
}
FLAG = {2, 25}
T = TOPIC
Q = mcqs(MCQ, KEY, T)
for q in Q:
    if int(q["key"][1:]) in FLAG: q["issues"] = [CHECK]
Q += [
    new_mcq(1, T, "Bhutan's first National Forest Policy, which set the aim of keeping at least 60% of the country under forest, was adopted in:", ["1952", "1969", "1974", "1995"], "c",
            "The National Forest Policy of 1974 set the 60% forest-cover goal (later written into Article 5 of the Constitution); 1952 is when the forest department began, 1969 the Bhutan Forest Act, 1995 the Forest and Nature Conservation Act."),
    new_mcq(2, T, "Jigme Khesar Strict Nature Reserve, the only strict nature reserve in Bhutan, lies in which dzongkhag?", ["Haa", "Gasa", "Trashiyangtse", "Zhemgang"], "a",
            "Jigme Khesar Strict Nature Reserve (formerly Torsa Strict Nature Reserve) is in western Haa, on the borders with Sikkim and Tibet."),
    new_mcq(3, T, "Royal Manas National Park forms a transboundary conservation area with which protected area in India?", ["Manas National Park (Assam)", "Kaziranga National Park", "Namdapha National Park", "Sundarbans National Park"], "a",
            "Royal Manas National Park adjoins Manas National Park and Tiger Reserve in Assam across the Manas river - together the 'Transboundary Manas Conservation Area'."),
    new_mcq(4, T, "A diameter tape (D-tape) used in forest inventory is graduated so that, when wrapped round the stem, it reads directly the tree's:", ["Diameter", "Height", "Age", "Crown width"], "a",
            "The D-tape measures the girth but its scale is divided by pi, so the diameter (e.g. DBH) is read directly."),
    new_mcq(5, T, "The needles of blue pine (Pinus wallichiana) are borne in clusters (fascicles) of:", ["One", "Two", "Three", "Five"], "d",
            "Blue pine is a five-needle (white) pine with long, soft, drooping needles; chir pine has three needles per cluster."),
    new_mcq(6, T, "In Bhutan, the term 'tsamdro' refers to:", ["Registered grazing land (pasture)", "Forest patches kept for leaf-litter collection", "Land under shifting cultivation", "Irrigated wetland (paddy) fields"], "a",
            "Tsamdro is grazing land (pasture); sokshing is a leaf-litter forest, tseri is shifting-cultivation land and chhuzhing is wetland (paddy) land."),
    new_mcq(7, T, "In a 0.1 ha sample plot, the basal areas of all the trees add up to 2.5 m2. The basal area per hectare of the stand is:", ["0.25 m2/ha", "2.5 m2/ha", "25 m2/ha", "250 m2/ha"], "c",
            "Per-hectare value = plot value / plot area = 2.5 m2 / 0.1 ha = 25 m2/ha."),
    new_mcq(8, T, "Which of the following is a non-wood forest product (NWFP)?", ["Wild mushrooms collected from the forest", "Sawn timber", "Fencing poles", "Firewood"], "a",
            "NWFPs are goods of biological origin other than wood from forests - mushrooms, cane, bamboo shoots, medicinal plants, lemongrass oil; timber, poles and firewood are wood products."),
    new_mcq(9, T, "The national tree of Bhutan is the:", ["Himalayan cypress (Cupressus torulosa)", "Blue pine (Pinus wallichiana)", "East Himalayan fir (Abies densa)", "Tree rhododendron (Rhododendron arboreum)"], "a",
            "The cypress (tsenden, Cupressus torulosa) is Bhutan's national tree, often planted near dzongs and temples."),
    new_mcq(10, T, "Bark and needles of the Himalayan yew (Taxus) are valued because they contain:", ["Taxol (paclitaxel), an anti-cancer drug", "Quinine, an anti-malarial drug", "Morphine, a pain killer", "Artemisinin, an anti-malarial drug"], "a",
            "Taxus species contain taxanes such as paclitaxel (Taxol), used against breast, ovarian and lung cancers; over-harvesting has made the yew threatened."),
    new_mcq(11, T, "Besides Phobjikha, the other main wintering site of the Black-necked Crane in Bhutan is:", ["Bumdeling, Trashiyangtse", "Royal Manas, Sarpang", "Haa valley", "Samtse"], "a",
            "Black-necked Cranes winter mainly in Phobjikha (Wangdue Phodrang) and Bumdeling (Trashiyangtse), with smaller numbers in Bumthang and elsewhere."),
    new_mcq(12, T, "The annual Black-necked Crane Festival at Gangtey Gonpa, Phobjikha, is held on:", ["11 November", "21 March", "5 June", "2 June"], "a",
            "The festival, organised with RSPN, is held every 11 November (the birth anniversary of the Fourth King) to celebrate the cranes' arrival and raise awareness."),
    new_mcq(13, T, "A silvicultural system in which the mature stand is removed in two or more fellings so that the new crop is established under the shelter of the old trees is the:", ["Shelterwood system", "Clear-felling system", "Coppice system", "Selection system"], "a",
            "In the shelterwood (uniform or group) system, regeneration fellings open the canopy in stages so seedlings establish under the old trees before final removal."),
    new_mcq(14, T, "Community forestry in Bhutan was first given a clear legal basis by the:", ["Forest and Nature Conservation Act, 1995", "Bhutan Forest Act, 1969", "Land Act, 2007", "National Forest Policy, 1974"], "a",
            "The Forest and Nature Conservation Act 1995 provided for social and community forestry, allowing Government Reserved Forest to be handed to communities under approved management plans."),
    new_mcq(15, T, "An increment borer is used in forestry to:", ["Extract a wood core to count growth rings and find age and growth rate", "Measure tree height", "Measure crown cover", "Measure bark thickness only"], "a",
            "The hollow increment borer takes a thin core from bark to pith; the rings give the tree's age and its diameter growth (increment)."),
]
Q += [
    saq(1, T, """Evergreen broad-leaved forest was studied to understand the broad-leaved forest ecology and growth dynamics. During the field survey, Lithocarpus pachyphylla was measured. It has a diameter at breast height (DBH) of 245.5 cm and a height of 30 m.
Calculate the total basal area of Lithocarpus pachyphylla in m2.""",
        [("Formula: basal area = pi x D^2 / 4 (or pi r^2), D = DBH in metres; height is not needed", 2),
         ("Conversion: DBH 245.5 cm = 2.455 m (r = 1.2275 m)", 1),
         ("Working: 3.1416 x 2.455^2 / 4 = 0.7854 x 6.0270 = about 4.73 m2 (4.734 m2), with unit", 2)],
        """Basal area is the cross-sectional area of the stem at breast height (1.3 m):
BA = pi x DBH^2 / 4 (the height of 30 m is not needed).
DBH = 245.5 cm = 2.455 m.
BA = 3.1416 x (2.455)^2 / 4 = 3.1416 x 6.0270 / 4 = 0.7854 x 6.0270 = 4.73 m2 (4.734 m2).
So the basal area of the Lithocarpus pachyphylla tree is about 4.73 m2 - a very large, old tree."""),
    saq(2, T, """Phobjikha valley is an important habitat for endangered Black-necked Crane particularly as a roosting site during winter. On the other hand, the farmers cultivate potato and keep cattle. The wide valley is also a place for tourist attraction resulting in introduction of resorts and hotels. For all these developmental activities, road networks are inevitable.
You as environmentalist and forester, what are the likely impacts on the future wet-land habitat of Phobjikha valley? Will the Black-necked Crane population likely to increase or decrease?""",
        [("Habitat impacts: drainage/ conversion of marsh to potato fields and buildings, roads fragmenting the valley, sedimentation and changed water flow, fertiliser/ pesticide and sewage pollution, overgrazing and trampling, spread of dwarf bamboo/ shrubs, power lines, noise and disturbance from tourists, waste", 2.5),
         ("Prediction: if unmanaged, the cranes' roosting and feeding areas shrink and disturbance grows, so the population using Phobjikha is likely to decrease (or shift elsewhere)", 1.5),
         ("But with zoning and management (Ramsar site since 2016, RSPN, underground power lines, crane-friendly farming, ecotourism rules) numbers can stay stable or increase - balanced view", 1)],
        """Likely impacts on the wetland:
- Loss of habitat: marshes and feeding areas drained or converted into potato fields, resorts, hotels and houses; roads cut through the valley and fragment it.
- Changed hydrology and pollution: roads and drains change water flow and dry the wetland; erosion brings sediment; fertilisers, pesticides, sewage and solid waste from farms, hotels and tourists pollute the water.
- Grazing and vegetation change: overgrazing and trampling by cattle, and the spread of dwarf bamboo and shrubs where grazing stops, change the open marsh the cranes need.
- Disturbance: traffic, noise, lights, tourists approaching roosts, dogs, and power lines (collision risk).
Crane population: if development continues without control, the roosting and feeding area shrinks and disturbance rises, so the number of Black-necked Cranes wintering in Phobjikha is likely to decrease, or the birds will move elsewhere. If the valley is managed well - wetland zoning and protection (it became a Ramsar site in 2016), crane-friendly farming and benefit sharing with farmers, underground power lines, controlled tourism and building rules, waste management - the population can remain stable or even increase."""),
    saq(3, T, """Tala Hydro Power Project (THPA) as a stakeholder of the Wang River Basin is investing certain amount of budget in rehabilitation of the River Basins between Paro and Thimphu. The budget is mainly used for plantation of the dry open sites.
Is it a good investment to do plantation in climatically dry sites? State your reason for the answer.""",
        [("Position: large-scale plantation of climatically dry sites is generally a poor investment unless species and methods are matched to the site (balanced answer accepted)", 1),
         ("Reasons: low rainfall and soil moisture, high evapotranspiration, shallow/ poor soils, frost, grazing and fire -> high seedling mortality and repeated die-back of planted pines in the Paro-Thimphu valleys; dry sites may be natural grass/ scrub; little gain for the river flow", 2.5),
         ("Better use: protect the existing forest and natural regeneration in the catchment, soil and water conservation (check dams, trenches), grazing control and fire protection, drought-hardy native species/ shrubs and grasses, planting only on moister micro-sites, PES with upstream communities", 1.5)],
        """In my view it is not a good investment to plant extensive dry, open sites as is commonly done, unless the approach is changed.
Reasons: the dry inner valleys between Paro and Thimphu lie in a rain shadow, with low rainfall, low soil moisture, high evapotranspiration, shallow stony soils, frost, grazing and fire. Seedlings planted there suffer high mortality, and earlier blue pine and chir pine plantations in these valleys have repeatedly died back. Many such sites are naturally grassland or scrub, and forcing a closed forest there may not improve the river flow, which is what the hydropower project needs - a tree plantation can even use more water.
A better investment for THPA would be: protecting the existing forests and natural regeneration in the catchment; soil and water conservation (check dams, contour trenches, gully plugging); controlling grazing and fire; planting only moister micro-sites with drought-hardy native species, shrubs and grasses; and paying upstream communities to protect the watershed (a PES scheme)."""),
    saq(4, T, """Bhutan Board Products Limited Company (BBPL) after harvesting humid evergreen broad-leaved trees at Gedu-Darla region started planting Cryptomeria japonica, exotic conifer species in the harvested area.
What is your opinion on the approach by BBPL?""",
        [("Opinion: replacing natural humid broadleaved forest with an exotic conifer monoculture is not a sound approach (a balanced view noting its benefits is acceptable)", 1),
         ("Against: loss of native biodiversity and relict/ endemic species, monoculture habitat poor for wildlife, risk of pests/ diseases and invasiveness, changes to soil (acidification) and water, loss of NWFPs and fodder for local people; against the policy of native species and conservation", 2),
         ("For: fast growth, quick restocking of cleared land, raw material supply for the board factory, erosion control", 1),
         ("Better: natural/ assisted regeneration and enrichment with native species, mixed plantations, limit exotics to degraded sites, sustainable harvesting (selection/ group felling), EIA", 1)],
        """Opinion: the approach is not appropriate for the long term. Planting an exotic conifer monoculture (Cryptomeria japonica) after clear-felling humid evergreen broadleaved forest replaces a very rich natural forest with a simple plantation.
Problems: loss of native tree species, including relict and endemic broadleaves, and of the habitat they give to birds, mammals and other life; a monoculture is more open to pests, diseases and wind damage; Cryptomeria may spread outside the plantation; the needle litter acidifies the soil and changes the water regime; local people lose fodder, NWFPs and leaf litter; it goes against the policy of conserving natural forests and using native species.
Benefits that BBPL would point to: Cryptomeria grows fast, quickly restocks the harvested land, provides raw material for the board factory and protects the soil from erosion.
Better approach: rely on natural and assisted regeneration and enrichment planting with native broadleaved species, use mixed plantations, keep exotics only on already degraded sites, harvest by selection or group felling instead of clear-felling, and carry out an environmental assessment before harvesting."""),
]

C1 = """CASE STUDY I: Secondary succession and soil development in tseri-farming system (shifting cultivation), Zhemgang, southern Bhutan
Secondary succession of vegetation after the tseri-farming system (shifting cultivation) was investigated in the Buli region, Zhemgang. The tseri is maintained as a 12-year rotational cycle with major crops of finger millet or buckwheat. After one or two years of cropping, fallow phases start from herbaceous vegetation up to 4 years, and then are gradually replaced by closed forest. The total flora of this successional series amounted to about 250 species with equal proportions of herbaceous and tree species. The fallow periods can be divided into five stages including the climax stage as the control. The first two herbaceous stages of annual and perennial species last 4 years with high pH, low organic matter and high available phosphorus, though the site characteristics fluctuate greatly. After the herbaceous stages, woody species make a closed canopy and reach 15-20 m tall at 10-12 years. Woody life-forms change from deciduous/ evergreen shrubs to evergreen broad-leaved trees, and soils become more acidic; soil organic carbon (C) is often high but total nitrogen (N) is still low (stagnating periods for the soils). Around 20 years, the forest changes in structural organisation, with emergents protruding above the main canopy, and the community height (35 m) reaches nearly 70% of the climax forest; the soil becomes more acidic and both C and N reach the level of the climax forest. According to this pattern, it is concluded that 12 years of fallow in tseri is critically balanced for rotational use without too much labour input to maintain sustainably.
On the other hand, the Government has already phased out shifting cultivation, considering the practice of shifting cultivation unsustainable and destructive to the forest."""
Q += case(GROUP_TAG, 1, T, C1, items=[
    ("Question 1. As a forester, do you support the statement of phasing out Tseri practice (shifting cultivation) in Bhutan? Is Tseri cultivation a destructive or sustainable practice? Discuss your points.", 25,
     [("Clear position with justification (either view accepted if argued): tseri is sustainable when the fallow is long enough (about 12 years or more) and population pressure is low, destructive when fallows are shortened", 4),
      ("Evidence from the case for sustainability: forest returns - closed canopy 15-20 m at 10-12 years, 70% of climax height and climax C and N levels by about 20 years; about 250 species; mosaic of fallow stages increases landscape diversity; low labour, no chemical inputs; traditional knowledge", 7),
      ("Arguments for destructiveness/ phase-out: burning and clearing causes soil erosion on steep slopes, nutrient loss (N stays low, soils acidify), loss of forest cover and carbon, fire escape, habitat fragmentation; low yields; rising population shortens fallows; land tenure/ Land Act registration, forest policy (60% cover)", 7),
      ("Forester's balanced conclusion: support phasing out only where fallows are too short or slopes fragile; otherwise regulate and improve - keep adequate fallow, improved fallows with nitrogen-fixing species, agroforestry, terracing, community forests, fire control; with alternatives provided to farmers", 5),
      ("Structure: clear introduction, discussion and conclusion; use of terms (secondary succession, fallow, climax)", 2)],
     """Answer (a balanced, argued view is expected; either position is accepted if well supported).
Introduction: tseri (shifting cultivation) clears and burns a forest patch, crops it for 1-2 years and then leaves it fallow so that the forest and soil recover through secondary succession. Whether it is destructive depends on the length of the fallow and on population pressure.
Why it can be sustainable (evidence from the case): with a 12-year rotation the forest returns - herbs dominate for 4 years, woody species form a closed canopy 15-20 m tall at 10-12 years, and by about 20 years the community reaches 70% of climax height with soil carbon and nitrogen back to climax levels. About 250 species occur in the successional series, and the mosaic of fields and fallows of different ages adds landscape diversity and habitat. The system needs no chemical fertilisers, little labour, and is based on long traditional knowledge; the study concludes that a 12-year fallow is critically balanced.
Why it is seen as destructive: clearing and burning on steep slopes exposes soil to erosion during the monsoon; nutrients are lost with burning and leaching; total nitrogen remains low and soils acidify during the fallow; fire can escape into the surrounding forest; forest cover and carbon stocks fall at any one time; habitat is fragmented; crop yields are low. As population grows, fallows are shortened (to 3-6 years) and the forest cannot recover, leading to degraded scrub and grassland. The Land Act and forest policy (60% forest cover, tseri land registered as dryland or returned to the state) also aim to end it.
Conclusion as a forester: I would support phasing out tseri where fallows have become too short or slopes are fragile, but not a blanket ban without alternatives. Where it continues it should be regulated and improved: keep fallows of at least 12-15 years, use improved fallows with nitrogen-fixing trees, agroforestry and terracing, fire lines and controlled burning, and convert suitable land to permanent cultivation with support for farmers (irrigation, seeds, markets), while the rest is returned to forest or community forest management."""),
    ("Question 2. If you are a farmer practising Tseri, what is your opinion on the Government's policy of phasing out Tseri and converting it to permanent cultivation fields? Please discuss your points.", 20,
     [("Farmer's concerns: tseri is my traditional livelihood and food source (millet, buckwheat, maize), suited to steep, poor land; permanent fields need terracing, irrigation, fertiliser, labour and money; yields may fall without fallow; loss of land if tseri is taken back by the state", 6),
      ("Social and cultural points: traditional knowledge, rituals, crop diversity and local varieties, shared labour; fear of food shortage and debt; few alternative jobs in remote villages", 4),
      ("Possible benefits accepted by the farmer: secure, registered land (Land Act), less labour of clearing new plots, closer to home, government support (terracing, irrigation, seeds, fertiliser, cash crops, orchards, livestock), access to roads and markets, protection from fire penalties", 6),
      ("Farmer's conditions/ suggestions: phase out gradually, with adequate support and training, compensation or land allotment, freedom to keep some fallow/ agroforestry, involvement in decisions", 4)],
     """Speaking as a tseri farmer:
Concerns: tseri has fed my family for generations. Finger millet, buckwheat and maize grow on our steep, poor slopes without fertiliser because the fallow restores the soil. If I must cultivate the same field every year I will need terraces, irrigation, manure or fertiliser, more labour and money, which a poor household does not have; yields may fall after a few years and we may face food shortage or debt. Much of our tseri may be taken back by the government or registered under the Land Act, so we may lose land. Tseri is also part of our culture - local crop varieties, shared work and rituals - and in remote villages there are few other jobs.
Possible benefits: permanent, registered land gives secure ownership and can be inherited or used as collateral; I would not have to clear and burn new plots far from home, and would avoid penalties for forest fires; with government help - terracing, irrigation, improved seeds, fertiliser, orchards and cash crops such as cardamom or oranges, livestock, roads and markets - permanent farming could give more income.
My opinion: I can accept the policy only if it is done gradually and with real support - help to build terraces and irrigation, inputs and training, fair land allotment or compensation, and the freedom to keep some agroforestry or fallow on poor land - and if farmers are consulted in planning it. Otherwise food security and livelihoods will suffer."""),
    ("Question 3. Is there any implication on food security of the rural communities by phasing out Tseri practice in Bhutan?", 5,
     [("Yes - short term: loss of land and staple crops (millet, buckwheat, maize) where alternatives are not ready, lower yields on unsupported permanent fields, more dependence on bought rice; risk to remote, poor households", 3),
      ("Can be reduced/ long-term gains: terracing, irrigation, improved varieties, cash crops, livestock, markets, roads, food support during transition; crop diversity should be kept", 2)],
     """Yes. In the short term, phasing out tseri can reduce food security for remote rural households: they lose land and the staple crops grown on it (finger millet, buckwheat, maize, local varieties), and newly made permanent fields on steep, poor soils may give low yields without fallow, fertiliser and irrigation, so families must buy more rice and may face shortages and debt; traditional crop diversity may be lost. These effects can be reduced, and food security can even improve in the long term, if the change is supported with terracing and irrigation, improved seeds and soil management, cash crops and livestock, roads and markets, and food support during the transition."""),
])

C2 = """CASE STUDY II: Impact of developmental activities on the Evergreen Broad-leaved Forest: A case of the Wasabi Pilot Project at Lamperi
Human interventions on the forest resources can be classified into three broad categories: firstly, the traditional type of human intervention, which includes collection of non-timber forest products, selective extraction of timber for rural house construction, firewood collection, leaf-litter collection for cattle bedding, collection of fodder and manufacture of agricultural implements such as ploughs and tool handles; secondly, the traditional farming system of rotating fields for agricultural crops such as shifting cultivation (tseri), which has prevailed for thousands of years; and thirdly, developmental projects including agricultural, infrastructural and hydropower development.
One example of an agricultural development project was the Bhutan Wasabi Pilot Project. This project was established by the Bhutan Agrotech Research & Development Organization (BARDO) in 1998 at Lamperi with the objective of promoting cash crops to increase the income of rural farmers. The land under wasabi cultivation was leased from nearby village farmers and was initially registered as grazing land (tsamdro). A total land area of about 100 acres was leased from the farmers. The leased forest was fenced and all undergrowth, bushes, shrubs and weeds were cut and cleared for wasabi cultivation. The forest tree roots lying within 30 cm were cut and extracted. The cleared land was tilled to about 30 cm and the soil beds were raised with fine soil for wasabi seedling plantation. Several thousand wasabi seedlings were planted by the project implementer, who expected a bountiful harvest.
However, after about three years of wasabi plantation, the project failed due to lack of management practices and low returns, and it was closed completely. The abandoned wasabi project site was heavily disturbed by wild animals. The disturbed sites were also colonised by noxious perennial weeds and invasive plants such as Rumex, Sambucus and Senecio.
Now, the site is designated as the Royal Botanical Park, with several infrastructure developments such as a visitor centre, cafe, cycling routes, camping sites and a playground for urban dwellers."""
Q += case(GROUP_TAG, 2, T, C2, items=[
    ("Question 1. What lesson did you learn from the above extract? List down the lessons learned from the project.", 10,
     [("Plan before acting: feasibility study (site, climate, soil, market, technology), pilot on a small area first; EIA and land-use planning before converting forest", 3),
      ("Development without management and markets fails: need skilled management, extension, follow-up, value chain and marketing, realistic returns", 2.5),
      ("Clearing understorey and roots of natural forest damages soil, regeneration and biodiversity and invites weeds, invasive species and wildlife damage; restoration is slow and costly", 2.5),
      ("Involve local people/ tsamdro users and relevant agencies (forest, agriculture, NEC); clear tenure and benefit sharing; monitoring and exit/ rehabilitation plans", 2)],
     """Lessons learned:
1. Plan carefully before converting forest: a project must be preceded by a proper feasibility study (site and climate suitability, soil, technology, market and returns), an environmental impact assessment and land-use planning, and should be tried first on a small area.
2. Good management and markets are essential: the project failed within three years because of poor management and low returns - skilled staff, extension support, follow-up and a value chain (processing, buyers) must be in place.
3. Natural forest is easily damaged and hard to restore: clearing the undergrowth and tree roots and tilling the soil destroyed regeneration and soil structure; once abandoned, the site was taken over by wild animals and noxious and invasive weeds (Rumex, Sambucus, Senecio), and recovery will take decades.
4. Involve people and agencies: the land was the villagers' grazing land (tsamdro); local communities, the forest department and the environment commission should be consulted, tenure and benefit-sharing made clear, and an exit and rehabilitation plan prepared in case the project fails.
5. Monitor and evaluate pilot projects regularly so problems are corrected early."""),
    ("Question 2. Can evergreen broad-leaved forest withstand such disturbances? What are the likely impacts on the biodiversity of the forest, wildlife habitat and even on the local cattle herders?", 25,
     [("Resilience: humid evergreen broadleaved (oak-laurel/ rhododendron) forest tolerates small, light disturbances (selective cutting, litter, light grazing) and recovers by coppice and seedlings, but not large-scale clearing of undergrowth, root removal and tillage - slow growth, cool humid climate, fragile soils; recovery takes decades; invasives block succession", 6),
      ("Biodiversity impacts: loss of understorey shrubs, herbs, seedlings (no regeneration), epiphytes, mosses, rare and endemic plants; soil fauna and fungi; invasion of noxious weeds (Rumex, Sambucus, Senecio); edge effects, microclimate drying; fragmentation", 7),
      ("Wildlife habitat impacts: loss of cover, food and nesting sites for birds (e.g. pheasants, Satyr tragopan), red panda, deer, bears; fencing blocks movement; disturbance; wild animals concentrate and damage sites/ crops; human-wildlife conflict", 6),
      ("Impacts on cattle herders: loss of tsamdro/ grazing land and fodder, leaf litter; weeds unpalatable or toxic (Senecio); restrictions under the botanical park; reduced income; conflict; some benefits possible (lease money, tourism jobs)", 6)],
     """Can the forest withstand such disturbance? Humid evergreen broadleaved forest (oak-laurel and rhododendron forest of the type at Lamperi) can absorb small, light disturbances such as selective cutting, firewood and litter collection and light grazing, recovering through coppice shoots and seedlings. It cannot withstand large-scale clearing of the whole undergrowth, removal of roots and tillage of the soil, as in the wasabi project: the trees grow slowly in the cool, wet climate, the shallow, humus-rich soils are easily eroded and compacted, seedlings and sprouting roots are destroyed, and invasive weeds take over and block natural succession. Recovery would take many decades, if it happens at all without help.
Impacts on biodiversity: loss of the understorey shrubs, herbs, ferns, seedlings and saplings (so no regeneration of the canopy trees), of epiphytes, mosses and lichens, and of rare or endemic plants; loss of soil organisms and mycorrhizal fungi; drying of the forest microclimate along the cleared edges; invasion of noxious and invasive plants such as Rumex, Sambucus and Senecio; fragmentation of the forest.
Impacts on wildlife habitat: loss of cover, food and nesting sites for ground-dwelling birds (pheasants, tragopans) and mammals such as red panda, deer, wild pig and bears; fencing blocks animal movement; disturbance and noise drive animals away, while others are attracted to the disturbed site and dig it up, increasing conflict with people and crops nearby.
Impacts on local cattle herders: the leased area was their registered grazing land (tsamdro), so they lost pasture, fodder trees and leaf litter; the invading weeds are unpalatable or even poisonous (Senecio contains toxic alkaloids); after designation as a botanical park, grazing and collection are restricted, reducing their income and livelihood and possibly causing conflict with the authorities. Some herders may gain from lease payments or jobs in tourism, but these rarely replace the lost grazing."""),
    ("Question 3. What are your arguments on the establishment of the urban park in the midst of the humid Evergreen Broad-leaved Forest? What alternatives do you suggest for the management of important humid broad-leaved forest such as Lamperi?", 15,
     [("For the park: restores and protects the abandoned site, environmental education and awareness, recreation for urban people, ecotourism income and jobs, ex situ/ in situ conservation of rhododendrons and native plants, research", 4),
      ("Against/ concerns: more infrastructure, visitors, vehicles, waste and noise in a sensitive forest; fragmentation, disturbance to wildlife, spread of invasives, fire risk; restrictions on local herders; commercial pressure", 4),
      ("Alternatives: zoning (core conservation zone, buffer, small visitor zone on degraded land), restore the old wasabi site with native species and weed control; low-impact ecotourism with carrying capacity, waste management, trails only", 4),
      ("Community-based management/ community forest or PES with local herders, benefit sharing, monitoring and research plots, inclusion in protected-area/ biological-corridor network, EIA for any new development", 3)],
     """Arguments for the park: it gives the abandoned, degraded wasabi site a conservation purpose; it protects the remaining forest by law; it conserves native plants, especially the many rhododendron species, in their natural setting; it offers environmental education, research and recreation for urban dwellers; and it brings ecotourism income and jobs to the area.
Arguments against: building a visitor centre, cafe, cycling routes, camping sites and playgrounds inside a sensitive humid forest adds infrastructure, vehicles, visitors, waste, noise and fire risk; it fragments the forest, disturbs wildlife and can spread invasive plants; it turns a natural forest into an urban recreation area, and it restricts the traditional use rights of local herders.
Alternatives for managing important humid broadleaved forests such as Lamperi:
1. Zoning: a core zone strictly protected, a buffer zone for regulated traditional use, and a small visitor zone placed only on already degraded land (such as the old wasabi site).
2. Restoration: remove invasive weeds and restore the old project site with native broadleaved species and assisted natural regeneration.
3. Low-impact ecotourism: nature trails instead of roads, visitor limits based on carrying capacity, no camping in sensitive areas, strict waste management and fire control.
4. Community involvement: community forest or co-management arrangements with local herders, benefit-sharing from park income and payment for environmental services.
5. Research, monitoring and planning: permanent plots and biodiversity monitoring, linking the forest to the protected-area and biological-corridor network, and an environmental assessment for any new development."""),
])
PATTERN = STANDARD
