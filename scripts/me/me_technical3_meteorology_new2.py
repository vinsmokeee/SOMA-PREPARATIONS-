"""ME Technical Paper III (Subject Specialisation Paper), Meteorology / Hydrology: NEW questions, batch 2 (non-MCQ).
Written by Claude (not from a real paper): 28 short answers (5 marks each) and 14 case studies (50 marks each, 3-4 questions).
Topics chosen to be least covered by the earlier modules: instruments and siting, humidity, radiation balance, fog and inversions,
radar and satellite, forecast verification, hydrological computations (rational method, Thiessen, double mass, velocity-area,
rating curve, return period, SCS curve number, degree-day melt, Darcy, hydropower), drought indices, climate normals, data quality,
and case studies on flash floods, reservoir inflow, GLOF, drought, gauge networks, stream gauging, forecast verification,
landslide rainfall thresholds, valley air pollution, frost and irrigation, climate data management, AWS networks, snow hydrology
and mountain aviation. All calculations were run in python3. Standards and formulas were checked through web search summaries only
(full pages could not be opened); each is named in ai_review.issues. No new Bhutan-specific statistics are used; case settings are
fictional or generic and say so. All items are new, flagged for editors, and record no past-paper appearance. Please check keys.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, saq_new, case_new = _c["RUBRIC"], _c["STANDARD"], _c["saq_new"], _c["case_new"]

BATCH = "ME Paper III (Technical, Meteorology / Hydrology): new questions, batch 2"
GROUP_TAG = "meteonew2"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "meteorology-hydrology"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Meteorology and Climate Studies"
T = TOPIC

WMO8 = "Source: WMO Guide to Instruments and Methods of Observation (WMO-No. 8), Stevenson screen / sensor height 1.25-2 m (via search summary) https://old.wmo.int/extranet/pages/prog/www/IMOP/publications/CIMO-Guide/Prelim_2018_ed/8_I_1_en_MR_clean.pdf"
SPI = "Source: WMO Standardized Precipitation Index User Guide (WMO-No. 1090, 2012) https://public.wmo.int/en/resources/library/standardized-precipitation-index-user-guide (class bands from search summary and standard SPI tables; editor please check)"
SCS = "Source: USDA NRCS National Engineering Handbook Part 630 Chapter 10, curve number method https://directives.nrcs.usda.gov/sites/default/files2/1712930818/31754.pdf"
FAO56 = "Source: FAO Irrigation and Drainage Paper 56, Crop evapotranspiration, ETc = Kc x ETo https://www.fao.org/3/X0490E/X0490E00.HTM"
MYHRE = "Source: IPCC Third Assessment Report WG1 ch.6, simplified CO2 forcing 5.35 ln(C/C0) (Myhre et al. 1998) https://archive.ipcc.ch/ipccreports/tar/wg1/222.htm"
NORM = "Source: WMO Guidelines on the Calculation of Climate Normals (WMO-No. 1203) https://www.ncei.noaa.gov/pub/data/normals/WMO/Guidelines%20for%20the%20Calculation%20of%20Climate%20Normals.WMO%20No1203_en.pdf"
ISO748 = "Source: ISO 748:2021 Hydrometry - velocity-area methods (mid-section method) https://cdn.standards.iteh.ai/samples/72754/c387daa748c74680b4f3e1cc9ea92147/ISO-748-2021.pdf"
WMO168 = "Source: WMO Guide to Hydrological Practices (WMO-No. 168) https://www.pseau.org/outils/ouvrages/omm_the_guide_to_hydrological_practices_ii_management_of_water_resources_and_application_of_hydrological_practices_2009.pdf (return period = 1/annual exceedance probability; risk formula standard)"
GEN = "Standard textbook method, no web source needed."
Q = []
# ---------------------------------------------------------------- short answers (5 marks each)
Q += [
 saq_new(1, T, """A manual climate station is being set up on a hillside school ground.
a) State the WMO height range for the thermometers inside a Stevenson screen and give three features of the screen that make it suitable. (3 marks)
b) State two siting rules for the screen. (2 marks)""",
  [("a) Thermometer bulbs between 1.25 m and 2 m above ground (1 mark)", 1),
   ("a) Any two features: white paint (reflects sunlight), louvred sides (free air flow, shields from rain and direct radiation), double roof, door facing away from the sun (north in the northern hemisphere), standing on legs over short grass (1 mark each)", 2),
   ("b) Any two: open level site away from walls, trees and buildings (distance at least about twice the obstacle height), natural short grass surface, no shading and not on a roof or steep slope, representative of the surroundings (1 mark each)", 2)],
  """a) Air temperature is measured with sensors placed between 1.25 m and 2 m above the ground, a range agreed by WMO because temperature changes quickly very close to the ground. The Stevenson screen shields the thermometers from direct sunshine, rain and ground heat but lets air pass freely: it is painted white so it reflects sunlight, has louvred (slatted) sides and a double roof so that air flows through while radiation is kept out, and it stands on legs over short grass with its door opening away from the sun.
b) Siting: place it on open, level ground over natural short grass, well away from buildings, walls and trees (a common rule is a distance of at least twice the height of the obstacle), not shaded and not over concrete, rock or a roof, so that the readings represent the surrounding area and not a local heat island or hollow.""", issues=[WMO8]),
 saq_new(2, T, """A standard rain gauge has a circular funnel of diameter 127 mm. After a storm the collecting measure shows 38 mL of water.
a) Calculate the rainfall depth in mm. (2 marks)
b) State three sources of error in rain gauge measurement and one way to reduce each. (3 marks)""",
  [("a) Area = pi x (12.7/2)^2 = 126.7 cm2 (1 mark)", 1),
   ("a) Depth = 38 cm3 / 126.7 cm2 = 0.30 cm = 3.0 mm (1 mark)", 1),
   ("b) Any three errors with a remedy, e.g. wind eddies cause under-catch - use a windshield or site gauge in a sheltered open place; evaporation losses - read promptly or use oil film/ narrow neck; splash-in/ out - use a deep funnel rim and short grass surround; obstruction/ exposure - place away from trees; leakage or blocked funnel - inspect and clean (1 mark each)", 3)],
  """a) Area of the funnel = pi x (12.7 / 2)^2 = 126.7 cm2. 1 mL = 1 cm3, so depth = 38 / 126.7 = 0.30 cm = 3.0 mm of rain.
b) (1) Wind causes eddies over the gauge and under-catch, especially for snow; reduce it by siting the gauge in a sheltered but open place, using a windshield and a gauge rim at the standard height. (2) Evaporation from the collector between the rain and the reading; reduce it by reading at a fixed time soon after rain, using a narrow-necked collector or a thin oil layer. (3) Splash in or out and exposure effects (trees, walls too close); reduce them with a deep funnel, short grass or gravel around the gauge and a distance of about twice the obstacle height from any obstruction. Blocked funnels and leaks are avoided by regular inspection.""", issues=["Geometry and error sources are standard textbook content (WMO-No. 8 Part I chapter 6 on precipitation measurement, not opened)."]),
 saq_new(3, T, """At a station the dry-bulb temperature is 24 C and the dew-point temperature is 14 C. Using the Magnus formula e_s(T) = 6.112 exp(17.62 T / (243.12 + T)) hPa:
a) Calculate the actual vapour pressure and the saturation vapour pressure and hence the relative humidity. (3 marks)
b) Name two instruments for measuring humidity and state the principle of one of them. (2 marks)""",
  [("a) Actual vapour pressure = e_s(14 C) = 16.0 hPa (1 mark)", 1),
   ("a) e_s(24 C) = 29.8 hPa (1 mark)", 1),
   ("a) RH = 16.0 / 29.8 = about 54 per cent (1 mark)", 1),
   ("b) Two instruments, e.g. psychrometer (wet and dry bulb), hair hygrometer, capacitive humidity sensor, dew-point hygrometer (1 mark)", 1),
   ("b) Principle of one stated correctly, e.g. psychrometer: evaporation cools the wet bulb, and the depression is related to humidity; hair hygrometer: hair lengthens as humidity rises (1 mark)", 1)],
  """a) The actual vapour pressure equals the saturation vapour pressure at the dew point: e = e_s(14 C) = 6.112 exp(17.62 x 14 / 257.12) = 16.0 hPa. The saturation vapour pressure at the air temperature is e_s(24 C) = 6.112 exp(17.62 x 24 / 267.12) = 29.8 hPa. Relative humidity = e / e_s x 100 = 16.0 / 29.8 x 100 = about 54 per cent.
b) Humidity is measured with a psychrometer (a dry and a wet-bulb thermometer), a hair hygrometer, electrical capacitive sensors used in automatic stations, or a dew-point hygrometer. In the psychrometer, water evaporating from the muslin on the wet bulb cools it; the drier the air, the larger the difference between the dry and wet bulb readings, and tables or formulas convert the difference to humidity.""", issues=["Magnus formula coefficients are the commonly used Alduchov-Eskridge/WMO-recommended form (standard reference, not re-fetched)."]),
 saq_new(4, T, """a) State the Stefan-Boltzmann law. (1 mark)
b) The solar constant is 1361 W/m2 and the Earth's planetary albedo is 0.30. Calculate the Earth's effective radiating temperature (sigma = 5.67e-8 W/m2/K4). (3 marks)
c) Compare it with the observed mean surface temperature of about 288 K and state what the difference shows. (1 mark)""",
  [("a) Radiant energy emitted per unit area of a black body is proportional to the fourth power of its absolute temperature, E = sigma T^4 (1 mark)", 1),
   ("b) Absorbed solar flux = S(1 - albedo)/4 = 1361 x 0.70 / 4 = 238 W/m2 (1 mark)", 1),
   ("b) T = (238 / 5.67e-8)^(1/4) (1 mark)", 1),
   ("b) T = about 255 K (-18 C) (1 mark)", 1),
   ("c) Observed 288 K is about 33 K warmer: the natural greenhouse effect (1 mark)", 1)],
  """a) The Stefan-Boltzmann law states that the energy radiated per unit area per second by a black body is proportional to the fourth power of its absolute temperature: E = sigma T^4.
b) The Earth intercepts sunlight over a disc of area pi R^2 but radiates from a sphere of area 4 pi R^2, so the average absorbed flux is S (1 - A) / 4 = 1361 x 0.70 / 4 = 238 W/m2. In balance, sigma T^4 = 238, so T = (238 / 5.67e-8)^(0.25) = 255 K, about -18 C.
c) The observed mean surface temperature is about 288 K, roughly 33 K warmer. The difference is the natural greenhouse effect: gases and clouds absorb infrared leaving the surface and send part of it back, so the surface is warmer than the effective radiating temperature.""", issues=["Standard physics values (solar constant about 1361 W/m2, albedo about 0.30); textbook calculation."]),
 saq_new(5, T, """a) Explain how radiation fog forms in a mountain valley on a clear winter night. (3 marks)
b) State two factors that help the fog to clear in the morning. (2 marks)""",
  [("a) Clear sky, light wind and long night: ground loses heat by outgoing long-wave radiation and the air near the ground cools (1 mark)", 1),
   ("a) Air cools to its dew point, vapour condenses on nuclei to form droplets; cold dense air drains down slopes and pools in the valley (inversion) (1 mark)", 1),
   ("a) High humidity (e.g. near a river or wet ground) and the stable inversion keep the fog trapped (1 mark)", 1),
   ("b) Any two: solar heating warms the ground and evaporates the droplets; a rise in wind mixes the layer; arrival of cloud or a change of air mass; the inversion breaking down (1 mark each)", 2)],
  """a) On a clear night with little wind, the ground loses heat by long-wave radiation and cools quickly, and the air next to it is cooled by contact. When the air temperature falls to the dew point, water vapour condenses on condensation nuclei into tiny droplets, forming radiation fog. In a mountain valley the cold, dense air also drains down the slopes (katabatic flow) and collects on the valley floor, producing a strong temperature inversion that traps the fog and any smoke below it. Moist ground, a river or irrigated fields supply extra vapour and make the fog denser.
b) After sunrise, sunshine passes through the thin fog layer and warms the ground, which heats the air and evaporates the droplets, and the inversion gradually breaks down from below. Fog also clears if the wind increases and mixes the layer, or if a change of air mass brings drier air.""", issues=[GEN]),
 saq_new(6, T, """A skew-T log-p (thermodynamic) diagram is plotted from a radiosonde ascent.
a) List four quantities or features that can be read or derived from it. (2 marks)
b) Explain how it is used to judge whether afternoon thunderstorms are likely. (3 marks)""",
  [("a) Any four: temperature and dew-point profiles, lifting condensation level, level of free convection, equilibrium level, CAPE/ CIN, freezing level, wind (barbs), stability layers and inversions, precipitable water (0.5 mark each)", 2),
   ("b) A parcel lifted from the surface follows the dry then moist adiabat; if it becomes warmer than the environment above the LFC it is buoyant (1 mark)", 1),
   ("b) Large positive area (CAPE) and small negative area (CIN), moist low levels (small dew-point depression), steep lapse rate, deep layer to a cold equilibrium level indicate strong instability (1 mark)", 1),
   ("b) Needs a trigger (surface heating, orography, convergence); strong wind shear affects storm organisation (1 mark)", 1)],
  """a) From a skew-T diagram one can read the temperature and dew-point profiles with height, the lifting condensation level (LCL), the level of free convection (LFC), the equilibrium level, convective available potential energy (CAPE) and convective inhibition (CIN), the freezing level, inversions and stable layers, precipitable water, and the winds plotted as barbs.
b) A parcel of surface air is lifted dry adiabatically to the LCL and then along a moist adiabat. Where this line lies to the right of (warmer than) the environment curve the parcel is buoyant. A low LFC, a large positive area (high CAPE) up to a high, cold equilibrium level and only a small negative area (small CIN) below the LFC show that, once something lifts the air, deep convection and thunderstorms are likely. Moist air near the surface (dew point close to temperature) and a steep environmental lapse rate favour this. A trigger such as afternoon heating, mountain slopes or convergence is still needed, and wind shear decides how organised and long-lived the storms are.""", issues=[GEN]),
 saq_new(7, T, """a) State the principle of a Doppler weather radar and what the reflectivity (dBZ) measures. (2 marks)
b) Using the relation Z = 200 R^1.6 (Z in mm6/m3, R in mm/h), find the rain rate for a reflectivity of 40 dBZ. (3 marks)""",
  [("a) Radar sends microwave pulses; the echo from raindrops gives position (delay time) and intensity (reflectivity); the frequency shift (Doppler effect) gives the radial velocity of the targets (1 mark)", 1),
   ("a) Reflectivity depends on the number and especially the size of the drops (about D^6); dBZ = 10 log10 Z (1 mark)", 1),
   ("b) Z = 10^(40/10) = 10 000 mm6/m3 (1 mark)", 1),
   ("b) R^1.6 = 10 000 / 200 = 50 (1 mark)", 1),
   ("b) R = 50^(1/1.6) = about 11.5 mm/h (1 mark)", 1)],
  """a) A weather radar sends short pulses of microwaves and receives the energy scattered back by raindrops, hail or snow. The time delay gives the distance, the antenna direction gives the bearing, and the strength of the echo is the reflectivity, which depends on the number of drops and strongly on their size (roughly the sixth power of diameter); it is expressed as dBZ = 10 log10 Z. A Doppler radar also measures the change in frequency of the echo, which gives the radial velocity of the rain towards or away from the radar, used to find wind and rotation in storms.
b) Z = 10^(40/10) = 10 000 mm6/m3. From Z = 200 R^1.6: R^1.6 = 10 000 / 200 = 50, so R = 50^(1/1.6) = 11.5 mm/h, a moderate to heavy rain. (The Z-R relation is empirical and differs between rain types and regions, so radar estimates are corrected with rain gauge data.)""", issues=["Z = 200 R^1.6 is the classical Marshall-Palmer relation, given in the question; standard radar meteorology."]),
 saq_new(8, T, """A heavy-rain warning was issued on 100 occasions of possible events at a forecast office in a season. The results were: warned and heavy rain occurred 42; warned but no heavy rain 18; no warning but heavy rain occurred 12; no warning and no heavy rain 128.
a) Calculate the probability of detection (POD), false alarm ratio (FAR) and critical success index (CSI). (3 marks)
b) Name one more verification measure and comment on the forecast quality. (2 marks)""",
  [("a) POD = hits/(hits + misses) = 42/54 = 0.78 (1 mark)", 1),
   ("a) FAR = false alarms/(hits + false alarms) = 18/60 = 0.30 (1 mark)", 1),
   ("a) CSI = 42/(42 + 18 + 12) = 0.58 (1 mark)", 1),
   ("b) Another measure, e.g. accuracy 170/200 = 0.85, frequency bias 60/54 = 1.11, false alarm rate, Heidke skill score (1 mark)", 1),
   ("b) Comment: most events were warned, 30 per cent of warnings false, slight over-forecasting; good but can be improved; note that accuracy alone is misleading for rare events (1 mark)", 1)],
  """Contingency table: hits a = 42, false alarms b = 18, misses c = 12, correct negatives d = 128 (total 200).
a) POD = a / (a + c) = 42 / 54 = 0.78. FAR = b / (a + b) = 18 / 60 = 0.30. CSI = a / (a + b + c) = 42 / 72 = 0.58.
b) Accuracy (proportion correct) = (a + d) / n = 170 / 200 = 0.85; frequency bias = (a + b) / (a + c) = 60 / 54 = 1.11, a slight over-forecasting of events. The forecasts catch about four of every five heavy-rain events and about 70 per cent of warnings are correct, which is good, but reducing false alarms keeps public trust. Accuracy alone can be misleading when events are rare, so POD, FAR and CSI are reported together.""", issues=["Standard categorical verification scores (WMO forecast verification practice); calculated in python3."]),
 saq_new(9, T, """A station at 2320 m above mean sea level records a station pressure of 770 hPa and a temperature of 10 C.
a) Explain why station pressure is reduced to mean sea level on weather charts. (2 marks)
b) Using p0 = p exp(g z / (R Tm)) with mean layer temperature Tm = T + 0.0065 z / 2 (T in kelvin; g = 9.81 m/s2; R = 287 J/kg/K), estimate the sea-level pressure. (3 marks)""",
  [("a) Station pressures at different altitudes cannot be compared or used to find pressure gradients and winds; reduction to a common level (MSL) removes the effect of height (2 marks)", 2),
   ("b) Tm = 283.15 + 0.0065 x 2320 / 2 = 290.7 K (1 mark)", 1),
   ("b) Exponent = 9.81 x 2320 / (287 x 290.7) = 0.2728 (1 mark)", 1),
   ("b) p0 = 770 x exp(0.2728) = about 1011 hPa (1 mark)", 1)],
  """a) Pressure falls rapidly with height, so station pressures at different heights are not comparable and would just show the station elevations. Reducing every reading to mean sea level gives a common reference so that horizontal pressure differences, which drive the wind, can be drawn as isobars on the synoptic chart.
b) Mean temperature of the imaginary air column: Tm = 283.15 + 0.0065 x 2320 / 2 = 290.7 K. The exponent g z / (R Tm) = 9.81 x 2320 / (287 x 290.7) = 0.2728. Sea-level pressure p0 = 770 x e^0.2728 = 1011 hPa. (At high stations the reduction is large and uncertain, so some services use other methods and the value should be treated with caution.)""", issues=["Hypsometric reduction is standard (WMO-No. 8 Part I ch. 3 describes reduction of pressure to MSL; not opened). Calculated in python3."]),
 saq_new(10, T, """Growing degree-days (GDD) are used in agrometeorology.
a) Define growing degree-days and state one use. (2 marks)
b) For a crop with base temperature 10 C, calculate the GDD accumulated over five days using GDD = ((Tmax + Tmin)/2) - 10 (negative values taken as zero). Daily Tmax (C): 18, 20, 22, 16, 24; Tmin (C): 6, 8, 11, 5, 12. (3 marks)""",
  [("a) Heat accumulated above a base temperature below which the crop does not grow; used to predict crop stages (flowering, maturity), pest emergence, choosing varieties/ sowing dates (2 marks)", 2),
   ("b) Daily GDD: 2.0, 4.0, 6.5, 0.5 (day 4 mean 10.5), 8.0 (2 marks)", 2),
   ("b) Total = 21.0 degree-days (1 mark)", 1)],
  """a) Growing degree-days measure the heat available for crop development: the daily mean temperature minus the base temperature, accumulated over days (zero when the mean is below the base). Because plants and insects need a fixed amount of heat to pass each stage, GDD is used to forecast flowering and harvest dates, plan sowing, choose suitable varieties for an altitude, and predict pest emergence.
b) Daily means: 12, 14, 16.5, 10.5, 18 C. GDD (base 10 C): 2.0, 4.0, 6.5, 0.5, 8.0. Total over five days = 21.0 degree-days.""", issues=[GEN]),
 saq_new(11, T, """The rational method Q = 0.278 C i A is used for small catchments.
a) State what each symbol means with its unit and two assumptions of the method. (3 marks)
b) Calculate the peak flow from a catchment of 12 km2 with C = 0.45 for a design rainfall intensity of 40 mm/h. (2 marks)""",
  [("a) Q = peak discharge (m3/s), C = runoff coefficient (0-1), i = rainfall intensity (mm/h) for duration equal to time of concentration, A = catchment area (km2); 0.278 is the unit constant (1 mark)", 1),
   ("a) Any two assumptions: rain uniform over catchment, duration equals time of concentration, C constant, return period of flow equals that of rain, suitable for small catchments (1 mark each; 2 marks for two)", 2),
   ("b) Q = 0.278 x 0.45 x 40 x 12 (1 mark)", 1),
   ("b) = about 60 m3/s (1 mark)", 1)],
  """a) Q is the peak discharge in m3/s; C is the dimensionless runoff coefficient (the fraction of rain that becomes direct runoff, higher for steep, bare or paved areas); i is the average rainfall intensity in mm/h over a duration equal to the time of concentration; A is the catchment area in km2; the constant 0.278 converts the units to m3/s. Assumptions: rainfall is uniform over the whole catchment and lasts at least as long as the time of concentration; C stays constant during the storm; the return period of the peak flow equals that of the rainfall; therefore it is only reliable for small catchments (a few tens of km2).
b) Q = 0.278 x 0.45 x 40 x 12 = 60.0 m3/s.""", issues=[GEN]),
 saq_new(12, T, """Three rain gauges A, B and C represent a catchment. The Thiessen polygons cover 30 per cent, 50 per cent and 20 per cent of the area and the storm rainfall at the gauges is 38 mm, 52 mm and 45 mm respectively.
a) Explain the Thiessen polygon method and one limitation. (2 marks)
b) Calculate the mean areal rainfall. (3 marks)""",
  [("a) Perpendicular bisectors of lines joining neighbouring gauges form polygons; each gauge is weighted by the area of its polygon (1 mark)", 1),
   ("a) Limitation: ignores orography/ rainfall variation within polygon; polygons change if a gauge is missing (1 mark)", 1),
   ("b) Weighted mean = (0.3 x 38 + 0.5 x 52 + 0.2 x 45) (2 marks)", 2),
   ("b) = 11.4 + 26.0 + 9.0 = 46.4 mm (1 mark)", 1)],
  """a) In the Thiessen method the gauge stations are joined by lines, the perpendicular bisectors of these lines are drawn and the polygons formed around each gauge are taken to be the area it represents. The average rainfall is the sum of each gauge's rainfall multiplied by its fractional area. It is better than a simple average for uneven gauge spacing, but it assumes rainfall changes abruptly at polygon edges and ignores the effect of mountains, so in steep country the isohyetal method is better.
b) Mean areal rainfall = 0.30 x 38 + 0.50 x 52 + 0.20 x 45 = 11.4 + 26.0 + 9.0 = 46.4 mm.""", issues=[GEN]),
 saq_new(13, T, """The annual rainfall at a station X is suspected to be inconsistent after the gauge was moved in 2008.
a) Explain how a double-mass curve is used to check and correct the record. (3 marks)
b) The slope of the curve before the change is 0.80 and after the change is 1.00. Find the correction factor and the corrected value of a recorded 900 mm for a year after the change. (2 marks)""",
  [("a) Plot cumulative rainfall of X against cumulative mean of a group of nearby consistent stations (1 mark)", 1),
   ("a) A straight line shows consistency; a change of slope shows a change in conditions (gauge move, exposure, instrument) (1 mark)", 1),
   ("a) Correct the changed part by the ratio of slopes (or adjust the earlier data to the present conditions) (1 mark)", 1),
   ("b) Correction factor = slope of the part to be corrected-to / slope of the part being corrected; to bring the later data to the earlier conditions: 0.80/1.00 = 0.80 (1 mark)", 1),
   ("b) Corrected value = 900 x 0.80 = 720 mm (1 mark)", 1)],
  """a) Cumulative annual rainfall of the doubtful station is plotted against the cumulative average rainfall of several neighbouring stations believed to be reliable. If the record is consistent the points fall on a straight line; a break in slope shows that something changed at the station (new site, new exposure, new instrument or observer). The data on one side of the break are then adjusted by the ratio of the slopes so that the whole record refers to the same conditions (usually the present ones).
b) To make the later data consistent with the earlier conditions, correction factor = earlier slope / later slope = 0.80 / 1.00 = 0.80, so the later 900 mm becomes 900 x 0.80 = 720 mm. (If the record is instead adjusted to present conditions, the earlier data are multiplied by 1.00 / 0.80 = 1.25. The choice depends on which site represents the true condition and is reported in the metadata.)""", issues=["Double-mass analysis is a standard method described in WMO-No. 168 and hydrology textbooks (not opened); calculated by hand."]),
 saq_new(14, T, """Stream discharge was measured by the velocity-area (mid-section) method. Verticals were at 2 m spacing across a 12 m wide channel; at each vertical the depth (m) and mean velocity (m/s) were: 2 m: 0.4, 0.35; 4 m: 0.9, 0.62; 6 m: 1.3, 0.80; 8 m: 1.1, 0.71; 10 m: 0.6, 0.30 (banks at 0 m and 12 m have zero depth).
a) Calculate the discharge. (3 marks)
b) State how the mean velocity is found in a shallow vertical with a current meter. (2 marks)""",
  [("a) Each vertical represents a strip of width 2 m (half the distance to the neighbours) (1 mark)", 1),
   ("a) Partial discharges 0.28, 1.116, 2.08, 1.562, 0.36 m3/s (1 mark)", 1),
   ("a) Total Q = 5.40 m3/s (1 mark)", 1),
   ("b) Measure at 0.6 of the depth from the surface, which is taken as the mean velocity (1 mark)", 1),
   ("b) Or average of readings at 0.2 and 0.8 depth for deeper verticals (1 mark)", 1)],
  """a) In the mid-section method each vertical represents a strip extending halfway to each neighbouring vertical (width 2 m here). Partial discharge q = width x depth x mean velocity: 2 x 0.4 x 0.35 = 0.280; 2 x 0.9 x 0.62 = 1.116; 2 x 1.3 x 0.80 = 2.080; 2 x 1.1 x 0.71 = 1.562; 2 x 0.6 x 0.30 = 0.360 m3/s. Total discharge Q = 5.40 m3/s.
b) In shallow water the current meter is held at 0.6 of the depth below the surface and the velocity there is taken as the mean for the vertical; in deeper water the average of the velocities at 0.2 and 0.8 of the depth is used (the two-point method). Each reading is taken for at least about 40-60 seconds.""", issues=[ISO748, "The 0.6-depth and two-point rules are standard hydrometry practice (ISO 1088 / ISO 748), confirmed only through search summaries."]),
]
Q += [
 saq_new(15, T, """A rating curve of the form Q = C (h - a)^b is used at a river gauging station.
a) What is a rating curve and why must it be updated regularly? (2 marks)
b) With a = 0.30 m, two gaugings gave Q = 20 m3/s at h = 1.30 m and Q = 64 m3/s at h = 2.30 m. Find b and C, and estimate the discharge at h = 3.30 m. (3 marks)""",
  [("a) Relationship between stage (water level) and discharge established from gaugings, used to convert continuous level records into discharge (1 mark)", 1),
   ("a) Channel bed/ section changes (scour, deposition, vegetation, floods) shift the curve, so periodic gaugings and checks are needed (1 mark)", 1),
   ("b) b = ln(64/20)/ln(2.0/1.0) = 1.68 (1 mark)", 1),
   ("b) C = 20 / (1.0)^1.68 = 20 (1 mark)", 1),
   ("b) Q(3.30) = 20 x (3.0)^1.68 = about 126 m3/s (1 mark)", 1)],
  """a) A rating curve is the relationship between river stage (water level) and discharge, obtained from gaugings (measurements of discharge at known stages). Because discharge is hard to measure continuously but stage is easy, the stage record is converted to discharge through the curve. The channel bed and banks change with scour, silting, vegetation growth and floods, so the curve shifts and must be checked with new gaugings, especially after floods, and extrapolation above the highest gauging must be treated cautiously.
b) (h - a) = 1.00 and 2.00 m. b = ln(64 / 20) / ln(2.00 / 1.00) = 1.163 / 0.693 = 1.68. C = 20 / 1.00^1.68 = 20. At h = 3.30 m, (h - a) = 3.00 m so Q = 20 x 3.00^1.68 = 126 m3/s (an extrapolation if 3.30 m is above the highest gauged level).""", issues=["Power-law rating curve is standard (WMO-No. 168 stage-discharge relationships; not opened); calculated in python3."]),
 saq_new(16, T, """a) Define the return period of a flood. (1 mark)
b) A bridge is designed for the 50-year flood and is expected to serve for 10 years. Calculate the probability that the design flood is equalled or exceeded at least once during these 10 years. (2 marks)
c) Name two methods of estimating design floods for a river with and without flow records. (2 marks)""",
  [("a) Average interval in years between floods equal to or larger than a given magnitude; T = 1/annual exceedance probability (1 mark)", 1),
   ("b) P = 1 - (1 - 1/50)^10 (1 mark)", 1),
   ("b) = 0.183, about 18 per cent (1 mark)", 1),
   ("c) With records: flood frequency analysis (Gumbel/ log-Pearson III/ GEV fitted to annual maxima) (1 mark)", 1),
   ("c) Without records: rational method, unit hydrograph/ SCS curve number, regional flood formulas/ regionalisation (1 mark)", 1)],
  """a) The return period (recurrence interval) T of a flood is the average number of years between floods that equal or exceed a given size; its reciprocal 1/T is the probability that the flood is equalled or exceeded in any one year (for T = 50, 2 per cent a year). It is not a guarantee that the flood comes only once in 50 years.
b) The probability of no such flood in one year is 1 - 1/50 = 0.98, and in 10 years 0.98^10 = 0.817. The chance of at least one exceedance is 1 - 0.817 = 0.183, about 18 per cent.
c) Where long records exist, annual maximum flows are fitted with a frequency distribution such as Gumbel, log-Pearson III or GEV and the T-year flood is read from the curve. For ungauged rivers, floods are estimated from rainfall using the rational method, the unit hydrograph or SCS curve-number method, or from regional flood-frequency relations transferred from similar gauged catchments.""", issues=[WMO168]),
 saq_new(17, T, """The Standardized Precipitation Index (SPI) is recommended by the World Meteorological Organization for drought monitoring.
a) Briefly explain how SPI is calculated and what the sign of the value shows. (3 marks)
b) State the meaning of SPI values of +1.2, -1.7 and -2.3, and one advantage of SPI. (2 marks)""",
  [("a) Rainfall totals for chosen period (1, 3, 6, 12 months) are fitted with a probability distribution (gamma) from a long record (at least 30 years) (1 mark)", 1),
   ("a) The cumulative probability is transformed to the standard normal variable (mean 0, SD 1), giving the SPI (1 mark)", 1),
   ("a) Negative = drier than normal, positive = wetter than normal (1 mark)", 1),
   ("b) +1.2 moderately wet; -1.7 severely dry; -2.3 extremely dry (1 mark)", 1),
   ("b) Advantage: needs only rainfall, flexible timescales, comparable across places and climates (1 mark)", 1)],
  """a) For a chosen time scale (for example 1, 3, 6 or 12 months) the total rainfall of every year in a long record (preferably 30 years or more) is fitted with a probability distribution, usually the gamma distribution. The cumulative probability of the observed total is then transformed to the standard normal distribution, so that SPI is the number of standard deviations the rainfall is from the median. A negative SPI means rainfall is below normal (drier) and a positive SPI means above normal (wetter).
b) The commonly used classes are: 1.0 to 1.49 moderately wet; 1.5 to 1.99 very wet; 2.0 or more extremely wet; and the same bands with negative signs for dryness. So +1.2 is moderately wet, -1.7 is severely (very) dry and -2.3 is extremely dry. SPI needs only rainfall data, can be calculated for different time scales to separate meteorological, agricultural and hydrological drought, and is comparable between wet and dry regions.""", issues=[SPI]),
 saq_new(18, T, """a) Distinguish between reference evapotranspiration (ETo) and crop evapotranspiration (ETc). (2 marks)
b) The ETo is 4.2 mm/day and the crop coefficient Kc of a potato crop at mid-season is 1.15. Calculate the daily crop water need and the volume needed per day for 2 hectares if the irrigation efficiency is 60 per cent. (3 marks)""",
  [("a) ETo: evapotranspiration of a well-watered reference grass surface computed from weather data (Penman-Monteith) (1 mark)", 1),
   ("a) ETc: water use of a specific crop under good conditions = Kc x ETo, Kc depends on crop and growth stage (1 mark)", 1),
   ("b) ETc = 1.15 x 4.2 = 4.83 mm/day (1 mark)", 1),
   ("b) Net volume = 4.83 mm x 20 000 m2 = 96.6 m3/day (1 mark)", 1),
   ("b) Gross = 96.6 / 0.60 = about 161 m3/day (1 mark)", 1)],
  """a) Reference evapotranspiration ETo is the evaporation plus transpiration from a hypothetical, well-watered short grass surface, calculated from temperature, humidity, wind and radiation using the FAO Penman-Monteith equation. Crop evapotranspiration ETc is the water use of a particular crop, found by multiplying ETo by a crop coefficient Kc that changes with the crop and its growth stage: ETc = Kc x ETo.
b) ETc = 1.15 x 4.2 = 4.83 mm/day. One mm over 1 hectare is 10 m3, so for 2 hectares the net need is 4.83 x 20 = 96.6 m3/day. With an irrigation efficiency of 60 per cent, the water to be applied is 96.6 / 0.60 = 161 m3/day (about 1.9 litres per second if applied continuously).""", issues=[FAO56]),
 saq_new(19, T, """A rainfall of 100 mm falls on a small catchment with SCS curve number CN = 75 (average antecedent moisture).
a) Calculate the potential maximum retention S and the initial abstraction Ia (take Ia = 0.2 S). (2 marks)
b) Calculate the direct runoff depth and comment on what changes if the catchment is urbanised. (3 marks)""",
  [("a) S = 25400/CN - 254 = 84.7 mm (1 mark)", 1),
   ("a) Ia = 0.2 x 84.7 = 16.9 mm (1 mark)", 1),
   ("b) Q = (P - Ia)^2/(P - Ia + S) = (83.1)^2/(83.1 + 84.7) = 41.1 mm (2 marks)", 2),
   ("b) Urbanisation raises CN (more impervious area), reducing S and Ia, so runoff and peak flows increase (1 mark)", 1)],
  """a) S = 25400 / CN - 254 = 25400 / 75 - 254 = 84.7 mm. The initial abstraction (interception, depression storage and early infiltration before runoff starts) is Ia = 0.2 S = 16.9 mm.
b) Direct runoff Q = (P - Ia)^2 / (P - Ia + S) = (100 - 16.9)^2 / (100 - 16.9 + 84.7) = 6905 / 167.8 = 41.1 mm, which is 41 per cent of the rainfall. If the catchment is urbanised, more surfaces become impervious, so CN rises, S and Ia fall, and a larger share of the same rain becomes runoff with a quicker, higher peak, increasing flash-flood risk.""", issues=[SCS]),
 saq_new(20, T, """The degree-day method is used to estimate glacier and snow melt: M = DDF x T+, where T+ is the positive mean daily air temperature.
a) Explain the method and name two of its limitations. (2 marks)
b) A glacier of area 2.5 km2 has a degree-day factor of 6 mm per C per day. On a day with mean temperature 4.5 C at the glacier, calculate the melt in mm of water equivalent and the average melt discharge in m3/s. (3 marks)""",
  [("a) Melt is proportional to the temperature above 0 C; DDF found from observation, differs for snow, ice, debris cover (1 mark)", 1),
   ("a) Limitations: ignores radiation, wind, albedo and slope effects; DDF varies with season and surface; needs temperature extrapolated with altitude (1 mark)", 1),
   ("b) M = 6 x 4.5 = 27 mm w.e. (1 mark)", 1),
   ("b) Volume = 0.027 m x 2.5 x 10^6 m2 = 67 500 m3 (1 mark)", 1),
   ("b) Discharge = 67 500 / 86 400 = 0.78 m3/s (1 mark)", 1)],
  """a) The temperature-index (degree-day) method assumes that melt is proportional to the sum of daily mean temperatures above 0 C, with the proportionality constant DDF (degree-day factor) found from field measurements; it differs for fresh snow, old snow, clean ice and debris-covered ice. It is simple because it needs only temperature, but it ignores solar radiation, albedo, wind and slope, the DDF varies with season and surface type, and station temperatures must be extrapolated to glacier altitude with a lapse rate.
b) Melt M = 6 x 4.5 = 27 mm water equivalent in the day. Volume = 0.027 m x 2.5 x 10^6 m2 = 67 500 m3. Mean discharge = 67 500 / 86 400 = 0.78 m3/s.""", issues=["Temperature-index (degree-day) melt model is a standard textbook method (e.g. Hock 2003 review); not opened. Calculated in python3."]),
 saq_new(21, T, """Groundwater feeds many springs in hill areas.
a) State Darcy's law and define each term. (2 marks)
b) An unconfined sandy aquifer has hydraulic conductivity K = 10 m/day, a hydraulic gradient of 0.02 and a flow cross-section 40 m wide and 8 m thick. Calculate the discharge in m3/day and in litres per second. (3 marks)""",
  [("a) Q = K i A: K hydraulic conductivity, i hydraulic gradient (dh/dl), A cross-sectional area normal to flow (1 mark)", 1),
   ("a) Valid for laminar flow in saturated porous medium; velocity is Darcy flux (1 mark)", 1),
   ("b) A = 40 x 8 = 320 m2; Q = 10 x 0.02 x 320 (1 mark)", 1),
   ("b) = 64 m3/day (1 mark)", 1),
   ("b) = 64 x 1000 / 86 400 = 0.74 L/s (1 mark)", 1)],
  """a) Darcy's law states that the flow through a porous medium is Q = K i A, where K is the hydraulic conductivity (m/day, a property of the soil or rock and the water), i is the hydraulic gradient (fall of water table per unit horizontal distance) and A is the cross-sectional area at right angles to the flow. It holds for slow, laminar flow in a saturated medium.
b) A = 40 x 8 = 320 m2. Q = 10 x 0.02 x 320 = 64 m3/day = 64 000 / 86 400 = 0.74 litres per second, a small flow typical of a spring or well in a hill area.""", issues=[GEN]),
 saq_new(22, T, """A run-of-river hydropower plant uses a flow of 45 m3/s under a net head of 120 m, with an overall efficiency of 88 per cent.
a) Calculate the power output in MW (P = rho g Q H efficiency, rho = 1000 kg/m3, g = 9.81 m/s2). (2 marks)
b) What is a flow duration curve and how is the design flow of such a plant chosen from it? (3 marks)""",
  [("a) P = 1000 x 9.81 x 45 x 120 x 0.88 (1 mark)", 1),
   ("a) = 46.6 MW (1 mark)", 1),
   ("b) Flow duration curve: plot of flow against the percentage of time it is equalled or exceeded, from daily/ monthly flows (1 mark)", 1),
   ("b) Design flow chosen at an exceedance level such as Q40 - Q30 balancing energy and cost; Q90-Q95 shows firm/ minimum flow, environmental flow deducted (1 mark)", 1),
   ("b) Shape shows catchment storage; steep curve = flashy; used to estimate energy and plant factor (1 mark)", 1)],
  """a) P = rho g Q H eta = 1000 x 9.81 x 45 x 120 x 0.88 = 46.6 x 10^6 W = 46.6 MW.
b) A flow duration curve plots river discharge against the percentage of time that the flow is equalled or exceeded, built from the ranked daily or monthly flows of a long record. For a run-of-river plant the design flow is chosen on this curve, commonly at a flow that is exceeded for a fairly large part of the year (for example the 30-40 per cent exceedance flow), after setting aside the environmental flow that must stay in the river: a higher design flow gives more energy but a larger, costlier plant that runs part-full for much of the year. The flow exceeded 90-95 per cent of the time shows the dependable (firm) flow in the dry season, and a steep curve shows a flashy catchment with little storage while a flat curve shows steady baseflow.""", issues=["Power formula and flow-duration-curve use are standard textbook content; calculated in python3."]),
 saq_new(23, T, """a) What is a climate normal and what is the current WMO standard reference period for climate normals? (2 marks)
b) The July rainfall normal at a station is 420 mm and the July rainfall in a given year is 301 mm. Calculate the anomaly in mm and as a percentage of the normal, and state why anomalies are used. (3 marks)""",
  [("a) Average of a climate element over a 30-year period; WMO standard normal period currently 1991-2020 (1961-1990 retained as the reference for long-term climate change assessment) (2 marks)", 2),
   ("b) Anomaly = 301 - 420 = -119 mm (1 mark)", 1),
   ("b) = -119/420 = -28.3 per cent (1 mark)", 1),
   ("b) Anomalies remove the station's mean climate so places and periods can be compared and used to monitor droughts and trends (1 mark)", 1)],
  """a) A climate normal is the average of a climate element (such as rainfall or temperature) over a standard period, usually 30 years, and is used as the baseline for describing what is usual at a place. WMO's current standard period for climate normals is 1991-2020, and 1961-1990 has been kept as the reference period for long-term climate change assessment.
b) Anomaly = 301 - 420 = -119 mm, which is -119 / 420 x 100 = -28.3 per cent of the normal (a deficit of about 28 per cent). Anomalies remove the differences in average climate between places so that wet and dry stations and seasons can be compared, and they are used for monitoring droughts, floods and climate change trends.""", issues=[NORM]),
 saq_new(24, T, """Carbon dioxide concentration rose from a pre-industrial value of about 280 ppm to 420 ppm.
a) Using the simplified expression for radiative forcing F = 5.35 ln(C / C0) W/m2, calculate the forcing from this increase. (2 marks)
b) Explain what radiative forcing means and why the relationship with concentration is logarithmic rather than linear. (3 marks)""",
  [("a) F = 5.35 x ln(420/280) = 5.35 x 0.405 (1 mark)", 1),
   ("a) = about 2.2 W/m2 (1 mark)", 1),
   ("b) Radiative forcing: change in net (downward minus upward) radiative flux at the tropopause caused by a change such as greenhouse gas concentration, in W/m2, positive warms (1 mark)", 1),
   ("b) CO2 absorption bands near saturation: the centre of the 15 micrometre band already absorbs almost all radiation, extra gas acts mainly in the band wings, so each additional ppm has less effect (2 marks)", 2)],
  """a) F = 5.35 x ln(420 / 280) = 5.35 x 0.405 = 2.2 W/m2.
b) Radiative forcing is the change in the net energy flux (incoming minus outgoing) at the top of the atmosphere or tropopause caused by a change in a factor such as greenhouse gas concentration, sunlight or aerosols; it is measured in W/m2 and a positive value tends to warm the planet. The effect of CO2 is logarithmic because the centre of its main absorption band (about 15 micrometres) already absorbs nearly all the infrared at that wavelength; additional CO2 mainly strengthens absorption in the weaker edges of the band, so each further increase adds less forcing than the previous one, and every doubling gives about the same forcing (roughly 3.7 W/m2 by this expression).""", issues=[MYHRE]),
 saq_new(25, T, """A satellite infrared image gives the temperature of the top of a convective cloud as -32 C. The surface air temperature is 25 C and the environmental lapse rate is 6.5 C per km.
a) Estimate the height of the cloud top. (2 marks)
b) Explain why infrared and visible satellite images are used together. (3 marks)""",
  [("a) Height = (25 - (-32)) / 6.5 (1 mark)", 1),
   ("a) = about 8.8 km (1 mark)", 1),
   ("b) Infrared senses emitted radiation, so cloud-top temperature (and height) is available day and night; colder = higher cloud (1 mark)", 1),
   ("b) Visible shows reflected sunlight, giving cloud texture, thickness and small features at higher resolution but only in daytime (1 mark)", 1),
   ("b) Together they identify cloud types (thick high cloud, thin cirrus, low stratus/ fog) and storm intensity (1 mark)", 1)],
  """a) Temperature difference between surface and cloud top = 25 - (-32) = 57 C. Height = 57 / 6.5 = 8.8 km. (This assumes the cloud top is at the environmental temperature at that height; thin cirrus and overshooting tops cause errors.)
b) Infrared channels measure the heat radiation emitted by the cloud top, so they work day and night and show how cold, and therefore how high, the cloud is: the colder the top, the deeper and more intense a convective cloud. Visible channels show sunlight reflected by clouds, giving finer detail of shape, texture and thickness, but only in daylight. Using both lets forecasters tell thick high clouds from thin cirrus and low stratus or fog and judge storm development.""", issues=["Standard remote-sensing exercise using the lapse rate given in the question; calculated in python3."]),
 saq_new(26, T, """a) List four basic quality control checks applied to daily climate data before they are archived. (2 marks)
b) Explain what is meant by homogeneity of a climate record and give two causes of inhomogeneity. (3 marks)""",
  [("a) Any four: format/ completeness check, range (limit) check, step/ internal consistency check (e.g. Tmax >= Tmin), persistence (flat-line) check, spatial comparison with neighbours, comparison with climatology (0.5 mark each)", 2),
   ("b) A homogeneous series shows variations caused only by weather and climate, not by non-climatic changes (1 mark)", 1),
   ("b) Any two causes: station relocation, change of instrument or screen, change of observation time/ method, change in surroundings (urbanisation, trees), calibration drift (1 mark each)", 2)],
  """a) Typical checks are: (1) completeness and format checks (missing or wrongly coded values); (2) range checks against physically possible and climatological limits; (3) internal consistency checks, for example maximum temperature must not be lower than minimum temperature and rainfall must not be reported on a dry-weather day; (4) persistence or step checks to find stuck sensors or sudden unrealistic jumps; (5) spatial checks comparing a station with its neighbours. Suspect values are flagged, checked against the original records and corrected or marked as missing.
b) A climate record is homogeneous when its changes over time are caused only by weather and climate. Inhomogeneities come from non-climatic changes such as moving the station, changing the instrument or screen, changing the observation time or method, changes in the surroundings (new buildings, tree growth, urbanisation) or sensor drift. They are detected by comparing with neighbouring stations (for example double-mass or statistical tests) and the data are adjusted, with the station history (metadata) recorded.""", issues=["Quality-control and homogeneity practice follows WMO Guidelines on Climate Metadata/ Data Management (WMO-No. 1186/1203 family); described from general practice, not opened."]),
 saq_new(27, T, """Automatic weather stations (AWS) are being installed at remote sites.
a) State two advantages and two limitations of AWS compared with manual stations. (2 marks)
b) Describe the main components of an AWS and two maintenance activities needed to keep its data reliable. (3 marks)""",
  [("a) Advantages (any two): continuous high-frequency data, remote locations, no observer needed, fast transmission for warnings (0.5 each)", 1),
   ("a) Limitations (any two): cost, power and communication failure, calibration drift, no observation of cloud/ visibility/ present weather unless sensors added, theft/ lightning damage (0.5 each)", 1),
   ("b) Components: sensors (temperature, humidity, wind, rain, pressure, radiation), data logger, power (solar panel and battery), communication (GSM/ satellite/ radio), mast/ enclosure (1.5 marks)", 1.5),
   ("b) Maintenance: regular site visits, cleaning sensors/ rain gauge funnel, periodic calibration and comparison with reference, battery and solar checks, vegetation clearing, data checks (1.5 marks)", 1.5)],
  """a) Advantages: an AWS records continuously (minute or hourly data) day and night, works at remote and high sites where no observer lives, and can send data at once for warnings and forecasts. Limitations: high purchase and maintenance cost, dependence on power and mobile or satellite links, sensor drift and failure (blocked rain gauge, frozen wind sensors) that may go unnoticed, vulnerability to lightning and vandalism, and no direct observation of cloud, visibility or present weather unless extra sensors are fitted.
b) Components: sensors for air temperature, humidity, wind speed and direction, rainfall, pressure and often radiation; a data logger; a solar panel with battery; a communication unit (GSM, radio or satellite); and a mast and shelter or radiation shield. Maintenance: regular visits to clean sensors and rain gauge funnels, clear vegetation, check solar charging and batteries, calibrate or compare sensors against reference instruments at fixed intervals, and check the received data for flat lines and gaps so faults are repaired quickly.""", issues=["Based on general WMO-No. 8 guidance on automatic weather stations (not opened)."]),
 saq_new(28, T, """A rainfall-runoff model is calibrated for a river basin.
a) Distinguish calibration from validation of a hydrological model. (2 marks)
b) The Nash-Sutcliffe efficiency is NSE = 1 - sum (Qobs - Qsim)^2 / sum (Qobs - mean Qobs)^2. For observed flows 10, 25, 60, 40, 20 and simulated flows 12, 22, 55, 45, 18 m3/s, calculate NSE and comment. (3 marks)""",
  [("a) Calibration: adjusting parameters so simulated flows match observed flows in one period; validation: testing the calibrated model unchanged on an independent period (2 marks)", 2),
   ("b) Mean observed = 31; sum of squared errors = 4+9+25+25+4 = 67; sum of squared deviations = 441+36+841+81+121 = 1520 (1 mark)", 1),
   ("b) NSE = 1 - 67/1520 = 0.956 (1 mark)", 1),
   ("b) Comment: very good fit (NSE close to 1); other measures such as peak error and bias should also be checked (1 mark)", 1)],
  """a) Calibration means adjusting the model parameters (by trial and error or an optimisation routine) until the simulated hydrograph matches the observed one for a chosen period. Validation tests the calibrated model, with parameters unchanged, on a different independent period to show that it can predict flows it has not been fitted to.
b) Mean observed flow = (10 + 25 + 60 + 40 + 20) / 5 = 31 m3/s. Sum of squared errors = 2^2 + 3^2 + 5^2 + 5^2 + 2^2 = 67. Sum of squared deviations from the mean = 21^2 + 6^2 + 29^2 + 9^2 + 11^2 = 1520. NSE = 1 - 67 / 1520 = 0.956. An NSE of 1 is a perfect fit, 0 means the model is no better than the mean flow, and negative values are worse; 0.96 is a very good fit, although a longer record and other measures (bias, peak flow error) should also be checked.""", issues=["NSE definition from Nash and Sutcliffe 1970 (standard hydrology measure, not re-fetched); calculated in python3."]),
]
assert len(Q) == 28, len(Q)
# ---------------------------------------------------------------- case studies (50 marks each)
def it(q, m, kp, mod): return (q, m, kp, mod)

C1 = """CASE STUDY 1: Flash flood risk in a small mountain catchment
A fictional town, Tashigang Nang, lies at the outlet of a steep 18 km2 stream catchment in a monsoon-affected mountain district. A flash flood in the previous monsoon damaged a footbridge and several shops. The town wants a design flood for rebuilding the bridge and a simple warning system.
Available information: the main channel is 7.5 km long with an average slope of 0.08; runoff coefficient C = 0.55 for monsoon storms; the design storm intensity for the time of concentration is 45 mm/h. A nearby gauged river of similar character gives 30 years of annual maximum peak flows with a mean of 85 m3/s and a standard deviation of 30 m3/s; for the Gumbel distribution the frequency factor is K = -(sqrt(6)/pi) [0.5772 + ln(ln(T/(T-1)))]."""
Q += case_new(GROUP_TAG, 1, T, C1, items=[
 it("Using the Gumbel method with the given mean and standard deviation, calculate the 10-year and 100-year peak flows (Q = mean + K x standard deviation) and state which return period you would recommend for the bridge, with reasons.", 15,
  [("K for T = 10 is 1.305 and for T = 100 is 3.137 (4 marks)", 4),
   ("Q10 = 85 + 1.305 x 30 = 124 m3/s; Q100 = 85 + 3.137 x 30 = 179 m3/s (4 marks)", 4),
   ("Recommendation with reasons: bridge of public importance, consequences of failure, design life, cost, commonly 50-100 years for bridges with a freeboard check; sensitivity of flood to climate change (5 marks)", 5),
   ("Remark on limits: only 30 years of data on another catchment, estimates for high T uncertain, Gumbel assumption (2 marks)", 2)],
  """Frequency factors: K10 = -(sqrt(6)/pi) [0.5772 + ln(ln(10/9))] = -0.7797 x [0.5772 - 2.2504] = 1.305. K100 = -0.7797 x [0.5772 + ln(ln(100/99))] = -0.7797 x [0.5772 - 4.6001] = 3.137.
Peak flows: Q10 = 85 + 1.305 x 30 = 124 m3/s. Q100 = 85 + 3.137 x 30 = 179 m3/s.
Recommendation: a road or footbridge that serves the whole town and may carry people during floods should be designed for a rare flood, for example the 50- to 100-year flood (about 163 to 179 m3/s), and its waterway checked against a higher flood with a freeboard, because the cost of failure (lives, access, repair) is far larger than the extra cost of a higher design. The life of the structure (50 years or more) and the likely increase of extreme rain with climate change also favour a larger return period.
Limits: the estimates come from a different catchment and only 30 years of data, so values for 100 years are an extrapolation with wide uncertainty; the site should be checked with a local catchment model and flood marks left by the previous event."""),
 it("Calculate the time of concentration using the Kirpich formula tc = 0.0195 L^0.77 S^-0.385 (tc in minutes, L in metres, S dimensionless) and then estimate the peak flow with the rational method for the design storm. Compare it with the Gumbel result and comment.", 15,
  [("tc = 0.0195 x 7500^0.77 x 0.08^-0.385 = about 50 minutes (5 marks)", 5),
   ("Q = 0.278 x 0.55 x 45 x 18 = about 124 m3/s (4 marks)", 4),
   ("Comparison: close to the 10-year Gumbel flood, so the design storm is about a 10-year event; to get a 100-year flood higher intensity and C needed (3 marks)", 3),
   ("Comment: rational method suitable for a small catchment, intensity must be taken for duration = tc, C increases for wet antecedent conditions; two methods give a check (3 marks)", 3)],
  """Time of concentration: tc = 0.0195 x 7500^0.77 x 0.08^-0.385. 7500^0.77 = e^(0.77 x 8.9227) = e^6.870 = 963, and 0.08^-0.385 = e^(0.385 x 2.5257) = e^0.9724 = 2.64, so tc = 0.0195 x 963 x 2.64 = 49.7, about 50 minutes.
Rational method: Q = 0.278 C i A = 0.278 x 0.55 x 45 x 18 = 123.8, about 124 m3/s.
Comparison: the rational flood (124 m3/s) is almost the same as the 10-year Gumbel flood (124 m3/s), so the storm intensity of 45 mm/h over 50 minutes is roughly a 10-year design storm. For a 100-year flood the design intensity would be higher (for example 60 mm/h would give 165 m3/s) and a higher runoff coefficient might be used when the soil is already wet.
Comment: the rational method is acceptable for a small catchment like this, provided that the intensity is taken for a duration equal to tc, but it gives only the peak and no hydrograph; using two independent methods gives a useful cross-check."""
  ),
 it("Design a simple flash flood warning system for the town. Include the observations needed, how warning thresholds are set, how much warning time is possible, how the warning is communicated, and how the community should respond.", 20,
  [("Observations: rain gauges and radar/ nowcast in the upper catchment, river level sensor upstream with telemetry, observers and community volunteers; backup power (5 marks)", 5),
   ("Thresholds: rainfall intensity/ accumulation and river-level thresholds (alert, warning, danger) set from the flood record and the rational/ rating analysis; review after each event (4 marks)", 4),
   ("Warning time: response time is about tc = 50 min, so lead time is short; upstream sensors and rainfall-based triggers can give 30-60 minutes; limits of flash floods explained (4 marks)", 4),
   ("Communication: SMS/ phone tree, siren, loudspeaker, local-language messages, roles of the district disaster committee, fail-safe backup (4 marks)", 4),
   ("Community response: evacuation routes and safe points, drills, awareness, keep away from channels, signage and post-event review (3 marks)", 3)],
  """Observations: install tipping-bucket rain gauges in the upper catchment and a river-level sensor (pressure or radar type) 2-3 km upstream of the town, both with data telemetry by mobile or radio and solar power with a battery. Use the national weather radar or forecasts for nowcasting, and train local volunteers to report rain and river conditions.
Thresholds: use the flood analysis to define stages: for example an alert when a rain gauge shows more than about 20 mm in an hour, a warning at 35-45 mm/h or when the river level reaches the level for about 60 m3/s, and a danger level at the level for about 120 m3/s (the 10-year flood). The thresholds are checked after each event and adjusted for wet or dry soil.
Warning time: since the time of concentration is about 50 minutes, the flood reaches the town within an hour of heavy rain; the useful lead time is therefore 30 to 60 minutes if the warning is triggered by rainfall in the upper catchment and the upstream level sensor, and much less if only the town's own rain is used. This short time is why the system must be automatic and simple.
Communication: automatic SMS alerts to the district disaster focal persons and gewog officials, sirens or loudspeakers in the town, a phone tree to shopkeepers, messages in the local language with clear instructions, and a backup channel if mobile networks fail.
Community response: mark safe assembly points on high ground and evacuation routes away from the channel, hold drills before the monsoon, teach people never to cross or shelter near flooding streams, keep a list of vulnerable households, and review every event so the system improves."""),
])

C2 = """CASE STUDY 2: Reservoir inflow and energy planning for a small hydropower plant
A fictional run-of-river hydropower project is planned on a mountain river. It will have a net head of 150 m and an overall efficiency of 88 per cent. The long-term mean monthly flows (m3/s) at the intake are:
January 18, February 15, March 14, April 17, May 28, June 60, July 110, August 125, September 95, October 55, November 32, December 22.
The design flow is proposed to be 60 m3/s; flows above this pass the intake unused, and no environmental flow is deducted for this exercise."""
Q += case_new(GROUP_TAG, 2, T, C2, items=[
 it("Calculate the mean annual flow and the annual runoff volume (use the number of days in each month for a non-leap year), and explain the importance of this information in project planning.", 10,
  [("Mean annual flow = sum of monthly flows 591 / 12 = 49.3 m3/s (3 marks)", 3),
   ("Annual volume = sum of flow x days x 86 400 = about 1561 million m3 (4 marks)", 4),
   ("Importance: indicates water availability, size of project, energy potential, comparison with other projects, planning storage or run-of-river; monsoon dominance shown (3 marks)", 3)],
  """Mean annual flow = (18 + 15 + 14 + 17 + 28 + 60 + 110 + 125 + 95 + 55 + 32 + 22) / 12 = 591 / 12 = 49.3 m3/s.
Annual volume = the sum of (monthly flow x days x 86 400 s): about 1561 million m3 (1.56 km3); the simple product 49.25 x 365 x 86 400 = 1553 million m3 is slightly smaller because the monthly flows are unequally weighted by the length of each month.
Importance: the mean flow and volume show how much water the river can supply and give the first estimate of energy potential and plant size. The data show strong seasonality, because June to September carries most of the water and the dry months are only 14-18 m3/s, so a run-of-river plant will produce much less energy in winter, which has to be considered in the power purchase and operation plan."""),
 it("Rank the monthly flows to prepare a flow duration curve (use exceedance probability P = m/(n + 1)). Read the flow exceeded about 50 per cent and 92 per cent of the time, and calculate the firm (dependable) power from the 92 per cent flow.", 15,
  [("Flows ranked: 125, 110, 95, 60, 55, 32, 28, 22, 18, 17, 15, 14 with P = m/13 (4 marks)", 4),
   ("Flow exceeded about 50 per cent is about 30 m3/s (between 32 at 46 per cent and 28 at 54 per cent) (3 marks)", 3),
   ("Flow exceeded about 92 per cent = 14 m3/s (rank 12 of 12) (3 marks)", 3),
   ("Firm power = 9.81 x 14 x 150 x 0.88 / 1000 = 18.1 MW (5 marks)", 5)],
  """Ranked monthly flows with exceedance probabilities P = m / 13: 125 (7.7 per cent), 110 (15.4), 95 (23.1), 60 (30.8), 55 (38.5), 32 (46.2), 28 (53.8), 22 (61.5), 18 (69.2), 17 (76.9), 15 (84.6), 14 (92.3 per cent). Plotting flow against exceedance probability gives the flow duration curve.
Reading the curve: at 50 per cent the flow lies between 32 m3/s (46 per cent) and 28 m3/s (54 per cent), so the median flow is about 30 m3/s, well below the mean flow of 49 m3/s because the monsoon months make the distribution skewed. The 92 per cent flow is 14 m3/s (the lowest month, March).
Firm power = rho g Q H eta = 9.81 x 14 x 150 x 0.88 / 1000 = 18.1 MW; this is the capacity that can be relied on in almost every month."""),
 it("Calculate the annual energy generated by a plant with a design flow of 60 m3/s (energy = 9.81 x Q x H x efficiency x hours, flows above 60 m3/s capped), the installed capacity and the plant factor. Discuss two uses of hydrological forecasting in operating the plant.", 25,
  [("Installed capacity = 9.81 x 60 x 150 x 0.88 / 1000 = 77.7 MW (5 marks)", 5),
   ("Annual energy about 418 GWh (monthly energies computed with the cap of 60 m3/s) (8 marks)", 8),
   ("Plant factor = 418 / (77.7 x 8.76) = about 61 per cent, with comment on seasonal shortfall (4 marks)", 4),
   ("Two uses of forecasting: short-range inflow forecasts to schedule generation, flood warnings for gate/ intake protection; seasonal outlook for dry-season planning, maintenance scheduling in monsoon; sediment (4 marks)", 4),
   ("Another point: climate change/ glacier melt effects on flows and need for long-term hydromet monitoring (4 marks)", 4)],
  """Installed capacity: P = 9.81 x 60 x 150 x 0.88 / 1000 = 77.7 MW.
Annual energy: for each month the usable flow is the lesser of the flow and 60 m3/s, and the energy is 9.81 x Q x 150 x 0.88 x hours. Flows above 60 m3/s (July, August, September) are capped at 60. Summing the twelve months gives about 418 GWh a year (June to October give 53 to 58 GWh each, while January to April give only 13 to 17 GWh each).
Plant factor = annual energy / (capacity x 8760 h) = 418 / (77.7 x 8.76) = 418 / 680.6 = 0.61, i.e. about 61 per cent. The plant runs at or near full capacity for only four or five monsoon months, and in the dry season it produces only a fraction of its capacity, so the average output is well below the installed power.
Uses of hydrological forecasting: (1) short-range rainfall and inflow forecasts and river-level warnings let the operators plan generation, open the sluice and flushing gates before floods, protect the intake from boulders and sediment and decide when to stop or restart the plant; (2) seasonal outlooks for monsoon rainfall and dry-season flow help to plan maintenance in the high-flow season, energy trading and dry-season supply. Long-term monitoring of rainfall, snow and glacier melt is also needed because climate change can change the seasonal pattern of flows and the sediment load."""),
])
C3 = """CASE STUDY 3: A glacial lake above a mountain village
A fictional moraine-dammed glacial lake, Lake Dungkar, lies at 4900 m above a village 40 km downstream. In recent years the glacier tongue feeding the lake has retreated and the lake area has grown from 0.4 km2 to 0.8 km2. The local government has asked a hydrology and meteorology team to assess the hazard and suggest monitoring and warning measures. Assume that a flood wave from a breach would travel at an average speed of 4 m/s."""
Q += case_new(GROUP_TAG, 3, T, C3, items=[
 it("Explain what a glacial lake outburst flood (GLOF) is, the factors that make Lake Dungkar dangerous, and the possible triggers of an outburst.", 15,
  [("GLOF: sudden release of water from a glacial/ moraine-dammed lake, producing a flood wave with debris and high peak discharge far downstream (4 marks)", 4),
   ("Hazard factors: rapidly growing lake area/ volume, retreating glacier, steep moraine dam with ice core, large downstream exposure, poor access (5 marks)", 5),
   ("Triggers: ice or rock avalanche or landslide into the lake, heavy rainfall or rapid melt, dam piping/ seepage, melting of ice core, earthquake (4 marks)", 4),
   ("Climate link: warming increases melt and lake growth (2 marks)", 2)],
  """A glacial lake outburst flood is the sudden release of a large volume of water from a lake dammed by a glacier or a moraine. The flood wave can carry boulders and sediment and destroys bridges, fields, houses and hydropower works far downstream.
Lake Dungkar is dangerous because its area has doubled, so the stored volume is rising; the glacier above it is retreating and feeding more melt water into it; moraine dams are made of loose material, often with a buried ice core, and are steep and unstable; and a village lies in the valley below, so many people are exposed. The remote location makes it hard to inspect or reinforce.
Possible triggers: an ice or rock avalanche or a landslide from the surrounding slopes falling into the lake and making a displacement wave that overtops the dam; very heavy rain or fast snow and ice melt that raises the lake level; piping (internal erosion) or slow failure of the dam as its buried ice melts; and an earthquake. Rising temperatures speed up the melt and lake growth, so the hazard is likely to increase."""),
 it("The lake lies 40 km from the village. Calculate the travel time of the flood wave at 4 m/s, comment on the warning time available, and explain why the warning time is shorter for villages nearer the lake.", 10,
  [("Time = 40 000 / 4 = 10 000 s = 2.8 hours (4 marks)", 4),
   ("Comment: some hours of warning if the breach is detected immediately; depends on detection and communication speed; decision to evacuate has to be quick (3 marks)", 3),
   ("Nearer villages: shorter distance gives less time, steeper channel gives higher speed, so only automatic alarms and pre-planned evacuation will work (3 marks)", 3)],
  """Travel time = distance / speed = 40 000 m / 4 m/s = 10 000 s = 2.8 hours (about 2 hours 47 minutes).
Comment: this gives the village nearly three hours from the moment of breach, which is enough to evacuate if the breach is detected at once and the warning reaches people quickly. The time is lost if detection is slow, if the message does not go through, or if people hesitate; so the warning chain must work in minutes. Speeds are uncertain: in steep channels the flood front can move faster than 4 m/s (and the peak can be attenuated downstream).
Villages closer to the lake have a shorter distance and steeper channel, so they may have only minutes; for them a loud automatic siren triggered by water-level or seismic sensors and pre-agreed evacuation routes to high ground are essential, as there is no time for people to wait for instructions from the district office."""),
 it("Suggest a monitoring and early warning system for the lake, including hydro-meteorological, glacier and lake measurements, how alarms would be triggered and communicated, and long-term risk reduction measures. (Use also the degree-day idea: with a degree-day factor of 6 mm/C/day and a mean temperature of 4.5 C, estimate the melt depth in one day on the glacier.)", 25,
  [("Monitoring: automatic weather station at the lake (temperature, rain, wind, radiation), lake-level sensor and camera, glacier/ lake area by satellite, moraine movement (GNSS/ survey), seismic/ avalanche detection (7 marks)", 7),
   ("Downstream: river-level/ flood sensors at one or more downstream points with telemetry, sirens in the villages (4 marks)", 4),
   ("Alarm logic: thresholds on lake level, rate of rise, downstream level; automatic siren; SMS to authorities; backup communication; operations 24 h (4 marks)", 4),
   ("Degree-day melt: M = 6 x 4.5 = 27 mm per day (3 marks)", 3),
   ("Risk reduction: controlled lowering (siphons, channel), hazard mapping and zoning, community drills, awareness, restrictions on settlement in the flood path, continued research (7 marks)", 7)],
  """Monitoring: install an automatic weather station at the lake (temperature, rainfall, wind, radiation) to follow melt and storms; a pressure or radar water-level sensor and a time-lapse camera at the lake; periodic satellite images and drone surveys to map lake area, glacier retreat and dam changes; GNSS or survey marks on the moraine to detect movement; and, if possible, seismic or infrasound sensors to detect avalanches and the start of a flood. Downstream, place river-level sensors at one or two points (for example 5 km and 20 km from the lake) so that a flood can be detected even if the lake sensor fails.
Alarm logic and communication: set thresholds for the lake level, for its rate of rise in an hour and for the downstream river level. When two sensors agree, the system sounds sirens in the villages automatically and sends SMS and radio alerts to the district disaster committee. Data are sent by satellite or radio as well as mobile networks, with solar power and battery backup, and the system is tested monthly.
Degree-day melt: with a degree-day factor of 6 mm/C/day, M = 6 x 4.5 = 27 mm of water per day; over a glacier of a few square kilometres this adds tens of thousands of cubic metres a day to the lake in warm spells.
Risk reduction: reduce the lake level with siphons or a controlled outlet channel where practical; map the flood path and keep houses and critical facilities out of the hazard zone; prepare and practise evacuation plans with the villages; teach people the siren signals; and continue monitoring and research as climate changes the hazard."""),
])

C4 = """CASE STUDY 4: A dry winter in a valley
A fictional valley in the inner hills depends on springs and a small canal for drinking water and for irrigating winter wheat and vegetables. The December-to-March rainfall (mm) at the valley's climate station for the last ten winters was: 210, 180, 150, 260, 190, 170, 230, 200, 160 and (the present winter) 95. Farmers report that springs are drying and the canal supplies only half of its usual flow. The district asks the meteorological service for an assessment and advice."""
Q += case_new(GROUP_TAG, 4, T, C4, items=[
 it("Calculate the mean and standard deviation of the nine previous winters and the standardised anomaly (z-score) of the present winter. Interpret the result and state why a proper SPI needs a longer record.", 15,
  [("Mean of the nine previous winters = 194 mm (3 marks)", 3),
   ("Sample standard deviation = about 35 mm (3 marks)", 3),
   ("z = (95 - 194)/35 = about -2.8 (3 marks)", 3),
   ("Interpretation: extremely dry (below -2), a very rare event, about 1 in 200 or less if normal distribution; deficit about 51 per cent (3 marks)", 3),
   ("SPI needs at least 30 years and a fitted gamma distribution; 9-10 years too short, so this value is only an indication (3 marks)", 3)],
  """Previous nine winters: 210, 180, 150, 260, 190, 170, 230, 200 and 160 mm. Mean = 1750 / 9 = 194 mm. Sample standard deviation = 35 mm. The present winter (95 mm) has z = (95 - 194) / 35 = -2.8, and the rainfall is 99 mm or about 51 per cent below the mean.
Interpretation: a z-score below -2 means extremely dry; on a normal curve a value of -2.8 would occur well under once in a hundred winters, so this is an exceptional dry winter. The Standardized Precipitation Index follows the same idea but is computed from the fitted probability distribution (gamma) of a long record, preferably 30 years or more, so a result from nine winters is only a rough indication and could change greatly with a longer record."""),
 it("Explain the difference between meteorological, agricultural and hydrological drought and describe the likely impacts of this dry winter in the valley.", 15,
  [("Meteorological drought: prolonged period of rainfall deficit; agricultural: soil moisture too low for crops; hydrological: low streamflow, springs, reservoirs and groundwater (6 marks)", 6),
   ("Impacts: spring and canal flows drop, domestic water shortages (women and children walk further), crop stress/ failure, livestock fodder and water, forest fire risk in dry winter, hydropower output (6 marks)", 6),
   ("Lag and spread: hydrological impacts lag behind rainfall deficit and last longer (3 marks)", 3)],
  """Meteorological drought is a period of unusually low rainfall compared with normal. Agricultural drought occurs when the soil moisture is too low for crops to grow normally, which depends on rainfall, temperature and crop stage. Hydrological drought is a shortage of surface water and groundwater: low river and spring flow and low storage in reservoirs and aquifers; it appears later than the rainfall deficit and lasts longer.
In the valley, the dry winter reduces recharge, so springs dry up and the canal carries half its flow; households have a drinking-water shortage and spend more time collecting water; irrigated wheat and vegetables suffer water stress and lower yields; livestock lack water and fodder; dry vegetation increases the danger of forest fires; and small hydropower plants produce less. The effects can continue into spring and summer until the monsoon recharges the springs."""),
 it("Suggest how the meteorological service and the district can respond: a monitoring and communication system, advisories to farmers, and short- and long-term measures to reduce drought risk.", 20,
  [("Monitoring: rainfall, temperature, soil moisture, spring discharge, SPI/ outlooks, regular drought bulletin to the district (5 marks)", 5),
   ("Advisories: delay sowing or select drought-tolerant crops, mulching, irrigate at critical stages, rotational canal use, protect nurseries, fodder storage, fire watch (5 marks)", 5),
   ("Short-term measures: water rationing/ rotation, tanker or pipe supply, priority for drinking water, repair of leaks (4 marks)", 4),
   ("Long-term: spring-shed protection and recharge (ponds, trenches), rainwater harvesting, storage tanks, efficient irrigation (drip), climate-smart varieties, forest conservation, drought plan, seasonal forecasts (6 marks)", 6)],
  """Monitoring and communication: the meteorological service should keep a record of monthly rainfall and temperature, publish a regular drought bulletin that includes SPI or other indices, use seasonal outlooks to say whether the dry spell is likely to continue, and work with the district to measure spring discharge and canal flow so that the extent of the shortage is known. Information must reach farmers through the gewog office, SMS, radio and extension officers.
Advisories: advise farmers to irrigate only at the critical growth stages, to use mulching to reduce evaporation, to choose drought-tolerant crops and varieties, to delay or reduce sowing of water-demanding crops, to protect nurseries and to store fodder; warn about forest fire danger and ban open burning.
Short-term measures: give priority to drinking water, organise rotation of canal water between users, repair leaking channels and pipes, and supply water by tanker or temporary pipelines where springs have failed.
Long-term measures: protect and recharge spring catchments (planting, recharge trenches and ponds), build storage tanks and rainwater harvesting, introduce drip and sprinkler irrigation, keep forests healthy, diversify crops, prepare a district drought plan with triggers (for example SPI below -1) and use seasonal forecasts for planning."""),
])

C5 = """CASE STUDY 5: Planning a rain gauge network
A fictional river basin of 600 km2 in hilly terrain has six rain gauges, all in the valley floor near the main road. The basin is to be used for a hydropower project, and designers need reliable areal rainfall. From the existing records the coefficient of variation of the mean rainfall of the existing gauges is 30 per cent; a mean error of 10 per cent in the estimated areal rainfall is wanted."""
Q += case_new(GROUP_TAG, 5, T, C5, items=[
 it("Use the formula N = (Cv / epsilon)^2 to find the optimum number of gauges, and compare the existing density with the WMO guideline range of 100 to 250 km2 per gauge for mountainous areas. How many new gauges are needed?", 15,
  [("N = (30/10)^2 = 9 gauges (4 marks)", 4),
   ("Existing density = 600/6 = 100 km2 per gauge, at the dense end of the WMO range (min requirement satisfied) (4 marks)", 4),
   ("Additional gauges = 9 - 6 = 3 (3 marks)", 3),
   ("Comment: network is clustered in the valley, altitude representation poor, so number alone is not enough; WMO values are minimum guidelines (4 marks)", 4)],
  """Optimum number N = (Cv / epsilon)^2 = (30 / 10)^2 = 9 gauges for a 10 per cent error in the mean rainfall.
The existing network has 600 / 6 = 100 km2 per gauge. A WMO guide value for mountainous regions is about one gauge per 100 to 250 km2, so the number of gauges already meets the minimum guideline; but the statistical formula needs 9 gauges, so 3 more gauges should be added (9 - 6 = 3), giving about 67 km2 per gauge.
Comment: the number alone does not make a good network, because all six gauges are on the valley floor and rainfall in the mountains increases with altitude; the new gauges must be placed on slopes and ridges so that the whole altitude range is covered, otherwise areal rainfall will be underestimated.""", ),
 it("State the criteria for choosing the sites of the three new gauges and for exposing a gauge correctly.", 15,
  [("Site selection: spread over altitude and aspect, windward/ leeward slopes, representative of the basin, near the headwaters/ high rainfall zones (5 marks)", 5),
   ("Practical: access for observers/ maintenance, security, power and communication for telemetry, long-term land availability (4 marks)", 4),
   ("Exposure: open site, distance from obstacles at least twice their height, level ground, rim at standard height, wind shelter without blocking rain (4 marks)", 4),
   ("Metadata and continuity: record site details, avoid moving; if moved, overlap period (2 marks)", 2)],
  """Site selection: put the new gauges at different altitudes (middle slope and high ridge areas) and on both the windward and leeward sides of the main ridges, with at least one in the headwaters where rainfall is expected to be greatest, so that the rain-altitude relation can be estimated. Sites must also be accessible for the observer or technician, secure, have mobile coverage or a radio path if telemetry is used, and be on land that will remain available for many years.
Exposure: the gauge should be on open, level ground, away from trees and buildings by at least twice the height of the obstacle, with its rim at the standard height and level, and in a place where wind does not blow strongly across the funnel (a windshield may be used). Each site is documented (coordinates, altitude, photographs, surroundings) and, if it must be moved, a period of overlapping observations is kept to detect any change."""),
 it("A new gauge X (normal annual rainfall 900 mm) has a missing storm value. Neighbouring gauges A, B and C have normal annual rainfalls of 850, 950 and 1000 mm and recorded 42, 55 and 60 mm in that storm. Estimate the missing value using the normal-ratio method and explain when this method is used instead of the simple average.", 20,
  [("Formula Px = (1/n) sum (Nx/Ni) x Pi (5 marks)", 5),
   ("Px = (900/3)(42/850 + 55/950 + 60/1000) = 50.2 mm (8 marks)", 8),
   ("Simple average method used when normal rainfalls of neighbours differ by less than about 10 per cent of the station's normal; otherwise normal-ratio (4 marks)", 4),
   ("Limitation: needs at least three nearby stations, not suitable for local convective storms/ mountains; check with other methods (3 marks)", 3)],
  """Normal-ratio method: Px = (1/n) x sum of (Nx / Ni) x Pi.
Px = (1/3) x [ (900/850) x 42 + (900/950) x 55 + (900/1000) x 60 ] = (1/3) x [44.47 + 52.11 + 54.00] = 50.2 mm. (Equivalent to 900/3 x (0.04941 + 0.05789 + 0.06000) = 50.2 mm.)
When used: if the normal annual rainfall of each neighbouring station is within about 10 per cent of the normal at station X, the simple arithmetic mean of the neighbours' storm values is adequate. When they differ by more than that, each neighbour's value is weighted by the ratio of the normals, as above, so that wetter or drier stations do not bias the estimate. At least three neighbouring stations are normally used. The estimate is poor for highly local convective storms or sharply varying mountain rainfall, where the nearest station may disagree and other methods (inverse-distance weighting, regression with altitude) should be checked."""),
])
C6 = """CASE STUDY 6: A new river gauging station
A fictional hydrological service must set up a new gauging station on a mountain river to supply discharge data for a hydropower project and flood warning. The river is turbulent and rocky with a stable reach 150 m long, and floods rise quickly during the monsoon. The bed is mostly boulders, so a current meter cannot be used at low flows."""
Q += case_new(GROUP_TAG, 6, T, C6, items=[
 it("State the main criteria for selecting the site of the gauging station and describe two methods of recording the river stage there.", 12,
  [("Site criteria: straight reach, stable channel/ control (rock sill, riffle), no backwater or tributary inflow, all flows contained in a measurable section, accessible, safe for the observer, near a bridge/ cableway for measurement (6 marks)", 6),
   ("Stage recording methods (any two): staff gauge read by an observer; float and counterweight recorder; pressure transducer/ bubbler; radar or ultrasonic level sensor; with logger and telemetry (4 marks)", 4),
   ("Gauge datum and benchmarks tied to a survey; staff gauge as reference for the automatic sensor (2 marks)", 2)],
  """Site selection: choose a straight reach with a stable bed and banks and a natural control (such as a rock sill or riffle) that gives a stable relation between level and discharge; avoid places affected by backwater from a confluence or a dam; the section should contain all the floods or have a safe bank-full measurement; and the site must be reachable throughout the year, secure and safe for staff, preferably near a bridge or where a cableway can be built for flood measurement.
Stage recording: (1) a staff gauge fixed to a bridge pier or the bank is read by an observer at fixed times; it is simple and serves as the reference; (2) an automatic sensor such as a pressure transducer in a stilling pipe or a non-contact radar level sensor, connected to a data logger and telemetry, records the level continuously and sends it for flood warning. The zero (datum) of the gauges is connected to a surveyed benchmark so that levels can be rechecked after floods."""),
 it("Salt (tracer) dilution gauging is proposed for low flows. A concentrated solution (50 000 mg/L) is injected at a constant rate of 0.02 L/s; the downstream plateau concentration is 2.4 mg/L and the background concentration is 0.4 mg/L. Calculate the discharge and explain the method and its conditions.", 13,
  [("Method: tracer injected at constant rate or as slug, fully mixed downstream, concentration measured (4 marks)", 4),
   ("Q = q (C1 - C2)/(C2 - C0) = 0.02 x (50 000 - 2.4)/(2.4 - 0.4) (5 marks)", 5),
   ("Q = about 500 L/s = 0.50 m3/s (2 marks)", 2),
   ("Conditions: full mixing length (turbulent mountain streams ideal), no tracer loss, background measured, suitable instruments (2 marks)", 2)],
  """In constant-rate dilution gauging a tracer solution of known concentration C1 is added to the stream at a steady rate q. After a mixing length the stream concentration reaches a steady plateau C2 above the natural background C0. A mass balance gives Q = q (C1 - C2) / (C2 - C0).
Q = 0.02 x (50 000 - 2.4) / (2.4 - 0.4) = 0.02 x 49 997.6 / 2.0 = 500 L/s = 0.50 m3/s.
Conditions: the injection point must be far enough upstream of the measuring point for the tracer to mix across the whole river (turbulent, rocky mountain streams mix quickly, which is why the method suits them); no tracer may be lost to the bed, banks or reaction; the background concentration must be measured before injection; and the concentration is measured with a calibrated conductivity meter. It works at low and medium flows where current meters cannot be used."""),
 it("Explain how a rating curve is developed and maintained at the station, how floods are measured safely, and how the discharge data are quality controlled before being published.", 25,
  [("Rating: gaugings at different stages across low to high flows; plot stage against discharge; fit Q = C (h - a)^b; shifts; extrapolation of high-flow limb (7 marks)", 7),
   ("Maintenance: regular gaugings, check after floods, track shifts due to bed change, update ratings, record the control changes (6 marks)", 6),
   ("Flood measurement: cableway/ bridge-based with radar surface velocity, large-scale PIV, float methods; never wade in flood; safety procedures (6 marks)", 6),
   ("Quality control: check stage record against staff gauge, remove spikes, compare with upstream/ downstream stations and rainfall, flag and document estimates, annual review and archive (6 marks)", 6)],
  """Developing the rating curve: discharge is measured by current meter (velocity-area), tracer dilution or other methods at many different stages, from the lowest flow to as high a flood as can be safely measured. The pairs of stage and discharge are plotted and a smooth curve, usually a power law Q = C (h - a)^b, is fitted (a is the stage of zero flow). Different curves may be needed for low and high stages. The part above the highest gauging is an extrapolation and is checked using hydraulic calculations such as the slope-area method.
Maintenance: the control changes when floods move boulders and sediment, so new gaugings are made regularly (for example every one or two months and after each large flood). If new points fall off the curve, a shift is applied or a new curve is fitted for the period after the change, and all changes are recorded.
Flood measurement: staff never wade into a flood. Measurements are made from a bridge or cableway, or with non-contact methods such as surface-velocity radar or image velocimetry, with float measurements as a backup, following written safety rules.
Quality control: the logged stage record is compared with the staff gauge readings, spikes and gaps are corrected or flagged, the resulting discharge series is compared with upstream and downstream stations and with rainfall, estimated values are flagged and explained, and the data are checked and approved before being archived and released with metadata."""),
])

C7 = """CASE STUDY 7: Seasonal monsoon outlook
A national meteorological service prepares a seasonal outlook for June to September rainfall at a fictional station. The June-September rainfall totals (mm) for the last 15 years were: 1520, 1380, 1650, 1290, 1720, 1410, 1580, 1340, 1490, 1610, 1250, 1700, 1450, 1560, 1390. The outlook is given as probabilities for the three equally likely categories below normal, near normal and above normal. This year the outlook issued is 20 per cent, 30 per cent and 50 per cent respectively."""
Q += case_new(GROUP_TAG, 7, T, C7, items=[
 it("Calculate the mean and standard deviation of the 15 seasonal totals, and find the boundaries of the lower and upper terciles (below normal, near normal and above normal categories).", 15,
  [("Mean = 1489 mm (3 marks)", 3),
   ("Standard deviation = about 147 mm (3 marks)", 3),
   ("Sorting the data and taking the 5th/6th and 10th/11th values (4 marks)", 4),
   ("Boundaries about 1400 mm and 1570 mm and category definitions (5 marks)", 5)],
  """Mean = 22 340 / 15 = 1489 mm; sample standard deviation = 147 mm.
Sorted values: 1250, 1290, 1340, 1380, 1390, 1410, 1450, 1490, 1520, 1560, 1580, 1610, 1650, 1700, 1720. With 15 values each tercile has five years. The lower tercile boundary lies between the 5th (1390) and 6th (1410) values, i.e. about 1400 mm; the upper boundary lies between the 10th (1560) and 11th (1580) values, i.e. about 1570 mm.
Categories: below normal is less than about 1400 mm, near normal is 1400 to 1570 mm, and above normal is more than 1570 mm. By definition each category has a one in three (33 per cent) chance when no information is available (climatology)."""),
 it("Explain how the outlook of 20, 30 and 50 per cent should be interpreted and used by a hydropower company and by farmers. Why is it wrong to say that the forecast 'failed' if the season turns out to be near normal?", 15,
  [("Interpretation: chance of above-normal is raised from 33 to 50 per cent, below normal lowered to 20 per cent; it is not a certain prediction (4 marks)", 4),
   ("Hydropower: plan reservoir/ spill and flood preparedness, expect higher inflow, energy sale planning, keep contingency (4 marks)", 4),
   ("Farmers: drainage and landslide/ flood precautions, pest disease risk, choose varieties and sowing dates, but update with short-range forecasts (4 marks)", 4),
   ("Probabilistic forecasts are judged over many seasons (reliability); a 30 per cent chance of near-normal can occur (3 marks)", 3)],
  """The outlook says that, compared with the normal one-in-three chance of each category, the chance of an above-normal monsoon has risen to 50 per cent and that of a below-normal one has fallen to 20 per cent. It is a statement of odds and not a certain prediction: roughly in one season out of two a wetter-than-normal season is expected, but the other categories remain possible.
Hydropower company: plan for higher inflows, check that spillways and gates are ready, schedule maintenance before the monsoon, and prepare for possible floods and sediment, while keeping a contingency for a drier year. Farmers: get drainage channels and terraces ready, expect more risk of waterlogging, landslides and fungal diseases, choose suitable varieties and sowing dates, and follow short-range forecasts, which are more specific, as the season proceeds.
A probabilistic forecast cannot be called wrong from one outcome, because a 30 per cent chance of near-normal rainfall is a fairly likely outcome. Forecasts are judged over many seasons: if events given 50 per cent probability occur about half the time, the forecasts are reliable."""),
 it("Over the last ten seasons the service issued forecasts whose most likely category was correct six times. Calculate the percentage correct and the Heidke skill score relative to a random guess (three equally likely categories) and comment.", 20,
  [("Percentage correct = 6/10 = 60 per cent (4 marks)", 4),
   ("Expected correct by chance = 10/3 = 3.33 (4 marks)", 4),
   ("HSS = (6 - 3.33)/(10 - 3.33) = 0.40 (6 marks)", 6),
   ("Comment: better than chance (0 = no skill, 1 = perfect); modest skill; sample of 10 too small to be sure; improved with more seasons, calibration (6 marks)", 6)],
  """Proportion correct = 6 / 10 = 60 per cent.
With three equally likely categories, the number of correct forecasts expected by chance is 10 / 3 = 3.33. The Heidke skill score is HSS = (H - E) / (N - E) = (6 - 3.33) / (10 - 3.33) = 2.67 / 6.67 = 0.40.
Comment: an HSS of 0 means no better than chance and 1 means a perfect forecast, so 0.40 shows a useful but modest skill. Ten seasons is too few to be confident (a few more or fewer correct forecasts would change the score a lot), so the verification must be repeated over many years, together with checks of the probabilities (reliability), and the method improved using better predictors such as sea-surface temperatures (ENSO, Indian Ocean Dipole) and model output."""),
])

C8 = """CASE STUDY 8: Rainfall and landslides on a mountain highway
A fictional mountain highway has repeated landslides during the monsoon. A research group studied past landslide events and found that landslides begin when the average rainfall intensity I (mm/h) over a duration D (hours) exceeds the threshold I = 10 D^-0.6. On one day a rain gauge near the road recorded 90 mm in 6 hours, after a wet week. The highway department wants a landslide warning based on rainfall, and a maintenance plan."""
Q += case_new(GROUP_TAG, 8, T, C8, items=[
 it("Calculate the threshold intensity for durations of 6 hours and 24 hours and decide whether the storm of 90 mm in 6 hours exceeded the threshold. Find also the 24-hour rainfall total that would reach the threshold.", 15,
  [("I(6 h) = 10 x 6^-0.6 = 3.4 mm/h (3 marks)", 3),
   ("Storm intensity = 90/6 = 15 mm/h, about 4.4 times the threshold: exceeded (4 marks)", 4),
   ("I(24 h) = 10 x 24^-0.6 = 1.49 mm/h (3 marks)", 3),
   ("24-hour total = 1.49 x 24 = about 36 mm (3 marks)", 3),
   ("Interpretation: longer rain needs less intensity; thresholds are empirical (2 marks)", 2)],
  """For 6 hours: I = 10 x 6^-0.6 = 10 x 0.341 = 3.4 mm/h (equivalent to 20.5 mm in total). The observed storm intensity was 90 / 6 = 15.0 mm/h, about 4.4 times the threshold, so the threshold was far exceeded and landslides were very likely.
For 24 hours: I = 10 x 24^-0.6 = 1.49 mm/h, which corresponds to a total of 1.49 x 24 = 36 mm in a day.
Interpretation: the threshold falls as the duration gets longer, because long rain saturates the slope even at moderate intensity, while short bursts must be very intense. The thresholds are empirical, based on past events in one area, and are not exact: rain following a wet week (high antecedent moisture) makes slopes fail more easily."""),
 it("Design a rainfall-based landslide warning system for the highway. Include data, warning levels, the role of antecedent rainfall, how warnings reach road users and the limitations of the system.", 20,
  [("Data: rain gauges along the road (telemetry), radar/ satellite rainfall, forecasts, slope sensors/ inclinometer, observers (5 marks)", 5),
   ("Warning levels: alert, warning, danger linked to intensity-duration and cumulative thresholds with actions (4 marks)", 4),
   ("Antecedent rainfall: 3-7 day total/ soil moisture adjusts thresholds (3 marks)", 3),
   ("Communication: SMS, variable message signs, radio, maintenance crews on standby, closure decisions (4 marks)", 4),
   ("Limitations: thresholds empirical, local rain varies, false alarms/ misses, non-rain triggers (earthquake, cutting slopes), need review (4 marks)", 4)],
  """Data: automatic rain gauges at several points along the road with telemetry (at different altitudes and in the landslide-prone sections), supported by radar or satellite rainfall estimates and short-range forecasts from the meteorological service; reports from road maintenance staff; and, at the worst sites, crack meters or inclinometers.
Warning levels: for example, Alert when the rain intensity-duration reaches about 70 per cent of the threshold, Warning when it reaches the threshold, and Danger when it reaches twice the threshold or when 24-hour rain is above about 100 mm; each level links to an action (increase patrols, speed limits, closing the road section, stopping construction work on slopes).
Antecedent rainfall: add the last three to seven days of rain or a soil-moisture index, because already wet slopes fail at lower intensity; thresholds are lowered after a wet week.
Communication: the system automatically sends SMS messages to the road department, police and maintenance crews, updates variable message signs and radio bulletins for drivers, and keeps crews and machines on standby at known trouble spots.
Limitations: the threshold is empirical and local; a rain gauge may not represent every slope; landslides can also be triggered by earthquakes or slope cutting; false alarms and missed events occur, so the system is reviewed after each monsoon using the landslide records."""),
 it("Suggest non-meteorological measures that the highway department should adopt to reduce landslide risk.", 15,
  [("Drainage: side drains, culverts kept clear, surface water diverted away from slopes (4 marks)", 4),
   ("Slope engineering: retaining walls, breast walls, soil nailing, benching, gabions, bioengineering/ vegetation (4 marks)", 4),
   ("Good construction practice: avoid steep cuts, safe disposal of spoil, geotechnical survey and hazard mapping (4 marks)", 4),
   ("Preparedness: monsoon stockpiles of machines, alternate routes, regular inspection, public awareness (3 marks)", 3)],
  """Most failures are triggered by water, so good drainage is the first step: side drains, cross-drains and culverts must be cleared before the monsoon, and surface water diverted away from slopes and unstable areas. Slope stabilisation includes breast and retaining walls, gabions, benching of high cuts, soil nailing and bioengineering (planting deep-rooted grasses and shrubs). Better construction practice avoids excessively steep cut slopes and dumping spoil on slopes, and is guided by geological mapping and landslide hazard maps. Preparedness includes keeping machines and materials at known trouble spots, regular inspection of slopes, alternate routes and warning signs, and telling travellers about the risk during heavy rain."""),
])
C9 = """CASE STUDY 9: Winter smoke and fog in a mountain valley town
A fictional town sits on the floor of a narrow valley. On clear, calm winter nights residents burn wood and waste for heating, and in the early morning smoke and fog fill the valley and visibility is poor. A weather station measures 2 m air temperature of -3 C on the valley floor at 6 am, while a sensor on a mast 100 m higher (98 m above the station) reads +2 C. The wind is 0.5 m/s. Health officers want advice."""
Q += case_new(GROUP_TAG, 9, T, C9, items=[
 it("Calculate the temperature gradient between the two levels, state what it shows and compare it with the normal lapse rate and the dry adiabatic lapse rate. Explain why the pollution accumulates under this condition.", 15,
  [("Gradient = (+2 - (-3))/0.098 km = +51 C/km, temperature increasing with height (4 marks)", 4),
   ("Inversion: very stable; compare with normal 6.5 C/km decrease and dry adiabatic 9.8 C/km (4 marks)", 4),
   ("Stable layer suppresses vertical mixing, cold air drains into valley, calm wind, shallow mixing layer traps smoke and moisture (5 marks)", 5),
   ("Clear sky/ long night/ ground cooling/ lack of ventilation and fog that forms (2 marks)", 2)],
  """Temperature change = +2 - (-3) = +5 C over 98 m, i.e. +51 C per kilometre (temperature rising with height). This is a strong temperature inversion. The average atmosphere cools by about 6.5 C per km and a rising dry parcel by 9.8 C per km, so air in this layer is extremely stable: a parcel pushed upward is cooler and denser than its surroundings and sinks back.
Pollution accumulates because the inversion stops vertical mixing, so smoke released near the ground cannot rise out of the valley. On clear, calm nights the ground cools by radiation and cold air drains down the slopes and pools on the valley floor; with almost no wind (0.5 m/s) there is no horizontal ventilation either. The layer in which smoke is trapped is shallow, so concentrations build up through the night, and if the air reaches its dew point fog forms and combines with the smoke."""),
 it("Using a simple box model C = q L / (u H) for a ground-level area source, with emission q = 1.0e-6 g/m2/s, valley length L = 1000 m, estimate the added concentration (in micrograms per cubic metre) in the early morning (u = 0.5 m/s, mixing depth H = 100 m) and in the afternoon (u = 1.5 m/s, H = 400 m). Comment on the result.", 15,
  [("Early morning: C = 1e-6 x 1000/(0.5 x 100) = 2e-5 g/m3 = 20 micrograms/m3 (5 marks)", 5),
   ("Afternoon: C = 1e-6 x 1000/(1.5 x 400) = 1.7e-6 g/m3 = 1.7 micrograms/m3 (5 marks)", 5),
   ("Comment: concentration about 12 times higher at dawn because low wind and shallow mixing; the model is a rough illustration, ignoring chemistry, background and drainage flows (5 marks)", 5)],
  """Early morning: C = q L / (u H) = (1.0e-6 x 1000) / (0.5 x 100) = 2.0e-5 g/m3 = 20 micrograms per cubic metre.
Afternoon: C = (1.0e-6 x 1000) / (1.5 x 400) = 1.67e-6 g/m3 = 1.7 micrograms per cubic metre.
Comment: the same emissions give about twelve times higher concentration at dawn than in the afternoon, because at dawn the wind is weak and the mixing depth is shallow, while in the afternoon the sun heats the ground, the inversion is destroyed and the air mixes over a deeper layer with stronger wind. (This is a simple illustration with assumed numbers: it ignores background pollution, chemical changes, smoke from outside the valley and drainage flows, so real values must be measured.)"""),
 it("Suggest measures the town can take, both to reduce the emissions and to use weather information to reduce the health risk.", 20,
  [("Emission reduction: cleaner fuels/ efficient stoves, electric heating, ban on waste burning, community heating, better insulation (6 marks)", 6),
   ("Monitoring: PM2.5/ PM10 sensors, air quality index, record meteorology (temperature profile, wind, mixing height) (5 marks)", 5),
   ("Forecasting: forecast inversions/ stagnation (clear calm nights) and issue health alerts, advise to avoid outdoor activity in the early morning, protect children/ elderly/ patients, masks (6 marks)", 6),
   ("Long-term planning: urban planning, ventilation corridors, green belts, regulation and community awareness (3 marks)", 3)],
  """Reducing emissions: promote efficient stoves, switch from wood and waste burning to electricity or cleaner fuels, ban burning of rubbish and plastics, improve housing insulation so less heating is needed, and encourage group heating where possible.
Monitoring: install fine-particle (PM2.5 and PM10) monitors and an automatic weather station with temperature measured at two heights and a wind sensor, so that pollution can be linked to inversions and the air quality index can be reported daily.
Using weather information: the meteorological service can forecast nights that will have strong inversions (clear sky, light winds, long nights) and the health office can issue alerts in advance: people, especially children, elderly people and those with asthma or heart disease, should avoid outdoor exercise in the early morning, keep indoor air clean and wear suitable masks, and schools can adjust timings. Public information after the alert helps people reduce burning on those nights.
Long-term planning: keep ventilation corridors open in town planning, avoid placing polluting activities in the bottom of the valley, plant trees, adopt emission standards and run awareness programmes."""),
])

C10 = """CASE STUDY 10: Frost and irrigation for an apple and vegetable farm
A fictional farm at 2400 m grows apples, potatoes and vegetables. A late spring frost damaged apple blossoms last year. The farm uses irrigation water from a small stream. The apple orchard soil has field capacity 0.30 m3/m3 and wilting point 0.15 m3/m3, the effective root depth is 0.6 m and the crop may use 50 per cent of the available water before irrigation is needed. The crop water use in the dry season is 4.5 mm/day with no rain."""
Q += case_new(GROUP_TAG, 10, T, C10, items=[
 it("Explain how radiation frost differs from advection frost and describe the weather conditions favouring a damaging radiation frost at the farm.", 12,
  [("Radiation frost: clear night, calm, dry air, ground loses heat; cold air pools in hollows (4 marks)", 4),
   ("Advection frost: cold air mass moves in, wind, cloudy possible, widespread (3 marks)", 3),
   ("Favouring conditions at the farm: clear skies, light wind, low dew point, dry soil, cold air drainage in low parts, crop at sensitive stage (5 marks)", 5)],
  """Radiation frost occurs on clear, calm nights when the ground and plants lose heat by long-wave radiation, so the air near the surface cools below freezing while the air higher up is warmer. Cold air flows downhill and collects in hollows. Advection frost occurs when a mass of cold air is carried in by wind (for example behind a cold front), so the frost is widespread, may occur with wind and cloud and lasts longer.
The farm is at risk of damaging radiation frost on clear nights with light wind and dry air (low dew point), especially in low parts where cold air collects, with dry or bare soil that conducts less heat to the surface, and when the apple trees are in blossom or at fruit set, when buds are most sensitive."""),
 it("A frost forecaster uses the rule that the next morning's minimum temperature is close to the evening dew-point temperature (adjusted for local experience). The evening dew point is 1 C. Estimate the minimum and state the warning issued, with two frost protection measures for the orchard. Why is the rule only approximate?", 14,
  [("Estimated minimum about 1 C (close to the dew point); frost possible at ground/ in hollows, warning of possible frost (4 marks)", 4),
   ("Protection: orchard heaters/ smudge fires, wind machines, sprinkler irrigation, covers, avoid planting in hollows, delay pruning, whitewash trunks, choose late-blossoming varieties (any two) (4 marks)", 4),
   ("Rule approximate: depends on cloud, wind, soil moisture, topography, season, local calibration needed; use of station history and forecast models (6 marks)", 6)],
  """The rule suggests a minimum near the evening dew point, so about 1 C in the screen; the air temperature at plant level and in hollows, which is lower than screen temperature on clear calm nights, may fall below 0 C, so a frost warning for susceptible crops would be issued for the low parts of the farm if the sky is clear and the wind light.
Protection measures: running sprinklers when the temperature approaches 0 C (freezing water releases latent heat that keeps blossoms near 0 C), using wind machines or heaters to mix warmer air from above, covering vegetable beds, avoiding frost pockets for planting and choosing late-blossoming varieties.
The rule is only approximate because the real minimum depends on cloud cover, wind, soil moisture and the shape of the land, which control how fast the ground cools and how air drains; it varies with season and must be calibrated against local records, preferably with a night forecast using the temperature curve in the evening."""),
 it("Calculate the total available water (TAW) and readily available water (RAW) in the root zone and the irrigation interval in the dry season. Find the amount of water to be applied per hectare if the irrigation efficiency is 75 per cent.", 24,
  [("TAW = 1000 x (0.30 - 0.15) x 0.6 = 90 mm (5 marks)", 5),
   ("RAW = 0.5 x 90 = 45 mm (4 marks)", 4),
   ("Interval = 45/4.5 = 10 days (5 marks)", 5),
   ("Net application 45 mm = 450 m3 per hectare (5 marks)", 5),
   ("Gross = 450/0.75 = 600 m3 per hectare per irrigation (5 marks)", 5)],
  """TAW = 1000 (theta_FC - theta_WP) Zr = 1000 x (0.30 - 0.15) x 0.6 = 90 mm of water held in the root zone between field capacity and wilting point.
RAW = p x TAW = 0.5 x 90 = 45 mm (the amount the crop can use before stress begins).
Interval between irrigations = RAW / ETc = 45 / 4.5 = 10 days in the dry season with no rain.
Net depth to apply = 45 mm, i.e. 45 x 10 = 450 m3 per hectare (1 mm over 1 ha = 10 m3). With an irrigation efficiency of 75 per cent, the gross volume to apply is 450 / 0.75 = 600 m3 per hectare at each irrigation (60 mm gross)."""),
])
C11 = """CASE STUDY 11: Managing the climate records of a station
A fictional climate station was moved in 2018 from an open field to a site near a building and trees 400 m away. Staff suspect that its temperature record is no longer consistent. The annual mean temperatures (C) of the station and of a reference station with a homogeneous record are:
Years 2013-2017 (before the move): station 8.1, 8.3, 8.0, 8.2, 8.4; reference 8.0, 8.2, 8.0, 8.1, 8.3.
Years 2018-2022 (after the move): station 7.4, 7.6, 7.3, 7.5, 7.7; reference 7.9, 8.1, 7.8, 8.0, 8.2.
The service also holds old paper registers that have not been digitised."""
Q += case_new(GROUP_TAG, 11, T, C11, items=[
 it("Calculate the difference series (station minus reference) for both periods, find the mean difference before and after the move and interpret the result. State how the data should be adjusted before calculating a long-term trend.", 15,
  [("Differences before: 0.1, 0.1, 0.0, 0.1, 0.1 mean +0.08 C (3 marks)", 3),
   ("Differences after: -0.5 each year, mean -0.50 C (3 marks)", 3),
   ("Step change = -0.58 C at the move, constant difference shows a non-climatic break (4 marks)", 4),
   ("Adjustment: correct the earlier (or later) period by the step, using the reference series; record in metadata; keep raw data (5 marks)", 5)],
  """Station minus reference: before the move +0.1, +0.1, 0.0, +0.1, +0.1 (mean +0.08 C); after the move -0.5, -0.5, -0.5, -0.5, -0.5 (mean -0.50 C).
Interpretation: before the move the station followed the reference closely, but after the move it dropped by a constant 0.58 C relative to the reference (-0.50 - 0.08). Since both stations follow the same year-to-year variations, the step is not a climate change but a result of the new site, which is probably shadier or in a cooler, more sheltered place. The record is therefore inhomogeneous.
Adjustment: before using the series for trends, adjust one part of the record by the step (for example add +0.58 C to the data after the move to match the earlier site, or subtract it from the earlier data), using the reference series, and record the adjustment, the reason and the dates in the station metadata. The original data are kept unchanged in the archive. A parallel measurement at the old and new sites for a year or more would give a more reliable correction."""),
 it("The adjusted annual mean temperatures for 2013-2022 are 8.1, 8.0, 8.3, 8.2, 8.4, 8.3, 8.6, 8.5, 8.7 and 8.8 C. Calculate the linear trend per decade by least squares and comment on its reliability.", 15,
  [("Mean year 2017.5 and mean temperature 8.39 C (3 marks)", 3),
   ("Slope formula sum (x - xbar)(y - ybar)/sum (x - xbar)^2 (4 marks)", 4),
   ("Slope = 0.081 C/year, i.e. about 0.8 C per decade (4 marks)", 4),
   ("Reliability: only ten years, natural variability/ ENSO, uncertainty of adjustment; WMO suggests 30 years for climate (4 marks)", 4)],
  """Mean of the years = 2017.5; mean temperature = 83.9 / 10 = 8.39 C. The least-squares slope is b = sum (x - mean x)(y - mean y) / sum (x - mean x)^2 = 0.081 C per year (sum of cross-products 6.65 divided by 82.5), which is about +0.8 C per decade.
Comment: a rise of 0.8 C per decade is very large compared with global warming rates, so it should not be treated as a long-term trend. Ten years is much too short because natural variability (for example El Nino and La Nina years, volcanic effects and local weather) is large compared with the trend; the adjustment made for the station move adds uncertainty; and WMO recommends 30-year periods for describing climate. The result should be reported with its uncertainty and checked against neighbouring stations and a longer record."""),
 it("Describe how the service should manage its climate data: quality control, digitising the old paper registers (data rescue), metadata, and data sharing and use.", 20,
  [("Quality control at entry and routine checks, flagging, audit trail and backups (5 marks)", 5),
   ("Data rescue: inventory, image and key in/ double entry, validation, archiving of originals, prioritise long/ unique records (5 marks)", 5),
   ("Metadata: station history (location, instruments, exposure, observers, times), keep with data; essential for homogenisation (5 marks)", 5),
   ("Sharing and use: climate database, WMO standards, normals, products, open data policy and users (5 marks)", 5)],
  """Quality control and storage: data are entered into a climate database that checks format, ranges and consistency at entry, flags suspect values rather than deleting them, keeps an audit trail and is backed up on separate servers. Regular checks compare each station with its neighbours.
Data rescue: make an inventory of paper registers, giving priority to long and unique records (stations with few other sources), scan them, key in the values with double entry or an optical tool, validate against nearby stations, store the original images safely, and publish the rescued data with a note on its quality. Rescued records greatly lengthen the series available for climate normals and trend studies.
Metadata: keep a station history file with location and elevation, instruments and screens, exposure, observing times, observer changes and any move such as that in 2018. Without metadata, inhomogeneities cannot be explained or corrected.
Sharing and use: follow WMO standards for formats, normals and climate products; share data with users such as agriculture, hydropower, planners and researchers according to a data policy that protects quality; produce annual climate summaries, normals and anomaly maps; and exchange data internationally as required by WMO."""),
])

C12 = """CASE STUDY 12: Expanding an automatic weather station network
A fictional national meteorological service operates 20 manual stations and plans to add 40 automatic weather stations (AWS) in remote valleys and at high altitude over the next three years. Each AWS will send a 160-byte message every 10 minutes by mobile network or satellite. The service has limited technicians and the budget for operation is tight."""
Q += case_new(GROUP_TAG, 12, T, C12, items=[
 it("Explain the criteria the service should use to select AWS sites, including representativeness, accessibility, communication and hazards, and give examples of the priority uses of the new stations.", 15,
  [("Representativeness: cover altitude ranges, climate zones, catchments, fill gaps in existing network; open exposure standards (5 marks)", 5),
   ("Access and security: road/ foot access for maintenance, safe from landslide/ flood, theft, land ownership agreement (3 marks)", 3),
   ("Communication and power: mobile signal or satellite, solar insolation, snow/ shading (3 marks)", 3),
   ("Priority uses: flood and GLOF warning headwaters, agriculture, hydropower catchments, aviation, climate monitoring (4 marks)", 4)],
  """Representativeness: sites should cover the main altitude zones, valleys and catchments and fill gaps in the manual network, in places where forecasts and warnings are most needed, while meeting the standard exposure rules (open site, sensors at standard heights, away from obstacles). Access and security: the site should be reachable by the maintenance team all year, safe from landslides and floods, protected from theft and animals, and have land use permission from the owner for many years. Communication and power: a mobile signal or a satellite link must be available, and the site should receive enough sunlight for solar panels and avoid deep shade or heavy snow cover. Priority uses: headwater stations for flood and glacial lake warnings, stations in agricultural valleys for frost and irrigation advice, stations in hydropower catchments, stations near airports and mountain passes, and long-term climate stations."""),
 it("Estimate the data volume produced by the network of 40 stations in a day and in a year (message size 160 bytes every 10 minutes) and explain how the data should flow from stations to users, including automatic quality control.", 15,
  [("Messages per day per station = 144; volume = 160 x 144 x 40 = 921 600 bytes (about 0.92 MB) per day (4 marks)", 4),
   ("Per year = 0.92 MB x 365 = about 336 MB, small, so communication cost mainly from airtime not size (3 marks)", 3),
   ("Data flow: station logger - telemetry - central server - automatic QC (range, step, persistence, spatial) - database - products/ forecasters/ public and warnings (5 marks)", 5),
   ("Alarms for missing data and sensor faults; backup of data (3 marks)", 3)],
  """Each station sends 6 messages an hour x 24 = 144 messages a day, so 40 stations x 144 x 160 bytes = 921 600 bytes, about 0.92 MB per day, which is about 336 MB per year. The data volume is small, so cost depends on the number of messages and the type of link and not on storage.
Data flow: sensors, logger, then telemetry by mobile network or satellite to a central server. There the data pass automatic quality control (range, step, persistence and comparisons with neighbouring stations), values are flagged, and the database stores raw and checked data. Forecasters, hydrologists and warning systems read the data from the database; products such as maps and tables are published for users. The system should raise alarms when a station is silent or a sensor reads a constant value, and the database should be backed up at a second site."""),
 it("Prepare a maintenance, calibration and staffing plan for the AWS network. Explain why maintenance matters more for the accuracy and continuity of the data than the number of stations.", 20,
  [("Routine: scheduled visits at least once or twice a year, cleaning, checking exposure, batteries, solar panels, rain gauge test (5 marks)", 5),
   ("Calibration: sensors calibrated periodically against reference, spares for exchange, record of calibration (5 marks)", 5),
   ("Staffing: trained technicians in regional teams, spares, vehicle, standard procedures, remote diagnostics, community caretaker (5 marks)", 5),
   ("Argument: unreliable sensors give wrong data; gaps reduce value; budget for operation (5 marks)", 5)],
  """Routine maintenance: plan a visit to every station at least once or twice a year (more often for high-altitude and rain stations) to clean sensors and the rain gauge funnel, clear vegetation, check solar panels, batteries, cables and masts, check the exposure and compare readings with a hand-held reference instrument.
Calibration: sensors drift, so each type is calibrated or replaced at set intervals (for example every one to two years), using a reference laboratory or a travelling standard; a stock of spare sensors and loggers is kept so that a faulty one can be exchanged on the spot, and a calibration record is kept for every sensor.
Staffing: set up regional maintenance teams of trained technicians with vehicles, tools and standard procedures, use remote diagnostics (battery voltage, signal strength, sensor status) to decide where to go first, and employ a local caretaker for security and simple cleaning.
Importance: a station with a drifting sensor or long gaps gives misleading data, can cause wrong warnings and damages the trust of users, and the long-term climate record is spoiled. A smaller network that is well maintained is more useful than a larger one that is neglected, so budget for operation must be planned before installation."""),
])

C13 = """CASE STUDY 13: Snow and meltwater for a mountain town
A fictional mountain town draws its water supply and irrigation water in spring from a 40 km2 catchment above 3500 m. At the end of winter a snow survey measured an average snow depth of 120 cm with a density of 0.30 g/cm3. About 60 per cent of the catchment is snow-covered. The snow is expected to melt over about 30 days in April and May. In the past, heavy rain on melting snow has caused floods."""
Q += case_new(GROUP_TAG, 13, T, C13, items=[
 it("Calculate the snow water equivalent (SWE) in mm, the total volume of water stored in the snow cover of the catchment, and the average discharge if it melts evenly over 30 days.", 15,
  [("SWE = depth x density/density of water = 120 cm x 0.30 = 36 cm = 360 mm (4 marks)", 4),
   ("Snow-covered area = 0.6 x 40 km2 = 24 km2 (2 marks)", 2),
   ("Volume = 0.36 m x 24 x 10^6 m2 = 8.64 million m3 (4 marks)", 4),
   ("Average discharge = 8.64 x 10^6/(30 x 86 400) = 3.3 m3/s (5 marks)", 5)],
  """Snow water equivalent = depth x (snow density / water density) = 120 cm x 0.30 = 36 cm = 360 mm of water.
Snow-covered area = 0.60 x 40 km2 = 24 km2 = 24 x 10^6 m2. Stored volume = 0.36 m x 24 x 10^6 m2 = 8.64 x 10^6 m3 (8.64 million cubic metres).
Average melt discharge over 30 days = 8.64 x 10^6 / (30 x 86 400 s) = 3.3 m3/s. In practice melt is much faster in warm spells than the average, so peak flows are greater."""),
 it("Explain how the degree-day method and the energy balance method estimate snowmelt and why rain-on-snow events are dangerous.", 15,
  [("Degree-day: melt = DDF x positive temperature, simple, needs temperature only (4 marks)", 4),
   ("Energy balance: net radiation, sensible and latent heat, rain heat, ground heat; physically based but needs many data (5 marks)", 5),
   ("Rain-on-snow: rain adds water and heat, melts snow quickly, saturated snow releases water, frozen ground, combined runoff giving floods (6 marks)", 6)],
  """In the degree-day method the daily melt is the degree-day factor multiplied by the positive mean air temperature (for example 4 mm/C/day x 5 C = 20 mm), so only temperature is needed, but it ignores radiation, wind and albedo and the factor changes during the season. The energy balance method adds up the energy reaching the snow: net solar and long-wave radiation, sensible heat from warm air, latent heat of condensation or evaporation, heat carried by rain and heat from the ground; it is physically based and more accurate but needs radiation, wind and humidity data.
Rain on snow is dangerous because the rain adds extra water directly, warm rain and condensation supply a lot of heat so that melting speeds up, a ripe snowpack can release water quickly, and the ground below may be frozen or saturated, so most of the combined water runs off. A moderate storm may therefore produce a flood much larger than the rain alone would cause."""),
 it("Design a snow monitoring and forecasting programme for this catchment, including measurements, the model, and how forecasts would be used by the water supply and irrigation managers and the flood warning authority.", 20,
  [("Measurements: snow courses (depth, density), snow pillows/ ultrasonic depth sensors, AWS, satellite snow-cover maps, river gauge (6 marks)", 6),
   ("Model: temperature-index or energy model with inputs from forecasts, calibrated on past years, updated with snow data (5 marks)", 5),
   ("Water supply and irrigation use: seasonal volume forecast, release planning, allocation to users, storage tank filling (5 marks)", 5),
   ("Flood warning: rain-on-snow alerts, river thresholds, communication (4 marks)", 4)],
  """Measurements: carry out snow surveys at fixed snow courses at the end of winter and during the melt (depth and density with a snow tube), install ultrasonic snow depth sensors and an automatic weather station at altitude, use satellite snow-cover maps to follow the shrinking snow area, and keep a river gauge at the catchment outlet.
Model: use a temperature-index model (or an energy balance model if radiation data exist) in which air temperature and rain from the weather forecast produce daily melt and runoff, calibrate it on past years, and update it each time new snow cover or discharge data arrive.
Use by water managers: the snow survey gives a seasonal estimate of the volume available (here about 8.6 million m3 from the snow), which helps decide how to share irrigation water, when to fill storage tanks and how to plan the supply to the town through the dry months. Short-range forecasts of melt tell the managers when intakes may carry sediment or high flows.
Flood warning: the forecast service warns when heavy rain is expected on a deep snowpack, compares the forecast flow with river thresholds and informs the district disaster office by SMS and radio so that downstream communities can prepare."""),
])

C14 = """CASE STUDY 14: Weather information for a mountain airport
A fictional mountain airport (code VQXX) lies in a narrow valley and its single runway has headings 150 and 330 degrees (runway 15/33). A pilot receives this report:
METAR VQXX 061030Z 23020KT 4000 -RA BKN012 OVC040 12/10 Q1018
Winds at the airport are often gusty in the afternoon. In the winter, valley fog sometimes reduces visibility to below 800 m. The airport asks the meteorological office to improve its services."""
Q += case_new(GROUP_TAG, 14, T, C14, items=[
 it("Decode the METAR report group by group.", 10,
  [("Station VQXX; day 06, time 1030 UTC (3 marks)", 3),
   ("Wind from 230 degrees at 20 knots (2 marks)", 2),
   ("Visibility 4000 m; light rain (-RA) (2 marks)", 2),
   ("Cloud: broken at 1200 ft, overcast at 4000 ft; temperature 12 C, dew point 10 C, QNH 1018 hPa (3 marks)", 3)],
  """VQXX is the airport; 061030Z means the report was made on the 6th day of the month at 10:30 UTC; 23020KT means the wind blows from 230 degrees at 20 knots; 4000 is the prevailing visibility of 4000 m; -RA is light rain; BKN012 is broken cloud (5 to 7 eighths) with its base at 1200 ft above the aerodrome; OVC040 is overcast cloud with a base at 4000 ft; 12/10 gives air temperature 12 C and dew point 10 C (so the air is close to saturation); Q1018 means a QNH (altimeter setting) of 1018 hPa."""),
 it("Calculate the crosswind and headwind (or tailwind) components of the reported wind for runway 15 (heading 150 degrees) and discuss its significance. Repeat for a wind of 170 degrees at 8 knots.", 10,
  [("Angle between 230 and 150 = 80 degrees (2 marks)", 2),
   ("Crosswind = 20 x sin 80 = 19.7 kt; headwind = 20 x cos 80 = 3.5 kt (3 marks)", 3),
   ("Wind 170/08: angle 20; crosswind = 2.7 kt; headwind = 7.5 kt (3 marks)", 3),
   ("Significance: the first wind is almost all crosswind and may exceed the aircraft's crosswind limit (2 marks)", 2)],
  """For the reported wind (230 degrees, 20 kt) the angle to runway 15 (150 degrees) is 80 degrees. Crosswind = 20 x sin 80 = 19.7 kt and headwind = 20 x cos 80 = 3.5 kt. This wind is almost at right angles to the runway, and a crosswind near 20 kt is above the demonstrated limit of many aircraft, so landings and take-offs may have to be restricted, and the gusts would make it worse.
For 170 degrees at 8 kt the angle is 20 degrees: crosswind = 8 x sin 20 = 2.7 kt and headwind = 8 x cos 20 = 7.5 kt, which is a favourable condition for the runway."""),
 it("Explain the mountain-specific hazards for aircraft (turbulence and mountain waves, low cloud and valley fog, strong cross winds) and the products and services the meteorological office should provide, such as TAF, SIGMET and local warnings, and how they should be used.", 30,
  [("Turbulence and mountain waves: wind flow over ridges, rotors, downdrafts, wind shear near the runway (6 marks)", 6),
   ("Low cloud/ fog: orographic cloud covering terrain, valley fog from radiation cooling, low visibility, icing (6 marks)", 6),
   ("Products: METAR/ SPECI, TAF (forecast), SIGMET for significant weather, aerodrome warnings, wind shear alerts, briefing (6 marks)", 6),
   ("Observation systems: AWS with wind sensors on runway, visibility sensors, ceilometer, webcams, radar/ satellite (6 marks)", 6),
   ("Use: pilots/ airline decisions, alternate airports, fuel; training and coordination with air traffic control (6 marks)", 6)],
  """Hazards: when strong winds cross ridges they generate mountain waves, rotors and turbulence, and downdrafts on the lee side; in a narrow valley winds change direction sharply around the airport, causing wind shear and strong crosswinds on approach. Moist air forced up the slopes forms low cloud that hides the terrain, and on clear winter nights radiation fog and mist form on the valley floor and cut the visibility; in cold weather, aircraft icing may also occur.
Services: the office should issue METAR every half hour and SPECI when conditions change significantly; a TAF (terminal aerodrome forecast) for the next 9 to 24 hours; SIGMETs for significant weather such as severe turbulence and icing on routes; and aerodrome and wind-shear warnings. Pilots and airlines also need written or online briefing documents.
Observation systems: an automatic weather station with wind sensors near the runway, visibility and runway visual range sensors, a ceilometer for cloud base, webcams, and access to radar and satellite images, with a trained observer at the airport.
Use: pilots and the airline use the reports and forecasts to decide whether to take off, how much fuel to carry and which alternate airport to nominate; air traffic control uses the wind and visibility reports to select the runway and approve operations; and the forecasters keep in touch with ATC to give immediate warnings, and review each event so that forecasts of fog and wind improve."""),
])

CASE_ISS = {
 1: ["Source: Kirpich time-of-concentration equation (SI form) https://www.txdot.gov/manuals/des/hyd/chapter-4--hydrology/section-11--time-of-concentration/the-kirpich-method.html; Gumbel frequency factor and return period, " + WMO168, "Case catchment is fictional; numbers invented for the exercise and calculated in python3."],
 2: ["Hydropower formula and flow duration curve are standard textbook content; calculations in python3. Fictional project."],
 3: ["Fictional lake and village; degree-day idea as in standard glaciology texts. No real GLOF facts used."],
 4: [SPI, "Fictional rainfall data; z-score used as a simplified indicator only."],
 5: ["Source: WMO Guide to Hydrological Practices (WMO-No. 168), recommended minimum network density for mountains about 100-250 km2 per station (from search summaries, two secondary sources disagreed on the exact table, editor please check) https://www.pseau.org/outils/ouvrages/omm_the_guide_to_hydrological_practices_ii_management_of_water_resources_and_application_of_hydrological_practices_2009.pdf", "Optimum number N = (Cv/epsilon)^2 and the normal-ratio method are standard textbook methods."],
 6: [ISO748, "Constant-rate tracer dilution gauging is standard hydrometry (ISO 9555 series); formula checked by mass balance, calculated in python3."],
 7: ["Terciles and Heidke skill score are standard forecast verification (WMO forecast verification guidance); fictional data, calculated in python3."],
 8: ["Intensity-duration threshold I = 10 D^-0.6 is given in the case (invented for the exercise); not a real published threshold."],
 9: ["Box model C = qL/(uH) is a textbook illustration with invented inputs; calculated in python3."],
 10: [FAO56, "Source: FAO-56 chapter on soil water availability, TAW = 1000 (FC - WP) Zr, RAW = p TAW https://www.fao.org/4/X0490e/x0490e0e.htm", "The evening dew-point rule for the minimum temperature is a common rule of thumb; stated as approximate."],
 11: [NORM, "Fictional data; least-squares slope calculated in python3."],
 12: ["Data volume calculated in python3; AWS practice follows general WMO-No. 8 guidance (not opened)."],
 13: ["Snow water equivalent and degree-day melt are standard methods; calculated in python3. Fictional catchment."],
 14: ["Source: METAR format guides (UK Met Office MAVIS decode guide https://docs.mavis.metoffice.gov.uk/guidance/metar-decode/, ICAO Annex 3 via secondary guides); airport and runway are fictional; crosswind = V sin(angle) calculated in python3."],
}
for _q in Q:
    if _q.get("group"):
        _c_no = int(_q["group"].rsplit("case", 1)[1])
        _q["issues"] = list(_q["issues"]) + CASE_ISS[_c_no]

PATTERN = STANDARD
