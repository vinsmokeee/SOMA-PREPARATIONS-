"""ME Technical Paper III (Subject Specialisation Paper), Survey Engineering, BCSE 2011 - real paper (RCSC PDF; exam held 30 October 2011).
The PDF has a text layer; all 11 pages are present (instructions; MCQs pages 2-7; short answers page 8; cases pages 9-11). No figures.
Re-laid to the 2025 Survey Engineering layout (the latest): 30 MCQs, five short answers x 4, any two of three cases x 25.
The 2011 paper had four short answers x 5: each is re-marked to 4 and a fifth short answer (DSM/ DTM, marked new) is added,
as for 2023. Section B printed two 50-mark cases: Case 1 (topographic base mapping of an urban area like Thimphu) is re-marked
to one 25-mark question (as printed, a single proposal). Case 2 (Land Titling Project) is a repeat (see below), so it is not
loaded; because the 2011 paper has only two cases against three in the layout, one NEW Case III (control traverse for a road
realignment, Bowditch adjustment - numbers worked out by Claude) is added and marked new.
New Case III working: lengths AB 250.11, BC 200.16, CD 228.18, DA 197.39 m (perimeter 875.84 m); ΣΔN = -0.08, ΣΔE = +0.06;
linear misclosure 0.10 m; relative precision 1:8,758; adjusted B (1150.033 E, 2200.123 N), C (1310.219, 2080.141),
D (1170.204, 1899.982).
Replaced by new MCQs (marked new): 2 (GNSS signals are L-band microwaves, which are also radio waves - two defensible
answers), 4 (precision of EGM2008 over Bhutan - could not be confirmed), 5 (height that 'best approximates mean sea level' -
orthometric height and geoid ('geoidal') height both defensible), 13 ('shortest distance ... is called' a point - flawed
stem), 16 (integration needs a compatible coordinate system; 'all of the above' adds symbolisation - no single key),
17 (core dataset for accuracy: cadastral or large-scale topographic - no single key), 18 (georeferencing to WGS84 /
national / arbitrary system - all used, no single key), 22 (legislation in force - Bhutan land law and rules have changed
since 2011; the Land Rules and Regulations of the Kingdom of Bhutan 2025 are now published by the NLC), 23 (tolerance under
the Land Rules and Regulations 2007 - out of date, superseded by the 2025 rules), 25 (Thram system as 'deeds' or 'certificate
of title' - could not be confirmed), 27 (house-construction restriction by land category - could not be confirmed in the Act
text; other categories are also restricted), 28 (25-acre ceiling: a summary of Section 68 lists government institutions and
corporations among the exemptions, so 'institutional ownership' is not clear-cut), 29 (who may own freehold land - could not
be confirmed), 30 (maximum time a Thram may stay in a deceased person's name - a 2022 NLC presentation gives 365 days, but the
Act text could not be read and the rules changed in 2025). Sources checked: Land Rules and Regulations of the Kingdom of Bhutan
2025 (https://web.nlcs.gov.bt/wp-content/uploads/2026/01/Land-Rules-and-Regulations-of-the-Kingdom-of-Bhutan-2025.pdf, title
only), Land Act of Bhutan 2007 (https://www.nlcs.gov.bt/wp-content/uploads/act/Land_Act.pdf - site not reachable from here),
NLC land-services presentation (https://www.slideshare.net/indra47847/lps-iipptx, search summary only).
Judgement notes: MCQ 3 key resection (the receiver's unknown position is fixed from ranges to satellites of known position -
distance resection/ trilateration); MCQ 7 key 50 cm (GeoEye-1 is collected at about 0.41 m but sold to the public resampled
to 0.5 m); MCQ 10 key 2 (two independent observations fix a 2D point; more give redundancy); MCQ 24 key Drukref 03
(the National Cadastral Resurvey was done on DRUKREF 03); MCQ 26 key c.
Repeats (recorded as 2011 appearances, dropped, not padded): MCQ 1 (ellipsoid of DRUKREF 03 = live 2025 'Which ellipsoid is used
for DrukRef03 datum?'), MCQ 21 (primary key linking cadastral data to Thram data - live word for word); in the live GIS bank (appearance recorded on
the GIS question, as for Survey 2023 MCQ 28): MCQ 8 (temporal resolution for change detection), MCQ 9 (interpolation of spot
heights to contours, word for word) and MCQ 14 ('Which of the following is true?' contour vs DEM, same options as GIS 2025); Case 2 (Land Titling
Project in a country with no land records = live 2023 Case III, the same case in shorter words). Kept although similar:
MCQ 6 (scale error of 1:50,000 - live survey items ask 1:5000 and 1:25000, and live GIS 2022 asks 1:25,000 with the same
options; the answers differ), short answer 1 (h = H + N with a diagram -
the live items are a numeric GNSS height question and a NEW Claude MCQ), Case 1 (Thimphu base mapping; the live 2025 Gelephu
case has other requirements). Part I loads 11 real + 14 new = 25 MCQs.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1"
GROUP_TAG = "survey2011"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "survey-engineering"
ADDS_TO_PAPER = True  # 2025 is the latest Survey Engineering paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2011 Main Examination, Technical Paper III, Survey Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Survey Engineering"

_M = [
    (3, "The positioning surveying principle used by GNSS surveying is", ["Triangulation", "Resection", "Traversing", "Intersection"]),
    (6, "If a map has a scale of 1:50,000, what is the scale error of such a map?", ["12.5 m", "25 m", "6.25 m", "3.13 m"]),
    (7, "The spatial resolution of GeoEye satellite imagery available to the general public is", ["50 cm", "1 m", "2.5 m", "5 m"]),
    (10, "In order to determine the 2D coordinates of a point in an adjustment program, the minimum number of measurements required is", ["1", "2", "3", "4"]),
    (11, "Least squares adjustment works on the principle of", ["Minimizing squares of errors", "Minimizing sum of squares of errors", "Minimizing sum of errors", "Minimizing errors"]),
    (12, "Ground control points are used in photogrammetric processing for", ["Interior orientation", "Exterior orientation", "Removal of edge effects", "Edge enhancement"]),
    (15, "The two key components of GIS consist of", ["Generalization and symbolization", "Spatial and attribute datasets", "Theory and practical knowledge of mapping science", "Operator and GIS hardware and software"]),
    (19, "The error in levelling is", ["Proportional to the distance", "Proportional to the square of the distance", "Proportional to the square root of the distance", "Proportional to the cube root of the distance"]),
    (20, "The observables in adjustment of Total Station data for computation of easting and northing of a station are", ["Vertical and horizontal angles", "Vertical angle and slope distance", "Horizontal distance and horizontal angle", "Horizontal distance and zenith angle"]),
    (24, "The National Cadastral Resurveying Program is based on", ["Everest coordinate system", "Drukref 03 coordinate system", "WGS84 coordinate system", "Arbitrary coordinate system based on different dzongkhags' longitude"]),
    (26, "In a Coordinated Cadastre system, the boundary positions are defined by", ["Boundary lines with distance and bearing dimensions", "Boundary lines with distance and internal angle dimensions", "Coordinates based on national geodetic datum", "Boundary monuments captured using high resolution satellite imagery"]),
]
import json as _json
MCQ = _json.dumps([{"n": n, "stem": s, "opts": o} for n, s, o in _M], ensure_ascii=False)

KEY = {
    3: ("b", "The receiver's unknown position is fixed from measured ranges to satellites whose positions are known - a distance resection (trilateration)."),
    6: ("a", "Scale (plottable) error = 0.25 mm x scale denominator = 0.25 mm x 50,000 = 12.5 m."),
    7: ("a", "GeoEye-1 collects about 0.41 m panchromatic imagery, but it is sold to the general public resampled to 0.5 m."),
    10: ("b", "A 2D point has two unknowns (E, N), so at least two independent measurements are needed; extra ones give redundancy for adjustment."),
    11: ("b", "Least squares finds the values that minimise the sum of the squares of the (weighted) residuals."),
    12: ("b", "Ground control points fix the position and attitude of the photos in the ground system (exterior orientation); interior orientation uses fiducial marks and camera calibration."),
    15: ("b", "A GIS links spatial (location/ geometry) data with attribute (descriptive) data."),
    19: ("c", "Random errors build up with the number of set-ups, so the standard error of levelling is proportional to the square root of the distance (e.g. 12 mm √K)."),
    20: ("c", "Easting and northing are computed from horizontal distances and horizontal angles (directions); vertical angles are used only to reduce slope distances."),
    24: ("b", "The National Cadastral Resurvey was carried out on the national geodetic datum, DRUKREF 03."),
    26: ("c", "In a coordinated cadastre the boundary corners are defined by coordinates on the national geodetic datum, so they can be re-established."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "The GPS L1 carrier signal is broadcast at a frequency of about", ["1575.42 MHz", "1227.60 MHz", "2400.00 MHz", "10.23 MHz"], "a",
            "L1 = 154 x 10.23 MHz = 1575.42 MHz; L2 = 1227.60 MHz; 10.23 MHz is the fundamental clock frequency."),
    new_mcq(2, T, "Geoid undulation (geoid height, N) is the separation between the", ["Geoid and the reference ellipsoid", "Geoid and the topographic surface", "Reference ellipsoid and the topographic surface", "Mean sea level and the topographic surface"], "a",
            "N is measured along the ellipsoid normal from the reference ellipsoid to the geoid."),
    new_mcq(3, T, "The height of a point above the geoid, measured along the plumb line, is called the", ["Ellipsoidal height", "Orthometric height", "Geoid undulation", "Dynamic height"], "b",
            "Orthometric height is measured from the geoid along the curved plumb line; ellipsoidal height is measured from the ellipsoid."),
    new_mcq(4, T, "On an aerial photograph, the point vertically beneath the perspective centre of the camera lens is the", ["Principal point", "Nadir point", "Isocentre", "Fiducial mark"], "b",
            "The nadir point is where the plumb line through the perspective centre meets the photo; the principal point is where the optical axis meets it (they coincide only on a truly vertical photo)."),
    new_mcq(5, T, "Before GIS datasets from two agencies can be overlaid correctly, they must first be in the same", ["Coordinate reference system (datum and projection)", "Colour scheme", "File naming convention", "Symbol library"], "a",
            "Layers on different datums or projections do not line up; they must be transformed to a common coordinate reference system."),
    new_mcq(6, T, "In a GIS, data stored as a grid of cells, each cell holding a value, is called", ["Vector data", "Raster data", "A TIN", "Topology"], "b",
            "Raster data are regular grids of cells (e.g. imagery, DEMs); vector data use points, lines and polygons."),
    new_mcq(7, T, "Georeferencing a scanned map with a first-order (affine) transformation needs at least how many well-distributed control points?", ["1", "2", "3", "6"], "c",
            "The affine transformation has 6 parameters and each control point gives 2 equations (E and N), so at least 3 points are needed; more give a check (RMS error)."),
    new_mcq(8, T, "A cadastral map mainly shows", ["Land parcel boundaries with their plot numbers", "Contours and spot heights", "Rock types and faults", "Climate zones"], "a",
            "A cadastral map records land parcels (plots), their boundaries and identifiers, linked to ownership records."),
    new_mcq(9, T, "On a map, 1 cm represents 50 m on the ground. The scale of the map is", ["1:500", "1:5,000", "1:50,000", "1:500,000"], "b",
            "50 m = 5,000 cm, so 1 cm : 5,000 cm = 1:5,000."),
    new_mcq(10, T, "In a 'registration of title' land system, the land register", ["Is itself the evidence of ownership and is guaranteed by the state", "Only keeps copies of private deeds with no state guarantee", "Records only land tax payments", "Records only boundary disputes"], "a",
            "Under title registration the register (title) is conclusive evidence of ownership backed by the state; a deeds system only records the transaction documents."),
    new_mcq(11, T, "When the corner coordinates of a land parcel are known, its area is usually computed by the", ["Coordinate (cross-multiplication) method", "Counting squares on a grid", "Planimeter tracing", "Mid-ordinate rule"], "a",
            "Area = ½ |Σ (Ei Ni+1 - Ei+1 Ni)|, the coordinate (shoelace) method, gives the exact area of the polygon."),
    new_mcq(12, T, "A rectangular plot has corners at (0, 0), (40, 0), (40, 30) and (0, 30), in metres. Its area is", ["0.012 ha", "0.12 ha", "1.2 ha", "12 ha"], "b",
            "Area = 40 x 30 = 1,200 m² = 0.12 ha (1 ha = 10,000 m²)."),
    new_mcq(13, T, "In the Bowditch (compass) rule, the closing error of a traverse is distributed to each leg in proportion to its", ["Length", "Bearing", "Latitude only", "Number of instrument set-ups"], "a",
            "The Bowditch rule corrects each latitude and departure by (total misclosure) x (leg length / perimeter); the transit rule uses the sizes of the latitudes and departures instead."),
    new_mcq(14, T, "Reciprocal levelling across a wide river is used mainly to eliminate", ["Collimation error and the effects of curvature and refraction", "Parallax in the telescope", "Errors from a staff that is not vertical", "Booking errors"], "a",
            "Readings from both banks are averaged, cancelling collimation error and the combined curvature and (mean) refraction correction."),
    saq(1, T, "Demonstrate the mathematical relationship between the ellipsoidal height, the orthometric height and the geoid-ellipsoid separation with the aid of a diagram. Express the relationship as a mathematical equation for the ideal situation where there are no errors associated with any quantity. (4 marks)",
        [("Diagram: topographic surface, geoid and ellipsoid with point P; h from ellipsoid, H from geoid, N between ellipsoid and geoid, all labelled", 2),
         ("Equation: h = H + N (so H = h - N), ignoring deflection of the vertical; sign of N (negative where the geoid is below the ellipsoid)", 2)],
        """Diagram: draw three surfaces - the earth's topographic surface with a point P on it, the geoid (approximately mean sea level) and the reference ellipsoid (e.g. GRS80). From P, mark the ellipsoidal height h measured along the ellipsoid normal down to the ellipsoid, the orthometric height H measured along the plumb line down to the geoid, and the geoid undulation (geoid-ellipsoid separation) N between the ellipsoid and the geoid.
Relationship: h = H + N, so H = h - N and N = h - H. GNSS gives h; a geoid model gives N; levelling gives H.
Ideal situation: this holds exactly when there are no errors and the small angle between the plumb line and the ellipsoid normal (deflection of the vertical) is ignored. N is positive where the geoid lies above the ellipsoid and negative where it lies below; e.g. h = 2,250.00 m and N = -30.00 m give H = 2,250.00 - (-30.00) = 2,280.00 m.""", marks=4),
    saq(2, T, "State five different error sources that affect GNSS observations and suggest a technique to minimise each error source. (4 marks)",
        [("Five sources named: e.g. ionospheric delay, tropospheric delay, satellite orbit (ephemeris) and clock errors, receiver clock error, multipath, poor satellite geometry (DOP), antenna phase centre/ set-up errors, cycle slips", 2),
         ("A suitable technique for each: dual-frequency/ differencing; troposphere models and elevation mask; precise ephemeris/ differential (DGNSS, RTK); differencing/ solve as unknown; site selection, choke-ring antenna; observation planning for low DOP; careful centring and height measurement", 2)],
        """1. Ionospheric delay (signal slowed by charged particles): use dual-frequency receivers (the ionosphere-free combination) or differential/ relative positioning over short baselines.
2. Tropospheric delay (water vapour and dry air): apply standard troposphere models (e.g. Saastamoinen), use an elevation mask of 10-15°, and difference between nearby stations.
3. Satellite orbit and clock errors: use precise ephemerides and clocks (IGS products) in post-processing, or differential GNSS/ RTK, which cancels most of them.
4. Receiver clock error: solve it as an extra unknown (a fourth satellite) or remove it by double differencing.
5. Multipath (signals reflected from buildings, water, rock faces): choose open sites away from reflectors, use choke-ring or ground-plane antennas and longer observation sessions.
Other acceptable answers: poor satellite geometry (plan sessions with low PDOP), antenna set-up errors (careful centring, levelling and height measurement), cycle slips (detect and repair in processing).""", marks=4),
    saq(3, T, "What are the different basic resources that you would need if you were to start up a GIS consultancy firm? (4 marks)",
        [("Human resources: GIS analysts, surveyors, remote sensing/ database/ programming staff, manager and support staff with training", 1),
         ("Hardware and equipment: workstations, server/ storage and backup, plotter/ printer, scanner, GNSS receivers, total station, drone, internet", 1),
         ("Software and data: GIS/ remote sensing/ CAD and database software (commercial or open source such as QGIS, PostGIS), base maps, imagery, licences and data-sharing agreements", 1),
         ("Business resources: capital/ finance, office space, legal registration and licences, business plan, quality standards, marketing and client network", 1)],
        """1. Human resources: qualified GIS analysts and technicians, a surveyor, remote sensing and database/ programming staff, a project manager and office support, with plans for continuing training.
2. Hardware and equipment: computer workstations, a server with storage and backup, a large-format plotter and printer, a scanner, survey-grade GNSS receivers and a total station for field data, possibly a drone, and reliable internet and power backup.
3. Software and data: GIS and remote sensing software (e.g. ArcGIS or open-source QGIS), a spatial database (PostgreSQL/PostGIS), CAD and image processing tools; base data such as topographic maps, satellite imagery and the national geodetic control, obtained through licences or data-sharing agreements with NLC and other agencies.
4. Business resources: start-up capital and working finance, office space, legal registration and trade licence, a business plan, quality and data standards, and marketing to build a client base (government agencies, thromdes, hydropower and private developers).""", marks=4),
    saq(4, T, "The Land Act 2007 empowers the NLCS to make changes in the cadastral or the Thram data. Suppose there is a discrepancy between the cadastral map and the Thram record for a particular plot. How would you approach trying to correct either the Thram or the map? (4 marks)",
        [("Identify and document the discrepancy (area, boundary, owner, plot number, land category) by comparing map and Thram", 1),
         ("Research the records: Thram history, past transactions/ mutations, original survey data and field books, court or allotment orders", 1),
         ("Field verification: resurvey the plot on the national datum with the owner, neighbours and local leaders present; check boundary marks and agreement", 1),
         ("Decide which record is wrong and correct it under the legal procedure (notice to owner/ neighbours, approval, fees/ excess land rules), update both databases, give the owner an updated Thram, keep an audit trail", 1)],
        """1. Identify the discrepancy: compare the cadastral map and the Thram for the plot (plot number, owner, land category, area and boundaries) and record exactly what differs.
2. Check the history: study the Thram history and past transactions (sale, inheritance, gift, sub-division, acquisition), the original and later survey records and field books, and any court or allotment orders, to find where the difference came from (survey error, data entry error or an unregistered change).
3. Verify in the field: resurvey the plot with modern equipment on the national datum, with the owner, neighbouring owners and local leaders present, check the boundary marks and record agreement or disputes.
4. Correct and update: decide which record is wrong; if the map is wrong (survey or digitising error), correct the cadastral data; if the Thram is wrong (entry error), correct the Thram; where the real area differs (excess or shortfall), follow the legal procedure for adjustment. Give notice to the owner and neighbours, obtain the required approvals, update both the cadastral and Thram databases together through the common plot number, issue an updated Thram to the owner and keep a full audit trail of the change.""", marks=4),
    dict(saq(5, T, """Digital elevation data are basic inputs for engineering design and mapping.
a) Distinguish between a Digital Surface Model (DSM) and a Digital Terrain Model (DTM). (2 marks)
b) Name two methods of producing a DEM and one use of a DEM in Bhutan. (2 marks)""",
        [("a) DSM: heights of the top surface including buildings and trees; DTM: bare-earth ground surface with these removed", 2),
         ("b) Methods: LiDAR, stereo photogrammetry (aerial/ UAV/ satellite), radar interferometry (InSAR, e.g. SRTM), interpolation of contours or ground survey points; use: hydropower and road design, flood/ landslide hazard mapping, watershed analysis, contours", 2)],
        """a) A Digital Surface Model (DSM) gives the height of the first surface seen from above - the tops of buildings, trees and other objects as well as open ground. A Digital Terrain Model (DTM) gives the bare-earth ground surface, with buildings and vegetation removed (filtered). A DSM is used for line-of-sight, urban and forest canopy studies; a DTM for contours, drainage and engineering design.
b) Methods: airborne or UAV LiDAR; stereo photogrammetry from aerial, drone or satellite images; radar interferometry (InSAR, e.g. SRTM); or interpolation of ground survey points and digitised contours. Uses in Bhutan: planning and design of hydropower projects and roads (alignment, cut and fill volumes), flood and landslide hazard mapping, watershed and drainage analysis, and producing contour maps.""", marks=4), real=False, new=True),
]

C1 = """CASE I
Imagine that you are managing a surveying and mapping consultancy firm. An agency has approached you to carry out a detailed topographical base mapping of an urban environment like Thimphu City. Their specific requirements are as follows:
- The finished product must be based on the national coordinate system, both in the horizontal and the vertical dimensions.
- One of the products is a contour map with a contour interval of 1 metre.
- Contours must be based on mean sea level.
- The features must have a horizontal precision of around 1 m.
- All the natural and the man-made features must be properly coded, captured and mapped.
- The finished product must be in digital format.
- The agency also has some existing data in their own coordinate system, which needs to be integrated with the data that you have captured.
- The final map must have all the map elements.
- The final map must be delivered in both hard and soft copies.
- The area to be captured is large, beyond the scope of conventional ground surveying, but the project is time bound and you are expected to complete it in 6 months in all aspects."""
C3 = """CASE III
A dzongkhag engineering office is realigning a stretch of road near a town and needs a control traverse around the work site before detailed survey and setting out. You are the survey engineer. The traverse is a closed loop A-B-C-D-A. Station A is a control point with known coordinates E 1000.000 m, N 2000.000 m on the project grid (tied to DRUKREF 03). After the angular misclosure was distributed, the following lengths, latitudes (ΔN) and departures (ΔE) were computed:
AB: length 250.11 m, ΔN +200.10 m, ΔE +150.05 m
BC: length 200.16 m, ΔN -120.00 m, ΔE +160.20 m
CD: length 228.18 m, ΔN -180.18 m, ΔE -140.00 m
DA: length 197.39 m, ΔN +100.00 m, ΔE -170.19 m
The project specification requires a relative precision of at least 1:5,000 for the control traverse."""
Q += case(GROUP_TAG, 1, T, C1, items=[
    ("With these specifications, prepare a project proposal to execute the project so that all the products are generated as desired by the client within the stipulated deadline. Concisely list the resources that you need and elaborate on the methodology you would adopt to fulfil the requirements of the client.", 25,
     [("Resources: team (project manager, surveyors, photogrammetry/ LiDAR and GIS operators, cartographers, QC), GNSS receivers, total stations, digital levels, aircraft/ UAV with camera or LiDAR, workstations, photogrammetry/ GIS software, plotter, budget", 5),
      ("Control and datum: ground control and check points by GNSS tied to the national geodetic network (DRUKREF 03) for horizontal; heights tied to national benchmarks/ MSL by levelling or GNSS with geoid model; vertical accuracy good enough for 1 m contours (about ±0.3 m)", 5),
      ("Data capture: aerial photography/ UAV or airborne LiDAR over the large area; aerial triangulation; stereo feature capture with a coded feature catalogue; DTM/ DEM and 1 m contours from LiDAR/ stereo; orthophoto; field completion and checks", 6),
      ("Quality control: accuracy check against independent check points (horizontal about 1 m, vertical for 1 m contours), topology and coding checks", 3),
      ("Integration: transform the client's data into the national system using common points and a fitted transformation (e.g. Helmert/ affine), check residuals", 3),
      ("Products and schedule: cartographic map with all elements (title, scale, north arrow, grid, legend, datum/ projection, source, date), digital data (GIS/ CAD formats) and hard copies; 6-month work plan/ Gantt chart with milestones and risks (weather, flight permits)", 3)],
     """Objective: produce a digital topographic base map of the urban area on the national coordinate system with features to about ±1 m horizontally, 1 m contours referred to mean sea level, integrated with the client's existing data, delivered in digital and printed form within 6 months.
Resources: a project manager; survey team(s) with dual-frequency GNSS receivers, total stations and digital levels; an aerial survey contractor or our own UAV fleet with a metric camera (or airborne LiDAR) and pilots; photogrammetry and GIS operators and cartographers on workstations with photogrammetric, GIS and CAD software; a large-format plotter; a quality-control officer; vehicles, field allowances and an approved budget.
Methodology:
1. Planning and reconnaissance: define the area, map scale (about 1:2,500 so that 0.25 mm on the map ≈ 0.6 m), feature catalogue and coding, flight plan (ground sample distance about 5-10 cm, 60-80% forward overlap) and permits.
2. Control: establish premarked ground control points and independent check points across the area by static or RTK GNSS tied to the national geodetic network (DRUKREF 03, Bhutan National Grid). For heights, connect to national benchmarks (mean sea level) by levelling, or use GNSS ellipsoidal heights reduced with the national geoid model (H = h - N), so that heights refer to MSL as the client requires.
3. Data acquisition: fly the area with UAV/ aerial camera (and LiDAR where vegetation is dense) - far faster than ground survey for a large urban area.
4. Processing: aerial triangulation with the control; produce a DSM/DTM (filtering buildings and trees for the bare-earth DTM) and an orthophoto; capture all natural and man-made features in stereo with the agreed codes (buildings, roads, drains, rivers, footpaths, power lines, vegetation, etc.); generate 1 m contours from the DTM and edit them for breaklines.
5. Field completion: verify features, add names and hidden features, and fill gaps with total station/ GNSS.
6. Quality control: compare map coordinates with independent check points (RMSE about 1 m or better horizontally and about 0.3 m vertically for 1 m contours), check coding, topology and completeness.
7. Integration of the client's data: identify common points in both systems, compute a transformation (e.g. 2D Helmert or affine) by least squares, check residuals, and transform their data into the national system.
8. Cartography and delivery: finish the map with all elements - title, scale bar and ratio, north arrow, grid and coordinates, legend, datum and projection details, sources and date, credits - and deliver GIS/ CAD files with metadata (soft copy) and plotted sheets (hard copy).
Schedule (6 months): month 1 planning, control and premarking; month 2 flying; months 2-4 triangulation, DTM, feature capture; month 5 field completion, contours, integration, QC; month 6 cartography, client review and delivery. Risks such as weather and flight permission are managed by flying early in the dry season and keeping a reserve period."""),
])
Q += case(GROUP_TAG, 3, T, C3, items=[
    ("Describe how you would plan and observe this control traverse and tie it to the national datum, including the instruments and the field checks you would use.", 7,
     [("Reconnaissance: intervisible stations, stable ground, avoid traffic, well-conditioned legs of similar length; permanent marks", 2),
      ("Control tie: start/ close on known control (GNSS on A and a reference azimuth point, tied to DRUKREF 03)", 2),
      ("Observations: total station - both faces, several rounds of angles, distances measured both ways, prism constant and atmospheric (temperature/ pressure) corrections, slope to horizontal, scale factor", 2),
      ("Checks: angular misclosure ((n - 2) x 180° for interior angles), booking checks, re-observe if outside tolerance", 1)],
     "Reconnaissance: choose stations A-D on stable ground, intervisible, clear of traffic, with legs of similar length and good geometry, and mark them permanently (concrete pillars or pegs with references). Datum tie: fix A (and a reference object for the starting azimuth) by static GNSS connected to the national network (DRUKREF 03), so the traverse is on the national grid. Observations: use a total station with tripods and forced centring; observe horizontal angles on both faces in several rounds; measure distances in both directions; apply the prism constant and atmospheric correction, reduce slope distances to horizontal and apply height and grid scale factors. Field checks: the sum of interior angles must equal (n - 2) x 180° = 360° within tolerance (e.g. ±10\"√n); check bookings and re-observe any leg that does not agree."),
    ("Compute the linear misclosure and the relative precision of the traverse. Is it acceptable for the specification?", 6,
     [("ΣΔN = -0.08 m; ΣΔE = +0.06 m", 2), ("Linear misclosure = √(0.08² + 0.06²) = 0.10 m", 2), ("Perimeter 875.84 m; precision = 0.10/875.84 ≈ 1:8,758, better than 1:5,000 - acceptable", 2)],
     "ΣΔN = 200.10 - 120.00 - 180.18 + 100.00 = -0.08 m; ΣΔE = 150.05 + 160.20 - 140.00 - 170.19 = +0.06 m. Linear misclosure = √(0.08² + 0.06²) = √0.0100 = 0.10 m. Perimeter = 250.11 + 200.16 + 228.18 + 197.39 = 875.84 m. Relative precision = 0.10/875.84 ≈ 1:8,758 (about 1:8,700), which is better than the required 1:5,000, so the traverse is acceptable and can be adjusted."),
    ("Adjust the traverse by the Bowditch (compass) rule and compute the adjusted coordinates of B, C and D.", 9,
     [("Rule: correction to each ΔN or ΔE = -(misclosure) x leg length / perimeter (ΔN corrections positive, ΔE corrections negative)", 2),
      ("Corrections: AB +0.023/ -0.017; BC +0.018/ -0.014; CD +0.021/ -0.016; DA +0.018/ -0.014 (ΔN/ ΔE)", 3),
      ("Coordinates: B E 1150.033, N 2200.123; C E 1310.219, N 2080.141; D E 1170.204, N 1899.982", 3),
      ("Check: closing back on A (1000.000, 2000.000)", 1)],
     """Bowditch rule: correction to ΔN = -ΣΔN x (leg length / perimeter) = +0.08 x L/875.84; correction to ΔE = -ΣΔE x L/P = -0.06 x L/875.84.
AB (250.11): cN = +0.023, cE = -0.017 -> ΔN 200.123, ΔE 150.033
BC (200.16): cN = +0.018, cE = -0.014 -> ΔN -119.982, ΔE 160.186
CD (228.18): cN = +0.021, cE = -0.016 -> ΔN -180.159, ΔE -140.016
DA (197.39): cN = +0.018, cE = -0.014 -> ΔN 100.018, ΔE -170.204
(Sum of corrections: ΔN +0.080, ΔE -0.061 ≈ -0.06 after rounding.)
Coordinates from A (E 1000.000, N 2000.000):
B: E 1000.000 + 150.033 = 1150.033; N 2000.000 + 200.123 = 2200.123
C: E 1150.033 + 160.186 = 1310.219; N 2200.123 - 119.982 = 2080.141
D: E 1310.219 - 140.016 = 1170.204 (1170.203 before rounding); N 2080.141 - 180.159 = 1899.982
Check: D + DA = E 1170.204 - 170.204 = 1000.000, N 1899.982 + 100.018 = 2000.000 = A."""),
    ("If the relative precision had been worse than the specification, what would you do? Mention one more rigorous adjustment method.", 3,
     [("Do not adjust; look for blunders (check bookings, compute leg bearing of the misclosure to find the faulty leg), re-observe suspect angles/ distances", 2),
      ("Rigorous method: least squares adjustment (gives precisions/ error ellipses); transit rule as an alternative", 1)],
     "A misclosure worse than the specification points to a blunder or poor observations, so the traverse must not simply be adjusted. Check the field book and computations; compare the bearing of the closing error with the leg bearings (a leg parallel to it often holds a distance error; an angle error can be traced by computing from both ends); then re-observe the suspect angles or distances and recompute. For rigorous control, adjust the traverse by least squares, which weights observations by their precision and gives the precision (error ellipses) of the coordinates; the transit rule is another approximate method."),
])
for x in Q:
    if x.get("key", "").startswith("C3Q"):
        x["real"] = False
        x["new"] = True
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 5, "marks_each": 4, "answer_any": None},
    {"title": "Section B: Case studies (answer any TWO)", "type": "passage", "count": 3, "marks_each": 25, "answer_any": 2},
]
