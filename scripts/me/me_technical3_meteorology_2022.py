"""ME Technical Paper III (Subject Specialisation Paper), Meteorology and Climate Studies, BCSE 2022 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2024 Meteorology paper (the latest), so it is ADDED to the pattern (30 MCQ, 4 short
answers x 5, two 50-mark cases, answer one). The 2022 layout and marks already match (cases 15 + 15 + 10 + 10).
Fixed: Case II text printed 'NHCM' once - corrected to NCHM.
Replaced by new MCQs (marked new): 2 (remote sensing - options a and d are both true), 11 (true/false with only two
options; 'El Nina' misprint), 13 (INCORRECT statement - b and c can both be read as incorrect), 17 (worst climatic
effect on buildings in Bhutan - opinion, no confirmable answer), 27 (temperature if fossil fuel burning stopped - the
answer depends on assumptions; options a and d both defensible).
Figures from the paper: MCQ 30 (Mauna Loa CO2 graph), short answer 2 (station model plotted for Thimphu, hand-drawn)
and Case I (NOAA map of ENSO effects, shown with every Case I question).
Station model read as: temperature -2 °C, dew point -3 °C, one snow star (light snow), sky half covered (4 oktas),
wind from the south-west at 25 knots (two full barbs + one half barb), pressure code 986 = 998.6 hPa, tendency +1.9
hPa rising, 7.5 at lower right read as 7.5 mm precipitation - an expert should check the 7.5 and the cloud amount.
Repeats: none (checked against the live Meteorology bank; Case I Q1 ENSO and Case II Q2 forecasting in mountains are
related to 2024 Case I Q4 and Q1 but ask different things).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Meteorology and Climate Studies): BCSE 2022, batch 1"
GROUP_TAG = "met2022"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "meteorology-hydrology"
ADDS_TO_PAPER = True  # 2024 is the latest Meteorology paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2022 Main Examination, Technical Paper III, Meteorology and Climate Studies", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Meteorology and Climate Studies"

MCQ = r"""[
{
"n": 1,
"stem": "Air in the _________ is primarily heated by _________, through the process of ___________.",
"opts": [
"stratosphere, the Earth’s surface, conduction",
"troposphere, the Earth’s surface, latent heat release and radiation",
"troposphere, the sun, radiation",
"troposphere, the sun, latent heat release and radiation"
]
},
{
"n": 2,
"stem": "Complete the following sentence. Remotely-sensed observations",
"opts": [
"are based on the interactions of atmospheric constituents with electromagnetic radiation.",
"are an insignificant fraction of observations over the tropics.",
"provide exact measurements of atmospheric variables.",
"facilitate continuous analysis of weather and climate where the surface data network is sparse."
]
},
{
"n": 3,
"stem": "The phenomenon of ‘trade winds’ takes place due to ________________.",
"opts": [
"conduction of heat",
"convection of heat",
"radiation",
"None of the above"
]
},
{
"n": 4,
"stem": "Freely moving bodies are",
"opts": [
"deflected to their right in the northern hemisphere.",
"deflected to their right in the southern hemisphere.",
"deflected upwards at the equator.",
"unaffected by the earth’s movements."
]
},
{
"n": 5,
"stem": "What is a cloudburst?",
"opts": [
"It refers to 50mm rain over a period of time.",
"It refers to sudden and copious rainfall over a small area which often lasts for few minutes.",
"It is caused by rapid condensation of very high clouds.",
"It refers to a thunderstorm with little rain."
]
},
{
"n": 6,
"stem": "Which one among the following forces is the most powerful in determining movement of wind including its velocity?",
"opts": [
"Gravitational force",
"Centrifugal force",
"Frictional force",
"Pressure gradient force"
]
},
{
"n": 7,
"stem": "The most important factor in thunder development is ____________________.",
"opts": [
"atmospheric stability",
"atmospheric instability",
"abundance of moisture",
"temperature inversion"
]
},
{
"n": 8,
"stem": "The water content in the atmosphere",
"opts": [
"is independent of temperature.",
"increases as temperature increases.",
"decreases as temperature increases.",
"either increases or decreases with temperature increase."
]
},
{
"n": 9,
"stem": "Which of the statements below about El Niño is wrong?",
"opts": [
"El Niño is an interaction between the sea-surface and the atmosphere.",
"El Niño has the opposite effect on sea-surface temperature as La Niña.",
"The main effect of an El Niño is a warmer Atlantic sea-surface temperature.",
"The net integrated effect of El Niño is a slightly warmer global temperature."
]
},
{
"n": 10,
"stem": "Describe the change of the earth’s visible albedo if the polar ice caps melt:",
"opts": [
"It will go up.",
"It will first go up, then go down.",
"It will not change.",
"It will go down."
]
},
{
"n": 11,
"stem": "El Nino and El Nina are changes in the climate induced by humans.",
"opts": [
"True",
"False",
"",
""
]
},
{
"n": 12,
"stem": "What causes the changes in climate?",
"opts": [
"Solar variability",
"Volcanic activity",
"Carbon cycle",
"All of the above"
]
},
{
"n": 13,
"stem": "Which one of the following statements is INCORRECT?",
"opts": [
"Climate models use mathematical simulations to reproduce climate system interactions.",
"Climate projections are used to predict the weather in different regions.",
"No-climate-policy baseline refers to the projected baseline emissions based on current policies presently in place around the world.",
"A forecast is a prediction of what the weather will be like in the short to medium term."
]
},
{
"n": 14,
"stem": "Which of the following contributes least to carbon footprint?",
"opts": [
"Riding a bike to the office.",
"Driving a car to the shops.",
"Travelling by aeroplane.",
"Taking a city bus."
]
},
{
"n": 15,
"stem": "Which one of the following is the cloud that is dark-grey or black layer, found at very low height and brings the real rain?",
"opts": [
"Altocumulus",
"Cirrostratus",
"Nimbostratus",
"Cumulonimbus"
]
},
{
"n": 16,
"stem": "The continuous circulation of water among the hydrosphere, atmosphere and lithosphere is:",
"opts": [
"Water circulation",
"Hydrologic cycle",
"Hydro-equilibrium",
"Precipitation"
]
},
{
"n": 17,
"stem": "From the given climatic conditions which have its worst effects on the building structure in Bhutan?",
"opts": [
"Humidity",
"Hot summer days",
"Cold winter days",
"Heavy rain"
]
},
{
"n": 18,
"stem": "What method do NWP models use to account for processes and features that they cannot resolve?",
"opts": [
"Parameterisation",
"Post-processing",
"Eliminate inconsistent observations",
"Increasing grid box density"
]
},
{
"n": 19,
"stem": "Which of the following is a TRUE statement regarding the effect of increasing model resolution?",
"opts": [
"Increasing model resolution can increase temperature gradients and thus wind speeds.",
"Increasing resolution in the atmospheric model will have little effect on the ocean and vice versa.",
"Increasing model resolution always reduces model bias.",
"Increasing model resolution is easy and need less computational resources"
]
},
{
"n": 20,
"stem": "The jet stream, jet streaks, longwave pattern, and amplification pattern of troughs and ridges is analyzed at:",
"opts": [
"300 mb",
"700 mb",
"850 mb",
"Surface"
]
},
{
"n": 21,
"stem": "Which of the following is NOT TRUE regarding the clouds?",
"opts": [
"They act like insulation in that they have a moderating influence on temperatures.",
"It is estimated that at any given time, around 67% of Earth's surface is covered by clouds.",
"They transport energy from the surface to the atmosphere in the form of latent heat.",
"They cause the surface temperature to increase during the rainy season in the tropics."
]
},
{
"n": 22,
"stem": "What sea temperature is needed for tropical cyclones to form?",
"opts": [
"20.5°C",
"26.5°C",
"23.5°C",
"22.5°C"
]
},
{
"n": 23,
"stem": "What is the name given to tropical storms forming at Bay of Bengal?",
"opts": [
"Hurricanes",
"Cyclones",
"Typhoons",
"Nor'westers"
]
},
{
"n": 24,
"stem": "What is the supreme decision-making body of the United Nations Framework Convention on Climate Change (UNFCCC)?",
"opts": [
"Conference of the Parties (COP)",
"Intergovernmental Panel on Climate Change (IPCC)",
"United Nations Environment Programme (UNEP)",
"United Nations Development Programme (UNDP)"
]
},
{
"n": 25,
"stem": "The 2015 Paris Agreement, adopted in Paris on 12 December 2015, marks the latest step in the evolution of the UN climate change regime and builds on the work undertaken under the Convention. The Paris Agreement charts a new course in the global effort to combat climate change. What temperature rise does the agreement strive to keep the world from exceeding?",
"opts": [
"3 degrees Celsius",
"1 degree Celsius",
"1.5 degrees Celsius",
"2.5 degrees Celsius"
]
},
{
"n": 26,
"stem": "How long does CO2 remain in the atmosphere?",
"opts": [
"CO2 washes out of the atmosphere seasonally.",
"CO2 remains in the atmosphere for 5-10 years.",
"CO2 remains in the atmosphere for up to 200 years, or more.",
"CO2 remains in the atmosphere for 20-50 years."
]
},
{
"n": 27,
"stem": "If we stopped burning fossil fuels today, what would happen to the climate?",
"opts": [
"Earth's average temperature would continue to rise.",
"Temperatures would continue to warm, then begin to cool down in 100 years or more.",
"Temperatures would fluctuate, but stay the same on average.",
"Temperatures would stop increasing once greenhouse gas concentrations stopped increasing."
]
},
{
"n": 28,
"stem": "Anticyclones",
"opts": [
"do not have winds in the upper atmosphere that follow height contours.",
"are associated with sub geostrophic winds.",
"have air spiralling into them at lower elevations.",
"have clockwise winds in the Northern Hemisphere."
]
},
{
"n": 29,
"stem": "The effect of friction on air",
"opts": [
"increases the Coriolis force.",
"increases with height.",
"increases wind speed.",
"is relevant only within the planetary boundary layer."
]
},
{
"n": 30,
"stem": "This is a graph of carbon dioxide in Earth's atmosphere, measured since 1958. Based on the graph above, what causes the annual up-and-down fluctuation in CO2 in the atmosphere?",
"opts": [
"People use more energy in the winter.",
"Plants take up more CO2 during the Northern Hemisphere summer.",
"Oil refineries are shut down periodically in the summer.",
"During the Southern hemisphere's winter, strong winds circulate CO2 down into the Southern Hemisphere."
]
}
]"""
FIX = {30: {"stem": "This is a graph of carbon dioxide in Earth's atmosphere, measured since 1958. Based on the graph, what causes the annual up-and-down fluctuation in CO2 in the atmosphere?",
            "image": "/papers/me/tech3-met-2022-co2-graph.png"}}
KEY = {
    1: ("b", "The troposphere is heated mainly from below: the sun heats the Earth's surface, which warms the air by conduction/ convection, latent heat release and long-wave radiation."),
    3: ("b", "Trade winds are part of the Hadley circulation set up by convection of heated air at the equator (with the Coriolis effect turning them easterly)."),
    4: ("a", "The Coriolis effect deflects freely moving bodies to the right in the Northern Hemisphere (to the left in the Southern)."),
    5: ("b", "A cloudburst is a sudden, very heavy downpour over a small area, usually lasting a short time."),
    6: ("d", "The pressure gradient force starts the wind and sets its speed; Coriolis and friction only change direction or slow it."),
    7: ("b", "Thunderstorms need an unstable atmosphere so that warm moist air keeps rising (moisture and a lifting mechanism are also needed)."),
    8: ("b", "Warmer air can hold more water vapour (about 7% more per °C, Clausius-Clapeyron)."),
    9: ("c", "El Niño is a warming of the central and eastern tropical PACIFIC, not the Atlantic."),
    10: ("d", "Ice reflects strongly; melting exposes darker ocean and land, so albedo goes down."),
    12: ("d", "Solar variability, volcanic eruptions and changes in the carbon cycle (greenhouse gases) all change climate."),
    14: ("a", "Cycling burns no fuel, so it has the smallest carbon footprint."),
    15: ("c", "Nimbostratus is a low, thick, dark-grey layer cloud giving steady, prolonged rain."),
    16: ("b", "The hydrologic (water) cycle."),
    18: ("a", "Parameterisation represents sub-grid processes (convection, cloud microphysics, turbulence, radiation) by their bulk effects."),
    19: ("a", "Finer grids resolve sharper temperature gradients and terrain, which can give stronger winds; resolution does not always reduce bias and costs more computing."),
    20: ("a", "The jet stream and upper troughs and ridges are analysed at about 300 hPa (250-300 hPa)."),
    21: ("d", "In the tropical rainy season clouds block sunshine and rain cools the surface, so they lower (not raise) daytime surface temperature."),
    22: ("b", "Tropical cyclones generally need sea surface temperatures of at least about 26.5 °C."),
    23: ("b", "Tropical storms over the Bay of Bengal (North Indian Ocean) are called cyclones."),
    24: ("a", "The Conference of the Parties (COP) is the supreme decision-making body of the UNFCCC."),
    25: ("c", "The Paris Agreement aims at well below 2 °C and pursues efforts to limit warming to 1.5 °C."),
    26: ("c", "Much of the extra CO2 stays for centuries (a fraction for thousands of years)."),
    28: ("d", "In the Northern Hemisphere, winds blow clockwise (and spiral outward at the surface) around an anticyclone."),
    29: ("d", "Surface friction acts within the planetary (atmospheric) boundary layer, about the lowest 1-2 km; above it winds are nearly geostrophic."),
    30: ("b", "Northern Hemisphere land plants take up CO2 in their summer growing season, so concentrations fall; they rise again in autumn and winter."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Which of the following is a remote-sensing observation of the atmosphere?", ["Weather radar reflectivity", "Rain gauge reading", "Wet- and dry-bulb thermometer reading", "Wind vane reading"], "a",
            "Radar (and satellites) measure the atmosphere from a distance using electromagnetic radiation; the others are in-situ instruments."),
    new_mcq(2, T, "El Niño and La Niña are best described as", ["opposite phases of a natural coupled ocean-atmosphere oscillation in the tropical Pacific", "climate changes caused only by human greenhouse gas emissions", "seasonal monsoon winds over South Asia", "cooling caused by large volcanic eruptions"], "a",
            "El Niño (warm) and La Niña (cool) are natural phases of the El Niño-Southern Oscillation; climate change may affect them but does not cause them."),
    new_mcq(3, T, "Which statement about climate projections is correct?", ["They describe possible future climates under assumed greenhouse gas emission scenarios", "They forecast the weather on a particular day decades ahead", "They do not depend on any assumptions about future emissions", "They are made only from past observations without models"], "a",
            "Projections use climate models driven by scenarios (e.g. SSPs) to show long-term changes in averages and extremes, not day-to-day weather."),
    new_mcq(4, T, "In steep mountainous terrain, prolonged heavy monsoon rainfall most directly increases the risk of", ["landslides and flash floods", "heat waves", "frost", "dust storms"], "a",
            "Saturated slopes fail and small steep catchments respond quickly, so long heavy rain causes landslides and flash floods."),
    new_mcq(5, T, "Which greenhouse gas makes the largest contribution to the human-enhanced greenhouse effect?", ["Carbon dioxide", "Methane", "Nitrous oxide", "Chlorofluorocarbons"], "a",
            "CO2 from fossil fuels and land-use change accounts for the largest share of human-caused radiative forcing; methane is second."),
    saq(1, T, "What is the Ensemble Prediction System (EPS) and how does this help in prediction? Explain with a schematic diagram. (5 marks)",
        [("EPS: a set of many forecasts (members) from the same/ different models run with slightly perturbed initial conditions (and model physics) to sample uncertainty arising from chaos (e.g. ECMWF ENS 51 members, NCEP GEFS)", 2),
         ("How it helps: ensemble mean is usually more skilful than a single run; spread shows confidence/ predictability; probabilities of events (e.g. >50 mm rain), plumes/ spaghetti/ stamp maps; early warning of extremes, longer useful range; decision making by risk", 2),
         ("Schematic: one analysis with a cloud of perturbed initial states diverging with time into a spread of possible outcomes around the ensemble mean, compared with a single deterministic forecast and the 'truth'", 1)],
        """An Ensemble Prediction System (EPS) is a set of numerical weather forecasts (ensemble members) run for the same time, each starting from slightly different initial conditions (perturbations within the observation and analysis errors) and often with perturbed model physics or different models. Because the atmosphere is chaotic, small errors in the initial state grow with time; running many forecasts samples this uncertainty. Examples are the ECMWF ensemble (51 members) and NCEP GEFS.
How it helps: (1) the ensemble mean is usually more accurate than a single deterministic forecast, especially beyond a few days, because unpredictable details average out; (2) the spread of the members shows how confident the forecast is - small spread means high predictability, large spread means low confidence; (3) it gives probabilities, e.g. the chance of more than 50 mm of rain or of winds above a threshold, which supports risk-based decisions and early warnings of extreme events; (4) products such as plumes (meteograms), spaghetti diagrams and stamp maps show the range of possible outcomes and alternative scenarios; (5) it extends the useful forecast range to medium-range and sub-seasonal forecasts.
Schematic diagram: draw a single starting point (the analysis) surrounded by a small circle of perturbed initial states; from these, lines (members) fan out with time, diverging into a widening cone of possible future states. Mark the ensemble mean through the middle, a single deterministic forecast as one line, and the true future state somewhere inside the spread. The x-axis is forecast time (days) and the width of the fan is the forecast uncertainty."""),
    saq(2, T, """Weather chart symbol is plotted from the synoptic weather station located at Thimphu on 20th February 2022 as shown.
a) Rewrite the weather variables reported from the station with units for temperature (°C), pressure (mb), wind speed (knots) and direction. (2 marks)
b) Describe the weather condition reported at Thimphu. What type of weather will most likely be in Thimphu during the next few hours? (3 marks)""",
        [("a) Temperature -2 °C; dew point -3 °C; pressure 998.6 mb (coded 986), tendency +1.9 mb rising; wind from the south-west (about 225°) at 25 knots; cloud cover half (4 oktas); present weather light snow; 7.5 (mm precipitation)", 2),
         ("b) Cold, near-saturated air (dew point depression 1 °C), half cloud cover, light snow falling, fresh to strong south-westerly wind, relatively low pressure", 1.5),
         ("b) Pressure rising after the low/ disturbance has passed: snow likely to ease and stop, clearing skies, cold - below-freezing temperatures, possible frost/ icy roads and fog; wind easing", 1.5)],
        """a) Reading the station model: temperature (upper left) = -2 °C; dew point (lower left) = -3 °C; sea-level pressure (upper right) coded 986 = 998.6 mb; pressure tendency (right) +19 with a rising line = pressure has risen 1.9 mb in the last 3 hours; wind - the shaft points to the south-west, so the wind blows from the south-west (about 225°), with two full barbs (10 knots each) and one half barb (5 knots) = 25 knots; sky cover - the circle is half filled = 4 oktas (half covered); present weather - the star symbol = light (slight) snow; 7.5 at the lower right = precipitation of about 7.5 mm.
b) Weather at Thimphu: cold, below freezing (-2 °C) and almost saturated air (dew point only 1 °C lower), the sky half covered with cloud, light snow falling, a fairly strong south-westerly wind (25 knots) and low pressure (998.6 mb) associated with a passing winter disturbance (western disturbance). Next few hours: the pressure is now rising, which shows that the disturbance is moving away and higher pressure is building, so the snowfall is likely to ease and stop, clouds to break and the wind to weaken. It will remain very cold; with clearing skies at night, temperatures will drop further, giving frost, icy roads and possibly fog or low cloud in valleys."""
        , image="/papers/me/tech3-met-2022-station-model.png",
        issues=["Hand-drawn station model: check the reading of '7.5' (precipitation amount assumed) and the cloud amount (4 oktas)."]),
    saq(3, T, "List down the similarities and difference between the Global Climate Model (100km resolution) and Regional Climate Model (25 km resolution)? (5 marks)",
        [("Similarities: both numerical models solving the same physical equations (momentum, energy, mass, moisture) on a 3-D grid; both use parameterisations, scenarios (RCP/ SSP) and are used for climate projections; both need evaluation against observations/ bias correction", 2),
         ("Differences: GCM covers the whole globe, coarse 100 km grid, needs no boundary conditions, captures large-scale circulation (ENSO, monsoon), cheaper per area; RCM covers a limited region, 25 km grid, driven by GCM/ reanalysis lateral boundary conditions (dynamical downscaling), resolves topography/ valleys, local rainfall and extremes better, more computing per area, inherits GCM errors (e.g. CORDEX)", 3)],
        """Similarities: both are numerical (dynamical) models that solve the same physical equations of the atmosphere (and land surface) - conservation of momentum, energy, mass and moisture - on a three-dimensional grid; both use parameterisations for sub-grid processes such as convection, clouds and radiation; both can be driven by greenhouse gas scenarios (RCPs/ SSPs) to produce climate projections; and both have biases that must be evaluated against observations and corrected before use.
Differences:
- Domain: a GCM covers the whole globe (atmosphere coupled with ocean, sea ice and land); an RCM covers only a limited area such as South Asia.
- Resolution: the GCM grid is coarse (about 100 km), so Bhutan's mountains and valleys are smoothed out; the RCM grid is finer (25 km), representing topography, land use and local processes better.
- Boundary conditions: a GCM needs no lateral boundaries; an RCM must be driven at its edges by GCM or reanalysis data (dynamical downscaling, e.g. CORDEX South Asia) and so inherits the errors of the driving GCM.
- Output: the GCM is best for large-scale circulation (ENSO, monsoon, global temperature); the RCM gives more realistic local rainfall, temperature gradients and extremes (e.g. orographic rain) useful for national impact studies.
- Cost: a GCM is very expensive globally; an RCM costs more per unit area but less overall, allowing more simulations for a region."""),
    saq(4, T, "What is global climate change? Explain impacts of climate change in Bhutan that you have experienced? (5 marks)",
        [("Global climate change: long-term (decades or longer) change in the statistics of climate - temperature, rainfall, extremes - mainly global warming since the industrial era caused by human greenhouse gas emissions (fossil fuels, deforestation), plus natural factors", 2),
         ("Impacts in Bhutan (any relevant, with examples): warmer temperatures, glacier retreat and GLOF risk, erratic monsoon/ intense rainfall, flash floods and landslides damaging roads and farms, drying springs and water shortage, forest fires and dry spells, pests and diseases in crops, upward shift of species/ mosquitoes, reduced/ variable river flow for hydropower, less snowfall, effects on livelihoods and health", 3)],
        """Global climate change is a long-term change (over decades or longer) in the average state and variability of the Earth's climate - temperature, rainfall, wind and the frequency of extremes. Since the industrial era it has been driven mainly by human activities that increase greenhouse gases (burning fossil fuels, deforestation, agriculture), causing global warming of more than 1 °C, together with natural factors such as solar and volcanic variation.
Impacts experienced in Bhutan: (1) rising temperatures and warmer winters, with less snowfall in many areas; (2) retreat of glaciers and growth of glacial lakes, increasing the risk of glacial lake outburst floods; (3) a more erratic monsoon - late onset, dry spells and short, very intense downpours - causing flash floods and landslides that block roads and damage houses, farmland and irrigation channels; (4) drying springs and drinking and irrigation water shortages in many communities; (5) longer dry spells in winter and spring with more forest fires; (6) more crop pests and diseases, crop failure and changing planting times, affecting food security; (7) mosquitoes and vector-borne diseases such as dengue reaching higher altitudes; (8) variable river flow affecting hydropower generation and national revenue; (9) shifts of plant and animal species upslope and loss of biodiversity. (The candidate should describe impacts from personal experience.)"""),
]
C1 = """CASE I - Seasonal and Inter-annual variability
Seasonal prediction aims at providing useful information about the "climate" that can be expected in the coming months. The predictions are generally based on the sea surface temperature anomalies like El Niño-Southern Oscillation (ENSO). Numerical Weather Prediction (NWP) models and dynamical statistical tools are used for prediction of ENSO and accordingly predict the rainfall and temperature of the adjoining area. Based on the historical climate information, teleconnections of the probable effects of the different phases of ENSO across the world are illustrated in the figure (Effects of ENSO across the world). In the context of seasonal prediction and modelling answer the following questions."""
C2 = """CASE II - Extreme weather prediction
National Centre for Hydrology and Meteorology (NCHM) in Bhutan provides public weather services including advisories and warnings on the extreme weather such as heavy snowfall, rainfall, windstorm, thunderstorm and cyclone. It is difficult to predict weather for a mountainous area like Bhutan, however, NCHM is trying its best to provide accurate weather forecasts based on the available resources and experience. Paddy harvesting season in Bhutan starts from October and forecasts of precipitation are useful in planning the harvest. The post monsoon season is also a period of active cyclone events originating from the Bay of Bengal and Arabian Sea.
Weather forecaster issued an advisory and warning on 15 October 2021, on light to moderate rainfall across the country for the next three days via BBS, Kuensel, websites and social media (Wechats and whatsapp). Due to low pressure development over north-east India and adjoining areas, starting from 17 October 2021, Bhutan received continuous rainfall for three days across the country. The farmers in the western parts of the country have already started paddy harvesting and most of the harvest was drenched with rain, thus, destroying the majority of the paddy. There were numerous comments by public sectors and media towards NCHM questioning the reliability of the forecast and dissemination of information to the farmers.
To the above context answer the following questions."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, image="/papers/me/tech3-met-2022-enso-effects.png", items=[
    it("1. What is an El Niño Southern Oscillation (ENSO)? Where does it occur? How does this event affect the temperature and rainfall of Bhutan during the winter and summer season?", 15,
       [("ENSO: coupled ocean-atmosphere oscillation - El Niño (warm SST anomaly), La Niña (cool), neutral; Southern Oscillation = see-saw of surface pressure between Tahiti and Darwin (SOI); weakened/ strengthened trade winds and Walker circulation; recurs every 2-7 years, lasts 9-12 months or more", 5),
        ("Where: tropical Pacific Ocean - central and eastern equatorial Pacific (Niño 3.4 region) with the atmospheric part across the Indo-Pacific", 3),
        ("Bhutan summer (monsoon): El Niño tends to weaken the South Asian monsoon - below-normal rainfall, delayed onset, dry spells, warmer; La Niña tends to give normal/ above-normal rain, floods and landslides, slightly cooler (figure: El Niño Jun-Aug dry over India)", 4),
        ("Bhutan winter: El Niño winters tend to be warmer than normal over South/ Southeast Asia (figure: warm Dec-Feb) with variable winter precipitation/ snow; La Niña winters tend to be colder and drier; relationship not one-to-one - modified by IOD and topography", 3)],
       """ENSO is a natural, irregular oscillation of the coupled ocean-atmosphere system in the tropical Pacific. Its ocean part has a warm phase, El Niño (sea surface temperatures in the central and eastern equatorial Pacific at least about 0.5 °C above normal), and a cool phase, La Niña, with neutral conditions in between. Its atmospheric part, the Southern Oscillation, is a see-saw of surface air pressure between the eastern Pacific (Tahiti) and the western Pacific/ Indonesia (Darwin), measured by the Southern Oscillation Index. During El Niño the trade winds weaken, warm water spreads eastward and the Walker circulation shifts, moving the area of rising air and heavy rain from Indonesia towards the central Pacific; La Niña strengthens the normal pattern. Events recur every 2-7 years and usually last 9-12 months, peaking in December-February.
Where it occurs: in the equatorial Pacific Ocean, mainly the central and eastern Pacific (the Niño 3.4 region), but through atmospheric teleconnections it affects weather around the world, including South Asia, as the figure shows.
Effects on Bhutan - summer (June-September, monsoon): El Niño usually weakens the South Asian monsoon (the figure shows dry conditions over India in June-August), so Bhutan tends to get below-normal rainfall, a late onset, longer dry spells and higher temperatures, affecting agriculture, water supply and hydropower. La Niña tends to strengthen the monsoon, giving normal to above-normal rainfall, more floods and landslides and slightly cooler conditions.
Winter (December-February): El Niño winters tend to be warmer than normal over South and Southeast Asia (warm signal in the figure), with variable precipitation and snowfall (western disturbances may be enhanced over the western Himalaya); La Niña winters tend to be colder and drier. The relationship is not the same every year: it is modified by the Indian Ocean Dipole and by Bhutan's complex terrain, so NCHM combines ENSO forecasts with models in its seasonal outlooks."""),
    it("2. What is monsoon? How does the Summer and Winter monsoon occurs in South Asia?", 15,
       [("Monsoon: seasonal reversal of the prevailing wind with a marked wet and dry season, caused by differential heating of land and ocean (and the seasonal shift of the ITCZ)", 4),
        ("Summer (south-west) monsoon, June-September: land heats strongly, thermal low over north-west India/ Tibetan Plateau heating, ITCZ shifts north; moist south-westerly winds from the Indian Ocean/ Arabian Sea and Bay of Bengal branches, cross-equatorial flow, Somali jet, tropical easterly jet; orographic lifting by the Himalaya - heavy rain (Bhutan's main rainy season); onset Kerala ~1 June, withdrawal Sept-Oct", 6),
        ("Winter (north-east) monsoon, December-February: land cools, high pressure over Central Asia/ Siberia, ITCZ shifts south; cold, dry north-easterly winds blow from land to sea - dry over most of South Asia, rain only where they cross water (Tamil Nadu, Sri Lanka); Himalaya get winter precipitation from western disturbances", 5)],
       """A monsoon is a seasonal reversal of the prevailing wind direction over a large region, bringing a distinct wet season and dry season. It is caused by the different heating of land and ocean through the year and the seasonal north-south movement of the Intertropical Convergence Zone (ITCZ).
Summer (south-west) monsoon, June to September: in spring and summer the Indian subcontinent and the Tibetan Plateau heat up much more than the Indian Ocean, so a thermal low forms over north-west India and Pakistan and the ITCZ (monsoon trough) moves north over the Gangetic plain. Pressure is higher over the cooler ocean, so moist winds flow from the southern Indian Ocean across the equator (turned into south-westerlies by the Coriolis effect, with the low-level Somali jet) and reach India in two branches - the Arabian Sea branch and the Bay of Bengal branch. The heated Tibetan Plateau also produces the upper-level Tibetan anticyclone and tropical easterly jet that sustain the circulation. The moist air rises over the Western Ghats and the Himalaya and in monsoon depressions, giving heavy rainfall. The monsoon reaches Kerala around 1 June and Bhutan in early to mid-June, and withdraws in September-October. This is Bhutan's main rainy season.
Winter (north-east) monsoon, December to February: the land cools quickly and a strong high-pressure area builds over Central Asia and Siberia, while the ocean stays warmer; the ITCZ moves south of the equator. Cold, dry north-easterly winds blow from land to sea, so most of South Asia, including Bhutan, is dry, with clear skies and cold nights. Only places where these winds cross the Bay of Bengal and pick up moisture, such as Tamil Nadu and Sri Lanka, receive winter monsoon rain. The Himalaya, including Bhutan, get some winter rain and snow from western disturbances."""),
    it("3. Briefly explain who are the potential users of the seasonal forecast in Bhutan?", 10,
       [("Agriculture/ livestock (farmers, agriculture and livestock departments, extension staff - crop calendar, varieties, irrigation, pests, fodder), food security planners", 3),
        ("Water and energy: hydropower companies and grid operators (reservoir/ generation planning, export), water supply and irrigation managers", 2),
        ("Disaster management (floods, landslides, droughts, forest fires, GLOF preparedness; DDM, dzongkhag/ gewog committees), health (vector-borne disease, heat/ cold), forestry (fire), roads/ infrastructure and construction, tourism, insurance/ finance, policy makers and planners, researchers, media and the public", 5)],
       """Seasonal forecasts (outlooks for the coming one to three months of rainfall and temperature) are useful to many users in Bhutan:
1. Agriculture and livestock - farmers, the agriculture and livestock departments and extension officers, to plan the crop calendar, choose varieties, prepare irrigation, anticipate pests and diseases and store fodder; food security planners.
2. Hydropower and energy - hydropower plants and the power utilities, to plan generation, maintenance and electricity export according to expected river flows.
3. Water resources - drinking water and irrigation managers in municipalities and dzongkhags, to prepare for shortages or excess water.
4. Disaster management - the Department of Disaster Management and dzongkhag and gewog disaster committees, to prepare for floods, landslides, droughts, windstorms and forest fires.
5. Health - to prepare for outbreaks of vector-borne and water-borne diseases and cold or heat stress.
6. Forestry and environment - forest fire prevention and conservation planning.
7. Roads, construction and infrastructure - scheduling works and road maintenance in the monsoon and winter.
8. Tourism, trekking and aviation - planning seasons and operations.
9. Insurance, banks and planners/ policy makers, researchers, media and the general public."""),
    it("4. Briefly explain the weather, climate and climate change?", 10,
       [("Weather: the state of the atmosphere at a place and time (hours-days) - temperature, rainfall, humidity, wind, cloud, pressure; changes quickly; e.g. today's rain in Thimphu", 3),
        ("Climate: the average and variability of weather over a long period (usually 30 years, WMO) for a place/ region, including extremes; e.g. Bhutan's wet summer monsoon and dry winter", 3),
        ("Climate change: a long-term (decades or longer) change in the state of the climate (mean and/ or variability), due to natural causes or human activities (greenhouse gases) - e.g. global warming, glacier retreat, more extreme rainfall", 4)],
       """Weather is the state of the atmosphere at a particular place and time, over minutes to days - temperature, rainfall, humidity, cloud, wind, pressure and visibility. It changes quickly, for example a sunny morning followed by an afternoon thunderstorm in Thimphu.
Climate is the long-term average of the weather, together with its variability and extremes, for a place or region, normally calculated over 30 years (WMO standard). For example, Bhutan's climate has a wet summer monsoon and a dry, cold winter, with temperature decreasing from the southern foothills to the high mountains. As the saying goes, 'climate is what you expect, weather is what you get'.
Climate change is a change in the state of the climate that can be identified by changes in the mean and/ or variability of its properties and that persists for an extended period, typically decades or longer (IPCC). It can be due to natural causes (solar variability, volcanic eruptions, ocean-atmosphere cycles) or human activities; the current climate change is mainly caused by human emissions of greenhouse gases, leading to global warming, melting glaciers, sea-level rise, changes in rainfall patterns and more frequent and intense extreme events."""),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. Give your opinion, what were the reasons for failure in making decision that could have avoided the loss of paddy harvest. Your answer should include, belief/trust of local people, means of information dissemination platform and decision making.", 15,
       [("Belief/ trust: farmers rely on traditional knowledge and past experience (October usually dry), low trust in forecasts after earlier misses, forecast of 'light to moderate' rain underestimated the event so it did not seem a threat; forecasts not understood (probability, terms)", 5),
        ("Dissemination: messages through BBS, Kuensel, websites, social media may not reach farmers in remote villages/ elderly without smartphones; no impact-based, sector-specific (agro-met) advisory telling farmers to delay harvest/ protect crops; no last-mile channels (gewog/ extension officers, local leaders, SMS in Dzongkha, radio)", 5),
        ("Decision making: no link between forecast and action - no agro-met advisory, no coordination with agriculture department/ extension, harvest already started and labour arranged, no storage/ drying facilities, forecasts not updated/ upgraded to warnings as the low developed, no feedback mechanism", 5)],
       """In my opinion several connected failures led to the loss:
Belief and trust of local people: many farmers rely on traditional knowledge and experience that October is normally dry and good for harvest, and on religious or astrological dates for harvesting, rather than on scientific forecasts. Earlier forecasts that did not come true may have reduced trust. The advisory spoke of 'light to moderate' rainfall, so farmers did not see it as a threat to their crop; the actual event - three days of continuous rain from a low pressure system - was more severe than the message suggested, and forecasts were not updated or upgraded to a warning clearly. Technical terms and probabilities are often not understood.
Means of dissemination: the advisory went out through BBS, Kuensel, websites and social media groups. These do not reach all farmers - especially elderly people and those in remote villages without smartphones or internet, or who do not follow the news daily - and the messages were general weather information, not an agriculture-specific (agro-meteorological) advisory in Dzongkha or local languages telling farmers exactly what to do (delay harvesting, bundle and cover harvested paddy). Last-mile channels such as gewog administrations, agriculture extension officers, local leaders, community radio and SMS were not used effectively.
Decision making: there was no clear chain linking the forecast to action - no coordination between NCHM and the agriculture ministry and dzongkhag extension staff, no standard operating procedure for impact-based advisories, and no feedback from farmers. Farmers also had constraints: harvest had started, labour was hired and they lacked covered storage, tarpaulins or drying facilities, so even those who heard the forecast found it hard to change plans. The lesson is that forecasts must be accurate, timely, impact-based, trusted and delivered through channels that farmers use, with clear advice on actions."""),
    it("2. Why is weather forecasting challenging for mountainous areas and rugged terrain? Briefly describe how we can improve weather forecasting over these areas.", 15,
       [("Challenges: complex topography poorly resolved by coarse models (valleys/ ridges smoothed); local effects - orographic lifting, rain shadows, valley/ mountain winds, inversions, convection triggered by slopes - vary over short distances; sparse observations (few stations, high altitude, radar beam blocked, satellite errors over snow/ terrain); data assimilation difficult; rapid changes; microclimates", 7),
        ("Improvements: denser AWS, rain gauges and upper-air network, weather radar sited for mountains, satellite data; high-resolution (convection-permitting) regional models (WRF) with good terrain/ land use; data assimilation; ensemble prediction; bias correction/ statistical downscaling and AI; nowcasting; forecaster training and local knowledge; regional cooperation and data exchange; verification and feedback", 8)],
       """Why it is difficult: (1) complex topography - steep slopes, deep valleys and high ridges change over a few kilometres, but global and even regional models have grids too coarse to represent them, so mountains are smoothed and local weather is missed; (2) terrain-driven processes - orographic lifting and rain on windward slopes, rain shadows on lee sides, valley and mountain winds, cold-air pooling and inversions, and thunderstorms triggered by slope heating - create very local, rapidly changing weather and microclimates; (3) sparse observations - few weather stations, mostly in valleys, very few at high altitude, almost no upper-air soundings, radar beams are blocked by mountains, and satellite retrievals are less accurate over snow and steep terrain; so the initial state of the model is poorly known; (4) data assimilation and model physics (convection, snow, land surface) are less reliable in mountains; (5) limited computing and human resources.
How to improve: (1) expand and maintain the observation network - automatic weather stations at different altitudes, rain gauges, snow and glacier monitoring, radiosondes, and weather radars sited to cover the main valleys - and use satellite data; (2) run high-resolution regional models (a few km, convection-permitting, e.g. WRF) with accurate topography and land use, and assimilate local observations; (3) use ensemble forecasts to express uncertainty and probabilities; (4) apply statistical post-processing, bias correction and machine-learning downscaling to local stations; (5) strengthen nowcasting with radar, satellite and lightning data for thunderstorms and heavy rain; (6) train forecasters and use local knowledge of terrain effects; (7) cooperate regionally (RIMES, IMD, ECMWF, WMO) for data and model products; (8) verify forecasts regularly and get user feedback."""),
    it("3. Farmers are the end user of the weather forecast. Do you think the short-range weather forecast (1 to 3 days) information is enough for farmers? Suggest different ranges of forecast information farmers can use.", 10,
       [("No - 1-3 day forecasts help daily operations (spraying, harvesting, irrigation timing) but farm decisions (crop choice, sowing, harvest planning, labour, storage, input purchase) need longer lead times; forecasts must be translated into agro-advisories", 3),
        ("Ranges: nowcasting (0-6 h - thunderstorm, hail, heavy rain), short range (1-3 days - spraying, harvesting, drying), medium range (3-10 days - plan harvest/ sowing, irrigation, labour), extended range/ sub-seasonal (2-4 weeks - field preparation, pest outbreaks), seasonal outlook (1-3 months - crop and variety choice, planting dates, water storage), climate projections (decades - long-term adaptation, new crops/ irrigation)", 7)],
       """No, short-range forecasts alone are not enough. A 1-3 day forecast helps with day-to-day operations - deciding when to spray, irrigate, harvest or dry the crop - but many farming decisions need longer lead times: choosing crops and varieties, sowing dates, arranging labour and machinery for harvest, buying inputs, preparing storage and protecting livestock. In the case above, a medium-range forecast with an agro-meteorological advisory a week ahead could have helped farmers delay harvesting.
Forecast ranges farmers can use:
1. Nowcasts (0-6 hours): warnings of thunderstorms, hail, heavy rain and strong winds - protect crops and animals, stop field work.
2. Short-range forecasts (1-3 days): timing of spraying, fertiliser application, irrigation, harvesting and drying.
3. Medium-range forecasts (3-10 days): planning harvest and sowing, labour, irrigation schedules and pest management.
4. Extended-range/ sub-seasonal forecasts (2-4 weeks): field preparation, nursery raising, early warning of dry or wet spells and pest outbreaks.
5. Seasonal outlooks (1-3 months): choice of crops and varieties (e.g. drought-tolerant), planting dates, water storage, fodder and food reserves.
6. Climate information and projections (years to decades): long-term planning such as new crops, irrigation infrastructure and climate-smart agriculture.
These should be delivered as agro-meteorological advisories in simple language through extension workers, SMS, radio and apps."""),
    it("4. If you were a weather forecaster in NCHM, how would you respond, when the media asks you about the reliability of the forecast and uncertainties?", 10,
       [("Calm, honest, factual response: acknowledge losses and concern, explain what was forecast (advisory issued 15 Oct, rain predicted) and what happened (low pressure intensified, more rain than 'light to moderate'), admit underestimation where true", 4),
        ("Explain uncertainty simply: atmosphere chaotic, mountainous terrain, limited observations/ models, forecasts are probabilities; accuracy falls with lead time; how to interpret advisories", 3),
        ("Steps to improve and invite cooperation: updates, impact-based agro-advisories with agriculture department, better dissemination to farmers, more stations/ radar, verification, user feedback; ask media to help communicate warnings", 3)],
       """I would respond calmly, honestly and with facts, without blaming others:
1. Acknowledge the loss suffered by farmers and the public concern.
2. Explain what was forecast and what happened: NCHM issued an advisory on 15 October for light to moderate rain over the following three days, which was correct about the occurrence of rain, but the low pressure system over north-east India brought more continuous and widespread rain than expected, so the intensity and duration were underestimated. I would say this openly.
3. Explain uncertainty in simple words: weather forecasts are based on models and observations; the atmosphere is chaotic, Bhutan's mountains make local weather hard to predict, our observation network is limited, and forecast accuracy decreases with lead time, so forecasts are best understood as probabilities. A forecast of rain means people should prepare even if the amount is uncertain.
4. Explain how to use forecasts: follow the updates issued daily, and treat advisories and warnings seriously.
5. Describe improvements: more frequent updates, impact-based and agro-meteorological advisories prepared with the agriculture department, better dissemination to farmers through extension officers, gewogs, SMS and radio in Dzongkha, expanding stations and radar, verification of forecasts and collecting feedback.
6. Invite the media to work with NCHM as partners in communicating forecasts and warnings to the public. This builds trust rather than defensiveness."""),
])
PATTERN = STANDARD
