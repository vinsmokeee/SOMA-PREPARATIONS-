"""ME Technical Paper III (Subject Specialisation Paper), GIS, BCSE 2023 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2025 GIS paper (the latest), so it is ADDED to the pattern.
Short answer 2 printed no part marks: five terms x 1 mark. Each case is one 50-mark question (as in GIS 2025 Case II).
Repeats (already in the bank; recorded as 2023 appearances): MCQs 5, 9, 12, 21, 26 (replaced by new MCQs 2-6).
Replaced by a new MCQ (marked new): 28 (image rectification and georeferencing are both defensible).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, GIS): BCSE 2023, batch 1"
GROUP_TAG = "gis2023"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "gis"
ADDS_TO_PAPER = True  # 2025 is the latest GIS paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2023 Main Examination, Technical Paper III, GIS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "GIS"

MCQ = r"""[
{
"n": 1,
"stem": "Which option is another name for a line of latitude?",
"opts": [
"Meridian",
"Lesser circle",
"Parallel",
"Longitude"
]
},
{
"n": 2,
"stem": "Which decimal degrees coordinate corresponds to 50°22'10\" N?",
"opts": [
"50.3667",
"50.3639",
"50.0028",
"50.3694"
]
},
{
"n": 3,
"stem": "Key requirements of integration of GIS Datasets produced by different agencies is that",
"opts": [
"The datasets must have compatible accuracy standard",
"The datasets must have compatible coordinate system",
"The datasets must have compatible symbolization standards",
"All of the above"
]
},
{
"n": 4,
"stem": "Azimuthal projections preserve which of the following spatial properties from one central point to every other point?",
"opts": [
"Distance",
"Area",
"Shape",
"Direction"
]
},
{
"n": 5,
"stem": "The map projection used in Drukref03 grid is",
"opts": [
"Polyconic",
"Transverse Mercator",
"Lamberts conformal conic",
"Conic"
]
},
{
"n": 6,
"stem": "What is the primary purpose of triangulation in surveying?",
"opts": [
"Measuring distances accurately",
"Establishing property boundaries",
"Determining elevation changes",
"Determining the location of distant points"
]
},
{
"n": 7,
"stem": "Which of the following is correct regarding Triangulated Irregular Network (TIN)?",
"opts": [
"It is set of adjacent, non-overlapping triangles computed from irregularly spaced points.",
"It is vector-based representation of physical land surface, made with irregularly distributed nodes and lines.",
"It is most suitable method for representing a continuous surface in a vector GIS system.",
"All of the above."
]
},
{
"n": 8,
"stem": "Which among the following wave is not employed in case of remote sensing?",
"opts": [
"X-ray",
"Visible ray",
"Thermal IR",
"Radio waves"
]
},
{
"n": 9,
"stem": "In photogrammetry, what is an \"orthophoto\"?",
"opts": [
"A photo with an orthographic projection",
"An aerial photo taken with a drone",
"A photo taken from a satellite",
"A photo corrected for geometric distortions to create a map-like image"
]
},
{
"n": 10,
"stem": "An 8-bits image can have _________ total number of pixel values.",
"opts": [
"64",
"128",
"256",
"65536"
]
},
{
"n": 11,
"stem": "Which attribute or feature type can be represented as continuous data?",
"opts": [
"Hydrography",
"Land use",
"Soil type",
"Elevation"
]
},
{
"n": 12,
"stem": "Which band combination helps users identify healthy vegetation?",
"opts": [
"Red, Green, Blue",
"Near infrared, Red, Green",
"Panchromatic",
"Red, Green, Coastal"
]
},
{
"n": 13,
"stem": "How can modifying band combinations assist with interpreting different phenomena and features within an image?",
"opts": [
"Because modifying band combinations provides a work-around to visualize multiple single-band images at one time, phenomena and features can be easily interpreted.",
"Because modifying band combinations creates a copy of the image, the features and phenomena in the images can be compared side by side in the software.",
"Because spatial resolution determines which phenomena and features are visible, certain band combinations can be used to provide further clarity of the image.",
"Because different features absorb and reflect energy differently, specific band combinations can highlight or exaggerate phenomena and features within an image"
]
},
{
"n": 14,
"stem": "Which statement best describes the shape of the earth?",
"opts": [
"The earth is a prolate ellipsoid, which closely approximates a sphere.",
"The earth is an oblate ellipsoid, which closely approximates a sphere.",
"The earth's shape bulges at the two poles.",
"The earth is a perfect sphere."
]
},
{
"n": 15,
"stem": "In which of the following ways, meridians are projected in cylindrical projection.",
"opts": [
"Mathematically",
"Geometrically",
"Horizontally",
"Vertically"
]
},
{
"n": 16,
"stem": "________________ are devices on which camera or sensors are mounted for viewing earth to get image or photographs.",
"opts": [
"Platforms",
"Mounting",
"Radio antenna",
"None of the above"
]
},
{
"n": 17,
"stem": "A vertical photograph was taken from an aircraft flying at an altitude of 2000 m above mean sea level. The focal length of the camera is 175 mm. The scale of the photograph for a hill of an elevation of 250 m is",
"opts": [
"1/10000",
"1/150000",
"1/200000",
"1/25000"
]
},
{
"n": 18,
"stem": "To determine the shortest route between two hospitals. Which collection of geoprocessing tools would be a good place to start when looking for a routing tool?",
"opts": [
"Network Analyst Tools",
"Analysis Tools: Overlay toolset",
"Analysis Tools: Statistics toolset",
"Analysis Tools: Proximity toolset"
]
},
{
"n": 19,
"stem": "Determine the scale of the map if the distance on the map is given as 2cm which is equal to 1km on the ground.",
"opts": [
"1: 50000",
"1: 5000",
"1: 100000",
"1: 500000"
]
},
{
"n": 20,
"stem": "Type of surveying in which the shape of the earth taken into account is __________",
"opts": [
"Topographic Surveying",
"Hydrographic Surveying",
"Geodetic Surveying",
"Plane Surveying"
]
},
{
"n": 21,
"stem": "Which image classification technique allows the algorithm to define classes during image classification?",
"opts": [
"Deep learning object-based",
"Unsupervised pixel-based",
"Supervised object-based",
"Supervised pixel-based"
]
},
{
"n": 22,
"stem": "Resampling of a raster image:",
"opts": [
"Increases the accuracy",
"Increases the precision",
"Decreases data details",
"Increases data details"
]
},
{
"n": 23,
"stem": "____________ often referred to as bit depth, is the range of possible data values that can be stored in each band. It describes sensitivity or brightness values to distinguish features viewed in the same region of the EMS.",
"opts": [
"Spectral resolution:",
"Spatial resolution:",
"Radiometric resolution:",
"Temporal resolution:"
]
},
{
"n": 24,
"stem": "The electromagnetic spectrum (EMS) helps users understand which information?",
"opts": [
"Particular wavelength ranges where remote sensing sensors collect, measure, and record responses from various regions of energy",
"Highly accurate measurement recordings from pulsed light energy returning from the surface of the earth to the active sensor",
"The spatial resolution or the area of the ground represented in each individual pixel in the imagery dataset",
"Using precise wavelength measurements to determine the geographic coordinate system in which the imagery dataset should be visualized"
]
},
{
"n": 25,
"stem": "________________represent meridians as straight, evenly spaced, vertical lines; they represent parallels as straight, horizontal lines.",
"opts": [
"Cylindrical projections",
"Conic projections",
"Planar projections",
"None of the above"
]
},
{
"n": 26,
"stem": "The best approach for storing a large quantity of GIS dataset that need to be constantly revised, accessed, manipulated and updated by multiple users would be",
"opts": [
"Shape files",
"Personal Geodatabase",
"Raster files",
"Enterprise Geodatabase"
]
},
{
"n": 27,
"stem": "The process of using known values of a point to estimate the value of unknown points in the same or nearby region is called",
"opts": [
"Spatial Interpolation",
"Spatial Prediction",
"Spatial Adjustment",
"Spatial Estimation"
]
},
{
"n": 28,
"stem": "The geometric transformation of a remote sensing image to a map projection plane is best described by",
"opts": [
"resampling",
"image rectification",
"georeferencing",
"image calibration"
]
},
{
"n": 29,
"stem": "It is easy to integrate GIS, Remote Sensing and GPS technologies because these are",
"opts": [
"Digital, special and generic",
"Digital, analogue and manual",
"Digital, spatial and generic",
"Negative, positive and neutral"
]
},
{
"n": 30,
"stem": "A satellite image with 1m spatial resolution covers an area of 1m2, whereas a pixel with 0.1m spatial resolution covers an area of",
"opts": [
"0.1 m2",
"0.001 m2",
"10 cm2",
"100 cm2"
]
}
]"""
FIX = {}
KEY = {
    1: ("c", "Lines of latitude are parallels."), 2: ("d", "50 + 22/60 + 10/3600 = 50.3694°."), 3: ("d", "Integration needs compatible accuracy, coordinate systems and symbolisation."),
    4: ("d", "Azimuthal projections keep true direction from the centre point."),
    6: ("d", "Triangulation fixes the positions of distant points from measured angles."), 7: ("d", "All three statements describe a TIN."),
    8: ("a", "X-rays are absorbed by the atmosphere and not used in earth remote sensing."),
    10: ("c", "2⁸ = 256 values (0-255)."), 11: ("d", "Elevation varies continuously."),
    13: ("d", "Features reflect and absorb wavelengths differently, so band combinations highlight them."), 14: ("b", "The earth is an oblate ellipsoid (flattened at the poles)."),
    15: ("d", "Meridians appear as vertical straight lines."), 16: ("a", "Platforms (aircraft, satellites, drones) carry sensors."),
    17: ("a", "S = f/(H - h) = 0.175/(2000 - 250) = 1/10 000."), 18: ("a", "Network Analyst does routing."), 19: ("a", "2 cm : 100 000 cm = 1 : 50 000."),
    20: ("c", "Geodetic surveying accounts for the earth's curvature."),
    22: ("c", "Resampling interpolates new cell values and cannot add detail; generally detail is lost."), 23: ("c", "Radiometric resolution (bit depth)."),
    24: ("a", "The EMS shows the wavelength ranges sensors record."), 25: ("a", "Cylindrical projections."),
    27: ("a", "Spatial interpolation."), 29: ("c", "All three are digital, spatial and generic technologies."), 30: ("d", "0.1 m × 0.1 m = 0.01 m² = 100 cm²."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Assigning real-world coordinates to a scanned map using ground control points is called", ["georeferencing", "digitising", "geocoding", "buffering"], "a",
            "Georeferencing links image or map coordinates to a coordinate system using control points."),
    new_mcq(2, T, "A DEM with 30 m cells covering an area of 3 km × 3 km contains how many cells?", ["100", "1 000", "10 000", "90 000"], "c",
            "(3000/30) × (3000/30) = 100 × 100 = 10 000 cells."),
    new_mcq(3, T, "Which index is calculated as (NIR - Red)/(NIR + Red)?", ["NDWI", "NDVI", "NDBI", "SAVI"], "b",
            "NDVI uses near-infrared and red reflectance; healthy vegetation gives high values."),
    new_mcq(4, T, "In a raster, a 'NoData' value indicates", ["a cell with value zero", "a cell for which no information is available", "the highest elevation", "a water body"], "b",
            "NoData marks cells with missing or undefined values, distinct from 0."),
    new_mcq(5, T, "Which GPS positioning method gives centimetre-level accuracy in real time using a base station?", ["Autonomous (single receiver) positioning", "RTK (Real-Time Kinematic)", "Dead reckoning", "Compass traverse"], "b",
            "RTK uses carrier-phase corrections from a nearby base station."),
    new_mcq(6, T, "A topology rule 'Must not overlap' applied to land parcels ensures that", ["parcels do not share any area with each other", "parcels have no attributes", "parcels are all the same size", "parcels must be rectangular"], "a",
            "Topology rules enforce spatial integrity; parcels may share edges but not area."),
    saq(1, T, "What is geoprocessing in GIS, and how does it enhance spatial analysis capabilities? Provide examples of geoprocessing tools and their applications. (5 marks)",
        [("Definition: operations that take input GIS data, apply a tool/ function and produce new output data", 1.5), ("Enhances analysis: automate, combine/ chain tools (ModelBuilder, Python), derive new information, repeatable workflows", 1.5),
         ("Examples with applications: buffer, clip, intersect/ union/ overlay, dissolve, merge, slope/ hillshade, interpolation, network routing", 2)],
        "Geoprocessing is any GIS operation that takes input datasets, applies a tool or function, and creates new output data - for example overlay, extraction or proximity analysis. It enhances spatial analysis by letting users derive new information from existing layers, combine many tools into automated, repeatable workflows (ModelBuilder or Python scripts) and process large datasets consistently. Examples: Buffer - zones 30 m on each side of rivers where construction is restricted; Clip - extracting roads within a dzongkhag; Intersect/Union - overlaying land use and landslide hazard maps to find risky settlements; Dissolve and Merge - combining gewog boundaries; Slope and Hillshade from a DEM for road alignment; Interpolation of rainfall station data."),
    saq(2, T, """Explain the following terms:
a) Active remote sensing (1 mark)
b) Spheroid (1 mark)
c) Spectral resolution (1 mark)
d) Ground sampling distance (1 mark)
e) Pan sharpening (1 mark)""",
        [("a) Sensor provides its own energy and records the reflected return (radar/ SAR, LiDAR); works day/ night, through cloud for radar", 1), ("b) Ellipsoid of revolution approximating the earth's shape (e.g. WGS84/ GRS80), used as a reference surface for coordinates", 1),
         ("c) Number and width of wavelength bands a sensor records; finer = narrower, more bands (hyperspectral)", 1), ("d) Distance on the ground between centres of adjacent pixels - pixel size on the ground", 1),
         ("e) Merging a high-resolution panchromatic band with lower-resolution multispectral bands to produce a high-resolution colour image", 1)],
        """a) Active remote sensing uses a sensor that sends out its own energy and measures what is reflected back - e.g. radar (SAR) and LiDAR; it works day and night, and radar penetrates cloud.
b) A spheroid (reference ellipsoid) is a mathematically defined ellipsoid of revolution that approximates the shape of the earth, such as WGS 84 or GRS 80, used as the base for geographic coordinates.
c) Spectral resolution is the number and width of the wavelength bands a sensor records; narrower and more numerous bands (as in hyperspectral sensors) give finer spectral resolution.
d) Ground sampling distance is the distance on the ground between the centres of two adjacent pixels, i.e. the ground size represented by one pixel (e.g. 10 m for Sentinel-2 visible bands).
e) Pan sharpening merges a high-resolution panchromatic band with lower-resolution multispectral bands to create a colour image with the panchromatic band's sharper detail."""),
    saq(3, T, "Describe the concept of remote sensing image classification. What are supervised and unsupervised classification methods, and how are they applied in remote sensing analysis? (5 marks)",
        [("Concept: assigning pixels/ objects to land cover classes based on spectral (and spatial) characteristics to make thematic maps", 1.5), ("Supervised: analyst selects training samples of known classes; algorithms (maximum likelihood, random forest, SVM); accuracy assessment", 1.5),
         ("Unsupervised: algorithm clusters pixels (ISODATA, k-means) into spectral classes, analyst labels them afterwards; applications/ when used", 2)],
        "Image classification is the process of grouping pixels (or segmented objects) into thematic classes such as forest, agriculture, water and built-up area, based on their spectral values and sometimes texture and shape, to produce land use/land cover maps. Supervised classification: the analyst first collects training samples of known classes from field data or high-resolution imagery; the software learns their spectral signatures and assigns every pixel using algorithms such as maximum likelihood, random forest or support vector machine; results are checked with an accuracy assessment (confusion matrix, kappa). Unsupervised classification: the algorithm (ISODATA, k-means) groups pixels into a chosen number of spectral clusters without prior training data, and the analyst then labels and merges the clusters; it is useful when little ground information is available or for an initial exploration."),
    saq(4, T, "What are geodatabases in GIS, and how do they differ from file-based data storage? Explain the advantages of using geodatabases in GIS workflows. (5 marks)",
        [("Geodatabase: a database (file, personal, enterprise) storing feature classes, rasters, tables, relationships and rules in one container", 1.5), ("Difference from shapefiles/ files: single structured container vs many separate files; size limits; topology, domains, relationships, multi-user", 1.5),
         ("Advantages: data integrity (domains, subtypes, topology), large storage, versioning and multi-user editing, relationships, better performance, security/ backups", 2)],
        "A geodatabase is a database container that stores spatial and attribute data together - feature classes, feature datasets, raster datasets, tables, relationship classes, topology and rules - as a file geodatabase, personal geodatabase or enterprise (multi-user) geodatabase on a DBMS. File-based storage such as shapefiles keeps each layer as several separate files with size limits (2 GB), short field names and no rules or relationships. Advantages of geodatabases: data integrity through domains, subtypes and topology rules; relationships between tables; storage of very large datasets with better performance; versioning, replication and simultaneous editing by many users (enterprise); central security and backup; and easier management and sharing of all related data."),
]
C1 = """CASE I
The ongoing crisis in Ukraine, exacerbated by the covid 19 pandemic, has drawn global scrutiny towards the worldwide food crisis and its impact on individual nations' food security. In light of this, the Ministry of Agriculture and Livestock is presently drafting the 2022 Draft Food and Nutrition Security Policy for Bhutan."""
C2 = """CASE II
One of the most prominent characteristics of Bhutan's environment lies in its unwavering commitment to the preservation of its rich biodiversity. The nation has steadfastly pursued a delicate equilibrium between advancing human development and safeguarding its natural surroundings. Bhutan has recognized the conservation of the environment as one of the pillars of Gross National Happiness - a testament to its environmental dedication. As part of this endeavour, the National Land Commission has recently published the Land Use Land Cover (LULC) maps for the year 2020."""
Q += case("gis2023", 1, T, C1, items=[
    ("Assuming the role of a GIS officer within the aforementioned agency, explain step-by-step how Geographic Information System (GIS) and Remote Sensing (RS) technology can be optimally used as a policy intervention tool to enhance food production efficiency, leading to increased food self-sufficiency and security.", 50,
     [("Step 1-2: define objectives/ policy questions with stakeholders; build a geodatabase (LULC, soils, DEM/ slope, climate, irrigation, roads, markets, census/ farm data, fallow land)", 10),
      ("Step 3: land suitability/ capability analysis (multi-criteria overlay, AHP) for crops; identify fallow/ underused land and potential for expansion; agro-ecological zoning", 10),
      ("Step 4: crop monitoring with satellite imagery (NDVI, Sentinel/ Landsat), crop area mapping, yield estimation, drought/ pest/ flood early warning, climate risk", 10),
      ("Step 5: infrastructure and supply chain - irrigation planning, farm roads, storage, market access/ network analysis; human-wildlife conflict hotspots", 8),
      ("Step 6: decision support and dissemination - WebGIS dashboards, mobile apps for farmers, targeting subsidies/ interventions; monitoring and evaluation of policy indicators", 8), ("Clear logical steps, Bhutan context, data/ capacity challenges", 4)],
     "1. Define the policy questions with the ministry and stakeholders (where can production increase, which areas are food insecure, what limits yields). 2. Build a central geodatabase: land use/land cover, soil maps, DEM-derived slope and aspect, rainfall and temperature, irrigation schemes, roads, markets and storage, settlement and census data, fallow land records, human-wildlife conflict data. 3. Land suitability analysis: multi-criteria overlay (e.g. AHP weights) of soil, slope, climate and water to map which areas suit rice, maize, potatoes, vegetables or fruit; identify fallow and underused land that could be brought back into production; agro-ecological zoning. 4. Crop monitoring with satellite imagery (Sentinel-2, Landsat): map crop types and areas each season, monitor crop health with NDVI, estimate yields, and provide early warning of drought, floods, hail and pest outbreaks (e.g. fall armyworm). 5. Plan infrastructure: irrigation channel and water source mapping, farm road alignment, cold storage and collection centres located with network analysis to cut post-harvest losses and link farmers to markets; map wildlife-conflict hotspots for electric fencing. 6. Decision support: WebGIS dashboards for policymakers showing production, self-sufficiency ratios and vulnerable gewogs; mobile apps for extension officers and farmers; target subsidies and programmes spatially; monitor and evaluate policy indicators over time. Address challenges: data gaps, cloud cover (use radar), capacity building and data sharing among agencies."),
])
Q += case("gis2023", 2, T, C2, items=[
    ("As a GIS officer, you've been assigned the responsibility of creating the next edition of Land Use and Land Cover (LULC) maps for Bhutan. Briefly outline the general methodology you would adopt to develop the next edition of LULC maps for Bhutan.", 50,
     [("Planning: objectives, classification scheme consistent with LULC 2010/ 2016/ 2020 (forest types, agriculture, built-up, water, snow, etc.), minimum mapping unit, coordinate system DRUKREF 03", 8),
      ("Data acquisition: satellite imagery (Sentinel-2/ Landsat/ high-resolution), DEM, ancillary data (forest inventory, cadastral, roads), cloud-free compositing (Google Earth Engine), season choice", 8),
      ("Pre-processing: atmospheric/ radiometric correction, orthorectification, mosaicking, cloud/ shadow masking, topographic correction for mountains", 8),
      ("Classification: training samples from field/ high-resolution images, supervised (random forest)/ object-based classification, indices (NDVI, NDWI), DEM; post-classification editing and change detection with 2020", 12),
      ("Accuracy assessment: independent field validation points, confusion matrix, overall accuracy/ kappa", 8), ("Outputs: maps, area statistics by dzongkhag, metadata, publication/ WebGIS, stakeholder validation", 6)],
     "1. Planning: define objectives and keep the classification scheme consistent with earlier editions (2010, 2016, 2020) so change can be measured - forest types (broadleaf, conifer, mixed), shrubs, meadows, agriculture (dry and wet land), built-up, water, snow and glaciers, bare areas, landslides; set the minimum mapping unit and use the DRUKREF 03 coordinate system. 2. Data acquisition: recent cloud-free satellite imagery (Sentinel-2 at 10 m, Landsat, or very high resolution for urban areas), radar for cloudy areas, a DEM, and ancillary data (national forest inventory plots, cadastral maps, roads, settlements). 3. Pre-processing: atmospheric and radiometric correction, orthorectification, topographic (terrain illumination) correction for steep slopes, cloud and shadow masking, compositing and mosaicking - e.g. in Google Earth Engine. 4. Classification: collect training samples from field surveys and high-resolution images; classify with a supervised machine-learning algorithm (random forest) or object-based image analysis, using spectral bands, indices (NDVI, NDWI, NDBI) and DEM layers; post-classification cleaning and manual editing; change detection against LULC 2020. 5. Accuracy assessment with independent stratified random validation points (field and imagery), confusion matrix, overall accuracy and kappa, and corrections. 6. Outputs: final maps and area statistics by dzongkhag and gewog, metadata and a report, validation workshops with agencies, and publication through the National Land Commission's WebGIS."),
])
PATTERN = STANDARD
