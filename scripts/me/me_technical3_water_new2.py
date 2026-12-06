"""ME Technical Paper III (Subject Specialisation Paper), Water Engineering: NEW questions, batch 2 (non-MCQ).
Written by Claude (not from a real paper) to give the specialisation `water-engineering` more fresh mocks of Section A Part II
and Section B. 30 short-answer questions (5 marks each, 2-3 parts) and 49 Section B questions of 10 marks each (one case
group of one question each, the layout of the 2022/2023/2025 papers: "answer any five of six"). Section B questions are
computed hydraulic, hydrology, water-supply, sanitation, irrigation, dam and estimating problems; every number in the key
points and model answers is produced by python3 inside this module from the data in the stem, so stem and answer cannot drift
apart. Formulae needed beyond the standard ones are given in the stem. The only outside facts used (WHO chlorine contact
conditions, WHO 4th edition) were checked by web search summaries; sources are in ai_review.issues. Everything is in Claude's
own words. Every item is marked new and flagged for editors; no past-paper appearance (SOURCE year None).
Answer keys and model answers: please check before publishing.
"""
import os, runpy, math, re
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, saq_new, case_new = _c["RUBRIC"], _c["STANDARD"], _c["saq_new"], _c["case_new"]

BATCH = "ME Paper III (Technical, Water Engineering): new questions, batch 2"
GROUP_TAG = "waternew2"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "water-engineering"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Water Engineering"
T = TOPIC
g = 9.81
S_WHO = "Source: WHO, Guidelines for drinking-water quality, 4th edition incorporating the 1st addendum https://www.who.int/publications/i/item/9789241549950 ; WHO treatment methods annex https://www.who.int/docs/default-source/wash-documents/wash-chemicals/treatment-methods-and-performance.pdf"
def r(x, d=2): return f"{x:,.{d}f}" if abs(x) >= 10000 else f"{x:.{d}f}"
def bis(fn, lo, hi, n=200):
    for _ in range(n):
        mid = (lo + hi) / 2
        if (fn(lo) > 0) == (fn(mid) > 0): lo = mid
        else: hi = mid
    return (lo + hi) / 2
CASES = []   # (stem, kp, model, issues)
_PW = [(r"\bf2/", "f^2/"), (r"\bV2\b", "V^2"), (r"\by2\b", "y^2"), (r"\bz2\b", "z^2"), (r"\bD2/", "D^2/"), (r"\bd2/", "d^2/"), (r"\bq2/", "q^2/"), (r"\bh3/", "h^3/"), (r"\bD5\b", "D^5"), (r"\bDi5\b", "Di^5"), (r"\bpi2\b", "pi^2"), (r"\bQ2\b(?= x|/)", "Q^2"), (r"\bFr1\b", "Fr1")]
def _sp(t):
    for a, b in _PW: t = re.sub(a, b, t)
    return re.sub(r"(?<=\d),(?=\d{3}(?!\d))", " ", t)
def add(stem, kp, model, issues=()):
    stem, model = _sp(stem), _sp(model); kp = [(_sp(a), b) for a, b in kp]
    assert sum(m for _, m in kp) == 10, (stem[:50], sum(m for _, m in kp))
    CASES.append((stem, kp, model, list(issues)))

# ============================================================ Section B questions (10 marks each)
# ---- F1 hydrostatic force on a vertical gate
def gate(place, b, h, d1, kind):
    A = b*h; yb = d1 + h/2; F = 9.81*A*yb; I = b*h**3/12; hcp = yb + I/(A*yb); arm = hcp - d1; M = F*arm
    stem = (f"{place} A vertical rectangular {kind} {b} m wide and {h} m high is hinged along its top edge, which lies {d1} m below the free surface of the water on one side; the other side is dry. "
            f"Take the unit weight of water as 9.81 kN/m3. Find (i) the total hydrostatic force on the {kind}, (ii) the depth of its centre of pressure below the free surface, and (iii) the moment of the water force about the hinge.")
    add(stem, [(f"(i) F = w A h-bar = 9.81 x {b*h:.2f} x {yb:.2f} = {F:.1f} kN", 3.5), (f"(ii) I = b h3/12 = {I:.3f} m4; h-cp = h-bar + I/(A h-bar) = {hcp:.3f} m", 3.5), (f"(iii) moment about the hinge = F x (h-cp - {d1}) = {F:.1f} x {arm:.3f} = {M:.1f} kN m", 3)],
        f"(i) The centroid of the {kind} is at h-bar = {d1} + {h}/2 = {yb:.2f} m below the surface and its area is A = {b} x {h} = {A:.2f} m2, so the force is F = w A h-bar = 9.81 x {A:.2f} x {yb:.2f} = {F:.1f} kN, acting normal to the {kind}. (ii) The second moment of area about the centroidal horizontal axis is I = b h3/12 = {I:.3f} m4. The centre of pressure lies below the centroid: h-cp = h-bar + I/(A h-bar) = {yb:.2f} + {I:.3f}/({A:.2f} x {yb:.2f}) = {hcp:.3f} m below the free surface. (iii) The lever arm about the top hinge is h-cp - {d1} = {arm:.3f} m, so the moment is {F:.1f} x {arm:.3f} = {M:.1f} kN m; this must be balanced by the opening or closing force at the gate.")
gate("A sluice gate of a small irrigation tank.", 1.5, 2.0, 1.0, "gate")
gate("The wall of a settling chamber has an inspection hatch.", 0.9, 1.2, 2.5, "hatch")

# ---- F2 Darcy-Weisbach pumping main
def pumpmain(place, Lm, D, Q, f, Hs, eta):
    A = math.pi*D**2/4; v = Q/A; hf = f*Lm*v**2/(2*g*D); H = Hs+hf; P = 9.81*Q*H/eta
    add(f"{place} Water is pumped at {Q*1000:.0f} L/s through a rising main {Lm} m long and {D*1000:.0f} mm in diameter (Darcy friction factor f = {f}) to a tank whose water level is {Hs} m above the pump sump. Neglect minor losses. Find (i) the velocity in the main, (ii) the friction head loss by the Darcy-Weisbach equation, and (iii) the power input to the pump motor if the overall efficiency is {eta*100:.0f}%.",
        [(f"(i) v = Q/A = {Q}/{A:.4f} = {v:.2f} m/s", 2.5), (f"(ii) hf = f L v2/(2 g D) = {hf:.2f} m", 3.5), (f"(iii) total head = {Hs} + {hf:.2f} = {H:.2f} m; P = w Q H/eta = {P:.1f} kW", 4)],
        f"(i) Area of the pipe A = pi x {D}^2/4 = {A:.4f} m2; velocity v = Q/A = {Q}/{A:.4f} = {v:.2f} m/s. (ii) Darcy-Weisbach: hf = f L v2/(2 g D) = {f} x {Lm} x {v:.2f}^2/(2 x 9.81 x {D}) = {hf:.2f} m. (iii) The pump must lift the water {Hs} m and overcome friction, so the total head is H = {Hs} + {hf:.2f} = {H:.2f} m. Power input P = w Q H/eta = 9.81 x {Q} x {H:.2f}/{eta} = {P:.1f} kW. A motor of the next higher standard rating would be selected.")
pumpmain("A town supply scheme.", 1800, 0.30, 0.09, 0.022, 46, 0.65)

# ---- F3 Hazen-Williams
def hw(place, Lm, D, Q, C, Hin, Zend, C2):
    hf = 10.67*Lm*Q**1.852/(C**1.852*D**4.87); hf2 = 10.67*Lm*Q**1.852/(C2**1.852*D**4.87)
    add(f"{place} A gravity main {Lm} m long and {D*1000:.0f} mm in diameter (new, C = {C}) carries {Q*1000:.0f} L/s. The Hazen-Williams equation in SI units is hf = 10.67 L Q^1.852 / (C^1.852 D^4.87), with Q in m3/s. The energy level at the start is {Hin} m and the pipe end is at level {Zend} m. Find (i) the friction head loss, (ii) the residual pressure head at the end, and (iii) the head loss after some years when C falls to {C2}.",
        [(f"(i) hf = 10.67 x {Lm} x {Q}^1.852 /({C}^1.852 x {D}^4.87) = {hf:.2f} m", 4), (f"(ii) residual head = {Hin} - {hf:.2f} - {Zend} = {Hin-hf-Zend:.2f} m", 3), (f"(iii) with C = {C2}: hf = {hf2:.2f} m, i.e. {100*(hf2/hf-1):.0f}% more; residual {Hin-hf2-Zend:.2f} m", 3)],
        f"(i) hf = 10.67 L Q^1.852/(C^1.852 D^4.87) = 10.67 x {Lm} x {Q}^1.852/({C}^1.852 x {D}^4.87) = {hf:.2f} m. (ii) Residual pressure head at the end = (energy level at start - hf) - end level = {Hin} - {hf:.2f} - {Zend} = {Hin-hf-Zend:.2f} m of water, which must meet the minimum residual head required at the tap or tank. (iii) After ageing (C = {C2}) hf = {hf2:.2f} m, an increase of {100*(hf2/hf-1):.0f}%, so the residual head falls to {Hin-hf2-Zend:.2f} m; the design should allow for this loss of capacity by flushing, scraping or choosing a larger pipe.")
hw("A village supply from a spring-fed tank.", 2400, 0.15, 0.012, 130, 118, 62, 100)

# ---- F4 parallel pipes
def parallel(place, pipes, Qt, f):
    cs = [math.pi**2*g*D**5/(8*f*Lm) for D, Lm in pipes]; sq = [math.sqrt(c) for c in cs]
    h = (Qt/sum(sq))**2; qs = [s*math.sqrt(h) for s in sq]
    lines = "; ".join(f"pipe {i+1} (D = {D*1000:.0f} mm, L = {Lm} m)" for i, (D, Lm) in enumerate(pipes))
    qtxt = ", ".join(f"Q{i+1} = {q*1000:.1f} L/s" for i, q in enumerate(qs))
    add(f"{place} {len(pipes)} pipes join the same two points: {lines}. The total flow is {Qt*1000:.0f} L/s and the friction factor is f = {f} for all pipes (ignore minor losses; use hf = 8 f L Q2/(pi2 g D5)). Find (i) the head loss between the two points, (ii) the flow in each pipe, and (iii) comment on how the flow divides.",
        [("Principle: head loss is the same in all parallel pipes and the flows add up to the total", 2), (f"(i) head loss h = (Q / sum of sqrt(pi2 g D5/(8 f L)))2 = {h:.2f} m", 3.5), (f"(ii) {qtxt}", 3), ("(iii) larger, shorter pipe carries more; flow in a pipe is proportional to the square root of D5/L", 1.5)],
        f"For parallel pipes the head loss h is common and Q = Q1 + Q2 + ... For each pipe h = 8 f L Q2/(pi2 g D5), so Qi = ci x sqrt(h) where ci = sqrt(pi2 g Di5/(8 f Li)). The constants are " + ", ".join(f"c{i+1} = {s:.5f}" for i, s in enumerate(sq)) + f". Then sqrt(h) = {Qt}/{sum(sq):.5f}, giving h = {h:.2f} m. Flows: {qtxt}. The pipe with the larger diameter and shorter length takes the bigger share because Q is proportional to sqrt(D5/L); the result also shows why laying a second pipe beside an old one raises capacity less than proportionally to its area.")
parallel("A town has an old and a new main on the same route.", [(0.25, 1200), (0.20, 900)], 0.14, 0.02)
parallel("A treatment plant is fed through three parallel mains.", [(0.30, 800), (0.20, 800), (0.15, 600)], 0.20, 0.025)

# ---- F5 critical depth
def crit(place, Q, b, y1):
    q = Q/b; yc = (q**2/g)**(1/3); Em = 1.5*yc; v1 = q/y1; Fr = v1/math.sqrt(g*y1); E1 = y1+v1**2/(2*g); vc = math.sqrt(g*yc); typ = "subcritical (tranquil)" if Fr < 1 else "supercritical (rapid)"
    add(f"{place} A rectangular channel {b} m wide carries {Q} m3/s. Find (i) the critical depth and critical velocity, (ii) the minimum specific energy, and (iii) the Froude number and type of flow when the depth is {y1} m, together with the specific energy at that depth.",
        [(f"(i) q = {q:.3f} m2/s; yc = (q2/g)^(1/3) = {yc:.3f} m; vc = sqrt(g yc) = {vc:.2f} m/s", 3.5), (f"(ii) Emin = 1.5 yc = {Em:.3f} m", 2), (f"(iii) v = {v1:.3f} m/s; Fr = {Fr:.2f} - {typ}; E = {E1:.3f} m", 4.5)],
        f"(i) Discharge per metre width q = {Q}/{b} = {q:.3f} m2/s. For a rectangular channel yc = (q2/g)^(1/3) = ({q:.3f}^2/9.81)^(1/3) = {yc:.3f} m and vc = sqrt(g yc) = {vc:.2f} m/s. (ii) At critical flow the specific energy is minimum: Emin = 1.5 yc = {Em:.3f} m. (iii) At y = {y1} m the velocity is {q:.3f}/{y1} = {v1:.3f} m/s; Fr = v/sqrt(g y) = {Fr:.2f}, so the flow is {typ} because the depth is {'greater' if y1 > yc else 'less'} than the critical depth. Specific energy E = y + v2/2g = {y1} + {v1**2/(2*g):.3f} = {E1:.3f} m, which is {'above' if E1>Em else 'equal to'} the minimum value.")
crit("The designer of a concrete-lined irrigation channel in a paddy valley wants to know the flow regime before fixing the freeboard and the check structures.", 9.0, 3.0, 2.0)
crit("Below the gate of a power-channel forebay the water enters a steep chute, and the engineer must know whether the flow is rapid or tranquil.", 6.4, 2.0, 0.55)

# ---- F6 hydraulic jump
def jump(place, b, Q, y1):
    q = Q/b; v1 = q/y1; Fr = v1/math.sqrt(g*y1); y2 = y1/2*(math.sqrt(1+8*Fr**2)-1); v2 = q/y2; dE = (y2-y1)**3/(4*y1*y2); P = 9.81*Q*dE
    add(f"{place} A rectangular channel {b} m wide carries {Q} m3/s. Water leaves a sluice gate at a depth of {y1} m and a hydraulic jump forms downstream. Find (i) the Froude number before the jump, (ii) the sequent (downstream) depth and velocity, and (iii) the energy loss in the jump and the power dissipated.",
        [(f"(i) v1 = {v1:.2f} m/s; Fr1 = {Fr:.2f}", 2.5), (f"(ii) y2 = y1/2 (sqrt(1 + 8 Fr1^2) - 1) = {y2:.3f} m; v2 = {v2:.2f} m/s", 4), (f"(iii) dE = (y2 - y1)^3/(4 y1 y2) = {dE:.3f} m; power = w Q dE = {P:.1f} kW", 3.5)],
        f"(i) q = {Q}/{b} = {q:.3f} m2/s; v1 = q/y1 = {v1:.2f} m/s; Fr1 = v1/sqrt(g y1) = {Fr:.2f} (greater than 1, so a jump is possible). (ii) Sequent depth y2 = (y1/2)(sqrt(1 + 8 Fr1^2) - 1) = {y2:.3f} m; v2 = q/y2 = {v2:.2f} m/s. (iii) Energy loss dE = (y2 - y1)^3/(4 y1 y2) = {dE:.3f} m of water; power dissipated = w Q dE = 9.81 x {Q} x {dE:.3f} = {P:.1f} kW. This energy is turned into turbulence and heat in the stilling basin, which is why a jump is used to protect the downstream bed.")
jump("Below a diversion weir.", 4.0, 12.0, 0.6)
jump("At the foot of a drop structure in a canal.", 2.5, 5.0, 0.45)

# ---- F7 trapezoidal channel by Manning, find depth
def trap(place, Q, b, z, n, S):
    def Qf(y):
        A = (b+z*y)*y; P = b+2*y*math.sqrt(1+z*z); return A*(A/P)**(2/3)*math.sqrt(S)/n
    y = bis(lambda y: Qf(y)-Q, 0.01, 10); A = (b+z*y)*y; P = b+2*y*math.sqrt(1+z*z); R = A/P; v = Q/A; T_ = b+2*z*y; Fr = v/math.sqrt(g*A/T_)
    add(f"{place} A trapezoidal earth channel with bottom width {b} m and side slopes {z}H : 1V is laid at a slope of 1 in {round(1/S)} (Manning n = {n}). It must carry {Q} m3/s. By trial find (i) the normal depth, (ii) the mean velocity, and (iii) the Froude number, and say whether the velocity is safe against erosion if the permissible velocity is 1.0 m/s.",
        [("Manning: Q = (1/n) A R^(2/3) S^(1/2) solved by trial for depth", 2), (f"(i) y = {y:.3f} m (A = {A:.3f} m2, P = {P:.3f} m, R = {R:.3f} m)", 3.5), (f"(ii) v = Q/A = {v:.3f} m/s", 2), (f"(iii) Fr = v/sqrt(g A/T) = {Fr:.2f} (subcritical); v {'<=' if v<=1.0 else '>'} 1.0 m/s so the channel is {'safe' if v<=1.0 else 'not safe against scour'}", 2.5)],
        f"Q = (1/n) A R^(2/3) S^(1/2) with A = (b + z y) y and P = b + 2 y sqrt(1 + z2). Trying depths: the discharge is {Qf(y*0.9):.2f} m3/s at y = {y*0.9:.3f} m, {Qf(y*1.1):.2f} m3/s at y = {y*1.1:.3f} m, and equals {Q} m3/s at y = {y:.3f} m. At this depth A = {A:.3f} m2, P = {P:.3f} m and R = {R:.3f} m. Velocity v = Q/A = {v:.3f} m/s. Top width T = {T_:.2f} m, so Fr = v/sqrt(g A/T) = {Fr:.2f}, which is less than 1: the flow is subcritical. The velocity is {'below' if v<=1.0 else 'above'} the permissible 1.0 m/s, so the section is {'safe against erosion' if v<=1.0 else 'liable to scour and the slope should be flattened or the bed lined'}.")
trap("A new irrigation channel in a valley.", 6.0, 3.0, 1.5, 0.025, 1/2500)
trap("A drainage channel for a stream diversion.", 3.5, 2.0, 2.0, 0.030, 1/1500)

# ---- F8 most economical trapezoid
def econ(place, Q, z, n, S):
    k = 2*(math.sqrt(1+z*z)-z)
    def Qf(y):
        b = k*y; A = (b+z*y)*y; return A*(y/2)**(2/3)*math.sqrt(S)/n
    y = bis(lambda y: Qf(y)-Q, 0.05, 10); b = k*y; A = (b+z*y)*y; v = Q/A
    add(f"{place} Design the most economical (best hydraulic) trapezoidal section for a lined canal that carries {Q} m3/s on a slope of 1 in {round(1/S)}, with side slopes {z}H : 1V and Manning n = {n}. State the conditions used, find the depth and bottom width, and the velocity.",
        [("Conditions: half the top width = sloping side; R = y/2", 2.5), (f"b = 2 y (sqrt(1 + z2) - z) = {k:.4f} y", 2), (f"A = {A/y**2:.4f} y2; Q = (1/n) A (y/2)^(2/3) S^(1/2) gives y = {y:.3f} m", 3.5), (f"b = {b:.3f} m; v = {v:.3f} m/s", 2)],
        f"For the most economical trapezoid the hydraulic radius is R = y/2 and the sloping side equals half the top width, which gives b = 2 y (sqrt(1 + z2) - z) = 2 y (sqrt(1 + {z}^2) - {z}) = {k:.4f} y. Then A = (b + z y) y = {A/y**2:.4f} y2. Manning: Q = (1/n) A R^(2/3) S^(1/2) = (1/{n}) x {A/y**2:.4f} y2 x (y/2)^(2/3) x {math.sqrt(S):.5f} = {Q}. Solving gives y = {y:.3f} m, b = {b:.3f} m, A = {A:.3f} m2 and v = Q/A = {v:.3f} m/s. Such a section carries the largest discharge for a given area and slope, so it needs the least excavation and lining, although very deep sections are not always practical.")
econ("A lined power canal.", 8.0, 1.0, 0.016, 1/2000)

# ---- F9 weirs
def broad(place, Cd, L, H):
    Q = 1.705*Cd*L*H**1.5; Q2 = 1.705*Cd*L*(H*1.2)**1.5
    add(f"{place} The discharge over a broad-crested weir is Q = 1.705 Cd L H^1.5 (SI units, H = head over the crest). A weir of crest length {L} m with Cd = {Cd} works under a head of {H} m. Find (i) the discharge, (ii) the discharge if the head rises by 20%, and (iii) the percentage change in discharge and a short comment on what this shows for flood flows.",
        [(f"(i) Q = 1.705 x {Cd} x {L} x {H}^1.5 = {Q:.2f} m3/s", 3.5), (f"(ii) new head {H*1.2:.3f} m; Q = {Q2:.2f} m3/s", 3), (f"(iii) change = {100*(Q2/Q-1):.1f}% (Q varies as H^1.5, 1.2^1.5 = {1.2**1.5:.3f})", 2), ("Comment: a small rise in head gives a larger rise in discharge; the afflux must be limited upstream", 1.5)],
        f"(i) Q = 1.705 Cd L H^1.5 = 1.705 x {Cd} x {L} x {H}^1.5 = {Q:.2f} m3/s. (ii) With the head raised by 20% to {H*1.2:.3f} m, Q = 1.705 x {Cd} x {L} x {H*1.2:.3f}^1.5 = {Q2:.2f} m3/s. (iii) Because Q is proportional to H^1.5, a 20% rise in head gives {1.2**1.5:.3f} times the discharge, an increase of {100*(Q2/Q-1):.1f}%. Hence the water level upstream of a weir is sensitive to flood discharge, and the afflux upstream (flooding of fields and banks) must be checked for the design flood.")
broad("A weir across a hill stream.", 0.85, 12.0, 0.45)
def vnotch(place, th, Cd, H):
    Q = 8/15*Cd*math.sqrt(2*g)*math.tan(math.radians(th/2))*H**2.5; Q2 = Q*(1.5)**2.5
    add(f"{place} A {th} degree V-notch is used to measure the flow of a small stream. For a V-notch Q = (8/15) Cd sqrt(2g) tan(theta/2) H^2.5. Find (i) the discharge when Cd = {Cd} and H = {H} m, (ii) the discharge if the head becomes 1.5 times larger, and (iii) the error in discharge caused by a head-reading error of 2 mm at H = {H} m.",
        [(f"(i) Q = {Q*1000:.1f} L/s", 4), (f"(ii) Q = Q x 1.5^2.5 = {Q2*1000:.1f} L/s", 2.5), (f"(iii) dQ/Q = 2.5 dH/H = {2.5*0.002/H*100:.2f}% (about {Q*2.5*0.002/H*1000:.2f} L/s)", 3.5)],
        f"(i) Q = (8/15) x {Cd} x sqrt(2 x 9.81) x tan({th/2:.0f} deg) x {H}^2.5 = {Q:.5f} m3/s = {Q*1000:.1f} L/s. (ii) Q is proportional to H^2.5, so with 1.5 H the discharge is {Q:.5f} x 1.5^2.5 = {Q2:.5f} m3/s = {Q2*1000:.1f} L/s. (iii) From Q = k H^2.5, dQ/Q = 2.5 dH/H = 2.5 x 0.002/{H} = {2.5*0.002/H:.4f}, i.e. {2.5*0.002/H*100:.2f}% or about {Q*2.5*0.002/H*1000:.2f} L/s. A V-notch is accurate for small flows because the head is large, but it is very sensitive to the head reading, so the gauge must be read carefully.")
vnotch("A research station measures the flow of a hill stream.", 90, 0.60, 0.18)

# ---- F10 orifice emptying
def emptying(place, shape, dim, H1, H2, d, Cd):
    A = dim if shape == "rect" else math.pi*dim**2/4
    a = math.pi*d**2/4; t = 2*A/(Cd*a*math.sqrt(2*g))*(math.sqrt(H1)-math.sqrt(H2)); Q1 = Cd*a*math.sqrt(2*g*H1)
    tank = f"a tank with a plan area of {A:.2f} m2" if shape == "rect" else f"a circular tank {dim} m in diameter"
    add(f"{place} Water drains from {tank} through a sharp-edged circular orifice {d*1000:.0f} mm in diameter (Cd = {Cd}) at the bottom of the tank. The water depth falls from {H1} m to {H2} m. Derive the time of emptying formula and use it to find (i) the initial discharge, and (ii) the time taken for the fall.",
        [("Derivation: -A dh = Cd a sqrt(2 g h) dt; integrate to t = 2A (sqrt(H1) - sqrt(H2))/(Cd a sqrt(2g))", 4), (f"(i) Q1 = Cd a sqrt(2 g H1) = {Q1*1000:.2f} L/s", 2.5), (f"(ii) t = {t:.0f} s = {t/60:.1f} min", 3.5)],
        f"Let the depth be h at time t. In a small time dt the volume leaving is Cd a sqrt(2 g h) dt and the level falls by dh, so -A dh = Cd a sqrt(2 g h) dt. Integrating from H1 to H2: t = 2A (sqrt(H1) - sqrt(H2))/(Cd a sqrt(2g)). Orifice area a = pi x {d}^2/4 = {a:.6f} m2, A = {A:.3f} m2. (i) Initial discharge Q1 = {Cd} x {a:.6f} x sqrt(2 x 9.81 x {H1}) = {Q1:.5f} m3/s = {Q1*1000:.2f} L/s. (ii) t = 2 x {A:.3f} x (sqrt({H1}) - sqrt({H2}))/({Cd} x {a:.6f} x 4.429) = {t:.0f} s = {t/60:.1f} minutes.")
emptying("A school water-storage tank is to be washed out.", "rect", 6.0, 2.4, 0.3, 0.075, 0.62)
emptying("A circular sedimentation basin is drained for cleaning.", "circ", 3.0, 1.8, 0.2, 0.10, 0.60)

# ---- F11 pump and NPSH
def npsh(place, Q, hs, hfs, Ha, Hv, npshr, Hd, hfd, eta):
    A = Ha-Hv-hs-hfs; Ht = hs+Hd+hfs+hfd; P = 9.81*Q*Ht/eta
    add(f"{place} A centrifugal pump delivers {Q*1000:.0f} L/s. The pump is {hs} m above the sump water level, the delivery tank is {Hd} m above the pump, the friction losses are {hfs} m in the suction pipe and {hfd} m in the delivery pipe, and the pump efficiency is {eta*100:.0f}%. At this site the atmospheric pressure head is {Ha} m of water, the vapour pressure head is {Hv} m, and the manufacturer asks for NPSH required = {npshr} m. Find (i) the total head, (ii) the shaft power, and (iii) the NPSH available and whether the pump will run safely without cavitation.",
        [(f"(i) H = hs + Hd + hfs + hfd = {Ht:.2f} m", 2.5), (f"(ii) P = w Q H/eta = {P:.2f} kW", 3), (f"(iii) NPSHa = Ha - Hv - hs - hfs = {A:.2f} m", 2.5), (f"NPSHa {'>' if A>npshr else '<'} NPSHr ({npshr} m): {'safe, margin ' + format(A-npshr,'.2f') + ' m' if A>npshr else 'cavitation likely; lower the pump or enlarge the suction pipe'}", 2)],
        f"(i) Total head H = suction lift + delivery lift + losses = {hs} + {Hd} + {hfs} + {hfd} = {Ht:.2f} m. (ii) P = w Q H/eta = 9.81 x {Q} x {Ht:.2f}/{eta} = {P:.2f} kW. (iii) NPSH available = atmospheric head - vapour head - static suction lift - suction friction = {Ha} - {Hv} - {hs} - {hfs} = {A:.2f} m. The pump needs {npshr} m, so NPSHa {'exceeds' if A>npshr else 'is below'} NPSHr by {abs(A-npshr):.2f} m: {'there is a margin and cavitation is not expected' if A>npshr else 'cavitation is likely; the pump should be lowered nearer the water level, the suction pipe enlarged or shortened, or a pump with a lower NPSHr chosen'}. Note how the lower atmospheric pressure at high altitude reduces NPSHa, which matters in the hills.")
npsh("A pumping station lifts water from a river sump in a hill town.", 0.025, 3.2, 0.6, 7.6, 0.25, 3.0, 38, 4.5, 0.70)
npsh("A booster pump is installed above a spring-collection chamber.", 0.012, 5.0, 0.9, 7.6, 0.25, 3.5, 22, 3.1, 0.62)

# ---- F12 population forecast + fire demand
def popfire(place, census, yr, lpcd):
    pops = [p for _, p in census]; inc = [pops[i+1]-pops[i] for i in range(len(pops)-1)]; xbar = sum(inc)/len(inc)
    inc2 = [inc[i+1]-inc[i] for i in range(len(inc)-1)]; ybar = sum(inc2)/len(inc2); n = (yr-census[-1][0])/10
    Pf = pops[-1]+n*xbar+n*(n+1)/2*ybar; fire = 3182*math.sqrt(Pf/1000); dom = Pf*lpcd/1000; fire_m3 = fire*60*4/1000
    add(f"{place} The census populations were " + ", ".join(f"{p} in {y}" for y, p in census) + f". Using the incremental increase method estimate the population in {yr}. Then, taking a domestic demand of {lpcd} Lpcd and Kuichling's fire demand Q = 3182 sqrt(P) litres/min (P in thousands) for a fire lasting 4 hours, find the average domestic demand (m3/day) and the fire storage volume needed (m3).",
        [("Incremental increase method: Pn = P + n x (mean increase) + n(n+1)/2 x (mean incremental increase)", 2.5), (f"increases {', '.join(str(i) for i in inc)}; mean {xbar:.1f}; mean incremental {ybar:.1f}; P{yr} = {Pf:,.0f}", 3.5), (f"domestic demand = {Pf:,.0f} x {lpcd}/1000 = {dom:,.0f} m3/day", 1.5), (f"fire demand = {fire:,.0f} L/min; 4 h storage = {fire_m3:,.0f} m3", 2.5)],
        f"Decadal increases: {', '.join(str(i) for i in inc)}; their mean x-bar = {xbar:.1f}. Incremental increases: {', '.join(str(i) for i in inc2)}; mean y-bar = {ybar:.1f}. With n = {n:g} decades after {census[-1][0]}: P = {pops[-1]} + {n:g} x {xbar:.1f} + ({n:g} x {n+1:g}/2) x {ybar:.1f} = {Pf:,.0f}. Domestic demand = {Pf:,.0f} x {lpcd} L/day = {dom:,.0f} m3/day. Fire demand (Kuichling) = 3182 x sqrt({Pf/1000:.2f}) = {fire:,.0f} L/min; for 4 hours the volume is {fire:,.0f} x 240/1000 = {fire_m3:,.0f} m3, which is kept as emergency storage in the service reservoir in addition to the equalising storage.")
popfire("A growing town in southern Bhutan is planning its water supply.", [(1991, 18200), (2001, 23900), (2011, 31200), (2021, 40100)], 2041, 135)
popfire("A district headquarters town is planning an extension.", [(1990, 6400), (2000, 8900), (2010, 11100), (2020, 14100)], 2040, 120)

# ---- F13 sedimentation tank
def sed(place, Q, vo, depth, LB, det_weir=None):
    A = Q/vo; B = math.sqrt(A/LB); L = LB*B; V = A*depth; td = V/Q*24
    add(f"{place} Design a rectangular plain sedimentation tank for a flow of {Q:,.0f} m3/day with a surface overflow rate of {vo} m3/m2/day, a depth of {depth} m and a length to width ratio of {LB}:1. Find (i) the surface area, (ii) the length and width, (iii) the detention time, and (iv) the horizontal velocity of flow.",
        [(f"(i) A = Q/vo = {A:.1f} m2", 2), (f"(ii) B = sqrt(A/{LB}) = {B:.2f} m; L = {L:.2f} m (adopt {math.ceil(B*10)/10:.1f} m x {math.ceil(L*10)/10:.1f} m)", 3), (f"(iii) detention time = volume/Q = {td:.2f} h", 2.5), (f"(iv) v = Q/(B x depth) = {Q/86400/(B*depth)*100:.2f} cm/s (check against scour)", 2.5)],
        f"(i) Surface area A = Q/vo = {Q:,.0f}/{vo} = {A:.1f} m2. (ii) A = L x B with L = {LB} B, so B = sqrt({A:.1f}/{LB}) = {B:.2f} m and L = {L:.2f} m; adopt {math.ceil(B*10)/10:.1f} m x {math.ceil(L*10)/10:.1f} m. (iii) Volume = {A:.1f} x {depth} = {V:.1f} m3; detention time t = V/Q = {V:.1f}/{Q:,.0f} = {td/24:.4f} day = {td:.2f} hours. (iv) Flow Q = {Q/86400:.4f} m3/s; cross-section B x depth = {B*depth:.2f} m2; horizontal velocity v = {Q/86400/(B*depth):.5f} m/s = {Q/86400/(B*depth)*100:.2f} cm/s, which is far below the scour velocity, so settled particles are not re-suspended. Allow extra depth for sludge storage and a freeboard.")
sed("A treatment plant for a growing town.", 3600, 30, 3.0, 4)
sed("A new treatment plant is planned for a hydropower colony.", 1500, 24, 2.5, 3)

# ---- F14 rapid sand filter
def rsf(place, Q, rate, bw, Lb):
    Qg = Q*(1+bw); A = Qg/rate/24; N = max(2, math.ceil(1.22*math.sqrt(Q/1000)*1.0)) if False else 4
    a = A/N; B = math.sqrt(a/Lb); L = Lb*B
    add(f"{place} A treatment plant must filter {Q:,.0f} m3/day using rapid gravity sand filters designed at {rate} m3/m2/hour. {bw*100:.0f}% of the filtered water is used for backwashing. Provide {N} filter units with a length to breadth ratio of {Lb}. Find (i) the quantity of water to be filtered per day, (ii) the total and the individual filter area, and (iii) the size of each filter bed. State two reasons why the filter bed may be backwashed.",
        [(f"(i) Qgross = {Q:,.0f} x (1 + {bw}) = {Qg:,.0f} m3/day", 2), (f"(ii) total area = Qgross/(rate x 24) = {A:.2f} m2; each = {a:.2f} m2", 3), (f"(iii) B = sqrt({a:.2f}/{Lb}) = {B:.2f} m; L = {L:.2f} m", 3), ("Backwash reasons: head loss reaches the limit (clogging), filtrate turbidity breaks through, or a fixed time (24-72 h) has passed", 2)],
        f"(i) The plant must produce {Q:,.0f} m3/day for supply and a further {bw*100:.0f}% for backwash, so the water to be filtered is {Qg:,.0f} m3/day. (ii) At {rate} m3/m2/h the total area = {Qg:,.0f}/({rate} x 24) = {A:.2f} m2; with {N} units each has {a:.2f} m2. (iii) With L = {Lb} B: B = sqrt({a:.2f}/{Lb}) = {B:.2f} m and L = {L:.2f} m. A filter is backwashed when the head loss through the bed reaches the available limit, when the turbidity of the filtered water starts to rise (breakthrough), or after a fixed run time. One unit out of {N} is usually out of service for backwash, so the remaining units should be able to carry the load at an acceptable rate.")
rsf("For a new treatment works serving a growing district town, the engineer is sizing the filter house and has the following data.", 6000, 5, 0.03, 1.25)
rsf("An older plant at a hill town is extended with a second filter block; the design data are as follows.", 2400, 4.8, 0.04, 1.5)

# ---- F15 chlorination
def chlor(place, Q, dose, avail, tank=None):
    kg = Q*dose/1000; bp = kg/avail
    add(f"{place} A supply of {Q:,.0f} m3/day is to be disinfected with bleaching powder containing {avail*100:.0f}% available chlorine. The chlorine dose is {dose} mg/L. Find (i) the weight of chlorine needed per day, (ii) the weight of bleaching powder needed per day and per month (30 days), and (iii) state the contact time and free residual that the WHO guidelines recommend for effective disinfection at pH below 8.",
        [(f"(i) chlorine = Q x dose = {Q:,.0f} x {dose}/1000 = {kg:.2f} kg/day", 3), (f"(ii) bleaching powder = {kg:.2f}/{avail} = {bp:.2f} kg/day = {bp*30:.0f} kg/month", 3.5), ("(iii) at least 0.5 mg/L free chlorine residual after at least 30 minutes of contact at pH below 8 (and turbidity ideally below 1 NTU)", 3.5)],
        f"(i) 1 m3 = 1000 L, so chlorine = {Q:,.0f} m3/day x {dose} g/m3 = {kg*1000:,.0f} g = {kg:.2f} kg/day. (ii) Bleaching powder holds only {avail*100:.0f}% chlorine, so the powder needed is {kg:.2f}/{avail} = {bp:.2f} kg/day, i.e. about {bp*30:.0f} kg for 30 days. (iii) For effective disinfection by chlorine WHO advises a free chlorine residual of at least 0.5 mg/L after a contact time of at least 30 minutes at a pH below 8.0, and low turbidity (ideally median below 1 NTU, and not above 5 NTU) because particles shield microbes. The dose in (i) is therefore the sum of the chlorine demand of the water plus this residual.", [S_WHO])
chlor("A new town supply is being commissioned.", 2400, 2.5, 0.33)

# ---- F16 mass curve / storage
def storage(place, hrs, label):
    dem = [0.5,0.4,0.4,0.4,0.6,1.2,2.6,3.6,3.4,2.9,2.6,2.4,2.4,2.3,2.2,2.3,2.7,3.6,3.7,3.5,2.9,2.0,1.4,0.9]
    tot = sum(dem); dem = [d/tot*100 for d in dem]
    a, b = hrs
    n = b-a; sup = [100/n if a <= h < b else 0 for h in range(24)]
    cum = 0; mx = -1e9; mn = 1e9; c = []
    for h in range(24): cum += sup[h]-dem[h]; c.append(cum); mx = max(mx, cum); mn = min(mn, cum)
    S = mx-mn
    add(f"{place} The hourly demand of a town as a percentage of the daily demand is: 00-06 h: " + ", ".join(f"{d:.2f}" for d in dem[:6]) + "; 06-12 h: " + ", ".join(f"{d:.2f}" for d in dem[6:12]) + "; 12-18 h: " + ", ".join(f"{d:.2f}" for d in dem[12:18]) + "; 18-24 h: " + ", ".join(f"{d:.2f}" for d in dem[18:]) + f". The pump delivers at a uniform rate only from {a:02d}:00 to {b:02d}:00 h each day. By the mass-curve (cumulative difference) method find the storage capacity of the service reservoir as a percentage of the daily demand and its volume for a daily demand of 2400 m3.",
        [(f"Pumping rate = 100/{n} = {100/n:.2f}% of daily demand per hour for {n} h", 2), ("Cumulative (supply - demand) worked hour by hour; the maximum surplus and the maximum deficit found", 3), (f"Maximum surplus {mx:.2f}%, maximum deficit {mn:.2f}%; storage = {S:.2f}% of daily demand", 3), (f"Volume = {S/100*2400:.0f} m3 (add fire and emergency storage separately)", 2)],
        f"The pump delivers 100% of the day's demand in {n} hours, i.e. {100/n:.2f}% per hour between {a:02d}:00 and {b:02d}:00 h. The cumulative of (supply - demand) in percent at the end of each hour from 01:00 to 24:00 is: " + ", ".join(f"{x:.1f}" for x in c) + f". The highest value is +{mx:.2f}% (reservoir fullest) and the lowest is {mn:.2f}% (reservoir at its minimum). The storage needed is the range, {mx:.2f} - ({mn:.2f}) = {S:.2f}% of the daily demand. For 2400 m3/day this is {S/100*2400:.0f} m3. Fire reserve and emergency storage are added to this equalising (balancing) storage.")
storage("A small town pumps from a river source to a hill-top reservoir.", (6, 22), "")
storage("A pumping station is run in the cheaper-power daytime period.", (5, 13), "")

# ---- F17 unit hydrograph convolution
def uh(place, U, P, base):
    n = len(U)+len(P)-1; d = [0.0]*n
    for i, p in enumerate(P):
        for j, u in enumerate(U): d[i+j] += p*u
    tot = [x+base for x in d]; pk = max(tot); tp = tot.index(pk)+1
    add(f"{place} The ordinates of a 1-hour unit hydrograph of a small catchment at hourly intervals from t = 1 h are (m3/s per cm): " + ", ".join(str(u) for u in U) + f". A storm produces effective rainfall of " + ", ".join(f"{p} cm" for p in P) + f" in three successive hours. Taking a constant baseflow of {base} m3/s, compute the ordinates of the resulting flood hydrograph and find the peak discharge and the time to peak.",
        [("Method: direct runoff = sum of each hour's effective rain x the unit hydrograph lagged by one hour (convolution)", 2.5), ("Direct runoff ordinates (m3/s): " + ", ".join(f"{x:.1f}" for x in d), 3.5), (f"Add baseflow: " + ", ".join(f"{x:.1f}" for x in tot), 2), (f"Peak = {pk:.1f} m3/s at t = {tp} h", 2)],
        "The direct runoff at any hour is the sum of the contributions of the three rainfall blocks, each equal to the effective rain times the unit-hydrograph ordinate (by superposition and proportionality). Block " + " + ".join(f"{p} cm" for p in P) + " starting at hours 0, 1 and 2. Result (direct runoff, m3/s, at t = 1, 2, ... h): " + ", ".join(f"{x:.1f}" for x in d) + f". Adding the baseflow of {base} m3/s gives the flood hydrograph: " + ", ".join(f"{x:.1f}" for x in tot) + f". The peak discharge is {pk:.1f} m3/s at t = {tp} hours after the start of the rain. The total direct runoff volume equals the effective rainfall depth over the catchment area, which can be used to check the sum.")
uh("A hill catchment above a proposed intake.", [2, 8, 14, 10, 6, 3, 1], [1.5, 2.5, 1.0], 3.0)

# ---- F18 irrigation requirement
def irr(place, area, ETc, rain_eff, eff_f, eff_c, base, period):
    nir = ETc-rain_eff; fir = nir/eff_f; gir = fir/eff_c; vol = gir/1000*area*10000; Q = vol/(period*86400)
    add(f"{place} A paddy field command of {area:.0f} ha has a seasonal crop evapotranspiration of {ETc} mm and effective rainfall of {rain_eff} mm during the season. Field application efficiency is {eff_f*100:.0f}% and conveyance efficiency of the canals is {eff_c*100:.0f}%. Find (i) the net irrigation requirement, (ii) the gross requirement at the canal head in mm, (iii) the volume of water needed for the whole area in m3, and (iv) the continuous discharge needed at the head if the water is supplied over {period} days.",
        [(f"(i) NIR = ETc - effective rain = {nir:.0f} mm", 2), (f"(ii) field requirement = {fir:.1f} mm; gross = {gir:.1f} mm", 3), (f"(iii) volume = {gir:.1f}/1000 x {area:.0f} x 10 000 = {vol:,.0f} m3", 2.5), (f"(iv) Q = volume/(period x 86 400) = {Q:.3f} m3/s", 2.5)],
        f"(i) The net irrigation requirement is the crop water need not met by rain: {ETc} - {rain_eff} = {nir:.0f} mm. (ii) Allowing for application losses at the field, FIR = {nir:.0f}/{eff_f} = {fir:.1f} mm; allowing for canal conveyance losses, GIR = {fir:.1f}/{eff_c} = {gir:.1f} mm at the head of the canal. (iii) Volume = {gir:.1f} mm x {area:.0f} ha = {gir/1000:.4f} m x {area*10000:,.0f} m2 = {vol:,.0f} m3. (iv) Over {period} days the continuous discharge is {vol:,.0f}/({period} x 86 400) = {Q:.3f} m3/s, i.e. {Q*1000:.0f} L/s. The corresponding duty is {area/Q:.0f} ha per m3/s.")
irr("A rice-growing valley irrigation scheme.", 120, 620, 240, 0.60, 0.75, 0, 110)

# ---- F19 Lacey regime
def lacey(place, Q, f):
    V = (Q*f**2/140)**(1/6); R = 5*V**2/(2*f); A = Q/V; P = 4.75*math.sqrt(Q); S = f**(5/3)/(3340*Q**(1/6))
    add(f"{place} Design an alluvial (regime) canal carrying {Q} m3/s by Lacey's theory with a silt factor f = {f}. Lacey's equations: V = (Q f2/140)^(1/6); R = 5 V2/(2 f); P = 4.75 sqrt(Q); S = f^(5/3)/(3340 Q^(1/6)). Find the velocity, hydraulic mean radius, area, wetted perimeter and bed slope.",
        [(f"V = (Q f2/140)^(1/6) = {V:.3f} m/s", 2.5), (f"R = 5V2/(2f) = {R:.3f} m; A = Q/V = {A:.2f} m2", 3), (f"P = 4.75 sqrt(Q) = {P:.2f} m", 2), (f"S = {S:.6f} = 1 in {1/S:.0f}", 2.5)],
        f"V = (Q f2/140)^(1/6) = ({Q} x {f}^2/140)^(1/6) = {V:.3f} m/s. R = 5 V2/(2 f) = 5 x {V:.3f}^2/(2 x {f}) = {R:.3f} m. Area A = Q/V = {Q}/{V:.3f} = {A:.2f} m2. Wetted perimeter P = 4.75 sqrt({Q}) = {P:.2f} m. Bed slope S = f^(5/3)/(3340 Q^(1/6)) = {f}^(5/3)/(3340 x {Q}^(1/6)) = {S:.6f}, i.e. about 1 in {1/S:.0f}. Check: A/P = {A/P:.3f} m, close to R. Lacey's theory applies to canals in loose alluvium in regime; hill-slope canals with coarse beds need different treatment.")
lacey("A canal in the alluvial plain at the foot hills.", 15, 1.0)

# ---- F20 permeability
def perm(place, Dm, L, h, vol, t):
    A = math.pi*Dm**2/4; k = vol*L/(A*h*t); q = k*0.04*30
    add(f"{place} In a constant-head permeability test a soil sample {Dm*100:.0f} cm in diameter and {L*100:.0f} cm long carried {vol*1e6:.0f} cm3 of water in {t} s under a constant head difference of {h*100:.0f} cm. Find (i) the coefficient of permeability by Darcy's law, (ii) the Darcy velocity, and (iii) the seepage per day through a flow area of 30 m2 of the same soil under a hydraulic gradient of 0.04.",
        [(f"(i) k = Q L/(A h) = {k:.2e} m/s", 4), (f"(ii) v = k i (test gradient i = h/L = {h/L:.2f}) = {k*h/L:.2e} m/s", 2.5), (f"(iii) q = k i A = {k*0.04*30*86400:.2f} m3/day", 3.5)],
        f"Darcy's law: Q = k i A with i = h/L. Sample area A = pi x {Dm}^2/4 = {A:.5f} m2; Q = {vol}/{t} = {vol/t:.3e} m3/s. (i) k = Q L/(A h) = {vol/t:.3e} x {L}/({A:.5f} x {h}) = {k:.2e} m/s ({k*100:.2e} cm/s). (ii) Test gradient i = {h}/{L} = {h/L:.2f}; Darcy velocity v = k i = {k*h/L:.2e} m/s. (iii) For i = 0.04 and A = 30 m2: q = k i A = {k:.2e} x 0.04 x 30 = {k*0.04*30:.3e} m3/s = {k*0.04*30*86400:.2f} m3/day. The real velocity in the pores is higher: v/n, where n is the porosity.")
perm("A soil laboratory tests a sample of river-bed sand.", 0.10, 0.15, 0.30, 0.00042, 60)

# ---- F21 BOD
def bod(place, bod5, k20, T_):
    Lu = bod5/(1-math.exp(-5*k20)); b3 = Lu*(1-math.exp(-3*k20)); kT = k20*1.047**(T_-20); b5T = Lu*(1-math.exp(-5*kT))
    add(f"{place} The 5-day BOD at 20 C of a wastewater sample is {bod5} mg/L and the reaction rate constant is k = {k20} per day (base e). Find (i) the ultimate BOD, (ii) the BOD after 3 days at 20 C, and (iii) the 5-day BOD if the test were run at {T_} C using kT = k20 x 1.047^(T - 20).",
        [("BOD curve: Lt = Lu (1 - e^(-kt))", 2), (f"(i) Lu = {bod5}/(1 - e^(-5 x {k20})) = {Lu:.1f} mg/L", 3), (f"(ii) L3 = {b3:.1f} mg/L", 2), (f"(iii) kT = {kT:.3f}/day; BOD5 at {T_} C = {b5T:.1f} mg/L", 3)],
        f"The BOD exerted in t days is Lt = Lu (1 - e^(-kt)). (i) Lu = BOD5/(1 - e^(-5k)) = {bod5}/(1 - e^(-{5*k20:.2f})) = {bod5}/{1-math.exp(-5*k20):.4f} = {Lu:.1f} mg/L. (ii) BOD3 = {Lu:.1f} x (1 - e^(-{3*k20:.2f})) = {b3:.1f} mg/L. (iii) At {T_} C: kT = {k20} x 1.047^({T_}-20) = {kT:.3f} per day, so BOD5 = {Lu:.1f} x (1 - e^(-{5*kT:.3f})) = {b5T:.1f} mg/L. Note that a warmer temperature makes the reaction faster, so more of the ultimate BOD is exerted in the same 5 days, although the ultimate BOD itself is unchanged.")
bod("A laboratory of a small town sewage plant.", 210, 0.23, 28)

# ---- F22 sewer sizing
def sewer(place, pop, lpcd, ratio, peak, n, S, dias):
    Q = pop*lpcd*ratio/86400/1000*peak
    cap = lambda D: math.pi*D**2/4*(D/4)**(2/3)*math.sqrt(S)/n
    D = next(d for d in dias if cap(d) >= Q); Qf = cap(D); Vf = Qf/(math.pi*D**2/4)
    def ratio_q(a):  # a = theta half-angle based
        th = 2*a; A = D**2/8*(th-math.sin(th)); P = D*th/2; return A*(A/P)**(2/3)*math.sqrt(S)/n
    th = bis(lambda a: ratio_q(a)-Q, 0.1, math.pi); dd = D/2*(1-math.cos(th)); qrat = Q/Qf; A = D**2/8*(2*th-math.sin(2*th)); v = Q/A
    add(f"{place} A sewer serves {pop:,} people. Water supply is {lpcd} Lpcd, {ratio*100:.0f}% of it reaches the sewer, and the peak flow is {peak} times the average. The sewer is laid at a slope of 1 in {round(1/S)} (Manning n = {n}). Standard pipe diameters available (mm): {', '.join(str(int(d*1000)) for d in dias)}. Find (i) the peak sewage flow, (ii) the smallest standard diameter that can carry it flowing just full, and (iii) the depth of flow and velocity at the peak flow in that pipe.",
        [(f"(i) Qpeak = {pop:,} x {lpcd} x {ratio} x {peak}/86 400 000 = {Q*1000:.1f} L/s", 2.5), (f"(ii) full-flow capacity by Manning: D = {D*1000:.0f} mm gives {Qf*1000:.1f} L/s (smaller sizes are insufficient)", 3), (f"(iii) q/Q = {qrat:.3f}; depth = {dd*1000:.0f} mm (d/D = {dd/D:.2f}); v = {v:.2f} m/s", 4.5)],
        f"(i) Average sewage flow = {pop:,} x {lpcd} x {ratio} = {pop*lpcd*ratio:,.0f} L/day; peak = {peak} x average, so Qpeak = {Q:.5f} m3/s = {Q*1000:.1f} L/s. (ii) For a full circular pipe A = pi D2/4 and R = D/4, so Qfull = (1/n) A R^(2/3) S^(1/2). " + "; ".join(f"{d*1000:.0f} mm: {cap(d)*1000:.1f} L/s" for d in dias) + f". The smallest adequate size is {D*1000:.0f} mm (Qfull = {Qf*1000:.1f} L/s, Vfull = {Vf:.2f} m/s). (iii) q/Qfull = {qrat:.3f}. Solving the partial-flow equations for the central angle ({2*th:.3f} rad) gives a depth of flow d = {dd*1000:.0f} mm, d/D = {dd/D:.2f}, flow area {A:.4f} m2 and velocity v = Q/A = {v:.2f} m/s. The velocity should not fall below the self-cleansing value (commonly taken as about 0.6 m/s or more) nor exceed the limit for scour of the pipe material.")
sewer("A new sewer line for a hostel and residential colony.", 4800, 135, 0.8, 3.0, 0.013, 1/250, [0.15, 0.20, 0.25, 0.30, 0.375, 0.45])

# ---- F23 hydropower
def hydro(place, Q, H, eta_t, eta_g, hours, cf, tariff):
    P = 9.81*Q*H*eta_t*eta_g; E = P*8760*cf; rev = E*tariff
    add(f"{place} A run-of-river power plant has a design flow of {Q} m3/s and a net head of {H} m. The turbine efficiency is {eta_t*100:.0f}% and the generator efficiency is {eta_g*100:.0f}%. Find (i) the installed capacity in kW and MW, (ii) the annual energy if the plant factor is {cf*100:.0f}%, and (iii) the annual income if energy is sold at Nu {tariff} per kWh. Give two reasons why a plant factor is less than 100% for a run-of-river scheme.",
        [(f"(i) P = w Q H eta = 9.81 x {Q} x {H} x {eta_t*eta_g:.3f} = {P:,.0f} kW = {P/1000:.2f} MW", 3.5), (f"(ii) E = P x 8760 x PF = {E/1e6:.2f} GWh/year", 3), (f"(iii) income = {rev/1e6:.1f} million Nu/year", 1.5), ("Reasons: seasonal river flow (low in winter); maintenance and outages; fluctuating demand; releases for environmental flow", 2)],
        f"(i) Power P = w Q H x eta (overall) = 9.81 x {Q} x {H} x ({eta_t} x {eta_g}) = {P:,.0f} kW, i.e. {P/1000:.2f} MW. (ii) Energy per year = installed capacity x hours in a year x plant factor = {P:,.0f} x 8760 x {cf} = {E:,.0f} kWh = {E/1e6:.2f} GWh. (iii) Income = {E:,.0f} x {tariff} = Nu {rev:,.0f}, about Nu {rev/1e6:.1f} million per year (the tariff is taken as given). A run-of-river plant has a plant factor below 100% because river flow varies with the season and is much lower in the dry winter months, because turbines must be shut down for maintenance and repairs, and because some water must be left in the river as environmental flow.")
hydro("A proposed mini-hydro scheme on a perennial stream.", 1.8, 62, 0.88, 0.95, 24, 0.55, 2.5)
hydro("A micro-hydro scheme for a village cluster.", 0.35, 28, 0.80, 0.90, 24, 0.45, 3.0)

# ---- F24 gravity dam
def dam(place, H, b_top, B, uplift):
    gc = 23.5; w = 9.81
    W1 = gc*b_top*H; x1 = B-b_top/2   # measured from toe; vertical upstream face assumed; heel at B
    W2 = gc*0.5*(B-b_top)*H; x2 = (B-b_top)*2/3
    W = W1+W2; xW = (W1*x1+W2*x2)/W
    P = 0.5*w*H**2; MO = P*H/3; U = 0.5*w*H*B if uplift else 0; MU = U*2*B/3 if uplift else 0
    MR = W1*x1+W2*x2; FOS = MR/(MO+MU); SF = 0.6*(W-U)/P
    Vn = W-U; xbar = (MR-MO-MU)/Vn; e = B/2-xbar; sig1 = Vn/B*(1+6*e/B); sig2 = Vn/B*(1-6*e/B)
    ups = " Uplift acts on the base with full pressure head at the heel varying uniformly to zero at the toe." if uplift else " Ignore uplift."
    add(f"{place} A concrete gravity dam has a vertical upstream face, a height of {H} m (reservoir full to the top, no tail water), a crest width of {b_top} m and a base width of {B} m. Unit weight of concrete = 23.5 kN/m3 and of water = 9.81 kN/m3.{ups} For one metre length of the dam find (i) the total water thrust and its moment about the toe, (ii) the resisting moment and factor of safety against overturning, (iii) the factor of safety against sliding if the friction coefficient is 0.6, and (iv) the maximum and minimum stresses at the base.",
        [(f"(i) P = 0.5 w H2 = {P:.0f} kN; moment about toe = P H/3 = {MO:.0f} kN m", 2), (f"(ii) W = {W:.0f} kN; resisting moment about toe = {MR:.0f} kN m; FOS(overturning) = {FOS:.2f}", 3), (f"(iii) FOS(sliding) = 0.6 (W - U)/P = {SF:.2f}", 2), (f"(iv) e = {e:.2f} m; max = {sig1:.0f} kPa; min = {sig2:.0f} kPa", 3)],
        f"Take 1 m length. Water thrust P = 0.5 x 9.81 x {H}^2 = {P:.0f} kN acting {H/3:.2f} m above the base (upstream face vertical), giving an overturning moment of {MO:.0f} kN m about the toe." + (f" Uplift U = 0.5 x 9.81 x {H} x {B} = {U:.0f} kN acting at 2B/3 = {2*B/3:.2f} m from the toe; its overturning moment about the toe is {MU:.0f} kN m." if uplift else "") + f" Weights: rectangular part W1 = 23.5 x {b_top} x {H} = {W1:.0f} kN at {x1:.2f} m from the toe; triangular part W2 = 23.5 x 0.5 x {B-b_top:.1f} x {H} = {W2:.0f} kN at {x2:.2f} m from the toe. Total W = {W:.0f} kN and the resisting moment is {MR:.0f} kN m. (ii) FOS against overturning = resisting/overturning = {MR:.0f}/{MO+MU:.0f} = {FOS:.2f}. (iii) Sliding FOS = mu (W - U)/P = 0.6 x {Vn:.0f}/{P:.0f} = {SF:.2f}. (iv) The resultant cuts the base at x = (MR - MO - MU)/(W - U) = {xbar:.2f} m from the toe, eccentricity e = B/2 - x = {e:.2f} m (within the middle third if e <= B/6 = {B/6:.2f} m). Stresses = (V/B)(1 +- 6e/B): maximum {sig1:.0f} kPa, minimum {sig2:.0f} kPa" + (" (tension would indicate cracking at the heel)." if sig2 < 0 else ", both compressive.") + (f" Conclusion: sliding FOS {SF:.2f} is {'below 1, so the section is unsafe against sliding as drawn; a shear key, a wider base, drainage to cut uplift, or a rough foundation is needed' if SF<1 else 'above 1 but a larger margin (usually 1.5 or more with shear-friction) is wanted'}, and the overturning FOS is {FOS:.2f}." ))
dam("A small gravity dam for a hill-stream reservoir.", 20, 4, 15, False)
dam("A taller gravity dam on a rock foundation is checked with uplift.", 24, 5, 18, True)

# ---- F25 estimating: trench and pipe
def trench(place, L, w, d, bed, pipe_rate, exc_rate, bed_rate, pipe_dia):
    ex = L*w*d; Vp = L*math.pi*pipe_dia**2/4; bedv = L*w*bed; refill = ex-Vp-bedv
    c_ex = ex*exc_rate; c_bed = bedv*bed_rate; c_pipe = L*pipe_rate; tot = c_ex+c_bed+c_pipe
    add(f"{place} A {pipe_dia*1000:.0f} mm diameter pipeline {L} m long is laid in a trench {w} m wide and {d} m deep on a {bed*1000:.0f} mm thick sand bed. Rates (assumed): excavation Nu {exc_rate} per m3, sand bedding supplied and laid Nu {bed_rate} per m3, pipe supplied, laid and jointed Nu {pipe_rate} per metre. Prepare the quantities and the estimate for (i) excavation, (ii) bedding, and (iii) backfilling with the excavated soil, and give the total cost of excavation, bedding and pipe.",
        [(f"(i) excavation = L x w x d = {ex:.1f} m3", 2.5), (f"(ii) bedding = {L} x {w} x {bed} = {bedv:.1f} m3", 2), (f"(iii) pipe volume = {Vp:.2f} m3; backfill = {ex:.1f} - {bedv:.1f} - {Vp:.2f} = {refill:.1f} m3", 2.5), (f"Cost: excavation {c_ex:,.0f} + bedding {c_bed:,.0f} + pipe {c_pipe:,.0f} = Nu {tot:,.0f}", 3)],
        f"(i) Excavation = length x width x depth = {L} x {w} x {d} = {ex:.1f} m3. (ii) Sand bedding = {L} x {w} x {bed} = {bedv:.1f} m3. (iii) The pipe occupies pi x {pipe_dia}^2/4 x {L} = {Vp:.2f} m3; backfill with excavated soil = excavation - bedding - pipe = {ex:.1f} - {bedv:.1f} - {Vp:.2f} = {refill:.1f} m3 (the surplus after allowing for swell is disposed of). Cost: excavation {ex:.1f} x {exc_rate} = Nu {c_ex:,.0f}; bedding {bedv:.1f} x {bed_rate} = Nu {c_bed:,.0f}; pipe {L} x {pipe_rate} = Nu {c_pipe:,.0f}; total Nu {tot:,.0f}. The rates are assumed for practice; in real estimates the current Schedule of Rates is used and the quantities are entered in a measurement sheet.")
trench("A distribution pipeline in a hill village.", 850, 0.6, 1.2, 0.1, 620, 180, 1450, 0.1)

# ---- F26 time of concentration and rational method with composite C
def tc_rat(place, L, dh, areas, K, a, n):
    S = dh/L; tc = 0.0195*L**0.77*S**-0.385; i = K/((tc+a)**n)
    A = sum(x for x, _ in areas); C = sum(x*c for x, c in areas)/A; Q = C*i*A/360
    add(f"{place} A catchment has a longest flow path of {L} m with a fall of {dh} m. It has " + ", ".join(f"{x:.0f} ha of {nm} (C = {c})" for (x, c), nm in zip(areas, ["forest", "terraced farmland", "village and roads"])) + f". Kirpich's formula is tc = 0.0195 L^0.77 S^-0.385 (tc in minutes, L in metres, S in m/m). The local design intensity-duration relation is i = {K}/(t + {a})^{n} (i in mm/h, t in minutes). Find (i) the time of concentration, (ii) the design intensity, (iii) the weighted runoff coefficient, and (iv) the peak discharge by the rational method Q = C i A/360 (A in ha, Q in m3/s).",
        [(f"(i) S = {S:.4f}; tc = {tc:.1f} min", 2.5), (f"(ii) i = {i:.1f} mm/h", 2), (f"(iii) C = {C:.3f}", 2.5), (f"(iv) A = {A:.0f} ha; Q = {Q:.2f} m3/s", 3)],
        f"(i) S = {dh}/{L} = {S:.4f}; tc = 0.0195 x {L}^0.77 x {S:.4f}^-0.385 = {tc:.1f} minutes. (ii) The design storm duration is taken equal to tc: i = {K}/({tc:.1f} + {a})^{n} = {i:.1f} mm/h. (iii) The weighted C = sum(Ci Ai)/sum(Ai) = (" + " + ".join(f"{x:.0f} x {c}" for x, c in areas) + f")/{A:.0f} = {C:.3f}. (iv) Q = C i A/360 = {C:.3f} x {i:.1f} x {A:.0f}/360 = {Q:.2f} m3/s. The rational method is suitable only for small catchments; steep hill catchments respond quickly, so the storm duration and the intensity should be checked against local rainfall records.")
tc_rat("A small hill catchment above a village drain.", 2800, 340, [(60, 0.30), (25, 0.45), (15, 0.80)], 1800, 15, 0.9)

# ---- F27 Gumbel flood frequency
def gumbel(place, data, Ts, Tlife):
    n = len(data); m = sum(data)/n; sd = math.sqrt(sum((x-m)**2 for x in data)/(n-1))
    K = lambda T: -(math.sqrt(6)/math.pi)*(0.5772+math.log(math.log(T/(T-1)))); QT = [m+K(T)*sd for T in Ts]
    pr = 1-(1-1/Ts[-1])**Tlife
    add(f"{place} The annual maximum flood peaks (m3/s) of a river over {n} years are: " + ", ".join(str(x) for x in data) + f". Use the Gumbel frequency-factor form Q_T = mean + K s, with K = -(sqrt(6)/pi) [0.5772 + ln ln (T/(T - 1))] (sample-size correction ignored). Find (i) the mean and the standard deviation (n - 1 divisor), (ii) the {Ts[0]}-year and {Ts[1]}-year floods, and (iii) the probability that the {Ts[-1]}-year flood is equalled or exceeded at least once in a design life of {Tlife} years.",
        [(f"(i) mean = {m:.1f} m3/s; s = {sd:.1f} m3/s", 3), (f"(ii) K{Ts[0]} = {K(Ts[0]):.3f}, Q{Ts[0]} = {QT[0]:.0f} m3/s", 2.5), (f"K{Ts[1]} = {K(Ts[1]):.3f}, Q{Ts[1]} = {QT[1]:.0f} m3/s", 2), (f"(iii) risk = 1 - (1 - 1/{Ts[-1]})^{Tlife} = {pr*100:.1f}%", 2.5)],
        f"(i) The mean of the {n} values is {m:.1f} m3/s and the sample standard deviation is {sd:.1f} m3/s. (ii) Frequency factor K = -(sqrt(6)/pi)[0.5772 + ln ln(T/(T-1))]: for T = {Ts[0]}, K = {K(Ts[0]):.3f} and Q = {m:.1f} + {K(Ts[0]):.3f} x {sd:.1f} = {QT[0]:.0f} m3/s; for T = {Ts[1]}, K = {K(Ts[1]):.3f} and Q = {QT[1]:.0f} m3/s. (iii) The chance that the T-year flood occurs in any one year is 1/T; the risk of at least one occurrence in N years is 1 - (1 - 1/T)^N = 1 - (1 - 1/{Ts[-1]})^{Tlife} = {pr*100:.1f}%. A 100-year design flood therefore still carries a considerable risk over the life of a structure, which is why the importance of the structure decides the return period.")
gumbel("A river gauging station records annual floods.", [420, 515, 380, 640, 470, 560, 710, 450, 395, 600, 530, 480], (50, 100), 50)
gumbel("A mountain stream gauge near a proposed bridge.", [96, 128, 84, 150, 110, 135, 102, 175, 90, 122], (25, 50), 25)

# ---- F28 Bligh creep
def bligh(place, H, C, G, floors):
    Lc = C*H; tot = sum(floors); t = 4*H/(3*(G-1)) if False else None
    h_unbal = H; Lreq = C*H; slope = H/tot
    # uplift head at a point distance x from upstream end: H*(1-x/tot); floor thickness t = 4h/(3(G-1))
    xs = [0, floors[0], floors[0]+floors[1]]; hd = [H*(1-x/tot) for x in xs]; tpt = [4*h/(3*(G-1)) for h in hd]
    x2 = floors[0]+floors[1]
    add(f"{place} A weir on a pervious foundation holds an unbalanced head of {H} m. The impervious floor path (horizontal plus vertical creep) is " + " + ".join(f"{x} m" for x in floors) + f" = {tot} m in total. Using Bligh's creep theory with coefficient C = {C}, (i) check whether the creep length is safe against piping, (ii) find the hydraulic gradient, and (iii) find the floor thickness needed to resist uplift at the point {x2} m along the path from the upstream end, taking the specific gravity of the floor material as {G} and the thickness t = 4h/(3(G - 1)), where h is the residual uplift head at that point.",
        [(f"(i) Required creep length = C H = {C} x {H} = {Lc:.1f} m; provided {tot} m: {'safe' if tot>=Lc else 'not safe'}", 3), (f"(ii) Hydraulic gradient = H/Lc = 1/{tot/H:.1f} = {slope:.3f}", 2), (f"(iii) Uplift head at {x2} m = H (1 - {x2}/{tot}) = {hd[2]:.2f} m", 2.5), (f"t = 4 x {hd[2]:.2f}/(3 x {G-1:.2f}) = {tpt[2]:.2f} m", 2.5)],
        f"Bligh's theory assumes that the head is lost uniformly along the creep path. Required creep length L = C H = {C} x {H} = {Lc:.1f} m; the creep length provided is {tot} m, so the floor is {'safe' if tot>=Lc else 'not safe and must be lengthened (or cut-off walls deepened)'} against piping. The hydraulic gradient is H/L = {H}/{tot} = {slope:.3f}, i.e. 1 in {tot/H:.1f}. The head lost up to a point {x2} m along the path is H x {x2}/{tot} = {H*x2/tot:.2f} m, so the residual uplift head there is {hd[2]:.2f} m. To resist this uplift the floor thickness is t = 4h/(3(G - 1)) = 4 x {hd[2]:.2f}/(3 x {G-1:.2f}) = {tpt[2]:.2f} m. Khosla's method, which accounts for the flow-net, is used for final design of important works.")
bligh("A diversion weir on a gravel and sand riverbed.", 3.5, 12, 2.24, [4, 3, 20, 3, 14])

# ---- F29 Stokes settling
def stokes(place, d, SG, nu, Hd, Q, A):
    vs = g*(SG-1)*d**2/(18*nu); Re = vs*d/nu; t = Hd/vs; vo = Q/A
    add(f"{place} A discrete spherical silt particle {d*1000:.2f} mm in diameter and specific gravity {SG} settles in water of kinematic viscosity {nu*1e6:.2f} x 10^-6 m2/s. Using Stokes' law v = g (SG - 1) d2/(18 nu), find (i) the settling velocity and check that the Reynolds number justifies Stokes' law (Re < 1), (ii) the time to settle through a depth of {Hd} m, and (iii) whether an ideal settling tank of surface area {A} m2 receiving {Q} m3/h removes all such particles.",
        [(f"(i) vs = {vs*1000:.3f} mm/s; Re = {Re:.3f} (< 1, valid)", 4), (f"(ii) t = {Hd}/vs = {t/60:.1f} min", 2.5), (f"(iii) overflow rate = Q/A = {vo*1000/3600:.3f} mm/s vs vs {vs*1000:.3f} mm/s: {'all removed' if vs>=Q/3600/A else 'removal = vs/vo = ' + format(100*vs/(Q/3600/A),'.0f') + '%'}", 3.5)],
        f"(i) vs = g (SG - 1) d2/(18 nu) = 9.81 x {SG-1:.2f} x ({d:.5f})^2/(18 x {nu:.2e}) = {vs:.5f} m/s = {vs*1000:.3f} mm/s. Reynolds number Re = vs d/nu = {Re:.3f}, which is less than 1, so the flow around the particle is laminar and Stokes' law applies. (ii) Time to settle {Hd} m = {Hd}/{vs:.5f} = {t:.0f} s = {t/60:.1f} minutes. (iii) In an ideal settling tank all particles with a settling velocity greater than or equal to the surface overflow rate vo = Q/A are removed. Here vo = {Q}/3600/{A} = {Q/3600/A:.6f} m/s = {Q/3600/A*1000:.3f} mm/s. As vs = {vs*1000:.3f} mm/s is {'larger' if vs>=Q/3600/A else 'smaller'}, " + ("these particles are completely removed." if vs>=Q/3600/A else f"only about {100*vs/(Q/3600/A):.0f}% of such particles are removed; coagulation or a larger tank is needed."))
stokes("A river-water treatment study.", 0.00005, 2.65, 1.14e-6, 3.0, 180, 90)

# ---- F30 hardness
def hard(place, ca, mg, alk):
    th = 2.497*ca+4.118*mg; ch = min(alk, th); nch = max(0, th-alk)
    add(f"{place} A groundwater sample contains calcium {ca} mg/L and magnesium {mg} mg/L (as the ions) and a total alkalinity of {alk} mg/L as CaCO3. Taking the equivalent factors 2.497 for Ca and 4.118 for Mg to express them as CaCO3, find (i) the total hardness, (ii) the carbonate and non-carbonate hardness, and (iii) name two methods of removing the non-carbonate hardness.",
        [(f"(i) TH = 2.497 x {ca} + 4.118 x {mg} = {th:.0f} mg/L as CaCO3", 3.5), (f"(ii) carbonate hardness = lesser of TH and alkalinity = {ch:.0f} mg/L; non-carbonate = {nch:.0f} mg/L", 3.5), ("(iii) Lime-soda process (soda ash for non-carbonate hardness), ion exchange (zeolite) or reverse osmosis", 3)],
        f"(i) Total hardness = 2.497 x {ca} + 4.118 x {mg} = {2.497*ca:.0f} + {4.118*mg:.0f} = {th:.0f} mg/L as CaCO3. (ii) Carbonate (temporary) hardness equals the alkalinity if the alkalinity is smaller than the total hardness: {ch:.0f} mg/L; the non-carbonate (permanent) hardness is the remainder, {th:.0f} - {alk} = {nch:.0f} mg/L. (iii) Carbonate hardness is removed by boiling or by lime. Non-carbonate hardness needs the lime-soda process (soda ash precipitates the calcium), or ion-exchange softening with zeolite resin, or membrane processes such as reverse osmosis or nanofiltration.")
hard("A tube-well water analysis.", 96, 30, 190)

# ---- F31 river mixing
def mix(place, Qr, Cr, Qw, Cw, DOr, DOw):
    Cm = (Qr*Cr+Qw*Cw)/(Qr+Qw); DOm = (Qr*DOr+Qw*DOw)/(Qr+Qw)
    add(f"{place} A town discharges {Qw} m3/s of treated sewage with a BOD5 of {Cw} mg/L and dissolved oxygen (DO) of {DOw} mg/L into a river carrying {Qr} m3/s with BOD5 {Cr} mg/L and DO {DOr} mg/L. Assuming complete and instant mixing, find (i) the BOD5 and (ii) the DO immediately after mixing, and (iii) state two measures to reduce the effect of the discharge on the river.",
        [("Mass balance: C = (Qr Cr + Qw Cw)/(Qr + Qw)", 2.5), (f"(i) BOD = ({Qr} x {Cr} + {Qw} x {Cw})/{Qr+Qw:.2f} = {Cm:.2f} mg/L", 2.5), (f"(ii) DO = ({Qr} x {DOr} + {Qw} x {DOw})/{Qr+Qw:.2f} = {DOm:.2f} mg/L", 2.5), ("(iii) Better treatment before discharge; discharge at times of high river flow, cascade aeration, diffusers for better mixing", 2.5)],
        f"Conservative quantities mix in proportion to flow. (i) BOD5 after mixing = (Qr x BODr + Qw x BODw)/(Qr + Qw) = ({Qr} x {Cr} + {Qw} x {Cw})/({Qr} + {Qw}) = {Cm:.2f} mg/L. (ii) DO after mixing = ({Qr} x {DOr} + {Qw} x {DOw})/({Qr + Qw:.2f}) = {DOm:.2f} mg/L; further oxygen will be used as the BOD is exerted downstream (oxygen sag). (iii) The impact can be reduced by improving treatment (higher BOD removal), by storing and releasing effluent when the river flow is high, by adding aeration or a cascade at the outfall, and by using a diffuser so that the effluent mixes quickly across the stream.")
mix("A treatment plant outfall.", 4.0, 2.0, 0.08, 30, 8.4, 2.0)

# ---- F35 Hardy Cross one iteration
def hardy(place, pipes, Q0):
    # loop of 4 pipes (a-b-c-d), resistance K (h = K Q|Q|), assumed flows (+ clockwise)
    Ks = [p[0] for p in pipes]; Qs = list(p[1] for p in pipes)
    h = [k*q*abs(q) for k, q in zip(Ks, Qs)]; num = sum(h); den = sum(2*k*abs(q) for k, q in zip(Ks, Qs)); dQ = -num/den; Qn = [q+dQ for q in Qs]; hn = [k*q*abs(q) for k, q in zip(Ks, Qn)]
    rows = "; ".join(f"pipe {n} (K = {k}, Q = {q:+.3f})" for n, (k, q) in enumerate(zip(Ks, Qs), 1))
    add(f"{place} A closed loop of four pipes has head loss h = K Q|Q| (Q in m3/s, h in m). Assumed flows are positive clockwise: {rows}. Perform one iteration of the Hardy Cross method and find the correction, the corrected flows and the head-loss imbalance after the correction.",
        [("Method: dQ = -(sum K Q|Q|)/(sum 2 K |Q|)", 2.5), (f"sum h = {num:.2f} m; sum 2K|Q| = {den:.1f}; dQ = {dQ:.4f} m3/s", 3), ("Corrected flows: " + ", ".join(f"{q:.3f}" for q in Qn), 2.5), (f"New sum h = {sum(hn):.2f} m (smaller than {num:.2f}); repeat until the imbalance is negligible", 2)],
        f"Head losses with the assumed flows: " + ", ".join(f"{x:+.2f}" for x in h) + f" m, so the loop imbalance is sum h = {num:.2f} m (it should be zero for a balanced network). The derivative sum 2K|Q| = {den:.1f}. The correction applied to every pipe of the loop is dQ = -sum(K Q|Q|)/sum(2 K |Q|) = -({num:.2f})/{den:.1f} = {dQ:.4f} m3/s. Corrected flows (clockwise positive): " + ", ".join(f"{q:.3f}" for q in Qn) + f" m3/s. New head losses: " + ", ".join(f"{x:+.2f}" for x in hn) + f"; sum = {sum(hn):.2f} m. The imbalance has fallen sharply; a second iteration would reduce it further. In a network with several loops each loop is corrected in turn, using the neighbours' latest flows in shared pipes.")
hardy("A distribution ring around a market area.", [(120, 0.060), (200, 0.020), (150, -0.030), (90, -0.040)], 0)

# ---- F36 venturimeter
def venturi(place, D1, D2, dh_mm, Cd, sg):
    a1 = math.pi*D1**2/4; a2 = math.pi*D2**2/4; h = dh_mm/1000*(sg-1)
    Q = Cd*a1*a2*math.sqrt(2*g*h)/math.sqrt(a1**2-a2**2); v1 = Q/a1; v2 = Q/a2
    add(f"{place} A horizontal venturimeter has an inlet diameter of {D1*1000:.0f} mm and a throat diameter of {D2*1000:.0f} mm. A U-tube mercury (specific gravity {sg}) differential manometer connected between inlet and throat shows a deflection of {dh_mm} mm. With a coefficient of discharge of {Cd}, find (i) the pressure-head difference between inlet and throat in metres of water, (ii) the discharge, and (iii) the velocities at inlet and throat.",
        [(f"(i) h = x (S/Sw - 1) = {dh_mm/1000} x ({sg} - 1) = {h:.3f} m of water", 2.5), (f"(ii) Q = Cd a1 a2 sqrt(2 g h)/sqrt(a1^2 - a2^2) = {Q*1000:.1f} L/s", 4.5), (f"(iii) v1 = {v1:.2f} m/s; v2 = {v2:.2f} m/s", 3)],
        f"(i) For a mercury manometer reading x, the head difference is h = x (S_m/S_w - 1) = {dh_mm/1000} x ({sg} - 1) = {h:.3f} m of water. (ii) a1 = pi x {D1}^2/4 = {a1:.5f} m2 and a2 = {a2:.5f} m2. From Bernoulli's equation and continuity Q = Cd a1 a2 sqrt(2 g h)/sqrt(a1^2 - a2^2) = {Cd} x {a1:.5f} x {a2:.5f} x sqrt(2 x 9.81 x {h:.3f})/sqrt({a1**2:.3e} - {a2**2:.3e}) = {Q:.5f} m3/s = {Q*1000:.1f} L/s. (iii) v1 = Q/a1 = {v1:.2f} m/s and v2 = Q/a2 = {v2:.2f} m/s. The pressure falls at the throat as velocity rises, which is what the manometer records; the diverging cone then recovers most of the pressure, so the permanent loss is small.")
venturi("A flow meter on a plant inlet main.", 0.25, 0.125, 380, 0.97, 13.6)

# ---- F39 Muskingum routing
def musk(place, K, X, dt, I):
    den = 2*K*(1-X)+dt; C0 = (dt-2*K*X)/den; C1 = (dt+2*K*X)/den; C2 = (2*K*(1-X)-dt)/den
    O = [I[0]]
    for i in range(1, len(I)): O.append(C0*I[i]+C1*I[i-1]+C2*O[-1])
    add(f"{place} A flood wave is routed through a river reach by the Muskingum method with K = {K} h, X = {X} and a routing interval dt = {dt} h. The inflow ordinates (m3/s) at successive intervals are {', '.join(str(x) for x in I)}; the initial outflow equals the initial inflow. Find the routing coefficients C0, C1 and C2, check that they add up to 1, and compute the outflow ordinates. State the effect of the reach on the peak.",
        [("Coefficients: C0 = (dt - 2KX)/(2K(1 - X) + dt); C1 = (dt + 2KX)/(2K(1 - X) + dt); C2 = (2K(1 - X) - dt)/(2K(1 - X) + dt)", 2.5), (f"C0 = {C0:.4f}, C1 = {C1:.4f}, C2 = {C2:.4f}; sum = {C0+C1+C2:.1f}", 2.5), ("Outflow: " + ", ".join(f"{o:.1f}" for o in O), 3), (f"Peak inflow {max(I)} reduced to {max(O):.1f} m3/s and delayed (attenuation and lag)", 2)],
        f"The Muskingum relation is O2 = C0 I2 + C1 I1 + C2 O1. With K = {K}, X = {X}, dt = {dt}: denominator 2K(1 - X) + dt = {den:.2f}. C0 = ({dt} - {2*K*X:.2f})/{den:.2f} = {C0:.4f}; C1 = ({dt} + {2*K*X:.2f})/{den:.2f} = {C1:.4f}; C2 = ({2*K*(1-X):.2f} - {dt})/{den:.2f} = {C2:.4f}; their sum is {C0+C1+C2:.1f}. Starting from O = {I[0]}, the computed outflows are " + ", ".join(f"{o:.1f}" for o in O) + f" m3/s. The peak of {max(I)} m3/s at the inlet becomes {max(O):.1f} m3/s at the outlet and occurs later: the reach attenuates and delays the flood wave because of channel storage, which is why flood peaks are lower downstream.")
musk("A river reach below a hydropower tailrace.", 6, 0.2, 3, [20, 60, 140, 200, 160, 100, 60, 40, 30, 25])

assert len(CASES) == 49, len(CASES)

# ============================================================ Section A Part II: short answers (5 marks each)
SA = []
def sa(stem, kp, model, issues=()):
    assert abs(sum(m for _, m in kp)-5) < 1e-9, (stem[:40], sum(m for _, m in kp))
    SA.append((stem, kp, model, list(issues)))

sa("""Answer the following on water treatment.
a) What is aeration and why is it done? (2 marks)
b) Name two types of aerators and describe one. (3 marks)""",
   [("a) Bringing water and air into close contact to add oxygen and release dissolved gases (CO2, H2S) and volatile taste/odour compounds; also oxidises dissolved iron and manganese so they can be removed (2 marks)", 2), ("b) Two types named, e.g. spray, cascade/tray, diffused-air (bubble), mechanical (1 mark)", 1), ("b) One described clearly: e.g. cascade aerator - water falls over a series of steps or trays in thin films so that it takes up air (2 marks)", 2)],
   "a) Aeration is the process of bringing water into intimate contact with air. It adds oxygen, drives off dissolved gases such as carbon dioxide and hydrogen sulphide and volatile substances that cause taste and odour, and oxidises dissolved iron and manganese into insoluble forms that can then be removed by sedimentation and filtration. It is common for groundwater and for water from the bottom of reservoirs.\nb) Types: spray aerators, cascade or tray aerators, diffused-air (bubble) aerators and mechanical aerators. In a cascade aerator the water flows down over a series of steps or trays; the film of water is thin and turbulent at each drop, so air is entrained and gas exchange takes place. It needs no power except the head of water available and is simple to build, which suits hill sites, but it needs some head and space.")
sa("""Answer the following on coagulation.
a) Why is a coagulant added to raw water? (2 marks)
b) Name two coagulants. State the order of the treatment units in which the coagulant is mixed, flocculated and settled. (3 marks)""",
   [("a) Very fine colloidal particles carry like charges and do not settle by themselves; the coagulant neutralises the charge and forms sticky flocs that settle (2 marks)", 2), ("b) Two coagulants, e.g. alum (aluminium sulphate), ferric chloride/ferrous sulphate, poly-aluminium chloride (1 mark)", 1), ("b) Sequence: rapid mix, then flocculation (slow stirring), then sedimentation, then filtration (2 marks)", 2)],
   "a) Fine clay and organic particles in raw water are colloids; they carry electric charges of the same sign, repel each other and stay suspended for days, so plain settling does not remove them. A coagulant added to the water neutralises these charges and forms sticky precipitates (flocs) that capture the colloids and grow large enough to settle and be filtered.\nb) Common coagulants are alum (aluminium sulphate), ferric chloride, ferrous sulphate with lime, and poly-aluminium chloride. The sequence is: rapid (flash) mixing to disperse the coagulant quickly; flocculation with slow stirring to let the flocs grow; sedimentation to settle the flocs; and then filtration and disinfection.")
sa("""Answer the following on filtration.
a) State three differences between a slow sand filter and a rapid sand filter. (3 marks)
b) Why is a slow sand filter suitable for a small rural scheme? (2 marks)""",
   [("a) Any three differences, e.g. rate of filtration (slow about 0.1-0.4 m/h; rapid about 5 m/h or more); effective size of sand (finer in slow); cleaning by scraping the top layer versus backwashing; biological layer (schmutzdecke) in slow filters; area needed (much larger for slow); need for pre-treatment/coagulation (1 mark each)", 3), ("b) Simple, no chemicals or power, low operating skill, good removal of turbidity and microbes with a biological layer (2 marks)", 2)],
   "a) (1) Rate: a slow sand filter works at a very low rate (of the order of 0.1 to 0.4 m3/m2/h) while a rapid filter works at about 5 m3/m2/h or more. (2) Area: therefore a slow filter needs a much larger area for the same flow. (3) Cleaning: a slow filter is cleaned by scraping off the top few centimetres of sand after weeks or months; a rapid filter is backwashed with clean water every day or two. (4) A slow filter depends on the biological film (schmutzdecke) on the sand surface and needs no coagulant, whereas a rapid filter usually follows coagulation and sedimentation.\nb) A slow sand filter has no moving parts, needs no chemicals and no electricity, can be built and cleaned by trained villagers, and removes turbidity and most microbes well when the raw water is not very turbid; this suits small rural schemes with limited funds and skills.")
sa("""Answer the following on intakes.
a) List four factors to be considered when selecting the site of an intake on a river. (2 marks)
b) Name three types of intake structures and state where each is used. (3 marks)""",
   [("a) Any four factors: good quality water (upstream of pollution), adequate depth/flow even in the dry season, stable non-eroding bank, protection from floods and debris, access, nearness to the treatment plant, minimum sediment (outer side of a bend is deeper but concave bank also has sediment risk) (0.5 mark each)", 2), ("b) Three types, e.g. river/ stream intake (tower or bank-side), canal intake, reservoir intake tower, spring chamber, infiltration gallery/ well (1 mark each including use)", 3)],
   "a) The site should be (1) upstream of the town and of any sewage or industrial outfall so the water is of good quality; (2) where the river has sufficient depth and flow even in the driest season; (3) on a stable bank that is not eroding or silting up; (4) safe from floods, landslides and floating debris, with road access for operation and maintenance; and (5) as near as practicable to the treatment works.\nb) (1) A river or stream intake (a bank-side chamber or a tower in the stream with screens and gates) is used where water is drawn directly from a river. (2) A reservoir intake tower with gates at different levels is used at dams to draw the best-quality water at different depths. (3) A spring collection chamber (a spring box) is used in hill villages to collect water emerging from a spring. An infiltration gallery or well near a river is used where the surface water is turbid and the bed is sandy.")
sa("""Answer the following on pipes and fittings.
a) Name three materials used for water pipes and give one advantage of each. (3 marks)
b) State the function of (i) an air valve and (ii) a scour valve in a pipeline. (2 marks)""",
   [("a) Three materials with an advantage each, e.g. GI (strong, small bores, threaded), HDPE/PE (flexible, light, long lengths, corrosion free), ductile iron (strong, long life), PVC (smooth, cheap) (1 mark each)", 3), ("b) (i) air valve releases trapped air at high points (and admits air at vacuum) so that flow is not choked (1 mark); (ii) scour valve at low points drains the pipe and flushes out silt (1 mark)", 2)],
   "a) Galvanised iron (GI) pipes are strong and easy to thread and are common for small bores in hills, though they corrode with time. High-density polyethylene (HDPE) pipes are light, flexible, supplied in long coils and do not corrode, and they have fused or compression joints. Ductile iron pipes are very strong and long lasting for large mains and high pressures. PVC pipes are smooth, light and cheap for low-pressure lines.\nb) (i) An air valve is fixed at the high points of a pipeline; it lets out the air that collects there (which would otherwise reduce the flow) and also admits air when the pipe is emptied, so that vacuum does not damage the pipe. (ii) A scour (wash-out) valve is fixed at the low points; it is opened to drain the pipe for repair and to flush out the silt and sediment that settle there.")
sa("""Answer the following on water storage.
a) Why are service (distribution) reservoirs provided? Give three functions. (3 marks)
b) Why is a fire reserve kept in a service reservoir? (2 marks)""",
   [("a) Any three functions: balance the difference between supply and demand (equalising storage), maintain pressure in the distribution system, supply water in emergencies/ breakdown/ fire, allow the pumps and treatment to run at a steady rate (1 mark each)", 3), ("b) A fire needs a large flow for a few hours which the normal supply cannot give; a reserve held at the reservoir makes it available at once (2 marks)", 2)],
   "a) Service reservoirs (1) balance the uneven hourly demand against the steady rate at which water is treated or pumped, (2) provide the head that maintains pressure in the distribution system, and (3) store water for emergencies such as a pump failure, a pipe burst or a failure of the source, so that supply continues while repairs are made; they also allow pumps to be run at the most economical hours.\nb) A fire needs a very large flow for several hours, much more than the normal supply to the town can give. A fire reserve kept at the reservoir makes the water available immediately at the required pressure through the hydrants, without waiting for the source or pumps.")
sa("""Answer the following on distribution of water.
a) Compare the gravity and pumped systems of supply. (2 marks)
b) Describe the grid-iron (interlaced) layout of distribution pipes and state two advantages over the dead-end system. (3 marks)""",
   [("a) Gravity: source at higher level than the town, no power, cheap to run, reliable; pumped: needs power, pumps and standby, costs more to run (2 marks)", 2), ("b) Grid-iron: main pipes with branch pipes connected in a grid so water can reach any point from several directions (1 mark)", 1), ("b) Advantages: free circulation avoids stagnation; supply can continue if one section is shut; better pressure and fire flow (any two, 1 mark each)", 2)],
   "a) In a gravity system the source is at a higher level than the town, so water flows by gravity with no pumping: running cost is very low and the supply is reliable, which is why it is preferred in hilly areas such as Bhutan. In a pumped system, pumps lift the water, so electricity and standby pumps are needed and the running cost is higher, but it can serve places where no higher source exists.\nb) In the grid-iron (interlaced) layout the main pipes run along the principal roads and the branch pipes are connected to each other so that they form closed loops. Advantages over the dead-end (tree) system: water circulates and does not stagnate at pipe ends, so quality stays better; if one section is closed for repair, the other parts are still supplied from another direction; and pressure is more uniform and more water is available at a hydrant for fire-fighting. It needs more pipe and more valves, and the design is more difficult.")
sa("""A septic tank is to be designed for a hostel of 25 persons. Sewage flow is 100 L per person per day, detention time is 24 hours, sludge accumulation is 30 L per person per year and the tank is desludged every 2 years. The liquid depth is 1.5 m and the length is three times the width.
a) Find the capacity needed for the liquid and for the sludge. (3 marks)
b) Find the length and width of the tank. (2 marks)""",
   [("a) Liquid volume = 25 x 100 x 1 day = 2.5 m3 (1 mark)", 1), ("a) Sludge volume = 25 x 30 x 2/1000 = 1.5 m3; total 4.0 m3 (2 marks)", 2), ("b) Plan area = 4.0/1.5 = 2.67 m2; B = sqrt(2.67/3) = 0.94 m, L = 2.82 m (adopt 1.0 m x 3.0 m) (2 marks)", 2)],
   "a) Liquid capacity = number of users x flow x detention = 25 x 100 L x 1 day = 2500 L = 2.5 m3. Sludge capacity = 25 x 30 L/year x 2 years = 1500 L = 1.5 m3. Total capacity = 2.5 + 1.5 = 4.0 m3.\nb) With a depth of 1.5 m the plan area is 4.0/1.5 = 2.67 m2. With L = 3B: 3B2 = 2.67, so B = 0.94 m and L = 2.82 m. A practical size is 3.0 m long and 1.0 m wide with a liquid depth of 1.5 m, plus about 0.3 m of free board. The effluent must be disposed of in a soak pit or soakage trench.")
sa("""Answer the following on sewerage.
a) State the purpose of manholes and two places where they are provided. (2 marks)
b) What is a drop manhole and when is it used? (2 marks)
c) Name one sewer material. (1 mark)""",
   [("a) Purpose: access for inspection, cleaning and ventilation; provided at change of direction, gradient or size, at junctions and at regular intervals along straight sewers (2 marks)", 2), ("b) Drop manhole: incoming sewer enters at a high level and drops through a vertical pipe to the lower main sewer; used where the branch is much higher than the main (to avoid splashing and steep gradients) (2 marks)", 2), ("c) One sewer material, e.g. stoneware (vitrified clay), concrete, PVC, HDPE, cast iron (1 mark)", 1)],
   "a) Manholes give access to a sewer for inspection, cleaning, testing and ventilation. They are provided at every change of direction, change of gradient or pipe size, at junctions of sewers, and at regular intervals on straight lengths so that the sewer can be rodded.\nb) A drop manhole is one in which a branch sewer enters at a level much higher than the main sewer; the sewage is led down a vertical pipe fixed outside or inside the manhole instead of falling freely, to avoid splashing, erosion and bad odour and to avoid a very steep branch.\nc) Sewers are made of vitrified clay (stoneware), concrete, PVC or HDPE.")
sa("""A school has a roof catchment of 120 m2. The annual rainfall is 1800 mm and the runoff coefficient of the roof is 0.8.
a) Calculate the volume of rainwater that can be harvested in a year and per day on average. (3 marks)
b) What size of tank is needed to supply 150 litres per day through a dry spell of 60 days? (2 marks)""",
   [("a) V = A x rainfall x C = 120 x 1.8 x 0.8 = 172.8 m3 per year (2 marks)", 2), ("a) Per day = 172.8/365 = 0.473 m3 = 473 L (1 mark)", 1), ("b) Storage = 150 x 60 = 9000 L = 9 m3 (2 marks)", 2)],
   "a) Harvestable volume = roof area x rainfall depth x runoff coefficient = 120 m2 x 1.8 m x 0.8 = 172.8 m3 per year. Average per day = 172.8/365 = 0.473 m3 = about 473 litres.\nb) The tank must hold the demand of the dry spell: 150 L/day x 60 days = 9000 L = 9 m3. A tank of about 10 m3 (with a first-flush diverter and a filter at the inlet) would be provided. Since rainfall is seasonal, the tank is usually sized on the dry-period demand rather than on the annual yield.")
sa("""Answer the following on rural water supply.
a) Why must a spring source be protected? (2 marks)
b) List the main parts of a spring protection (collection) chamber and the function of each. (3 marks)""",
   [("a) To keep out surface runoff, animals and people and so prevent contamination and keep a steady yield (2 marks)", 2), ("b) Parts, e.g. cut-off/ drain ditch above the spring and fence; collection chamber with a cover; screened inlet through gravel; outlet pipe, overflow pipe and wash-out pipe; ventilation (3 marks for three parts with functions)", 3)],
   "a) A spring is most often contaminated by surface runoff, animals and people near the eye of the spring. Protecting it keeps the water free from pathogens and pollution and preserves the natural yield of the spring.\nb) A typical spring box has: (1) a diversion ditch and fence above the spring to keep surface water and animals away; (2) a collection chamber with a locked cover, built around the eye of the spring to collect all the flow; (3) a layer of clean gravel or a perforated inlet so that water enters the chamber but silt does not; (4) an outlet pipe, taken through the wall to the supply line, fitted with a valve; (5) an overflow pipe for surplus water at the top; and (6) a wash-out (drain) pipe at the bottom to clean the chamber, with a screened vent to let the air out.")
sa("""Answer the following on hydrographs.
a) Sketch (describe) a flood hydrograph and name its main parts. (3 marks)
b) What is a unit hydrograph? State one assumption. (2 marks)""",
   [("a) Plot of discharge against time: rising limb, crest (peak), falling (recession) limb; base flow separated from direct runoff; time to peak, time base (3 marks)", 3), ("b) Direct runoff hydrograph from 1 cm effective rainfall of a stated duration spread uniformly over the catchment (1 mark); assumption: linearity/ superposition or time-invariance or uniform rain (1 mark)", 2)],
   "a) A flood hydrograph is a graph of discharge at a point on a stream against time during and after a storm. Its parts are the rising limb (discharge increases as runoff from the catchment reaches the stream), the crest or peak (maximum discharge), and the falling or recession limb (runoff decreases and the stream returns to base flow). The area under the curve above the separated base flow is the direct runoff volume; the time from the start of the rise to the peak is the time to peak and the total duration of direct runoff is the time base.\nb) A unit hydrograph is the direct runoff hydrograph produced by 1 cm (unit depth) of effective rainfall of a given duration, spread uniformly over the whole catchment. It assumes that the response is linear (ordinates are proportional to rain depth and can be added) and that the catchment's response does not change with time.")
sa("""A storm of 5 hours has rainfall in successive hours of 1.0, 2.5, 3.0, 2.0 and 0.5 cm. The direct runoff from the catchment is 5.0 cm.
a) What is the phi-index of the storm? (3 marks)
b) What is the use of the phi-index? (2 marks)""",
   [("a) Assume the first four hours exceed phi: (1.0 + 2.5 + 3.0 + 2.0) - 4 phi = 5.0, so phi = 0.875 cm/h; check that the fifth hour (0.5 cm) is below phi (3 marks)", 3), ("b) Use: estimates the effective rainfall of a storm (rain minus losses by infiltration and depression storage), which is needed to find direct runoff and the flood hydrograph (2 marks)", 2)],
   "a) The phi-index is the constant rate of loss (infiltration and other losses) such that the rainfall in excess of it equals the observed direct runoff. Try phi between 0.5 and 1.0 cm/h: rain above phi in the first four hours gives (1.0 + 2.5 + 3.0 + 2.0) - 4 phi = 8.5 - 4 phi; setting this equal to 5.0 gives phi = 0.875 cm/h. Check: the fifth hour has only 0.5 cm, less than phi, so it contributes no runoff, and the first hour (1.0 cm) is above phi (so counted) - consistent. Therefore phi = 0.875 cm/h.\nb) The phi-index converts a measured rainfall hyetograph into an effective rainfall hyetograph by subtracting the losses; the effective rainfall is then used with a unit hydrograph to calculate the direct runoff and flood hydrograph of the catchment.")
sa("""Answer the following on dams.
a) Differentiate an embankment (earth-fill) dam from a gravity dam. (3 marks)
b) State two functions of a spillway. (2 marks)""",
   [("a) Any three differences: material (soil/rock versus concrete/masonry); foundation (can be on weaker soil versus needs sound rock); how stability is obtained (weight and flat slopes versus weight of the section); seepage and phreatic line control (core, filters) versus uplift control; cost and construction (cheaper local materials, flexible versus rigid) (1 mark each)", 3), ("b) Spillway passes surplus flood water safely to the downstream river, protects the dam from overtopping and controls the reservoir level (2 marks)", 2)],
   "a) An embankment dam is built of compacted soil and rock fill with an impervious core; it can be built on relatively weak foundations and uses local materials, it is flexible and stable because of its weight and flat slopes, and it must never be overtopped; seepage through it is controlled by a core and filters. A gravity dam is built of concrete or masonry; it resists the water thrust by its own weight, needs a sound rock foundation, is rigid, and uplift under the base is the main concern; an overflow section can pass floods over its crest.\nb) A spillway passes the surplus water that cannot be stored (especially floods) safely to the river downstream without damaging the dam, thus protecting the dam from overtopping, and it keeps the reservoir below its maximum level.")
sa("""Answer the following on canal structures.
a) What is the function of a canal head regulator? (2 marks)
b) What is a cross-drainage work? Name two types. (3 marks)""",
   [("a) Controls the discharge entering the canal from the river or reservoir, regulates water level, and shuts off the supply for repairs and floods; also helps keep silt out (2 marks)", 2), ("b) Structure that carries a canal across a natural drainage (stream) or the stream across the canal (1 mark)", 1), ("b) Two types, e.g. aqueduct, siphon aqueduct, super-passage, canal siphon, level crossing, inlet/ outlet (2 marks)", 2)],
   "a) The head regulator is built at the start of a canal. It controls the amount of water that enters the canal from the river or reservoir, holds up the water level to the required height, closes the canal for repairs or during floods, and with a silt-excluder or silt-ejector helps to prevent sediment from entering the canal.\nb) A cross-drainage work is a structure built where a canal meets a natural stream so that the two can cross without mixing. Types: an aqueduct (the canal is carried over the stream in a trough); a super-passage (the stream is carried over the canal); a siphon aqueduct and a canal siphon (the canal or stream passes under under pressure); and a level crossing (both meet at the same level with regulators).")
sa("""Answer the following on irrigation methods.
a) Differentiate drip irrigation from sprinkler irrigation. (3 marks)
b) State two advantages of drip irrigation in hilly areas with scarce water. (2 marks)""",
   [("a) Drip: water applied slowly drop by drop at the root zone through emitters at low pressure; sprinkler: water sprayed through nozzles under higher pressure like rain over the field (3 marks including a difference in pressure/ wetted area/ cost)", 3), ("b) Any two advantages: high efficiency (less loss), water saving, small flows from small sources, works on steep slopes, less weed growth, suits fertigation (1 mark each)", 2)],
   "a) In drip irrigation water is supplied through small pipes with emitters (drippers) directly to the root zone of each plant, slowly and at low pressure; only a small part of the soil is wetted, so evaporation and percolation losses are small. In sprinkler irrigation water under higher pressure is sprayed into the air through nozzles and falls over the whole field like rain; it needs a pump or sufficient head, and it is affected by wind and evaporation.\nb) In hilly areas drip systems can work with small flows from small springs or tanks and can be laid on steep slopes without levelling the land; they have a high efficiency, so the same water irrigates a larger area, and they reduce weed growth and soil erosion; fertiliser can also be applied through the system.")
sa("""A soil has a field capacity of 32% and a permanent wilting point of 15% (both by weight of dry soil). The dry bulk density is 1.35 g/cm3 and the root zone depth is 0.6 m. Irrigation is started when 50% of the available water is used.
a) Calculate the depth of available water in the root zone. (3 marks)
b) If the crop uses 5 mm per day, find the irrigation interval. (2 marks)""",
   [("a) AW = (FC - PWP) x bulk density x depth = 0.17 x 1.35 x 600 = 137.7 mm (3 marks)", 3), ("b) Readily available = 0.5 x 137.7 = 68.9 mm; interval = 68.9/5 = 13.8, about 13 days (2 marks)", 2)],
   "a) Available water = (FC - PWP) x (bulk density/density of water) x root depth = (0.32 - 0.15) x 1.35 x 600 mm = 137.7 mm.\nb) Readily available water at 50% depletion = 0.5 x 137.7 = 68.9 mm. At a crop use of 5 mm/day the irrigation interval = 68.9/5 = 13.8 days, so irrigation is given about every 13 days (rounded down for safety), with a net depth of about 69 mm per application.")
sa("""Answer the following on non-revenue water.
a) What is non-revenue water (NRW)? (1 mark)
b) Distinguish real losses from apparent losses and give two examples of each. (3 marks)
c) State one method to reduce leakage. (1 mark)""",
   [("a) Water put into the system for which no payment is received (system input minus billed authorised consumption) (1 mark)", 1), ("b) Real (physical) losses: leaks from pipes, joints, reservoirs overflows; apparent (commercial) losses: meter under-registration, illegal connections, billing errors; two examples each (3 marks)", 3), ("c) Leak detection and repair, pressure management, pipe replacement, district metering, quick repair of bursts (1 mark)", 1)],
   "a) Non-revenue water is the part of the water entering the distribution system that is not billed, i.e. the system input minus the billed authorised consumption (including leakage, unbilled use and theft).\nb) Real losses are physical losses of water from the system: leaks from pipes and joints and overflows from service reservoirs. Apparent losses are paper losses where the water is used but not recorded or paid for: meters that read low, illegal connections and errors in billing and data handling.\nc) Leakage is reduced by active leak detection and prompt repair, by lowering the excess pressure with pressure-reducing valves, by replacing old pipes and by dividing the network into metered districts to see where the losses occur.")
sa("""Answer the following on estimating.
a) Name and explain three types of estimates. (3 marks)
b) What is a rate analysis? (2 marks)""",
   [("a) Three types, e.g. preliminary (approximate) estimate - quick estimate for sanction using plinth area/ unit cost; detailed estimate - item-wise quantities and rates; revised estimate; supplementary estimate; annual repair estimate (1 mark each)", 3), ("b) Working out the cost of one unit of an item of work from the quantities of materials, labour and machine hours with their rates plus overheads and profit (2 marks)", 2)],
   "a) (1) A preliminary (approximate) estimate is a rough estimate made from past cost per unit (per metre of pipe, per household, per cubic metre of storage) to get administrative approval for a scheme. (2) A detailed estimate is prepared item by item from drawings, with measured quantities, rates and the total cost; it is the basis of technical sanction and tender. (3) A revised (or supplementary) estimate is prepared when the sanctioned amount is likely to be exceeded or additional work is required.\nb) A rate analysis is the calculation of the cost of one unit of an item (for example one cubic metre of concrete) from the quantities of materials, the labour and the machine time needed, each at its rate, plus contractor's overheads and profit.")
sa("""Answer the following on rate analysis. For 1 m3 of 1:2:4 cement concrete the dry volume of materials is taken as 1.54 m3 (with the usual allowance for voids and wastage). Take the density of cement as 1440 kg/m3 and the weight of one bag as 50 kg.
a) Find the volumes of cement, sand and coarse aggregate for 1 m3 of concrete. (3 marks)
b) Find the number of cement bags. (2 marks)""",
   [("a) Sum of proportions = 1 + 2 + 4 = 7; cement = 1.54/7 = 0.22 m3; sand = 0.44 m3; aggregate = 0.88 m3 (3 marks)", 3), ("b) Cement = 0.22 x 1440 = 316.8 kg = 6.34 bags (about 6.3 bags) (2 marks)", 2)],
   "a) In a 1:2:4 mix the total number of parts is 7. Dry volume = 1.54 m3, so cement = 1.54 x 1/7 = 0.22 m3, sand = 1.54 x 2/7 = 0.44 m3 and coarse aggregate = 1.54 x 4/7 = 0.88 m3.\nb) Weight of cement = 0.22 m3 x 1440 kg/m3 = 316.8 kg; number of bags = 316.8/50 = 6.34 bags (about 6.3 bags per cubic metre).")
sa("""Water at a velocity of 0.8 m/s flows through a 50 mm diameter pipe. The kinematic viscosity of the water is 1.0 x 10^-6 m2/s.
a) Find the Reynolds number and state the type of flow. (3 marks)
b) What velocity would give a Reynolds number of 2000 in the same pipe? (2 marks)""",
   [("a) Re = v D/nu = 0.8 x 0.05/(1.0 x 10^-6) = 40 000; turbulent (Re above about 4000) (3 marks)", 3), ("b) v = Re nu/D = 2000 x 1.0 x 10^-6/0.05 = 0.04 m/s (2 marks)", 2)],
   "a) Re = v D/nu = 0.8 x 0.05/(1.0 x 10^-6) = 40 000. For flow in a pipe, Re below about 2000 is laminar, above about 4000 is turbulent, with a transition between them; at Re = 40 000 the flow is fully turbulent, as in nearly all water supply pipes.\nb) For Re = 2000: v = Re x nu/D = 2000 x 1.0 x 10^-6/0.05 = 0.04 m/s. Flow at such a low velocity (4 cm/s) is rare in water mains.")
sa("""Answer the following on pressure.
a) State Pascal's law. (1 mark)
b) Find the gauge pressure, in kPa and in metres of water, at a depth of 12 m below the surface of a water tank (unit weight of water 9.81 kN/m3). (2 marks)
c) What is the total force on the horizontal base of a tank 4 m x 3 m holding 2 m depth of water? (2 marks)""",
   [("a) Pressure applied to a confined fluid at rest is transmitted equally in all directions (1 mark)", 1), ("b) p = w h = 9.81 x 12 = 117.7 kPa = 12 m of water (2 marks)", 2), ("c) F = w h A = 9.81 x 2 x 12 = 235.4 kN (2 marks)", 2)],
   "a) Pascal's law: the pressure applied to a fluid at rest in a closed container is transmitted undiminished to every point of the fluid and to the walls of the container, and pressure at a point acts equally in all directions.\nb) p = w h = 9.81 kN/m3 x 12 m = 117.7 kN/m2 = 117.7 kPa, which is a head of 12 m of water.\nc) The pressure on the base is uniform: p = 9.81 x 2 = 19.62 kPa; area = 4 x 3 = 12 m2; force F = 19.62 x 12 = 235.4 kN (equal to the weight of the water, since the sides are vertical).")
sa("""Answer the following on Bernoulli's theorem.
a) State Bernoulli's theorem for a steady flow of an ideal incompressible fluid. (2 marks)
b) State three assumptions made. (3 marks)""",
   [("a) Along a streamline the sum of pressure head, velocity head and elevation (datum) head is constant: p/w + v2/2g + z = constant (2 marks)", 2), ("b) Any three assumptions: flow is steady; fluid incompressible; non-viscous (no friction/ energy loss); flow along a streamline; no energy added or removed (pump/ turbine) (1 mark each)", 3)],
   "a) For steady flow of an ideal (frictionless) incompressible fluid, the total energy per unit weight is constant along a streamline: p/w + v^2/(2g) + z = constant, where p/w is the pressure head, v^2/2g the velocity (kinetic) head and z the elevation head above a datum.\nb) The assumptions are: (1) the flow is steady, i.e. the velocity and pressure at a point do not change with time; (2) the fluid is incompressible; (3) the fluid has no viscosity so there is no friction loss; and the equation is applied along a single streamline with no energy added or taken out between the two points by pumps or turbines. For real fluids, head loss terms are added.")
sa("""A float is used to measure the flow of a stream. It travels 30 m in 33 s at the surface in mid-stream. The average cross-sectional area of the stream at this reach is 8.4 m2.
a) Find the surface velocity and the discharge, taking the ratio of mean velocity to surface velocity as 0.85. (3 marks)
b) Name two instruments (other than floats) for measuring stream flow. (2 marks)""",
   [("a) Surface velocity = 30/33 = 0.909 m/s (1 mark)", 1), ("a) Mean velocity = 0.85 x 0.909 = 0.773 m/s; Q = A v = 8.4 x 0.773 = 6.49 m3/s (2 marks)", 2), ("b) Two instruments, e.g. current meter, acoustic Doppler profiler (ADCP), weir/ flume, salt dilution, pitot (1 mark each)", 2)],
   "a) Surface velocity = distance/time = 30/33 = 0.909 m/s. The mean velocity of the section is smaller than the surface velocity, so v mean = 0.85 x 0.909 = 0.773 m/s. Discharge Q = A v = 8.4 x 0.773 = 6.49 m3/s.\nb) Better accuracy is obtained with a current meter (a rotating-cup or propeller meter used at several points of the section), an acoustic Doppler current profiler, a salt-dilution (chemical gauging) test for small turbulent streams, or a calibrated weir or flume.")
sa("""A standard pan at a lake shows an evaporation of 8.4 mm per day. The pan coefficient is 0.70. The lake has a surface area of 12 km2.
a) Find the lake evaporation per day in mm. (2 marks)
b) Find the volume of water lost from the lake per day. (2 marks)
c) Name one method of reducing evaporation from reservoirs. (1 mark)""",
   [("a) E lake = pan coefficient x pan evaporation = 0.70 x 8.4 = 5.88 mm/day (2 marks)", 2), ("b) V = 0.00588 m x 12 x 10^6 m2 = 70 560 m3/day (2 marks)", 2), ("c) One method, e.g. monomolecular film, wind breaks/ trees, reducing surface area to depth ratio, shading (1 mark)", 1)],
   "a) Lake evaporation = pan coefficient x pan evaporation = 0.70 x 8.4 = 5.88 mm per day.\nb) Volume lost = depth x area = 0.00588 m x 12 x 10^6 m2 = 70 560 m3 per day.\nc) Evaporation can be reduced by planting wind-breaks around the reservoir, by constructing reservoirs that are deep with a small surface area, or in special cases by a thin layer of a chemical film (such as a fatty alcohol) on the water surface.")
sa("""Answer the following on groundwater.
a) Differentiate a dug well from a tube well. (2 marks)
b) Define specific yield and specific retention of an aquifer. (3 marks)""",
   [("a) Dug well: large-diameter open well dug by hand, shallow, in unconfined aquifer, low yield; tube well: small-diameter bored well with a screen, deep, high yield, pumped (2 marks)", 2), ("b) Specific yield = volume of water that drains by gravity per unit volume of saturated aquifer (1.5 mark); specific retention = volume held against gravity (1 mark); porosity = Sy + Sr (0.5 mark)", 3)],
   "a) A dug well is a large-diameter (1 to 6 m) open excavation, usually lined, taking water from a shallow unconfined aquifer; its depth is limited and the yield is low, and it is open to contamination. A tube well is a small-diameter pipe drilled to a considerable depth with a screen opposite the aquifer, and it draws a large yield from deep confined or unconfined aquifers with a pump; it is better protected from pollution.\nb) The specific yield of an aquifer is the volume of water that will drain out by gravity from a unit volume of saturated material; the specific retention is the volume that is retained against gravity by molecular attraction and surface tension. Porosity is the sum of the two: n = Sy + Sr.")
sa("""Answer the following on wastewater treatment.
a) Differentiate BOD from COD. (2 marks)
b) An activated sludge tank of 800 m3 receives 2000 m3/day of sewage with BOD5 of 200 mg/L. The mixed liquor suspended solids (MLSS) is 2500 mg/L. Find the food to microorganism ratio (F/M). (3 marks)""",
   [("a) BOD: oxygen used by microbes to break down biodegradable organic matter in a set time (5 days at 20 C); COD: oxygen needed to chemically oxidise all organic matter (dichromate) in a few hours; COD is higher (2 marks)", 2), ("b) F/M = Q x BOD/(V x MLSS) = 2000 x 200/(800 x 2500) (2 marks)", 2), ("b) = 0.20 per day (1 mark)", 1)],
   "a) BOD (biochemical oxygen demand) is the amount of dissolved oxygen consumed by micro-organisms in decomposing the biodegradable organic matter in a water sample, normally measured over 5 days at 20 C. COD (chemical oxygen demand) is the amount of oxygen needed to oxidise all the organic (and some inorganic) matter chemically with a strong oxidant such as potassium dichromate; it takes a few hours, and COD is greater than or equal to BOD.\nb) F/M = (Q x S0)/(V x X) = (2000 m3/day x 200 g/m3)/(800 m3 x 2500 g/m3) = 400 000/2 000 000 = 0.20 per day.")
sa("""Answer the following on pipeline surges.
a) What is water hammer and how does it arise? (2 marks)
b) Give three measures to reduce its effect. (3 marks)""",
   [("a) Sudden rise and fall of pressure in a pipe when the velocity is changed rapidly (e.g. a valve closed suddenly or pump trip), caused by the sudden stopping of the water's momentum (2 marks)", 2), ("b) Any three: close valves slowly, surge tank/ air vessel, pressure relief valve, flywheel on pump, non-return valve with bypass, avoid sudden pump stop, use pipes of higher pressure class (1 mark each)", 3)],
   "a) Water hammer is a pressure wave set up in a pipeline when the flow is suddenly stopped or changed, for example by closing a valve quickly or by a pump tripping. The moving water has momentum; when it is stopped, its kinetic energy is converted into a sharp pressure rise that travels along the pipe as a wave, followed by low-pressure waves that may cause column separation. It can burst pipes and damage fittings and pumps.\nb) Measures: (1) close and open valves slowly; (2) fit a surge tank or an air vessel near the pump or at a high point to absorb the pressure changes; (3) fit pressure-relief or air-release valves; (4) add a flywheel to the pump so that it slows gradually; and design the pipe class for the surge pressure.")
sa("""Answer the following on disinfection.
a) A service reservoir of 500 m3 is to be disinfected with chlorine at a dose of 2 mg/L. Find the mass of chlorine required. (2 marks)
b) State the free residual chlorine and contact time that WHO advises for effective disinfection at a pH below 8. (2 marks)
c) Why should the turbidity of the water be low before chlorination? (1 mark)""",
   [("a) 500 m3 x 2 g/m3 = 1000 g = 1.0 kg of chlorine (2 marks)", 2), ("b) At least 0.5 mg/L free chlorine after at least 30 minutes of contact (pH below 8) (2 marks)", 2), ("c) Particles shield microbes from chlorine and use up chlorine; ideally turbidity below 1 NTU (1 mark)", 1)],
   "a) Mass = volume x dose = 500 m3 x 2 g/m3 = 1000 g = 1.0 kg of available chlorine. If bleaching powder with 33% available chlorine is used, about 3.0 kg of powder is needed.\nb) WHO advises, for effective disinfection with chlorine, a free chlorine residual of at least 0.5 mg/L after a minimum contact time of 30 minutes at a pH below 8.\nc) Suspended particles protect micro-organisms from the disinfectant and also react with chlorine, using up the dose; so the water is filtered first and its turbidity should preferably be below 1 NTU (and not more than 5 NTU).", [S_WHO])
sa("""Answer the following on open channels.
a) Define hydraulic radius and calculate it for a rectangular channel 2 m wide carrying water 1 m deep. (3 marks)
b) State two reasons for lining an irrigation canal. (2 marks)""",
   [("a) Hydraulic radius = flow area/wetted perimeter (1 mark); A = 2 m2, P = 2 + 2 x 1 = 4 m, R = 0.5 m (2 marks)", 3), ("b) Any two: reduces seepage loss, prevents erosion and weed growth, allows higher velocity and smaller section, lowers maintenance, avoids waterlogging (1 mark each)", 2)],
   "a) The hydraulic radius R is the cross-sectional area of flow divided by the wetted perimeter (the length of the channel boundary in contact with water). For the rectangular channel A = 2 x 1 = 2 m2, P = 2 + 1 + 1 = 4 m (the free surface is not counted), so R = 2/4 = 0.5 m.\nb) Lining reduces seepage losses, so more water reaches the fields and nearby land is not waterlogged; it also resists erosion, prevents weed growth and permits higher velocity (a smaller section) with lower maintenance cost.")
assert len(SA) == 30, len(SA)

# ============================================================ assembly
Q = []
for i, (stem, kp, model, iss) in enumerate(SA):
    Q.append(saq_new(i+1, T, stem, kp, model, marks=5, issues=iss))
for i, (stem, kp, model, iss) in enumerate(CASES):
    Q += case_new(GROUP_TAG, i+1, T, "Section B: answer any five of the six questions (10 marks each).", [(stem, 10, kp, model)], issues=iss)
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 4, "marks_each": 5, "answer_any": None},
    {"title": "Section B: Answer any FIVE of six questions", "type": "passage", "count": 6, "marks_each": 10, "answer_any": 5},
]
