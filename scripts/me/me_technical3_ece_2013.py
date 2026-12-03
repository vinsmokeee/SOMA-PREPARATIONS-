"""ME Technical Paper III (Subject Specialisation Paper), Electronics and Communication Engineering, BCSE 2013 - real paper (PDF
sent by the founder), held on 14 October 2013. Standard pattern, same as the 2025 paper (the latest), so it is ADDED to the
pattern.
Layout: the 2013 paper has the latest layout (30 MCQs, 4 short answers of 5 marks, Case 1 or Case 2 of 50 marks) but gives no
marks for parts. Re-laid: short answers 1 and 2 get a lead-in line and parts a)/b) split 2 + 3 marks by Claude (1: define
microwaves / applications; 2: resonance frequency / frequencies of maximum VL and VC). Each case is printed as ONE 50-mark
question with no sub-questions; to give a usable marking guide each is split into three questions along the asks printed in
the case (marks by Claude): Case 1 (television station proposal) 1. studio 20, 2. transmission 15, 3. radio spectrum 15;
Case 2 (sampling) 1. sampling and the sampling theorem 15, 2. spectrum view of sampling with an example 20,
3. reconstruction 15. Totals stay 50. Case 2 has no scenario text in the paper (only the question): a two-line heading was
added. Case 1's last sentence 'If you are hired ... how would you do?' is set as a statement and the asks moved to the questions.
The automatic parse lost the options of MCQs 17 and 27 (pictures) and garbled MCQ 11 (powers of ten): all MCQs were read from
the PDF and retyped (MCQ 11 options 0.8 × 10⁸ ... 3 × 10⁸ m/s; '50W' read as 50 Ω).
Figures cropped from the paper: MCQ 3 and MCQ 5 (same network: E = 1.5 V, R1 = 50 Ω in series, R2 = 50 Ω in parallel with
R4 = 100 Ω + R3 = 50 Ω) tech3-ece-2013-resistors.png and tech3-ece-2013-r3.png; MCQ 13 (five two-input NAND gates: PQ, QR, RP,
then NAND, an inverter-connected NAND and a final NAND) tech3-ece-2013-gates.png; MCQ 17 (options a-d are four Nyquist
sketches: vertical line from σ = 5; horizontal line at j5; semicircle in the fourth quadrant ending at 1/5; loop ending at 1/5)
tech3-ece-2013-nyquist.png. Labels read clearly.
Replaced by new MCQs (marked new): 1 (npn preferred in ICs: the commonly keyed answer 'to reduce diffusion constant' is
physically wrong - electrons have the HIGHER mobility and diffusion constant - and no option states the real reason), 23 (data
conversion system interfaces a computer to an analog output device AND an analog input device - two answers, as in 2015).
Repeats (already live for ECE, not loaded again; to be recorded as 2013 appearances): MCQ 2 (transmission medium for high
capacity and minimal interference), MCQ 4 (range of frequencies around a resonant frequency = bandwidth), MCQ 20 (diode operated
in reverse bias), MCQ 25 (atomic number), MCQ 27 (battery symbol - the same four symbols as the 2019 figure), short answer 3
(advantages and disadvantages of negative feedback in an amplifier - live as part a) of a short answer), short answer 4 (What
is meant by TDMA, how does it work). Part I therefore has 25 MCQs and Part II 2 short answers - not padded.
Similar but kept: short answer 1 (define microwaves, applications) - live MCQs only ask where microwaves sit in the spectrum;
MCQ 12 (information rate) and Case 2 (sampling) - a live MCQ asks only the Nyquist rate for a 4 kHz signal.
Case 1 is an open design question: the model answers describe one sound proposal (HD studio chain, fibre/microwave STL,
DVB-T2 terrestrial transmitters plus satellite/IPTV distribution, UHF channel plan). Spectrum figures (UHF band 470-694/698 MHz,
7 or 8 MHz channels, C/Ku-band satellite uplink) are typical international values: the actual Bhutan channel plan and licence
conditions must come from the national regulator - FLAGGED for an expert. Short answer 2 assumes a series RLC circuit.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1"
GROUP_TAG = "ece2013"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "electronics-communication-engineering"
ADDS_TO_PAPER = True  # 2025 is the latest ECE paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2013 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Electronics and Communication Engineering"
IMG = "/papers/me/tech3-ece-2013-"

MCQ = r"""[
{"n": 3, "stem": "What is the total resistance of the circuit shown?", "opts": ["85.7 Ω", "78.5 Ω", "80.7 Ω", "87.5 Ω"]},
{"n": 5, "stem": "What is the current through R3 in the circuit shown?", "opts": ["4 A", "0.04 A", "0.004 A", "0.0004 A"]},
{"n": 6, "stem": "What are the steps followed to achieve Pulse Code Modulation?", "opts": ["Sampling, quantizing, modulation", "Detecting, sampling, quantizing", "Sampling, quantizing, coding", "Coding, modulating, packetizing"]},
{"n": 7, "stem": "In Quadrature Amplitude Modulation (QAM), the carrier is modulated by:", "opts": ["Amplitude", "Phase", "Both amplitude and phase", "None of the above"]},
{"n": 8, "stem": "The device in a vacuum tube that allows a smaller signal to control a larger one is a:", "opts": ["Filament", "Plate", "Grid", "Triode"]},
{"n": 9, "stem": "The number of codes that an eight-element ternary code can represent is:", "opts": ["256", "6561", "128", "2187"]},
{"n": 10, "stem": "The varactor diode is usually:", "opts": ["Forward biased", "Reverse biased", "Unbiased", "None of the above"]},
{"n": 11, "stem": "A transmission line of characteristic impedance 50 Ω is terminated by a 50 Ω load. When excited by a sinusoidal voltage source at 10 GHz, the phase difference between two points spaced 2 mm apart on the line is found to be π/4 radians. The phase velocity of the wave along the line is:", "opts": ["0.8 × 10⁸ m/s", "1.2 × 10⁸ m/s", "1.6 × 10⁸ m/s", "3 × 10⁸ m/s"]},
{"n": 12, "stem": "An analog signal is band-limited to 4 kHz, sampled at the Nyquist rate and the samples are quantized into 4 levels. The quantized levels are assumed to be independent and equally probable. If we transmit two quantized samples per second, the information rate is ________ bits/second.", "opts": ["1", "2", "3", "4"]},
{"n": 13, "stem": "The output Y in the circuit shown is always '1' when", "opts": ["Two or more of the inputs P, Q, R are '0'", "Two or more of the inputs P, Q, R are '1'", "Any odd number of the inputs P, Q, R is '0'", "Any odd number of the inputs P, Q, R is '1'"]},
{"n": 14, "stem": "A transistor in common emitter mode has:", "opts": ["High input resistance and low output resistance", "Medium input resistance and high output resistance", "Very low input resistance and a low output resistance", "High input resistance and a high output resistance"]},
{"n": 15, "stem": "Drift current in semiconductors depends upon", "opts": ["Only the electric field", "Only the carrier concentration gradient", "Both the electric field and the carrier concentration", "Both the electric field and the carrier concentration gradient"]},
{"n": 16, "stem": "A Zener diode, when used in voltage stabilization circuits, is biased in the:", "opts": ["Reverse bias region below the breakdown voltage", "Reverse breakdown region", "Forward bias region", "Forward bias constant current mode"]},
{"n": 17, "stem": "For the transfer function G(jω) = 5 + jω, the corresponding Nyquist plot for positive frequency has the form (plots a to d are shown in the figure):", "opts": ["Plot a in the figure", "Plot b in the figure", "Plot c in the figure", "Plot d in the figure"]},
{"n": 18, "stem": "An intrinsic semiconductor at absolute zero temperature", "opts": ["Behaves like a metallic conductor", "Behaves like an insulator", "Has a large number of holes", "Has a large number of electrons"]},
{"n": 19, "stem": "If a/b = 0.25, what is the negative value of the reciprocal of the fraction a/b?", "opts": ["−4", "−5", "−6", "−11"]},
{"n": 21, "stem": "Which of the following characterizes an analog quantity?", "opts": ["Discrete levels represent changes in a quantity", "Its values follow a logarithmic response curve", "It can be described with a finite number of steps", "It has a continuous set of values over a given range"]},
{"n": 22, "stem": "Which type of signal is represented by discrete values?", "opts": ["Noisy signal", "Non-linear", "Analog", "Digital"]},
{"n": 24, "stem": "The output of a two-input NAND gate will be low if the two inputs are", "opts": ["0 0", "0 1", "1 0", "1 1"]},
{"n": 26, "stem": "What is the binary equivalent of the decimal number 368?", "opts": ["101110000", "110110000", "111010000", "111100000"]},
{"n": 28, "stem": "The breakdown mechanism in a lightly doped p-n junction under reverse biased condition is called:", "opts": ["Avalanche breakdown", "Zener breakdown", "Breakdown by tunnelling", "High voltage breakdown"]},
{"n": 29, "stem": "Removing the bypass capacitor across the emitter-leg resistor in a CE amplifier causes:", "opts": ["Increase in current gain", "Decrease in current gain", "Increase in voltage gain", "Decrease in voltage gain"]},
{"n": 30, "stem": "When a step input is given to an op-amp integrator, the output will be", "opts": ["A ramp", "A sinusoidal wave", "A rectangular wave", "A triangular wave with dc bias"]}
]"""

KEY = {
    3: ("d", "R4 + R3 = 150 Ω in parallel with R2 = 50 Ω gives 37.5 Ω; plus R1 = 50 Ω: 87.5 Ω."),
    5: ("c", "I = 1.5/87.5 = 17.1 mA; the R4-R3 branch takes 50/(50 + 150) of it = 4.3 mA ≈ 0.004 A."),
    6: ("c", "PCM = sampling, quantizing and coding (encoding into binary)."),
    7: ("c", "QAM varies both the amplitude and the phase of the carrier (two quadrature carriers)."),
    8: ("c", "The control grid lets a small grid voltage control the larger plate current."),
    9: ("b", "Each element has 3 states: 3⁸ = 6561 codes."),
    10: ("b", "A varactor is reverse biased; its junction capacitance varies with the reverse voltage."),
    11: ("c", "βd = π/4 over 2 mm → λ = 16 mm; v = fλ = 10 × 10⁹ × 0.016 = 1.6 × 10⁸ m/s."),
    12: ("d", "4 equally likely levels carry log₂4 = 2 bits per sample; 2 samples/s → 4 bits/s."),
    13: ("b", "Y = PQ + QR + RP (majority function): Y = 1 when two or more inputs are 1."),
    14: ("b", "CE: medium (about 1 kΩ) input resistance and high (tens of kΩ) output resistance."),
    15: ("c", "Drift current density J = q(nμn + pμp)E depends on the electric field and the carrier concentration (diffusion depends on the gradient)."),
    16: ("b", "A Zener diode regulates in its reverse breakdown region."),
    17: ("a", "Real part fixed at 5 and imaginary part ω from 0 to ∞: a vertical line starting at σ = 5 going upwards."),
    18: ("b", "At 0 K there are no free carriers, so an intrinsic semiconductor behaves like an insulator."),
    19: ("a", "Reciprocal of 0.25 is 4; its negative is −4."),
    21: ("d", "An analog quantity has a continuous set of values over a range."),
    22: ("d", "Digital signals take discrete values."),
    24: ("d", "A NAND output is low only when all inputs are 1."),
    26: ("a", "368 = 256 + 64 + 32 + 16 = 101110000₂."),
    28: ("a", "Light doping gives a wide depletion layer, so breakdown is by avalanche multiplication."),
    29: ("d", "Without the bypass capacitor RE gives ac negative feedback, so the voltage gain falls (to about RC/RE)."),
    30: ("a", "The integral of a step is a ramp."),
}
FIX = {3: {"image": IMG + "resistors.png"}, 5: {"image": IMG + "r3.png"}, 13: {"image": IMG + "gates.png"}, 17: {"image": IMG + "nyquist.png"}}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "npn transistors are generally preferred to pnp transistors in integrated and high-speed circuits mainly because", ["electrons have higher mobility than holes", "holes have higher mobility than electrons", "npn transistors do not need a base region", "pnp transistors cannot be made in silicon"], "a",
            "In an npn transistor the minority carriers crossing the base are electrons, whose mobility (and diffusion constant) is about 2-3 times that of holes, giving higher gain and speed."),
    new_mcq(2, T, "A computer must produce a smoothly varying voltage to drive a loudspeaker. The data converter needed between the computer and the loudspeaker amplifier is a(n)", ["digital-to-analog converter (DAC)", "analog-to-digital converter (ADC)", "multiplexer", "decoder"], "a",
            "A DAC converts the computer's digital codes into an analog voltage for an analog output device."),
    saq(1, T, "Answer both parts about microwaves.\na) Define microwaves. (2 marks)\nb) List some applications of microwaves. (3 marks)",
        [("a) Electromagnetic waves of about 300 MHz to 300 GHz (wavelength about 1 m to 1 mm)", 1), ("a) Between radio waves and infrared; travel in straight lines (line of sight), short wavelength allows small high-gain antennas and wide bandwidth", 1),
         ("b) Any three or more, e.g. terrestrial microwave links/backhaul, satellite communication, mobile phones/Wi-Fi/Bluetooth, radar (weather, air traffic, speed), microwave ovens/industrial heating, GPS, medical diathermy, radio astronomy/remote sensing", 3)],
        """a) Microwaves are electromagnetic waves with frequencies from about 300 MHz to 300 GHz, i.e. wavelengths from about 1 m down to 1 mm, lying between radio waves and infrared in the spectrum. They travel essentially in straight lines (line of sight), can be focused by small high-gain antennas and offer large bandwidths.
b) Applications: point-to-point microwave links and mobile network backhaul; satellite communication and broadcasting (C, Ku, Ka bands); mobile phones, Wi-Fi and Bluetooth; radar for air traffic control, weather and speed measurement; GPS navigation; microwave ovens and industrial heating and drying; medical uses such as diathermy and tumour ablation; radio astronomy and remote sensing."""),
    saq(2, T, "A series RLC circuit has R = 25 Ω, L = 0.04 H and C = 0.01 μF.\na) Calculate the resonance frequency. (2 marks)\nb) If a 1 V source of the same frequency as the resonance frequency is applied to the circuit, calculate the frequencies at which the voltages across L and C are maximum. (3 marks)",
        [("a) f₀ = 1/(2π√(LC)) = 1/(2π√(4 × 10⁻¹⁰)) ≈ 7958 Hz", 2), ("b) Q = (1/R)√(L/C) = 80; at f₀, VL = VC = QV = 80 V", 1),
         ("b) VC maximum at f_C = f₀√(1 − 1/(2Q²)) ≈ 7957.4 Hz; VL maximum at f_L = f₀/√(1 − 1/(2Q²)) ≈ 7958.0 Hz (slightly below and above f₀)", 2)],
        """a) f₀ = 1/(2π√(LC)) = 1/(2π√(0.04 × 0.01 × 10⁻⁶)) = 1/(2π × 2 × 10⁻⁵) ≈ 7957.7 Hz (about 7.96 kHz).
b) Quality factor Q = (1/R)√(L/C) = (1/25)√(0.04/10⁻⁸) = 2000/25 = 80, so at resonance VL = VC = QV = 80 V for a 1 V source.
For a series RLC circuit fed with a constant-amplitude source, the capacitor voltage peaks slightly below f₀ and the inductor voltage slightly above it:
f_C = f₀√(1 − 1/(2Q²)) = 7957.7 × √(1 − 1/12,800) ≈ 7957.4 Hz;
f_L = f₀/√(1 − 1/(2Q²)) ≈ 7958.0 Hz.
Because Q is high (80), both are within about 0.3 Hz of the resonance frequency."""),
]

C1 = """CASE 1
Television broadcasting has been a very effective medium for information dissemination and mode of communication. The Royal Government has recently announced its intention to introduce private television stations to offer a choice of service in visual media. You are hired to develop a comprehensive proposal to set up a television station. Your proposal should include the technical details of the studio, transmission and radio spectrum specifications."""

C2 = """CASE 2
Sampling is the first step in converting an analog signal into a digital one, and the sampling theorem sets how fast a signal must be sampled so that it can be recovered."""


def it(q, m, kp, mod): return (q, m, kp, mod)


Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. Outline your proposal for the television station and give the technical details of the studio.", 20,
       [("Proposal outline: aims/coverage, licensing with regulator, site, organisation, phased plan, budget", 4), ("Studio facilities: production studio with acoustic treatment, lighting grid, sets, chroma key", 4),
        ("Video chain: HD cameras with CCUs, vision mixer/switcher, graphics/CG, monitors, sync/genlock, recording/playout servers, newsroom/editing (NLE), MAM/archive", 6), ("Audio chain: microphones, audio mixer, monitoring, intercom/talkback", 3),
        ("Master control room, power supply (UPS, generator), earthing, standards (HD 1080i/50, SDI/IP), staffing and maintenance", 3)],
       """Proposal outline: purpose and target audience; coverage (Thimphu first, then nationwide); licence and frequency application to the regulator; site with power and fibre access; organisation (technical, news and programme staff); phased implementation, budget and revenue (advertising, subscriptions).
Studio: one main production studio (about 10 × 12 m) with acoustic treatment and air-conditioning, a lighting grid with LED soft lights and key/fill/back lights, interchangeable sets and a chroma-key wall; a smaller news/interview studio.
Video chain: three or more HD cameras (1080i/50, matching the 50 Hz power) with camera control units, teleprompters and tripods/pedestals; a production control room with a vision mixer (switcher), character generator/graphics, multiviewer monitors, a sync pulse generator (genlock) and routing matrix (SDI or IP, SMPTE ST 2110); video servers for recording and automated playout; non-linear editing suites, ingest and a media asset management/archive system.
Audio chain: lapel and boom microphones, an audio mixing console, monitoring speakers and headphones, and intercom/talkback between studio and control room.
Master control room: playout automation, logo insertion, loudness and quality monitoring, encoding for the transmission feeds. Support: reliable power (UPS plus diesel generator), earthing and lightning protection, test equipment, trained engineers and a maintenance plan."""),
    it("2. Describe the transmission system you would propose to deliver the programmes to viewers.", 15,
       [("Studio-to-transmitter link: fibre or microwave STL to main transmitter site on a high point", 3), ("Digital terrestrial transmission (DVB-T2): encoder/multiplexer, modulator, transmitter, combiner, feeder, antenna; ERP and coverage planning", 5),
        ("Coverage of mountainous terrain: repeaters/gap fillers, single-frequency network; satellite (DTH) uplink for nationwide coverage", 4), ("Other distribution: cable operators, IPTV/OTT streaming; redundancy and monitoring", 3)],
       """1. Encoding: the programme from master control is compressed (H.264/HEVC) and multiplexed with other services.
2. Studio-to-transmitter link: an optical-fibre link (with microwave backup) carries the multiplex to the main transmitter site on a high hill overlooking the main towns.
3. Terrestrial transmission: a digital terrestrial (DVB-T2) modulator and solid-state UHF transmitter with a channel filter/combiner, low-loss coaxial feeder and a directional or omni panel antenna on a mast. Coverage is planned with terrain software for the required effective radiated power and field strength.
4. Mountain coverage: Bhutan's valleys block line of sight, so transmitters/gap fillers in other valleys are fed by satellite, fibre or microwave, possibly as a single-frequency network.
5. Satellite: a C- or Ku-band uplink (or leased capacity) for nationwide direct-to-home and for feeding cable head-ends and remote transmitters.
6. Other platforms: feeds to cable TV operators and IPTV/OTT streaming over the internet and mobile networks.
7. Reliability: N+1 transmitters, standby power, remote monitoring and spare parts."""),
    it("3. Give the radio spectrum specifications your station would need.", 15,
       [("Frequency band: UHF bands IV/V (about 470-694/698 MHz) for DTT; channel bandwidth 7 or 8 MHz per the national channel plan", 4), ("Modulation/standard parameters: DVB-T2, OFDM, QPSK-256QAM, FEC code rate, guard interval; bit rate per multiplex; transmitter power/ERP, polarisation", 5),
        ("Links: STL microwave band (e.g. 7/13 GHz), satellite uplink C band (≈ 5.9-6.4 GHz) or Ku band (≈ 14 GHz)", 3), ("Licensing and coordination: apply to national regulator, ITU/cross-border coordination, interference protection, emission masks", 3)],
       """Terrestrial broadcast: UHF bands IV/V - about 470-694 MHz (698 MHz in some plans) after the digital dividend - with 7 or 8 MHz channels as set in the national frequency plan; one channel carries a DVB-T2 multiplex of several HD/SD programmes.
Transmission parameters: OFDM (e.g. 32k mode), modulation from QPSK to 256-QAM, a suitable FEC code rate and guard interval (trading capacity against robustness), giving about 25-40 Mbit/s per multiplex; transmitter power and ERP (e.g. 1-5 kW ERP for the main site), horizontal or vertical polarisation and the antenna pattern.
Links: a microwave STL band (for example 7 or 13 GHz) with its bandwidth; satellite uplink in C band (about 5.9-6.4 GHz up / 3.7-4.2 GHz down) or Ku band (about 14 GHz up / 11-12 GHz down).
Licensing: frequency assignments and a broadcasting licence from the national regulator, coordination with neighbouring countries through the ITU, protection from interference and compliance with the emission masks and power limits in the licence."""),
])

Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. What is sampling? Describe the sampling theorem.", 15,
       [("Sampling: taking values of a continuous-time signal at discrete, usually regular, instants Ts (fs = 1/Ts) - first step of A/D conversion/PCM", 5), ("Theorem: a band-limited signal with highest frequency fm is completely described by and can be recovered from samples taken at fs ≥ 2fm (Nyquist rate 2fm, Nyquist interval 1/(2fm))", 6),
        ("Conditions/consequences: band-limiting (anti-aliasing filter), aliasing if fs < 2fm, practical fs > 2fm (e.g. speech 8 kHz, CD 44.1 kHz)", 4)],
       """Sampling is the process of converting a continuous-time signal x(t) into a sequence of values x(nTs) taken at discrete instants, normally equally spaced at the sampling interval Ts (sampling frequency fs = 1/Ts). It is the first step of analog-to-digital conversion and PCM, followed by quantization and coding.
Sampling theorem (Nyquist-Shannon): a signal band-limited to a highest frequency fm (no components above fm) is completely represented by, and can be exactly recovered from, its samples if they are taken at a rate fs ≥ 2fm. The minimum rate 2fm is the Nyquist rate and 1/(2fm) the Nyquist interval.
If fs < 2fm, high-frequency components fold back into lower frequencies (aliasing) and the signal cannot be recovered. In practice the signal is first passed through an anti-aliasing low-pass filter and sampled somewhat above the Nyquist rate, e.g. telephone speech limited to 3.4 kHz sampled at 8 kHz, and audio up to 20 kHz sampled at 44.1 kHz."""),
    it("2. With an example, explain the spectrum (frequency-domain) view of sampling.", 20,
       [("Ideal sampling = multiplication by impulse train; spectrum Xs(f) = fs Σ X(f − kfs)", 6), ("Spectrum: replicas of X(f) centred at 0, ±fs, ±2fs, ...", 4),
        ("Example with numbers, e.g. fm = 4 kHz: fs = 10 kHz gives separated copies (guard band 2 kHz); fs = 8 kHz copies just touch; fs = 6 kHz copies overlap → aliasing (5 kHz appears as 1 kHz)", 6), ("Sketches of the three cases", 4)],
       """Ideal sampling multiplies x(t) by an impulse train with period Ts: xs(t) = x(t) Σ δ(t − nTs). Multiplication in time is convolution in frequency, and the spectrum of the impulse train is another impulse train at multiples of fs, so
Xs(f) = fs Σ X(f − kfs), k = ..., −1, 0, 1, ...
The spectrum of the sampled signal is therefore the original spectrum X(f) repeated (with scale fs) around 0, ±fs, ±2fs, ...
Example: a speech signal band-limited to fm = 4 kHz.
- fs = 10 kHz (> 2fm): copies occupy −4 to 4 kHz, 6-14 kHz, 16-24 kHz ...; they are separated by a 2 kHz guard band, so a low-pass filter can pick out the original.
- fs = 8 kHz (= 2fm, Nyquist rate): the copies just touch at 4 kHz; recovery needs an ideal filter.
- fs = 6 kHz (< 2fm): the copy centred at 6 kHz spans 2-10 kHz and overlaps the original (0-4 kHz): aliasing - e.g. a 5 kHz tone appears at 6 − 5 = 1 kHz and cannot be separated.
(Sketches: the triangular baseband spectrum and its repeated copies for each of the three cases.)"""),
    it("3. Explain, with an example, how the original signal is reconstructed from its samples.", 15,
       [("Reconstruction by an ideal low-pass filter with cut-off between fm and fs − fm (gain Ts) - keeps only the baseband copy", 5), ("Time domain: sinc interpolation x(t) = Σ x(nTs) sinc[(t − nTs)/Ts]", 4),
        ("Practical: DAC with zero-order hold (staircase, sinc droop) followed by a smoothing/reconstruction filter; oversampling eases the filter; example numbers", 6)],
       """Reconstruction passes the sampled signal through a low-pass (reconstruction) filter that keeps only the baseband copy of the spectrum and rejects the copies around ±fs, ±2fs, .... The ideal filter has gain Ts and a cut-off between fm and fs − fm.
In the time domain this is sinc interpolation: x(t) = Σ x(nTs) sinc[(t − nTs)/Ts]; each sample is replaced by a sinc pulse and their sum gives back exactly the original band-limited signal when fs ≥ 2fm.
In practice a DAC with a zero-order hold produces a staircase waveform (its spectrum has sinc-shaped droop and residual images), which is smoothed by an analog low-pass reconstruction filter, sometimes with equalisation for the droop.
Example: a 4 kHz-limited signal sampled at 10 kHz has its first image starting at 6 kHz, so a practical low-pass filter passing 0-4 kHz and attenuating above 6 kHz recovers it; sampling at a higher rate (oversampling) widens the guard band and makes the filter simpler. If the signal had been sampled below 8 kHz, no filter could remove the aliased components."""),
])

PATTERN = STANDARD
