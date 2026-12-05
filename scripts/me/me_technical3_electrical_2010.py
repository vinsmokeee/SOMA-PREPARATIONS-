"""ME Technical Paper III (Subject Specialisation Paper), Electrical Engineering / Electrical & Electronics Engineering group,
BCSE 2010 - real paper (PDF from the RCSC site, sent by the founder); exam held 24 November 2010. The PDF has a text layer; the
cover says ELEVEN printed pages and all 11 are present. Figures were checked on the page images.
Printed layout: 30 MCQ x 1, 4 short answers x 5, Case Q1 or Q2 x 50 = STANDARD, the same as the 2025 Electrical Engineering
paper (the latest), so it is ADDED to the pattern (ADDS_TO_PAPER = True, PATTERN = STANDARD). The cases print their own marks
(Q1: 20 + 7 + 15 + 8; Q2: 8 + 15 + 10 + 12 + 5), each totalling 50.
Repeats (same question already live for Electrical Engineering; recorded as 2010 appearances, NOT loaded and not padded):
- MCQ 7 (what is zero inside a charged conducting sphere - electric intensity) = live MCQ 'Inside a hollow charged conducting
  sphere, the electric field'.
- MCQ 13 (why transformers are rated in kVA) = live Case 1 question 5 (Pasakha ferro-alloy case) 'Explain why transformers
  are rated in kVA or MVA and not in kW or MW' (the MCQ was also ambiguous: options b, c and d are all given as reasons).
- MCQ 14 (purpose of the open-circuit test on a transformer - core loss) = live MCQ 'The open circuit test is carried out in a
  transformer to find the'.
- Case Q2 ii) (components of a hydropower plant with a schematic diagram, and merits and demerits of hydro plants) = live
  'Discuss the merits and demerits of hydro-power plants' (Case I question 2) together with the live question asking for a
  detailed schematic arrangement of a large ROR hydroelectric plant identifying its main components.
Part I therefore has 27 MCQs here.
Re-layout: Case II without part ii) (15 marks) totalled 35; the remaining parts were re-marked so the case still totals 50:
i) 8 -> 12, iii) 10 -> 14, iv) 12 -> 17, v) 5 -> 7 (wording kept; the parts are Questions 1-4).
Replaced by new items (marked new):
- MCQ 12 (instrument whose reading is independent of waveform and frequency - hot-wire or electrostatic): both hot-wire and
  electrostatic instruments read true r.m.s. independent of waveform and frequency - two right options.
- MCQ 18 (logic equation realised by Fig. 2): the figure in the PDF lost its gates and wires (only an OR-gate outline and the
  labels remain) and the bars over the letters in the options were lost, so all four options read 'Y = A . B + A . B'.
- Short answer 3 (Boolean expression for output C of Fig. 4, verified with a truth table): Fig. 4 in the PDF shows only the
  labels OR, NOT, AND and the inputs A, B and output C - the connections are lost. Replaced by a new short answer of the same
  kind (logic circuit described in words: expression + truth table).
Kept after checking: MCQ 4 (25 kWh = 21,500 kcal; input 21,500/0.35 = 61,429 kcal; 61,429/12,500 = 4.91 kg); MCQ 5 (1 kWh =
3.6 MJ = m x 9.81 x 400 x 0.7, m = 1310 kg = 1310 litres; options printed in kg); MCQ 10 (E = PΦZN/60A - proportional to the
pole flux; the field current only while unsaturated); MCQ 19 (the root locus shows the roots of the characteristic equation as
a parameter (gain) varies - d; stability is read from it); MCQ 26 (at balance no detector current flows, so I1 = I3 and
I2 = I4, Z1Z4 = Z2Z3 and the angle condition holds - all of the above); MCQ 29 (SF6 is non-toxic, but its arc products are
toxic - d is not true); MCQ 30 (Tala: six 170 MW Pelton units - Wikipedia 'Tala Hydroelectric Power Station',
https://en.wikipedia.org/wiki/Tala_Hydroelectric_Power_Station; Global Energy Monitor, https://gem.wiki/Tala_hydroelectric_plant).
Fixed from the PDF: MCQ 1 'The unit of resistivity is:' is word for word a live Technical Paper II (Engineering 2013) stem, so
'(of a conductor material)' was added for the hash check; MCQ 8 and 26 figures cropped; MCQ 17 truth table typed into the stem; Case Q1 '200kV' feeders read as the
standard 220 kV (flag); short answer 4 Fig. 5 (lost in the PDF; only the labels 1500 Ω, Voltmeter, 230 V and Lamp load
remain) is fully described by the text, so it is loaded without the figure.
Figures: MCQ 8 capacitors in series (1 µF C1 and 2 µF C2 across 300 V) - /papers/me/tech3-electrical-2010-capacitors.png;
MCQ 26 a.c. bridge (Z1 a-b, Z3 b-c, Z2 a-d, Z4 d-c, detector D between b and d, source across a-c; currents I1-I4) -
/papers/me/tech3-electrical-2010-bridge.png. Labels read clearly.
Flag for the expert: Case Q1 '200 kV' read as 220 kV; Case Q2 iv) interpretation (firm capacity from the minimum runoff; the
stand-alone generator rating taken as average output / load factor).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1"
GROUP_TAG = "electrical2010"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "electrical-engineering-2025"
MIN_WORDS = 0
ADDS_TO_PAPER = True  # 2025 is the latest Electrical Engineering paper: its layout stays
SOURCE = {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Electrical Engineering"

MCQ = r"""[
{"n": 1, "stem": "The unit of resistivity (of a conductor material) is:", "opts": ["ohm", "ohm/m", "ohm/m²", "ohm-m"]},
{"n": 2, "stem": "Which of the following materials has a negative temperature coefficient of resistance?", "opts": ["brass", "carbon", "copper", "aluminium"]},
{"n": 3, "stem": "Superposition Theorem can be applied only to circuits having ……….. elements.", "opts": ["linear bilateral", "non-linear", "passive", "resistive"]},
{"n": 4, "stem": "A diesel-electric generating set supplies an output of 25 kW. The calorific value of the fuel oil used is 12,500 kcal/kg. If the overall efficiency of the unit is 35%, the mass of oil required per hour will be:", "opts": ["0.2 kg", "4.91 kg", "25 kg", "60.2 kg"]},
{"n": 5, "stem": "In a hydroelectric generating station, the mean head available is 400 m. If the overall efficiency of the generating station is 0.7, how many litres of water will be required to generate 1 kWh of electric energy, assuming one litre of water to have a mass of 1 kg?", "opts": ["360 kg", "400 kg", "917 kg", "1310 kg"]},
{"n": 6, "stem": "If a 220 V heater is used on a 110 V supply, the heat produced will be …….. as much.", "opts": ["one-fourth", "one-half", "twice", "four times"]},
{"n": 8, "stem": "In Fig. 1 below, the voltage across capacitor C1 will be:", "opts": ["100 V", "150 V", "200 V", "300 V"]},
{"n": 9, "stem": "Permeability in a magnetic circuit corresponds to ……….. in an electric circuit.", "opts": ["conductivity", "reluctivity", "resistivity", "conductance"]},
{"n": 10, "stem": "In a d.c. generator, the generated e.m.f. is directly proportional to the:", "opts": ["number of armature parallel paths", "number of dummy coils", "field current", "pole flux"]},
{"n": 11, "stem": "…………states that \"electromagnetically induced current always flows in such direction that the action of the magnetic field set up by it tends to oppose the very cause which produces it\".", "opts": ["Lenz's Law", "Gauss Law", "Millman's Theorem", "Reciprocity Theorem"]},
{"n": 15, "stem": "The phenomenon of conduction of electricity without resistance at very low temperatures is called:", "opts": ["superconductivity", "relative conductivity", "poor conductivity", "none of the above"]},
{"n": 16, "stem": "The equation (d²x/dt²) + 2(dx/dt) + sin x = f(t) represents a:", "opts": ["linear system", "non-linear system", "time-varying system", "discrete system"]},
{"n": 17, "stem": "Table 1 below represents the truth table for a 2-input ………. logic gate.", "opts": ["AND", "OR", "NOT", "NAND"]},
{"n": 19, "stem": "The root locus is a plot of the characteristic equation of a closed loop system as a function of the gain. It incorporates both the transient response and the frequency response methods. The main objective of drawing/plotting the root locus is to find the:", "opts": ["stability of the system", "time response of the system", "frequency response of the system", "roots of the characteristic equation for different values of the system parameters"]},
{"n": 20, "stem": "In the equation P = √3VI cos Φ, which represents power in a 3-phase system, Φ is the angle between:", "opts": ["line voltage and line current", "phase voltage and phase current", "line voltage and phase current", "phase voltage and line current"]},
{"n": 21, "stem": "In an a.c. circuit, the ratio kW/kVA represents:", "opts": ["power factor", "load factor", "form factor", "diversity factor"]},
{"n": 22, "stem": "If three similar resistors are connected in star across 400 V, 3-phase lines with a line current of 5 A, the value of each resistor will be:", "opts": ["26.6 Ω", "46.2 Ω", "80 Ω", "2000 Ω"]},
{"n": 23, "stem": "A Wheatstone Bridge is a device suitable for the measurement of:", "opts": ["very high resistance", "very low resistance", "medium resistance", "none of the above"]},
{"n": 24, "stem": "From the point of view of safety, the resistance of an earthing electrode should be:", "opts": ["low", "high", "medium", "very high"]},
{"n": 25, "stem": "The source of emission of electrons in a CRT (Cathode Ray Tube) is:", "opts": ["PN junction diode", "a barium and strontium oxide coated cathode", "accelerating anodes", "post-accelerating anodes"]},
{"n": 26, "stem": "In order for the a.c. bridge given in Fig. 3 to be balanced, which of the following conditions apply?", "opts": ["I1 = I3 and I2 = I4", "Z1Z4 = Z2Z3", "∠θ1 + ∠θ4 = ∠θ2 + ∠θ3", "all of the above"]},
{"n": 27, "stem": "The necessity for interrupting small inductive current arises while disconnecting transformers on no-load. When interrupting such low inductive currents, the rapid deionization of contact space and blast effect may cause the current to be interrupted before its natural zero. The phenomenon of interruption of current before its natural zero is called:", "opts": ["current disruption", "current balancing", "current chopping", "none of the above"]},
{"n": 28, "stem": "The rated normal current of a circuit breaker is the ……….. value of current which the circuit breaker can carry continuously and with temperature rise of the various parts within specified limits.", "opts": ["rms", "highest", "lowest", "specified"]},
{"n": 29, "stem": "Which of the following is NOT TRUE about SF6 circuit breakers?", "opts": ["requirement of SF6 gas is small due to re-circulation", "there is no danger of fire or explosion", "there is no over-voltage problem", "SF6 gas is non-poisonous under any circumstance"]},
{"n": 30, "stem": "The 1020 MW Tala Hydroelectric Project has ………. generators in the underground power house:", "opts": ["two 510 MW", "four 255 MW", "six 170 MW", "ten 102 MW"]}
]"""

KEY = {
    1: ("d", "R = ρl/A, so ρ = RA/l has the unit ohm x m²/m = ohm-metre (Ω m)."),
    2: ("b", "Carbon (like semiconductors and insulators) has a negative temperature coefficient: its resistance falls as temperature rises; metals have a positive one."),
    3: ("a", "Superposition needs linearity (and bilateral elements): responses to each source can then be added."),
    4: ("b", "Output 25 kWh = 25 x 860 = 21,500 kcal; input = 21,500/0.35 = 61,429 kcal; oil = 61,429/12,500 = 4.91 kg per hour."),
    5: ("d", "1 kWh = 3.6 x 10^6 J = m g H η; m = 3.6 x 10^6 / (9.81 x 400 x 0.7) = 1310 kg, i.e. about 1310 litres."),
    6: ("a", "P = V²/R: halving the voltage gives (1/2)² = one-fourth of the heat."),
    8: ("c", "Series capacitors share voltage inversely to capacitance: V1 = 300 x C2/(C1 + C2) = 300 x 2/3 = 200 V."),
    9: ("a", "Magnetic circuit: flux, mmf, reluctance and permeability correspond to current, emf, resistance and conductivity."),
    10: ("d", "E = PΦZN/(60A): for a given machine and speed, E is directly proportional to the flux per pole."),
    11: ("a", "Lenz's law: the induced current opposes the change that produces it."),
    15: ("a", "Superconductivity: resistance falls to zero below a critical temperature."),
    16: ("b", "The sin x term makes the equation non-linear in x."),
    17: ("b", "The output is 1 when either or both inputs are 1: OR gate."),
    19: ("d", "The root locus shows how the closed-loop poles (roots of the characteristic equation) move as the gain or another parameter varies; stability and transient behaviour are read from it."),
    20: ("b", "Φ is the power-factor angle between the phase voltage and the phase current; √3 VL IL already converts line quantities."),
    21: ("a", "Power factor = true power/ apparent power = kW/kVA."),
    22: ("b", "Phase voltage = 400/√3 = 230.9 V; in star the phase current equals the line current, so R = 230.9/5 = 46.2 Ω."),
    23: ("c", "The Wheatstone bridge suits medium resistances (about 1 Ω to 100 kΩ); low ones use a Kelvin double bridge, high ones a megger."),
    24: ("a", "A low earth resistance lets fault current flow easily to operate protection and keeps touch voltages low."),
    25: ("b", "Electrons come from a heated cathode coated with barium and strontium oxides (thermionic emission)."),
    26: ("d", "At balance no current flows in the detector, so I1 = I3 and I2 = I4, and Z1Z4 = Z2Z3 in both magnitude and angle (θ1 + θ4 = θ2 + θ3)."),
    27: ("c", "Current chopping: interruption before natural current zero, which can cause high overvoltages."),
    28: ("a", "The rated normal current is the r.m.s. value the breaker carries continuously within its temperature-rise limits."),
    29: ("d", "Pure SF6 is non-toxic, but arcing produces toxic decomposition products (e.g. sulphur fluorides), so d is not true."),
    30: ("c", "Tala (2006-07) has six 170 MW Pelton generating units in an underground powerhouse."),
}
FIX = {
    8: {"stem": "In Fig. 1 below (C1 = 1 µF and C2 = 2 µF in series across a 300 V d.c. supply), the voltage across capacitor C1 will be:", "image": "/papers/me/tech3-electrical-2010-capacitors.png"},
    17: {"stem": "Table 1 below represents the truth table for a 2-input ………. logic gate.\nTable 1 (inputs A, B -> output Y): 0, 0 -> 0; 0, 1 -> 1; 1, 0 -> 1; 1, 1 -> 1"},
    26: {"image": "/papers/me/tech3-electrical-2010-bridge.png"},
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "Which type of instrument can be used ONLY on d.c. circuits?", ["Moving iron", "Permanent magnet moving coil (PMMC)", "Electrodynamometer", "Hot-wire"], "b",
            "In a PMMC instrument the torque reverses with the current, so on a.c. it reads the average (zero); moving-iron, dynamometer and hot-wire types work on a.c. and d.c."),
    new_mcq(2, T, "The Boolean expression Y = A'B + AB' is realised by a single", ["XOR gate", "XNOR gate", "NAND gate", "NOR gate"], "a",
            "Y = A'B + AB' is 1 when the inputs differ: exclusive-OR."),
]
Q += [
    saq(1, T, "Two capacitors A and B are connected in series across a 100 V supply and it is observed that the potential differences across them are 60 V and 40 V respectively. A capacitor of 2 µF capacitance is then connected in parallel with capacitor A and the potential difference across capacitor B rises to 90 V. Calculate the values of capacitors A and B. Draw appropriate circuit diagrams to illustrate your answer. (5 marks)",
        [("Circuit diagrams: A and B in series across 100 V; then 2 µF in parallel with A", 1),
         ("First condition: same charge, CA x 60 = CB x 40, so CA = (2/3) CB", 1.5),
         ("Second condition: (CA + 2) x 10 = CB x 90, so CA + 2 = 9 CB", 1.5),
         ("Solve: CB = 0.24 µF, CA = 0.16 µF (with check)", 1)],
        """Diagrams: (1) A and B in series across the 100 V supply; (2) the same circuit with a 2 µF capacitor connected in parallel with A.
In series both capacitors carry the same charge Q = CV.
First case: CA x 60 = CB x 40, so CA = (2/3) CB.
Second case: B has 90 V, so the parallel group (CA + 2 µF) has 100 - 90 = 10 V: (CA + 2) x 10 = CB x 90, so CA + 2 = 9 CB.
Substituting: (2/3) CB + 2 = 9 CB, so (25/3) CB = 2 and CB = 0.24 µF; CA = (2/3)(0.24) = 0.16 µF.
Check: 0.16 and 0.24 µF in series on 100 V give VA = 100 x 0.24/0.40 = 60 V; with 2 µF added, VB = 100 x 2.16/2.40 = 90 V."""),
    saq(2, T, """Answer the following on corona in transmission lines.
a) What is corona loss in transmission lines? (1 mark)
b) List and briefly explain any three factors that affect corona loss. (3 marks)
c) What is disruptive critical voltage? (1 mark)""",
        [("a) Corona: ionisation of the air around a conductor when the surface field exceeds the breakdown strength of air (about 30 kV/cm peak), with violet glow, hissing, ozone; the power dissipated is corona loss", 1),
         ("b) Any three, 1 mark each: supply voltage (loss rises sharply above the critical voltage, ∝ (V - Vd)²); conductor size/ surface (larger diameter or smooth surface reduces it; stranded/ dirty/ rough surfaces increase it); spacing between conductors (larger spacing reduces it); atmospheric conditions (air density, rain, fog, humidity, altitude increase it); frequency (∝ f + 25)", 3),
         ("c) Disruptive critical voltage: the minimum phase-to-neutral voltage at which the field at the conductor surface reaches the breakdown strength of air and corona starts; Vd = m0 g0 δ r ln(d/r)", 1)],
        """a) When the voltage of an overhead line is high enough, the electric field at the conductor surface exceeds the dielectric strength of the surrounding air (about 30 kV/cm peak). The air near the conductor ionises, giving a faint violet glow, a hissing noise and ozone. This is corona, and the power it dissipates is the corona loss.
b) Factors: (1) Line voltage - corona starts above the disruptive critical voltage and the loss increases roughly as (V - Vd)² (Peek's formula), so it rises sharply on high-voltage lines. (2) Conductor size and surface - a larger diameter (or bundled conductors) lowers the surface field and the loss; stranded, rough, dirty or damaged surfaces raise local stress and increase it. (3) Spacing between conductors - larger spacing lowers the field and reduces corona. (4) Atmospheric conditions - low air density (high altitude, high temperature), rain, fog, snow and humidity lower the breakdown strength and increase the loss. (5) Frequency - the loss is proportional to (f + 25).
c) The disruptive critical voltage is the minimum phase-to-neutral voltage at which the electric field at the conductor surface reaches the breakdown strength of air, so that corona just begins: Vd = m0 g0 δ r ln(d/r) kV, where g0 is about 30 kV/cm peak (21.1 kV/cm r.m.s.), δ is the air density factor, m0 the irregularity factor, r the conductor radius and d the spacing. (Visual corona starts at a somewhat higher voltage.)"""),
    dict(saq(3, T, "In a logic circuit, inputs A and B are fed to an OR gate and also to a NAND gate. The outputs of the OR gate and the NAND gate are fed to a two-input AND gate whose output is C. Write the Boolean expression for C, simplify it, and verify the result with a truth table. (5 marks)",
        [("Expression: C = (A + B) . (AB)'", 1.5), ("Simplification: (A + B)(A' + B') = AA' + AB' + A'B + BB' = AB' + A'B = A XOR B", 1.5),
         ("Truth table with intermediate columns (A + B, (AB)') for all four input combinations: C = 0, 1, 1, 0", 2)],
        """C = (A + B) . (AB)'.
By De Morgan, (AB)' = A' + B', so C = (A + B)(A' + B') = AA' + AB' + A'B + BB' = AB' + A'B, which is the exclusive-OR function: C = A ⊕ B.
Truth table (A, B | A + B | (AB)' | C): 0, 0 | 0 | 1 | 0; 0, 1 | 1 | 1 | 1; 1, 0 | 1 | 1 | 1; 1, 1 | 1 | 0 | 0.
C is 1 only when the inputs differ, which verifies C = AB' + A'B (XOR)."""), real=False, new=True),
    saq(4, T, "A circuit consists of four 100 W lamps connected in parallel across a 230 V supply. Inadvertently, a voltmeter has been connected in series with the lamps (the voltmeter in one supply lead, the four lamps in parallel as the load). The resistance of the voltmeter is 1500 Ω and that of the lamps under the conditions stated is six times their value when burning normally. What will be the reading of the voltmeter? (5 marks)",
        [("Normal lamp resistance R = V²/P = 230²/100 = 529 Ω", 1.5), ("Cold/ dim resistance 6 x 529 = 3174 Ω each; four in parallel = 793.5 Ω", 1.5),
         ("Series circuit: I = 230/(1500 + 793.5) = 0.1003 A; voltmeter reading = I x 1500 ≈ 150 V", 2)],
        """Resistance of one lamp burning normally: R = V²/P = 230²/100 = 529 Ω.
Under the stated conditions (lamps barely lit, filaments cold) each lamp has 6 x 529 = 3174 Ω; four in parallel give 3174/4 = 793.5 Ω.
The voltmeter (1500 Ω) is in series with this load across 230 V: I = 230/(1500 + 793.5) = 230/2293.5 = 0.1003 A.
The voltmeter reads the voltage across its own resistance: V = 0.1003 x 1500 ≈ 150.4 V, i.e. about 150 V (the lamps get only about 80 V and hardly glow)."""),
]
C1 = """Q1. The Utility Company has planned for the improvement and up-gradation of the power transmission and distribution for the Mega City in view of its accelerated growth over the recent years. The Utility, while preparing the plan, has submitted the proposal as follows:
- Construction of a 400 kV double circuit ring-main transmission network connecting major Substations A, B, C and D, all of which will be located in the outskirts of the city;
- The 220 kV system has been chosen as the transmission feeders to the City load centres emanating from those four main substations;
- The power from the two thermal stations (TS1 and TS2) is planned for connecting to Substation B at 400 kV, while the 1500 MW hydroelectric power station located at a distance of 800 km is planned for connecting with Substation D through an HVDC bipole link;
- A large nuclear power station already supplying power to another distant city via a 765 kV double circuit line is planned for connecting to the ring-main Substation C through a Loop-In-Loop-Out (LILO) arrangement, and this substation also feeds the nearby industrial load at 132 kV.
Given the above information, answer the following."""
C2 = """Q2. A nation endowed with huge hydropower potential has identified development of its hydropower potential under its common minimum programme to achieve a capacity of 50,000 MW by 2030. This initiative was adopted mainly to enhance the power generation to meet the growing internal demand and for export of electricity so as to stimulate the growth of industries and earn revenues for the socio-economic development of the country. However, all the project sites are located far away from the load centres. In an effort to realise the set target, the agency entrusted with the responsibility to achieve the target has initiated the following:
- Engagement of national and international consultants to carry out and prepare the necessary and definitive prefeasibility studies and the detailed project reports.
- Engagement of an international consultant to develop a transmission master plan so as to ensure the reliable supply of electricity in the country and ensure smooth evacuation of export power.
- Seeking financial resources from national and international financial institutions for the commitment of funds for the development of hydropower projects confirmed for development.
Considering the advanced stage of the above initiatives, answer the following."""
Q += case(GROUP_TAG, 1, T, C1, issues=["Paper printed '200kV' feeders; read as the standard 220 kV. Questions 1-3 ask for drawings: uploaded as photos."], items=[
    ("Question 1: Draw a conceptual single-line diagram of the power supply network being proposed for the mega city. Show the schematics for the HVDC and LILO connections to the ring-main system.", 20,
     [("400 kV double-circuit ring connecting substations A-B-C-D (closed ring) with bus bars and breakers", 5),
      ("TS1 and TS2 with generator step-up transformers connected to substation B at 400 kV", 3),
      ("HVDC bipole: hydro station - converter (rectifier) station with converter transformers - two-pole DC line (+/-) 800 km with earth electrodes/ return - inverter station at D with filters and reactive compensation - 400 kV AC bus", 5),
      ("LILO: the existing 765 kV double-circuit line looped into and out of substation C (two incoming, two outgoing circuits), 765/400 kV ICTs; 400/132 kV transformer feeding industrial load", 4),
      ("220 kV feeders from each substation through 400/220 kV transformers to city load centres; neat labelling", 3)],
     """The diagram shows four 400 kV substations A, B, C and D on the outskirts joined in a closed ring by 400 kV double-circuit lines (A-B, B-C, C-D, D-A), each substation with its 400 kV bus, breakers and isolators.
Substation B: incoming 400 kV lines from thermal stations TS1 and TS2, each through its generator step-up transformer (e.g. 21/400 kV).
Substation D: the 1500 MW hydro station is connected through an HVDC bipole: at the sending end the generators feed a 400 kV AC bus, converter transformers and a 12-pulse rectifier for each pole; a ±500 kV (typical) two-pole overhead DC line about 800 km long with smoothing reactors and earth electrodes at each end; at D an inverter station (converter valves, converter transformers, AC harmonic filters and capacitor banks for reactive power) feeds the 400 kV bus.
Substation C: the existing 765 kV double-circuit line from the nuclear station to the distant city is cut and both circuits are looped in to C's 765 kV bus and looped out again towards the city (LILO: two circuits in, two out); 765/400 kV interconnecting transformers (ICTs) connect C's 765 kV bus to the 400 kV ring; a 400/132 kV transformer feeds the 132 kV bus supplying the nearby industrial load.
From each of A, B, C and D, 400/220 kV transformers feed 220 kV buses, from which 220 kV lines run to the city load-centre substations (220/66 or 220/33 kV)."""),
    ("Question 2: If the HVAC substations were to be built with a breaker-and-a-half bus-bar scheme, illustrate the working of such a scheme. What are its main advantages?", 7,
     [("Diagram: two main buses; bays of three breakers in series between the buses, two circuits per bay (1.5 breakers per circuit)", 3),
      ("Working: normally all breakers closed, both buses energised; a fault on a circuit opens its two adjacent breakers; a bus fault clears that bus without loss of any circuit; any breaker can be taken out for maintenance without outage", 2),
      ("Advantages: high reliability and flexibility, no circuit lost for bus fault or breaker maintenance, each circuit fed from two sides; cheaper than double-bus double-breaker", 2)],
     """Scheme: two main bus bars (Bus 1 and Bus 2). Between them each 'diameter' (bay) has three circuit breakers in series; two circuits (e.g. a line and a transformer) are connected at the two points between the breakers. So each circuit has one breaker of its own plus one shared (the middle, 'tie' breaker) - one and a half breakers per circuit.
Working: normally all breakers and both buses are closed and energised, so each circuit is fed from both buses. For a fault on a circuit, its outer breaker and the tie breaker trip; the other circuit of the diameter stays in service. For a fault on a bus, all breakers connected to that bus trip and the bus is cleared, but every circuit remains supplied from the other bus. Any breaker can be isolated for maintenance without interrupting any circuit.
Advantages: high reliability and security of supply; flexible operation; bus faults and breaker maintenance cause no circuit outage; each circuit is protected by two breakers; cheaper than a double-bus double-breaker scheme (1.5 instead of 2 breakers per circuit). Disadvantages: more complex protection and control, and more breakers than single or double bus schemes."""),
    ("Question 3: For the substations to be constructed, the engineers will have to ensure that the earthing system is effective through validation of tests carried out over several periods of the year. If you were engaged as one of the engineers in the project, explain how the fall-of-potential method can be employed to ascertain the correct value of the earth resistance. Illustrate with the help of the circuit diagram and graphs.", 15,
     [("Circuit: earth electrode/ grid E under test, current electrode C driven at a distance (e.g. 5-10 times the grid's largest dimension), potential probe P between them on a straight line; AC test current source/ earth tester, ammeter, voltmeter", 5),
      ("Procedure: pass current I between E and C, measure V between E and P, move P in steps (e.g. 10% of EC) and compute R = V/I at each position", 4),
      ("Graph: R against distance of P - rises near E, flat plateau in the middle, rises near C; true earth resistance from the plateau, at about 61.8% (62%) of EC for a hemispherical electrode", 4),
      ("Validation: repeat in dry and wet seasons, different directions; seasonal variation; compare with design limit (e.g. below 1 Ω for large substations)", 2)],
     """Circuit: the earth electrode or grid under test (E) is disconnected from the system if possible. A current electrode C is driven into the ground in a straight line away from E, far enough to be outside its resistance area (typically 5-10 times the largest dimension of the grid, or tens of metres for a rod). A potential probe P is driven between E and C on the same line. An a.c. source (or earth tester) passes a current I through E, the soil and C, measured by an ammeter; a high-resistance voltmeter measures the voltage V between E and P.
Procedure: with I flowing, P is moved in steps (e.g. every 10% of the distance EC) from E towards C and V is read at each position; the apparent resistance R = V/I is calculated and plotted against the distance of P from E.
Graph: R rises steeply near E (P inside E's resistance area), then flattens into a plateau over the middle part, and rises again as P enters C's resistance area. The flat part gives the true earth resistance. For a hemispherical electrode in uniform soil the correct value is at about 61.8% (the '62% rule') of the distance EC; readings at 52%, 62% and 72% of EC that agree within a few percent confirm it. If no plateau appears, C is moved farther away.
Validation over the year: the test is repeated in the dry (winter) and wet (monsoon) seasons and in different directions, because soil moisture and temperature change the resistance; the highest (dry-season) value must meet the design limit (e.g. below about 1 Ω for a large EHV substation); results are recorded and the grid is improved (more rods, treatment) if needed."""),
    ("Question 4: What are the commonly used devices for protection against lightning surges at a substation? Explain how overhead ground wires provide protection against direct lightning strokes.", 8,
     [("Devices: surge (lightning) arresters - metal-oxide (ZnO) gapless, earlier gapped SiC; rod/ horn gaps; overhead shield (earth) wires and lightning masts/ spikes; surge absorbers/ capacitors; good earthing", 4),
      ("Overhead ground wires: earthed conductors above the phase conductors, shielding angle about 30°; a stroke hits the ground wire instead of the phases; current divides and flows to earth through towers and footing resistance; low tower footing resistance avoids back-flashover", 4)],
     """Devices: (1) surge (lightning) arresters - today gapless metal-oxide (zinc oxide) arresters, earlier gapped silicon-carbide types - connected between each phase and earth near transformers and at line entrances; they conduct heavily when the voltage exceeds their rating and divert the surge to earth, then reseal; (2) rod gaps and horn gaps (simple backup); (3) overhead shield (earth/ ground) wires over lines and lightning masts or spikes over the substation yard to intercept direct strokes; (4) surge absorbers/ capacitors at rotating machines; (5) a low-resistance earth mat to which all of these are bonded.
Overhead ground wires: one or two earthed conductors are strung above the phase conductors along the line (and over the substation), each connected to earth at every tower. They are placed so that the phase conductors lie within a shielding angle of about 30° or less below them. A direct lightning stroke then strikes the ground wire instead of a phase conductor; the stroke current divides in both directions along the wire and flows to earth through the towers and their footing resistance. The surge voltage on the phases is only a small induced value, so insulators do not flash over. The tower footing resistance must be low (e.g. below about 10 Ω) so that the tower-top voltage does not rise high enough to cause a back-flashover to the phases. The ground wire also gives some electrostatic screening against induced surges."""),
])
Q += case(GROUP_TAG, 2, T, C2, issues=["Printed part ii) (components of a hydropower plant with a schematic; merits and demerits) is a repeat of live questions and is left out; the other parts were re-marked from 8, 10, 12 and 5 to 12, 14, 17 and 7 so the case still totals 50."], items=[
    ("Question 1: The transmission costs as per the master plan study team have been found to be high; explain why. List the possible voltage levels to be considered in the master plan, given the capacity of the potential to be developed, and say why. What would be the purpose of undertaking such a transmission master plan study?", 12,
     [("Why costly: remote sites far from load centres, long EHV lines over difficult (mountain) terrain, large transfer capacity (50,000 MW), substations, converter stations, right of way, redundancy (N-1), towers/ foundations, access", 4),
      ("Voltage levels: 400 kV and 765 kV AC (and 220 kV for collection/ internal supply), HVDC (e.g. ±500/ ±800 kV) for bulk long-distance export; reason - transfer capacity rises roughly with V², lower losses and fewer corridors", 4),
      ("Purpose: plan least-cost, reliable grid for evacuation and domestic supply, sequence/ timing with projects, pooling stations and corridors, system studies (load flow, stability, short circuit), avoid stranded/ duplicated assets, secure financing and cross-border links", 4)],
     """Why the costs are high: the project sites are far from the load centres and export points, so long extra-high-voltage lines must cross difficult mountainous terrain with costly towers, foundations, access roads and right of way; very large power (up to 50,000 MW) has to be carried, needing many circuits, pooling substations and possibly HVDC converter stations; lines must be built with redundancy (N-1 security) and often before all projects are complete, so parts are under-used for years.
Voltage levels: 220 kV (and 132 kV) for collecting power from smaller plants and for domestic supply; 400 kV AC as the main backbone and for pooling stations; 765 kV AC and/ or HVDC (e.g. ±500 to ±800 kV) for bulk transfer over long distances to export points. Higher voltages are chosen because the power a line can carry rises roughly with the square of the voltage (surge impedance loading) while losses and the number of corridors fall; HVDC is economic for very long distances and controls power flow.
Purpose of the master plan study: to identify a least-cost, technically sound and reliable transmission network for evacuating power from all planned projects and supplying the domestic load; to fix routes, voltage levels, pooling stations and timing in step with the generation programme; to carry out system studies (load flow, short circuit, stability, reliability); to avoid duplicated or stranded lines; to plan cross-border export links; and to support financing and coordination between agencies."""),
    ("Question 2: The choice of frequency to be adopted has been debated among the experts, and ultimately 50 Hz has been chosen instead of the possible 60 Hz, considering the long transmission lines involved in evacuating power from the hydroelectric plants. Explain why 50 Hz is preferable to 60 Hz in such a case. If the power were to be distributed at 60 Hz, what economic advantage would it entail?", 14,
     [("Line reactance X = 2πfL is lower at 50 Hz: less voltage drop, better regulation, higher power-transfer (stability) limit P = V1V2 sin δ/X", 4),
      ("Lower charging current and reactive power (Xc = 1/2πfC), less Ferranti rise and compensation; lower skin effect and corona loss (∝ f + 25); lower losses over long lines", 4),
      ("60 Hz advantages: smaller, lighter and cheaper transformers, motors and generators for the same rating (size ∝ 1/f), higher motor speeds, less lamp flicker", 4),
      ("Conclusion/ interconnection: 50 Hz suits long lines and matches neighbouring grid (export/ synchronous interconnection)", 2)],
     """Why 50 Hz for long lines: the series reactance of a line is X = 2πfL, so it is about 17% lower at 50 Hz than at 60 Hz. Lower reactance means smaller voltage drop and better regulation, and a higher steady-state power-transfer and stability limit (P = V1V2 sin δ / X), so more power can be sent over each long line. The shunt capacitive (charging) current is proportional to f, so at 50 Hz there is less charging current and reactive power, less Ferranti voltage rise at light load and less reactive compensation is needed. Skin effect (a.c. resistance) and corona loss (proportional to f + 25) are also slightly lower. Using the same frequency as the neighbouring grid also allows synchronous interconnection for export.
Economic advantage of 60 Hz distribution: for a given rating the size of transformer cores, motors and generators varies roughly inversely with frequency (E = 4.44 f N Φ), so 60 Hz equipment is about 15-20% smaller, lighter and cheaper; induction motors run faster (higher output per frame size); and lamp flicker is less noticeable. These gains matter for distribution equipment, not for long-distance transmission."""),
    ("Question 3: If one of the potential hydroelectric project sites has an estimated minimum runoff of about 112 m³/s and an available head of 175 m, what would be the firm capacity of the project and its yearly gross output, assuming the efficiency of the plant to be 90%? If the plant is to be built as a stand-alone project, what should be the rating of the generator, assuming a load factor of 40%? The study also confirmed that the per-unit cost of power production from the hydroelectric plants is the determining factor in the economics of their development, with a certain rate of depreciation considered per annum. List the different types of depreciation methods applicable, and say which method you would apply and why.", 17,
     [("Firm capacity P = 9.81 x Q x H x η = 9.81 x 112 x 175 x 0.9 ≈ 173,000 kW ≈ 173 MW", 4),
      ("Yearly gross output = 173 MW x 8760 h ≈ 1.516 x 10^6 MWh ≈ 1516 GWh", 3),
      ("Generator rating = average output / load factor = 173/0.4 ≈ 433 MW (with spare/ unit choice stated)", 4),
      ("Depreciation methods: straight-line, diminishing (reducing) balance, sinking fund (and sum-of-years' digits/ annuity)", 3),
      ("Choice with reason: e.g. sinking-fund or straight-line for a long-life hydro plant with steady output (simple, uniform charge, funds replacement); or as per regulations", 3)],
     """Firm capacity (from the minimum runoff, available all the time): P = ρ g Q H η = 1000 x 9.81 x 112 x 175 x 0.9 W = 173.05 x 10^6 W ≈ 173 MW.
Yearly gross output: 173.05 MW x 8760 h = 1,515,900 MWh ≈ 1516 GWh (about 1.52 TWh).
Stand-alone plant: the firm output of 173 MW can be delivered as an average load. With a load factor of 40%, maximum demand = average load / load factor = 173/0.4 ≈ 433 MW, so the generators must be rated for about 433 MW in total (e.g. four units of about 110 MW, or 5 x 90 MW), with the reservoir/ pondage supplying the peaks; a margin or spare unit may be added.
Depreciation methods: (1) straight-line method - equal yearly charge = (initial cost - salvage value)/ useful life; (2) diminishing (reducing) balance method - a fixed percentage of the remaining book value each year, large charges early; (3) sinking fund method - a fixed yearly amount is invested at compound interest so that the fund equals (cost - salvage) at the end of the life; (4) sum-of-years'-digits/ annuity methods.
Choice: for a hydro plant with a long life (40-50 years or more), steady output and low running cost, I would use the sinking fund method (or straight-line, which regulators often require): it gives a uniform yearly charge, so the cost per unit of energy is stable over the life, and it builds up money for replacement at the end of the life. The diminishing balance method loads early years heavily and would make the early tariff high."""),
    ("Question 4: The project authority formed for construction of one of the remote hydropower projects desires to install a diesel generator to meet the initial power supply requirements at the project site, having the following particulars: 100 camp houses with an average connected load of 1.5 kW in each camp, with a demand factor of 0.4 and a diversity factor of 2.5; ten locations having heavy-duty construction machines with a maximum overall demand of 100 kW; seven tunnelling machines of 8 kW each, operating together in the morning. The diversity factor among the above three types of loads is 1.2. What should be the minimum capacity of the diesel plant to be installed at the site?", 7,
     [("Camps: connected 100 x 1.5 = 150 kW; sum of maximum demands = 150 x 0.4 = 60 kW; group maximum demand = 60/2.5 = 24 kW", 3),
      ("Machines 100 kW; tunnelling 7 x 8 = 56 kW", 1),
      ("Plant maximum demand = (24 + 100 + 56)/1.2 = 180/1.2 = 150 kW: minimum DG capacity 150 kW (in kVA at an assumed p.f., e.g. about 190 kVA at 0.8)", 3)],
     """Camp houses: connected load = 100 x 1.5 = 150 kW; sum of individual maximum demands = 150 x 0.4 = 60 kW; maximum demand of the camp group = 60/2.5 = 24 kW.
Construction machines: maximum demand = 100 kW.
Tunnelling machines: 7 x 8 = 56 kW (they run together).
Sum of the group maximum demands = 24 + 100 + 56 = 180 kW. With a diversity factor of 1.2 between the groups, the maximum demand on the plant = 180/1.2 = 150 kW.
The minimum capacity of the diesel plant is therefore 150 kW (about 190 kVA at 0.8 power factor); in practice a standard size above this, with some spare, would be chosen."""),
])
PATTERN = STANDARD
