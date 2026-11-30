"""ME Technical Paper III (Subject Specialisation Paper), Electrical Engineering, BCSE 2021 - real paper (PDF sent by the founder).
Standard pattern, same as the 2025 Electrical Engineering paper (the latest), so it is ADDED to the pattern.
Figures cropped from the paper: MCQ 11 (logic circuit), MCQ 15 (Thevenin circuit), MCQ 28 (thyristors sharing current),
short answer 2 (superposition circuit).
Fixed: MCQ 11 options were printed with broken overbars - retyped with ′ for NOT (key d is clear either way); MCQ 26 options
b and c said 'turrent' (current).
Replaced by new MCQs (marked new): 7 (shunt generator emf at a higher speed: 120 V only if flux stays constant, but in a
self-excited shunt machine the field current rises too, so 140 V is also defensible), 19 (series generator uses: 'aircraft'
and 'arc welding' cannot be confirmed, so 'all of the above' is doubtful).
Repeat (already in the bank, not loaded again; to be recorded as a 2021 appearance): MCQ 20 (cable capacitance when the
length is doubled = 2024 MCQ). Part I therefore has 29 MCQs, not padded.
Re-laid to the 2025 layout: Case I (22 small questions) and Case II (19 small questions) are grouped into 9 parts each by
theme; every printed sub-question keeps its printed marks (shown in square brackets), and each case still totals 50.
Assumptions in model answers: MCQ 4 reads 150 minutes a day; Case I part 5 reads the 75% operating factor as derating the
module output (the other reading, 125 modules and 187.5 kWh a day, is also accepted); Case II uses the demand load
(load factor 60%) to size breakers and the transformer, and 230/415 V for Bhutan's LV supply; Case II part 6 (energy
meter) gives no test time - one hour is assumed.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Electrical Engineering): BCSE 2021, batch 1"
GROUP_TAG = "elec2021"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "electrical-engineering-2025"
ADDS_TO_PAPER = True  # 2025 is the latest Electrical Engineering paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2021 Main Examination, Technical Paper III, Electrical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Electrical Engineering"
IMG = "/papers/me/tech3-elec-2021-"

MCQ = r"""[
{
"n": 1,
"stem": "ACSR conductor implies",
"opts": [
"All conductors surface treated and realigned.",
"Aluminum conductor steel reinforced.",
"Ariel-bundled cable steel reinforced.",
"Anodized Core smooth run."
]
},
{
"n": 2,
"stem": "A 25 kVA, single-phase transformer has 250 turns on the primary and 40 turns on the secondary winding. The primary is connected to 1500V, 50 Hz mains. The maximum flux in the core is",
"opts": [
"0.027 Wb",
"0.27 Wb",
"0.054 Wb",
"0.54 Wb"
]
},
{
"n": 3,
"stem": "In star connected system:",
"opts": [
"Line Current = √3 x Phase current",
"Phase Current = √3 x Line Current",
"Line Current = Phase Current",
"Line Voltage = Phase Voltage"
]
},
{
"n": 4,
"stem": "An electric heater is used for 150 minutes. The electricity bill for 30 days is 75 units. Calculate the power of the electric heater.",
"opts": [
"1.875 kW",
"1 kW",
"3 kW",
"187.5 kW"
]
},
{
"n": 5,
"stem": "Corona effect can be detected by",
"opts": [
"hissing sound.",
"faint luminous flow of bluish colour.",
"presence of ozone detected by odour.",
"All of the above."
]
},
{
"n": 6,
"stem": "Ten discs usually suggest that the transmission line voltage is",
"opts": [
"11 kV",
"33 kV",
"66 kV",
"132 kV"
]
},
{
"n": 7,
"stem": "A shunt generator running at 1000 rpm has generated emf of 100V. If the speed increases to 1200 rpm, the generated emf will be nearly",
"opts": [
"175",
"140",
"120",
"240"
]
},
{
"n": 8,
"stem": "Hopkinson test is conducted under which of the following condition?",
"opts": [
"No load",
"Full load",
"Half load",
"All of the above."
]
},
{
"n": 9,
"stem": "When Flemings Right Hand rule is used to find the direction of induced emf, the thumb points towards",
"opts": [
"opposite to the direction of motion of the conductor.",
"direction of motion of the conductor.",
"direction of induced emf.",
"direction of flux."
]
},
{
"n": 10,
"stem": "Creeping is the phenomenon which occur in",
"opts": [
"Voltmeter",
"Ammeter",
"Energy meter",
"Wattmeter"
]
},
{
"n": 11,
"stem": "The circuit of the given figure realizes which of the following functions?",
"opts": [
"X = AB̅ + A̅ B",
"X = AB + A̅ B̅",
"X = AB + AB",
"X = A̅B̅ + AB"
]
},
{
"n": 12,
"stem": "The 2’s complement of binary number 1010 is",
"opts": [
"0101",
"1010",
"0110",
"1110"
]
},
{
"n": 13,
"stem": "A relay on long transmission line is",
"opts": [
"Admittance relay",
"Reactance relay",
"Impedance relay",
"Ohm’s relay"
]
},
{
"n": 14,
"stem": "Which distribution system is more reliable?",
"opts": [
"Ring main system",
"Tree system",
"Radial system",
"All are equally reliable"
]
},
{
"n": 15,
"stem": "The Thevenin equivalent (Vth and Rth) between terminals A and B of the circuit given below is",
"opts": [
"99.96 V, 12 Ω",
"40 V, 7.2 Ω",
"66.67 V, 7.2 Ω",
"66.67 V, 12 Ω"
]
},
{
"n": 16,
"stem": "Which of the quantity consists of SI unit as Candela?",
"opts": [
"Velocity",
"Impulse",
"Luminous Intensity",
"Force"
]
},
{
"n": 17,
"stem": "Thin laminations are used in a machine in order to reduce",
"opts": [
"Eddy current losses",
"Hysteresis losses",
"Both 1 and 2",
"Copper losses"
]
},
{
"n": 18,
"stem": "The emf induced in the DC generator armature winding is",
"opts": [
"AC",
"DC",
"AC and DC",
"None of the above"
]
},
{
"n": 19,
"stem": "Series generators are used in which of the following applications?",
"opts": [
"Air crafts",
"Arc Welding",
"Used as boosters in DC distribution or transmission",
"All of the above"
]
},
{
"n": 20,
"stem": "When length of the cable is doubled, its capacitance C will be",
"opts": [
"One-fourth",
"One-half",
"Doubled",
"Unchanged"
]
},
{
"n": 21,
"stem": "Maximum power transfer capability of transmission line can be increased by",
"opts": [
"parallel transmission lines.",
"using series capacitance.",
"using bundled conductors.",
"All of the above."
]
},
{
"n": 22,
"stem": "Ferranti effect will not occur in which of the following transmission lines?",
"opts": [
"Long transmission lines",
"Short transmission lines",
"Medium transmission lines",
"All of the above."
]
},
{
"n": 23,
"stem": "Which of the following method is used for changing power factor from leading to lagging?",
"opts": [
"Shunt capacitor",
"Series capacitor",
"Shunt reactor",
"Any of the above"
]
},
{
"n": 24,
"stem": "Specified quantities of load bus are",
"opts": [
"P and Q",
"V and δ",
"P and δ",
"Q and V"
]
},
{
"n": 25,
"stem": "Find the number of strands of ACSR conductor for 4-layer transmission line?",
"opts": [
"1",
"7",
"37",
"29"
]
},
{
"n": 26,
"stem": "The skin effect shows that",
"opts": [
"the distribution of AC current is uniform through the cross section of the conductor.",
"turrent density is more at the center of the conductor.",
"turrent density is lower at the surface of the conductor.",
"current density is more at the surface of the conductor."
]
},
{
"n": 27,
"stem": "Surge impedance loading of a 3-phase, 400 kV transmission line is 400 Ω. The surge impedance loading is",
"opts": [
"400 MW",
"800 MW",
"1600 MW",
"200 MW"
]
},
{
"n": 28,
"stem": "Figure shows two thyristors rated 400 A sharing a load current. Current through T2 is 180A. Current through T1 will be",
"opts": [
"100 A",
"150 A",
"120 A",
"110 A"
]
},
{
"n": 29,
"stem": "Which following is a two terminal three-layer device?",
"opts": [
"BJT",
"Power diode",
"MOSFET",
"None of above"
]
},
{
"n": 30,
"stem": "A power MOSFET has three terminals called",
"opts": [
"Collector, emitter and gate",
"Drain, source and gate",
"Drain, source and base",
"Collector, emitter and base"
]
}
]
"""

KEY = {
    1: ("b", "ACSR = aluminium conductor steel reinforced."), 2: ("a", "Φm = V1/(4.44 f N1) = 1500/(4.44 × 50 × 250) ≈ 0.027 Wb."),
    3: ("c", "In star connection, line current = phase current (line voltage = √3 × phase voltage)."),
    4: ("b", "150 min a day × 30 days = 75 h; 75 kWh/75 h = 1 kW."), 5: ("d", "Corona gives a hissing sound, a faint violet-blue glow and ozone."),
    6: ("d", "A string of about ten discs (roughly 11 kV per disc) is typical of 132 kV lines."),
    8: ("b", "Hopkinson's (back-to-back) test runs two identical DC machines at full load."),
    9: ("b", "In Fleming's right-hand rule the thumb shows the motion of the conductor, the first finger the field and the middle finger the emf."),
    10: ("c", "Creeping is slow continuous rotation of an induction energy meter disc with no load."),
    11: ("d", "Top AND gets A′ and B′, bottom AND gets A and B: X = A′B′ + AB (XNOR)."), 12: ("c", "Invert 1010 → 0101, add 1 → 0110."),
    13: ("a", "The mho (admittance) relay is used for long lines: it is least affected by power swings."), 14: ("a", "A ring main can be fed from two sides, so it is the most reliable."),
    15: ("b", "Vth = 100 × 12/(8 + 10 + 12) = 40 V; Rth = 12 ∥ (8 + 10) = 7.2 Ω."), 16: ("c", "The candela is the SI unit of luminous intensity."),
    17: ("a", "Laminations reduce eddy current losses (hysteresis loss depends on the core material)."),
    18: ("a", "The emf induced in the armature conductors is alternating; the commutator rectifies it."),
    21: ("d", "P = V1V2 sin δ/X: parallel lines, series capacitors and bundled conductors all lower X."),
    22: ("b", "Short lines have negligible capacitance, so there is no Ferranti effect."),
    23: ("c", "A shunt reactor absorbs reactive power, moving the power factor from leading towards lagging."),
    24: ("a", "At a load (PQ) bus, P and Q are specified; |V| and δ are found."), 25: ("c", "Strands = 3n² − 3n + 1 with n = 4 layers (counting the centre strand): 37."),
    26: ("d", "Skin effect: AC current crowds towards the surface of the conductor."), 27: ("a", "SIL = V²/Zc = (400 kV)²/400 Ω = 400 MW."),
    28: ("b", "Equal voltage drops (equal thyristor drops assumed): I1 × 0.06 = 180 × 0.05, so I1 = 150 A."),
    29: ("b", "A power diode is a two-terminal device with three layers (P+, N− drift, N+)."), 30: ("b", "A MOSFET has drain, source and gate."),
}
FIX = {
    11: {"stem": "The circuit of the given figure realizes which of the following functions? (′ means NOT)",
         "opts": ["X = AB′ + A′B", "X = (AB)′ + A′B′", "X = (AB)′ + AB", "X = A′B′ + AB"], "image": IMG + "logic.png"},
    15: {"image": IMG + "thevenin.png"},
    26: {"opts": ["the distribution of AC current is uniform through the cross section of the conductor.", "current density is more at the center of the conductor.",
                  "current density is lower at the surface of the conductor.", "current density is more at the surface of the conductor."]},
    28: {"image": IMG + "thyristors.png"},
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "A separately excited DC generator gives an open-circuit emf of 220 V at 1000 rpm. With the field current kept constant, the open-circuit emf at 1200 rpm is",
            ["183 V", "220 V", "264 V", "317 V"], "c", "With constant flux, E ∝ N: 220 × 1200/1000 = 264 V."),
    new_mcq(2, T, "Which DC generator has a rising voltage characteristic and is used as a booster to make up the voltage drop in DC feeders?",
            ["Shunt generator", "Series generator", "Separately excited generator", "Differentially compounded generator"], "b",
            "In a series generator the field current is the load current, so voltage rises with load - used as a booster."),
    saq(1, T, "What is the difference between a DC shunt motor and a DC shunt generator? An 8-pole DC shunt generator with 778 wave-connected armature conductors and running at 500 rpm supplies a load of 12.5 Ω resistance at a terminal voltage of 250 V. The armature resistance is 0.24 Ω and the field resistance is 250 Ω. Find the armature current, the induced emf and the flux per pole. Show the circuit diagram. (5 marks)",
        [("Difference: generator converts mechanical to electrical energy, Ia = IL + Ish, E = V + IaRa; motor converts electrical to mechanical, IL = Ia + Ish, Eb = V − IaRa", 1),
         ("Circuit diagram: armature (with Ra) and shunt field across the terminals, load across the terminals", 1),
         ("IL = 250/12.5 = 20 A; Ish = 250/250 = 1 A; Ia = 21 A", 1), ("E = 250 + 21 × 0.24 = 255.04 V", 1),
         ("Wave winding A = 2: Φ = 60AE/(PZN) = 60 × 2 × 255.04/(8 × 778 × 500) ≈ 9.83 mWb", 1)],
        """Difference: a DC shunt generator converts mechanical energy into electrical energy; its armature current supplies both the load and the shunt field (Ia = IL + Ish) and the generated emf is greater than the terminal voltage (E = V + IaRa). A DC shunt motor converts electrical energy into mechanical energy; the supply current feeds both armature and field (IL = Ia + Ish) and the back emf is less than the terminal voltage (Eb = V − IaRa). The machine is the same; only the direction of energy flow differs.
Circuit: the armature (with its resistance Ra = 0.24 Ω) is connected across the terminals; the shunt field winding (250 Ω) is also connected across the terminals; the 12.5 Ω load is connected across the terminals.
Load current IL = 250/12.5 = 20 A; shunt field current Ish = 250/250 = 1 A; armature current Ia = 20 + 1 = 21 A.
Induced emf E = V + IaRa = 250 + 21 × 0.24 = 255.04 V.
For a wave winding, A = 2. E = PΦZN/(60A), so Φ = 60AE/(PZN) = (60 × 2 × 255.04)/(8 × 778 × 500) = 30,604.8/3,112,000 ≈ 0.00983 Wb ≈ 9.83 mWb."""),
    saq(2, T, "State Superposition Theorem. Find the current I for the circuit shown using the superposition theorem. (5 marks)",
        [("Statement: in a linear circuit with several sources, the current/voltage in any element is the algebraic sum of the responses to each source acting alone (other voltage sources shorted, current sources opened)", 1),
         ("10 V alone: the bottom wire shorts the outer nodes; 1 A flows in the 10 Ω branch and returns through the wire, so I′ = −1 A", 1),
         ("5 A alone: splits between 5 Ω and 2 Ω; 5 × 5/7 = 3.57 A through 2 Ω returns through the wire: I″ = +3.57 A", 1),
         ("2 V alone: 2/(5 + 2) = 0.286 A round the 5 Ω-2 Ω-wire loop: I‴ = +0.286 A", 1), ("I = −1 + 3.571 + 0.286 = 2.86 A (20/7 A) in the direction shown", 1)],
        """Superposition theorem: in a linear bilateral network with more than one independent source, the current through (or voltage across) any element equals the algebraic sum of the currents (or voltages) produced by each source acting alone, with every other ideal voltage source replaced by a short circuit and every ideal current source by an open circuit.
Reading the circuit: the left and right vertical wires are joined by the bottom wire that carries I (arrow from right to left), so the two outer nodes are at the same potential. The top branch is 10 Ω in series with the 10 V source (+ next to the resistor). The middle branch is 5 Ω from the left node to a junction M, the 5 A source from the left node into M, and 2 Ω plus the 2 V source (+ on the right) from M to the right node.
(1) 10 V alone (5 A open, 2 V shorted): the middle branch (5 + 2 Ω) is shorted by the bottom wire and carries nothing. Current 10/10 = 1 A leaves the + terminal, flows left through 10 Ω, and returns through the bottom wire from left to right. So I′ = −1 A.
(2) 5 A alone (both voltage sources shorted): 5 A enters M and divides between 5 Ω (back to the left node) and 2 Ω (to the right node). Current through 2 Ω = 5 × 5/(5 + 2) = 3.571 A, which returns from right to left through the bottom wire (the 10 Ω branch is shorted by the wire). I″ = +3.571 A.
(3) 2 V alone (10 V shorted, 5 A open): loop through the 2 V source, the bottom wire, 5 Ω and 2 Ω: current 2/7 = 0.286 A, leaving the + terminal into the right node and flowing right to left through the wire. I‴ = +0.286 A.
Total: I = −1 + 3.571 + 0.286 = 2.857 A ≈ 2.86 A (= 20/7 A) in the direction of the arrow (right to left).""", image=IMG + "superposition.png"),
    saq(3, T, "A transformer is rated at 100 kVA. At full load, its copper loss is 1200 W and its iron loss is 960 W. Calculate:\na) The efficiency at full load, unity power factor. (1 mark)\nb) The efficiency at half full load, 0.8 power factor. (1 mark)\nc) The load kVA at which maximum efficiency will occur. (1 mark)\nd) The maximum efficiency at 0.85 power factor, and the iron loss and copper loss in this case. (2 marks)",
        [("a) 100/(100 + 0.96 + 1.2) = 97.89%", 1), ("b) Output 40 kW; Cu loss = 1200 × 0.5² = 300 W; η = 40/(40 + 1.26) = 96.95%", 1),
         ("c) kVA = 100 × √(960/1200) = 89.44 kVA", 1), ("d) Output 89.44 × 0.85 = 76.03 kW; Cu loss = iron loss = 960 W; η = 76.03/(76.03 + 1.92) = 97.54%", 2)],
        """a) Full load, unity pf: output = 100 kW; losses = 1.2 + 0.96 = 2.16 kW; η = 100/102.16 = 97.89%.
b) Half load, 0.8 pf: output = 0.5 × 100 × 0.8 = 40 kW; copper loss = 1200 × 0.5² = 300 W; total losses = 300 + 960 = 1260 W; η = 40/41.26 = 96.95%.
c) Maximum efficiency occurs when copper loss = iron loss: load fraction x = √(960/1200) = 0.894, so load = 0.894 × 100 = 89.44 kVA.
d) At 89.44 kVA and 0.85 pf: output = 89.44 × 0.85 = 76.03 kW; iron loss = 960 W and copper loss = 960 W (equal at maximum efficiency); total losses = 1.92 kW; η max = 76.03/77.95 = 97.54%."""),
    saq(4, T, "What is a Buchholz relay? Which equipment is protected by it? Discuss its working principle. (5 marks)",
        [("Gas-actuated relay fitted in the pipe between the main tank and the conservator", 1), ("Protects oil-immersed transformers (and reactors) - usually above about 500 kVA - against internal faults", 1),
         ("Incipient faults: gas collects in the upper chamber, oil level falls, upper float tilts and closes the alarm circuit", 1.5),
         ("Severe faults: sudden oil surge towards the conservator tilts the lower float/flap and trips the circuit breakers; gas can be sampled to diagnose the fault", 1.5)],
        """A Buchholz relay is a gas-actuated protective relay fitted in the pipe connecting the main tank of an oil-immersed transformer to its conservator. It protects oil-filled transformers (and reactors), usually those above about 500 kVA, against internal faults such as winding insulation failure, core faults, inter-turn faults, loose connections and loss of oil.
Working: any internal fault heats and decomposes the oil, producing gas. With a slow (incipient) fault, gas bubbles rise towards the conservator and collect in the upper part of the relay chamber, pushing the oil level down; the upper float tilts and closes the alarm contacts. With a severe fault (short circuit), a large volume of gas is produced suddenly and drives a surge of oil through the pipe; this tilts the lower float or flap, closing the trip contacts that open the transformer's circuit breakers. Loss of oil also operates the floats. The collected gas can be tested to identify the type of fault. Limitations: it works only for faults below the oil level and is relatively slow (about 0.1 s or more)."""),
]
C1 = """CASE I
You are a newly selected electrical engineer in the Department of Renewable Energy, Ministry of Economic Affairs. The Department is on the verge of implementing one of the biggest Renewable Energy (RE) projects in the country through installation of a 50 kW Solar Photovoltaic (PV) Plant, essentially to augment the energy deficit during the lean (winter) season and also to diversify the energy sources. Your supervisor has entrusted you with the detailed project design works for the implementation of the project due to an acute shortage of staff in the office. With this task in your hand, please answer the following questions."""
C2 = """CASE II
The School Planning and Building Division under the Ministry of Education has a project to construct schools in various parts of the country. During the initial package, there was no plan to construct Multi-Purpose Halls (MPH) because of the budget constraint. However, the Ministry later decided to include an MPH in the same package only for selected schools. You have just joined the Division as an Electrical Engineer and are entrusted with preparing electrical designs and estimates for the MPH to be added to the project package. You are assigned as the Project Engineer looking after the construction of the school at Dotey in Paro. Answer the following questions to show your competence for the assignment. (Assume that the structure is the same for all the schools.) Data for the project:
1. LED tube light: 100 W each, output 80 lumen/watt
2. Exhaust fan (4 Nos.): 80 W each
3. Power point (8 Nos.): 2000 W each
The dimensions (L × B × H) of the hall as per the architectural drawing are 20 m × 10 m × 6 m.
Assume: lux level required 400 lux, maintenance factor (Mf) 0.6, utilisation factor (Uf) 0.7, load factor 60% and power factor 0.85.
Note: choose 3-phase if the connected load is more than 12 kW; if not, single phase."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("elec2021", 1, T, C1, items=[
    it("1. (i) What do you understand by the term Renewable Energy? Provide some examples of Renewable Energy in Bhutan. [2 marks] (ii) What are the basic components required for a solar PV system? [2 marks] (iii) What is the principle of solar photovoltaic conversion of solar energy? [1 mark]", 5,
       [("(i) Energy from naturally replenished sources (sun, water, wind, biomass) that are not exhausted by use; Bhutan examples: hydropower, solar PV, wind (Rubesa, Wangdue), biomass/biogas", 2),
        ("(ii) PV modules (array), mounting structure, DC combiner/protection, charge controller and battery (off-grid), inverter, AC distribution/protection, cables, earthing, meter", 2),
        ("(iii) Photovoltaic effect: photons free electrons in a semiconductor p-n junction; the junction field separates the charges, giving DC voltage and current", 1)],
       """(i) Renewable energy is energy from sources that are naturally replenished and not used up, such as sunlight, flowing water, wind, biomass and geothermal heat. Examples in Bhutan: hydropower (the main source), solar PV (solar home systems, rooftop and ground-mounted plants), wind (the pilot wind turbines at Rubesa, Wangdue Phodrang), and biomass/biogas and fuelwood.
(ii) Basic components: PV modules forming the array; mounting structures; DC cables, combiner box with fuses, isolators and surge protection; a charge controller and battery bank (for off-grid systems); an inverter to convert DC to AC; AC distribution board, protection and energy meter; and earthing and lightning protection.
(iii) Photovoltaic effect: when sunlight (photons) falls on a semiconductor p-n junction (silicon cell), photons with enough energy free electrons, creating electron-hole pairs. The built-in electric field at the junction separates them, so a voltage appears across the cell and a direct current flows through an external load."""),
    it("2. (i) What is meant by array and string in a solar PV system? [2 marks] (ii) What do you understand by the term solar irradiance? How is it measured, and what is its unit? [2 marks] (iii) Briefly explain how temperature affects the overall efficiency of a solar panel. [2 marks]", 6,
       [("(i) String: modules connected in series to reach the required voltage; array: strings connected in parallel (all modules of the plant) for the required power/current", 2),
        ("(ii) Irradiance: solar power received per unit area, W/m² (about 1000 W/m² at STC); measured with a pyranometer (or reference solar cell)", 2),
        ("(iii) Higher cell temperature lowers voltage (Voc) much more than current rises, so power/efficiency fall (about 0.3-0.5% per °C above 25 °C); cooling/ventilation helps", 2)],
       """(i) A string is a number of PV modules connected in series so that their voltages add up to the input voltage the inverter or charge controller needs. An array is the complete set of modules - several strings connected in parallel - that gives the required power and current of the plant.
(ii) Solar irradiance is the power of sunlight received per unit area of a surface, measured in watts per square metre (W/m²); standard test conditions use 1000 W/m². It is measured with a pyranometer (or a calibrated reference solar cell); the energy received over a day (irradiation/insolation) is given in kWh/m² per day.
(iii) As cell temperature rises, the band gap narrows: the short-circuit current rises slightly but the open-circuit voltage falls much more, so output power and efficiency drop - typically about 0.3-0.5% per °C above 25 °C for crystalline silicon. Panels on hot days can run 20-30 °C above ambient, so good ventilation behind the panels and cool sites improve output; Bhutan's cool climate is an advantage."""),
    it("3. (i) What is your consideration for the most appropriate site selection? Why? [2 marks] (ii) In which direction should the panel face for optimum exposure to the sun? [1 mark] (iii) What should be the tilt angle of the panel for optimum exposure to the sun in our context? Support your answer with appropriate reasons. [2 marks]", 5,
       [("(i) High irradiance and no shading from mountains/trees/buildings, suitable stable land (not landslide/flood prone, not prime farmland/forest), near the grid/substation and road, low dust, south-facing open slope", 2),
        ("(ii) Facing true south (Bhutan is in the northern hemisphere)", 1),
        ("(iii) Tilt about equal to latitude (Bhutan about 27-28° N) for best year-round yield; steeper (about 35-40°) to favour winter output, the purpose of this plant", 2)],
       """(i) Site selection: good solar resource (high irradiance, many sunny hours, especially in winter); no shading from mountains, ridges, trees or buildings, especially in the morning and afternoon of winter when the sun is low; enough stable, preferably gently south-facing land that is not prone to landslides or floods and is not prime agricultural or forest land; close to an existing grid line or substation and to a road, to reduce cost and losses; low dust; and clear land ownership. These maximise energy yield and reduce cost and risk.
(ii) In Bhutan (northern hemisphere) panels should face true south, where the sun is at noon.
(iii) For maximum yearly energy the tilt should be about equal to the site latitude - Bhutan lies at about 26.7-28.3° N, so about 27-28°. Because this plant is meant to cover the winter deficit, when the sun is lower in the sky, a steeper tilt of about latitude + 10-15° (about 35-40°) gives more winter output and also helps rain and snow slide off."""),
    it("4. (i) What is the difference between monocrystalline and polycrystalline solar modules? [2 marks] (ii) Of these two kinds of modules, which one would you prefer? Why? [2 marks] (iii) What solar module wattage rating would you choose for the above project? Why? [2 marks]", 6,
       [("(i) Mono: cut from a single crystal, uniform black, higher efficiency (about 19-23%), costlier; poly: many crystals, bluish speckled, lower efficiency (about 15-18%), cheaper", 2),
        ("(ii) Preference with reason (e.g. monocrystalline: more power per area where land is scarce, better in low light/heat, prices now close)", 2),
        ("(iii) A reasonable modern rating (e.g. 400-550 Wp mono) with reason: fewer modules, less mounting/cabling/labour, easier to fit inverter string sizes, available in the market", 2)],
       """(i) Monocrystalline modules use cells cut from a single silicon crystal: uniform dark/black colour, rounded-corner cells, higher efficiency (about 19-23%), better performance in low light and heat, longer life, but historically more expensive. Polycrystalline modules use cells cast from many silicon crystals: bluish, speckled look, lower efficiency (about 15-18%), slightly poorer high-temperature performance, but cheaper.
(ii) I would prefer monocrystalline modules: land in Bhutan's mountainous terrain is limited, so more watts per square metre matters; they perform better in low light and in winter conditions; and their price is now close to polycrystalline. (Polycrystalline could be chosen where cost is the main constraint and land is plentiful.)
(iii) I would choose about 400 Wp monocrystalline modules (any modern 400-550 Wp module is reasonable): higher-wattage modules mean fewer modules, less mounting structure, cabling, connectors and labour, and they are widely available and easy to arrange into strings that match the inverter."""),
    it("5. (i) With your chosen wattage rating of the solar module, calculate how many modules you would require to achieve 50 kW installed capacity. Assume a 75% module operating factor and no other losses. What will be the energy produced in a day if the average sunshine is 5 hours a day? [3 marks] (ii) What device are you going to use to convert DC power into AC power? What should be the device rating for the above system? [2 marks]", 5,
       [("(i) With 400 Wp modules: effective output 0.75 × 400 = 300 W; N = 50,000/300 ≈ 167 modules", 1.5),
        ("(i) Energy = 50 kW × 5 h = 250 kWh per day (if 125 modules of 50 kWp are taken: 50 × 0.75 × 5 = 187.5 kWh - accept with clear reasoning)", 1.5),
        ("(ii) Inverter (grid-tied, three-phase, MPPT); rating about 50 kW (50-60 kVA, or e.g. two 25 kW string inverters)", 2)],
       """(i) With 400 Wp modules and a 75% operating factor, each module delivers about 0.75 × 400 = 300 W. Number of modules = 50,000/300 = 166.7, so 167 modules (about 66.8 kWp of modules). Energy per day = 50 kW × 5 h = 250 kWh. (If instead 125 modules of 400 Wp = 50 kWp are installed and the 75% factor is applied to the output, the energy is 50 × 0.75 × 5 = 187.5 kWh per day.)
(ii) An inverter converts DC to AC - for this plant a grid-tied, three-phase inverter with maximum power point tracking (MPPT), anti-islanding protection and grid synchronisation. Its rating should match the plant's AC output: about 50 kW (50-60 kVA, three-phase, 415 V), either one central inverter or, for example, two 25 kW string inverters for redundancy."""),
    it("6. (i) How is DC power different from AC power? [2 marks] (ii) What is power factor in an AC circuit? What causes poor power factor? How can we improve power factor? [3 marks]", 5,
       [("(i) DC flows in one direction at constant magnitude (batteries, PV); AC reverses periodically (50 Hz sine), easily transformed in voltage, used for transmission/distribution", 2),
        ("(ii) pf = cos φ = P/S (real/apparent power)", 1), ("Causes: inductive loads - induction motors (lightly loaded), transformers, chokes/ballasts, arc furnaces", 1),
        ("Improvement: capacitor banks, synchronous condensers/over-excited synchronous motors, phase advancers, correct motor sizing", 1)],
       """(i) DC (direct current) flows in one direction only with constant (or nearly constant) magnitude - produced by PV modules, batteries and rectifiers; it has no frequency and no reactive power. AC (alternating current) reverses direction periodically, following a sine wave (50 Hz in Bhutan); its voltage can be raised and lowered easily with transformers, so it is used for transmission and distribution and by most appliances. That is why the PV plant needs an inverter.
(ii) Power factor is the cosine of the phase angle between voltage and current, i.e. the ratio of real power to apparent power: pf = cos φ = P/S (kW/kVA). Poor (lagging) power factor is caused by inductive loads: induction motors (especially lightly loaded), transformers on light load, fluorescent chokes and ballasts, welding sets and arc furnaces. It is improved by shunt capacitor banks (fixed or automatic), synchronous condensers or over-excited synchronous motors, phase advancers on induction motors, and avoiding oversized or idle-running motors."""),
    it("7. (i) What is meant by the Capacity Utilisation Factor (CUF) of a solar power plant? [1 mark] (ii) What is the solar PV fill factor? Demonstrate it with a current (I) and voltage (V) curve. [3 marks] (iii) What is the purpose of a battery in a solar PV system? What is the most common type of solar PV battery in the market today, and how are they usually rated? [2 marks]", 6,
       [("(i) CUF = actual energy generated in a year/(installed capacity × 8760 h) × 100% (typically 15-20% for solar)", 1),
        ("(ii) FF = (Vmp × Imp)/(Voc × Isc), about 0.7-0.85; I-V curve with Isc, Voc and the maximum power point; ratio of the two rectangles shows the 'squareness'", 3),
        ("(iii) Stores energy for night/cloudy days and stabilises supply; common types: deep-cycle lead-acid (VRLA/tubular) and lithium-ion (LiFePO4); rated in ampere-hours at a voltage (e.g. 12 V, 150 Ah at C10) or kWh, with depth of discharge and cycle life", 2)],
       """(i) CUF is the ratio of the actual energy a plant produces in a year to the energy it would produce if it ran at its full rated capacity all year: CUF = annual energy (kWh)/(installed capacity (kW) × 8760 h) × 100%. Solar plants typically have a CUF of about 15-20%.
(ii) The fill factor measures how 'square' the I-V curve of a cell or module is: FF = Pmax/(Voc × Isc) = (Vmp × Imp)/(Voc × Isc). On the I-V curve (current on the vertical axis, voltage on the horizontal axis) the curve starts at the short-circuit current Isc at V = 0, stays nearly flat, then bends down at the 'knee' to zero current at the open-circuit voltage Voc. The maximum power point (Vmp, Imp) lies at the knee. FF is the area of the rectangle Vmp × Imp divided by the area of the rectangle Voc × Isc; good crystalline modules have FF of about 0.75-0.85. A low FF indicates high series resistance or low shunt resistance.
(iii) A battery stores surplus energy produced during sunshine so that power is available at night and on cloudy days, and it stabilises the supply in off-grid systems. The most common types are deep-cycle lead-acid batteries (flooded tubular, VRLA/AGM/gel), and increasingly lithium-ion (lithium iron phosphate, LiFePO4). They are rated by capacity in ampere-hours at a nominal voltage and discharge rate (e.g. 12 V, 150 Ah at C10) or in kWh, together with depth of discharge and cycle life."""),
    it("8. Explain and illustrate with a schematic diagram a typical off-grid solar PV plant system (from source to the load).", 5,
       [("Correct order: PV array → DC combiner box (fuses, isolator, SPD) → charge controller (MPPT/PWM) → battery bank → off-grid inverter → AC distribution board → loads (DC loads from the controller)", 3),
        ("Function of each block explained", 1), ("Protection and earthing (fuses/MCBs, isolators, SPD, earthing) shown", 1)],
       """Schematic (source to load): PV array → DC combiner/junction box (string fuses, DC isolator, surge protection device) → charge controller (MPPT or PWM) → battery bank → off-grid (stand-alone) inverter → AC distribution board (MCBs, RCD) → AC loads. DC loads may be fed directly from the charge controller's load terminals.
Working: the PV array converts sunlight into DC electricity. The combiner box joins the strings and provides protection. The charge controller tracks the maximum power point and charges the battery correctly, preventing overcharge and deep discharge. The battery stores energy for night and cloudy periods. The inverter converts the battery's DC into 230 V, 50 Hz AC for the loads, and the distribution board distributes and protects the circuits. The whole system has DC and AC protective devices, equipment earthing and lightning/surge protection; a backup generator may be added."""),
    it("9. (i) How will you explain and convince the general public why we need to switch to renewable energy, particularly solar? [3 marks] (ii) Why do you think renewable energy (other than hydropower) in Bhutan has not picked up as it should? What measures would you propose for a smooth and successful transition to renewable energy (especially solar and wind) in Bhutan? [4 marks]", 7,
       [("(i) Arguments: clean, free and inexhaustible; fills the winter gap when hydro output is low and reduces imports; energy security and diversification; falling costs and savings (rooftop); climate commitments; jobs; simple language and demonstration projects", 3),
        ("(ii) Reasons: cheap and abundant hydropower and low tariffs, high upfront cost, land/terrain constraints, intermittency and storage cost, limited incentives/policy framework and private participation, limited technical skills and data", 2),
        ("(ii) Measures: clear targets and incentives (feed-in tariff, net metering, PPAs, tax relief), attract private/FDI investment, grid integration studies and storage, rooftop and hybrid programmes, capacity building, awareness, resource mapping", 2)],
       """(i) I would explain in simple terms, with demonstration projects and local examples, that: solar energy is clean, free and will never run out; Bhutan's hydropower output falls sharply in winter when rivers are low, while winter days are sunny, so solar fills the gap and reduces costly electricity imports; diversifying sources improves energy security against climate change affecting river flows; solar costs have fallen greatly, and rooftop systems can cut household and business bills; it supports Bhutan's carbon-neutral commitment; and it creates local jobs.
(ii) Reasons renewables other than hydropower have been slow: hydropower is abundant and cheap, so tariffs are low and solar/wind look uncompetitive; high upfront investment; steep terrain and limited flat land; variable output that needs storage or backup; an incomplete framework of incentives and procedures for private developers; limited technical skills, resource data and awareness.
Measures: set clear targets and an enabling policy with incentives (feed-in tariffs, net metering for rooftops, long-term power purchase agreements, tax and duty exemptions); attract private and foreign investment through transparent licensing; carry out solar and wind resource mapping and grid integration studies, and plan hybrid hydro-solar operation and storage; promote rooftop solar on public buildings; build local technical capacity; and run public awareness programmes."""),
])
Q += case("elec2021", 2, T, C2, items=[
    it("1. (i) As an Electrical Engineer, what are the minimum requirements you would include in your wiring design to make it an easy reference while executing? [2 marks] (ii) What is meant by a distribution board? [1 mark] (iii) What is a busbar? [1 mark]", 4,
       [("(i) Layout drawing with positions of lights, fans, sockets, switches and DB; circuit/single-line diagram; load schedule; cable sizes/types and routes; protective device ratings; earthing details; legend of symbols; specifications/BOQ", 2),
        ("(ii) Enclosure that receives the incoming supply and divides it into final circuits, each with its protective device (MCB/fuse, RCD), plus busbars, isolator and neutral/earth links", 1),
        ("(iii) Busbar: thick copper/aluminium bar or strip that collects and distributes current to several circuits in a switchboard/DB or substation", 1)],
       """(i) The wiring design should include: an electrical layout drawing showing the positions of all light fittings, fans, socket outlets, switches and the distribution boards; circuit wiring and single-line diagrams of the DBs; a load schedule (circuit number, load, phase allocation); cable and conduit sizes, types and routes; ratings and types of MCBs, RCCBs and isolators; earthing and lightning protection details; a legend of symbols; and technical specifications and the bill of quantities.
(ii) A distribution board is an enclosure that receives the incoming supply (through a main switch/isolator) and divides it into several final sub-circuits, each protected by its own MCB or fuse (and RCD), with busbars and neutral and earth links.
(iii) A busbar is a thick, rigid strip or bar of copper or aluminium in a switchboard, distribution board or substation that collects current from incoming circuits and distributes it to several outgoing circuits."""),
    it("2. (i) What is luminous flux? Mention its SI unit. Calculate the number of luminaires (N) required. [4 marks] (ii) Why are LEDs preferred over ordinary bulbs? Which type of MCB is suitable for LED lighting? [2 marks]", 6,
       [("(i) Luminous flux: total light output of a source as perceived by the eye; unit lumen (lm)", 1),
        ("(i) Lumens per fitting = 100 × 80 = 8000 lm; required flux = E × A/(Uf × Mf) = 400 × 200/(0.7 × 0.6) ≈ 190,476 lm", 2),
        ("(i) N = 190,476/8000 = 23.8 → 24 luminaires", 1),
        ("(ii) LEDs: higher efficacy (less energy), long life, little heat, instant start, no mercury, durable; MCB: Type B for lighting circuits (Type C where many LED drivers give high inrush current)", 2)],
       """(i) Luminous flux is the total quantity of light emitted by a source per second, weighted for the sensitivity of the human eye; its SI unit is the lumen (lm).
Area of the hall A = 20 × 10 = 200 m². Lumens from one fitting = 100 W × 80 lm/W = 8000 lm.
Total flux required = E × A/(Uf × Mf) = 400 × 200/(0.7 × 0.6) = 80,000/0.42 ≈ 190,476 lm.
N = 190,476/8000 = 23.8, so 24 luminaires (for example, 4 rows of 6).
(ii) LEDs are preferred because they give much more light per watt (lower energy bills), last many times longer, produce little heat, start instantly, contain no mercury, are robust and are available in many forms. For lighting circuits a Type B MCB (trips at 3-5 times rated current) is normally suitable; where many LED drivers on one circuit cause high inrush currents, a Type C MCB is used to avoid nuisance tripping."""),
    it("3. (i) What do you understand by connected load and demand load? Calculate the total connected load and the demand load. [3 marks] (ii) What is voltage? What are the supply voltages for single-phase and three-phase systems used in Bhutan? [2 marks]", 5,
       [("(i) Connected load: sum of ratings of all equipment connected; demand load: load actually drawn at a time (connected load × demand/load factor)", 1),
        ("(i) Connected: lights 24 × 100 = 2400 W + fans 4 × 80 = 320 W + power points 8 × 2000 = 16,000 W = 18.72 kW", 1), ("(i) Demand = 0.6 × 18.72 = 11.23 kW", 1),
        ("(ii) Voltage: potential difference (work done per unit charge) that drives current, unit volt; Bhutan LV: 230 V single-phase, 415 V three-phase, 50 Hz", 2)],
       """(i) Connected load is the sum of the rated powers of all equipment connected to the installation. Demand load is the maximum load actually drawn at any time, because not everything runs together at full rating; it is found by multiplying the connected load by the demand (here load) factor.
Connected load: lights 24 × 100 = 2400 W; exhaust fans 4 × 80 = 320 W; power points 8 × 2000 = 16,000 W. Total = 18,720 W = 18.72 kW.
Demand load = 18.72 × 0.6 = 11.23 kW.
(ii) Voltage is the electrical potential difference between two points - the work done per unit charge in moving a charge between them - which drives current through a circuit; its unit is the volt (V). In Bhutan, low-voltage supply is 230 V single-phase (phase to neutral) and 415 V three-phase (phase to phase), at 50 Hz."""),
    it("4. (i) Which phase system is suitable for the load you have calculated? Calculate the rating of the circuit breaker in amperes (the supply voltage will depend on the phase system you have chosen). [3 marks] (ii) Differentiate between single-phase and three-phase supply systems. [2 marks]", 5,
       [("(i) Connected load 18.72 kW > 12 kW → three-phase, 415 V", 1),
        ("(i) I = P/(√3 × VL × pf) = 11,232/(√3 × 415 × 0.85) ≈ 18.4 A → 20 A TP MCB (on connected load 30.6 A → 32 A also accepted with reasoning)", 2),
        ("(ii) Single-phase: one phase + neutral, 230 V, pulsating power, small loads/houses; three-phase: three phases 120° apart, 415 V, constant power, more power with less conductor, self-starting motors, industries/large buildings", 2)],
       """(i) The connected load is 18.72 kW, more than 12 kW, so a three-phase (415 V, 4-wire) supply is chosen.
Current based on the demand load: I = P/(√3 × VL × pf) = 11,232/(√3 × 415 × 0.85) = 11,232/611 ≈ 18.4 A. The next standard rating is a 20 A triple-pole (or 4-pole) MCB. (If the breaker is sized on the full connected load, I = 18,720/611 ≈ 30.6 A and a 32 A breaker is chosen.)
(ii) Single-phase: one phase conductor and a neutral, 230 V; power pulsates at twice the supply frequency; suitable for homes and small loads; simpler and cheaper. Three-phase: three phase conductors (plus neutral) with voltages 120° apart, 415 V between phases; delivers constant power, carries more power with less conductor material, runs self-starting three-phase motors efficiently; used for large buildings, industries and for transmission and distribution."""),
    it("5. (i) In the earlier design calculation (excluding the MPH), the total load was found to be 100 kW. What is the total connected load and demand load including the MPH? What would be the breaker ampere rating of the main distribution board? Which circuit breaker would you use as per your calculation, and why? [3 marks] (ii) As per the requirement of the power company, a distribution transformer is required to be installed for the load calculated. Compute the kVA rating of the transformer, taking the power factor as 0.85. Why are transformers rated in kVA? Describe the working principle of a transformer. [4 marks]", 7,
       [("(i) Connected = 100 + 18.72 = 118.72 kW; demand = 0.6 × 118.72 = 71.23 kW", 1),
        ("(i) I = 71,232/(√3 × 415 × 0.85) ≈ 116.6 A → 125 A; use an MCCB (current beyond the usual MCB range, adjustable trip, higher breaking capacity)", 2),
        ("(ii) kVA = 71.23/0.85 ≈ 83.8 kVA → next standard size, e.g. 100 kVA", 1.5),
        ("(ii) kVA because copper loss depends on current and iron loss on voltage, not on the load power factor, which the maker does not know", 1),
        ("(ii) Working principle: mutual induction - alternating flux from the primary links the secondary and induces emf; V1/V2 = N1/N2", 1.5)],
       """(i) Total connected load = 100 + 18.72 = 118.72 kW. Demand load = 0.6 × 118.72 = 71.23 kW.
Main DB current = 71,232/(√3 × 415 × 0.85) = 71,232/611 ≈ 116.6 A, so a 125 A breaker. I would use a moulded case circuit breaker (MCCB, 4-pole): currents of this size are at or beyond the normal MCB range, and an MCCB has adjustable overload and short-circuit settings and a higher breaking capacity, suitable for a main board.
(ii) Transformer rating = demand kW/pf = 71.23/0.85 ≈ 83.8 kVA, so the next standard size (for example 100 kVA) is chosen.
Transformers are rated in kVA because their losses - copper loss (depends on current) and iron loss (depends on voltage) - and therefore their heating depend on volt-amperes, not on the power factor of the load, which the manufacturer does not know.
Working principle: a transformer works on mutual (electromagnetic) induction. An alternating voltage applied to the primary winding drives an alternating current that sets up an alternating flux in the laminated iron core. This flux links the secondary winding and induces an emf in it (Faraday's law), with V1/V2 = N1/N2. The power is transferred from one circuit to the other at the same frequency without electrical connection."""),
    it("6. (i) Ten 100 W LED bulbs are used for 8 hours every day for 30 days. Find the cost of electricity to be paid to the power company if the rate is Nu 2.50 per unit and the first 100 units of energy are free. [3 marks] (ii) An energy meter is designed to make 80 revolutions of the disc per unit of energy consumed. The load is carrying 30 A at 230 V and 0.85 power factor. Find the percentage error if the meter actually makes 467 revolutions. Also state whether the meter runs slow or fast. [4 marks]", 7,
       [("(i) Energy = 10 × 100 × 8 × 30 = 240 kWh", 1), ("(i) Chargeable = 240 − 100 = 140 units; cost = 140 × 2.50 = Nu 350", 2),
        ("(ii) P = 230 × 30 × 0.85 = 5.865 kW; in 1 hour (assumed) energy = 5.865 kWh → expected revolutions = 5.865 × 80 = 469.2", 2),
        ("(ii) Error = (467 − 469.2)/469.2 × 100 ≈ −0.47%; the meter runs slow", 2)],
       """(i) Energy used = 10 × 100 W × 8 h × 30 days = 240,000 Wh = 240 kWh (units). The first 100 units are free, so chargeable energy = 140 units. Cost = 140 × Nu 2.50 = Nu 350.
(ii) Power = V I cos φ = 230 × 30 × 0.85 = 5865 W = 5.865 kW. Taking the test period as one hour (the question gives no time), true energy = 5.865 kWh, so the correct number of revolutions = 5.865 × 80 = 469.2.
Percentage error = (actual − correct)/correct × 100 = (467 − 469.2)/469.2 × 100 ≈ −0.47%. The meter records less than the true energy, so it runs slow."""),
    it("7. What is earthing? Why is it important to have earthing? What are the types of earthing? Draw a few differences between earthing and grounding. How is a lightning arrester different from a surge arrester?", 5,
       [("Earthing: connecting non-current-carrying metal parts to the general mass of earth through a low-resistance path", 1),
        ("Importance: safety from electric shock, operates protective devices quickly on earth faults, protects equipment and buildings, discharges lightning/static, stabilises voltage", 1),
        ("Types: plate, pipe, rod, strip/wire and chemical earthing", 1),
        ("Earthing (equipment/body to earth, for safety) vs grounding (system neutral/current-carrying part to earth, for system protection and balance)", 1),
        ("Lightning arrester: at line entries/substations/buildings, diverts direct lightning strokes and very high surges to earth; surge arrester/SPD: protects equipment against lower switching and induced surges inside installations", 1)],
       """Earthing means connecting the non-current-carrying metal parts of equipment and installations (frames, enclosures, conduits) to the general mass of the earth through a low-resistance conductor and electrode.
Importance: it protects people from electric shock if insulation fails; it gives fault current a low-resistance path so that fuses, MCBs and RCDs operate quickly; it protects equipment and buildings from damage and fire; it discharges lightning and static charges safely; and it keeps system voltages stable with respect to earth.
Types: plate earthing, pipe earthing, rod earthing, strip or wire earthing, and chemical (maintenance-free) earthing.
Earthing vs grounding (as usually distinguished): earthing connects the non-current-carrying metal body of equipment to earth for the safety of people; grounding connects a current-carrying part of the system - usually the neutral of a transformer or generator - to earth for system protection and to keep the voltage balanced. Earthing is usually shown by green (green-yellow) conductors; grounding conductors are often black.
A lightning arrester is installed where lines enter substations or on structures and diverts direct lightning strokes and very high-voltage surges to earth to protect the system. A surge arrester (surge protection device) protects equipment against lower-level surges from switching or induced lightning, and is fitted inside installations at distribution boards and equipment."""),
    it("8. (i) What are RCCB and ELCB? Which is better to use in wiring, and why? [2 marks] (ii) What are some of the commonly used wiring systems in Bhutan? Which type of wiring system gives more mechanical and fire protection? [2 marks] (iii) What is meant by voltage grading of cables? What is the difference between a wire and a cable? [2 marks]", 6,
       [("(i) RCCB: residual current circuit breaker - trips when phase and neutral currents differ (leakage); ELCB (voltage type): senses voltage on the earth conductor; RCCB better - detects leakage directly, independent of earth wire integrity, sensitive (30 mA)", 2),
        ("(ii) PVC conduit (surface/concealed), casing-capping, batten/cleat, metal conduit; metal (steel) conduit wiring gives most mechanical and fire protection", 2),
        ("(iii) Grading: distributing dielectric stress more uniformly in the insulation (capacitance or intersheath grading); wire = single conductor (bare or insulated); cable = one or more insulated conductors with sheath/armour", 2)],
       """(i) An RCCB (residual current circuit breaker) compares the currents in the phase and neutral conductors and trips when they differ by more than a set value (e.g. 30 mA), i.e. when current leaks to earth. An ELCB (earth leakage circuit breaker, usually the older voltage-operated type) senses the voltage rise on the earth conductor caused by leakage. The RCCB is better: it detects leakage current directly, works even if the earth conductor is broken or a person touches a live part, and is very sensitive, so it protects against shock and fire; voltage-type ELCBs are obsolete.
(ii) Common wiring systems in Bhutan: PVC conduit wiring (surface or concealed in walls - the most common in new buildings), casing and capping, batten (cleat) wiring in older or temporary buildings, and metal conduit wiring. Metal (steel) conduit wiring gives the most mechanical and fire protection.
(iii) Voltage grading of a cable means distributing the electric (dielectric) stress more uniformly through the insulation, so that the insulation is used efficiently, by capacitance grading (layers of different permittivity) or intersheath grading. A wire is a single conductor, bare or insulated; a cable is one or more insulated conductors together in an outer protective sheath (and possibly armour)."""),
    it("9. (i) The school authority is considering a vertical extension of the MPH to host a central library. What will be your design considerations? If the connected load for the library is calculated to be 20 kW, what is the new total load of the MPH? Is the existing transformer rating sufficient to carry the additional load safely? [3 marks] (ii) To safely withstand the new load, what must be the circuit breaker rating of the sub-distribution board of the MPH? Mention whether the existing breaker can withstand the additional load. [2 marks]", 5,
       [("(i) Considerations: lighting level for reading (about 300-500 lux), sockets for computers, separate sub-DB/circuits, cable sizes, earthing, emergency lighting, fire alarm, structural/load and future margin", 1),
        ("(i) MPH connected = 18.72 + 20 = 38.72 kW (demand 23.23 kW); school demand = 0.6 × 138.72 = 83.23 kW → 97.9 kVA: a 100 kVA transformer is almost fully loaded - no safe margin, so upgrade to the next size", 2),
        ("(ii) I = 23,232/(√3 × 415 × 0.85) ≈ 38 A → 40 A TP MCB; the existing 20 A breaker cannot carry the new load", 2)],
       """(i) Design considerations for the library floor: adequate lighting for reading (about 300-500 lux, glare-free LED fittings), enough socket outlets for computers and equipment, a separate sub-distribution board and circuits, correct cable sizing and protection (MCBs, RCCBs), earthing, emergency and exit lighting, fire detection and alarm, lightning protection, the effect on the existing supply cables and transformer, and a margin for future load.
New MPH connected load = 18.72 + 20 = 38.72 kW; demand load = 0.6 × 38.72 = 23.23 kW.
Whole school: connected = 100 + 38.72 = 138.72 kW; demand = 0.6 × 138.72 = 83.23 kW; kVA = 83.23/0.85 ≈ 97.9 kVA. A 100 kVA transformer would be loaded to about 98% with no safety margin for growth, so it is not adequate for safe operation; the next standard size should be used (or the transformer should have been chosen with margin from the start).
(ii) MPH sub-DB current = 23,232/(√3 × 415 × 0.85) = 23,232/611 ≈ 38.0 A, so a 40 A triple-pole (4-pole) MCB is required. The existing 20 A breaker cannot withstand the additional load; it would trip on overload and must be replaced, together with checking the cable size."""),
])
PATTERN = STANDARD
