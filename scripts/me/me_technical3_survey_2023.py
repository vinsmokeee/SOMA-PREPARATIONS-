"""ME Technical Paper III (Subject Specialisation Paper), Survey Engineering, BCSE 2023 - real paper (PDF sent by the founder, 30 Nov 2026).
Re-laid to the 2025 Survey Engineering layout (the latest): 30 MCQs, five short answers x 4, any two of three cases x 25.
The 2023 paper had four short answers x 5: each is re-marked to 4 and a fifth short answer (marked new) is added.
Short answer 1 adds the given corrections directly to the 1000 m distance (as the paper intends).
Fixed: MCQ 15 options printed '00, 900 ...' (degree signs lost) are shown as 0°, 90°, 180°, 360°.
Repeats (already in the bank; recorded as 2023 appearances): MCQs 13, 21, 25, 29, and 28 (in the GIS bank) (replaced by new MCQs 2-6).
Replaced by a new MCQ (marked new): 30 (offence grade under the Land Act 2007 - could not be confirmed).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Survey Engineering): BCSE 2023, batch 1"
GROUP_TAG = "survey2023"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "survey-engineering"
ADDS_TO_PAPER = True  # 2025 is the latest Survey Engineering paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2023 Main Examination, Technical Paper III, Survey Engineering", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Survey Engineering"

MCQ = r"""[
{
"n": 1,
"stem": "The national geodetic datum of Bhutan is Drukref 03 and is realized on ITRF:",
"opts": [
"1990",
"2000",
"2003",
"2010"
]
},
{
"n": 2,
"stem": "Which instrument is commonly used for accurate angle and distance measurements in cadastral surveying?",
"opts": [
"Total station",
"Theodolite",
"EDM (Electronic Distance Measurement)",
"GPS receiver"
]
},
{
"n": 3,
"stem": "What is the process of distributing errors in measured data across a network of survey measurements called?",
"opts": [
"Error analysis",
"Error propagation",
"Least squares adjustment",
"Error matrix"
]
},
{
"n": 4,
"stem": "What is the EPSG code for Drukref03 projected coordinate system?",
"opts": [
"5266",
"5326",
"5200",
"4545"
]
},
{
"n": 5,
"stem": "What is the height provided by GPS/GNSS?",
"opts": [
"Normal height",
"Ellipsoidal height",
"Orthometric height",
"Geoidal height"
]
},
{
"n": 6,
"stem": "In the region of Bhutan, the ellipsoid surface for height model lies_____________.",
"opts": [
"above geoid",
"below geoid",
"above terrain",
"on terrain"
]
},
{
"n": 7,
"stem": "In general, the primary classification of surveying is based on the consideration or neglect of",
"opts": [
"Curvature of earth",
"Scale Factor",
"Distance",
"Angle"
]
},
{
"n": 8,
"stem": "One of the principles of surveying is working from_______________.",
"opts": [
"part to whole",
"whole to part",
"whole only",
"part only"
]
},
{
"n": 9,
"stem": "In Whole Circle Bearing (WCB), the value of angle varies from______________.",
"opts": [
"0 to 90",
"0 to 180",
"0 to 270",
"0 to 360"
]
},
{
"n": 10,
"stem": "What is the preliminary inspection of survey called?",
"opts": [
"Reconnaissance",
"Preliminary check",
"Pre-check",
"All of the above"
]
},
{
"n": 11,
"stem": "When the traversing is used in surveying?",
"opts": [
"To form a network of lines",
"To form a network of points",
"To densify the control points",
"All of the above"
]
},
{
"n": 12,
"stem": "While performing the traverse, the closing of line on known station is called",
"opts": [
"Open Traverse",
"Closed Traverse",
"Known Traverse",
"Fixed Traverse"
]
},
{
"n": 13,
"stem": "Datum transformation require transformation parameters that define the mathematical relationship between the old and new datums. What are the transformation parameters?",
"opts": [
"Translations",
"Rotations",
"Scale factor",
"All of the above"
]
},
{
"n": 14,
"stem": "Which ellipsoid model is used for the National map projection of Bhutan?",
"opts": [
"WGS 84 (World Geodetic System 1984)",
"GRS 80 (Geodetic Reference System 1980)",
"Everest 1956",
"Clarke 1866"
]
},
{
"n": 15,
"stem": "What is the value of central meridian for the National Grid projection of Bhutan ‘DrukRef 03’?",
"opts": [
"00",
"900",
"1800",
"3600"
]
},
{
"n": 16,
"stem": "Which bands are used in the dual frequency GPS?",
"opts": [
"L1 and L3",
"L1 and L2",
"L2 and L3",
"L1 and L4"
]
},
{
"n": 17,
"stem": "Use of dual frequency GPS is mainly to",
"opts": [
"Significantly reduce the ionospheric effect.",
"Faster ambiguity resolution.",
"Both (a) and (b)",
"None of the above"
]
},
{
"n": 18,
"stem": "For a map of 1:25000, what is the plottable error of the map?",
"opts": [
"6.25 m",
"5 m",
"2.5 m",
"10 m"
]
},
{
"n": 19,
"stem": "The total station machine has the horizontal accuracy specification as 3 mm + 2ppm. What would be the maximum potential error when the horizontal distance measured is 5 km?",
"opts": [
"±10 mm",
"±11 mm",
"±12 mm",
"±13 mm"
]
},
{
"n": 20,
"stem": "Generally, what is the minimum number of satellites required for GPS or GNSS instrument to obtain 3D position on the ground?",
"opts": [
"3",
"4",
"5",
"6"
]
},
{
"n": 21,
"stem": "In GPS which Dilution of Precision (DOP) represents the overall geometric quality of the satellite constellation in determining a 3D position?",
"opts": [
"Position Dilution of Precision (PDOP)",
"Horizontal Dilution of Precision (HDOP)",
"Vertical Dilution of Precision (VDOP)",
"Time Dilution of Precision (TDOP)"
]
},
{
"n": 22,
"stem": "What is the spatial resolution for the visible and near-infrared bands of Sentinel2 image available freely to the general public?",
"opts": [
"15 m",
"10 m",
"30 m",
"60 m"
]
},
{
"n": 23,
"stem": "What type of analysis in GIS calculates the shortest path between two points on a road network?",
"opts": [
"Buffer analysis",
"Network analysis",
"Proximity analysis",
"Overlay analysis"
]
},
{
"n": 24,
"stem": "Which GIS operation involves combining two or more layers based on their spatial relationships?",
"opts": [
"Geocoding",
"Spatial analysis",
"Georeferencing",
"Remote sensing"
]
},
{
"n": 25,
"stem": "What is the process of aligning geographic data to a known coordinate system called?",
"opts": [
"Spatial analysis",
"Geocoding",
"Georeferencing",
"Remote Sensing"
]
},
{
"n": 26,
"stem": "Which remote sensing sensor is commonly used for capturing high-resolution images of Earth's surface?",
"opts": [
"LiDAR",
"Radar",
"Sonar",
"Optical sensor"
]
},
{
"n": 27,
"stem": "What is the main advantage and use of using LiDAR in remote sensing?",
"opts": [
"It can capture multispectral images",
"It is suitable for night-time data collection",
"It provides precise elevation data",
"It can penetrate through dense cloud cover"
]
},
{
"n": 28,
"stem": "Which of the following characteristic of a satellite imagery is most relevant for studying change detection over a period of time",
"opts": [
"Spatial resolution",
"Spectral resolution",
"Temporal resolution",
"All of the above"
]
},
{
"n": 29,
"stem": "The unique identifier or primary key that is used to link cadastral data to Thram data is",
"opts": [
"Plot ID",
"Thram number",
"Plot area",
"CID"
]
},
{
"n": 30,
"stem": "Destroying, damaging, altering or removing survey monuments in contravention of Sections 40, 41 and 42 of Land Act 2007 shall be guilty of an offence of",
"opts": [
"Misdemeanor",
"Petty misdemeanor",
"Violation",
"Felony"
]
}
]"""
FIX = {15: {"opts": ["0°", "90°", "180°", "360°"]}}
KEY = {
    1: ("b", "DRUKREF 03 is realised on ITRF 2000 (epoch 2003)."), 2: ("a", "Total stations measure angles and distances together."), 3: ("c", "Least squares adjustment."),
    4: ("a", "EPSG:5266 - DRUKREF 03 / Bhutan National Grid."), 5: ("b", "GNSS gives ellipsoidal heights."), 6: ("a", "Geoid undulation over Bhutan is negative, so the ellipsoid lies above the geoid."),
    7: ("a", "Plane vs geodetic surveying - whether the earth's curvature is considered."), 8: ("b", "Work from whole to part."), 9: ("d", "WCB ranges 0° to 360°."),
    10: ("a", "Reconnaissance."), 11: ("d", "Traverses form networks of lines and points and densify control."), 12: ("b", "A traverse closing on a known station is closed."),
    14: ("b", "GRS 80."), 15: ("b", "Central meridian 90° E."), 16: ("b", "L1 and L2."),
    17: ("c", "Dual frequency removes most ionospheric delay and speeds ambiguity resolution."), 18: ("a", "0.25 mm × 25,000 = 6.25 m."), 19: ("d", "3 mm + 2 mm/km × 5 km = 13 mm."),
    20: ("b", "Four satellites (x, y, z and clock)."), 22: ("b", "Sentinel-2 visible and NIR bands are 10 m."), 23: ("b", "Network analysis."),
    24: ("b", "Spatial analysis (overlay)."), 26: ("d", "Optical sensors capture high-resolution imagery."), 27: ("c", "LiDAR gives precise elevation data, even under vegetation."),
    }
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "The national agency responsible for cadastral survey, Thram and land administration in Bhutan is the", ["National Land Commission Secretariat (NLCS)", "Department of Roads", "National Statistics Bureau", "Department of Forests and Park Services"], "a",
            "NLCS manages cadastral surveying, geodesy, mapping and land records."),
    new_mcq(2, T, "Orthometric height (H), ellipsoidal height (h) and geoid undulation (N) are related by", ["H = h - N", "H = h + N", "H = N - h", "H = h × N"], "a",
            "Orthometric height = ellipsoidal height minus geoid undulation."),
    new_mcq(3, T, "In a closed traverse, the sum of interior angles of a polygon with n sides should equal", ["(n - 2) × 180°", "(n + 2) × 180°", "n × 90°", "360° always"], "a",
            "Interior angles sum to (n - 2) × 180°; the difference is the angular misclosure."),
    new_mcq(4, T, "A Real-Time Kinematic (RTK) GNSS survey typically achieves horizontal accuracy of about", ["1-2 cm", "1-2 m", "5-10 m", "50 m"], "a",
            "RTK with a nearby base or network gives centimetre-level accuracy."),
    new_mcq(5, T, "The process of converting a scanned paper map into vector features by tracing is called", ["digitising", "geocoding", "resampling", "interpolation"], "a",
            "Digitising captures points, lines and polygons from scanned or paper maps."),
    new_mcq(6, T, "Rectifying an aerial image to remove relief displacement and tilt produces a(n)", ["orthophoto", "oblique photo", "stereo pair", "contour map"], "a",
            "Orthorectification with a DEM gives a map-accurate orthophoto."),
    saq(1, T, """In the precision survey using the Total Station, explain the process of converting the ground distance into the map distance. In the case scenario, the slope distance (ground distance) provided by total station is 1000 m. Following values are given for the corrections: atmospheric correction 0.062; MSL correction -0.277; projection correction 0.001. Deduce the map distance using the given correction values. (4 marks)""",
        [("Process: measured slope distance → atmospheric (temperature/ pressure) correction → reduce to horizontal → reduce to MSL/ ellipsoid (height correction) → apply projection scale factor → grid (map) distance", 2), ("Calculation: 1000 + 0.062 - 0.277 + 0.001 = 999.786 m", 2)],
        "Process: the total station measures a slope distance; apply instrument/ prism constants and the atmospheric (temperature and pressure) correction; reduce the slope distance to horizontal using the vertical angle; reduce the horizontal distance to the reference surface (mean sea level/ ellipsoid) using the height correction; then multiply by the projection scale factor (projection correction) to get the grid (map) distance. Calculation with the given corrections: 1000 + 0.062 - 0.277 + 0.001 = 999.786 m.", marks=4),
    saq(2, T, "Explain the principle of least squares adjustment in surveying. Describe how it is used to improve the accuracy of measurements and provide an example scenario where least squares adjustment would be necessary. (4 marks)",
        [("Principle: the most probable values are those that minimise the sum of the squares of the (weighted) residuals; redundant observations, weights by precision", 1.5), ("Use: distributes errors rigorously, detects blunders, gives precision estimates/ error ellipses", 1.5), ("Example: control network (triangulation/ traverse/ GNSS network or levelling loop) with redundant observations", 1)],
        "Least squares adjustment is based on the principle that, when there are more observations than unknowns, the most probable values of the unknowns are those that make the sum of the squares of the weighted residuals (observed minus adjusted values) a minimum; observations are weighted by their precision. It improves accuracy by distributing errors rigorously across all observations instead of arbitrarily, detecting blunders through residual analysis, and giving statistical precision of the adjusted coordinates (standard deviations, error ellipses). Example: adjusting a geodetic control network of GNSS baselines or a closed traverse/ levelling network with redundant measurements before using it for cadastral or engineering surveys.", marks=4),
    saq(3, T, "Discuss the significance of the National Spatial Data Infrastructure (NSDI) in the context of GIS data standards, management, sharing and accessibility. Explain how NSDI promotes collaboration among various organizations and levels of government. (4 marks)",
        [("NSDI: policies, standards, technology, people and institutional framework for producing, managing and sharing spatial data", 1), ("Significance: common standards (datum, metadata, formats), avoids duplication, quality data, catalogue/ geoportal access, cost saving", 1.5),
         ("Collaboration: data-sharing agreements, coordination committee/ lead agency (NLCS), common base maps, interoperability across ministries, dzongkhags, thromdes, private sector", 1.5)],
        "An NSDI is the framework of policies, standards, technology, institutions and people that enables spatial data to be produced, managed, shared and used across a country. Significance: common standards (DRUKREF 03 datum, metadata and data formats) make data compatible and reliable; it avoids duplicated data collection and saves cost; data are documented, quality-checked and kept up to date; and a geoportal/ catalogue makes data easy to find and access. Collaboration: a coordinating body (e.g. NLCS) and data-sharing policies define who produces which fundamental datasets (topography, cadastre, roads, hydrology); ministries, dzongkhags, thromdes, academia and private firms share and reuse data through interoperable services, supporting joint planning and decision-making.", marks=4),
    saq(4, T, "Compare and contrast the Global Navigation Satellite System (GNSS) with the traditional land surveying methods. Discuss the advantages and limitations of using GNSS for positioning and mapping. (4 marks)",
        [("Comparison: GNSS - satellite-based absolute/ relative positioning, no line of sight between stations, global datum; traditional - angles/ distances/ levels with total station/ level, needs intervisibility, local", 1.5),
         ("Advantages: speed, all-weather/ day-night, long baselines, consistent accuracy (RTK cm), fewer people, direct coordinates", 1.5), ("Limitations: sky view needed - fails under canopy, deep valleys, urban canyons, multipath; ellipsoidal heights need geoid model; equipment cost; signal outages", 1)],
        "GNSS determines positions from satellite signals - absolute or relative (static, RTK) positioning - with no need for line of sight between ground stations, giving coordinates directly in a global datum. Traditional methods (total station, theodolite, levelling) measure angles, distances and height differences between intervisible stations and build up positions step by step. Advantages of GNSS: fast, works day and night in most weather, long baselines, consistent centimetre-level accuracy with RTK/ static methods, fewer field staff, easy integration with GIS. Limitations: needs open sky - poor under dense forest, in deep Himalayan valleys and near buildings (multipath, few satellites); heights are ellipsoidal and need a geoid model for orthometric heights; costly equipment and correction services; vulnerable to signal interference. Total stations remain better for detailed, obstructed or very precise local work.", marks=4),
    dict(saq(5, T, """a) What is a benchmark in levelling? (1 mark)
b) The staff readings at a benchmark (RL 100.000 m) and a new point are a backsight of 1.450 m and a foresight of 2.180 m. Find the reduced level of the new point using the height of instrument method. (3 marks)""",
        [("a) Fixed reference point of known elevation (RL) above datum (MSL), used to start/ close levelling", 1), ("b) HI = 100.000 + 1.450 = 101.450 m; RL = 101.450 - 2.180 = 99.270 m", 3)],
        """a) A benchmark is a fixed, permanent reference point whose reduced level (elevation above datum, e.g. mean sea level) is known, used to start and close levelling work.
b) Height of instrument = RL of BM + BS = 100.000 + 1.450 = 101.450 m. RL of new point = HI - FS = 101.450 - 2.180 = 99.270 m.""", marks=4), real=False, new=True),
]
C1 = """CASE I
Imagine being the in-charge of Surveying and Mapping at NLCS. The government has presented an urgent requirement to provide specific data and information essential for conducting a prefeasibility study for a hydro power construction project. The following details encompass the required information and project deliverables: detailed topographic data and information at a scale of 1:1000; vertical and horizontal accuracy of 0.5 meters; contour interval of 1 meter; the designated Area of Interest (AOI) contains sections covered by dense vegetation; the AOI spans 5 square kilometers; the project must be completed within a one-month timeline."""
C2 = """CASE II
Many agencies including the NLCS has a rich repository of geospatial data and information, encompassing various aspects such as environment, topography, infrastructure, cadastral details, and more. Despite the wealth of available data, a significant portion remains underutilized, failing to seamlessly integrate into our day-to-day operations and planning processes."""
C3 = """CASE III
You've been tasked with establishing a functional land registration system, known as the 'Land Titling Project,' in a country lacking legal land records. The government has outlined the following project goals: survey of cadastral boundaries based on established geodetic control points; ensure cadastral boundaries with a precision of less than 10 cm; develop a Thram (land title certificate) containing owner and landholding details, guided by your recommendations; ensure compatibility between cadastral and Thram data for seamless integration; address security concerns to safeguard datasets against theft and accidents."""
Q += case("survey2023", 1, T, C1, items=[
    ("Your task is to formulate a comprehensive project proposal that addresses these stipulated tasks, shedding light on your chosen methodology, technical approach, and strategic considerations. This response should aptly demonstrate your proficiency in survey engineering, adeptness in project management, and adept problem-solving abilities.", 25,
     [("Methodology choice justified: airborne/ UAV LiDAR (penetrates vegetation for bare-earth DTM) with photogrammetry/ orthophoto; GNSS ground control and check points; total station/ GNSS RTK infill under dense canopy", 8), ("Technical specs: DRUKREF 03, ground control density, flight planning (point density e.g. ≥8 pts/m², overlap), processing (classification, DTM, 1 m contours), accuracy check vs 0.5 m (RMSE)", 7),
      ("Project management: work plan/ Gantt for 1 month (planning, permits, control, acquisition, processing, QC, delivery), team, equipment, budget, logistics/ weather", 6), ("Risks and mitigation (monsoon/ cloud, flight permits, terrain, equipment failure), deliverables (DTM, contours, orthophoto, report, metadata)", 4)],
     "Objective: deliver 1:1000 topographic mapping with 1 m contours and 0.5 m accuracy over 5 km² within one month, including densely vegetated areas. Methodology: (1) establish ground control with GNSS static/ RTK tied to the DRUKREF 03 network; (2) because of dense vegetation, use UAV (or airborne) LiDAR, which penetrates gaps in the canopy to give a bare-earth terrain model, combined with UAV photogrammetry for an orthophoto; plan flights with enough point density (e.g. at least 8-10 points/m²) and image overlap (80/70%); (3) supplement in very dense or steep areas with total station/ RTK ground survey; (4) process: point-cloud classification, DTM generation, 1 m contours, orthophoto, feature extraction (rivers, roads, structures); (5) quality control with independent check points - vertical and horizontal RMSE within 0.5 m. Project management: one-month schedule - week 1 planning, permissions (flight clearance), reconnaissance and control; week 2 data acquisition; week 3 processing; week 4 QC, cartography and delivery; team (survey engineer lead, GNSS team, UAV pilots, data processors), equipment and budget. Risks: monsoon cloud and rain (schedule flexibility, LiDAR works in poorer light), flight permits, rugged terrain and access, equipment failure (back-up batteries/ units), safety. Deliverables: DTM/ DSM, 1 m contour map at 1:1000, orthophoto, control point reports, accuracy report and metadata in DRUKREF 03."),
])
Q += case("survey2023", 2, T, C2, items=[
    ("What factors could be attributed to this underutilization? How profound is the potential impact of unlocking the power of geospatial information across social, economic, and environmental dimensions? In consideration of these matters, present a comprehensive project proposal designed to harness geospatial information effectively, thereby enhancing evidence-based decision-making in the country.", 25,
     [("Factors: data silos and no sharing policy, lack of standards/ metadata, outdated or poor-quality data, limited awareness and skills, weak infrastructure/ geoportal, licensing/ cost, lack of leadership/ coordination", 7), ("Impacts: social (health, education, disaster response), economic (planning, infrastructure, agriculture, tourism, land markets), environmental (forest, climate, hazard mapping)", 6),
      ("Proposal: objectives, NSDI/ geoportal, data-sharing policy and standards, capacity building, use cases/ pilots with agencies, institutional arrangement, timeline, budget, M&E, sustainability", 12)],
     "Factors: data held in agency silos with no data-sharing policy or agreements; lack of common standards, metadata and quality control; outdated datasets; low awareness among decision-makers of what spatial data can do; shortage of GIS skills in many agencies; weak ICT infrastructure and no single access point (geoportal); unclear licensing and cost; weak coordination. Impact: social - better targeting of health, education and social services, faster disaster response; economic - better infrastructure and urban planning, agriculture, hydropower and tourism, efficient land markets and revenue; environmental - forest and land-cover monitoring, climate adaptation, landslide and flood hazard mapping. Proposal 'Geo-enabled Bhutan': objective - make authoritative geospatial data accessible and used in planning. Components: (1) national geospatial data policy and sharing agreements under an NSDI coordinated by NLCS; (2) standards, metadata and a quality framework; (3) a national geoportal with web services and open data where possible; (4) capacity building for agency staff and decision-makers; (5) pilot use cases with ministries (e.g. school mapping, disaster risk, land-use planning) to demonstrate value; (6) governance - steering committee, focal points in each agency; timeline 3 years, budget, M&E indicators (datasets shared, users, decisions supported) and sustainability through government funding."),
])
Q += case("survey2023", 3, T, C3, items=[
    ("Based on these requirements, please provide a comprehensive project proposal for the successful execution of the 'Land Titling Project'.", 25,
     [("Legal/ institutional set-up: land law, adjudication procedures, land registry authority, public awareness, dispute resolution", 5), ("Survey: densify geodetic control (GNSS CORS/ static), boundary demarcation with owners and neighbours, RTK GNSS/ total station to <10 cm, monumentation, QC", 7),
      ("Thram design: unique plot ID, owner (CID), land type/ category, area, location, map extract, rights/ encumbrances, signatures/ security features", 5), ("Integration: common plot ID linking cadastral GIS and Thram database, LIS with validation rules", 4), ("Data security: backups (off-site/ cloud), access control, encryption, audit trail, disaster recovery, physical security", 4)],
     "1. Legal and institutional foundation: enact land registration rules, set up a land registry authority, define adjudication procedures and an appeals/ dispute mechanism, and run public awareness. 2. Geodetic control: densify control points from the national network (GNSS static/ CORS) so all surveys are in one datum (e.g. DRUKREF 03-type national grid). 3. Cadastral survey: systematic adjudication village by village - owners and neighbours point out boundaries in the presence of local leaders; survey corners by RTK GNSS or total station to better than 10 cm, place boundary monuments, compute areas, check closure and do quality control. 4. Thram (title certificate): unique plot ID, owner's name and citizen ID, land category and use, area, location (dzongkhag/ gewog/ village), plot map extract, rights and encumbrances (mortgage, lease), date and authorised signatures, with security features. 5. Integration: a land information system where the cadastral GIS and the Thram database share the unique plot ID as the key, with validation rules so that any transfer or subdivision updates both together. 6. Security: role-based access and user authentication, encryption, audit trails, regular backups stored off-site and in the cloud, disaster recovery plan, fire-proof storage and digitisation of paper records. 7. Project management: phased work plan, staffing and training, budget, pilot area, monitoring indicators (parcels surveyed, titles issued, disputes resolved) and sustainability."),
])
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 5, "marks_each": 4, "answer_any": None},
    {"title": "Section B: Case studies (answer any TWO)", "type": "passage", "count": 3, "marks_each": 25, "answer_any": 2},
]
