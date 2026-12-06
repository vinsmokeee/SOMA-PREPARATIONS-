"""ME Technical Paper III (Subject Specialisation Paper), Survey Engineering: NEW questions, batch 2 (non-MCQ).
Written by Claude (not from a real paper): 24 short answers (4 marks each) and 17 case studies (25 marks each, 3-4 questions).
Topics chosen to be least covered by the earlier modules: the two-peg test, contour interpolation, traverse adjustment, circular and
vertical curves, areas and volumes, tacheometry, instrument errors, error propagation and weighted means, relief displacement, UAV
flight planning, hydrographic and tunnel surveying, polar setting out, NDVI and LiDAR, taping corrections; cases on dam-site and
tunnel control, highway curves and earthwork, bridge baseline, landslide monitoring, parcel subdivision, reservoir capacity, UAV
village mapping, land-cover accuracy, GIS suitability, land readjustment, dam deformation, levelling adjustment, coordinate
transformation, canal survey, lake bathymetry and building setting out. All numbers were computed with python3. Standard formulas
are textbook methods; web-checked through search summaries only: ASPRS accuracy standard (Edition 2), Land Act of Bhutan 2007
(background only). No new Bhutan statistics are used; case settings are fictional or generic. All items are new, flagged for
editors, and record no past-paper appearance. Please check keys.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, saq_new, case_new = _c["RUBRIC"], _c["STANDARD"], _c["saq_new"], _c["case_new"]

BATCH = "ME Paper III (Technical, Survey Engineering): new questions, batch 2"
GROUP_TAG = "surveynew2"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "survey-engineering"
MIN_WORDS = 0
ADDS_TO_PAPER = True  # the pattern was set by the 2025 batch; this batch only adds questions
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Survey Engineering"
T = TOPIC

STD = "Standard surveying textbook method (no web source needed); numbers computed in python3."
ASPRS = "Source: ASPRS Positional Accuracy Standards for Digital Geospatial Data, Edition 2 (2023), RMSE-based accuracy classes and minimum checkpoints (search summary only; check the class values) https://www.asprs.org/wp-content/uploads/2024/03/October2023_HLA-Positional_Accuracy_Standards.pdf"
LANDACT = "Source: Land Act of Bhutan 2007 (NLCS) https://www.nlcs.gov.bt/wp-content/uploads/act/Land_Act.pdf (background only, via search summary; sections not quoted)"
Q = []
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += [
 saq_new(1, T, """A two-peg test was done on a dumpy level. With the instrument midway between pegs A and B the staff readings were A 1.532 m and B 1.418 m. The pegs are 60 m apart. With the instrument set up 3 m beyond B (on the line AB extended), the readings were A 1.640 m and B 1.502 m.
a) Find the true difference of level and the collimation error. (3 marks)
b) State what should be done to the instrument. (1 mark)""",
  [("a) True difference (equal sight lengths cancel the error) = 1.532 - 1.418 = 0.114 m, B higher than A (1 mark)", 1),
   ("a) Apparent difference from the second set-up = 1.640 - 1.502 = 0.138 m; error in difference = 0.138 - 0.114 = 0.024 m (1 mark)", 1),
   ("a) Error 0.024 m arises over the sight-length difference AB = 60 m, so about 0.4 mm per metre (line of sight inclined downward); correct reading on A = 1.640 - 0.0004 x 63 = 1.615 m (1 mark)", 1),
   ("b) Adjust the reticle/ level so that the readings agree, or apply the correction in field books and keep sight lengths equal (1 mark)", 1)],
  """a) With the instrument midway the sight lengths are equal, so the collimation error is the same on both staff readings and cancels: the true difference in level is 1.532 - 1.418 = 0.114 m, with B higher than A (smaller reading). With the instrument beyond B the apparent difference is 1.640 - 1.502 = 0.138 m. The error in the difference is 0.138 - 0.114 = 0.024 m; it equals the error per metre of sight multiplied by the difference between the two sight lengths (the length AB, here taken as 60 m), so the line of sight is out of level by 0.024 / 60 = 0.4 mm per metre (about 82 seconds of arc), pointing downward because the far reading is too large. The staff A is 63 m from the instrument, so its reading contains an error of 0.0004 x 63 = 0.025 m, and the correct (horizontal-line) reading on A is 1.640 - 0.025 = 1.615 m (on B, 3 m away, the error is only 1 mm, giving 1.501 m; 1.615 - 1.501 = 0.114 m checks).
b) The cross-hair (reticle) screws or the level tube should be adjusted until the reading on the far staff equals the corrected value (1.615 m); if this is not done, field work must use equal backsight and foresight distances so that the error cancels.""", issues=[STD]),
 saq_new(2, T, """Spot heights at A and B, 50 m apart on a straight line, are 102.4 m and 98.7 m. Contours are drawn at a 1 m interval.
a) Find the position of the 100 m contour from A by linear interpolation. (2 marks)
b) State two characteristics of contour lines and how the contour interval is chosen. (2 marks)""",
  [("a) Fall between A and B = 3.7 m over 50 m (1 mark)", 1),
   ("a) Distance of 100 m contour from A = (102.4 - 100)/3.7 x 50 = 32.4 m (1 mark)", 1),
   ("b) Any two: contours never cross (except overhang/ cliff), closed curves, close spacing = steep slope, wide spacing = gentle slope, perpendicular to the steepest direction, never branch (1 mark)", 1),
   ("b) Interval depends on map scale, terrain relief, purpose and cost (smaller for large scale/ flat/ design work) (1 mark)", 1)],
  """a) The ground falls 102.4 - 98.7 = 3.7 m in 50 m, assumed uniform. The 100 m contour is 102.4 - 100 = 2.4 m below A, so it lies at (2.4 / 3.7) x 50 = 32.4 m from A towards B.
b) Contours are closed lines that cross neither each other nor themselves (except at overhangs or vertical cliffs); they are close together on steep slopes and wide apart on gentle slopes, and cross the line of steepest slope at right angles. The contour interval is chosen from the scale and purpose of the map, the relief of the area and the survey cost: a small interval (0.5 to 1 m) for large-scale plans of flat land and engineering design, and a large interval (10 to 20 m) for small-scale maps of mountains.""", issues=[STD]),
 saq_new(3, T, """The observed interior angles of a closed five-sided traverse are 108 degrees 04 minutes, 102 degrees 40 minutes, 115 degrees 10 minutes, 107 degrees 52 minutes and 106 degrees 20 minutes.
a) Check the angular closure and distribute any error equally. (3 marks)
b) State the rule for the sum of the interior angles and convert the back bearing of a line with WCB 215 degrees 30 minutes. (1 mark)""",
  [("a) Theoretical sum = (n - 2) x 180 = 540 degrees (1 mark)", 1),
   ("a) Observed sum = 540 degrees 06 minutes; error +6 minutes (1 mark)", 1),
   ("a) Correction -1.2 minutes per angle (equal distribution) or 72 seconds each; adjusted angles listed (1 mark)", 1),
   ("b) Back bearing = 215 degrees 30 minutes - 180 degrees = 35 degrees 30 minutes (1 mark)", 1)],
  """a) For a closed polygon of n sides the interior angles must add up to (n - 2) x 180 degrees = 540 degrees. The observed sum is 108 04 + 102 40 + 115 10 + 107 52 + 106 20 = 540 degrees 06 minutes, so the angular misclosure is +6 minutes. With equal observing conditions the error is distributed equally: -6 / 5 = -1.2 minutes (72 seconds) per angle, giving 108 02 48, 102 38 48, 115 08 48, 107 50 48 and 106 18 48, which add up to 540 00 00.
b) The back bearing differs by 180 degrees from the forward bearing: 215 30 - 180 = 035 30 (add 180 when the forward bearing is below 180).""", issues=[STD]),
 saq_new(4, T, """A closed traverse ABCDA has the following computed latitudes (northings) and departures (eastings) in metres, AB: +120.40, +85.10; BC: -45.20, +110.35; CD: -98.35, -62.40; DA: +23.30, -133.00. The side lengths are 147.44, 119.25, 116.48 and 135.03 m.
a) Calculate the linear misclosure and the relative precision. (2 marks)
b) Apply the Bowditch (compass) rule to find the corrected latitude of AB. (2 marks)""",
  [("a) Sum of latitudes = +0.15 m, sum of departures = +0.05 m; misclosure = sqrt(0.15^2 + 0.05^2) = 0.158 m (1 mark)", 1),
   ("a) Perimeter = 518.2 m; relative precision = 0.158/518.2 = about 1 in 3300 (1 mark)", 1),
   ("b) Correction to latitude of AB = -0.15 x 147.44/518.2 = -0.043 m (1 mark)", 1),
   ("b) Corrected latitude = 120.40 - 0.043 = 120.357 m (1 mark)", 1)],
  """a) Sum of latitudes = 120.40 - 45.20 - 98.35 + 23.30 = +0.15 m; sum of departures = 85.10 + 110.35 - 62.40 - 133.00 = +0.05 m. Linear misclosure = sqrt(0.15^2 + 0.05^2) = 0.158 m. Perimeter = 147.44 + 119.25 + 116.48 + 135.03 = 518.2 m, so relative precision = 0.158 / 518.2 = about 1 in 3300.
b) The Bowditch rule distributes the misclosure in proportion to the side lengths: correction to the latitude of AB = -0.15 x 147.44 / 518.2 = -0.043 m, so the corrected latitude of AB is 120.40 - 0.043 = 120.357 m (the departure correction is -0.05 x 147.44 / 518.2 = -0.014 m).""", issues=[STD]),
 saq_new(5, T, """A road curve joins two straights with a deflection angle of 40 degrees using a simple circular curve of radius 300 m. The chainage of the point of intersection (PI) is 1250.45 m.
a) Calculate the tangent length, the length of the curve and the long chord. (2 marks)
b) Find the chainages of the beginning (T1) and end (T2) of the curve. (2 marks)""",
  [("a) Tangent length = R tan(delta/2) = 300 tan 20 = 109.19 m (1 mark)", 1),
   ("a) Curve length = R x delta (radians) = 209.44 m; long chord = 2R sin(delta/2) = 205.21 m (1 mark)", 1),
   ("b) T1 = 1250.45 - 109.19 = 1141.26 m (1 mark)", 1),
   ("b) T2 = 1141.26 + 209.44 = 1350.70 m (1 mark)", 1)],
  """a) Tangent length T = R tan(delta / 2) = 300 x tan 20 degrees = 109.19 m. Length of curve L = R x delta = 300 x 40 x pi / 180 = 209.44 m. Long chord = 2 R sin(delta / 2) = 2 x 300 x sin 20 degrees = 205.21 m.
b) Chainage of T1 (beginning) = chainage of PI - T = 1250.45 - 109.19 = 1141.26 m. Chainage of T2 (end) = chainage of T1 + L = 1141.26 + 209.44 = 1350.70 m.""", issues=[STD]),
 saq_new(6, T, """A parabolic vertical curve 200 m long joins a rising grade of +3 per cent to a falling grade of -2 per cent. The PVI is at chainage 1000 m and reduced level 500.00 m.
a) Calculate the levels at the start (BVC) and end (EVC) of the curve. (1.5 marks)
b) Find the chainage and level of the highest point of the curve. (2.5 marks)""",
  [("a) BVC chainage 900, RL = 500 - 0.03 x 100 = 497.00 m (0.75 marks)", 0.75),
   ("a) EVC chainage 1100, RL = 500 - 0.02 x 100 = 498.00 m (0.75 marks)", 0.75),
   ("b) Distance of high point from BVC x = g1 L/(g1 - g2) = 0.03 x 200/0.05 = 120 m, chainage 1020 (1 mark)", 1),
   ("b) RL = 497.00 + 0.03 x 120 - 0.05 x 120^2/(2 x 200) (1 mark)", 1),
   ("b) = 498.80 m (0.5 marks)", 0.5)],
  """a) The curve is symmetrical about the PVI, 100 m on each side. BVC is at chainage 900 m and its level is 500.00 - 0.03 x 100 = 497.00 m. EVC is at chainage 1100 m and its level is 500.00 - 0.02 x 100 = 498.00 m (coming down the falling grade from the PVI).
b) The highest point is where the slope is zero: x = g1 L / (g1 - g2) = 0.03 x 200 / 0.05 = 120 m from BVC, at chainage 1020 m. The level there is y = 497.00 + g1 x - (g1 - g2) x^2 / (2 L) = 497.00 + 0.03 x 120 - 0.05 x 14 400 / 400 = 497.00 + 3.60 - 1.80 = 498.80 m.""", issues=[STD]),
 saq_new(7, T, """The plane coordinates (E, N) in metres of the corners of a land parcel taken in order are A (0, 0), B (60, 10), C (75, 55), D (20, 70) and E (-10, 35).
a) Calculate the area by the coordinate (cross-multiplication) method. (3 marks)
b) Express the area in acres and hectares. (1 mark)""",
  [("a) Cross-products x_i y_(i+1) - x_(i+1) y_i for the five sides: 0, 2550, 4150, 1400, 0 (1 mark)", 1),
   ("a) Twice the area = 8100 (1 mark)", 1),
   ("a) Area = 4050 m2 (1 mark)", 1),
   ("b) 4050 m2 = 0.405 ha = about 1.0 acre (1 mark)", 1)],
  """a) Using the cross-products x_i y_(i+1) - x_(i+1) y_i for successive pairs: A-B: 0 x 10 - 60 x 0 = 0; B-C: 60 x 55 - 75 x 10 = 2550; C-D: 75 x 70 - 20 x 55 = 4150; D-E: 20 x 35 - (-10) x 70 = 1400; E-A: (-10) x 0 - 0 x 35 = 0. The total is 8100, so the area is 8100 / 2 = 4050 m2.
b) 4050 m2 = 0.405 ha = 1.00 acre (1 acre = 0.4047 ha).""", issues=[STD]),
]
Q += [
 saq_new(8, T, """Cross-sectional areas of a road cutting at three sections 20 m apart are 42.5 m2, 38.0 m2 and 55.2 m2.
a) Calculate the volume between the first and third sections by the trapezoidal (average end area) formula. (2 marks)
b) Calculate it by the prismoidal formula and state which is more accurate and why. (2 marks)""",
  [("a) V = 20 x (42.5 + 38.0)/2 + 20 x (38.0 + 55.2)/2 = 805 + 932 (1 mark)", 1),
   ("a) = 1737 m3 (1 mark)", 1),
   ("b) V = (20/3)(42.5 + 4 x 38.0 + 55.2) = 1664.7 m3 (1 mark)", 1),
   ("b) Prismoidal is more accurate (assumes a parabolic variation), trapezoidal overestimates when areas vary non-linearly; needs odd number of sections (1 mark)", 1)],
  """a) Trapezoidal rule: V = 20 x (42.5 + 38.0) / 2 + 20 x (38.0 + 55.2) / 2 = 805 + 932 = 1737 m3.
b) Prismoidal (Simpson) formula for two intervals: V = (d / 3) (A1 + 4 A2 + A3) = (20 / 3) x (42.5 + 4 x 38.0 + 55.2) = (20 / 3) x 249.7 = 1664.7 m3. The prismoidal formula is more accurate because it treats the change of area along the length as a curve rather than a straight line; the trapezoidal formula usually overestimates the volume when the middle section is small, as here (a difference of about 72 m3, 4 per cent). The prismoidal formula needs an odd number of sections.""", issues=[STD]),
 saq_new(9, T, """A stadia tacheometer with multiplying constant 100 and additive constant 0 is set up at a station of RL 100.00 m with height of instrument 1.50 m. The staff reading intercept is 1.45 m, the vertical angle is +5 degrees (elevation) and the middle hair reads 1.80 m.
a) Calculate the horizontal distance and the vertical component. (2 marks)
b) Find the RL of the staff station. (2 marks)""",
  [("a) H = k s cos^2 theta = 100 x 1.45 x cos^2 5 = 143.90 m (1 mark)", 1),
   ("a) V = (k s/2) sin 2 theta = 72.5 x sin 10 = 12.59 m (1 mark)", 1),
   ("b) RL = RL of station + HI + V - middle hair reading (1 mark)", 1),
   ("b) = 100.00 + 1.50 + 12.59 - 1.80 = 112.29 m (1 mark)", 1)],
  """a) For an inclined sight with a vertical staff the horizontal distance is H = k s cos^2 theta = 100 x 1.45 x cos^2 5 degrees = 143.90 m and the vertical component is V = (k s / 2) sin 2 theta = 72.5 x sin 10 degrees = 12.59 m.
b) RL of staff station = RL of instrument station + height of instrument + V - middle hair reading = 100.00 + 1.50 + 12.59 - 1.80 = 112.29 m.""", issues=[STD]),
 saq_new(10, T, """Explain the permanent adjustments of a theodolite and how observing on both faces and the use of several repetitions reduces the effect of instrument errors in horizontal angle measurement. (4 marks)""",
  [("Permanent adjustments: plate level axis perpendicular to vertical axis; line of collimation perpendicular to horizontal axis; horizontal axis perpendicular to vertical axis; vertical circle index (0.5 mark each, 2 marks for four)", 2),
   ("Face left and face right readings averaged remove collimation error, horizontal axis (trunnion) error and, with swing of telescope, many centring/ eccentricity effects (1 mark)", 1),
   ("Repetition or several sets on different circle zeros reduces graduation/ reading errors and random pointing errors; vertical axis tilt is not removed by face change, so level carefully (1 mark)", 1)],
  """Permanent adjustments: (1) the plate-level axis must be perpendicular to the vertical axis, so that the vertical axis is truly vertical when the bubble is central; (2) the line of collimation must be perpendicular to the horizontal (trunnion) axis; (3) the horizontal axis must be perpendicular to the vertical axis; and (4) the vertical circle index must read zero (or 90 degrees) when the line of sight is horizontal.
Errors of collimation and of the horizontal axis change sign when the telescope is transited and the instrument turned through 180 degrees, so the mean of a face-left and a face-right observation is free of them; eccentricity of the circle is also removed because two diametrically opposite readings are averaged. Measuring the angle in several sets with the circle zero changed between sets spreads graduation errors over the circle and reduces random pointing and reading errors. Error from a tilted vertical axis is not removed by changing face, so the instrument must be levelled carefully.""", issues=[STD]),
 saq_new(11, T, """A rectangular plot is measured as 120.00 m by 80.00 m. The standard errors of the two measured sides are 0.020 m and 0.015 m respectively.
a) Calculate the area and its standard error. (3 marks)
b) State the general principle used. (1 mark)""",
  [("a) Area = 120.00 x 80.00 = 9600 m2 (1 mark)", 1),
   ("a) Standard error = sqrt((80 x 0.020)^2 + (120 x 0.015)^2) = sqrt(1.6^2 + 1.8^2) (1 mark)", 1),
   ("a) = 2.41 m2 (1 mark)", 1),
   ("b) Propagation of independent random errors: variance of a function = sum of (partial derivative x standard error)^2 (1 mark)", 1)],
  """a) Area A = a x b = 120.00 x 80.00 = 9600 m2. Because dA/da = b = 80 and dA/db = a = 120, the standard error is sigma_A = sqrt((80 x 0.020)^2 + (120 x 0.015)^2) = sqrt(1.60^2 + 1.80^2) = sqrt(5.8) = 2.41 m2.
b) For a function of independent measured quantities the variance of the result is the sum of the squares of each partial derivative multiplied by the standard error of that quantity (the general law of propagation of variances).""", issues=[STD]),
 saq_new(12, T, """An angle was measured in three sets: 42 degrees 15 minutes 20 seconds from 2 observations, 42 15 26 from 3 observations and 42 15 18 from 5 observations.
a) Find the weighted mean (weights proportional to the number of observations). (2 marks)
b) Calculate the standard error of the weighted mean. (2 marks)""",
  [("a) Weights 2, 3, 5; mean of seconds = (2x20 + 3x26 + 5x18)/10 = 20.8 (1 mark)", 1),
   ("a) Weighted mean = 42 degrees 15 minutes 20.8 seconds (1 mark)", 1),
   ("b) Residuals -0.8, +5.2, -2.8; sum w v^2 = 121.6 (1 mark)", 1),
   ("b) Standard error = sqrt(121.6/((3-1) x 10)) = 2.5 seconds (1 mark)", 1)],
  """a) Weights are 2, 3 and 5 (total 10). Weighted mean of the seconds = (2 x 20 + 3 x 26 + 5 x 18) / 10 = 208 / 10 = 20.8, so the best value is 42 degrees 15 minutes 20.8 seconds.
b) Residuals from the mean are -0.8, +5.2 and -2.8 seconds. Sum of w v^2 = 2 x 0.64 + 3 x 27.04 + 5 x 7.84 = 121.6. Standard error of the weighted mean = sqrt( sum w v^2 / ((n - 1) sum w) ) = sqrt(121.6 / (2 x 10)) = 2.5 seconds.""", issues=[STD]),
 saq_new(13, T, """A vertical aerial photograph is taken with a camera of focal length 152 mm from 1500 m above the base of a tall tower. The top of the tower is 60 m above its base and its image is 80 mm from the principal point.
a) Calculate the photo scale at the base of the tower. (1 mark)
b) Calculate the relief displacement of the top of the tower and state its direction. (2 marks)
c) Name one use of the relief displacement in photogrammetry. (1 mark)""",
  [("a) Scale = f/H = 0.152/1500 = 1 : 9870 (1 mark)", 1),
   ("b) d = r h/H = 80 x 60/1500 = 3.2 mm (1 mark)", 1),
   ("b) Direction: radially outward from the principal point for objects above the datum (1 mark)", 1),
   ("c) Any one: measuring heights of objects, correcting to orthophotos, mosaic matching (1 mark)", 1)],
  """a) Photo scale = focal length / flying height = 0.152 / 1500 = 1 / 9868, about 1 : 9900.
b) Relief displacement d = r h / H, where r is the radial distance of the image of the top from the principal point (80 mm), h is the height of the object (60 m) and H is the flying height above the base (1500 m): d = 80 x 60 / 1500 = 3.2 mm. The top of the tower appears displaced radially away from the principal point (outwards) with respect to its base.
c) Relief displacement is used to find heights of objects such as towers and trees from a single photograph and to understand why scale varies in a photograph; it is removed when rectified or orthophotos are made.""", issues=[STD]),
 saq_new(14, T, """A drone has a camera with focal length 8.8 mm, pixel size 2.4 micrometres and an image of 5472 x 3648 pixels. It flies 120 m above ground.
a) Calculate the ground sample distance (GSD) and the ground footprint of one image (long side across flight direction). (2 marks)
b) For 80 per cent forward overlap and 70 per cent side overlap, find the distance between exposures and between flight lines. (2 marks)""",
  [("a) GSD = H x pixel/f = 120 x 2.4e-3/8.8 = 0.0327 m = 3.3 cm (1 mark)", 1),
   ("a) Footprint = 5472 x 0.0327 = 179 m by 3648 x 0.0327 = 119 m (1 mark)", 1),
   ("b) Exposure spacing = 119.4 x (1 - 0.80) = 23.9 m (1 mark)", 1),
   ("b) Line spacing = 179.1 x (1 - 0.70) = 53.7 m (1 mark)", 1)],
  """a) GSD = (flying height x pixel size) / focal length = 120 m x 2.4 micrometres / 8.8 mm = 0.0327 m, about 3.3 cm. Ground footprint = 5472 x 0.0327 = 179 m (across flight lines) by 3648 x 0.0327 = 119 m (along the flight direction).
b) With 80 per cent forward overlap, the distance between exposures = 119.4 x (1 - 0.80) = 23.9 m. With 70 per cent side overlap the distance between flight lines = 179.1 x (1 - 0.70) = 53.7 m. A 1 km x 1 km block therefore needs about 19 lines and 43 photographs per line.""", issues=[STD]),
 saq_new(15, T, """Compare the vector and raster data models used in GIS, with two advantages of each and one example of data best held in each. (4 marks)""",
  [("Vector: points, lines, polygons with coordinates and attributes; compact, good topology and precise boundaries, good for cadastre/ roads (1.5 marks)", 1.5),
   ("Raster: grid of cells with values; simple overlay/ map algebra, continuous surfaces (DEM, satellite images); but fixed resolution, large files (1.5 marks)", 1.5),
   ("Examples: vector - land parcels, road network, administrative boundaries; raster - elevation model, land-cover image, rainfall surface (1 mark)", 1)],
  """The vector model represents features as points, lines and polygons defined by coordinates, with a table of attributes for each feature. Its advantages are that boundaries are stored precisely, files are compact and topological relationships (adjacency, connectivity) can be kept; it is best for discrete features such as land parcels, roads and administrative boundaries. The raster model divides the area into a regular grid of cells, each with a value. Its advantages are a simple structure, easy overlay and map algebra and suitability for continuous surfaces such as elevation, temperature, rainfall and satellite images; its disadvantages are that the cell size fixes the precision and that large areas at fine resolution create very large files.""", issues=[STD]),
 saq_new(16, T, """A lake depth is being surveyed from a boat with an echo sounder set for a sound speed of 1500 m/s. At one point the sounder displays 63.00 m. The true sound speed measured with a bar check/ velocimeter is 1440 m/s. The transducer is 0.30 m below the water surface.
a) Calculate the true depth below the water surface. (2 marks)
b) State two other corrections or controls needed in a hydrographic survey. (2 marks)""",
  [("a) Depth below transducer = 63.00 x 1440/1500 = 60.48 m (1 mark)", 1),
   ("a) Depth below water surface = 60.48 + 0.30 = 60.78 m (1 mark)", 1),
   ("b) Any two: water level/ tide gauge reduction to a datum, boat position by GNSS and offset of antenna from transducer, heave/ roll/ pitch compensation, bar check calibration, sound-velocity profile (1 mark each)", 2)],
  """a) The echo sounder converts the travel time of the echo into depth using the speed it has been set to (1500 m/s). The true speed is lower (1440 m/s), so the displayed depth is too large and must be multiplied by 1440 / 1500: 63.00 x 0.96 = 60.48 m below the transducer. Adding the transducer draft of 0.30 m gives 60.78 m below the water surface.
b) The soundings must also be reduced to a vertical datum by recording the water level (a staff or logging gauge on the lake edge, or tide gauge) at the time of each sounding; and the horizontal position of each sounding must be fixed accurately by GNSS, applying the offset between the antenna and the transducer. Other controls are regular bar checks or sound-velocity profiles, and heave, pitch and roll corrections in rough water.""", issues=[STD]),
 saq_new(17, T, """In driving a tunnel from two portals the horizontal alignment is carried underground by traverses.
a) State two methods of transferring the surface alignment through a shaft into a tunnel. (2 marks)
b) The independent standard errors (lateral) of the surface control, shaft transfer and underground traverse are 20 mm, 15 mm and 40 mm. Calculate the combined lateral standard error at breakthrough from one heading. (2 marks)""",
  [("a) Any two: two plumb wires (and measuring the wire-line connection), gyro-theodolite for azimuth, optical plummet/ laser plummet with precise traverse (1 mark each)", 2),
   ("b) Combined = sqrt(20^2 + 15^2 + 40^2) (1 mark)", 1),
   ("b) = 47 mm (1 mark)", 1)],
  """a) Alignment is transferred down a shaft with two long plumb wires hung as far apart as possible and connected at the top and bottom by a traverse, or the azimuth of the underground baseline is determined directly with a gyro-theodolite; a laser or optical plummet is used to transfer a point vertically.
b) Independent errors combine as the square root of the sum of squares: sqrt(20^2 + 15^2 + 40^2) = sqrt(2225) = 47 mm. (If the two headings each have this error, the lateral misalignment at the meeting point is about 47 x sqrt(2) = 67 mm.)""", issues=[STD]),
 saq_new(18, T, """A total station is set up at S (E 1000.000 m, N 2000.000 m) with the backsight on a point B due north of S. The point P (E 1085.600 m, N 2062.300 m) is to be set out by the polar method.
a) Calculate the bearing and horizontal distance from S to P. (2 marks)
b) State the angle to be turned from the backsight and the checks to be made. (2 marks)""",
  [("a) dE = 85.600, dN = 62.300; bearing = atan(85.6/62.3) = 53 degrees 57 minutes 10 seconds (1 mark)", 1),
   ("a) Distance = sqrt(85.6^2 + 62.3^2) = 105.871 m (1 mark)", 1),
   ("b) Backsight bearing is 0 degrees, so turn 53 degrees 57 minutes 10 seconds clockwise (1 mark)", 1),
   ("b) Checks: measure the distance, mark the point, check by measuring from a second control point or a tie to a known distance (1 mark)", 1)],
  """a) dE = 85.600 and dN = 62.300 m. Bearing = arctan(85.600 / 62.300) = 53.9527 degrees = 53 degrees 57 minutes 10 seconds (both components are positive, so it lies in the north-east quadrant). Horizontal distance = sqrt(85.600^2 + 62.300^2) = 105.871 m.
b) The backsight is due north (bearing 0), so the horizontal angle to be turned clockwise from it is 53 degrees 57 minutes 10 seconds. The distance 105.871 m is set out along this line, the point is marked, and then checked by an independent measurement, for example from a second control point or by measuring the distance to a neighbouring set-out point and comparing it with the coordinates.""", issues=[STD]),
 saq_new(19, T, """The Normalised Difference Vegetation Index is NDVI = (NIR - Red) / (NIR + Red).
a) Calculate NDVI for a healthy forest pixel (NIR reflectance 0.45, Red 0.10) and a bare soil pixel (NIR 0.22, Red 0.18). (2 marks)
b) Explain why NDVI distinguishes vegetation and name two limitations. (2 marks)""",
  [("a) Forest: (0.45 - 0.10)/(0.45 + 0.10) = 0.64 (1 mark)", 1),
   ("a) Bare soil: (0.22 - 0.18)/(0.40) = 0.10 (1 mark)", 1),
   ("b) Healthy leaves absorb red light (chlorophyll) and reflect near-infrared strongly, so NDVI is high (1 mark)", 1),
   ("b) Limitations (any two): saturation in dense canopy, soil background and atmospheric effects, snow/ shadow/ terrain illumination, cloud contamination (1 mark)", 1)],
  """a) Forest: NDVI = (0.45 - 0.10) / (0.45 + 0.10) = 0.35 / 0.55 = 0.64. Bare soil: NDVI = (0.22 - 0.18) / (0.22 + 0.18) = 0.04 / 0.40 = 0.10.
b) Chlorophyll in healthy leaves absorbs red light strongly while leaf structure reflects near-infrared strongly, so the difference between the two bands, normalised by their sum, is large for green vegetation and near zero for bare soil. Limitations: NDVI saturates over dense canopies, is affected by the soil background and atmospheric haze, and is distorted by shadows in steep terrain, snow and clouds.""", issues=[STD]),
 saq_new(20, T, """An airborne LiDAR system flies at 1000 m above ground with a total scan angle (field of view) of 60 degrees, a pulse rate of 200 000 pulses per second and a ground speed of 60 m/s.
a) Calculate the swath width and the average point density (ignoring overlap and multiple returns). (3 marks)
b) State one reason why LiDAR is useful for terrain mapping under forest. (1 mark)""",
  [("a) Swath = 2 H tan(FOV/2) = 2 x 1000 x tan 30 = 1155 m (1.5 marks)", 1.5),
   ("a) Density = pulse rate/(swath x speed) = 200 000/(1155 x 60) = 2.9 points/m2 (1.5 marks)", 1.5),
   ("b) Some pulses pass through gaps in the canopy and reach the ground (multiple returns), so a bare-earth DTM can be made (1 mark)", 1)],
  """a) Swath width = 2 H tan(FOV / 2) = 2 x 1000 x tan 30 degrees = 1155 m. The area covered per second = 1155 x 60 = 69 300 m2, so the average density = 200 000 / 69 300 = 2.9 points per square metre.
b) LiDAR pulses can pass through gaps in the forest canopy and be reflected from the ground, giving multiple returns; the last returns are classified as ground and used to build a bare-earth terrain model that photography cannot provide.""", issues=[STD]),
 saq_new(21, T, """Five measurements of a baseline known to be exactly 100.000 m were 100.012, 100.018, 100.010, 100.015 and 100.020 m.
a) Calculate the mean, the standard deviation of one observation and the standard error of the mean. (2.5 marks)
b) Explain the difference between precision and accuracy using these results. (1.5 marks)""",
  [("a) Mean = 100.015 m (0.75 marks)", 0.75),
   ("a) Standard deviation of one observation = 4.1 mm (0.9 marks)", 0.9),
   ("a) Standard error of mean = 4.1/sqrt 5 = 1.8 mm (0.85 marks)", 0.85),
   ("b) Precision = closeness of repeated measurements (small spread, 4 mm); accuracy = closeness to true value; mean is 15 mm too large, so precise but not accurate (1.5 marks)", 1.5)],
  """a) Mean = (100.012 + 100.018 + 100.010 + 100.015 + 100.020) / 5 = 100.015 m. Residuals are -3, +3, -5, 0 and +5 mm; sum of squares = 68 mm2; standard deviation of one observation = sqrt(68 / 4) = 4.1 mm; standard error of the mean = 4.1 / sqrt(5) = 1.8 mm.
b) Precision describes how closely repeated measurements agree with each other (here the spread is only a few millimetres). Accuracy describes how close the result is to the true value; the mean is 15 mm larger than the known length, so the measurements are precise but not accurate, which points to a systematic error (for example a tape or EDM constant error) that repetition does not remove.""", issues=[STD]),
 saq_new(22, T, """Describe the field procedure for a static GNSS survey to establish control points, and name three sources of error and how each is reduced. (4 marks)""",
  [("Planning: reconnaissance, check sky view (mask angle), satellites and DOP prediction, session length depends on baseline and accuracy, include known control points (1 mark)", 1),
   ("Observation: set up over the mark with tripod and optical plummet, measure antenna height at start and end, log sessions simultaneously on at least two receivers, record station sheet (1 mark)", 1),
   ("Errors with reduction: multipath - sites away from reflectors, choke-ring/ ground plane; atmosphere - differencing, dual frequency, short baselines; antenna height/ centring errors - careful measurement and checks (1.5 marks)", 1.5),
   ("Processing: baseline processing, network adjustment with loop closures (0.5 mark)", 0.5)],
  """Procedure: after reconnaissance and mission planning (checking sky obstructions, predicting the number of satellites and DOP, deciding session length from the baseline lengths and the required accuracy, and including at least two known control points), the receivers are set up simultaneously over the marks with tripods or pillars, centred with optical plummets and levelled. The antenna height is measured at the beginning and end, the station details are recorded, and the receivers log data for the planned session (often 30 minutes to some hours). The data are then downloaded, baselines processed and the network adjusted, with loop closures used as a check.
Error sources: multipath (reflected signals from walls, water or metal) is reduced by choosing open sites and using ground planes or choke-ring antennas; ionospheric and tropospheric delays are reduced by using dual-frequency receivers, differencing between receivers and short baselines; centring and antenna-height errors are reduced by careful setup, measuring the height in two ways and independent checking.""", issues=[STD]),
 saq_new(23, T, """A rectangular building 12 m x 9 m is to be set out from a baseline using a tape.
a) Describe how right angles are set out with the 3-4-5 rule and calculate the expected length of a diagonal of the building. (2 marks)
b) State how the layout is checked and the permissible difference of diagonals if the tolerance is 1 in 5000 of the diagonal. (2 marks)""",
  [("a) Right angle by 3-4-5 triangle, or multiples such as 6-8-10, 9-12-15 (1 mark)", 1),
   ("a) Diagonal = sqrt(12^2 + 9^2) = 15.00 m (1 mark)", 1),
   ("b) Check both diagonals (and opposite sides) are equal and equal to 15.000 m (1 mark)", 1),
   ("b) Tolerance = 15 000/5000 = 3 mm (1 mark)", 1)],
  """a) A right angle is set out at a corner by laying 3 m along one line and 4 m along the other (or multiples such as 6-8-10 or 9-12-15) and adjusting the free end until the distance between the two marks is exactly 5 m (or 10 m or 15 m). The diagonal of the 12 m x 9 m rectangle is sqrt(144 + 81) = 15.00 m, itself a 9-12-15 triangle.
b) After marking all four corners, both diagonals and opposite sides are measured; they should equal 15.000 m and the sides 12.000 m and 9.000 m. With a tolerance of 1 in 5000, the diagonals may differ from 15 m by no more than 15 000 mm / 5000 = 3 mm, otherwise the pegs are adjusted.""", issues=[STD]),
 saq_new(24, T, """A 30 m steel tape standardised at 20 degrees C is used in the field at 32 degrees C to measure a sloping line. Five tape lengths were laid out, giving a measured slope length of 150.00 m at a uniform slope of 4 degrees 30 minutes. The coefficient of thermal expansion of steel is 1.2 x 10^-5 per degree C.
a) Calculate the temperature correction and the corrected slope length. (2 marks)
b) Calculate the horizontal length. (2 marks)""",
  [("a) Ct = 150.00 x 1.2e-5 x (32 - 20) = +0.0216 m (1 mark)", 1),
   ("a) Corrected slope length = 150.0216 m (1 mark)", 1),
   ("b) Horizontal length = 150.0216 x cos 4 degrees 30 minutes (1 mark)", 1),
   ("b) = 149.559 m (1 mark)", 1)],
  """a) Temperature correction C_t = L alpha (T - T0) = 150.00 x 1.2 x 10^-5 x (32 - 20) = +0.0216 m; it is positive because at the higher temperature the tape is longer than its nominal length, so the true length is larger than the reading. Corrected slope length = 150.00 + 0.0216 = 150.0216 m.
b) Horizontal length = 150.0216 x cos 4.5 degrees = 150.0216 x 0.99692 = 149.559 m (the slope correction is about 0.462 m).""", issues=[STD]),
]
assert len(Q) == 24, len(Q)
# ---------------------------------------------------------------- case studies (25 marks each)
C1 = """CASE STUDY 1: Survey control and mapping for a hydropower dam site
A fictional run-of-river hydropower project needs a large-scale topographic map (1:500, contour interval 1 m) of a 1.5 km stretch of a steep river gorge for the dam, intake and powerhouse. Access is difficult, tree cover is dense on the slopes and the nearest national control points are 12 km away. The designers also need the survey to be linked to the national coordinate system and height datum."""
Q += case_new(GROUP_TAG, 1, T, C1, items=[
 it("Design the horizontal and vertical control for the project: methods, point layout, accuracy and how the project will be tied to the national system.", 10,
  [("Horizontal control: static GNSS on a few stable points at the dam site tied to national control/ CORS, plus total station traverse or network between them in the gorge where sky view is poor (3 marks)", 3),
   ("Layout: pillars or monuments on both banks outside excavation, intervisible pairs, spacing about 200-300 m, at least two checked points per structure, stable ground (3 marks)", 3),
   ("Vertical: precise or third-order levelling from national benchmarks, or GNSS heights with geoid model checked by levelling; benchmarks on each bank; loop closure (2 marks)", 2),
   ("Accuracy requirement, checks, adjustment, documentation of datum/ projection (2 marks)", 2)],
  """Horizontal control: occupy a small number of stable points with static GNSS (long sessions) and connect them to the national control stations or the CORS network on the national datum, because the nearest control is 12 km away. In the gorge the sky view is poor, so the network is densified by a total station traverse or small network of intervisible points on both banks. Monuments (concrete pillars with forced-centring plates) are placed on stable rock outside the excavation limits at about 200 to 300 m spacing, at least two for each major structure, and every point is observed at least twice with redundant measurements.
Vertical control: run levelling loops of good accuracy from the national benchmarks to new benchmarks on both banks, and use GNSS heights corrected with the geoid model only as a check. Loop misclosures are compared with the allowance and then adjusted.
Accuracy and records: the control must be several times more accurate than the map detail (a few millimetres to centimetres), the network is adjusted by least squares with error estimates, and a control report with coordinates, descriptions and the datum and projection used is handed over so that all later construction survey uses the same system."""),
 it("Select suitable methods for the detailed topographic survey, considering the steep, forested gorge. At 1:500, calculate the plottable size (0.25 mm on the map) on the ground and state its meaning for the accuracy of detail.", 8,
  [("Methods: total station for detail on structures and banks; airborne LiDAR/ UAV photogrammetry for slopes (LiDAR under canopy), ground GNSS RTK in open areas; combine (4 marks)", 4),
   ("Plottable size = 0.25 mm x 500 = 0.125 m (2 marks)", 2),
   ("Meaning: features smaller than 12.5 cm cannot be shown, detail must be fixed to better than about 10 cm, so control and instruments must be better than this (2 marks)", 2)],
  """Methods: the riverbanks and structure sites are measured with a total station (reflectorless where slopes are unsafe to climb); open areas can be surveyed by GNSS RTK; for the steep and forested slopes, a UAV with LiDAR (which penetrates canopy gaps) or photogrammetry combined with ground control gives dense data quickly and safely, and break-lines at the river edge and rock faces are measured on the ground. Data from the different methods are merged in one coordinate system.
At a scale of 1:500 a plottable error of 0.25 mm on the map equals 0.25 mm x 500 = 125 mm = 0.125 m on the ground. Features smaller than about 12 cm cannot be shown and the points on the map cannot be located to better than this, so the survey should fix the detail to about 5 to 10 cm, and the control network and instruments must be clearly better than that."""),
 it("Describe how the accuracy of the final map and terrain model will be checked and what deliverables should be handed to the client.", 7,
  [("Independent checkpoints not used in processing (well distributed, at least 20-30) and RMSE for horizontal and vertical accuracy compared with specification (3 marks)", 3),
   ("Other checks: overlaps, repeated measurements, contour check by profiles, field completion and annotation check (2 marks)", 2),
   ("Deliverables: control report, map sheets and CAD/ GIS files, DTM/ contours, point cloud/ orthophoto, metadata, QA report (2 marks)", 2)],
  """Accuracy is checked with independent checkpoints, well spread over the gorge and not used in the computation of the models; the horizontal and vertical root mean square errors (RMSE) of their differences are computed and compared with the project specification (accepted accuracy standards such as ASPRS ask for RMSE-based reporting and a minimum number of checkpoints, typically 20 to 30). In addition, overlap areas between different methods are compared, some profiles measured across the terrain model are used to verify the contours, and the map is checked in the field for completeness and names.
Deliverables: control report with adjusted coordinates and benchmark descriptions; map sheets at 1:500 and their CAD or GIS files; the digital terrain model and 1 m contours; the point cloud and orthophoto if produced; metadata describing datum, projection, methods and dates; and a quality assurance report with the checkpoint results."""),
], )

C2 = """CASE STUDY 2: Alignment control for a road tunnel
A fictional road tunnel of 3.2 km is to be driven from two portals, East and West, through a ridge. The surface control network on the ridge was measured by GNSS with a coordinate error (lateral, one standard error) of 20 mm at each portal. The underground traverses from each portal will have a lateral standard error of 35 mm at the breakthrough point. The designers allow a breakthrough lateral error of 100 mm (at about the 95 per cent level it is about twice the standard error)."""
Q += case_new(GROUP_TAG, 2, T, C2, items=[
 it("Explain how the alignment and levels are established at the portals and carried through the tunnel during construction, and why a network of surface control points is needed before excavation begins.", 9,
  [("Surface network: GNSS network over the ridge with strong geometry, connection to portals and an orientation baseline at each portal (3 marks)", 3),
   ("Underground: traverse with total stations, forced centring, extended with each advance, wall/ roof stations, laser guidance; gyro azimuth checks at intervals (3 marks)", 3),
   ("Levels: levelling from portal benchmarks through the tunnel (precise levelling/ trigonometric), checked by two independent runs (3 marks)", 3)],
  """Before excavation, a surface network of control points is observed by GNSS on and around the ridge, with a baseline of known orientation near each portal; this controls the alignment of the whole tunnel, because the two headings must meet in line and level. The portal points are used to set out the tunnel axis and to orient the underground traverses.
Underground, a traverse is extended with every advance using total stations on forced-centring brackets in the roof or walls, and laser beams give the line for each drilling and lining operation. Because angular errors accumulate in long, narrow traverses, the azimuth is checked with a gyro-theodolite at intervals. Levels are carried by precise levelling from benchmarks outside each portal, run twice independently and compared, with trigonometric levelling to check; lining and floor are set out from these levels."""),
 it("Calculate the expected combined lateral standard error at the breakthrough point from the given errors and compare it with the 100 mm allowance. Also find the lateral error produced by an azimuth error of 5 seconds over a 1600 m heading, and say what it means for the survey design.", 10,
  [("Combined error = sqrt(20^2 + 20^2 + 35^2 + 35^2) = 57 mm (3 marks)", 3),
   ("Comparison: at 2 sigma about 114 mm, slightly above the 100 mm allowance, so the margin is not safe (3 marks)", 3),
   ("Azimuth effect = 1600 x 5/206 265 = 0.039 m = 39 mm (2 marks)", 2),
   ("Meaning: angular errors dominate in long headings; improve with gyro, better angular precision, more checks, shorter sides (2 marks)", 2)],
  """The independent errors add in quadrature: sigma = sqrt(20^2 + 20^2 + 35^2 + 35^2) = sqrt(3250) = 57 mm.
At about the 95 per cent level the error would be about 2 x 57 = 114 mm, which is a little more than the allowable 100 mm, so the proposed accuracy is just inadequate and the design must be improved (for example, the surface control to 15 mm and the underground traverses to 25 to 30 mm).
An azimuth error of 5 seconds over 1600 m gives a lateral displacement of 1600 m x 5 / 206 265 = 0.039 m = 39 mm, comparable with the whole underground error budget, which shows that the angular accuracy and the azimuth control are most important in a long tunnel. The design should include gyro-theodolite azimuth determinations at intervals, careful centring (forced centring), repeated angle observations in both faces and long traverse sides."""),
 it("Describe the final breakthrough procedure: the checks to be made before the headings meet, how the misclosure is determined and how it is used.", 6,
  [("Before breakthrough: re-observe the control and the underground traverses, joint survey of both headings, verify levels, inform the contractor about the remaining distance and expected offsets (2 marks)", 2),
   ("After breakthrough: measure the lateral, vertical and length misclosure between the two axes using a joint traverse through the opening (2 marks)", 2),
   ("Use: compare with tolerance; adjust the alignment of the remaining lining/ road with a smooth correction; record and report (2 marks)", 2)],
  """Before the headings meet (for example 50 to 100 m apart) the control networks and the underground traverses from both ends are re-observed and checked, a joint survey is made with both teams and levels are run again, so that any gross error is found early, and the expected offset is given to the contractor. After breakthrough a traverse through the opening connects the two axes and gives the lateral, vertical and length differences; these are compared with the tolerance. If they are within the tolerance, the small difference is absorbed by a gradual adjustment of the alignment over the remaining length of the lining and roadway; the results and the adjustment are recorded in the survey report."""),
])

C3 = """CASE STUDY 3: Setting out a road curve
A fictional road realignment uses a simple circular curve of radius 250 m with a deflection angle of 36 degrees. The chainage of the point of intersection (PI) is 2250.00 m. Pegs are to be set at 20 m intervals (chainages that are multiples of 20 m) using the deflection angle method with a total station at the beginning of the curve (T1)."""
Q += case_new(GROUP_TAG, 3, T, C3, items=[
 it("Calculate the tangent length, curve length, and the chainages of T1 and T2.", 7,
  [("T = R tan(delta/2) = 250 tan 18 = 81.23 m (2 marks)", 2),
   ("L = R x delta = 157.08 m (2 marks)", 2),
   ("Chainage T1 = 2250.00 - 81.23 = 2168.77 m (1.5 marks)", 1.5),
   ("Chainage T2 = 2168.77 + 157.08 = 2325.85 m (1.5 marks)", 1.5)],
  """Tangent length T = R tan(delta / 2) = 250 x tan 18 degrees = 81.23 m. Length of curve L = R x delta (in radians) = 250 x 36 x pi / 180 = 157.08 m. Chainage of T1 = 2250.00 - 81.23 = 2168.77 m. Chainage of T2 = 2168.77 + 157.08 = 2325.85 m."""),
 it("Prepare a table of the deflection angles from T1 for the pegs at 20 m intervals (use delta = 1718.9 x c / R minutes for a chord c, or c / (2R) in radians) and show how the final check works.", 12,
  [("First peg at 2180: sub-chord 11.23 m, deflection 1 degree 17 min 13 s (3 marks)", 3),
   ("Full-chord deflection 20 m: 2 degrees 17 min 30.6 s each; cumulative angles 3 34 43, 5 52 14, 8 09 44, 10 27 15, 12 44 46, 15 02 16, 17 19 47 for pegs 2200 to 2320 (5 marks)", 5),
   ("Last sub-chord 2320 to T2 = 5.85 m, deflection 0 degrees 40 min 13 s (2 marks)", 2),
   ("Check: final deflection = delta/2 = 18 degrees 00 min 00 s and the chord/ distance to T2 measured (2 marks)", 2)],
  """The deflection angle for a chord c is delta = c / (2R) radians = (c / 500) x 57.2958 degrees.
First peg: chainage 2180; sub-chord = 2180 - 2168.77 = 11.23 m; deflection = 11.23 / 500 rad = 1 degree 17 min 13 s.
Each full 20 m chord has a deflection of 20 / 500 rad = 2 degrees 17 min 31 s (2.2918 degrees). Cumulative deflections from T1: 2200: 3 34 43; 2220: 5 52 14; 2240: 8 09 44; 2260: 10 27 15; 2280: 12 44 46; 2300: 15 02 16; 2320: 17 19 47.
Last sub-chord from 2320 to T2 (2325.85) is 5.85 m, giving 5.85 / 500 rad = 0 degrees 40 min 13 s, and the final cumulative deflection to T2 is 18 degrees 00 min 00 s = delta / 2, which is the check. In the field the tangent is backsighted with the instrument at T1 and each peg is fixed by turning the cumulative angle and measuring the chord from the previous peg; the measured distance from T1 to T2 should equal the long chord of 2R sin 18 = 154.5 m."""),
 it("Describe how vertical alignment and earthwork will be controlled during the construction of the road, and give two reasons for the use of transition (spiral) curves at the ends of the circular curve.", 6,
  [("Vertical: levelling of centreline and cross-sections, setting profile boards/ stakes with cut-fill, checks of formation levels (3 marks)", 3),
   ("Transition curves: gradual change of curvature and superelevation, comfort and safety; space for the build-up of cant/ widening (any two) (3 marks)", 3)],
  """Centreline levels are taken at every peg and at breaks of slope and cross-sections are measured; formation levels are calculated from the design grade, and cut or fill values are marked on the stakes or profile boards. Earthworks are checked at stages with levelling, and final formation and sub-base levels are verified before surfacing; as-built cross-sections are used to calculate payment volumes.
A transition curve is used between the straight and the circular curve because it gives a gradual change of curvature, so that vehicles do not suffer a sudden lateral acceleration; and it provides a length over which the superelevation (banking) and any widening of the carriageway can be introduced smoothly, improving safety and comfort, especially on mountain roads."""),
])
C4 = """CASE STUDY 4: Survey for a river bridge
A fictional road bridge is to cross a river of about 140 m width. The two banks cannot be crossed to measure the width directly. A baseline AB of 120.00 m is measured on the near bank, parallel to the river. From A the angle between AB and the line to a target C on the far bank is 62 degrees 10 minutes; from B the angle between BA and BC is 71 degrees 25 minutes."""
Q += case_new(GROUP_TAG, 4, T, C4, items=[
 it("Calculate the lengths AC and BC and the perpendicular distance of C from the baseline (the river width). Estimate the effect of an angular error of 10 seconds in each angle on the result.", 10,
  [("Angle at C = 180 - 62 10' - 71 25' = 46 degrees 25 minutes (1.5 marks)", 1.5),
   ("Sine rule: AC = 120 sin 71 25'/ sin 46 25' = 157.02 m; BC = 120 sin 62 10'/ sin 46 25' = 146.50 m (3 marks)", 3),
   ("Width = AC sin 62 10' = 138.86 m (2.5 marks)", 2.5),
   ("Effect of 10 seconds: width changes about 9-10 mm per angle, combined about 13 mm; hence angles must be measured accurately; baseline error also matters (3 marks)", 3)],
  """Angle at C = 180 degrees - 62 degrees 10 minutes - 71 degrees 25 minutes = 46 degrees 25 minutes. By the sine rule AC = AB sin B / sin C = 120.00 x sin 71 25 / sin 46 25 = 157.02 m and BC = AB sin A / sin C = 120.00 x sin 62 10 / sin 46 25 = 146.50 m.
The perpendicular distance of C from the baseline (width of the river if the baseline is parallel to the bank) = AC x sin A = 157.02 x sin 62 10 = 138.86 m.
Effect of angular errors: if angle A has an error of 10 seconds the width changes by about 10 mm, and if angle B has the same error it changes by about 9 mm, so together (independent errors) about 13 mm. This is small compared with the 138.86 m width but shows that the accuracy of the angles and of the baseline length must be consistent with the accuracy needed to place the abutments (a few centimetres); a longer baseline or a check from a third station improves the geometry."""),
 it("Describe the surveys needed at the bridge site before design and for the construction stage (topographic, river cross-section and levels, setting out of abutments and piers).", 9,
  [("Topographic survey of the bridge site, approach roads, contours; control points on both banks (3 marks)", 3),
   ("River: cross-sections, bed profile, high flood level marks from flood evidence and gauge data, soundings by echo sounder/ levelling (3 marks)", 3),
   ("Construction: setting out of piers/ abutments by intersection or total station/ GNSS from control, checks with distances, levels of bearings, verticality, as-built survey (3 marks)", 3)],
  """Design stage: a topographic survey of the site and approach roads at a large scale (for example 1:500) tied to control points on both banks; cross-sections of the river at the bridge axis and some distance upstream and downstream, with the bed profile measured by levelling or an echo sounder; the highest flood level found from marks on the banks, local information and the gauge records, because the bridge soffit must be above it; and the long section of the road on each side.
Construction stage: abutments and piers are set out from the bank control using a total station or GNSS by the intersection method (angles from two control points) or polar method, checking by measured distances; piers in the river may be set out from both banks with a check by a third direction. The levels of bearings, the verticality and the span lengths are checked during construction, and an as-built survey of the finished structure is made for records."""),
 it("Explain how the survey accuracy for setting out is decided and give two common sources of error when working across a river.", 6,
  [("Accuracy: from design tolerance (span length, expansion joints), usually the setting-out error should be a third or less of tolerance; select method/ instruments to match (3 marks)", 3),
   ("Sources: refraction over water for EDM and angles, heat shimmer, unstable ground/ boat movement, poor geometry of intersection, tape not usable (any two) (3 marks)", 3)],
  """The accuracy required is taken from the design tolerance for the structure, for example the allowed error in the span length and in the position of the bearings; the surveyor normally aims for a setting-out error of about one third (or less) of that tolerance, then chooses a method, instrument and number of repetitions that can achieve it, and checks it by an independent measurement.
Typical error sources across a river are: atmospheric refraction and heat shimmer over water, which affect angles and distances; poor intersection geometry (angle at the target less than about 30 degrees); movement of the observer or boat when measuring over water; and long distances that cannot be taped, so that EDM constants, prism constants and the atmospheric corrections must be applied carefully."""),
])

C5 = """CASE STUDY 5: Monitoring a landslide above a village
A fictional active landslide above a village has cracks on the slope and several houses are at risk. The district asks the survey team to design a monitoring system. Reflector prisms were set on three unstable points and observed from a stable station every 10 days. For one prism the coordinates (E, N, H) in metres were: day 0: 5000.000, 8000.000, 2500.000; day 10: 5000.012, 7999.988, 2499.980; day 20: 5000.045, 7999.940, 2499.905. The observation standard error of each coordinate is about 3 mm."""
Q += case_new(GROUP_TAG, 5, T, C5, items=[
 it("Design the monitoring network: stable reference points, monitoring points, instruments and the frequency of observations, and explain why reference points must be checked.", 8,
  [("Reference stations on stable ground outside the landslide, at least 3-4 for checking each other, forced-centring pillars (2 marks)", 2),
   ("Monitoring points: prisms/ markers on the slide mass (head, flanks, toe), cracks gauged by tape/ crack meters; plus GNSS stations/ inclinometers (2 marks)", 2),
   ("Instruments: robotic total station, GNSS, levelling, UAV/ InSAR for area coverage (2 marks)", 2),
   ("Frequency: more often during rainy season/ after movement; reference points checked from each other or by GNSS to confirm they have not moved (2 marks)", 2)],
  """Reference points: three or four pillars with forced centring are built on stable ground well outside the landslide area and observed against each other (by total station or static GNSS) at regular intervals, because all displacements are measured relative to them; if a reference point itself moved, the displacements of the slope would be wrongly calculated.
Monitoring points: prisms or targets are fixed on the moving mass (near the head scarp, on the flanks and at the toe), together with simple crack gauges across the main cracks and, if funds permit, inclinometers and extensometers for movements below the surface and GNSS receivers for continuous monitoring.
Instruments and frequency: a total station (a robotic one can observe automatically), precision levelling for heights, GNSS for continuous or periodic positions, and UAV or satellite radar (InSAR) data for the whole slope. Observations are made at fixed intervals (for example every 10 days) and much more frequently during the monsoon or when movement speeds up."""),
 it("Calculate the horizontal and three-dimensional displacements between day 0 and day 10 and between day 10 and day 20, and the velocities in mm/day. State whether the movement is significant and what the trend indicates.", 10,
  [("Day 0 to 10: dE = +12 mm, dN = -12 mm, dH = -20 mm; horizontal 17.0 mm, 3D 26.2 mm; 2.6 mm/day (3 marks)", 3),
   ("Day 10 to 20: dE = +33 mm, dN = -48 mm, dH = -75 mm; horizontal 58.2 mm, 3D 95.0 mm; 9.5 mm/day (3 marks)", 3),
   ("Significance: standard error of a displacement about 3 x sqrt(2) = 4.2 mm per coordinate; movements well above (2.5 x error) so significant (2 marks)", 2),
   ("Trend: velocity increased nearly four times, acceleration -> alert (2 marks)", 2)],
  """Day 0 to day 10: dE = +12 mm, dN = -12 mm, dH = -20 mm. Horizontal displacement = sqrt(12^2 + 12^2) = 17.0 mm; 3D displacement = sqrt(12^2 + 12^2 + 20^2) = 26.2 mm; velocity = 26.2 / 10 = 2.6 mm/day.
Day 10 to day 20: dE = +33 mm, dN = -48 mm, dH = -75 mm. Horizontal = sqrt(33^2 + 48^2) = 58.2 mm; 3D = sqrt(33^2 + 48^2 + 75^2) = 95.0 mm; velocity = 95.0 / 10 = 9.5 mm/day.
Significance: each coordinate has a standard error of 3 mm, so the difference between two epochs has a standard error of 3 x sqrt(2) = 4.2 mm; the changes (up to 75 mm) are many times larger, so the movement is real, and even the first interval (12 to 20 mm) is above about 2.5 times the error.
Trend: the movement is mainly downhill (south-east and down) and its speed has risen nearly fourfold in 10 days, which is an accelerating landslide and a warning sign that failure may be approaching."""),
 it("Propose an alert system for the village based on the monitoring data and rainfall, with example thresholds and the actions for each level, and explain how survey data would be reported.", 7,
  [("Levels (green, yellow, orange, red) with velocity thresholds (e.g. above 2 mm/day watch, above 10 mm/day warning, above 50 mm/day evacuate) - the example thresholds must be calibrated on the site (3 marks)", 3),
   ("Combine with rainfall threshold and cracks/ pore-pressure; automatic alarm; decision by geologists and district disaster committee (2 marks)", 2),
   ("Reporting: displacement-time graphs, maps of vectors, report quickly, maintain the record (2 marks)", 2)],
  """A simple alert scheme uses velocity thresholds on the monitored points, calibrated for the site by geologists: for example Green (below about 2 mm/day) routine observation; Yellow (2 to 10 mm/day) increase observation frequency and prepare; Orange (10 to 50 mm/day, as now at 9.5 mm/day and rising) warn residents, prepare evacuation and restrict access; Red (above about 50 mm/day or sudden acceleration) evacuate. These numbers are only examples and must be set with experts who know the slope.
The movement data are combined with rainfall (for example heavy rain forecast or measured), crack growth and spring or water-level data, an automatic alarm can be triggered from continuous GNSS or robotic total station data, and the district disaster management committee decides on evacuation with the geologists' advice.
Reporting: the survey team plots displacement-time graphs and displacement vector maps after each observation and sends a short report to the district immediately, keeps all data in a database and updates the landslide hazard map."""),
])

C6 = """CASE STUDY 6: Subdividing a land parcel
A fictional land owner wants to divide a parcel ABCD into two parts of equal area by a straight line from corner A to a point E on side DC. The plane coordinates (E, N in metres) of the corners are A (0, 0), B (80, 5), C (95, 60) and D (30, 75). The surveyor must also prepare the documents for registration of the new parcels."""
Q += case_new(GROUP_TAG, 6, T, C6, items=[
 it("Calculate the area of the parcel by the coordinate method and in acres.", 7,
  [("Cross-products: A-B: 0; B-C: 80x60 - 95x5 = 4325; C-D: 95x75 - 30x60 = 5325; D-A: 0 (3 marks)", 3),
   ("Twice the area = 9650, area = 4825 m2 (2 marks)", 2),
   ("= 0.4825 ha = 1.19 acres (2 marks)", 2)],
  """Using the cross-products x_i y_(i+1) - x_(i+1) y_i: A to B: 0 x 5 - 80 x 0 = 0; B to C: 80 x 60 - 95 x 5 = 4325; C to D: 95 x 75 - 30 x 60 = 5325; D to A: 30 x 0 - 0 x 75 = 0. Total = 9650, so area = 9650 / 2 = 4825 m2 = 0.4825 ha = 1.19 acres (1 acre = 4046.9 m2)."""),
 it("Calculate the position of point E on DC so that the line AE divides the parcel into two equal areas. Give the coordinates of E and the distance DE and the length AE.", 10,
  [("Area of triangle ACD = 2662.5 m2 (area of triangle ABC = 2162.5 m2) (3 marks)", 3),
   ("Required area of triangle ADE = 2412.5 m2, so DE/DC = 2412.5/2662.5 = 0.906 (3 marks)", 3),
   ("E = D + 0.906 (C - D) = (88.90, 61.41); DE = 0.906 x 66.71 = 60.44 m (2 marks)", 2),
   ("AE = sqrt(88.90^2 + 61.41^2) = 108.0 m (2 marks)", 2)],
  """Half of the area is 4825 / 2 = 2412.5 m2. The diagonal AC divides the parcel into triangle ABC (area 2162.5 m2) and triangle ACD (area 4825 - 2162.5 = 2662.5 m2). Since triangle ACD alone is larger than half of the parcel, the dividing line from A must meet DC. The triangle ADE has the same height from A as triangle ADC, so its area is proportional to DE: DE / DC = 2412.5 / 2662.5 = 0.906. DC = sqrt(65^2 + 15^2) = 66.71 m, so DE = 0.906 x 66.71 = 60.44 m. Coordinates of E = D + 0.906 (C - D) = (30 + 0.906 x 65, 75 - 0.906 x 15) = (88.90, 61.41). Length AE = sqrt(88.90^2 + 61.41^2) = 108.0 m. Check: area of triangle ADE = 0.5 x |30 x 61.41 - 88.90 x 75| = 2412.5 m2, which is half of the parcel."""),
 it("Describe the field and office steps for subdividing the parcel and updating the land records, including how disputes about boundaries are avoided.", 8,
  [("Field: check existing boundary marks and control, set out E and the dividing line, place new boundary markers, measure and check closing/ areas (3 marks)", 3),
   ("Office: compute the areas, prepare the plan, report; submit to the land authority for approval and update of cadastral map and land register/ thram (3 marks)", 3),
   ("Disputes: consult both owners and neighbours in the field, signed agreement/ witness, use national coordinates/ control, accurate monuments (2 marks)", 2)],
  """Field: the surveyor first verifies the existing boundary marks of ABCD from the registered cadastral map and the national control, then computes and sets out point E and the line AE with a total station, places durable boundary markers at E (and checks that the two new parcels close and give the expected areas by measuring and recomputing them from the field coordinates), and records the work.
Office: the final coordinates and areas of the two new parcels are computed and a subdivision plan is prepared and submitted to the competent land authority (in Bhutan the National Land Commission Secretariat and its offices) for approval; after approval the cadastral map and the land register (thram) are updated and new registration documents issued, following the Land Act and its rules.
Avoiding disputes: the owners and the neighbours are present when the boundary is shown and agree in writing on the line (with witnesses); the new markers are tied to the national control system so that they can be re-established; and copies of the plan and coordinates are given to the owners."""),
])
C7 = """CASE STUDY 7: Storage capacity survey of a small reservoir
A fictional small reservoir behind an irrigation dam was surveyed. The area enclosed by contours at 2 m intervals is: RL 2000 m: 0; RL 2002 m: 12 000 m2; RL 2004 m: 38 000 m2; RL 2006 m: 85 000 m2; RL 2008 m: 150 000 m2 (full supply level). The annual sediment inflow is estimated at 15 000 m3 per year."""
Q += case_new(GROUP_TAG, 7, T, C7, items=[
 it("Calculate the storage volume up to full supply level by the trapezoidal formula and by Simpson's (prismoidal) rule and comment on the difference.", 10,
  [("Trapezoidal: V = 2 x [(0 + 12 000)/2 + (12 000 + 38 000)/2 + (38 000 + 85 000)/2 + (85 000 + 150 000)/2] = 420 000 m3 (3.5 marks)", 3.5),
   ("Simpson: V = (2/3)[0 + 4 x 12 000 + 2 x 38 000 + 4 x 85 000 + 150 000] = 409 333 m3 (4 marks)", 4),
   ("Comment: trapezoidal overestimates for concave-up area-elevation curve, difference about 10 700 m3 (2.5 per cent); Simpson better for four intervals; the conical formula gives about 407 400 m3 (2.5 marks)", 2.5)],
  """Trapezoidal formula: V = h [A0/2 + A1 + A2 + A3 + A4/2] = 2 x [0 + 12 000 + 38 000 + 85 000 + 75 000] = 2 x 210 000 = 420 000 m3.
Simpson's (prismoidal) rule for four intervals: V = (h / 3) [A0 + 4 A1 + 2 A2 + 4 A3 + A4] = (2 / 3) x [0 + 48 000 + 76 000 + 340 000 + 150 000] = (2 / 3) x 614 000 = 409 333 m3.
Comment: the trapezoidal method treats the water between two contours as a solid whose area changes linearly, which overestimates the volume when the area increases faster with height (as in a valley); here it is about 10 700 m3, or 2.6 per cent, larger. Simpson's rule fits a curve through the areas and is more accurate. The cone-frustum formula gives about 407 400 m3, close to Simpson's result, which is the best estimate."""),
 it("Calculate how many years it would take for sediment to fill the reservoir at the given inflow rate, and for the live storage if 20 per cent of the volume is dead storage. Explain how a repeat survey would be used to measure sedimentation.", 8,
  [("Years to fill = 409 333/15 000 = 27.3 years (2 marks)", 2),
   ("With 20 per cent dead storage, live storage = 0.8 x 409 333 = 327 467 m3, used up in 327 467/15 000 = 21.8 years if all sediment settles in it (3 marks)", 3),
   ("Repeat survey: echo-sounder/ levelling cross-sections or bathymetry, same control, compare area-capacity curves, volume lost per year (3 marks)", 3)],
  """Time for sediment to fill the whole reservoir = 409 333 / 15 000 = 27.3 years. If 20 per cent of the volume is dead storage, the live storage is 0.8 x 409 333 = 327 467 m3, and if all sediment settles in the live zone the live storage would be used up in 327 467 / 15 000 = 21.8 years (in reality sediment first fills the dead storage at the dam, so the loss of live storage starts later).
A repeat survey after some years is made with the same control points: the submerged part is measured with an echo sounder and GNSS (or cross-sections), the exposed part with levelling or UAV, and a new area-elevation curve and volume are computed. The difference between the original and new capacities gives the sediment volume deposited, and dividing by the number of years gives the annual rate, which is compared with the design estimate and used to plan sediment flushing or catchment treatment."""),
 it("Describe the field work and the equipment needed for the underwater part of the survey and give the quality checks that should be applied.", 7,
  [("Equipment: boat, single-beam echo sounder (or small multibeam), GNSS RTK receiver, motion sensor if required, water-level gauge, software (3 marks)", 3),
   ("Procedure: run planned lines at 10-20 m spacing across the lake, log depth and position, reduce to a common datum with water level and transducer draft (2 marks)", 2),
   ("Checks: bar check/ sound velocity calibration, crosslines, comparison at intersections, tide gauge (2 marks)", 2)],
  """Equipment: a small boat, a single-beam echo sounder with transducer fixed on the side, a GNSS RTK receiver for positioning (its antenna above the transducer), a water-level gauge on the shore, a bar-check plate or sound velocity probe, and survey software that logs depths with positions.
Procedure: plan the survey lines across the reservoir at a spacing suited to the lake size (for example 10 to 20 m), drive the boat at constant slow speed, log depth and position together, and reduce every sounding to a level (RL) using the water level at the time and the transducer draft. Shallow edges are completed by levelling or total station or drone.
Quality checks: the echo sounder is calibrated by a bar check or by measuring the sound velocity, some cross lines are run at right angles to the main lines and the depths at the intersections compared (a few cm difference is acceptable), the GNSS accuracy is checked on a known point, and the results are compared with the earlier survey where the bed has not changed."""),
])

C8 = """CASE STUDY 8: Mapping a village with a UAV
A fictional dzongkhag office needs a 1:1000 base map and an orthophoto of a village area of 4 km2 using a small UAV. The camera has 5472 x 3648 pixels, focal length 8.8 mm and pixel size 2.4 micrometres. A ground sample distance (GSD) of 5 cm is wanted. Six independent check points were measured by GNSS RTK and the differences (UAV model minus GNSS) in metres were: dE = +0.04, -0.03, +0.05, -0.02, +0.03, -0.06; dN = +0.02, +0.05, -0.04, +0.03, -0.05, +0.01; dH = +0.07, -0.05, +0.09, -0.06, +0.08, -0.04."""
Q += case_new(GROUP_TAG, 8, T, C8, items=[
 it("Calculate the flying height for a GSD of 5 cm, the ground footprint of an image, and the spacing of exposures and flight lines for 80 per cent forward and 70 per cent side overlap (flight direction along the short side). Estimate the number of photographs per flight line for a 2 km long block.", 10,
  [("H = GSD x f/pixel = 0.05 x 8.8/0.0024 = 183 m (3 marks)", 3),
   ("Footprint = 273.6 m x 182.4 m (2 marks)", 2),
   ("Exposure spacing = 0.2 x 182.4 = 36.5 m; line spacing = 0.3 x 273.6 = 82.1 m (3 marks)", 3),
   ("Photos per line = 2000/36.5 = about 55-56 (2 marks)", 2)],
  """Flying height H = GSD x f / pixel size = 0.05 m x 8.8 mm / 0.0024 mm = 183 m above ground. Footprint = 5472 x 0.05 = 273.6 m (long side) by 3648 x 0.05 = 182.4 m (short side). With flights along the short side, the exposure spacing for 80 per cent forward overlap = 182.4 x 0.20 = 36.5 m and the line spacing for 70 per cent side overlap = 273.6 x 0.30 = 82.1 m. A 2 km line needs about 2000 / 36.5 = 55 exposures (and a few extra at each end), so 56 photographs per line is a sensible plan; a 2 km x 2 km block needs about 25 flight lines."""),
 it("Calculate the horizontal and vertical RMSE of the check points and discuss whether the result meets the requirement of 1:1000 mapping (plottable error 0.25 mm). Suggest how the vertical accuracy could be improved.", 9,
  [("RMSE_E = 4.1 cm, RMSE_N = 3.7 cm; horizontal RMSE = sqrt(4.1^2 + 3.7^2) = 5.5 cm (3 marks)", 3),
   ("RMSE_H = 6.7 cm (2 marks)", 2),
   ("Comparison: 1:1000 plottable error = 0.25 mm x 1000 = 0.25 m; accuracy of 5.5 cm is well within (2 marks)", 2),
   ("Improvement: more/ better distributed GCPs, RTK/ PPK, higher overlap, camera calibration, cross flight lines, check georeferencing; also note only 6 checkpoints is few (2 marks)", 2)],
  """RMSE_E = sqrt((0.04^2 + 0.03^2 + 0.05^2 + 0.02^2 + 0.03^2 + 0.06^2) / 6) = 0.041 m; RMSE_N = sqrt((0.02^2 + 0.05^2 + 0.04^2 + 0.03^2 + 0.05^2 + 0.01^2) / 6) = 0.037 m; horizontal RMSE = sqrt(0.041^2 + 0.037^2) = 0.055 m. RMSE_H = sqrt((0.07^2 + 0.05^2 + 0.09^2 + 0.06^2 + 0.08^2 + 0.04^2) / 6) = 0.067 m.
For a 1:1000 map the plottable error is 0.25 mm x 1000 = 0.25 m, so the horizontal accuracy of about 5.5 cm and the vertical accuracy of about 7 cm are comfortably within the requirement (and also in line with the GSD of 5 cm). The test used only six checkpoints, which is fewer than the usual 20 to 30 recommended by accuracy standards, so more points would be used to confirm the result in the real project.
Vertical accuracy can be improved with more and better distributed ground control points (including at different heights), RTK or PPK-enabled UAV positioning, higher overlap, crossing flight lines, careful camera calibration and a check of the geoid model used for heights."""),
 it("Describe the flight planning, field control and processing workflow, and the safety and legal arrangements to be made before flying.", 6,
  [("Flight plan, GCP layout (targets painted/ marked, measured by RTK/ static), weather and light, battery planning, flying in blocks (2 marks)", 2),
   ("Processing: image alignment (SfM), bundle adjustment with GCPs, dense cloud, DSM/ DTM, orthomosaic, contours, QC with check points (2 marks)", 2),
   ("Safety/ legal: permission from aviation authority, airspace restriction, visual line of sight, notifying communities, insurance, trained pilot, privacy (2 marks)", 2)],
  """Planning: plan the flight lines on the map with the calculated overlaps, split the area into blocks that can be flown on one battery, choose dry and calm weather with good light, and mark ground control points (painted or paper targets) evenly over the area and at the edges, measured with RTK or static GNSS, with some kept as independent checkpoints.
Processing: align the photographs by structure-from-motion, adjust the block with the control points, build a dense point cloud, classify ground points and make a DSM and DTM, produce an orthomosaic and contours or detail by digitising, and check the results with the independent checkpoints.
Safety and legal: obtain approval from the aviation and other authorities for the flights and respect restricted airspace, keep the UAV in visual line of sight with a trained pilot, tell the local community, avoid flying over people and private compounds without consent, and follow rules on data and privacy."""),
])

C9 = """CASE STUDY 9: Land cover mapping and accuracy assessment
A fictional district forestry and survey office produced a land-cover map with three classes (forest, agriculture, built-up) from satellite images. The map was checked with 260 reference points. The confusion matrix (rows: map class; columns: reference class) is:
Forest: 85 forest, 5 agriculture, 10 built-up.
Agriculture: 8 forest, 70 agriculture, 12 built-up.
Built-up: 4 forest, 6 agriculture, 60 built-up."""
Q += case_new(GROUP_TAG, 9, T, C9, items=[
 it("Calculate the overall accuracy, the user's accuracy and the producer's accuracy of each class.", 10,
  [("Overall accuracy = (85 + 70 + 60)/260 = 82.7 per cent (3 marks)", 3),
   ("User's accuracy (map class rows): forest 85/100 = 85 per cent; agriculture 70/90 = 77.8 per cent; built-up 60/70 = 85.7 per cent (3.5 marks)", 3.5),
   ("Producer's accuracy (reference columns): forest 85/97 = 87.6 per cent; agriculture 70/81 = 86.4 per cent; built-up 60/82 = 73.2 per cent (3.5 marks)", 3.5)],
  """Total = 260 reference points. Overall accuracy = sum of diagonal / total = (85 + 70 + 60) / 260 = 215 / 260 = 82.7 per cent.
User's accuracy (reliability: of the places mapped as a class, how many truly are that class) = diagonal / row total: forest 85 / 100 = 85.0 per cent; agriculture 70 / 90 = 77.8 per cent; built-up 60 / 70 = 85.7 per cent.
Producer's accuracy (how much of the true class was mapped correctly) = diagonal / column total; column totals are forest 97, agriculture 81 and built-up 82: forest 85 / 97 = 87.6 per cent; agriculture 70 / 81 = 86.4 per cent; built-up 60 / 82 = 73.2 per cent."""),
 it("Calculate the kappa coefficient and explain what it measures and what the confusion matrix shows about the weak points of the map.", 9,
  [("Chance agreement pe = sum(row total x column total)/N^2 = (100x97 + 90x81 + 70x82)/67 600 = 0.336 (3 marks)", 3),
   ("Kappa = (0.827 - 0.336)/(1 - 0.336) = 0.74 (3 marks)", 3),
   ("Meaning: agreement beyond chance, 0.74 = substantial agreement (1.5 marks)", 1.5),
   ("Weak points: built-up under-mapped (73 per cent producer's accuracy; confusion with forest and agriculture), agriculture over-mapped (user's 78 per cent) (1.5 marks)", 1.5)],
  """Expected chance agreement pe = (100 x 97 + 90 x 81 + 70 x 82) / 260^2 = (9700 + 7290 + 5740) / 67 600 = 22 730 / 67 600 = 0.336. Kappa = (po - pe) / (1 - pe) = (0.827 - 0.336) / (1 - 0.336) = 0.739, about 0.74.
Kappa measures how much better the map agrees with the reference than would be expected by chance; 0.74 is usually described as substantial agreement.
The matrix shows that the agriculture class has the lowest user's accuracy (78 per cent), because 20 of 90 mapped agricultural points belong to other classes (mostly built-up, 12); and that built-up land has the lowest producer's accuracy (73 per cent), meaning about a quarter of true built-up land is mapped as forest (10) or agriculture (12) - for example small houses within fields and trees - so the map underestimates built-up area."""),
 it("Explain how the map could be improved and how the sample of reference points should be designed to be a valid test.", 6,
  [("Improve: higher resolution images (e.g. 10 m imagery, texture/ object-based classification), multi-date imagery, terrain/ NDVI/ other features, training data, more classes (3 marks)", 3),
   ("Sample design: independent of training data, random/ stratified, enough points per class (at least 50), reference data of higher quality (field/ high-resolution image) (3 marks)", 3)],
  """Improving the map: use images with better spatial resolution or add texture and shape information (object-based classification) to separate small houses from vegetation; use several dates (seasonal changes help to separate agriculture from forest); add NDVI and terrain data; collect more training samples in the confused areas; and apply a post-classification filter.
Sample design: the reference points must be independent of the training data, chosen by stratified random sampling so that every class is represented with enough points (a common rule of thumb is at least 50 per class), and labelled with higher-quality information such as field visits or very high-resolution images from about the same date; the sampling and labelling method is reported with the accuracy."""),
])
C10 = """CASE STUDY 10: Choosing a site for a new school by GIS analysis
A fictional dzongkhag plans a new school in a hill area. Three candidate sites A, B and C have been scored from 1 (poor) to 9 (best) for four criteria using a GIS: slope (stable gentle ground), distance to road, distance to river (flood safety) and land use (use of non-agricultural land). The weights agreed by the planning committee are slope 0.35, distance to road 0.25, distance to river 0.20 and land use 0.20.
Scores (slope, road, river, land use): Site A: 9, 3, 7, 5; Site B: 7, 7, 5, 9; Site C: 5, 9, 9, 3."""
Q += case_new(GROUP_TAG, 10, T, C10, items=[
 it("Calculate the weighted suitability score of each site and rank them. Explain the weighted overlay method.", 9,
  [("Site A = 0.35x9 + 0.25x3 + 0.20x7 + 0.20x5 = 6.30 (2 marks)", 2),
   ("Site B = 0.35x7 + 0.25x7 + 0.20x5 + 0.20x9 = 7.00 (2 marks)", 2),
   ("Site C = 0.35x5 + 0.25x9 + 0.20x9 + 0.20x3 = 6.40 (2 marks)", 2),
   ("Ranking B (7.00), C (6.40), A (6.30); weighted overlay: reclassify each layer to a common scale, multiply by weights (sum 1) and add (3 marks)", 3)],
  """Weighted score = sum of (weight x score). Site A: 0.35 x 9 + 0.25 x 3 + 0.20 x 7 + 0.20 x 5 = 3.15 + 0.75 + 1.40 + 1.00 = 6.30. Site B: 0.35 x 7 + 0.25 x 7 + 0.20 x 5 + 0.20 x 9 = 2.45 + 1.75 + 1.00 + 1.80 = 7.00. Site C: 0.35 x 5 + 0.25 x 9 + 0.20 x 9 + 0.20 x 3 = 1.75 + 2.25 + 1.80 + 0.60 = 6.40. The ranking is B (7.00), then C (6.40), then A (6.30).
In weighted overlay each input layer (slope, distance to road, distance to river, land use) is reclassified to the same suitability scale, multiplied by its weight (the weights add up to 1) and the layers are added cell by cell (raster) to give a suitability map; the best sites are those with the highest total."""),
 it("Test the sensitivity of the result: if the committee changes the weights to slope 0.20, road 0.40, river 0.20, land use 0.20, calculate the new scores and comment on the stability of the decision.", 8,
  [("A = 0.20x9 + 0.40x3 + 0.20x7 + 0.20x5 = 5.4 (2 marks)", 2),
   ("B = 0.20x7 + 0.40x7 + 0.20x5 + 0.20x9 = 7.0 (2 marks)", 2),
   ("C = 0.20x5 + 0.40x9 + 0.20x9 + 0.20x3 = 7.0 (2 marks)", 2),
   ("Comment: B and C now tie; the result depends on the weights, so sensitivity analysis, consult stakeholders and field visits (2 marks)", 2)],
  """With the new weights: Site A = 0.20 x 9 + 0.40 x 3 + 0.20 x 7 + 0.20 x 5 = 1.8 + 1.2 + 1.4 + 1.0 = 5.4. Site B = 1.4 + 2.8 + 1.0 + 1.8 = 7.0. Site C = 1.0 + 3.6 + 1.8 + 0.6 = 7.0.
Comment: site A drops further, but B and C now tie, so the choice between B and C depends on the weights given to road access and slope; this shows that the decision is not stable and the committee should discuss the weights, test other combinations, field-check the two sites (geology, land ownership, water supply, hazard) and consider the views of the community before deciding."""),
 it("Name the data layers and GIS operations needed to prepare the criteria maps (slope, distances, land use), and the limitations of the method.", 8,
  [("Data: DEM, road and river vector layers, land-use/ cadastral map, hazard (landslide/ flood) maps (2 marks)", 2),
   ("Operations: slope from DEM, Euclidean distance/ buffer, reclassify, overlay, raster calculator, exclude constraint areas (3 marks)", 3),
   ("Limitations: data accuracy and resolution, subjective weights/ scores, assumption of linear additive combination, missing factors, requires field verification (3 marks)", 3)],
  """Data: a digital elevation model (to derive slope), road and river layers, the land-use or cadastral map, and hazard maps for landslides and floods; the data must be in the same coordinate system.
Operations: derive a slope raster from the DEM; calculate distance rasters (Euclidean distance or buffers) from roads and rivers; reclassify every layer to the 1-9 scale; exclude constraint areas (steep slopes, protected areas, hazard zones) with a mask; then combine the layers with a weighted sum in the raster calculator and rank the candidate sites.
Limitations: the result depends on the accuracy and resolution of the input data, on subjective scores and weights, and on the assumption that factors can simply be added (a poor score in one factor may in reality rule out a site); other factors such as water supply, land ownership and the community's wishes are not included, so the best sites must be checked in the field."""),
])

C11 = """CASE STUDY 11: Land readjustment in a growing town
A fictional town plans to replan a built-up block of 200 m x 120 m (24 000 m2) in which small plots have no road access. Under the scheme all owners will contribute land: a 12 m wide road (200 m long) will cross the block along its length, 8 per cent of the block will be reserved for open space and public facilities, and the rest will be reorganised into 16 equal serviced plots of regular shape. The surveyors have to prepare the plan and the new boundaries."""
Q += case_new(GROUP_TAG, 11, T, C11, items=[
 it("Calculate the area of the road, the open space, the area available for the 16 plots, the area of each plot and the percentage of land each owner contributes on average.", 9,
  [("Road = 200 x 12 = 2400 m2 (2 marks)", 2),
   ("Open space = 0.08 x 24 000 = 1920 m2 (2 marks)", 2),
   ("Area for plots = 24 000 - 2400 - 1920 = 19 680 m2; each plot = 1230 m2 (3 marks)", 3),
   ("Contribution = 4320/24 000 = 18 per cent (2 marks)", 2)],
  """Road area = 200 m x 12 m = 2400 m2. Open space = 8 per cent of 24 000 = 1920 m2. Land for the plots = 24 000 - 2400 - 1920 = 19 680 m2, so each of the 16 plots has 19 680 / 16 = 1230 m2. The land given up for public purposes is 2400 + 1920 = 4320 m2, which is 4320 / 24 000 = 18 per cent of the original area, so each owner gives up on average 18 per cent of their land and receives a smaller serviced plot with road access."""),
 it("Design the plot layout: choose dimensions of the plots on each side of the road so that the 16 plots and the open space fit the block, and describe how the plots will be set out in the field from control points.", 9,
  [("Strip each side of the road = (120 - 12)/2 = 54 m deep and 200 m long (2 marks)", 2),
   ("8 plots per side, each 1230 m2 with depth 54 m, so frontage 22.78 m; 8 plots use 182.2 m of the 200 m (2 marks)", 2),
   ("Remaining 17.8 m x 54 m = 960 m2 at one end of each strip as open space (total 1920 m2, check) (1 mark)", 1),
   ("Setting out: control points, road centreline first, then plot corners by polar method/ offsets, check frontages and diagonals, permanent markers (3 marks)", 3),
   ("Records: coordinates and area table (1 mark)", 1)],
  """The road occupies the middle 12 m along the 200 m length, so on each side there is a strip 200 m long and (120 - 12) / 2 = 54 m deep (10 800 m2). Each plot needs 1230 m2, so with the full depth of 54 m its frontage is 1230 / 54 = 22.78 m. Eight plots use 8 x 22.78 = 182.2 m of the 200 m length, leaving 17.8 m x 54 m = 960 m2 at one end of each strip, which together make the required 1920 m2 of open space (check: 2 x 960 = 1920 m2).
Setting out: control points around the block are used to set out the road centreline and edges first; the plot corners are then set out from the control by the polar method with a total station (or by offsets from the road edge), the frontages, depths and diagonals are measured as checks, and permanent concrete markers are placed at the corners. All coordinates and areas are recorded in a plan and area table for the registration of the new plots."""),
 it("Explain the benefits and difficulties of land readjustment compared with compulsory acquisition and how the survey work contributes to a fair outcome.", 7,
  [("Benefits: no cash needed, owners share costs and benefits, roads and services provided, higher land value, planned layout (2 marks)", 2),
   ("Difficulties: owners' consent, valuation and fair exchange, time, dispute, need for accurate land records (2 marks)", 2),
   ("Survey contribution: accurate existing parcel boundaries and areas, transparent calculation of contributions and new plot areas, clear plans, markers and records (3 marks)", 3)],
  """Land readjustment does not require the government to buy the land with cash: owners share the cost of roads and public land by contributing a part of their plots, and in return receive serviced, regular plots whose value is usually higher. Compulsory acquisition removes land from the owners and requires large compensation. Difficulties are the need to obtain agreement of all the owners, the fair valuation of old and new plots, the time taken and the risk of boundary disputes where records are poor.
Survey work gives the basis for fairness: precise measurement of existing parcel boundaries and areas, transparent calculations of each owner's contribution and new plot area, plans that all owners can see, permanent markers for the new boundaries and a complete record of coordinates and areas to update the land register."""),
])

C12 = """CASE STUDY 12: Monitoring the settlement of a dam crest
A fictional embankment dam has four crest monitoring points P1 to P4 at 30 m spacing. Precise levelling from stable benchmarks was carried out at two epochs one year apart. The reduced levels (m) at epoch 1 were P1 1560.1230, P2 1560.1185, P3 1560.1220, P4 1560.1260; at epoch 2: P1 1560.1195, P2 1560.1100, P3 1560.1130, P4 1560.1235. The standard error of each level in each epoch is 1.0 mm."""
Q += case_new(GROUP_TAG, 12, T, C12, items=[
 it("Calculate the settlement of each point between the two epochs, and decide which settlements are statistically significant if the standard error of a difference is sqrt(2) x 1.0 mm and the test limit is twice that error.", 9,
  [("Settlements: P1 -3.5 mm, P2 -8.5 mm, P3 -9.0 mm, P4 -2.5 mm (3 marks)", 3),
   ("Standard error of difference = 1.41 mm; limit 2 x 1.41 = 2.8 mm (3 marks)", 3),
   ("Significant: P1, P2 and P3 exceed the limit; P4 (2.5 mm) is not significant (3 marks)", 3)],
  """Settlement = epoch 2 level - epoch 1 level: P1: 1560.1195 - 1560.1230 = -3.5 mm; P2: 1560.1100 - 1560.1185 = -8.5 mm; P3: 1560.1130 - 1560.1220 = -9.0 mm; P4: 1560.1235 - 1560.1260 = -2.5 mm.
The standard error of a difference is sqrt(2) x 1.0 = 1.41 mm, so the test limit (twice the error) is about 2.8 mm. P1, P2 and P3 have settled by more than this, so their movement is significant; P4 (2.5 mm) is inside the limit and cannot be regarded as a real movement. The largest settlement occurs near the middle of the crest (P2 and P3), which is typical of an embankment dam that is consolidating."""),
 it("Calculate the differential settlement between adjacent points and the angular distortion (1 in n) for P3-P4, and comment on the safety of the dam.", 8,
  [("Differences: P1-P2 5.0 mm, P2-P3 0.5 mm, P3-P4 6.5 mm (3 marks)", 3),
   ("P3-P4: 6.5 mm over 30 m = 1 in 4615 (3 marks)", 3),
   ("Comment: small, no cracking expected, but continue monitoring; compare with design limits and rate (2 marks)", 2)],
  """Differential settlement between neighbours: P1 and P2: 8.5 - 3.5 = 5.0 mm; P2 and P3: 9.0 - 8.5 = 0.5 mm; P3 and P4: 9.0 - 2.5 = 6.5 mm. Between P3 and P4 (30 m apart) the differential settlement of 6.5 mm gives an angular distortion of 6.5 / 30 000 = 1 in 4615.
Comment: a differential settlement of this size is very small, and the settlement rates (up to 9 mm a year) are typical for the first years of a new embankment. A dam would be concerned about a much larger or rapidly increasing settlement, transverse cracks on the crest or sudden changes, so the readings should be compared with the design predictions and limits and continued at regular intervals, with additional measurements after floods and earthquakes."""),
 it("Describe the design of a deformation monitoring survey for the dam: reference network, benchmarks, instruments, frequency and the analysis and reporting of results.", 8,
  [("Reference benchmarks on stable rock away from the dam; deep-anchored, checked against each other; (2 marks)", 2),
   ("Methods: precise levelling for vertical, total station/ GNSS for horizontal, collimation, plumb lines/ inclinometers, same procedure and instruments each epoch (3 marks)", 3),
   ("Frequency and analysis: initial then monthly/ yearly, after first filling, floods, earthquakes; adjustment, tests of significance, plots; report to dam safety engineers (3 marks)", 3)],
  """A network of reference benchmarks is built on stable rock away from the influence of the dam and its reservoir; they are tied together and tested at every epoch to prove that they have not moved. Monitoring points on the crest and downstream face are measured by precise levelling for the vertical movement and by total station or GNSS for horizontal movement, supported by inclinometers, piezometers and plumb lines inside the dam body; the same procedures, instruments and observers are used at every epoch so that errors are consistent.
The frequency is high at the beginning (during construction and first reservoir filling), then monthly or yearly when the dam behaves normally, with extra surveys after exceptional floods and earthquakes. Observations are adjusted by least squares, displacements and their significance are calculated as above, displacement-time graphs are plotted and results are compared with design limits and reported to the dam safety engineers."""),
])
C13 = """CASE STUDY 13: Adjusting a levelling loop for a water supply scheme
A fictional levelling line was run for a gravity water supply scheme as a closed loop from benchmark BM1 (RL 1850.000 m) through points A, B and C and back to BM1. The loop sections, lengths and observed rises (+) and falls (-) are: BM1 to A: 1.6 km, +5.4325 m; A to B: 2.1 km, -2.1190 m; B to C: 1.4 km, -8.2515 m; C to BM1: 1.3 km, +4.9185 m. The project specification allows a misclosure of 12 sqrt(K) mm, where K is the length of the loop in kilometres."""
Q += case_new(GROUP_TAG, 13, T, C13, items=[
 it("Calculate the misclosure of the loop and the allowable misclosure, and state whether the work is acceptable.", 7,
  [("Sum of rises and falls = +5.4325 - 2.1190 - 8.2515 + 4.9185 = -0.0195 m, misclosure -19.5 mm (3 marks)", 3),
   ("Loop length K = 6.4 km; allowable = 12 x sqrt(6.4) = 30.4 mm (2 marks)", 2),
   ("19.5 mm is smaller than 30.4 mm, so acceptable; adjustment follows (2 marks)", 2)],
  """Algebraic sum of the observed differences = +5.4325 - 2.1190 - 8.2515 + 4.9185 = -0.0195 m. A closed loop should sum to zero, so the misclosure is 19.5 mm (the computed end level is 19.5 mm too low). The loop length is K = 1.6 + 2.1 + 1.4 + 1.3 = 6.4 km, so the allowable misclosure is 12 x sqrt(6.4) = 30.4 mm. The actual misclosure (19.5 mm) is less than the allowable value, so the work is acceptable and the error may be distributed."""),
 it("Distribute the misclosure in proportion to section length, calculate the adjusted rises/ falls and the adjusted reduced levels of A, B and C.", 10,
  [("Correction rate = +19.5/6.4 = +3.05 mm per km (2 marks)", 2),
   ("Corrections: 4.88, 6.40, 4.27, 3.96 mm for the four sections (total 19.5 mm) (3 marks)", 3),
   ("Adjusted differences: +5.4374, -2.1126, -8.2472, +4.9225 (sum zero) (2 marks)", 2),
   ("RLs: A 1855.437, B 1853.325, C 1845.078 m, and back to BM1 1850.000 m (3 marks)", 3)],
  """Because errors in levelling accumulate with distance, the correction for each section is proportional to its length: rate = +19.5 mm / 6.4 km = +3.05 mm per km. Corrections: BM1-A 1.6 x 3.05 = +4.88 mm; A-B 2.1 x 3.05 = +6.40 mm; B-C 1.4 x 3.05 = +4.27 mm; C-BM1 1.3 x 3.05 = +3.96 mm (total +19.5 mm).
Adjusted differences: +5.4374, -2.1126, -8.2472 and +4.9225 m (the sum is exactly zero).
Adjusted reduced levels: A = 1850.000 + 5.4374 = 1855.437 m; B = 1855.4374 - 2.1126 = 1853.325 m; C = 1853.3248 - 8.2472 = 1845.078 m; and C + 4.9225 = 1850.000 m, which closes on BM1."""),
 it("Explain the field procedures that make levelling accurate and give four methods of reducing errors.", 8,
  [("Procedure: equal backsight/ foresight distances, staff held plumb on turning points, bubble level before each reading, readings of all three hairs, back and forth runs (4 marks)", 4),
   ("Errors reduced: collimation by equal sights/ two-peg test, curvature and refraction by equal sights and short sights, staff errors by checking and using even number of set-ups, temperature effects by working in early/ late hours (4 marks)", 4)],
  """Good practice: set the level midway between backsight and foresight (equal sight lengths of 30 to 50 m); keep the staff plumb on firm turning points; check that the bubble is central before each reading; read all three hairs as a check on the mean; run the line in both directions or close it in a loop; and keep records neat, with arithmetic checks.
Error control: collimation error is removed by equal sight lengths and checked with a two-peg test; curvature of the earth and refraction cancel when backsight and foresight distances are equal and sights are kept short and not close to the ground; zero error of the staff is removed by using an even number of set-ups; temperature effects and shimmer are reduced by working early in the morning or late in the afternoon and shading the instrument; settlement of the tripod or turning points is reduced by firm ground and quick reading."""),
])

C14 = """CASE STUDY 14: Transforming a local survey to the national grid
A fictional project was surveyed in a local rectangular system (x, y in metres) and must be converted to the national grid (E, N). Two points were measured in both systems: point 1: local (100.000, 100.000), national (500099.127, 3000100.872); point 2: local (400.000, 250.000), national (500397.815, 3000253.489). A 2D similarity (Helmert) transformation is used: E = E0 + a x - b y; N = N0 + b x + a y."""
Q += case_new(GROUP_TAG, 14, T, C14, items=[
 it("Explain why a local system must be transformed to the national system, and name the four parameters of the 2D similarity transformation.", 6,
  [("Reason: combine with other data/ maps, legal records, GIS integration, legal and cadastral requirements, avoid inconsistency (3 marks)", 3),
   ("Parameters: two translations (E0, N0), one rotation, one scale factor (a = s cos(theta), b = s sin(theta)) (3 marks)", 3)],
  """A local system cannot be combined with national maps, cadastral records, GIS layers or other projects unless it is transformed to the common national grid; otherwise, positions, areas and distances would not agree and the survey could not be used for legal or planning purposes. The 2D similarity transformation has four parameters: two translations (E0 and N0) that shift the origin, one rotation angle and one scale factor, which are combined in the coefficients a = s cos(theta) and b = s sin(theta)."""),
 it("Calculate a, b, the scale factor and rotation, and the translations E0 and N0 from the two common points. Transform the local point 3 (250.000, 420.000) to the national system.", 12,
  [("Differences: local dx = 300, dy = 150; national dE = 298.688, dN = 152.617 (2 marks)", 2),
   ("a = (dx dE + dy dN)/(dx^2 + dy^2) = 0.999991; b = (dx dN - dy dE)/(dx^2 + dy^2) = 0.008728 (4 marks)", 4),
   ("Scale = sqrt(a^2 + b^2) = 1.000029; rotation = atan(b/a) = 0.5000 degrees (2 marks)", 2),
   ("E0 = 500000.001; N0 = 3000000.000 (2 marks)", 2),
   ("Point 3: E = 500246.333; N = 3000422.178 (2 marks)", 2)],
  """Differences: local dx = 400 - 100 = 300.000 and dy = 250 - 100 = 150.000; national dE = 500397.815 - 500099.127 = 298.688 and dN = 3000253.489 - 3000100.872 = 152.617. dx^2 + dy^2 = 112 500.
a = (dx dE + dy dN) / (dx^2 + dy^2) = (300 x 298.688 + 150 x 152.617) / 112 500 = 0.999991.
b = (dx dN - dy dE) / (dx^2 + dy^2) = (300 x 152.617 - 150 x 298.688) / 112 500 = 0.008728.
Scale s = sqrt(a^2 + b^2) = 1.000029 (about 29 ppm); rotation = arctan(b / a) = 0.5000 degrees.
Translations from point 1: E0 = E1 - a x1 + b y1 = 500099.127 - 99.9991 + 0.8728 = 500000.001 m; N0 = N1 - b x1 - a y1 = 3000100.872 - 0.8728 - 99.9991 = 3000000.000 m.
Point 3: E = 500000.001 + 0.999991 x 250 - 0.008728 x 420 = 500246.333 m; N = 3000000.000 + 0.008728 x 250 + 0.999991 x 420 = 3000422.178 m."""),
 it("A third control point 3 (local 250.000, 420.000) was measured on the national system as E 500246.340, N 3000422.170. Calculate the residual of the transformation at this point and discuss the checks that should be made for a reliable transformation.", 7,
  [("Residuals dE = 500246.340 - 500246.333 = +0.007 m; dN = 3000422.170 - 3000422.178 = -0.008 m; total 0.011 m (3 marks)", 3),
   ("Comment: residual of about 1 cm is acceptable for most mapping but may be large for precise cadastral work; need more common points (2 marks)", 2),
   ("Checks: at least 3-4 well distributed points, least squares solution, residual analysis, outliers, check distances, scale factor sensible (2 marks)", 2)],
  """Residuals at point 3: dE = 500246.340 - 500246.333 = +0.007 m and dN = 3000422.170 - 3000422.178 = -0.008 m; the radial residual is sqrt(0.007^2 + 0.008^2) = 0.011 m.
Comment: a residual of about 1 cm is acceptable for general mapping but may be too large for high-precision cadastral work, and with only two points used to calculate the parameters there is no redundancy, so the quality of the solution is unknown. Good practice is to use at least three or four common points spread over the whole area, solve the parameters by least squares, examine the residuals for outliers, check that the scale factor is plausible (here 29 ppm) and verify the transformed result by comparing some measured distances in both systems."""),
])

C15 = """CASE STUDY 15: Survey for an irrigation canal
A fictional irrigation canal will have a trapezoidal section with a bed width of 1.5 m and side slopes of 1 horizontal to 1 vertical in cutting. The bed will fall at 1 in 2000 from RL 1200.000 m at chainage 0. Ground levels along the centreline are: chainage 0 m: RL 1201.40 m; 100 m: RL 1201.10 m; 200 m: RL 1200.55 m."""
Q += case_new(GROUP_TAG, 15, T, C15, items=[
 it("Calculate the bed levels at chainages 100 m and 200 m, the depths of cutting at the three chainages and the cross-sectional area of cutting at each (A = (b + s d) d, where d is the depth, b the bed width and s the side slope).", 10,
  [("Bed levels: 1200.000, 1199.950, 1199.900 m (2 marks)", 2),
   ("Depths of cut: 1.40, 1.15, 0.65 m (3 marks)", 3),
   ("Areas: 4.06, 3.05 (3.0475), 1.40 (1.3975) m2 (3 marks)", 3),
   ("Interpretation: depth decreases, canal approaches ground level at 200 m; check that the canal does not run into embankment (2 marks)", 2)],
  """Bed level = 1200.000 - chainage / 2000: at 100 m, 1199.950 m; at 200 m, 1199.900 m. Depth of cutting = ground level - bed level: at 0 m, 1201.40 - 1200.000 = 1.40 m; at 100 m, 1201.10 - 1199.95 = 1.15 m; at 200 m, 1200.55 - 1199.90 = 0.65 m. Cross-sectional area A = (b + s d) d with b = 1.5 m and s = 1: at 0 m, (1.5 + 1.40) x 1.40 = 4.06 m2; at 100 m, (1.5 + 1.15) x 1.15 = 3.05 m2; at 200 m, (1.5 + 0.65) x 0.65 = 1.40 m2.
The depth of cutting decreases along the line, so the canal approaches ground level at about 200 m; the designer must check further chainages, because beyond the point where the bed rises above the ground, the canal will need an embankment, which changes the volume calculation and the construction method."""),
 it("Calculate the volume of earthwork in cutting between chainages 0 and 200 m using the trapezoidal formula and Simpson's rule, and state which is preferable.", 7,
  [("Trapezoidal: 100 x (4.06 + 3.0475)/2 + 100 x (3.0475 + 1.3975)/2 = 577.6 m3 (3 marks)", 3),
   ("Simpson: (100/3)(4.06 + 4 x 3.0475 + 1.3975) = 588.3 m3 (3 marks)", 3),
   ("Simpson preferred for an odd number of sections (1 mark)", 1)],
  """Trapezoidal formula: V = 100 x (4.06 + 3.0475) / 2 + 100 x (3.0475 + 1.3975) / 2 = 355.4 + 222.3 = 577.6 m3.
Simpson's rule (three sections at equal spacing of 100 m): V = (100 / 3) x (4.06 + 4 x 3.0475 + 1.3975) = (100 / 3) x 17.6475 = 588.3 m3.
Simpson's rule is usually preferred because it takes account of the curvature in the change of cross-sectional area, and it can be used here because there is an odd number of sections (three); the difference of about 11 m3 (2 per cent) is small."""),
 it("Describe the field survey for aligning, levelling and staking out the canal, and the checks on the design gradient.", 8,
  [("Reconnaissance, centreline pegs at 20-30 m, profile levelling and cross-sections, tied to benchmarks (3 marks)", 3),
   ("Setting out: bed level and side slope pegs/ profile boards with cut depths, sight rails, tolerances (3 marks)", 3),
   ("Checks: levelling in loops, gradient check along the canal; as-built survey (2 marks)", 2)],
  """The alignment is reconnoitred and pegged along the centreline at regular intervals (for example every 20 or 30 m) and at changes of slope, benchmarks are established along the route, and the centreline is levelled to produce a longitudinal profile; cross-sections are taken at suitable intervals to calculate earthwork and to fix the edge of the cutting. For construction the bed level and the side-slope limits are marked using pegs with their cut depths or with sight rails and profile boards; the work is checked by levelling the finished bed, which must follow the design gradient of 1 in 2000 within the tolerance, and as-built levels and cross-sections are recorded and compared with the design."""),
])

C16 = """CASE STUDY 16: Planning a mountain road using a digital elevation model
A fictional dzongkhag office wants to find a feasible road line to a remote village using a 30 m digital elevation model (DEM). The maximum design gradient is 8 per cent. For one 3 x 3 window of the DEM (rows from north to south, columns from west to east) the elevations in metres are: row 1: 1520, 1515, 1510; row 2: 1530, 1522, 1516; row 3: 1545, 1535, 1526. Cell size is 30 m."""
Q += case_new(GROUP_TAG, 16, T, C16, items=[
 it("Calculate the slope (in per cent and degrees) and the aspect (direction of steepest descent) at the centre cell, using the finite-difference formulas dz/dx = ((c + 2f + i) - (a + 2d + g)) / (8 x 30) and dz/dy (positive toward south) = ((g + 2h + i) - (a + 2b + c)) / (8 x 30) for the window a b c / d e f / g h i.", 10,
  [("dz/dx = -0.2375 and dz/dy = +0.3375 (3 marks)", 3),
   ("Slope = sqrt(0.2375^2 + 0.3375^2) = 0.4127 = 41.3 per cent = 22.4 degrees (4 marks)", 4),
   ("Aspect: elevation falls to the east and north, so the steepest descent faces north-east (about 35 degrees from north) (3 marks)", 3)],
  """With a = 1520, b = 1515, c = 1510, d = 1530, f = 1516, g = 1545, h = 1535, i = 1526: dz/dx = ((1510 + 2 x 1516 + 1526) - (1520 + 2 x 1530 + 1545)) / 240 = (6068 - 6125) / 240 = -0.2375 (the ground falls toward the east). dz/dy = ((1545 + 2 x 1535 + 1526) - (1520 + 2 x 1515 + 1510)) / 240 = (6141 - 6060) / 240 = +0.3375 (the ground rises toward the south, so it falls toward the north).
Slope = sqrt(0.2375^2 + 0.3375^2) = 0.4127, i.e. 41.3 per cent, an angle of arctan(0.4127) = 22.4 degrees. Aspect: the steepest descent is toward the north-east, at a bearing of arctan(0.2375 / 0.3375) = 35 degrees from north."""),
 it("A road line on this slope must not exceed 8 per cent. Calculate the angle between the road direction and the fall line (steepest direction) that gives exactly 8 per cent, and the length of road needed to gain 10 m in height at that gradient. What does it tell about the road design on steep ground?", 8,
  [("Road gradient = slope x cos(angle): cos = 8/41.3 = 0.194, angle = 78.8 degrees from the fall line (3 marks)", 3),
   ("Length for a rise of 10 m = 10/0.08 = 125 m (2 marks)", 2),
   ("Meaning: the road must run almost along the contour (11 degrees from the contour); on steeper slopes switchbacks and longer alignment; cut and fill large (3 marks)", 3)],
  """The gradient of a road that makes an angle theta with the direction of steepest slope is slope x cos(theta). For 8 per cent on a 41.3 per cent slope, cos(theta) = 8 / 41.3 = 0.194, so theta = 78.8 degrees: the road must run only about 11 degrees from the contour direction. To gain 10 m of height at 8 per cent the road needs 10 / 0.08 = 125 m of length.
This shows that on steep ground the road must wind along the hillside (and use hairpin bends where a straight line would be too steep), so the road is much longer than the direct distance, and deep cuts, fills and retaining walls are needed on a 41 per cent cross-slope, which increases cost and landslide risk."""),
 it("Describe how a least-cost path analysis in GIS can propose road alignments from the DEM and what factors should be included in the cost surface. State the limits of the analysis before the final alignment is selected.", 7,
  [("Method: cost raster combining slope, land cover, geology, rivers; cost-distance and back-link rasters; least-cost path from village to road (3 marks)", 3),
   ("Factors: slope, unstable areas, river crossings, forest/ protected/ agricultural land, existing tracks, land ownership (2 marks)", 2),
   ("Limits: DEM accuracy (30 m) and resolution; need field reconnaissance, geotechnical survey, detailed survey; participation of the community (2 marks)", 2)],
  """In least-cost path analysis the area is divided into cells and each cell is given a cost of crossing it based on weighted factors such as slope (with cells steeper than the maximum gradient given a very high cost), stability and geology, distance to streams and necessity of bridges, land cover (forest, agricultural and protected land), and existing tracks. GIS then calculates the cumulative cost from the road head (cost-distance) and a back-link raster, from which the cheapest path to the village is traced.
Limits: a 30 m DEM cannot show small cliffs, gullies or landslides that matter for a road; the weights are judgement; and the path may not satisfy the gradient limit in detail. The alternatives produced are therefore only candidate corridors that must be checked in the field and by detailed survey, geotechnical investigation and consultation with the community before the final alignment is chosen."""),
])

C17 = """CASE STUDY 17: Setting out and checking a multi-storey building
A fictional eight-storey building, 30 m high, is under construction. The surveyor must set out the column grid, transfer levels to the upper floors, and check the verticality of the structure. The design allows a deviation from the vertical of 1 in 1000 (as a total horizontal offset at the top). A steel tape standardised at 20 degrees C will be used to transfer a level 24.000 m up the building, at a temperature of 28 degrees C (coefficient 1.2 x 10^-5 per degree C)."""
Q += case_new(GROUP_TAG, 17, T, C17, items=[
 it("Describe how the control and column grid of the building are set out and checked at the foundation stage, and how the control is carried to upper floors.", 9,
  [("Control: reference lines/ offset pegs outside the building, grid lines set out by total station or theodolite from site control, checks by diagonals and measured distances (3 marks)", 3),
   ("Foundation: column centres marked on the blinding, check levels, anchor bolts; permissible tolerances (3 marks)", 3),
   ("Upper floors: transfer points by optical plummet/ laser plumb or total station from outside control, mark on each slab, check closed figure (3 marks)", 3)],
  """Control and grid: permanent reference marks or offset pegs are set well outside the excavation and the building. From these, the main grid lines are set out with a total station or theodolite and checked by measuring the grid distances and the diagonals; the column centres are then marked on the blinding concrete and the anchor bolts and base plates are checked against them in plan and level.
Upper floors: the grid is carried upward by transferring points through small openings in each slab with an optical or laser plumb (or by observing offset control points around the building from outside with a total station); the transferred points on each floor are joined into a closed figure, whose sides and diagonals are measured to confirm that it matches the design before formwork is placed."""),
 it("Calculate the permissible offset of the top of the building and evaluate the following check: a theodolite set 40 m away on two perpendicular lines found the top mark offset from the base mark by 21 mm in the east-west direction and 14 mm in the north-south direction. Is the building acceptable?", 8,
  [("Permissible offset = 30 000/1000 = 30 mm (2 marks)", 2),
   ("Resultant offset = sqrt(21^2 + 14^2) = 25.2 mm (3 marks)", 3),
   ("25.2 mm < 30 mm so acceptable, but close to the limit; each direction also within 30 mm; face left and right readings for the theodolite, and re-check after loading (3 marks)", 3)],
  """Permissible total offset = height / 1000 = 30 000 mm / 1000 = 30 mm. Observed offset = sqrt(21^2 + 14^2) = sqrt(637) = 25.2 mm. This is smaller than 30 mm, so the building is within the tolerance, although the margin of under 5 mm is small and the alignment should be checked again during the later stages and after loading. In the check the theodolite should be observed on both faces and the vertical axis carefully levelled, so that the offsets are not affected by instrument errors."""),
 it("Calculate the temperature correction to be applied to the tape length used to transfer a level 24.000 m up the building, explain how levels are transferred to upper floors, and give two sources of error.", 8,
  [("Temperature correction = 24.000 x 1.2e-5 x (28 - 20) = +2.3 mm (3 marks)", 3),
   ("Method: tape hung from the upper floor with a weight, readings by level at the ground and at the upper floor, or electronic distance measurement/ total station with reflector; check with a second tape or method (3 marks)", 3),
   ("Sources of error: tape sag/ weight/ tension/ temperature, parallax, level error, swaying tape, unstable benchmark (any two) (2 marks)", 2)],
  """Temperature correction = L alpha (T - T0) = 24.000 x 1.2 x 10^-5 x (28 - 20) = +0.0023 m = +2.3 mm; the tape is longer than its nominal length at the higher temperature, so the measured length of 24.000 m is in fact 24.0023 m.
Level transfer: a steel tape is hung from the upper floor with its zero at the top and a standard weight at the bottom; a level at the ground reads the staff on the benchmark and the tape, and a second level on the upper floor reads the tape and a staff at the new mark, so that the level of the upper mark follows from the benchmark level plus the tape length (corrected for temperature, tension and sag). Alternatively a total station or an EDM with a reflector measures the vertical distance, and the result is checked by a different method or tape.
Errors: tape errors (temperature, tension, sag and swinging), reading and parallax errors, collimation error of the level (reduced by equal sight lengths), and an unstable benchmark or floor mark."""),
])

CASE_ISS = {
 1: [ASPRS, "Fictional site; plottable size calculated in python3."],
 2: ["Error propagation and the 206 265 arc-seconds-per-radian conversion are standard; fictional tunnel; calculated in python3."],
 3: [STD],
 4: [STD],
 5: ["Fictional landslide; velocity alert thresholds are examples only and the answer says they must be calibrated by the site geologists. Calculated in python3."],
 6: [STD, LANDACT],
 7: [STD],
 8: [ASPRS, "Camera and checkpoint figures are invented for the exercise; calculated in python3."],
 9: ["Overall, user's and producer's accuracy and kappa are standard accuracy-assessment measures (Congalton); calculated in python3. The 'at least 50 points per class' rule of thumb is a commonly cited guideline (Congalton 1991), not re-fetched."],
 10: [STD],
 11: [STD],
 12: [STD],
 13: ["12 sqrt(K) mm misclosure allowance is the textbook value for ordinary levelling and is given as the project specification in the case; calculated in python3."],
 14: [STD],
 15: [STD],
 16: [STD],
 17: ["The 1 in 1000 verticality tolerance is given by the case; real tolerances vary by code. Tape temperature correction calculated in python3."],
}
for _q in Q:
    if _q.get("group"):
        _c_no = int(_q["group"].rsplit("case", 1)[1])
        _q["issues"] = list(_q["issues"]) + CASE_ISS[_c_no]

for _q in Q:
    if _q["type"] == "short_answer":
        _q["marks"] = 4  # survey Part II short answers are 4 marks each

PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 5, "marks_each": 4, "answer_any": None},
    {"title": "Section B: Case studies (answer any TWO)", "type": "passage", "count": 3, "marks_each": 25, "answer_any": 2},
]
