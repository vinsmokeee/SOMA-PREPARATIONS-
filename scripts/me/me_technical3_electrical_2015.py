"""ME Technical Paper III (Subject Specialisation Paper), Electrical / Electrical & Electronics Engineering, BCSE 2015 - real
paper (PDF sent by the founder), held on 11 October 2015. Standard pattern, same as the 2025 Electrical Engineering paper (the
latest), so it is ADDED to the pattern.
Layout: the 2015 paper already matches the latest layout - 30 MCQs, 4 short answers of 5 marks, Case 1 (13 questions:
5 + 5 + 3 + 9 + 2 + 4 + 2 + 2 + 2 + 3 + 8 + 2 + 3 = 50 marks) or Case 2 (14 questions: 36 marks on the meeting hall + 14 on the
street lighting = 50 marks), as printed. Re-laid (no mark changes): case questions printed i.-xiii. (Case 2: i. a)-i) and
ii. a)-e)) are numbered 1.-13. and 1.-14. as in the other modules; sub-parts inside case questions use (i)-(iv); short answer 3
gets a lead-in line before a). Short answer 4 keeps its five 1-mark parts a)-e) and the tariff table is typed into the stem.
All 30 MCQs were typed again from the PDF (superscripts restored in MCQ 1: 10^19 etc.; Ω restored).
Figures cropped from the paper: MCQ 3 (current source 1 A with 1 Ω, 1 Ω and 2 Ω) tech3-electrical-2015-circuit.png; MCQ 18
(binary tree of 1 + 2 + 4 + 8 one-ohm resistors across a 1 V source) tech3-electrical-2015-ladder.png; MCQ 25 (two bulbs in series
across the mains) tech3-electrical-2015-bulbs.png. Labels read clearly.
Replaced by new MCQs (marked new): 8 (overload relays 'are of ... type': thermal, electromagnetic and solid-state overload
relays all exist - no single answer), 27 (DC motor on an AC supply: a series motor runs, a shunt motor does not and overheats -
depends on the motor), 30 (rural tariff block at Nu 0/kWh: a 2015 figure that has changed with later tariff revisions; not
confirmable for today).
Repeats: none found against the live Electrical Engineering bank (2016, 2018-2025). Similar but kept: Case 1 Q5 (why are
transformers rated in kVA/MVA) - a live 2-mark sub-part of a 6-mark Chhukha case question asks the same idea inside a bigger
question; Case 2 Q6 (radial vs ring final circuits with switches) - the live question is about radial vs ring distribution
systems; MCQ 25 (two bulbs P1, P2 in series, total power) - live questions use 40 W/60 W and 100 W/40 W numerical cases.
Fact check: short answer 4e - in 2015 tariffs were approved by the Bhutan Electricity Authority (BEA); the same body is now
called the Electricity Regulatory Authority (ERA) (ERA Strategic Plan 2024-2029, https://era.gov.bt/wp-content/uploads/2024/08/
ERAStrategic2024-2029-2.pdf; ERA Tariff Determination Regulation 2025, https://era.gov.bt/2025/12/08). MCQ 28: Basochhu
(Upper 24 MW + Lower 40 MW = 64 MW).
Assumptions in model answers: short answer 4 uses a 30-day month and reads block II as the next 200 kWh; Case 1 Q2 takes the
given resistances as per-phase values (copper loss 3(I1²R1 + I2²R2) = 502 kW, matching the 502 kW given in Q4); Case 1 Q4 takes
the efficiency on the output basis (output = loading × 25 MVA × 0.8); Case 1 Q3 ignores the auxiliary transformer's losses.
Case 2: the paper gives no mounting height for the street lamps - the question text now says 'take the mounting height as
6 m' (added by Claude; FLAGGED for an expert). Case 2 Q2-Q3 (cable size and length) and Q8 (earthing) depend on the layout and
local wiring rules: the model answers show a method with typical values (1.5 mm² copper lighting circuit) - FLAGGED.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1"
GROUP_TAG = "ee2015"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "electrical-engineering-2025"
ADDS_TO_PAPER = True  # 2025 is the latest Electrical Engineering paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Electrical Engineering"
IMG = "/papers/me/tech3-electrical-2015-"

MCQ = r"""[
{"n": 1, "stem": "One coulomb of electrical charge is contributed by how many electrons?", "opts": ["0.625 × 10¹⁹", "1.6 × 10¹⁹", "10¹⁹", "1.6 × 10¹²"]},
{"n": 2, "stem": "In a series RLC circuit, if C is increased while R and L remain constant, the resonant frequency will", "opts": ["increase", "decrease", "double", "remain the same"]},
{"n": 3, "stem": "In the figure shown, what will be the current passing through the 2 Ω resistor?", "opts": ["0.25 A", "0.75 A", "0.5 A", "1 A"]},
{"n": 4, "stem": "In a pnp transistor, the majority carriers in the emitter are", "opts": ["free electrons", "holes", "neither", "both"]},
{"n": 5, "stem": "In a normally biased npn transistor, the electrons in the emitter have enough energy to overcome the barrier potential of the", "opts": ["base-emitter junction", "base-collector junction", "collector-base junction", "recombination path"]},
{"n": 6, "stem": "The internal resistance of a battery cell increases with", "opts": ["an increase in the concentration of the electrolyte", "an increase in the distance between the two electrodes", "an increase in the area of the plates inside the electrolyte", "an increase in the size of the electrodes"]},
{"n": 7, "stem": "The negative electrode (anode) of a simple voltaic cell is made of", "opts": ["copper", "zinc", "lead", "carbon"]},
{"n": 8, "stem": "Overload relays are of ..... type.", "opts": ["induction", "solid state", "thermal", "electromagnetic"]},
{"n": 9, "stem": "What is the most expensive part of an electric vehicle?", "opts": ["Electric motor", "Body of the car", "Battery", "Controller"]},
{"n": 10, "stem": "The equation of a 25-cycle (25 Hz) sinusoidal current with an rms value of 30 A will be", "opts": ["42.4 sin 50πt", "30 sin 50πt", "30 sin 25πt", "42.4 sin 25πt"]},
{"n": 11, "stem": "The supply voltage for a 400 W, 4 Ω load is", "opts": ["40 V", "400 V", "20 V", "200 V"]},
{"n": 12, "stem": "The time constant of an RL circuit is 1 second and its inductance is 8 H. The resistance of the coil is _______ Ω.", "opts": ["8", "1/8", "0.25", "1"]},
{"n": 13, "stem": "(i) In a star connection, the line current is equal to the phase current.\n(ii) In a delta connection, the line voltage is equal to the phase voltage.\nFor a given phase connected to the particular line, which of the statements is true?", "opts": ["Only (i)", "Only (ii)", "Both (i) and (ii)", "None of these"]},
{"n": 14, "stem": "A delta connection contains three equal impedances of 60 Ω. The impedance of each arm of the equivalent star connection will be", "opts": ["15 Ω", "20 Ω", "30 Ω", "40 Ω"]},
{"n": 15, "stem": "Three elements having conductances G1, G2 and G3 are connected in parallel. Their combined conductance will be", "opts": ["1/(G1 + G2 + G3)", "G1 + G2 + G3", "1/G1 + 1/G2 + 1/G3", "(1/G1 + 1/G2 + 1/G3)⁻¹"]},
{"n": 16, "stem": "Which of the following materials has the highest electrical conductivity?", "opts": ["Steel", "Aluminium", "Copper", "Silver"]},
{"n": 17, "stem": "In a circuit containing two unequal resistors in parallel,", "opts": ["the voltage drops across both are the same", "the currents in both are the same", "the heat losses in both are the same", "the voltage drops are according to their resistance values"]},
{"n": 18, "stem": "All the resistances in the figure shown are 1 Ω each. The current (in amperes) through the battery is", "opts": ["1/15", "2/15", "4/15", "8/15"]},
{"n": 19, "stem": "One (metric) horsepower is equal to", "opts": ["102 W", "75 W", "550 W", "735 W"]},
{"n": 20, "stem": "Permanent magnets are made from which of the following materials?", "opts": ["Soft iron", "Ferromagnetic", "Paramagnetic", "Diamagnetic"]},
{"n": 21, "stem": "Inside a hollow charged conducting sphere, the electric field", "opts": ["is zero", "is a non-zero constant", "changes with distance from the centre of the sphere", "changes with the magnitude of the charge given to the conductor"]},
{"n": 22, "stem": "In which transformer is the secondary nearly short-circuited under normal operating conditions?", "opts": ["PT (potential transformer)", "CT (current transformer)", "Power transformer", "Distribution transformer"]},
{"n": 23, "stem": "The current in a 1 H inductor changes at a rate of 1 A/s. Find the voltage across it.", "opts": ["2 V", "1 V", "0.5 V", "None of these"]},
{"n": 24, "stem": "The electric field at a point at a distance d from a long straight charged conductor is", "opts": ["proportional to d", "inversely proportional to d", "inversely proportional to d²", "none of the above"]},
{"n": 25, "stem": "Two incandescent bulbs rated P1 and P2 for operation at a specified mains voltage are connected in series across the mains, as shown in the figure. The total power supplied by the mains to the two bulbs is", "opts": ["P1P2/(P1 + P2)", "√(P1P2 + P1P2)", "P1 + P2", "√(P1 × P2)"]},
{"n": 26, "stem": "The speed of a 4-pole, 60 Hz synchronous machine will be", "opts": ["1800 rpm", "2400 rpm", "3000 rpm", "3600 rpm"]},
{"n": 27, "stem": "If a DC motor is connected across an AC supply, it will", "opts": ["run at normal speed", "not run", "run at lower speed", "burn due to the heat produced"]},
{"n": 28, "stem": "Which of the following has an installed capacity of 64 MW?", "opts": ["Tala Hydropower Plant", "Chhukha Hydropower Plant", "Kurichhu Hydropower Plant", "Basochhu Hydropower Plants"]},
{"n": 29, "stem": "Short-circuit currents are due to", "opts": ["single phase to ground faults", "phase to phase faults", "two phase to ground faults", "any of these"]},
{"n": 30, "stem": "Rural households of Bhutan have an electricity tariff of Nu 0 per kWh for a consumption of", "opts": ["0-80 kWh", "0-100 kWh", "0-120 kWh", "unlimited kWh"]}
]"""

KEY = {
    1: ("a", "1 C/1.6 × 10⁻¹⁹ C = 6.25 × 10¹⁸ = 0.625 × 10¹⁹ electrons."),
    2: ("b", "f₀ = 1/(2π√(LC)); a larger C lowers f₀."),
    3: ("a", "The 1 A divides between the 1 Ω shunt and the 1 + 2 = 3 Ω branch: I(2 Ω) = 1 × 1/(1 + 3) = 0.25 A."),
    4: ("b", "The emitter of a pnp transistor is p-type: its majority carriers are holes."),
    5: ("a", "Emitter electrons must cross the forward-biased base-emitter junction barrier."),
    6: ("b", "A longer path through the electrolyte between the electrodes means more resistance."),
    7: ("b", "Zinc dissolves (is oxidised) and is the negative electrode of a simple voltaic cell."),
    9: ("c", "The battery pack is the costliest single part of an electric vehicle."),
    10: ("a", "Im = 30√2 = 42.4 A; ω = 2π × 25 = 50π rad/s."),
    11: ("a", "V = √(PR) = √(400 × 4) = 40 V."),
    12: ("a", "τ = L/R, so R = 8/1 = 8 Ω."),
    13: ("c", "Both are true: I_L = I_ph in star and V_L = V_ph in delta."),
    14: ("b", "Balanced delta to star: Z_Y = Z_Δ/3 = 20 Ω."),
    15: ("b", "Conductances in parallel add."),
    16: ("d", "Silver has the highest conductivity of all metals."),
    17: ("a", "Parallel elements share the same voltage."),
    18: ("d", "Stages of 1, 2, 4 and 8 parallel 1 Ω resistors in series: R = 1 + 1/2 + 1/4 + 1/8 = 15/8 Ω; I = 1/(15/8) = 8/15 A."),
    19: ("d", "Metric horsepower ≈ 735.5 W (the imperial hp is 746 W)."),
    20: ("b", "Permanent magnets use hard ferromagnetic materials (e.g. alnico, ferrite, NdFeB)."),
    21: ("a", "Charge resides on the outer surface; the field inside a conductor's cavity is zero."),
    22: ("b", "A CT feeds low-impedance ammeters/relays, so its secondary is almost short-circuited."),
    23: ("b", "v = L di/dt = 1 × 1 = 1 V."),
    24: ("b", "For a long line charge E = λ/(2πε₀d), so E ∝ 1/d."),
    25: ("a", "R1 = V²/P1, R2 = V²/P2; P = V²/(R1 + R2) = P1P2/(P1 + P2)."),
    26: ("a", "Ns = 120f/P = 120 × 60/4 = 1800 rpm."),
    28: ("d", "Basochhu: Upper stage 24 MW + Lower stage 40 MW = 64 MW (Kurichhu 60 MW, Chhukha 336 MW, Tala 1020 MW)."),
    29: ("d", "Any of these faults (LG, LL, LLG, LLL) causes short-circuit current."),
}
FIX = {3: {"image": IMG + "circuit.png"}, 18: {"image": IMG + "ladder.png"}, 25: {"image": IMG + "bulbs.png"}}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "The overload relay most commonly used with small and medium motor starters works on the", ["bimetallic (thermal) principle", "Buchholz (gas) principle", "distance (impedance) principle", "differential principle"], "a",
            "Motor starters normally use bimetallic thermal overload relays that copy the heating of the motor winding."),
    new_mcq(2, T, "A DC series motor that can run satisfactorily on both DC and single-phase AC supplies is called", ["an induction motor", "a universal motor", "a synchronous motor", "a stepper motor"], "b",
            "A laminated series motor (universal motor) runs on DC and AC because field and armature currents reverse together."),
    new_mcq(3, T, "A consumer uses 120 kWh in a month. The tariff is Nu 1.28/kWh for the first 100 kWh and Nu 2.45/kWh above that. The energy bill is", ["Nu 153.60", "Nu 177.00", "Nu 294.00", "Nu 128.00"], "b",
            "100 × 1.28 + 20 × 2.45 = 128 + 49 = Nu 177.00."),
    saq(1, T, "Name five ways to conserve energy at your home. (5 marks)",
        [("Any five practical measures, 1 mark each (e.g. LED lamps, switching off lights/appliances, efficient star-rated appliances, insulation/sealing, solar water heater, using pressure cooker/lids, unplugging standby loads, full loads in washing machines, daylight use)", 5)],
        """1. Replace incandescent bulbs with LED lamps (they use about one-sixth of the energy for the same light) and switch off lights when leaving a room.
2. Switch off appliances at the wall instead of leaving them on standby (TV, chargers, set-top boxes).
3. Buy energy-efficient (star-rated) appliances such as refrigerators and heaters, and keep the refrigerator door closed and its coils clean.
4. Insulate the house and seal gaps around doors and windows so the room heater runs less; use daylight and sunlight for heating where possible.
5. Use a solar water heater, heat only the water needed, cook with lids on and use a pressure cooker or rice cooker efficiently.
(Other valid points: run washing machines with full loads, use timers or thermostats, iron clothes in one batch.)"""),
    saq(2, T, "Prove De Morgan's theorems. Draw the logic gates and the truth table. (5 marks)",
        [("Statement of both theorems: (A + B)' = A'·B' and (A·B)' = A' + B'", 1), ("Proof by truth table for all four input combinations (both theorems)", 2), ("Gate diagrams: NOR = bubbled AND (negative-AND); NAND = bubbled OR (negative-OR)", 2)],
        """De Morgan's theorems: (1) the complement of a sum equals the product of the complements, (A + B)' = A'·B'; (2) the complement of a product equals the sum of the complements, (A·B)' = A' + B'.
Proof by truth table:
A B | A+B | (A+B)' | A' B' | A'·B' | A·B | (A·B)' | A'+B'
0 0 |  0  |   1    | 1  1  |   1   |  0  |   1    |   1
0 1 |  1  |   0    | 1  0  |   0   |  0  |   1    |   1
1 0 |  1  |   0    | 0  1  |   0   |  0  |   1    |   1
1 1 |  1  |   0    | 0  0  |   0   |  1  |   0    |   0
The (A+B)' and A'·B' columns are identical, and so are (A·B)' and A'+B', so both theorems hold for every input.
Gates: theorem 1 - a NOR gate (OR followed by a bubble) is equivalent to an AND gate with inverters (bubbles) on both inputs; theorem 2 - a NAND gate is equivalent to an OR gate with bubbles on both inputs."""),
    saq(3, T, "Answer both parts about hydropower and transmission.\na) What is the main difference between run-of-the-river hydropower and reservoir-type hydropower? Give one advantage and one disadvantage of each type. (3 marks)\nb) Give one advantage and one disadvantage of an HVDC transmission system. (2 marks)",
        [("a) Difference: ROR uses the natural flow with little/no storage; reservoir stores water behind a dam to regulate output", 1), ("a) ROR: + low cost/less submergence and environmental impact, − output falls in the dry (winter) season; reservoir: + firm/peaking power all year, − high cost, submergence, resettlement, sedimentation", 2),
         ("b) HVDC advantage: e.g. lower losses and cheaper line over long distances, no reactive power/stability limit, asynchronous links, fast power control", 1), ("b) HVDC disadvantage: e.g. expensive converter stations, harmonics, needs reactive support, DC circuit breaking difficult, uneconomic for short distances", 1)],
        """a) A run-of-the-river (ROR) scheme diverts the natural river flow through the turbines with little or no storage (at most daily pondage), so output follows the river flow. A reservoir scheme stores water behind a high dam and releases it when needed, so output can be regulated over the day and the seasons.
ROR - advantage: lower cost, small submergence area and less environmental and social impact; disadvantage: output falls sharply in the lean (winter) season and cannot be stored for peaks.
Reservoir - advantage: firm power all year and ability to meet peak demand and regulate floods; disadvantage: high cost, large submergence, resettlement, sedimentation and longer construction time.
b) HVDC advantage: for long distances the line is cheaper (two conductors, smaller towers) with lower losses, no reactive power or stability limit, and it can link asynchronous grids with fast power control. Disadvantage: converter stations are very expensive, produce harmonics and need reactive power; DC circuit breakers are difficult, so HVDC is uneconomic for short distances."""),
    saq(4, T, """A residential consumer in Gelephu has the following connected load: 10 compact fluorescent lamps (CFL) of 15 W each; 5 incandescent lamps (bulbs) of 100 W each; 1 LCD TV of 40 W; 1 electric boiler of 1000 W; 1 rice cooker of 1000 W; 1 refrigerator of 200 W; and 1 electric room heater of 1500 W.
Her use of electricity during a day is: 11 pm to 6 am - 3 CFLs (outdoor) and refrigerator; 6 am to 7 am - electric boiler, TV and refrigerator; 7 am to 8 am - rice cooker and refrigerator; 8 am to 6 pm - refrigerator; 6 pm to 7 pm - electric boiler, refrigerator and TV; 7 pm to 8 pm - rice cooker, 5 CFLs, refrigerator and 3 bulbs; 8 pm to 11 pm - TV, refrigerator and heater.
Electricity tariff: Block I, 0-100 kWh/month, Nu 1.28/kWh; Block II, 101-300 kWh/month, Nu 2.45/kWh; Block III, above 300 kWh/month, Nu 3.23/kWh.
Find:
a) The connected load. (1 mark)
b) The maximum demand. (1 mark)
c) The energy consumed in a day. (1 mark)
d) The monthly energy bill if the consumption is the same every day. (1 mark)
e) Name the electricity regulating body that approves electricity tariffs in Bhutan. (1 mark)""",
        [("a) 150 + 500 + 40 + 1000 + 1000 + 200 + 1500 = 4390 W", 1), ("b) Highest hourly load 8-11 pm: 40 + 200 + 1500 = 1740 W", 1), ("c) 1715 + 1240 + 1200 + 2000 + 1240 + 1575 + 5220 Wh = 14.19 kWh/day", 1),
         ("d) 30 days: 425.7 kWh; 100 × 1.28 + 200 × 2.45 + 125.7 × 3.23 ≈ Nu 1024", 1), ("e) Bhutan Electricity Authority (BEA), now the Electricity Regulatory Authority (ERA)", 1)],
        """a) Connected load = 10 × 15 + 5 × 100 + 40 + 1000 + 1000 + 200 + 1500 = 150 + 500 + 40 + 1000 + 1000 + 200 + 1500 = 4390 W (4.39 kW).
b) Loads in each period: 11 pm-6 am 45 + 200 = 245 W; 6-7 am 1000 + 40 + 200 = 1240 W; 7-8 am 1000 + 200 = 1200 W; 8 am-6 pm 200 W; 6-7 pm 1240 W; 7-8 pm 1000 + 75 + 200 + 300 = 1575 W; 8-11 pm 40 + 200 + 1500 = 1740 W. Maximum demand = 1740 W (1.74 kW), from 8 pm to 11 pm.
c) Energy = 245 × 7 + 1240 × 1 + 1200 × 1 + 200 × 10 + 1240 × 1 + 1575 × 1 + 1740 × 3 = 1715 + 1240 + 1200 + 2000 + 1240 + 1575 + 5220 = 14,190 Wh = 14.19 kWh per day.
d) For a 30-day month: 14.19 × 30 = 425.7 kWh. Bill = 100 × 1.28 + 200 × 2.45 + 125.7 × 3.23 = 128 + 490 + 406.0 = about Nu 1024 per month.
e) The Bhutan Electricity Authority (BEA), the regulator under the Electricity Act of Bhutan 2001, approved tariffs in 2015; it is now called the Electricity Regulatory Authority (ERA)."""),
]

C1 = """CASE 1
A ferro-alloy industry located in Pasakha produces ferro-silicon alloys by melting raw materials at a very high temperature in an electric furnace. The mixture of raw materials is brought to this temperature with the help of heating elements (three electrodes) in the furnace. To improve the performance of the industry, your assignment is to carry out a diagnosis of the transformers used in the industry. The electrical network of the industry has the following connections:
- A three-phase main transformer of 25 MVA, 66 kV/11 kV.
- Two cables come out of the main transformer.
- One cable from the main transformer (after the voltage is stepped down) goes to the three electrodes of the furnace through three single-phase transformers of 7 MVA each. Each electrode is a 3 MW load.
- The other cable from the main transformer goes to 10 different loads (motors, fans and pumps) through a three-phase auxiliary transformer of 2.5 MVA, 11 kV/433 V."""

C2 = """CASE 2
The ministry you work for has a newly constructed meeting hall of 16 m × 10 m. It is to be illuminated with 30 W Light Emitting Diode (LED) lamps. A coefficient of utilisation (CU) of 0.68 and a maintenance factor (MF) of 0.75 are to be used. A minimum illumination of 260 lux is required at the working plane. Use a mounting height of 2 m. The manufacturer gives the lumen output of the LED as 100 lumens per watt. Assume a space to height ratio of 1.25.
You are also required to illuminate the 300 m long road outside the hall with 50 W street lamps of 900 candela. The road is 4 m wide."""


def it(q, m, kp, mod): return (q, m, kp, mod)


Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. Draw the electrical single line diagram for the above network.", 5,
       [("66 kV incomer → 25 MVA, 66/11 kV main transformer with breakers/isolators, CTs/PTs", 1.5), ("11 kV bus with two outgoing cables (breakers)", 1), ("Furnace feeder: three 7 MVA single-phase transformers → three 3 MW electrodes", 1.5), ("Auxiliary feeder: 2.5 MVA, 11 kV/433 V transformer → LV bus → 10 motor/fan/pump loads", 1)],
       """Single line diagram (described): 66 kV incoming line → isolator → circuit breaker (with CT, PT and lightning arrester) → 25 MVA, 66/11 kV three-phase main transformer → 11 kV incomer breaker → 11 kV bus. From the 11 kV bus two cable feeders leave, each through its own breaker and CTs:
Feeder 1 (furnace): 11 kV cable → three 7 MVA single-phase furnace transformers (one per phase) → electrodes 1, 2 and 3 (3 MW each) in the furnace.
Feeder 2 (auxiliary): 11 kV cable → 2.5 MVA, 11 kV/433 V three-phase auxiliary transformer → LV ACB → 433 V bus → 10 outgoing MCCB/starter feeders to motors, fans and pumps.
Symbols: circles for transformers, squares for breakers, single lines for three-phase circuits, ratings written beside each item."""),
    it("2. The main transformer (25 MVA, 66/11 kV) has a primary resistance of 2.78 Ω and a secondary resistance of 0.02 Ω (per phase). Its eddy current loss is 50 kW and its hysteresis loss is 50 kW. Calculate the copper loss and the core loss.", 5,
       [("I1 = 25 × 10⁶/(√3 × 66 × 10³) = 218.7 A; I2 = 25 × 10⁶/(√3 × 11 × 10³) = 1312.2 A", 2), ("Cu loss = 3(I1²R1 + I2²R2) = 398.9 + 103.3 ≈ 502 kW (full load)", 2), ("Core loss = eddy + hysteresis = 50 + 50 = 100 kW", 1)],
       """Full-load currents: I1 = 25 × 10⁶/(√3 × 66,000) = 218.7 A; I2 = 25 × 10⁶/(√3 × 11,000) = 1312.2 A.
Copper loss (taking the resistances per phase) = 3 × I1²R1 + 3 × I2²R2 = 3 × 218.7² × 2.78 + 3 × 1312.2² × 0.02 = 398.9 kW + 103.3 kW ≈ 502 kW at full load.
Core (iron) loss = eddy current loss + hysteresis loss = 50 + 50 = 100 kW (constant at all loads)."""),
    it("3. The total load on the secondary side of the auxiliary transformer is 1 MW and the furnace load is 9 MW (3 MW for each electrode). Calculate the total load on the main transformer and its percentage loading at 0.8 power factor.", 3,
       [("Total load = 1 + 9 = 10 MW", 1), ("At 0.8 pf: 10/0.8 = 12.5 MVA", 1), ("Loading = 12.5/25 = 50%", 1)],
       "Total load = 1 MW + 9 MW = 10 MW (ignoring the losses of the furnace and auxiliary transformers). Apparent power = 10/0.8 = 12.5 MVA. Percentage loading = 12.5/25 × 100 = 50%."),
    it("4. Calculate the efficiency of the main transformer, using a full-load copper loss of 502 kW, a core loss of 100 kW and a rating of 25 MVA at 0.8 pf, for the following loadings: (i) 50% loading [2 marks]; (ii) 60% loading [2 marks]; (iii) 80% loading [2 marks]. (iv) At what ratio of copper loss to core loss does a transformer reach maximum efficiency? Calculate the maximum efficiency and the % loading at which it occurs. [3 marks]", 9,
       [("(i) Output 10 MW; losses 100 + 0.25 × 502 = 225.5 kW; η = 97.8%", 2), ("(ii) Output 12 MW; losses 100 + 0.36 × 502 = 280.7 kW; η = 97.7%", 2), ("(iii) Output 16 MW; losses 100 + 0.64 × 502 = 421.3 kW; η = 97.4%", 2),
        ("(iv) Maximum when copper loss = core loss (ratio 1:1); x = √(100/502) = 0.446 → 44.6% load; output 8.93 MW, losses 200 kW, η_max ≈ 97.8%", 3)],
       """Efficiency η = output/(output + core loss + x² × full-load copper loss), with output = x × 25 MVA × 0.8 = 20x MW.
(i) x = 0.5: output = 10 MW; losses = 100 + 0.25 × 502 = 225.5 kW; η = 10,000/10,225.5 = 97.79%.
(ii) x = 0.6: output = 12 MW; losses = 100 + 0.36 × 502 = 280.7 kW; η = 12,000/12,280.7 = 97.71%.
(iii) x = 0.8: output = 16 MW; losses = 100 + 0.64 × 502 = 421.3 kW; η = 16,000/16,421.3 = 97.43%.
(iv) Maximum efficiency occurs when the variable copper loss equals the constant core loss (ratio 1:1). x = √(100/502) = 0.446, i.e. at about 44.6% of full load (11.2 MVA). Output = 0.446 × 20 = 8.93 MW; losses = 100 + 100 = 200 kW; η_max = 8926/9126 = 97.81%."""),
    it("5. Explain why transformers are rated in kVA or MVA and not in kW or MW.", 2,
       [("Copper loss depends on current and core loss on voltage - neither depends on power factor", 1), ("Load pf is not known to the manufacturer; heating/rating set by V × I, so rating is in VA", 1)],
       "A transformer's losses, which decide its temperature rise and therefore its rating, are copper loss (depending on current, I²R) and core loss (depending on voltage and frequency). Neither depends on the power factor of the load, which the manufacturer does not know. So the rating is the product V × I, i.e. kVA or MVA, not kW."),
    it("6. Explain, with the help of a diagram, how the core loss can be measured by an open-circuit test.", 4,
       [("Circuit: LV side supplied at rated voltage and frequency with voltmeter, ammeter and wattmeter; HV side open", 2), ("No-load current is small, so copper loss is negligible; wattmeter reads core loss", 1), ("Also gives no-load pf, Rc and Xm", 1)],
       """Diagram (described): a variable AC supply (through an autotransformer) at rated frequency is connected to the low-voltage winding with an ammeter in series, a wattmeter (current coil in series, pressure coil across the supply) and a voltmeter across the winding; the high-voltage winding is left open.
Procedure: raise the voltage to rated value. The no-load current (2-5% of rated) is so small that the copper loss in the LV winding is negligible, and the HV winding carries no current. Therefore the wattmeter reading W0 equals the core (iron) loss = hysteresis + eddy current loss at rated voltage.
From the readings: cos φ0 = W0/(V0I0); Iw = I0 cos φ0, Im = I0 sin φ0; Rc = V0/Iw, Xm = V0/Im (shunt branch of the equivalent circuit). The test is done on the LV side for safety and convenient instrument ranges."""),
    it("7. What is silica gel used for in transformers?", 2,
       [("Used in the breather of the conservator", 1), ("Absorbs moisture from air drawn in as the oil contracts, keeping the oil and insulation dry; blue/orange colour turns pink/green when saturated", 1)],
       "Silica gel is placed in the breather connected to the conservator tank. When the oil cools and contracts, air is drawn in through the breather; the silica gel absorbs moisture from this air so that the transformer oil and paper insulation stay dry (moisture lowers dielectric strength). It changes colour (e.g. blue to pink, or orange to green) when saturated and is then replaced or reactivated by heating."),
    it("8. If the owner chooses to install the transformers in another plant in Thimphu (higher altitude), what would be the effect on transformer performance?", 2,
       [("Thinner air above ~1000 m: poorer cooling (lower air density) → higher temperature rise → derating needed", 1), ("Lower dielectric strength of air: external insulation/bushings clearances reduced flashover voltage; correction needed", 1)],
       "Thimphu is at about 2300-2400 m, well above the 1000 m normally assumed in transformer standards. The air is thinner, so cooling by natural or forced air is less effective and the temperature rise at the same load is higher: the transformer must be derated (or given extra cooling). The thinner air also has lower dielectric strength, so the flashover voltage of bushings and external clearances falls and insulation co-ordination must be corrected."),
    it("9. Quite often, because of the supply voltage, the voltage of the transformer is lower than its rated voltage. How can the voltage be regulated in a transformer? Explain.", 2,
       [("Tap changing: changing turns ratio by taps (usually on the HV winding)", 1), ("Off-load tap changer (de-energised) vs on-load tap changer (OLTC) under load with automatic voltage relay", 1)],
       "Voltage is regulated by tap changing: taps on (usually) the high-voltage winding change the number of turns in use and therefore the turns ratio. Reducing the primary turns raises the secondary voltage when the supply is low. An off-circuit tap changer is moved only when the transformer is de-energised (seasonal adjustment); an on-load tap changer (OLTC) changes taps under load, through a diverter switch with transition resistors, controlled automatically by an automatic voltage regulating relay."),
    it("10. When the plant is shut down at night, the power factor of the transformer is observed to be very low. Explain.", 3,
       [("At night the transformer is energised but almost unloaded - only no-load current flows", 1), ("No-load current is mostly magnetising (reactive) current lagging by nearly 90°; active part only supplies core loss", 1.5), ("So pf ≈ 0.1-0.2 lagging", 0.5)],
       "When the plant shuts down, the transformer stays energised but carries almost no load, so the primary draws only the no-load current. This current is mainly the magnetising current needed to set up the core flux, which lags the voltage by nearly 90°; only a small in-phase component supplies the core loss. The power factor is therefore very low (typically 0.1-0.2 lagging). Switching off unloaded transformers or adding capacitors improves it."),
    it("11. The three-phase auxiliary transformer is supplied by the 11 kV line from the main transformer. Calculate its secondary phase and line voltages for the following connections if the turns ratio per phase is 25.4: (i) Y-Y [2 marks]; (ii) Y-Δ [2 marks]; (iii) Δ-Y [2 marks]; (iv) Δ-Δ [2 marks].", 8,
       [("(i) Y-Y: primary phase 6351 V; secondary phase 250 V, line 433 V", 2), ("(ii) Y-Δ: secondary phase = line = 250 V", 2), ("(iii) Δ-Y: primary phase 11 kV; secondary phase 433 V, line 750 V", 2), ("(iv) Δ-Δ: secondary phase = line = 433 V", 2)],
       """Turns ratio per phase = 25.4.
(i) Y-Y: primary phase voltage = 11,000/√3 = 6351 V; secondary phase = 6351/25.4 = 250 V; secondary line = √3 × 250 = 433 V.
(ii) Y-Δ: primary phase = 6351 V; secondary phase = 250 V = secondary line voltage (delta).
(iii) Δ-Y: primary phase = 11,000 V; secondary phase = 11,000/25.4 = 433 V; secondary line = √3 × 433 = 750 V.
(iv) Δ-Δ: primary phase = 11,000 V; secondary phase = secondary line = 433 V."""),
    it("12. What will happen to the transformer if it is supplied with a DC supply of the same voltage?", 2,
       [("DC gives no changing flux: no back emf/self-induced emf, no secondary voltage", 1), ("Current limited only by small winding resistance → very large current, overheating, insulation and winding burn-out (core saturation)", 1)],
       "With DC there is no alternating flux, so no back emf is induced to oppose the supply and no voltage appears on the secondary. The primary current is limited only by the small winding resistance (I = V/R), so a very large current flows, the core saturates and the winding overheats; the fuse or breaker operates or the winding and insulation burn out."),
    it("13. What are the advantages of using one three-phase transformer instead of three single-phase transformers?", 3,
       [("Less core/copper material, smaller, lighter and cheaper (≈ 15-20% less)", 1), ("Higher efficiency, less floor space, one tank/fewer bushings, simpler connections and installation", 1.5), ("(Note: the drawback is a larger spare and full outage on a fault)", 0.5)],
       "A single three-phase unit uses a common core and tank, so it needs less iron, copper, oil and insulation: it is smaller, lighter and about 15-20% cheaper than three single-phase units of the same total rating. It has lower losses (higher efficiency), takes less floor space, has fewer bushings and external connections and is simpler to install and transport. The drawback is that a fault takes out the whole unit and a complete spare is costly, whereas with a single-phase bank one spare unit can replace a faulty phase."),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. Calculate the number of luminaires required for the meeting hall and draw the arrangement of the lamps.", 5,
       [("Lumens required = E × A/(CU × MF) = 260 × 160/(0.68 × 0.75) = 81,569 lm", 2), ("Each lamp 30 × 100 = 3000 lm → N = 27.2 → 28 lamps", 1.5), ("Maximum spacing = 1.25 × 2 = 2.5 m; arrangement 7 × 4 (spacing about 2.3 m × 2.5 m, half spacing at walls)", 1.5)],
       """Area = 16 × 10 = 160 m². Total lumens required = E × A/(CU × MF) = 260 × 160/(0.68 × 0.75) = 41,600/0.51 = 81,569 lm.
Lumens per lamp = 30 W × 100 lm/W = 3000 lm. Number of lamps = 81,569/3000 = 27.2, so 28 lamps.
Maximum spacing = space-height ratio × mounting height = 1.25 × 2 = 2.5 m. Arrangement: 7 rows along the 16 m length (16/7 = 2.29 m apart) × 4 lamps across the 10 m width (10/4 = 2.5 m apart), with the outer lamps about half a spacing (1.1-1.25 m) from the walls: 7 × 4 = 28 lamps in a regular grid."""),
    it("2. Estimate the size of the cable for the lighting circuit.", 2,
       [("Load = 28 × 30 = 840 W; current ≈ 840/(230 × 0.9) ≈ 4 A", 1), ("1.5 mm² copper (PVC) cable is adequate for lighting circuits (rated about 14-16 A), protected by a 6-10 A MCB", 1)],
       "Lighting load = 28 × 30 = 840 W. Current at 230 V (taking pf ≈ 0.9 for LED drivers) = 840/(230 × 0.9) ≈ 4.1 A. A 1.5 mm² copper PVC-insulated cable (current rating about 14-16 A depending on installation) is adequate and keeps the voltage drop small; protect the circuit with a 6 A or 10 A MCB. (The load may be split into two circuits of 14 lamps for flexibility.)"),
    it("3. Estimate the length and size of the cable required.", 5,
       [("Method: route along rows/columns of the grid plus drops and run to the distribution board", 2), ("Example: 4 rows × ~14 m + cross run ~10 m + run to DB ~10 m + switch drops ≈ 85 m route; phase + neutral (+ earth) → ≈ 170-255 m of conductor with ~10% allowance", 2), ("Size 1.5 mm² copper (voltage drop check: well under 3%)", 1)],
       """Method: draw the cable route on the lamp grid, add the run from the distribution board and the drops to switches, then multiply by the number of conductors and add a wastage allowance.
Example estimate: 4 rows of 7 lamps, each row about 14 m between the first and last lamp (6 × 2.29 m) → 4 × 14 = 56 m; cross connections between rows ≈ 3 × 2.5 = 7.5 m; run from the distribution board to the hall ≈ 10 m; switch drops ≈ 10 m. Route length ≈ 85 m. With phase and neutral conductors: 2 × 85 = 170 m, plus about 10% for terminations and wastage ≈ 190 m of 1.5 mm² copper cable (plus about 95 m of earth conductor, or use 3-core 1.5 mm² cable ≈ 95 m).
Size: 1.5 mm² copper (about 0.0121 Ω/m). If the whole 4.1 A flowed to the far end of a 95 m route the drop would be 2 × 95 × 4.1 × 0.0121 ≈ 9.4 V; because the lamps are spread along the route, the real drop is about half (≈ 4.7 V, 2%), within the usual 3% limit. If the run to the board is long, use two circuits or 2.5 mm²."""),
    it("4. What size of earth wire would you use? Why do we use an earth wire?", 2,
       [("Size: same as phase conductor for small circuits, i.e. 1.5 mm² copper (PE = phase size up to 16 mm²)", 1), ("Purpose: low-resistance path for fault current so the MCB/RCD operates quickly; keeps metal parts at earth potential, prevents electric shock and fire", 1)],
       "For a 1.5 mm² copper circuit, use a 1.5 mm² copper protective (earth) conductor - for phase conductors up to 16 mm² the earth conductor is normally the same size as the phase conductor. The earth wire connects exposed metal parts (fittings, boxes) to earth, giving a low-resistance path for fault current so that the MCB or RCD trips quickly; it keeps metal parts near earth potential and so prevents electric shock and fire."),
    it("5. There are two entrances at the two ends of the hall. Your boss wants switches at both ends of the hall. How would you design the circuit? Draw the circuit with one lamp and two switches to demonstrate the design.", 3,
       [("Two-way (staircase) switching with two SPDT (two-way) switches", 1), ("Phase to common of switch 1; two strapping wires L1-L1, L2-L2 between switches; common of switch 2 to lamp; lamp to neutral", 1.5), ("Operation: either switch changes the state of the lamp", 0.5)],
       "Use two-way (staircase) switching with a two-way (SPDT) switch at each entrance. Circuit: phase → common terminal of switch 1; the two outgoing terminals (L1, L2) of switch 1 are joined to L1 and L2 of switch 2 by two strapper wires; common terminal of switch 2 → lamp → neutral; the lamp body is earthed. The lamp is on when both switches connect to the same strapper and off otherwise, so operating either switch changes the state of the lamp. (For more than two points, intermediate switches are added between the strappers.)"),
    it("6. Show the difference between a radial circuit and a ring circuit by drawing diagrams. Use 5 switches for the demonstration.", 5,
       [("Radial: from the DB the cable runs from point 1 to point 5 and ends; one path", 2), ("Ring: cable runs from the DB through points 1-5 and returns to the same DB terminal, forming a loop; two paths to each point", 2), ("Comparison: ring allows smaller cable for the same load and supply continuity if one leg breaks; radial simpler, cheaper, easier fault finding", 1)],
       """Radial circuit (described): from a protective device (MCB) in the distribution board, phase and neutral run to switch/outlet 1, then on to 2, 3, 4 and end at 5. Each point is fed by one path only; the last point is the end of the circuit.
Ring circuit: from the MCB the cable runs through points 1, 2, 3, 4 and 5 and returns to the same MCB/neutral terminals, forming a closed loop; each point is fed from two directions.
Differences: a ring shares current between two paths, so a smaller cable can carry the same load and supply continues if one leg is broken; a radial circuit is simpler and cheaper, easier to test and fault-find, but a break interrupts all points beyond it."""),
    it("7. Name 5 tools you require to install lights and carry out wiring.", 5,
       [("Any five correct tools, 1 mark each (e.g. screwdrivers, combination pliers, wire stripper/cutter, line tester/multimeter, insulation tester (megger), drilling machine, hammer, measuring tape, ladder, conduit bender, fish tape)", 5)],
       "1. Screwdrivers (flat and Phillips, insulated). 2. Combination pliers and side cutters. 3. Wire stripper. 4. Line tester and digital multimeter (and an insulation resistance tester/megger to test the installation). 5. Electric drill with bits, plus hammer, measuring tape, spirit level, ladder, conduit bender and fish tape."),
    it("8. Recommend an earthing system for the meeting hall. Draw and explain.", 5,
       [("Choice: pipe or plate earth electrode (e.g. GI pipe 40 mm × 2.5-3 m, or copper/GI plate 600 × 600 mm) in a pit with charcoal and salt, or chemical earth", 2), ("Drawing/description: electrode, earth lead to main earthing terminal at DB, inspection chamber, watering funnel", 2), ("Target earth resistance low (typically ≤ 1-5 Ω) and tested; all metal parts bonded", 1)],
       """Recommendation: pipe earthing (or plate earthing) connected to the main earthing terminal of the hall's distribution board.
Pipe earth (described drawing): a galvanised iron pipe about 40 mm in diameter and 2.5-3 m long, with holes along its lower part, driven vertically into a pit; the space around it filled with alternate layers of charcoal and salt to keep the soil moist and conductive; a funnel at the top for watering; a brick/concrete inspection chamber with a cover; a GI or copper earth lead (e.g. 8 SWG GI or 4-6 mm² copper) clamped to the pipe and run in a protective pipe to the main earthing terminal. Plate earthing uses a 600 × 600 mm copper or GI plate buried about 1.5-3 m deep in the same charcoal and salt bed.
Two separate electrodes are often provided. The earth resistance is measured with an earth tester and kept low (typically within a few ohms, as local rules require); all metal fittings and the earth conductors of every circuit are bonded to the main earthing terminal, with an RCD for extra protection."""),
    it("9. Compare the following lamps: incandescent lamp, light emitting diode (LED) and compact fluorescent lamp (CFL).", 4,
       [("Efficacy: incandescent ~10-15 lm/W; CFL ~50-70 lm/W; LED ~80-150 lm/W", 1.5), ("Life: incandescent ~1000 h; CFL ~8000-10,000 h; LED ~25,000-50,000 h", 1.5), ("Other: cost, heat, CFL contains mercury and warm-up; LED instant, robust, dimmable, no mercury", 1)],
       """Incandescent: light from a heated tungsten filament; efficacy about 10-15 lm/W (most energy becomes heat); life about 1000 h; cheapest to buy, instant light, good colour rendering; highest running cost.
CFL: a folded fluorescent tube with electronic ballast; about 50-70 lm/W; life about 8000-10,000 h; contains a little mercury (careful disposal), needs a short warm-up, life shortened by frequent switching.
LED: semiconductor light source; about 80-150 lm/W; life about 25,000-50,000 h; instant on, robust, no mercury, low heat, dimmable versions; highest purchase price but lowest running cost.
For the same light, an LED uses about one-sixth of the power of an incandescent lamp and about half that of a CFL."""),
    it("10. Calculate the illumination directly under a street lamp (take the mounting height as 6 m - not given in the paper).", 2,
       [("E = I/h² = 900/6²", 1), ("= 25 lux (contribution of the next lamp negligible)", 1)],
       "Directly below the lamp, E = I/h² = 900/6² = 900/36 = 25 lux (the light from the neighbouring lamps adds only about 0.2 lux)."),
    it("11. Estimate the span between two poles and calculate the number of poles required if the minimum illumination must be 0.6 lux. The span should be between 20 m and 30 m.", 5,
       [("Minimum illumination is midway between poles: E = 2 × I cos θ/d², with d² = h² + (s/2)²", 2), ("With s = 30 m: d = √(36 + 225) = 16.2 m; E = 2 × 900 × 6/16.2³ ≈ 2.6 lux ≥ 0.6 lux - OK", 2), ("Choose 30 m (largest allowed span, fewest poles): 300/30 + 1 = 11 poles", 1)],
       """The lowest illumination on the road is midway between two poles, lit by two lamps. With mounting height h = 6 m and span s, distance to each lamp d = √(h² + (s/2)²), and E = 2 × I cos θ/d² = 2 × I × h/d³.
Try the largest allowed span, s = 30 m: d = √(36 + 225) = 16.16 m; E = 2 × 900 × 6/16.16³ = 10,800/4216 = 2.56 lux, which is more than the 0.6 lux required. So the span can be the maximum, 30 m.
Number of poles = 300/30 + 1 = 11 poles (10 spans)."""),
    it("12. Draw the street light scheme.", 2,
       [("Plan of 300 m road with 11 poles at 30 m spacing on one side, lamps overhanging the road", 1), ("Supply from a feeder pillar/DB with timer or photocell, cable/overhead conductor along poles, each lamp fused and earthed", 1)],
       "Scheme (described): a plan of the 300 m road (4 m wide) with 11 poles on one side at 30 m spacing, each with a 50 W LED lantern on a short bracket overhanging the road at 6 m height. A single-phase supply from a feeder pillar/street-light distribution board (MCB, contactor with timer or photocell) runs along the poles by underground cable or aerial bunched cable; each lamp is tapped off through a fuse/MCB and every pole is earthed."),
    it("13. Estimate the total energy consumption in a month if the street lamps are switched on for 10 hours every day.", 2,
       [("Load = 11 × 50 W = 550 W", 1), ("Energy = 0.55 kW × 10 h × 30 days = 165 kWh per month", 1)],
       "Load = 11 × 50 W = 550 W. Energy = 0.55 kW × 10 h × 30 days = 165 kWh per month."),
    it("14. If equivalent 150 W high-pressure sodium vapour lamps were used instead of the LEDs, how much additional energy would be consumed? What would be the cost of this energy if the tariff is Nu 3 per kWh?", 3,
       [("HPSV: 11 × 150 W × 10 h × 30 = 495 kWh/month", 1), ("Additional energy = 495 − 165 = 330 kWh/month", 1), ("Extra cost = 330 × 3 = Nu 990/month (HPSV total Nu 1485 vs LED Nu 495)", 1)],
       "With 150 W HPSV lamps: 11 × 0.15 kW × 10 h × 30 days = 495 kWh per month. Additional energy = 495 − 165 = 330 kWh per month. Cost of this extra energy = 330 × 3 = Nu 990 per month (total HPSV energy cost Nu 1485 compared with Nu 495 for LED)."),
])
PATTERN = STANDARD
