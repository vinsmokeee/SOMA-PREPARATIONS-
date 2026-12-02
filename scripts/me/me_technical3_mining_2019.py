"""ME Technical Paper III (Subject Specialisation Paper), Mining, BCSE 2019 - real paper (exam held 13 October 2019; PDF
sent by the founder). Re-laid to the 2025 Mining layout (the latest): 30 MCQs, five short answers x 5 (2019: four - one
new short answer added, marked new: S5 bench blast charge and powder factor), two case options x 45 (2019: 50 each).
Case I: Q4 (use of collecting the Environmental Restoration Bond fund) repeats the live 2021 MCQ 23 ('What is the use of
ERB fund?'), so it is left out; the remaining questions keep their printed marks (20/10/5/5/5 = 45) and are renumbered 1-5.
The case says the mine 'has an area of 10' with no unit printed - kept as printed (noted in the question).
Case II: Q3 (blasting accessories and their uses) repeats the live 2021 short answer 2 (instruments and apparatus used
while blasting, and their uses); Q4 (ways to reduce ground vibration) and Q5 (misfire - identification and treatment)
repeat the live 2023 Case II Q5; Q7 (five properties of explosives) repeats the live 2022 short answer 3. All four are
left out; the remaining Q1, Q2, Q6, Q8 (5 marks each) are re-marked 12/11/11/11 = 45 and renumbered 1-4.
Figure: Part II contour map (MAP 1, section line A-A', points A, B, C, 1, 2, 3) cropped from page 6:
/papers/me/tech3-mining-2019-map.png. No contour values are printed; the paper says the inner small closed contour (around
point A) is the highest. Short answer 3a (where is the 'depression'): no closed depression contour is shown - the model
answer takes the re-entrant (contours bending in towards the summit) on the west side between points 1 and 2 as the low
ground/ valley - FLAGGED for an expert.
Repeats (already in the bank; recorded as 2019 appearances, not loaded again and not padded): MCQ 29 (ANFO - prilled
ammonium nitrate mixed with diesel = live 2022/2023 MCQ); Case I Q4; Case II Q3, Q4, Q5, Q7. So Part I has 29 MCQs.
Kept although similar: MCQ 6 (igneous rock common in Bhutan - the live 2022 MCQ 18 has different options); MCQ 12 (term for
the distance from free face to the first row - the live 2021 MCQ 28 asks the reverse); MCQ 16 (gypsum formula - the live
item is a new (Claude) MCQ of 2021); MCQ 21 (raw materials of ferro-silicon - the live item asks the mineral only);
MCQ 26 (second softest mineral - live asks the softest); short answers 1 and 2 (cross-section, dump site) - same kind
as the live 2021 Case I Q3/Q4 but on a different map; short answer 4 (features of a mine plan) - the live items ask about
mine planning as a process; Case I Q1 (prepare a restoration/ reclamation plan with budget) - the live 2022 Case II Q4
asks only what a restoration plan is and contains; Case II Q8 (methods of initiation) - the live 2021 Case II Q5 asks
which explosive and initiation to propose.
Replaced by new MCQs (marked new): 2 (form number for environmental clearance - could not be confirmed), 3 (internal road
joining benches - 'ramp' and 'haulage road' both defensible), 5 (MMMR 2002 maximum ultimate pit slope in soft material -
could not be confirmed), 10 (steel-making flux - limestone and dolomite are both used), 13 (usual contour interval for
Bhutan mine plans - could not be confirmed), 22 (competent authority for surface collection permits - could not be
confirmed; responsibilities have changed), 24 (dolomite 'soil conditioner' vs 'soil sweetener' - both are used for
liming), 25 (stripping ratio mixing tonnes and cubic metres with no density - no single answer).
Kept, checked on the web: MCQ 23 (Mineral Development Policy 2017, Ministry of Economic Affairs, May 2017 - The
Bhutanese, 'Mineral Development Policy finally here', https://thebhutanese.bt/mineral-development-policy-finally-here/;
USGS Minerals Yearbook 2017-18 Bhutan and Nepal, https://pubs.usgs.gov/myb/vol3/2017-18/myb3-2017-18-bhutan-nepal.pdf).
Typos fixed: MCQ 9 options (Al₂O₃), MCQ 12 option b 'Strike', MCQ 16 formulas, MCQ 20 units (m³).
Case II Q1-Q2: the paper gives no bench height, rock density or drill size - the model answer assumes 5 m benches, density
2.6 t/m³ and 76 mm holes (other stated assumptions accepted) - FLAGGED. Case I Q4 (tree species, printed Q5) and Q5 (agencies, printed Q6) are
general answers - an expert should check.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Mining): BCSE 2019, batch 1"
GROUP_TAG = "mining2019"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "mining"
ADDS_TO_PAPER = True  # 2025 is the latest Mining paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2019 Main Examination, Technical Paper III, Mining", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Mining"
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]
LAW = "Bhutan mining law and practice (MMMA 1995/ MMMR or the Act and rules now in force): an expert should check the model answer."
MAP = "/papers/me/tech3-mining-2019-map.png"
MAPNOTE = "Map has no contour values; readings (steep east side, re-entrant on the west) are taken from the printed figure: check."

MCQ = r"""[
{
"n": 1,
"stem": "Which was the first known explosive used in the mining?",
"opts": [
"PETN",
"Gun Powder",
"Powergel",
"ANFO"
]
},
{
"n": 2,
"stem": "Application for Environmental Clearance for mining in Bhutan is made in",
"opts": [
"Form A",
"Form B",
"Form C",
"Form J"
]
},
{
"n": 3,
"stem": "Internal road within the lease area joining all the mine benches is known as",
"opts": [
"Access road",
"Mine road",
"Ramp",
"Haulage road"
]
},
{
"n": 4,
"stem": "Specific gravity of talc is",
"opts": [
"2.2",
"2.5",
"2.7",
"2.9"
]
},
{
"n": 5,
"stem": "As per MMMA 1995 and MMMR 2002, the maximum allowable ultimate pit slope in soft material is",
"opts": [
"60o",
"70o",
"55o",
"45o"
]
},
{
"n": 6,
"stem": "Common example of igneous rock in Bhutan is",
"opts": [
"Limestone",
"Quartzite",
"Marble",
"Granite"
]
},
{
"n": 7,
"stem": "Which one of the following is present in Gypsum?",
"opts": [
"Water",
"Iron",
"Alumina",
"Silica"
]
},
{
"n": 8,
"stem": "Filament used in the bulb is made of",
"opts": [
"Bronze",
"Copper",
"Tungsten",
"Silver"
]
},
{
"n": 9,
"stem": "What is the major content of limestone?",
"opts": [
"CaCO3",
"Al O2",
"SiO2",
"CaO"
]
},
{
"n": 10,
"stem": "The flux used in the furnace of steel production is made from",
"opts": [
"Limestone",
"Hematite",
"Quartzite",
"Dolomite"
]
},
{
"n": 11,
"stem": "Black diamond is usually referred to",
"opts": [
"Iron",
"Granite",
"Coal",
"Marble"
]
},
{
"n": 12,
"stem": "The area between the free face and first row of drill hole is known as",
"opts": [
"Spacing",
"Srike",
"Burden",
"Overburden"
]
},
{
"n": 13,
"stem": "While preparing the mine plan in Bhutan, the contours interval is usually kept at",
"opts": [
"10m",
"7m",
"5m",
"12m"
]
},
{
"n": 14,
"stem": "From which mineral is the baby powder made of?",
"opts": [
"Gypsum",
"Limestone",
"Quartzite",
"Talc"
]
},
{
"n": 15,
"stem": "Blasting technique used for controlled throw of overburden is known as",
"opts": [
"pop shooting",
"cast blasting",
"coyote blasting",
"plaster shooting"
]
},
{
"n": 16,
"stem": "What is the chemical formula for Gypsum?",
"opts": [
"CaSO4 H2O",
"CaSO3 2 H2O",
"CaCO3 H2O",
"CaSO4. 2H2O"
]
},
{
"n": 17,
"stem": "The use of pricker in blasting is to",
"opts": [
"make hole in the explosives.",
"to fasten the safety fuse to the detonator.",
"to check the cracks in the blast hole.",
"to load the explosives to the blast hole."
]
},
{
"n": 18,
"stem": "The powder factor is defined as",
"opts": [
"the amount of explosive required to break 1 m3 or 1 tonne of rock.",
"the amount of rock displaced by 1 kg of explosive.",
"the amount of explosive used in one blast hole.",
"the factor to break the rocks with accordance to hardness."
]
},
{
"n": 19,
"stem": "Sub-drilling is the process of",
"opts": [
"drilling above the desired floor of blasting in order to form a smooth floor at correct level.",
"drilling below the desired floor in blasting in order to form a smooth floor at correct level.",
"drilling a hole adjacent to the blast hole.",
"None of the above."
]
},
{
"n": 20,
"stem": "A mining engineer goes for a field visit to carry out pre-feasibility study of a stone deposit (quartzite). He finds out that the deposit has a strike length, thickness of the deposit and down dip extension of 200m, 50m and 40m respectively. What could be the volume of the quartzite deposit?",
"opts": [
"10,80,000",
"650000",
"400,000",
"250000"
]
},
{
"n": 21,
"stem": "What are the main raw materials for manufacture of ferro silicon metal?",
"opts": [
"Quartzite and coal",
"Quartzite and wood chips",
"Quartzite and dolomite",
"Quartzite and fuel"
]
},
{
"n": 22,
"stem": "Which agency is the Competent Authority to issue permit for surface collection of construction material in Bhutan?",
"opts": [
"Dzongkhags",
"Department of Geology & Mines",
"Department of Forests and Park Services",
"National Environment Commission"
]
},
{
"n": 23,
"stem": "What is the name of the policy for mining in Bhutan?",
"opts": [
"Mining Development Policy 2017",
"Mineral Policy 2017",
"Mining Policy 2017",
"Mineral Development Policy 2017"
]
},
{
"n": 24,
"stem": "Agricultural use of dolomite is",
"opts": [
"soil conditioner.",
"soil sweetener.",
"chemical fertilizer.",
"pesticides."
]
},
{
"n": 25,
"stem": "A quarry has 2 million metric tonne of rocks and 2,00,000 m3 of waste/overburden. What would be the stripping ratio of the deposit?",
"opts": [
"1:10",
"1:6",
"1:12",
"1:8"
]
},
{
"n": 26,
"stem": "What is the second softest mineral known in the world?",
"opts": [
"Gypsum",
"Coal",
"Talc",
"Dolomite"
]
},
{
"n": 27,
"stem": "Air pressure during drilling a blast hole is provided by",
"opts": [
"Jack hammer",
"Wagon drill",
"Compressor machine",
"Pump machine"
]
},
{
"n": 28,
"stem": "Which is not a controlled blasting method?",
"opts": [
"Pre-splitting",
"Smooth blasting",
"Cushion blasting",
"Diameter blasting"
]
},
{
"n": 29,
"stem": "Pril-ammonium nitrate is converted to ammonium nitrate fuel oil (ANFO) by mixing",
"opts": [
"Kerosene",
"Petrol",
"Diesel",
"Water"
]
},
{
"n": 30,
"stem": "Crimper should be made of",
"opts": [
"Steel",
"Aluminum",
"Plastic",
"Brass"
]
}
]"""
FIX = {9: {"opts": ["CaCO₃", "Al₂O₃", "SiO₂", "CaO"]},
       12: {"opts": ["Spacing", "Strike", "Burden", "Overburden"]},
       16: {"opts": ["CaSO₄·H₂O", "CaSO₃·2H₂O", "CaCO₃·H₂O", "CaSO₄·2H₂O"]},
       20: {"opts": ["1,080,000 m³", "650,000 m³", "400,000 m³", "250,000 m³"]}}
KEY = {
    1: ("b", "Gunpowder (black powder) was the first explosive used in mining (17th century)."),
    4: ("c", "Talc has a specific gravity of about 2.7-2.8."),
    6: ("d", "Granite is igneous; limestone is sedimentary, quartzite and marble metamorphic."),
    7: ("a", "Gypsum is hydrated calcium sulphate - it contains water of crystallisation."),
    8: ("c", "Incandescent bulb filaments are tungsten (very high melting point)."),
    9: ("a", "Limestone is mainly calcium carbonate (CaCO₃)."),
    11: ("c", "Coal is called 'black diamond'."),
    12: ("c", "Burden = distance from the free face to the first row of holes."),
    14: ("d", "Baby (talcum) powder is made from talc."),
    15: ("b", "Cast blasting throws overburden into the mined-out area in a controlled way."),
    16: ("d", "Gypsum = CaSO₄·2H₂O."),
    17: ("a", "A pricker makes a hole in the explosive cartridge for inserting the detonator."),
    18: ("a", "Powder factor = explosive used per unit (m³ or tonne) of rock broken."),
    19: ("b", "Sub-drilling extends the hole below grade so the floor breaks cleanly at the right level (no toe)."),
    20: ("c", "200 × 50 × 40 = 400,000 m³."),
    21: ("a", "Ferro-silicon is made by reducing quartzite (silica) with carbon (coal/ coke) in an electric furnace, with iron added."),
    23: ("d", "Bhutan's Mineral Development Policy 2017 (Ministry of Economic Affairs)."),
    26: ("a", "Gypsum is 2 on Mohs' scale (talc 1)."),
    27: ("c", "Pneumatic drills are driven by compressed air from a compressor."),
    28: ("d", "Pre-splitting, smooth and cushion blasting are controlled blasting; 'diameter blasting' is not."),
    30: ("d", "Crimpers are made of non-sparking brass (or similar soft alloy)."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "In Bhutan, environmental clearance for a mining project is required under the", ["Environmental Assessment Act 2000", "Forest and Nature Conservation Act 1995", "Road Act 2013", "Land Act 2007"], "a",
            "The Environmental Assessment Act 2000 requires environmental clearance for projects such as mines."),
    new_mcq(2, T, "For two-way traffic, the running width of a haul road is commonly designed as about how many times the width of the largest truck?", ["1.5", "2", "3.5", "6"], "c",
            "A common rule of thumb is about 3.5 truck widths for two lanes (3 for one lane = 2 truck widths)."),
    new_mcq(3, T, "The overall pit slope angle of an open pit is flatter than the bench face angle mainly because of", ["the berms (benches) and ramps between the faces", "the colour of the rock", "the depth of the water table only", "the size of the dumpers' tyres"], "a",
            "Berms and haul ramps set the faces back, so the line from toe to crest of the pit is flatter than each face."),
    new_mcq(4, T, "Limestone is added to an iron blast furnace mainly to", ["combine with silica and other impurities to form slag", "supply oxygen", "increase the carbon content of iron", "cool the furnace"], "a",
            "Limestone (CaCO₃ → CaO) acts as a flux, combining with silica/ alumina to form a fluid slag."),
    new_mcq(5, T, "On a map with a 5 m contour interval, two neighbouring contours are 25 m apart horizontally. The slope between them is", ["1 in 5 (20%)", "1 in 25 (4%)", "5 in 1 (500%)", "1 in 125"], "a",
            "Gradient = 5/25 = 0.2 = 1 in 5 = 20%."),
    new_mcq(6, T, "Removing loose rock hanging on a bench face after blasting is called", ["scaling", "stemming", "priming", "grouting"], "a",
            "Scaling removes loose rock to make the face safe before work resumes."),
    new_mcq(7, T, "Ground limestone or dolomite is applied to farm soils mainly to", ["reduce soil acidity (raise pH)", "kill insects", "make the soil more acidic", "supply nitrogen"], "a",
            "Agricultural lime neutralises acid soils; dolomite also supplies magnesium."),
    new_mcq(8, T, "A deposit of 500,000 t of limestone (density 2.5 t/m³) is covered by 100,000 m³ of overburden. The stripping ratio (overburden : ore, by volume) is", ["0.2 : 1", "0.5 : 1", "2 : 1", "5 : 1"], "b",
            "Ore volume = 500,000/2.5 = 200,000 m³; 100,000 : 200,000 = 0.5 : 1."),
    saq(1, T, "Study the contour map (MAP 1) above. Draw the cross-section along A-A', considering that the inner small circle is at the highest elevation. (5 marks)",
        [("Method: base line = length of A-A' to scale, vertical axis of relative elevation (equal contour interval assumed, vertical exaggeration stated); points where contours cross the line transferred and joined smoothly", 2),
         ("Shape: single hill rising from both ends to a summit near point A (innermost contour = highest); seven contour steps up and down", 1.5),
         ("Slopes shown correctly: steeper where contours are close (south-east side, towards A'), gentler where wider apart (north-west side); labels, title, scale", 1.5)],
        """Method: draw a horizontal base line equal to the length of A-A' on the map and a vertical axis of elevation; since no values are printed, number the contours 1 (outermost, lowest) to 7 (inner small circle around A, highest) with an equal interval and state the vertical scale/ exaggeration. Lay a strip of paper along A-A', mark where each contour crosses the line, transfer the marks to the base line, plot each at its contour height and join them with a smooth curve (rounded at the top). The profile is a single hill: from A it rises gradually across the widely spaced outer contours of the north-western side to a summit just past the centre (inside the small closed contour at point A), then falls more steeply towards A' on the south-eastern side where the contours are closer together, flattening near A'. Label A and A', the summit, the axes, scale and title.""", issues=DRAW + [MAPNOTE], image=MAP),
    saq(2, T, "Considering the contour map (MAP 1) above as a mine lease boundary, where will you choose to make the overburden dump yard? Why? (5 marks)",
        [("Location: on the gentle, wide-spaced lower ground on the west/ south-west (near point 1), outside the mineable hill and not in the valley/ drainage line", 2),
         ("Reasons: gentle stable slope and good foundation, room for terraced dumps, short haul downhill, away from drainage/ streams and not upslope of roads/ settlements, does not cover the mineral, drainage and toe wall possible, later reclamation", 3)],
        "I would place the overburden dump on the gentle lower ground in the west/ south-west of the lease near point 1, where the contours are widely spaced, outside the hill that will be mined and away from the re-entrant (valley) between points 1 and 2 that carries runoff. Reasons: a gentle slope gives a stable foundation and room to dump in terraces with berms and a toe wall; the haul from the working benches is short and downhill; it does not cover mineral that will be mined later; it keeps the dump out of the drainage line so silt does not reach streams; it is not on the steep eastern side where a dump could slide; and the site can be drained with catch drains and reclaimed later.", issues=[MAPNOTE], image=MAP),
    saq(3, T, """Answer the following from the contour map (MAP 1) above.
a) In the map, where is the depression located? (3 marks)
b) Which part of the area in the map is steeper? (2 marks)""",
        [("a) No closed depression (hachured contour) is shown; the low ground is the re-entrant/ valley where contours bend in towards the summit - on the west side between point 1 and point 2 (also the smaller bend west of point 3); reason from contour shape", 3),
         ("b) The eastern/ south-eastern side (between A, C and A') - contours closest together; the western side is gentlest", 2)],
        """a) The map shows no closed depression contour (a depression would be drawn with hachures/ tick marks pointing inwards). The low ground within the hill is the re-entrant (small valley) on the west side between point 1 and point 2, where the contours bend inwards towards the summit (the contours make a V pointing uphill); a smaller inward bend is seen west of point 3. Water would collect and flow along this valley.
b) The eastern and south-eastern side - between the summit at A, point C and the A' end - is steeper, because the contours there are closest together; the western side near point 1 is the gentlest, with widely spaced contours.""", issues=[MAPNOTE, "Intended answer to 3a not certain (no depression is drawn): expert to confirm."], image=MAP),
    saq(4, T, "Please write down the main features of a mine plan. (5 marks)",
        [("Map basics: title, lease name/ number, scale, north arrow, legend, coordinates/ grid, date, surveyor/ signatures", 1.5),
         ("Topography and boundaries: contours (stated interval), lease boundary with numbered boundary pillars, adjoining land use, roads, streams, settlements, forest", 1.5),
         ("Mine features: working benches/ pit with height and width, haul roads/ ramps, OB dump yard and topsoil stockpile, magazine, crusher/ stockyard, office, drainage and settling ponds, buffer zones, reclamation areas, phase/ year of working, sections", 2)],
        "A mine plan is a scaled survey map of the lease showing: (1) map details - title and name of the mine and lessee, lease number, scale, north arrow, legend, grid or coordinates, date and signatures of the surveyor/ mining engineer; (2) topography and boundaries - contours at a stated interval, the lease boundary with numbered boundary pillars and their coordinates, adjacent land use, roads, streams, settlements and forest, and safety/ buffer distances; (3) mine layout - the working pit and benches with heights, widths and slopes, the year-wise or phase-wise working areas, haul roads and ramps, overburden dumps and topsoil stockpiles, explosive magazine, crusher, stockyard, weighbridge, office and workshop, drainage, garland drains and settling ponds, reclaimed and areas to be reclaimed; and (4) cross-sections showing the deposit, overburden and bench design."),
    dict(saq(5, T, """A vertical blast hole of 76 mm diameter is drilled on a bench 6 m high with a burden of 2.5 m, spacing of 3 m, sub-drilling of 0.6 m and stemming of 2.5 m. The hole is charged with ANFO (density 0.85 g/cm³) and the rock density is 2.6 t/m³. Calculate:
a) the hole length and the charge length. (1 mark)
b) the mass of explosive per hole. (2 marks)
c) the volume and tonnage of rock broken per hole. (1 mark)
d) the powder factor in kg/m³ and kg/t. (1 mark)""",
        [("a) Hole length = 6 + 0.6 = 6.6 m; charge length = 6.6 - 2.5 = 4.1 m", 1),
         ("b) Linear charge = π/4 × 0.076² × 850 ≈ 3.86 kg/m; charge ≈ 4.1 × 3.86 ≈ 15.8 kg", 2),
         ("c) Volume = 2.5 × 3 × 6 = 45 m³; tonnage = 45 × 2.6 = 117 t", 1),
         ("d) Powder factor ≈ 15.8/45 ≈ 0.35 kg/m³ ≈ 15.8/117 ≈ 0.135 kg/t", 1)],
        """a) Hole length = bench height + sub-drilling = 6 + 0.6 = 6.6 m; charge length = hole length - stemming = 6.6 - 2.5 = 4.1 m.
b) Cross-section of the hole = π/4 × (0.076)² = 0.004536 m²; ANFO 0.85 g/cm³ = 850 kg/m³, so the linear charge density = 0.004536 × 850 ≈ 3.86 kg/m. Mass per hole = 4.1 × 3.86 ≈ 15.8 kg.
c) Rock per hole = burden × spacing × bench height = 2.5 × 3 × 6 = 45 m³ (sub-drilling not counted); tonnage = 45 × 2.6 = 117 t.
d) Powder factor = 15.8/45 ≈ 0.35 kg/m³, or 15.8/117 ≈ 0.135 kg/t (about 7.4 t of rock per kg of explosive)."""), real=False, new=True),
]
C1 = """CASE I
Penden Cement Authority has 1 year for the expiry of their Pugli Limestone Mine which has an area of 10 (unit not printed in the paper). Department of Geology & Mines (DGM) have asked the company to submit Mine Reclamation and Restoration Plan 1 year prior to expiry of the lease period."""
C2 = """CASE II
A promoter proposes to win/excavate 2000 MT of construction material a day. He has 2 active mine benches in operation of 100m length and 5 meters width each."""
Q += case("mining2019", 1, T, C1, issues=[LAW], items=[
    ("1. If you are the consulting Mining Engineer of the Company, how will you prepare the Mine Restoration/ Reclamation Plan? Include the budget allocation layout too in the report.", 20,
     [("Baseline and survey: present mine status - mined-out pits, benches, dumps, infrastructure, final topography survey/ maps, land use before mining, EC and lease conditions, community views", 4),
      ("Objectives and final land use (forest/ plantation, agriculture, community use, water body) agreed with stakeholders", 2),
      ("Technical measures: slope stabilisation/ bench resloping, backfilling, dump reshaping and terracing, drainage (garland drains, check dams, settling ponds), topsoil spreading, revegetation, removal/ decommissioning of structures, magazine, safety fencing", 6),
      ("Schedule/ phasing and responsibilities; monitoring and maintenance (survival rate, erosion, water quality) and post-closure care; social aspects (workers, community)", 3),
      ("Budget layout: item-wise table (survey/ design, earthwork and slope works, drainage and civil works, topsoil and plantation, decommissioning, monitoring and maintenance, contingency ~10%), quantities × rates, totals; link to ERB", 5)],
     """Preparation: (1) Collect information - lease documents, approved mine plan and environmental clearance conditions, past production and progressive restoration done, and do a detailed survey of the present mine (pits, benches, slopes, dumps, roads, drains, buildings) with contour maps and sections; record soil, water and vegetation conditions and consult the community, Dzongkhag/ Gewog and forest officials. (2) Decide the objectives and final land use - for example, a stable, safe, revegetated slope returned to forest/ plantation, with any flat areas usable for community purposes. (3) Technical measures: make the final benches stable (reslope or reduce height, keep berms), backfill pits where possible with overburden, reshape and terrace dumps with toe walls/ gabions, build garland drains, cascades, check dams and settling ponds, spread stored topsoil, revegetate with native grasses, shrubs and trees (hydroseeding, jute netting on slopes), remove or hand over structures, dispose of scrap, oils and explosive remains, fence dangerous edges and put up signs. (4) Schedule - activities month by month over the final year and after closure, with responsibilities. (5) Monitoring and maintenance - plant survival and replacement, erosion and slope movement, water quality, for an agreed period after closure. (6) Social measures - workers' redeployment and community benefits. (7) Report with maps, sections and photographs.
Budget layout (example table): Item | Unit | Quantity | Rate (Nu) | Amount (Nu): 1 survey, design and supervision; 2 earthwork - resloping benches, backfilling, dump reshaping; 3 drainage and civil works - drains, check dams, ponds, gabion/ toe walls; 4 topsoil spreading; 5 plantation - saplings, planting, fencing, watering; 6 decommissioning and removal of structures and waste; 7 monitoring and maintenance (e.g. 3-5 years); 8 contingency (about 10%); Total. The total is compared with the Environmental Restoration Bond held by the government."""),
    ("2. What factors do you have to consider before preparing the plan?", 10,
     [("Legal/ regulatory: lease and EC conditions, mining and environment laws, DGM/ forest requirements, ERB", 2),
      ("Site: present topography, slopes and stability, geology, dumps, extent of disturbed area, climate/ rainfall, drainage and water bodies, soil/ topsoil available", 4),
      ("End use, ecology (native species, wildlife), community needs and views, cost and funding, safety, time available, post-closure monitoring", 4)],
     "Factors: the lease conditions, approved mine plan, environmental clearance conditions and the mining and environmental laws; the extent and condition of the disturbed area - pits, benches, dumps, roads - and slope stability; geology and soil, and how much topsoil was stored; climate and rainfall, drainage pattern and nearby streams and springs; the surrounding land use, forest type and native species, wildlife; the agreed final land use and the wishes of the community and local government; safety of the public and livestock; cost, the funds available and the ERB; the time left before lease expiry; possible future use of remaining mineral; and the need for monitoring and maintenance after closure."),
    ("3. What is progressive restoration?", 5,
     [("Definition: restoring/ reclaiming mined-out areas continuously during the life of the mine, as soon as each area is no longer needed", 2), ("Activities and benefits: backfilling, topsoil spreading, revegetation of finished benches/ dumps; smaller disturbed area, less erosion, lower final closure cost, early check of methods, legal requirement", 3)],
     "Progressive restoration (concurrent reclamation) is restoring the land step by step while mining continues: as soon as a bench, part of the pit or a dump reaches its final shape, it is stabilised, covered with stored topsoil and revegetated, and drains are built, instead of waiting until the mine closes. Benefits: the disturbed area at any time is smaller, erosion, dust and siltation are reduced, the visual impact is less, the methods can be tested and improved, the cost is spread over the mine life and the final closure cost and liability are lower; it is also a condition of the lease and environmental clearance."),
    ("4. If you are intending to plant trees in the area, what type of tree plants will you propose? Why?", 5,
     [("Native/ local species suited to the altitude and climate of the site (subtropical southern foothills), fast-growing, hardy, deep-rooted; nitrogen-fixing species and grasses first", 3), ("Reasons: survive poor, rocky, calcareous soils, bind soil and stabilise slopes, improve soil fertility, restore local ecosystem and wildlife, low maintenance, community use; consult DoFPS", 2)],
     "I would propose native species suited to the low-altitude subtropical climate of the area and to poor, rocky, lime-rich soil - for example fast-growing pioneer and nitrogen-fixing trees and shrubs (such as alder, albizia or other local legumes), together with local hardwoods and bamboo, after first establishing grasses and shrubs to cover the soil. Reasons: native species are adapted to the local climate and survive with little care; fast-growing, deep-rooted pioneers bind the soil and stabilise slopes quickly; nitrogen-fixers improve fertility of the poor mine soil; native plants restore habitat for local wildlife and blend with the surrounding forest; exotic or invasive species are avoided. The choice should be confirmed with the Department of Forests and Park Services.", ),
    ("5. Apart from the Department of Geology & Mines, which other agency will you approach while carrying out the reclamation and restoration work? Why?", 5,
     [("Department of Forests and Park Services/ territorial forest division: species, saplings, forest land handing back, plantation technique", 2), ("Environment authority (NEC/ Department of Environment): EC compliance, monitoring; Dzongkhag/ Gewog administration and community: land use, local labour, handing over; others (e.g. agriculture, water/ roads) where relevant", 3)],
     "I would approach (1) the Department of Forests and Park Services/ the territorial forest division - the land is usually forest land leased for mining, so they advise on suitable species, supply saplings, guide plantation and must accept the restored land when it is handed back; (2) the environmental authority (National Environment Commission/ Department of Environment) - to ensure the work meets the environmental clearance conditions and for monitoring of water and slope stability; (3) the Dzongkhag and Gewog administration and the local community - to agree the final land use, use local labour and hand over any community facilities; and others such as the agriculture or roads departments where the land or access will be used by them."),
])
Q += case("mining2019", 2, T, C2, issues=["Bench height, rock density and drill size are not given: the model answer states assumptions - an expert should check."], items=[
    ("1. Estimate the number of drill holes he will require to produce 2000 MT of construction material. Justify your estimation.", 12,
     [("Assumptions stated: bench height ~5 m (Bhutan practice; = width given), rock density ~2.6 t/m³, hole diameter and drill (e.g. 76 mm wagon/ crawler drill), burden and spacing from hole size (e.g. B 2.5 m, S 3 m)", 4),
      ("Volume needed: 2000/2.6 ≈ 770 m³ per day", 2),
      ("Rock per hole: B × S × H = 2.5 × 3 × 5 = 37.5 m³ ≈ 97.5 t", 3),
      ("Holes: 2000/97.5 ≈ 21 holes per day (e.g. about 10-11 per bench in one row); justify against bench length (100 m / 3 m ≈ 33 holes per row) and allow for losses; other consistent assumptions accepted", 3)],
     "Assumptions (not given in the case): bench height 5 m (the usual bench height in Bhutanese quarries, equal to the bench width given), rock density 2.6 t/m³, holes of 76 mm drilled with a wagon or crawler drill, burden 2.5 m and spacing 3 m (about 33 and 40 times the hole diameter). Daily volume = 2000/2.6 ≈ 770 m³. Rock broken per hole = burden × spacing × height = 2.5 × 3 × 5 = 37.5 m³ ≈ 97.5 t. Number of holes = 2000/97.5 ≈ 20.5, so about 21 holes a day - for example one row of 10-11 holes on each of the two benches (each 100 m bench can take about 33 holes per row at 3 m spacing, so the faces advance by one row about every three days). Justification: the pattern suits the hole diameter and bench height, gives a powder factor of about 0.3-0.4 kg/m³ and good fragmentation; a few extra holes may be allowed for toe problems and losses. (With jackhammers of 32-34 mm, burden and spacing about 1-1.2 m and shallower holes, many more holes - over 100 a day - would be needed; any consistent, stated assumption is accepted.)"),
    ("2. Estimate the length of each drill hole to produce 2000 MT of materials.", 11,
     [("Hole length = bench height + sub-drilling (about 0.2-0.3 × burden or 8-12 × hole diameter)", 4), ("With H = 5 m and sub-drilling ≈ 0.5-0.75 m: hole length ≈ 5.5-5.8 m (vertical holes); inclined holes longer (H/cos θ + J)", 4), ("Check: stemming ≈ 0.7-1 × burden (≈ 2-2.5 m), charge length ≈ 3-3.5 m; links to number of holes and production", 3)],
     "Hole length = bench height + sub-drilling. Sub-drilling is taken as about 0.2-0.3 times the burden (or 8-12 hole diameters): with a burden of 2.5 m it is about 0.5-0.75 m. With a 5 m bench, each vertical hole is about 5.5-5.8 m long (say 5.5 m). If the holes are inclined (for example 10-20° from vertical) the length = H/cos θ + sub-drilling, about 5.6-6.1 m. Of this length about 2-2.5 m (0.8-1 × burden) is stemming, leaving about 3-3.5 m for the explosive charge. Twenty-one such holes, each breaking about 97.5 t, give the 2000 MT a day."),
    ("3. Explain how the explosives should be stored in a magazine.", 11,
     [("Licensed magazine of approved design (brick/ concrete, lightning conductor, ventilation, earthing, fencing, safe distance from buildings/ roads), under a licensed in-charge", 3),
      ("Detonators stored separately from explosives (separate room/ magazine); no fuses/ matches/ metal tools/ mobile phones; non-sparking floor, no smoking or naked lights, fire extinguishers, warning signs", 3),
      ("Stacking: in original cases, on wooden racks off the floor and away from walls, not more than the licensed quantity, oldest first issued (FIFO), damaged/ deteriorated explosives separated", 3),
      ("Records and security: stock register of receipt and issue, regular checks, locked with keys held by authorised person, guard; protection from heat, damp; inspection by authority", 2)],
     "Explosives must be kept only in a licensed magazine of approved construction: a solid, fire-resistant building (brick/ concrete) with a non-sparking floor, good ventilation, protection from damp and heat, a lightning conductor and earthing, a surrounding fence and the prescribed safe distances from buildings, roads and the working area. Detonators are stored separately from high explosives (in a separate room or magazine). Explosives are kept in their original cases, stacked on wooden racks off the floor and away from walls, not above the licensed quantity, and issued on a first-in, first-out basis; deteriorated or damaged explosives are kept apart for proper destruction. No smoking, matches, naked lights, metal tools, mobile phones or other electrical sources are allowed; fire extinguishers and warning notices are provided. The magazine is locked, the keys are held by the licensed magazine in-charge, it is guarded, a register of every receipt and issue is kept and checked regularly, and it is inspected by the authorities."),
    ("4. Write down the various methods of igniting (initiating) the explosives.", 11,
     [("Safety fuse and plain detonator (fuse blasting) - lit by match/ igniter", 2), ("Electric detonators (instantaneous and delay) fired by an exploder; circuit tested with a blasting ohmmeter/ galvanometer", 3),
      ("Detonating cord (with relays/ connectors), and non-electric shock-tube systems (e.g. Nonel) with surface/ in-hole delays", 3), ("Electronic detonators (programmable delays); booster/ primer needed for insensitive explosives (ANFO, emulsion)", 3)],
     "(1) Safety fuse and plain detonator - the fuse is crimped into a plain detonator, inserted into the primer cartridge and lit with a match or fuse igniter; burning time gives the delay (now little used for safety reasons). (2) Electric initiation - electric detonators (instantaneous or with short/ long delays) connected in series or parallel and fired from a safe place with an exploder (blasting machine) after testing the circuit with a blasting ohmmeter/ galvanometer; risk from stray currents and lightning. (3) Detonating cord - a cord with a PETN core runs down each hole and along the surface, initiated by a detonator, with delay relays/ connectors between holes. (4) Non-electric (shock tube) systems such as Nonel - a thin plastic tube carries a low-energy signal to in-hole delay detonators, with surface delay connectors; safe against stray currents. (5) Electronic detonators - programmable precise delays, giving better control of vibration and fragmentation. Insensitive explosives (ANFO, emulsions) need a primer or booster initiated by one of these systems."),
])
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 5, "marks_each": 5, "answer_any": None},
    {"title": "Section B: Case study (answer either Option I or Option II)", "type": "passage", "count": 2, "marks_each": 45, "answer_any": 1},
]
