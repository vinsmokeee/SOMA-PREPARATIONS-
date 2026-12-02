"""ME Technical Paper III (Subject Specialisation Paper), Geographic Information System (GIS), BCSE 2019 - real paper
(examination held 13 October 2019; PDF sent by the founder).
Standard pattern, same as the 2025 GIS paper (the latest), so it is ADDED to the pattern: 30 MCQs, four short answers
x 5, two case options x 50. Part II is 4 x 5 as printed (no part marks printed - marks split in the key points).
Case II printed three questions with no marks: marked 15 + 20 + 15 = 50 by Claude (as GIS 2025 Case I was split).
Figures: none in the paper.
Fixed: MCQ 6 degree signs lost in the text ('260 40'' -> '26° 40''').
Repeats (already in the live GIS bank; recorded as 2019 appearances, NOT loaded again and NOT padded): MCQ 1 (why lines of
latitude and longitude are important), 2 (GIS deals with which data), 3 (capabilities of GIS), 5 (spatial data means data
that has ...), 7 (geo-referencing refers to), 11 (DRUKREF03 projection), 12 (DRUKREF 03 equivalent datum), 15 (TIN stands
for), 16 (contour interval), 21 (SDI stands for), 24 (align an unreferenced dataset), 26 (what a small-scale map shows),
27 (storing a constantly revised multi-user dataset), 30 (estimating values at unknown points - spatial interpolation).
Part I therefore loads 16 MCQs.
Re-layout for repeats: short answer 2 asks the raster/ vector difference, which repeats the live GIS 2021 short answer 1
('difference between raster and vector data structures') - that part is recorded as a 2019 appearance; the new part (what
a DEM is and how it differs from a DSM) is kept as short answer 2 for the full 5 marks, so Part II stays 4 x 5.
Case I (land is scarce - how GIS, surveying and remote sensing can be used for national spatial zoning) is the same
question as the live GIS 2021 Case I (how GIS can help formulate a national land use plan for scarce land): recorded as
a 2019 appearance and NOT loaded or replaced; this paper loads Case II only.
Replaced by new MCQs (marked new): 14 ('GPS uses' - geocentric, Cartesian and geodetic coordinates are all used by GPS,
so three options are defensible), 23 ('what is a datum' - none of the options defines a datum correctly; a and b are
both partly right), 25 (layer drawing order - the options name 'wetland areas' while the stem says watershed areas, and
the options do not say whether the list runs top to bottom).
Checked on the web: MCQ 6 - Bhutan's extent is commonly given as about 26°40'-28°20' N (extreme points about 26°42' and
28°15' N); option a is the only one that encloses the country (Wikipedia 'Geography of Bhutan',
https://en.wikipedia.org/wiki/Geography_of_Bhutan; 'Extreme points of Bhutan').
Similar but kept (different question): MCQ 8 (what metadata is; live 2025 item asks its role), 10 (principle that makes
interpolation possible; live 2021 item asks the name of the principle from its definition), 18 (the term topology; live
items ask the purpose of a topology rule), 29 (GNSS stands for; live item asks which GNSS belongs to the EU), short
answer 1 (GIS and remote sensing with Bhutan applications), Case II (dengue outbreak mapping; no health-outbreak case is
live apart from Covid-19 2020, which asks how GIS and RS help manage a pandemic - different disease and questions).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2019, batch 1"
GROUP_TAG = "gis2019"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "gis"
ADDS_TO_PAPER = True  # 2025 is the latest GIS paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2019 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Geographic Information System (GIS)"

MCQ = r"""[
{
"n": 1,
"stem": "The line of latitudes and longitudes are very important because they are",
"opts": [
"imaginary lines.",
"used to find the exact location of a place.",
"used to divide the earth into heat zones.",
"semi-circles and circles."
]
},
{
"n": 2,
"stem": "GIS deals with which kind of data?",
"opts": [
"Numeric data",
"Binary data",
"Spatial data",
"Complex data"
]
},
{
"n": 3,
"stem": "Which of the following statements is true about the capabilities of GIS?",
"opts": [
"Data capture and preparation.",
"Data management, including storage and maintenance.",
"Data manipulation and analysis.",
"All of the above."
]
},
{
"n": 4,
"stem": "Principle of surveying followed to prevent accumulation of error is",
"opts": [
"to work from whole to part.",
"to work from part to whole.",
"both (a) and (b).",
"None of the above."
]
},
{
"n": 5,
"stem": "By ‘spatial data’ we mean data that has",
"opts": [
"complex values.",
"positional values.",
"graphic values.",
"decimal values."
]
},
{
"n": 6,
"stem": "Bhutan lies between the latitudes of",
"opts": [
"260 40’ and 280 20’N",
"260 20’ and 280 20’N",
"270 40’ and 280 20’N",
"250 40’ and 280 20’N"
]
},
{
"n": 7,
"stem": "Geo-referencing refers to",
"opts": [
"relating spatial with non-spatial data.",
"geodetic network adjustment.",
"linking spatial information to a coordinate system.",
"defining four corners of a map."
]
},
{
"n": 8,
"stem": "What is ‘Metadata’?",
"opts": [
"It is ‘data about data’",
"It is ‘meteorological data’",
"It is ‘oceanic data’",
"It is ‘contour data’"
]
},
{
"n": 9,
"stem": "Key components of ‘spatial data’ quality include",
"opts": [
"positional accuracy.",
"temporal accuracy.",
"lineage and completeness.",
"All of the above."
]
},
{
"n": 10,
"stem": "Interpolation is made possible by a principle called",
"opts": [
"spatial autocorrelation.",
"spatial auto-correction.",
"thematic autocorrelation.",
"thematic auto-correction."
]
},
{
"n": 11,
"stem": "The map projection used in Drukref Grid is",
"opts": [
"polyconic.",
"transverse mercator.",
"lamberts conformal conic.",
"conic."
]
},
{
"n": 12,
"stem": "The DRUKREF 03, the National Geodetic Reference Datum in Bhutan is equivalent to",
"opts": [
"new everest.",
"transverse mercator.",
"lambert conformal conic.",
"WGS84."
]
},
{
"n": 13,
"stem": "GIS differs from surveying and mapping by introducing",
"opts": [
"attribute descriptions.",
"spatial analysis.",
"location determination.",
"temporal information."
]
},
{
"n": 14,
"stem": "GPS uses",
"opts": [
"geo-centric coordinate system.",
"plane coordinate system.",
"cartesian coordinate system.",
"geodetic coordinate system."
]
},
{
"n": 15,
"stem": "What does the TIN stands for?",
"opts": [
"Traffic Internet Network",
"Triangulated Irregular Network",
"Temporal Interest Network",
"Temperature Interface Node"
]
},
{
"n": 16,
"stem": "The vertical distance between two adjacent contours is called as",
"opts": [
"contour interval.",
"contour gradient.",
"contour gap.",
"vertical equivalent."
]
},
{
"n": 17,
"stem": "Which of the following scale of survey is large scale survey?",
"opts": [
"1: 1000000",
"1: 5000000",
"1:5000",
"1:100000"
]
},
{
"n": 18,
"stem": "___________ generally refers to the spatial arrangement among geographic objects and may be managed within a geographic information system through the application of rules such as \"Adjacent to\" or \"may not have gaps\".",
"opts": [
"Topography",
"Topology",
"Proximity",
"Connectedness"
]
},
{
"n": 19,
"stem": "When the contour lines touch each other, it indicates a",
"opts": [
"level surface.",
"vertical cliff.",
"horizontal surface.",
"slope surface."
]
},
{
"n": 20,
"stem": "Geo-database can be a",
"opts": [
"collection of geographic datasets of various types in a common file system folder.",
"collection of maps and information.",
"GIS",
"ICT"
]
},
{
"n": 21,
"stem": "What does SDI stands for?",
"opts": [
"Spatial Data Interface",
"Spatial Data Infrastructure",
"Spatial Data Intention",
"Spatial Data International"
]
},
{
"n": 22,
"stem": "DBMS stands for",
"opts": [
"Database Management System",
"Database Monitoring System",
"Database Manufacturing System",
"Database Mixing Station"
]
},
{
"n": 23,
"stem": "What is a datum?",
"opts": [
"A mathematical model.",
"The mathematical model related to real world features.",
"Real world features projected with minimum distortion from a round earth to flat map.",
"A system of coordinates."
]
},
{
"n": 24,
"stem": "Which method is used to align an unreferenced dataset with one that has spatial reference information?",
"opts": [
"Scaling",
"Re-projecting",
"Georeferencing",
"Defining projections"
]
},
{
"n": 25,
"stem": "If you are making a web map of sampling locations, streams and watershed areas, in what order would you place the layers on the map?",
"opts": [
"Sampling locations, wetland areas, streams.",
"Streams, wetland areas, sampling locations.",
"Sampling locations, streams, wetland areas.",
"It doesn’t matter what order they are in."
]
},
{
"n": 26,
"stem": "What does a small-scale map would show?",
"opts": [
"A larger geographic area than a large-scale map.",
"A smaller geographic area than a large-scale map.",
"The same geographic area as a large-scale map, just at a smaller resolution.",
"The same geographic area as a large-scale map, just at a larger resolution."
]
},
{
"n": 27,
"stem": "When a GIS dataset for a given project is constantly revised, accessed, and manipulated by multiple users, the best practice approach for storing the data is (Choose the best answer)",
"opts": [
"Shapefiles",
"Personal Geodatabase",
"KML files",
"Enterprise Geodatabase"
]
},
{
"n": 28,
"stem": "Which of the following appends together layers of adjoining area? (Choose the best response)",
"opts": [
"Join",
"Merge",
"Union",
"Clip"
]
},
{
"n": 29,
"stem": "What does acronym GNSS stand for?",
"opts": [
"Global National Satellite System",
"Global Navigation Satellite System",
"Global Navstar Satellite System",
"Global Navy Satellite System"
]
},
{
"n": 30,
"stem": "The process of using data points with known values to estimate values at unknown points (in same region or nearby region) is called spatial _______________.",
"opts": [
"prediction",
"interpolation",
"adjustment",
"reflection"
]
}
]
"""

FIX = {6: {"opts": ["26° 40' and 28° 20' N", "26° 20' and 28° 20' N", "27° 40' and 28° 20' N", "25° 40' and 28° 20' N"]}}
KEY = {
    4: ("a", "Surveying works from the whole to the part: a precise main control network is laid first and details are fixed from it, so errors are confined and do not accumulate."),
    6: ("a", "Bhutan lies roughly between 26°40' and 28°20' N (extreme points about 26°42' and 28°15' N); the other bands start too far south or north."),
    8: ("a", "Metadata is data about data - who made a dataset, when, how, its coordinate system, accuracy and content."),
    9: ("d", "Spatial data quality covers positional, attribute and temporal accuracy, lineage, logical consistency and completeness."),
    10: ("a", "Interpolation relies on spatial autocorrelation - nearby points tend to have similar values (Tobler's first law)."),
    13: ("b", "Surveying and mapping locate and describe features; GIS adds spatial analysis of the relationships among them."),
    17: ("c", "1:5,000 has the largest representative fraction, so it is the large-scale survey (more detail, smaller area)."),
    18: ("b", "Topology is the set of spatial relationships (adjacency, connectivity, containment) managed in GIS through rules such as 'must not have gaps'."),
    19: ("b", "Contours of different elevations can meet only where the ground is vertical, i.e. at a cliff."),
    20: ("a", "A (file) geodatabase is a collection of geographic datasets of various types held in a common file system folder (or in a DBMS)."),
    22: ("a", "DBMS stands for Database Management System."),
    28: ("b", "Merge combines adjoining datasets of the same type into one new dataset; join links attributes, union overlays, clip cuts."),
    29: ("b", "GNSS stands for Global Navigation Satellite System - the general term for GPS, GLONASS, Galileo and BeiDou."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Changing a dataset from one coordinate system to another, for example from geographic coordinates (latitude/ longitude) to the DRUKREF 03 Bhutan National Grid, is called",
            ["Digitising", "Re-projection (coordinate transformation)", "Geocoding", "Rasterisation"], "b",
            "Re-projection transforms the coordinates of a dataset from one coordinate system or projection to another."),
    new_mcq(2, T, "Heights above mean sea level shown on topographic maps (orthometric heights) are measured from the",
            ["reference ellipsoid", "centre of the Earth", "geoid", "map projection plane"], "c",
            "Orthometric heights are measured from the geoid, the equipotential surface close to mean sea level; GPS gives heights above the ellipsoid."),
    new_mcq(3, T, "When points, lines and polygons are drawn together on a map, which drawing order from TOP to BOTTOM keeps all features visible?",
            ["Polygons, lines, points", "Lines, polygons, points", "It does not matter", "Points, lines, polygons"], "d",
            "Points go on top, lines next and polygons at the bottom, so area fills do not hide the smaller features."),
    saq(1, T, "What is GIS? How is GIS related to remote sensing? Explain few applications of GIS and remote sensing in the context of Bhutan? (5 marks)",
        [("GIS: a computer-based system (hardware, software, data, people, methods) to capture, store, manage, analyse and display spatially referenced (geographic) data", 1.5),
         ("Relation to RS: remote sensing acquires data about the Earth from satellites/ aircraft/ drones without contact; RS images are a major data source for GIS (land cover, DEM, change detection); GIS supplies ground data, analysis and integration; GPS links both", 1.5),
         ("Applications in Bhutan (any few, explained): land use/ land cover and forest cover mapping (NFI), glacier and glacial lake monitoring for GLOF, landslide and flood hazard mapping, urban and land-use planning (NLC, cadastral), agriculture/ crop monitoring, road and hydropower planning, disaster response, health and census mapping", 2)],
        "A Geographic Information System (GIS) is a computer-based system of hardware, software, data, people and methods used to capture, store, manage, analyse and display data that are referenced to locations on the Earth, so that patterns and relationships can be seen and decisions made. Remote sensing is the acquisition of information about the Earth's surface from a distance, by sensors on satellites, aircraft or drones. The two are closely related: remote sensing images are one of the most important data sources for GIS - land cover, vegetation, water bodies, elevation models and changes over time are extracted from them - while GIS provides the framework to georeference, combine and analyse these products with ground data such as roads, settlements and census information; GPS supplies the ground control and field locations for both. Applications in Bhutan include: mapping land use and land cover and monitoring forest cover for the National Forest Inventory and the constitutional 60% requirement; monitoring glaciers and glacial lakes and mapping GLOF, flood and landslide hazards; cadastral mapping and land administration by the National Land Commission; urban and local area planning; crop and agricultural land monitoring; planning roads, transmission lines and hydropower projects; and emergency response and mapping of health services and population."),
    saq(2, T, "What is digital elevation model (DEM)? How is it different from digital surface model (DSM)? (5 marks)",
        [("DEM: a digital (usually raster or TIN) representation of the bare-earth terrain elevation, with buildings and vegetation removed; from contours, survey/ GPS points, stereo images, radar (SRTM) or LiDAR; used for slope, aspect, watersheds, contours, viewsheds", 2.5),
         ("DSM: elevation of the top surface including everything on the ground - tree canopy, buildings, structures; DSM minus DEM gives object height (normalised DSM, canopy/ building height); DSM used for line-of-sight, urban 3D models, forest canopy studies", 2.5)],
        "A digital elevation model (DEM) is a digital representation of the elevation of the bare ground surface, stored as a raster grid of height values (or as a TIN), with vegetation, buildings and other objects removed. It is produced from contours and spot heights, ground and GPS surveys, stereo aerial or satellite images, radar (for example SRTM) or LiDAR, and it is used to derive slope, aspect, contours, drainage networks and watersheds, viewsheds and flood or landslide models. A digital surface model (DSM) records the elevation of the first surface that the sensor sees, including tree canopies, buildings, bridges and other structures on top of the ground. So the DEM shows the terrain while the DSM shows terrain plus objects; the two are the same only on open bare ground. Subtracting the DEM from the DSM gives a normalised DSM - the height of trees or buildings - which is used to estimate forest canopy height and biomass and to build 3D city models; the DSM is also used for line-of-sight analysis, for example for telecommunication towers."),
    saq(3, T, "What is the difference between spatial resolution and temporal resolution? Explain. (5 marks)",
        [("Spatial resolution: the size of the smallest feature/ ground area represented by one pixel (ground sampling distance), e.g. Landsat 30 m, Sentinel-2 10 m, WorldView about 0.3-0.5 m; finer resolution shows more detail but covers a smaller area with larger data", 2.5),
         ("Temporal resolution: how often a sensor images the same place (revisit time), e.g. Landsat 16 days, Sentinel-2 5 days, MODIS daily; important for monitoring change (crops, floods, snow, fire); trade-off - high spatial resolution sensors often revisit less often", 2.5)],
        "Spatial resolution is the size of the area on the ground represented by one pixel of an image, that is the smallest object the sensor can distinguish. For example, Landsat multispectral images have 30 m pixels, Sentinel-2 has 10 m pixels and very high resolution satellites such as WorldView have about 0.3-0.5 m pixels. Finer spatial resolution shows more detail - individual houses or trees - but each image covers a smaller area and produces more data. Temporal resolution is how often the sensor records the same place on the Earth, its revisit time: for example 16 days for one Landsat satellite, about 5 days for the two Sentinel-2 satellites and daily for MODIS. High temporal resolution is needed to monitor things that change quickly, such as crop growth, floods, snow cover and forest fires, and frequent images also help where clouds often hide the ground, as in Bhutan's monsoon. So spatial resolution is about 'how much detail', while temporal resolution is about 'how often'; there is usually a trade-off between them."),
    saq(4, T, "As a GIS professional which GIS software do you prefer, a proprietary software or open source software? Give reasons. Name few proprietary and open source GIS software you know. (5 marks)",
        [("A clear choice with reasons, e.g. open source: free (no licence cost - important for a small country/ agencies), freely shared and customised, large community, plug-ins, open standards (OGC); OR proprietary: complete, integrated tools, vendor support and training, documentation, stability, industry standard", 2.5),
         ("Balanced note: either is acceptable if justified - many agencies use both (proprietary for enterprise work, open source to cut costs)", 0.5),
         ("Examples - proprietary: ArcGIS (ArcGIS Pro/ ArcMap), ERDAS IMAGINE, ENVI, MapInfo, Global Mapper; open source: QGIS, GRASS GIS, gvSIG, SAGA GIS, PostGIS, GeoServer", 2)],
        "A good answer may choose either type as long as the reasons are sound. For example, I would prefer open source GIS software such as QGIS for most work because: it is free of licence fees, which matters for government agencies, schools and small firms in Bhutan with limited budgets; it can be installed on any number of computers and shared freely; its source code can be adapted and extended, with many plug-ins; it follows open standards (OGC) so data can be exchanged easily; and it has a large, active user community for help. Proprietary software such as ArcGIS has the advantages of a complete, integrated set of tools, professional support, training and documentation, and it is widely used by organisations, so many agencies use both: proprietary software for enterprise databases and specialised work, and open source software to reduce costs. Examples of proprietary GIS and remote sensing software: ArcGIS (ArcGIS Pro, ArcMap), ERDAS IMAGINE, ENVI, MapInfo and Global Mapper. Examples of open source software: QGIS, GRASS GIS, SAGA GIS, gvSIG, PostGIS and GeoServer."),
]
C2 = """CASE II
Recently there was an outbreak of dengue in various parts of the country claiming lives in some cases.
Discuss how you will design a project to:"""
Q += case(GROUP_TAG, 2, T, C2, items=[
    ("1. Map the outbreak of dengue.", 15,
     [("Objective and data: dengue case records from hospitals/ BHUs and the national surveillance system (date of onset, address/ village, age), with privacy protected; base layers - administrative boundaries, settlements, health facilities, roads, population (census)", 4),
      ("Geocoding and field data: geocode cases to village/ household using addresses and GPS; field surveys of larval breeding sites with GPS/ mobile apps; one coordinate system (DRUKREF 03)", 4),
      ("Mapping: point maps, case counts and incidence rates per 1,000 by gewog/ town (choropleth), kernel density/ hotspot maps, time series (weekly maps/ animation) to show spread", 4),
      ("Output: web GIS dashboard for MoH and Dzongkhags, regular updates, maps of risk areas to guide fogging and clean-up", 3)],
     "To map the outbreak I would: (1) define the objective, study area (affected Dzongkhags and towns such as Phuentsholing, Samtse, Gelephu and Samdrup Jongkhar) and period; (2) collect data - confirmed and suspected dengue cases from hospitals, BHUs and the national disease surveillance system with date of onset, address (village/ town/ household), age and sex, removing names to protect privacy; and base layers such as Dzongkhag and gewog boundaries, settlements, buildings, roads, health facilities and census population; (3) geocode each case to its household or village using addresses and GPS collected by health workers with a mobile app, and survey and record mosquito breeding sites (containers, drains, tyres, water tanks) with GPS; keep all data in one coordinate system (DRUKREF 03) in a geodatabase; (4) produce maps - point maps of cases, case counts and incidence rates per 1,000 people by gewog or town ward (choropleth), kernel density and hotspot maps (Getis-Ord Gi*) to find clusters, and weekly maps or animations to show how the outbreak spreads in time; and (5) share the results through a web GIS dashboard updated daily or weekly for the Ministry of Health, Dzongkhag health officers and the public, so that fogging, clean-up campaigns and awareness can be targeted."),
    ("2. If the outbreak has been related to hot climate and presence of stagnant water among others, how will you use spatial analysis techniques to prove the causality?", 20,
     [("Explanatory data: temperature and rainfall (met stations, interpolated - IDW/ kriging; satellite land surface temperature), humidity; stagnant water/ breeding sites from field surveys, high-resolution imagery/ drones, NDWI; elevation (DEM), land cover, drainage, population density, urbanisation", 5),
      ("Hypothesis and exposure analysis: overlay cases with temperature/ elevation zones, buffers around breeding sites and water bodies (e.g. 100-400 m flight range), compare incidence inside vs outside; case-control comparison", 5),
      ("Statistics: spatial autocorrelation (Moran's I), hotspot analysis, spatial and space-time cluster scan; regression - OLS then geographically weighted regression (GWR)/ spatial regression of incidence on temperature, water sites, density; time lag with rainfall/ temperature", 6),
      ("Limits and causality: association is not proof - control confounders (population, travel, reporting), check temporal order, dose-response, consistency, entomological data (Aedes larval indices), ground truth; validate", 4)],
     "I would treat the claim as a hypothesis and test it with spatial data and statistics. (1) Explanatory data: daily or weekly temperature, rainfall and humidity from meteorological stations, interpolated into surfaces by IDW or kriging, and land surface temperature from satellites (e.g. MODIS or Landsat thermal bands); locations of stagnant water and breeding sites from field entomological surveys, drones and high-resolution imagery (water indices such as NDWI); elevation from a DEM (Aedes mosquitoes are mostly found in warm low areas below about 1,000-1,500 m); land cover, drainage, construction sites, population density and housing. (2) Exposure analysis: overlay case locations with temperature and elevation zones; draw buffers around breeding sites and water bodies equal to the Aedes flight range (about 100-400 m) and compare incidence inside and outside the buffers; compare case locations with randomly selected control locations (case-control design). (3) Spatial statistics: test whether cases are clustered with Moran's I and find hotspots with Getis-Ord Gi* or a space-time scan statistic; check whether the hotspots coincide with hot, low-lying areas and stagnant water. (4) Modelling: run regression of incidence by gewog or ward on temperature, density of breeding sites, rainfall, population density and other factors - first ordinary least squares, then spatial regression or geographically weighted regression to allow relationships to vary across space; include time lags, because cases rise some weeks after rain and high temperatures. (5) Causality: a statistical association does not prove cause, so confounders such as population, travel and reporting differences must be controlled, the temporal order (exposure before cases), a dose-response pattern and consistency across places checked, and the results supported by entomological data (larval indices, Aedes aegypti/ albopictus presence) and field verification. If cases consistently rise with temperature and closeness to stagnant water after controlling other factors, the link is strongly supported."),
    ("3. What policy recommendations will you submit to the government to mitigate the outbreak of dengue in future?", 15,
     [("Surveillance and early warning: integrated GIS-based dengue surveillance and dashboard, climate-based early warning, routine entomological surveys and risk maps, data sharing (MoH, NCHM, municipalities)", 4),
      ("Source reduction and vector control: clean-up campaigns, remove containers/ tyres, cover water tanks, improve drainage and waste management; targeted larviciding/ fogging in hotspots; building and town planning rules to avoid stagnant water", 5),
      ("Health system and community: prepare hospitals in risk areas (diagnostics, beds, case management), community participation and awareness, cross-border cooperation with India, climate adaptation planning; research and evaluation", 6)],
     "Recommendations: (1) set up a permanent, GIS-based dengue surveillance system linking all hospitals and BHUs, with a web dashboard and maps of risk areas updated weekly, and an early warning system that uses temperature and rainfall forecasts from the National Centre for Hydrology and Meteorology; (2) carry out routine entomological surveys in high-risk towns before and during the monsoon, and map breeding sites; (3) make source reduction the main control measure - regular community clean-up campaigns, removing discarded containers and tyres, covering water storage tanks, maintaining drains, and proper solid waste management by municipalities; use larvicides and fogging targeted at hotspots shown on the maps rather than everywhere; (4) include mosquito control in building and urban planning rules - good drainage, no open water at construction sites; (5) prepare the health system in risk areas with rapid diagnostic tests, trained staff, beds and fluid management protocols, and plan for surges; (6) run awareness and community participation programmes (schools, desuups, local leaders) on removing breeding sites and seeking early care; (7) cooperate across the border with neighbouring Indian states, since many cases are in southern border towns; and (8) include dengue in climate change adaptation and health plans, support research, and evaluate the interventions each year."),
])
for x in Q:
    if x.get("key") == "M6":
        x["issues"] = ["Source checked: Wikipedia 'Geography of Bhutan' (https://en.wikipedia.org/wiki/Geography_of_Bhutan) and 'Extreme points of Bhutan' - Bhutan lies about 26°42'-28°15' N, inside option a (26°40'-28°20' N); no other option encloses it."]
PATTERN = STANDARD
