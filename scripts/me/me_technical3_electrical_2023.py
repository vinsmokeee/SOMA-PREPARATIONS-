"""ME Technical Paper III (Subject Specialisation Paper), Electrical Engineering, BCSE 2023 - real paper (PDF sent by the founder, 29 Nov 2026).
Standard pattern, same as the 2025 Electrical Engineering paper (the latest), so it is ADDED to the pattern.
Figures cropped from the paper: MCQ 5 (circuit), MCQ 11 (step function), short answer 1 (system), short answer 3 (logic
circuit), Case II question 9 (one-line diagram and data) and question 10 (relays and PSM table).
Fixed: MCQ 4 said '25000 W' (it is 25000 Ω); MCQ 11 options b and c were printed as images (1/s² and 1/s).
Replaced by new MCQs (marked new): 13 (power factor of an unloaded synchronous motor depends on excitation),
16 (a tube light with a choke also draws reactive power), 21 (voltage flicker: no option names fluctuating loads).
Repeat (already in the bank; recorded as a 2023 appearance): MCQ 15 (alternator field excitation).
Case I question 1 (installed capacity and project list) changes over time: an expert should check current figures.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Electrical Engineering): BCSE 2023, batch 1"
GROUP_TAG = "elec2023"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "electrical-engineering-2025"
ADDS_TO_PAPER = True  # 2025 is the latest Electrical Engineering paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2023 Main Examination, Technical Paper III, Electrical Engineering", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Electrical Engineering"
IMG = "/papers/me/tech3-elec-2023-"

MCQ = r"""[
{
"n": 1,
"stem": "In an electronic circuit, three capacitors of 4 μF, 6 μF, 8 μF are connected in parallel. What is the total capacitance of the given circuits?",
"opts": [
"1.8 μF",
"18 μF",
"10.7 μF",
"4 μF"
]
},
{
"n": 2,
"stem": "A thyristor is triggered by",
"opts": [
"a negative pulse applied to the gate.",
"a negative pulse applied to the anode.",
"a positive pulse applied to the cathode.",
"a positive pulse applied to the gate."
]
},
{
"n": 3,
"stem": "If a capacitor is placed in the feedback path of an op-amp circuit, then the circuit act as:",
"opts": [
"Integrator",
"Multiplier",
"Divider",
"Subtractor"
]
},
{
"n": 4,
"stem": "If the voltage across a 25000 W resistor is 500 V, what is the power dissipated in the resistor?",
"opts": [
"10 W",
"0.02 W",
"50 W",
"45 W"
]
},
{
"n": 5,
"stem": "The branch current I1 and I2 for the circuit shown below is:",
"opts": [
"I1=12, I2=6",
"I1=6, I2= 12",
"I1=12, I2= 18",
"I1=6, I2= 18"
]
},
{
"n": 6,
"stem": "When the primary winding of an iron-core transformer is operated at 120V, the current in the winding is 2 A. Find the current in the secondary winding load if the voltage is stepped up to 600V.",
"opts": [
"IS =2 A",
"IS =10 A",
"IS =4 A",
"IS =0.4 A"
]
},
{
"n": 7,
"stem": "A Chopper converts:",
"opts": [
"AC to DC",
"DC to DC",
"DC to AC",
"AC to AC"
]
},
{
"n": 8,
"stem": "A full wave rectifier with resistive load produces",
"opts": [
"Second harmonic",
"Third harmonic",
"Fifth harmonic",
"Do not produce harmonics"
]
},
{
"n": 9,
"stem": "The main components used in a ripple filter circuit is the:",
"opts": [
"Capacitor",
"Resistor",
"Diode",
"Transformer"
]
},
{
"n": 10,
"stem": "What is the binary equivalent of the decimal number 25?",
"opts": [
"1010",
"1100",
"11001",
"10011"
]
},
{
"n": 11,
"stem": "Laplace transform of a step function shown below is:",
"opts": [
"1",
"",
"",
"0"
]
},
{
"n": 12,
"stem": "The negative feedback closed-loop system was subjected to 15V. The system has a forward gain of 2 and a feedback gain of 0.5. Determine the output voltage:",
"opts": [
"1",
"15",
"0.25",
"3.7"
]
},
{
"n": 13,
"stem": "A synchronous motor operates at synchronous speed with no load. What is the power factor of the motor under this condition?",
"opts": [
"Lagging",
"Leading",
"Unity",
"Zero"
]
},
{
"n": 14,
"stem": "When a number of alternators are operating in parallel, the power factor at which each operates is determined by:",
"opts": [
"Power factor of the load",
"Driving torque of the prime mover",
"Its field excitation",
"None of the above."
]
},
{
"n": 15,
"stem": "The field winding of an alternator is excited by?",
"opts": [
"d.c.",
"a.c.",
"both d.c. and a.c.",
"None of the above."
]
},
{
"n": 16,
"stem": "Which of the following equipment will draw the reactive power?",
"opts": [
"Electrical iron",
"Tubelight",
"Three phase motor",
"rectifier"
]
},
{
"n": 17,
"stem": "In star-star connection of three phase transformer, if VL is the line voltage and IL is the line current then phase voltage and phase current is given by:",
"opts": [
"VL /√3, IL",
"VL , IL",
"√3VL , IL / √3",
"VL, IL / √3"
]
},
{
"n": 18,
"stem": "What is the frequency of a typical DC power supply used in electronic devices?",
"opts": [
"60 Hz",
"50 Hz",
"120 Hz",
"0 Hz"
]
},
{
"n": 19,
"stem": "The three-phase motor has a power factor of 0.9 lagging and an apparent power of 200 kVA. What is the real power consumed by the motor?",
"opts": [
"180 kW",
"222.2 kW",
"160 kW",
"240 kW"
]
},
{
"n": 20,
"stem": "In the case of the HVDC systems, there is:",
"opts": [
"Charging current but no skin effect",
"No charging current but skin effect",
"Neither charging current nor skin effect",
"Both charging current and skin effect"
]
},
{
"n": 21,
"stem": "The \"voltage flicker\" phenomenon in a power system is primarily caused by:",
"opts": [
"Voltage sags and interruptions",
"Harmonic distortion in the voltage waveform",
"Transient over-voltages during switching events",
"Unbalanced voltage conditions"
]
},
{
"n": 22,
"stem": "The transfer of power between two stations is maximum when the phase displacement between the voltages of two stations is:",
"opts": [
"Zero",
"90o",
"120o",
"180o"
]
},
{
"n": 23,
"stem": "Shunt reactors are connected with transmission lines for",
"opts": [
"Producing reactive power",
"Absorbing reactive power",
"Absorbing high voltage surges",
"Limiting fault current"
]
},
{
"n": 24,
"stem": "Two lamps 100 W and 40 W are connected in series across 230 V. Which of the following statement is correct?",
"opts": [
"100 W lamp will glow brighter",
"40 W lamp will glow brighter",
"Both lamp will glow equally bright",
"40 W lamp will fuse."
]
},
{
"n": 25,
"stem": "If the height of transmission towers is increased, which of the following parameters is likely to change?",
"opts": [
"Resistance",
"Capacitance",
"Inductance",
"Impedance"
]
},
{
"n": 26,
"stem": "If the loading of the line corresponds to the surge impedance, the voltage at the receiving end is:",
"opts": [
"Greater than sending end",
"Less than sending end",
"Equal to the sending end",
"None of the above is necessary."
]
},
{
"n": 27,
"stem": "A line trap in a long transmission line is used to:",
"opts": [
"Improve the power factor",
"Dampen the over voltage oscillations",
"Confine the carrier signals in the line",
"Protect the line against direct lightning stroke"
]
},
{
"n": 28,
"stem": "If the positive, negative, and zero sequence reactance of an element in power system are 0.3, 0.3 and 0.8 pu respectively, then the element would be a:",
"opts": [
"Synchronous generator",
"Synchronous motor",
"Static load",
"Transmission line."
]
},
{
"n": 29,
"stem": "The impedance relaying scheme is used for protection of:",
"opts": [
"Transformer",
"Synchronous generator",
"Bus-bar",
"Transmission line"
]
},
{
"n": 30,
"stem": "Buchholz relay is used for the protection of",
"opts": [
"Alternators",
"Transformers",
"Switch yard",
"Transmission lines"
]
}
]"""
FIX = {
    4: {"stem": "If the voltage across a 25000 Ω resistor is 500 V, what is the power dissipated in the resistor?"},
    5: {"image": IMG + "circuit.png"},
    11: {"opts": ["1", "1/s²", "1/s", "0"], "image": IMG + "step.png"},
    22: {"opts": ["Zero", "90°", "120°", "180°"]},
}
KEY = {
    1: ("b", "Parallel capacitors add: 4 + 6 + 8 = 18 μF."), 2: ("d", "A positive gate pulse (with the anode positive) turns on an SCR."),
    3: ("a", "A capacitor in the feedback path makes an integrator."), 4: ("a", "P = V²/R = 500²/25 000 = 10 W."),
    5: ("a", "Current divides inversely with resistance: I1 = 18 × 6/9 = 12 A, I2 = 6 A."), 6: ("d", "VpIp = VsIs: Is = 120 × 2/600 = 0.4 A."),
    7: ("b", "A chopper is a DC-DC converter."), 8: ("a", "The full-wave output's dominant ripple is the second harmonic (2f)."),
    9: ("a", "Capacitors (with inductors) smooth the ripple."), 10: ("c", "25 = 16 + 8 + 1 = 11001₂."), 11: ("c", "L{u(t)} = 1/s."),
    12: ("b", "Vout = Vin × G/(1 + GH) = 15 × 2/(1 + 1) = 15 V."), 14: ("c", "Each alternator's power factor is set by its field excitation."),
    17: ("a", "Star: Vph = VL/√3, Iph = IL."), 18: ("d", "DC has zero frequency."),
    19: ("a", "P = S × pf = 200 × 0.9 = 180 kW."), 20: ("c", "DC lines have no charging current and no skin effect."),
    22: ("b", "P = (V1V2/X) sin δ is maximum at δ = 90°."), 23: ("b", "Shunt reactors absorb reactive power (limit Ferranti rise)."),
    24: ("b", "The 40 W lamp has higher resistance, so with the same series current it dissipates more power."),
    25: ("b", "Conductor height mainly changes the capacitance to ground."), 26: ("c", "At surge impedance loading the voltage profile is flat."),
    27: ("c", "A line trap blocks PLCC carrier signals from leaving the line."), 28: ("d", "X1 = X2 with a much larger X0: a transmission line."),
    29: ("d", "Distance (impedance) relays protect transmission lines."), 30: ("b", "The Buchholz relay protects oil-filled transformers."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "An over-excited synchronous motor operates at", ["lagging power factor", "leading power factor", "zero power factor lagging always", "the same power factor as an under-excited motor"], "b",
            "Over-excitation makes the motor supply reactive power: leading power factor (synchronous condenser action)."),
    new_mcq(2, T, "Which of the following loads draws practically no reactive power?", ["Induction motor", "Electric iron (resistive heater)", "Transformer on no load", "Fluorescent lamp with magnetic choke"], "b",
            "A resistive heater operates at unity power factor."),
    new_mcq(3, T, "Voltage flicker in a power system is mainly caused by", ["rapidly fluctuating loads such as arc furnaces and welders", "lightning strikes only", "constant resistive loads", "transposition of lines"], "a",
            "Repeated rapid load changes cause voltage fluctuations seen as light flicker."),
    new_mcq(4, T, "The speed of a 4-pole alternator generating at 50 Hz is", ["750 rpm", "1000 rpm", "1500 rpm", "3000 rpm"], "c",
            "N = 120f/P = 120 × 50/4 = 1500 rpm."),
    saq(1, T, """a) For the system shown in the figure (G: 60 MVA, 20 kV, X = 9%; T1: 50 MVA, 20/200 kV, X = 10%; T2: 50 MVA, 200/20 kV, X = 10%; M: 43.2 MVA, 18 kV, X = 8%; Line: 200 kV, Z = 120 + j200 Ω), draw an impedance diagram showing all impedances in per unit on a 100-MVA base. Choose 20 kV as the voltage base for generator. (3 marks)
b) The motor is drawing 45 MVA, 0.80 power factor lagging at a line-to-line terminal voltage of 18 kV. Determine the terminal voltage and the internal emf of the generator in per unit and in kV. (2 marks)""",
        [("a) Bases 20 kV/ 200 kV/ 20 kV; G = j0.15, T1 = j0.20, T2 = j0.20, line Zbase 400 Ω → 0.3 + j0.5, M = 0.08 × (100/43.2) × (18/20)² = j0.15; series diagram", 3),
         ("b) Vm = 0.9 pu; I = 0.5∠-36.87° = 0.4 - j0.3; Vg = Vm + I(0.3 + j0.9) = 1.29 + j0.27 = 1.318∠11.8° pu = 26.4 kV; E = Vg + I(j0.15) = 1.375∠13.9° pu = 27.5 kV", 2)],
        """a) Voltage bases: 20 kV (generator side), 200 kV (line), 20 kV (motor side). On 100 MVA: generator X = 0.09 × 100/60 = j0.15 pu; T1 = 0.10 × 100/50 = j0.20 pu; T2 = j0.20 pu; line Zbase = 200²/100 = 400 Ω, so Z = (120 + j200)/400 = 0.3 + j0.5 pu; motor X = 0.08 × (100/43.2) × (18/20)² = j0.15 pu. Diagram: E_g - j0.15 - j0.20 - (0.3 + j0.5) - j0.20 - j0.15 - E_m, in series.
b) Vm = 18/20 = 0.9∠0° pu. S = 45/100 = 0.45 pu at 0.8 lagging, so I = 0.45/0.9 = 0.5∠-36.87° = 0.4 - j0.3 pu. Vg = Vm + I(j0.2 + 0.3 + j0.5 + j0.2) = 0.9 + (0.4 - j0.3)(0.3 + j0.9) = 1.29 + j0.27 = 1.318∠11.8° pu = 26.4 kV. E = Vg + I × j0.15 = 1.335 + j0.33 = 1.375∠13.9° pu = 27.5 kV.""", image=IMG + "system.png"),
    saq(2, T, """a) Why is the stator core of alternator laminated? (1 mark)
b) What are the conditions for parallel operation of alternator with infinite busbars? (2 marks)
c) A 6-pole, 3-phase induction motor is connected to 50 Hz supply. If it is running at 970 r.p.m., find the slip. (2 marks)""",
        [("a) To reduce eddy current losses (and heating) in the core", 1), ("b) Equal voltage (terminal = busbar), same frequency, same phase sequence, voltages in phase (synchroscope)", 2),
         ("c) Ns = 120f/P = 1000 rpm; s = (1000 - 970)/1000 = 0.03 (3%)", 2)],
        """a) The stator core carries an alternating flux, so it is laminated (thin insulated silicon-steel sheets) to reduce eddy current losses and heating.
b) The incoming alternator must have (1) the same terminal voltage as the busbar, (2) the same frequency, (3) the same phase sequence, and (4) its voltage in phase with the busbar voltage at the moment of closing the breaker (checked with a synchroscope or lamps).
c) Ns = 120f/P = 120 × 50/6 = 1000 rpm; slip s = (Ns - N)/Ns = (1000 - 970)/1000 = 0.03, i.e. 3%."""),
    saq(3, T, """a) Which gates are called universal gates? (1 mark)
b) Write the truth table for the logic circuit shown in the figure. (4 marks)""",
        [("a) NAND and NOR (any logic function can be built from either alone)", 1),
         ("b) X = NAND[ NOR(Ā, B), XOR(A, C) ] = NOT(A·B̄·C̄); X = 1 for all inputs except A = 1, B = 0, C = 0 (X = 0); full 8-row table", 4)],
        """a) NAND and NOR gates are universal gates, because any logic function can be built using only one of them.
b) NOR(Ā, B) = A·B̄; XOR(A, C); X = NAND of these = NOT(A·B̄·(A ⊕ C)) = NOT(A·B̄·C̄).
A B C | X
0 0 0 | 1
0 0 1 | 1
0 1 0 | 1
0 1 1 | 1
1 0 0 | 0
1 0 1 | 1
1 1 0 | 1
1 1 1 | 1""", image=IMG + "logic.png"),
    saq(4, T, """a) What is Ferranti effect? (1 mark)
b) What are the methods to reduce the corona effect? (2 marks)
c) What are the methods to improve the string efficiency of the suspension insulators? (2 marks)""",
        [("a) Receiving-end voltage higher than sending-end voltage on a long/ medium line at light or no load, due to line charging current through series inductance", 1),
         ("b) Larger conductor diameter, bundled conductors, increased spacing between conductors, smooth conductors/ corona rings, avoid sharp points", 2),
         ("c) Longer cross-arms (reduce shunt capacitance to tower), grading insulator discs (capacitance grading), guard/ grading ring (static shielding)", 2)],
        """a) The Ferranti effect is the rise of receiving-end voltage above the sending-end voltage on a long or medium transmission line at light or no load, because the line's charging (capacitive) current flowing through the line inductance produces a voltage rise.
b) Increase conductor diameter (or use hollow/ACSR conductors), use bundled conductors, increase spacing between conductors, keep conductor surfaces smooth and use corona rings, and avoid sharp edges on fittings.
c) Use longer cross-arms to reduce the shunt capacitance between discs and the tower; grade the insulator discs (larger capacitance near the line); and use a guard (grading) ring around the line-end discs (static shielding) to equalise the voltage distribution."""),
]
C1 = """CASE I
The Kingdom of Bhutan is blessed with abundant hydropower reserves with overall hydropower potential estimated at 37GW from 155 sites identified in the updated Power System Master Plan 2040. The 90 sites having installed capacity of about 33GW have been identified as techno-economically viable for implementation. Sustainable hydropower development is critical for Bhutan to reap the benefits of this huge hydropower reserves. The Department of Energy under the Ministry of Energy and Natural Resources is responsible to formulate national energy policies, plans, procedures, and guidelines for sustainable development, planning, construction, promotion, efficient utilization and management of energy resources and power systems, and cross border trade of electricity. The Department serves as the central coordinating agency and the focal point on all matters related to energy, power systems and energy markets including cross-border trade of electricity. Assuming that you are working in this Department, please answer the following questions:"""
C2 = """CASE II
The electrification rate in Bhutan is 99.99%. While the country has been able to supply electricity to the remotest human settlement, the challenge of providing secure, reliable and quality power supply has been challenging for the utility company. Undesirable power interruptions due to various types of faults have affected all categories of customers. With the growing economy and the living standards, power interruptions are increasingly associated with disruptions in the economic activities and comforts of people. A low reliability of electricity supply affects the development and economic condition, thus impacting the GDP of the country. The Bhutan Power Corporation Limited (BPC) that looks after electricity transmission and distribution functions in the country is responsible for supply of reliable and quality power to the domestic consumers. Assuming that you are working in BPC, please answer the following questions:"""
Q += case("elec2023", 1, T, C1, items=[
    ("1. What is the total installed capacity of hydropower plant in the country? List down all the existing and under-construction hydroelectric projects with their generating capacity.", 4,
     [("Total about 2,330 MW in 2023 (about 2,450 MW with Nikachhu 118 MW)", 1), ("Existing: Chhukha 336, Tala 1,020, Kurichhu 60, Basochhu 64, Dagachhu 126, Mangdechhu 720, Nikachhu 118, small hydros", 2),
      ("Under construction (2023): Punatsangchhu I 1,200, Punatsangchhu II 1,020, Kholongchhu 600 (others e.g. Dorjilung, Jigmechhu planned)", 1)],
     "As of 2023 the installed hydropower capacity was about 2,330 MW (about 2,450 MW once Nikachhu was added). Existing: Chhukha 336 MW, Tala 1,020 MW, Kurichhu 60 MW, Basochhu 64 MW, Dagachhu 126 MW, Mangdechhu 720 MW, Nikachhu 118 MW, plus small and mini hydros (about 9 MW). Under construction: Punatsangchhu-I 1,200 MW, Punatsangchhu-II 1,020 MW, Kholongchhu 600 MW; further projects such as Dorjilung (1,125 MW) were being prepared. (Figures change: check current data.)"),
    ("2. Discuss the merits and demerits of hydro-power plants.", 4,
     [("Merits: renewable, clean (low emissions), low running cost, long life, quick start/ peaking, water for irrigation/ flood control, export revenue", 2), ("Demerits: high capital cost, long gestation, site-specific/ remote, seasonal flow, environmental and social impacts, geological risks, GLOF/ sedimentation", 2)],
     "Merits: renewable and clean, with very low greenhouse emissions; no fuel cost and low operating cost; long life; fast start and good for peaking; reservoirs can support irrigation and flood control; earns export revenue for Bhutan. Demerits: high capital cost and long construction time; depends on suitable sites, often remote; output varies with season (low in winter); environmental and social impacts on rivers, fish and land; geological risks and cost overruns; sedimentation and glacial lake outburst flood risks."),
    ("3. The electricity generation from hydropower in Bhutan is seasonal with maximum in summer and minimum in winter. We face power shortage during the lean generation period posing a major energy security concern. Propose some comprehensive energy security strategies to safeguard the nation from potential power supply disruptions?", 8,
     [("Diversify supply: solar (e.g. Sertsham, Gelephu), wind, storage reservoir and pumped storage hydro instead of only run-of-river", 3),
      ("Demand side: energy efficiency, demand response, tariff signals, managing energy-intensive industries in winter", 2), ("Trade and grid: import arrangements with India, cross-border market, grid strengthening, energy storage (batteries, green hydrogen), policy and planning", 3)],
     "Diversify generation: build reservoir and pumped-storage hydropower to store summer water for winter, add solar PV (e.g. ground-mounted plants and rooftops) and wind, whose output is higher in the dry season; battery and other storage. Demand-side measures: energy efficiency standards and labels, efficient lighting and appliances, time-of-day tariffs and demand response, and agreements with energy-intensive industries to reduce use in winter. Trade and grid: firm import arrangements and access to the Indian power exchange, stronger transmission links, and regional cooperation. Planning: realistic demand forecasts, an energy security policy and reserve margin, and diversification into other uses such as green hydrogen."),
    ("4. A hydro-power plant is to be designed to operate at a mean head of 205m and supplied from a reservoir having a catchment area of 1,000 km² with average annual rainfall of 125cm of which 80% is available for power generation. The expected load factor at the plant is 75%. Allowing a head loss of 5 m and assuming efficiency of turbine and generator to be respectively 90% and 95%, calculate the MW rating of the station.", 5,
     [("Volume = 1,000 × 10⁶ × 1.25 × 0.8 = 10⁹ m³/year; Q = 10⁹/31.536 × 10⁶ = 31.7 m³/s; net head 200 m", 2),
      ("Average power = ρgQHη = 1000 × 9.81 × 31.7 × 200 × 0.9 × 0.95 ≈ 53.2 MW; rating = 53.2/0.75 ≈ 70.9 MW", 3)],
     "Water available = 1,000 × 10⁶ m² × 1.25 m × 0.8 = 1 × 10⁹ m³ per year. Average flow Q = 10⁹/(365 × 24 × 3600) = 31.7 m³/s. Net head = 205 - 5 = 200 m. Average power = ρgQHη_tη_g = 1000 × 9.81 × 31.7 × 200 × 0.9 × 0.95 ≈ 53.2 MW. Station rating = average power / load factor = 53.2/0.75 ≈ 70.9 MW (about 71 MW)."),
    ("5. What type of turbine are available in existing hydropower plant in Bhutan and which one would you recommend for high head and medium head power plant?", 3,
     [("Bhutan plants mostly Francis (Chhukha, Tala, Kurichhu, Mangdechhu); Pelton at Basochhu upper stage and Dagachhu", 1.5), ("High head: Pelton (impulse); medium head: Francis", 1.5)],
     "Most of Bhutan's large plants use Francis turbines (Chhukha, Tala, Kurichhu, Mangdechhu, Nikachhu), while Pelton turbines are used at high-head plants such as Dagachhu and Basochhu upper stage. Recommendation: Pelton (impulse) turbines for high heads (above about 250-300 m) and Francis (reaction) turbines for medium heads (about 30-300 m); Kaplan for low heads."),
    ("6. What is the difference between reaction and impulse turbine?", 4,
     [("Impulse: all pressure energy converted to kinetic in nozzle, jet at atmospheric pressure, no pressure drop across runner, partial admission, no draft tube, high head (Pelton)", 2),
      ("Reaction: pressure and kinetic energy both used, pressure drops across runner, casing full of water, full admission, draft tube, medium/ low head (Francis, Kaplan)", 2)],
     "Impulse turbine: the whole available head is converted to kinetic energy in nozzles; the jet strikes buckets at atmospheric pressure, so there is no pressure change across the runner; water acts on only part of the runner; no draft tube is needed; suited to high heads and low flows (Pelton). Reaction turbine: water enters the runner with both pressure and kinetic energy and the pressure falls as it passes through; the runner is enclosed and full of water; water acts over the whole circumference; a draft tube recovers energy; suited to medium and low heads with larger flows (Francis, Kaplan)."),
    ("7. What is the Generator Capability Curve? Explain with the help of diagram.", 5,
     [("P-Q diagram showing safe operating region of a synchronous generator", 1), ("Limits: armature (stator) current - circle centred at origin; field current - circle centred at -V²/Xs; prime mover/ turbine MW limit; under-excitation/ stability (and stator end heating) limit", 3), ("Sketch with P on y-axis, Q on x-axis (lagging/ leading regions)", 1)],
     "The capability curve is a P-Q chart showing the region in which a synchronous generator can operate safely. Its boundaries: the stator (armature) current heating limit - an arc centred at the origin with radius equal to rated MVA; the rotor (field) current heating limit - an arc centred at (-V²/Xs, 0), limiting lagging reactive output; the turbine (prime mover) MW limit - a horizontal line; and the under-excitation limit in the leading region, set by steady-state stability and stator end-core heating. Sketch: Q on the horizontal axis (leading on the left, lagging on the right), P upward, with the safe area enclosed by these curves and the rated point at rated power factor."),
    ("8. What is the effect of change of field excitation to the synchronous generator?", 4,
     [("Isolated generator: excitation changes terminal voltage", 1), ("On infinite bus: real power unchanged (set by prime mover); excitation changes reactive power and power factor", 2), ("Over-excited → supplies lagging VAr (lagging pf); under-excited → absorbs VAr (leading pf), lower stability margin; V-curves", 1)],
     "On an isolated load, increasing field excitation raises the generated emf and terminal voltage. When connected to an infinite bus, the voltage and frequency are fixed, so changing excitation does not change the real power (set by the prime mover) but changes the reactive power and power factor: over-excitation makes the generator deliver lagging reactive power (lagging power factor) and increases armature current; under-excitation makes it absorb reactive power (leading power factor) and reduces the stability margin. This is shown by the generator's V-curves."),
    ("9. A power is exported to India from one of the hydropower plant through a three-phase, 50-Hz, completely transposed 400 kV, 150 km transmission line. The line has the following positive sequence constants: z = 0.032 + j0.35 Ω/km, y = j4.2 × 10⁻⁶ S/km. Full load at the receiving end of the line is 700 MW at 0.99 p.f. leading and at 95% of rated voltage. Assuming a medium length line, determine the following:\n(i) A, B, C, and D parameters of the nominal π circuit (4 marks)\n(ii) Sending-end voltage VS, current IS (4 marks)\n(iii) Percent voltage regulation (2 marks)", 10,
     [("(i) Z = 4.8 + j52.5 = 52.72∠84.78° Ω; Y = j6.3 × 10⁻⁴ S; A = D = 1 + YZ/2 = 0.9835∠0.09°; B = Z; C = Y(1 + YZ/4) ≈ j6.248 × 10⁻⁴ S", 4),
      ("(ii) VR = 380/√3 = 219.4 kV∠0°; IR = 700/(√3 × 380 × 0.99) = 1.074 kA∠8.11°; VS = AVR + BIR ≈ 220.4∠15.0° kV (381.7 kV line); IS = CVR + DIR ≈ 1.084 kA∠15.4°", 4),
      ("(iii) VR(NL) = VS/A = 224.1 kV; regulation = (224.1 - 219.4)/219.4 ≈ 2.1%", 2)],
     "(i) Z = (0.032 + j0.35) × 150 = 4.8 + j52.5 = 52.72∠84.78° Ω; Y = j4.2 × 10⁻⁶ × 150 = j6.3 × 10⁻⁴ S. A = D = 1 + YZ/2 = 0.9835 + j0.0015 = 0.9835∠0.09°; B = Z = 52.72∠84.78° Ω; C = Y(1 + YZ/4) ≈ j6.248 × 10⁻⁴ S. (ii) VR = 0.95 × 400/√3 = 219.4∠0° kV per phase; IR = 700 × 10⁶/(√3 × 380 × 10³ × 0.99) = 1,074∠8.11° A (leading). VS = A·VR + B·IR ≈ 220.4∠15.0° kV per phase (381.7 kV line-to-line); IS = C·VR + D·IR ≈ 1,084∠15.4° A. (iii) No-load receiving voltage = VS/A = 220.4/0.9835 = 224.1 kV; % regulation = (224.1 - 219.4)/219.4 × 100 ≈ 2.1%."),
    ("10. What is the surge impedance loading? How is it different from thermal loadings in power transmission lines?", 3,
     [("SIL = V²/Zc (Zc = √(L/C)): load at which reactive power generated by line capacitance equals that absorbed by inductance - flat voltage profile", 1.5), ("Thermal loading: maximum current set by conductor heating/ sag (short lines limited thermally); SIL is a natural loading used for long lines, limited by voltage/ stability; thermal limit usually much higher", 1.5)],
     "Surge impedance loading (SIL) is the power delivered when a lossless line is terminated in its surge impedance Zc = √(L/C): SIL = V²/Zc. At SIL the reactive power produced by line capacitance equals that consumed by line inductance, so the voltage is flat along the line. Thermal loading is the maximum current a conductor can carry without overheating or excessive sag; it limits short lines. Long lines are limited by voltage drop and stability to a few times SIL, while the thermal limit is usually much higher than SIL."),
])
Q += case("elec2023", 2, T, C2, items=[
    ("1. Define the term reliability and explain some common reliability indices used in the electricity industry.", 4,
     [("Reliability: ability of the system to supply power to customers continuously with acceptable quality/ minimum interruptions", 1), ("Indices: SAIFI (interruptions per customer), SAIDI (minutes per customer), CAIDI = SAIDI/SAIFI, ASAI (availability), MAIFI, ENS", 3)],
     "Reliability is the ability of the power system to supply electricity to customers continuously, with acceptable quality and as few interruptions as possible. Indices: SAIFI = total customer interruptions / total customers (how often); SAIDI = total customer interruption duration / total customers (how long, minutes or hours per customer per year); CAIDI = SAIDI/SAIFI (average restoration time); ASAI = average service availability; MAIFI for momentary interruptions; energy not supplied (ENS). BPC reports SAIFI and SAIDI to the Electricity Regulatory Authority."),
    ("2. What are the reasons for the poor reliability in the remote areas of Bhutan? Propose some innovative measures to improve the reliability.", 4,
     [("Reasons: long radial feeders through forests/ mountains, tree falls, landslides, lightning, snow, wildlife, difficult access, ageing equipment, few spares/ staff", 2), ("Measures: covered/ aerial bundled conductors, underground cables in critical areas, ring/ loop feeders, auto-reclosers and sectionalisers, fault passage indicators, SCADA/ DMS, drones and GIS for patrol, ROW clearing, mini-grids/ solar backup, lightning arresters", 2)],
     "Reasons: long radial 33/11 kV feeders through forests and steep terrain; tree falls, landslides, heavy rain, snow and lightning; wildlife; difficult and slow access to find and repair faults; ageing equipment, limited spares and staff. Measures: covered conductors and aerial bundled cables, underground cables in critical stretches, ring or loop feeders and alternate supply, auto-reclosers, sectionalisers and fault passage indicators, distribution automation and SCADA, drones and GIS-based patrolling, regular right-of-way clearing, lightning arresters and better earthing, and solar mini-grids or battery backup for very remote settlements."),
    ("3. What is 'Power quality', and why is it essential for electrical systems? What are the main parameters used to assess the power quality in electrical networks.", 5,
     [("Power quality: supply voltage/ frequency/ waveform within limits so equipment works properly", 1), ("Importance: sensitive electronics, motors, industries; avoid malfunction, losses, overheating, downtime and cost", 2),
      ("Parameters: voltage magnitude/ regulation, sags and swells, interruptions, transients, harmonics (THD), flicker, unbalance, frequency deviation, power factor", 2)],
     "Power quality means supplying voltage and frequency with a clean sinusoidal waveform within acceptable limits so that customers' equipment works correctly. It is essential because modern electronic, IT and industrial equipment is sensitive: poor quality causes malfunction, data loss, overheating of motors and transformers, extra losses, nuisance tripping, production downtime and costs. Parameters: steady-state voltage level and regulation, voltage sags, swells and interruptions, transients, harmonic distortion (THD), flicker, voltage unbalance, frequency deviation and power factor."),
    ("4. What is power system fault? Arrange different types of fault occurring in transmission lines in the increasing order of severity. Which type fault is the most common?", 4,
     [("Fault: abnormal condition - insulation failure/ short circuit or open conductor causing abnormal current", 1), ("Increasing severity: single line-to-ground (LG) → line-to-line (LL) → double line-to-ground (LLG) → three-phase (LLL/ LLLG)", 2), ("Most common: single line-to-ground (~70-80%)", 1)],
     "A power system fault is any abnormal condition, usually a short circuit due to insulation failure or an open conductor, that causes abnormal current and voltage. In increasing order of severity: single line-to-ground (LG), line-to-line (LL), double line-to-ground (LLG), and three-phase (LLL/LLLG) - the most severe but rarest. The single line-to-ground fault is the most common (about 70-80% of faults)."),
    ("5. Explain the protection scheme used in the parallel transmission lines.", 4,
     [("Directional overcurrent relays at the receiving end so a fault on one line trips only that line; non-directional at sending end", 2), ("Distance protection with zones/ carrier (pilot) schemes; transverse differential/ balanced current protection comparing currents in the two lines", 2)],
     "For parallel lines, a fault on one line is fed from both ends, so non-directional overcurrent relays at the sending end are combined with directional overcurrent relays at the receiving end that trip only for current flowing into the line; thus only the faulty line is disconnected and the healthy line keeps supplying load. Alternatively, transverse differential (balanced current) protection compares the currents in the two lines - they are equal normally, and an imbalance trips the faulty line. For EHV lines, distance relays with zones and carrier (pilot) schemes are used, with mutual coupling compensation."),
    ("6. What is the Power Flow Analysis. Explain its significance in power system planning?", 5,
     [("Load flow: steady-state calculation of bus voltages (magnitude and angle), real and reactive power flows and losses for given loads/ generation (Gauss-Seidel, Newton-Raphson)", 2), ("Significance: planning expansion, identifying overloads and voltage problems, losses, reactive compensation, contingency (N-1) analysis, generation scheduling/ economic dispatch, interconnection/ export studies", 3)],
     "Power (load) flow analysis is the steady-state calculation of voltage magnitude and angle at every bus, and the real and reactive power flows and losses in every line and transformer, for given generation and loads, using methods such as Gauss-Seidel or Newton-Raphson with slack, PV and PQ buses. In planning it is used to design new lines and substations for future demand, find overloaded elements and buses with low or high voltage, size reactive compensation, estimate losses, study contingencies (N-1), plan generation scheduling and economic dispatch, and check export and interconnection capacity."),
    ("7. Explain the transient, steady-state, and dynamic stability in power systems.", 5,
     [("Steady-state: ability to remain in synchronism after small, slow changes in load; limit Pmax = EV/X", 1.5), ("Transient: ability to remain in synchronism after large sudden disturbances (faults, line tripping), first swing, equal area criterion, critical clearing time", 2), ("Dynamic: stability over longer periods with small disturbances including controls (AVR, governor, PSS), oscillation damping", 1.5)],
     "Steady-state stability is the ability of the system to remain in synchronism after small and gradual changes, such as slow load increase; the limit is the maximum power P = EV/X at δ = 90°. Transient stability is the ability to stay in synchronism after large sudden disturbances such as faults, line tripping or loss of generation, judged on the first swing by the equal area criterion and critical clearing time. Dynamic stability covers the longer-term response to small disturbances with control systems (AVR, governors, power system stabilisers) acting; it concerns damping of low-frequency oscillations."),
    ("8. What is the relation between reactive power and voltage profiles? What are the various methods to control voltage profiles in the power systems?", 5,
     [("Voltage is closely linked to reactive power: deficit of Q lowers voltage, surplus raises it (ΔV ≈ XQ/V); Q must be supplied locally", 2), ("Methods: generator excitation/ AVR, on-load tap changers, shunt capacitors and reactors, series capacitors, synchronous condensers, SVC/ STATCOM, booster transformers", 3)],
     "In power systems voltage depends mainly on reactive power: the voltage drop across a line is approximately ΔV ≈ (RP + XQ)/V, and since X >> R, reactive power flow controls voltage. A shortage of reactive power lowers voltage; a surplus (e.g. lightly loaded long lines) raises it, so reactive power should be supplied close to where it is needed. Methods of control: generator excitation with automatic voltage regulators, on-load tap-changing transformers and booster transformers, shunt capacitors (raise voltage) and shunt reactors (lower voltage), series capacitors, synchronous condensers, and static VAr compensators and STATCOMs."),
    ("9. The one-line diagram of a simple power system is shown in the figure. The neutral of each generator is grounded through a current-limiting reactor of 0.25/3 per unit on a 100 MVA base. The system data expressed in per unit on a common 100-MVA base is tabulated with the figure. The generators are running on no-load at their rated frequency with their emfs in phase.\n(i) Draw the positive sequence impedance, negative sequence impedance, and zero sequence impedance diagram of the given power system network. (6 marks)\n(ii) Determine the fault current for a balanced three-phase fault at bus 3 through a fault impedance Zf = j0.1 per unit. (2 marks)", 8,
     [("(i) Positive: sources E behind G j0.15 + T j0.10 to buses 1, 2; lines j0.125, j0.15, j0.25; negative: same without sources; zero: G j0.05 + 3Xn = j0.25 (j0.30) connected according to transformer windings - T1 Y-grounded both sides passes zero sequence; T2 delta-Yg isolates G2 (j0.10 to reference at bus 2); lines j0.30, j0.35, j0.7125", 6),
      ("(ii) Thevenin at bus 3: Z33 = j0.22; If = 1/(j0.22 + j0.1) = -j3.125 pu (≈ 820 A at 220 kV)", 2)],
     "(i) Positive sequence: two emfs (1.0 pu) each behind generator j0.15 and transformer j0.10 (total j0.25) connected to buses 1 and 2; lines 1-2 j0.125, 1-3 j0.15, 2-3 j0.25. Negative sequence: the same network with the sources short-circuited. Zero sequence: generator j0.05 plus 3 × neutral reactor (3 × 0.25/3 = j0.25), total j0.30; T1 is star-grounded on both sides, so G1's zero-sequence path continues through T1 (j0.10) to bus 1; T2 is delta on the generator side and star-grounded on the line side, so G2 is isolated and bus 2 connects to reference only through T2's j0.10; lines j0.30, j0.35 and j0.7125. (ii) With emfs shorted, the Thevenin impedance at bus 3 is Z33 = j0.22 pu, so If = 1.0/(j0.22 + j0.1) = -j3.125 pu, i.e. 3.125 × 100 MVA/(√3 × 220 kV) ≈ 820 A.", ),
    ("10. It is given that fault current level at 33 kV side is 2700 A; CT ratio at 33 kV side is 200:1 and 132 kV side is 100:1 as shown in the figure. If both relays R1 and R2 are set for 100% plug setting, determine the operating time for both the relays when time grading margin of 0.6 second is given and TMS for relay R1 is 0.15. Calculate the TMS for relay 2 as well. (PSM 3.6, 6.75, 13.5 give 6, 3.6, 2.6 s at TMS 1)", 6,
     [("R1: relay current = 2700/200 = 13.5 A, PSM 13.5 → 2.6 s; t1 = 2.6 × 0.15 = 0.39 s", 2), ("R2: fault current on 132 kV side = 2700 × 33/132 = 675 A; relay current 6.75 A, PSM 6.75 → 3.6 s", 2), ("t2 = 0.39 + 0.6 = 0.99 s; TMS2 = 0.99/3.6 = 0.275", 2)],
     "Relay R1 (33 kV side): relay current = 2700/200 = 13.5 A; with 100% plug setting (1 A), PSM = 13.5, giving 2.6 s at TMS 1; operating time t1 = 2.6 × 0.15 = 0.39 s. Relay R2 (132 kV side): fault current referred to 132 kV = 2700 × 33/132 = 675 A; relay current = 675/100 = 6.75 A, so PSM = 6.75, giving 3.6 s at TMS 1. Required operating time t2 = 0.39 + 0.6 = 0.99 s, so TMS of R2 = 0.99/3.6 = 0.275."),
])
for x in Q:
    if x.get("key") == "C2Q9":
        x["image"] = IMG + "fault-network.png"
    if x.get("key") == "C2Q10":
        x["image"] = IMG + "relay.png"
    if x.get("key") == "C1Q1":
        x["issues"] = ["Installed capacity and project list change over time: an expert should check current figures."]
PATTERN = STANDARD
