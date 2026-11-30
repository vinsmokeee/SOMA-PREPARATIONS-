"""ME Technical Paper III (Subject Specialisation Paper), Aeronautical Engineering, BCSE 2021 - real paper (PDF sent by the founder,
30 Nov 2026; titled "Aeronautical/Avionic Engineering" in 2021). Same layout and marks as the 2025 paper (the latest): Part I 30 MCQ,
Part II 4 short answers x 5, Section B Case I or Case II (50). No re-layout needed (Case I Q5 printed "(5 + 5 marks)" is one
10-mark question with parts (i) and (ii); Case II keeps its seven questions, 5+5+10+5+10+10+5 = 50).
Repeat (recorded as a 2021 appearance, not loaded and not padded): MCQ 10 (station number) = 2023 MCQ 21. Part I therefore
loads 29 MCQs.
Replaced by new MCQs (marked new): 12 (Jet A and Jet A-1 are both "commonly used", depending on region), 16 (over-inflation
damage: wheel hub, flange and the tyre itself can all be argued; key not confirmable), 22 (high flash point and low volatility
are both desirable in turbine oil - two right answers).
Fixed typos: MCQ 3 "peco" -> "pico" (powers of ten retyped), MCQ 17 "form"/"tapper", MCQ 18 combinations retyped, MCQ 23 lb/ft²,
MCQ 28 option c "pitch altitude" -> "pitch attitude"; short answer 2c parts (a)/(b) -> (i)/(ii); 4b "in access" -> "in excess",
4c "stock wave" -> "shock wave"; Case I Q2 "non-complaints" -> "non-compliances".
Figure: MCQ 19 logic gate (three-input OR gate), public/papers/me/tech3-aero-2021-or-gate.png.
Similar topics kept as their own questions: MCQ 24 (why winglets are fitted; 2024 MCQ 18 asks which drag they minimise), Case I
Q1 (AD - who issues it and why comply; 2023 short answer 3a defines AD among four terms).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1"
GROUP_TAG = "aero2021"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "aeronautical-engineering"
ADDS_TO_PAPER = True  # 2025 is the latest Aeronautical Engineering paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Aeronautical Engineering"

MCQ = r"""[
{
"n": 1,
"stem": "International organisation which defines the protocols of investigation of air accidents is",
"opts": [
"International Court of Atomic Operation",
"International Civil Aviation Organisation",
"Intergovernmental Court of Atomic Operation",
"International Court of Aviation Operation"
]
},
{
"n": 2,
"stem": "An aerofoil section is designed to produce lift resulting from a difference in the",
"opts": [
"negative air pressure below and a vacuum above the surface.",
"higher air pressure below the surface and lower air pressure above the surface.",
"vacuum below the surface and greater air pressure above the surface.",
"higher air pressure at the leading edge than at the trailing edge."
]
},
{
"n": 3,
"stem": "The prefix peco is used for",
"opts": [
"10-6",
"10-9",
"10-12",
"10-15"
]
},
{
"n": 4,
"stem": "The point of minimum area in jet of flow is called",
"opts": [
"Jet point",
"Vena contracta",
"Expansion point",
"None of above"
]
},
{
"n": 5,
"stem": "The device that convert the pressure into electrical output is",
"opts": [
"Bourdon tube",
"U-tube manometer",
"aneroid barometer",
"Pressure transducer"
]
},
{
"n": 6,
"stem": "The failure of material under cyclic loading is called",
"opts": [
"Fatigue",
"Creep",
"Deterioration",
"Yielding"
]
},
{
"n": 7,
"stem": "A reversed-biased PN junction has",
"opts": [
"a very narrow depletion layer.",
"almost zero current.",
"a net hole current.",
"a net electron current."
]
},
{
"n": 8,
"stem": "Which of the following examples suits the definition of an aircraft?",
"opts": [
"Aeroplane and spacecraft",
"Aeroplane, helicopters, airship and glider",
"Aeroplane, helicopter, missile and rocket",
"Aeroplane, helicopter, rocket and spacecraft"
]
},
{
"n": 9,
"stem": "With regard to aircraft maintenance, what does the term MAINTENANCE means?",
"opts": [
"Carrying out periodic aircraft checks as per the maintenance manual.",
"Rectification of the aircraft defects when occurs.",
"Any one or combination of overhaul, repair, inspection, replacement, modification or defect rectification of an aircraft or component.",
"Doing repair, inspection and replacement of aircraft at maintenance organisation."
]
},
{
"n": 10,
"stem": "A specific measured distance from the datum or some point identified by the manufacturer, to a point in or on the aircraft is called a",
"opts": [
"Station number",
"Zone number",
"Reference number",
"Manufacturing number"
]
},
{
"n": 11,
"stem": "The preferred method of charging a Ni-Cd battery is",
"opts": [
"Constant current",
"Constant voltage",
"Constant power",
"Varying power"
]
},
{
"n": 12,
"stem": "What type of fuel is commonly used in the Morden aircraft?",
"opts": [
"Jet A",
"Avgas",
"Jet A1",
"Jet B"
]
},
{
"n": 13,
"stem": "The resistance, or skin friction, due to the viscosity of the air it passes along the surface of a wing is type of",
"opts": [
"Induced drag",
"Form drag",
"Parasite drag",
"Interference drag"
]
},
{
"n": 14,
"stem": "Which of the following Binary numbers is equivalent to decimal number 54?",
"opts": [
"111000",
"110110",
"110010",
"101110"
]
},
{
"n": 15,
"stem": "What type loads cause the most rivet failure?",
"opts": [
"Shear",
"Bearing",
"Torsion",
"Tension"
]
},
{
"n": 16,
"stem": "Overinflated aircraft tyre may cause damage to the",
"opts": [
"Brake lining",
"Wheel hub",
"Wheel flange",
"Tyres"
]
},
{
"n": 17,
"stem": "A wing which is inclined downwards form root to tip is said to have",
"opts": [
"Wash out",
"Anhedral",
"tapper",
"sweep"
]
},
{
"n": 18,
"stem": "A box contains 20 balls. In how many ways can 8 balls be selected if each ball can be repeated any number of times?",
"opts": [
"20C7",
"20C8",
"27C7",
"27C8"
]
},
{
"n": 19,
"stem": "Which statement is TRUE concerning the depicted logic gate below?",
"opts": [
"Any input being 1 will produce a 0 output",
"All input must be 0 to produce 1 output",
"Any inputs being 1 will produce 1 output",
"All input must be 1 to produce 1 output"
]
},
{
"n": 20,
"stem": "Working drawing may be divided into three classes. They are",
"opts": [
"title drawings, installation drawings, and assembly drawings.",
"detail drawings, orthographic projection drawings, pictorial drawings.",
"title drawings, pictorial drawings, and assembly drawing.",
"detail drawings, assembly drawings, and installation drawings."
]
},
{
"n": 21,
"stem": "The useful load of an aircraft consists of the",
"opts": [
"Crew, usable fuel, oil, and fixed equipment.",
"Crew, usable fuel, passengers, and cargo.",
"Crew, passengers, usable fuel, oil, cargo, and fixed equipment.",
"Crew, passenger, baggage, and fixed equipment."
]
},
{
"n": 22,
"stem": "Which of these characteristics is desirable in turbine engine oil?",
"opts": [
"Low flash point",
"High volatility",
"High flash point",
"Low volatility"
]
},
{
"n": 23,
"stem": "An airplane is flying at standard sea level. The measurement obtained from a Pitot tube mounted on the wing tip reads 2190 lb/ft2. What is the velocity of the airplane?",
"opts": [
"350 ft/s",
"250 ft/s",
"150 ft/s",
"450 ft/s"
]
},
{
"n": 24,
"stem": "Why are the modern aircraft wings fitted with winglets?",
"opts": [
"To increase lift.",
"To increase wing surface area.",
"To eliminate vortices.",
"To decrease drag."
]
},
{
"n": 25,
"stem": "Icing conditions may be encountered in the atmosphere when",
"opts": [
"pressure is high and humidity falls.",
"relative pressure is high and temperature is high.",
"relative humidity is low and temperature rises.",
"relative humidity is high and temperature is low."
]
},
{
"n": 26,
"stem": "The statement, “Pressure plus Kinetic energy is constant”, refers to the",
"opts": [
"Principle of continuity.",
"Magnus effect.",
"Bernoulli’s theorem.",
"Newton’s second law of motion."
]
},
{
"n": 27,
"stem": "A motion consisting of a combined rolling and yawing oscillation in an aircraft is known as",
"opts": [
"Dutch roll",
"Anhedral",
"Sideslip",
"Dihedral"
]
},
{
"n": 28,
"stem": "The stalling speed of an aeroplane is most affected by",
"opts": [
"changes in air density.",
"variations in aeroplane flight altitude.",
"changes in pitch altitude.",
"variations in aeroplane loading."
]
},
{
"n": 29,
"stem": "The working fluid of the Gas Turbine Engine is",
"opts": [
"Air",
"Fuel",
"Hydraulic fluid",
"Pneumatic fluid"
]
},
{
"n": 30,
"stem": "The International Civil Aviation Organisation (ICAO) annex relevant to Aircraft Registration is",
"opts": [
"Annex 1",
"Annex 7",
"Annex 6",
"Annex 8"
]
}
]"""

KEY = {
    1: ("b", "ICAO sets the standards for aircraft accident and incident investigation (Annex 13)."),
    2: ("b", "Lift comes from higher pressure below the aerofoil and lower pressure above it."),
    3: ("c", "pico = 10⁻¹²."), 4: ("b", "The vena contracta is the section of minimum area (and maximum velocity) in a jet."),
    5: ("d", "A pressure transducer converts pressure into an electrical signal."), 6: ("a", "Failure under repeated (cyclic) loading is fatigue."),
    7: ("b", "Reverse bias widens the depletion layer; only a tiny leakage current flows."),
    8: ("b", "An aircraft is supported in the atmosphere by the reactions of the air: aeroplanes, helicopters, airships and gliders."),
    9: ("c", "ICAO definition: overhaul, repair, inspection, replacement, modification or defect rectification, alone or in combination."),
    11: ("a", "Ni-Cd batteries are preferably charged at constant current; constant-voltage charging risks thermal runaway."),
    13: ("c", "Skin friction drag is a form of parasite drag."), 14: ("b", "54 = 32 + 16 + 4 + 2 = 110110₂."),
    15: ("a", "Rivets are designed to carry shear; most rivet failures are shear failures."), 17: ("b", "A wing sloping down from root to tip has anhedral."),
    18: ("d", "Selection with repetition: C(n + r − 1, r) = C(27, 8)."), 19: ("c", "The figure is an OR gate: any input at 1 gives an output of 1."),
    20: ("d", "Working drawings: detail, assembly and installation drawings."), 21: ("b", "Useful load = crew, usable fuel, passengers and cargo."),
    23: ("b", "p₀ − p = 2190 − 2116 = 74 lb/ft² = ½(0.002377)V² → V ≈ 249 ft/s ≈ 250 ft/s."),
    24: ("d", "Winglets weaken the wing-tip vortices and so reduce induced drag (they do not eliminate the vortices)."),
    25: ("d", "Icing needs visible moisture/high humidity and temperatures at or below freezing."),
    26: ("c", "Bernoulli: static pressure plus dynamic pressure (kinetic energy) is constant along a streamline."),
    27: ("a", "Dutch roll is a coupled rolling and yawing oscillation."), 28: ("d", "Stall speed varies with the square root of weight (load factor); IAS stall speed hardly changes with altitude."),
    29: ("a", "Air is the working fluid of a gas turbine engine."), 30: ("b", "ICAO Annex 7: Aircraft Nationality and Registration Marks."),
}
FIX = {
    3: {"stem": "The prefix pico is used for", "opts": ["10⁻⁶", "10⁻⁹", "10⁻¹²", "10⁻¹⁵"]},
    5: {"stem": "The device that converts pressure into an electrical output is"},
    9: {"stem": "With regard to aircraft maintenance, what does the term MAINTENANCE mean?"},
    13: {"stem": "The resistance, or skin friction, due to the viscosity of the air as it passes along the surface of a wing is a type of"},
    17: {"stem": "A wing which is inclined downwards from root to tip is said to have", "opts": ["Washout", "Anhedral", "Taper", "Sweep"]},
    18: {"opts": ["²⁰C₇", "²⁰C₈", "²⁷C₇", "²⁷C₈"]},
    19: {"image": "/papers/me/tech3-aero-2021-or-gate.png"},
    23: {"stem": "An airplane is flying at standard sea level. The measurement obtained from a Pitot tube mounted on the wing tip reads 2190 lb/ft². What is the velocity of the airplane?"},
    28: {"opts": ["changes in air density.", "variations in aeroplane flight altitude.", "changes in pitch attitude.", "variations in aeroplane loading."]},
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "Which fuel is normally used in piston-engine light aircraft?", ["Jet A-1", "Avgas 100LL", "Jet B", "Diesel"], "b", "Spark-ignition piston aero engines use aviation gasoline (Avgas 100LL); turbine engines use kerosene (Jet A-1)."),
    new_mcq(2, T, "Running an aircraft tyre under-inflated mainly causes", ["rapid wear at the centre of the tread", "rapid wear of the shoulders and overheating of the sidewalls", "reduced brake wear", "lower rolling resistance"], "b", "An under-inflated tyre flexes too much: shoulder wear, heat build-up and sidewall damage."),
    new_mcq(3, T, "Synthetic oils are used in gas turbine engines mainly because they", ["are cheaper than mineral oils", "keep a stable viscosity and resist breakdown over a wide temperature range", "can be mixed freely with any mineral oil", "have a low flash point"], "b", "Synthetic turbine oils stay stable at high temperature and flow at low temperature."),
    saq(1, T, """Answer the following questions on safety and aerofoils:
a) What are the four components of a Safety Management System? (1 mark)
b) What is meant by the centre of pressure of an aerofoil? (1 mark)
c) What is aspect ratio and what is its significance? (3 marks)""",
        [("a) Safety policy and objectives; safety risk management; safety assurance; safety promotion", 1),
         ("b) Point on the chord through which the resultant aerodynamic force acts (moment about it is zero)", 1),
         ("c) AR = b²/S (span/mean chord)", 1), ("c) High AR lowers induced drag (CDi = CL²/πeAR), better L/D, range and glide", 1),
         ("c) Trade-offs: higher wing weight/bending, lower roll rate; low AR for manoeuvrability/high speed", 1)],
        """a) ICAO's four components of an SMS: (1) safety policy and objectives; (2) safety risk management (hazard identification and risk assessment/mitigation); (3) safety assurance (performance monitoring, management of change, continuous improvement); (4) safety promotion (training and safety communication).
b) The centre of pressure is the point on the chord line through which the resultant aerodynamic force (lift and drag) acts, so the pitching moment about it is zero. It moves forward as the angle of attack increases (on a cambered aerofoil).
c) Aspect ratio is the ratio of the wing span to the mean chord, AR = b/c = b²/S. Significance: induced drag is CDi = CL²/(πeAR), so a high aspect ratio (gliders, airliners) gives lower induced drag, a better lift-to-drag ratio, longer range and better glide. But long thin wings are heavier, have larger bending moments and roll more slowly, so fighters and high-speed aircraft use low aspect ratios."""),
    saq(2, T, """Answer the following questions on flight:
a) Explain stall and what are the factors affecting stall? (2 marks)
b) What are the six degrees of freedom of an aeroplane? (1 mark)
c) What is the meaning of (i) subsonic and (ii) supersonic speeds? (2 marks)""",
        [("a) Stall: above the critical angle of attack the flow separates from the upper surface, lift drops sharply", 1),
         ("a) Factors: angle of attack, weight/load factor, configuration (flaps), CG, ice/contamination, density, power", 1),
         ("b) Three translations (forward, sideways, vertical) and three rotations (roll, pitch, yaw)", 1),
         ("c) (i) Subsonic: speed below the speed of sound, M < 1 (everywhere in the flow, about M < 0.8)", 1),
         ("c) (ii) Supersonic: speed above the speed of sound, M > 1 (shock waves form)", 1)],
        """a) A stall happens when the wing exceeds its critical (stalling) angle of attack, about 15-18°: the airflow separates from the upper surface, lift falls sharply and drag rises. Factors: angle of attack (the direct cause), weight and load factor (turns, pull-ups raise the stall speed), flap/slat configuration, centre of gravity position, ice, frost or dirt on the wing, air density/altitude (true airspeed), power and slipstream, and wing design (twist, sweep).
b) Three translations along the longitudinal, lateral and vertical axes (surge, sway, heave) and three rotations about them: roll, pitch and yaw.
c) (i) Subsonic: flight speed below the local speed of sound, Mach number less than 1 (in practice below about M 0.8, with no shock waves anywhere in the flow). (ii) Supersonic: flight speed greater than the speed of sound, M > 1 (up to about 5), where shock waves and expansion waves form."""),
    saq(3, T, """Answer the following questions on airworthiness and propellers:
a) What is meant by airworthiness of an aircraft? What makes an aircraft airworthy? Who is responsible for aircraft airworthiness? (3 marks)
b) Why is the tip speed an important factor in propeller design? (2 marks)""",
        [("a) Airworthiness: aircraft fit for safe flight", 1), ("a) Airworthy: conforms to its type design (TC) and is in a condition for safe operation", 1),
         ("a) Responsibility: owner/operator (and its CAMO/AMO, certifying engineers); the authority oversees", 1),
         ("b) Tip speed (rotational + forward) is highest at the tip; near sonic speed shock waves form", 1),
         ("b) Loss of efficiency, high noise and vibration: limits diameter and RPM (tip Mach kept below about 0.85)", 1)],
        """a) Airworthiness is the state of an aircraft being fit for safe flight. An aircraft is airworthy when (1) it conforms to its approved type design (type certificate, approved modifications and repairs, ADs complied with) and (2) it is in a condition for safe operation (maintained, inspected and certified, defects rectified). The owner/operator is responsible for the continuing airworthiness of its aircraft (through its continuing airworthiness management and approved maintenance organisation, with licensed engineers certifying release to service); the pilot-in-command checks it before flight, and the civil aviation authority issues the certificate of airworthiness and oversees compliance.
b) The blade tip moves fastest - its helical speed combines rotation and forward speed. If it approaches the speed of sound, shock waves form at the tips, causing a large loss of thrust and efficiency, high noise and vibration and blade stresses. So the designer limits the tip Mach number (about 0.85), which sets the maximum diameter and RPM and may need a reduction gearbox or more, shorter blades."""),
    saq(4, T, """Answer the following questions on forces, engines and high-speed flow:
a) What are the four forces acting on an aircraft in straight, level and unaccelerated flight? Briefly explain each of them. (3 marks)
b) Why is a turbine combustion chamber supplied with air very much in excess of what is needed to burn the fuel? (1 mark)
c) On what part of a wing does a shock wave first form? (1 mark)""",
        [("a) Lift (up, from the wing, = weight) and weight (down, through CG)", 1.5), ("a) Thrust (forward, from engine/propeller, = drag) and drag (rearward, resists motion)", 1.5),
         ("b) Only about a quarter of the air burns the fuel; the rest cools the liner and dilutes the gases to a temperature the turbine can stand", 1),
         ("c) On the upper surface, near the point of maximum thickness/curvature where the local flow first reaches Mach 1", 1)],
        """a) Lift acts upward, perpendicular to the relative airflow, produced mainly by the wing; in level flight lift = weight. Weight acts vertically downward through the centre of gravity (mass × g). Thrust acts forward, produced by the engine or propeller. Drag acts rearward, parallel to the relative airflow, resisting motion (parasite + induced drag); in unaccelerated flight thrust = drag.
b) Only about 20-30% of the air (primary air) is used to burn the fuel near stoichiometric ratio. The large excess (secondary and dilution air) cools the combustion liner and mixes with the hot gases to bring their temperature down to a level the turbine blades and nozzle guide vanes can withstand.
c) On the upper surface of the wing, near the point of maximum thickness (maximum local velocity), once the free-stream Mach number exceeds the critical Mach number."""),
]
C1 = """CASE I
Complacency and non-adherence to the binding regulations could have a devastating impact in any organisation if not treated from the very outset. In the aviation industry there can be no room for complacency when the safety of the passengers is at stake. It is critical for the Civil Aviation Authority safety officer to use sound knowledge and judgement to prevent such non-compliance and so avoid any mishap.
In relation to the above, an incident occurred with ABC Airline. On 13 March 2015, an Airworthiness Directive (AD) was issued for the Airbus A320 fleet, mandating a special inspection of the flight controls. The due date for the AD was on or before 30 December 2015.
ABC Airline has five A320s in its fleet. The airline did not carry out the AD as mandated and continued to operate beyond the deadline."""
C2 = """CASE II
The Covid-19 pandemic has tremendously impacted the global economy, especially the aviation and tourism industries. As most of the country's economy relies upon tourism, the only way possible to open tourism is by resuming commercial air transportation. However, to do so, the aircraft owner has to make its aircraft airworthy, as most of the airline's fleet was in parking and storage mode due to the Covid-19 pandemic.
With the lack of capable aircraft maintenance organisations in the country, the airline is facing challenges to accomplish the aircraft maintenance checks on time. The option of outsourcing the maintenance checks to foreign aircraft maintenance organisations seems even more daunting due to the financial cost and Covid-19 restrictions.
Write a proposal to tackle and mitigate the above problems. Your proposal should include the following, besides others:"""
Q += case("aero2021", 1, T, C1, [
    ("Question 1: What is an Airworthiness Directive and who issues such directives? Why is it crucial to comply?", 10,
     [("Definition: legally enforceable rule/notice to correct an unsafe condition in an aircraft, engine, propeller or appliance - inspection, repair, modification, limits, compliance time", 4),
      ("Issued by the state of design authority (e.g. EASA for Airbus, FAA) and adopted/issued by the state of registry's CAA", 3),
      ("Compliance is mandatory: aircraft not airworthy otherwise; prevents accidents from a known unsafe condition; legal requirement for the C of A", 3)],
     """An Airworthiness Directive is a legally enforceable notice issued when an unsafe condition is found in an aircraft, engine, propeller or appliance type and is likely to exist in others of the same design. It states the affected models/serial numbers, the action required (inspection, repair, modification, part replacement or operating limitation) and the compliance time (by date, flight hours or cycles; one-time or repetitive).
It is issued by the airworthiness authority of the state of design - for the Airbus A320 that is EASA (the FAA issues them for US designs) - and the civil aviation authority of the state of registry (here the CAA) adopts it or issues its own, making it binding on operators of its registered aircraft.
Compliance is crucial because an AD addresses a known unsafe condition; an aircraft with an overdue AD does not conform to its type design and is not airworthy, so its certificate of airworthiness is effectively invalid and flights are illegal and uninsured. Here the AD concerns the flight controls: a missed defect could lead to loss of control and a catastrophic accident."""),
    ("Question 2: What would be the consequences associated with such non-compliance? How can such non-compliances be mitigated in future?", 10,
     [("Consequences: unsafe aircraft, risk of flight-control failure/accident; aircraft unairworthy, illegal flights, insurance void", 3),
      ("Regulatory action: grounding, suspension/revocation of AOC or approvals, penalties; reputational and financial loss", 2),
      ("Mitigation: AD tracking system (software), CAMO planning, independent quality audits, CAA oversight/surveillance", 3),
      ("Mitigation: training, just/safety culture and reporting, management accountability, SMS hazard review", 2)],
     """Consequences: the five A320s flew with an unaddressed unsafe condition in the flight controls, risking jammed or failed controls and loss of the aircraft and lives. Legally the aircraft were not airworthy after 30 December 2015: every flight broke the regulations and the insurance could be void. The CAA would ground the fleet until the AD is done, and could fine the airline, suspend or revoke its Air Operator Certificate and maintenance approvals, and act against the accountable manager and certifying staff. The airline faces flight cancellations, cost, loss of reputation and passenger trust, and possible foreign restrictions.
Mitigation: a reliable AD tracking system (maintenance information software) linked to the continuing airworthiness management organisation, with alerts well before due dates; regular review of new ADs by planning and engineering; independent quality audits; CAA surveillance and audits of AD status; training of planning and engineering staff; clear accountability of the accountable manager and post holders; an SMS and just culture that encourage reporting of overdue tasks; and a rule that no aircraft is released with an overdue AD."""),
    ("Question 3: List down the probable causes of the non-compliance.", 10,
     [("Organisational: weak continuing airworthiness management/ AD tracking, no planning system", 3),
      ("Commercial pressure: schedule, aircraft not available, cost, parts/tools/manpower shortage", 3),
      ("Human factors: complacency, lack of knowledge/training, communication failure, ADs not received or misread", 2),
      ("Oversight: weak quality system and CAA surveillance, poor safety culture/ management commitment", 2)],
     """Probable causes: (1) no effective AD tracking or maintenance planning system - the AD was not recorded or its due date was missed; (2) the AD was not received or not distributed to engineering (poor document control); (3) misinterpretation of applicability or compliance time; (4) commercial and schedule pressure - aircraft could not be taken out of service, so the work was deferred; (5) lack of spare parts, tools, data or qualified manpower to do the inspection; (6) cost-cutting; (7) complacency and normalisation of deviance ("nothing has happened so far"); (8) lack of training and competence of planning and quality staff; (9) poor communication and handover between departments or with the contracted maintenance organisation; (10) weak internal quality audits and inadequate regulatory oversight; (11) poor safety culture and lack of management commitment."""),
    ("Question 4: What are the primary and secondary flight controls? Briefly describe the function of each flight control.", 10,
     [("Primary: ailerons - roll about the longitudinal axis", 2), ("Primary: elevator (or stabilator) - pitch about the lateral axis", 2), ("Primary: rudder - yaw about the vertical axis", 2),
      ("Secondary: flaps and slats - more lift/lower stall speed for take-off and landing", 2), ("Secondary: spoilers/speed brakes (lift dumping, roll assistance) and trim (tabs/ trimmable stabiliser) relieve control forces", 2)],
     """Primary flight controls give control of the aircraft about its three axes: ailerons (outer trailing edge of the wings, moving differentially) control roll about the longitudinal axis; the elevator (on the horizontal tail) controls pitch about the lateral axis; the rudder (on the fin) controls yaw about the vertical axis and is used for coordinated turns and engine-out.
Secondary flight controls change the wing's characteristics or relieve control forces: trailing-edge flaps and leading-edge slats increase camber/lift so the aircraft can fly slower for take-off and landing; spoilers and speed brakes reduce lift and increase drag for descent and lift dumping after landing, and help the ailerons in roll (on the A320 roll spoilers); trim tabs and the trimmable horizontal stabiliser remove steady control forces so the aircraft holds its attitude."""),
    ("Question 5: Explain the following error models: (i) the PEAR model [5 marks]; (ii) James Reason's 'Swiss cheese' model [5 marks].", 10,
     [("(i) PEAR: People (physical, physiological, psychological, psychosocial)", 2), ("(i) Environment (physical and organisational), Actions (tasks, procedures), Resources (tools, data, manpower)", 3),
      ("(ii) Layers of defence (organisation, supervision, preconditions, unsafe acts) each have holes", 2), ("(ii) Active failures and latent conditions; accident when holes line up; fix the system, not only the person", 3)],
     """(i) PEAR is a human-factors model used in aviation maintenance (FAA). P - People who do the work: their physical size and strength, physiological state (fatigue, health), psychological factors (workload, stress) and psychosocial relations. E - Environment: the physical environment (weather, light, noise, hangar or ramp) and the organisational environment (culture, supervision, communication, pressure). A - Actions: the tasks people perform, the steps, procedures, information and skills needed (job task analysis). R - Resources needed to do the job safely: tools, equipment, spare parts, technical data, manpower, training and time. Matching the four elements reduces maintenance errors.
(ii) Reason's Swiss cheese model shows an organisation's defences as slices of cheese - organisational influences, unsafe supervision, preconditions for unsafe acts, and unsafe acts. Each slice has holes: active failures (errors and violations by front-line staff, short-lived) and latent conditions (poor decisions, procedures, training, resources, hidden for a long time). An accident happens only when the holes in all layers line up, letting a hazard pass through all defences. In this case the missed AD shows latent conditions (weak tracking, pressure, oversight). Prevention means finding and closing the holes in the system, not just blaming the last person."""),
])
Q += case("aero2021", 2, T, C2, [
    ("Question 1: What is aircraft maintenance? Define the types of aircraft maintenance.", 5,
     [("Definition: tasks to keep/restore an aircraft to an airworthy condition - overhaul, repair, inspection, replacement, modification, defect rectification", 2),
      ("Types: scheduled/preventive (line checks, A/C checks, hard time), unscheduled/corrective, on-condition and condition-monitoring (predictive)", 3)],
     """Aircraft maintenance is the performance of tasks needed to ensure the continuing airworthiness of an aircraft or component: any one or combination of overhaul, repair, inspection, replacement, modification or defect rectification.
Types: (1) scheduled (preventive) maintenance done at set intervals - daily/pre-flight and transit line checks, A-checks and heavy C/D checks, hard-time component replacement; (2) unscheduled (corrective) maintenance to rectify defects found in service or after events such as bird strikes or hard landings; (3) on-condition maintenance - parts inspected and replaced only when they fail a standard; (4) condition monitoring/predictive maintenance using trend data. Maintenance can also be split into line maintenance and base (hangar) maintenance."""),
    ("Question 2: What is an aircraft maintenance organisation? What are the requirements for an aircraft maintenance organisation?", 5,
     [("AMO: organisation approved by the authority to perform maintenance and certify release to service", 2),
      ("Requirements: approved exposition (MOE), accountable manager/post holders, licensed certifying staff, facilities, tools, data, quality system, records, SMS", 3)],
     """An aircraft maintenance organisation (AMO) is an organisation approved by the civil aviation authority (for example under Part-145 type rules) to perform maintenance on aircraft or components within its approved scope and to issue certificates of release to service.
Requirements: a maintenance organisation exposition describing its procedures and scope; an accountable manager and nominated post holders; sufficient qualified and licensed certifying staff with type and recurrent training; suitable hangars, workshops and stores; calibrated tools and equipment; current approved maintenance data; control of parts and materials; an independent quality system and a safety management system; occurrence reporting; and proper maintenance records."""),
    ("Question 3: Give recommendations on how to resume normal commercial operations amidst the Covid-19 pandemic in the interest of restoring the country's tourism and economy.", 10,
     [("Return the stored fleet to service per manufacturer's de-storage programme, test flights, crew recency/ refresher training", 3),
      ("Health measures: follow WHO/ICAO CART guidance and national protocols - testing/vaccination, masks, cleaning, HEPA, distancing, contact tracing, quarantine rules", 3),
      ("Phased restart of routes (travel bubbles, essential/charter flights), demand and financial plans, government support", 2),
      ("Coordinate with CAA, health and tourism authorities, airports; communicate to passengers to rebuild confidence", 2)],
     """1. Make the fleet airworthy first: follow the manufacturer's return-to-service procedures for stored aircraft, complete overdue checks, ADs and component replacements, and fly check flights where required.
2. Prepare the people: refresher and recency training for pilots (simulator), engineers and cabin crew; health checks and vaccination of staff.
3. Health and safety measures following ICAO's Council Aviation Recovery Task Force (CART) guidance, WHO advice and national protocols: pre-travel testing or vaccination certificates, masks, temperature screening, contactless check-in, cleaning and disinfection of aircraft, HEPA filtration, managed boarding and passenger locator forms for contact tracing.
4. Phased restart: start with essential, repatriation and cargo flights, then travel bubbles with low-risk countries, adding routes as demand returns; flexible tickets to build confidence.
5. Coordination: joint planning with the civil aviation authority, health ministry, tourism council, airports and immigration, and use of any regulatory relief (exemptions, extensions) approved by the CAA without reducing safety.
6. Finance: seek government support (loans, fee relief), cut costs and use cargo to earn revenue; clear communication to passengers and tour operators."""),
    ("Question 4: How shall the airline operator ensure the continued airworthiness of the grounded fleet during the Covid-19 pandemic?", 5,
     [("Follow manufacturer's parking/storage programme: preservation tasks (covers, engines, tyre rotation, fuel/hydraulic, desiccant), periodic checks", 3),
      ("Track calendar-limited items, ADs, component lives and certificates; records; de-storage (return-to-service) programme approved with CAA", 2)],
     """Put each aircraft into an approved parking or storage programme from the manufacturer (Airbus/ATR maintenance planning data): fit covers and blanks on engines, probes and openings; preserve engines and fuel systems; move or rotate the aircraft to avoid tyre flat spots; keep batteries and hydraulic/fuel systems serviced; use desiccant and check for corrosion, birds, insects and water; run periodic (weekly/fortnightly) checks and system operations. Keep tracking calendar-limited tasks, ADs, life-limited parts and certificate validity, and keep records. Before flight, complete the manufacturer's return-to-service programme and any checks agreed with the CAA."""),
    ("Question 5: What would be the consequences if the airline resumed commercial operations immediately in the interest of restoring the company's business?", 10,
     [("Safety: aircraft not properly de-stored (blocked pitot/static, fuel contamination, corrosion, overdue checks) - incidents/accidents", 3),
      ("Crew/engineers out of recency, skills fade, fatigue - human error", 2),
      ("Health: spread of Covid-19 among passengers and crew, quarantine, loss of trust", 2),
      ("Regulatory, financial and reputational: groundings, penalties, low demand/losses, damage to tourism", 3)],
     """Safety risks: aircraft hurried back without full de-storage may have blocked pitot/static ports (insect nests), contaminated fuel, corroded parts, flat-spotted tyres, dead batteries, overdue inspections and ADs - leading to unreliable airspeed, engine problems and accidents; several real incidents after the 2020 storage period were of this kind. Human factors: pilots and engineers who have not flown or worked for months lose recency and skills, increasing errors.
Health risks: without proper measures the virus can spread among passengers and crew, leading to outbreaks, crew quarantine, cancelled flights and loss of public trust.
Regulatory and business: the CAA may ground aircraft and fine or suspend the airline; low demand and travel restrictions can mean flights run at a loss; any accident or outbreak would damage the airline's and the country's reputation and set back tourism further."""),
    ("Question 6: How could the company's aircraft maintenance facilities be improved to avoid such circumstances in the future?", 10,
     [("Build in-country capability: hangar, workshops, tools/equipment, stores, own AMO approval for line and base checks", 4),
      ("People: train and license engineers (type ratings), succession planning, partnerships/MoUs with OEMs and foreign MROs, remote technical support", 3),
      ("Systems: maintenance planning software, spares pooling, contingency/ business continuity plans, regional cooperation", 3)],
     """1. Invest in local capability: a hangar and workshops large enough for heavy (C-) checks, with calibrated tools, ground support equipment and stores, so the airline's own approved maintenance organisation can do line and base maintenance in the country.
2. People: train and license more engineers on each aircraft type, including type ratings and specialists (NDT, avionics, composites); plan succession; partner with manufacturers and foreign MROs for training and on-site support; use remote technical assistance (video links) when experts cannot travel.
3. Approvals and systems: obtain wider approvals for the AMO, use maintenance planning and records software, and pool spares or sign power-by-the-hour agreements.
4. Resilience: a business continuity plan for pandemics and other crises, stock of critical spares, and cooperation with other airlines and regional MROs."""),
    ("Question 7: How could the civil aviation authority/government facilitate airline operators to tackle such issues?", 5,
     [("CAA: timely guidance, risk-based exemptions/extensions (licences, checks) with safety cases, remote/ alternative oversight, approve foreign/ in-country maintenance quickly", 3),
      ("Government: financial relief (loans, fee waivers), travel and quarantine arrangements for engineers, support for training and maintenance facilities", 2)],
     """The CAA can issue clear guidance on storage and return to service, grant time-limited, risk-assessed exemptions or extensions (licence validity, recurrent training, some maintenance intervals) with safety cases, accept remote audits and approvals, quickly approve foreign AMOs or visiting engineers, and support the airline in expanding its own maintenance approval. The government can give financial relief (soft loans, waived airport and navigation fees), arrange special travel and quarantine permission for foreign engineers and spare parts, invest in training and a national maintenance facility, and coordinate health protocols so flights can resume safely."""),
])
PATTERN = STANDARD
