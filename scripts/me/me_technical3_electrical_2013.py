"""ME Technical Paper III (Subject Specialisation Paper), Electrical Engineering / Electrical & Electronics Engineering, BCSE
2013 - real paper (PDF sent by the founder), held on 14 October 2013. Standard pattern, same as the 2025 Electrical
Engineering paper (the latest), so it is ADDED to the pattern.
Layout: the 2013 paper already matches the latest layout - 30 MCQs, 4 short answers of 5 marks, Case 1 (21 questions A-U:
5+2+2+2+1+3+2+3+2+3+3+2+3+3+2+1+3+3+1+2+2 = 50 marks) or Case 2 (15 questions A-O: 5+2+4+4+5+2+5+3+3+2+2+3+5+3+2 = 50 marks),
as printed. Re-laid (no mark changes): case questions printed A.-U. and A.-O. are numbered 1.-21. and 1.-15. as in the other
modules; Case 1 L's options a./b. and Case 2 M's i./ii. become (i)/(ii). Short answer 1 gets a lead-in line before a), and its
part a) keeps (i) X - Y and (ii) Y - X (1 mark each). Short answer 3 (printed as one 5-mark question with two asks) stays one
question; its marking guide gives 3 marks to the power transfer capability and 2 to the effect of capacitance.
All 30 MCQs were typed again from the PDF: Omega and degree signs restored (MCQs 3, 9, 12, 18), polar angles restored in MCQ 12,
MCQ 6 option d '3464' -> '3464 V', MCQ 7 options printed in volts for a current -> amperes ('0 A' ...), MCQ 26 'Ariel' ->
'Aerial', MCQ 24 'the can be' -> 'they can be', MCQ 18 alpha given per degree C.
Figures cropped from the paper: MCQ 4 (node VA: VS1 15 V, R1 68 ohm, R2 30 ohm, R3 100 ohm, VS2 8 V) tech3-electrical-2013-node.png;
MCQ 10 (VS1 12 V, VS2 6 V, R1 = R2 = R3 = 120 ohm) tech3-electrical-2013-superposition.png; MCQ 19 (a-c 0.77 ohm; c-d 4, 6 and
3 ohm in parallel; d-e 6 ohm; a-e 8 ohm; e-b 15 ohm) tech3-electrical-2013-rab.png; MCQ 20 (100 V, 30 ohm series, 20 ohm shunt,
48 ohm to A) tech3-electrical-2013-rth.png. Labels read clearly (MCQ 19 is a low-resolution picture in the paper: '15 OHM' and
'0.77 OHM' read with care; with these values R_ab = 19.03 ohm, which matches option c).
Replaced by new MCQs (marked new): 16 ('silicon steel used in laminations mainly reduces': the silicon content reduces
hysteresis loss and also raises resistivity, while the laminations reduce eddy-current loss - two defensible answers), 21
(advantage of high-voltage transmission: 'power loss will be less' and 'reduces the voltage drop in the line impedance' are both
true), 28 (which is NOT true about earthing: 'maintains constant line voltage' and 'replaces fuse' are both untrue).
Repeats: none found against the live Electrical Engineering bank (2015, 2016, 2018-2025). Similar but kept: MCQ 19 (series-
parallel reduction a-c-d-e) - the live 2025 short answer 3 uses a similar network with other values (2, 3, 6 and 16 ohm);
MCQ 10 - a live short answer asks for superposition on a different circuit; Case 2 D (what is earthing and why) - live 2021
and 2019 case questions ask this inside bigger questions with other asks; Case 2 G (when radial main wiring is used and its
disadvantage) - live questions ask to draw/compare radial and ring circuits or distribution systems.
Fact checks: Case 1 U - Chendebji micro hydro (about 70 kW, Trongsa; UNFCCC CDM co-benefits note 'CDM Cobenefits Chendebji
Bhutan', https://cdm.unfccc.int/about/ccb/CDM_Cobenefits_Chendebji_Bhutan.pdf) and the Sengor micro hydro demonstration plant
(Mongar; UNDP-GEF evaluation, https://erc.undp.org/evaluation/documents/download/3253). Case 2 N - in 2013 the second ask was
'What is the commonly used lamp along the Thimphu expressway?'; the expressway lighting has been replaced since (The Bhutanese,
'Darkness on Expressway for another two months as repair and replacement works go on', https://thebhutanese.bt/?p=11667, relit
with induction lamps), so the 2013 answer is out of date: the second ask now reads 'Which type of lamp is now preferred for new
street lighting, and why?' (FLAGGED for an expert).
Assumptions in model answers (FLAGGED for an expert): Case 1 C assumes the plant generates exactly the 120 kW demand all year;
Case 1 D - the paper gives no plant life or interest rate: the model answer shows the annual energy and the unit cost for a
stated life (25 years, no interest: about Nu 0.40/kWh; the whole capital on one year's energy gives about Nu 10/kWh) - any
clearly stated assumption earns the marks; Case 1 P takes 0.8 lagging (usual generator rating). Case 2 A - 'demand loads as
practised in the country': the ERA Internal House Wiring Regulations could not be opened from here; the model answer takes each
16 A power socket outlet as 1000 W (IS 732/CPWD practice, as in the 2024 module) and an overall demand factor of 0.6 (as in the
2021 module) - the expert should replace these with the factors in the current Bhutan wiring regulations.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Electrical Engineering): BCSE 2013, batch 1"
GROUP_TAG = "ee2013"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "electrical-engineering-2025"
ADDS_TO_PAPER = True  # 2025 is the latest Electrical Engineering paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2013 Main Examination, Technical Paper III, Electrical Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Electrical Engineering"
IMG = "/papers/me/tech3-electrical-2013-"

MCQ = r"""[
{"n": 1, "stem": "The open circuit test is carried out in a transformer to find the", "opts": ["Cu loss", "Core loss", "Total loss", "Insulation resistance"]},
{"n": 2, "stem": "You are measuring the current in a circuit that is operated on an 18 V battery. The ammeter reads 40 mA. Later you notice the current has dropped to 20 mA. How much has the voltage changed?", "opts": ["9 V", "900 mV", "0 V", "18 V"]},
{"n": 3, "stem": "A 120 V lamp-dimming circuit is controlled by a rheostat and protected from excessive current by a 3 A fuse. To what minimum resistance value can the rheostat be set without blowing the fuse? Assume a lamp resistance of 20 Ω.", "opts": ["40 Ω", "4 Ω", "2 Ω", "20 Ω"]},
{"n": 4, "stem": "Find the node voltage VA in the circuit shown.", "opts": ["518 mV", "5.18 V", "9.56 V", "956 mV"]},
{"n": 5, "stem": "The branch current method uses", "opts": ["Kirchhoff's voltage and current laws", "Thevenin's theorem and Ohm's law", "Kirchhoff's current law and Ohm's law", "the superposition theorem and Thevenin's theorem"]},
{"n": 6, "stem": "In a certain three-wire Y-connected generator, the phase voltages are 2 kV. The magnitudes of the line voltages are", "opts": ["2000 V", "6000 V", "666 V", "3464 V"]},
{"n": 7, "stem": "A three-phase generator is connected to three 90 Ω load resistors. Each coil generates 120 V ac. A common neutral line exists. How much current flows through the common neutral line?", "opts": ["0 A", "1.33 A", "3.99 A", "2.66 A"]},
{"n": 8, "stem": "When the current is 2.5 A, how many coulombs pass a point in 0.2 s?", "opts": ["12.5 C", "1.25 C", "0.5 C", "5 C"]},
{"n": 9, "stem": "A 6 V battery is connected to a 300 Ω load. Under these conditions, it is rated at 40 Ah. How long can it supply current to the load?", "opts": ["1 h", "200 h", "2,000 h", "10 h"]},
{"n": 10, "stem": "Find the current in R2 of the given circuit, using the superposition theorem.", "opts": ["16.7 mA", "33.3 mA", "50 mA", "16.6 mA"]},
{"n": 11, "stem": "If the cross-sectional area of a magnetic field increases, but the flux remains the same, the flux density", "opts": ["Increases", "Decreases", "Remains the same", "Doubles"]},
{"n": 12, "stem": "A 12 kΩ resistor is in series with a 90 mH coil across an 8 kHz ac source. Current flow in the circuit, expressed in polar form, is I = 0.3∠0° mA. The source voltage, expressed in polar form, is", "opts": ["3.84∠20.6° V", "12.8∠20.6° V", "0.3∠20.6° V", "13.84∠69.4° V"]},
{"n": 13, "stem": "If a load is purely inductive and the reactive power is 12 VAR, the apparent power is", "opts": ["0 VA", "12 VA", "6 VA", "24 VA"]},
{"n": 14, "stem": "Which of the following does not change in a transformer?", "opts": ["Current", "Voltage", "Frequency", "All the above"]},
{"n": 15, "stem": "The three terminals of IGBT are", "opts": ["Collector, emitter, base", "Drain, source, base", "Drain, source, gate", "Collector, emitter, gate"]},
{"n": 16, "stem": "Silicon steel used in laminations mainly reduces", "opts": ["Hysteresis loss", "Eddy current losses", "Copper loss", "All the above"]},
{"n": 17, "stem": "In N-type semiconductor, the minority carriers are", "opts": ["Electrons", "Protons", "Holes", "Positrons"]},
{"n": 18, "stem": "If the resistance of a material at 0 °C is 3.83 Ω and its temperature coefficient α = 2.27 × 10⁻³ per °C, what is the resistance at 60 °C?", "opts": ["4.15 Ω", "4.35 Ω", "4.45 Ω", "4.20 Ω"]},
{"n": 19, "stem": "Find Rab for the circuit shown.", "opts": ["20 Ω", "18 Ω", "19 Ω", "17 Ω"]},
{"n": 20, "stem": "Find Rth (between terminals A and B) for the circuit shown.", "opts": ["55 Ω", "50 Ω", "65 Ω", "60 Ω"]},
{"n": 21, "stem": "Advantage of transmitting power at high voltage is", "opts": ["magnitude of current will be high", "power loss will be less", "it will reduce the voltage drop in the line impedance", "all the above"]},
{"n": 22, "stem": "The earth's potential is taken as", "opts": ["infinite", "supply voltage", "1 volt", "zero"]},
{"n": 23, "stem": "The lightning arrestor is connected", "opts": ["in series with the line", "between line and the earth", "to a pole near the line", "to the circuit breaker"]},
{"n": 24, "stem": "The advantage of hydropower plants is", "opts": ["low operating costs", "they can be started and loaded easily", "they can be used as base load plants as well as peak load plants", "all the above"]},
{"n": 25, "stem": "The voltage and frequency of an infinite bus bar", "opts": ["increase", "decrease", "remain constant", "voltage increases and frequency decreases"]},
{"n": 26, "stem": "What is the full form of ABC cable?", "opts": ["Aluminium Bunched Cable", "Aerial Bundled Cable", "All Buried Cable", "Aluminium Bronze Cable"]},
{"n": 27, "stem": "A fuse is inserted in the", "opts": ["neutral wire", "earth wire", "live wire", "any of the above"]},
{"n": 28, "stem": "Which one is not true about earthing?", "opts": ["saves human from leakage current", "protects from atmospheric lightning", "maintains constant line voltage", "replaces fuse"]},
{"n": 29, "stem": "To convert DC to AC, we use", "opts": ["Thyristor", "Rectifier", "Alternator", "Inverter"]},
{"n": 30, "stem": "Resistance of a wire depends on", "opts": ["Cross-sectional area of the wire", "Material of the wire", "Temperature of the wire", "All the above"]}
]"""

KEY = {
    1: ("b", "The open-circuit (no-load) test at rated voltage gives the core (iron) loss; copper loss is found from the short-circuit test."),
    2: ("c", "The battery voltage is still 18 V; the current fell because the circuit resistance changed, so the voltage changed by 0 V."),
    3: ("d", "Total R = 120/3 = 40 Ω; rheostat = 40 − 20 = 20 Ω."),
    4: ("b", "Node equation: (VA − 15)/68 + VA/30 + (VA − 8)/100 = 0 → VA = 0.3006/0.05804 = 5.18 V."),
    5: ("a", "Branch currents are found by writing KCL at the nodes and KVL around the loops."),
    6: ("d", "Line voltage = √3 × 2000 = 3464 V in a star connection."),
    7: ("a", "A balanced three-phase load (equal resistors, equal voltages) gives zero neutral current."),
    8: ("c", "Q = It = 2.5 × 0.2 = 0.5 C."),
    9: ("c", "I = 6/300 = 0.02 A; time = 40 Ah/0.02 A = 2000 h."),
    10: ("c", "VS1 alone gives 33.3 mA in R2 and VS2 alone 16.7 mA in the same direction: total 50 mA (node voltage 6 V across 120 Ω)."),
    11: ("b", "B = Φ/A: the same flux over a larger area gives a lower flux density."),
    12: ("a", "XL = 2π × 8000 × 0.09 = 4524 Ω; Z = 12,824∠20.6° Ω; V = 0.3 mA × 12,824 = 3.84∠20.6° V."),
    13: ("b", "For a purely inductive load P = 0, so S = Q = 12 VA."),
    14: ("c", "A transformer changes voltage and current but not frequency."),
    15: ("d", "An IGBT has collector, emitter and gate."),
    17: ("c", "In n-type material electrons are the majority carriers and holes the minority carriers."),
    18: ("b", "R60 = 3.83 × (1 + 2.27 × 10⁻³ × 60) = 3.83 × 1.1362 = 4.35 Ω."),
    19: ("c", "4 ∥ 6 ∥ 3 = 1.33 Ω; 0.77 + 1.33 + 6 = 8.1 Ω, in parallel with 8 Ω → 4.03 Ω; + 15 Ω ≈ 19 Ω."),
    20: ("d", "Short the source: 30 ∥ 20 = 12 Ω, plus 48 Ω = 60 Ω."),
    22: ("d", "The earth is taken as the zero-potential reference."),
    23: ("b", "A lightning arrester is connected between the line and earth (in parallel with the equipment it protects)."),
    24: ("d", "Hydro plants have low running costs, start and take load quickly, and can serve base or peak load."),
    25: ("c", "An infinite bus has constant voltage and frequency whatever is connected to it."),
    26: ("b", "ABC = aerial bundled cable (insulated conductors twisted together, used for LV/MV overhead distribution)."),
    27: ("c", "The fuse goes in the live (phase) wire so that a blown fuse disconnects the supply from the equipment."),
    29: ("d", "An inverter converts DC to AC."),
    30: ("d", "R = ρl/A: it depends on the material, length, area and temperature."),
}
FIX = {4: {"image": IMG + "node.png"}, 10: {"image": IMG + "superposition.png"}, 19: {"image": IMG + "rab.png"}, 20: {"image": IMG + "rth.png"}}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "The hysteresis loss in a transformer core depends mainly on the", ["core material, maximum flux density and supply frequency", "load current", "resistance of the windings", "insulation class of the windings"], "a",
            "Steinmetz: hysteresis loss = η B_max^1.6 f V - it depends on the core material, peak flux density and frequency, not on load current."),
    new_mcq(2, T, "A feeder supplying a load at 11 kV has a voltage drop of 5%. If the same load (same power and power factor) is supplied over the same feeder at 33 kV, the percentage voltage drop becomes about", ["0.56%", "1.67%", "5%", "15%"], "a",
            "The current falls to one-third, so the volt drop IZ falls to one-third, and as a percentage of a three-times-higher voltage it is 5%/9 ≈ 0.56%."),
    new_mcq(3, T, "The main purpose of earthing the metal body of an electrical appliance is to", ["protect people from electric shock by giving fault current a low-resistance path to earth", "reduce the energy bill", "keep the supply voltage constant", "improve the power factor"], "a",
            "If a live wire touches the metal body, the earth path carries the fault current so the fuse/MCB/RCD operates and the body does not stay at a dangerous voltage."),
    saq(1, T, "Answer both parts on number systems and Boolean algebra.\na) Given the two binary numbers X = 1010100 and Y = 1000011, perform the subtraction (i) X − Y [1 mark]; (ii) Y − X using 2's complement [1 mark]. (2 marks)\nb) Simplify the expression Y = (A + B)(A + C')(B' + C'). (3 marks)",
        [("a) (i) X − Y = 1010100 − 1000011 = 0010001 (84 − 67 = 17)", 1), ("a) (ii) Y + 2's complement of X = 1000011 + 0101100 = 1101111, no carry → negative; 2's complement of 1101111 = 0010001, so Y − X = −0010001 (−17)", 1),
         ("b) (A + B)(A + C') = A + BC'", 1), ("b) (A + BC')(B' + C') = AB' + AC' + BC'", 1), ("b) Consensus: AC' is redundant, Y = AB' + BC'", 1)],
        """a) (i) X = 1010100 (84) and Y = 1000011 (67). X − Y = 1010100 − 1000011 = 0010001 (17).
(ii) 2's complement of X: invert 1010100 → 0101011, add 1 → 0101100. Y + (−X) = 1000011 + 0101100 = 1101111. There is no end carry, so the result is negative and in 2's complement form: its 2's complement is 0010001, so Y − X = −0010001 (−17).
b) (A + B)(A + C') = A + BC' (distributive law: (A + B)(A + C) = A + BC).
Y = (A + BC')(B' + C') = AB' + AC' + BB'C' + BC'C' = AB' + AC' + BC' (BB' = 0; C'C' = C').
By the consensus theorem, AC' is the consensus of AB' and BC', so it is redundant: Y = AB' + BC'.
(Check: A = 1, B = 1, C = 1 gives 0 in both; A = 0, B = 1, C = 0 gives 1 in both.)"""),
    saq(2, T, "The armature resistance of a permanent magnet dc motor is 0.8 Ω. At no load, the motor draws 1.5 A from a supply voltage of 25 V and runs at 1500 rpm. What is the efficiency of the motor while it is operating on load at 1500 rpm drawing a current of 3.5 A from the same source? (5 marks)",
        [("No-load: Eb = 25 − 1.5 × 0.8 = 23.8 V; rotational loss = 23.8 × 1.5 = 35.7 W (constant at 1500 rpm)", 2), ("On load: input = 25 × 3.5 = 87.5 W; armature copper loss = 3.5² × 0.8 = 9.8 W", 1.5),
         ("Output = 87.5 − 9.8 − 35.7 = 42 W; efficiency = 42/87.5 = 48%", 1.5)],
        """At no load all the power converted is used for rotational (friction, windage, core) losses. Back emf Eb0 = V − I0Ra = 25 − 1.5 × 0.8 = 23.8 V; rotational loss = Eb0 × I0 = 23.8 × 1.5 = 35.7 W. Since the speed is the same (1500 rpm), the rotational loss stays 35.7 W on load.
On load: input = VI = 25 × 3.5 = 87.5 W; armature copper loss = I²Ra = 3.5² × 0.8 = 9.8 W.
Output = 87.5 − 9.8 − 35.7 = 42.0 W. Efficiency = 42/87.5 = 0.48 = 48%."""),
    saq(3, T, "An 800 kV transmission line has a per-phase line inductance of 1.1 mH/km and a per-phase line capacitance of 11.68 nF/km. Ignoring the length of the line, what will be its ideal power transfer capability in MW? What is the effect of high capacitance on the transmission line? (5 marks)",
        [("Surge impedance Zc = √(L/C) = √(1.1 × 10⁻³/11.68 × 10⁻⁹) ≈ 307 Ω", 1.5), ("Ideal (surge impedance loading) capability = V²/Zc = (800 kV)²/307 ≈ 2085 MW", 1.5),
         ("Effects of high capacitance: large charging current and reactive power generation, Ferranti effect (receiving-end voltage rise at light load), lower Zc so higher SIL; needs shunt reactors", 2)],
        """For a lossless line the ideal power transfer capability is the surge impedance loading (SIL).
Surge impedance Zc = √(L/C) = √(1.1 × 10⁻³/11.68 × 10⁻⁹) = √94,178 ≈ 306.9 Ω.
SIL = V²/Zc = (800 × 10³)²/306.9 = 6.4 × 10¹¹/306.9 ≈ 2.085 × 10⁹ W ≈ 2085 MW.
Effect of high capacitance: the line draws a large charging current and generates reactive power, so at light load or no load the receiving-end voltage rises above the sending-end voltage (Ferranti effect) and over-voltages can stress insulation; shunt reactors are needed to absorb the surplus reactive power. On the other hand, higher capacitance lowers the surge impedance and so raises the SIL (more power can be carried at flat voltage), and the charging current also adds to the line current and losses at light load."""),
    saq(4, T, "A capacitor consists of two metal plates each 500 × 500 mm² and spaced 6 mm apart. The space between the metal plates is filled with a glass plate of 4 mm thickness and a layer of paper of 2 mm thickness. The relative permittivities of the glass and paper are 8 and 2 respectively. Neglecting the fringing effect, what is the capacitance? (Given ε₀ = 8.85 × 10⁻¹² F/m) (5 marks)",
        [("Two dielectrics in series: C = ε₀A/(t₁/εr₁ + t₂/εr₂)", 2), ("A = 0.5 × 0.5 = 0.25 m²; t₁/εr₁ + t₂/εr₂ = 0.004/8 + 0.002/2 = 0.0015 m", 1.5), ("C = 8.85 × 10⁻¹² × 0.25/0.0015 ≈ 1.475 × 10⁻⁹ F = 1475 pF (1.48 nF)", 1.5)],
        """The glass and paper layers act as two capacitors in series, so C = ε₀A/(t₁/εr₁ + t₂/εr₂).
A = 0.5 m × 0.5 m = 0.25 m²; t₁/εr₁ = 0.004/8 = 0.0005 m; t₂/εr₂ = 0.002/2 = 0.001 m; sum = 0.0015 m.
C = 8.85 × 10⁻¹² × 0.25/0.0015 = 1.475 × 10⁻⁹ F ≈ 1475 pF (about 1.48 nF)."""),
]

C1 = """CASE 1
The Royal Government of Bhutan is planning to electrify Lingzhi village. Your service is hired to design a micro hydropower plant with the following data made available to you by the government:
- Head: 40 m
- Discharge: 0.52 cumecs (m³/s)
- Efficiency of electro-mechanical machines in the powerhouse: 70%
- Number of households: 80
Assume no other losses."""

C2 = """CASE 2
Your house requires 4 fluorescent lights, 4 fans, one refrigerator and one air conditioner and is supplied from a single-phase 230 V line. Answer the following questions related to electrical fittings and wiring in the house."""


def it(q, m, kp, mod): return (q, m, kp, mod)


Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. Sketch and label a micro hydropower plant including its basic components.", 5,
       [("Intake/diversion weir with trash rack and desilting (settling) basin", 1), ("Headrace channel/pipe and forebay tank", 1), ("Penstock to the powerhouse", 1), ("Powerhouse: turbine, generator, controller (ELC/governor), switchgear", 1), ("Tailrace back to the river; transmission/distribution line to the village; neat labelled sketch", 1)],
       """Labelled sketch (described): river → diversion weir and intake with trash rack → desilting (settling) basin → headrace channel (or low-pressure pipe) along the contour → forebay tank with spillway and trash rack → penstock pipe down the slope (with valve) → powerhouse containing the turbine, generator (coupled directly or by belt), electronic load controller with ballast load, control panel and switchgear → tailrace returning water to the river; from the powerhouse a step-up transformer (if needed) and distribution line take power to the village houses."""),
    it("2. Calculate the installed plant capacity.", 2,
       [("P = ρgQHη", 1), ("= 1000 × 9.81 × 0.52 × 40 × 0.7 ≈ 142.8 kW", 1)],
       "P = ρgQHη = 1000 × 9.81 × 0.52 × 40 × 0.70 = 142,827 W ≈ 142.8 kW (about 143 kW)."),
    it("3. If the load demand per household is 1.5 kW throughout the year, calculate the plant factor.", 2,
       [("Demand = 80 × 1.5 = 120 kW, supplied continuously", 1), ("Plant factor = 120/142.8 ≈ 0.84 (84%)", 1)],
       "Average load = 80 × 1.5 = 120 kW for 8760 h a year. Plant factor = actual energy/(capacity × 8760) = (120 × 8760)/(142.8 × 8760) = 120/142.8 ≈ 0.84, i.e. about 84%."),
    it("4. The capital cost of the micro hydropower plant is Nu 10 million. Assuming a plant factor of 0.8 and no operating cost, calculate the unit cost of energy.", 2,
       [("Annual energy = 142.8 kW × 0.8 × 8760 h ≈ 1.0 × 10⁶ kWh", 1), ("Unit cost = capital/energy over a stated period, e.g. 25-year life with no interest: 10,000,000/(25 × 1.0 × 10⁶) ≈ Nu 0.40/kWh (whole capital on one year's energy: ≈ Nu 10/kWh)", 1)],
       """Annual energy = 142.8 kW × 0.8 × 8760 h ≈ 1,000,900 kWh (about 1.0 GWh).
With no operating cost the unit cost is the capital spread over the energy produced. The paper gives no plant life, so state an assumption: for a 25-year life and no interest, lifetime energy ≈ 25 GWh and unit cost = Nu 10,000,000/25,000,000 kWh ≈ Nu 0.40/kWh. (If the whole capital is charged to one year's energy, the cost is about Nu 10/kWh; with interest the annual capital charge would be found with a capital recovery factor.)"""),
    it("5. Which type of turbine will you use?", 1,
       [("Cross-flow (Banki-Michell) turbine for 40 m head and 0.52 m³/s (a small Francis or multi-jet Turgo/Pelton also acceptable with reason)", 1)],
       "A cross-flow (Banki-Michell) turbine: it suits medium heads (about 5-100 m) and flows such as 40 m and 0.52 m³/s, is simple, robust, cheap, can be made locally and keeps good efficiency at part flow. (A small Francis turbine is also suitable for this head and flow.)"),
    it("6. Which type of ac generator will you use, synchronous generator or induction generator? Why?", 3,
       [("Synchronous generator", 1), ("Reasons: isolated (off-grid) village system - it sets its own voltage and frequency, supplies reactive power to motor/fluorescent loads, AVR gives good voltage regulation", 2)],
       "A synchronous generator (brushless, with AVR). Lingzhi's plant is a stand-alone (isolated) system: a synchronous generator produces its own excitation, sets voltage and frequency, supplies the reactive power needed by motors, fluorescent lamps and transformers, and its AVR keeps voltage steady as load changes. An induction generator needs reactive power from the grid or a large capacitor bank, has poor voltage and frequency regulation on an isolated load and suits mainly very small or grid-connected units."),
    it("7. Calculate the rpm of a synchronous generator which has 4 poles.", 2,
       [("N = 120f/P", 1), ("= 120 × 50/4 = 1500 rpm", 1)],
       "Ns = 120f/P = 120 × 50/4 = 1500 rpm (Bhutan's supply frequency is 50 Hz)."),
    it("8. Why is an ac generator preferred over a dc generator?", 3,
       [("AC voltage can be stepped up/down easily with transformers for transmission/distribution", 1), ("No commutator: simpler, cheaper, less maintenance, higher voltages and ratings, more robust", 1), ("Compatible with ac loads and the grid; brushless designs; higher efficiency", 1)],
       "AC voltage can be raised and lowered easily with transformers, so power can be transmitted at high voltage with low losses and distributed at low voltage. An ac generator has no commutator (stationary armature, slip rings or brushless excitation), so it is simpler, cheaper, more robust, needs less maintenance and can be built for much higher voltages and ratings with higher efficiency. Most loads and the grid are ac."),
    it("9. What is the difference between a self-excited generator and a separately excited generator?", 2,
       [("Self-excited: field current supplied from the generator's own output (via residual magnetism build-up, or an exciter/AVR fed from its terminals or shaft)", 1), ("Separately excited: field supplied from an independent external source (battery, separate dc supply/exciter)", 1)],
       "In a self-excited generator the field winding is fed from the machine's own output (voltage builds up from residual magnetism; in an ac machine the excitation comes from its own terminals through a static exciter/AVR or a shaft-mounted exciter). In a separately excited generator the field current comes from an independent external source such as a battery or a separate dc supply, so excitation does not depend on the generator's own voltage."),
    it("10. What is an AVR? What is its function?", 3,
       [("AVR = automatic voltage regulator", 1), ("Senses terminal voltage and adjusts field (excitation) current", 1), ("Keeps output voltage constant despite load/power-factor changes; shares reactive power, protects against over/under-voltage", 1)],
       "AVR stands for automatic voltage regulator. It continuously senses the generator's terminal voltage, compares it with a set value and adjusts the field (excitation) current: more excitation when voltage falls, less when it rises. It keeps the output voltage constant as load and power factor change, controls reactive power sharing between machines and protects consumers' equipment from over- and under-voltage."),
    it("11. What is an Electronic Load Controller (ELC) governor? How does a water-cooled ballast function?", 3,
       [("ELC: electronic controller that keeps the total generator load constant by diverting surplus power to ballast (dump) loads, so speed/frequency stays constant without a flow governor", 1.5), ("Water-cooled ballast: immersion heater elements in a tank/flowing water (e.g. tailrace or forebay) absorb the dumped power as heat; water carries the heat away (can supply hot water)", 1.5)],
       "An electronic load controller (ELC) is used instead of a mechanical flow governor in micro hydro: the turbine runs at full flow and the ELC senses frequency (or voltage) and, with thyristors, diverts whatever power the consumers are not using into ballast (dump) loads, so the total generator load and therefore speed and frequency stay constant. A water-cooled ballast is a set of resistive heating elements immersed in a tank or channel of water (often in the tailrace or a water heater); the dumped electrical energy becomes heat that the water carries away, keeping the elements cool - the hot water can even be used."),
    it("12. Given the difficulty in transportation to Lingzhi, which of the following options would you prefer? Give a reason. (i) two units of half capacity; (ii) one unit of full capacity.", 2,
       [("Choice: (i) two half-capacity units", 1), ("Reason: smaller, lighter parts are easier to carry on mule/foot track; also redundancy (one runs during maintenance) and better efficiency at low load", 1)],
       "Option (i), two units of half capacity. Lingzhi is reached only by a long trek, so smaller and lighter turbines and generators are far easier to carry by pack animals or porters. Two units also give redundancy - one keeps supplying the village while the other is repaired - and better efficiency when demand or river flow is low."),
    it("13. Does the energy generation meet the demand of the village if the load per house is 2 kW? Provide solutions for additional power.", 3,
       [("Demand = 80 × 2 = 160 kW > 142.8 kW available: no, shortfall ≈ 17 kW", 1.5), ("Solutions: demand-side management (efficient lamps/appliances, load limiters, staggered use), add solar PV with battery, increase head/flow or efficiency, diesel/solar backup, grid connection", 1.5)],
       "Demand = 80 × 2 = 160 kW, but the plant can give only about 142.8 kW, so it falls short by about 17 kW. Solutions: manage demand (LED lamps, efficient cookers and heaters, load limiters per house, staggered cooking/heating times); add a solar PV plant with battery storage; raise the output by using more head or flow if the site allows, or more efficient equipment; keep a small backup (solar/diesel); or connect the village to the national grid when it reaches the area."),
    it("14. In what condition would you use a gear box or a belt between the turbine and the generator? Which one is better, belt or gear box, and why?", 3,
       [("Used when the turbine's optimum speed differs from the generator's speed (e.g. low-speed turbine, 1500 rpm generator)", 1), ("Belt: cheap, simple, tolerant of misalignment and shock, easy to repair locally but slips, wears, some loss", 1), ("Gearbox: compact, no slip, suits higher power but costly and needs skilled maintenance; reasoned choice (belt usually better for a remote micro hydro)", 1)],
       "A speed-increasing belt or gear drive is used when the turbine's best running speed (set by head and flow) is different from the speed of a standard generator, e.g. a cross-flow turbine at 500-700 rpm driving a 1500 rpm generator. For a remote micro hydro a belt drive is usually better: it is cheap, simple, absorbs shocks, tolerates small misalignment and can be repaired locally, though it slips a little, wears and loses about 2-5%. A gearbox is compact, has no slip and suits higher powers, but it is expensive, heavy to transport and needs lubrication and skilled maintenance. (Direct coupling is best when speeds can be matched.)"),
    it("15. Describe the conversion of energy from the water source to electricity generation.", 2,
       [("Potential energy of water at the intake/forebay (head) → pressure/kinetic energy in penstock and nozzle/runner", 1), ("→ mechanical (rotational) energy of turbine shaft → electrical energy in generator", 1)],
       "Water stored at height has potential energy; in the penstock this becomes pressure energy and then kinetic energy as it leaves the nozzle or guide vanes; the turbine runner converts it into rotating mechanical energy on the shaft; the generator converts the mechanical energy into electrical energy by electromagnetic induction."),
    it("16. What is the minimum power factor normally used?", 1,
       [("0.8 lagging (usual rated power factor of generators; loads should not be worse)", 1)],
       "A power factor of 0.8 lagging is normally used - generators and transformers are rated at 0.8 pf, and consumer loads are expected not to fall below this."),
    it("17. Name two causes of over-current. What can we use to protect the system against over-current?", 3,
       [("Two causes: short circuit, overload, earth fault", 2), ("Protection: fuses, MCB/MCCB, overcurrent relays with circuit breakers", 1)],
       "Causes of over-current: short circuits (phase-to-phase or phase-to-earth faults from insulation failure) and overloads (too many or too large appliances, stalled motors). Protection: fuses, miniature or moulded-case circuit breakers (MCB/MCCB), and overcurrent/earth-fault relays tripping circuit breakers."),
    it("18. Give two advantages of 3-phase over single-phase ac systems. Give one advantage of single-phase ac systems.", 3,
       [("Three-phase: more power for the same conductor material (less copper), constant power/smooth torque, self-starting induction motors, smaller machines for the same rating (any two)", 2), ("Single-phase: simpler and cheaper for small domestic loads/rural distribution", 1)],
       "Three-phase advantages: it transmits more power with less conductor material; the total power is constant, so motors run smoothly; three-phase induction motors are self-starting; machines are smaller and more efficient for the same rating. Single-phase advantage: it is simpler and cheaper to install and distribute for small domestic and rural loads (two wires, simple wiring and meters)."),
    it("19. If the speed of the available turbine and generator does not match, what would you do?", 1,
       [("Use a speed-changing drive (belt/pulleys or gearbox), or choose a generator with a suitable number of poles", 1)],
       "Use a belt-and-pulley or gearbox drive with the right ratio between them, or choose a generator with a different number of poles so that its synchronous speed matches the turbine."),
    it("20. What are the limitations and advantages of belt drives?", 2,
       [("Advantages: cheap, simple, absorbs shock, flexible centre distance, easy replacement, acts as overload protection", 1), ("Limitations: slip/creep (speed not exact), 2-5% loss, wear and stretching, need tensioning/replacement, limited power", 1)],
       "Advantages: low cost, simple installation, absorb shocks and vibration, allow a flexible distance and speed ratio between shafts, easy to replace and slip under overload (protecting the machines). Limitations: slip and creep so the speed ratio is not exact, power loss of a few per cent, belts wear and stretch and need regular tensioning and replacement, and they are limited in power and need guarding."),
    it("21. Name two existing micro hydropower plants in Bhutan.", 2,
       [("Any two correct micro/mini hydro plants (1 mark each), e.g. Chendebji micro hydro (Trongsa, about 70 kW), Sengor micro hydro (Mongar), Lingzhi or other mini/micro plants named by the expert", 2)],
       "Examples: Chendebji micro hydropower plant (Trongsa, about 70 kW) and the Sengor micro hydropower plant (Mongar). Other small plants built for remote villages are also acceptable if correctly named."),
])

Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. Considering 40 W fluorescent lights, 60 W fans and a 5/6-pin 16 A socket outlet, calculate the total connected load in watts and the demand load as practised in the country.", 5,
       [("Lights 4 × 40 = 160 W; fans 4 × 60 = 240 W", 1), ("Two 16 A power socket outlets (refrigerator, air conditioner) at the rating used in practice (e.g. 1000 W each) = 2000 W", 1), ("Connected load = 2400 W", 1), ("Demand load = connected load × demand (diversity) factor as per national wiring practice, e.g. 0.6 × 2400 ≈ 1440 W; method and stated factor", 2)],
       """Connected load is the sum of the ratings of all points:
Lights: 4 × 40 W = 160 W. Fans: 4 × 60 W = 240 W. The refrigerator and the air conditioner are each fed from a 5/6-pin 16 A power socket outlet, taken at 1000 W per power socket (the usual design value): 2 × 1000 = 2000 W.
Total connected load = 160 + 240 + 2000 = 2400 W (2.4 kW).
Demand load: not all loads run together, so the connected load is multiplied by a demand (diversity) factor. Taking an overall factor of 0.6: demand load = 0.6 × 2400 = 1440 W (about 1.44 kW). (Use the factors given in Bhutan's current house wiring regulations where they differ.)"""),
    it("2. Calculate the full load current for the load in question 1.", 2,
       [("I = P/(V × pf) = 2400/230 ≈ 10.4 A (unity pf) on the connected load", 1.5), ("On the demand load: 1440/230 ≈ 6.3 A", 0.5)],
       "Full-load current on the connected load (single phase, taking pf ≈ 1): I = P/V = 2400/230 ≈ 10.4 A. (On the demand load: 1440/230 ≈ 6.3 A; with a pf of 0.8 the currents would be 13 A and 7.8 A.)"),
    it("3. List six important electrical components required in a building.", 4,
       [("Any six, e.g. energy meter, main switch/isolator, distribution board, MCBs/fuses, RCCB/ELCB, cables/wires and conduits, switches, socket outlets, lamp holders/fittings, earthing system (electrode and earth conductors)", 4)],
       "1. Energy meter. 2. Main switch (isolator) and distribution board. 3. Protective devices - MCBs/fuses and an RCCB/ELCB. 4. Cables and wires with conduits or trunking. 5. Switches, socket outlets and lamp holders/light fittings. 6. Earthing system - earth electrode, earth continuity conductors and earth bar. (Also: ceiling roses, junction boxes, lightning protection.)"),
    it("4. What is earthing? Why is it important to have earthing for buildings?", 4,
       [("Earthing: connecting the non-current-carrying metal parts (and system neutral) to the general mass of earth through a low-resistance conductor and electrode", 2), ("Importance: protects people from shock, lets fault current flow so fuses/MCBs/RCDs operate, protects equipment and the building, discharges lightning/static, stabilises voltage to earth", 2)],
       "Earthing is the connection of the non-current-carrying metal parts of an installation (appliance bodies, conduits, switchboards) and the system neutral to the general mass of the earth through low-resistance earth conductors and an earth electrode. It is important because it keeps exposed metal at earth potential so people do not get a shock if insulation fails; it gives fault current a low-resistance path so fuses, MCBs and RCDs operate quickly; it protects equipment and the building against fire; it safely discharges lightning surges and static charges; and it fixes the voltage of the system with respect to earth."),
    it("5. What are the factors affecting earth resistance? Explain how each factor affects the earth resistance.", 5,
       [("Soil type/resistivity: clay and loam low, sand/rock high", 1), ("Moisture content: wetter soil → lower resistance (dry season higher)", 1), ("Temperature: frozen soil much higher resistance", 1), ("Salts/chemicals in soil: more dissolved salts → lower resistivity (salt/charcoal treatment)", 1), ("Electrode size, depth, number and spacing: deeper/longer/more electrodes in parallel → lower; also condition of connections", 1)],
       """1. Soil type and resistivity: clay, loam and marshy ground have low resistivity; sand, gravel and rock have high resistivity, so resistance is higher.
2. Moisture content: water with dissolved salts conducts, so wetter soil gives lower earth resistance; resistance rises in the dry season, which is why earth pits are watered.
3. Temperature: resistivity rises as temperature falls, and frozen soil has very high resistance, so electrodes are placed below the frost line.
4. Chemical (salt) content: more dissolved salts lower the resistivity; earth pits are treated with salt and charcoal or bentonite for this reason.
5. Electrode size, depth, number and spacing: a longer or deeper electrode, a larger plate or several electrodes in parallel (spaced well apart) give lower resistance; corroded or loose connections raise it."""),
    it("6. What are the methods of testing wiring installations?", 2,
       [("Insulation resistance test (between conductors and to earth, with megger)", 0.5), ("Polarity test (switches in live wire)", 0.5), ("Earth continuity/earth resistance test", 0.5), ("Continuity/open-circuit and short-circuit tests; RCD test", 0.5)],
       "Tests before energising a wiring installation: insulation resistance test with a megger (between conductors, and between conductors and earth); polarity test (switches and fuses in the live conductor); earth continuity test of the protective conductors and earth electrode resistance test; continuity (open-circuit) and short-circuit tests of the circuits; and operation test of RCDs."),
    it("7. When is the radial main system of wiring used? What is its disadvantage compared with the ring main system of wiring?", 5,
       [("Radial main: each final circuit/point fed by its own cable from the DB in one path; used for lighting circuits, small loads and fixed appliances, small houses where cost matters", 2.5), ("Disadvantage: a fault or break interrupts every point beyond it (no alternative feed), larger voltage drop at the far end and more cable/larger size for the same number of sockets than a ring", 2.5)],
       "In the radial main system each circuit runs from the distribution board outward in a single path, with the points connected one after another (or each fed separately). It is used for lighting circuits, for individual heavy appliances (cooker, water heater, air conditioner) and in small buildings, where it is simple and cheap and faults are easy to trace. Its disadvantage compared with a ring main is that every point is fed from one direction only: a fault or broken conductor cuts off all points beyond it, the voltage drop at the far end is larger, and for the same number of socket outlets it needs a larger conductor because the load is not shared between two paths."),
    it("8. A lightning arrester is one of the electrical fittings used in buildings to protect against lightning. State briefly how it protects the building and the structures.", 3,
       [("Air terminal (rod) at the highest point intercepts the strike", 1), ("Down conductor carries the current safely outside the structure", 1), ("Low-resistance earth electrode dissipates it into the ground; surge arresters on incoming lines divert over-voltages to earth", 1)],
       "A lightning protection system gives the lightning current a safe, low-resistance path to earth so that it does not pass through the building. The air terminal (pointed rod) at the highest point attracts and intercepts the strike; down conductors carry the current down the outside of the structure; and a low-resistance earth electrode dissipates it into the ground. Surge (lightning) arresters on the incoming supply lines conduct the over-voltage to earth and protect the wiring and equipment."),
    it("9. Independent lighting circuits are advisable for lamps and motors. Explain.", 3,
       [("Motor starting current causes voltage dips → lamp flicker", 1), ("Motor faults/overloads would trip lighting - separate circuits keep lights on for safety", 1), ("Different protection ratings, cable sizes and control; easier fault finding", 1)],
       "Motors draw a large starting current (5-7 times full load), which causes voltage dips and flicker in lamps on the same circuit. A motor overload or fault would blow the fuse or trip the MCB and leave the area in darkness, which is unsafe. Motors need larger cables and different protection ratings and devices from lighting. Separate circuits therefore give steady light, keep lighting available during motor faults, allow correct protection and make fault finding and maintenance easier."),
    it("10. What is 'diversity factor'? Why is it used in the assessment of maximum demand?", 2,
       [("Diversity factor = sum of individual maximum demands/maximum demand of the whole group (≥ 1)", 1), ("Not all loads peak together, so it gives a realistic (lower) maximum demand for sizing cables, switchgear and transformers economically", 1)],
       "Diversity factor = sum of the individual maximum demands of the loads ÷ the actual maximum demand of the whole installation (always 1 or more). It is used because not all appliances run at full load at the same time; applying it gives a realistic maximum demand, so cables, switchgear, meters and transformers are not oversized and cost less."),
    it("11. Why is the MCB or MCCB always located in dry and well-ventilated places?", 2,
       [("Moisture causes corrosion, tracking/short circuits and shock risk", 1), ("Thermal trip depends on ambient temperature: heat causes nuisance tripping/de-rating; ventilation lets heat escape; easy access", 1)],
       "Moisture causes corrosion of contacts and terminals, insulation breakdown, tracking and a risk of shock and short circuits. MCBs and MCCBs also have thermal (bimetal) trips that depend on the surrounding temperature: in a hot, enclosed place they trip early or must be de-rated and their contacts overheat, so good ventilation is needed to remove heat. A dry, ventilated, accessible place keeps them safe and reliable."),
    it("12. What kinds of electrical protection devices are required? List three of them.", 3,
       [("Three devices, 1 mark each: fuse/MCB (overcurrent and short circuit), RCCB/ELCB (earth leakage, shock), surge/lightning arrester (over-voltage); also MCCB, overload relay, over/under-voltage relay", 3)],
       "Protection is needed against over-current (overload and short circuit), earth leakage (shock and fire) and over-voltage. Devices: 1. Fuse or MCB/MCCB - over-current and short-circuit protection. 2. RCCB/ELCB (RCD) - earth leakage and shock protection. 3. Surge protective device or lightning arrester - over-voltage protection. (Also overload relays for motors and over/under-voltage relays.)"),
    it("13. A lamp of 500 cp is suspended 4 m above a horizontal surface. Calculate the illumination (i) directly below the lamp [2 marks]; (ii) 3 m away from the vertical axis [3 marks].", 5,
       [("(i) E = I/h² = 500/4² = 31.25 lux", 2), ("(ii) d = √(4² + 3²) = 5 m; cos θ = 4/5 = 0.8", 1.5), ("(ii) E = I cos θ/d² = 500 × 0.8/25 = 16 lux", 1.5)],
       "(i) Directly below: E = I/h² = 500/4² = 500/16 = 31.25 lux. (ii) At 3 m from the axis: distance from lamp d = √(4² + 3²) = 5 m; cos θ = h/d = 4/5 = 0.8; E = I cos θ/d² = 500 × 0.8/25 = 16 lux."),
    it("14. Name three types of lamps used for lighting in Bhutan. Which type of lamp is now preferred for new street lighting, and why?", 3,
       [("Three types, e.g. LED, compact fluorescent (CFL), fluorescent tube, incandescent, sodium vapour, mercury vapour, metal halide, induction", 1.5), ("LED: highest efficacy (lumens/W), long life, low maintenance, instant start, dimmable/directional", 1.5)],
       "Lamps used in Bhutan include LED lamps, compact fluorescent lamps (CFL), fluorescent tubes, incandescent bulbs and, for street lighting, high-pressure sodium vapour, metal halide and induction lamps. For new street lighting LED luminaires are preferred: they give more lumens per watt, last much longer (50,000 h or more), need little maintenance, start instantly, can be dimmed or controlled, and direct the light onto the road."),
    it("15. What is the purpose of the choke in fluorescent tubes?", 2,
       [("Provides a high-voltage kick (induced emf when the starter opens) to strike the arc", 1), ("Then limits (ballasts) the lamp current during operation", 1)],
       "The choke (ballast) is an iron-cored inductor in series with the tube. When the starter opens, the sudden interruption of current induces a high voltage (L di/dt) across the tube that strikes the arc. During operation it limits the current through the tube, which has negative resistance, so the lamp does not draw excessive current."),
])

PATTERN = STANDARD
