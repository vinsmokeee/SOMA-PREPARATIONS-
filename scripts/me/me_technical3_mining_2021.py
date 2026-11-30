"""ME Technical Paper III (Subject Specialisation Paper), Mining, BCSE 2021 - real paper (PDF sent by the founder, 30 Nov 2026).
Re-laid to the 2025 Mining layout (the latest): 30 MCQs, five short answers x 5 (2021: four - one new short answer
added, marked new: S5 bench blast design terms), two case options x 45 (2021: 50 marks each).
Case I: Q9 (processes, in sequence, for leasing a mine or quarry) repeats the live 2022 Case I Q1 (lease formalities),
so it is left out; the remaining eight questions keep their printed marks (10/2/5/5/10/3/5/5 = 45).
Case II: ten questions x 5 = 50 re-marked to 45: Q2, Q4, Q7, Q8 and Q10 -> 4 marks each, the others stay 5.
Figure: Case I contour map of the proposed quarry (needed for Q2 land formation, Q3 cross-section A-A' and Q4 dump site)
cropped from page 7: /papers/me/tech3-mining-2021-contours.png. Contour labels read 470-790 m (10 m interval); the
short tick symbols with 15, 18, 30, 33, 35, 49 are read as dip/ strike symbols of the beds; the label right of centre
read as 690 (printed rotated). Spot heights at A (about 700 m) and A' (about 520 m) are read from the map - check.
Repeats (already in the bank; recorded as 2021 appearances, not loaded again and not padded): MCQs 17 (strip mining),
18 (cut-off grade), 19 (exploitation or winning), 20 (grab sampling), 22 (acre-hectare conversion factor); short answer 1
(properties of explosives); Case I Q9 (lease processes).
Replaced by new MCQs (marked new): Bhutan rule details that could not be confirmed - 1 (restoration plan deadline),
2 (IEE size/ duration limits), 3 (ERB formula A term - the meaning of A, B, C could not be confirmed), 4 (restoration
weightage in Form L(iii)), 5 (EC renewal notice period), 6 (magazine distance - depends on quantity stored and rules),
9 (mother magazine location - no clear answer), 10 (certified blaster - b and c both defensible), 11 (ores found in
Bhutan), 21 (contour interval for mine plans), 24 (reports needed for a lease), 25 (lease lapse period), 26 (authority to
amend MMMR), 27 (misfire waiting time under MMMR 2002), 30 (continuous working hours); flawed - 14 (options a and c are
identical), 15 (drift mining - coal and underground both defensible), 16 (longwall - same flaw as 2022 MCQ 9).
Flagged for an expert: Case I Q6 (agencies that demarcate a quarry boundary) and Q8 (ways of leasing in Bhutan) -
model answers are general; Case II Q2 (bench dimensions) and Q10 (water quantities) are illustrative estimates.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Mining): BCSE 2021, batch 1"
GROUP_TAG = "mining2021"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "mining"
ADDS_TO_PAPER = True  # 2025 is the latest Mining paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2021 Main Examination, Technical Paper III, Mining", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Mining"
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]
LAW = "Bhutan mining law and practice (MMMA 1995/ MMMR or the Act and rules now in force): an expert should check the model answer."
MAP = "/papers/me/tech3-mining-2021-contours.png"

MCQ = r"""[
{"n": 1, "stem": "The lessee shall submit Mine Restoration Plan to the Department ______________ prior to the expiry of lease for review and approval.", "opts": ["two and half years", "two years", "one and half years", "one years"]},
{"n": 2, "stem": "IEE form is applicable for proposed quarries measuring less than or equal to ___________acres and maximum operation of______________ years outside the protected area.", "opts": ["ten, ten", "ten, five", "five, five", "five, ten"]},
{"n": 3, "stem": "The Environmental Restoration Bond (ERB) is collected as the security for the mine restoration. The total ERB payable is calculated using the Formula Ax + By + Cz. The A component of the formula is", "opts": ["Area in hectare", "Area in acres", "Overburden in cubic meter", "Overburden in metric tonnes"]},
{"n": 4, "stem": "The Technical Committee of the Department evaluates the performance of the mine’s restoration works in line with section 73.1 of MMMR 2002. The total score of the technical committee shall be converted for use in Final Performance Evaluation in Form L (iii) of Annex 1 of MMMR 2002. What is the weightage of mine restoration in Final Performance Evaluation in Form L (iii)?", "opts": ["15%", "20%", "30%", "10%"]},
{"n": 5, "stem": "The application for the renewal of Environmental Clearance shall be submitted to the Secretariat or the concerned Competent Authority at least _______________before the expiry date of the Environmental Clearance.", "opts": ["3 months", "6 months", "8 months", "4 months"]},
{"n": 6, "stem": "The minimum distance between magazine and public dwellings should be", "opts": ["100 meters", "200 meters", "400 meters", "500 meters"]},
{"n": 7, "stem": "Pril-ammonium nitrate is converted to ammonium nitrate fuel oil by mixing", "opts": ["Petrol", "Kerosene", "High Speed Diesel", "Hot water"]},
{"n": 8, "stem": "Cap sensitive means an explosive which", "opts": ["explodes on initiation by a detonator of minimum strength.", "burns on initiation by a detonator.", "melts on initiation by the ordinary detonator.", "is non-sensitive to ordinary detonator."]},
{"n": 9, "stem": "Where should the mother magazine kept?", "opts": ["Magazine on the roof top", "Magazine under the ground", "Magazine under a dark room", "Magazine on an open ground"]},
{"n": 10, "stem": "A certified “Blaster” means a person", "opts": ["who works as helper in the mines and quarries.", "who is the holder of a valid license to carry out blasting.", "certified by MoHCA to carry out blasting.", "person who is kept to guard the explosives and magazines."]},
{"n": 11, "stem": "All of the following are the mineral ore found in Bhutan EXCEPT", "opts": ["Iron", "Tungsten", "Gold", "Aluminium"]},
{"n": 12, "stem": "Which one of the following minerals is used in paper industry?", "opts": ["Dolomite", "Gypsum", "Talc", "Quartzite"]},
{"n": 13, "stem": "Ferro-silicon metal is produced from which one of the following minerals?", "opts": ["Limestone", "Dolomite", "Granite", "Quartzite"]},
{"n": 14, "stem": "What is “an angle of repose”?", "opts": ["The angle of repose is the angle made by a material, with respect to the horizontal when piled.", "The angle of repose is the angle made by a material, with respect to the vertical when piled.", "The angle of repose is the angle made by a material, with respect to the horizontal when piled.", "The angle of repose is the angle made by a material, with respect to the slope of the area when piled."]},
{"n": 15, "stem": "Drift mining is generally done", "opts": ["for the underground mining.", "in coal mining.", "for placer deposits.", "in exploitation of thin mineral ore."]},
{"n": 16, "stem": "Long wall method is", "opts": ["generally applicable to thin coal seams.", "applied to deep mining.", "applicable to thick coal seams.", "applied to very deep mining and thick coal seams."]},
{"n": 17, "stem": "Strip mining is a method of", "opts": ["underground mining.", "opencast mining with a high degree of mechanization.", "horizon mining.", "long wall mining."]},
{"n": 18, "stem": "Minimum metal percentage, at which mining is profitable, is known as", "opts": ["Average grade", "Cut-off grade", "Mill grade", "Economical grade"]},
{"n": 19, "stem": "The mining terminology, exploitation or winning is", "opts": ["the process of blasting.", "the process of extracting the ore or economic mineral from the earth.", "the process of ventilation.", "the detailed mapping of the ore body."]},
{"n": 20, "stem": "Grab sampling consists in", "opts": ["picking pieces of ore at one place only.", "picking pieces of ore at random to make up a sample.", "picking pieces of coal only.", "picking pieces of ore in a grid fashion."]},
{"n": 21, "stem": "What is the standard contour interval kept to prepare a mine plan in Bhutan?", "opts": ["2 meters", "10 meters", "5 meters", "4 meters"]},
{"n": 22, "stem": "The factor to convert acres to hectares and vice versa is", "opts": ["2.451", "2.471", "2.741", "2.175"]},
{"n": 23, "stem": "What is the use of ERB fund?", "opts": ["Fund to procure mine machineries", "Fund to dump the overburden material", "Fund to procure plants and saplings", "Fund to restore and reclaim mined out areas"]},
{"n": 24, "stem": "The main reports required for leasing a mine are the following", "opts": ["FMFS, EIA and EMP report", "FMFS, SEA and EIA report", "PFS, FMFS and EIA report", "FMFS, EIA and IEE report"]},
{"n": 25, "stem": "If a Promoter operate a mine with ____________ years from the date of signing the Lease Agreement, the lease of the mine will automatically lapse.", "opts": ["1 year", "2 years", "3 years", "4 years"]},
{"n": 26, "stem": "Who has the authority to amend and approve the Mines and Mineral Management Regulation?", "opts": ["The Director General of the Department", "The Cabinet", "The National Assembly", "The Minister of the Ministry"]},
{"n": 27, "stem": "According to the MMMR 2002, a person shall not enter the area of blasting after misfire has occurred due to safety fuse blasting within _____________ after the shot has been fired.", "opts": ["10 minutes", "20 minutes", "30 minutes", "60 minutes"]},
{"n": 28, "stem": "What is Burden?", "opts": ["It is the distance between the first row of the blasting and the face of the bench.", "It is distance between the last row of the blasting and end of the bench.", "It is distance between the two blast holes.", "It is the distance between the two subsequent benches."]},
{"n": 29, "stem": "Coal seam are usually found in", "opts": ["Igneous rocks", "Metamorphic rock", "Sedimentary rocks", "Fossil rocks"]},
{"n": 30, "stem": "No person employed in a mine shall work for more than _____________continuously before he has had a rest interval of at least half an hour.", "opts": ["3 hours", "4 hours", "5 hours", "8 hours"]}
]
"""
FIX = {
    7: {"stem": "Prilled ammonium nitrate is converted to ammonium nitrate fuel oil (ANFO) by mixing it with"},
    29: {"stem": "Coal seams are usually found in"},
}
KEY = {
    7: ("c", "ANFO is about 94% prilled ammonium nitrate and 6% fuel oil - high speed diesel."),
    8: ("a", "A cap-sensitive explosive can be initiated by a single detonator (No. 8 strength) without a booster."),
    12: ("c", "Talc is used as a filler and coating pigment in paper making."),
    13: ("d", "Ferro-silicon is made by smelting quartzite (silica) with iron and a carbon reductant."),
    23: ("d", "The Environmental Restoration Bond secures restoration and reclamation of mined-out areas."),
    28: ("a", "Burden is the distance from the blast hole (first row) to the free face."),
    29: ("c", "Coal forms from buried plant matter in sedimentary basins, so seams occur in sedimentary rocks."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "The main purpose of a mine closure plan is to", ["increase production in the last year of the lease", "make sure the site is left safe, stable and restored for a suitable after-use", "transfer the lease to another company", "calculate the royalty due"], "b",
            "A closure plan sets out how the mine will be made safe, stable and rehabilitated when mining ends."),
    new_mcq(2, T, "Compared with a full Environmental Impact Assessment (EIA), an Initial Environmental Examination (IEE) is", ["a more detailed study for very large projects", "a preliminary, less detailed assessment for projects with limited impacts", "a financial study of the project", "done only after the mine has closed"], "b",
            "An IEE is a screening-level assessment; projects with significant impacts need a full EIA."),
    new_mcq(3, T, "An environmental restoration bond deposited by a lessee is normally", ["returned after the mined area has been satisfactorily restored", "used to buy mining machinery", "paid to the workers as a bonus", "added to the royalty every month"], "a",
            "The bond is security for restoration: released when restoration is satisfactory, forfeited if the lessee fails to restore."),
    new_mcq(4, T, "Which of the following best shows that a restored mine bench has been successfully reclaimed?", ["Bare, freshly graded slopes", "Stable slopes with established, self-sustaining vegetation", "A large stockpile of overburden on the bench", "Standing water on the bench"], "b",
            "Successful reclamation means stable landforms with vegetation that can sustain itself, controlling erosion."),
    new_mcq(5, T, "Baseline environmental data for the EIA of a mining project should be collected", ["after mining has started", "before the project starts, to describe existing conditions", "only at mine closure", "only if there is a complaint"], "b",
            "Baseline data describe the environment before the project, so impacts can be predicted and later monitored against it."),
    new_mcq(6, T, "An explosives magazine is fitted with a lightning conductor mainly to", ["light up the magazine at night", "protect the magazine from a lightning strike that could set off the explosives", "keep the magazine dry", "warn people away from the magazine"], "b",
            "Lightning could ignite the explosives; a properly earthed lightning conductor protects the store."),
    new_mcq(7, T, "Explosives in a magazine should be issued", ["newest stock first", "oldest stock first (first in, first out)", "in any order", "only after they have expired"], "b",
            "First in, first out keeps explosives within shelf life and avoids deteriorated, sensitive stock."),
    new_mcq(8, T, "While blast holes are being charged, which of the following is NOT permitted near the explosives?", ["Using a wooden tamping rod", "Smoking or naked flames", "Keeping unauthorised people away", "Counting the number of holes charged"], "b",
            "Smoking and naked flames are prohibited near explosives; wooden tamping rods are used because they do not spark."),
    new_mcq(9, T, "Gypsum is chemically", ["CaCO₃", "CaSO₄·2H₂O", "CaMg(CO₃)₂", "SiO₂"], "b",
            "Gypsum is hydrated calcium sulphate; calcite is CaCO₃, dolomite CaMg(CO₃)₂, quartz SiO₂."),
    new_mcq(10, T, "The angle of repose of a loose material is the", ["steepest angle, measured from the horizontal, at which the material stays stable when piled", "angle measured from the vertical at which the material slides", "angle between two benches", "angle of the haul road"], "a",
            "Angle of repose is the maximum slope, from the horizontal, at which a loose heap remains stable."),
    new_mcq(11, T, "A horizontal or nearly horizontal entry driven into a hillside to reach a mineral deposit is called", ["a shaft", "an adit", "a winze", "a raise"], "b",
            "An adit is a near-horizontal entry from the surface; a shaft is vertical; winzes and raises connect underground levels."),
    new_mcq(12, T, "In the bord and pillar method of underground coal mining, the coal is", ["all removed in one long face", "first worked by driving roadways (bords) that leave pillars of coal, which may be extracted later", "mined only from the surface", "dissolved and pumped out"], "b",
            "Development forms bords and pillars; pillars support the roof and may be extracted (depillaring) later."),
    new_mcq(13, T, "On a topographic map, contour lines that are very close together indicate", ["a steep slope", "a gentle slope", "flat ground", "a river"], "a",
            "Closely spaced contours mean a large change in height over a short distance - a steep slope."),
    new_mcq(14, T, "The main purpose of an Environmental Management Plan (EMP) for a mine is to", ["fix the selling price of the mineral", "set out the measures to prevent, reduce and monitor environmental impacts", "list the mine's employees", "design the processing plant"], "b",
            "The EMP sets mitigation, monitoring and responsibilities for the impacts identified in the EIA."),
    new_mcq(15, T, "'Dead rent' in a mining lease is", ["royalty paid on minerals that are not sold", "a minimum fixed annual payment due whether or not the mine produces", "rent for the workers' housing", "a fine for an accident"], "b",
            "Dead rent is a minimum annual payment, normally payable when royalty falls below it, which discourages holding idle leases."),
    new_mcq(16, T, "Regulations (rules) made under a mining Act", ["can override the Act", "must be consistent with the Act under which they are made", "do not have legal force", "apply only to foreign companies"], "b",
            "Subordinate legislation gets its authority from the parent Act and cannot go beyond it."),
    new_mcq(17, T, "When a misfire is suspected after a blast, the blaster should", ["go to the face at once to check", "not approach the face until the prescribed waiting time has passed, then inspect and deal with it safely", "drill out the charge immediately", "let the excavator dig out the muck"], "b",
            "A hang-fire may explode late, so nobody returns before the waiting time; misfires are then treated by a competent blaster."),
    new_mcq(18, T, "The main purpose of limiting working hours and giving rest intervals to mine workers is to", ["reduce the wage bill", "reduce fatigue and fatigue-related accidents", "increase overtime", "shorten the life of the mine"], "b",
            "Fatigue reduces alertness and raises accident risk, so hours of work and rest breaks are controlled."),
    saq(2, T, "What are various instrument and apparatus used while blasting a blast hole? Write down the use of each instrument.",
        [("Charging and stemming: wooden tamping rod (push cartridges and stemming, non-sparking), measuring tape/ weighted line (hole depth), scraper/ blow pipe (clean holes)", 1.5),
         ("Initiation: detonators and safety fuse/ detonating cord/ shock tube with fuse cutter/ crimper; exploder (blasting machine) for electric or shock-tube firing; circuit tester/ ohmmeter or galvanometer (check circuit)", 2),
         ("Safety: shot-firing cable, warning siren/ whistle, red flags and danger boards, explosives carrier/ box, PPE; vibration monitor (seismograph)", 1.5)],
        """Instruments and apparatus used in blasting, with their uses:
- Measuring tape or weighted line: checks the depth of each hole before charging.
- Scraper or blow pipe/ compressed air: cleans drill cuttings and water out of the hole.
- Wooden (non-sparking) tamping rod: pushes cartridges into place and compacts the stemming.
- Detonators (plain, electric, or non-electric shock-tube) with safety fuse, detonating cord or shock tube: start the explosion.
- Fuse cutter and crimper: cut the fuse squarely and crimp the detonator firmly onto it without damage.
- Exploder (blasting machine): supplies the firing energy for electric or shock-tube initiation.
- Circuit tester (blasting galvanometer/ ohmmeter): checks continuity and resistance of an electric blasting circuit before firing.
- Shot-firing cable: connects the round to the exploder from a safe distance.
- Explosives carrier/ box: carries explosives and detonators separately and safely to the face.
- Warning siren or whistle, red flags and danger boards: warn and keep people out of the danger zone.
- Seismograph/ vibration monitor (where needed): measures ground vibration and air overpressure."""),
    saq(3, T, "What are the basic rock classification? How are they formed? Give one example of each.",
        [("Igneous: from cooling and solidification of magma/ lava (intrusive/ plutonic and extrusive/ volcanic), e.g. granite, basalt", 1.5),
         ("Sedimentary: from weathering, erosion, transport, deposition and compaction/ cementation (lithification) of sediments, or chemical/ organic precipitation, e.g. sandstone, limestone, shale, coal", 2),
         ("Metamorphic: from existing rocks changed by heat, pressure and fluids without melting, e.g. marble, quartzite, slate, gneiss", 1.5)],
        """Rocks are classified into three basic groups:
1. Igneous rocks - formed by the cooling and solidification of molten magma, either slowly below the surface (intrusive/ plutonic, coarse-grained, e.g. granite) or quickly at the surface as lava (extrusive/ volcanic, fine-grained, e.g. basalt).
2. Sedimentary rocks - formed when older rocks are weathered and eroded, the sediments are transported by water, wind or ice and deposited in layers, then compacted and cemented (lithification); some form by chemical precipitation or from organic remains. Examples: sandstone, shale, limestone, coal.
3. Metamorphic rocks - formed when existing igneous, sedimentary or metamorphic rocks are changed in mineralogy and texture by high temperature, pressure and chemically active fluids, without melting. Examples: marble (from limestone), quartzite (from sandstone), slate, schist, gneiss."""),
    saq(4, T, "What is misfire shot? How is it treated in case of both fuse blasting and electrical or detonating cord blasting?",
        [("Misfire: a charged hole (or part of a charge) that fails to explode when the round is fired; danger of hang-fire", 1),
         ("Fuse blasting: wait the prescribed time (e.g. at least 30 minutes, or as per regulations) before approaching; then a competent blaster removes stemming carefully (wooden/ copper tool or water jet), re-primes and re-fires, or drills a relief hole parallel at a safe distance (e.g. ≥ 30 cm/ as prescribed) and blasts it; search muck for unexploded explosives; record and report", 2),
         ("Electric/ detonating cord: disconnect cable from exploder and short it; wait the prescribed time (shorter, e.g. ≥ 5-15 min); check and repair the circuit and re-fire if the leads/ cord are intact; otherwise remove stemming and re-prime or use a relief hole; same muck search, guarding and recording", 2)],
        """A misfire is a charged blast hole, or part of a charge, that fails to explode when the round is fired. It is dangerous because it may explode later (hang-fire) or during loading, drilling or handling.
Treatment - general: guard the area, keep everyone out until the waiting time has passed, let only the competent blaster deal with it, never drill into or near the old hole or pull out the charge by the fuse or leads, search the blasted muck for unexploded explosives, and record and report the misfire.
Fuse blasting: wait the prescribed time (at least 30 minutes, or as the regulations require) after the last shot before approaching, since a slow-burning fuse may still fire. Then remove the stemming carefully with a wooden or copper tool or water jet, insert a new primer and re-fire; or drill a relief hole parallel to the misfired hole at the prescribed safe distance (e.g. at least 30 cm away) and blast it to dislodge the charge.
Electric or detonating cord blasting: first disconnect the firing cable from the exploder and short the leads; wait the prescribed time (shorter than for fuse, e.g. at least 5-15 minutes). Inspect the circuit: if the leads or the cord are undamaged, test, reconnect and re-fire. If not, remove the stemming and re-prime, or drill and fire a relief hole, as for fuse blasting."""),
    dict(saq(5, T, "In bench blasting, explain the terms burden, spacing, stemming and sub-drilling, and state why each is important.",
        [("Burden: distance from the hole to the free face (or between rows); too large - poor fragmentation, toe, fly rock from collar; too small - fly rock, air blast", 1.5),
         ("Spacing: distance between holes in a row (usually 1-1.5 x burden); controls fragment size and even breakage", 1),
         ("Stemming: inert material (drill cuttings/ crushed stone) in the top of the hole (about 0.7-1 x burden); confines gases, reduces fly rock and air blast", 1.25),
         ("Sub-drilling: drilling below the bench floor (about 0.3 x burden); breaks the toe to give a level floor", 1.25)],
        """Burden is the distance from a blast hole to the nearest free face (or between rows). It decides how much rock each hole must break: too large a burden gives poor fragmentation, toes and boulders; too small a burden lets gas escape through the face, causing fly rock and air blast.
Spacing is the distance between adjacent holes in the same row, usually 1 to 1.5 times the burden. It controls how evenly the rock between holes is broken and the size of the fragments.
Stemming is inert material, such as drill cuttings or crushed stone, placed in the upper part of the hole above the charge, usually about 0.7-1 times the burden in length. It confines the explosive gases so that their energy breaks rock instead of escaping, and reduces fly rock, air blast and noise.
Sub-drilling is the length a hole is drilled below the planned bench floor, usually about 0.3 times the burden. It makes the blast break the rock at floor level, giving a level floor without toes, which helps loading and the next bench."""), real=False, new=True),
]
C1 = """CASE I
You are a Mining Engineer at the Department of Geology & Mines. You are asked by your supervisor to go to a proposed stone quarry site and carry out pre-feasibility study and prepare a report. The figure shows the tentative demarcation of the proposed site with contour lines (heights in metres; line A-A' is the section line)."""
C2 = """CASE II
You are a Mining Engineer working for a private mining company in Bhutan. You are given a responsibility to design and develop a new mine. The mine is leased for 10 years with stripping ratio of 0.10 : 1.0 (OB : Mineral). The mine is situated on a hill having a slope of 60° with flat top and base. The mine area is 30 acres. There is a small stream located at a distance of 300 meters from the mine. The production target of the Company is 100,000 MT per year."""
Q += case("mining2021", 1, T, C1, image=MAP, issues=DRAW + [LAW, "Map readings (heights at A and A', dip symbols) are read from the printed figure: check."], items=[
    ("1. What are the factors that you will consider while carrying out the pre-feasibility study? Please describe each.", 10,
     [("Geology and reserve: rock type and quality (strength, suitability for aggregate), extent, estimated reserve, overburden thickness/ stripping ratio, structure (dip of beds, joints)", 2.5),
      ("Topography, access and infrastructure: slopes, road access, distance to market/ users, power, water, space for crusher, stockpiles and dumps", 2),
      ("Environmental and social: forest, streams and drinking water sources, settlements, religious/ cultural sites, protected areas, land ownership, community views, hazards (landslides, drainage)", 2.5),
      ("Mining method and safety: open-cast benching, equipment, slope stability; economics: rough capital and operating cost, market demand, price, royalty, viability; legal requirements and clearances", 3)],
     """Factors for the pre-feasibility study:
1. Geology and reserve - type and quality of the rock (strength, durability, suitability as building stone or aggregate), extent of the deposit, approximate reserve, thickness of overburden and stripping ratio, and structure (dip and strike of beds, joints, faults), which affect stability and quality.
2. Topography - slope of the ground, height of the hill and drainage, which control bench layout, access and the direction of working.
3. Access and infrastructure - existing roads and the length of new road needed, distance to markets and users, availability of power and water, and space for crusher, stockpiles, magazine, office and dumps.
4. Environmental factors - forest cover, streams and springs, drinking water sources, wildlife and protected areas, landslide and erosion risk, dust, noise and vibration effects.
5. Social factors - distance to settlements, farmland, schools, religious and cultural sites, land ownership and community views.
6. Mining method and safety - open-cast benching from the top, equipment needed, slope stability and safe working.
7. Economics - market demand, price, rough capital and operating costs, royalty and taxes, and viability.
8. Legal and administrative - whether the area is free of other rights and outside restricted areas, and which clearances will be needed."""),
    ("2. Describe the type of land formation from the above drawing.", 2,
     [("A hill (knoll) with its summit at about 790 m inside the lease, elongated roughly west-east as a ridge; concentric closed contours rising to the top", 1),
      ("Slopes fall on all sides: gentler towards the north-west and west (wider contour spacing), steep towards the south-east/ east (closely spaced contours down to about 470-520 m)", 1)],
     "The contours form closed rings rising to a summit of about 790 m inside the proposed lease, so the land formation is a hill (knoll), elongated roughly west-east like a ridge. The ground falls away on all sides; the slope is gentler towards the north-west and west, where the contours are wider apart, and steep towards the south-east and east, where the contours are closely spaced and fall to about 470-520 m."),
    ("3. Please draw a cross-section of A-A'.", 5,
     [("Method: horizontal axis = distance along A-A' to scale, vertical axis = elevation (suitable vertical scale/ exaggeration stated); points where each contour crosses the line transferred and joined smoothly", 2),
      ("Shape: from A (about 700 m) rising gently to about 780-790 m near the summit, then falling steeply to about 520 m at A'", 2),
      ("Labels: A and A', elevations, scales, title; lease boundary marked", 1)],
     """Method: draw a horizontal base line equal to the length of A-A' on the map and a vertical axis of elevation (for example 500-800 m, with a stated vertical exaggeration). Lay a strip of paper along A-A', mark each point where a contour crosses the line with its height, transfer the marks to the base line, plot each at its elevation and join the points with a smooth curve. Mark A, A', the lease boundary, the scales and a title.
Shape of the section: from A at the north-west (about 700 m) the ground rises fairly gently across the 720-770 m contours to a high point of about 780-790 m just south-west of the summit; it then falls steadily, and on the south-eastern side the closely spaced contours give a steep slope down to about 520 m at A'. The section shows an asymmetric hill - gentle on the A side and steep on the A' side."""),
    ("4. Where will you choose the site to dump the overburden? Give reason.", 5,
     [("Site: on gentle, stable ground close to the working area but outside the deposit (not sterilising reserves) - e.g. the gentler north-western/ western side, or a dry depression; not on the steep south-eastern slope", 3),
      ("Reasons: stable foundation and safe dump slopes, short haul, away from streams/ springs and not upslope of settlements, roads or farms, easy drainage control, space for terraces, toe wall and later reclamation", 2)],
     "I would place the overburden dump on gentle, stable ground close to the quarry but outside the mineable rock, for example on the gentler north-western/ western side of the hill or in a dry depression nearby - not on the steep south-eastern slope, where closely spaced contours show slopes on which a dump could slide. Reasons: a gentle, stable base gives safe dump slopes; a short haul lowers cost; it does not cover (sterilise) the reserve; it is away from streams and springs and not upslope of settlements, roads or farms, so a failure or runoff would not harm them; and it leaves room for a toe wall, terraces, drains and later revegetation."),
    ("5. Identify some of the environmental impact that are likely to take place because of the quarry operation and mention some of the mitigation methods.", 10,
     [("Impacts (at least five): loss of forest/ vegetation and habitat, soil erosion and landslides from benches and dumps, water pollution/ sedimentation of streams, dust, noise, ground vibration and fly rock, visual impact, traffic, effects on nearby communities", 5),
      ("Matching mitigation: clear only as needed, topsoil storage, benching and stable slopes, toe walls and gabions, drains and settling ponds, water spraying, controlled blasting and blasting times, covered trucks, buffer zones, progressive reclamation and plantation, monitoring, ERB", 5)],
     """Likely impacts and mitigation:
- Loss of forest, vegetation and wildlife habitat - clear only the area needed, phase the clearing, compensatory plantation and progressive reclamation.
- Soil erosion, slope failure and landslides from benches and dumps on the hill - proper bench design and stable slopes, topsoil stored for reuse, toe walls, gabions and terraced dumps, revegetation.
- Water pollution and sedimentation of streams from runoff - catch drains around the quarry and dumps, check dams and settling ponds, no dumping near streams.
- Dust from drilling, blasting, crushing and haul roads - wet drilling, water spraying, covered trucks, speed limits, green belts.
- Noise, ground vibration and fly rock from blasting and machines - controlled blast design (proper burden and stemming, delays), fixed blasting times with warnings, maintained machines, buffer zone from houses.
- Visual impact and loss of landscape - progressive benching from the top, plantation on finished benches.
- Traffic, safety and social effects on communities - road maintenance, signs, consultation and grievance redress.
Monitoring of air, water, noise and slopes and the Environmental Restoration Bond ensure that the measures are carried out."""),
    ("6. Which agencies are responsible to demarcate the quarry boundary?", 3,
     [("Department of Geology and Mines (technical demarcation, lease area as per approved plan)", 1), ("Land authority - National Land Commission Secretariat/ Dzongkhag land record and survey (land ownership, cadastral survey)", 1), ("Department of Forests and Park Services/ territorial forest division and Dzongkhag/ Gewog administration (joint verification on site)", 1)],
     "The quarry boundary is demarcated in a joint field exercise led by the Department of Geology and Mines (which checks the lease area against the approved plan and fixes the boundary pillars), with the land authority - the National Land Commission Secretariat and the Dzongkhag land record/ survey officials - for the cadastral survey and land ownership, and the Department of Forests and Park Services (territorial forest division) and the Dzongkhag and Gewog administration for forest land and local verification. [Examiner: check against the current rules.]"),
    ("7. What basic instrument you should carry with you while carrying out Pre-feasibility Study?", 5,
     [("Map and location: topographic map/ site map, GPS, compass/ clinometer (Brunton) for dip, strike and slope", 2), ("Geological: geological hammer, hand lens, sample bags, markers, acid bottle (HCl), measuring tape", 2), ("Recording and safety: field notebook, camera, laptop/ tablet, PPE (helmet, boots), first aid", 1)],
     "Topographic map and site plan of the area; handheld GPS to record locations and boundary points; geological (Brunton) compass with clinometer to measure dip, strike and slope angles; measuring tape; geological hammer and chisel to break fresh rock; hand lens to identify minerals; dilute hydrochloric acid to test for carbonates; sample bags, markers and labels; field notebook, pencil and camera; and safety equipment - helmet, safety boots and a first-aid kit."),
    ("8. What are the different ways of leasing a mine/quarry in Bhutan?", 5,
     [("Application by an individual/ company for an area it identifies, with the required documents, processed by the department (first come first served where allowed)", 2), ("Open competitive bidding/ auction of mineral blocks or sites identified by the government", 2), ("Allotment of strategic minerals/ sites to state-owned enterprises (e.g. SMCL) or for public works as decided by the government", 1)],
     "In general terms: (1) an individual or company identifies a site and applies to the Department of Geology and Mines for a lease, with the required documents, and the application is processed through the steps in the Act and rules; (2) the government identifies mineral sites or blocks and leases them through open competitive bidding or auction; and (3) the government allots strategic minerals or sites to state-owned enterprises (such as the State Mining Corporation Limited) or for public works. [Examiner: check against the Act and rules now in force.]"),
])
Q += case("mining2021", 2, T, C2, issues=[LAW, "Q2 bench dimensions and Q10 water quantities are illustrative estimates: check."], items=[
    ("1. What type of mining method will you propose for the operation of the mine? Why?", 5,
     [("Open-cast (surface) mining by the hillside/ contour benching method, working top-down from the flat top", 3), ("Reasons: very low stripping ratio (0.1 : 1), deposit forms the hill above base level, moderate production, lower cost, natural drainage, safe and simple, as Bhutan practice", 2)],
     "I would propose open-cast mining by the hillside (contour) benching method, developed from the flat top downwards in benches. Reasons: the stripping ratio is very low (0.1 : 1), so little waste must be moved; the mineral forms the hill above the base level, so it can be worked from the surface with natural drainage; the production target (100,000 t a year) is moderate and suits excavators and dumpers; costs are lower and recovery higher than underground mining; and working top-down on benches keeps the 60° slope stable and safe."),
    ("2. What bench height and width you will propose for the operation of the mine? Give reason.", 4,
     [("Proposal, e.g. bench height about 5-6 m (not more than the reach of the excavator) and width at least 6-10 m (more than the bench height/ width of largest machine plus safety berm)", 2), ("Reasons: safe digging reach, slope stability on a 60° hill, room for drilling, loading and dumper movement, catch bench for falling rock; follow the approved mine plan/ rules", 2)],
     "I would propose benches about 5-6 m high and at least 6-10 m wide (working benches wider for dumper turning). Reasons: the height should not exceed the digging reach of the hydraulic excavator, so the face can be scaled and loaded safely; on a steep 60° hillside, modest benches with a bench face of about 60-70° and a wide berm give a stable overall slope; the width must be greater than the height and enough for the drill, excavator and dumper to work and turn with a safety berm at the edge; and wide benches catch falling rock. The final figures must follow the approved mine plan and the safety rules."),
    ("3. What are various activity you need to carry before you actually start excavation of the material/mineral?", 5,
     [("Statutory: lease agreement signed, approved mine plan/ FMFS and environmental clearance conditions, ERB deposited, boundary pillars fixed, permits (explosives, forest)", 2), ("Site preparation: access road and ramps, clearing vegetation, topsoil removal and storage, drains and settling pond, dump site with toe wall, magazine, site office, first aid, signs", 2), ("Manpower and equipment, safety training, baseline monitoring, informing community/ authorities", 1)],
     "Before excavation: complete the statutory requirements - sign the lease agreement, obtain the approved mine plan and environmental clearance and follow their conditions, deposit the Environmental Restoration Bond, fix the boundary pillars and get permits for explosives and tree felling. Prepare the site - build the access road and ramps, clear vegetation only in the first working area, strip and store topsoil, dig catch drains and a settling pond, prepare the overburden dump with a toe wall, and set up the site office, magazine, workshop, first-aid room, water supply and warning signs. Mobilise equipment and trained manpower, give safety induction training, record baseline environmental data, and inform the department, Dzongkhag and the community of the start of work."),
    ("4. During monsoon, there are chances of mine runoff water going into the stream. What precautionary method you will develop in order to avoid the muddy water going into the stream?", 4,
     [("Divert clean water: catch drains/ garland drains above the mine to keep upslope water out", 1), ("Collect mine runoff in lined/ stone drains and pass it through settling (sedimentation) ponds/ check dams before release; clean ponds regularly", 1.5), ("Stabilise disturbed ground: toe walls/ gabions for dumps, bench drains, revegetation, silt fences; buffer of undisturbed vegetation near the stream; monitor water quality", 1.5)],
     "Construct garland (catch) drains above the working area to divert clean upslope water away from the mine. Collect all runoff from benches, haul roads and dumps in stone-lined drains and lead it into a series of settling ponds and check dams so that silt settles before the water is released; desilt the ponds before and during the monsoon. Protect disturbed ground: toe walls and gabions at the dump, slight back-slope and drains on benches, silt fences, and early revegetation of finished benches and dumps. Keep a strip of natural vegetation as a buffer beside the stream, do not dump near it, and monitor the stream's turbidity."),
    ("5. What type of explosives and what method of initiation will you propose to excavate the given amount of production target?", 5,
     [("Explosives: ANFO as the main column charge in dry holes; cartridged emulsion/ slurry as primer and in wet holes (monsoon)", 2.5), ("Initiation: non-electric shock-tube (NONEL) detonators with delays, or detonating cord with cord relays; electric detonators possible; safety fuse avoided; reasons - safety, delays reduce vibration and fly rock, better fragmentation", 2.5)],
     "Explosives: ANFO as the column charge in dry holes, because it is cheap, safe to handle and suitable for medium-strength rock; cartridged emulsion or slurry explosive as the primer (booster) and in wet holes, especially in the monsoon, because ANFO is not water resistant. Initiation: non-electric shock-tube (NONEL) detonators with surface and in-hole delays, or detonating cord with cord relays, fired by an exploder. These are safer than safety fuse, are not affected by stray currents or lightning as much as electric detonators, and delays fire the holes one after another, which reduces ground vibration and fly rock and improves fragmentation for the 100,000 t a year target."),
    ("6. What Occupational Health and Safety (OHS) method will you adopt for the workers working in the mine?", 5,
     [("PPE: helmet, safety boots, high-visibility vest, gloves, goggles, ear protection, dust masks", 1.5), ("Safe systems: training/ induction, SOPs and permits, blasting rules and danger zone, bench and slope inspections, haul road rules, machine maintenance, signage", 2), ("Health and emergency: dust and noise control, health check-ups, first aid and trained first aider, emergency plan and drills, accident reporting, welfare (drinking water, toilets, rest), working hours", 1.5)],
     "Provide and enforce personal protective equipment - helmets, safety boots, high-visibility vests, gloves, goggles, ear protection and dust masks. Train all workers at induction and regularly; write safe operating procedures and permits for blasting, machine operation and work at heights; enforce the blasting danger zone, warnings and guards; inspect benches and slopes daily and scale loose rock; set haul road rules (speed limits, berms, right of way); maintain machines; and display safety signs. Protect health with water spraying for dust, noise control, periodic medical check-ups and limited working hours with rest breaks. Keep a first-aid room and trained first-aiders, an emergency response plan with drills, and report and investigate accidents and near misses. Provide welfare facilities - drinking water, toilets and a rest shelter."),
    ("7. How many metric tons of material/mineral you need to excavate on daily basis? Show the rough calculation.", 4,
     [("Overburden = 0.10 x 100,000 = 10,000 t/yr; total material = 110,000 t/yr (assuming the ratio by weight)", 1.5), ("Working days stated (e.g. 300/yr): mineral ≈ 333 t/day, OB ≈ 33 t/day, total ≈ 367 t/day", 2), ("Assumptions stated (days, ratio basis; per shift if one shift)", 0.5)],
     """Mineral = 100,000 t per year. Overburden = 0.10 x 100,000 = 10,000 t per year (taking the stripping ratio by weight). Total material = 110,000 t per year.
Assuming 300 working days a year: mineral = 100,000 / 300 ≈ 333 t/day; overburden = 10,000 / 300 ≈ 33 t/day; total ≈ 367 t/day (about 370 t/day). With one 8-hour shift this is about 46 t per hour. (If fewer working days are assumed because of the monsoon, e.g. 250 days, the total is 440 t/day.)"""),
    ("8. What precautionary method will you develop for the overburden dump yard?", 4,
     [("Site and foundation: stable, gentle ground away from the stream (300 m)/ drainage lines and settlements; topsoil removed and stored", 1), ("Design: toe wall/ gabion, dumping in lifts/ terraces with berms, overall slope about 28° or flatter, compaction", 1.5), ("Drainage and protection: garland drains, settling pond, no dumping in water courses, revegetation, monitoring for cracks/ movement, safety berm at the tipping edge", 1.5)],
     "Locate the dump on stable, gentle ground away from the stream, drainage lines and settlements, and remove and store the topsoil first. Build a toe wall or gabion wall at the base; dump in lifts (terraces) of about 5-10 m with berms, keeping the overall slope at the angle of repose or flatter (about 26-28° or less) and compacting the material. Provide garland drains around and drains on the berms leading to a settling pond, and never dump in water courses. Keep a safety berm (bund) at the tipping edge for dumpers, revegetate finished terraces, and inspect regularly for cracks, bulging or movement, especially in the monsoon."),
    ("9. What are the different types of waste that you expect will be generated from the mine operation? How will you dispose it?", 5,
     [("Waste types: overburden/ waste rock and topsoil; fines/ silt from settling ponds and crusher; used oil, grease, filters, batteries, tyres, scrap; explosive packaging; domestic waste and sewage", 2.5), ("Disposal: OB to engineered dump/ backfill; topsoil stored for reclamation; silt to dump or reuse; used oil and hazardous waste stored and sent to authorised recyclers; scrap/ tyres sold for recycling; explosive packaging burnt under supervision as per rules; domestic waste segregated - compost/ municipal landfill; septic tanks", 2.5)],
     """Wastes and their disposal:
- Overburden and waste rock - placed on the engineered dump or used to backfill mined-out benches; some may be used for roads.
- Topsoil - stored separately and protected for reclamation.
- Silt and fines from settling ponds and the crusher - dried and placed on the dump or used where suitable.
- Used oil, grease, filters and batteries (hazardous) - collected in sealed containers on a bunded floor and handed to authorised recyclers; never poured on the ground.
- Scrap metal, worn parts and tyres - collected and sold for recycling.
- Explosive packaging - destroyed under supervision as the explosives rules require; never left lying.
- Domestic waste from the camp and office - segregated, biodegradable waste composted, the rest taken to the municipal landfill; sewage to septic tanks and soak pits."""),
    ("10. Please estimate the quantity of water required in liters for different activities in mine operation.", 4,
     [("Activities listed: dust suppression on haul roads/ faces, wet drilling, crusher/ screening dust control (if any), equipment washing, domestic use of workers, plantation/ nursery", 1.5), ("Reasonable estimate for each with assumptions (e.g. road spraying ~1 L/m² x area x times/day; workers ~45 L/person/day)", 2), ("Total per day (e.g. about 25,000-35,000 L/day) clearly added", 0.5)],
     """Illustrative estimate (assumptions stated):
- Dust suppression on haul roads: 1 km x 7 m = 7,000 m², sprayed at about 1 L/m², 3 times a day ≈ 21,000 L/day.
- Dust suppression at faces, loading and stockpiles: ≈ 3,000 L/day.
- Wet drilling: ≈ 1,000 L/day.
- Washing of equipment and vehicles: ≈ 1,500 L/day.
- Domestic use for about 30 workers at about 45 L per person per day ≈ 1,350 L/day.
- Plantation and nursery for reclamation: ≈ 1,000 L/day.
Total ≈ 28,850 L/day, say about 30,000 litres per day in the dry season (less in the monsoon, when road spraying is not needed)."""),
])
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 5, "marks_each": 5, "answer_any": None},
    {"title": "Section B: Case study (answer either Option I or Option II)", "type": "passage", "count": 2, "marks_each": 45, "answer_any": 1},
]
