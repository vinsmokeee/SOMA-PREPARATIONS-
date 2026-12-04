"""ME Technical Paper III (Subject Specialisation Paper), Civil Engineering, BCSE 2011 - real paper (RCSC PDF with a text layer;
exam held 30 October 2011). Questions were taken from the text layer and checked against the page images; there are no figures.
Pattern: the same as the 2025 Civil Engineering paper (the latest: 30 MCQ, 4 short answers x 5, Case 1 or Case 2 x 50), so it
is ADDED to the paper's pattern. Layout as printed: 30 MCQ x 1, 4 short answers x 5, Section B Question 1 or Question 2 x 50.
Re-layout: the short answers had no parts or marks per part; each is split into two parts (2 + 3 or 3 + 2) following its
printed asks. Case I is the printed Question 1: Part A Q1-Q5 (4, 4, 6, 6, 10) and Part B Q1-Q3 (8, 8, 4) = 50, loaded as eight
case questions with the printed marks; the Part B joist data are given in its three questions. Case II is the printed Question 2:
Part A Q1 route survey (15) and Q2 alignment factors (10), Part B Q1 cost-benefit analysis (12), Q2 plant and equipment (3) and
Q3 construction steps (10). Part B Q1 is a repeat (see below) and is not loaded, so the case is re-marked: route survey 20,
alignment factors 15, plant and equipment 5, construction steps 10 = 50. The widening project text of Part B is kept in its two
remaining questions (without the cost data).
Repeats (already live for Civil Engineering; recorded as 2011 appearances, NOT loaded and not padded): MCQ 12 (ratio of lateral
to linear strain = live 'Poisson's ratio is the ratio of:'); MCQ 17 (perfect truss m = 2j - 3 = live 'The number of members (n)
and number of joints (j) in a perfect frame is given by'); MCQ 20 (sequence coagulation-sedimentation-filtration-disinfection =
live 'Which is the correct sequence of treatment in a typical water treatment plant?'); MCQ 2 (beam preferably designed as
under-reinforced = live MCQ with the same stem 'It is more often preferable that a beam section be designed as :'); MCQ 15
(maximum BM of a cantilever with load varying from zero at the free end = live MCQ with the same stem 'In a cantilever of length
L carrying a load whose intensity varies uniformly ...'); Case II Part B Q1 (economic viability of
widening a single-lane road to double lane over a 15-year period with CRF = live 'It is proposed to widen a 30 km stretch of a
single-lane road to two lanes ...' - the same problem with different numbers). Part I therefore has 25 MCQs here.
Kept although similar to a live item: MCQ 16 (short column, L < 8D or slenderness < 32) differs from the live IS 456 effective
length ratio MCQ; MCQ 18 (surface overflow rate as the key design parameter) differs from the live 'The efficiency of a sedimentation
tank increases with'; MCQ 24 (where the maximum deflection occurs) differs from the live 'maximum deflection of a simply supported
beam ... is' (its value); Case I Q1 (difference between slump and compression tests, their uses, and why a compression test
cannot be done on site before concreting) overlaps only in part with the live short answer 'difference between the slump test
and the compression test ... procedure of the slump test'; Case I Q5 (network of seven activities) differs from the live PERT
and CPM network questions.
Replaced by new MCQs of the same kind (marked new): 1 (maximum w/c ratio for 290 kg/m3 minimum cement content in moderate
exposure: IS 456:2000 Table 5 gives 300 kg/m3 and 0.50 for RCC and 240 kg/m3 and 0.60 for PCC, so no option can be confirmed)
-> N1; 8 (a construction schedule indicates: 'rate of progress' and 'both rate and actual progress' are both defensible) -> N2;
9 (management technique 'more suitable' for construction: Gantt chart, PERT, CPM or all - no single right answer) -> N3;
10 (contract systems followed in Bhutan: Bhutan-specific and could not be confirmed) -> N4; 11 (general rule for the leg of a
fillet weld: could not be confirmed from a code or textbook) -> N5; 14 (which 'forms the basis of rigid bodies and strength of
materials': vague, more than one option defensible) -> N6; 27 (minimum factor of safety against overturning of retaining walls:
IS 456 cl. 20.1 gives 1.4, textbooks use 1.5 or 2.0, so two options are defensible) -> N7.
Fixes (typing): MCQ 13 'about its XX axis' -> 'about its centroidal axis XX (parallel to the diameter)' and 'r3' -> 'r4'
(only the centroidal value 0.11 r4 is among the options; about the diameter it is 0.393 r4); MCQ 16 option d was printed as
'b)'; MCQ 6 'moment envelop' -> 'moment envelope'; MCQ 15 'wl2' -> 'wL^2'.
Checked on the web: short answer 1 (skew slab bridges) - main bars parallel to the skew (traffic) for small skews (about 15
degrees) and perpendicular to the supports for larger skews, distribution bars parallel to the supports (TxDOT Bridge Design
Manual - LRFD, Concrete deck slabs, Detailing, https://www.txdot.gov/manuals/brg/lrf/chapter-3--superstructure-design/section-2--concrete-deck-slabs-on-i-girders--u-bea/detailing.html;
'Design of Skew Bridges' notes, Scribd, https://www.scribd.com/document/485217288/Design-of-Skew-Bridges-docx).
FLAGGED for a civil engineer: short answer 1 (the skew-angle limit for changing the direction of main steel varies by code and
textbook - 15 to 20 degrees given; IRC clause not confirmed); Case I Part B Q1 (as printed the joist spacing is not given, so
the bending moment is answered in terms of the spacing, 37.5 s kNm, and as the maximum moment of resistance, 12 kNm);
Case I Q3 (remedial steps for failed cubes, given as general practice per IS 456 cl. 17).
Figures: none (the network diagram is drawn by the candidate).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1"
GROUP_TAG = "civil2011"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "civil-engineering"
MIN_WORDS = 0
ADDS_TO_PAPER = True  # 2025 is the latest Civil Engineering paper: its layout stays
SOURCE = {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Civil Engineering"

_M = [
    (1, "For durability in moderate exposure condition, a minimum cement content of 290 kg/m3 would require a maximum water cement ratio of:", ["0.45", "0.55", "0.60", "0.65"]),
    (2, "It is more often preferable that a beam section be designed as:", ["Reinforced concrete section", "Balanced section", "Under-reinforced section", "Over-reinforced section"]),
    (3, "A doubly reinforced beam section becomes necessary under which of the following states:", ["When depth is restricted", "When bending moment at a section can change in sign", "To improve the ductility of beam", "All of the above"]),
    (4, "The principal tensile strength of concrete would be approximately ______ percent of its compressive strength:", ["5%", "10%", "15%", "25%"]),
    (5, "If cracking is permitted for concrete in tension, the value of Poisson's ratio of concrete will be:", ["0", "0.5", "1", "2"]),
    (6, "Moment Redistribution procedure allows a designer to alter moments at particular sections to achieve the benefits of:", ["A more balanced moment distribution", "A reduction in the range of the moment envelope", "A reduction in the reinforcement requirements", "All of the above"]),
    (7, "Preliminary estimate for a project is prepared:", ["For the feasibility studies", "For getting the technical sanctions", "For getting the administrative sanctions", "For preparing detailed estimates"]),
    (8, "A construction schedule indicates:", ["The rate of progress of each operation", "The actual progress of works", "The expenditure of materials", "Both rate of progress and actual progress"]),
    (9, "The management technique that is more suitable for application in the construction project would be:", ["Gantt Chart", "PERT", "CPM", "All of the above"]),
    (10, "What type of Contract systems are followed in Bhutan especially in the construction industry:", ["Lump sum contract", "Item Rate contract", "Labour contract", "All of the above"]),
    (11, "In a FILLET weld a general rule is adopted which is:", ["The leg should be equal to thickness of metal", "The leg should be less than the thickness of metal", "The leg should be half the thickness of metal", "Half the leg should be equal to the thickness of metal"]),
    (13, "The moment of inertia of a semicircle of radius r about its centroidal axis XX (parallel to the diameter) is given by:", ["0.22 r^4", "0.11 r^4", "0.14 r^4", "0.2 r^4"]),
    (14, "Which of the following forms the basis of rigid bodies and strength of materials:", ["Centroid", "Centre of gravity", "Moment of inertia", "Any of the above"]),
    (15, "In a cantilever of length L carrying a load whose intensity varies uniformly from zero at the free end to w per unit run at the fixed end, the maximum bending moment (BM) is:", ["wL^2/6", "wL^2/8", "wL^2/4", "wL^2/12"]),
    (16, "Columns which have length less than 8 times their diameter or slenderness ratio less than 32 are called:", ["Long columns", "Short columns", "Slender columns", "Intermediate columns"]),
    (18, "What is the most important design parameter used in designing a continuous flow rectangular sedimentation tank for removal of discrete particles?", ["Length of the tank", "Surface overflow rate", "Depth of the tank", "Temperature of the water to be treated"]),
    (19, "Which one of the following parameters is not included in the routine characterization of solid waste for its physical composition?", ["Moisture content", "Density", "Particle size analysis", "Energy value"]),
    (21, "Choose the statically indeterminate beams from the following:", ["Fixed beams", "Continuous beams", "Both above", "None of the above"]),
    (22, "What are the air pollutants responsible for acid rain within and downwind areas of major industrial emissions?", ["Hydrogen sulfide and oxides of nitrogen", "Sulfur dioxide and oxides of nitrogen", "Carbon dioxide and hydrogen sulfide", "Methane and hydrogen sulfide"]),
    (23, "Which one of the following conditions is valid in case of unconfined compression test in comparison to triaxial test?", ["Minor principal stress = 0", "Minor principal stress = 0.5 x major principal stress", "Minor principal stress = major principal stress", "Major principal stress = 3 x minor principal stress"]),
    (24, "A rectangular beam of length L supported at its two ends carries a central concentrated load W at its centre. The maximum deflection occurs", ["At the ends", "At 1/3 from both ends", "At the mid span", "At 1/4 from both ends"]),
    (25, "The typical flexible pavement failures are", ["Alligator and longitudinal cracking", "Consolidation of pavement layers", "Formation of waves and corrugations", "All of the above"]),
    (26, "The compressive strength of 100 mm cube as compared to 150 mm cube is always", ["Less", "More", "Equal", "May be any of the above"]),
    (27, "For the design of retaining walls the minimum factor of safety against over-turning is taken as", ["1.5", "2.0", "2.5", "3.0"]),
    (28, "When the fluid properties do not change with time, it is a _____ flow", ["Steady", "Uniform", "Unsteady", "Non-uniform"]),
    (29, "A centrifugal pump converts _____ energy into hydraulic energy", ["Electrical", "Mechanical", "Kinetic", "Pressure"]),
    (30, "Generally for RCC works the concrete used is of the grade", ["M10", "M20", "M25", "M30"]),
]
import json as _json
MCQ = _json.dumps([{"n": n, "stem": s, "opts": o} for n, s, o in _M])
KEY = {
    3: ("d", "Compression steel is added when the depth is restricted (moment exceeds the singly reinforced limit), when moments reverse (both faces in tension at times), and it also improves ductility and reduces long-term deflection."),
    4: ("b", "The tensile strength of concrete is only about one tenth (roughly 10%) of its compressive strength, which is why steel carries the tension."),
    5: ("a", "Codes take Poisson's ratio of concrete as about 0.2 for uncracked concrete and 0 when cracking in tension is permitted (e.g. EN 1992-1-1 cl. 3.1.3)."),
    6: ("d", "Redistribution evens out peak support and span moments, narrows the moment envelope and so reduces and simplifies reinforcement (less congestion at supports)."),
    7: ("c", "A preliminary (rough/ approximate) estimate is prepared to obtain the administrative approval (sanction) of the competent authority; technical sanction needs the detailed estimate."),
    13: ("b", "About its own centroidal axis parallel to the diameter, I = (pi/8 - 8/(9 pi)) r^4 = 0.11 r^4 (about the diameter it is pi r^4/8 = 0.393 r^4)."),
    16: ("b", "Columns with length under about 8 times the diameter (slenderness ratio under about 32) fail by crushing, not buckling, and are called short columns."),
    18: ("b", "For discrete settling, removal efficiency depends on the surface overflow rate (flow / surface area) compared with the settling velocity, not on depth."),
    19: ("d", "Energy (calorific) value is a chemical/ fuel property found by calorimetry; moisture content, density and particle size describe the physical composition."),
    21: ("c", "Fixed and continuous beams have more unknown reactions than the equations of static equilibrium, so both are statically indeterminate."),
    22: ("b", "SO2 and NOx from burning fuels form sulphuric and nitric acids in the atmosphere, which fall as acid rain."),
    23: ("a", "The unconfined compression test is a triaxial test with zero cell (confining) pressure, so the minor principal stress is 0."),
    24: ("c", "For a simply supported beam with a central point load, the deflection is symmetric and maximum at mid span (WL^3/48EI)."),
    25: ("d", "Flexible pavements fail by alligator (fatigue) and longitudinal cracking, consolidation/ rutting of layers and waves and corrugations, among others."),
    26: ("b", "Smaller specimens give higher strength (size effect: fewer flaws and greater end restraint), so a 100 mm cube shows more strength than a 150 mm cube."),
    28: ("a", "In steady flow the fluid properties (velocity, pressure, density) at a point do not change with time; uniform flow means no change with distance."),
    29: ("b", "A centrifugal pump receives mechanical (shaft) energy from the motor and converts it into hydraulic (pressure and kinetic) energy of the liquid."),
    30: ("b", "IS 456:2000 sets M20 as the minimum grade for reinforced concrete, and it is the grade most commonly used for ordinary RCC work."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T)
Q += [
    new_mcq(1, T, "As per IS 456:2000 (Table 16), the nominal concrete cover to meet durability requirements for 'moderate' exposure is", ["20 mm", "30 mm", "45 mm", "50 mm"], "b",
            "IS 456:2000 Table 16 gives nominal cover of 20 mm (mild), 30 mm (moderate), 45 mm (severe), 50 mm (very severe) and 75 mm (extreme) exposure."),
    new_mcq(2, T, "In a Gantt (bar) chart used for construction scheduling, each activity is shown as", ["A horizontal bar whose length represents its duration against a time scale", "A node connected by arrows to its predecessors", "A circle whose size represents its cost", "A vertical bar whose height represents the labour used"], "a",
            "A Gantt chart lists activities against a time scale, each as a horizontal bar from its start to its finish; it does not show dependencies clearly, unlike network methods."),
    new_mcq(3, T, "The main difference between PERT and CPM is that PERT", ["Uses three time estimates (optimistic, most likely, pessimistic) for each activity", "Cannot show the critical path", "Is used only for repetitive construction work", "Does not use a network diagram"], "a",
            "PERT is probabilistic: te = (a + 4m + b)/6 from three estimates; CPM is deterministic with one duration per activity and is often used for time-cost trade-offs."),
    new_mcq(4, T, "In an item rate contract, the contractor", ["Quotes a rate for each item in the bill of quantities and is paid for the quantities actually executed", "Agrees to complete the whole work for one fixed sum", "Supplies only labour while the owner supplies materials", "Is paid actual cost plus a fixed fee"], "a",
            "In an item rate (unit rate) contract the payment is the measured quantity of each item times the quoted rate; a lump sum contract has one fixed sum."),
    new_mcq(5, T, "For an equal-leg fillet weld joining plates at 90 degrees, the effective throat thickness is taken as about", ["0.7 times the size (leg) of the weld", "Equal to the size of the weld", "0.5 times the size of the weld", "1.4 times the size of the weld"], "a",
            "The throat is the perpendicular from the root to the hypotenuse of the weld triangle: s cos 45 = 0.707 s, taken as 0.7 s (IS 800 constant K = 0.7 for 90 degree joints)."),
    new_mcq(6, T, "The radius of gyration k of a plane section about an axis is given by (I = moment of inertia about that axis, A = area)", ["k = (I/A)^0.5", "k = I/A", "k = (A/I)^0.5", "k = I x A"], "a",
            "I = A k^2, so k = sqrt(I/A); it is used in the slenderness ratio (effective length / least k) of columns."),
    new_mcq(7, T, "The sliding of a gravity retaining wall along its base is mainly resisted by", ["Friction between the base of the wall and the foundation soil", "The active earth pressure of the backfill", "Pore water pressure behind the wall", "The weight of the backfill above the toe only"], "a",
            "Sliding resistance = coefficient of friction x total vertical load (plus any passive resistance in front, often ignored); the active pressure is the force causing sliding."),
]
Q += [
    saq(1, T, """In the design of a simply supported skew bridge (skew slab):
a) In which direction should the main reinforcement be provided? (3 marks)
b) How should the distribution reinforcement and the obtuse corners be reinforced? (2 marks)""",
        [("a) Load in a skew slab takes the shortest path between the supports (towards the obtuse corners). For small skew (up to about 15-20 degrees) the main bars may be placed parallel to the traffic/ free edges (along the skew span); for larger skew the main bars are placed perpendicular to the supports (abutments) in the central zone, with bars parallel to the free edges in the edge strips; the main steel is designed for the skew effect (e.g. increased by sec of the skew angle)", 3),
         ("b) Distribution bars parallel to the supports (abutments); extra top and bottom reinforcement at the obtuse corners to resist the high negative (hogging) moments, torsion and reactions there; edge strips/ edge beams strengthened", 2)],
        """a) In a skew slab the load does not span along the roadway centre line but tends to take the shortest path between the supports, concentrating at the obtuse corners. For a small skew angle (up to about 15-20 degrees) the main reinforcement can be placed parallel to the direction of traffic (the free edges), designed on the skew span. For larger skews the main reinforcement is placed perpendicular to the supports (abutments) in the central portion of the slab, while in the edge strips the bars run parallel to the free edges; the reinforcement found for the right span is increased for the skew (for example multiplied by the secant of the skew angle).
b) The distribution reinforcement is placed parallel to the supports. Extra reinforcement is provided at the obtuse corners, at both top and bottom, to resist the high hogging moments, torsion and concentrated reactions there, and the free edges are strengthened with edge beams or extra bars.""",
        issues=["The skew angle limit for changing the direction of main steel (15-20 degrees given) differs between codes and textbooks; an engineer should confirm the IRC rule."]),
    saq(2, T, """For designing concrete structures, normally maximum aggregate sizes ranging from 10 mm to 20 mm are adopted.
a) What are the effects of increasing the maximum size of aggregate on the concrete? (3 marks)
b) Does an increase of the maximum aggregate size benefit the structures? Justify your answer. (2 marks)""",
        [("a) Larger aggregate: less surface area, so less water and cement for the same workability - lower w/c, less shrinkage, less heat of hydration and cost; but weaker bond/ interfacial transition zone, more internal bleeding under large particles, lower strength in rich mixes above about 40 mm, harder placing between bars", 3),
         ("b) Only up to a limit: beneficial for mass concrete (dams, foundations - 40-150 mm), but in RCC the size is limited by member thickness and bar spacing/ cover (IS 456: not more than 1/4 of minimum thickness, 5 mm less than clear spacing or cover), so 20 mm is usual for reinforced members; no general benefit", 2)],
        """a) Increasing the maximum aggregate size reduces the total surface area to be coated with paste, so less water and cement are needed for the same workability. This lowers the water-cement ratio, drying shrinkage, heat of hydration and cost. However, larger particles have a weaker bond with the paste (weaker transition zone), water collects under them (internal bleeding), and in rich, high-strength mixes strength falls when the size goes beyond about 40 mm; large aggregate is also hard to place between bars.
b) An increase benefits a structure only up to a limit. It is useful in mass concrete such as dams, thick foundations and retaining walls (40 mm or larger). In reinforced members the size is limited by the member thickness and the spacing of bars and cover (IS 456: not more than one quarter of the minimum thickness and 5 mm less than the minimum clear spacing between bars or the cover), so 20 mm (10 mm for thin sections) is adopted. Using larger aggregate there would cause honeycombing and poor bond, so it does not benefit the structure."""),
    saq(3, T, """Are there any differences in the methods of compaction between clayey soil material and sandy material?
a) Explain how clayey (cohesive) soil is compacted. (2 marks)
b) Explain how sandy (cohesionless) soil is compacted and how it differs from clayey soil. (3 marks)""",
        [("a) Clayey soil: compacted by kneading/ pressure - sheepsfoot (tamping) and pneumatic-tyred rollers; at or near optimum moisture content, which is critical; thin layers; static weight more effective than vibration", 2),
         ("b) Sandy soil: compacted by vibration - vibratory rollers, vibrating plates, vibroflotation; smooth-wheel vibratory rollers; less sensitive to moisture (can be flooded/ saturated or dry); thicker layers possible; control by relative density rather than Proctor density; difference stated", 3)],
        """Yes. The two soils behave differently, so different equipment and control are used.
a) Clayey (cohesive) soils have cohesion between fine particles, so they are compacted by pressure and kneading that squeezes out air: sheepsfoot (tamping-foot) rollers and pneumatic-tyred rollers, in fairly thin layers (about 150-200 mm). Moisture is critical: the soil must be compacted close to its optimum moisture content found from the Proctor test.
b) Sandy (cohesionless) soils have no cohesion, so vibration is most effective: it makes the grains rearrange into a dense packing. Vibratory smooth-wheel rollers, vibrating plates and, for deep deposits, vibroflotation are used, and thicker layers are possible. Sand is much less sensitive to water content (it can be compacted dry or saturated, e.g. by flooding), and its compaction is controlled by relative density. Sheepsfoot rollers are ineffective on sand, and vibration alone is less effective on clay."""),
    saq(4, T, """Answer the following on the design of concrete structures.
a) What is the working stress approach? (2 marks)
b) What is the limit state approach, and how does it differ from the working stress approach? (3 marks)""",
        [("a) Working stress method: elastic theory under service (working) loads; stresses in concrete and steel kept below permissible stresses = strength / factor of safety; modular ratio; one factor of safety on the material; straight-line stress distribution", 2),
         ("b) Limit state method: design for safety (limit state of collapse - flexure, shear, compression, torsion) and serviceability (deflection, cracking); partial safety factors on loads (e.g. 1.5) and materials (1.5 concrete, 1.15 steel); characteristic values; uses ultimate (non-linear) behaviour; more economical and rational; differences stated (loads/ factors, stress-strain, serviceability checks, economy)", 3)],
        """a) The working stress method is based on elastic theory. Members are analysed under the actual service (working) loads and designed so that the stresses in concrete and steel do not exceed permissible stresses, obtained by dividing the material strengths by a factor of safety. It assumes a linear stress-strain relation and uses the modular ratio; a single factor of safety is applied to the materials.
b) The limit state method designs the structure so that it does not reach any limit state - the limit state of collapse (flexure, shear, compression, torsion) for safety and the limit states of serviceability (deflection, cracking) for use. It uses characteristic strengths and loads with partial safety factors on loads (for example 1.5 for dead plus live load) and on materials (1.5 for concrete, 1.15 for steel), and the actual non-linear behaviour of materials near failure.
Differences: WSM uses service loads and permissible stresses with one factor of safety and elastic behaviour; LSM uses factored loads, design strengths and partial safety factors, considers ultimate behaviour, checks serviceability separately and usually gives more economical and realistic designs. IS 456:2000 recommends the limit state method."""),
]
C1 = """Case I
A 5 storey shopping complex project is under construction in Thimphu and the Contractor is all set to carry out the third floor slab casting. The Engineer does his final checks including the on site slump test of the concrete mix. The slump test passed and the Engineer orders the Contractor to go ahead with the slab casting. Also, the Engineer decides to send some cube samples for compression test to a recognized laboratory. After 7 days, the compression test results arrive and the concrete has failed."""
C2 = """Case II
The Royal Government of Bhutan proposes to construct a road link between Shingkhar (Bumthang) and Gorgan (Lhuntse). The bypass is expected to save travel time and distance and to reduce various risks by avoiding the Thrumshing La pass. Assume you have been assigned the job of route survey."""
JOIST = "In the above shopping complex project, a floor has to carry a load of 12 kN per square metre. The floor is supported on rectangular joists, each 300 mm deep x 100 mm wide and 5 m long (simply supported)."
WIDEN = "The Department of Roads proposes to widen an existing single lane road of length 40 km between Sarpang and Gelephu to double lane."
NET = """Construct a network diagram for the above project comprising the activities A, B, C, D, E, F and G with the following relationships. Number the events and indicate the activity durations in your network. Identify the critical path and name the critical activities.
Relationships: A is the initial activity of the project (A precedes activities B, C and D); B precedes E; C precedes F; D precedes G; E precedes F; F precedes G; G is the terminal activity of the project.
Durations (days): A = 3, B = 6, C = 16, D = 10, E = 8, F = 5, G = 3."""
QC = ["Remedial steps for failed cubes are general practice (IS 456:2000 cl. 17 acceptance criteria, NDT, cores, load test); an engineer should check. Part B Q1: the joist spacing is not given in the paper, so the moment is answered in terms of the spacing and as the joist's moment of resistance."]
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("Part A Q1. What is the basic difference between the slump test and the compression test, and what are they used for? Why can a compression test not be done at site before any concreting works?", 4,
       [("Slump test: on fresh concrete at site, measures consistency/ workability (and checks uniformity of batches, e.g. water added); compression test: on hardened cube specimens (150 mm) after curing (7 and 28 days), measures compressive strength for acceptance against the grade", 2),
        ("Compression test cannot be done before concreting because concrete gains strength only with time through hydration and curing - specimens need 7/ 28 days of curing in water and a testing machine in a laboratory; results come only after casting", 2)],
       """The slump test is done on fresh concrete at site, immediately before placing; it measures the consistency (workability) of the mix and shows whether the water content and batching are uniform. The compression test is done on hardened concrete cubes (usually 150 mm) cast from the same concrete and cured, normally tested at 7 and 28 days in a compression testing machine; it measures the compressive strength and is used to accept the concrete against its specified grade (e.g. M20).
A compression test cannot be done before concreting because strength develops only as the cement hydrates over days and weeks of curing. The cubes must be cured (in water, about 27 degrees C) for 7 or 28 days and tested in a laboratory machine, so the result can only come after the concrete has been placed. Strength at site is therefore assured beforehand by mix design, trial mixes and control of materials."""),
    it("Part A Q2. If you were the Engineer in the above case, what would you have done if the slump test had failed in the first place?", 4,
       [("Reject/ not allow that batch to be placed; do not add water at site to increase slump", 1),
        ("Find the cause (wrong water content, aggregate moisture, grading, mixing time, delay/ transport, admixture) and correct the mix as per the approved mix design, adjust batching (e.g. water correction for wet sand), repeat the test", 2),
        ("Allow casting only after a passing slump test; record and inform; if slump is low use approved plasticiser rather than water", 1)],
       """I would not allow that concrete to be placed. I would reject the batch (or, if the slump is only slightly low and the mix allows, let it be adjusted only with an approved plasticiser - never by adding extra water at site, which would lower the strength). I would then find the cause - wrong water content, moisture in the sand not corrected, poor grading, wrong proportions, insufficient mixing, delay in transport or a missing admixture - and have the contractor correct the batching according to the approved mix design. A fresh batch would be tested, and casting would go ahead only after the slump test passed. I would record the event in the site order book and quality records."""),
    it("Part A Q3. Since the compression test failed and the concrete slab has already been cast, what do you suggest technically?", 6,
       [("Do not panic: 7-day strength is only about 65-70% of the 28-day strength; check whether the 7-day result is consistent with the target; check the test (sampling, curing, testing errors); wait for 28-day cube results and apply IS 456 acceptance criteria", 2),
        ("If doubtful: non-destructive tests (rebound hammer, ultrasonic pulse velocity), core tests (IS 456 cl. 17.4: core strength at least 85% of cube strength), load test of the slab if needed (deflection and recovery criteria)", 2),
        ("Depending on results: accept, strengthen (additional beams/ jacketing, steel plates, FRP, reduce loading) or remove and recast the defective portion; stop further work on that floor (props kept) until decided; record cause", 2)],
       """1. Check the result first: at 7 days concrete normally reaches only about 65-70% of its 28-day strength, so compare the 7-day value with the expected 7-day value. Check whether the sampling, making, curing and testing of the cubes were correct, because a poor cube does not always mean poor concrete.
2. Keep the props in place, stop loading that slab and wait for the 28-day cube results, then judge them against the acceptance criteria of IS 456 (mean of groups and individual results).
3. If the 28-day results still fail, test the structure itself: non-destructive tests (rebound hammer, ultrasonic pulse velocity) to map weak areas, then core tests - the concrete is acceptable if the core strength is at least 85% of the cube strength required. If doubt remains, carry out a load test on the slab (deflection and recovery criteria).
4. Decide on action: if the strength is adequate, accept it; if moderately deficient, strengthen it (additional beams or supports, steel plate or fibre-reinforced polymer bonding, reduced design load); if seriously deficient, remove and recast the defective portion. Find and correct the cause for future pours."""),
    it("Part A Q4. Propose your own quality assurance plan to be implemented so that such complications can be avoided in project execution.", 6,
       [("Before work: approved mix design and trial mixes, tested materials (cement, sand, aggregate, water, steel), qualified staff, method statements, inspection and test plan, calibrated batching (weigh batching)", 2),
        ("During work: checks of formwork and reinforcement before pour (checklist/ pour card), batching control and moisture correction, slump at each batch, cube sampling as per IS 456 frequency, proper placing, vibration, curing for at least 7-10 days", 2),
        ("After/ system: records, testing in an accredited lab, NCR and corrective actions, audits, training, supervision, responsibility matrix; third-party checks", 2)],
       """Quality assurance plan:
1. Planning: an inspection and test plan stating what is tested, how often, by whom and the acceptance criteria; qualified engineers and supervisors with clear responsibilities.
2. Materials: approved sources; test cement, sand, aggregates (grading, silt, moisture), water and steel before use; store cement and steel properly.
3. Mix design: a design mix for the grade with trial mixes and cubes before the project starts; weigh batching with calibrated equipment and a mixer of adequate size; moisture correction of aggregates each day.
4. Before each pour: checklist ('pour card') for formwork, levels, reinforcement, cover blocks and embedded items signed by the engineer.
5. During concreting: slump test on batches, cube samples at the IS 456 frequency, controlled placing within the time limit, proper vibration, no water added at site.
6. Curing: continuous curing for at least 7-10 days (more with blended cements); protection in cold Thimphu weather.
7. Records and correction: test registers, cube results from an accredited laboratory, non-conformance reports with corrective actions, regular audits and training of workers."""),
    it("Part A Q5. " + NET, 10,
       [("Correct network: events numbered, e.g. A 1-2, B 2-3, C 2-4, D 2-5, E 3-4, F 4-5, G 5-6, with durations shown (no dummy needed)", 4),
        ("Path durations: A-B-E-F-G = 25 days; A-C-F-G = 27 days; A-D-G = 16 days (or event times: E1=0, E2=3, E3=9, E4=19, E5=24, E6=27)", 3),
        ("Critical path A-C-F-G, project duration 27 days; critical activities A, C, F, G (zero total float); floats of others (B and E 2 days, D 11 days)", 3)],
       """Network (events in brackets): A (1-2) 3 days; B (2-3) 6; C (2-4) 16; D (2-5) 10; E (3-4) 8; F (4-5) 5; G (5-6) 3. F starts at event 4 after both C and E; G starts at event 5 after both D and F, so no dummy is needed.
Earliest event times: E1 = 0; E2 = 3; E3 = 3 + 6 = 9; E4 = max(3 + 16, 9 + 8) = 19; E5 = max(3 + 10, 19 + 5) = 24; E6 = 24 + 3 = 27.
Paths: A-B-E-F-G = 3 + 6 + 8 + 5 + 3 = 25 days; A-C-F-G = 3 + 16 + 5 + 3 = 27 days; A-D-G = 3 + 10 + 3 = 16 days.
Critical path: A-C-F-G (1-2-4-5-6), project duration 27 days. Critical activities: A, C, F and G (zero float). B and E have a total float of 2 days and D has 11 days."""),
    it("Part B Q1. " + JOIST + " Calculate the maximum bending moment to which each joist is subjected.", 8,
       [("Load on one joist = 12 x s kN/m, where s = centre-to-centre spacing (m); simply supported span 5 m", 3),
        ("M max = wL^2/8 = 12 s x 5^2/8 = 37.5 s kNm at mid span", 3),
        ("With the permissible stress of Q2 this equals the moment of resistance 12 kNm (at s = 0.32 m)", 2)],
       """Each joist carries the floor load from a strip of width equal to the joist spacing s (metres).
Load per metre on one joist: w = 12 kN/m2 x s = 12 s kN/m.
The joist is simply supported over L = 5 m, so the maximum bending moment occurs at mid span:
M max = w L^2 / 8 = 12 s x 5^2 / 8 = 37.5 s kNm.
(With the joists placed at the spacing found in Q2, s = 0.32 m, M max = 37.5 x 0.32 = 12 kNm, which equals the moment of resistance of each joist.)"""),
    it("Part B Q2. " + JOIST + " Calculate the distance apart (centre to centre) at which the joists should be placed so that the maximum stress in the joists does not exceed 8 x 10^6 N/m^2.", 8,
       [("Section modulus Z = bd^2/6 = 0.1 x 0.3^2/6 = 1.5 x 10^-3 m^3", 3),
        ("Moment of resistance M = f Z = 8 x 10^6 x 1.5 x 10^-3 = 12,000 Nm = 12 kNm", 2),
        ("37.5 s = 12, so s = 0.32 m = 320 mm centre to centre", 3)],
       """Section modulus of the joist (b = 0.1 m, d = 0.3 m): Z = b d^2 / 6 = 0.1 x 0.3^2 / 6 = 1.5 x 10^-3 m^3.
Moment of resistance at the permissible stress: M = f x Z = 8 x 10^6 N/m^2 x 1.5 x 10^-3 m^3 = 12,000 Nm = 12 kNm.
Maximum bending moment from Q1: M = 37.5 s kNm.
Equating: 37.5 s = 12, so s = 0.32 m.
The joists should be placed 320 mm apart, centre to centre (or closer)."""),
    it("Part B Q3. Which reinforcement type, Fe 415 or Fe 500, would you prefer to use in the design of the above shopping complex? Give at least four reasons for your choice.", 4,
       [("A clear choice with at least four valid reasons, 1 each. Fe 500: higher yield strength - less steel, less congestion, lower cost and weight, easier placing; Fe 500D gives adequate ductility for seismic zones. Fe 415: more ductile (higher elongation) - better for earthquake-prone Bhutan, easier bending, better crack/ deflection control at lower working stresses, widely available and familiar to workers", 4)],
       """Either choice earns marks with good reasons. A typical answer:
I would prefer Fe 500 (ductile grade Fe 500D) because:
1. Its higher yield strength (500 MPa against 415 MPa) needs about 15-17% less steel area, saving cost and weight.
2. Fewer or smaller bars reduce congestion at beam-column joints, making placing and compaction of concrete easier in a large commercial building.
3. Less steel means less handling, cutting and bending, and faster construction.
4. The D grade has better elongation and ductility, which is needed because Bhutan is in a high seismic zone.
(If Fe 415 is chosen: higher ductility and elongation for earthquake resistance, easier bending and detailing, lower working stresses that help control cracking and deflection, and wide availability and familiarity at site.)"""),
], issues=QC)
RS = ["Hill-road alignment and survey stages follow standard highway textbooks (map study, reconnaissance, preliminary survey, final location and detailed survey) and IRC hill-road practice."]
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("Part A Q1. Explain the various stages of route survey that you would undertake, and explain each stage.", 20,
       [("Map study: topographic maps (contours) to mark possible routes, obligatory points (Shingkhar, Gorgan, saddles, river crossings), avoid unstable areas; alternatives", 4),
        ("Reconnaissance survey: walk-over of alternatives with simple instruments (abney level, clinometer, GPS, altimeter) - gradients, geology, landslides, drainage, river crossings, forests/ protected areas, settlements, materials, labour; report and choice of 2-3 routes", 5),
        ("Preliminary survey: traverse along alternatives with total station/ GPS, levels, cross-sections, soil and geology, hydrology, traffic and cost estimates; comparison and selection of the best alignment (now often by aerial/ satellite/ LiDAR survey)", 6),
        ("Final location and detailed survey: pegging the centre line on the ground, curves set out, longitudinal and cross sections at close intervals, bench marks, soil investigation, drainage structures, data for detailed design, drawings and estimates (DPR)", 5)],
       """1. Map study: study topographic maps and satellite images of the area between Shingkhar and Gorgan; mark the obligatory points (end points, suitable saddles or passes, bridge sites) and possible routes with acceptable gradients (using contours), avoiding steep cliffs, unstable slopes, swamps and protected or religious sites. Several alternatives are drawn.
2. Reconnaissance survey: a team walks along the alternative routes with simple instruments (abney level or clinometer, altimeter, GPS, compass) to collect information on gradients and length, geology and landslide areas, streams and drainage, river crossings, forest and protected areas (Thrumshingla National Park), settlements and land use, availability of construction materials and labour, and climate (snow, rain). Two or three feasible routes are recommended.
3. Preliminary survey: a detailed traverse of the selected routes with total station or GPS, levelling, cross-sections, soil and geological investigation, hydrological data for bridges and culverts, and rough quantity and cost estimates. The alternatives are compared on length, gradient, construction and maintenance cost, environmental impact and road user benefits, and the best alignment is chosen (aerial, satellite or LiDAR surveys can speed this stage).
4. Final location and detailed survey: the centre line of the chosen alignment is fixed and pegged on the ground, curves are set out, bench marks are established, longitudinal sections and cross-sections are taken at close intervals, detailed soil and material investigations are done and data for drainage structures and retaining walls are collected. These give the detailed design drawings, quantities and estimates (detailed project report)."""),
    it("Part A Q2. What are the controlling factors determining the selection of the road alignment?", 15,
       [("Obligatory points (to pass through/ avoid), traffic and the purpose of the link, shortest and easiest route", 4),
        ("Geometric design: ruling and limiting gradients, curves and hairpin bends, sight distance; hill-road factors - stability of slopes, landslides, geology, resisting length, number of cross-drainage structures", 5),
        ("Economy (construction, maintenance, vehicle operation costs), drainage and hydrology, environmental and social factors (forests, protected areas, land acquisition, settlements, religious sites), snow/ climate, availability of materials", 6)],
       """Controlling factors:
1. Obligatory points: points the road must pass (the two ends, suitable saddles, good bridge sites, villages to be served) and points it must avoid (unstable slopes, cliffs, religious sites, protected core zones, marshes).
2. Traffic: the alignment should suit the expected traffic and the purpose of the link, connecting the places that generate traffic.
3. Geometric design: gradients within the ruling and limiting values, minimum radii of curves and hairpin bends, adequate sight distance and widths; in hills, the ineffective rise and fall should be minimum (resisting length).
4. Stability and geology: in Bhutan's mountains the alignment should run on stable slopes and good rock, avoid landslide and debris-flow areas and fragile geology, and limit deep cuts.
5. Drainage and hydrology: fewest possible cross-drainage structures, good drainage of the road, safe crossing of rivers and streams at narrow, stable points.
6. Economy: low construction, maintenance and vehicle operating costs; shortest practical length.
7. Environment and society: least damage to forests and wildlife (national parks and corridors), minimum land acquisition and resettlement, respect for cultural sites.
8. Climate: avoid areas of heavy snow and ice (e.g. north-facing slopes at high altitude), fog and frequent slides; availability of construction materials and labour."""),
    it("Part B Q2. " + WIDEN + " For mechanised construction of this work, what plants and equipment do you feel are necessary?", 5,
       [("Earthwork and site clearance: excavators/ backhoe loaders, dozers, rock breakers or drilling and blasting equipment, dumpers/ tippers, motor graders", 2),
        ("Compaction and pavement: vibratory and smooth-wheel rollers, pneumatic-tyred roller, water tankers, hot mix plant, bitumen paver/ distributor, aggregate crushing and screening plant", 2),
        ("Structures and support: concrete mixers/ batching plant, vibrators, cranes, survey instruments (total station, levels), traffic control equipment", 1)],
       """Plant and equipment:
1. Earthwork: hydraulic excavators and backhoe loaders, bulldozers for cutting and clearing, rock breakers or drilling and blasting equipment for rock, tippers/ dumpers for haulage, motor graders for spreading and shaping.
2. Compaction: vibratory rollers for subgrade and granular layers, smooth-wheel rollers and pneumatic-tyred rollers for bituminous layers, water tankers.
3. Pavement: aggregate crushing and screening plant, wet mix macadam plant, hot mix plant, bitumen distributor and paver finisher.
4. Structures: concrete mixers or a batching plant, needle vibrators and a crane for culverts, drains and retaining walls.
5. Others: total station and levels for setting out, and traffic control signs and barriers because traffic continues during widening."""),
    it("Part B Q3. " + WIDEN + " Elaborate the construction steps involved in executing this work.", 10,
       [("Preparation: survey and setting out of the widened alignment, land/ clearance, utility shifting, traffic management plan and diversions, site clearance and removal of trees", 2),
        ("Earthwork and structures: cutting/ filling on the widening side, benching of old embankment, retaining walls, extension of culverts and cross-drainage, side drains", 3),
        ("Pavement: subgrade preparation and compaction (OMC, density tests); granular sub-base and base (GSB, WMM/ WBM) on the widened portion with proper joint to old pavement; prime and tack coats; bituminous layers (DBM/ BC or surface dressing) over full width; camber", 3),
        ("Finishing: shoulders, road markings, signs, crash barriers, quality control tests at each stage, handover", 2)],
       """Construction steps:
1. Survey and setting out: fix the centre line and the new road edges, levels and bench marks; identify land, trees and utilities to be cleared or shifted.
2. Traffic management: prepare diversions and signage so that one lane remains open; work in stretches.
3. Site clearance: remove trees, bushes and topsoil from the widening strip.
4. Earthwork: cut or fill to the design levels on the widening side; bench (step) the existing embankment so the new fill bonds with the old; compact in layers at optimum moisture content and check density.
5. Drainage and structures: extend or rebuild culverts, build side drains, retaining and breast walls where needed.
6. Subgrade: prepare and compact the subgrade to the required camber and density.
7. Sub-base and base: lay and compact the granular sub-base and the base course (wet mix macadam or WBM) on the widened part, matching and properly joining the old pavement layers.
8. Bituminous surfacing: apply prime coat on the new base and tack coat on the old surface, then lay the bituminous layers (dense bituminous macadam and bituminous concrete, or surface dressing) over the full double-lane width to give a uniform camber.
9. Shoulders and finishing: construct and compact shoulders, paint road markings, fix signs, kilometre stones and crash barriers.
10. Quality control throughout (material tests, density, thickness, levels, surface regularity) and final inspection and handover."""),
], issues=RS)
PATTERN = STANDARD
