"""ME Technical Paper III (Subject Specialisation Paper), Geographic Information System (GIS): NEW questions, batch 1.
Written by Claude (not from a real paper) to give the specialisation `gis` more fresh mocks. 152 MCQs only, spread over data models
and formats, databases, coordinate systems and projections, GNSS, satellite remote sensing and image classification, spatial analysis,
terrain and hydrology, spatial statistics, cartography, photogrammetry/UAV/LiDAR, web GIS and data quality, plus a few Bhutan land-law
and national-grid items. Numeric answers are computed by python3 inside this module (f-strings). Satellite, GNSS, OGC, shapefile and
Bhutan facts were checked with web search summaries only (pages could not be opened); sources are recorded in ai_review.issues.
Everything is in Claude's own words. Every item is marked new and flagged for editors; no past-paper appearance (SOURCE year None).
Answer keys and explanations: please check before publishing.
"""
import os, runpy, math
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, new_mcq = _c["RUBRIC"], _c["STANDARD"], _c["new_mcq"]

BATCH = "ME Paper III (Technical, GIS): new questions, batch 1"
GROUP_TAG = "gisnew1"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "gis"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Geographic Information System (GIS)"
T = TOPIC
S_SHP="Source: Esri, Geoprocessing considerations for shapefile output https://pro.arcgis.com/en/pro-app/3.4/tool-reference/appendices/geoprocessing-considerations-for-shapefile-output.htm"
S_OGC="Source: OGC, GeoPackage Standard https://www.ogc.org/standard/geopackage/ ; OGC standards overview https://live.osgeo.org/en/overview/ogc_overview.html"
S_GPS="Source: GPS.gov, Space Segment https://www.gps.gov/systems/gps/space"
S_NAVIC="Source: ISRO, Satellite Navigation Services https://www.isro.gov.in/SatelliteNavigationServices.html"
S_S2="Source: ESA, Sentinel-2 mission overview https://sentinel.esa.int/web/sentinel/missions/sentinel-2/overview ; ESA Sentinel-2 instrument https://esa.int/Applications/Observing_the_Earth/Copernicus/Sentinel-2/Instrument"
S_L8="Source: USGS, Landsat 8 https://www.usgs.gov/landsat-missions/landsat-8"
S_LAND="Source: Land Act of Bhutan 2007 (FAOLEX / UNEP LEAP) https://faolex.fao.org/en/documents/LEX-FAOC155083/land-act-of-bhutan-2007-btn-2007"
S_BNG="Source: NLCS Bhutan, BNG2023 summary report https://miranet.nlcs.gov.bt/public/reports/bng2023_summary_report.pdf"

_ALL=[]
_L=[]
# data models, formats, databases
_L+=[
("A shapefile column heading (field name) is limited to how many characters?",["10","8","32","64"],"The dBASE table inside a shapefile cannot hold field names longer than 10 characters, so long names are shortened.",[S_SHP]),
("Which file of a shapefile set stores the attribute table?",[".dbf",".shp",".shx",".prj"],"The .shp holds geometry, .shx the index, .dbf the attributes and .prj the coordinate system text.",[S_SHP]),
("A single shapefile has which of these limitations?",["Each component file is limited to about 2 GB","It can only hold raster cells","It cannot store polygons","It stores no geometry at all"],"Shapefiles hold vector geometry but each component file (.shp/.dbf) is capped at 2 GB.",[S_SHP]),
("GeoPackage (OGC) is best described as:",["a single-file SQLite-based container for vector and raster data","a satellite navigation message format","a web map tile naming scheme","a map symbol library"],"A GeoPackage is a portable SQLite database file that can hold features, tiles and attributes.",[S_OGC]),
("Which OGC web service returns map images (pictures) rather than the underlying features?",["WMS","WFS","WCS","CSW"],"Web Map Service returns rendered, georeferenced images; WFS gives features and WCS gives coverage data.",[S_OGC]),
("Which OGC service lets a client request and edit the actual vector features and their attributes?",["WFS (transactional)","WMS","WMTS","KML"],"Web Feature Service delivers features at feature level; the transactional version also allows insert, update and delete.",[S_OGC]),
("Which OGC service is designed to deliver raster 'coverage' data such as elevation or imagery values, not just pictures?",["WCS","WMS","WFS","GML"],"Web Coverage Service returns the data values of coverages, so a client can analyse them.",[S_OGC]),
("A GeoTIFF file differs from an ordinary TIFF image because it:",["carries georeferencing information in its tags","uses lossy compression only","stores only vector lines","cannot hold more than one band"],"GeoTIFF embeds the coordinate reference and location tags so the image can be placed on the Earth.",[]),
("GeoJSON stores geographic features using:",["JSON text with geometry and properties","a binary raster grid","a proprietary compressed mesh","a spreadsheet macro"],"GeoJSON is a plain-text JSON format with geometry types such as Point, LineString and Polygon, plus a properties object.",[]),
("Which statement about a topological data structure is correct?",["It records which features are adjacent or connected","It stores each polygon independently with no shared boundaries","It can only hold raster images","It removes the need for coordinates"],"Topology stores adjacency and connectivity (nodes, arcs, faces), which allows analysis of neighbours and networks.",[]),
("In the relational model a 'primary key' of an attribute table is a field that:",["uniquely identifies each record","stores the map scale","holds the geometry","lists all other tables"],"A primary key has a unique value in every row so records can be identified and related.",[]),
("Linking two tables through a common field so their columns are shown together is called a:",["join","buffer","dissolve","clip"],"A table join matches records by a shared key field; a spatial join matches by location instead.",[]),
("A 'spatial join' assigns attributes from one layer to another based on:",["location relationship such as 'within' or 'nearest'","a common field name only","the file size","the colour of symbols"],"A spatial join uses geometry relations (intersect, within, closest) instead of a key field.",[]),
("In SQL, which clause selects only the records that satisfy a condition?",["WHERE","GROUP","ORDER","UNION"],"WHERE filters rows, for example WHERE population > 5000.",[]),
("Which SQL query selects all parcels with an area greater than 500 square metres from a table named parcels?",["SELECT * FROM parcels WHERE area > 500","SELECT area FROM parcels SORT 500","DELETE FROM parcels WHERE area > 500","UPDATE parcels SET area > 500"],"SELECT with a WHERE condition returns the matching records.",[]),
("PostGIS is:",["a spatial extension of the PostgreSQL database","a satellite sensor","a handheld GPS receiver","a printing format for maps"],"PostGIS adds geometry types and spatial functions to PostgreSQL.",[]),
("An 'attribute domain' in a geodatabase is used to:",["restrict a field to a valid list or range of values","change the map projection","compress rasters","draw labels"],"Domains enforce valid values (e.g. land-use codes) and so improve data quality.",[]),
("A 'feature dataset' in a geodatabase groups feature classes that share:",["the same coordinate system","the same colour","the same file extension","the same author name"],"Feature classes in one feature dataset must share a spatial reference so topology can be built between them.",[]),
("Versioned editing in an enterprise geodatabase allows:",["several editors to work at the same time without locking the whole dataset","only one editor at any time","editing without any database","automatic conversion to raster"],"Versioning lets many people edit in separate versions and later reconcile and post changes.",[]),
("Which of these is a raster data example?",["A digital elevation model","A road centreline layer","A parcel boundary polygon","A well point layer"],"A DEM is a grid of cell values (elevation), so it is raster.",[]),
("Which data model is best for representing a continuous phenomenon such as temperature?",["Raster (field) model","Point vector only","Polyline vector only","Text attribute table only"],"Fields that vary smoothly across space are naturally stored as grids.",[]),
("Run-length encoding and quadtrees are methods for:",["compressing raster data","drawing vector buffers","projecting maps","converting GPS time"],"They reduce storage by recording runs or blocks of identical cell values.",[]),
("Cell values in a raster that stand for classes such as land cover should be stored as:",["integer (categorical) values","floating-point averages only","text only inside the file name","the scale of the map"],"Classes are discrete codes, so integer cells with a lookup table are used.",[]),
("A raster has 400 rows and 500 columns with 30 m cells. The area it covers is:",[f"{400*500*900/1e6:.0f} km2",f"{400*500*30/1e6:.0f} km2",f"{400*500/1e6:.2f} km2",f"{(400+500)*30/1e3:.1f} km2"],"Area = 400 x 500 x (30 x 30) m2 = 180 000 000 m2 = 180 km2.",[]),
("A 12-bit sensor can record how many different digital number levels per pixel?",["4096","1024","256","12"],"2^12 = 4096 levels.",[]),
("A single-band 8-bit raster of 1000 x 1000 cells, stored without compression, needs about:",["1 MB","8 MB","125 kB","10 MB"],"1 000 000 cells x 1 byte = about 1 MB.",[]),
("A three-band 16-bit raster of 2000 x 2000 cells, uncompressed, occupies about:",[f"{2000*2000*3*2/1e6:.0f} MB",f"{2000*2000*3/1e6:.0f} MB",f"{2000*2000*2/1e6:.0f} MB",f"{2000*2000*3*16/1e6:.0f} MB"],"4 000 000 cells x 3 bands x 2 bytes = 24 MB.",[]),
("Pyramids (overviews) built for a large raster are used to:",["display it faster at small scales","increase the cell size permanently","remove its projection","convert it to vector"],"Overviews are reduced-resolution copies that speed up drawing when zoomed out.",[]),
("The term 'metadata standard' ISO 19115 relates to:",["describing geographic information and datasets","calculating satellite orbits","classifying soils","drawing contours"],"ISO 19115 defines how to describe geographic datasets (title, extent, quality, lineage, contacts).",[]),
("'Lineage' in the metadata of a dataset records:",["the sources and processing steps that produced it","the colour palette used","the owner's phone number only","the screen size of the viewer"],"Lineage documents origin and processing history, which supports judging fitness for use.",[]),
("A Bhutanese land certificate (Lag Thram) is issued with which attached item, according to the Land Act 2007?",["a copy of the cadastral map of the land","a satellite image of the district","a GPS almanac","a soil sample report"],"The Land Act provides that a copy of the cadastral map of the landholding is attached to the Lag Thram.",[S_LAND]),
("The Land Act of Bhutan 2007 came into force with effect from:",["1 January 2008","1 January 2007","1 July 2010","15 August 2005"],"The Act took effect from 1 January 2008 and set up the National Land Commission.",[S_LAND]),
("Under the Land Act of Bhutan 2007, the body described as the highest decision-making authority on land matters is the:",["National Land Commission","Department of Livestock","Ministry of Health","Election Commission"],"The Act establishes the National Land Commission as an independent authority; its Secretariat (NLCS) carries out the work.",[S_LAND]),
("The BNG2023 summary report of the NLCS describes the Bhutan National Grid 2023 as using which kind of map projection?",["Lambert Conformal Conic","Mercator cylindrical","Sinusoidal","Polar stereographic"],"The BNG2023 summary report gives a Lambert Conformal Conic projection with central meridian 90 degrees east.",[S_BNG]),
]

_ALL+=_L
_L=[]
# projections, coordinates, geodesy
_L+=[
("The UTM system divides the Earth into how many longitudinal zones, each of how many degrees wide?",["60 zones of 6 degrees","36 zones of 10 degrees","30 zones of 12 degrees","24 zones of 15 degrees"],"UTM uses 60 north-south zones, each 6 degrees of longitude wide.",[]),
("Which UTM zone contains longitude 91 degrees East?",["Zone 46","Zone 45","Zone 47","Zone 91"],"Zone number = floor((lon + 180)/6) + 1 = floor(271/6) + 1 = 46.",[]),
("The central meridian of UTM zone 45 is:",["87 degrees East","90 degrees East","84 degrees East","93 degrees East"],"Central meridian = 6 x zone - 183 = 270 - 183 = 87 degrees East.",[]),
("Each standard UTM zone covers how many degrees of longitude?",["6","3","12","15"],"The world is divided into 60 zones, each 6 degrees wide.",[]),
("The UTM false easting given to the central meridian is:",["500 000 m","250 000 m","1 000 000 m","0 m"],"A false easting of 500 000 m keeps all eastings positive.",[]),
("EPSG:4326 refers to:",["WGS 84 geographic latitude/longitude","Web Mercator metres","UTM zone 45 north","Bhutan National Grid"],"EPSG:4326 is WGS 84 in degrees; Web Mercator is EPSG:3857.",[]),
("EPSG:3857 is widely used for:",["web map tiles such as those in online base maps","precise geodetic surveying","polar mapping","UTM zone 46"],"Web Mercator (EPSG:3857) is the projection of most tiled web maps; it distorts area strongly at high latitudes.",[]),
("A projection that keeps shapes of small areas correct (angles preserved) is called:",["conformal","equal-area","equidistant","azimuthal only"],"Conformal projections preserve local angles and shapes; Mercator and Lambert conformal conic are examples.",[]),
("An equal-area (equivalent) projection is preferred for:",["comparing the areas of land-cover classes","navigation by constant compass bearing","measuring angles accurately for surveying","drawing rhumb lines"],"Equal-area projections keep areas correct, as needed for statistics on region sizes.",[]),
("On the Mercator projection a rhumb line (constant bearing) appears as:",["a straight line","a great circle arc","a circle","a spiral only near the poles"],"This property made Mercator useful for sea navigation.",[]),
("In a Lambert Conformal Conic projection, the standard parallels are the lines where:",["scale is correct","scale distortion is greatest","longitude is zero","the cone is cut off"],"Along the standard parallels the cone touches or cuts the sphere, so scale is true there.",[]),
("A secant (cutting) cone or cylinder projection normally has how many standard lines?",["two","one","three","none"],"A secant surface intersects the globe along two lines of true scale.",[]),
("Which of the following distortion properties cannot be preserved over the whole Earth at the same time?",["Both shape and area","Position of the Equator","Meridians as lines","Latitude values"],"No flat map can keep both true shape and true area over large regions.",[]),
("Ellipsoidal (geodetic) height h, orthometric height H and geoid height N are related approximately by:",["h = H + N","h = H - N","h = N / H","h = H x N"],"Ellipsoid height = height above geoid + geoid undulation.",[]),
("A GNSS receiver measures height directly above the:",["reference ellipsoid","geoid","local sea level at the nearest port","contour datum of the map"],"GNSS gives ellipsoidal heights; a geoid model is needed to convert to heights above mean sea level.",[]),
("A datum transformation is needed when:",["two datasets use different datums","a layer is printed","a layer is symbolised","a table is sorted"],"Different datums put the same place at slightly different coordinates; a transformation corrects this.",[]),
("A coordinate pair of (E 250 000, N 3 000 000) is most likely given in:",["a projected system in metres","decimal degrees","degrees-minutes-seconds","pixel rows and columns"],"Values of hundreds of thousands to millions are typical of metre-based projected coordinates.",[]),
("30 degrees 15 minutes 36 seconds expressed in decimal degrees is:",[f"{30+15/60+36/3600:.4f}",f"{30+15/100+36/10000:.4f}",f"{30+15/60:.4f}","30.2536"],"30 + 15/60 + 36/3600 = 30.2600 degrees.",[]),
("The length of one degree of longitude at the equator is about:",["111 km","69 km","40 km","222 km"],"One degree of longitude equals about 111 km at the equator and shrinks with cos(latitude).",[]),
(f"At latitude 27 degrees North one degree of longitude is about:",[f"{111.32*math.cos(math.radians(27)):.0f} km","111 km","50 km","10 km"],f"Length = 111.32 x cos 27 = {111.32*math.cos(math.radians(27)):.0f} km.",[]),
("In a geographic coordinate system, the unit of measure is normally:",["degrees","metres","feet","kilometres"],"Geographic coordinates are angular (latitude and longitude).",[]),
("Which numbers can a longitude in decimal degrees range between?",["-180 to +180","0 to 90","-90 to +90","0 to 360 only for north"],"Longitude runs from 180 degrees West to 180 degrees East; latitude is -90 to +90.",[]),
("The prime meridian passes through:",["Greenwich","Thimphu","Cairo","Delhi"],"The 0 degree longitude line is defined through the Royal Observatory at Greenwich.",[]),
("The WGS 84 ellipsoid has a flattening of about:",["1/298.257","1/1.5","1/50","1/2000"],"WGS 84 has a = 6 378 137 m and 1/f = 298.257223563.",[]),
("Which of the following lets a GIS draw a layer stored in one coordinate system correctly over another layer in a different one?",["Projection on the fly","Raster pyramids","Topology validation","Dissolve"],"Many GIS reproject layers on the fly for display without altering the files.",[]),
("A .prj file next to a shapefile contains:",["the coordinate reference system definition","the attribute values","the index of features","the symbol colours"],"The .prj file holds the CRS in well-known text.",[S_SHP]),
]
# GNSS
_L+=[
("GPS satellites orbit at an altitude of roughly:",["20 200 km","700 km","36 000 km","2000 km"],"GPS satellites are in medium Earth orbit, about 20 200 km high, and circle the Earth twice a day.",[S_GPS]),
("The GPS constellation is arranged in how many orbital planes?",["six","three","twelve","one"],"The nominal 24-satellite design uses six orbital planes inclined 55 degrees to the equator.",[S_GPS]),
("The orbital inclination of GPS satellites is about:",["55 degrees","98 degrees","0 degrees","90 degrees"],"GPS planes are inclined 55 degrees to the equator.",[S_GPS]),
("The NavIC (IRNSS) system of India is designed with a constellation of:",["7 satellites","24 satellites","3 satellites","66 satellites"],"ISRO states that NavIC is designed as a seven-satellite constellation with ground stations.",[S_NAVIC]),
("GPS needs signals from at least how many satellites to compute a 3D position AND the receiver clock error?",["4","3","2","6"],"Four unknowns (x, y, z and clock bias) need four range measurements.",[]),
("The main cause of the receiver clock error in GPS is that:",["receiver clocks are less accurate than satellite atomic clocks","satellites move too slowly","the Earth is flat","maps are drawn at small scale"],"Receivers use cheap quartz clocks, so clock bias is solved as a fourth unknown.",[]),
("In GNSS, PDOP stands for:",["position dilution of precision","precise datum orientation point","phase difference of position","positional data output protocol"],"PDOP shows how satellite geometry affects 3D position accuracy; lower is better.",[]),
("Which of these satellite geometries gives the best (lowest) DOP?",["Satellites well spread across the sky","All satellites close together overhead","All satellites near one horizon","All on one straight line"],"Wide angular separation of satellites gives good geometry.",[]),
("Multipath error in GNSS is caused by:",["signals reflected from buildings, rock faces or water","errors in the map scale","slow computers","ink bleeding in prints"],"A reflected signal travels farther than the direct one and corrupts the range.",[]),
("Multipath is likely to be worst for a GNSS survey carried out:",["next to a tall glass building or in a narrow valley","on an open flat field","on a mountain ridge with clear sky","at sea with no objects nearby"],"Nearby reflecting surfaces give the strongest multipath.",[]),
("The ionosphere affects GNSS signals mainly by:",["delaying them and creating range error","blocking them completely","changing their colour","making satellites move faster"],"Free electrons delay the signal; dual-frequency receivers can remove most of the effect.",[]),
("A dual-frequency GNSS receiver reduces which error best?",["ionospheric delay","receiver clock bias in cheap handhelds","map projection distortion","printer resolution"],"The delay depends on frequency, so two frequencies allow its estimation and removal.",[]),
("Differential GPS (DGPS) improves positions by:",["sending corrections from a reference station of known position","using larger satellites","using a paper map","decreasing the number of satellites"],"The base station computes errors at its known point and broadcasts corrections.",[]),
("Real-time kinematic (RTK) positioning achieves centimetre accuracy by using:",["carrier-phase measurements with corrections from a base or network","only code (pseudorange) measurements from a handheld","only the almanac","map matching"],"RTK resolves carrier-phase ambiguities using a nearby base station or CORS network.",[]),
("A CORS network in a country is used mainly to:",["give continuous reference data for precise positioning","print topographic maps","classify satellite images","store cadastral attributes"],"Continuously operating reference stations provide corrections and a stable geodetic framework.",[]),
("The 'almanac' of a GPS satellite gives:",["approximate orbits and health of all satellites","exact local weather","land ownership records","map symbols"],"The almanac helps a receiver find satellites quickly; ephemeris gives the precise orbit of the transmitting satellite.",[]),
("A 'cold start' of a GNSS receiver takes longest because it:",["has no current almanac or position and must search for satellites","has too many batteries","has an overheated screen","prints a map"],"With no stored data the receiver must acquire signals from scratch.",[]),
("Which GNSS is operated by the European Union?",["Galileo","GLONASS","BeiDou","NavIC"],"Galileo is European; GLONASS is Russian, BeiDou is Chinese and NavIC is Indian.",[]),
("GLONASS is the satellite navigation system of:",["Russia","China","Japan","United States"],"GLONASS is operated by Russia.",[]),
("Waypoint averaging with a handheld GPS is done to:",["reduce random position error","change the datum","raise the satellites","increase the scale"],"Averaging many fixes smooths random noise, though not systematic bias.",[]),
("Which accuracy is most typical of a standard consumer handheld GPS under open sky?",["several metres","a few millimetres","hundreds of kilometres","exactly zero error"],"Single-frequency code positioning normally gives about 3 to 10 m accuracy.",[]),
]

_ALL+=_L
_L=[]
def nd(a,b): return (a-b)/(a+b)
_L+=[
("Sentinel-2 MSI records how many spectral bands?",["13","4","7","36"],"The Multispectral Instrument has 13 bands at 10, 20 and 60 m resolution.",[S_S2]),
("Which Sentinel-2 bands have 10 m spatial resolution?",["Blue, green, red and near infrared","All 13 bands","Only the three 60 m bands","Only the thermal bands"],"The four 10 m bands are 2, 3, 4 and 8 (blue, green, red, NIR).",[S_S2]),
("The three 60 m bands of Sentinel-2 are mainly intended for:",["atmospheric correction and cloud screening","colour printing","vegetation counting","road extraction"],"Coastal aerosol, water vapour and cirrus bands support atmospheric correction.",[S_S2]),
("The swath width of Sentinel-2 is about:",["290 km","30 km","1000 km","60 km"],"ESA gives a 290 km swath.",[S_S2]),
("With two satellites operating, the Sentinel-2 revisit time at the equator is about:",["5 days","1 day","16 days","30 days"],"Each satellite revisits every 10 days; two satellites 180 degrees apart give a 5-day cycle.",[S_S2]),
("Landsat 8 OLI collects multispectral bands at what spatial resolution?",["30 m","10 m","250 m","1 km"],"OLI bands are 30 m except the 15 m panchromatic band.",[S_L8]),
("The repeat cycle of a single Landsat 8 satellite is:",["16 days","5 days","1 day","60 days"],"Landsat 8 views the same ground track every 16 days.",[S_L8]),
("The swath width of a Landsat 8 scene is about:",["185 km","290 km","20 km","2000 km"],"Landsat scenes are about 185 km wide.",[S_L8]),
("Landsat 8 carries the Thermal Infrared Sensor (TIRS), which is used mainly to:",["estimate land surface temperature","map clouds from radar","measure gravity","survey boundaries"],"TIRS measures emitted thermal radiation, giving surface temperature.",[S_L8]),
("Sentinel-1 differs from Sentinel-2 mainly because it:",["carries a C-band radar and works through cloud","uses only visible light","is a weather balloon","has no orbit"],"Sentinel-1 is a SAR mission, so it images day and night through cloud.",[S_S2]),
("Synthetic Aperture Radar (SAR) is especially useful in cloudy mountainous countries like Bhutan because it:",["can image through clouds and at night","gives true colour pictures","needs no satellite","only works at noon"],"Microwaves pass through cloud, so SAR gives data when optical sensors are blocked by monsoon cloud.",[]),
("Which part of the spectrum is reflected most strongly by healthy green leaves?",["Near infrared","Blue","Red","Ultraviolet"],"Leaf cell structure reflects strongly in near infrared; chlorophyll absorbs red and blue.",[]),
("Chlorophyll absorbs strongly in which two visible regions?",["Blue and red","Green and yellow","Orange and green","Violet and infrared"],"Chlorophyll absorbs blue and red light, reflecting green, so plants look green.",[]),
("Water appears dark in the near infrared because water:",["absorbs most near-infrared radiation","reflects all near infrared","emits visible light","has high temperature"],"Water absorbs NIR strongly, which helps map water bodies.",[]),
("Which index is commonly used to map open water?",["NDWI/MNDWI","NDVI","NBR","SAVI"],"The water indices use green and NIR (or SWIR) bands, where water contrasts with land.",[]),
(f"NDVI for a pixel with NIR reflectance 0.50 and red reflectance 0.10 is:",[f"{nd(0.5,0.1):.2f}",f"{nd(0.1,0.5):.2f}","5.00","0.40"],f"NDVI = (0.50 - 0.10)/(0.50 + 0.10) = {nd(0.5,0.1):.2f}.",[]),
(f"A pixel has NIR 0.30 and red 0.25. Its NDVI is:",[f"{nd(0.3,0.25):.2f}","0.55","1.20","0.83"],f"(0.30 - 0.25)/(0.30 + 0.25) = {nd(0.3,0.25):.2f}, meaning sparse vegetation.",[]),
("Typical NDVI values of dense healthy forest are:",["0.6 to 0.9","-1.0 to -0.5","0.0 exactly","above 2"],"Dense green vegetation gives high positive NDVI, roughly 0.6 to 0.9.",[]),
("NDVI values near zero or slightly negative usually indicate:",["bare soil, rock or water","dense forest","irrigated rice at peak","orchards"],"Near zero suggests little vegetation; negative values are often water or snow.",[]),
("The Normalised Burn Ratio (NBR) uses which two bands?",["NIR and SWIR","Red and green","Blue and thermal","Coastal and cirrus"],"NBR = (NIR - SWIR)/(NIR + SWIR) and is used for burned area mapping after forest fires.",[]),
("The Soil Adjusted Vegetation Index (SAVI) was designed to:",["reduce the effect of soil background on vegetation index","map snow","measure rainfall","correct map scale"],"SAVI adds a soil brightness correction factor to the NDVI form.",[]),
("The Normalised Difference Snow Index (NDSI) is based on contrast between:",["green and shortwave infrared","red and blue","thermal and radar","NIR and red edge"],"Snow is bright in green but dark in SWIR, unlike most clouds, so NDSI helps map glaciers and snow.",[]),
("Atmospheric correction of satellite imagery aims to:",["convert at-sensor radiance to surface reflectance","change pixel size","remove clouds by drawing","lower the image file size"],"The correction removes scattering and absorption effects so surface reflectance can be compared between dates.",[]),
("Geometric correction (orthorectification) of an image removes distortions caused by:",["terrain relief and sensor geometry","cloud shadows only","seasons","colour palette choices"],"Relief displacement and view angle are corrected using a DEM and control points.",[]),
("Which resampling method keeps the original cell values unchanged when a satellite image is geometrically corrected?",["Nearest neighbour","Bilinear","Cubic convolution","Bicubic spline smoothing"],"Nearest neighbour copies existing values, preserving spectral integrity.",[]),
("A false colour composite showing vegetation in red usually assigns which bands to red-green-blue?",["NIR, red, green","Red, green, blue","SWIR, thermal, blue","Blue, NIR, red"],"NIR in the red channel makes healthy vegetation bright red.",[]),
("A natural (true) colour composite of Sentinel-2 uses which bands in R-G-B?",["B4, B3, B2","B8, B4, B3","B11, B8, B4","B12, B11, B9"],"True colour uses red (B4), green (B3) and blue (B2).",[]),
("Principal component analysis (PCA) on a multiband image is used to:",["reduce redundancy between correlated bands","add new bands from nothing","create contours","select map projections"],"PCA transforms correlated bands into uncorrelated components, concentrating information in the first few.",[]),
("In supervised classification, 'training samples' are:",["pixels of known class chosen by the analyst","random noise","only cloud pixels","the map legend"],"The classifier learns the spectral signature of each class from the training pixels.",[]),
("The maximum likelihood classifier assigns each pixel to the class for which:",["its probability of membership is highest","its DN value is lowest","its row number is largest","its file name matches"],"It uses class means and covariance and assumes normal distributions of the classes.",[]),
("K-means clustering of an image is an example of:",["unsupervised classification","supervised classification","orthorectification","vectorisation"],"K-means groups pixels by spectral similarity without training samples.",[]),
("The most common way to express overall accuracy of a classified map is:",["correctly classified samples divided by total samples","number of bands divided by classes","area of map divided by file size","cell size divided by scale"],"Overall accuracy is the diagonal sum of the error matrix over the total.",[]),
(f"An error matrix has 180 correct samples out of 240 reference samples. The overall accuracy is:",[f"{180/240*100:.0f}%","60%","85%","24%"],"180 / 240 = 0.75, or 75%.",[]),
("In an error (confusion) matrix, 'omission error' refers to samples that are:",["left out of the class they truly belong to","wrongly added into a class","correctly classified","cloud-covered"],"Omission error relates to the producer's accuracy; commission error relates to user's accuracy.",[]),
("The Kappa coefficient of a classification measures:",["agreement beyond what chance would give","the cell size","the satellite altitude","the number of bands"],"Kappa corrects overall accuracy for agreement expected by chance.",[]),
("Producer's accuracy of a class is the:",["share of reference samples of the class that were classified correctly","share of mapped pixels that are right on the ground","total map area","kappa divided by classes"],"It shows how well the real class was captured (1 - omission error).",[]),
("A mixed pixel is one that:",["covers more than one land-cover type","has no value","is larger than the scene","is only found in radar"],"Coarse pixels often cover several cover types, giving mixed spectral response.",[]),
("Object-based image analysis (OBIA) classifies:",["groups of similar pixels (segments)","each pixel alone only","only vector lines","only metadata"],"Images are first segmented into objects, then objects are classified using spectral, shape and texture features.",[]),
("Pan-sharpening combines:",["a high-resolution panchromatic band with lower-resolution multispectral bands","two radar scenes","a map and a table","two DEMs"],"It gives colour images at the panchromatic resolution.",[]),
("A cloud mask for optical imagery is needed to:",["exclude cloud and shadow pixels from analysis","add clouds","raise resolution","change projection"],"Clouds hide the ground, so they must be removed before change detection or classification.",[]),
("Radiometric resolution of a sensor refers to:",["the number of brightness levels it can record","the size of ground pixel","the revisit time","the number of its orbit planes"],"A higher bit depth distinguishes finer brightness differences.",[]),
("A geostationary satellite is placed about 36 000 km above the:",["equator","North Pole","Tropic of Cancer","Greenwich only"],"A geostationary orbit lies over the equator and matches Earth's rotation, so it stays over one point.",[]),
("A sun-synchronous orbit is useful for Earth observation because it:",["passes over a place at nearly the same local solar time","never moves","stays over one point","has no inclination"],"Constant local time keeps illumination comparable between images.",[]),
("LiDAR measures distance by:",["timing the return of laser pulses","measuring thermal emission only","using radio from GPS","photographing at night"],"Distance = speed of light x time of flight / 2.",[]),
(f"A LiDAR pulse returns after 6.67 microseconds. The distance to the surface is about:",[f"{299792458*6.67e-6/2:.0f} m",f"{299792458*6.67e-6:.0f} m","10 m","100 m"],f"Distance = c t / 2 = 299 792 458 x 6.67e-6 / 2 = {299792458*6.67e-6/2:.0f} m.",[]),
]

_ALL+=_L
_L=[]
# spatial analysis, terrain, cartography, photogrammetry
slope=lambda r,run: math.degrees(math.atan(r/run))
_L+=[
("The overlay operation that keeps only the area common to both input layers is:",["Intersect","Union","Erase","Merge"],"Intersect outputs only geometry present in both layers; union keeps everything from both.",[]),
("Which overlay operation keeps all features from both layers and splits them where they overlap?",["Union","Intersect","Clip","Select"],"Union combines the full extent of both inputs, creating new polygons at the overlaps.",[]),
("The 'Clip' tool is used to:",["cut a layer with the outline of another polygon layer","join two tables","merge neighbouring polygons by attribute","calculate slope"],"Clip extracts input features that lie within the clip polygon.",[]),
("Dissolve is used to:",["merge adjacent features that share the same attribute value","split features at their boundary","convert raster to vector","reproject data"],"For example dissolving gewog polygons by dzongkhag name creates dzongkhag polygons.",[]),
("A multiple-ring buffer around a hospital at 1, 2 and 3 km is used to:",["show distance bands of service","calculate NDVI","re-project data","digitise polygons"],"Several buffer distances create concentric zones for proximity analysis.",[]),
("A buffer of 100 m is built around a road. The buffer polygon will include:",["all points within 100 m of the line","only the road centre line","only the road end points","areas more than 100 m away"],"A buffer is the zone within the given distance of the feature.",[]),
(f"A circular buffer of 500 m radius is drawn around a point. The buffer area is about:",[f"{math.pi*0.25:.2f} km2",f"{math.pi*0.5:.2f} km2",f"{0.25:.2f} km2",f"{math.pi:.2f} km2"],f"Area = pi r^2 = pi x 0.5^2 = {math.pi*0.25:.2f} km2.",[]),
("Thiessen (Voronoi) polygons around weather stations assign each location to:",["its nearest station","its highest station","the station with most rainfall","a random station"],"Each polygon contains all points closer to its station than to any other.",[]),
("Map algebra with raster layers lets you:",["apply mathematical operations cell by cell","only print maps","draw buffers around lines","enter GPS tracks"],"Operations such as A + B or Con(A > 5, 1, 0) are done on cells of aligned rasters.",[]),
("In a weighted overlay for site selection, the weights of the input factors should:",["reflect their relative importance and sum to 100%","be equal for all layers always","be random numbers","be larger than 1000"],"Weights express the importance of each criterion; the total is normally 100% or 1.",[]),
("In multi-criteria evaluation, 'constraint' layers differ from 'factor' layers because constraints:",["exclude areas completely (Boolean)","give a smooth suitability score","are only drawn in blue","carry no geometry"],"Constraints are yes/no restrictions, e.g. protected areas, whereas factors are scored on a scale.",[]),
("The Analytic Hierarchy Process (AHP) derives criterion weights from:",["pairwise comparisons","random sampling of pixels","satellite orbit data","map scales"],"Experts compare criteria in pairs on a nine-point scale, giving weights and a consistency ratio.",[]),
("In AHP, a consistency ratio below about 0.10 means the judgements are:",["acceptably consistent","useless","random","unfinished"],"Saaty suggested that CR below 0.1 is acceptable.",[]),
("Reclassifying a slope raster into classes 1 to 5 before overlay is done to:",["bring different factors to a common scale","reduce the coordinate system","calculate buffer areas","print the legend"],"Different factors have different units, so they are rescaled to a common suitability scale.",[]),
("Which tool finds the 'best' route between two hospitals along a road network?",["Network Analyst - shortest path","Zonal statistics","Fill sinks","Resample"],"Network analysis solves least-cost routes along edges using length or travel time.",[]),
("A 'service area' analysis around a clinic shows:",["the roads reachable within a chosen travel time or distance","only the Euclidean circle","land cover","slope"],"Service areas follow the actual network, so they are not circular.",[]),
("Location-allocation modelling is used to:",["choose facility sites that best serve demand points","calculate map scale","project coordinates","clean topology"],"It selects sites that minimise travel or maximise coverage for the demand.",[]),
("A cost-distance (least-cost path) analysis requires:",["a cost surface and a source","only a vector point","only an attribute table","a printed map"],"Each cell has a cost to cross; the accumulated cost from a source gives the least-cost path.",[]),
("Euclidean distance on a raster gives each cell:",["its straight-line distance to the nearest source","the elevation","the cost of crossing","its class"],"This creates a continuous distance surface.",[]),
("A DEM cell with a 100 m horizontal run and a 20 m rise has a slope of:",[f"{slope(20,100):.1f} degrees",f"{slope(100,20):.1f} degrees","20 degrees","80 degrees"],f"Slope = arctan(20/100) = {slope(20,100):.1f} degrees (20 percent).",[]),
("A slope of 45 degrees is equal to a percent slope of:",["100%","45%","90%","50%"],"Percent slope = tan(45 degrees) x 100 = 100%.",[]),
("The 'aspect' of a DEM cell shows:",["the compass direction the slope faces","the steepness","the curvature only","the height"],"Aspect is the downslope direction, measured clockwise from north.",[]),
("A hillshade is created from a DEM using:",["an assumed sun azimuth and altitude","the NDVI","the Landsat thermal band","a road network"],"The illumination of each cell from an assumed light source gives a shaded relief appearance.",[]),
("The 'Fill' (sink removal) tool is used in hydrological analysis to:",["remove small depressions so water can flow out","raise mountain peaks","reclassify land cover","draw contours"],"Filling pits makes flow direction continuous across the DEM.",[]),
("In the D8 flow direction method each cell drains to:",["one of its eight neighbours with the steepest descent","all eight neighbours equally","only the north neighbour","a random neighbour"],"D8 assigns one of eight directions, coded 1, 2, 4, 8, 16, 32, 64, 128.",[]),
("Flow accumulation values of a cell give:",["the number of upstream cells draining through it","the elevation","the slope aspect","the land cover class"],"High accumulation cells form streams.",[]),
("To delineate a watershed above a pour point you need, in order:",["Fill, Flow Direction, Watershed","Buffer, Clip, Dissolve","Resample, Mosaic, Merge","Union, Erase, Intersect"],"After conditioning the DEM and getting flow direction, the watershed tool uses the pour point.",[]),
("Contour lines drawn closer together on a topographic map show:",["steeper ground","flatter ground","a lake","a road"],"Close contours mean a quick change of elevation over a short distance.",[]),
("Contour lines that cross each other (except at overhangs) normally indicate:",["a data error","a vertical cliff only","a river valley","a flat plateau"],"On a normal surface a point has one elevation, so contours cannot cross.",[]),
("A contour interval is 20 m. The index contour is drawn every fifth line. The index contour interval is:",["100 m","20 m","50 m","200 m"],"5 x 20 m = 100 m.",[]),
("V-shaped contour lines pointing upslope usually represent:",["a stream valley","a ridge","a summit","a lake"],"Contours bend upstream (toward higher ground) where they cross a valley.",[]),
("A viewshed analysis requires:",["a DEM and an observer point","a population table","an SQL server","a road polyline only"],"Visibility is calculated from the terrain surface and the observer position and height.",[]),
("TIN models are built from:",["triangles joined between irregularly spaced points","a regular square grid","only polygon centroids","image pixels"],"A TIN uses sample points as nodes and forms non-overlapping triangles (Delaunay).",[]),
("The Delaunay criterion for a TIN says that:",["no point lies inside the circumcircle of any triangle","all triangles are equal","each triangle is right-angled","triangles must overlap"],"This maximises the minimum angle and avoids slivers.",[]),
("Inverse distance weighting (IDW) gives unreliable results when:",["sample points are few and clustered unevenly","points are evenly spread","distance weights are used","the surface is smooth"],"IDW can produce bull's-eye patterns and cannot estimate beyond the data range.",[]),
("IDW with power 2 weights a sample at 100 m versus one at 200 m in the ratio:",["4 to 1","2 to 1","1 to 4","1 to 1"],"Weight is proportional to 1/d^2: (1/100^2) / (1/200^2) = 4.",[]),
("The 'nugget' in a semivariogram represents:",["variation at very short distance (measurement error or micro-scale variation)","the maximum distance","the range of influence","the sample size"],"The nugget is the semivariance at zero lag.",[]),
("The 'range' of a semivariogram is:",["the distance beyond which points are no longer spatially correlated","the number of samples","the maximum elevation","the cell size"],"Beyond the range the semivariogram levels off at the sill.",[]),
("Spatial autocorrelation described by Tobler's First Law means:",["near things are more related than distant things","all things are equal","distant things are more related","there is no relation in space"],"Tobler: everything is related to everything else, but near things are more related.",[]),
("A Moran's I value close to +1 indicates:",["strong clustering of similar values","random pattern","perfect dispersion","no data"],"Positive spatial autocorrelation means similar values are near each other.",[]),
("A hot spot analysis (Getis-Ord Gi*) identifies:",["statistically significant clusters of high or low values","only the highest value","the map scale","the best projection"],"It shows where high values cluster and where low values cluster, at stated significance levels.",[]),
("Kernel density estimation applied to point incidents such as crimes or accidents gives:",["a smooth surface of intensity per unit area","a single polygon","a TIN","a contour"],"Each point spreads its influence over a bandwidth, and the sum gives a density raster.",[]),
("Nearest neighbour analysis gives an R value above 1 when the pattern is:",["dispersed (regular)","clustered","perfectly random","perfect cluster"],"R = observed / expected mean distance; R < 1 clustered, near 1 random and > 1 dispersed.",[]),
("A choropleth map is best suited to show:",["rates or ratios by area units such as population density by dzongkhag","raw counts only","exact point locations","elevation profiles"],"Choropleths show standardised data in areas; counts should be normalised first.",[]),
("Which classification method divides the data so that each class has the same number of features?",["Quantile","Equal interval","Natural breaks","Defined interval"],"Quantile puts equal numbers of observations in each class.",[]),
("Which classification method seeks natural groups by minimising within-class variance?",["Jenks natural breaks","Equal interval","Quantile","Manual only"],"Jenks optimisation finds breaks where there are gaps in the data.",[]),
("A graduated symbol (proportional circle) map is best used for:",["quantities at points","land-cover classes","continuous temperature","boundary lines"],"Circle size varies with magnitude.",[]),
("A dot density map shows:",["each dot representing a fixed number of items in an area","only population density","land use","terrain"],"Dots give an impression of distribution and density.",[]),
("A map legend should include:",["symbols and their meanings","the satellite name only","the printer model","a personal phone number"],"The legend explains the symbols used for the map features.",[]),
("A map on A4 at scale 1:25 000 shows a ground distance of 3.5 km as:",[f"{3500/25000*100:.0f} cm","1.4 cm","35 cm","3.5 cm"],"Map distance = 3500 m / 25 000 = 0.14 m = 14 cm.",[]),
("A 1:50 000 map and a 1:25 000 map of the same area: the larger scale map is:",["1:25 000","1:50 000","both equal","neither"],"A larger denominator gives a smaller scale; 1/25 000 is larger than 1/50 000.",[]),
("An area of 4 cm2 on a 1:10 000 map equals what ground area?",["4 hectares","40 hectares","0.4 hectares","400 hectares"],"4 cm2 x (10 000)^2 = 4 x 10^8 cm2 = 40 000 m2 = 4 hectares.",[]),
]

_ALL+=_L
_L=[]
_L+=[
("The scale of a vertical aerial photograph over flat ground is given by:",["focal length divided by flying height above ground","flying height divided by focal length x 2","focal length multiplied by flying height","ground area divided by film size"],"Photo scale = f / H, with H measured above the terrain.",[]),
(f"A camera of focal length 150 mm photographs flat ground from 3000 m above the terrain. The photo scale is:",["1:20 000","1:2000","1:200 000","1:45 000"],"Scale = 0.15 / 3000 = 1/20 000.",[]),
(f"On a 1:20 000 photo two points are 8.5 cm apart. Their ground distance is:",[f"{0.085*20000:.0f} m","850 m","17 000 m","170 m"],"0.085 m x 20 000 = 1700 m.",[]),
("Relief displacement on a vertical aerial photograph increases with:",["height of the object and distance from the principal point","only the film colour","the cloud cover","the photo number"],"Taller objects farther from the nadir lean outward more.",[]),
("A standard forward overlap used for stereo aerial photography is about:",["60 percent","10 percent","0 percent","100 percent"],"About 60 percent forward overlap (and 20-30 percent side lap) gives stereo coverage.",[]),
("An orthophoto differs from an ordinary aerial photograph because it:",["has relief and tilt displacement removed so it has uniform scale","is always in black and white","is a drawing","has no ground detail"],"Orthorectification using a DEM removes relief displacement so measurements can be made.",[]),
("Ground control points (GCPs) are used in photogrammetry to:",["tie the image block to ground coordinates","paint the image","increase the focal length","remove all clouds"],"GCPs are points with known coordinates visible in the images.",[]),
("In UAV (drone) mapping, a higher flying height with the same camera gives:",["larger ground sample distance (coarser images)","finer detail","no change","higher accuracy in all cases"],"GSD = pixel size x height / focal length, so it grows with height.",[]),
(f"A drone camera has a pixel size of 2.4 micrometres and focal length 8.8 mm. At 100 m height the GSD is:",[f"{2.4e-6*100/8.8e-3*100:.1f} cm","27.3 cm","2.4 cm","0.3 cm"],f"GSD = pixel x H / f = 2.4e-6 x 100 / 8.8e-3 = {2.4e-6*100/8.8e-3:.4f} m = {2.4e-6*100/8.8e-3*100:.1f} cm.",[]),
("Structure from Motion (SfM) photogrammetry creates 3D models from:",["many overlapping photographs","a single radar echo","a paper map","a table of coordinates"],"Matching features across overlapping photos gives camera positions and a 3D point cloud.",[]),
("A point cloud from LiDAR classified as 'ground' can be used to make a:",["bare-earth DEM (DTM)","land-cover class table only","street address","WMS"],"Ground returns are interpolated to produce a terrain model without vegetation or buildings.",[]),
("A canopy height model (CHM) is obtained by:",["subtracting the DTM from the DSM","adding DTM and DSM","dividing slope by aspect","multiplying NDVI by area"],"CHM = surface elevation - ground elevation.",[]),
("A DSM generated from imagery over a forest represents the elevation of:",["the top of the canopy and structures","only the bare ground","only water","only roads"],"A surface model includes vegetation and buildings; a terrain model does not.",[]),
("The 'Raster Calculator' expression to convert elevation in metres to feet (1 m = 3.28084 ft) is:",["\"dem\" * 3.28084","\"dem\" / 3.28084 * 100","\"dem\" + 3.28084","\"dem\" - 3.28084"],"Multiplying every cell by the factor converts the unit.",[]),
("A Web GIS application typically follows which architecture?",["Client - server (browser requests data from a map server)","stand-alone only with no network","a single paper atlas","only a handheld GPS"],"Web GIS uses servers that publish services and clients that display and query them.",[]),
("A tile cache for a web map speeds up display because:",["pre-rendered image tiles are served instead of drawing the map each time","it reduces the number of satellites","it removes all attributes","it converts raster to vector"],"Tiles are drawn once at fixed scales and re-used.",[]),
("QGIS is licensed as:",["free and open-source software","a closed commercial product","a hardware instrument","a satellite system"],"QGIS is released under the GNU General Public Licence.",[]),
("In QGIS, the 'Field Calculator' is used to:",["compute attribute values with expressions","draw a map frame","change the datum automatically","download satellites"],"It creates or updates fields using expressions such as $area or field arithmetic.",[]),
("Crowd-sourced geographic data such as OpenStreetMap is called:",["volunteered geographic information (VGI)","remote sensing","geodetic control","cadastral survey"],"VGI is created by volunteers; quality varies and should be checked before use.",[]),
("A mobile data collection app such as KoBo or ODK is useful in GIS because it:",["records attributes and GPS location in the field and syncs to a database","replaces satellites","prints maps in the field","only edits raster images"],"Field forms capture location and attributes digitally, reducing transcription errors.",[]),
("A 'digital twin' of a city in GIS is:",["a continuously updated virtual model linked to real-world data","a copy of a paper map","a pair of GPS receivers","a duplicate shapefile"],"A twin links 3D city models with live sensor data for analysis and simulation.",[]),
("Which of the following is an example of 'open data' good practice?",["Publishing data with a clear licence and metadata","Hiding the data source","Removing the coordinate system","Using only screenshots"],"Open data needs a licence and documentation so it can be re-used.",[]),
("Data 'fitness for use' means that:",["data quality is adequate for the specific purpose","data are the most expensive","data are the most recent always","data are stored in raster"],"The same dataset may be fine for planning at district level but poor for parcel work.",[]),
("A positional accuracy of 'RMSE = 5 m' states that:",["the typical difference from true positions is about 5 m","every error is exactly 5 m","the data have 5 layers","the map scale is 1:5"],"RMSE is the root mean square of errors measured against reference points.",[]),
(f"Four checkpoints have position errors of 2, 3, 4 and 5 m. The RMSE is about:",[f"{math.sqrt((4+9+16+25)/4):.2f} m","3.50 m","14.00 m","2.00 m"],f"sqrt((4+9+16+25)/4) = sqrt(13.5) = {math.sqrt(13.5):.2f} m.",[]),
("Generalisation of a map when its scale is reduced can include:",["simplification, smoothing and displacement of features","adding more detail","changing the datum only","increasing the resolution"],"At smaller scales features are simplified, merged or moved to remain legible.",[]),
("The 'Douglas-Peucker' algorithm is used for:",["line simplification","interpolation","image classification","routing"],"It removes vertices that deviate from the line by less than a tolerance.",[]),
]

_ALL+=_L

_DROP = {2, 131, 132, 13, 14, 144, 146, 19, 22, 25, 26, 154, 29, 38, 46, 174, 176, 177, 50, 52, 54, 55, 56, 57, 58, 60, 188, 62, 190, 64, 65, 194, 195, 196, 67, 198, 199, 200, 203, 76, 204, 78, 79, 80, 89, 93, 94, 99, 107, 111, 121, 122, 123}

def _rot(i, o):
    k = (i * 3 + i // 4) % 4
    ok = o[0]; rest = o[1:]
    return rest[:k] + [ok] + rest[k:], "abcd"[k]

_M = [q for i, q in enumerate(_ALL) if i not in _DROP]
assert len(_M) == 152, len(_M)
Q = []
for i, (s, o, e, iss) in enumerate(_M):
    if len(o) != 4 or len(set(o)) != 4: print("BADOPT", i, s[:70], o)
    o2, l2 = _rot(i, list(o))
    Q.append(new_mcq(i + 1, T, s, o2, l2, e, issues=iss))

PATTERN = STANDARD

# Dropped: exact repeat of a question already loaded from the Survey module (6 Dec 2026).
Q = [q for q in Q if q["key"] != "N88"]
