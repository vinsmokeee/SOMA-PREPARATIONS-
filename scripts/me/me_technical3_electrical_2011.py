"""ME Technical Paper III (Subject Specialisation Paper), Electrical Engineering / Electrical & Electronics Engineering, BCSE
2011 - real paper (PDF from the RCSC site, sent by the founder); exam held 30 October 2011. The PDF has a text layer.
INCOMPLETE PDF: the cover says the paper has 13 printed pages, but the PDF holds only pages 1-8 - the cover and Part I (MCQs
1-30), printed WITH the examiner's answers ("Ans : b)") and one worked solution (MCQ 11). Part II (4 short answers x 5) and
Section B (Case I or Case II x 50), pages 9-13, are missing. Nothing was invented for them: this module loads Part I only.
A complete copy of the paper would let the short answers and cases be added later.
Printed layout (cover): 30 MCQ x 1, 4 short answers x 5, Case I or Case II x 50 = STANDARD, the same as the 2025 Electrical
Engineering paper (the latest), so it is ADDED to the pattern (ADDS_TO_PAPER = True, PATTERN = STANDARD).
Printed answers were checked one by one; keys follow them except where the question is replaced.
Repeats: none. MCQ 1 (unit of magnetic flux) is close to a live 2025 MCQ, but that one is a NEW question written by Claude,
so the real RCSC item is kept. MCQ 19 (Thevenin equivalent) has the same stem form as a live 2021 MCQ but another circuit and
other values - kept.
Replaced by new MCQs (marked new):
- 10 ("which losses are the highest in a transformer" - printed key core losses): depends on the load; at full load the copper
  loss of a power transformer is usually larger - no single right option.
- 12 (star-delta starting current and torque "reduced by about 30% and 25%" - printed key a): both are reduced to one-third
  of the direct-on-line values (a reduction of about 67%); no option is right.
- 14 ("volume of conductor decreases due to skin effect" - printed key a): the volume falls because the current (and so the
  required cross-section for the same loss) falls as 1/V^2 - skin effect is not the reason; flawed.
- 16 (star-delta transformer phase shift - printed key "delta side leads by 30°"): lead or lag depends on the vector group
  (Yd1 lags, Yd11 leads) - no single right option.
- 25 ("present installed capacity of Bhutan's hydropower is about 1488 MW"): true in 2011 but out of date (Dagachhu,
  Mangdechhu and Punatsangchhu-II have since been added) - replaced by a question on Chhukha.
- 30 (two-wattmeter method, one wattmeter reads zero - printed key 0.5 lagging): a zero reading also occurs at 0.5 leading
  (the other wattmeter reads zero) - two defensible options.
Kept after checking: MCQ 4 (industry is the largest consumer of electricity in Bhutan - still true; recent reports put
industry at roughly 88-94% of domestic consumption: The Bhutanese, "Hydropower in the country faces declining exports and
growing local demand", https://thebhutanese.bt/hydropower-in-the-country-faces-declining-exports-and-growing-local-demand/);
MCQ 6 (Chhukha 336 MW uses four 84 MW Pelton turbines supplied by BHEL: Power Technology, power plant profile Chukha,
https://www.power-technology.com/marketdata/power-plant-profile-chukha-bhutan/); MCQ 13 (generators of Bhutan's large plants
work at 11-15.75 kV, e.g. Chhukha 11 kV - inside 11-33 kV); MCQ 15 (a more sensitive relay operates for smaller fault currents,
so its reach/ zone increases).
Fixed from the PDF: MCQ 3 superscripts restored (10^9, 10^6, 10^3; "KWh" -> kWh); MCQ 5 "m(2n)" -> m = 2^n; MCQ 11 the printed
worked solution removed from option d; MCQs 17 and 19 the ohm signs restored; MCQ 22 the truth table typed into the stem;
MCQ 9 "An alternator converts" is word for word a live Mechanical 2023 stem, so "(synchronous
generator)" was added for the hash check; MCQ 23 Figure 1 is drawn as an AND-gate outline with a solid dot at the output but labelled Y = (A.B)' - the figure is left
out and the stem gives the output expression in words (key NAND, as printed).
Figures: MCQ 19 circuit cropped from page 6 - /papers/me/tech3-electrical-2011-thevenin.png (Vs 100 V; R1 68 Ω in series;
R2 100 Ω and R3 120 Ω, A-B across R3; labels read clearly).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Electrical Engineering): BCSE 2011, batch 1"
GROUP_TAG = "electrical2011"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "electrical-engineering-2025"
MIN_WORDS = 0
ADDS_TO_PAPER = True  # 2025 is the latest Electrical Engineering paper: its layout stays
SOURCE = {"title": "BCSE 2011 Main Examination, Technical Paper III, Electrical Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Electrical Engineering"

MCQ = r"""[
{"n": 1, "stem": "The unit of magnetic flux is", "opts": ["Tesla", "Weber", "Ampere meter", "Siemens"]},
{"n": 2, "stem": "A 4μF and a 6μF capacitors are connected in series. The total capacitance is", "opts": ["2 μF", "2.4 μF", "10 μF", "24 μF"]},
{"n": 3, "stem": "One GWh is equal to", "opts": ["109 MWh", "106 MWh", "106 KWh", "103 KWh"]},
{"n": 4, "stem": "…….sector has the highest consumption of electricity in Bhutan", "opts": ["Residential", "Commercial", "Industrial", "Transport"]},
{"n": 5, "stem": "A logic circuit which converts an n-bit binary input code(data) into m(2n) output lines such that each output line will be activated for only one of the possible combination of inputs is called", "opts": ["Demultiplexer", "Decoder", "Control sequencer", "Data selector"]},
{"n": 6, "stem": "The 336 MW Chukhha hydropower project uses", "opts": ["Pelton Turbine", "Francis Turbine", "Kaplan Turbines", "None of the above"]},
{"n": 7, "stem": "What is the relationship between current (I) and voltage (V) in a circuit consisting of a capacitor in series with a resistor?", "opts": ["I and V are in phase across the capacitor.", "I leads V across the resistor.", "V leads I across the capacitor.", "I and V are in phase across the resistor."]},
{"n": 8, "stem": "A diode performs the function of a", "opts": ["filter", "amplifier", "rectifier", "inverter"]},
{"n": 9, "stem": "An alternator converts", "opts": ["mechanical energy into electrical energy", "electrical energy into mechanical energy", "potential energy into thermal energy", "thermal energy into potential energy"]},
{"n": 10, "stem": "In a transformer which losses is the highest", "opts": ["core losses.", "copper losses.", "stray losses.", "dielectric losses."]},
{"n": 11, "stem": "A balanced 3-phase, 60 Hz voltage is applied to a 3-phase, 4 pole, induction motor. When the motor is delivering rated output, the slip is found to be 0.10. The speed of the rotor m.m.f. relative to the rotor structure is", "opts": ["1800 RPM", "1620 RPM", "100 RPM", "180 RPM NS = 120f /P = 120 x 60 /4 =1800 RPM N = NS (1-s) = 1800 (1-0.10) = 1620 RPM Therefore, relative speed = 1800 – 1620 = 180 RPM"]},
{"n": 12, "stem": "The starting current and starting torque received by an induction motor will be reduced by about …….………………… respectively when the motor is started using star delta starter instead of direct on line starter.", "opts": ["30% and 25%", "50% and 35%", "75% and 50%", "20% and 15%"]},
{"n": 13, "stem": "The generation voltage at any of the large power plants in Bhutan is", "opts": ["11 kV to 33 kV", "66 kV to 132 kV", "132 kV to 400 kV", "400 kV to 700 kV"]},
{"n": 14, "stem": "As the voltage of transmission increases, the volume of effective conductor decreases due to", "opts": ["skin effect", "corona loss effect", "copper loss effect", "magnetization effect"]},
{"n": 15, "stem": "The boundary of the protective zone is determined by the sensitivity of relay used in the power system. If the relay is more sensitive, the protective zone will", "opts": ["be decreased", "be increased", "remain same", "be zero"]},
{"n": 16, "stem": "If a transformer’s primary winding is connected in star and the secondary winding in delta, the angle difference between phase voltages in the two cases will be that the", "opts": ["delta side will lag by 30°", "star side will lag by 30°", "delta side will lead by 30°", "star side will lead by -30°."]},
{"n": 17, "stem": "The maximum resistance value for a brown, red, yellow, gold colour band resistor is", "opts": ["126,000 ", "126,600 ", "114,000 ", "132,000 "]},
{"n": 18, "stem": "A 12 V source is connected across an 8 ohm resistor. How much energy is used in five minutes?", "opts": ["15 Wh", "1.5 Wh", "18 Wh", "0.018 Wh"]},
{"n": 19, "stem": "The Thevenin equivalent (Vth and Rth) between terminals A and B of the given circuit will be", "opts": ["4.16 V, 120 ", "41.6 V, 120 ", "4.16 V, 70 ", "41.6 V, 70 "]},
{"n": 20, "stem": "A law that gives the intensity of the magnetic field due to a wire carrying a constant electric current is called", "opts": ["Lenz’s law", "Faraday’s law", "Biot-Savart’s law", "Joule’s law"]},
{"n": 21, "stem": "Any linear current network which may be viewed from two terminals can be replaced by a current-source equivalent circuit comprising a single current source I and a single shunt admittance Y, where, the current I is the short-circuit current between the two terminals and the admittance Y is the admittance of the network viewed from the terminals with all current sources replaced by their internal admittances. This is called", "opts": ["Superposition Theorem", "Reciprocity Theorem", "Compensation Theorem", "Norton’s Theorem"]},
{"n": 22, "stem": "Table 1 below represents the truth table for a 2-input ………………….. logic gate. Table 1: Inputs Output 0 0 1 1 0 0 0 1 0 1 1 0", "opts": ["NAND", "NOR", "AND", "OR"]},
{"n": 23, "stem": "The symbolic representation of a two input logic gate shown in Figure 1 below is a A Y = A.B B Figure 1.", "opts": ["NOR gate", "NOT gate", "AND gate", "NAND gate"]},
{"n": 24, "stem": "If a series RLC circuit is operating above the resonant frequency, the current will", "opts": ["lag the applied voltage", "lead the applied voltage", "be in phase with the applied voltage", "be zero"]},
{"n": 25, "stem": "The present installed capacity of Bhutan’s hydropower is about", "opts": ["1800 MW", "2000 MW", "2500 MW", "1488 MW"]},
{"n": 26, "stem": "The smallest analog output change which occurs as a result of an increment in the digital input is called the", "opts": ["resolution of a digital-to-analog converter", "resolution of a analog-to-digital converter", "comparison between the actual output of the converter and its expected output", "deviation between the ideal straight-line output and the actual output of the converter"]},
{"n": 27, "stem": "The decimal number equivalent of binary number 1001.0010 is", "opts": ["125", "12.5", "90.125", "9.125"]},
{"n": 28, "stem": "If a power plant is operating with a five percent (5%) speed droop at full-load speed of 100%, its no load speed will be", "opts": ["95%", "105%", "80%", "110%"]},
{"n": 29, "stem": "The ratio of sum of the individual non-coincident maximum demands of various subdivisions of the system to the maximum demand of the complete system is called", "opts": ["Load factor", "Capacity factor", "Power factor", "Diversity factor"]},
{"n": 30, "stem": "If one of the wattmeters reads zero during the measurement of power by using two wattmeter method, then it can be deduced that", "opts": ["Power factor is unity", "Power factor is zero", "Power factor is 0.5 lagging", "Power factor is 0.5 leading"]}
]"""

KEY = {
    1: ("b", "Magnetic flux is measured in webers (Wb); tesla is the unit of flux density."),
    2: ("b", "Series: C = C1C2/(C1 + C2) = 4 x 6 / 10 = 2.4 μF."),
    3: ("c", "1 GWh = 10^3 MWh = 10^6 kWh."),
    4: ("c", "Industry (mainly energy-intensive manufacturing such as ferro-alloys, cement and steel) uses by far the largest share of electricity in Bhutan."),
    5: ("b", "A decoder converts an n-bit code into up to 2^n output lines, only one of which is active for each input combination."),
    6: ("a", "Chhukha (4 x 84 MW) has a high head and uses Pelton (impulse) turbines."),
    7: ("d", "In a resistor current and voltage are in phase; in the capacitor current leads voltage by 90 degrees."),
    8: ("c", "A diode conducts in one direction only, so it is used as a rectifier (AC to DC)."),
    9: ("a", "An alternator (AC generator) converts mechanical energy into electrical energy."),
    11: ("d", "Ns = 120 x 60/4 = 1800 rpm; N = 1800 x 0.9 = 1620 rpm; the rotor mmf moves at slip speed 1800 - 1620 = 180 rpm relative to the rotor."),
    13: ("a", "Large hydro generators in Bhutan generate at about 11-15.75 kV (e.g. Chhukha 11 kV) and step up to 220/400 kV for transmission."),
    15: ("b", "A more sensitive relay operates for smaller fault currents, i.e. for faults farther away, so its protective zone extends."),
    17: ("a", "Brown 1, red 2, yellow x 10^4: 120,000 Ω ± 5% (gold); maximum 126,000 Ω."),
    18: ("b", "P = V^2/R = 144/8 = 18 W; energy = 18 W x (5/60) h = 1.5 Wh."),
    19: ("d", "Vth = 100 x 120/(68 + 100 + 120) = 41.6 V; Rth = 120 || (68 + 100) = 120 x 168/288 = 70 Ω."),
    20: ("c", "The Biot-Savart law gives the magnetic field produced by a steady current in a conductor element."),
    21: ("d", "Norton's theorem: a short-circuit current source in parallel with the network's equivalent admittance."),
    22: ("b", "The output is 1 only when both inputs are 0: NOR (NOT OR)."),
    23: ("d", "Y = (A.B)' is the complement of AND, i.e. the NAND function."),
    24: ("a", "Above resonance XL > XC, the circuit is inductive and the current lags the applied voltage."),
    26: ("a", "The resolution (step size) of a DAC is the analog output change for a one-LSB change in the digital input."),
    27: ("d", "1001 = 9; .0010 = 1/8 = 0.125; total 9.125."),
    28: ("b", "Droop = (no-load speed - full-load speed)/full-load speed; 5% droop gives 105% at no load."),
    29: ("d", "Diversity factor = sum of individual maximum demands / maximum demand of the whole system (always 1 or more)."),
}
FIX = {
    3: {"opts": ["10^9 MWh", "10^6 MWh", "10^6 kWh", "10^3 kWh"]},
    5: {"stem": "A logic circuit which converts an n-bit binary input code (data) into m = 2^n output lines such that each output line will be activated for only one of the possible combinations of inputs is called"},
    9: {"stem": "An alternator (synchronous generator) converts"},
    11: {"opts": ["1800 RPM", "1620 RPM", "100 RPM", "180 RPM"]},
    17: {"opts": ["126,000 Ω", "126,600 Ω", "114,000 Ω", "132,000 Ω"]},
    19: {"stem": "The Thevenin equivalent (Vth and Rth) between terminals A and B of the circuit shown in the figure (Vs = 100 V, R1 = 68 Ω, R2 = 100 Ω, R3 = 120 Ω) will be",
         "opts": ["4.16 V, 120 Ω", "41.6 V, 120 Ω", "4.16 V, 70 Ω", "41.6 V, 70 Ω"], "image": "/papers/me/tech3-electrical-2011-thevenin.png"},
    22: {"stem": "Table 1 below represents the truth table for a 2-input ______ logic gate.\nTable 1 (inputs A, B -> output): 0, 0 -> 1; 1, 0 -> 0; 0, 1 -> 0; 1, 1 -> 0"},
    23: {"stem": "A two-input logic gate with inputs A and B has the output Y = (A.B)', the complement of A AND B. This gate is a"},
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "A transformer operates at its maximum efficiency when", ["the copper loss equals the core (iron) loss", "the core loss is zero", "the copper loss is twice the core loss", "it is on no load"], "a",
            "Efficiency is maximum at the load where the variable copper loss equals the constant core loss."),
    new_mcq(2, T, "An autotransformer starter with a 60% tapping is used for a cage induction motor. Its starting torque compared with direct-on-line starting is about", ["36%", "60%", "77%", "100%"], "a",
            "Torque is proportional to V^2: (0.6)^2 = 0.36 of the direct-on-line starting torque (line current is also 0.36 times)."),
    new_mcq(3, T, "For the same power, distance, power factor and line losses, the volume of conductor material needed for an overhead line varies with the transmission voltage V as", ["1/V^2", "1/V", "V", "V^2"], "a",
            "Current I is proportional to 1/V; for the same I^2R loss the resistance can rise as V^2, so the cross-section and volume fall as 1/V^2."),
    new_mcq(4, T, "In a three-phase transformer of vector group Dyn11, the low-voltage side line voltage, compared with the high-voltage side, is", ["30° leading", "30° lagging", "in phase", "180° out of phase"], "a",
            "Clock notation: the LV phasor is at 11 o'clock with HV at 12 o'clock, i.e. LV leads HV by 30°."),
    new_mcq(5, T, "Which hydropower plant, commissioned in 1986-88 with 336 MW, was Bhutan's first large hydropower plant?", ["Chhukha", "Tala", "Kurichhu", "Basochhu"], "a",
            "Chhukha Hydropower Plant (4 x 84 MW, run-of-the-river) was commissioned in 1986-88 (Druk Green Power Corporation)."),
    new_mcq(6, T, "In the two-wattmeter method of measuring three-phase power in a balanced load, both wattmeters read equal values when the power factor is", ["unity", "0.5 lagging", "zero", "0.5 leading"], "a",
            "W1 = VL IL cos(30° - φ) and W2 = VL IL cos(30° + φ) are equal only when φ = 0, i.e. unity power factor."),
]
PATTERN = STANDARD
