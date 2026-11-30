"""ME Technical Paper III (Subject Specialisation Paper), Geographic Information System (GIS), BCSE 2021 - real paper
(PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2025 GIS paper (the latest), so it is ADDED to the pattern: 30 MCQs, four short answers
x 5, two case options x 50. No re-layout needed: Part II is 4 x 5 as printed (no part marks printed - marks split in the
key points); each case is one 50-mark question (as printed, as in GIS 2022 and GIS 2025 Case II).
Figure: MCQ 16 (two overlapping polygons) cropped from the paper: public/papers/me/tech3-gis-2021-overlap.png.
Fixed: MCQ 15 option a) "Tobler's first low" -> "law"; MCQ 16 options "Silver polygon" -> "Sliver polygon" and
"Dongle node" -> "Dangle node" (misprints).
Repeats (already in the live GIS bank; recorded as 2021 appearances, NOT loaded again and NOT padded): MCQ 2 (storing a
multi-user, constantly revised dataset = GIS 2025 MCQ 15), 8 (DRUKREF03 projection), 9 (coordinate classification),
21 (spatial interpolation), 22 (resampling a raster), 28 (aligning an unreferenced dataset = georeferencing).
Part I therefore loads 24 MCQs.
Replaced by new MCQs (marked new): 7 and 26 (true/false - only two options), 11 (GPS coordinate system - geocentric,
Cartesian and geodetic are all defensible), 12 (datum - options a) and b) overlap, no single defensible answer),
14 (Bhutan's latitude range - Bhutan figure not confirmed; sources differ).
Similar but kept (different question): MCQ 29 (what SDI stands for; live 2025 MCQ asks what an SDI is), SAQ 1 (raster
vs vector, collection and storage; live 2022 SAQ asks advantages and disadvantages).
For an expert: MCQ 16 - the figure shows a large overlap between two polygons; "sliver polygon" is the intended key
(the only polygon-overlap error offered).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2021, batch 1"
GROUP_TAG = "gis2021"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "gis"
ADDS_TO_PAPER = True  # 2025 is the latest GIS paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2021 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Geographic Information System (GIS)"

MCQ = r"""[
 {
  "n": 1,
  "stem": "Which of the following is not an example of spatial data?",
  "opts": [
   "Points showing location of discrete objects.",
   "Lines showing routes.",
   "Times of events.",
   "Polygon showing area covered by a particular variable."
  ]
 },
 {
  "n": 2,
  "stem": "When a GIS dataset for a given project is constantly revised, accessed, and manipulated by multiple users, the best practice approach for storing the data is (choose the best response)",
  "opts": [
   "Shape files",
   "Personal Geodatabase",
   "KML files",
   "Enterprise Geodatabase"
  ]
 },
 {
  "n": 3,
  "stem": "Which of the following is the correct definition of Scale?",
  "opts": [
   "An indication of how big an object represented on the map is on the ground.",
   "The ratio of a distance on a map to the corresponding distance on the ground.",
   "The conversion factor used to transform map projection.",
   "The order of level of generalization at which phenomenon exists or are observed."
  ]
 },
 {
  "n": 4,
  "stem": "What does 1mm on a map drawn at a scale of 1:50,000 represent on the ground?",
  "opts": [
   "50 centimeters",
   "500 centimeters",
   "5 meters",
   "50 meters"
  ]
 },
 {
  "n": 5,
  "stem": "A small-scale map would show (choose the best response)",
  "opts": [
   "a larger geographic area than a large-scale map.",
   "a smaller geographic area than a large-scale map.",
   "the same geographic area as a large-scale map, just at a smaller resolution.",
   "the same geographic area as a large-scale map, just at a larger resolution."
  ]
 },
 {
  "n": 6,
  "stem": "Which of the following is not a type of map projection?",
  "opts": [
   "Conic",
   "Cylindrical",
   "Geographic",
   "Azimuthal"
  ]
 },
 {
  "n": 7,
  "stem": "The Mercator projection is an example of cylindrical projection.",
  "opts": [
   "True",
   "False",
   "",
   ""
  ]
 },
 {
  "n": 8,
  "stem": "The map projection used in Drukref03 grid is",
  "opts": [
   "Polyconic",
   "Transverse Mercator",
   "Lamberts conformal conic",
   "Conic"
  ]
 },
 {
  "n": 9,
  "stem": "Which of the following represents the correct set of coordinate classification in GIS?",
  "opts": [
   "Spherical, projected systems",
   "Geographic, projected systems",
   "Geographic, spherical systems",
   "Geographic, geometric systems"
  ]
 },
 {
  "n": 10,
  "stem": "Which of the following is not a property of coordinates in GIS?",
  "opts": [
   "Line of sight",
   "Origin",
   "Axis",
   "Units of measurement"
  ]
 },
 {
  "n": 11,
  "stem": "GPS uses",
  "opts": [
   "Geo-centric coordinate system",
   "Plane coordinate system",
   "Cartesian coordinate system",
   "Geodetic coordinate system"
  ]
 },
 {
  "n": 12,
  "stem": "What is a datum?",
  "opts": [
   "A mathematical model.",
   "The mathematical model related to real world features.",
   "Real world features projected with minimum distortion from a round earth to flat map.",
   "A system of coordinates."
  ]
 },
 {
  "n": 13,
  "stem": "The line of latitudes and longitudes are very important because they are",
  "opts": [
   "imaginary lines.",
   "used to find the exact location of a place.",
   "used to divide the earth into heat zones.",
   "semi-circles and circles."
  ]
 },
 {
  "n": 14,
  "stem": "Bhutan lies between the latitudes of",
  "opts": [
   "26° 40’ and 28° 20’N",
   "26°20’ and 28° 20’N",
   "27° 40’ and 28° 20’N",
   "25° 40’ and 28° 20’N"
  ]
 },
 {
  "n": 15,
  "stem": "The fundamental principle which refers to the fact that locations that are closer together are more likely to have similar values than locations that are far apart is commonly referred to as",
  "opts": [
   "Tobler’s first low of Geography",
   "Kepler’s first law of Geography",
   "Anthony’s first law of Geography",
   "Thompson’s first law of Geography"
  ]
 },
 {
  "n": 16,
  "stem": "The figure represents which type of error in GIS?",
  "opts": [
   "Pseudo node",
   "Silver polygon",
   "Dongle node",
   "Poly line feature"
  ]
 },
 {
  "n": 17,
  "stem": "The point data feature can be used to represent",
  "opts": [
   "Location",
   "Area",
   "3D area",
   "Volume"
  ]
 },
 {
  "n": 18,
  "stem": "GIS deals with which kind of data?",
  "opts": [
   "Numeric data",
   "Binary data",
   "Spatial data",
   "Complex data"
  ]
 },
 {
  "n": 19,
  "stem": "Which of the following is an example of map generalization?",
  "opts": [
   "Buffering",
   "Coordinate transformation",
   "Polygon Overlay",
   "Polygon Coordinate thinning"
  ]
 },
 {
  "n": 20,
  "stem": "Uniform cell size is a description of a (choose the best response)",
  "opts": [
   "Raster data structure",
   "Vector data structure",
   "Point data structure",
   "Polygon data structure"
  ]
 },
 {
  "n": 21,
  "stem": "The process of using known values of a point to estimate the value of unknown points in the same or nearby region is called",
  "opts": [
   "Spatial interpolation",
   "Spatial prediction",
   "Spatial adjustment",
   "Spatial estimation"
  ]
 },
 {
  "n": 22,
  "stem": "Resampling of a raster image",
  "opts": [
   "Increases the accuracy",
   "Increases the precision",
   "Decreases data details",
   "Increases data details"
  ]
 },
 {
  "n": 23,
  "stem": "TIN stands for",
  "opts": [
   "Traffic Internet Network",
   "Triangulated Irregular Network",
   "Temporal Interest Network",
   "Temperature Interface Node"
  ]
 },
 {
  "n": 24,
  "stem": "Fields can be",
  "opts": [
   "Discrete only",
   "Continuous only",
   "Discrete or continuous",
   "None of the above"
  ]
 },
 {
  "n": 25,
  "stem": "Which of the following statements are true?",
  "opts": [
   "Natural phenomena are usually fields.",
   "Man-made phenomena are usually objects.",
   "Both a) and b) are true.",
   "None of the above."
  ]
 },
 {
  "n": 26,
  "stem": "Population forecast can be done by using GIS.",
  "opts": [
   "False",
   "True",
   "",
   ""
  ]
 },
 {
  "n": 27,
  "stem": "Which one of the following is not a type of image resolution?",
  "opts": [
   "Temporal",
   "Reflectance",
   "Spatial",
   "Spectral"
  ]
 },
 {
  "n": 28,
  "stem": "The method used to align an unreferenced dataset with one that has spatial reference information is called",
  "opts": [
   "Scaling",
   "Reprojecting",
   "Georeferencing",
   "Defining projections"
  ]
 },
 {
  "n": 29,
  "stem": "What does SDI stands for?",
  "opts": [
   "Spatial Data Interface",
   "Spatial Data Infrastructure",
   "Spatial Data Intention",
   "Spatial Data International"
  ]
 },
 {
  "n": 30,
  "stem": "What is the name of the Open GIS Consortium's XML-based universal data standard?",
  "opts": [
   "GML",
   "Html",
   "KML",
   "SDTS"
  ]
 }
]"""

KEY = {
    1: ("c", "Times of events are temporal (non-spatial) data; points, lines and polygons are spatial."),
    3: ("b", "Scale is the ratio of a distance on the map to the corresponding distance on the ground."),
    4: ("d", "1 mm x 50,000 = 50,000 mm = 50 m."),
    5: ("a", "A small-scale map (e.g. 1:1,000,000) covers a larger area with less detail than a large-scale map."),
    6: ("c", "Conic, cylindrical and azimuthal (planar) are projection families; 'geographic' is an unprojected coordinate system."),
    10: ("a", "A coordinate system has an origin, axes and units; line of sight is not a coordinate property."),
    13: ("b", "Latitude and longitude together fix the exact location of any place on the Earth."),
    15: ("a", "Tobler's first law: everything is related to everything else, but near things are more related than distant things."),
    16: ("b", "Overlapping polygon boundaries (double digitising of a shared edge) create sliver polygons - small spurious polygons."),
    17: ("a", "A point has no length or area; it represents a location."),
    18: ("c", "GIS handles spatial (georeferenced) data together with attributes."),
    19: ("d", "Thinning (weeding) the coordinates of lines and polygons is a generalisation (simplification) operation."),
    20: ("a", "A raster is a grid of cells of uniform size."),
    23: ("b", "TIN = Triangulated Irregular Network, a vector surface model of triangles."),
    24: ("c", "Fields can be discrete (e.g. land cover classes) or continuous (e.g. elevation, temperature)."),
    25: ("c", "Natural phenomena are usually modelled as fields and man-made ones as objects, so both statements are true."),
    27: ("b", "Image resolution types are spatial, spectral, radiometric and temporal; reflectance is not one."),
    29: ("b", "SDI = Spatial Data Infrastructure."),
    30: ("a", "GML (Geography Markup Language) is the OGC's XML-based standard for geographic data."),
}
FIX = {
    15: {"opts": ["Tobler’s first law of Geography", "Kepler’s first law of Geography", "Anthony’s first law of Geography", "Thompson’s first law of Geography"]},
    16: {"opts": ["Pseudo node", "Sliver polygon", "Dangle node", "Poly line feature"], "image": "/papers/me/tech3-gis-2021-overlap.png"},
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "Which property does the Mercator projection preserve?", ["Area", "Shape of small areas and angles (it is conformal)", "True distance between any two points", "True direction from the centre point only"], "b",
            "The Mercator is a conformal cylindrical projection: angles and local shapes are kept, while areas are greatly exaggerated towards the poles."),
    new_mcq(2, T, "Which coordinate system gives positions as X, Y and Z distances from the centre of the Earth?", ["Earth-centred, Earth-fixed (geocentric Cartesian) system", "Universal Transverse Mercator", "Local plane (grid) system", "Polar coordinates on a map sheet"], "a",
            "ECEF (geocentric Cartesian) coordinates have their origin at the Earth's centre of mass; GPS computes positions in this system before converting them to latitude and longitude."),
    new_mcq(3, T, "A geodetic datum defines", ["the colours and symbols used on a map", "a reference ellipsoid and its position and orientation relative to the Earth", "the scale of a map", "the pixel size of a raster"], "b",
            "A geodetic datum fixes a reference ellipsoid (size and shape) and how it is positioned and oriented relative to the Earth, so coordinates can be tied to real locations."),
    new_mcq(4, T, "One degree of latitude on the Earth's surface is approximately", ["1.11 km", "11.1 km", "111 km", "1,110 km"], "c",
            "The Earth's circumference is about 40,000 km; 40,000 / 360 ≈ 111 km per degree of latitude."),
    new_mcq(5, T, "A GIS operation that creates zones of a specified distance around points, lines or polygons is called", ["Buffering", "Clipping", "Dissolving", "Geocoding"], "a",
            "A buffer is a zone drawn at a set distance around features, e.g. 100 m on each side of a river."),
    saq(1, T, "What is the difference between raster and vector data structures? Explain how data is collected and stored in the different structures. Give an example of each. (5 marks)",
        [("Difference: raster = grid of equal cells, each with a value; vector = points, lines and polygons defined by x,y coordinates", 1.5),
         ("Raster collection and storage: remote sensing images, scanning, aerial photos, interpolation/ DEM; stored as rows and columns of cell values (cell size, extent, compression such as run-length)", 1.5),
         ("Vector collection and storage: GPS/ field survey, digitising, total station, COGO, conversion of CAD; stored as coordinate pairs with topology and an attribute table linked by ID", 1.5),
         ("Examples: raster - satellite image, DEM, land cover; vector - roads (lines), schools (points), gewog boundaries (polygons)", 0.5)],
        "Raster and vector are the two ways a GIS represents the world. A raster divides space into a regular grid of equal-sized cells (pixels); each cell holds one value, and location is implied by its row and column. A vector stores discrete features as points, lines and polygons defined by x,y coordinate pairs, with exact boundaries.\nRaster data are collected by remote sensing (satellite images, aerial photographs, drone imagery), by scanning paper maps, and by interpolating point data into surfaces (e.g. a DEM from survey points). They are stored as a matrix of rows and columns with a header giving the cell size, extent and coordinate system; large files are reduced by compression (run-length encoding, quadtrees) and pyramids.\nVector data are collected by GPS and field or total-station survey, by digitising features from maps or images (on screen or with a digitiser), from coordinate geometry and by converting CAD drawings. They are stored as lists of coordinates for each feature (points as single pairs, lines as ordered pairs, polygons as closed rings), often with topology (connectivity, adjacency), and an attribute table linked to each feature by an ID.\nExamples: raster - a Sentinel-2 satellite image, a 30 m DEM or a land-cover map; vector - schools as points, roads and rivers as lines, and gewog or land-parcel boundaries as polygons."),
    saq(2, T, "Discuss the various components of GIS in detail. (5 marks)",
        [("Hardware: computers/ servers, GPS, digitisers, scanners, plotters, mobile devices", 1), ("Software: GIS packages (QGIS, ArcGIS), DBMS, tools for input, storage, analysis, display", 1),
         ("Data: spatial and attribute data, metadata - the most important and costly component", 1), ("People: users, analysts, technicians, managers who run and use the system", 1),
         ("Methods/ procedures: standards, workflows, rules, quality control; (network/ organisation as a sixth component)", 1)],
        "A GIS has five main components that work together:\n1. Hardware - the computers and servers on which the GIS runs, plus input and output devices: GPS receivers, total stations, scanners, digitisers, drones, mobile devices, printers and plotters, and network/ storage equipment.\n2. Software - the programs that capture, store, manage, analyse and display geographic data: desktop GIS (QGIS, ArcGIS Pro), spatial databases (PostgreSQL/PostGIS), web GIS servers, and image-processing software. They provide tools for data input, editing, querying, spatial analysis and map production.\n3. Data - the most important and usually the most costly component: spatial data (vector and raster, e.g. roads, land use, DEMs, satellite images), attribute data in tables, and metadata describing the data. Data come from surveys, remote sensing, digitising and other agencies, and must be accurate and up to date.\n4. People - the GIS specialists who design and maintain the system, the analysts and technicians who process data, and the end users and decision makers who apply the results; without trained people a GIS has no value.\n5. Methods (procedures) - the well-designed plans, standards, workflows and business rules for data capture, quality control, analysis and output that make results consistent and reliable. Many authors add the network (internet/ intranet) that allows data and maps to be shared."),
    saq(3, T, "What is a Map Projection? Explain how to choose a proper projection. (5 marks)",
        [("Definition: mathematical transformation of latitude/ longitude on the curved Earth (ellipsoid) to x,y on a flat map; always causes some distortion of shape, area, distance or direction", 2),
         ("Choice by property to preserve: conformal (shape/ angles - navigation, large-scale topographic), equal-area (area - thematic/ land statistics), equidistant (distance), azimuthal (direction)", 1.5),
         ("Choice by location, shape and size of area: cylindrical near the equator or for N-S extent (Transverse Mercator), conic for mid-latitude E-W extent, azimuthal for polar/ circular areas; national standard (e.g. DRUKREF 03 Bhutan TM) and purpose/ scale of the map", 1.5)],
        "A map projection is a systematic mathematical transformation that converts geographic coordinates (latitude and longitude) on the curved surface of the Earth (modelled as an ellipsoid) into plane x,y coordinates on a flat map. Because a sphere cannot be flattened without stretching or tearing, every projection distorts at least one of shape, area, distance or direction. Projections are grouped by the developable surface used - cylindrical, conic and azimuthal (planar) - and by the property they preserve.\nChoosing a proper projection: (1) Purpose - decide which property matters most: a conformal projection (e.g. Mercator, Transverse Mercator, Lambert Conformal Conic) keeps angles and local shapes, suited to navigation, surveying and large-scale topographic maps; an equal-area projection (e.g. Albers, Lambert Azimuthal Equal Area) keeps areas, suited to thematic maps and area statistics such as forest cover; an equidistant projection keeps distances from a point or along lines; an azimuthal projection keeps directions from the centre. (2) Location and shape of the area - cylindrical projections for areas near the equator, Transverse Mercator for areas elongated north-south (as in UTM zones), conic projections for mid-latitude areas elongated east-west, azimuthal projections for polar or roughly circular areas. (3) Scale and extent - for small areas the choice matters less; for continents or the world a compromise projection may be used. (4) Standards and data compatibility - use the national or organisational standard so that datasets overlay correctly; in Bhutan national mapping uses DRUKREF 03 with a Transverse Mercator projection."),
    saq(4, T, "What are the sources of error and uncertainty in spatial data? How and when is uncertainty introduced into the data? What can be done to avoid it? (5 marks)",
        [("Sources: positional (location) error, attribute error, temporal (out of date), logical inconsistency (topology), incompleteness; inherent fuzziness of boundaries; measurement and instrument limits", 1.5),
         ("How and when introduced: data collection (GPS/ survey error, image resolution, classification), data input (digitising, scanning, georeferencing, typing), processing (projection/ datum transformation, generalisation, resampling, rasterising, overlay slivers, interpolation), and output/ use (scale misuse, wrong interpretation)", 2),
         ("Avoiding/ reducing: standards and accurate instruments, ground control and field checks, quality control (topology rules, validation), metadata and lineage, consistent datum/ projection and scale, accuracy assessment, training, error propagation awareness", 1.5)],
        "Sources of error and uncertainty: positional (geometric) error - features in the wrong place; attribute error - wrong values or classes (e.g. misclassified land cover); temporal error - data out of date; logical inconsistency - topological errors such as gaps, overlaps, dangles and slivers; incompleteness - missing features or attributes; and inherent uncertainty - many natural boundaries (soil types, forest edges) are fuzzy, not sharp lines.\nHow and when uncertainty is introduced: (1) At collection - instrument and GPS errors, poor satellite geometry, coarse image resolution, cloud and shadow, sampling design and classification mistakes. (2) At input - digitising and scanning errors, poor georeferencing with few control points, keying mistakes in attributes, paper map shrinkage. (3) During processing and analysis - datum and projection transformations, generalisation, resampling and raster-vector conversion, interpolation, overlay of layers of different scales and accuracies (error propagation, sliver polygons). (4) At output and use - using data at a larger scale than intended, poor symbolisation and misinterpretation.\nAvoiding or reducing it: use data standards and accurate, calibrated instruments (differential GPS/ RTK); collect ground control and do field verification; keep one datum and projection (DRUKREF 03) and compatible scales; apply quality control - topology rules, validation, double-checking attributes; assess and report accuracy (RMSE, confusion matrix); record metadata and lineage so users know the quality and fitness for use; update data regularly; train staff; and communicate uncertainty (error margins, confidence maps) with the results."),
]
C1 = """CASE I
Land is a scarce resource in Bhutan. As a rugged country in the Himalayas, most of it is unusable. The Constitution of the Kingdom of Bhutan also stipulates that at least 60% of the country's geographical area has to be maintained under forest cover for all times to come. There are many protected areas in the form of parks, wildlife sanctuaries and biological corridors, where development is prohibited. There is tremendous amount of pressure on whatever land is available for development by various sectors.
Given this acute scarcity of land and intense competition for access to land, it is important to formulate a long-term and strategic national land use plan in order to achieve the national objectives such as safeguarding the sovereignty, territorial integrity, conservation of culture and environment and achieving balanced and sustainable economic development."""
C2 = """CASE II
Thimphu City is yet to have a Street Addressing System (SAS) in place. In the absence of a SAS, it is extremely difficult to locate services and navigate to points of interests, particularly as the city gets more congested. A lot of time and other resources are wasted in trying to get to the desired locations. Rapidly developing e-commerce and associated delivery services also demand an accurate SAS for efficient delivery."""
Q += case(GROUP_TAG, 1, T, C1, items=[
    ("Elaborate how Geographic Information System can be used as a tool to contribute towards formulation of a national land use plan.", 50,
     [("Data inventory and integration: collect sectoral datasets (land use/ land cover, forests, protected areas and corridors, cadastre/ ownership, settlements, roads, hydropower, mining, agriculture, hazards, DEM, population); standardise to one datum/ projection (DRUKREF 03), scale and classification; central geodatabase with metadata (NSDI)", 10),
      ("Remote sensing and baseline mapping: current land use/ land cover from satellite imagery, change detection over time, terrain analysis (slope, aspect, elevation) from DEM", 8),
      ("Constraint mapping: overlay legally protected areas, 60% forest cover, steep slopes, hazard zones (landslide, flood, GLOF), cultural/ religious sites, border areas to find land not available for development", 8),
      ("Suitability and allocation: multi-criteria evaluation (AHP, weighted overlay) for agriculture, urban, industry, infrastructure; land demand projections; conflict analysis between sectors; scenario modelling", 12),
      ("Stakeholder participation and decision support: maps shared with agencies, dzongkhags and communities; WebGIS/ participatory mapping; trade-off analysis supporting national objectives (security, culture, environment, balanced development)", 7),
      ("Outputs, implementation and monitoring: national land use zoning map and plan, regulations, updating with new imagery, monitoring compliance and change", 5)],
     """GIS can serve as the backbone for planning, analysing and monitoring a national land use plan, because almost every issue in land use is spatial.
1. Building the database: inventory and collect all relevant datasets from sectors - land use/ land cover, forest cover and forest management units, protected areas and biological corridors, cadastral land ownership (National Land Commission), settlements and urban plans, roads, hydropower and transmission lines, mines and quarries, agricultural land and irrigation, hazard maps, a DEM, soils, population and socio-economic data, cultural and religious sites, and international boundaries. Standardise them to one datum and projection (DRUKREF 03), common scale and classification, check topology and record metadata; store them in a central enterprise geodatabase as part of a national spatial data infrastructure so all agencies use the same data.
2. Baseline mapping with remote sensing: classify recent satellite imagery to map current land use and land cover; carry out change detection between dates to see trends such as urban expansion, loss of agricultural land and forest change; derive slope, aspect, elevation and drainage from the DEM. This shows how much land is really usable in a rugged country.
3. Constraint mapping: overlay layers of land that cannot be developed - protected areas and corridors, land needed to keep at least 60% forest cover, steep slopes, landslide, flood and GLOF hazard zones, river buffers, watersheds supplying drinking water, cultural and religious sites, and sensitive border areas. Subtracting these gives the land potentially available.
4. Suitability analysis and allocation: for each use (agriculture, urban and settlements, industry, infrastructure, mining, tourism), select criteria with experts, reclassify them and weight them with multi-criteria evaluation (e.g. the analytic hierarchy process), and run a weighted overlay to produce suitability maps. Compare these with projected land demand (population growth, economic plans) and allocate land; overlay sectoral plans to find conflicts (e.g. mining or roads inside forests, urban growth on prime farmland) and use scenario modelling to test alternatives.
5. Participation and decision support: share maps and scenarios with sector agencies, dzongkhags, gewogs and communities through a WebGIS portal and participatory mapping; use the results to discuss trade-offs and reach agreement in line with national objectives - safeguarding sovereignty and territorial integrity, conserving culture and environment and achieving balanced, sustainable development across regions.
6. Outputs, implementation and monitoring: produce a national land use zoning map with clear categories and regulations, linked to dzongkhag and local plans; update it regularly with new imagery and data; monitor compliance and land-use change; and use GIS dashboards to report progress. GIS therefore makes the plan evidence-based, transparent, consistent between sectors and easy to update."""),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    ("Propose the role of GIS and associated technologies in developing a SAS for Thimphu City.", 50,
     [("Planning and standards: objectives, addressing scheme (street naming and numbering rules, metric/ sequential numbering, odd-even sides), stakeholders (Thimphu Thromde, NLC, postal service, emergency services), common datum DRUKREF 03", 8),
      ("Base data: high-resolution satellite imagery/ drone orthophotos, building footprints, cadastral parcels, road centrelines, existing points of interest; field survey with GPS/ mobile data collection", 10),
      ("GIS processing: build a topologically correct street network, divide into named segments, assign street names and codes, generate address numbers automatically along segments, link building entrances/ parcels to addresses; address geodatabase", 12),
      ("Associated technologies: geocoding/ reverse geocoding, web map and mobile app/ navigation, routing/ network analysis for deliveries and emergency services, QR codes/ plaques on buildings, APIs for e-commerce and services", 10),
      ("Implementation and maintenance: signage installation, public awareness, integration with civil registration/ utilities/ postal codes, updating as the city grows, data sharing and quality control", 10)],
     """GIS is the core tool for designing, building and maintaining a street addressing system.
1. Planning and standards: define objectives with Thimphu Thromde, the National Land Commission, the postal service, emergency services, utilities and delivery companies. Agree an addressing scheme: rules for naming streets and lanes, a numbering method (for example sequential or metric/ distance-based numbering, with odd numbers on one side and even on the other, increasing away from a reference point), formats for addresses, and a common coordinate system (DRUKREF 03).
2. Base data collection: acquire recent high-resolution satellite imagery or drone orthophotos; digitise building footprints and road centrelines; obtain cadastral parcels; map existing points of interest (offices, schools, hospitals, shops). Field teams use GPS and mobile GIS apps to verify roads, record building entrances and collect local names.
3. GIS processing: build a clean, topologically correct street network (connected, no gaps or dangles); split it into segments and assign each a unique street name and code; generate address numbers automatically along each segment based on distance or sequence; link each building entrance or parcel to its address; store everything in an address geodatabase with attributes (street, number, building ID, zone, postcode) and metadata.
4. Associated technologies: geocoding and reverse geocoding so that typed addresses convert to map locations and vice versa; a web map portal and mobile app for searching and navigating; network analysis for shortest or fastest routes for delivery, taxis, ambulances and fire services; GPS-enabled navigation; QR codes or digital address codes on plaques; and APIs so that e-commerce, banks, utilities and government services can use the address data.
5. Implementation and maintenance: install street name signs and house number plates; run public awareness campaigns; link the address database with civil registration, utility billing, postal codes and emergency call systems; set up procedures so that new buildings and roads receive addresses when permits are issued; update the data regularly with new imagery and field checks; apply quality control and data-sharing agreements. Result: services and points of interest can be found quickly, deliveries become efficient, emergency response is faster, and the city gets a foundation for planning, taxation and service delivery."""),
])
PATTERN = STANDARD
