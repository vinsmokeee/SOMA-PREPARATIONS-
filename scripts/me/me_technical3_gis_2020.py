"""ME Technical Paper III (Subject Specialisation Paper), Geographic Information System (GIS), BCSE 2020 - real paper
(examination held 27 February 2021; PDF sent by the founder).
Standard pattern, same as the 2025 GIS paper (the latest), so it is ADDED to the pattern: 30 MCQs, four short answers
x 5, two case options x 50. Part II is 4 x 5 as printed (no part marks printed - marks split in the key points); each
case is one 50-mark question (as printed, as in GIS 2021, 2022 and 2025 Case II).
Figures: none in the paper.
Fixed: MCQ 7 "Tt refers to" -> "It refers to"; MCQ 10 options were misnumbered (a, a, b, c) - re-lettered a) to d) in
the printed order.
Repeats (already in the live GIS bank; recorded as 2020 appearances, NOT loaded again and NOT padded): MCQ 8 (DRUKREF 03
equivalent datum), 11 (not a type of image resolution), 14 (minimum number of GPS satellites), 17 (resolution for change
detection), 19 (contour map vs DEM - which is true), 20 (key requirement for integrating datasets), 21 (DRUKREF03
projection), 23 (storing a multi-user, constantly revised dataset), 24 (spatial interpolation), 26 (integrating GIS, RS
and GPS), 27 (area of a 0.1 m pixel), 28 (resampling a raster). Part I therefore loads 18 MCQs.
Re-layout: short answer 4 repeats the live GIS 2021 short answer 1 word for word in its first two sentences (raster vs
vector; how data are collected and stored) - that part is recorded as a 2020 appearance; the new part (main processes
applied to vector data, examples of vector and raster data) is kept as short answer 4 for the full 5 marks, so Part II
stays 4 x 5.
Replaced by new MCQs (marked new): 2 (spatial data describe - b, c and d all defensible), 4 (principle of GPS surveying -
the true principle, trilateration, is not offered; triangulation and resection both defensible), 6 (bare-earth model -
DTM and DEM are both used for this), 9 (geoid model used in Bhutan - Bhutan fact not confirmed and may have changed),
12 (WorldView-1 panchromatic resolution - 50 cm at nadir is not an option), 16 (generic term for GNSS - flawed wording),
25 (rectification vs georeferencing - both defensible), 29 (map scale vs spatial resolution - depends on the rule used).
Similar but kept (different question): MCQ 10 (definition of georeferencing; live items ask for the name of the process),
22 (what NSDI stands for; live 2021 item asks SDI), Case I (school site suitability; live GIS items ask about hospitals
or a one-line MCQ), Case II (Covid-19; the live 2023 case is about food security).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2020, batch 1"
GROUP_TAG = "gis2020"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "gis"
ADDS_TO_PAPER = True  # 2025 is the latest GIS paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2020 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Geographic Information System (GIS)"

MCQ = r"""[
 {
  "n": 1,
  "stem": "All of the following are the major ways to represent the world or geographic phenomena in ArcGIS EXCEPT",
  "opts": [
   "Features (collection of lines, points and polygons).",
   "Attributes (associated features).",
   "Spreadsheet without coordinates attached to the data.",
   "Remotely sensed data or imagery."
  ]
 },
 {
  "n": 2,
  "stem": "Spatial data describe",
  "opts": [
   "what geographical features are.",
   "where geographical features are located.",
   "geometry of geographical features.",
   "both location and attribute of geographical features."
  ]
 },
 {
  "n": 3,
  "stem": "In the context of query in GIS, we use a number of logical operators. Which one or more of the following statements is/are TRUE about logical operators?",
  "opts": [
   "AND operator returns TRUE if both expressions a and b are true.",
   "NOT operator returns TRUE if expression is false.",
   "OR operator returns TRUE if one or both of the expressions a and b are true.",
   "All of the above."
  ]
 },
 {
  "n": 4,
  "stem": "The principal of GPS surveying is similar to",
  "opts": [
   "Rectangulation",
   "Triangulation",
   "Traverse",
   "Resection"
  ]
 },
 {
  "n": 5,
  "stem": "All of the following are true regarding the differences between the raster and vector models of a GIS EXCEPT",
  "opts": [
   "The raster model is more akin to an \"object\" view while the vector model is more akin to a \"field\" view.",
   "Data can be stored more precisely in a vector model.",
   "Grid resolution is important for a raster model, but does not apply to a vector Database.",
   "The raster model is more focused on the continuous fields whereas the vector model is more focused on the discrete fields."
  ]
 },
 {
  "n": 6,
  "stem": "A mathematical model representing terrain without structures and vegetation is a",
  "opts": [
   "DHM",
   "DSM",
   "DTM",
   "DEM"
  ]
 },
 {
  "n": 7,
  "stem": "A satellite image has 0.50 m ground sampling distance. It refers to",
  "opts": [
   "Spatial resolution",
   "Spectral resolution",
   "Radiometric resolution",
   "Temporal resolution"
  ]
 },
 {
  "n": 8,
  "stem": "The DRUKREF 03, the National Geodetic Reference Datum in Bhutan is equivalent to",
  "opts": [
   "New Everest",
   "Transverse Mercator",
   "WGS84",
   "Lambert Conformal Conic"
  ]
 },
 {
  "n": 9,
  "stem": "The Geoid Model used in Bhutan for height conversion to MSL is",
  "opts": [
   "EG2008",
   "Bessel",
   "Clarke 1858",
   "Everest"
  ]
 },
 {
  "n": 10,
  "stem": "Geo-referencing refers to",
  "opts": [
   "relating spatial with non-spatial data.",
   "geodetic network adjustment.",
   "linking spatial information to a coordinate system.",
   "defining four corners of a map."
  ]
 },
 {
  "n": 11,
  "stem": "Which one of the following is not a type of image resolution that is very important in image analysis?",
  "opts": [
   "Temporal",
   "Reflectance",
   "Spatial",
   "Spectral"
  ]
 },
 {
  "n": 12,
  "stem": "The Worldview-1 satellite imagery has a panchromatic image resolution of",
  "opts": [
   "1 meter",
   "85 centimeter",
   "2 meters",
   "46 centimeter"
  ]
 },
 {
  "n": 13,
  "stem": "Which one of the following is not a high-resolution satellite imagery?",
  "opts": [
   "GeoEye-1",
   "IKONOS",
   "Landsat",
   "Quick bird"
  ]
 },
 {
  "n": 14,
  "stem": "The minimum number of satellite constellation required to make a GPS observation are",
  "opts": [
   "Two",
   "Three",
   "Four",
   "None of the above"
  ]
 },
 {
  "n": 15,
  "stem": "To derive continuous surface as a raster DEM from point data, which one of the following method can be used?",
  "opts": [
   "Binary polygons",
   "IDW interpolation",
   "Contour tool in ArcGIS to produce isolines",
   "None of the above"
  ]
 },
 {
  "n": 16,
  "stem": "The standard generic term for GNSS is",
  "opts": [
   "Medium Earth Orbit (MEO) Satellite System",
   "Satellite Navigation Systems (SAT NAV)",
   "Global Positioning System (GPS)",
   "Satellite Based Augmentation Systems (SBAS)"
  ]
 },
 {
  "n": 17,
  "stem": "Which one of the following characteristics of a satellite imagery is most relevant for studying change detection over a period of time?",
  "opts": [
   "Spatial resolution",
   "Spectral resolution",
   "Temporal resolution",
   "All of the above"
  ]
 },
 {
  "n": 18,
  "stem": "The mathematical process used for generation of contour maps using a set of spot heights is",
  "opts": [
   "Interpolation",
   "Extrapolation",
   "Linearization",
   "Adjustment"
  ]
 },
 {
  "n": 19,
  "stem": "Which one of the following is TRUE?",
  "opts": [
   "While the contour map has height information, the DEM provides elevation information.",
   "Contour map represents height information discretely, while DEM provides it continuously.",
   "Contour is a raster dataset and DEM is a vector dataset.",
   "A contour map is more precise than a DEM."
  ]
 },
 {
  "n": 20,
  "stem": "Key requirement for integration of various GIS datasets existing in different agencies is that",
  "opts": [
   "the datasets must have compatible accuracy standard.",
   "the datasets must have compatible coordinate system.",
   "the datasets must have compatible symbolization standards.",
   "All of the above."
  ]
 },
 {
  "n": 21,
  "stem": "The map projection used in Drukref03 grid is",
  "opts": [
   "Polyconic",
   "Transverse mercator",
   "Lamberts conformal conic",
   "Conic"
  ]
 },
 {
  "n": 22,
  "stem": "What does NSDI stand for?",
  "opts": [
   "National Spatial Data Interface",
   "National Spatial Data Information",
   "National Spatial Data Infrastructure",
   "National Spatial Data Integration"
  ]
 },
 {
  "n": 23,
  "stem": "The best approach for storing a large quantity of GIS dataset that need to be constantly revised, accessed, manipulated and updated by multiple user would be",
  "opts": [
   "Shape files",
   "Personal geodatabase",
   "Raster files",
   "Enterprise geodatabase"
  ]
 },
 {
  "n": 24,
  "stem": "The process of using known values of a point to estimate the value of unknown points in the same or nearby region is called",
  "opts": [
   "Spatial interpolation",
   "Spatial prediction",
   "Spatial adjustment",
   "Spatial estimation"
  ]
 },
 {
  "n": 25,
  "stem": "The geometric transformation of a remote sensing image to a map projection plane is best described by",
  "opts": [
   "Resampling",
   "Image rectification",
   "Georeferencing",
   "Image calibration"
  ]
 },
 {
  "n": 26,
  "stem": "It is easy to integrate GIS, Remote Sensing and GPS technologies because these are",
  "opts": [
   "digital, special and generic",
   "digital, analogue and manual",
   "digital, spatial and generic",
   "negative, positive and neutral"
  ]
 },
 {
  "n": 27,
  "stem": "A satellite image with 1m spatial resolution covers an area of 1m2, whereas a pixel with 0.1m spatial resolution covers an area of",
  "opts": [
   "0.1 m2",
   "0.001m2",
   "10 cm2",
   "100 cm2"
  ]
 },
 {
  "n": 28,
  "stem": "Resampling of a raster image",
  "opts": [
   "increases the accuracy.",
   "increases the precision.",
   "decreases data details.",
   "increases data details."
  ]
 },
 {
  "n": 29,
  "stem": "A 1:50,000 Scale map can be compared to which one of the following spatial resolution?",
  "opts": [
   "50000m",
   "50m",
   "1/50000m",
   "Not possible to compare"
  ]
 },
 {
  "n": 30,
  "stem": "To examine which crops grow on which types of soil based on an agricultural land use and a soil map, you should apply",
  "opts": [
   "polygon on polygon overlay.",
   "point in polygon overlay.",
   "completely contain.",
   "line in polygon overlay."
  ]
 }
]"""

KEY = {
    1: ("c", "ArcGIS represents the world with features (points, lines, polygons), attributes, imagery and surfaces; a spreadsheet without coordinates is not geographic data."),
    3: ("d", "AND is TRUE only when both are true, OR when one or both are true, NOT reverses the value - all three statements are correct."),
    5: ("a", "It is the other way round: raster suits a field view and vector suits an object (discrete feature) view."),
    7: ("a", "Ground sampling distance (the ground size of one pixel) is the spatial resolution."),
    10: ("c", "Georeferencing links spatial data (a scanned map or image) to a real-world coordinate system."),
    13: ("c", "Landsat has 15-30 m pixels (medium resolution); GeoEye-1, IKONOS and QuickBird are sub-metre to 1 m high-resolution satellites."),
    15: ("b", "IDW (inverse distance weighted) interpolation estimates a continuous raster surface from scattered points; the contour tool makes lines, not a raster."),
    18: ("a", "Contours are drawn by interpolating between spot heights of known elevation."),
    22: ("c", "NSDI = National Spatial Data Infrastructure."),
    30: ("a", "Land use and soil units are both polygons, so a polygon-on-polygon overlay (e.g. intersect/ union) shows which crops grow on which soils."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "In a GIS, the table that stores the characteristics of each feature (such as name, type or population) and is linked to the feature by a unique ID is the", ["Attribute table", "Raster catalogue", "Projection file", "Spatial index"], "a",
            "The attribute table holds the non-spatial (descriptive) data, one record per feature, linked to the geometry by a feature ID."),
    new_mcq(2, T, "A GPS receiver works out its position mainly by", ["measuring the directions (angles) to the satellites with a compass", "measuring its distances to several satellites from the travel time of their signals (trilateration)", "measuring the elevation angle of the sun", "matching the view of the ground with a stored base map"], "b",
            "Each satellite signal gives a range (distance) from its travel time; intersecting the ranges from four or more satellites gives position and receiver clock error."),
    new_mcq(3, T, "A Digital Surface Model (DSM) represents", ["only the bare ground with buildings and trees removed", "the top surface, including buildings and the tree canopy", "only the heights of buildings above the ground", "the depth of rivers and lakes"], "b",
            "A DSM is the first surface seen from above (roofs, canopy); a bare-earth model (DTM) removes these objects."),
    new_mcq(4, T, "The geoid is best described as", ["a mathematically defined ellipsoid used for map projections", "the equipotential surface of the Earth's gravity field that best fits mean sea level", "the actual rugged land surface of the Earth", "a flat plane on which a map is drawn"], "b",
            "The geoid is the gravity equipotential surface that approximates mean sea level; orthometric heights (above MSL) are measured from it, while GPS gives heights above the ellipsoid."),
    new_mcq(5, T, "A panchromatic band of a satellite sensor records", ["many narrow bands of the spectrum separately", "one broad band covering much of the visible range, giving a black-and-white image", "only thermal infrared radiation", "only microwave radiation"], "b",
            "A panchromatic band is a single wide band (usually visible to near infrared) shown in grey tones; it usually has a finer spatial resolution than the multispectral bands."),
    new_mcq(6, T, "Which global navigation satellite system belongs to the European Union?", ["GLONASS", "Galileo", "BeiDou", "NavIC"], "b",
            "Galileo is the EU's GNSS; GLONASS is Russian, BeiDou Chinese and NavIC an Indian regional system."),
    new_mcq(7, T, "When a land-cover classification raster is reprojected, which resampling method should be used so that the class codes are not changed?", ["Bilinear interpolation", "Cubic convolution", "Nearest neighbour", "Inverse distance weighting"], "c",
            "Nearest neighbour copies the value of the closest input cell, so categorical codes stay valid; bilinear and cubic average values and create meaningless codes."),
    new_mcq(8, T, "A map scale of 1 cm to 500 m, written as a representative fraction, is", ["1:500", "1:5,000", "1:50,000", "1:500,000"], "c",
            "500 m = 50,000 cm, so 1 cm on the map = 50,000 cm on the ground: 1:50,000."),
    saq(1, T, "What are the different basic resources that you would need if you were to start up a GIS consultancy firm? (5 marks)",
        [("Human resources: qualified GIS analysts, remote sensing and surveying specialists, programmers/ database staff, a manager with business and project skills", 1),
         ("Hardware and equipment: workstations with good graphics and storage, server/ backup, GNSS receivers/ total station, drone, printer/ plotter, internet", 1),
         ("Software: GIS and remote sensing software (ArcGIS Pro, QGIS, ERDAS/ ENVI), DBMS (PostgreSQL/ PostGIS), licences, web mapping tools", 1),
         ("Data: base maps, satellite imagery, DEMs, national datasets and data-sharing agreements, metadata standards (DRUKREF 03)", 1),
         ("Financial, legal and organisational resources: start-up capital, business licence and registration, office space, procedures/ quality standards, marketing and client network", 1)],
        "To start a GIS consultancy firm I would need:\n1. People: qualified and experienced GIS analysts, remote sensing and surveying specialists, a database or web developer/ programmer, field technicians, and a manager able to win and manage projects; staff need continuing training.\n2. Hardware and equipment: powerful workstations (good processor, RAM, graphics card and large storage), a server or network storage with backup, a reliable internet connection, field equipment such as GNSS receivers (preferably RTK/ DGPS), a total station and a survey drone, and output devices such as a large-format printer/ plotter and scanner.\n3. Software: GIS and image processing software (licensed ArcGIS Pro/ ERDAS/ ENVI or open-source QGIS, GRASS), a spatial database (PostgreSQL with PostGIS), web mapping and mobile data-collection tools, and office/ project management software.\n4. Data: base maps and topographic data, satellite imagery and DEMs, national datasets obtained under data-sharing agreements (e.g. with the National Land Commission), all in the national reference system DRUKREF 03, with metadata and data standards.\n5. Financial, legal and organisational resources: start-up capital and a business plan, a business licence and registration, office space, internal procedures and quality standards, insurance, and marketing to build a client network (government agencies, hydropower, municipalities, NGOs)."),
    saq(2, T, "Suppose you have downloaded a vegetation map from the Internet. However, the map is much larger than your study area. Describe the steps you will follow to extract the vegetation map within the boundary for your study area. (5 marks)",
        [("Check the downloaded data: format (vector/ raster), metadata, coordinate system, date and accuracy", 1),
         ("Prepare the study-area boundary polygon (digitise or obtain it) and make sure both layers use the same coordinate system - define/ project if needed (e.g. DRUKREF 03)", 1.5),
         ("Extract: vector - Clip tool (input = vegetation map, clip feature = boundary); raster - Extract by Mask/ Clip raster with the boundary", 1.5),
         ("Check and save the result: verify overlay and attributes, recalculate areas, save as a new layer with metadata", 1)],
        "1. Examine the downloaded vegetation map: is it vector (polygons) or raster? Read its metadata - coordinate system, scale/ resolution, date, classification and accuracy - and load it into GIS software (ArcGIS or QGIS).\n2. Prepare the study-area boundary as a polygon layer: obtain it from an official source (e.g. dzongkhag or gewog boundary) or digitise it.\n3. Make sure both layers are in the same coordinate system: if a layer has no projection defined, define it; if they differ, project one (for Bhutan normally DRUKREF 03 / Bhutan TM) so that they overlay correctly.\n4. Extract the part inside the boundary: for a vector map use the Clip tool (input features = vegetation map, clip features = study-area boundary); for a raster use Extract by Mask or Clip raster with the boundary polygon as the mask.\n5. Check the output: overlay it on the boundary, check that the edges follow the boundary and the attributes/ classes are kept, recalculate polygon areas (the old area field is no longer correct after clipping), and save it as a new layer with updated metadata for further analysis."),
    saq(3, T, "What kinds of information should a text file, containing point data have so that the text file can be imported in ArcGIS to map correctly? (5 marks)",
        [("X and Y coordinates (longitude/ easting and latitude/ northing) in separate fields, in decimal degrees or metres - not degrees-minutes-seconds text", 1.5),
         ("The coordinate system/ datum of the coordinates must be known and defined on import (e.g. WGS 84 or DRUKREF 03)", 1),
         ("Optional Z (elevation) field; a unique ID for each point; attribute fields (name, type, value)", 1),
         ("Correct file structure: header row with short field names without spaces/ special characters, consistent delimiter (comma/ tab), numeric fields as numbers, one record per row, no blank/ merged rows", 1.5)],
        "A text (e.g. .csv or .txt) file can be added to ArcGIS with 'XY Table to Point' (Display XY Data) only if it contains:\n1. Coordinates for every point, in two separate numeric fields: X (longitude or easting) and Y (latitude or northing), in decimal degrees or projected units such as metres. Degrees-minutes-seconds written as text must first be converted to decimal degrees.\n2. Knowledge of the coordinate system: the datum and projection in which the coordinates were recorded (e.g. GCS WGS 84 from a GPS, or DRUKREF 03 Bhutan TM), which must be specified on import; otherwise the points will plot in the wrong place.\n3. Optionally a Z field (elevation) if 3D points are needed.\n4. A unique identifier for each point and the attribute fields to be mapped (e.g. name, type, sample value, date).\n5. A clean table structure: the first row as a header with short field names that start with a letter and have no spaces or special characters; a consistent delimiter (comma or tab); one record per row with no blank or merged rows, totals or notes; numbers stored as numbers; and a consistent number of fields in every row."),
    saq(4, T, "What are the main processes that can be applied to vector data? Give an example of vector and raster data each. (5 marks)",
        [("Data management/ editing processes: digitising and editing, topology building and cleaning, attribute queries and joins, projection/ transformation", 1),
         ("Overlay processes: intersect, union, identity, clip, erase, split", 1),
         ("Proximity and other analysis: buffer, near/ distance, dissolve, merge/ append, select by location, network analysis, generalisation", 2),
         ("Examples: vector - roads, rivers (lines), schools (points), land parcels (polygons); raster - satellite image, DEM, land-cover grid", 1)],
        "Main processes applied to vector data:\n1. Data entry and management: digitising and editing features, building and cleaning topology (removing dangles, overshoots, slivers), attribute queries (select by attribute), table joins and relates, field calculation, and projection or coordinate transformation.\n2. Overlay: intersect, union, identity, clip, erase and split, to combine two layers and their attributes (e.g. land use with soils).\n3. Proximity analysis: buffer (zones around features), near and point distance, Thiessen polygons.\n4. Other geoprocessing and analysis: dissolve (merge polygons with the same value), merge and append, select by location (spatial query), spatial join, network analysis (shortest route, service areas), line generalisation (simplify/ smooth) and measurement of length and area.\nExamples: vector data - roads and rivers (lines), schools or hospitals (points), land parcels or dzongkhag boundaries (polygons); raster data - a satellite image, a digital elevation model (DEM) or a land-cover grid."),
]
C1 = """CASE I
The Ministry of Education wants to establish a new school in one of the Dzongkhags in Bhutan. However, the Ministry has no idea where should the school be suitably located."""
C2 = """CASE II
The year of 2020 began with a huge challenge called Covid-19 across the world including Bhutan. Although there was just one casualty in Bhutan until now, the number of Covid-19 cases detected has kept on increasing daily. Due to its impact, Bhutan is losing its economic strength and its GDP has dropped to negative value."""
Q += case(GROUP_TAG, 1, T, C1, items=[
    ("Describe how you would use the application of GIS to do a suitability analysis to determine the best sites for a new school. Describe and explain necessary steps and the methodology or framework that you would like to adopt to produce the desired output.", 50,
     [("Problem definition and framework: objective, study area (dzongkhag), multi-criteria evaluation (MCE/ AHP) suitability framework with a flow chart (data -> criteria -> standardise -> weight -> overlay -> select -> validate)", 6),
      ("Criteria with reasons: slope, elevation/ aspect, distance from roads, distance from settlements/ school-age population, distance from existing schools (catchment, avoid overlap), land availability/ ownership, hazards (landslide, flood, river buffer), protected areas/ forest, utilities (water, electricity), noise/ pollution sources", 10),
      ("Data collection and preparation: DEM, roads, settlements and population (census/ EMIS enrolment), existing schools, cadastre (NLC), land cover, hazard maps, utilities; GPS field data; one coordinate system (DRUKREF 03), clip to study area, convert to rasters of equal cell size", 8),
      ("Analysis: constraints as Boolean masks (exclude steep slopes > ~30%, hazard zones, protected areas, river buffers, private/ built-up land); factors derived (slope, Euclidean/ network distance, density) and reclassified to a common suitability scale (e.g. 1-5)", 10),
      ("Weighting and overlay: weights from experts/ AHP pairwise comparison (consistency check), weighted overlay/ weighted sum, multiply by constraints, suitability map classes", 8),
      ("Site selection, validation and output: minimum area (e.g. contiguous parcels of required size), rank candidate sites, field verification and stakeholder consultation, sensitivity analysis, final maps and report to the Ministry", 8)],
     """I would use a GIS-based multi-criteria evaluation (MCE) suitability analysis, following these steps:
1. Define the problem and framework: the objective is to find the most suitable sites for a new school in the selected dzongkhag. Agree with the Ministry of Education, the Dzongkhag Administration and the National Land Commission on the type of school, the land area needed (e.g. 2-5 acres for buildings, playground and hostels) and the criteria. Framework: data collection -> criteria and constraints -> standardisation (reclassification) -> weighting -> weighted overlay -> candidate sites -> field verification -> final selection.
2. Choose the criteria (factors and constraints), each with a reason:
- Slope: gentle slopes (< 15-20%) are cheaper and safer for construction and playgrounds.
- Access: close to a motorable road (but not on a busy highway, for safety and noise).
- Demand: close to settlements with many school-age children (census and EMIS enrolment data) so walking distances are short.
- Existing schools: far enough from existing schools to serve an unserved catchment and avoid overlap.
- Safety: outside landslide, flood, GLOF and rockfall hazard zones; away from river banks (buffer), and from fault/ unstable slopes.
- Land: government land available and suitable land cover; not in protected areas, biological corridors or forests that must be kept, and not on prime agricultural land if possible.
- Services: near water supply, electricity and telecommunication lines, and health facilities.
- Environment: away from noise and pollution sources (industries, dumping sites).
3. Collect and prepare data: DEM (slope and aspect), road network, settlements and population, existing schools, cadastral parcels and land ownership (NLC), land use/ land cover from satellite imagery, hazard maps, protected areas, rivers, utilities; collect missing data with GPS in the field. Check quality and metadata, bring all layers into DRUKREF 03 (Bhutan TM), clip them to the dzongkhag boundary and convert them to rasters with the same cell size (e.g. 10-30 m).
4. Derive the criterion layers: compute slope from the DEM; Euclidean or network (road) distance to roads, settlements, existing schools, rivers and utilities; population density surfaces; buffer zones around rivers and hazards.
5. Constraints: create Boolean (0/1) masks to exclude unsuitable land - slopes above about 30%, hazard zones, river buffers, protected areas, private or built-up land.
6. Standardise factors: reclassify each factor to a common suitability scale, e.g. 1 (least) to 5 (most suitable) - for example slope 0-10% = 5, 10-20% = 4 ... > 30% = excluded; distance to road 0-500 m = 5 ... > 3 km = 1.
7. Weight the factors: use expert opinion or the Analytic Hierarchy Process (pairwise comparison, consistency ratio below 0.1) - for example slope 0.25, distance to settlements 0.25, distance to road 0.20, hazard 0.15, distance to existing schools 0.10, utilities 0.05.
8. Weighted overlay: suitability = sum of (weight x reclassified factor) multiplied by the constraint masks, producing a suitability map classified as highly suitable, suitable, marginally suitable and unsuitable.
9. Select candidate sites: extract highly suitable cells, convert to polygons and keep only contiguous areas larger than the required size and on government land; rank them by score.
10. Validate and finalise: run a sensitivity analysis (change the weights and see whether the ranking changes), visit the top sites in the field (ground truthing - access, soil, water, land disputes), consult the community, local leaders and the Ministry, and then present maps (suitability map, candidate sites with scores, catchment/ service-area maps) and a short report recommending the best site.
This approach is transparent, repeatable and easy to update, and it ensures the school is safe, accessible and located where children need it."""),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    ("Describe how you would use GIS and Remote Sensing Technology to help the government in managing Covid-19 pandemic.", 50,
     [("Data and spatial database: geocoded cases, tests, contacts, quarantine/ isolation facilities, health facilities, population and vulnerable groups, roads, borders and points of entry; dashboard with privacy protection", 8),
      ("Mapping and surveillance: case and cluster maps, hotspot analysis (kernel density, Getis-Ord Gi*), space-time trends, real-time dashboard (e.g. web GIS) for decision makers and the public", 10),
      ("Risk and vulnerability mapping and zoning: high-risk areas (density, border towns, elderly/ comorbidity), red/ yellow/ green zones for lockdown, containment buffers, movement control", 8),
      ("Health system planning: access/ service-area analysis to hospitals and flu clinics, location of quarantine and isolation centres, testing sites, vaccination centres and supply routing, ambulance routing", 8),
      ("Remote sensing applications: high-resolution imagery/ drones for monitoring borders, crowding and lockdown compliance; night-time lights and land use for economic impact; crop and food security monitoring; air quality change", 8),
      ("Economic recovery and logistics: mapping food and essential supplies distribution, supply chains, affected businesses/ tourism; planning and evaluating recovery; data sharing, privacy and coordination (MoH, NLC, Dzongkhags)", 8)],
     """GIS and remote sensing can support the government at every stage of managing the pandemic:
1. Build a spatial database: geocode confirmed cases, tests and contacts by village/ town (with personal details removed to protect privacy), and combine them with health facilities, flu clinics, quarantine and isolation facilities, population by age (census), vulnerable groups, settlements, roads, border crossings and points of entry. All data are kept in one coordinate system and updated daily.
2. Surveillance and mapping: produce daily maps of cases, clusters and their spread; use hotspot analysis (kernel density, Getis-Ord Gi*) and space-time analysis to find where transmission is increasing; publish a web GIS dashboard so that the National Covid-19 Task Force, Ministry of Health and dzongkhags see the same picture, and inform the public.
3. Risk and vulnerability mapping: combine population density, mobility, proximity to the porous southern border and points of entry, and the share of elderly or people with chronic disease to produce risk maps; use them to define containment zones (red, yellow, green zones), buffers around clusters and checkpoints for movement control during lockdowns.
4. Contact tracing support: map movement histories of cases (with consent) and places visited to identify exposure sites and people to test.
5. Health system planning: service-area and accessibility analysis to see which communities are far from hospitals and flu clinics; location-allocation to site quarantine centres, isolation wards, testing sites and later vaccination centres; route planning for ambulances, sample transport and vaccine cold chain; monitoring of hospital bed and oxygen capacity on a map.
6. Remote sensing: very high-resolution satellite images and drones to monitor the border areas and crowding in towns, check that lockdown measures are followed, and plan temporary facilities; night-time light data to estimate changes in economic activity; land cover and crop monitoring to support food self-sufficiency and agriculture expansion programmes; atmospheric data to see changes in air quality during lockdowns.
7. Logistics during lockdown: map and plan the distribution of food, medicines and essential goods to zones and households, delivery routes and the location of shops and warehouses.
8. Economic impact and recovery: map affected sectors and businesses (tourism, construction, cottage industries), job losses and support schemes; use GIS to plan and target recovery programmes (e.g. infrastructure and agriculture projects) and monitor them.
9. Governance: share data among the Ministry of Health, NLC, Dzongkhags and security agencies through agreed standards, protect personal privacy, and use the maps for evidence-based, quick decisions.
Together, GIS and remote sensing turn case data into maps that show where and when to act, helping the government to contain the virus, use limited health resources well and reduce the economic damage."""),
])
PATTERN = STANDARD
