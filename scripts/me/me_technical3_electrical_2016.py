"""ME Technical Paper III (Subject Specialisation Paper), Electrical / Electrical & Electronics Engineering, BCSE 2016 - real
paper (PDF sent by the founder), held on 2 October 2016. Standard pattern, same as the 2025 Electrical Engineering paper (the
latest), so it is ADDED to the pattern.
Layout: the 2016 paper already matches the latest layout - 30 MCQs, 4 short answers of 5 marks, Case 1 (10 questions:
2 + 6 + 5 + 7 + 5 + 6 + 3 + 3 + 3 + 10 = 50 marks) or Case 2 (5 questions: 30 + 2 + 5 + 8 + 5 = 50 marks), as printed.
Re-laid (marks only, no content change): short answer 1 printed parts a)-c) without marks - set as 1.5 + 1.5 + 2;
short answer 4 (one printed question with three asks) is set out as parts a) causes (2), b) merits (1.5), c) methods (1.5)
with a lead-in line. Case parts printed a)-j) are numbered 1.-10. (Case 2: 1.-5.) as in the other modules; the sub-parts of
Case 2 question 1 keep (i)-(iii).
The automatic parse of this paper was wrong; all 30 MCQs were typed again from the PDF (Omega signs, degree signs and units
restored: MCQ 10 'M' -> 'MΩ', 16 '30' -> '30°', 21 '1 k' -> '1 kΩ', 30 options in Ω; short answer 3 'Ω/km').
Figure cropped from the paper: MCQ 30 (ladder network with R between C and D) - tech3-electrical-2016-ladder.png; labels
read: 2 Ω (C side), 2 Ω (A side), 3 Ω shunt, R, terminals A, B, C, D.
Fixes: MCQ 11 'constant real and reactive drawn' -> 'constant real and reactive power drawn'.
Replaced by new MCQs (marked new): 3 (phase sequence 'shown in the figure': the figure is only a delta connection of three
lines, which cannot show a phase sequence - no option can be confirmed), 12 (shunt reactor 50 MVAR at 400 kV operated at 350
kV absorbs 50 x (350/400)^2 = 38.3 MVAR - none of the options matches), 24 (power factor of an alternator 'determined by its'
load or excitation: both are defensible - load for an isolated machine, excitation on an infinite bus).
Repeat (already live for Electrical Engineering, not loaded again; to be recorded as a 2016 appearance): MCQ 15 (plug setting
multiplier, 2000 A, 50%, CT 400:5). Part I therefore has 29 MCQs, not padded.
Similar but kept: MCQ 14 (frequency of instantaneous power of a water boiler on 50 Hz; a live NEW question written by Claude
in the 2018 batch asks the same idea for 'a resistive load' - the 2016 item is the real RCSC question), MCQ 6 (complete set
of universal gates; live questions ask 'which is a universal gate'), MCQ 18 (40 W and 60 W lamps in series; a live question
uses 100 W and 40 W at 230 V).
Assumptions in model answers: Case 1 question 1 takes the household demand without diversity (150,000 x 2.5 kW) plus the five
SEZs at 250 MW each (total maximum demand 1625 MW) and applies the 60% load factor to the total for average demand and energy;
question 2 takes 'gross annual energy' as continuous full-output running for 8760 h (a run-of-river plant will in practice
give less in the dry season) and reads the 'standby capacity' as total demand minus plant capacity; question 5 uses the rule
of thumb of about 1 kV per 1.6 km (1 kV per mile) of line, giving 400 kV; question 8 applies the cost per MW to the capacity
from question 2 (1442.3 MW) and reads 'value in the 25th year' as the book value after 25 years. Case 2 question 1 asks for
drawings: the model answers describe the layouts in words (equipment in order from the 66 kV incomer to the 11 kV feeders).
Typical earth resistance values in Case 2 question 5 are common guide values (they differ between codes and utilities) -
FLAGGED for an expert to confirm against the Bhutan Electricity Authority / BPC practice.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Electrical Engineering): BCSE 2016, batch 1"
GROUP_TAG = "ee2016"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "electrical-engineering-2025"
ADDS_TO_PAPER = True  # 2025 is the latest Electrical Engineering paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2016 Main Examination, Technical Paper III, Electrical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Electrical Engineering"
IMG = "/papers/me/tech3-electrical-2016-"

MCQ = r"""[
{"n": 1, "stem": "A list of relays and the power system components protected by the relays are given in Col-A and Col-B respectively. Choose the correct match from the choices given below.\nCol-A: P. Distance relay; Q. Under frequency relay; R. Differential relay; S. Buchholz relay\nCol-B: 1. Transformers; 2. Turbines; 3. Busbars; 4. Shunt capacitors; 5. Alternators; 6. Transmission lines",
 "opts": ["P-6, Q-5, R-3, S-1", "P-4, Q-3, R-2, S-1", "P-5, Q-2, R-1, S-6", "P-6, Q-4, R-5, S-3"]},
{"n": 2, "stem": "The rated voltage of a 3-phase power system is given as", "opts": ["rms phase voltage", "peak phase voltage", "rms line to line voltage", "peak line to line voltage"]},
{"n": 3, "stem": "The phase sequence of the 3-phase system shown in the figure is", "opts": ["RYB", "RBY", "BRY", "YBR"]},
{"n": 4, "stem": "A 500 kVA, 3-phase transformer has iron losses of 300 W and full load Cu losses of 600 W. The percentage load at which the transformer is expected to have maximum efficiency is", "opts": ["50.0%", "70.7%", "141.4%", "200.0%"]},
{"n": 5, "stem": "For harnessing low variable water heads, the suitable hydraulic turbine with high percentage of reaction and runner adjustable vanes is", "opts": ["Francis", "Kaplan", "Pelton", "Impeller"]},
{"n": 6, "stem": "The complete set of only those Logic Gates designated as Universal gates is", "opts": ["NOT, OR and AND Gates", "XNOR, NOR and NAND Gates", "XOR, NOR and NAND Gates", "NOR and NAND Gates"]},
{"n": 7, "stem": "The High Voltage DC (HVDC) transmission is mainly used for", "opts": ["minimizing harmonics at the converter stations.", "inter-connecting two systems with the same nominal frequency.", "eliminating reactive power requirements in the operation.", "bulk power transmission over very long distances."]},
{"n": 8, "stem": "Out of the following power plant categories i) Nuclear, ii) Run-of-river, iii) Pump Storage, and iv) Diesel, the base load power plants are", "opts": ["i) and ii)", "ii) and iii)", "i), ii) and iv)", "i), iii) and iv)"]},
{"n": 9, "stem": "A circuit with resistor, inductor and capacitor in series is resonant at f0 Hz. If all the component values are doubled, the new resonant frequency will be", "opts": ["2f0", "still f0", "f0/4", "f0/2"]},
{"n": 10, "stem": "The insulation resistance of a 20 km long underground cable is 8 MΩ. Other things being the same, the insulation resistance of a 10 km long cable will be", "opts": ["16 MΩ", "32 MΩ", "4 MΩ", "2 MΩ"]},
{"n": 11, "stem": "In the load flow analysis, the load connected at a bus is represented as", "opts": ["constant current drawn from the bus.", "constant impedance connected at the bus.", "voltage and frequency dependent source at the bus.", "constant real and reactive power drawn from the bus."]},
{"n": 12, "stem": "In a 400 kV network, 350 kV is recorded at a 400 kV bus. The reactive power absorbed by a shunt rated for 50 MVAR, 400 kV connected at the bus is", "opts": ["61.73 MVAR", "55.56 MVAR", "45 MVAR", "40.5 MVAR"]},
{"n": 13, "stem": "When a transformer winding suffers a short circuit, the adjoining turns of the same winding experience", "opts": ["an attractive force", "a repulsive force", "no force", "none of the above"]},
{"n": 14, "stem": "A water boiler at home is switched on to the a.c. mains supplying power at 230 V and 50 Hz. The frequency of instantaneous power consumed by the boiler is", "opts": ["0 Hz", "25 Hz", "50 Hz", "100 Hz"]},
{"n": 15, "stem": "If the fault current is 2000 A, the relay setting is 50% and CT ratio is 400:5, the plug setting multiplier will be", "opts": ["25 A", "15 A", "50 A", "10 A"]},
{"n": 16, "stem": "In a uniform electric field, the field lines and equipotentials", "opts": ["are parallel to one another", "intersect at 45°", "intersect at 30°", "are orthogonal"]},
{"n": 17, "stem": "In a microprocessor, the address of the next instruction to be executed is stored in", "opts": ["stack pointer", "address latch", "program counter", "general purpose register"]},
{"n": 18, "stem": "Two incandescent light bulbs of 40 W and 60 W ratings are connected in series across the mains. Then, which of the following will be observed?", "opts": ["the bulbs together consume 100 W", "the bulbs together consume 50 W", "the 60 W bulb glows brighter", "the 40 W bulb glows brighter"]},
{"n": 19, "stem": "If an energy meter disc makes 10 revolutions in 100 seconds when a load of 450 W is connected to it, the meter constant (in rev/kWh) is", "opts": ["1000", "500", "1600", "800"]},
{"n": 20, "stem": "Bundled conductors are mainly used in high voltage overhead transmission lines to", "opts": ["reduce transmission line losses", "increase mechanical strength of the line", "reduce corona", "reduce sag"]},
{"n": 21, "stem": "The colour code of a 1 kΩ resistance is", "opts": ["black, brown, red", "red, brown, brown", "brown, black, red", "black, black, red"]},
{"n": 22, "stem": "Two heating elements, each rated 230 V and 5 kW, are first joined in parallel and then in series to heat the same bucket of water through the same range of temperature. The ratio of the time taken in the two cases would be", "opts": ["1:2", "2:1", "1:4", "4:1"]},
{"n": 23, "stem": "A hydraulic turbine having rated speed of 250 rpm is connected to a synchronous generator. In order to produce power at 50 Hz, the number of poles required in the generator is", "opts": ["6", "16", "12", "24"]},
{"n": 24, "stem": "The power factor of an alternator is determined by its", "opts": ["speed", "load", "excitation", "prime mover"]},
{"n": 25, "stem": "The daily energy produced in a diesel station is 720 MWh at a load factor of 0.60. What is the maximum demand of the station?", "opts": ["50 MW", "30 MW", "72 MW", "720 MW"]},
{"n": 26, "stem": "In a 3-phase, 5 kV, 5 MVA system, what is the base impedance?", "opts": ["0.5 ohms", "5 ohms", "50 ohms", "500 ohms"]},
{"n": 27, "stem": "A 0 to 300 V voltmeter has an error of 2% of the full-scale deflection. If the true voltage is 30 V, then the range of readings on this voltmeter would be", "opts": ["20 V to 40 V", "29.4 V to 30.6 V", "24 V to 36 V", "29.94 V to 30.06 V"]},
{"n": 28, "stem": "With increasing temperature, the electrical conductivity would", "opts": ["increase in metals as well as in intrinsic semiconductors.", "increase in metals but decrease in intrinsic semiconductors.", "decrease in metals but increase in intrinsic semiconductors.", "decrease in metals as well as in intrinsic semiconductors."]},
{"n": 29, "stem": "A single-phase energy meter having meter constant of 200 rev/kWh installed in an apartment is operating on 230 V, 50 Hz supply with a load of 10 A, and at unity power factor for three hours continuously. The number of revolutions shown by the meter during this period is", "opts": ["13,800", "1,380", "2,760", "1,830"]},
{"n": 30, "stem": "For the circuit shown below, the value of 'R' connected between C & D is such that the equivalent resistance of the circuit looking into the circuit through terminals A and B is R only. Then the value of R is", "opts": ["2 Ω", "3 Ω", "4 Ω", "6 Ω"]}
]"""

KEY = {
    1: ("a", "Distance relays protect transmission lines, under-frequency relays protect alternators (generators), differential relays protect busbars (also transformers and generators) and the Buchholz relay protects oil-filled transformers; only option a has P-6 and S-1."),
    2: ("c", "A three-phase system is always rated by its r.m.s. line-to-line voltage (e.g. 400 kV, 11 kV)."),
    4: ("b", "Maximum efficiency when Cu loss = iron loss: x = √(300/600) = 0.707, i.e. 70.7% of full load."),
    5: ("b", "The Kaplan turbine is a low-head reaction turbine with adjustable runner blades for varying heads and flows."),
    6: ("d", "NAND and NOR are the universal gates: any logic function can be built from either one alone."),
    7: ("d", "HVDC is economic mainly for bulk power over very long distances (and long cables, and links between asynchronous systems)."),
    8: ("a", "Nuclear and run-of-river plants run continuously at steady output (base load); pumped storage and diesel serve peaks."),
    9: ("d", "f0 = 1/(2π√(LC)); doubling L and C makes LC four times larger, so f becomes f0/2 (R does not affect it)."),
    10: ("a", "Insulation resistance is inversely proportional to cable length (parallel leakage paths): half the length gives 2 × 8 = 16 MΩ."),
    11: ("d", "In load flow studies a load (PQ) bus is modelled as constant real and reactive power drawn from the bus."),
    13: ("a", "Adjacent turns of the same winding carry current in the same direction, so the short-circuit current makes them attract each other."),
    14: ("d", "p = v × i varies as sin squared, i.e. at twice the supply frequency: 2 × 50 = 100 Hz."),
    16: ("d", "Equipotential surfaces are always at right angles (orthogonal) to the electric field lines."),
    17: ("c", "The program counter holds the address of the next instruction to be fetched."),
    18: ("d", "The 40 W lamp has the higher resistance (R = V²/P); in series the same current flows, so it dissipates more power and glows brighter; the pair takes only about 24 W."),
    19: ("d", "Energy = 0.45 kW × (100/3600) h = 0.0125 kWh; meter constant = 10/0.0125 = 800 rev/kWh."),
    20: ("c", "Bundled conductors increase the effective conductor radius, lowering the surface voltage gradient and so reducing corona (and line reactance)."),
    21: ("c", "1 kΩ = 10 × 10²: brown (1), black (0), red (multiplier 100)."),
    22: ("c", "Parallel: 10 kW; series: each element gets 115 V, total 2.5 kW. The same heat needs t ∝ 1/P, so t(parallel) : t(series) = 2.5 : 10 = 1 : 4."),
    23: ("d", "P = 120f/N = 120 × 50/250 = 24 poles."),
    25: ("a", "Average load = 720/24 = 30 MW; maximum demand = 30/0.6 = 50 MW."),
    26: ("b", "Z base = (kV)²/MVA = 5²/5 = 5 Ω."),
    27: ("c", "Error = 2% of 300 V = ±6 V, so the reading lies between 24 V and 36 V."),
    28: ("c", "In metals more lattice vibration lowers conductivity; in intrinsic semiconductors more carriers are freed, so conductivity rises."),
    29: ("b", "Energy = 230 × 10 × 3 = 6.9 kWh; revolutions = 6.9 × 200 = 1380."),
    30: ("c", "R = 2 + 3 ∥ (2 + R): 3(2 + R)/(5 + R) = R − 2 gives R² = 16, so R = 4 Ω."),
}
FIX = {30: {"image": IMG + "ladder.png"}}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "In a balanced three-phase system with phase sequence RYB, the R-phase voltage is V∠0°. The Y-phase voltage is",
            ["V∠0°", "V∠−120°", "V∠+120°", "V∠180°"], "b",
            "With sequence RYB, Y lags R by 120° and B lags R by 240° (= leads by 120°)."),
    new_mcq(2, T, "A shunt reactor rated 50 MVAR at 400 kV is connected to a bus whose voltage is 380 kV. The reactive power it absorbs is about",
            ["47.5 MVAR", "45.1 MVAR", "52.6 MVAR", "55.4 MVAR"], "b",
            "A reactor is a constant reactance, so Q varies as V²: 50 × (380/400)² = 50 × 0.9025 ≈ 45.1 MVAR."),
    new_mcq(3, T, "A synchronous generator connected to an infinite bus is over-excited (field current increased above normal) with the same mechanical input. It then",
            ["supplies reactive power to the bus and works at a lagging power factor", "absorbs reactive power from the bus and works at a leading power factor",
             "delivers more active power to the bus", "runs above synchronous speed"], "a",
            "On an infinite bus the excitation sets the reactive power: over-excitation raises E so the machine supplies vars (lagging pf); the active power depends on the prime mover."),
    saq(1, T, "A generating station has a maximum demand of 250 MW, a load factor of 60%, a plant capacity factor of 50%, and a plant use factor of 72%. Find:\na) The daily energy produced by the generating station. (1.5 marks)\nb) The reserve capacity of the station. (1.5 marks)\nc) The maximum energy that could be produced daily if the plant, while running as per schedule, were fully loaded. (2 marks)",
        [("a) Average load = 0.6 × 250 = 150 MW; daily energy = 150 × 24 = 3600 MWh", 1.5),
         ("b) Plant capacity = average load/capacity factor = 150/0.5 = 300 MW; reserve = 300 − 250 = 50 MW", 1.5),
         ("c) Use factor: 3600 = 0.72 × 300 × t, so t = 16.67 h of operation a day; maximum energy = 300 × 16.67 = 5000 MWh (= 3600/0.72)", 2)],
        """a) Average load = load factor × maximum demand = 0.6 × 250 = 150 MW. Daily energy produced = 150 MW × 24 h = 3600 MWh.
b) Plant capacity factor = average load/plant capacity, so plant capacity = 150/0.5 = 300 MW. Reserve capacity = plant capacity − maximum demand = 300 − 250 = 50 MW.
c) Plant use factor = actual energy produced/(plant capacity × hours of operation). So hours of operation t = 3600/(0.72 × 300) = 16.67 h per day. If the plant were fully loaded during these hours, the maximum energy = 300 MW × 16.67 h = 5000 MWh per day (equivalently 3600/0.72 = 5000 MWh)."""),
    saq(2, T, "The neutral of a 10 MVA, 11 kV alternator is earthed through a resistance of 5 ohms. The earth fault relay is set to operate at 0.75 A. The CTs have a ratio of 1000:5. What percentage of the alternator winding is protected? (5 marks)",
        [("Phase (star) voltage = 11,000/√3 = 6351 V", 1),
         ("Minimum primary earth-fault current to operate the relay = 0.75 × 1000/5 = 150 A", 1.5),
         ("Fault at x of the winding from neutral: x × 6351/5 = 150, so x = 0.118 (11.8%) is unprotected", 1.5),
         ("Protected portion = 100 − 11.8 = 88.2% of the winding (from the line end)", 1)],
        "Phase voltage of the star-connected alternator = 11,000/√3 = 6351 V. The relay operates at 0.75 A on the CT secondary, which corresponds to a primary earth-fault current of 0.75 × (1000/5) = 150 A. For an earth fault at a fraction x of the winding measured from the neutral, the driving voltage is x × 6351 V and the fault current (neglecting the winding impedance) is x × 6351/5. The relay just operates when x × 6351/5 = 150, so x = 750/6351 = 0.118, i.e. 11.8% of the winding nearest the neutral is not protected. Percentage of the winding protected = 100 − 11.8 = 88.2%."),
    saq(3, T, "A 66 kV, 3-phase, 50 Hz, 200 km long overhead transmission line, with each conductor having a resistance of 0.25 Ω/km, an inductive reactance of 0.50 Ω/km and a capacitive admittance to neutral of 0.04 × 10⁻⁴ S/km, is open circuited at the receiving end. Under this situation, draw the nominal-π equivalent circuit indicating the values of each parameter. (5 marks)",
        [("Total series resistance R = 0.25 × 200 = 50 Ω per phase", 1),
         ("Total series reactance X = 0.50 × 200 = 100 Ω; series impedance Z = 50 + j100 Ω (≈ 111.8∠63.4° Ω)", 1),
         ("Total shunt admittance Y = 0.04 × 10⁻⁴ × 200 = 8 × 10⁻⁴ S; Y/2 = j4 × 10⁻⁴ S at each end (capacitive reactance ≈ 2500 Ω each)", 1.5),
         ("Correct per-phase π circuit: sending-end voltage 66/√3 = 38.1 kV to neutral, Y/2 at the sending end, Z in series, Y/2 at the receiving end, receiving end open (IR = 0)", 1.5)],
        """Per-phase values for the whole 200 km line:
Series resistance R = 0.25 × 200 = 50 Ω; series inductive reactance X = 0.50 × 200 = 100 Ω, so Z = 50 + j100 Ω (about 111.8∠63.4° Ω).
Shunt admittance Y = 0.04 × 10⁻⁴ × 200 = 8 × 10⁻⁴ S (capacitive, i.e. j8 × 10⁻⁴ S). In the nominal-π circuit it is split into two halves: Y/2 = j4 × 10⁻⁴ S at each end (each equivalent to a capacitive reactance of 1/(4 × 10⁻⁴) = 2500 Ω to neutral).
Drawing (one phase to neutral): the sending-end source Vs = 66/√3 = 38.1 kV is connected between the phase conductor and neutral; across the sending-end terminals is the shunt branch Y/2 = j4 × 10⁻⁴ S; then the series branch R = 50 Ω and X = j100 Ω; across the receiving-end terminals is the second shunt branch Y/2 = j4 × 10⁻⁴ S; the receiving-end terminals are left open (IR = 0), so only the charging current of the receiving-end capacitance flows through Z (this is what makes VR rise above VS - the Ferranti effect)."""),
    saq(4, T, "Answer all parts about power factor in a power system.\na) What are the causes of low power factor? (2 marks)\nb) State the merits of improved power factor in a power system. (1.5 marks)\nc) Name the methods employed for power factor improvement. (1.5 marks)",
        [("a) Induction motors (especially lightly loaded), transformers' magnetising current, arc and induction furnaces, welding sets, fluorescent lamp chokes, variable loads; high supply voltage increasing magnetising current", 2),
         ("b) Lower current for the same power: smaller conductors, switchgear and transformer kVA; lower I²R losses; better voltage regulation; more spare capacity for generators and lines; lower bills (no pf penalty)", 1.5),
         ("c) Static capacitors (shunt capacitor banks); synchronous condensers (over-excited synchronous motors); phase advancers on induction motors; also static VAR compensators", 1.5)],
        """a) Causes of low power factor: most loads are inductive and draw lagging magnetising current. The main causes are induction motors, especially when lightly loaded (at light load their pf may be 0.2-0.3); the magnetising current of transformers; arc lamps, electric discharge (fluorescent) lamps with chokes, induction and arc furnaces and welding equipment; and an increase in supply voltage, which increases the magnetising current.
b) Merits of improved power factor: for the same real power the current is smaller, so the kVA rating of generators, transformers, switchgear and cables can be smaller and cheaper; I²R losses fall and efficiency rises; voltage drop falls, giving better voltage regulation; existing plant and lines can carry more real power; consumers avoid low-power-factor penalties in the tariff.
c) Methods of power factor improvement: static capacitors (shunt capacitor banks at the load or substation); synchronous condensers (over-excited synchronous motors running without load); phase advancers on large induction motors; modern static VAR compensators (SVC/STATCOM)."""),
]
C1 = """Case 1
A country endowed with abundant coal, hydropower and other renewable energy sources is desirous to enhance industrialization for sustained economic growth and employment generation besides the electrification of the balance 50% of far-flung unelectrified villages (i.e. 150,000 households) which remains to be electrified by a certain Five Year Plan.
To achieve these plans, the National Planning Commission has advised the Agency for Promotion of Industries and the Department of Electricity Development to come out with a holistic plan who in turn identified the following as necessary pursuits for achieving the mandated targets:
i) To develop and promote five special economic zones (SEZs) to establish environment friendly industries having assessed the firm power demand at 250 MW each.
ii) To harness its run-of-river projects followed by reservoir based projects to keep pace with the growing electricity demand, though construction of thermal power plants was also considered as Plan B alternative.
The issue of developing power generation sources, supplies to the SEZs and electrification of villages was taken up by the National Electricity Department. Considering you are the National Project Manager in charge of planning, implementation and commissioning of the required infrastructure, answer the following:"""
C2 = """Case 2
The Utility Company has to make power supply arrangement to the large housing facility. The housing facility consists of 100 buildings with 6 apartments each with same size of 3 bedrooms, one large living room, a kitchen and a toilet. The total connected load of the facility is estimated around 13 MW.
The primary supply is planned to be arranged by stepping down from the nearby 66 kV line. Given this scenario, answer the following:"""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. Assess the overall load demand for supply-side planning by assuming the maximum demand for a household as 2.5 kW and a load factor of 60%.", 2,
       [("Households: 150,000 × 2.5 kW = 375 MW", 0.5), ("SEZs: 5 × 250 MW = 1250 MW", 0.5), ("Total maximum demand = 1625 MW", 0.5),
        ("With 60% load factor: average demand = 975 MW; annual energy ≈ 975 × 8760 ≈ 8541 GWh", 0.5)],
       "Household maximum demand = 150,000 × 2.5 kW = 375,000 kW = 375 MW. SEZ firm demand = 5 × 250 MW = 1250 MW. Total maximum demand to plan for = 375 + 1250 = 1625 MW (taking no diversity between households, which is the safe planning figure). With a load factor of 60%, the average demand = 0.6 × 1625 = 975 MW and the annual energy requirement = 975 MW × 8760 h ≈ 8,541,000 MWh ≈ 8541 GWh. The supply side must therefore provide about 1625 MW of firm capacity and about 8.5 TWh a year."),
    it("2. A run-of-river (ROR) hydroelectric plant is proposed for bulk power supply, with these basic parameters in the master plan: net head = 450 m, discharge = 360 cumecs. Estimate the firm installed capacity of the proposed plant in MW and the gross annual energy output in GWh, taking the turbine and generator efficiencies as 92% and 98.65%. What is the standby capacity required to meet the total load (or the reserve capacity made available by the plant)?", 6,
       [("P = ρgQH × ηt × ηg = 1000 × 9.81 × 360 × 450 × 0.92 × 0.9865 W", 1.5), ("P ≈ 1442.3 MW (hydraulic power 1589.2 MW)", 1.5),
        ("Gross annual energy = 1442.3 × 8760 ≈ 12,635 GWh", 1.5), ("Standby needed = 1625 − 1442.3 ≈ 182.7 MW (the plant cannot meet the full load; no reserve)", 1.5)],
       """Power output P = ρ g Q H ηt ηg.
Hydraulic power = 1000 × 9.81 × 360 × 450 = 1,589,220 kW ≈ 1589.2 MW.
Electrical output = 1589.2 × 0.92 × 0.9865 ≈ 1442.3 MW, so the firm installed capacity is about 1442 MW (for example 6 units of about 240 MW).
Gross annual energy (running at this output all year) = 1442.3 MW × 8760 h ≈ 12,634,900 MWh ≈ 12,635 GWh (in practice a run-of-river plant gives less in the lean season, so the real figure is lower).
Comparison with the load from question 1: total maximum demand 1625 MW > 1442.3 MW, so the plant leaves no reserve; a standby capacity of 1625 − 1442.3 ≈ 182.7 MW (about 183 MW, more if a reserve margin is added) must come from another source (another hydro plant, the Plan B thermal plant or imports)."""),
    it("3. List four main advantages and three disadvantages associated with development of hydropower over other conventional sources.", 5,
       [("Advantage: renewable, free fuel (water); no fuel cost, low running and maintenance cost", 0.75), ("Advantage: clean - no burning, very low greenhouse gas and air pollution", 0.75),
        ("Advantage: quick start and load following, good for peaks and grid stability; high efficiency (85-90%) and long life (50-100 years)", 0.75), ("Advantage: multipurpose - irrigation, flood control, water supply; local jobs and revenue/export", 0.75),
        ("Disadvantage: high capital cost and long construction period; sites far from load need long transmission lines", 0.7), ("Disadvantage: output depends on rainfall/ river flow - seasonal (low in winter)", 0.65),
        ("Disadvantage: environmental and social impacts - submergence, resettlement, fish migration, sedimentation; geological risks", 0.65)],
       "Advantages: (1) water is a renewable source and no fuel has to be bought, so running and maintenance costs are very low; (2) it is clean - no fuel is burnt, so there is almost no air pollution or greenhouse gas emission; (3) hydro units start and change output quickly, so they follow load changes, meet peaks and support grid stability, and plants are efficient (85-90%) and last 50 years or more; (4) projects can be multipurpose (irrigation, flood control, water supply) and earn revenue from power exports while creating local jobs. Disadvantages: (1) the capital cost is very high and construction (tunnels, dams) takes many years, and sites are usually far from load centres so long transmission lines are needed; (2) output depends on rainfall and river flow, so it varies with the season and falls in the dry winter months; (3) dams and reservoirs affect the environment and people - submergence of land and forest, resettlement, blocked fish migration, sedimentation - and projects face geological risks in young mountains."),
    it("4. Explain what you understand by a ROR hydropower plant and describe one drawback of such projects. Also, draw a detailed schematic arrangement of a large ROR hydroelectric plant identifying its main components.", 7,
       [("ROR plant: uses the natural flow of the river with little or no storage (a diversion weir/ barrage and small pondage); output follows river flow", 2),
        ("Drawback: generation falls sharply in the dry (winter) season - no storage to firm up output; also sediment problems", 1),
        ("Schematic in order: diversion dam/ barrage with gates → intake with trash rack → desilting chambers → headrace tunnel → surge shaft/ tank → pressure shaft/ penstock with valve", 2),
        ("→ powerhouse (turbines, generators, transformers, switchyard) → draft tubes and tailrace tunnel back to the river; labels clear", 2)],
       """A run-of-river (ROR) plant uses the natural flow of a river as it comes, with little or no storage. A low dam, weir or barrage diverts water into an intake and through a tunnel to a powerhouse downstream, using the head gained along the river; there is at most a small pondage to cover daily peaks. Output therefore follows the river flow (e.g. Chhukha, Tala, Kurichhu are mainly of this type in Bhutan).
Drawback: because there is no seasonal storage, generation falls sharply in the dry winter months when flows are low (Bhutan then has to import power), and the plant is exposed to heavy sediment loads during the monsoon, which wears the turbines.
Schematic (from upstream to downstream): river → diversion dam/barrage with spillway gates → intake with trash rack and gates → desilting (settling) chambers → headrace tunnel → surge shaft (surge tank) → valve house → pressure shaft/penstock → powerhouse (often underground) with turbines (Francis or Pelton), generators, step-up transformers and switchyard → draft tubes → tailrace tunnel/channel → back to the river. Transmission lines leave from the switchyard."""),
    it("5. Using the rule of thumb, estimate the most economical transmission voltage for power to be evacuated for supply to the SEZs and far-flung villages, assuming they are located beyond 640 km. Also, explain why you cannot transmit the generated power at other voltages such as 11 kV, 33 kV, 66 kV, etc. for this project.", 5,
       [("Rule of thumb: about 1 kV per 1.6 km (1 kV per mile) of line: 640/1.6 = 400 kV", 2),
        ("At 11-66 kV the current would be enormous (for about 1442 MW at 0.9 pf: about 84,000 A at 11 kV and 14,000 A at 66 kV, against about 2300 A at 400 kV): huge I²R losses and conductor size", 1.5),
        ("Voltage drop and regulation impossible over 640 km; line capacity (surge impedance loading) of low-voltage lines far too small; many parallel circuits, cost, right of way", 1.5)],
       "A common rule of thumb is about 1 kV of line voltage for every 1.6 km (1 mile) of line length. For 640 km: 640/1.6 = 400 miles, so about 400 kV is the most economical transmission voltage (the nearest standard voltage, 400 kV, is also used for Bhutan's bulk power evacuation). It cannot be sent at 11, 33 or 66 kV because for the same power the current would be enormous: for about 1442 MW at 0.9 pf, I = P/(√3 V cos φ) ≈ 84,000 A at 11 kV and about 14,000 A at 66 kV, against about 2300 A at 400 kV. The I²R losses (proportional to 1/V²) and the voltage drop over 640 km would be far too large, the conductors would have to be impossibly large or many circuits would be needed, and the power-carrying capability of a low-voltage line (its surge impedance loading, only a few MW at 66 kV) is far too small. The cost, losses and right of way would make it uneconomic."),
    it("6. The power from the plant is to be evacuated to the SEZ load centres via voltage step-up and step-down arrangements interconnected by the HV lines in a form of a ring main system. The power transmitted to the SEZs is at the voltage level determined in question 5, and from the receiving substation power to the SEZs is supplied at 132 kV, while the supply to the household locations is made at 11 kV from the SEZ substation housing 3-winding transformers. Draw the single line representation depicting the proposed power system structure.", 6,
       [("Generators (e.g. 11-15 kV) with generator breakers → generator step-up transformers to 400 kV → 400 kV switchyard bus at the plant", 1.5),
        ("400 kV transmission lines (double circuit) forming a ring that connects the plant to the receiving substations, with breakers and isolators at each end", 1.5),
        ("Receiving substations: 400/132 kV transformers → 132 kV bus → 132 kV lines to each of the five SEZ substations", 1.5),
        ("SEZ substations with 3-winding 132/33(or 132/66)/11 kV transformers: one winding feeds SEZ industries, the 11 kV winding feeds the rural 11 kV feeders and distribution transformers 11/0.415 kV to households; symbols and voltage levels labelled", 1.5)],
       "Single line diagram (described from source to load): each generator (about 11-15 kV) is connected through its generator circuit breaker to a generator step-up transformer (e.g. 15/400 kV) feeding the 400 kV switchyard busbar of the power station. From this bus, 400 kV double-circuit lines with circuit breakers, isolators and lightning arresters run out and are connected as a ring main linking the power station and the receiving substations, so that any one line section can be lost without interrupting supply. At each receiving substation, 400/132 kV transformers feed a 132 kV busbar, from which 132 kV lines go to the five SEZ substations. Each SEZ substation has 3-winding transformers (132 kV primary; e.g. 33 kV secondary for the SEZ industrial feeders and an 11 kV tertiary): the industries are supplied from the SEZ bus, and the 11 kV winding feeds 11 kV rural distribution feeders, which end in 11/0.415 kV distribution transformers supplying the households at 415/240 V. Each transformer and line is shown with its breaker, and the voltage levels (15, 400, 132, 33, 11, 0.415 kV) are written on the diagram."),
    it("7. The loads from the SEZs represent the daily base load for the new power system, while the household loads add to the peak loads that vary from half, to one third, to the full household demand from 7 am in the morning, to noon, to 7 in the evening, when the highest peak is observed. Illustrate the typical situation through an approximate daily load curve.", 3,
       [("Axes: time of day (0-24 h) and load (MW); flat SEZ base load of 1250 MW all day", 1),
        ("Household load added: about half (≈ 188 MW) in the morning from 7 am (total ≈ 1438 MW), about one third (≈ 125 MW) around noon (≈ 1375 MW)", 1),
        ("Highest peak at about 7 pm with the full household demand (375 MW): total ≈ 1625 MW, then falling at night back towards the base", 1)],
       "The daily load curve is drawn with the time of day (0 to 24 hours) on the x-axis and load in MW on the y-axis. The SEZ load forms a flat base of about 1250 MW throughout the 24 hours. On top of this the household load is added: from about 7 am the morning peak adds about half of the household demand (about 188 MW, total about 1438 MW); towards noon it falls to about one third (about 125 MW, total about 1375 MW); in the evening it rises to the full household demand of 375 MW at about 7 pm, giving the highest peak of about 1625 MW; late at night it falls back towards the base load. The curve therefore shows a large constant base, a morning peak, a midday dip and the highest evening peak."),
    it("8. Suppose the ROR plant is built at a cost of $1.20 million per MW and the plant is expected to last for 50 years. Calculate the annual depreciation using the straight-line method, considering 10% of the initial value as the salvage value. What would be the plant's value in the 25th year?", 3,
       [("Initial cost = 1442.3 MW × $1.2 million ≈ $1730.8 million; salvage = $173.1 million", 1),
        ("Annual depreciation = (1730.8 − 173.1)/50 ≈ $31.15 million a year", 1),
        ("Value after 25 years = 1730.8 − 25 × 31.15 ≈ $951.9 million", 1)],
       "Initial cost = 1442.3 MW × $1.20 million/MW ≈ $1730.8 million. Salvage value = 10% = $173.1 million. Straight-line annual depreciation = (initial cost − salvage)/life = (1730.8 − 173.1)/50 = 1557.7/50 ≈ $31.15 million per year. Value of the plant at the end of the 25th year = 1730.8 − 25 × 31.15 ≈ $951.9 million (about $952 million; it is exactly midway between the initial value and the salvage value)."),
    it("9. The utility company is to charge the tariff for the power consumed by an SEZ at $0.5/kWh for the energy drawn and $92/kW for the demand made in a month. If the first month's bill saw a consumption of 126,000 MWh and a maximum demand record of 220 MW, find the amount billed for the month by the utility. What is the overall tariff in $/kWh?", 3,
       [("Energy charge = 126,000,000 kWh × $0.5 = $63,000,000", 1), ("Demand charge = 220,000 kW × $92 = $20,240,000", 1),
        ("Total bill = $83,240,000; overall tariff = 83.24 million/126 million kWh ≈ $0.661/kWh", 1)],
       "Energy charge = 126,000 MWh = 126,000,000 kWh × $0.5/kWh = $63,000,000. Demand charge = 220 MW = 220,000 kW × $92/kW = $20,240,000. Amount billed for the month = 63,000,000 + 20,240,000 = $83,240,000. Overall tariff = 83,240,000/126,000,000 ≈ $0.661 per kWh."),
    it("10. The HV substations and the transmission lines are often struck by lightning and power supplies are frequently disrupted. Explain how lightning and thunder are caused, and list three of the lightning protection measures employed in the substations and the transmission lines.", 10,
       [("Charge separation in cumulonimbus clouds: rising air currents and collisions of ice particles leave the top positively and the base negatively charged; the base induces opposite charge on the ground", 2),
        ("When the field exceeds the breakdown strength of air, a stepped leader comes down, an upward streamer meets it and a very large return-stroke current (tens of kA) flows - the lightning flash", 2),
        ("Thunder: the channel is heated suddenly to about 30,000 °C, the air expands explosively and the shock wave is heard as thunder (heard after the flash because sound travels slower than light)", 1),
        ("Measure 1: overhead earth (shield) wires above the line conductors and lightning masts/ rods over the substation, with low tower footing resistance (counterpoise)", 1.7),
        ("Measure 2: lightning (surge) arresters - e.g. metal-oxide (ZnO) arresters at line entrances and at transformer terminals", 1.7),
        ("Measure 3: a good substation earth mat/ grid; rod (spark) gaps and line insulation coordination; arcing horns", 1.6)],
       """Lightning: in a thundercloud (cumulonimbus), strong rising air currents carry water droplets and ice crystals up; collisions between ice crystals and soft hail (graupel) separate electric charge, so the top of the cloud becomes positively charged and the lower part negatively charged. The negative cloud base induces positive charge on the ground below. When the electric field becomes larger than the breakdown strength of air, a faintly luminous stepped leader moves down from the cloud in steps; as it approaches the ground an upward streamer rises from a tall object (tower, mast, tree), and when they meet, a very large return-stroke current (typically 10-200 kA) flows along the ionised channel - this is the bright lightning flash. Several strokes may follow in the same channel. Lightning can also occur within a cloud or between clouds.
Thunder: the return stroke heats the narrow channel to about 30,000 °C within microseconds; the air expands explosively and produces a shock wave, heard as thunder. The flash is seen first because light travels much faster than sound.
Protection measures: (1) overhead earth (shield) wires strung above the phase conductors along the line and lightning masts or rods (spikes) over the substation, earthed through low-resistance tower footings or counterpoise, intercept direct strokes; (2) lightning (surge) arresters - modern metal-oxide (zinc oxide) arresters - at line entrances, transformer terminals and other important equipment divert travelling surges to earth and limit the overvoltage; (3) a well-designed low-resistance earth mat/grid in the substation, with rod (spark) gaps or arcing horns on insulator strings and proper insulation coordination, so surges are safely discharged and do not damage equipment."""),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. Draw the typical substation involving the following types of bus bar arrangements: (i) single bus bar system with sectionalization; (ii) double bus single-breaker configuration; (iii) breaker and half configuration. The arrangement should be represented with the minimum substation equipment, such as transformers, circuit breakers, isolators, lightning arresters, CTs and PTs, using appropriate circuit element symbols.", 30,
       [("(i) Single bus with sectionaliser: 66 kV incomers with LA, isolator, CB and CT; one busbar split into two sections by a bus-section breaker with isolators on both sides; PT on each section", 5),
        ("(i) Outgoing bays: isolator, CB, CT to each 66/11 kV transformer; 11 kV side with CB to the 11 kV bus and feeders; correct symbols; loads shared between sections", 5),
        ("(ii) Double bus single breaker: two main buses (bus 1 and bus 2); each circuit has one CB with a bus selector isolator to each bus (and line isolator); bus coupler breaker between the buses", 5),
        ("(ii) Incomers and transformer bays shown with LA, CT, PT on each bus; any circuit can be moved to either bus for maintenance", 5),
        ("(iii) Breaker and a half: two main buses with diameters of three CBs in series between them, two circuits per diameter (1.5 breakers per circuit)", 5),
        ("(iii) Isolators on both sides of every CB, CTs, LAs at line/transformer entries, PTs on the lines/buses; correct symbols throughout", 5)],
       """(The answer is a set of three single line diagrams; the content of each is described here.)
(i) Single bus bar with sectionalisation: the 66 kV incoming line(s) enter through a lightning arrester (to earth), line isolator with earth switch, circuit breaker and CT, onto a single 66 kV busbar. The busbar is divided into two sections by a bus-section circuit breaker with an isolator on each side. A PT is connected to each bus section for metering and protection. From each section a transformer bay (isolator, circuit breaker, CT) feeds a 66/11 kV power transformer (lightning arrester at its HV terminals); each transformer feeds an 11 kV bus through an 11 kV breaker, and 11 kV outgoing feeders (breaker, CT) supply the housing blocks. A fault or maintenance on one section is isolated by opening the bus-section breaker, and the other section keeps supplying its load.
(ii) Double bus, single breaker: two main busbars (bus 1 and bus 2) run in parallel. Every circuit (each 66 kV incomer and each transformer bay) has one circuit breaker and CT, and is connected to either bus through two bus-selector isolators (one to each bus), plus a line/transformer isolator; lightning arresters at the line entrance and transformer terminals. A bus coupler bay (isolator - breaker - isolator) connects bus 1 and bus 2. PTs are connected to each bus. Any circuit can be transferred from one bus to the other, so one bus can be maintained without a long shutdown; a breaker fault still takes its circuit out.
(iii) Breaker-and-a-half: two main busbars with 'diameters' connected between them; each diameter has three circuit breakers in series (bus 1 - CB1 - CB2 - CB3 - bus 2), each breaker with isolators on both sides and CTs. Two circuits are taken off each diameter: one between CB1 and CB2 (e.g. the 66 kV incoming line, with LA, CVT/PT and line isolator) and one between CB2 and CB3 (e.g. a 66/11 kV transformer, with LA). Thus each circuit uses one and a half breakers; any breaker can be maintained, and a bus fault does not interrupt any circuit. The diagrams use the standard symbols: circuit breaker (square), isolator (open switch blade), transformer (two circles), CT, PT/VT, lightning arrester (to earth)."""),
    it("2. Of the three schemes, which one will you choose for implementation in this case? Explain your choice.", 2,
       [("Choice: single bus bar with sectionalisation (with two 66/11 kV transformers)", 1),
        ("Reason: a 13 MW residential load at 66/11 kV is small; simple and cheapest scheme; sectionalising gives adequate reliability and maintenance flexibility; double bus and breaker-and-a-half are costly and meant for large, critical (EHV) substations", 1)],
       "I would choose the single bus bar system with sectionalisation, with the load divided between two 66/11 kV transformers on the two sections. The load is a residential facility of only about 13 MW, so the substation is small; this scheme is the simplest and cheapest to build, operate and maintain, and sectionalising means that a fault or maintenance on one section affects only half the load. Double-bus and breaker-and-a-half schemes need many more breakers and isolators and are justified only for large or critical EHV substations and power stations."),
    it("3. If the incoming system voltage at the substation is observed to be at times higher or lower than the sending voltage, explain the phenomenon leading to such voltage fluctuations, along with a typical circuit (line) and phasor diagrams. Also name the methods to control such fluctuations in a power system.", 5,
       [("Higher at light/ no load: Ferranti effect - the line charging (capacitive) current flows through the series inductance; IC leads VR by 90°, so the IC·X drop is opposite to VR and VR > VS", 1.5),
        ("Lower at heavy lagging load: voltage drop I(R cos φ + X sin φ) in the line impedance makes VR < VS", 1.5),
        ("Circuit: source VS, series R + jX, shunt capacitance, load at the receiving end; phasors drawn for both cases", 0.5),
        ("Control methods: on-load tap changers, shunt reactors (light load), shunt capacitors/ series capacitors (heavy load), synchronous condensers, SVC/STATCOM, generator excitation control, booster transformers", 1.5)],
       """Circuit: a medium/long line is represented by the sending-end voltage VS, the series resistance R and reactance X, and the shunt capacitance of the line, with the load at the receiving end (VR).
Lower receiving voltage (heavy load): when the substation draws a large lagging current I, the voltage drop in the line impedance is about I(R cos φ + X sin φ), so VR is less than VS. Phasor: VS = VR + I(R + jX), with I lagging VR by φ; the IR drop is parallel to I and the IX drop is 90° ahead of I, so VS is longer than VR.
Higher receiving voltage (light or no load): the line's charging (capacitive) current IC leads VR by 90°. Flowing through the series inductance it produces a drop IC·X that is in opposition to VR, so VS = VR − IC·X (approximately) and VR becomes greater than VS. This rise is the Ferranti effect, and it is larger for long lines and cables at light load (e.g. late at night).
Methods of control: on-load tap-changing transformers and booster transformers; shunt reactors switched in at light load; shunt capacitor banks (and series capacitors) at heavy load; synchronous condensers; static VAR compensators and STATCOMs; and excitation (AVR) control of generators."""),
    it("4. The buildings at the facility have to be securely earthed. Why do we provide earthing and what are the various methods of earthing available? Explain one method with a sketch.", 8,
       [("Why: safety of people - exposed metal held near earth potential, fault current flows to earth and the fuse/ MCB/ RCD trips quickly; protects equipment and buildings from fire; discharges lightning and surges; stabilises voltage", 2),
        ("Methods: plate earthing, pipe earthing, rod earthing, strip (wire) earthing, chemical/ maintenance-free earthing", 2),
        ("One method explained (e.g. pipe earthing): galvanised iron pipe about 38 mm diameter, 2-3 m long, in a pit with alternate layers of charcoal and salt, funnel for watering, earth wire bolted to the pipe and taken to the main earthing terminal", 2.5),
        ("Sketch: pit, electrode, charcoal-salt layers, watering funnel, inspection chamber with cover, earth lead", 1.5)],
       """Why earthing: earthing connects the metal frames of equipment and the electrical system to the general mass of the earth. It (1) protects people from electric shock: if insulation fails, the exposed metal parts stay close to earth potential and a large fault current flows to earth, so the fuse, MCB or RCD operates quickly; (2) protects equipment and buildings from damage and fire; (3) provides a safe path for lightning and switching surges to discharge; and (4) holds the system neutral at earth potential, keeping the phase voltages stable.
Methods of earthing: plate earthing; pipe earthing; rod earthing; strip or wire earthing; chemical (maintenance-free) earthing.
Pipe earthing (sketch described): a galvanised iron pipe of about 38 mm diameter and 2-2.5 m (up to 3 m) length, with holes along it, is placed vertically in a pit, its lower end in moist soil. The pit around the pipe is filled with alternate layers of charcoal and common salt (about 15 cm) to keep the soil moist and lower its resistance. A funnel with a wire mesh is fitted at the top to pour water in during dry seasons. The earth lead (GI wire or strip, or copper) is bolted to the pipe in a small cement inspection chamber with a cast-iron cover and runs, protected by a pipe, to the main earthing terminal of the building. The sketch shows ground level, the chamber and cover, the funnel, the pipe, the charcoal and salt layers and the earth lead."""),
    it("5. For earthing a substation or a residential building, what factors decide the size of earth conductors, and what should be the typical values of earth resistance for substations and residential buildings? If the earth resistance of an installation is high, what are the methods of improving the earth resistance?", 5,
       [("Size factors: maximum earth-fault current and its duration (clearing time), conductor material (Cu/ GI/ steel) and allowable temperature rise, mechanical strength, corrosion allowance", 2),
        ("Typical values: large power stations/ major substations about 0.5-1 Ω; small (distribution) substations about 1-2 Ω (up to 5 Ω); residential buildings within a few ohms, usually not more than about 5 Ω (guide values, codes differ)", 1.5),
        ("Improving: more electrodes in parallel (spaced apart), longer/ deeper electrodes reaching moist soil, treating soil with salt and charcoal or bentonite/ chemical compound, regular watering, counterpoise/ earth mat", 1.5)],
       """Size of earth conductors: it is decided by the maximum earth-fault current that may flow and how long it flows before the protection clears it (the conductor must carry it without exceeding its allowable temperature), the conductor material (copper, galvanised iron or steel) and its permissible temperature rise, the mechanical strength needed, and an allowance for corrosion over the life of the installation.
Typical earth resistance (guide values; codes differ): large power stations and major substations about 0.5 Ω to 1 Ω; smaller substations about 1-2 Ω (distribution transformer earths up to about 5 Ω); residential buildings a few ohms, generally not more than about 5 Ω (lower is better, and with RCDs the touch voltage limit must be met).
Improving a high earth resistance: drive more electrodes and connect them in parallel (spaced at least about twice their length apart); use longer or deeper electrodes to reach permanently moist soil; treat the soil around the electrode with salt and charcoal, bentonite or a chemical earthing compound; water the earth pits regularly in dry seasons; and use an earth mat or counterpoise in rocky, high-resistivity ground."""),
])
PATTERN = STANDARD
