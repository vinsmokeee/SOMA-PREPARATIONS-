"""ME Technical Paper III (Subject Specialisation Paper), Aeronautical Engineering, BCSE 2020 - real paper (PDF sent by the founder,
named without a year; exam held 27 February 2021). Same Section A layout and marks as the 2025 paper (the latest): Part I 30 MCQ,
Part II 4 short answers x 5, Section B Case I or Case II (50).
Repeats (recorded as 2020 appearances, not loaded and not padded): MCQ 11 (design aspect ratio is a compromise between
aerodynamics and structure = 2024 MCQ), MCQ 26 (thermodynamic cycle of the gas turbine/ jet engine = 2025 MCQ); short answer 3 a
(the four forces acting on an aeroplane in flight = 2021 short answer 4 a). Part I therefore loads 28 MCQs.
Replaced by new MCQs (marked new): 3 (which drag is "easiest to reduce" in design - form, skin friction and interference drag can
all be argued; key not confirmable) -> N1; 4 (marking materials on hot-section parts - premature failure, carburisation and
intergranular attack are all named consequences, "all of the above" not confirmable) -> N2; 9 (what control surfaces do NOT do -
options c and d differ only by "altitude"/"airspeed", no single defensible answer) -> N3; 12 (not part of the airframe - fuselage,
wings, tail and landing gear are all airframe parts: no right option) -> N4; 28 (why both electrical and hydraulic systems -
"fail safe" and "force vs speed" both arguable) -> N5.
Re-layout: short answer 3 loses part a (repeat): the paper's parts b and c are lettered a and b, and the new a (printed b) is
re-marked 2 -> 3 so the question still carries 5 marks. Case I was printed
as one 50-mark proposal with seven bullet points: split into five 10-mark questions following the bullets (definition and
importance; maintenance of the aircraft types registered in Bhutan; regulatory compliance; engineers to employ; advantages,
disadvantages and challenges). Case II kept as printed (20 + 10 + 20 = 50).
Fixed typos: MCQ 7 "not allowed exceeding" -> "not allowed to exceed", MCQ 13 "thermodynamics" -> "thermodynamic", MCQ 15 "storing
in it" -> "storing it", MCQ 16 and 22 powers retyped (10⁻¹⁵, ft³), MCQ 19 "the Title Blocks is" -> "the title block is", MCQ 29
combinations retyped; short answer 2 "Boyles's" -> "Boyle's".
Figures (cropped from the paper): MCQ 17 two switches in series with a lamp (public/papers/me/tech3-aero-2020-switches.png);
MCQ 18 two AND gates feeding an OR gate (tech3-aero-2020-logic.png); MCQ 25 push-button circuit breaker symbol
(tech3-aero-2020-symbol.png). Labels read clearly (Input A, Input B; A, B, C, D, gates 1-3, X).
Similar topics kept as their own questions: MCQ 1 (what ICAO stands for; 2021 MCQ 1 asks which organisation sets accident
investigation protocols, with the same options), MCQ 14 (binary of 24; 2021 MCQ 14 binary of 54), Case I Q1/Q3 (MRO and
regulatory compliance; 2021 Case II Q2 asks what an aircraft maintenance organisation is and its requirements).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1"
GROUP_TAG = "aero2020"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "aeronautical-engineering"
ADDS_TO_PAPER = True  # 2025 is the latest Aeronautical Engineering paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Aeronautical Engineering"

MCQ = r"""[
{
"n": 1,
"stem": "International organisation ‘ICAO’ is an abbreviation of",
"opts": [
"International Court of Atomic Operation",
"International Civil Aviation Organisation",
"Intergovernmental Court of Atomic Operation",
"International Court of Aviation Operation"
]
},
{
"n": 2,
"stem": "The aircraft lift depends on",
"opts": [
"Angle of attack",
"Wing shape and profile",
"Air density",
"All of the above"
]
},
{
"n": 3,
"stem": "Which type of drag is the easiest to reduce when designing the aircraft?",
"opts": [
"Form drag",
"Induced drag",
"Skin friction drag",
"Interference drag"
]
},
{
"n": 4,
"stem": "It is extremely important not to use any material that would leave a deposit of lead, copper, zinc, or similar material on any hot section part of gas turbine while marking as it will cause",
"opts": [
"Premature failure",
"Carburization",
"Intergranular attack",
"All of the above"
]
},
{
"n": 5,
"stem": "As aspect ratio ‘AR’ is increased, induced drag is decreased. Hence, subsonic airplanes designed to minimize induced drag have ____________ aspect ratio ‘AR’.",
"opts": [
"low",
"very low",
"high",
"very high"
]
},
{
"n": 6,
"stem": "The ratio of lift to drag is",
"opts": [
"a direct measure of the aerodynamic efficiency of a given airplane.",
"one of the driving aspects that dictate the configuration of the landing gears.",
"a major indicator of thrust available from the power of an airplane.",
"a direct measure of the stability of a given airplane."
]
},
{
"n": 7,
"stem": "The gas temperature in the _________________ is not allowed exceeding the allowable structural temperature limits of the turbine.",
"opts": [
"air inlet",
"compressor section",
"afterburner",
"combustion chamber"
]
},
{
"n": 8,
"stem": "The wings of an airplane are designed to provide",
"opts": [
"Thrust",
"Lift",
"Drag",
"Gravity"
]
},
{
"n": 9,
"stem": "The function of conventional control surfaces (elevators, ailerons and rudder) on an airplane is not",
"opts": [
"to change the airplane from one equilibrium position to another.",
"to produce non-equilibrium accelerated motion such as maneuvers.",
"to control the altitude and flight path (heading).",
"to control the airspeed and flight path (heading)."
]
},
{
"n": 10,
"stem": "Rotational motions about the x, y and z-axis are called _______________ respectively.",
"opts": [
"pitch, roll and yaw",
"roll, pitch and yaw",
"yaw, pitch and roll",
"pitch, yaw and roll"
]
},
{
"n": 11,
"stem": "The design aspect ratio for a conventional airplane is a compromise between",
"opts": [
"materials and structural.",
"thrust and lift.",
"aerodynamics and structure.",
"weight and lift."
]
},
{
"n": 12,
"stem": "Which of the following is not a part of the airframe?",
"opts": [
"Fuselage",
"Wing",
"Stabilizing tail",
"Landing gear"
]
},
{
"n": 13,
"stem": "If the fluid is incompressible, do thermodynamics properties play an important role in its behaviour at varying temperature and pressure?",
"opts": [
"Yes",
"No",
"Depends on the fluid",
"None of the above"
]
},
{
"n": 14,
"stem": "Which of the following Binary numbers is equivalent to decimal number 24?",
"opts": [
"11000",
"11011",
"11001",
"11111"
]
},
{
"n": 15,
"stem": "An element which consumes energy instead of storing in it is",
"opts": [
"Conductor",
"Inductor",
"Capacitor",
"Resistor"
]
},
{
"n": 16,
"stem": "An engineering notation of 10-15 is called",
"opts": [
"Pico",
"Giga",
"Femto",
"Atto"
]
},
{
"n": 17,
"stem": "The figure given below is the simple equivalent circuit representation of",
"opts": [
"AND gate",
"OR gate",
"NOT gate",
"NOR gate"
]
},
{
"n": 18,
"stem": "If the inputs to the circuits shown below are; A = 1, B = 1, C = 0 and D = 1, what will the output X be?",
"opts": [
"0",
"1",
"2",
"3"
]
},
{
"n": 19,
"stem": "In engineering drawing, the Title Blocks is usually placed in the",
"opts": [
"upper left-hand side.",
"lower left-hand side.",
"upper right-hand side.",
"lower right-hand side."
]
},
{
"n": 20,
"stem": "In orthographic projection drawing, the possible views of an object are",
"opts": [
"4",
"6",
"8",
"10"
]
},
{
"n": 21,
"stem": "The retractable main landing gear on an airplane is a good example of a",
"opts": [
"First class lever",
"Second class lever",
"Third class lever",
"None of the above."
]
},
{
"n": 22,
"stem": "10 ft3 of nitrogen is under a pressure of 500 psi absolute. If the volume is reduced to 5 ft 3, what will the new pressure be?",
"opts": [
"1000 psi absolute",
"2000 psi absolute",
"3000 psi absolute",
"4000 psi absolute"
]
},
{
"n": 23,
"stem": "An airship is able to float in the atmosphere and a seaplane is able to float on water because",
"opts": [
"gravitational force exerted on the body is less.",
"buoyant force is less than weight.",
"buoyant force is more than weight.",
"weight is more than buoyant force."
]
},
{
"n": 24,
"stem": "Dihedral design of the airplane wings improves",
"opts": [
"Longitudinal stability",
"Lateral stability",
"Directional stability",
"Static stability"
]
},
{
"n": 25,
"stem": "Identify the schematic symbol given below.",
"opts": [
"Fuse",
"Rheostat",
"Circuit breaker",
"Potentiometer"
]
},
{
"n": 26,
"stem": "The thermodynamics cycle on which the gas turbine works is",
"opts": [
"Otto cycle",
"Diesel cycle",
"Carnot cycle",
"Brayton cycle"
]
},
{
"n": 27,
"stem": "How is the fly-by-wire system implemented in an aircraft?",
"opts": [
"By using control rods and linkages connecting stick to control surfaces.",
"By using high power radio transmitters and receivers.",
"By using computers and actuators to control surfaces.",
"Artificial intelligence."
]
},
{
"n": 28,
"stem": "Why are both electrical and hydraulic systems used in the same aircraft?",
"opts": [
"For quick deflections.",
"As a fail safe.",
"To generate more force.",
"Hydraulics for more force and electric for quick deflections."
]
},
{
"n": 29,
"stem": "How many ways can we select 6 people out of 10, of which a particular person is not included?",
"opts": [
"9C5",
"10C5",
"9C6",
"10C6"
]
},
{
"n": 30,
"stem": "How many Primary Flight Displays are present in a typical civil aircraft cockpit?",
"opts": [
"1",
"2",
"3",
"4"
]
}
]"""

KEY = {
    1: ("b", "ICAO = International Civil Aviation Organization, the UN agency for international civil aviation (Chicago Convention, 1944)."),
    2: ("d", "L = ½ρV²SC_L: lift depends on air density, speed, wing area and C_L, which depends on angle of attack and the wing's shape and profile."),
    5: ("c", "C_Di = C_L²/(πeAR): a high aspect ratio gives low induced drag, so subsonic aircraft designed for low induced drag use a high AR."),
    6: ("a", "L/D is the direct measure of the aerodynamic efficiency of an aircraft (it sets range and glide ratio)."),
    7: ("d", "Dilution air keeps the gas leaving the combustion chamber below the temperature the turbine nozzle guide vanes and blades can withstand."),
    8: ("b", "Wings are designed to produce lift."),
    10: ("b", "Body axes: rotation about the longitudinal x-axis is roll, about the lateral y-axis pitch, about the vertical z-axis yaw."),
    13: ("b", "In incompressible flow density is constant, so the flow is found from continuity and momentum alone; thermodynamic properties play no important role."),
    14: ("a", "24 = 16 + 8 = 11000₂."),
    15: ("d", "A resistor dissipates (consumes) energy as heat; inductors and capacitors store energy."),
    16: ("c", "femto = 10⁻¹⁵ (pico 10⁻¹², atto 10⁻¹⁸)."),
    17: ("a", "Two switches in series: the lamp lights only when A AND B are both closed - an AND gate."),
    18: ("b", "Gate 1: 1 AND 1 = 1; gate 2: 0 AND 1 = 0; gate 3: 1 OR 0 = 1."),
    19: ("d", "The title block is normally placed in the lower right-hand corner of the drawing sheet."),
    20: ("b", "An object has six principal orthographic views: front, top, right side, left side, bottom and rear."),
    21: ("c", "The retraction actuator acts between the pivot (fulcrum) and the wheel (load), so the gear is a third-class lever (FAA AMT handbook example)."),
    22: ("a", "Boyle's law at constant temperature: P₁V₁ = P₂V₂ → 500 × 10 = P₂ × 5 → P₂ = 1000 psi absolute."),
    23: ("c", "A body floats when the buoyant force (weight of air or water displaced) is at least equal to its weight; to rise it must be greater."),
    24: ("b", "Dihedral gives a restoring rolling moment in a sideslip: it improves lateral (roll) stability."),
    25: ("c", "The arc between two terminals with a push button on top is the push-to-reset circuit breaker symbol."),
    27: ("c", "Fly-by-wire: pilot inputs go as electrical signals to flight control computers, which command actuators that move the control surfaces."),
    29: ("c", "Leaving out the particular person leaves 9 people, from whom 6 are chosen: ⁹C₆ = 84."),
    30: ("b", "A typical two-crew airliner cockpit has two PFDs, one in front of each pilot."),
}
FIX = {
    7: {"stem": "The gas temperature in the _________________ is not allowed to exceed the allowable structural temperature limits of the turbine."},
    13: {"stem": "If the fluid is incompressible, do thermodynamic properties play an important role in its behaviour at varying temperature and pressure?"},
    15: {"stem": "An element which consumes energy instead of storing it is"},
    16: {"stem": "An engineering notation of 10⁻¹⁵ is called"},
    17: {"image": "/papers/me/tech3-aero-2020-switches.png"},
    18: {"image": "/papers/me/tech3-aero-2020-logic.png"},
    19: {"stem": "In engineering drawing, the title block is usually placed in the"},
    22: {"stem": "10 ft³ of nitrogen is under a pressure of 500 psi absolute. If the volume is reduced to 5 ft³, what will the new pressure be?"},
    25: {"image": "/papers/me/tech3-aero-2020-symbol.png"},
    29: {"opts": ["⁹C₅", "¹⁰C₅", "⁹C₆", "¹⁰C₆"]},
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "In steady level flight, which type of drag decreases as airspeed increases?", ["Skin friction drag", "Induced drag", "Form drag", "Interference drag"], "b",
            "Induced drag varies roughly with 1/V² (lift coefficient falls as speed rises); the parasite drags (skin friction, form, interference) grow with V²."),
    new_mcq(2, T, "Creep in gas turbine blades is mainly caused by", ["low temperature and vibration", "high temperature combined with centrifugal stress over time", "corrosion from the fuel only", "foreign object damage"], "b",
            "Creep is slow plastic stretching under sustained stress at high temperature - turbine blades see high gas temperatures and large centrifugal loads."),
    new_mcq(3, T, "Movement of the elevator controls the aeroplane about its", ["longitudinal axis (roll)", "lateral axis (pitch)", "vertical axis (yaw)", "longitudinal and vertical axes together"], "b",
            "The elevator changes the tailplane's lift and so pitches the aeroplane about the lateral axis; ailerons roll it, the rudder yaws it."),
    new_mcq(4, T, "Which of the following is NOT a part of the empennage (tail unit)?", ["Vertical stabiliser", "Elevator", "Rudder", "Aileron"], "d",
            "The empennage consists of the vertical and horizontal stabilisers with the rudder and elevator (and trim tabs); ailerons are on the wings."),
    new_mcq(5, T, "Hydraulic power is widely used to move control surfaces and landing gear on large aircraft mainly because it", ["needs no maintenance", "gives large, precisely controlled forces from compact, light actuators", "cannot leak", "works without any pumps"], "b",
            "Hydraulic fluid is nearly incompressible, so small actuators give large forces with smooth, precise and quick response."),
    saq(1, T, """Answer the following questions on avionics and radio:
a) Define Avionics System. Give 3 examples. (3 marks)
b) What are the basic components of a radio communication system? (2 marks)""",
        [("a) Definition: electronic systems used on aircraft (avionics = aviation electronics) for communication, navigation, display, flight control and monitoring", 2),
         ("a) Three examples: VHF communication radio, VOR/ILS/GPS navigation, weather radar, autopilot/ flight management system, transponder, EFIS displays", 1),
         ("b) Transmitter (microphone, modulator, oscillator/ amplifier), transmitting antenna, the propagation medium/ channel, receiving antenna, receiver (tuner, demodulator, amplifier, speaker/ headset); power supply", 2)],
        """a) An avionics system is any electronic system on an aircraft (avionics = aviation + electronics) used to communicate, navigate, display information, control the aircraft and monitor its systems. Examples: VHF/HF communication radios; navigation systems such as VOR, ILS, DME and GPS; the transponder; weather radar; the autopilot and flight management system; electronic flight instrument displays (EFIS: PFD, ND).
b) A radio communication system has: a transmitter (microphone or data input, oscillator, modulator and power amplifier) and its antenna, which radiates the signal; the channel through which the radio waves travel; a receiving antenna; and a receiver (tuner, RF amplifier, demodulator/ detector and audio amplifier feeding a speaker or headset). Each unit needs a power supply; in aircraft the transmitter and receiver are usually combined in one transceiver with a control panel to select the frequency.""", marks=5),
    saq(2, T, """Answer the following questions on gas laws and aerodynamics:
a) State the Boyle's Law. Give 3 applications of Boyle's law in aviation. (4 marks)
b) What do you understand by the term 'streamline shape'? (1 mark)""",
        [("a) Boyle's law: at constant temperature, the volume of a fixed mass of gas is inversely proportional to its absolute pressure (PV = constant, P₁V₁ = P₂V₂)", 2),
         ("a) Three applications: hydraulic accumulators/ oleo struts charged with nitrogen; gas expansion in the body and cabin pressure changes (ear/ sinus block, gas in sealed containers); oxygen and air bottles, tyre and pitot-static/ aneroid instruments", 2),
         ("b) A body shaped (rounded nose, tapering tail) so that air flows smoothly round it with little separation and turbulence - minimum form (pressure) drag", 1)],
        """a) Boyle's law: at constant temperature, the volume of a fixed mass of gas is inversely proportional to its absolute pressure, PV = constant, so P₁V₁ = P₂V₂. Applications in aviation: (1) hydraulic accumulators and oleo-pneumatic shock struts - the nitrogen charge is compressed and its pressure rises as the volume falls; (2) human factors - trapped gas in the ears, sinuses, teeth and gut expands as cabin pressure falls during a climb (ear block, decompression effects); (3) high-pressure oxygen and air bottles, emergency inflation systems and sealed containers, where volume and pressure change with altitude; (4) aneroid capsules in altimeters and pitot-static instruments respond to pressure changes.
b) A streamline shape is a body shaped so that the air flows smoothly around it along streamlines - a rounded leading part and a gradually tapering rear - so the flow stays attached with little separation or wake, giving the least form (pressure) drag, as in aerofoils, fuselages and fairings.""", marks=5),
    saq(3, T, """Answer the following questions on the forces in flight:
a) If the drag of an aeroplane is equal to the thrust of the propeller in a straight and level flight, what makes the aeroplane go forward? (3 marks)
b) Is an aeroplane in a state of equilibrium during (i) a steady climb [1 mark]; (ii) take-off [1 mark]? (2 marks)""",
        [("a) Newton's first law: with thrust = drag the net force is zero, so there is no acceleration - the aeroplane keeps moving at constant speed", 1.5),
         ("a) The forward speed was gained earlier (take-off/ acceleration when thrust exceeded drag); thrust only balances drag to maintain it", 1.5),
         ("b) (i) Yes - steady climb at constant speed and angle: forces balanced (thrust = drag + W sin γ, lift = W cos γ)", 1),
         ("b) (ii) No - during take-off the aeroplane accelerates (thrust > drag + friction), and rotates; forces are not balanced", 1)],
        """a) Nothing extra is needed. By Newton's first law, a body keeps moving at constant velocity when the net force on it is zero. In straight and level flight thrust = drag and lift = weight, so the aeroplane does not accelerate - it simply keeps the speed it already has. That speed was gained earlier, during take-off and acceleration, when thrust was greater than drag. The thrust does not push the aeroplane faster; it just cancels the drag that would otherwise slow it down.
b) (i) Yes. In a steady climb (constant speed and constant climb angle) the forces are in balance: thrust = drag + W sin γ along the flight path, and lift = W cos γ perpendicular to it, so there is no acceleration. (ii) No. During take-off the aeroplane accelerates along the runway (thrust exceeds drag plus rolling friction) and then rotates and leaves the ground, so the forces and moments are not in balance.""", marks=5),
    saq(4, T, """Answer the following questions on gas turbine engines:
a) A 13-stage compressor has a pressure ratio across each stage of 1.2 and an ambient inlet pressure of 14.7 psi. (i) What is the final pressure? [2 marks] (ii) What is the pressure or compressor ratio? [1 mark] (3 marks)
b) What are the three most important factors that will affect the thrust of a gas turbine engine during operation? (2 marks)""",
        [("a) (i) Final pressure = 14.7 × 1.2¹³ = 14.7 × 10.70 ≈ 157 psi", 2),
         ("a) (ii) Overall compressor pressure ratio = 1.2¹³ ≈ 10.7 : 1", 1),
         ("b) Air density (outside air temperature, pressure altitude, humidity), airspeed/ ram effect, and engine RPM (mass flow and exhaust velocity)", 2)],
        """a) (i) The pressure is multiplied by 1.2 at each of the 13 stages: P = 14.7 × 1.2¹³ = 14.7 × 10.70 ≈ 157 psi (absolute).
(ii) The overall compressor pressure ratio = P_out/P_in = 1.2¹³ ≈ 10.7 : 1.
b) Thrust = mass flow × change in velocity, so anything changing mass flow or exhaust velocity matters: (1) air density - set by outside air temperature (hot air, less thrust), pressure altitude (less thrust with height) and humidity; (2) airspeed - ram pressure rise raises mass flow but the velocity change falls; (3) engine RPM/ throttle setting, which sets mass flow, compressor pressure ratio and turbine temperature.""", marks=5),
]
for q in Q:
    if q["key"] == "S3":
        q["issues"] = ["Part a) of the paper (the four forces) repeats 2021 short answer 4 a) and was removed; the paper's parts b) and c) are lettered a) and b) here, and a) was re-marked 2 -> 3."]

MRO = """CASE I
Aviation in Bhutan came into inception in 1983 with Royal decree and the establishment of Drukair as national flag carrier and only operator in the country since then. However, Air Transportation being one of the safest modes of transportation and cost effective, there was a surge in the number of passengers opting for Air transport in the recent year. Presently, there are three operators: two international operators and one domestic helicopter operator. Some aspirant operators are in the pipeline for approval.
Even with the current three operators, Paro International Airport has become crowded and is facing a space constraint for carrying out line and base maintenance on the aircrafts. To mitigate the problem and give equal opportunity to all operators, besides other options, formation of a single Maintenance and Repair Organisation (MRO) is therefore felt necessary in the country to cater the needs for all operators.
You as an aeronautical engineer, write a proposal for forming a single MRO in order to tackle the space congestion problem. Answer the following parts of your proposal."""
RI = """CASE II
On March 23, 2014, in XYZ Airport, a ground vehicle runway incursion incident was reported. The ground vehicle involved in the runway incursion was being operated by a runway maintenance company contracted by the aerodrome operator. The vehicle was manned by a driver who held an appropriate permit along with Radiotelephony (R/T) and an assistant who did not hold R/T.
On that day, the first officer was pilot flying the aircraft and captain was monitoring the instruments; both pilots reported not having seen the vehicle until after touch down when the aircraft was decelerating through approximately 100 knots. As a result of the sighting the presence of the vehicle on the ground, to the left of the runway centreline, the Captain had taken control of the aircraft and applied manual braking to increase the deceleration rate and made a deviation to the right to avoid collision with the ground vehicle. The outer left wing passed over the ground vehicle.
The ground vehicle was instructed by the ground movement controller to proceed to a designated holding point and to wait there for three to five minutes.
The tower controller, responsible for issuing aircraft landing clearance, verified visually that the ground vehicle had arrived at the holding point. A minute later, a third tower controller "in a supervisory role", who was unaware of the earlier clearance issued by the ground controller but was aware that the vehicle needed access to the runway to remove a dead bird (foreign object debris), instructed it to proceed to the runway. The assistant driver was the one who had responded to the instruction given by the third tower controller. Neither the ground movement controller nor the previous tower controller had interrupted the instruction given by the controller in the supervisory position.
Following this clearance, the vehicle entered the runway with R/T switched off, crossing the red stop bar in accordance with prevailing procedure.
Eight seconds after the ground vehicle entered the runway, the tower controller also issued a landing clearance to the aircraft by visually scanning the runway but without checking the Advanced Surface Movement Guidance and Control System (A-SMGCS). It was a normal practice not to refer to the A-SMGCS display when the visibility is good.
The investigation concluded that, had there been a more systematic approach to utilise the full capabilities of the A-SMGCS system, the controllers would have been alerted by the aural and visual warnings of the incorrect ground vehicle presence in the runway and prevented the runway incursion incident.
Assuming you are one of the Safety Inspectors from the Civil Aviation Authority, perform an internal investigation with the information provided above in accordance with the following steps."""
Q += case("aero2020", 1, T, MRO, [
    ("Question 1: Define Maintenance and Repair Organisation (MRO) and explain the importance of an MRO.", 10,
     [("Definition: an organisation approved by the civil aviation authority to carry out maintenance, repair and overhaul of aircraft, engines and components within its approved scope and to certify release to service", 4),
      ("Importance: keeps aircraft airworthy and safe; regulatory requirement for operators; line and base checks done on time; reduces aircraft on ground", 3),
      ("Importance for Bhutan: saves foreign exchange/ cost of ferrying aircraft abroad; local jobs and skills; supports growth of operators and tourism; national capability", 3)],
     """A Maintenance and Repair (Repair and Overhaul) Organisation is an organisation approved by the civil aviation authority (under rules equivalent to EASA Part-145) to perform maintenance - inspection, overhaul, repair, modification, replacement and defect rectification - on aircraft, engines and components within its approved scope, and to issue certificates of release to service through its authorised certifying staff. It works to an approved exposition with a quality system, licensed engineers, facilities, tools and approved data.
Importance: (1) safety - it keeps aircraft airworthy by doing scheduled checks and rectifying defects to approved standards; (2) regulatory - every operator must have its aircraft maintained by an approved organisation; (3) reliability - timely line and base maintenance reduces delays, cancellations and aircraft on ground; (4) economy - for Bhutan, doing checks in the country saves the cost, foreign exchange and down-time of ferrying aircraft to foreign MROs; (5) human capital - it creates skilled jobs for Bhutanese engineers and technicians; (6) it supports the growth of new operators, tourism and the national aviation system, and gives the country a capability that does not depend on foreign MROs in crises (as seen during Covid-19)."""),
    ("Question 2: How would the single MRO achieve the maintenance of the different types of aircraft registered in Bhutan?", 10,
     [("Identify fleet: jet airliners (Airbus A319/A320 family), turboprops (ATR) and helicopters; scope/ ratings for each type in the approval", 3),
      ("Line maintenance at the airport (transit, daily, weekly checks) and base maintenance in a shared hangar (A/C checks), with a slot plan for all operators", 3),
      ("Type-specific: approved maintenance data from OEMs, tooling and GSE per type, type-rated licensed engineers, stores/ spares pooling; outsource heavy checks/ engine shop visits until capability grows", 4)],
     """First list the fleet the MRO must support: jet airliners of the Airbus A319/A320 family operated by the two international operators, turboprops (ATR) and the domestic operator's helicopters, plus types of new operators. The MRO's approval must include a rating for each type (airframe, engine and component ratings).
Line maintenance (pre-flight, transit, daily and weekly checks and defect rectification) is done on the apron by MRO teams for all operators under contract; base maintenance (A-checks and, as capability grows, C-checks, modifications and structural repairs) is done in a shared hangar, possibly at a less congested site, with a planning office that allocates hangar slots fairly among operators according to their maintenance programmes.
For each type the MRO needs current approved maintenance data from the manufacturers (AMM, IPC, SRM, wiring manuals), type-specific tooling and ground support equipment, type-rated licensed engineers, and a stores system with spares pooling and consignment agreements. Work beyond its capability - heavy checks, engine shop visits, component overhaul - is subcontracted to approved foreign MROs under the MRO's quality control until local capability is built.""",
     ),
    ("Question 3: How would the MRO achieve compliance with the regulatory requirements?", 10,
     [("Obtain approval from the Bhutan Civil Aviation Authority (BCAA) under its airworthiness regulations (Part-145 equivalent): exposition (MOE), scope, accountable manager, post holders", 3),
      ("Licensed certifying staff, training programme, approved data, calibrated tools, facilities, parts control, records", 3),
      ("Quality system with independent audits, SMS (ICAO Annex 19), occurrence reporting, human factors; foreign approvals (e.g. EASA/ DGCA) if needed; continuous CAA oversight and renewal", 4)],
     """The MRO must apply to the civil aviation authority (the Bhutan Civil Aviation Authority) for an approved maintenance organisation certificate under its airworthiness requirements (equivalent to EASA Part-145/ ICAO Annexes 6 and 8). It must:
- submit a Maintenance Organisation Exposition describing its scope of work, organisation and procedures; appoint an accountable manager and acceptable post holders (base and line maintenance, quality);
- employ enough licensed and type-rated certifying staff and support staff, with initial, type and recurrent training, including human factors;
- hold current approved maintenance data, calibrated tools and equipment, suitable hangars, workshops and stores, and control parts and materials (approved sources, certificates of conformity, quarantine of unserviceable parts);
- keep maintenance records and issue certificates of release to service correctly;
- run an independent quality system (audits, findings closure) and a safety management system (hazard identification, risk assessment, occurrence reporting - ICAO Annex 19);
- accept CAA audits and surveillance and keep the approval renewed; and, where aircraft registered or maintained for other states are involved, obtain the foreign approvals the operators need."""),
    ("Question 4: What types of aircraft maintenance engineers should the MRO employ?", 10,
     [("Licensed aircraft maintenance engineers by category: B1 (mechanical - airframe/ engine) and B2 (avionics/ electrical), type-rated for each fleet type", 4),
      ("Category A (line mechanics for minor tasks) and C (base maintenance certifying for heavy checks); helicopter-rated engineers", 3),
      ("Support: planning/ technical records engineers, quality auditors, NDT, composite/ structures, stores, trainers; mix of experienced expatriates initially and trained Bhutanese", 3)],
     """The MRO should employ licensed aircraft maintenance engineers (AMEs) in the licence categories used under ICAO Annex 1 and EASA Part-66-type rules, with type ratings for every aircraft type it supports:
- Category B1 (mechanical): airframe, engine, mechanical and basic electrical systems - aeroplane turbine (A320 family, ATR) and helicopter turbine (helicopter types);
- Category B2 (avionics): electrical, instruments, radio, navigation and autoflight systems;
- Category A: line maintenance mechanics who may certify simple, minor scheduled tasks;
- Category C: base maintenance certifying engineers who release the aircraft after heavy (base) checks.
It also needs non-certifying technicians and specialists - structures and composite repair, NDT (eddy current, ultrasonic), engine borescope, wheel and brake, battery and component workshops - and support engineers: maintenance planning, technical records, reliability, technical services, quality auditors, safety officer, stores and trainers. At first experienced expatriate engineers may be needed for some ratings while Bhutanese engineers are trained and licensed.""",
     ),
    ("Question 5: Discuss the advantages and disadvantages of forming a single MRO for all operators, and the challenges in setting it up.", 10,
     [("Advantages: relieves congestion with one planned facility; economies of scale (shared hangar, tools, spares, engineers); lower cost; equal access; local jobs and capability; easier CAA oversight", 4),
      ("Disadvantages: monopoly - priority conflicts, slow service, less competition; dependence on one organisation; confidentiality/ commercial issues among operators", 3),
      ("Challenges: high investment (hangar, tools), land/ space at Paro, skilled licensed manpower, multiple type approvals and data, spares logistics, governance/ ownership and pricing, sustaining work volume", 3)],
     """Advantages: one planned facility (possibly with its own hangar and apron away from the congested area) eases space pressure at Paro; shared hangars, tooling, ground equipment, spares pools and engineers give economies of scale and lower costs per check; all operators, including small and new ones, get equal access; local maintenance saves the cost and down-time of foreign MROs and foreign exchange; it builds national skills and jobs; and the CAA oversees one approved organisation instead of several.
Disadvantages: a single MRO is a monopoly - operators may face slot conflicts, slow service and higher prices without competition; every operator depends on one organisation, so its problems affect the whole industry; operators may worry about confidentiality and fairness, especially if the MRO is owned by one of them; it may not cover every type, so some work still goes abroad.
Challenges: large investment in hangars, workshops, tools and equipment; land and space at or near Paro in a narrow valley; recruiting and licensing enough type-rated engineers and keeping them; approvals for several aircraft types and access to manufacturers' data and support; spares logistics in a landlocked country; deciding ownership (government, joint venture, operators), governance and fair pricing; and keeping enough work volume to be financially viable."""),
])
Q += case("aero2020", 2, T, RI, [
    ("Question 1: Gather facts and chain events (sequential events from initiating event to incident realization) that led to the runway incursion.", 20,
     [("Facts: date/ place, contracted maintenance vehicle, driver with R/T permit and assistant without R/T, good visibility, A-SMGCS available but not used by practice", 5),
      ("Chain 1: ground controller cleared vehicle to holding point to wait 3-5 min; tower controller saw it arrive", 4),
      ("Chain 2: supervisory controller, unaware, instructed it onto the runway to remove the dead bird; assistant (no R/T) answered; other controllers did not intervene", 4),
      ("Chain 3: vehicle crossed the lit red stop bar per procedure, R/T switched off; 8 s later tower cleared the aircraft to land by visual scan without A-SMGCS", 4),
      ("Chain 4: crew saw vehicle only after touchdown at ~100 kt; captain took control, braked and deviated right; left wing passed over the vehicle - serious incident, no collision", 3)],
     """Facts: 23 March 2014, XYZ Airport; the vehicle belonged to a runway maintenance contractor of the aerodrome operator; the driver held a permit and R/T qualification, the assistant did not; visibility was good; the airport had an A-SMGCS with aural and visual runway incursion alerts, but controllers normally did not look at it in good visibility; three controllers (ground movement, tower and a supervisor) were involved.
Chain of events: (1) the ground movement controller cleared the vehicle to a designated holding point and told it to wait three to five minutes; (2) the tower controller visually confirmed it had reached the holding point; (3) about a minute later the supervisory tower controller, unaware of the earlier instruction but aware the vehicle needed to remove a dead bird, instructed it to proceed onto the runway; (4) the instruction was acknowledged by the assistant, who had no R/T qualification, and neither the ground nor the tower controller intervened; (5) the vehicle entered the runway, crossing the red stop bar as allowed by the prevailing procedure, and switched its R/T off, so it could no longer hear the frequency; (6) eight seconds later the tower controller, scanning the runway by eye only and not checking the A-SMGCS, cleared the aircraft to land; (7) the first officer flew the approach; neither pilot saw the vehicle, to the left of the centreline, until after touchdown at about 100 knots; (8) the captain took control, braked manually and steered right; the outer left wing passed over the vehicle - a serious runway incursion that nearly became a collision."""),
    ("Question 2: Identify contributing safety factors.", 10,
     [("ATC: multiple controllers giving instructions to the same vehicle without coordination; supervisor acting outside a defined role; no challenge by others", 3),
      ("No use of A-SMGCS in good visibility (normalised practice); visual scan missed vehicle; landing clearance with runway occupied", 3),
      ("Vehicle: R/T switched off on runway, unqualified assistant handling R/T, readback/ position not confirmed; stop bar crossing procedure allowed entry", 2),
      ("Organisational: weak procedures/ training/ CRM/ TRM, contractor oversight, SMS hazard not identified; crew lookout limited", 2)],
     """(1) Poor coordination among controllers: three controllers dealt with the same vehicle; the supervisor gave a runway entry instruction without knowing the ground controller's clearance, and nobody challenged it (no clear role or handover procedure). (2) The tower controller did not use the A-SMGCS - not referring to it in good visibility had become normal practice - so its alerts were not seen; the landing clearance relied on a visual scan that missed the vehicle. (3) Radio discipline: the instruction was answered by the assistant without an R/T qualification, without a proper readback and position check, and the vehicle then switched its R/T off while on the runway, so it could not hear the landing clearance. (4) The stop bar procedure allowed the vehicle to cross the red stop bar, so this barrier did not work. (5) Organisational: weaknesses in ATC procedures, team resource management, training and supervision; weak oversight of the contracted maintenance company; and the hazard not addressed by the safety management system. (6) The flight crew's lookout did not detect the vehicle before touchdown."""),
    ("Question 3: Based on the causal factors, provide a safety recommendation that would solve or alleviate the problem. Target your recommendation at an organisation or company that is empowered to take the action.", 20,
     [("To the ANSP/ ATC unit: mandatory use of A-SMGCS and its alerts at all times regardless of visibility; check runway clear on A-SMGCS before every landing clearance", 5),
      ("To the ANSP: single controller responsible for runway entry; clear roles for supervisors, coordination/ handover procedures, TRM training and phraseology", 5),
      ("To the aerodrome operator: stop bars never crossed when lit; vehicle procedures - R/T on and monitored at all times on the runway, only qualified driver communicates, readback and runway-vacated reports; contractor training and oversight", 5),
      ("To the CAA: review regulations/ oversight, runway safety team (ICAO Doc 9870), SMS hazard analysis; to airlines: crew awareness, lookout and use of runway awareness systems", 5)],
     """Recommendations, each to the body that can act:
To the air navigation service provider (ATC): (1) make use of the A-SMGCS and its runway incursion alerts mandatory at all times, whatever the visibility, and require controllers to confirm on the A-SMGCS that the runway is clear before every landing or take-off clearance; (2) assign runway entry and exit clearances to one controller only (the runway/ tower controller) and define the supervisor's role so that supervisors do not give direct instructions without coordinating; set coordination and handover procedures, and require other controllers to challenge conflicting instructions; (3) train controllers in team resource management, standard phraseology and readback/ hearback, and use strip marking or memory aids for an occupied runway.
To the aerodrome operator and its contractor: (4) vehicles on the manoeuvring area must keep the R/T on and listening watch continuously, and only the R/T-qualified driver may communicate; vehicles must read back clearances, report position and report the runway vacated; (5) red stop bars must never be crossed when lit - change the procedure so that the controller switches off the stop bar only for an authorised entry; (6) train and audit the contractor's staff, include contractors in the airport's SMS, and hold refresher runway safety briefings.
To the civil aviation authority: (7) amend regulations and oversight to require the above; set up a local runway safety team (ICAO Doc 9870 Manual on the Prevention of Runway Incursions) and review the hazard in the SMS; (8) through operators, remind flight crews to keep a lookout for runway occupancy and use runway awareness and advisory systems."""),
])
for q in Q:
    if q["key"] == "C1Q2":
        q["issues"] = ["The fleet types named (Airbus A319/A320 family, ATR, helicopters) are given as examples: an expert should confirm the aircraft types currently registered in Bhutan."]
    if q["key"] == "C1Q4":
        q["issues"] = ["Licence categories follow ICAO Annex 1/ EASA Part-66 style (A, B1, B2, C): an expert should confirm the categories used by Bhutan's civil aviation regulations."]
PATTERN = STANDARD
