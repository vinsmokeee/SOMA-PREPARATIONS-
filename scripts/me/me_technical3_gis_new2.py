"""ME Technical Paper III (Subject Specialisation Paper), Geographic Information System (GIS): NEW questions, batch 2 (non-MCQ).
Written by Claude (not from a real paper). 16 short-answer questions (5 marks each, the 2019-2025 style, many with lettered parts)
and 9 case studies of 3 questions each (50 marks per case, the 2025 layout). Topics differ from the real papers (which asked about
GIS vs remote sensing, DEM/DSM, resolutions, software, vector/raster, components, projections, error, geocoding, scale, geoprocessing,
classification, geodatabases, kriging/IDW/Moran terms, topology rules, NDVI comparability, LULC challenges, dengue, school and hospital
siting, SAS, SWM, Druk-One-Map, food security, biodiversity, land-use planning) and from MCQ batch 1: georeferencing RMSE,
scale arithmetic, overlay areas, slope from a DEM, accuracy assessment and kappa, NDVI/NDWI values, UAV ground sampling distance and flight
planning, GNSS, IDW arithmetic, shortest path, weighted overlay and AHP, resampling, D8 flow direction, UTM zones, kernel density,
generalisation; cases on landslide susceptibility, glacial lake flood risk, forest fire risk, transmission line routing, cadastral
digitisation, human-wildlife conflict, urban growth change detection, earthquake emergency response and mobile field data collection.
Every number is computed by python3 inside this module. Facts checked on the web (search summaries only; pages not opened):
EPSG:32645 parameters, NDVI/NDWI band formulas, Constitution of Bhutan Art. 5(3), Land Act 2007. Everything is in Claude's own words.
Every item is marked new and flagged for editors; no past-paper appearance (SOURCE year None). Answer keys: please check.
"""
import os, runpy, math, heapq, itertools
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, saq_new, case_new = _c["RUBRIC"], _c["STANDARD"], _c["saq_new"], _c["case_new"]

BATCH = "ME Paper III (Technical, GIS): new questions, batch 2"
GROUP_TAG = "gisnew2"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "gis"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Geographic Information System (GIS)"
T = TOPIC

S_UTM = "Source: EPSG:32645 WGS 84 / UTM zone 45N (central meridian 87, scale factor 0.9996, false easting 500000) https://epsg.io/32645 ; https://spatialreference.org/ref/epsg/32645/ (search summary only)"
S_NDVI = "Source: NDVI = (NIR - Red)/(NIR + Red), Sentinel-2 B8 and B4; McFeeters NDWI = (Green - NIR)/(Green + NIR) https://docs.digitalearthafrica.org/en/latest/sandbox/notebooks/Frequently_used_code/Calculating_band_indices.html ; https://en.wikipedia.org/wiki/Normalized_difference_water_index (search summary only)"
S_CONST = "Source: Constitution of the Kingdom of Bhutan Art. 5(3), at least 60 percent forest cover for all time https://lpr.adb.org/resource/constitution-kingdom-bhutan ; https://www.idea.int/sites/default/files/publications/chapters/climate-change-and-democracy-insights-from-asia-pacific/ch3-climate-change-and-democracy-insights-from-asia-pacific.pdf (search summary only)"
S_LAND = "Source: Land Act of Bhutan 2007 (FAOLEX) https://faolex.fao.org/en/documents/LEX-FAOC155083/land-act-of-bhutan-2007-btn-2007 (search summary only)"
S_DEM = "Source: Copernicus DEM GLO-30 (30 m global surface model) https://dataspace.copernicus.eu/explore-data/data-collections/copernicus-contributing-missions/collections-description/COP-DEM ; USGS SRTM coverage note https://www.usgs.gov/news/newly-released-elevation-dataset-highlights-value-importance-international-partnerships (search summary only)"

Q = []
def sa(n, stem, kp, model, issues=()):
    assert abs(sum(x for _, x in kp) - 5) < 1e-9, (n, sum(x for _, x in kp))
    Q.append(saq_new(n, T, stem, kp, model, marks=5, issues=issues))
CASEL = []
def cs(intro, items, issues=()):
    assert sum(it[1] for it in items) == 50, sum(it[1] for it in items)
    for it in items: assert sum(m for _, m in it[2]) == it[1], it[0][:40]
    CASEL.append((intro, items, list(issues)))
# ---------- SA 1 georeferencing RMSE
res = [(1.2, -0.8), (-0.5, 1.1), (0.9, 0.4), (-1.4, -0.6)]
sq = [round(dx*dx+dy*dy, 2) for dx, dy in res]; rmse = math.sqrt(sum(sq)/len(sq))
sa(1, f"""A scanned 1:25,000 cadastral sheet is georeferenced with four ground control points (GCPs) using a first-order polynomial transformation. After the fit, the residuals (dx, dy) at the GCPs are, in metres: {res[0]}, {res[1]}, {res[2]}, {res[3]}.
a) Why are GCPs needed, and what is the minimum number of GCPs for a first-order (affine) polynomial? Why are more than the minimum used? (2 marks)
b) Calculate the total RMS error. (2 marks)
c) The scan has a pixel size of 2 m on the ground. Is the result acceptable? Give one action if it is not. (1 mark)""",
 [("a) GCPs link known ground coordinates to image (row, column) positions so the transformation can be solved; an affine transformation has 6 unknowns so needs at least 3 GCPs; extra GCPs give redundancy so errors can be measured and averaged (2 marks)", 2),
  (f"b) For each point residual^2 = dx^2 + dy^2 = {', '.join(map(str, sq))}; mean = {sum(sq)/4:.4f}; RMSE = square root = {rmse:.2f} m (2 marks)", 2),
  (f"c) {rmse:.2f} m is below one pixel (2 m), so generally acceptable; if not, remove or re-pick the worst GCP, add well spread points or use a higher-order transform (1 mark)", 1)],
 f"a) Ground control points are features whose real-world coordinates are known and which can also be located on the scanned sheet. They let the software solve the transformation between image and map coordinates. A first-order (affine) polynomial has six unknown coefficients (three for x and three for y), so three non-collinear GCPs are the minimum; a fourth or more are added so that there are redundant observations, the fit is a least-squares compromise and the residuals show how good the fit is.\nb) The residual error at each point is the square root of dx^2 + dy^2, and the total RMS error combines all points: RMSE = sqrt(mean of (dx^2 + dy^2)). The squared residuals are {', '.join(map(str, sq))}; their sum is {sum(sq):.2f} and the mean is {sum(sq)/4:.4f}, so RMSE = {rmse:.2f} m.\nc) The usual rule is that the RMS error should be less than about one pixel (some projects demand half a pixel). {rmse:.2f} m is smaller than the 2 m pixel, so the georeferencing is acceptable for this sheet. If it were not, the operator would delete or re-pick the GCP with the largest residual, add more well-distributed points (corners and centre), or test a higher-order transformation, being careful that it does not distort the map between the points.")
# ---------- SA 2 scale
d_map = 4.8; d_ground = d_map*25000/100; area_map = 2e6*1e4/(25000**2)
sa(2, f"""A topographic map has a representative fraction (RF) of 1:25,000.
a) A road measures {d_map} cm on the map. What is its ground length in metres? (1 mark)
b) A reserve forest covers 2 km2 on the ground. What area, in cm2, does it occupy on the map? (2 marks)
c) Which map shows more detail, 1:25,000 or 1:50,000? State the scale of the other map in words (large or small) and give one use of each. (2 marks)""",
 [(f"a) Ground length = {d_map} cm x 25,000 = {d_map*25000:,.0f} cm = {d_ground:,.0f} m (1 mark)", 1),
  (f"b) Linear scale factor 25,000, area factor 25,000^2 = 625,000,000; 2 km2 = 2,000,000 m2 = 20,000,000,000 cm2; map area = {area_map:.0f} cm2 (2 marks)", 2),
  ("c) 1:25,000 is the larger scale and shows more detail (1:50,000 is smaller scale); example uses: 1:25,000 for local planning, site and quarry layout; 1:50,000 for regional or district overview (2 marks)", 2)],
 f"a) At 1:25,000, 1 cm on the map is 25,000 cm on the ground. {d_map} cm x 25,000 = {d_map*25000:,.0f} cm = {d_ground:,.0f} m.\nb) Areas change with the square of the linear scale. One cm2 on the map is 25,000 x 25,000 = 625,000,000 cm2 on the ground. The forest is 2 km2 = 2,000,000 m2 = 2 x 10^10 cm2, so its map area is 2 x 10^10 / 6.25 x 10^8 = {area_map:.0f} cm2.\nc) A fraction with a smaller denominator is the larger scale, so 1:25,000 is the larger-scale map and shows more detail and smaller features. 1:50,000 is the smaller-scale map: it covers a wider area on the same sheet with less detail, because features must be generalised. A 1:25,000 map suits local planning, quarry or road alignment; a 1:50,000 map suits regional or district planning and trekking maps.")
# ---------- SA 3 overlay
A, B, I = 80, 50, 30
sa(3, f"""Layer A holds cropland polygons with a total area of {A} ha. Layer B holds flood-hazard polygons with a total area of {B} ha. The two layers overlap over {I} ha.
a) Give the total area of the output of each operation: (i) Intersect, (ii) Union, (iii) Erase (A erased by B), (iv) Symmetric difference. (3 marks)
b) Which operation would you use to find the cropland that is at risk of flooding, and which to get the cropland that is safe? (1 mark)
c) State one reason why overlay results should be checked for sliver polygons. (1 mark)""",
 [(f"a) Intersect = {I} ha; Union = {A}+{B}-{I} = {A+B-I} ha; Erase = {A}-{I} = {A-I} ha; Symmetric difference = {A+B-2*I} ha (3 marks)", 3),
  ("b) Intersect (or Clip of A by B) gives the cropland at risk; Erase (A minus B) gives the safe cropland (1 mark)", 1),
  ("c) Slivers are tiny false polygons caused by slightly different boundaries of the two layers; they create wrong areas and counts, so they are removed with a cluster tolerance or topology clean-up (1 mark)", 1)],
 f"a) Intersect keeps only the area common to both layers: {I} ha. Union keeps everything from both layers, but the common part is counted once: {A} + {B} - {I} = {A+B-I} ha. Erase removes from A everything that falls inside B: {A} - {I} = {A-I} ha. Symmetric difference keeps the parts that are in only one of the two layers: ({A} - {I}) + ({B} - {I}) = {A+B-2*I} ha.\nb) The cropland at risk is found with Intersect (or by clipping A with B), which gives {I} ha. The safe cropland is found with Erase of A by B, which gives {A-I} ha.\nc) When two layers were digitised separately, their boundaries do not match exactly, and an overlay produces very thin, long polygons called slivers. They have no real meaning, inflate the number of polygons, and give wrong areas and statistics, so a cluster tolerance, snapping or a topology clean-up is used and the small polygons are merged with their neighbours.")
# ---------- SA 4 slope
z = [[1520, 1518, 1515], [1524, 1521, 1517], [1528, 1524, 1520]]; cs_ = 10
(z1, z2, z3), (z4, z5, z6), (z7, z8, z9) = z
dzdx = ((z3+2*z6+z9)-(z1+2*z4+z7))/(8*cs_); dzdy = ((z7+2*z8+z9)-(z1+2*z2+z3))/(8*cs_)
rise = math.hypot(dzdx, dzdy); slope = math.degrees(math.atan(rise)); pct = rise*100
east = -dzdx; north = dzdy; az = math.degrees(math.atan2(east, north)) % 360
sa(4, f"""A 3 x 3 window of a DEM with 10 m cells has these elevations in metres (north at the top):
{z[0]}
{z[1]}
{z[2]}
a) Using the 3rd-order finite difference (Horn) method, in which dz/dx = [(z3 + 2 z6 + z9) - (z1 + 2 z4 + z7)] / (8 x cell size) and dz/dy = [(z7 + 2 z8 + z9) - (z1 + 2 z2 + z3)] / (8 x cell size), with cells numbered z1 to z9 row by row, calculate the slope of the centre cell in degrees and in percent. (3 marks)
b) In which general direction does the centre cell face (aspect)? (1 mark)
c) Name one hydrological or planning use of a slope map. (1 mark)""",
 [(f"a) dz/dx = {dzdx:.3f}; dz/dy = {dzdy:.3f}; rise/run = sqrt(dx^2 + dy^2) = {rise:.3f}; slope = atan = {slope:.1f} degrees = {pct:.1f} percent (3 marks)", 3),
  (f"b) Height falls toward the east and the north, so the cell faces about {az:.0f} degrees from north (north-east facing) (1 mark)", 1),
  ("c) Examples: landslide susceptibility, suitability of land for terracing, road gradient, runoff speed (1 mark)", 1)],
 f"a) The weighted sums are dz/dx = [({z3} + 2 x {z6} + {z9}) - ({z1} + 2 x {z4} + {z7})] / 80 = ({z3+2*z6+z9} - {z1+2*z4+z7}) / 80 = {dzdx:.3f} (the ground falls toward the east) and dz/dy = [({z7} + 2 x {z8} + {z9}) - ({z1} + 2 x {z2} + {z3})] / 80 = ({z7+2*z8+z9} - {z1+2*z2+z3}) / 80 = {dzdy:.3f} (the ground rises toward the south). The rise over run is sqrt({dzdx:.3f}^2 + {dzdy:.3f}^2) = {rise:.3f}. Slope = arctan({rise:.3f}) = {slope:.1f} degrees, or {pct:.1f} percent.\nb) The downslope direction is the aspect. The surface falls toward the east and toward the north, so the cell faces north-east, about {az:.0f} degrees clockwise from north.\nc) A slope map is used to find landslide-prone slopes, to choose land that can be terraced or ploughed, to check road gradients, and to estimate how fast runoff flows.")
# ---------- SA 5 accuracy
M = [[48, 5, 2], [6, 30, 4], [1, 3, 21]]; names = ["forest", "agriculture", "built-up"]
n = sum(map(sum, M)); diag = sum(M[i][i] for i in range(3)); oa = diag/n
row = [sum(M[i]) for i in range(3)]; col = [sum(M[i][j] for i in range(3)) for j in range(3)]
pe = sum(row[i]*col[i] for i in range(3))/n**2; kappa = (oa-pe)/(1-pe)
ua = M[2][2]/row[2]; pa = M[2][2]/col[2]
sa(5, f"""A land cover map is checked with {n} random reference points. The error matrix is shown (rows = map class, columns = reference class; order forest, agriculture, built-up):
forest: {M[0]}
agriculture: {M[1]}
built-up: {M[2]}
a) Calculate the overall accuracy. (1 mark)
b) Calculate the user's accuracy and the producer's accuracy of the built-up class, and say what each means. (2 marks)
c) Calculate the kappa coefficient and explain what it adds to overall accuracy. (2 marks)""",
 [(f"a) Overall accuracy = ({M[0][0]} + {M[1][1]} + {M[2][2]}) / {n} = {diag}/{n} = {oa*100:.1f} percent (1 mark)", 1),
  (f"b) User's accuracy of built-up = {M[2][2]}/{row[2]} = {ua*100:.1f} percent (chance a mapped built-up pixel is truly built-up); producer's accuracy = {M[2][2]}/{col[2]} = {pa*100:.1f} percent (chance a truly built-up place was mapped correctly) (2 marks)", 2),
  (f"c) Chance agreement pe = sum(row x column)/n^2 = {pe:.4f}; kappa = (po - pe)/(1 - pe) = {kappa:.3f}; kappa removes the agreement expected by chance (2 marks)", 2)],
 f"a) The correctly classified points are on the diagonal: {M[0][0]} + {M[1][1]} + {M[2][2]} = {diag} out of {n}. Overall accuracy = {diag}/{n} = {oa*100:.1f} percent.\nb) The built-up row total is {row[2]} (points the map calls built-up) and the built-up column total is {col[2]} (points that are really built-up). User's accuracy = {M[2][2]}/{row[2]} = {ua*100:.1f} percent: if a map user finds the class built-up, this is the probability that it is really built-up (reliability, related to commission error). Producer's accuracy = {M[2][2]}/{col[2]} = {pa*100:.1f} percent: it is the probability that a real built-up place was mapped as built-up (related to omission error).\nc) Expected chance agreement is pe = ({row[0]} x {col[0]} + {row[1]} x {col[1]} + {row[2]} x {col[2]}) / {n}^2 = {pe:.4f}. Kappa = (observed - chance)/(1 - chance) = ({oa:.4f} - {pe:.4f})/(1 - {pe:.4f}) = {kappa:.3f}. Overall accuracy treats all agreement as skill; kappa subtracts the part of the agreement that a random classification would also reach, so it is a more cautious measure.")
# ---------- SA 6 NDVI / NDWI
px = {"dense forest": (0.45, 0.05), "paddy field": (0.30, 0.10), "bare soil": (0.25, 0.20)}
nd = {k: (v[0]-v[1])/(v[0]+v[1]) for k, v in px.items()}
g_, n_ = 0.06, 0.02; ndwi = (g_-n_)/(g_+n_)
sa(6, f"""Surface reflectance values (NIR, red) of three pixels from a Sentinel-2 image are: dense forest (0.45, 0.05), paddy field (0.30, 0.10) and bare soil (0.25, 0.20).
a) Write the NDVI formula with the Sentinel-2 band numbers and calculate NDVI for each pixel. (3 marks)
b) A river pixel has green reflectance 0.06 and NIR reflectance 0.02. Calculate the McFeeters NDWI and say what the sign tells you. (2 marks)""",
 [(f"a) NDVI = (NIR - Red)/(NIR + Red) = (B8 - B4)/(B8 + B4); forest {nd['dense forest']:.2f}; paddy {nd['paddy field']:.2f}; bare soil {nd['bare soil']:.2f} (3 marks)", 3),
  (f"b) NDWI = (Green - NIR)/(Green + NIR) = (0.06 - 0.02)/(0.06 + 0.02) = {ndwi:.2f}; positive value indicates open water (water absorbs NIR) (2 marks)", 2)],
 f"a) NDVI = (NIR - Red) / (NIR + Red); for Sentinel-2 the near-infrared band is B8 and the red band is B4. Dense forest: (0.45 - 0.05)/(0.45 + 0.05) = {nd['dense forest']:.2f}. Paddy field: (0.30 - 0.10)/(0.30 + 0.10) = {nd['paddy field']:.2f}. Bare soil: (0.25 - 0.20)/(0.25 + 0.20) = {nd['bare soil']:.2f}. Healthy dense vegetation reflects strongly in NIR and absorbs red, so NDVI is high; bare soil is close to zero.\nb) The McFeeters NDWI = (Green - NIR)/(Green + NIR) = (0.06 - 0.02)/(0.06 + 0.02) = {ndwi:.2f}. Water reflects some green light but absorbs almost all NIR, so open water gives a positive NDWI, while vegetation and dry soil give zero or negative values. (A different index with the same name, using NIR and SWIR, exists for vegetation water content, so the band pair should always be stated.)", [S_NDVI])
# ---------- SA 7 UAV
fl, px_um, H, W, Hh = 8.8, 2.41, 100, 5472, 3648
gsd = H*px_um*1e-6/(fl*1e-3); fw = round(W*gsd); fh = round(Hh*gsd); base = fh*0.2; L = 600
nph = math.ceil((L-fh)/base)+1
sa(7, f"""A survey drone carries a camera with focal length {fl} mm, pixel pitch {px_um} micrometres and an image of {W} x {Hh} pixels (the shorter side, {Hh} pixels, lies along the flight direction). It flies at {H} m above ground.
a) Calculate the ground sampling distance (GSD). (1 mark)
b) Calculate the ground footprint of one image (across track x along track). (1 mark)
c) With 80 percent forward overlap, find the distance between successive photo centres and the number of photographs needed along one flight line of {L} m (counting the first and last). (2 marks)
d) State one reason why ground control points or RTK/PPK positioning are still needed. (1 mark)""",
 [(f"a) GSD = H x pixel pitch / focal length = {H} x {px_um}e-6 / {fl}e-3 = {gsd*100:.2f} cm (1 mark)", 1),
  (f"b) Across track {W} x {gsd*100:.2f} cm = {fw:.0f} m; along track {Hh} x {gsd*100:.2f} cm = {fh:.0f} m (1 mark)", 1),
  (f"c) Base = 20 percent of {fh:.0f} m = {base:.0f} m; photos n with {fh:.0f} + (n - 1) x {base:.0f} >= {L}: n = {nph} (2 marks)", 2),
  ("d) Photo positions from the drone GNSS are only metre-level and the model can bend or shift; control points or RTK/PPK fix the absolute accuracy (1 mark)", 1)],
 f"a) GSD = flying height x pixel size / focal length = {H} m x {px_um} x 10^-6 m / ({fl} x 10^-3 m) = {gsd:.4f} m, about {gsd*100:.1f} cm per pixel.\nb) The footprint across the flight direction is {W} x {gsd:.4f} = {fw:.0f} m and along the flight direction {Hh} x {gsd:.4f} = {fh:.0f} m.\nc) With 80 percent forward overlap, each new photo advances only 20 percent of the along-track footprint: {fh:.0f} x 0.2 = {base:.0f} m between photo centres. The first photo covers {fh:.0f} m of the line and every extra photo adds {base:.0f} m, so we need n such that {fh:.0f} + (n - 1) x {base:.0f} >= {L}, which gives n = {nph} photographs.\nd) The camera position given by an ordinary on-board GNSS receiver is accurate only to about a metre or more, and without control the model may be shifted, scaled or bowed. Ground control points (or RTK/PPK corrected camera positions) tie the model to the national coordinate system and give the centimetre-level absolute accuracy needed for cadastral or engineering work.")
# ---------- SA 8 GNSS
sa(8, """Answer the following on satellite positioning.
a) Explain why a GNSS receiver needs signals from at least four satellites to obtain its position (latitude, longitude and height). (2 marks)
b) What is Dilution of Precision (DOP)? How does the position of satellites in the sky affect it? Mention one practical step to reduce errors in a steep Bhutanese valley. (2 marks)
c) Differentiate single-point positioning from RTK positioning in terms of the method and typical accuracy. (1 mark)""",
 [("a) Each satellite signal gives a range; three ranges fix x, y, z but the receiver clock is cheap and unknown, so a fourth range is needed to solve the clock error (2 marks)", 2),
  ("b) DOP is a number showing how satellite geometry magnifies range errors; lower is better; satellites well spread across the sky give low DOP, bunched or low satellites give high DOP; in a valley, wait for better geometry, avoid canyon walls and trees, use a longer observation or a higher mask-angle plan (2 marks)", 2),
  ("c) Single point uses only the receiver's own code measurements (metres); RTK uses a nearby base or network that sends corrections and carrier-phase measurements, giving centimetre accuracy (1 mark)", 1)],
 "a) A GNSS receiver measures the travel time of the signal from each satellite and converts it to a range. In principle three ranges would fix a point in space (x, y, z). However, the receiver has an ordinary clock that is not synchronised to the very precise satellite clocks, so there is a fourth unknown, the clock offset. A fourth satellite gives a fourth equation so that all four unknowns (x, y, z and clock error) are solved together; more satellites improve reliability.\nb) Dilution of Precision (DOP) is a factor that shows how much the geometry of the satellites magnifies the measurement errors in the final position; a smaller DOP means a better position. When satellites are well spread across the sky the DOP is low; when they are close together or all near the horizon the DOP is high. In a deep valley the surrounding mountains block part of the sky and cause multipath, so the surveyor should observe when the satellite geometry is good (planning), keep away from cliffs and dense trees, record longer and check the DOP values before accepting the points.\nc) Single-point positioning uses only the receiver's own code pseudoranges, so errors from the atmosphere and clocks remain and the accuracy is typically in metres. In RTK (real-time kinematic) positioning the receiver also gets corrections and carrier-phase data from a base station or reference network over radio or the internet, so ambiguities are solved and the accuracy is at the centimetre level.")
# ---------- SA 9 IDW
pts = [(100, 12.0), (200, 18.0), (400, 9.0)]
def idw(p): 
    w = [1/d**p for d, _ in pts]; return sum(wi*v for wi, (d, v) in zip(w, pts))/sum(w), [wi/sum(w) for wi in w]
v2, w2 = idw(2); v1, _ = idw(1); v4, w4 = idw(4)
sa(9, f"""Rainfall at three gauges was 12.0 mm at 100 m, 18.0 mm at 200 m and 9.0 mm at 400 m from a target point P (distance given after the amount).
a) Use inverse distance weighting with power 2 to estimate rainfall at P. Show the weights. (3 marks)
b) What happens to the estimate near the nearest gauge if the power is increased to 4? Support your answer with the result. (1 mark)
c) Give one limitation of IDW compared with kriging. (1 mark)""",
 [(f"a) Weights 1/d^2 normalised: {w2[0]:.3f}, {w2[1]:.3f}, {w2[2]:.3f}; estimate = {v2:.2f} mm (3 marks)", 3),
  (f"b) Power 4 gives weights {w4[0]:.3f}, {w4[1]:.3f}, {w4[2]:.3f} and estimate {v4:.2f} mm, closer to the nearest gauge (12.0 mm): higher power makes the surface more local (1 mark)", 1),
  ("c) IDW uses only distance, gives no error estimate and cannot predict beyond the sample maximum/minimum; kriging models the spatial correlation and gives a variance map (1 mark)", 1)],
 f"a) Weights are proportional to 1/d^2: 1/100^2 = 0.000100, 1/200^2 = 0.000025, 1/400^2 = 0.00000625. Their sum is {sum(1/d**2 for d,_ in pts):.8f}, so the normalised weights are {w2[0]:.3f}, {w2[1]:.3f} and {w2[2]:.3f}. The estimate is {w2[0]:.3f} x 12.0 + {w2[1]:.3f} x 18.0 + {w2[2]:.3f} x 9.0 = {v2:.2f} mm.\nb) With power 4 the weights become {w4[0]:.3f}, {w4[1]:.3f} and {w4[2]:.3f} and the estimate {v4:.2f} mm. It moves closer to the nearest gauge value of 12.0 mm (power 1 gives {v1:.2f} mm), so a larger power gives more weight to nearby points and a less smooth, more local surface.\nc) IDW depends only on distance. It does not model how the data are spatially correlated, does not give any measure of prediction error, cannot give values above the highest or below the lowest sample, and often produces bull's-eye patterns around gauges. Kriging uses a semivariogram, accounts for clustering and gives a variance (uncertainty) surface.")
# ---------- SA 10 shortest path
E = {("A","B"):4,("A","C"):2,("B","C"):1,("B","D"):5,("C","D"):8,("C","E"):10,("D","E"):2,("D","F"):6,("E","F"):3}
G = {}
for (a,b),w in E.items(): G.setdefault(a,{})[b]=w; G.setdefault(b,{})[a]=w
def dij(s,t):
    dist={s:0}; prev={}; pq=[(0,s)]
    while pq:
        d,u=heapq.heappop(pq)
        if d>dist[u]: continue
        for v,w in G[u].items():
            if d+w<dist.get(v,1e9): dist[v]=d+w; prev[v]=u; heapq.heappush(pq,(d+w,v))
    path=[t]
    while path[-1]!=s: path.append(prev[path[-1]])
    return dist[t], path[::-1], dist
dd, pth, alld = dij("A","F")
within7 = sorted(k for k,v in alld.items() if v<=7)
el = "; ".join(f"{a}-{b} = {w} km" for (a,b),w in E.items())
sa(10, f"""A road network joins six villages A to F. The road lengths are: {el}.
a) Find the shortest route from A to F and its length. Show how you found it. (3 marks)
b) Which villages lie within a 7 km service area of A? (1 mark)
c) Name two properties (impedance or restrictions) that a GIS network dataset may hold besides length. (1 mark)""",
 [(f"a) Shortest route {' - '.join(pth)} = {dd} km; settled distances from A: " + ", ".join(f"{k} {v}" for k,v in sorted(alld.items())) + " (3 marks)", 3),
  (f"b) Villages within 7 km of A by road: {', '.join(within7)} (1 mark)", 1),
  ("c) Travel time, turn restrictions, one-way streets, speed limits, closed bridges, elevation (any two) (1 mark)", 1)],
 f"a) Dijkstra's algorithm starts at A with distance 0 and repeatedly settles the nearest unsettled node, updating its neighbours. The final shortest distances from A are " + ", ".join(f"{k} = {v} km" for k,v in sorted(alld.items())) + f". The shortest route to F is {' - '.join(pth)}, with a total length of {dd} km.\nb) A 7 km service area includes all places whose network distance from A is 7 km or less: {', '.join(within7)}.\nc) A network dataset can store impedance other than length, such as travel time by road class and speed limit, and restrictions such as one-way roads, prohibited turns, weight-limited bridges or roads closed in the monsoon; elevation fields can be used to model uphill and downhill cost.")
# ---------- SA 11 weighted overlay
w = {"slope": 0.5, "distance to road": 0.3, "land cover": 0.2}
sites = {"X": (8, 5, 3), "Y": (6, 9, 7), "Z": (9, 4, 8)}
sc = {k: sum(wi*v for wi, v in zip(w.values(), vs)) for k, vs in sites.items()}
best = max(sc, key=sc.get)
sa(11, f"""A site for a small solid-waste transfer station is evaluated by weighted overlay. The criteria weights are slope 0.5, distance to road 0.3 and land cover 0.2. Each criterion has been reclassified to a suitability scale of 1 (worst) to 9 (best). Candidate scores (slope, road, land cover): site X {sites['X']}, site Y {sites['Y']}, site Z {sites['Z']}.
a) Why must the input layers be reclassified to a common scale before overlay? (1 mark)
b) Calculate the weighted score of each site and name the best one. (2 marks)
c) Name the method that can be used to derive criteria weights from expert pairwise comparison, and the usual limit for its consistency ratio. (1 mark)
d) Name one constraint layer that should be applied as a Boolean mask rather than as a weighted criterion. (1 mark)""",
 [("a) The layers have different units and ranges (degrees, metres, classes), so they must be put on one common suitability scale to be added (1 mark)", 1),
  (f"b) X = {sc['X']:.1f}; Y = {sc['Y']:.1f}; Z = {sc['Z']:.1f}; best is site {best} (2 marks)", 2),
  ("c) Analytic Hierarchy Process (AHP); consistency ratio should be below 0.10 (1 mark)", 1),
  ("d) For example a river buffer, a protected area, a school or a cultural site buffer: excluded absolutely (1 mark)", 1)],
 f"a) Slope is in degrees, distance in metres and land cover in classes. They cannot be added until each is converted to a common scale of suitability (here 1 to 9), so that a higher value always means a better site.\nb) Score = 0.5 x slope score + 0.3 x road score + 0.2 x land-cover score. Site X: 0.5 x 8 + 0.3 x 5 + 0.2 x 3 = {sc['X']:.1f}. Site Y: 0.5 x 6 + 0.3 x 9 + 0.2 x 7 = {sc['Y']:.1f}. Site Z: 0.5 x 9 + 0.3 x 4 + 0.2 x 8 = {sc['Z']:.1f}. The highest score belongs to site {best}.\nc) The Analytic Hierarchy Process (AHP) derives weights from pairwise comparisons made by experts; the judgements are accepted when the consistency ratio is below 0.10.\nd) Constraints such as a buffer around rivers and springs, a protected area or a settlement/school buffer are applied as a Boolean (0/1) mask so that such places are excluded whatever their score.")
# ---------- SA 12 resampling
a_, b_, c_, d_ = 10.0, 14.0, 22.0, 30.0; fx, fy = 0.25, 0.5
top = a_*(1-fx)+b_*fx; bot = c_*(1-fx)+d_*fx; bil = top*(1-fy)+bot*fy
sa(12, f"""Resampling is needed when a raster is transformed to a new grid.
a) Which resampling method would you choose for (i) a land-cover raster and (ii) a continuous elevation raster? Give one reason each. (2 marks)
b) Four neighbouring cell centres have values {a_:.0f} (top left), {b_:.0f} (top right), {c_:.0f} (bottom left) and {d_:.0f} (bottom right). Use bilinear interpolation to find the value at a point that is {fx} of the cell width from the left cells and {fy} of the cell height below the top cells. (2 marks)
c) What is the purpose of raster pyramids (overviews)? (1 mark)""",
 [("a) (i) Nearest neighbour, because it keeps the original class codes and does not invent new values; (ii) bilinear or cubic convolution, because they give smooth continuous values (2 marks)", 2),
  (f"b) Top row = {a_:.0f}(1 - {fx}) + {b_:.0f} x {fx} = {top:.1f}; bottom row = {c_:.0f} x {1-fx} + {d_:.0f} x {fx} = {bot:.1f}; value = {top:.1f} x {1-fy} + {bot:.1f} x {fy} = {bil:.2f} (2 marks)", 2),
  ("c) Pyramids are reduced-resolution copies of the raster that let it display quickly at small scales without reading all cells (1 mark)", 1)],
 f"a) For a land-cover raster the cell values are class codes, so nearest neighbour is chosen: it only copies existing values and does not create meaningless averages such as a class between forest and water. For elevation, which is continuous, bilinear interpolation or cubic convolution is preferred because they produce smoother surfaces; nearest neighbour would give a stepped surface.\nb) Interpolate along x first. Top row: {a_:.0f} x {1-fx} + {b_:.0f} x {fx} = {top:.1f}. Bottom row: {c_:.0f} x {1-fx} + {d_:.0f} x {fx} = {bot:.1f}. Then along y: {top:.1f} x {1-fy} + {bot:.1f} x {fy} = {bil:.2f}.\nc) Pyramids (overviews) are stored copies of the raster at lower resolutions. The GIS reads the copy that matches the display scale, so large images and DEMs draw quickly when zoomed out, without changing the original data.")
# ---------- SA 13 watershed / D8
dem = [[52, 50, 47], [51, 48, 44], [49, 46, 45]]; cs2 = 30
nb = {1:(0,1),2:(1,1),4:(1,0),8:(1,-1),16:(0,-1),32:(-1,-1),64:(-1,0),128:(-1,1)}
names8 = {1:"east",2:"south-east",4:"south",8:"south-west",16:"west",32:"north-west",64:"north",128:"north-east"}
cen = dem[1][1]; drops = {}
for code,(dr,dc) in nb.items():
    dist = cs2*(math.sqrt(2) if dr and dc else 1)
    drops[code] = (cen-dem[1+dr][1+dc])/dist
code = max(drops, key=drops.get)
sa(13, f"""Answer the following on watershed delineation.
a) List, in order, the main GIS steps used to delineate the watershed of a river gauge from a DEM. (3 marks)
b) For the centre cell (48 m) of this DEM window with 30 m cells (north at the top) {dem}, find its D8 flow direction (use the steepest descent; remember that diagonal neighbours are further away) and give the Esri code (east = 1, south-east = 2, south = 4, south-west = 8, west = 16, north-west = 32, north = 64, north-east = 128). (2 marks)""",
 [("a) Fill sinks; compute flow direction (D8); compute flow accumulation; define streams by an accumulation threshold; snap the gauge location (pour point) to the highest accumulation cell; delineate the watershed upstream of the pour point (3 marks)", 3),
  (f"b) Drops (m/m): " + ", ".join(f"{names8[k]} {v:.4f}" for k, v in drops.items() if v > 0) + f"; steepest is {names8[code]}, code {code} (2 marks)", 2)],
 f"a) First fill the sinks (small pits) in the DEM so that water can flow out of every cell. Then compute the flow direction raster (D8: each cell drains to the steepest of its eight neighbours) and the flow accumulation raster (the number of cells draining through each cell). A stream network is extracted by choosing a threshold of accumulation. The gauge point is snapped to the nearest high-accumulation cell (pour point) so that it lies exactly on the stream, and the watershed tool then marks all cells that drain to that pour point.\nb) The slope to each neighbour is the drop divided by the distance (30 m for side neighbours, 30 x 1.414 = {30*math.sqrt(2):.1f} m for diagonal ones). Positive drops from the centre cell (48 m): " + ", ".join(f"{names8[k]} {v:.4f}" for k, v in drops.items() if v > 0) + f". The steepest descent is to the {names8[code]}, so the D8 flow direction is {code}.")
# ---------- SA 14 UTM zone
def zone(l): return int((l+180)//6)+1
lt = {"Thimphu": 89.64, "Mongar": 91.24}
sa(14, f"""Answer the following on UTM and national grids.
a) A UTM zone is 6 degrees wide and zone 1 starts at 180 degrees west. Write the formula for the zone number and find the zone and the central meridian for Thimphu (about {lt['Thimphu']} E) and Mongar (about {lt['Mongar']} E). (3 marks)
b) State the scale factor on the central meridian of UTM and why it is not 1. (1 mark)
c) Why does a national mapping agency often define its own national grid instead of using UTM zones for the whole country? (1 mark)""",
 [(f"a) Zone = integer part of (longitude + 180)/6 + 1; Thimphu zone {zone(lt['Thimphu'])} (84 to 90 E) with central meridian 87 E; Mongar zone {zone(lt['Mongar'])} (90 to 96 E) with central meridian 93 E (3 marks)", 3),
  ("b) 0.9996; the cylinder cuts the globe so distortion is spread across the zone (centre slightly reduced, edges slightly enlarged) (1 mark)", 1),
  ("c) Bhutan lies in two zones; a single national grid avoids a zone boundary, gives one coordinate set for cadastre and engineering and can be tuned to the country (1 mark)", 1)],
 f"a) Zone number = integer part of [(longitude + 180)/6] + 1. For Thimphu: (89.64 + 180)/6 = {(89.64+180)/6:.2f}, so the zone is {zone(89.64)} (84 E to 90 E), whose central meridian is 87 E (WGS 84 / UTM zone 45N is EPSG:32645). For Mongar: (91.24 + 180)/6 = {(91.24+180)/6:.2f}, so the zone is {zone(91.24)} (90 E to 96 E), with central meridian 93 E.\nb) The scale factor at the central meridian is 0.9996 (not exactly 1). The projection cylinder is made slightly smaller than the Earth so it cuts the surface along two lines; the scale is a little too small at the centre and a little too large at the zone edge, keeping the distortion in the whole zone within about 1 part in 1000.\nc) Bhutan is cut by the 90 E zone boundary, so using UTM would mean two coordinate systems for one country and difficulties for parcels, roads or rivers that cross it. A single national grid defined by the national mapping authority gives one consistent system for the whole country for cadastral and engineering work.", [S_UTM])
# ---------- SA 15 kernel density
sa(15, """Road accidents in a district are recorded as GPS points. The road safety officer wants to find where the accidents cluster.
a) Explain how kernel density estimation turns the points into a surface, and the effect of a small and a large search radius (bandwidth). (3 marks)
b) How does hot spot analysis (Getis-Ord Gi*) differ from kernel density? (1 mark)
c) Why should the accident count be compared with traffic volume or road length before action is taken? (1 mark)""",
 [("a) A smooth curved surface (kernel) is placed over each point within the bandwidth and the surfaces are summed to give density per unit area; small bandwidth gives many small peaks, large bandwidth gives a smooth surface that hides local clusters (3 marks)", 3),
  ("b) Gi* tests statistically whether high or low values cluster (z score and p value) rather than only drawing density (1 mark)", 1),
  ("c) A busy road has more accidents simply because more vehicles use it; rates per vehicle or per kilometre show real risk (1 mark)", 1)],
 "a) Kernel density estimation places a smooth bump (kernel) at each accident point; the height of the bump is greatest at the point and falls to zero at the search radius. The bumps from all points are added in every cell of the output raster, giving the number of accidents per unit area. A small bandwidth produces many narrow peaks and may only show single events; a large bandwidth blurs the pattern into a few broad, smooth zones and can hide small dangerous locations. The bandwidth should relate to the scale of the problem, for example the length of a road section.\nb) Kernel density only describes and maps the concentration. The Getis-Ord Gi* hot spot analysis compares each feature and its neighbours with the overall pattern and gives a z-score and p-value, so it says whether the clustering is statistically significant.\nc) Accidents are naturally more on roads with heavy traffic. Dividing by traffic volume or road length gives a rate and so identifies places that are truly dangerous, instead of just busy.")
# ---------- SA 16 generalisation
sa(16, """A 1:10,000 base map is to be reduced for use as a 1:100,000 map.
a) Name and explain four generalisation operations that the cartographer or GIS software will apply. (4 marks)
b) Name one algorithm used to simplify lines. (1 mark)""",
 [("a) Selection (keep important features, drop minor ones); simplification (remove small bends and vertices); aggregation/merging (combine nearby buildings into a built-up area); displacement (move features apart to avoid overlap); also smoothing, exaggeration, reclassification (any four, 1 mark each)", 4),
  ("b) Douglas-Peucker (or Visvalingam-Whyatt) (1 mark)", 1)],
 "a) When the scale is reduced ten times, the map area is a hundred times smaller on paper, so details must be generalised. Selection chooses the features that are important for the purpose and leaves out minor ones, for example footpaths or small streams. Simplification removes unnecessary vertices and small bends from lines and polygons so that the shape stays recognisable. Aggregation (merging) combines features that are close together, for instance separate houses into one built-up block. Displacement moves features slightly apart so that symbols such as a road and a river do not overlap. Smoothing and exaggeration (making a small but important feature larger) are other operations.\nb) The Douglas-Peucker algorithm keeps the vertices that are further than a tolerance from a straight line between the end points and drops the rest; Visvalingam-Whyatt removes the points that form the smallest triangles.")
# ================= CASE 1 landslide
cls = [("Low", 120, 4), ("Moderate", 60, 11), ("High", 20, 25)]
tot_a = sum(a for _, a, _ in cls); tot_l = sum(l for *_, l in cls)
fr = {n: (l/tot_l)/(a/tot_a) for n, a, l in cls}
cs("""CASE: Landslide susceptibility along a national highway
A 40 km section of a national highway in the mid-hills is cut every monsoon by landslides, and the Department of Roads wants a landslide susceptibility map of the 200 square kilometre corridor to plan slope protection works. The Department has a field inventory of past landslides (GPS points), a 30 m DEM, a 1:50,000 geology map, a land cover map and daily rainfall records from three gauges. You are the GIS analyst in the project team.""",
[("Name the input layers you would prepare for the model, with the source of each, and describe the steps to make them ready for analysis (projection, resolution, alignment). (15 marks)", 15,
  [("Layers: slope, aspect, curvature (from DEM), geology/lithology, land cover, distance to roads, distance to streams, rainfall; landslide inventory points as the response (5 marks)", 5),
   ("Sources: DEM derivatives; geology map digitised/rasterised; land cover from classified satellite imagery; roads and streams from topographic data; rainfall interpolated from gauges (3 marks)", 3),
   ("Preparation: one projected coordinate system, same extent, same cell size (e.g. 30 m), snapped alignment, clean attributes and fill DEM sinks (4 marks)", 4),
   ("Reclassify/standardise continuous layers into classes or common scale; split inventory into training (about 70 percent) and validation parts (3 marks)", 3)],
  "The causes of landslides in the corridor are slope steepness, the rock and soil, water and human disturbance, so the layers should represent them. From the 30 m DEM we derive slope, aspect and curvature. The geology map is digitised or converted to a raster of lithology classes. Land cover comes from a classified recent satellite image. Distance to roads and distance to streams are made with Euclidean distance from the topographic layers, because road cuts and undercutting by streams trigger slides. Rainfall from the three gauges is interpolated (for example with IDW or a rainfall-elevation relation). The inventory points are the dependent data.\nTo make the layers comparable, all are transformed to one projected coordinate system, clipped to the corridor, resampled to the same 30 m cell size and snapped so that cells coincide. Sinks in the DEM are filled before deriving terrain variables. Continuous layers are reclassified into suitable classes (for example natural breaks) or standardised, and the inventory is divided randomly into about 70 percent training points to build the model and 30 percent kept aside to test it."),
 ("Explain how you would build the susceptibility model using the frequency ratio or weighted overlay method, and how you would validate the result. (20 marks)", 20,
  [("Method: for frequency ratio, for each class of each factor divide the share of landslide cells in the class by the share of area of the class; higher than 1 means more landslides than expected (6 marks)", 6),
   ("Combine: sum (or weight) the ratio rasters to get a susceptibility index and divide it into classes such as low, moderate, high (5 marks)", 5),
   ("Alternative: weighted overlay with expert weights (AHP) when the inventory is poor (2 marks)", 2),
   ("Validation: success/prediction rate curves and AUC with the held-back landslides, overlay of new events, field checks (5 marks)", 5),
   ("Limits: inventory incomplete, rainfall trigger not included, resolution of 30 m, update after major rainfall (2 marks)", 2)],
  "In the frequency ratio method every factor is split into classes (for example slope 0-15, 15-30, over 30 degrees). For each class, the share of landslide cells that fall in the class is divided by the share of the study area that the class occupies. A ratio above 1 means that the class has more landslides than would be expected by chance; below 1 means fewer. The ratio rasters of all factors are added (a relative weight can be given to the factors) to give a susceptibility index for every cell, which is then divided into low, moderate, high and very high susceptibility classes, for instance with natural breaks. Where the inventory is poor, a weighted overlay with expert weights from the AHP can be used instead.\nValidation is done with the 30 percent of landslides that were not used to build the model. The ranked susceptibility index is compared with the cumulative share of the validation landslides, a success or prediction rate curve is drawn and the area under the curve (AUC) is calculated; an AUC well above 0.5 (for example above 0.7) shows useful skill. New landslides after the next monsoon and field checks of the map are used as further tests. The limits should be stated: the inventory is incomplete, the rainfall that triggers slides is not in a static map, and 30 m cells cannot show small road-cut failures; the map should be updated as new events are added."),
 (f"The map was summarised as follows: low class {cls[0][1]} sq km with {cls[0][2]} landslides, moderate {cls[1][1]} sq km with {cls[1][2]}, high {cls[2][1]} sq km with {cls[2][2]}. Calculate the frequency ratio of each class, say whether the classes are in a sensible order, and recommend where the Department should first spend its slope-protection budget. (15 marks)", 15,
  [(f"Total area {tot_a} sq km, total landslides {tot_l}; shares: area " + ", ".join(f"{n} {a/tot_a:.3f}" for n, a, _ in cls) + "; landslides " + ", ".join(f"{n} {l/tot_l:.3f}" for n, _, l in cls) + " (4 marks)", 4),
   ("Frequency ratio = landslide share / area share: " + ", ".join(f"{n} {fr[n]:.2f}" for n, *_ in cls) + " (4 marks)", 4),
   ("The ratio rises from low to high (below 1, near 1, well above 1), so the classes are in the right order and the model separates risk (3 marks)", 3),
   ("Recommendation: start with the high class stretches that touch the highway (about 10 percent of the area holds 62 percent of the slides), then moderate; combine with road exposure and traffic (4 marks)", 4)],
  f"The corridor is {tot_a} sq km with {tot_l} recorded landslides. The area shares are " + ", ".join(f"{n} {a/tot_a:.3f}" for n, a, _ in cls) + " and the landslide shares " + ", ".join(f"{n} {l/tot_l:.3f}" for n, _, l in cls) + ". Dividing the landslide share by the area share gives the frequency ratios: " + ", ".join(f"{n} = {fr[n]:.2f}" for n, *_ in cls) + ". The values increase from below 1 for the low class to well above 1 for the high class, which is the logical order and shows that the model separates the safe from the dangerous ground: the high class is only 10 percent of the area but holds about " + f"{cls[2][2]/tot_l*100:.0f}" + " percent of the landslides.\nTherefore the budget should first go to the stretches where the high-susceptibility class meets the highway or the settlements below it, then to the moderate class. The decision should also consider exposure (traffic volume, alternative routes, houses downslope) and cost, and the map should be checked in the field before design work starts.")])
# ================= CASE 2 GLOF
cs("""CASE: Glacial lake outburst flood risk in a northern valley
The river valley below a group of high-altitude glacial lakes carries a hydropower project, a highway bridge and several villages. The Department of Hydro-met Services and the Department of Disaster Management ask the GIS unit to assess the outburst flood risk and support early warning. Optical satellite images, radar images and a 30 m DEM are available, and no recent field survey exists because the lakes are hard to reach.""",
[("Describe how you would map the glacial lakes and monitor changes in their area using satellite images. Name the indices or methods used and the problems of the region. (10 marks)", 10,
  [("Optical images (Landsat/Sentinel-2): water index such as NDWI = (Green - NIR)/(Green + NIR) with a threshold, then clean by manual editing (3 marks)", 3),
   ("Radar (SAR) images: water is dark, works through cloud and at night; combined with optical for reliability (2 marks)", 2),
   ("Time series: map lakes at regular dates, compute area per date and growth rate; compare with snow, shadow and ice that look like water (3 marks)", 3),
   ("Problems: cloud, steep terrain shadows, floating ice, debris-covered ice, georeferencing errors in mountains (2 marks)", 2)],
  "Lakes are mapped from optical images by calculating a water index such as the McFeeters NDWI = (Green - NIR)/(Green + NIR), because water absorbs near-infrared light, and applying a threshold. The result is cleaned manually, because mountain shadows, snow and some ice give similar values. Radar (SAR) images are used with the optical data because water is dark in radar, the images are not stopped by cloud and the monsoon, and the same orbit gives repeated views. The lakes are mapped at regular dates (for example every year in the same season) and their areas are compared to measure growth, with the growth rate (change in area per year) used to rank the lakes. The problems are cloud and snow cover, terrain shadow, ice floating or covered with debris, and misregistration between images in steep terrain, which are handled with careful co-registration and visual checking.", [S_NDVI]),
 ("Explain how you would assess the flood hazard and the exposed elements below the lakes using a DEM and spatial analysis. (20 marks)", 20,
  [("Lake and dam data: lake area, moraine dam shape and steepness from DEM/images, surrounding unstable slopes and ice avalanche sources (4 marks)", 4),
   ("Flood path: flow direction/accumulation from the DEM to find the channel; hydraulic model (such as a 1D or 2D routing tool) with assumed breach hydrograph to estimate depth, extent and arrival time (6 marks)", 6),
   ("Exposure: overlay the flood extent with settlements, houses, bridges, roads, hydropower works and farmland to count what is at risk (4 marks)", 4),
   ("Scenarios: more than one (small/large breach), a hazard map with classes; limitations of a 30 m DEM (3 marks)", 3),
   ("Field validation with drone or GNSS surveys of channel sections (3 marks)", 3)],
  "The first step is to describe the source: the lake area, the shape and steepness of the moraine dam and any slopes or hanging glaciers that could drop ice or rock into the lake, all taken from the DEM and the images. The flood path is then found from the DEM with flow direction and flow accumulation tools. A hydraulic or flood routing model is run along the channel for assumed breach scenarios, giving the peak discharge, flood depth, extent and the arrival time at each point downstream. The flood extent of each scenario is overlaid with layers of houses, villages, bridges, roads, the powerhouse and farmland, so that the number of people and the value of assets at risk can be counted for each hazard class. Several scenarios (a small, a medium and a large breach) are used because the real size is unknown. A 30 m DEM cannot show narrow gorges and small terraces well, so key cross-sections should be checked with a drone or GNSS survey and the results presented with their limits."),
 ("Describe how GIS can support an early warning and evacuation plan for the villages, including data, products and communication. (20 marks)", 20,
  [("Arrival-time zones from the model; evacuation routes and safe assembly points on high ground (network analysis from each village to the nearest safe point) (6 marks)", 6),
   ("Population and vulnerable people (children, elderly, disabled) mapped by household; capacity of shelters (4 marks)", 4),
   ("Monitoring and alert chain: lake level/camera/sensor data shown in a web dashboard, threshold alerts, siren and mobile messages (5 marks)", 5),
   ("Community maps and drills, local language maps and updating after exercises (3 marks)", 3),
   ("Maintenance of equipment and data, agencies' roles (2 marks)", 2)],
  "The flood model gives the time that the flood needs to reach each village. This is turned into zones of warning time, which decide how fast people must move. For every village, a network analysis finds the best evacuation route to a safe assembly point on high ground that is outside all hazard scenarios; roads that would be cut by the flood are treated as barriers. Households are mapped with the number of people and those needing help, and the capacity of the shelters is compared with the numbers.\nFor early warning, water level sensors, cameras and satellite monitoring of the lakes are shown in a web map dashboard that the Hydro-met and disaster management staff see; thresholds trigger alerts that are sent by siren, radio and mobile messages. Maps in the local language are made with the community, drills are held, the routes are tested and the maps updated after each exercise. Sensors and data need regular maintenance, and the roles of the agencies must be clear.")])
# ================= CASE 3 forest fire
pre = (0.40, 0.18); post = (0.20, 0.25)
def nbr(n, s): return (n-s)/(n+s)
n1, n2 = nbr(*pre), nbr(*post); dn = n1-n2
cs("""CASE: Forest fire risk and burnt-area assessment
Every dry season, forest fires burn pine and broadleaf forest in several Dzongkhags. The Department of Forests and Park Services wants to prepare a fire-risk map before the season and to measure the burnt area afterwards. The Constitution requires the country to keep at least 60 percent of its land under forest cover for all time, so quick, reliable fire information is important. You are asked to design the GIS work.""",
[("Identify the factors that decide fire risk and explain how you would combine them in a GIS to prepare the fire-risk map. (20 marks)", 20,
  [("Factors: forest type/fuel (pine, dry grass), slope, aspect (south facing dries faster), elevation, distance to roads and settlements, past fire locations, dryness (rainfall, temperature) (6 marks)", 6),
   ("Preparation: reclassify each factor to a risk scale (for example 1 to 5) in a common grid (4 marks)", 4),
   ("Weights by experts (AHP) or from past fires; weighted overlay to get a risk index; classify into low to very high (5 marks)", 5),
   ("Validation with past fire points, adjustment, updates when the weather changes (3 marks)", 3),
   ("Output: map for each Dzongkha and range office, with high-risk areas for fire lines and patrols (2 marks)", 2)],
  "Fire risk depends on how easily the fuel burns, how fast a fire spreads, and the chance of ignition. The factors are therefore forest type and fuel load (chir pine litter and dry grass burn more easily than moist broadleaf forest), slope (fire climbs steep slopes faster), aspect (south-facing slopes are drier), elevation, distance to roads and settlements (where people start fires), the locations of past fires and dryness from rainfall and temperature data. Each layer is prepared on the same grid and reclassified to a common risk scale, for example 1 (low) to 5 (very high). Weights are decided by forest experts (for example with the AHP) or from the relation to past fires, and a weighted overlay gives a risk index that is divided into low, moderate, high and very high classes. The map is tested against fires of earlier years: most should lie in the high classes. The final map for each Dzongkhag and range shows where fire lines, patrols and awareness should be concentrated, and it is updated each season with the latest weather and land cover."),
 ("Explain how satellite data can be used to detect active fires and to support the response during the season. (15 marks)", 15,
  [("Thermal sensors on satellites detect hot spots and give coordinates, time and a confidence value several times a day (5 marks)", 5),
   ("Daily hot spots are downloaded, overlaid with forest, roads, villages and the risk map to alert the nearest range office (5 marks)", 5),
   ("Fire spread monitoring with wind, slope, new images; priority and access routes by network analysis (3 marks)", 3),
   ("Limitations: coarse pixels (a hot spot is not the exact fire size), cloud and smoke, false alarms such as industrial heat, overpass times (2 marks)", 2)],
  "Several Earth observation satellites carry thermal-infrared sensors that detect pixels which are much hotter than their surroundings. Fire detection products give the latitude, longitude, time of the observation and a confidence level for each hot spot, and are updated several times a day. The GIS section downloads these points daily, overlays them with the forest type, roads, villages and the risk map and sends the location to the range office or the nearest fire crew by mobile message or a web map. Network analysis finds the quickest access route, and wind and slope information shows the likely spread. The pixels are coarse (hundreds of metres), so a hot spot shows that a fire exists but not its exact edge; cloud and smoke can hide fires, and there can be false detections from other heat sources, so the field staff confirm important alerts."),
 (f"After a fire, the near-infrared and shortwave-infrared reflectance of a burnt stand were {pre[0]} and {pre[1]} before and {post[0]} and {post[1]} after the fire. Calculate the Normalised Burn Ratio, NBR = (NIR - SWIR)/(NIR + SWIR), before and after and the difference dNBR = NBR(pre) - NBR(post). Explain what the result means, and how the burnt area would be mapped and used. (15 marks)", 15,
  [(f"NBR before = ({pre[0]} - {pre[1]})/({pre[0]} + {pre[1]}) = {n1:.3f} (3 marks)", 3),
   (f"NBR after = ({post[0]} - {post[1]})/({post[0]} + {post[1]}) = {n2:.3f}; dNBR = {dn:.3f} (4 marks)", 4),
   ("Meaning: healthy vegetation has high NIR and low SWIR so NBR is positive; burnt ground loses NIR and gains SWIR, so NBR falls; a large positive dNBR shows high burn severity (3 marks)", 3),
   ("Map: apply thresholds to dNBR to give severity classes, convert to polygons, compute area per forest type (3 marks)", 3),
   ("Use: report loss, plan regeneration/restoration, compare with the 60 percent forest target (2 marks)", 2)],
  f"Before the fire NBR = ({pre[0]} - {pre[1]})/({pre[0]} + {pre[1]}) = {n1:.3f}. After the fire NBR = ({post[0]} - {post[1]})/({post[0]} + {post[1]}) = {n2:.3f}. The difference is dNBR = {n1:.3f} - ({n2:.3f}) = {dn:.3f}.\nHealthy vegetation reflects strongly in the near infrared and weakly in the shortwave infrared, so NBR is clearly positive. Burning destroys leaf structure, so NIR falls and SWIR rises (dry, ash-covered ground), making NBR smaller or negative. A large positive dNBR therefore means a severe burn; the value here shows a high severity. To map the burnt area, dNBR is calculated for the whole scene from cloud-free images before and after the fire, thresholds are used to divide it into unburnt, low, moderate and high severity, and the result is converted into polygons, checked with field points and the area of each forest type is totalled. The area figures support the loss report, the restoration or regeneration plan and the national reporting of forest cover (the Constitution requires at least 60 percent forest cover).", [S_CONST])])
# ================= CASE 4 transmission line
CG = [[2, 3, 9, 9], [4, 9, 2, 3], [3, 2, 2, 9], [9, 4, 3, 2]]
def lcp(g):
    n = len(g); dist = {(0,0): g[0][0]}; prev = {}; pq = [(g[0][0], (0,0))]
    while pq:
        d,(r,c) = heapq.heappop(pq)
        if d > dist[(r,c)]: continue
        for dr,dc in ((1,0),(-1,0),(0,1),(0,-1)):
            rr,cc = r+dr,c+dc
            if 0<=rr<n and 0<=cc<n and d+g[rr][cc] < dist.get((rr,cc),1e9):
                dist[(rr,cc)] = d+g[rr][cc]; prev[(rr,cc)] = (r,c); heapq.heappush(pq,(d+g[rr][cc],(rr,cc)))
    p=[(n-1,n-1)]
    while p[-1]!=(0,0): p.append(prev[p[-1]])
    return dist[(n-1,n-1)], p[::-1]
lc, lpath = lcp(CG)
cs("""CASE: Routing a 66 kV transmission line to a remote gewog
A new 66 kV transmission line must connect a substation in a valley to a remote gewog about 30 km away. The route crosses forest, steep slopes, rivers, farmland and a protected area boundary. The power utility asks the GIS team to find the best route and show the alternatives to the Gewog and the environment agency.""",
[("List the criteria and constraints you would use to build the cost surface, and explain how each is converted into a raster cost. (10 marks)", 10,
  [("Cost criteria: slope, land cover (forest clearing is costly, farmland has compensation), distance to existing roads (access), river and stream crossings, geology/landslide zones, visual impact near villages and temples (4 marks)", 4),
   ("Constraints (impassable): protected area core, religious sites, steep cliffs; coded as no-data or very high cost (2 marks)", 2),
   ("Convert each to a scale (1 low cost to 9 high cost), give weights and add the weighted rasters to a total cost surface of one cell size (4 marks)", 4)],
  "The cost surface is a raster in which each cell holds the relative cost of building the line through that cell. The criteria that raise cost are steep slopes (difficult tower foundations and access), forest cover (clearing and environmental damage), high farmland value (compensation), distance from existing roads (new access roads), river crossings, unstable or landslide-prone ground and closeness to villages and heritage sites (visual impact). Places that must be avoided, such as the core zone of a protected area, religious sites and cliffs, are given no-data or a very high cost. Each layer is reclassified to the same scale, for example 1 (cheapest) to 9 (most costly), the layers are given weights according to their importance (for example by AHP) and combined by a weighted sum into one total cost raster with a common cell size, for example 30 m."),
 (f"Explain how you would find the least-cost route and compare alternatives. Also, a 4 x 4 section of the cost raster has cell costs {CG}; moving only up, down, left or right from the top left to the bottom right cell, with the cost of every cell entered (including the first) added, find the least accumulated cost and one route that gives it. (20 marks)", 20,
  [("Method: cost distance from the substation (accumulated cost surface) and cost backlink; the least-cost path tool traces the path from the destination (4 marks)", 4),
   ("Alternatives: change weights (environment first, cost first), run several scenarios, and compare length, total cost, forest cleared, river crossings, houses affected (4 marks)", 4),
   (f"Calculation: accumulated cost to the corner = {lc} (4 marks)", 4),
   (f"One least-cost route (row, column from 0): {lpath} (4 marks)", 4),
   ("Smooth the raster path into straight sections with few angle towers; check against a 3D view (4 marks)", 4)],
  f"The GIS first creates an accumulated cost surface (cost distance) that gives, for every cell, the least total cost of reaching it from the substation, and a backlink raster that records the direction of the cheapest step. The least-cost path tool then follows the backlinks from the gewog end back to the substation. The analysis is repeated for different weight sets (for example one that stresses the environment and one that stresses cost) to create alternative routes, and these are compared in a table of length, total cost, forest area cleared, number of river crossings and houses affected.\nFor the small grid, the cost of every cell entered is added. The least accumulated cost from the top-left to the bottom-right corner is {lc}, and one route is {lpath} (row, column starting at 0), for instance following the cheap cells in the low-cost pocket in the middle of the grid rather than the cost-9 cells. The raster path is zig-zag, so it is generalised into straight sections between a few angle towers and checked in a 3D view and in the field.")
 ,
 ("Describe how the preferred route would be checked and finalised before construction, including field work, consultation and the final map products. (20 marks)", 20,
  [("Desk checks: overlay the line with parcels, forest, protected areas, heritage, landslide maps to list affected landowners and sensitive sites (5 marks)", 5),
   ("Field verification with GNSS and drone: tower positions, steep or unstable spots, river crossing sites; change the route where the field shows a problem (5 marks)", 5),
   ("Consultation with Gewog, landowners and agencies; the environmental impact assessment and clearance process (5 marks)", 5),
   ("Final products: tower coordinates in the national coordinate system, profile along the line, parcel list for compensation, map for contractors, data kept in the geodatabase for asset management (5 marks)", 5)],
  "The GIS overlay of the chosen line with the cadastral parcels, forest types, protected areas, heritage sites and landslide maps gives a list of the affected landowners and the sensitive places to be avoided. The route is then walked or flown: the tower positions are staked out with GNSS, a drone gives imagery and a terrain model of difficult sections, and unstable ground or river banks are checked. Where the field shows a problem, the route is adjusted and the analysis repeated. The Gewog, the landowners and the agencies are consulted so that local knowledge and objections are known early, and the environmental clearance process is followed. The final products are the coordinates of each tower in the national coordinate system, a longitudinal profile along the line, the parcel list used for compensation, a clear map set for the contractors and a geodatabase layer that the utility keeps for asset management and maintenance.")])
# ================= CASE 5 cadastral digitisation
cs("""CASE: Digitising the cadastral records of a Dzongkhag
A Dzongkhag still keeps its land parcels on old paper cadastral sheets at 1:2,000 and on registers of landholding certificates (Lag Thram). The National Land Commission Secretariat plans to convert them into a digital cadastral database that can be used for land transactions, planning and disaster response. You lead the GIS team for the Dzongkhag.""",
[("Describe the workflow from the paper sheets to a clean digital parcel layer, and the quality checks at each step. (15 marks)", 15,
  [("Scan the sheets at suitable resolution; georeference with ground control points (corners, survey stations) and report RMS error (4 marks)", 4),
   ("Digitise parcel boundaries as polygons (heads-up on scanned image or on ortho-image); snap shared boundaries; assign parcel IDs (4 marks)", 4),
   ("Edge-match adjoining sheets; fix gaps and overlaps; compare areas with the register area (4 marks)", 4),
   ("Independent check by a second person on a sample; log errors and correct (3 marks)", 3)],
  "The sheets are scanned at a resolution that keeps the thin boundary lines clear (for example 300 dpi or more) and are georeferenced to the national coordinate system using control points such as sheet corners and survey stations; the RMS error is recorded and must be within the accepted tolerance. The parcel boundaries are digitised as polygons on the scanned sheet or on a recent orthophoto, snapping shared boundaries to the same vertices so that no gaps or overlaps occur. Each parcel gets a unique identifier. Neighbouring sheets are edge-matched and the digitised area of each parcel is compared with the area written in the register so that large differences are investigated. A second operator checks a sample of each sheet, the errors are logged and corrected, and the percentage of errors is reported."),
 ("Design the data model and the topology rules for the parcel database and explain how the parcel layer will be linked to the land records. (20 marks)", 20,
  [("Feature classes: parcels (polygon), boundary points/corners, roads, rivers, administrative boundaries (gewog, village) in one feature dataset with one coordinate system (4 marks)", 4),
   ("Attributes: unique parcel ID, Thram number, land use/category, area, owner ID link, status, date; domains for categories (4 marks)", 4),
   ("Topology rules: parcels must not overlap; must not have gaps within the village boundary; must be covered by the gewog boundary; boundaries must not have dangles (4 marks)", 4),
   ("Linking: keep the owner and Thram details in a separate table linked by the parcel ID (relationship class); do not repeat names in the map layer (4 marks)", 4),
   ("Security and updates: user rights, edit versions, history of changes, backup (4 marks)", 4)],
  "The parcels are held in a geodatabase feature dataset with one coordinate system, together with the village and gewog boundaries, roads and rivers, so that topology can be built between them. The parcel table has a unique parcel ID, the Thram number, the land category, the area, status and date fields; attribute domains restrict the categories to valid values. The topology rules are: parcels must not overlap, there must be no gaps inside a village boundary, parcels must lie inside the gewog polygon and boundary lines must not have dangles. Violations are shown as error features and corrected.\nThe owner and Thram details are stored in a separate table related to the parcel layer by the parcel ID, so that a name or a transfer is edited once. The Land Act of Bhutan 2007 provides that a copy of the cadastral map of the holding is attached to the landholding certificate, so the parcel layer must be accurate enough to print this extract. Access is controlled by user rights, edits are made in versions and approved, a history of changes is kept, and the database is backed up regularly.", [S_LAND]),
 ("Explain how the digital cadastre can be used for land-use planning and disaster response, and what must be done to keep it up to date. (15 marks)", 15,
  [("Planning: overlay parcels with zoning, slope, forest and protected-area layers to see legal use and conflicts; print certified extracts (5 marks)", 5),
   ("Disaster response: overlay a flood or landslide hazard zone to count the affected parcels and owners; support for compensation (4 marks)", 4),
   ("Updating: record every transfer, subdivision and merger as an edit with the survey record; field survey with GNSS or total station; regular check (4 marks)", 4),
   ("Public access with privacy protection (2 marks)", 2)],
  "With the digital cadastre, planners can overlay the parcels with the zoning plan, slope, forests and protected areas to see which land may legally be used for which purpose and where there is a conflict, and certified extracts can be printed quickly. After a flood or landslide, the hazard footprint is overlaid with the parcels to count how many parcels and owners are affected, which helps relief and compensation. To keep the database current, every transfer, subdivision or merger is entered as an edit that refers to the survey record, new boundaries are measured with GNSS or a total station, and the work is checked regularly. A public web viewer can show the parcel boundaries and basic data, while owner details are protected.")])
# ================= CASE 6 HWC
bands = [("0-200 m", 1.2, 46), ("200-500 m", 2.8, 30), (">500 m", 6.0, 12)]
dens = {b: n/a for b, a, n in bands}
cs("""CASE: Mapping crop damage by wild boar and other wildlife
Farmers in a gewog report increasing crop damage by wild boar and monkeys. The Dzongkhag agriculture sector and the Park office want to understand where the damage happens and what can be done. Households have been surveyed and the locations of damaged fields were recorded with a mobile app over two seasons. Land cover and a DEM are available.""",
[("Describe the data you would collect and how you would organise it in a GIS so that the damage records are reliable. (15 marks)", 15,
  [("Fields recorded: location (GPS), date, crop, animal, area damaged, loss estimate, protection used; photo (4 marks)", 4),
   ("Layers: field/parcel boundaries, forest edge, rivers, roads, houses, crop type map, elevation (4 marks)", 4),
   ("Quality: pick lists, mandatory fields, accuracy limit of GPS, duplicate check, verification visits (4 marks)", 4),
   ("Metadata, consent and privacy of farmers (3 marks)", 3)],
  "Each damage record should have its GPS location, date, crop type, animal reported, damaged area, estimated loss and the protection measure used (such as fence, guard or none), with a photograph. The GIS also needs reference layers: field boundaries, the forest edge, streams, roads, houses, crop type and a DEM. To make the records reliable, the app uses pick lists and mandatory fields, rejects points with poor GPS accuracy, checks duplicates, and a sample of the reports is verified by a field visit. Metadata describe how and when the data were collected, and the farmers' consent and privacy are respected."),
 (f"Explain which spatial analyses you would use to understand the pattern of damage and to predict risk. Also, the records show the number of damaged fields in three distance bands from the forest edge: {bands[0][0]} ({bands[0][1]} sq km, {bands[0][2]} fields), {bands[1][0]} ({bands[1][1]} sq km, {bands[1][2]} fields) and {bands[2][0]} ({bands[2][1]} sq km, {bands[2][2]} fields). Calculate the density of damaged fields in each band and interpret it. (20 marks)", 20,
  [("Methods: hot spot analysis or kernel density of damage points; buffer rings from the forest edge; compare with crop type; logistic regression or weighted overlay for the risk map (7 marks)", 7),
   ("Density = fields/area: " + ", ".join(f"{b} {d:.1f} per sq km" for b, d in dens.items()) + " (6 marks)", 6),
   ("Interpretation: density falls steadily with distance from the forest, so damage is concentrated near the forest edge and buffer zones of about 200 m are the priority (4 marks)", 4),
   ("Limits: unreported damage, uneven reporting, correlation is not causation (3 marks)", 3)],
  "To see the pattern, the damage points are mapped and a kernel density or Getis-Ord hot spot analysis shows where clusters occur. Distance rings (multiple-ring buffers) around the forest edge are used to count damage in each band and compare it with the crop grown. For prediction, a weighted overlay or a logistic regression of damaged and undamaged fields against distance to forest, slope, crop type and distance to water gives a risk map.\nThe densities are " + ", ".join(f"{b}: {n}/{a} = {n/a:.1f} fields per sq km" for b, a, n in bands) + ". The density falls strongly as one moves away from the forest, so most damage is within the first 200 m and the fields in this band should be the first target for protection. The results must be read with care: some damage is not reported, reporting may differ between villages, and a link with distance does not prove the cause."),
 ("Suggest how the results would be used to plan and monitor mitigation measures in the gewog. (15 marks)", 15,
  [("Target the high-risk band: fencing, guarding, crop choice, community patrol, alarms; prioritise villages from the risk map (5 marks)", 5),
   ("Habitat and corridor planning with the Park office (food for wildlife outside crop areas) (3 marks)", 3),
   ("Monitoring: repeat the survey each season; compare damage before and after at treated and untreated fields (4 marks)", 4),
   ("Share simple maps with the community; compensation or insurance decisions use the verified records (3 marks)", 3)],
  "The risk map and the density result tell the Dzongkhag where the mitigation is most needed. Measures such as solar fences, guarding, alarms, community patrols and a change to less attractive crops are first tried in the high-risk band and in the villages with the highest hot spot values. The Park office can use the same maps to plan wildlife habitat and food sources away from crops. To know whether a measure works, the damage survey is repeated every season and the damage in protected fields is compared with similar fields without the measure. The results are shared with the farmers as simple maps in the local language, and the verified records support decisions on compensation or other support.")])
# ================= CASE 7 urban growth
c15, c24 = 412_000, 598_000; cell = 10*10  # pixels of 10 m
a15, a24 = c15*cell/1e6, c24*cell/1e6
gr = (a24-a15)/a15*100; yrs = 9; cagr = ((a24/a15)**(1/yrs)-1)*100
cs("""CASE: Monitoring urban growth of a border town
A fast-growing town in the southern foothills has expanded onto farmland and along the highway. The Thromde wants to measure how much the built-up area has grown between 2015 and 2024 and to guide the next local area plan. Sentinel-2 images (10 m) for both years and a Landsat archive are available, and the town has frequent monsoon cloud.""",
[("Explain how you would select and prepare the satellite images for a reliable comparison of 2015 and 2024. (15 marks)", 15,
  [("Choose cloud-free images of the same season (dry season) and the same sensor type/resolution as far as possible; mosaics of several dates if needed (4 marks)", 4),
   ("Atmospheric correction to surface reflectance; cloud and shadow masking (4 marks)", 4),
   ("Co-registration of the two dates to within one pixel; same projection and extent (4 marks)", 4),
   ("Note: Sentinel-2 is available from 2015 onward; for earlier dates use Landsat at 30 m; resample carefully (3 marks)", 3)],
  "Images of the same season (for example the dry winter months) are chosen, so that crop cycles, sun angle and vegetation condition are similar; where there is cloud, a composite from several dates is made. The images are corrected for the atmosphere to surface reflectance, and clouds and shadows are masked. The two dates are co-registered so that the same ground falls on the same pixel, and are put in the same projection and extent. Where the sensors differ (for example Landsat at 30 m for an earlier year and Sentinel-2 at 10 m), the data must be resampled to a common cell size and the effect on the accuracy mentioned. Sentinel-2 has data only from 2015 onward, so for any earlier baseline the archive of Landsat is the source."),
 ("Describe how you would classify built-up land, detect the change and assess the accuracy of the result. (20 marks)", 20,
  [("Training samples for classes (built-up, farmland, forest, water, bare/river bed) from images and field points; features: bands, NDVI, built-up index, texture (5 marks)", 5),
   ("Classify each year separately with a supervised classifier (for example random forest or maximum likelihood); post-classification comparison to get a from-to change matrix (5 marks)", 5),
   ("Accuracy assessment with independent random reference points per year (stratified), error matrix, overall accuracy, kappa; the change accuracy is lower than each map (6 marks)", 6),
   ("Smoothing: majority filter, remove small areas; check confusion of dry riverbed and built-up (4 marks)", 4)],
  "Training samples are collected for the classes (built-up, farmland, forest, water and bare land or river bed) from the images and the field. The input features are the spectral bands, vegetation and built-up indices and, if possible, texture. A supervised classifier, for example random forest or maximum likelihood, is run separately for 2015 and 2024, and the two maps are compared pixel by pixel in a post-classification change analysis, which gives a from-to matrix (for example farmland to built-up). Small isolated pixels are cleaned with a majority filter, and the usual confusion between dry river-bed sand and built-up surfaces is checked by eye. Accuracy is assessed for both maps with independent reference points chosen at random in each class (stratified), the error matrix, overall accuracy and kappa; the accuracy of the change map is lower than that of the single dates because the errors of both maps accumulate, which should be reported."),
 (f"The classified maps show {c15:,} built-up pixels in 2015 and {c24:,} in 2024 (10 m pixels). Calculate the built-up area of each year in square kilometres, the total percentage growth and the average annual growth rate over {yrs} years (compound). State two ways the Thromde can use the information in the local area plan. (15 marks)", 15,
  [(f"Pixel area = 100 sq m; 2015 area = {c15:,} x 100 / 1,000,000 = {a15:.2f} sq km; 2024 area = {a24:.2f} sq km (4 marks)", 4),
   (f"Growth = ({a24:.2f} - {a15:.2f})/{a15:.2f} = {gr:.1f} percent (3 marks)", 3),
   (f"Compound annual rate = ({a24:.2f}/{a15:.2f})^(1/{yrs}) - 1 = {cagr:.2f} percent per year (4 marks)", 4),
   ("Uses: direct growth to land with low agricultural value and safe slopes; plan roads, water and drains where growth is fastest; protect farmland and river buffers; set growth boundary (4 marks)", 4)],
  f"Each 10 m pixel covers 100 sq m. The 2015 built-up area is {c15:,} x 100 = {c15*100:,} sq m = {a15:.2f} sq km, and the 2024 area is {c24:,} x 100 = {c24*100:,} sq m = {a24:.2f} sq km. The increase is {a24-a15:.2f} sq km, or {gr:.1f} percent of the 2015 area. The compound annual growth rate over {yrs} years is ({a24:.2f}/{a15:.2f})^(1/{yrs}) - 1 = {cagr:.2f} percent per year.\nThe Thromde can use the from-to matrix and the growth map to direct new development to land of low farming value and safe slopes, to plan roads, water supply and drains where growth is fastest, and to protect farmland and river buffers by defining a growth boundary. The accuracy of the maps should be quoted so that the planners know the uncertainty of these numbers.")])
# ================= CASE 8 earthquake
cs("""CASE: GIS support after a strong earthquake
A strong earthquake has struck a western Dzongkhag. Several roads and a bridge are blocked, some houses and a school are damaged, and communication is poor. The Dzongkhag disaster management committee asks the GIS unit to produce maps within 24 hours and to help plan rescue and relief. The unit has the Dzongkhag geodatabase (roads, buildings, health facilities, schools, population by village), a recent satellite image and a drone.""",
[("List the pre-disaster data layers that the GIS unit should already hold and explain why each one is needed in the first 24 hours. (10 marks)", 10,
  [("Roads and bridges with width/load limit: access and routing (2 marks)", 2),
   ("Buildings and population by village, vulnerable groups: estimate affected people (2 marks)", 2),
   ("Hospitals, health centres, schools (shelters), helipads, stores, fuel: resources and shelters (2 marks)", 2),
   ("Hazard layers (landslide, active faults, flood) and DEM: secondary hazards (2 marks)", 2),
   ("Contact data of focal persons and reference imagery; layers in one coordinate system and a backup copy offline (2 marks)", 2)],
  "The roads and bridges layer, with bridge load limits and road widths, shows how rescue vehicles can reach the villages. Building footprints and population by village (with children, elderly and disabled) allow a quick estimate of the number of people affected. Layers of hospitals, health centres, schools (which can serve as shelters), helipads, food and fuel stores show the resources. Hazard layers such as landslide susceptibility and flood zones warn of secondary hazards, and the DEM supports the analysis of access and slope stability. All layers should be in one coordinate system, with the contacts of focal persons, and a copy must be kept offline because the internet may fail."),
 ("Explain how network analysis and other GIS tools would be used to plan the rescue and relief operation when the blocked road and bridge are known. (20 marks)", 20,
  [("Mark blocked roads and the broken bridge as barriers in the network dataset (4 marks)", 4),
   ("Closest facility: nearest hospital/health centre to each affected village by the open roads; travel time with speed reductions (5 marks)", 5),
   ("Service area: villages reachable within 1, 2 and 4 hours; those not reachable need air or foot access (4 marks)", 4),
   ("Location-allocation: choose relief camps or supply points to cover the most people; helipad sites on flat land from the slope map (4 marks)", 4),
   ("Update as roads are cleared; share routes with drivers on mobile maps (3 marks)", 3)],
  "The blocked sections of road and the damaged bridge are added to the network as barriers, so that the routing tools ignore them. Closest facility analysis finds the nearest working hospital or health centre for every affected village, using travel time with reduced speeds on damaged roads. Service area analysis shows which villages can be reached within one, two or four hours; the villages outside these areas are cut off and need helicopter access or teams on foot. Location-allocation can choose the best sites for relief camps or supply points to cover the largest number of people, and the slope map gives flat helipad sites away from steep slopes. As the road clearing teams report progress, the barriers are removed or added and the routes are updated and shared with drivers and rescue teams as simple maps or links on mobile phones."),
 ("Describe how you would produce a rapid damage assessment and a common operational map for all agencies, and the problems you may face. (20 marks)", 20,
  [("Rapid damage mapping: drone images and new satellite images compared with the pre-event image; mark damaged buildings and landslides; verify with field reports (6 marks)", 6),
   ("Field data: teams report with a mobile form (location, damage grade, people) feeding a live map (4 marks)", 4),
   ("Common map: one web map/dashboard and daily printed maps (situation map, access, needs) shared with agencies and the committee; same coordinate system and legend (5 marks)", 5),
   ("Problems: poor internet and power, cloud, outdated data, different formats; plan for offline use (3 marks)", 3),
   ("Data quality statement and privacy; after-action review (2 marks)", 2)],
  "Drone flights and fresh satellite images (optical when clear, radar when cloudy) are compared with the pre-event images to find collapsed buildings, landslides and blocked roads; every mapped damage is marked with a confidence level and is confirmed by field reports where possible. Field teams use a simple mobile form to report the location, damage grade and the number of people affected, and the reports appear on a live map. The GIS unit then publishes one common operational picture, a web map and a dashboard, plus printed daily maps (situation, access and needs) that use the same coordinate system and legend for all agencies. The problems are poor internet and electricity, cloud over the area, old building data and different data formats of the agencies, so the unit prepares offline maps, simple formats and a clear statement of the quality and date of each map. Personal data of victims are protected, and an after-action review improves the plan.")])
# ================= CASE 9 field data collection
cs("""CASE: Mobile mapping of rural drinking water sources
The Dzongkhag wants to map all drinking water sources (springs, taps, storage tanks and pipelines) in its gewogs and keep the data current for operation and maintenance. Extension staff will collect data with mobile phones in areas with poor network. The data will be managed by the GIS unit and shared with the Water Technician and the gewog offices.""",
[("Design the field data form, naming the fields and the settings that make the data consistent and complete. (10 marks)", 10,
  [("Feature types: spring, tap, tank, pipeline (point/line) with a unique ID auto-generated (2 marks)", 2),
   ("Attributes: type, condition, discharge, users served, ownership/management, date, photo, observer (3 marks)", 3),
   ("Pick lists (domains), mandatory fields, ranges for numbers, automatic date and user (3 marks)", 3),
   ("GNSS settings: record position with the accuracy value; collect after averaging a number of fixes (2 marks)", 2)],
  "The form has point layers for springs, taps and tanks and a line layer for the pipeline. Each feature gets an automatically generated unique ID. The attributes include the type, condition (working, damaged), discharge or capacity, the number of households served, who manages it, the date, a photo and the name of the collector. Pick lists and ranges (domains) make sure that only valid values are entered, important fields are mandatory, and the date and user are filled automatically. The phone's GNSS accuracy is stored with each point, and the staff are asked to wait until the accuracy is within the set limit or to average several readings before saving."),
 ("Explain how the data would be collected offline, synchronised and quality-checked, and how the staff would be trained. (20 marks)", 20,
  [("Offline maps and forms downloaded before the trip; data saved on the phone and uploaded when network is available (5 marks)", 5),
   ("Central database with a daily or weekly sync, backups and version control (4 marks)", 4),
   ("Quality checks: automatic rules (duplicates, points outside gewog, missing photos), a supervisor reviews a sample and the map for gaps; spot visits (6 marks)", 6),
   ("Training: short course, practice, a manual in simple language, helpline (3 marks)", 3),
   ("Battery power banks, phone protection (2 marks)", 2)],
  "Before going to the field, the staff download the base map, the forms and the village boundaries to the phone, so the app works without network. The records are kept on the phone and uploaded when the staff reach an area with network or Wi-Fi. A central database receives the data, with regular backups and a record of each change. Quality is checked by software (duplicate points, points outside the gewog, empty required fields, missing photos) and by a supervisor who reviews a sample of the records and the map for gaps, with some spot visits to compare. The staff receive a short practical course, a manual in simple language and a person to call for help. Power banks and protective cases are supplied because the phones are used for long days in the field."),
 ("Describe how the data would be shared and kept up to date for operation and maintenance, and how you would measure whether the system is useful. (20 marks)", 20,
  [("Publishing: web map and dashboard for the Water Technician and gewog office (counts by condition, users served, sources needing repair); download as open standard formats (5 marks)", 5),
   ("Maintenance workflow: faulty source reported, repair job recorded, status updated; the map becomes the work list (5 marks)", 5),
   ("Updating: yearly review, update after every repair or new scheme; assign data owner; metadata (5 marks)", 5),
   ("Measures: percentage of sources mapped, data age, repair time before and after, user feedback (3 marks)", 3),
   ("Data protection for household information (2 marks)", 2)],
  "The data are published in a web map and a dashboard that shows, for each gewog, the number of sources, their condition, the users served and the sources needing repair. The data can be downloaded in open formats so that other agencies can use them. The map is linked to the maintenance workflow: a damaged source is reported, a repair job is created and, once repaired, the status is changed in the database, so the map is also the work list of the technician. A named data owner reviews the data every year and after each new scheme or repair, and the metadata record the date and the accuracy. The usefulness is measured by the share of sources mapped, how old the records are, the time taken to repair a fault before and after the system and feedback from users. Information on households is protected and shown only at the level needed.")])
# ============ assembly
for c, (intro, items, iss) in enumerate(CASEL, 1):
    extra = [x for it in items if len(it) > 4 for x in it[4]]
    iss = list(dict.fromkeys(list(iss) + extra))
    Q += case_new(GROUP_TAG, c, T, intro, [it[:4] for it in items], issues=iss)
assert len([q for q in Q if q["type"] == "short_answer"]) == 16 and len(CASEL) == 9
PATTERN = STANDARD
