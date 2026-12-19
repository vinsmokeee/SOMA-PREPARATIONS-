"""ME Technical Paper III (Subject Specialisation Paper), Fishery Science: NEW questions, batch 1.
Written by Claude (not from a real paper) to reach the founder's target of 5 fresh Fishery mocks (founder, 19 Dec 2026:
"5 mocks are enough for Fishery"). After the 2011, 2012, 2019, 2020 and 2023 papers were loaded, the gap was
1 case study and 2 short answers.
- NS1 water quality (DO, pH, ammonia); NS2 feed conversion ratio (calculation). Neither topic has its own short answer
  in the loaded papers.
- Case (50 marks, 5 x 10): mortality in a rainbow trout raceway farm in the dry season (diagnosis from water readings,
  emergency action, water exchange calculation, SGR and FCR calculation, biosecurity plan). The loaded cases cover
  population estimation, carp polyculture stocking, feeding charts, raceway size, CBFM, EIA, invasive species and
  feasibility, so the scenario and calculations are new.
Facts are standard textbook facts; the trout temperature and oxygen figures were checked on the web (sources recorded
in each item's issues). Everything is in Claude's own words. Bhutan-specific facts are left out.
Answer keys and model answers were written by Claude: a fisheries expert must check them before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, saq_new, case_new = _c["RUBRIC"], _c["STANDARD"], _c["saq_new"], _c["case_new"]

BATCH = "ME Paper III (Technical, Fishery Science): new questions, batch 1"
GROUP_TAG = "fishnew1"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "fishery"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Fishery Science"
T = TOPIC

S_TROUT = "Source: FAO Cultured Aquatic Species Information Programme, Oncorhynchus mykiss (tolerates 0-27 C; spawning and growth 9-14 C; optimum for culture below 21 C) https://fao.org/fishery/docs/CDrom/aquaculture/I1129m/file/en/en_rainbowtrout.htm ; Ontario, Species profiles for aquaculture: rainbow trout (oxygen kept at 80-100% saturation) https://www.ontario.ca/document/species-profiles-aquaculture/rainbow-trout"
S_SMALL = "Source: FAO Fisheries and Aquaculture Technical Paper 561, Small-scale rainbow trout farming (2011) https://fao.org/4/i2125e/i2125e.pdf"
S_WQ = "Source: standard aquaculture water quality ranges (e.g. Boyd, Water Quality in Ponds for Aquaculture); FAO Technical Paper 561 https://fao.org/4/i2125e/i2125e.pdf"
S_FCR = "Source: FAO, Fish feed and feeding (feed conversion ratio = feed given / weight gained), standard definition; no web page opened for this item"

UNCERTAIN = []
REPEATS = []

Q = [
    saq_new(1, T, "Why are dissolved oxygen, pH and ammonia monitored regularly in fish ponds? Give the safe range of each for pond fish culture.",
            [("Dissolved oxygen: needed for respiration; low DO (below about 5 mg/L for warm-water fish; trout need more) causes stress, poor feeding, gasping at the surface and death; lowest at dawn", 2),
             ("pH: affects fish physiology and the toxicity of ammonia; safe range about 6.5-9 (best 7-8.5); acid or very alkaline water damages gills", 1.5),
             ("Ammonia: waste from fish and decaying feed; un-ionised ammonia (NH3) is toxic, keep below about 0.02-0.05 mg/L; its share rises with higher pH and temperature", 1.5)],
            "Dissolved oxygen (DO) is needed for fish respiration and for the breakdown of organic matter. When DO falls (at night and early morning, in hot weather, after an algal crash or with overstocking and overfeeding), fish stop feeding, gather and gasp at the surface or at the inlet, and can die. For warm-water pond fish DO should stay above about 5 mg/L; cold-water fish such as trout need higher levels (close to saturation). pH shows how acid or alkaline the water is. It affects gill function, the natural productivity of the pond and the toxicity of ammonia; a range of about 6.5-9 is safe, 7-8.5 is best, and acid water is corrected by liming. Ammonia is the main nitrogen waste of fish and also comes from uneaten feed and decaying matter. The un-ionised form (NH3) is toxic and damages gills; its proportion rises as pH and temperature rise, so the same total ammonia is more dangerous in warm, alkaline water. Un-ionised ammonia should be kept below about 0.02-0.05 mg/L by not overfeeding, correct stocking and water exchange. Regular monitoring lets the farmer act before fish are lost.",
            issues=[S_WQ]),
    saq_new(2, T, "Define feed conversion ratio (FCR). In a carp pond, 900 kg of feed was given during the culture period and the fish biomass rose from 200 kg to 800 kg. Calculate the FCR and suggest two ways the farmer could improve it.",
            [("Definition: FCR = weight of feed given / weight gained by the fish; lower FCR = better feed use", 1.5),
             ("Calculation: gain = 800 - 200 = 600 kg; FCR = 900 / 600 = 1.5", 2),
             ("Two ways: good quality feed of the right size/ protein; feed by rate and temperature, avoid overfeeding, remove uneaten feed; good water quality and health; right stocking density", 1.5)],
            "Feed conversion ratio is the amount of feed given divided by the weight gained by the fish in the same period: FCR = feed given (kg) / weight gain (kg). The lower the FCR, the more efficiently the feed is turned into fish flesh. Here the weight gain is 800 - 200 = 600 kg, so FCR = 900 / 600 = 1.5, i.e. 1.5 kg of feed produced 1 kg of fish. Ways to improve it: (1) use good quality feed with the right protein content and pellet size for the fish, stored dry so it does not spoil; (2) feed the correct daily ration according to fish weight and water temperature, several times a day, and avoid overfeeding by watching how fast the feed is eaten; (3) keep good water quality (oxygen, ammonia) and healthy fish, because stressed or sick fish eat poorly; (4) stock at the right density.",
            issues=[S_FCR]),
]

INTRO = ("CASE STUDY: A private rainbow trout farm in a cold highland district grows fish to market size in four concrete "
         "raceways. Each raceway is 30 m long and 3 m wide with 1 m of water. The raceways are fed by a stream that normally "
         "gives 30 litres per second (L/s). In late May, after a long dry spell, the stream flow fell to 15 L/s and the "
         "afternoon water temperature rose from about 12 C to 19 C. Over one week daily deaths rose from about 10 to 150 fish. "
         "The fish crowd at the inlet, gasp at the surface and feed poorly; some have frayed fins and white patches on the skin. "
         "Afternoon readings in the lower raceway were: dissolved oxygen 4.5 mg/L, pH 8.4, total ammonia 1.5 mg/L. Each raceway "
         "holds about 3,000 kg of fish.")

Q += case_new("fishnew1", 1, T, INTRO, issues=[S_TROUT, S_SMALL, S_FCR], items=[
    ("1. Explain the most likely causes of the deaths, using the readings and signs given in the case.", 10,
     [("Low dissolved oxygen: 4.5 mg/L is far too low for trout (need near saturation); gasping at the surface and crowding at the inlet are signs of oxygen stress", 3),
      ("High temperature: 19 C is above the best range for trout (growth best at about 9-14 C, optimum for culture below 21 C); warm water holds less oxygen and raises fish oxygen demand", 2),
      ("Ammonia: total ammonia 1.5 mg/L at pH 8.4 and 19 C gives a toxic share of un-ionised ammonia; reduced flow lets waste build up", 2),
      ("Halved water flow and high stocking load: less water exchange, more waste per litre; stress lowers immunity", 1.5),
      ("Secondary infection: frayed fins and white patches suggest fin rot/ bacterial or fungal (e.g. Saprolegnia) infection or parasites following stress", 1.5)],
     "The main cause is environmental stress from the fall in stream flow. (1) Oxygen: trout are cold-water fish that need water close to oxygen saturation; an afternoon DO of 4.5 mg/L is dangerously low, and the gasping at the surface and crowding at the inlet (where the water is freshest) are classic signs of oxygen shortage. (2) Temperature: water at 19 C is well above the range in which trout grow best (about 9-14 C) and close to the upper limit for culture (about 21 C); warm water holds less oxygen while the fish's oxygen demand and metabolism rise. (3) Ammonia: with half the flow, waste is diluted half as much. A total ammonia of 1.5 mg/L at pH 8.4 and 19 C means a large share is in the toxic un-ionised form (NH3), which damages the gills and makes oxygen uptake even harder. (4) Load: about 3,000 kg of fish per raceway on half the flow is too heavy a load. (5) Stress weakens the immune system, so opportunistic infections follow: the frayed fins and white patches suggest bacterial fin rot, fungus (Saprolegnia) or skin parasites. Deaths are therefore caused by low oxygen, heat and ammonia stress, with secondary disease."),
    ("2. What immediate actions would you take on the farm to stop the deaths?", 10,
     [("Stop or reduce feeding at once (less oxygen demand and ammonia)", 2),
      ("Add oxygen: aerators/ paddle or splash aeration, cascades at the inlet, pure oxygen if available", 2),
      ("Reduce the load: harvest/ sell market-size fish, move or thin fish to other units; do not handle fish in the heat of the day", 2),
      ("Increase and protect the water supply: clear the intake, divert other sources, shade raceways; remove dead fish and waste daily", 2),
      ("Health: diagnose the skin problem (sample to a laboratory/ vet), treat only as advised (e.g. salt bath), isolate sick fish, record deaths and water readings", 2)],
     "1. Stop feeding, or feed only a small ration in the cool morning, because digestion uses oxygen and uneaten feed adds ammonia. 2. Add oxygen immediately: run aerators or splash/ paddle aeration, make the inflow fall over a cascade or baffles, and use bottled oxygen if the farm has it. 3. Lower the biomass: harvest and sell the fish that are near market size, and thin the remaining fish into the other raceways or holding tanks so that each unit carries less load; handle fish only in the cool early morning. 4. Make the most of the water: clean the intake and screens, check for leaks, divert any other spring or stream, and shade the raceways to keep the water cooler. 5. Remove dead and dying fish several times a day and bury or burn them away from the water; clean waste from the raceway floor. 6. Fish health: send samples of sick fish to the nearest fisheries or veterinary laboratory to identify the skin disease, isolate badly affected fish, and use treatments (such as a short salt bath) only as advised by the expert. 7. Measure DO, temperature and ammonia twice a day and record deaths to see whether the actions are working."),
    ("3. Calculate for one raceway: (i) its water volume; (ii) the number of complete water exchanges per hour and the time for one complete exchange at the normal flow (30 L/s) and at the reduced flow (15 L/s); (iii) the fish load in kg per L/s of inflow at both flows. Comment on the results. (Assume all the stream flow passes through this raceway.)", 10,
     [("(i) Volume = 30 x 3 x 1 = 90 m3", 1.5),
      ("(ii) 30 L/s = 108 m3/h: 108/90 = 1.2 exchanges per hour, one exchange in 90/108 h = 0.83 h (about 50 minutes)", 2.5),
      ("(ii) 15 L/s = 54 m3/h: 0.6 exchanges per hour, one exchange in about 1.67 h (100 minutes)", 2),
      ("(iii) 3,000/30 = 100 kg per L/s; 3,000/15 = 200 kg per L/s: load per unit of water doubled", 2),
      ("Comment: half the oxygen supply and twice the waste per litre; load must be cut (harvest/ thin) or flow and aeration increased", 2)],
     "(i) Volume = length x width x depth = 30 m x 3 m x 1 m = 90 m3.\n(ii) Normal flow: 30 L/s x 3,600 s = 108,000 L/h = 108 m3/h. Exchanges per hour = 108 / 90 = 1.2. Time for one complete exchange = 90 / 108 = 0.83 h, about 50 minutes. Reduced flow: 15 L/s = 54 m3/h. Exchanges per hour = 54 / 90 = 0.6. Time for one exchange = 90 / 54 = 1.67 h, about 100 minutes.\n(iii) Load at normal flow = 3,000 kg / 30 L/s = 100 kg of fish per L/s. Load at reduced flow = 3,000 kg / 15 L/s = 200 kg per L/s.\nComment: when the flow halved, the water was renewed only half as often, so the raceway received half as much fresh oxygen while the same fish produced the same waste. The load per unit of water doubled, and warm water carries even less oxygen. This explains the low DO and high ammonia. Unless the flow can be restored, the biomass should be roughly halved (harvest or thinning), or aeration added to make up the oxygen."),
    ("4. Before the dry spell, one batch of 10,000 trout grew from an average of 50 g to 250 g in 120 days with 90% survival, and 2,400 kg of feed was used. Calculate (i) the specific growth rate (SGR) and (ii) the feed conversion ratio (FCR) of the batch, and comment on the results.", 10,
     [("(i) SGR = (ln final weight - ln initial weight) / days x 100", 1.5),
      ("(i) = (ln 250 - ln 50)/120 x 100 = 1.609/120 x 100 = about 1.34% per day", 2.5),
      ("(ii) Initial biomass 10,000 x 0.05 = 500 kg; final 9,000 x 0.25 = 2,250 kg; gain 1,750 kg", 2.5),
      ("(ii) FCR = 2,400 / 1,750 = about 1.37", 1.5),
      ("Comment: reasonable growth and feed use for trout in good conditions; the dry season will worsen both, so records help decide feeding", 2)],
     "(i) Specific growth rate (SGR, % per day) = (ln final weight - ln initial weight) / number of days x 100. ln 250 - ln 50 = ln (250/50) = ln 5 = 1.609. SGR = 1.609 / 120 x 100 = about 1.34% body weight per day.\n(ii) Initial biomass = 10,000 fish x 0.05 kg = 500 kg. Survivors = 90% of 10,000 = 9,000 fish; final biomass = 9,000 x 0.25 kg = 2,250 kg. Biomass gain = 2,250 - 500 = 1,750 kg. FCR = feed used / biomass gain = 2,400 / 1,750 = about 1.37 (1.37 kg of feed for each kg of fish produced). (If dead fish are counted in the gain, FCR would be slightly lower.)\nComment: growth and feed use were reasonable for trout fed pelleted feed in cool water. In the warm, low-oxygen water of the dry spell, appetite, growth and FCR all get worse and uneaten feed pollutes the water, so the farmer should cut feeding and keep records of growth, feed and deaths to adjust the ration."),
    ("5. Prepare a fish health and biosecurity plan to prevent such losses on the farm in future.", 10,
     [("Water management: monitor flow, temperature, DO, ammonia daily; backup water source/ storage, aerators, shade; plan production around the dry season", 2.5),
      ("Stocking and feeding: stock within the carrying capacity of the lowest seasonal flow; harvest before the dry season; feed by temperature, avoid overfeeding", 2),
      ("Biosecurity: buy healthy, certified seed; quarantine new fish; disinfect nets and equipment, foot dips; control visitors, birds and predators", 2),
      ("Health care: daily observation, remove dead fish, gentle handling, regular health checks and laboratory diagnosis, use medicines only on expert advice (avoid misuse of antibiotics)", 2),
      ("Records and emergency plan: records of water, feed, growth, deaths and treatments; contingency plan and contact with fisheries/ veterinary officers; staff training", 1.5)],
     "1. Water: measure flow, temperature, dissolved oxygen and ammonia every day (more often in summer); install aerators and a standby generator, arrange a second water source or storage tank, keep the intake clean, and shade the raceways. 2. Production plan: base stocking on the carrying capacity of the lowest expected flow of the year, not the normal flow; harvest or sell large fish before the dry season; feed according to fish weight and water temperature and reduce feed in warm weather. 3. Biosecurity: get eggs or fingerlings only from healthy, certified sources; quarantine new fish before mixing; disinfect nets, buckets and vehicles; keep foot dips at the entrance; limit visitors; keep birds, otters and other predators away; dispose of dead fish safely. 4. Health care: watch fish behaviour and feeding daily, remove dead fish promptly, handle fish gently and only in cool hours, do regular health checks, send samples to a laboratory when disease appears, and use drugs or chemicals only on the advice of a fisheries or veterinary officer, keeping withdrawal periods. 5. Records and emergency plan: keep written records of water quality, feeding, growth, deaths and treatments; prepare an emergency plan (who to call, emergency harvest, spare oxygen) and train workers so problems are spotted and handled early."),
])
PATTERN = STANDARD
