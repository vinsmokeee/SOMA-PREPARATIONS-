"""ME Technical Paper III (Subject Specialisation Paper), Electrical Engineering, BCSE 2019 - real paper (PDF sent by the founder),
held on 13 October 2019. Standard pattern, same as the 2025 Electrical Engineering paper (the latest), so it is ADDED to the pattern.
The 2019 layout already matches it: 30 MCQs, 4 short answers of 5 marks (printed sub-marks kept), Case I 13 questions = 50 marks,
Case II 7 questions = 50 marks; no re-marking was needed.
Figures cropped from the paper: MCQ 6 (AND-OR gate), 8 (two 20 ohm resistors), 10 (RC circuit with switch), 12 (current
network), short answer 1 (three loads on a substation). MCQ 7 truth table is typed into the stem.
Fixed: MCQ 2 and 13 superscripts retyped (f squared, f to the power 1.6, degrees).
Replaced by new MCQs (marked new): 2 ('hysteresis current' is not a standard term), 4 (shunt generator emf at 1200 rpm:
120 V only if flux is constant, but in a self-excited shunt generator the field current rises too), 16 (fixed capacitor banks
at light or heavy load: both readings are used in textbooks), 18 (impedance relay for earth or interphase faults: more than
one option defensible), 24 ('intermediate voltage range' is not defined).
Repeat (already in the bank, not loaded again; to be recorded as a 2019 appearance): MCQ 17 (relay gets its operating
energy from). Part I therefore has 29 MCQs, not padded.
Similar but kept (different numbers or topic only): short answer 2 (delta resistors, 11 kV and 1100 A; a live question uses
13.2 kV and 1202 A), MCQ 28 (Laplace transform of the unit function; a live question shows a step-function figure).
Re-laid: short answer 4 (printed as i. and ii. a)-e)) is set out as parts a)-e) (the capacitor's wattmeter reading and reactive power are merged, 1.5 marks), printed marks kept.
Assumptions in model answers: short answer 3 b) reads the transformer as single-phase (three-phase values also given) and
regulation as (no-load - full-load)/full-load; Case I question 5 (single line diagram) puts two units on each bus; Case I
question 9 takes the 'extra' revenue as the extra from the Nu 0.35 per unit tariff rise on all energy (the 10% overload and
the combined readings are also shown); Case II question 2 gives the 1500 sq ft figure and the 10 ft x 20 ft figure; Case II
question 7 b) keeps the light output the same (so 80 + 260 10 W LEDs and 8 50 W LEDs). The 'Chhukha' scenario is as printed
(a 3 x 35 MVA, 220/11 kV generator transformer bank).
Figure labels read from the paper: the three loads in short answer 1 are printed small (100 kVA 1.0 pf lights, 300 kVA 0.85 pf
lagging induction motor, 200 kVA 0.8 pf leading synchronous motors).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Electrical Engineering): BCSE 2019, batch 1"
GROUP_TAG = "elec2019"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "electrical-engineering-2025"
ADDS_TO_PAPER = True  # 2025 is the latest Electrical Engineering paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2019 Main Examination, Technical Paper III, Electrical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Electrical Engineering"
IMG = "/papers/me/tech3-elec-2019-"

MCQ = r"""[
{
"n": 1,
"stem": "If the field current is decreased in shunt dc motor, the speed of motor will",
"opts": [
"decrease.",
"remains the same.",
"increase.",
"None of the above."
]
},
{
"n": 2,
"stem": "Hysteresis current will depend on",
"opts": [
"f",
"f²",
"1/f",
"f¹·⁶"
]
},
{
"n": 3,
"stem": "A DC generator without commutator is a",
"opts": [
"DC Motor.",
"DC Generator.",
"AC Generator.",
"Induction Motor."
]
},
{
"n": 4,
"stem": "A Shunt generator running at 1000 rpm has generated emf of 100 V. If the speed increases to 1200 rpm, the generated emf will be nearly",
"opts": [
"210 V",
"110 V",
"220 V",
"120 V"
]
},
{
"n": 5,
"stem": "The power-factor of series resonant circuit is",
"opts": [
"Unity",
"Zero",
"0.8 lagging",
"0.8 leading"
]
},
{
"n": 6,
"stem": "What is the output from gate below:",
"opts": [
"Y = ABC + D",
"Y = ABCD",
"Y = A + BCD",
"Y = AB + CD"
]
},
{
"n": 7,
"stem": "For two inputs A and B to a logic gate, the outputs are: A = 0, B = 0 gives 0; A = 0, B = 1 gives 1; A = 1, B = 0 gives 1; A = 1, B = 1 gives 0. Which logic gate is used?",
"opts": [
"XOR gates",
"NOT gates",
"OR gates",
"NOR gates"
]
},
{
"n": 8,
"stem": "Calculate the power across each 20 ohm resistance.",
"opts": [
"1000W, 1000W",
"500W, 500W",
"1000kW, 1000kW",
"500kW, 500Kw"
]
},
{
"n": 9,
"stem": "A 250V bulb passes a current of 0.3A. Calculate the power in the lamp.",
"opts": [
"75W",
"50W",
"25W",
"90W"
]
},
{
"n": 10,
"stem": "If the switch is closed at t = 0, what is the current in the circuit below:",
"opts": [
"0 A",
"10 A",
"20 A",
"Infinity"
]
},
{
"n": 11,
"stem": "Magnetic field lines form __________ loops from pole to pole.",
"opts": [
"open and closed alternately",
"open",
"closed",
"branched"
]
},
{
"n": 12,
"stem": "In the diagram below, find the current i2, i4 and i5 if i1=3A, i3=1A and i6=1A",
"opts": [
"2A, -1A and 2A respectively",
"4A, -2A and 4A respectively",
"2A, 1A and 2A respectively",
"4A, 2A and 4A respectively"
]
},
{
"n": 13,
"stem": "For a purely inductive circuit with sinusoidal steady-state excitation, the voltage and current phasors, the current lags the voltage by",
"opts": [
"60°",
"90°",
"120°",
"180°"
]
},
{
"n": 14,
"stem": "If the Q for generator is negative, then the reactive power is being",
"opts": [
"generated.",
"neutralized.",
"absorbed.",
"(a) and (b)"
]
},
{
"n": 15,
"stem": "The transmission line parameters are",
"opts": [
"resistance.",
"resistance and capacitance.",
"resistance and inductance.",
"resistance, capacitance and inductance."
]
},
{
"n": 16,
"stem": "Fixed capacitor banks are used in distribution system in order to",
"opts": [
"compensate for reactive power requirements at light loads.",
"compensate for reactive power requirements at heavy loads.",
"compensate for real power requirements at light loads.",
"compensate for real power requirements at heavy loads."
]
},
{
"n": 17,
"stem": "Relay gets its operating energy from",
"opts": [
"Alternator",
"Transformer",
"Overhead line",
"CT and PT"
]
},
{
"n": 18,
"stem": "An impedance relay is used for",
"opts": [
"Earth faults",
"Interphase faults",
"both (a) and (b).",
"None of the above."
]
},
{
"n": 19,
"stem": "The “one unit” of the energy measured in AC circuit is equivalent to",
"opts": [
"one watt-hour.",
"one kilowatt-hour.",
"one watt.",
"one kilowatt."
]
},
{
"n": 20,
"stem": "Which of the following error may arise in wattmeter if it is not compensated for the errors?",
"opts": [
"Voltage coil inductance",
"Voltage coil capacitance",
"Eddy Current",
"All of the above."
]
},
{
"n": 21,
"stem": "The internal resistance of ammeter and voltmeter will be",
"opts": [
"infinity.",
"very high and very small respectively.",
"very small and very high respectively.",
"will be the same for both."
]
},
{
"n": 22,
"stem": "Gain margin of a first and second order system is",
"opts": [
"zero",
"100",
"1",
"infinity"
]
},
{
"n": 23,
"stem": "Frequency range over which response of the system is within acceptable limits is called system",
"opts": [
"modulation frequency.",
"band width.",
"demodulation frequency.",
"carrier frequency."
]
},
{
"n": 24,
"stem": "Which of the following are normally used for transmission of power in the intermediate voltage range?",
"opts": [
"Single phase system",
"3 phase, 3 wire system",
"3 phase, 4 wire system",
"3 phase, 2 wire system"
]
},
{
"n": 25,
"stem": "_______________ is the greatest root mean square (effective) difference of potential between any two legs of the circuit.",
"opts": [
"Phase voltage",
"RMS voltage",
"Line voltage",
"Ground Voltage"
]
},
{
"n": 26,
"stem": "Which of the following wiring system can be used to attain safest possible multi-purpose distribution system for low voltage?",
"opts": [
"Single phase, 2-wire system",
"3 phase, 4-wire wye system",
"3 phase, 4-wire delta system",
"3 phase, 3-wire wye system"
]
},
{
"n": 27,
"stem": "Which of the following coil will have large resonant frequency?",
"opts": [
"A coil with large distributed capacitance.",
"A coil with low distributed capacitance.",
"A coil with large resistance.",
"A coil with low resistance."
]
},
{
"n": 28,
"stem": "The Laplace transform of the unit function is given by",
"opts": [
"1",
"1/s",
"S",
"1/s2"
]
},
{
"n": 29,
"stem": "Which of the following statement is TRUE?",
"opts": [
"The current in a discharging capacitor grows exponentially.",
"The current in a discharging capacitor decays exponentially.",
"The current in the discharging capacitor grows linearly.",
"The current in the discharging capacitor decreases constantly."
]
},
{
"n": 30,
"stem": "Which of the following indicates the units of displacement density?",
"opts": [
"Ampere-meter",
"Coulomb-meter",
"Coulomb/m2",
"Volt m2"
]
}
]"""

KEY = {
    1: ("c", "Weaker field means lower back emf at a given speed, so the motor speeds up (N is inversely proportional to flux)."),
    3: ("c", "Without a commutator the armature emf stays alternating (slip rings give an AC generator)."),
    5: ("a", "At series resonance XL = XC, the impedance is purely resistive, so the power factor is unity."),
    6: ("d", "Two AND gates feed an OR gate: Y = AB + CD."),
    7: ("a", "Output is 1 only when the inputs differ: exclusive-OR."),
    8: ("b", "I = 200/(20 + 20) = 5 A; P = I²R = 25 × 20 = 500 W in each resistor."),
    9: ("a", "P = VI = 250 × 0.3 = 75 W."),
    10: ("b", "At t = 0+ the capacitor is uncharged (acts as a short circuit): I = 100/10 = 10 A."),
    11: ("c", "Magnetic field lines are always closed loops (they continue inside the magnet from south to north)."),
    12: ("a", "At a: i2 = i1 - i3 = 2 A. The return current to the source is i6 + i5 = i1, so i5 = 2 A; i6 = i2 + i4 gives i4 = -1 A (check: i3 = i4 + i5 = 1 A)."),
    13: ("b", "In a pure inductor the current lags the voltage by 90°."),
    14: ("c", "A negative Q for a generator means it is absorbing reactive power (under-excited operation)."),
    15: ("d", "A line has series resistance and inductance and shunt capacitance (and conductance)."),
    19: ("b", "One unit of electrical energy is one kilowatt-hour (kWh)."),
    20: ("d", "Voltage-coil inductance, voltage-coil capacitance and eddy currents all cause wattmeter errors that need compensation."),
    21: ("c", "An ammeter has a very small resistance (low burden); a voltmeter a very high one."),
    22: ("d", "The phase never reaches -180° for first- and second-order systems, so the gain margin is infinite."),
    23: ("b", "The frequency range over which the response is acceptable is the bandwidth."),
    25: ("c", "The greatest r.m.s. voltage between any two lines of a circuit is the line voltage."),
    26: ("b", "A 3-phase, 4-wire wye system with a grounded neutral supplies both line-to-line and line-to-neutral loads, so it is the common multi-purpose low-voltage system."),
    27: ("b", "Self-resonant frequency f = 1/(2π√(LC)): lower distributed capacitance gives a higher resonant frequency."),
    28: ("b", "L{u(t)} = 1/s."),
    29: ("b", "A discharging capacitor current is i = (V/R)e^(-t/RC): it decays exponentially."),
    30: ("c", "Electric displacement density D is charge per unit area: C/m²."),
}
FIX = {6: {"image": IMG + "gate.png"}, 8: {"image": IMG + "power.png"}, 10: {"image": IMG + "switch.png"}, 12: {"image": IMG + "currents.png"}}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "In a transformer core, if the supply frequency is doubled with the flux density kept constant, the hysteresis loss becomes",
            ["half", "the same", "double", "four times"], "c", "Hysteresis loss is proportional to frequency (Steinmetz: k × Bmax^1.6 × f), so it doubles."),
    new_mcq(2, T, "A DC motor has a back emf of 220 V at 1000 rpm with constant field flux. At 800 rpm the back emf is",
            ["176 V", "220 V", "275 V", "160 V"], "a", "With constant flux, Eb is proportional to speed: 220 × 800/1000 = 176 V."),
    new_mcq(3, T, "A shunt capacitor connected across an inductive load improves the power factor because it",
            ["supplies the lagging reactive power of the load", "absorbs the real power of the load", "increases the real power demand", "reduces the supply frequency"], "a",
            "The capacitor supplies the reactive (lagging) current locally, so less reactive current is drawn from the supply."),
    new_mcq(4, T, "The secondary of a current transformer must never be left open circuited while the primary is energised because",
            ["a dangerously high voltage appears across the secondary", "the primary current falls to zero", "the core loses all its flux", "the ratio changes to unity"], "a",
            "With no secondary mmf to oppose it, the core flux becomes very large and induces a very high voltage in the open secondary."),
    new_mcq(5, T, "In a balanced delta-connected load, the line current is",
            ["equal to the phase current", "√3 times the phase current", "3 times the phase current", "the phase current divided by √3"], "b",
            "In delta, I_L = √3 I_ph and V_L = V_ph."),
    saq(1, T, "Assume that a 1 kV, 50 Hz substation supplies three different kinds of loads, as shown in the figure: incandescent lights (100 kVA, 1.0 pf), an induction motor (300 kVA, 0.85 pf lagging) and synchronous motors (200 kVA, 0.8 pf leading).\na) Determine the power factor of the substation. (3 marks)\nb) What value of capacitance is needed in each leg of a delta-connected capacitor bank installed in parallel with the loads to make the substation power factor unity? Round up your answer to the nearest full value. (2 marks)",
        [("a) Real power P = 100 + 300 × 0.85 + 200 × 0.8 = 515 kW", 1), ("a) Reactive power Q = 0 + 300 × 0.527 - 200 × 0.6 = +38.0 kvar (lagging); S = 516.4 kVA", 1), ("a) Power factor = 515/516.4 = 0.997 lagging", 1),
         ("b) Q per leg = 38.04/3 = 12.68 kvar; each leg is across the 1 kV line voltage", 1), ("b) C = Q/(ωV²) = 12,678/(314.16 × 10⁶) = 40.4 µF, so 41 µF per leg", 1)],
        """a) Lights: P = 100 kW, Q = 0. Induction motor: P = 300 × 0.85 = 255 kW, Q = 300 × sin(cos⁻¹ 0.85) = 300 × 0.5268 = +158.0 kvar (lagging). Synchronous motors: P = 200 × 0.8 = 160 kW, Q = 200 × 0.6 = -120 kvar (leading).
Totals: P = 100 + 255 + 160 = 515 kW; Q = 158.0 - 120 = +38.0 kvar; S = √(515² + 38.04²) = 516.4 kVA. Power factor = P/S = 515/516.4 = 0.997 lagging.
b) To reach unity the bank must supply 38.04 kvar. A three-phase bank shares this equally: 12.68 kvar per leg. In a delta bank each leg is across the line voltage, 1 kV. Q = ωCV², so C = 12,678/(2π × 50 × 1000²) = 40.4 × 10⁻⁶ F; rounded up, C = 41 µF per leg.""", image=IMG + "loads.png"),
    saq(2, T, "Three resistors are connected in delta. If the line voltage is 11 kV and the line current is 1100 A, calculate the following:\na) The current in each resistor. (0.5 mark)\nb) The voltage across each resistor. (0.5 mark)\nc) The power supplied to each resistor. (1 mark)\nd) The power supplied to the 3-phase load. (1 mark)\ne) The ohmic value of each resistor, and draw a circuit diagram comprising key information. (2 marks)",
        [("a) I_ph = I_L/√3 = 1100/√3 = 635.1 A", 0.5), ("b) V_ph = V_L = 11 kV", 0.5), ("c) P per resistor = V_ph × I_ph = 11,000 × 635.1 = 6.99 MW", 1), ("d) Total P = 3 × 6.99 = √3 × 11,000 × 1100 = 20.96 MW", 1),
         ("e) R = V_ph/I_ph = 11,000/635.1 = 17.32 Ω", 1), ("e) Diagram: three equal resistors of 17.32 Ω in a closed triangle, lines R, Y, B at the corners, with V_L = 11 kV, I_L = 1100 A, I_ph = 635.1 A marked", 1)],
        """The load is purely resistive, so the power factor is 1.
a) In delta, I_ph = I_L/√3 = 1100/1.732 = 635.1 A.
b) In delta, the voltage across each resistor equals the line voltage: 11 kV.
c) P per resistor = V_ph × I_ph = 11,000 × 635.1 = 6.986 × 10⁶ W ≈ 6.99 MW.
d) Total power = 3 × 6.986 = 20.96 MW (check: √3 × 11,000 × 1100 = 20.96 MW).
e) R = V_ph/I_ph = 11,000/635.1 = 17.32 Ω. Circuit diagram: draw a triangle with a resistor (17.32 Ω) on each side; the three corners are the line terminals R, Y and B, each carrying 1100 A; label 11 kV between lines and 635.1 A in each resistor."""),
    saq(3, T, "Answer all parts about transformers.\na) A transformer's secondary no-load voltage is 480 volts and the full load voltage measures 465 volts. What would be the transformer's regulation percentage? (1 mark)\nb) A 37.5 kVA transformer has a primary voltage rated at 480 volts and a secondary voltage rated at 208 volts. What would be the primary and secondary line current? (1 mark)\nc) With a secondary transformer output of 1,320 watts and a primary input of 1,800 watts, calculate the efficiency of the transformer. (1 mark)\nd) With a turns ratio of 1:2 and a secondary voltage of 960 volts, what would be the primary voltage? (1 mark)\ne) What is the relation between the current ratio and the voltage ratio of the transformer? (1 mark)",
        [("a) Regulation = (480 - 465)/465 = 3.23%", 1), ("b) Ip = 37,500/480 = 78.1 A; Is = 37,500/208 = 180.3 A (single-phase)", 1), ("c) Efficiency = 1320/1800 = 73.3%", 1), ("d) Vp = 960 × 1/2 = 480 V", 1),
         ("e) Is/Ip = Np/Ns = Vp/Vs: the current ratio is the inverse of the voltage ratio", 1)],
        """a) Regulation = (V no-load - V full-load)/V full-load × 100 = (480 - 465)/465 × 100 = 3.23% (3.1% if divided by the no-load voltage).
b) Single-phase: primary current = 37,500/480 = 78.1 A; secondary current = 37,500/208 = 180.3 A. (If the transformer is three-phase: 37,500/(√3 × 480) = 45.1 A and 37,500/(√3 × 208) = 104.1 A.)
c) Efficiency = output/input × 100 = 1320/1800 × 100 = 73.3%.
d) Turns ratio Np:Ns = 1:2, so Vp = Vs × Np/Ns = 960/2 = 480 V.
e) Vp/Vs = Np/Ns = Is/Ip: the current ratio is the inverse of the voltage ratio (a step-up transformer lowers the current by the same factor that it raises the voltage; power is conserved apart from losses).""", marks=5),
    saq(4, T, "A single-phase motor draws a current of 16 A from a 240 V, 60 Hz line. A wattmeter connected into the line gives a reading of 2765 W.\na) Calculate the power factor of the motor and the reactive power it absorbs. (1 mark)\nb) A capacitor having a reactance of 30 Ω is now connected in parallel with the motor. What is the active power reading of the wattmeter [0.5 mark] and the total reactive power absorbed by the capacitor and motor? [1 mark] (1.5 marks)\nc) What is the apparent power of the AC line? (1 mark)\nd) What is the line current? (1 mark)\ne) What is the power factor of the motor/capacitor combination? (0.5 mark)",
        [("a) S = 240 × 16 = 3840 VA; pf = 2765/3840 = 0.72 lagging; Q = √(3840² - 2765²) = 2665 var", 1), ("b) Active power is unchanged: 2765 W", 0.5), ("b) Qc = V²/Xc = 240²/30 = 1920 var (leading); net Q = 2665 - 1920 = 745 var", 1),
         ("c) S = √(2765² + 745²) = 2864 VA", 1), ("d) I = S/V = 2864/240 = 11.9 A", 1), ("e) pf = 2765/2864 = 0.966 lagging", 0.5)],
        """a) Apparent power S = VI = 240 × 16 = 3840 VA. Power factor = P/S = 2765/3840 = 0.72 (lagging for a motor). Reactive power Q = √(S² - P²) = √(3840² - 2765²) = 2665 var.
b) A capacitor takes no real power, so the wattmeter still reads 2765 W. Capacitor reactive power Qc = V²/Xc = 240²/30 = 1920 var (leading); net reactive power = 2665 - 1920 = 745 var (lagging).
c) Apparent power of the line = √(2765² + 745²) = 2864 VA.
d) Line current = S/V = 2864/240 = 11.9 A (down from 16 A).
e) Power factor = P/S = 2765/2864 = 0.966 lagging.""", marks=5),
]
C1 = """CASE I
Chhukha Hydro Power Plant is the oldest hydro power plant in the country with an installed capacity of 336 MW. It has four generating units with a rated output of 84 MW each. Each generator is of vertical shaft, salient pole, 93.333 MVA, 11 kV, 50 Hz, 300 rpm, 0.9 pf with a continuous rated capacity of 102.66 MVA. The four units are connected to two buses, Bus A and Bus B of 220 kV after the terminal voltage of 11 kV is stepped up to 220 kV through a 3 x 35 MVA, 220/11 kV generator transformers. The two buses are connected through a bus coupler. There are four 220 kV feeders, one going to Thimphu, one going to Malbase and two going to Birpara. To cater to the domestic load in the vicinity, there are 2 x 20 MVA, 220/66 kV transformers with two 66 kV feeders, one going to Olakha and one to Phuntsholing.
You are a new recruit in Chhukha Hydropower Plant. You are now given the responsibility to operate, maintain and bring new ideas to seamlessly have the power plant generate optimally and contribute to nation building. As an electrical engineer, answer the following."""
C2 = """CASE II
You are one of the new Electrical Engineers for the Ministry of Economic Affairs. As a Ministry overlooking important Departments for accelerating the socio-economic development of the nation, there are numerous projects, namely office buildings, industrial estates and others. You will soon be assigned to one of the projects and you would be required to have adequate knowledge of electrical engineering to carry out the electrical works. Please answer the following questions to showcase that you are fit for any of the aforementioned assignments."""
def it(q, m, kp, mod): return (q, m, kp, mod)
SC2 = "Scenario: As the Royal Government of Bhutan has entered into a PPA with the Government of India, the tariff for Chhukha Hydropower Plant has been revised from Nu. 2.20 to Nu. 2.55 per unit as per one of the clauses of the PPA. As the rates were increased, the Management of Chhukha Hydropower Plant decided to overload all four Units by 10% during the summer for four months (120 days) as there is excess water and taking into consideration the technical feasibility of the machines. Taking 365 days in a year, CHP generates 20% of the rated capacity during the lean season.\n"
SC3 = "Scenario: Chhukha Hydropower Plant having been in service for the last 30 years, most equipment was becoming obsolete and the Management has decided to upgrade, renovate and modernize the Power Plant. One such initiative was to implement SCADA, and you, being one of the best engineers in the Plant, are tasked with the upgradation of Electro-Mechanical relays to the latest Numerical Relays.\n"
Q += case("elec2019", 1, T, C1, items=[
    it("1. What are isolators and breakers? [2 marks] How are they different in terms of operation? [2 marks]", 4,
       [("Isolator: a switch that gives visible isolation of a de-energised circuit for maintenance", 1), ("Circuit breaker: switching device that makes, carries and breaks normal load and fault current automatically, with arc extinction", 1), ("Difference: isolator is operated only off-load (no arc-quenching), the breaker on load and fault", 1), ("Sequence: open the breaker first then the isolator; close the isolator first then the breaker", 1)],
       """An isolator (disconnector) is a mechanical switch that, when open, gives a visible, safe air gap so that part of the plant can be isolated and worked on. It has no arc-quenching ability and carries no current when operated. A circuit breaker is a switching device that can make, carry and break normal load current and automatically break fault current under protection relay command, extinguishing the arc (oil, SF6, vacuum, air blast).
Differences: an isolator is operated only when the circuit is off load (after the breaker has opened); a breaker is operated on load and on fault; the isolator is manual or motor-operated and slow, the breaker is fast and relay-controlled. Operating sequence: to switch off, open the breaker first and then the isolators; to switch on, close the isolators first and then the breaker."""),
    it("2. What are the two instrument transformers that are commonly used in a power system and briefly describe their functions? [1 + 1 marks]", 2,
       [("Current transformer (CT): steps down large line current to a standard value (1 A or 5 A) for meters and relays", 1), ("Potential (voltage) transformer (PT/VT): steps down high voltage to a standard value (e.g. 110 V) for meters and relays", 1)],
       "The two instrument transformers are the current transformer (CT) and the potential or voltage transformer (PT/VT). A CT is connected in series and reduces the high line current to a standard low value (1 A or 5 A) to feed ammeters, energy meters and protection relays; it also isolates them from the high voltage. A PT is connected in parallel and reduces the high voltage to a standard low value (such as 110 V) for voltmeters, meters and relays, again giving isolation."),
    it("3. What is a power transformer? [1 mark] What does the generator transformer in CHP do [1 mark] and why? [1 mark]", 3,
       [("Power transformer: a large transformer that transfers bulk power between voltage levels in generation and transmission, working near full load", 1), ("The generator transformer steps up 11 kV to 220 kV", 1), ("Why: higher voltage means lower current for the same power, so less I²R loss and smaller conductors over long lines", 1)],
       "A power transformer is a large transformer used to transfer bulk power between circuits at different voltages in generating stations and transmission substations; it is designed to run at or near full load and has high efficiency (distribution transformers, by comparison, serve end users at low load factor). The generator transformer at Chhukha steps up the generator terminal voltage of 11 kV to 220 kV for transmission. This is needed because, for the same power P = √3 VI cos φ, a higher voltage means a lower current, so I²R losses and voltage drop are smaller and thinner conductors can be used over long lines to Thimphu, Malbase and Birpara."),
    it("4. Name the three most common types of fault in a transformer [2 marks] and any three protection tools for transformers. [2 marks] Why is a transformer rated in MVA? [2 marks]", 6,
       [("Three common faults, e.g. winding faults (phase-to-earth / inter-turn), core faults, tank and bushing faults (also overload, external short circuit)", 2), ("Three protections, e.g. differential relay, Buchholz relay, overcurrent/earth fault and restricted earth fault, temperature (WTI/OTI), pressure relief device", 2), ("Rated in MVA because copper loss depends on current and iron loss on voltage, not on power factor, so the rating cannot be given in MW", 2)],
       """Common faults: (1) winding faults - phase-to-earth and turn-to-turn short circuits; (2) core faults - insulation failure between laminations, causing local heating; (3) tank/bushing faults and oil leaks (also overloading and through-faults from outside).
Protection: differential relay (for internal phase and earth faults), Buchholz relay (gas and oil surge from incipient and serious internal faults), overcurrent and earth fault relays (backup), restricted earth fault relay, winding and oil temperature trips, pressure relief valve and surge arresters.
Rating in MVA: the losses in a transformer are the copper loss (which depends on current) and the iron loss (which depends on voltage). Neither depends on the power factor of the load, so the heating limit of the transformer is fixed by its voltage and current, i.e. by MVA, whatever the load power factor is."""),
    it("5. With the scenario described in the first paragraph, draw the single line diagram.", 5,
       [("Four generators (11 kV) each through a generator transformer (11/220 kV) to the 220 kV buses", 2), ("Two buses A and B joined by a bus coupler (breaker with isolators)", 1), ("Four 220 kV feeders (Thimphu, Malbase, 2 x Birpara)", 1), ("2 x 20 MVA 220/66 kV transformers with two 66 kV feeders (Olakha, Phuntsholing)", 1)],
       """Single line diagram (one line for the three phases):
- Four generators G1-G4 (11 kV, 93.333 MVA each), each connected through a breaker to its own generator transformer (11/220 kV). G1 and G2 feed Bus A, G3 and G4 feed Bus B through breakers and isolators.
- Bus A and Bus B (220 kV) joined by a bus coupler (circuit breaker with isolators on each side).
- Four 220 kV feeders leaving the buses, each with isolators, breaker, CT and PT: Thimphu, Malbase, and two to Birpara.
- Two 220/66 kV, 20 MVA transformers connected to the 220 kV bus, feeding a 66 kV bus with two 66 kV feeders: Olakha and Phuntsholing.
Use the standard symbols for generator, transformer, breaker, isolator and bus; the grouping of units on the buses is shown as an example (the paper does not say which units are on which bus)."""),
    it("6. What do you understand by the term reactive power? [2 marks] How will it affect your plant operations? [2 marks] What is its unit? [1 mark]", 5,
       [("Reactive power: the power that moves back and forth between source and magnetic/electric fields (Q = VI sin φ); it does no useful work but is needed to set up fields", 2), ("Effect: extra current, more losses and voltage drop; limits real power the generator can supply (MVA/pf rating); voltage control and excitation limits", 2), ("Unit: var (kvar, Mvar)", 1)],
       "Reactive power is the part of the power in an AC circuit that is exchanged between the source and the magnetic fields of inductive equipment (transformers, motors, lines) or the electric fields of capacitors; Q = V I sin φ. It does no net work but is essential to maintain voltage. In the plant, a high reactive demand raises the current in generators, transformers and lines (more I²R loss and heating), makes the voltage fall or rise, and uses up the generators' MVA capacity (a 93.3 MVA unit at 0.9 pf gives 84 MW), so the real power output may have to be reduced; the operator controls it with generator excitation (AVR), transformer taps and compensation. Its unit is the var (volt-ampere reactive), commonly kvar or Mvar."),
    it(SC2 + "7. Express 1 unit of electrical energy in joules. [3 marks]", 3,
       [("1 unit = 1 kWh = 1000 W × 3600 s", 2), ("= 3.6 × 10⁶ J (3.6 MJ)", 1)],
       "One unit of electrical energy is one kilowatt-hour: 1 kWh = 1000 W × 3600 s = 3.6 × 10⁶ J = 3.6 MJ."),
    it(SC2 + "8. How much energy can Chhukha generate in a year considering both peak and lean season? [5 marks]", 5,
       [("Summer: 336 × 1.1 = 369.6 MW for 120 days × 24 h = 2880 h", 1.5), ("Summer energy = 369.6 × 2880 = 1,064,448 MWh", 1), ("Lean: 20% of 336 = 67.2 MW for 245 days × 24 = 5880 h", 1.5), ("Lean energy = 395,136 MWh; total = 1,459,584 MWh (about 1460 GWh)", 1)],
       "Summer (peak) season: output = 336 MW × 1.10 = 369.6 MW for 120 days = 120 × 24 = 2880 h, so energy = 369.6 × 2880 = 1,064,448 MWh. Lean season: 365 - 120 = 245 days = 5880 h at 20% of 336 MW = 67.2 MW, energy = 67.2 × 5880 = 395,136 MWh. Total energy in a year = 1,064,448 + 395,136 = 1,459,584 MWh ≈ 1460 GWh (1.46 TWh)."),
    it(SC2 + "9. How much extra can Chhukha Hydro Power Plant earn in terms of revenue with the revised tariff? [3 marks]", 3,
       [("Energy generated = 1,459,584 MWh = 1,459,584,000 units", 1), ("Tariff rise = 2.55 - 2.20 = Nu 0.35 per unit", 1), ("Extra revenue = 1,459,584,000 × 0.35 = about Nu 510.9 million", 1)],
       "Using the energy from question 8: 1,459,584 MWh = 1,459,584,000 units (kWh). Increase in tariff = 2.55 - 2.20 = Nu 0.35 per unit. Extra revenue = 1,459,584,000 × 0.35 = Nu 510,854,400 ≈ Nu 510.9 million a year. (Other readings are also acceptable if clearly stated: the extra from the 10% overload alone is 33.6 MW × 2880 h = 96,768 MWh × Nu 2.55 = Nu 246.8 million; the total gain over the old arrangement, 1,362,816 MWh at Nu 2.20 = Nu 2,998.2 million versus Nu 3,721.9 million now, is about Nu 723.7 million.)"),
    it(SC2 + "10. What is the full form of PPA? [2 marks] Explain briefly. [2 marks]", 4,
       [("PPA = Power Purchase Agreement", 2), ("A long-term contract between a power seller (generator) and a buyer that fixes quantity, tariff, delivery point, duration and terms", 2)],
       "PPA stands for Power Purchase Agreement. It is a legal, usually long-term, contract between a seller of electricity (such as a hydropower plant or its government) and a buyer (such as a utility or another country) that sets out the tariff and how it is revised, the quantity and delivery point, the term, payment, metering and the rights and duties of each side."),
    it(SC3 + "11. What is the difference between an electro-mechanical relay and a numerical relay? [3 marks]", 3,
       [("Electro-mechanical: moving parts (disc, armature), one function, setting by dial, slow, ageing and maintenance, no records", 1.5), ("Numerical: microprocessor with A/D conversion; many protection, measurement, control and recording functions; adjustable settings; self-monitoring; communication; fast and compact", 1.5)],
       "An electro-mechanical relay works by electromagnetic force on a moving armature or induction disc; it performs one function, has dial settings, wears and needs regular testing, and is bulky, slow, and gives no records. A numerical relay samples the current and voltage, converts them to digital form (A/D) and processes them with a microprocessor: one device gives many protection functions, measurement, fault and event records, self-supervision, flexible settings and communication with SCADA, and it is compact and fast with less maintenance."),
    it(SC3 + "12. What is the full form of SCADA? [1 mark] Explain briefly. [3 marks]", 4,
       [("SCADA = Supervisory Control and Data Acquisition", 1), ("Remote terminal units/IEDs collect field data (status, measurements) and send to a control centre through communication links", 1), ("Master station/HMI shows data, alarms and trends and sends control commands (e.g. breaker open/close)", 2)],
       "SCADA stands for Supervisory Control and Data Acquisition. Sensors and intelligent devices (RTUs, relays, meters) in the plant collect field data - breaker positions, voltages, currents, power, alarms - and send it over communication links to a control centre. There the master station and operator screens (HMI) display it, record alarms and trends, and allow the operator to issue remote commands such as opening or closing a breaker or changing a set point, giving centralised monitoring and control."),
    it(SC3 + "13. Explain briefly the working principle of a differential relay. [3 marks]", 3,
       [("Compares the currents entering and leaving the protected equipment using CTs on both sides", 1), ("Healthy or external fault: the CT secondary currents balance, no operating current", 1), ("Internal fault: the difference (operating) current exceeds the setting, so the relay trips the breakers", 1)],
       "A differential relay compares the current entering the protected equipment (such as a transformer or generator) with the current leaving it, using CTs at both ends whose secondaries are connected so that, in normal operation and for faults outside the zone, the two secondary currents are equal and cancel and no current flows in the relay coil. For a fault inside the protected zone the currents no longer balance; the difference current flows through the relay operating coil, and when it exceeds the setting (and the restraint from the through current) the relay trips the circuit breakers on both sides."),
])
Q += case("elec2019", 2, T, C2, items=[
    it("1. You have been called to one of the project sites at Pasakha, where air-conditioners are being installed. One of the motors draws 4.5 kW from the power lines and it delivers 5 horsepower of output. Calculate the efficiency of the motor. [1 HP = 746 W] [3 marks] If an air conditioner motor compressor unit consumes 8500 volt-amperes of power at a line voltage of 240 volts, calculate the current flowing through the circuit for determining the ampacity. [2 marks]", 5,
       [("Output = 5 × 746 = 3730 W", 1), ("Efficiency = 3730/4500 = 82.9%", 2), ("I = S/V = 8500/240", 1), ("= 35.4 A", 1)],
       "Output power = 5 × 746 = 3730 W. Efficiency = output/input = 3730/4500 = 0.829 = 82.9%. For the compressor unit, apparent power S = VI, so I = 8500/240 = 35.4 A; this is the current used to determine the conductor ampacity (the conductor and breaker are then chosen with the required margin, e.g. 125% for a continuous motor load)."),
    it("2. You are now assigned to design a 1500 square feet single-family one-bathroom dwelling at the Pasakha Industrial housing colony, which has a 12 kW electric range and a 5.5 kW, 240 volt drying machine. What would be the general lighting load? [2 marks] If the dwelling has the outside dimension of 10 feet x 20 feet, what would be the general lighting load required in VA? [NEC 220.40: 3 VA per square foot] [2 marks]", 4,
       [("General lighting load = 1500 ft² × 3 VA/ft² = 4500 VA", 2), ("For 10 ft × 20 ft = 200 ft²: 200 × 3 = 600 VA", 2)],
       "At 3 VA per square foot, the general lighting load of the 1500 ft² dwelling is 1500 × 3 = 4500 VA (4.5 kVA). (The range and dryer are separate appliance loads and are not part of the general lighting load.) For the outside dimensions of 10 ft × 20 ft the area is 200 ft², so the general lighting load is 200 × 3 = 600 VA."),
    it("3. The following loads are connected in the office of the Department of Trade. Sub-circuit 1: 2 lamps each of 1000 W, 4 fans each of 80 W and 2 TVs each of 120 W. Sub-circuit 2: 6 lamps each of 80 W, 5 sockets each of 100 W and 4 lamps each of 800 W. If the supply voltage is 230 V AC, calculate the circuit current for each circuit [3 marks] and the total load. [2 marks]", 5,
       [("Sub-circuit 1: 2000 + 320 + 240 = 2560 W; I = 2560/230 = 11.1 A", 1.5), ("Sub-circuit 2: 480 + 500 + 3200 = 4180 W; I = 4180/230 = 18.2 A", 1.5), ("Total load = 6740 W (6.74 kW)", 1), ("Total current = 6740/230 = 29.3 A", 1)],
       "Taking unity power factor. Sub-circuit 1: 2 × 1000 + 4 × 80 + 2 × 120 = 2000 + 320 + 240 = 2560 W, I1 = 2560/230 = 11.13 A. Sub-circuit 2: 6 × 80 + 5 × 100 + 4 × 800 = 480 + 500 + 3200 = 4180 W, I2 = 4180/230 = 18.17 A. Total load = 2560 + 4180 = 6740 W = 6.74 kW; total current = 6740/230 = 29.3 A (= 11.13 + 18.17)."),
    it("4. A factory site has the following load demand: lighting system = 2000 W; air conditioning and ventilation = 20,000 W; to run the actual machines in the factory = 15 MW. The power authority, looking at the load demand, instructs the industry site to procure a suitable transformer to use at site. (i) Why is it important to install a transformer in this case? [1 mark] (ii) As per the standards it is safer to have a transformer 20% more than the required capacity. The power factor is usually around 80%. With this information, what would be the suitable rating of the transformer for this factory site? [5 marks] (iii) It was found that the load demand during the initial operation of such a factory was 20% and for the second year 50%. What would be the actual power consumed during these two years? [2 marks] (iv) During the load trend study, it was found that a similar factory in the past has not consumed more than 80% of the total load demand during full operation. In this respect, what capacity of transformer would be required keeping 20% safety above requirement? [3 marks]", 11,
       [("(i) A transformer steps the supply voltage to the voltage the factory needs (and isolates it and matches the load to the grid)", 1), ("(ii) Total load = 2 + 20 + 15,000 = 15,022 kW", 1.5), ("(ii) kVA = 15,022/0.8 = 18,777.5 kVA", 1.5), ("(ii) With 20% margin: 18,777.5 × 1.2 = 22,533 kVA, so a 25 MVA standard unit", 2), ("(iii) Year 1: 0.2 × 15,022 = 3,004 kW (3.0 MW); year 2: 0.5 × 15,022 = 7,511 kW (7.5 MW)", 2), ("(iv) 0.8 × 15,022 = 12,017.6 kW; /0.8 = 15,022 kVA; × 1.2 = 18,026 kVA, so a 20 MVA standard unit", 3)],
       """(i) The transformer converts the high supply (grid) voltage to the lower voltage at which the factory's motors, air conditioning and lighting work, gives galvanic isolation and matches the connection to the grid; without it the factory cannot be supplied at the right voltage.
(ii) Total connected demand = 2000 W + 20,000 W + 15,000,000 W = 15,022,000 W = 15,022 kW. Required kVA = kW/pf = 15,022/0.8 = 18,777.5 kVA. Adding the 20% safety margin: 18,777.5 × 1.2 = 22,533 kVA ≈ 22.5 MVA; the next standard rating, 25 MVA, is chosen.
(iii) First year: 20% × 15,022 kW = 3,004.4 kW (about 3.0 MW). Second year: 50% × 15,022 kW = 7,511 kW (about 7.5 MW).
(iv) Maximum demand = 80% × 15,022 = 12,017.6 kW. kVA = 12,017.6/0.8 = 15,022 kVA. With 20% margin: 15,022 × 1.2 = 18,026 kVA ≈ 18 MVA; the next standard size, 20 MVA, would be required."""),
    it("5. In any electrical wiring, earthing is very important. Please explain why we need earthing. [3 marks] What is the difference between earthing and grounding? [2 marks]", 5,
       [("Safety: gives a low-resistance path so that fault current flows and the protective device trips; keeps exposed metal at a safe potential and protects people", 1.5), ("Protects equipment, limits over-voltages (lightning and surges), stabilises system voltage", 1.5), ("Earthing: connecting the metal frames/non-current-carrying parts of equipment to earth; grounding: connecting a current-carrying part of the system (e.g. the neutral) to earth", 2)],
       "Earthing is needed to protect people and property. If insulation fails, the exposed metal parts are connected to earth through a low-resistance path, so a large fault current flows and trips the fuse or breaker quickly, and the metal does not stay at a dangerous voltage (shock and fire risk). It also drains lightning and switching surges, protects equipment and keeps the system voltage steady with respect to earth. Difference (as used in many codes): earthing connects the non-current-carrying metal parts of equipment (frames, enclosures, conduits) to the general mass of earth for safety, while grounding connects a part of the electrical system itself (usually the neutral point of a transformer or generator) to earth for system operation. In American usage 'grounding' is used for both; in British usage 'earthing' is the common word."),
    it("6. You are assigned to work on the illumination for one of the office spaces as it is being remodelled. The contractors executing the work have purchased fluorescent lamps with a rated luminous flux of 1750 lm. The desired illumination on the keyboard surfaces is 175 lx. Assume a single lamp illuminates each office desk. (i) What distance above the surface should the lights be placed to achieve the desired illumination? [3 marks] (ii) If the contractors had also already purchased fixtures to hold the lights that, when installed, would be 1.5 m above the office desk surface, would the desired illuminance be achieved? [3 marks] (iii) If not, would the illuminance be greater or less than desired? [1 mark] (iv) What change in the lamp's luminous flux would be required to achieve the desired illuminance? [3 marks] [Hint: E = P/(4πr²)]", 10,
       [("(i) r = √(P/(4πE)) = √(1750/(4π × 175)) = 0.89 m", 3), ("(ii) At 1.5 m: E = 1750/(4π × 1.5²) = 61.9 lx, which is not 175 lx: not achieved", 3), ("(iii) The illuminance is less than desired", 1), ("(iv) Required flux = 175 × 4π × 1.5² = 4948 lm (about 4950 lm), i.e. an increase of about 3200 lm (2.8 times)", 3)],
       """The hint treats the lamp as a point source: E = P/(4πr²), where P is the luminous flux (lm) and r the distance (m).
(i) r = √(P/(4πE)) = √(1750/(4π × 175)) = √0.7958 = 0.892 m, so the lamp should be about 0.89 m above the desk.
(ii) At 1.5 m: E = 1750/(4π × 1.5²) = 1750/28.27 = 61.9 lx. This is far less than 175 lx, so the desired illuminance would not be achieved.
(iii) The illuminance (61.9 lx) would be less than desired.
(iv) Required flux at 1.5 m: P = E × 4πr² = 175 × 4π × 2.25 = 4948 lm, about 4950 lm. The flux must increase by about 3200 lm, i.e. to roughly 2.83 times the present 1750 lm."""),
    it("7. In continuation of question 6, you are also assigned to study the lighting system of your entire office and propose an LED lighting system to reduce the cost. The installed lighting system in your office is: incandescent bulbs, 40 pieces, 100 W, 1500 lm each; CFL tubes, 75 pieces, 40 W, 2600 lm each; halogen flood lights, 10 pieces, 250 W, 2800 lm each. The new LED lighting system has the following ratings: 10 W, 750 lm and 50 W, 3500 lm. (i) With the given information, what would be the monthly electricity bill assuming the lights are continuously on for 30 days in a month and Nu. 2.5 per unit? [2 marks] (ii) All incandescent and CFL lamps are replaced by the 10 W LED and the halogen flood lights by the 50 W LED. Keeping the light output the same, how much reduction can you bring in terms of wattage? [5 marks] What is the cost saving? [2 marks] (iii) What does LED stand for? [1 mark]", 10,
       [("(i) Load = 4000 + 3000 + 2500 = 9500 W = 9.5 kW; energy = 9.5 × 720 = 6840 kWh; bill = Nu 17,100", 2), ("(ii) Same light output: incandescent 60,000 lm = 80 LEDs (800 W); CFL 195,000 lm = 260 LEDs (2600 W); halogen 28,000 lm = 8 LEDs of 50 W (400 W)", 3), ("(ii) New load 3800 W; reduction = 9500 - 3800 = 5700 W (60%)", 2), ("(ii) Saving = 5.7 kW × 720 h × Nu 2.5 = Nu 10,260 per month", 2), ("(iii) LED = Light Emitting Diode", 1)],
       """(i) Connected load = 40 × 100 + 75 × 40 + 10 × 250 = 4000 + 3000 + 2500 = 9500 W = 9.5 kW. Hours in 30 days = 720 h. Energy = 9.5 × 720 = 6840 kWh. Bill = 6840 × 2.5 = Nu 17,100 a month.
(ii) Total light output must stay the same. Incandescent: 40 × 1500 = 60,000 lm needs 60,000/750 = 80 LEDs of 10 W = 800 W. CFL: 75 × 2600 = 195,000 lm needs 195,000/750 = 260 LEDs of 10 W = 2600 W. Halogen: 10 × 2800 = 28,000 lm needs 28,000/3500 = 8 LEDs of 50 W = 400 W. New load = 800 + 2600 + 400 = 3800 W. Reduction in wattage = 9500 - 3800 = 5700 W (60%).
Cost: new bill = 3.8 × 720 × 2.5 = Nu 6840 a month, so the saving = 17,100 - 6,840 = Nu 10,260 a month (5.7 kW × 720 h × Nu 2.5).
(iii) LED stands for Light Emitting Diode."""),
])
PATTERN = STANDARD
