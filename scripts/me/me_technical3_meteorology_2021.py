"""ME Technical Paper III (Subject Specialisation Paper), Meteorology and Climate Studies, BCSE 2021 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2024 Meteorology paper (the latest), so it is ADDED to the pattern (30 MCQ, 4 short
answers x 5, two 50-mark cases, answer one). The 2021 layout and marks already match (Case I 10 + 15 + 10 + 10 + 5,
Case II 5 + 5 + 15 + 10 + 15): no re-layout. Short answers have no part marks printed (5 marks each, one question each).
Fixed: MCQ 1 "below 2" (°C added), MCQ 12 grammar, MCQs 20 and 23 superscripts/ subscripts. Short answer 2's standard
deviation formula (a picture) was retyped: SD = √[(1/N) Σ (xᵢ - x̄)²].
Replaced by new MCQs (marked new): 6 ("most significant impact of climate change to Bhutan" - opinion; floods/ extreme
weather and forest degradation both arguable), 17 (true/false with two options on a Bhutan-India satellite launch date -
a time-bound Bhutan fact that cannot be confirmed here), 28 (report to alert pilots
to rapidly changing weather - SPECI is the intended key, but AIRMET/ SIGMET also alert pilots).
Figures: none needed.
Repeats: none (checked against the live Meteorology bank). Similar topics kept: MCQ 16 (3.7 km/h in knots) and 2024
MCQ 22 (1 knot in km/h); MCQ 19 (ITCZ low-pressure belt) and 2024 MCQ 18 (ITCZ associated weather); Case I Q4 (forecast
uncertainty) and 2022 Case II Q4 (answering the media on forecast reliability); Case II Q3/ Q5 (climate impacts,
mitigation and adaptation for Bhutan) and 2024 Case II Q4 (long-term impacts and preparation) - different questions.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Meteorology and Climate Studies): BCSE 2021, batch 1"
GROUP_TAG = "met2021"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "meteorology-hydrology"
ADDS_TO_PAPER = True  # 2024 is the latest Meteorology paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2021 Main Examination, Technical Paper III, Meteorology and Climate Studies", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Meteorology and Climate Studies"

MCQ = r"""[
{
"n": 1,
"stem": "Which treaty/convention agreed to limit global warming to well below 2, preferably to 1.5 degrees Celsius, compared to pre-industrial levels?",
"opts": [
"Paris Agreement",
"Kyoto Protocol",
"Montreal Protocol on Substances that Deplete Ozone Layer",
"United Nations Convention to Combat Desertification"
]
},
{
"n": 2,
"stem": "A qualitative or quantitative representation of the climate system based on the physical, chemical and biological properties of its components, their interactions and feedback processes and accounting for some of its known properties – is a general description of",
"opts": [
"Climate change",
"Climate model",
"Feedback loop",
"Meteorology"
]
},
{
"n": 3,
"stem": "The branch of mathematics that studies continuous change is",
"opts": [
"Algebra",
"Geometry",
"Calculus",
"Trigonometry"
]
},
{
"n": 4,
"stem": "What does it mean to be carbon neutral?",
"opts": [
"There is no emission of carbon.",
"The amount of carbon sequestration is more than the carbon emission.",
"The amount of carbon sequestration and carbon emission are equal.",
"Exploring solar energy."
]
},
{
"n": 5,
"stem": "Deflection taken by objects as they travel long distances around the earth occurs due to",
"opts": [
"Speed of the object",
"Air pressure",
"Coriolis effect",
"El Nino"
]
},
{
"n": 6,
"stem": "What is the most significant impact of climate change to Bhutan?",
"opts": [
"Sea level rise",
"Degradation of forest",
"Decrease in rainfall",
"The risk of floods and extreme weather"
]
},
{
"n": 7,
"stem": "Weather forecasting is",
"opts": [
"Initial value problem",
"Boundary value problem",
"Random prediction",
"Similar to astrology"
]
},
{
"n": 8,
"stem": "What is a climate projection?",
"opts": [
"A response of the climate system to a scenario of future emissions or concentrations of greenhouse gases (GHGs) and aerosols and changes in land use.",
"A change in the state of the climate.",
"Information to enhance users' knowledge and understanding about the impacts of climate change to aid decision-making.",
"An increase in global mean surface temperature."
]
},
{
"n": 9,
"stem": "Which among the following is NOT a Global Climate Model (GCM)?",
"opts": [
"CanESM2",
"WMO",
"MRI-CGCM3",
"IPSL-CM5A-LR"
]
},
{
"n": 10,
"stem": "Which of the following has the highest albedo and more reflected solar radiation?",
"opts": [
"Fresh snow",
"Forest",
"Water",
"Black surface"
]
},
{
"n": 11,
"stem": "Most weather events occur in",
"opts": [
"Stratosphere",
"Troposphere",
"Mesosphere",
"Ground"
]
},
{
"n": 12,
"stem": "Seasons like spring, summer autumn and winter occurs due to",
"opts": [
"tilt of earth’s axis from the vertical.",
"shape of the earth.",
"movement of sun.",
"rotation of the earth."
]
},
{
"n": 13,
"stem": "Inaccuracy of weather forecasts usually occurs due to",
"opts": [
"prediction of the future is difficult.",
"climate change.",
"science is not sufficiently evolved.",
"chaotic nature of the atmosphere."
]
},
{
"n": 14,
"stem": "Monsoon refers to",
"opts": [
"weather disturbance.",
"heavy rain.",
"season in some parts of the earth.",
"seasonal reversal in wind direction and pressure distribution."
]
},
{
"n": 15,
"stem": "What is vorticity?",
"opts": [
"Cyclonic or anti-cyclonic rotation which can be used to assess upper level divergence.",
"Vertical velocity",
"Horizontal velocity",
"Air pressure"
]
},
{
"n": 16,
"stem": "If the wind speed is reported to be 3.7 km/hr, what is the speed in knots?",
"opts": [
"1 knot",
"2 knots",
"3 knots",
"7.4 knots"
]
},
{
"n": 17,
"stem": "Bhutan and India agreed to jointly develop a small satellite for Bhutan to be launched at the end of 2021.",
"opts": [
"False",
"True",
"",
""
]
},
{
"n": 18,
"stem": "Which of the following is true about a geo-stationary satellite?",
"opts": [
"It’s fixed on the ground.",
"Has same relative position with respect to the sun.",
"The location changes around the Earth.",
"Stays over the same location on Earth."
]
},
{
"n": 19,
"stem": "Which statement is true about an intertropical convergence zone (ITCZ)?",
"opts": [
"It’s a low pressure belt near the equator.",
"It’s a high pressure belt in the tropics.",
"It is a jet stream.",
"None of the above."
]
},
{
"n": 20,
"stem": "For a right angled triangle with sides a, b and hypotenuse c, which formula describes the Pythagoras theorem?",
"opts": [
"a2 + b2 = 0",
"a2 + b2 + c2 = 0",
"a2 + b2 = c2",
"a2 + b2 + c2 = 1"
]
},
{
"n": 21,
"stem": "A company wanting to measure employee satisfaction – selects 3 departments at random and conducts interview with all the employees in the 3 departments. What is the type of survey design?",
"opts": [
"Stratified",
"Systematic",
"Cluster",
"Random"
]
},
{
"n": 22,
"stem": "At what height above the ground can you expect jet streams?",
"opts": [
"8 to 15 km",
"3 to 5 km",
"500 millibar",
"Sea level"
]
},
{
"n": 23,
"stem": "Which among the following is NOT a greenhouse gas?",
"opts": [
"Carbon dioxide CO2",
"Nitrogen N",
"Methane CH4",
"Nitrous oxide N2O"
]
},
{
"n": 24,
"stem": "Which El Niño Southern Oscillation (ENSO) pattern is associated with low air pressure and a cooling phase?",
"opts": [
"Orographic effect",
"El Niño",
"La Niña",
"Coriolis effect"
]
},
{
"n": 25,
"stem": "Southern Oscillation Index (SOI) is based on",
"opts": [
"temperature difference between Darwin and Tahiti.",
"air pressure difference between Darwin and Tahiti.",
"movement of warm water in the South.",
"physics equation."
]
},
{
"n": 26,
"stem": "What are the general effects of ENSO on the Indian monsoon?",
"opts": [
"El Niño supresses the monsoon rainfall and La Niña increases it.",
"El Niño increases the monsoon rainfall and La Niña decreases it.",
"Both increases the monsoon rainfall.",
"Both decreases the monsoon rainfall."
]
},
{
"n": 27,
"stem": "What is nationally determined contributions (NDC)?",
"opts": [
"Carbon credit contributions made by each country.",
"Trust fund.",
"Voluntary contributions to climate research.",
"Efforts by countries to reduce national emissions."
]
},
{
"n": 28,
"stem": "What report is used to alert pilots on rapidly changing weather conditions?",
"opts": [
"Terminal Aerodrome Forecast (TAF)",
"Special weather report (SPECI)",
"Airman’s Meteorological Information (AIRMET)",
"Meteorological Aerodrome Reports (METAR)"
]
},
{
"n": 29,
"stem": "Parametrization in numerical weather prediction is done to",
"opts": [
"introduce new parameters in the model.",
"make the models more complex.",
"reduce the run time of the model.",
"replacing small scale or complex processes in a model."
]
},
{
"n": 30,
"stem": "Indian ocean dipole (IOD) is",
"opts": [
"effect of Indian ocean on the weather.",
"movement of warm water.",
"air pressure difference in the Indian ocean.",
"oscillation of sea surface temperature in the Indian ocean."
]
}
]"""

FIX = {
    1: {"stem": "Which treaty/convention agreed to limit global warming to well below 2 °C, preferably to 1.5 °C, compared to pre-industrial levels?"},
    12: {"stem": "Seasons like spring, summer, autumn and winter occur due to"},
    20: {"opts": ["a² + b² = 0", "a² + b² + c² = 0", "a² + b² = c²", "a² + b² + c² = 1"]},
    23: {"opts": ["Carbon dioxide (CO₂)", "Nitrogen (N₂)", "Methane (CH₄)", "Nitrous oxide (N₂O)"]},
}
KEY = {
    1: ("a", "The Paris Agreement (2015) set the goal of well below 2 °C, pursuing 1.5 °C."),
    2: ("b", "This is the IPCC glossary definition of a climate model."),
    3: ("c", "Calculus is the mathematics of continuous change (derivatives and integrals)."),
    4: ("c", "Carbon neutral = net zero: emissions are balanced by an equal amount of removal (sequestration)."),
    5: ("c", "The Coriolis effect (Earth's rotation) deflects moving objects - right in the Northern Hemisphere, left in the Southern."),
    7: ("a", "NWP starts from the observed present state of the atmosphere and integrates forward: an initial value problem."),
    8: ("a", "IPCC: a climate projection is the simulated response of the climate system to a scenario of future emissions/ concentrations of GHGs and aerosols and land-use change."),
    9: ("b", "WMO is the World Meteorological Organization, not a model; CanESM2, MRI-CGCM3 and IPSL-CM5A-LR are CMIP5 GCMs."),
    10: ("a", "Fresh snow has the highest albedo (about 0.8-0.9)."),
    11: ("b", "Almost all weather (clouds, rain, storms) occurs in the troposphere."),
    12: ("a", "Seasons are caused by the tilt of the Earth's axis (about 23.5°) as it orbits the Sun."),
    13: ("d", "The atmosphere is chaotic: small errors in the initial state grow, limiting forecast accuracy."),
    14: ("d", "A monsoon is a seasonal reversal of the prevailing wind direction and pressure pattern."),
    15: ("a", "Vorticity measures the rotation of air (cyclonic or anticyclonic); its advection is used to diagnose upper-level divergence and vertical motion."),
    16: ("b", "1 knot = 1.852 km/h, so 3.7 / 1.852 ≈ 2 knots."),
    18: ("d", "A geostationary satellite orbits at about 35 800 km above the equator with the Earth's rotation, so it stays over the same point."),
    19: ("a", "The ITCZ is the equatorial low-pressure belt where the trade winds converge."),
    20: ("c", "Pythagoras: a² + b² = c²."),
    21: ("c", "Choosing whole groups (departments) at random and surveying everyone in them is cluster sampling."),
    22: ("a", "Jet streams are found near the tropopause, about 8-15 km up (around 200-300 hPa)."),
    23: ("b", "Nitrogen (N₂) does not absorb infrared radiation, so it is not a greenhouse gas."),
    24: ("c", "La Niña is the cool phase of ENSO (lower pressure over the western Pacific/ Darwin, positive SOI)."),
    25: ("b", "The SOI is based on the sea-level pressure difference between Tahiti and Darwin."),
    26: ("a", "El Niño usually weakens the Indian monsoon; La Niña usually strengthens it."),
    27: ("d", "NDCs are each country's own pledges (efforts) under the Paris Agreement to reduce national emissions and adapt."),
    29: ("d", "Parameterisation represents sub-grid-scale or complex processes (convection, radiation, turbulence) by simplified formulas."),
    30: ("d", "The IOD is an oscillation of sea surface temperature between the western and eastern Indian Ocean."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Climate change increases the risk of glacial lake outburst floods (GLOFs) in the Himalaya mainly because", ["rising temperatures melt glaciers and enlarge glacial lakes", "sea level is rising", "volcanic activity is increasing", "cloud cover is decreasing"], "a",
            "Warming makes glaciers retreat and meltwater lakes grow behind weak moraine dams, raising the GLOF hazard."),
    new_mcq(2, T, "Compared with a geostationary weather satellite, a polar-orbiting weather satellite", ["orbits much lower and passes over the poles, viewing each place only a few times a day", "stays fixed over one point on the equator", "orbits at about 35 800 km", "cannot observe clouds"], "a",
            "Polar orbiters fly at about 800-850 km in near-polar orbits, giving higher-resolution global coverage but only a few passes a day over any place."),
    new_mcq(3, T, "A METAR is", ["a routine weather observation report for an aerodrome", "a terminal aerodrome forecast", "an upper-air radiosonde sounding", "a seasonal climate outlook"], "a",
            "METAR is the routine (usually hourly or half-hourly) aerodrome weather report; a TAF is the aerodrome forecast."),
    saq(1, T, "Drying of streams, shortage of drinking water and irrigation water are reported frequently in the news. What is causing this? Suggest ways to resolve this issue.",
        [("Causes - climate: rising temperatures and evaporation, erratic/ less evenly distributed rainfall, longer dry spells, less snowfall/ glacier and snow storage, more intense short rains that run off instead of recharging", 1.5),
         ("Causes - human: deforestation and land-use change in catchments, road construction and landslides damaging springs, urbanisation, growing demand, poor water management/ leaking supply systems, forest fires, over-extraction", 1),
         ("Solutions: protect and restore spring-sheds and watersheds (afforestation, recharge pits, ponds), rainwater harvesting and storage (tanks, reservoirs)", 1.5),
         ("Solutions: efficient irrigation (drip, sprinkler), repair leaks and metering, water-use planning, monitoring of springs and rainfall, community management, awareness, integrated water resources management", 1)],
        """Causes: (1) Climate change and variability - higher temperatures increase evaporation and plant water use; rainfall has become more erratic, with longer dry spells and more intense short bursts of rain that run off quickly instead of soaking in to recharge springs; less snowfall and shrinking snow and glacier storage reduce dry-season flow. (2) Human activities in catchments - deforestation, forest fires, grazing and land-use change reduce infiltration; road construction, quarrying and landslides disturb or bury springs; urban growth seals the ground. (3) Rising demand - population growth, urbanisation, more irrigation and industry. (4) Poor management - old, leaking supply systems, unplanned extraction and lack of storage.
Ways to resolve: protect and restore spring-sheds and watersheds (afforestation, protecting recharge areas, contour trenches, recharge pits and ponds); rainwater harvesting from roofs and the ground and building storage tanks and small reservoirs; efficient irrigation (drip and sprinkler, lined channels) and climate-smart crops; repairing leakages, metering and fair pricing; mapping and monitoring springs, streams and rainfall so that problems are detected early; integrated water resource and land-use planning that considers climate projections; community water user groups and awareness on saving water; and reliable weather and seasonal forecasts to plan water use."""),
    saq(2, T, """For the given data set (1, 3, 3, 5, 8), find the mean, median, mode and the standard deviation.
Note: SD = √[(1/N) Σ (xᵢ - x̄)²], where xᵢ = value of data set, x̄ = mean, N = number of samples. The answer can be expressed as a root.""",
        [("Mean = (1 + 3 + 3 + 5 + 8)/5 = 20/5 = 4", 1), ("Median = middle (3rd) value of the ordered data = 3", 1), ("Mode = most frequent value = 3", 1),
         ("SD: deviations -3, -1, -1, 1, 4; squares 9, 1, 1, 1, 16 = 28; SD = √(28/5) = √5.6 ≈ 2.37", 2)],
        """Data (already in order): 1, 3, 3, 5, 8; N = 5.
Mean x̄ = (1 + 3 + 3 + 5 + 8)/5 = 20/5 = 4.
Median = the middle (3rd) value = 3.
Mode = the value that occurs most often = 3.
Standard deviation: deviations from the mean are -3, -1, -1, 1, 4; squared deviations 9, 1, 1, 1, 16; sum = 28.
SD = √(28/5) = √5.6 ≈ 2.37."""),
    saq(3, T, "What are jet streams and how are they caused?",
        [("Jet streams: narrow bands of very strong westerly (mainly) winds in the upper troposphere near the tropopause (about 9-15 km), speeds often over 100 km/h, thousands of km long, meandering; polar-front jet and subtropical westerly jet (and tropical easterly jet over South Asia in summer)", 2.5),
         ("Cause: strong horizontal temperature (and pressure) gradients between air masses, e.g. at the polar front and at the edge of the Hadley cell; thermal wind - wind increases with height where the gradient is large; Earth's rotation (Coriolis) turns the poleward flow eastward (conservation of angular momentum)", 2.5)],
        """Jet streams are narrow, fast-flowing bands of wind in the upper troposphere, close to the tropopause (roughly 9-15 km above the surface, around 200-300 hPa). They are usually westerly, thousands of kilometres long, a few hundred kilometres wide and a few kilometres deep, with core speeds often above 100 km/h (sometimes over 300 km/h). They meander in waves and shift with the seasons. The main ones are the polar-front jet (mid-latitudes) and the subtropical westerly jet (about 30° latitude, which lies over or south of the Himalaya in winter); over South Asia a tropical easterly jet forms in the summer monsoon.
Causes: (1) Large horizontal temperature differences between air masses - for example between cold polar and warm subtropical air at the polar front - produce large pressure gradients aloft; by the thermal wind relation the wind speed increases with height where the temperature gradient is strong, giving a maximum just below the tropopause. (2) The Earth's rotation: air moving poleward in the upper branch of the Hadley cell is turned eastward by the Coriolis effect (conservation of angular momentum), forming the subtropical westerly jet. The position and strength of jet streams steer weather systems such as western disturbances and affect the onset and withdrawal of the monsoon."""),
    saq(4, T, "What are the primary sources of rainfall in Bhutan?",
        [("South-west (summer) monsoon from the Bay of Bengal, June-September: the main source - moist air lifted over the Himalayan slopes (orographic), heaviest in the south", 2),
         ("Pre-monsoon (March-May) convective thunderstorms and showers; local convection and orographic lifting", 1),
         ("Western disturbances (winter, December-February): extra-tropical lows bringing rain and snow, especially to the north and higher areas", 1),
         ("Post-monsoon depressions/ tropical cyclones from the Bay of Bengal (and monsoon low-pressure systems) giving heavy spells, e.g. Cyclone Aila 2009", 1)],
        """1. South-west (summer) monsoon (about June to September): the main source of Bhutan's rainfall. Moist winds from the Bay of Bengal move north and are forced to rise over the Himalayan foothills and slopes (orographic lifting), producing heavy rain - heaviest in the southern foothills and lighter in the inner rain-shadow valleys. Monsoon depressions and lows from the Bay of Bengal give spells of heavy rain.
2. Pre-monsoon showers and thunderstorms (about March to May): daytime heating, moisture from the south and orographic lifting give convective showers, thunderstorms and sometimes hail.
3. Western disturbances (winter, about December to February): low-pressure systems moving from the west along the subtropical westerly jet bring winter rain and snow, especially to the northern and higher parts of the country.
4. Tropical cyclones and depressions from the Bay of Bengal (pre- and post-monsoon, e.g. Cyclone Aila in May 2009) can bring short periods of very heavy rainfall, floods and landslides."""),
]
C1 = """Case I
Weather is the state of the atmosphere at a given place and time, a description of hot or cold, wet or dry, clear or cloudy among others. Weather forecasting is one of the most challenging scientific problems. It involves using data of the current state of the atmosphere and projecting how it will evolve in the future using the understanding of atmospheric processes. Numerical weather prediction using powerful computers has helped in running mathematical models. In the context of weather forecasting, answer the following questions."""
C2 = """Case II
The Intergovernmental Panel on Climate Change (IPCC) states that the warming in the climate system is unequivocal and substantial and sustained reductions in greenhouse gas emissions are required. Limiting the rise in global temperature below 2 °C till 2100 above the pre-industrial level was agreed in 2015 at the Conference of Parties, COP21. Climate change is likely to increase the temperature and the precipitation. There is an increasing trend of meteorological and hydrological disasters. Climate is one of the main factors for severe floods. The state of the environment in Bhutan is a gift of the far-sighted visionary leadership of our Kings. In the light of a changing climate, answer the following questions."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("met2021", 1, T, C1, items=[
    it("1. What is a tropical cyclone and what are some of its impacts? How does it impact Bhutan?", 10,
       [("Tropical cyclone: intense low-pressure system over warm tropical oceans (SST about 26.5 °C or more), organised thunderstorms spiralling round a calm eye, winds over 62 km/h (severe/ very severe above), cyclonic rotation (anticlockwise in NH); forms with Coriolis effect, low wind shear, moist air", 3),
        ("Impacts: very strong winds, storm surge and coastal flooding, torrential rain, floods, landslides, loss of life, damage to houses, crops, power and communication", 3),
        ("Bhutan: Bay of Bengal cyclones (pre- and post-monsoon) weaken over land but bring heavy widespread rain to Bhutan - flash floods, landslides, river swelling, damage to roads, bridges, crops (e.g. paddy at harvest), hydropower and schools; e.g. Cyclone Aila, May 2009", 4)],
       """A tropical cyclone is an intense, rotating low-pressure weather system that forms over warm tropical oceans (sea surface temperature about 26.5 °C or more). It consists of organised bands of thunderstorms spiralling around a calm, clear centre (the eye), with the strongest winds in the eye wall. In the Northern Hemisphere it rotates anticlockwise. It needs warm, moist air, enough Coriolis force (away from the equator), low vertical wind shear and a pre-existing disturbance; it weakens over land when cut off from its moisture supply. In the North Indian Ocean they are classed from depression to super cyclonic storm by wind speed (cyclonic storm at 62 km/h and above).
Impacts: destructive winds; storm surges and coastal flooding; torrential rainfall causing river floods and landslides; loss of life and livestock; damage to houses, crops, roads, power and communication lines; disruption of transport and the economy; salt-water damage to farmland.
Impact on Bhutan: Bhutan has no coast, but cyclones and depressions forming in the Bay of Bengal, especially before and after the monsoon (April-May and October-November), move north and their remnants bring heavy, widespread rain to Bhutan. The result is flash floods, swollen rivers, landslides, damaged roads, bridges, irrigation channels and houses, loss of crops (for example paddy ready for harvest in autumn), disruption to hydropower and power supply, and risk to lives. Cyclone Aila in May 2009 caused heavy rainfall, floods and widespread damage in Bhutan. Forecasts and early warnings from the national meteorological service help people and agencies prepare."""),
    it("2. What is a weather radar, how does it work and what are some uses of radars? What are some types of radar bands and their uses?", 15,
       [("Weather radar: ground-based (or airborne) instrument that sends pulses of microwave energy and receives the energy scattered back by precipitation particles", 2),
        ("Working: transmitter sends short pulses through a rotating antenna at several elevation angles; echoes return; time delay gives range, antenna direction gives bearing, strength of echo (reflectivity, dBZ) gives precipitation intensity; Doppler shift gives radial velocity; dual polarisation gives particle type/ shape", 4),
        ("Uses: detect and track rain, thunderstorms, hail, cyclones; estimate rainfall for flood warnings; nowcasting and warnings; wind shear and turbulence for aviation; data for NWP; hydrology and research", 4),
        ("Bands: S-band (~10 cm, 2-4 GHz) long range, little attenuation - cyclones, heavy rain; C-band (~5 cm, 4-8 GHz) medium range, most common national networks; X-band (~3 cm, 8-12 GHz) short range, high resolution, cheaper, gap-filling in mountains, light rain - attenuates in heavy rain; K/Ka/W bands - cloud radars, research; L-band - wind profilers/ clear-air", 5)],
       """A weather radar (RAdio Detection And Ranging) is an instrument that detects precipitation and measures its location, movement and intensity by sending out pulses of microwave energy and listening for the echoes scattered back by raindrops, snowflakes and hail.
How it works: a transmitter produces short, powerful pulses that a dish antenna sends out in a narrow beam while rotating 360° at several elevation angles (a volume scan). When the beam hits precipitation, part of the energy is scattered back to the antenna. The time between sending and receiving the pulse gives the range (distance = c x t / 2); the antenna's azimuth and elevation give the direction and height. The strength of the returned signal (reflectivity, in dBZ) depends on the size and number of particles and is converted to rainfall rate (Z-R relation). A Doppler radar also measures the frequency (phase) shift of the echo, giving the radial velocity of the particles toward or away from the radar, which shows winds, rotation and wind shear. Dual-polarisation radars send horizontal and vertical pulses to identify the type and shape of particles (rain, hail, snow) and improve rainfall estimates.
Uses: detecting and tracking rain, thunderstorms, hail and tropical cyclones; estimating rainfall amounts for flood and flash-flood warnings; nowcasting and severe-weather warnings; aviation safety (wind shear, microbursts, turbulence); input to numerical weather prediction through data assimilation; hydrology, agriculture and research.
Radar bands: S-band (wavelength about 10 cm, 2-4 GHz) - long range (several hundred km), little attenuation by heavy rain; used for cyclones and severe storms but large and expensive. C-band (about 5 cm, 4-8 GHz) - medium range, a good balance of cost and performance; the most common band in national networks, though some attenuation in very heavy rain. X-band (about 3 cm, 8-12 GHz) - short range, high resolution, small and cheaper; suited to gap-filling in mountainous terrain, urban hydrology and light rain or snow, but strongly attenuated in heavy rain. K, Ka and W bands (about 1 cm and below) - cloud and research radars that detect small cloud droplets. L-band (about 15-30 cm) - wind profilers and clear-air and long-range surveillance."""),
    it("3. Southern Bhutan receives heavy rainfall compared to the rest of the country. Explain and give reasons.", 10,
       [("Position: southern foothills are the first barrier facing the moist south-west monsoon from the Bay of Bengal, close to the plains", 3),
        ("Orographic lifting: abrupt rise from the plains forces moist air up; cooling, condensation and heavy rain on the windward (south-facing) slopes", 3),
        ("Rain shadow: air loses moisture as it moves north over successive ridges, so inner valleys (e.g. Punakha-Wangdue, Thimphu, Paro) are drier; northern areas receive more snow than rain", 2),
        ("Other factors: lower altitude and warmer, more humid air; monsoon lows and Bay of Bengal depressions reach the south first; convective storms", 2)],
       """Southern Bhutan (the foothills along the border with India, e.g. around Phuentsholing, Samtse, Gelephu and Samdrup Jongkhar) receives much heavier rainfall than central and northern Bhutan because:
1. Position facing the monsoon: the southern foothills are the first high ground met by the moist south-west monsoon winds coming from the Bay of Bengal across the plains of India and Bangladesh. These winds carry very large amounts of water vapour.
2. Orographic lifting: the land rises steeply from the plains (about 100-200 m) to over 2000 m within a short distance. The moist air is forced to rise, expands and cools to its dew point, and the vapour condenses into thick clouds and heavy, persistent rain on the windward, south-facing slopes.
3. Rain-shadow effect further north: as the air crosses successive ridges it has already lost much of its moisture, so the inner valleys (such as Punakha-Wangdue, Thimphu and Paro) lie in a rain shadow and are much drier; the high north gets less rain and more snow.
4. Other factors: the south is lower and warmer, with very humid air and strong convection (thunderstorms); monsoon lows and depressions from the Bay of Bengal affect the south first and most strongly; the monsoon also lasts longer there.
As a result, the southern foothills are among the wettest parts of the country, with high risk of floods, flash floods and landslides during the monsoon."""),
    it("4. Suggest ways to deal with forecast uncertainties.", 10,
       [("Recognise sources: chaotic atmosphere, imperfect initial data, model errors, complex terrain", 2),
        ("Ensemble prediction systems; probabilistic forecasts (chance of rain, ranges), multi-model consensus", 3),
        ("Better observations and data assimilation, higher resolution models, local calibration/ post-processing, verification, nowcasting updates", 3),
        ("Communicating uncertainty clearly: confidence levels, impact-based and risk-based warnings, frequent updates, user education, decision support with stakeholders", 2)],
       """Forecasts are always uncertain because the atmosphere is chaotic, the initial state is never perfectly observed (especially in mountains and data-poor areas), and models simplify physical processes. Ways to deal with this:
1. Ensemble forecasting: run the model many times with slightly different initial conditions and physics (and use several different models). The spread of the ensemble shows how confident the forecast is, and the ensemble mean is usually more skilful.
2. Probabilistic forecasts: give the probability of an event (for example, 70% chance of heavy rain) or a range of values instead of a single number, so users can decide according to their own risk.
3. Reduce the uncertainty itself: more and better observations (automatic weather stations, radar, upper-air and satellite data), improved data assimilation, higher-resolution models that represent terrain, better parameterisations, and statistical post-processing and bias correction using local observations.
4. Nowcasting and frequent updates: refresh forecasts and warnings as new observations arrive, especially for fast-developing thunderstorms.
5. Verification: regularly compare forecasts with observations to know where and when the models fail, and use forecaster experience to adjust them.
6. Communicating uncertainty: use clear language and confidence levels, impact-based and colour-coded warnings, explain what the forecast means for users, issue updates, and train users (farmers, disaster managers, media) to understand probabilities. Working with decision makers in advance on what action to take at each warning level reduces the harm of both missed events and false alarms."""),
    it("5. What is the importance of weather forecasting and public weather services?", 5,
       [("Protect life and property: warnings of severe weather, floods, GLOF, landslides, storms; disaster preparedness", 2),
        ("Support sectors: agriculture (sowing, harvesting), hydropower and water management, aviation and road transport, tourism, health, construction; daily planning", 2),
        ("Public weather services: free, reliable, timely forecasts and warnings to the public through media, apps, SMS - a public good; climate information for planning", 1)],
       """Weather forecasting and public weather services are important because: (1) they protect lives and property by giving advance warnings of heavy rainfall, floods, flash floods, landslides, storms, hail, snow and cold waves so that people and disaster management agencies can prepare and evacuate; (2) they support key sectors - farmers plan sowing, irrigation and harvesting; hydropower and water managers plan reservoir and plant operations; aviation and road transport operate safely; tourism, construction, health and energy services plan their work; (3) they help everyday decisions of the public (travel, outdoor work, events). Public weather services provide these forecasts, warnings and climate information as a public good - reliable, timely, understandable and free - through radio, TV, websites, mobile apps, SMS and social media, and they build public trust and resilience to climate change."""),
])
Q += case("met2021", 2, T, C2, items=[
    it("1. What is a general circulation model, also termed a global climate model (GCM)?", 5,
       [("Numerical model of the whole climate system based on physical laws (conservation of mass, momentum, energy, moisture) solved on a 3-D grid over the globe", 2),
        ("Components: atmosphere, ocean, land surface, sea ice (coupled AOGCM; Earth system models add carbon cycle, chemistry, vegetation); parameterisation of sub-grid processes", 2),
        ("Use: simulate past and present climate and project future climate under emission scenarios (CMIP, IPCC); coarse resolution (about 100-250 km), needs downscaling; examples - CanESM2, MRI-CGCM3, IPSL-CM5A-LR", 1)],
       """A general circulation model (GCM), or global climate model, is a mathematical (numerical) model of the general circulation of the atmosphere and ocean. It divides the globe into a three-dimensional grid and solves the physical equations for conservation of mass, momentum (Navier-Stokes on a rotating sphere), energy (thermodynamics) and water vapour at each grid point, step by step in time. Processes smaller than the grid (clouds, convection, radiation, turbulence) are parameterised. Coupled GCMs link the atmosphere with the ocean, land surface and sea ice; Earth system models add the carbon cycle, vegetation and chemistry. GCMs are used to simulate past and present climate and to project future climate under different greenhouse gas scenarios (e.g. in CMIP and IPCC assessments). Their resolution is coarse (often about 100-250 km), so regional or statistical downscaling is used for mountainous countries such as Bhutan. Examples: CanESM2, MRI-CGCM3, IPSL-CM5A-LR."""),
    it("2. What is reanalysis data?", 5,
       [("Reanalysis: a consistent, gridded, long-term record of the past state of the atmosphere (and land/ ocean) produced by assimilating historical observations into one fixed, modern NWP model and data-assimilation system", 2.5),
        ("Features/ uses: global, complete in space and time (hourly to monthly, many variables and levels), fills data gaps; used for climate studies, trends, model validation, baseline for downscaling; examples ERA5 (ECMWF), NCEP/NCAR, JRA-55, MERRA-2; limitations - depends on observations and model, less reliable in data-poor/ mountain areas", 2.5)],
       """Reanalysis data is a long, consistent, gridded record of the past weather and climate created by feeding (assimilating) all available historical observations - surface stations, radiosondes, aircraft, ships, buoys and satellites - into a single, fixed, modern numerical weather prediction model and data-assimilation system, and re-running it over past decades. Because the model and method do not change, the dataset is consistent over time and gives a complete, global picture (all grid points, many variables such as temperature, wind, humidity, pressure and precipitation, at many levels, hourly to monthly). It is used to study climate variability and trends, to fill gaps where there are few observations, to validate climate models, and as a baseline for downscaling and impact studies. Examples: ERA5 (ECMWF), NCEP/NCAR reanalysis, JRA-55 (Japan) and MERRA-2 (NASA). Limitations: its quality depends on the observations and the model, so it is less reliable in data-sparse and mountainous regions, and precipitation is a model product rather than an observation."""),
    it("3. What are the global impacts of climate change? What are the main impacts of climate change to Bhutan?", 15,
       [("Global: rising temperatures and heat waves, sea level rise, melting glaciers/ ice sheets/ sea ice, changed rainfall - more extreme rain and droughts, stronger cyclones, ocean warming and acidification", 4),
        ("Global effects on people and nature: food and water security, biodiversity loss and species shifts, health (heat stress, vector-borne disease), displacement/ migration, economic losses and damage to infrastructure", 3),
        ("Bhutan: glacier retreat and GLOF risk; erratic monsoon, more intense rain - floods, flash floods, landslides; dry spells - drying springs, water shortages; forest fires", 4),
        ("Bhutan sectors: agriculture (crop loss, pests, shifting zones), hydropower (changing river flows, sediment), forests and biodiversity, health (vector-borne diseases at higher altitudes), infrastructure (roads, bridges), rural livelihoods", 4)],
       """Global impacts: rising average temperatures and more frequent and intense heat waves; melting of glaciers, ice sheets and Arctic sea ice; sea level rise threatening coastal cities and small islands; changes in rainfall patterns - more intense heavy rain and floods in some places and longer droughts in others; possibly stronger tropical cyclones; ocean warming and acidification damaging coral reefs and fisheries. These affect food and water security, biodiversity (species moving poleward and upslope, extinctions), human health (heat stress, spread of vector-borne diseases such as malaria and dengue), migration and conflict, and cause large economic losses and damage to infrastructure.
Main impacts in Bhutan: (1) Glaciers are retreating and glacial lakes growing, raising the risk of glacial lake outburst floods (GLOFs) in valleys such as Punakha-Wangdue (Pho Chhu and Mo Chhu basins). (2) Rainfall is becoming more erratic, with intense downpours causing floods, flash floods and landslides that damage roads, bridges, houses and farmland, and longer dry spells. (3) Water: drying springs and streams and drinking and irrigation water shortages in many communities. (4) Agriculture: crop losses from drought, untimely rain, hail and new pests and diseases; shifting crop zones; threat to food security and rural livelihoods. (5) Hydropower, the backbone of the economy: changes in river flow (less in the dry season in the long term), more sediment and flood damage to plants. (6) Forests and biodiversity: more forest fires, pests, invasive species and species moving to higher altitudes. (7) Health: vector-borne diseases spreading to higher altitudes, heat stress, water-borne diseases after floods. (8) Infrastructure and the economy: repeated damage to roads and settlements, higher maintenance costs."""),
    it("4. What are the benefits of conservation of the environment to Bhutan?", 10,
       [("Climate: forests absorb more carbon than the country emits - carbon neutral/ negative commitment; climate regulation", 2),
        ("Water and hydropower: forested watersheds regulate flow, reduce sediment and erosion - reliable water and hydropower, the main export earner", 2.5),
        ("Disaster reduction: forests stabilise slopes, reduce landslides, floods", 1.5),
        ("Biodiversity, ecotourism (high value, low volume tourism), non-wood forest products, agriculture and livelihoods, clean air and water, cultural and spiritual values; Gross National Happiness pillar; constitutional forest cover requirement; international recognition/ climate finance", 4)],
       """Environmental conservation brings Bhutan many benefits: (1) Climate: extensive forests absorb more carbon dioxide than the country emits, allowing Bhutan to remain carbon neutral (in fact carbon negative), which supports global climate goals and brings international recognition and access to climate finance. (2) Water and hydropower: forested watersheds regulate river flow, store water, recharge springs and reduce erosion and sediment, supporting reliable drinking water, irrigation and hydropower - the largest source of national revenue. (3) Disaster risk reduction: forests and vegetation stabilise slopes and reduce landslides, floods and soil loss. (4) Biodiversity: Bhutan's protected areas and biological corridors conserve rare species (tiger, snow leopard, red panda, black-necked crane, takin) and genetic resources. (5) Economy and livelihoods: high-value, low-volume tourism based on pristine nature and culture; non-wood forest products (e.g. cordyceps, mushrooms, medicinal plants); timber and fuelwood managed sustainably; fertile soils for agriculture. (6) Health and wellbeing: clean air and water and a healthy living environment. (7) Culture and values: conservation of the environment is one of the pillars of Gross National Happiness, reflects Buddhist respect for all life, and the Constitution requires a minimum forest cover to be maintained for all time - preserving this heritage for future generations."""),
    it("5. What are the mitigation and adaptation options for Bhutan?", 15,
       [("Mitigation: maintain forest cover and sinks (sustainable forest management, fire control, afforestation); clean hydropower and other renewables (solar, wind, small hydro) and energy efficiency", 3),
        ("Mitigation: low-emission transport (electric vehicles, public transport), cleaner industry (efficiency, cleaner production), waste management (reduce, recycle, composting, methane), low-emission agriculture/ livestock, green buildings; NDC and low emission development strategies", 4),
        ("Adaptation: water security (spring-shed protection, rainwater harvesting, storage, efficient irrigation), climate-smart agriculture (resilient varieties, diversification, crop insurance)", 3),
        ("Adaptation: disaster risk reduction - GLOF/ flood early warning systems, hazard mapping, climate-resilient infrastructure and building codes, slope stabilisation; strengthening hydro-met services; health systems for vector-borne diseases; biodiversity corridors", 3),
        ("Enablers: integrating climate into plans and policies (NAP, NDC), research and data, capacity building, awareness, climate finance and technology transfer, community participation", 2)],
       """Mitigation (reducing emissions and enhancing sinks): maintain and sustainably manage forest cover (prevent fires, control illegal logging, afforestation and restoration) so that forests continue to absorb carbon; develop clean hydropower and diversify into other renewables (solar, wind, small hydro) and export clean electricity that displaces fossil fuel power in the region; improve energy efficiency in buildings, appliances and industries; promote electric vehicles, public transport and non-motorised transport to cut fossil fuel imports; cleaner production and efficiency in industries (e.g. ferro-alloys, cement); better waste management (reduce, reuse, recycle, composting, methane capture from landfills); low-emission agriculture and livestock management (manure management, improved feed); green buildings; carbon-neutral commitment through the Nationally Determined Contribution and low emission development strategies.
Adaptation (reducing vulnerability): water security - protect spring-sheds and watersheds, rainwater harvesting, storage reservoirs and efficient irrigation; climate-smart agriculture - drought- and pest-resistant varieties, crop diversification, adjusted planting calendars, irrigation, crop and livestock insurance; disaster risk reduction - GLOF and flood early warning systems, lowering of dangerous glacial lakes, hazard and risk mapping, risk-informed land-use planning, climate-resilient roads, bridges and buildings, slope stabilisation; strengthening hydro-meteorological services, observation networks and forecasting; health - surveillance and control of vector-borne and water-borne diseases; protecting biodiversity and ecosystem services through protected areas and biological corridors; diversifying livelihoods.
Enabling actions: integrate climate change into national and local plans (National Adaptation Plan, sector plans), build research and data capacity, raise public awareness, involve communities, and mobilise international climate finance and technology transfer."""),
])
PATTERN = STANDARD
