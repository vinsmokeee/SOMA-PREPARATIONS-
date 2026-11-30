"""ME Technical Paper III (Subject Specialisation Paper), GIS, BCSE 2022 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2025 GIS paper (the latest), so it is ADDED to the pattern (30 MCQ, 4 short answers x 5,
two 50-mark cases, answer one). Re-layout: short answer 4 printed no part marks - three terms marked a) 2, b) 1.5, c) 1.5.
Each case is one 50-mark question (as printed, and as in GIS 2023 and GIS 2025 Case II).
Fixed: MCQ 15 option a) printed "Spatial Data Interface" - corrected to "Spatial Data Infrastructure" (the intended answer).
Replaced by new MCQs (marked new): 5 (benefit of GIS, "best response" - several options are defensible), 11 (scale
error - depends on the plotting accuracy assumed: 0.25 mm gives 6.25 m, 0.5 mm gives 12.5 m), 12 (why models are never
perfect - two or more options are defensible), 24 (GPS statement - both c) and d) can be read as incorrect).
Repeats: none (checked against the live GIS bank; MCQ 13, 22 and 30 are only similar in wording).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, GIS): BCSE 2022, batch 1"
GROUP_TAG = "gis2022"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "gis"
ADDS_TO_PAPER = True  # 2025 is the latest GIS paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2022 Main Examination, Technical Paper III, GIS", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "GIS"

MCQ = r"""[
 {
  "n": 1,
  "stem": "Which of the following statements is TRUE about the capabilities of GIS?",
  "opts": [
   "Data capture and preparation",
   "Data management, including storage and maintenance",
   "Data manipulation and analysis",
   "All of the above"
  ]
 },
 {
  "n": 2,
  "stem": "Which of the following represents the correct set of coordinate classification in GIS?",
  "opts": [
   "Spherical, projected systems",
   "Geographic, projected systems",
   "Geographic, spherical systems",
   "Geographic, geometric systems"
  ]
 },
 {
  "n": 3,
  "stem": "What are the two abstractions of real Objects in GIS?",
  "opts": [
   "Discrete, Continuous",
   "Integer, Float",
   "Char, String",
   "Long, Double"
  ]
 },
 {
  "n": 4,
  "stem": "Which are the two approaches to represent GIS?",
  "opts": [
   "Map based, boundary based",
   "Line based, Polygon based",
   "Vector based, Raster based",
   "Layer based, Feature based"
  ]
 },
 {
  "n": 5,
  "stem": "Which of the following can be considered as a benefit of GIS? (Choose the best response)",
  "opts": [
   "Data sharing",
   "Accurate data information",
   "Maintaining geo-spatial data",
   "Presence of data retrieval service"
  ]
 },
 {
  "n": 6,
  "stem": "By Spatial data, we mean the data that has______________.",
  "opts": [
   "complex values",
   "positional values",
   "graphic values",
   "decimal values"
  ]
 },
 {
  "n": 7,
  "stem": "_________________ is a specific type of information resulting from the interpretation of spatial data.",
  "opts": [
   "Geo-referenced data",
   "Geospatial data",
   "Geoinformation",
   "Numeric data"
  ]
 },
 {
  "n": 8,
  "stem": "What consists of a horizontal and vertical location of certain points by liner and angular measurements and is made to determine the natural features of the country such as rivers, streams etc.?",
  "opts": [
   "Cadastral surveying",
   "Engineering Surveying",
   "Topographical surveying",
   "All of the above"
  ]
 },
 {
  "n": 9,
  "stem": "Which one of the following is NOT TRUE in terms of data capture process?",
  "opts": [
   "Data can be collected from various sources",
   "Data can contain errors",
   "Gross errors need to be removed before using data",
   "Data does not contain any variation in the measurement"
  ]
 },
 {
  "n": 10,
  "stem": "The cadastral maps, topographical maps and city plans come under the category of",
  "opts": [
   "large scale maps.",
   "small scale maps.",
   "medium scale maps.",
   "All of the above"
  ]
 },
 {
  "n": 11,
  "stem": "If a map has a scale of 1:25,000, what is the scale error of such map?",
  "opts": [
   "12.5 m",
   "25.0 m",
   "6.25 m",
   "3.13 m"
  ]
 },
 {
  "n": 12,
  "stem": "In the complex real world our model can never be perfect, which one of the following is a reason for same?",
  "opts": [
   "Limitation on amount of data that can be stored",
   "Limitation on the detail we can capture",
   "Lack of software capabilities",
   "Limitation of time"
  ]
 },
 {
  "n": 13,
  "stem": "Which one of the following is NOT TRUE?",
  "opts": [
   "Geodatabase is not the same thing as a GIS.",
   "Geodatabase is the same thing as a GIS.",
   "GIS knows about spatial reference system.",
   "Geographic phenomena can have point, line and area or image characteristics."
  ]
 },
 {
  "n": 14,
  "stem": "A data model describes the",
  "opts": [
   "positional accuracy of the data.",
   "location and the algorithms of the data.",
   "content, structure and meaning of the data.",
   "None of the above"
  ]
 },
 {
  "n": 15,
  "stem": "_____________________provides users with facilities for finding, viewing, downloading and processing of data.",
  "opts": [
   "Spatial Data Interface",
   "Temporal Accuracy",
   "Logical Consistency",
   "Geodatabases"
  ]
 },
 {
  "n": 16,
  "stem": "Which type of geodatabase can have multiple editors but only if they work on different parts of the data?",
  "opts": [
   "File geodatabase",
   "Personal geodatabase",
   "Microsoft database",
   "Enterprise database"
  ]
 },
 {
  "n": 17,
  "stem": "The DRUKREF 03, the National Geodetic Reference Datum in Bhutan is equivalent to:",
  "opts": [
   "New Everest",
   "Transverse Mercator",
   "WGS84",
   "Lambart Conformal Conic"
  ]
 },
 {
  "n": 18,
  "stem": "Which of the following method is used to align an unreferenced dataset with one that has spatial reference information?",
  "opts": [
   "Re-projecting",
   "Scaling",
   "Defining projections",
   "Georeferencing"
  ]
 },
 {
  "n": 19,
  "stem": "Which one of the following define Contour interval (CI)?",
  "opts": [
   "The vertical distance between two consecutive contours.",
   "The horizontal distance between two consecutive contours.",
   "The vertical distance between two points on same contour.",
   "The horizontal distance between two points on same contour."
  ]
 },
 {
  "n": 20,
  "stem": "EDM stands for:",
  "opts": [
   "Errorless Distance Measurement",
   "Electronic Direct Measurement",
   "Electronic Distance Measurement",
   "Errorless Direct Measurement"
  ]
 },
 {
  "n": 21,
  "stem": "An acre of land is equal to ___________________.",
  "opts": [
   "43,560 square feet",
   "107,639 square feet",
   "43,560 square meters",
   "107,639 square meters"
  ]
 },
 {
  "n": 22,
  "stem": "Which of the following is NOT a principle of remote sensing?",
  "opts": [
   "Interaction of energy with satellite",
   "Electromagnetic energy",
   "Electro-magnetic spectrum",
   "Interaction of energy with atmosphere"
  ]
 },
 {
  "n": 23,
  "stem": "The satellite observations made over the same area on different dates to monitor the ground features like crop growth is called:",
  "opts": [
   "Temporal resolution",
   "Radiometric resolution",
   "Spatial resolution",
   "Spectral resolution"
  ]
 },
 {
  "n": 24,
  "stem": "Select the INCORRECT statement from the following, regarding GPS.",
  "opts": [
   "The satellite constellation of GPS consists of 24 satellites.",
   "GPS can provide three-dimensional positioning system.",
   "A TRANSIT user at the equator can obtain a position fix at an average of about 10 minutes.",
   "In GPS, satellites are placed in orbits with orbital radius approximately of 1500 Km."
  ]
 },
 {
  "n": 25,
  "stem": "To uniquely determine the position of the user using GPS, one needs to receive signals from at least ____________.",
  "opts": [
   "2 satellites",
   "3 satellites",
   "4 satellites",
   "1 satellite"
  ]
 },
 {
  "n": 26,
  "stem": "Cartography mainly deals with which of the functionality of GIS?",
  "opts": [
   "Spatial data capture and preparation",
   "Spatial data analysis",
   "Spatial data storage and maintenance",
   "Spatial data presentation"
  ]
 },
 {
  "n": 27,
  "stem": "Conversion of maps from one scale to another may lead to problems of _____________.",
  "opts": [
   "visualization",
   "cartographic generalization",
   "map characteristics",
   "map representation"
  ]
 },
 {
  "n": 28,
  "stem": "Which of the following overlay methods would you use to calculate the length of road within a forest polygon?",
  "opts": [
   "Union",
   "Point-In-Polygon",
   "Erase",
   "Line-In-Polygon"
  ]
 },
 {
  "n": 29,
  "stem": "The major problem encountered in map making is that",
  "opts": [
   "it is tedious and time consuming.",
   "there is a lack of international standardization.",
   "it is impossible to show true size and shape on the same map.",
   "there are no major problems."
  ]
 },
 {
  "n": 30,
  "stem": "The term CORS refers to",
  "opts": [
   "continuously operating reference switching.",
   "connection-oriented reference station.",
   "continuously operating reference station.",
   "None of the above"
  ]
 }
]"""
FIX = {15: {"opts": ["Spatial Data Infrastructure", "Temporal Accuracy", "Logical Consistency", "Geodatabases"]}}
KEY = {
    1: ("d", "GIS captures, manages, analyses and presents spatial data."), 2: ("b", "Coordinate systems are geographic (latitude/ longitude) or projected (x, y)."),
    3: ("a", "Real-world objects are abstracted as discrete objects or continuous fields."), 4: ("c", "Vector and raster are the two data representations."),
    6: ("b", "Spatial data carry position (location) as well as attributes."), 7: ("c", "Geoinformation is information obtained by interpreting/ processing spatial data."),
    8: ("c", "Topographical surveys fix horizontal and vertical positions to map natural features such as rivers and hills."),
    9: ("d", "All measurements contain some variation (error); the statement that they do not is false."),
    10: ("a", "Cadastral maps, topographical sheets and city plans are large-scale maps."),
    13: ("b", "A geodatabase is a data store; a GIS is the whole system (software, data, people, methods)."),
    14: ("c", "A data model describes the content, structure and meaning of data."),
    15: ("a", "A spatial data infrastructure (SDI) gives users services to find, view, download and process data."),
    16: ("a", "A file geodatabase allows several editors at once only if they edit different datasets."),
    17: ("c", "DRUKREF 03 is based on ITRF/ GRS80, which for mapping is practically the same as WGS84."),
    18: ("d", "Georeferencing aligns unreferenced data to referenced data using control points."),
    19: ("a", "Contour interval is the vertical distance between consecutive contours."), 20: ("c", "Electronic Distance Measurement."),
    21: ("a", "1 acre = 43 560 sq ft (about 4047 m²)."),
    22: ("a", "Energy interacts with the atmosphere and the earth's surface; 'interaction with the satellite' is not a principle."),
    23: ("a", "Repeat observation of the same area over time is temporal resolution."),
    25: ("c", "Four satellites are needed to solve x, y, z and the receiver clock error."), 26: ("d", "Cartography is about presenting spatial data as maps."),
    27: ("b", "Changing scale requires cartographic generalisation."), 28: ("d", "Line-in-polygon overlay gives the length of lines within polygons."),
    29: ("c", "No flat map can show true size and true shape together."), 30: ("c", "Continuously Operating Reference Station."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Which GIS operation combines layers such as soil, slope and land use to find areas that meet all the conditions for a new school site?",
            ["Overlay analysis", "Geocoding", "Digitising", "Writing metadata"], "a",
            "Overlay analysis combines several layers to find locations that satisfy all criteria (site suitability)."),
    new_mcq(2, T, "On a map at a scale of 1:50,000, a line 0.2 mm wide represents a width on the ground of", ["0.5 m", "5 m", "10 m", "20 m"], "c",
            "0.2 mm × 50 000 = 10 000 mm = 10 m."),
    new_mcq(3, T, "A GIS data model is always a simplification of reality mainly because",
            ["the real world is infinitely complex, so only selected features and detail can be represented", "computers cannot store coordinates",
             "GIS software cannot display maps", "spatial data never have attributes"], "a",
            "Modelling selects and generalises; the real world has more detail than any model can hold."),
    new_mcq(4, T, "GPS satellites orbit the earth at an altitude of about", ["500 km", "2 000 km", "20 200 km", "35 786 km"], "c",
            "GPS satellites are in medium earth orbit at about 20 200 km (orbital radius about 26 600 km); 35 786 km is geostationary."),
    saq(1, T, "What is the difference between Geo-coding and Georeferencing? Explain with the help of examples. (5 marks)",
        [("Geocoding: converting addresses/ place names/ descriptions into coordinates (points on a map), with an example", 2),
         ("Georeferencing: assigning real-world coordinates to a raster/ scanned map/ image (or CAD data) using control points and a transformation, with an example", 2),
         ("Difference: geocoding locates tabular/ text records; georeferencing aligns a whole dataset to a coordinate system", 1)],
        "Geocoding is the process of converting a description of a location - a street address, house number, place name or postal code - into geographic coordinates so that it can be shown as a point on a map. Example: a table of patients' house addresses is matched against a reference road or building layer to produce a point layer of cases for disease mapping. Georeferencing is the process of assigning real-world coordinates to a dataset that has none, such as a scanned paper map, an aerial photograph or an unreferenced satellite image, by identifying ground control points (road junctions, bridges) with known coordinates and applying a transformation (affine or polynomial), then resampling. Example: scanning an old topographic sheet and georeferencing it to DRUKREF 03 so that it overlays correctly on recent imagery. The difference: geocoding turns text or tabular location descriptions into map features, while georeferencing places a whole map or image into a coordinate system."),
    saq(2, T, "Name the two data structures that have the capacity to hold spatial data. Write some of the advantages and disadvantages of using those two data structures or models. (5 marks)",
        [("Names: vector and raster", 1),
         ("Vector advantages (compact storage, precise positions/ boundaries, topology, good for networks and cartographic output, attributes per feature) and disadvantages (complex structure, overlay analysis computationally heavy, poor for continuous data)", 2),
         ("Raster advantages (simple structure, easy overlay/ map algebra, suits continuous data and imagery, modelling) and disadvantages (large files, resolution-dependent accuracy, blocky output, poor for networks/ topology)", 2)],
        "The two data structures are vector and raster. Vector represents features as points, lines and polygons defined by coordinates. Advantages: compact storage; precise positions and sharp boundaries; topology (connectivity, adjacency) can be stored, which suits networks such as roads and rivers; each feature has its own attribute record; good-quality cartographic output. Disadvantages: a more complex data structure; overlay and spatial analysis are computationally more demanding; not well suited to continuously varying data such as elevation or rainfall. Raster represents space as a grid of cells, each holding a value. Advantages: a simple structure; overlay and map algebra are easy and fast; well suited to continuous data, satellite imagery and surface modelling (DEMs, slope). Disadvantages: large file sizes, especially at fine resolution; positional accuracy limited by cell size; blocky appearance; poor for network analysis and for storing topology and many attributes."),
    saq(3, T, "Define map scale. Distinguish between large-scale map and small-scale map? Give examples. (5 marks)",
        [("Map scale: ratio between a distance on the map and the corresponding distance on the ground (e.g. 1:50 000); stated as representative fraction, verbal or graphic (bar) scale", 1.5),
         ("Large-scale: small ground area, more detail, larger RF (e.g. 1:500-1:10 000); small-scale: large area, less detail, generalised, smaller RF (e.g. 1:250 000-1:1 000 000 and smaller)", 2),
         ("Examples: large-scale - cadastral maps, city/ town plans, site plans; small-scale - atlas/ world maps, national or regional maps, wall maps", 1.5)],
        "Map scale is the ratio between a distance measured on the map and the corresponding distance on the ground. It can be shown as a representative fraction (1:50 000, meaning 1 cm on the map is 50 000 cm or 0.5 km on the ground), as a verbal statement (1 cm to 0.5 km) or as a graphic (bar) scale. A large-scale map has a large representative fraction (a small denominator, e.g. 1:500 to 1:10 000): it covers a small area of ground and shows features in great detail and close to their true shape. A small-scale map has a small representative fraction (a large denominator, e.g. 1:250 000, 1:1 000 000 or smaller): it covers a large area, shows less detail and features are generalised or shown by symbols. Examples of large-scale maps: cadastral (land parcel) maps, town and city plans, building site plans. Examples of small-scale maps: world and atlas maps, a map of the whole of Bhutan or of South Asia, wall maps. Medium-scale topographic sheets (1:25 000 to 1:50 000) lie in between."),
    saq(4, T, """Explain the following terms:
a) Spatial data (2 marks)
b) Attribute data (1.5 marks)
c) Meta data (1.5 marks)""",
        [("a) Data describing location, shape and spatial relationships of features, referenced to a coordinate system; points, lines, polygons or raster cells (e.g. location of schools)", 2),
         ("b) Non-spatial descriptive information about features, stored in tables and linked to them (e.g. school name, enrolment)", 1.5),
         ("c) Data about data: source, date, coordinate system, accuracy, scale/ resolution, lineage, custodian, use constraints", 1.5)],
        """a) Spatial data (geospatial data) describe where features are - their location, shape and size - and their spatial relationships, referenced to a coordinate system. They are stored as vector points, lines and polygons or as raster cells; for example the locations of schools, the alignment of a road or the boundary of a gewog.
b) Attribute data are the non-spatial, descriptive characteristics of features, stored in tables and linked to the spatial features by a common ID; for example a school's name, type and number of students, or a road's surface type and width.
c) Metadata are 'data about data': they describe a dataset's content, source, date of capture, coordinate system and datum, scale or resolution, accuracy, lineage (processing steps), the agency responsible and conditions of use, so that users can judge whether the data are fit for their purpose."""),
]
C1 = """CASE I
Solid Waste Management (SWM) is an integral part of public health and environmental control. Improper handling of Solid waste leads to both economic and environmental sufferings. SWM includes control of generation, storage, collection, transport, processing and disposal of waste. Almost all factors related to SWM has both spatial and non-spatial components and various interventions were put in place but there is need to identify new landfill site to address those issues."""
C2 = """CASE II
National Land Commission Secretariat (NLCS) has developed a web map application called Druk-One-Map. Currently, the application only caters the navigation of the trek routes in the country which can be used by the citizens and the tourist. In future, the Druk-One-Map aims to be the single platform for accessing any geospatial data apart from its current navigation functions."""
Q += case(GROUP_TAG, 1, T, C1, items=[
    ("In this context, discuss how you would use Geographic Information System (GIS) and Remote sensing technology to help identify the new landfill site in the capital city.", 50,
     [("Define the problem and siting criteria with stakeholders (municipality, environment agency, health): exclusion and suitability factors from national regulations and accepted guidelines", 8),
      ("Data collection: satellite imagery/ LULC, DEM (slope, aspect, drainage), geology/ soils and groundwater, rivers/ streams, settlements, roads, protected areas/ forests, land ownership (cadastre), airport, waste generation and collection points; common coordinate system (DRUKREF 03)", 10),
      ("Remote sensing: classify current land use/ land cover, map settlements and water bodies, update with high-resolution images/ drones; DEM-derived slope and drainage", 6),
      ("GIS analysis: buffers (exclusion zones around rivers, settlements, roads, airport, protected areas), reclassify factors, weight them (AHP/ multi-criteria evaluation) and weighted overlay to produce a suitability map; mask unsuitable land; minimum area", 14),
      ("Rank candidate sites: haul distance/ network analysis from collection points, accessibility, capacity and lifespan, land ownership, visibility/ wind direction; field verification and geotechnical tests", 8),
      ("Outputs and decision: suitability maps and report, public consultation, environmental assessment/ clearance, monitoring the chosen site", 4)],
     "1. Define the objective and criteria. With the city authority, the environment agency, the health sector and the land commission, agree the exclusion criteria (areas where a landfill cannot be placed) and the suitability factors, based on national waste-management regulations and accepted siting guidelines: distance from rivers, streams and springs, from settlements, schools and hospitals, from roads (close enough for access but not on them), from the airport, protected areas and religious and cultural sites; gentle slope; stable geology, low-permeability soil and deep groundwater; land ownership (government land preferred); enough area for the planned lifespan; wind direction and visibility.\n2. Collect and prepare data in one coordinate system (DRUKREF 03) in a geodatabase: recent high-resolution satellite imagery or drone images, land use/land cover, a DEM, geology and soil maps, hydrology (rivers, streams, springs, wells), settlements and buildings, roads, cadastral land ownership, protected areas and forests, the airport, population and waste generation by zone and the location of collection points and the existing landfill.\n3. Use remote sensing: classify the imagery into land use/land cover classes to map current settlements, agriculture, forest and water; detect recent construction; derive slope, aspect, flow accumulation and drainage from the DEM; identify landslide and flood-prone areas.\n4. GIS analysis: create buffers around rivers, settlements, roads, the airport and protected areas as exclusion zones; remove slopes that are too steep and unstable or flood-prone land; reclassify each remaining factor into suitability scores; weight the factors with the analytic hierarchy process (pairwise comparison by experts) and run a weighted overlay to produce a suitability map; mask out excluded areas and keep only patches large enough for the required capacity.\n5. Rank candidate sites: use network analysis to compute haul distance and travel time from collection points (transport cost), check road access, capacity and lifespan, ownership and compensation, visibility from settlements and prevailing wind; carry out field visits, geotechnical and groundwater tests on the best two or three sites.\n6. Outputs and decision: suitability and candidate-site maps with a report for decision makers; public consultation with nearby communities; environmental impact assessment and clearance for the selected site; and later use GIS and imagery to monitor the site (leachate, expansion, land-use changes around it). Integrating spatial and non-spatial data in this way makes the selection transparent, repeatable and defensible."),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    ("As a GIS officer, you are assigned to carry out work on this web mapping project. What could be your roles and responsibility as a GIS officer in executing the project? Briefly outline the general methodology to develop web application.", 50,
     [("Roles: requirement gathering with users and agencies; data collection, quality control, standardisation and integration (projection DRUKREF 03, metadata); database design and management; map design/ cartography; publishing services; coordinating with developers/ IT; testing; documentation, training and user support; data sharing agreements and security; maintenance and updates", 20),
      ("Methodology: requirements analysis and planning (users, functions, data, budget, platform: open source vs commercial)", 6),
      ("System design: architecture (client, web/ map server, spatial database), data model, user interface/ wireframes, standards (OGC WMS/ WFS, REST APIs)", 8),
      ("Data preparation and services: clean, convert, tile/ cache basemaps, publish map services; development of front end (JavaScript mapping libraries) and back end", 8),
      ("Testing (functionality, performance, mobile, security), deployment, user training, feedback, maintenance and updates", 8)],
     "Roles and responsibilities of the GIS officer: (1) Gather requirements from users (citizens, tourists, government agencies) and plan with the project team which data and functions are needed; (2) identify, collect and obtain geospatial data from agencies through data-sharing arrangements; (3) check and clean the data, standardise it to one coordinate system (DRUKREF 03), attribute schema and naming, and prepare metadata; (4) design and manage the spatial database (e.g. an enterprise geodatabase or PostgreSQL/PostGIS); (5) design the cartography - symbols, labels, scale-dependent display and basemaps; (6) publish map and feature services and work closely with web developers and IT staff on functions such as search, routing along trek routes, measurement, downloads and layer selection; (7) test the application for data accuracy and usability; (8) ensure data security, access control and licensing; (9) prepare documentation, train users and agencies and provide support; (10) keep data updated and maintain the system.\nGeneral methodology to develop the web application: 1. Requirements analysis and planning - users, use cases, functions, data, budget, timeline, and platform choice (open source such as GeoServer, PostGIS and OpenLayers/Leaflet, or commercial such as ArcGIS Enterprise). 2. System design - a three-tier architecture: spatial database, map/web server and client (browser and mobile); the data model; user interface wireframes; standards such as OGC WMS, WFS and WMTS and REST APIs so other agencies can connect. 3. Data preparation - conversion, topology checks, generalisation, creating tile caches for basemaps and imagery. 4. Development - publish services, build the front end with a JavaScript mapping library and the back end (search, routing, user accounts, download services). 5. Testing - functionality, data accuracy, performance under load, mobile responsiveness and security, with user acceptance testing. 6. Deployment on secure servers or cloud, launch, user training and awareness. 7. Maintenance - collect feedback, fix problems, add new datasets and functions step by step, so that Druk-One-Map becomes the single national platform for geospatial data."),
])
PATTERN = STANDARD
