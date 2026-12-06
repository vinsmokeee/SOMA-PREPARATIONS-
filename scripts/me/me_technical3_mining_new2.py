"""ME Technical Paper III (Subject Specialisation Paper), Mining: NEW questions, batch 2 (non-MCQ).
Written by Claude (not from a real paper). 13 short-answer questions (5 marks each, many with lettered parts and calculations) and
4 case studies of 5 questions each (45 marks per case, the 2025 layout). Topics differ from the real papers (blast-hole geometry,
factors of blasting, secondary breaking, policy and nationalisation, post-mining, swell factor, contour maps, mine plan, ANFO charge,
FMFS, fly rock, rock classes, misfire, burden/spacing, haul roads, explosive properties, MMMA offences, royalty/conversion factor,
break-even, ERB formula, shovel count, risk matrix, surface mining problems) and from MCQ batch 1: drilling productivity and
holes per blast, ore dilution and diluted grade, RQD, planar slope factor of safety, ventilation air quantity, crushing reduction
ratio and screening efficiency, dewatering pump power, runoff and settling pond (rational method), overburden dump area, injury
frequency and severity rates, blast vibration scaled distance, volume from cross-sections, NPV and payback; cases on a new quarry's
production plan, a limestone mine for cement (blending, transport, closure), a rockfall accident and safety management, and
environmental management with restoration planning. Every number is produced by python3 inside this module. Facts checked on the web
(search summaries only; pages not opened): Mines and Minerals Management Act 1995 (Final Mine Feasibility Study contents), Mines and
Minerals Management Regulations 2022 and the Environmental Restoration Bond Guidelines 2025 (purpose of the bond), square-root scaled
distance for blast vibration (Penn State / US Bureau of Mines). Bhutan figures, rates and the ERB formula were deliberately left out
because they could not be confirmed. Everything is in Claude's own words. Every item is marked new and flagged for editors; no
past-paper appearance (SOURCE year None). Answer keys: please check.
"""
import os, runpy, math
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, saq_new, case_new = _c["RUBRIC"], _c["STANDARD"], _c["saq_new"], _c["case_new"]

BATCH = "ME Paper III (Technical, Mining): new questions, batch 2"
GROUP_TAG = "miningnew2"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "mining"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Mining"
T = TOPIC

S_MMMA = "Source: Mines and Minerals Management Act of Bhutan 1995 (Final Mine Feasibility Study to include a Mine Plan, an Environment Management Plan and a Mine Restoration Plan) https://faolex.fao.org/en/documents/LEX-FAOC085137/mines-and-minerals-management-act-1995-btn-1995 ; https://oag.gov.bt/wp-content/uploads/2010/05/Mines and Minerals Management Act of Bhutan 1995(English version).pdf (search summary only)"
S_ERB = "Source: Guidelines for Environmental Restoration Bond 2025 (bond is a security deposit to ensure reclamation and restoration on surrender, termination or expiry of a lease; refunded on DGM certification) https://www.informea.org/en/content/legislation/guidelines-environmental-restoration-bond-2025 ; Mines and Minerals Management Regulations 2022 https://www.informea.org/en/content/legislation/mines-and-minerals-management-regulations-2022 (search summary only)"
S_PPV = "Source: Penn State, Limiting ground vibration: scaled distance = distance / square root of charge weight per delay https://courses.ems.psu.edu/mng230/node/875 ; US Bureau of Mines vibration studies https://stacks.cdc.gov/view/cdc/237543/cdc_237543_DS1.pdf (search summary only)"
S_PLANE = "Source: UBC EOSC 433, Kinematic analysis of rock slopes (planar failure) https://www.eoas.ubc.ca/courses/eosc433/lecture-material/L4-KinematicAnalysis.pdf (search summary only)"

Q = []
def sa(n, stem, kp, model, issues=()):
    assert abs(sum(x for _, x in kp) - 5) < 1e-9, (n, sum(x for _, x in kp))
    Q.append(saq_new(n, T, stem, kp, model, marks=5, issues=issues))
CASEL = []
def cs(intro, items, issues=()):
    assert sum(it[1] for it in items) == 45, sum(it[1] for it in items)
    for it in items: assert sum(m for _, m in it[2]) == it[1], it[0][:40]
    CASEL.append((intro, items, list(issues)))
# ---- 1 drilling productivity
pen, hrs, hl, bu, sp, bh = 30.0, 6.0, 7.0, 2.5, 3.0, 6.0
drill_m = pen*hrs; holes = math.floor(drill_m/hl); vol_hole = bu*sp*bh; vol = holes*vol_hole
sa(1, f"""A quarry uses a track-mounted drill to make blast holes of {hl:.0f} m length (bench height {bh:.0f} m plus sub-drilling), burden {bu} m and spacing {sp:.0f} m.
a) The net penetration rate is {pen:.0f} m per hour and the drill works {hrs:.0f} effective hours a day. How many holes can it drill in a day? (2 marks)
b) What volume of rock (bank volume) will these holes break, if each hole breaks burden x spacing x bench height? (1 mark)
c) State two differences between top-hammer and down-the-hole (DTH) drilling. (2 marks)""",
 [(f"a) Metres per day = {pen:.0f} x {hrs:.0f} = {drill_m:.0f} m; holes = {drill_m:.0f}/{hl:.0f} = {drill_m/hl:.1f}, so {holes} complete holes (2 marks)", 2),
  (f"b) Volume per hole = {bu} x {sp:.0f} x {bh:.0f} = {vol_hole:.0f} m3; total = {holes} x {vol_hole:.0f} = {vol:.0f} m3 (1 mark)", 1),
  ("c) Top-hammer: the percussion is produced outside the hole and passed through the rods, so energy falls as the hole gets deeper, good for shallow holes; DTH: the hammer follows the bit down the hole, the penetration rate stays nearly constant and holes are straighter at depth (2 marks)", 2)],
 f"a) The drill makes {pen:.0f} m/h x {hrs:.0f} h = {drill_m:.0f} m of hole per day. Each hole is {hl:.0f} m long, so {drill_m:.0f}/{hl:.0f} = {drill_m/hl:.1f}, which means {holes} complete holes a day.\nb) Each hole breaks burden x spacing x bench height = {bu} x {sp:.0f} x {bh:.0f} = {vol_hole:.0f} m3 of bank rock. For {holes} holes the volume is {vol:.0f} m3.\nc) In top-hammer drilling the hammer is at the surface and the impact travels through the drill rods, so energy is lost in the rod joints and the hole may deviate as depth increases; it suits small-diameter and shallow holes. In DTH drilling the hammer is behind the bit inside the hole, so the energy goes directly to the rock, the penetration rate stays almost constant with depth and the holes are straighter and can be deeper and of larger diameter.")
# ---- 2 dilution
tons, g, rec, dil = 100000, 2.5, 0.90, 0.10
mined = tons*rec; waste_added = mined*dil/(1-dil)*1.0
tot = mined+waste_added; metal = mined*g/100; dg = metal/tot*100
sa(2, f"""An ore block holds {tons:,} t at a grade of {g} percent metal. Mining recovery is {int(rec*100)} percent. During mining, waste of zero grade is mixed with the ore so that the waste is {int(dil*100)} percent of the total material sent to the mill.
a) Define dilution and mining recovery. (2 marks)
b) Calculate the tonnes of ore mined, the tonnes of waste mixed in, the tonnes of metal in the mill feed and the diluted grade. (3 marks)""",
 [("a) Dilution: contamination of ore by waste (or low-grade material) during mining, which lowers the grade; mining recovery: the share of the in-place ore that is actually mined (2 marks)", 2),
  (f"b) Ore mined = {tons:,} x {rec} = {mined:,.0f} t; waste = {mined:,.0f} x 0.10/0.90 = {waste_added:,.0f} t; total feed = {tot:,.0f} t; metal = {mined:,.0f} x {g}/100 = {metal:,.0f} t; diluted grade = {dg:.2f} percent (3 marks)", 3)],
 f"a) Dilution is the mixing of waste rock or sub-economic material with the ore during mining, so that the grade of the material sent to the plant is lower than that of the ore in place. Mining recovery is the fraction of the ore in place that is actually extracted; the rest is left in pillars, walls or lost.\nb) Ore mined = {tons:,} x {rec} = {mined:,.0f} t. If waste is {int(dil*100)} percent of the total feed, the waste is {mined:,.0f} x 0.10/0.90 = {waste_added:,.0f} t, and the feed is {tot:,.0f} t. The metal is only in the ore: {mined:,.0f} x {g}/100 = {metal:,.0f} t. Diluted grade = {metal:,.0f}/{tot:,.0f} = {dg:.2f} percent, lower than the in-place grade of {g} percent.")
# ---- 3 RQD
pieces = [32, 18, 6, 12, 8, 25, 7, 9, 15, 22]; run = 200
rqd = sum(p for p in pieces if p >= 10)/run*100
sa(3, f"""A 2.0 m run of drill core (200 cm) gives pieces of these lengths in cm: {pieces} (the rest of the run was lost).
a) Calculate the Rock Quality Designation (RQD). (2 marks)
b) Classify the rock mass using Deere's description, and say what this suggests for slope or tunnel support. (1 mark)
c) Name two other parameters (apart from RQD) used in the Rock Mass Rating (RMR) system. (2 marks)""",
 [(f"a) Only pieces of 10 cm or more count: " + ", ".join(str(p) for p in pieces if p >= 10) + f" = {sum(p for p in pieces if p>=10)} cm; RQD = {sum(p for p in pieces if p>=10)}/{run} x 100 = {rqd:.1f} percent (2 marks)", 2),
  ("b) 50 to 75 percent is fair quality rock (75-90 good, 25-50 poor); fair rock needs systematic bolting or shotcrete in weak zones and careful slope design (1 mark)", 1),
  ("c) Any two: uniaxial compressive strength of intact rock, joint spacing, joint condition, groundwater condition, orientation of joints (2 marks)", 2)],
 f"a) RQD is the total length of sound core pieces that are at least 10 cm long, divided by the length of the core run, in percent. The pieces of 10 cm or more are " + ", ".join(str(p) for p in pieces if p >= 10) + f", which add up to {sum(p for p in pieces if p>=10)} cm. RQD = {sum(p for p in pieces if p>=10)}/{run} x 100 = {rqd:.1f} percent.\nb) In Deere's description, RQD of 90-100 is excellent, 75-90 good, 50-75 fair, 25-50 poor and below 25 very poor. {rqd:.1f} percent is fair rock, so the rock mass is jointed and slopes or openings will need a planned support system, such as bolting in the weaker zones, and flatter slope angles than in good rock.\nc) The Rock Mass Rating (RMR) also uses the uniaxial compressive strength of the intact rock, the spacing of the discontinuities, the condition of the discontinuities and the groundwater, with an adjustment for the orientation of the discontinuities.")
# ---- 4 planar FoS
H_, psi_f, psi_p, phi, c, gam, A_ = 20, 60, 40, 30, 25, 26, None
# slab: plane length along failure plane
L = H_/math.sin(math.radians(psi_p))*1.0  # plane from toe to crest (no tension crack, simplified wedge)
Wt = 0.5*H_*H_*gam*(1/math.tan(math.radians(psi_p))-1/math.tan(math.radians(psi_f)))
Fs = (c*L + Wt*math.cos(math.radians(psi_p))*math.tan(math.radians(phi)))/(Wt*math.sin(math.radians(psi_p)))
Fs_dry_c0 = (Wt*math.cos(math.radians(psi_p))*math.tan(math.radians(phi)))/(Wt*math.sin(math.radians(psi_p)))
sa(4, f"""A {H_} m high bench face dips at {psi_f} degrees. A continuous joint plane dips out of the face at {psi_p} degrees and daylights at the toe and the crest of the bench (no tension crack, dry). Unit weight of rock {gam} kN/m3, joint cohesion {c} kPa, friction angle {phi} degrees.
a) State the geometric conditions for planar sliding. (2 marks)
b) For a 1 m strip along the face, calculate the length of the failure plane, the weight of the sliding block and the factor of safety, using FoS = (c L + W cos(plane dip) tan(phi)) / (W sin(plane dip)). The block weight is W = 0.5 H^2 gamma (cot(plane dip) - cot(face dip)). (3 marks)""",
 [("a) The plane strikes within about 20 degrees of the face strike; it dips toward the open face; its dip is less than the face dip; and its dip is greater than its friction angle; the plane must daylight in the face (2 marks)", 2),
  (f"b) L = H / sin(plane dip) = {L:.2f} m; W = {Wt:.0f} kN/m; FoS = {Fs:.2f} (3 marks)", 3)],
 f"a) Planar failure is kinematically possible when the discontinuity strikes nearly parallel to the slope face (within about 20 degrees), it dips out of the face (towards the free space), its dip is smaller than the dip of the face so that it daylights in the face, and its dip is steeper than its friction angle, so that the block can slide.\nb) The plane runs from the toe to the crest, so its length is L = H/sin({psi_p}) = {H_}/{math.sin(math.radians(psi_p)):.4f} = {L:.2f} m per metre of strip. The block weight is W = 0.5 x {H_}^2 x {gam} x (cot {psi_p} - cot {psi_f}) = 0.5 x {H_*H_} x {gam} x ({1/math.tan(math.radians(psi_p)):.4f} - {1/math.tan(math.radians(psi_f)):.4f}) = {Wt:.0f} kN/m. The resisting force is c L + W cos({psi_p}) tan({phi}) = {c*L:.0f} + {Wt*math.cos(math.radians(psi_p))*math.tan(math.radians(phi)):.0f} = {c*L+Wt*math.cos(math.radians(psi_p))*math.tan(math.radians(phi)):.0f} kN/m and the driving force is W sin({psi_p}) = {Wt*math.sin(math.radians(psi_p)):.0f} kN/m, so FoS = {Fs:.2f}. A value above 1 means stable in the dry condition (without cohesion the FoS would be only {Fs_dry_c0:.2f}, below 1), so the stability depends on the cohesion, and water in the joint or loss of cohesion could cause failure.", [S_PLANE])
# ---- 5 ventilation
Aa, vel = 9.0, 0.5; Qair = Aa*vel
emis = 0.30; lim = 0.01; Qd = emis/lim
sa(5, f"""An underground development drive has a cross-section of {Aa:.0f} m2.
a) Air must move at a mean speed of {vel} m/s. Calculate the air quantity in m3/s and in m3/min. (2 marks)
b) Methane enters the drive at {emis} m3/min. To keep the concentration at or below 1 percent by volume, what minimum air quantity (m3/min) is needed to dilute it? Is the quantity in (a) enough? (2 marks)
c) State one use of a main fan and one of an auxiliary fan with ducting. (1 mark)""",
 [(f"a) Q = A x v = {Aa:.0f} x {vel} = {Qair:.1f} m3/s = {Qair*60:.0f} m3/min (2 marks)", 2),
  (f"b) Required air = gas flow / allowed fraction = {emis}/0.01 = {Qd:.0f} m3/min; {Qair*60:.0f} m3/min is more than {Qd:.0f}, so enough for dilution (2 marks)", 2),
  ("c) Main fan: moves air through the whole mine; auxiliary fan with duct: ventilates a dead-end drive or face that the main current does not reach (1 mark)", 1)],
 f"a) The air quantity is the area times the mean air speed: Q = {Aa:.0f} m2 x {vel} m/s = {Qair:.1f} m3/s, which is {Qair:.1f} x 60 = {Qair*60:.0f} m3/min.\nb) To keep methane at 1 percent, the total airflow must be 100 times the gas flow: {emis} / 0.01 = {Qd:.0f} m3/min. The available {Qair*60:.0f} m3/min is much greater than {Qd:.0f} m3/min, so dilution is sufficient (the design should still be checked against the air needed for people and diesel equipment, and against the legal limit in force).\nc) The main fan produces the pressure that draws or pushes the air through the whole mine network. An auxiliary fan with flexible ducting takes air to a dead-end heading or a face where the main current does not reach.")
# ---- 6 crushing
F80, P80 = 400, 50; rr = F80/P80
feed = 100.0; oversize_in_feed = 0.40; oversize_in_under = 0.05; 
ov_feed = 40; ov_over = 36; eff = ov_over/ov_feed*100
sa(6, f"""Answer the following on size reduction and screening.
a) A primary jaw crusher reduces run-of-mine rock of {F80} mm (80 percent passing size) to a product of {P80} mm (80 percent passing). Calculate the reduction ratio. (1 mark)
b) Name the three stages of crushing in a typical aggregate plant and one crusher type for each. (2 marks)
c) A screen receives 100 t/h of feed that contains 40 t/h of material larger than the aperture. The oversize product contains 36 t/h of this material. Calculate the screening efficiency based on oversize recovery, and say what is meant by a screen's blinding. (2 marks)""",
 [(f"a) Reduction ratio = {F80}/{P80} = {rr:.0f} (1 mark)", 1),
  ("b) Primary (jaw or gyratory), secondary (cone or impact), tertiary/fine (cone, VSI impact) (2 marks)", 2),
  (f"c) Efficiency = recovered oversize / oversize in feed = {ov_over}/{ov_feed} = {eff:.0f} percent; blinding is the blocking of the apertures by sticky or near-size particles, which lowers capacity (2 marks)", 2)],
 f"a) The reduction ratio based on the 80 percent passing sizes is F80/P80 = {F80}/{P80} = {rr:.0f}.\nb) The primary stage takes the run-of-mine rock and uses a jaw or gyratory crusher; the secondary stage uses a cone crusher or an impact crusher; the tertiary (fine) stage uses a short-head cone crusher or a vertical-shaft impact crusher to give the final aggregate sizes.\nc) Screening efficiency on the oversize is the part of the oversize in the feed that is recovered in the oversize product: {ov_over}/{ov_feed} = {eff:.0f} percent. The remaining {ov_feed-ov_over} t/h of oversize particles wrongly go through the screen. Blinding is the clogging of the screen openings by wet, sticky or near-size particles, which reduces the open area and the capacity and efficiency.")
# ---- 7 pump
Qin, Hd, eta, rho, gg = 40.0, 35.0, 0.65, 1000, 9.81   # L/s, m
Pw = rho*gg*(Qin/1000)*Hd/1000; Psh = Pw/eta; hours = 20; kwh = Psh*hours
sa(7, f"""A quarry pit collects {Qin:.0f} litres per second of water during the monsoon. The water is pumped to a drain at a total (static plus friction) head of {Hd:.0f} m. The pump efficiency is {int(eta*100)} percent.
a) Calculate the hydraulic (water) power and the shaft power required. (3 marks)
b) If the pump runs {hours} hours a day, find the energy used in kWh per day (use shaft power). (1 mark)
c) Name one measure to reduce the water entering the pit. (1 mark)""",
 [(f"a) Hydraulic power = rho g Q H = 1000 x 9.81 x {Qin/1000:.3f} x {Hd:.0f} = {Pw*1000:.0f} W = {Pw:.2f} kW; shaft power = {Pw:.2f}/{eta} = {Psh:.2f} kW (3 marks)", 3),
  (f"b) Energy = {Psh:.2f} x {hours} = {kwh:.0f} kWh per day (1 mark)", 1),
  ("c) Diversion (catch) drains above the pit, sealing cracks or cut-off walls, grading the floor to a sump, planting the upper slopes (1 mark)", 1)],
 f"a) The hydraulic power is P = rho x g x Q x H, with Q = {Qin:.0f} L/s = {Qin/1000:.3f} m3/s. P = 1000 x 9.81 x {Qin/1000:.3f} x {Hd:.0f} = {Pw*1000:.0f} W = {Pw:.2f} kW. The pump loses energy, so the shaft power is P/efficiency = {Pw:.2f}/{eta} = {Psh:.2f} kW.\nb) Energy per day = {Psh:.2f} kW x {hours} h = {kwh:.0f} kWh.\nc) Water entering the pit can be reduced by catch drains above the pit crest that divert surface runoff, by sealing or grouting cracks, by giving the pit floor a gradient to a sump and by vegetation on the upper slopes that holds the soil and slows runoff.")
# ---- 8 rational method
Cc, ii, ha = 0.6, 80.0, 5.0
Qr = Cc*ii*ha/360; vol10 = Qr*600
sa(8, f"""Runoff from a {ha:.0f} ha quarry catchment must be controlled so that muddy water does not enter a stream.
a) Use the rational formula Q = C i A / 360 (Q in m3/s, i in mm/h, A in ha) with C = {Cc} and a design rainfall intensity of {ii:.0f} mm/h to calculate the peak runoff. (2 marks)
b) What volume of water would a sediment pond receive in 10 minutes at this rate? (1 mark)
c) State two features of a good sediment (settling) pond. (2 marks)""",
 [(f"a) Q = {Cc} x {ii:.0f} x {ha:.0f} / 360 = {Qr:.3f} m3/s (2 marks)", 2),
  (f"b) Volume = {Qr:.3f} x 600 s = {vol10:.0f} m3 (1 mark)", 1),
  ("c) Any two: enough volume and length for the water to stay long enough for silt to settle; inlet and outlet at opposite ends with baffles; a stable spillway; regular desilting; outlet lined or protected against erosion (2 marks)", 2)],
 f"a) Using the rational formula, Q = C i A / 360 = {Cc} x {ii:.0f} x {ha:.0f} / 360 = {Qr:.3f} m3/s. This is the peak flow when the whole catchment contributes.\nb) In 10 minutes (600 s) the pond receives {Qr:.3f} x 600 = {vol10:.0f} m3.\nc) A sediment pond must be large enough for the water to be held long enough for the fine silt to settle, and long and narrow (or fitted with baffles) with the inlet and the outlet at opposite ends so that the water does not short-circuit. It needs a stable spillway to pass floods safely, a protected outlet, and it must be desilted regularly so that its storage is not lost.", [])
# ---- 9 dump area
ob, sw, hd = 120000, 0.30, 15
loose = ob*(1+sw); area = loose/hd; side = math.sqrt(area)
sa(9, f"""Overburden of {ob:,} m3 (bank volume) will be stripped from a quarry and dumped on a hillside terrace. The swell factor (increase in volume) of the broken material is {int(sw*100)} percent, and the dump will be built in lifts to a total height of {hd} m.
a) Calculate the volume of loose material to be dumped. (1 mark)
b) Estimate the plan area needed for a flat-topped dump (area = volume/height) and the side of an equivalent square in metres. (2 marks)
c) State two precautions to keep the dump stable on a hill slope. (2 marks)""",
 [(f"a) Loose volume = {ob:,} x (1 + {sw}) = {loose:,.0f} m3 (1 mark)", 1),
  (f"b) Area = {loose:,.0f}/{hd} = {area:,.0f} m2 ({area/10000:.2f} ha); side of square = {side:.0f} m (2 marks)", 2),
  ("c) Any two: clear vegetation and topsoil and save the topsoil; build a toe wall or buttress and a key at the toe; construct in lifts with compaction and a slope not steeper than the angle of repose; drain the surface and the base with ditches and French drains; keep the dump away from streams; plant the slope (2 marks)", 2)],
 f"a) Broken rock occupies more space than rock in place. Loose volume = bank volume x (1 + swell) = {ob:,} x {1+sw} = {loose:,.0f} m3.\nb) A dump with a flat top and a height of {hd} m needs a plan area of about volume/height = {loose:,.0f}/{hd} = {area:,.0f} m2, which is {area/10000:.2f} ha (a square of about {side:.0f} m). The real area is larger because the sides slope at the angle of repose, so extra space for the side slopes should be added.\nc) The topsoil is removed and stored first and the dump is built from the bottom in lifts with a toe wall or a buttress at the foot. Slopes must not be steeper than the angle of repose of the material (and flatter in the monsoon), and the surface, the base and the dump toe must be drained so that water does not build up inside the dump. The dump should not block a stream and should be covered with vegetation after completion.")
# ---- 10 safety rates
inj, hrsw, days_lost = 4, 400000, 36
ltifr = inj*1e6/hrsw; sr = days_lost*1e6/hrsw
sa(10, f"""In one year a mine recorded {inj} lost-time injuries and {days_lost} work days lost, with {hrsw:,} man-hours worked.
a) Calculate the lost-time injury frequency rate (per million man-hours) and the severity rate (days lost per million man-hours). (2 marks)
b) Write the hierarchy of controls, from the most to the least effective, with one example of each for rockfall risk in a quarry. (3 marks)""",
 [(f"a) LTIFR = {inj} x 1,000,000/{hrsw:,} = {ltifr:.1f}; severity rate = {days_lost} x 1,000,000/{hrsw:,} = {sr:.0f} (2 marks)", 2),
  ("b) Elimination (remove the work under unstable face); substitution (use remote or mechanical scaling instead of hand scaling); engineering controls (benching, catch benches, fences, rockfall barrier); administrative controls (exclusion zones, training, inspection); personal protective equipment (helmets, boots) last (3 marks)", 3)],
 f"a) The lost-time injury frequency rate is the number of lost-time injuries per million man-hours: {inj} x 1,000,000/{hrsw:,} = {ltifr:.1f}. The severity rate is the days lost per million man-hours: {days_lost} x 1,000,000/{hrsw:,} = {sr:.0f}. The frequency rate tells how often injuries happen and the severity rate how serious they are.\nb) The hierarchy of controls ranks the measures from the most to the least effective. Elimination removes the hazard, for example by not letting anyone work below an unstable face. Substitution replaces the hazard, for example mechanical scaling with an excavator instead of hand scaling from below. Engineering controls isolate people from the hazard: catch benches, fences and rockfall barriers, and flatter slopes. Administrative controls change how people work: exclusion zones, inspections, training and permits. Personal protective equipment such as helmets and safety boots is the last line of defence because it depends on the worker.", [])
# ---- 11 PPV / scaled distance
Dd, SDv = 250.0, 50.0
Wmax = (Dd/SDv)**2; D2 = 120.0; W2 = (D2/SDv)**2
sa(11, f"""Ground vibration from blasting is controlled using the square-root scaled distance SD = D / sqrt(W), where D is the distance to the nearest house (m) and W is the maximum explosive charge fired in any one delay (kg). For a certain quarry, site tests show that a scaled distance of at least {SDv:.0f} m/kg^0.5 keeps the vibration below the accepted level.
a) Calculate the maximum charge per delay if the nearest house is {Dd:.0f} m away. (2 marks)
b) What is the maximum charge per delay at a building {D2:.0f} m away? (1 mark)
c) Name two ways to reduce the charge per delay without reducing the total blast size. (2 marks)""",
 [(f"a) W = (D/SD)^2 = ({Dd:.0f}/{SDv:.0f})^2 = {Wmax:.0f} kg per delay (2 marks)", 2),
  (f"b) W = ({D2:.0f}/{SDv:.0f})^2 = {W2:.2f} kg per delay (1 mark)", 1),
  ("c) Use delay detonators (millisecond delays) to split the blast into small groups, use decked charges with air or stemming, or smaller-diameter holes; more rows with shorter delays (2 marks)", 2)],
 f"a) The scaled distance rule can be turned around to W = (D/SD)^2. For the house at {Dd:.0f} m, W = ({Dd:.0f}/{SDv:.0f})^2 = {Dd/SDv:.0f}^2 = {Wmax:.0f} kg of explosive per delay.\nb) At {D2:.0f} m, W = ({D2:.0f}/{SDv:.0f})^2 = {D2/SDv:.1f}^2 = {W2:.2f} kg per delay, so the closer building severely limits the charge.\nc) The total blast size can stay the same if the blast is divided into many small groups fired at different times, using millisecond delay detonators (surface and in-hole delays), by decking (separating the charge in a hole into parts with stemming or air gaps) and by firing the rows with delays between them. Each delay then contains only a small charge.", [S_PPV])
# ---- 12 volume from sections
areas = [120, 150, 190, 140, 100]; sp_ = 20
aea = sum((areas[i]+areas[i+1])/2*sp_ for i in range(len(areas)-1))
simp = sp_/3*(areas[0]+4*(areas[1]+areas[3])+2*areas[2]+areas[4])
sa(12, f"""The cross-sectional areas of a stockpile measured at five sections {sp_} m apart are {areas} m2.
a) Calculate the volume by the average end area method. (2 marks)
b) Calculate the volume by Simpson's (prismoidal) rule for an odd number of sections. (2 marks)
c) State which method is usually more accurate when the sections change smoothly, and the density needed to convert volume to tonnage. (1 mark)""",
 [(f"a) V = spacing x sum of (A1 + A2)/2 for each pair = {sp_} x (" + " + ".join(f"{(areas[i]+areas[i+1])/2:.0f}" for i in range(4)) + f") = {aea:,.0f} m3 (2 marks)", 2),
  (f"b) V = (d/3)[A1 + 4(A2 + A4) + 2 A3 + A5] = ({sp_}/3)[{areas[0]} + 4 x {areas[1]+areas[3]} + 2 x {areas[2]} + {areas[4]}] = {simp:,.0f} m3 (2 marks)", 2),
  ("c) Simpson's rule is usually closer to the true volume for smooth variation (average end area overestimates for convex shapes); multiply by bulk density in t/m3 (1 mark)", 1)],
 f"a) By the average end area method, the volume between two sections is the mean of the two areas times the distance: " + " + ".join(f"{(areas[i]+areas[i+1])/2:.0f} x {sp_}" for i in range(4)) + f". The total is {sp_} x {sum((areas[i]+areas[i+1])/2 for i in range(4)):.0f} = {aea:,.0f} m3.\nb) Simpson's rule for five sections with spacing d is V = (d/3)[A1 + 4(A2 + A4) + 2 A3 + A5] = ({sp_}/3)[{areas[0]} + 4({areas[1]} + {areas[3]}) + 2 x {areas[2]} + {areas[4]}] = ({sp_}/3) x {areas[0]+4*(areas[1]+areas[3])+2*areas[2]+areas[4]} = {simp:,.0f} m3.\nc) When the area changes smoothly (like a curve), Simpson's rule fits the shape better and is usually more accurate; the average end area method tends to give a slightly larger volume. To convert the volume into tonnes, multiply by the bulk density of the material in t/m3 (loose density for a stockpile).", [])
# ---- 13 NPV
cf = [-500, 120, 150, 160, 160, 140]; rate = 0.10
npv = sum(c/(1+rate)**t for t, c in enumerate(cf))
cum = 0; pay = None
for t, c in enumerate(cf):
    prev = cum; cum += c
    if pay is None and cum >= 0 and t > 0: pay = t-1+(-prev)/c
pvs = [c/(1+rate)**t for t, c in enumerate(cf)]
sa(13, f"""A small quarry project needs an investment of Nu. 500 lakh now (year 0). The net cash inflows (in Nu. lakh) in years 1 to 5 are {cf[1:]}. The discount rate is {int(rate*100)} percent.
a) Calculate the net present value (NPV) of the project. (3 marks)
b) Calculate the simple (undiscounted) payback period. (1 mark)
c) Should the project be accepted on the NPV rule? (1 mark)""",
 [("a) PV of each year: " + ", ".join(f"{p:.1f}" for p in pvs) + f"; NPV = {npv:.1f} lakh (3 marks)", 3),
  (f"b) Cumulative inflow: 120, 270, 430, so payback is between year 2 and 3: 2 + (500 - 270)/160 = {2+230/160:.2f} years (1 mark)", 1),
  (f"c) NPV is {'positive' if npv>0 else 'negative'}: {'accept' if npv>0 else 'reject'} on this criterion (1 mark)", 1)],
 f"a) Each cash flow is divided by (1 + 0.10)^t. The present values (Nu. lakh) are " + ", ".join(f"year {t}: {p:.1f}" for t, p in enumerate(pvs)) + f". The NPV is their sum, {npv:.1f} lakh.\nb) The cumulative undiscounted inflows are 120, 270 and 430 at the end of years 1, 2 and 3. The investment of 500 is recovered during year 3: 2 + (500 - 270)/160 = {2+230/160:.2f} years.\nc) The NPV is {'positive' if npv>0 else 'negative'} ({npv:.1f} lakh), so on the NPV rule the project {'adds value and should be accepted' if npv>0 else 'does not earn the required return and should be rejected'}. The result depends on the estimated prices, the royalty and the discount rate, so a sensitivity check is advisable.", [])
# ================= CASE 1 production plan for a quarry
tpd = 800; dens = 2.65; swell = 0.40; bcm = tpd/dens; lcm = bcm*(1+swell)
bucket, fill, cyc = 2.5, 0.85, 40; cap_h = bucket*fill*3600/cyc*50/60  # m3/h loose, 50 min hour
tr_cap = 12.0; tr_cycle = 18.0; tr_per_h = 60/tr_cycle*tr_cap*0.83
hours = 8; loader_cap = cap_h
need_h = lcm/loader_cap; trucks = math.ceil(lcm/hours/ (60/tr_cycle*tr_cap*0.83))
cs("""CASE: Production plan for a new stone quarry
A private company has obtained approval for a quartzite quarry on a hill slope with a flat top. The company plans to supply construction aggregate and needs a production plan, equipment list and operating schedule. You are the mining engineer preparing the plan. The quarry will work one shift of 8 hours a day. Use a rock density of 2.65 t/m3 (bank) and a swell of 40 percent.""",
[(f"The target is {tpd} tonnes per day. Calculate the bank volume and the loose volume to be excavated each day. How many working days a year would the quarry need to deliver 300,000 tonnes? (9 marks)", 9,
  [(f"Bank volume = {tpd}/{dens} = {bcm:.0f} m3 (3 marks)", 3),
   (f"Loose volume = {bcm:.0f} x (1 + {swell}) = {lcm:.0f} m3 (3 marks)", 3),
   (f"Days = 300,000/{tpd} = {300000/tpd:.0f} working days; more than the usual year, so the target per day or the number of shifts must be changed (3 marks)", 3)],
  f"The daily bank volume is {tpd} t / {dens} t/m3 = {bcm:.0f} m3. After blasting the rock swells by {int(swell*100)} percent, so the volume to be loaded and hauled is {bcm:.0f} x {1+swell} = {lcm:.0f} m3. To produce 300,000 t at {tpd} t per day, the quarry needs 300,000/{tpd} = {300000/tpd:.0f} working days, which is more than the number of days available in a year (about 300 or fewer days after monsoon and holidays); therefore the daily rate must be raised or a second shift or machine is needed."),
 ("Propose a bench design (height, width, face angle, number of benches) for a 60 m high hill, with reasons, and describe the development sequence from the top. (9 marks)", 9,
  [("Bench height 6 to 10 m, limited by the reach of the excavator and drill (safe and selective) (2 marks)", 2),
   ("Working bench wide enough for loader and trucks to work and turn (about 20 to 30 m); final berms 4 to 6 m (2 marks)", 2),
   ("Face angle 60 to 75 degrees in sound rock; overall slope flatter than the face because of berms; check with joint orientation (2 marks)", 2),
   ("Number: about 60/8 = 7 or 8 benches; start from the top, advance down, access ramp at 8 to 10 percent, drainage on each bench (3 marks)", 3)],
  "A bench height of about 6 to 10 m is chosen so that the drill and the excavator can work safely and the face can be inspected and scaled. A working bench needs room for the shovel and the trucks to turn, so it is at least 20 to 30 m wide, while final (safety) berms are left narrower, about 4 to 6 m wide, to catch rockfall. Faces in sound quartzite are planned at about 60 to 75 degrees, subject to the joint pattern, so the overall slope is flatter than the bench face because of the berms. A 60 m hill with 8 m benches has 7 or 8 benches. Work starts from the top and advances downward, with an access ramp at a gradient of about 8 to 10 percent, and every bench is graded and drained so that water does not flow over the face."),
 (f"A wheel loader with a {bucket} m3 bucket (fill factor {fill}) has a cycle time of {cyc} seconds and works {50} minutes in each hour. Calculate its hourly loose output, the hours needed to load the daily loose volume, and the number of {tr_cap:.0f} m3 trucks required if each truck makes a round trip in {tr_cycle:.0f} minutes at 83 percent efficiency, so that the loader is not kept waiting. (9 marks)", 9,
  [(f"Loader output = {bucket} x {fill} x (3600/{cyc}) x (50/60) = {cap_h:.0f} m3/h (3 marks)", 3),
   (f"Time to load {lcm:.0f} m3 = {lcm:.0f}/{cap_h:.0f} = {need_h:.1f} h, within the shift of {hours} h (2 marks)", 2),
   (f"Truck output = (60/{tr_cycle:.0f}) x {tr_cap:.0f} x 0.83 = {tr_per_h:.1f} m3/h each (2 marks)", 2),
   (f"Trucks = {lcm:.0f}/{hours} h / {tr_per_h:.1f} = {lcm/hours/tr_per_h:.2f}, so {trucks} trucks (2 marks)", 2)],
  f"The loader fills {bucket} x {fill} = {bucket*fill:.3f} m3 per cycle and makes 3600/{cyc} = {3600/cyc:.0f} cycles per hour; with 50 productive minutes the output is {bucket*fill:.3f} x {3600/cyc:.0f} x 50/60 = {cap_h:.0f} m3 per hour (loose). To load {lcm:.0f} m3 it needs {need_h:.1f} hours, which fits within the {hours}-hour shift. One truck carries {tr_cap:.0f} m3 and makes 60/{tr_cycle:.0f} = {60/tr_cycle:.2f} trips per hour, so with 83 percent efficiency it moves {tr_per_h:.1f} m3/h. The required hourly rate is {lcm:.0f}/{hours} = {lcm/hours:.0f} m3/h, which needs {lcm/hours/tr_per_h:.2f}, so {trucks} trucks are required (and a spare is advisable)."),
 ("Describe the drilling and blasting plan for the quarry: the hole pattern, explosive and initiation system, and the safety rules for the blast day. (9 marks)", 9,
  [("Pattern: vertical or inclined holes, burden and spacing from the hole diameter and rock (for example burden about 25 to 40 times diameter), staggered pattern, sub-drilling about 0.3 times burden, stemming about 0.7 of burden (3 marks)", 3),
   ("Explosive: ANFO or bulk emulsion for dry/wet holes, packaged column charge near the toe; initiation with non-electric (NONEL) or electronic detonators with delays (3 marks)", 3),
   ("Blast-day safety: guard the danger zone, warning signals, evacuate, checked misfire procedure, only licensed blaster, secure magazine and records, monitor vibration and fly rock (3 marks)", 3)],
  "The holes are drilled in a staggered pattern on the bench. As a guide the burden is about 25 to 40 times the hole diameter, spacing about 1.2 to 1.5 times burden, sub-drilling about 0.3 times burden and stemming about 0.7 times burden, and the exact figures are adjusted by trial blasts, looking at the fragmentation and the back-break. ANFO is used in dry holes and water-resistant bulk emulsion or packaged explosives in wet holes, with a stronger primer at the bottom. The holes are initiated by non-electric or electronic detonators with milliseconds delay between holes and rows, which reduces vibration and improves breakage. On the blast day, the danger zone is cleared and guarded, warning signals are given, only a licensed blaster fires the shot and then checks for misfires before anyone enters; explosives are kept in a secure magazine with a register, and the vibration and fly rock are monitored."),
 ("Explain how the quarry's runoff, dust and noise would be managed in the first year of operation. (9 marks)", 9,
  [("Runoff: catch drains above the pit, benches graded, sediment pond before discharge, protected outlet, no dumping near stream (3 marks)", 3),
   ("Dust: water spray on haul road and crusher, covered trucks, speed limits, dust masks (3 marks)", 3),
   ("Noise and monitoring: working hours, silencers, distance to houses; regular monitoring of water quality, dust and vibration with records (3 marks)", 3)],
  "Runoff is managed by catch drains above the pit that divert clean water, graded benches and haul roads that drain to sediment ponds, and outlets protected against erosion; dumps are kept away from the stream. Dust is controlled by spraying water on the haul roads, at the crusher and loading points, by covering trucks and by speed limits; workers wear masks. Noise is reduced by working only in the day, maintaining silencers and keeping a distance from houses. The company measures the turbidity of discharged water, dust and vibration regularly, keeps records and corrects the problems found.")])
# ================= CASE 2 limestone mine for cement
g1, t1, g2, t2 = 55.0, 600, 47.0, 400
blend = (g1*t1+g2*t2)/(t1+t2)
need = 50.0; x = (need-g2)/(g1-g2)
cs("""CASE: A limestone mine feeding a cement plant
A proposed cement plant needs a steady supply of limestone from a nearby hill mine, 2 km from the plant. The company must decide on the mining method, the quality control and the transport, and must plan for the closure of the mine. The cement plant needs limestone feed containing at least 50 percent CaO on average.""",
[("Explain why quarry-type open-cast mining is most suitable here, and what geological and environmental information should be in the Final Mine Feasibility Study, including the mine plan. (9 marks)", 9,
  [("Open-cast suits a hill deposit near the surface with low stripping ratio, lower cost and safer than underground (3 marks)", 3),
   ("FMFS content under the Mines and Minerals Management Act: mine plan, environment management plan and mine restoration plan (3 marks)", 3),
   ("Information: reserve and grade from drilling and sampling, geology map, hydrology, access, markets, economics (3 marks)", 3)],
  "The deposit is a limestone hill near the surface, so overburden is thin and the stripping ratio is low; open-cast benching is cheaper, gives better recovery and is safer than underground mining. Under the Mines and Minerals Management Act of Bhutan 1995, a Final Mine Feasibility Study must contain a mine plan, an environment management plan and a mine restoration plan. The study should also show the reserve and grade of the limestone from mapping, drilling and sampling, the geology, the hydrology and groundwater, the access, the market (the cement plant), the equipment, the costs and the revenue.", [S_MMMA]),
 (f"Two benches supply limestone: bench A has {t1} t/day at {g1} percent CaO and bench B has {t2} t/day at {g2} percent CaO. Calculate the CaO content of the blend. What fraction of bench A must be mixed with bench B to reach exactly {need:.0f} percent, and what does the plant do if the blend is lower? (9 marks)", 9,
  [(f"Blend = ({g1} x {t1} + {g2} x {t2})/({t1} + {t2}) = {blend:.1f} percent CaO, above the minimum (3 marks)", 3),
   (f"Fraction of A for {need:.0f} percent: x = ({need:.0f} - {g2})/({g1} - {g2}) = {x:.2f}, so about {x*100:.0f} percent A and {100-x*100:.0f} percent B (3 marks)", 3),
   ("If low: increase the share of high-grade bench, add a high-grade source, stockpile and blend, sample regularly, or sweeten with a corrective material (3 marks)", 3)],
  f"The weighted average grade is ({g1} x {t1} + {g2} x {t2})/({t1} + {t2}) = {g1*t1+g2*t2:.0f}/{t1+t2} = {blend:.1f} percent CaO, which is above the minimum of {need:.0f} percent. To obtain exactly {need:.0f} percent, the fraction x of bench A satisfies x x {g1} + (1 - x) x {g2} = {need:.0f}, so x = ({need:.0f} - {g2})/({g1} - {g2}) = {x:.2f}: about {x*100:.0f} percent from bench A and {100-x*100:.0f} percent from bench B. If the blend falls below the target, the share from the richer bench is raised, ore is stockpiled and blended before the crusher, other high-grade sources are added, and the feed is sampled regularly so that the plant is warned."),
 ("Compare a conveyor belt with trucks for taking the crushed limestone over the 2 km distance to the plant. Give the points that decide the choice. (9 marks)", 9,
  [("Conveyor: high capital cost, low operating cost and energy, continuous, less dust and noise, little traffic, needs a steady alignment and slopes (not too steep) (3 marks)", 3),
   ("Trucks: low capital cost, flexible, can serve many benches, higher operating cost and fuel, road dust and accidents (3 marks)", 3),
   ("Decision: tonnage and life of mine (long life and steady rate favour conveyor), terrain, environmental limits near villages and river, cost per tonne comparison (3 marks)", 3)],
  "A conveyor needs a large initial investment but has a low running cost, is continuous, uses less energy per tonne and creates less dust, noise and road traffic; it needs a stable alignment with moderate slope and a regular supply. Trucks have a low initial cost and are flexible, so they can serve several benches and change routes, but have higher fuel and labour cost per tonne, make dust on the road and add traffic risk. For a long mine life and a steady high tonnage over only 2 km, the conveyor often gives the lower cost per tonne and fewer environmental problems; for a short life, a small tonnage or a changing source, trucks are better. A cost per tonne comparison and the terrain decide the choice."),
 ("Describe the dust and noise controls for the crusher and the blasting at the mine, and the measures for the workers' health. (9 marks)", 9,
  [("Dust: water spray, enclosure of crusher and transfer points, dust collectors, paved road and sprinklers (3 marks)", 3),
   ("Noise/blast: silencers, enclosures, blast timing, delay detonators, distance; neighbours informed (3 marks)", 3),
   ("Health: masks, ear protection, medical checks for silicosis, training, drinking water and rest area (3 marks)", 3)],
  "Dust from the crusher is controlled by water sprays, enclosing the crusher and the transfer points, dust collectors, and by sprinkling and paving the haul road. Noise is reduced by silencers and enclosures on the machines, by limiting working hours and by planning blasts so that delays reduce the noise and vibration; people living nearby are told of the blasting time. The workers wear dust masks and ear protection, have medical examinations to detect dust diseases such as silicosis early, receive training, and have drinking water and a rest area."),
 ("Prepare an outline of the closure plan for the mine and say how the bond for restoration works. (9 marks)", 9,
  [("Closure: remove structures, reshape benches and slopes to stable angles, spread topsoil, plant native species, drain water, fence dangerous faces (3 marks)", 3),
   ("Progressive restoration during the mine life and monitoring after closure (3 marks)", 3),
   ("Environmental restoration bond: a security deposit from the lessee to cover reclamation if the lessee fails; refunded after certification by the Department of Geology and Mines (3 marks)", 3)],
  "At closure, the plant and buildings are removed, the benches and the dump slopes are reshaped to stable angles, topsoil is spread and local species are planted, the drains are completed so that the area does not erode, and any dangerous high faces are fenced or benched. The best practice is progressive restoration, in which worked-out areas are restored during the life of the mine, with monitoring for some years after closure. A lessee also deposits an environmental restoration bond. This is a security deposit that is used to carry out the restoration if the lessee fails to do so, and is returned to the lessee after the Department of Geology and Mines certifies that the restoration is complete.", [S_ERB])])
# ================= CASE 3 accident
cs("""CASE: Rockfall accident in a quarry
At 10:30 on a monsoon morning, a rock about one cubic metre in size fell from the upper bench of a quarry and struck a loader operator working at the toe of the face. The operator was seriously injured. The face had been blasted three days earlier. Work was stopped, and you are the mine manager asked to deal with the situation.""",
[("List the immediate actions that the mine manager should take in the first hours after the accident, including the duty to inform the authorities. (9 marks)", 9,
  [("Stop work in the area, give first aid, call ambulance and transport to hospital (3 marks)", 3),
   ("Secure the scene (barricade the face, preserve evidence, photographs) and make the area safe from further falls (3 marks)", 3),
   ("Inform the regulator (Department of Geology and Mines) and the company management and the family as required by the rules; start an investigation team (3 marks)", 3)],
  "The first duty is to the injured person: work in the area is stopped, first aid is given and an ambulance is called, with someone sent along to the hospital. The area under the face is barricaded and nobody is allowed to enter until the remaining loose rock has been checked, and the scene is photographed and left as it is for the investigation. The accident must then be reported without delay to the regulator, the Department of Geology and Mines, and to the company management, in the form and within the time required by the mining rules in force, and the family of the worker is informed. An investigation team is formed."),
 ("Describe how you would investigate the cause of the accident and name the likely causes and the contributing factors. (9 marks)", 9,
  [("Method: interview the witnesses, check the blast record, face inspection, rainfall, supervision and training records, equipment and PPE (3 marks)", 3),
   ("Likely causes: loose rock left after blasting; weakened by monsoon rain and joints; no scaling or inspection; machine working at the toe of an unstable face (3 marks)", 3),
   ("Root causes: weak inspection system, poor planning of work, supervisory failure; use of the 'why' method or a fishbone diagram (3 marks)", 3)],
  "The investigation team interviews the operator (if possible), the witnesses and the supervisor, and checks the blast records, the daily face inspection records, the rainfall of the previous days, the training and supervision records and the condition of the machine and the safety equipment. The likely immediate cause is loose rock left on the face after the blast, weakened by the monsoon rain and the joints; contributing factors are no scaling or inspection of the face, and work under the face by the loader. The root causes are found with the repeated 'why' method or a fishbone diagram and usually include weak inspection and supervision systems and poor planning of work around the face."),
 (f"The quarry worked {hrsw:,} man-hours in the last year, with this accident (50 working days lost so far) as the only lost-time injury. Calculate the lost-time injury frequency rate and the severity rate, and explain why these rates alone are not a good measure of safety in a small quarry. (9 marks)", 9,
  [(f"LTIFR = 1 x 1,000,000/{hrsw:,} = {1e6/hrsw:.1f} (3 marks)", 3),
   (f"Severity rate = 50 x 1,000,000/{hrsw:,} = {50e6/hrsw:.0f} days per million man-hours (3 marks)", 3),
   ("Small numbers: one event changes the rate a lot, near misses are not counted; use leading indicators (inspections done, near-miss reports, training) too (3 marks)", 3)],
  f"The frequency rate is the number of lost-time injuries per million man-hours: 1 x 1,000,000/{hrsw:,} = {1e6/hrsw:.1f}. The severity rate is the days lost per million man-hours: 50 x 1,000,000/{hrsw:,} = {50e6/hrsw:.0f}. In a small quarry the number of hours is small and the injuries are few, so one event changes the rates a lot, and they say nothing about near misses or hazards that did not hurt anyone. Leading indicators, such as the number of face inspections completed, near-miss reports, training sessions and corrective actions closed, should be followed with the rates."),
 ("Prepare a risk assessment for the work below the benches and list the corrective and preventive actions to be put in place. (9 marks)", 9,
  [("Hazard, who is harmed, likelihood and consequence, risk rating on a matrix (3 marks)", 3),
   ("Controls by the hierarchy: no work below an unscaled face; mechanical scaling after every blast; catch berms and fence; safe distance; rain-triggered inspection (3 marks)", 3),
   ("Assign responsibility and dates; review after changes (3 marks)", 3)],
  "The risk assessment lists the hazard (rockfall from the bench), the people exposed (loader operators and labourers at the toe), the likelihood (high after blasting and heavy rain) and the consequence (death or serious injury), and gives the risk a rating on a risk matrix, which here is high. The controls follow the hierarchy: nobody works under a face that has not been inspected and scaled; mechanical scaling is done after every blast and after heavy rain; catch berms, fences and a safe distance are provided; machines work at a safe standoff and with protected cabins. Each action has a named person and a date, and the assessment is reviewed after changes in the work or after any incident."),
 ("Describe the safety management system and training that you will introduce to prevent a repeat, including emergency preparedness. (9 marks)", 9,
  [("Safety policy, safety officer, daily toolbox talks, inspection schedule, permit to work near faces (3 marks)", 3),
   ("Training for workers and supervisors, first-aid trained persons, PPE use and checking (3 marks)", 3),
   ("Emergency plan: first-aid box, vehicle on site, hospital contacts, drills; accident register and review meetings (3 marks)", 3)],
  "A written safety policy is put in place with a named safety officer, a daily toolbox talk before work, a schedule of face inspections by a competent person and a permit to work near faces. All workers and supervisors are trained, a number of them in first aid, and the use of PPE is checked. An emergency plan lists the first-aid facilities, the vehicle that is always available, the telephone numbers of the hospital and the authorities, and rescue drills are held. All accidents and near misses are recorded and discussed at regular review meetings so that the lessons are applied.")])
# ================= CASE 4 environment / restoration
area_ha = 5; spacing_ = 2.0; plants = area_ha*10000/(spacing_*spacing_); topsoil_depth = 0.15
ts_vol = area_ha*10000*topsoil_depth
cs("""CASE: Environmental management and restoration of a river-bank quarry
A quarry extracts sand and gravel from a terrace beside a river. The Dzongkhag has received complaints about muddy water in the river, dust on the road and the loss of farmland. The company must submit an environment management plan and a mine restoration plan before its lease is renewed. The worked-out area to be restored is 5 hectares.""",
[("List the environmental impacts of the quarry, and the monitoring that should be done, with the parameters and frequency. (9 marks)", 9,
  [("Impacts: turbidity and siltation of river, bank erosion, change of channel, dust, noise, loss of farmland and habitat, traffic, landscape (3 marks)", 3),
   ("Monitoring: water turbidity/suspended solids upstream and downstream, dust, noise, vibration if blasting (3 marks)", 3),
   ("Frequency and records: monthly in dry season, weekly in monsoon and after heavy rain; results kept and reported (3 marks)", 3)],
  "The main impacts are muddy water and siltation of the river, erosion of the bank and a change in the river channel, dust and noise, traffic on the village road, loss of farmland and habitat, and damage to the landscape. The company must monitor the turbidity or suspended solids of the river upstream and downstream of the quarry, the dust at the road and the village, and the noise, and the vibration where blasting is used. Samples are taken regularly, for example monthly in the dry season and weekly in the monsoon and after heavy rain, the results are recorded and reported to the authorities, and any value above the limit leads to action."),
 ("Describe the measures to prevent the river from being polluted and the bank from eroding, and to keep a safe distance from the river. (9 marks)", 9,
  [("Buffer: leave an undisturbed strip next to the river bank and do not excavate below the water level or near the bank (3 marks)", 3),
   ("Settling ponds and drains: wash water goes to sediment ponds; no direct discharge; (3 marks)", 3),
   ("Bank protection: vegetation, stone revetment/gabions, limit the extraction rate to the replenishment of the river (3 marks)", 3)],
  "A strip next to the river bank is left undisturbed, and no excavation is done close to the bank or deeper than the permitted level, so that the river does not shift towards the pit. Wash water and runoff pass through settling ponds before they reach the river, and nothing is discharged directly. The bank is protected with vegetation, a stone revetment or gabions, and the amount of material extracted is limited to what the river brings in each year so that the river bed does not fall."),
 (f"Calculate the quantity of topsoil to be stored and later spread over the {area_ha} ha at a depth of {int(topsoil_depth*100)} cm, and the number of tree saplings needed at {spacing_:.0f} m x {spacing_:.0f} m spacing. Describe how the topsoil should be handled. (9 marks)", 9,
  [(f"Topsoil volume = {area_ha} x 10,000 x {topsoil_depth} = {ts_vol:,.0f} m3 (3 marks)", 3),
   (f"Saplings = {area_ha*10000:,}/({spacing_:.0f} x {spacing_:.0f}) = {plants:,.0f} (plus about 10 to 20 percent for replacement) (3 marks)", 3),
   ("Handling: strip and store separately in low heaps (under 2 m), protect from erosion with grass, drain, avoid compaction, spread within a short time (3 marks)", 3)],
  f"The topsoil volume is area x depth = {area_ha} x 10,000 m2 x {topsoil_depth} m = {ts_vol:,.0f} m3. The number of saplings at {spacing_:.0f} m x {spacing_:.0f} m (4 m2 per plant) is {area_ha*10000:,}/{spacing_*spacing_:.0f} = {plants:,.0f}, and about 10 to 20 percent extra should be raised to replace the plants that die. The topsoil is stripped before the excavation and stored separately from the subsoil in low heaps (lower than about 2 m, so that the biological activity is kept), protected with grass or a cover against erosion and drained; it is spread over the restored surface as soon as possible and not driven over by heavy machines, to avoid compaction."),
 ("Prepare the outline of the mine restoration plan: final land use, earthworks, planting and maintenance, and the schedule. (9 marks)", 9,
  [("Final land use chosen with the community (farmland, forest, pond) (2 marks)", 2),
   ("Earthworks: fill or grade the pit to stable slopes, drains, remove debris, return topsoil (3 marks)", 3),
   ("Planting of suitable native species, fertiliser as needed, watering, protection from grazing, replacing dead plants for 3 to 5 years (2 marks)", 2),
   ("Schedule and cost, responsible persons, progressive restoration and monitoring (2 marks)", 2)],
  "The final land use is agreed with the Gewog and the landowners: for example, farmland where the terrace is again level, forest on the steep parts, and a pond where water collects. The earthworks reshape the pit and the dumps to stable slopes, restore the drainage, remove all scrap and equipment, and spread the stored topsoil. Suitable native trees and grasses are planted at the start of the monsoon and are fertilised and watered if needed, protected from grazing and replaced if they die, for about three to five years. The plan gives the schedule, the cost and the person responsible for each task, restores worked-out areas progressively, and includes monitoring after the work."),
 ("Explain the purpose of the environmental restoration bond and how the company's restoration plan is linked to it. (9 marks)", 9,
  [("Bond is a security deposit from the lessee that ensures that restoration is done at surrender, termination or expiry of the lease (3 marks)", 3),
   ("If the lessee fails, the authority uses the bond to pay for the reclamation (3 marks)", 3),
   ("Linkage: the cost estimate in the restoration plan supports the bond amount; the bond is refunded after the Department of Geology and Mines certifies the work (3 marks)", 3)],
  "The environmental restoration bond is a security deposit that the lessee gives to the government so that there is money to restore the mined area when the lease is surrendered, terminated or has expired. If the lessee does not carry out the restoration, the authority uses the deposit to pay for the work. The restoration plan, with its earthwork, planting and monitoring costs, is the basis on which the bond is set and reviewed; when the Department of Geology and Mines certifies that the required restoration has been done, the bond is refunded. (The exact amount is decided by the formula and rules of the current regulations, which should be consulted.)", [S_ERB])])
for c, (intro, items, iss) in enumerate(CASEL, 1):
    extra = [x for it in items if len(it) > 4 for x in it[4]]
    iss = list(dict.fromkeys(list(iss) + extra))
    Q += case_new(GROUP_TAG, c, T, intro, [it[:4] for it in items], issues=iss)
assert len([q for q in Q if q["type"] == "short_answer"]) == 13 and len(CASEL) == 4
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 5, "marks_each": 5, "answer_any": None},
    {"title": "Section B: Case study (answer either Option I or Option II)", "type": "passage", "count": 2, "marks_each": 45, "answer_any": 1},
]
