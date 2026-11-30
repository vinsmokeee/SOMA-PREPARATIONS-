"""ME Technical Paper III (Subject Specialisation Paper), Electronics and Communication Engineering, BCSE 2021 - real paper (PDF
sent by the founder). Standard pattern, same as the 2025 paper (the latest), so it is ADDED to the paper's pattern.
Figures cropped from the paper: MCQ 5 (truth table), MCQ 24 (feedback block diagram), short answer 2 a) (two diode circuits).
Fixed: MCQ 5 options printed A¯/B¯ (retyped A̅, B̅); MCQ 17 's- plane'; MCQ 22 'Wage Guide' (waveguide).
Replaced by new MCQs (marked new): 7 (path loss and free-space loss: more than one option defensible), 12 (diode gate: a
positive-logic AND gate is also a negative-logic OR gate, so two options are right; figure also unclear), 16 (TDM vs FDM:
no single defensible 'superior because'), 20 ('main advantage of microwave': directivity and S/N both defensible),
21 (wording of the wireless-station term unclear; more than one option defensible).
Re-laid to the 2025 layout: Case I (5 questions with 15 small sub-questions) is grouped into 7 parts, each printed
sub-question keeping its printed marks (in square brackets); Case II (one 50-mark task in the paper) is set out as the
three parts it asks for (15/20/15 split by Claude). Each case totals 50. No repeats of live questions were found.
'Lingshi Airport' is as printed in the paper (a scenario).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2021, batch 1"
GROUP_TAG = "ece2021"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "electronics-communication-engineering"
ADDS_TO_PAPER = True  # 2025 is the latest ECE paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2021 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Electronics and Communication Engineering"
IMG = "/papers/me/tech3-ece-2021-"

MCQ = r"""[
{
"n": 1,
"stem": "MATLAB stands for:",
"opts": [
"Matrix library",
"Matrix laboratory",
"Matric library",
"Math library"
]
},
{
"n": 2,
"stem": "The process of adding impurity to an intrinsic semiconductor is known as",
"opts": [
"Doping",
"Recombination",
"Ionization",
"Annihilation"
]
},
{
"n": 3,
"stem": "Which of the following is not a Quality of Service (QoS) parameter?",
"opts": [
"Delay",
"Checksum",
"Throughput",
"Reliability"
]
},
{
"n": 4,
"stem": "A permanent joint formed between two different optical fibers in the field is known as",
"opts": [
"Fiber Connector",
"Fiber Splice",
"Fiber Attenuator",
"Fiber Dispersion"
]
},
{
"n": 5,
"stem": "For the truth table in the given figure, Y=",
"opts": [
"A+B+C",
"A ¯ +BC",
"A ¯",
"B ¯"
]
},
{
"n": 6,
"stem": "Which of the following is done to convert a continuous time signal into discrete time signal?",
"opts": [
"Modulating",
"Sampling",
"Differentiating",
"Integrating"
]
},
{
"n": 7,
"stem": "The received power is attenuated by a factor called",
"opts": [
"Path loss",
"Free space loss",
"Path & free space loss",
"None of the above"
]
},
{
"n": 8,
"stem": "A rectangular pulse of width 2, amplitude 3 and centred around -1 can be expressed as",
"opts": [
"3u(t+2) - u(t)",
"3u(t+2) -3u(t)",
"3u(t-2) - 3u(t)",
"3u(t-2) - u(t)"
]
},
{
"n": 9,
"stem": "Which of the following standards committee specifies Bluetooth and other Personal Area Networks (PAN)?",
"opts": [
"IEEE 802.11b",
"IEEE 802.11g",
"IEEE 802.15",
"IEEE 802.16"
]
},
{
"n": 10,
"stem": "How is BJT used as a faster switch?",
"opts": [
"By operating it in the saturation and cut-off region",
"By Operating it in the active and cut-off region",
"By using it in strong saturation",
"By decreasing its ON resistance"
]
},
{
"n": 11,
"stem": "OP-amp can amplify",
"opts": [
"AC signal only",
"DC signal only",
"Both AC and DC signals",
"Neither AC nor DC signals"
]
},
{
"n": 12,
"stem": "The circuit in the given figure is a ________________.",
"opts": [
"positive logic OR gate",
"negative logic OR gate",
"positive logic AND gate",
"None of the above"
]
},
{
"n": 13,
"stem": "If a radio receiver amplifies all the signal frequencies equally well, it is said to have high",
"opts": [
"Sensitivity",
"Selectivity",
"Distortion",
"Fidelity"
]
},
{
"n": 14,
"stem": "A counter type A/D converter contains a 4 bit binary ladder and a counter driven by a 2 MHz clock. Then conversion time is",
"opts": [
"8 µ sec",
"10 µ sec",
"2 µ sec",
"5 µ sec"
]
},
{
"n": 15,
"stem": "The Earth area covered by a satellite radio beam is known as",
"opts": [
"Beam width",
"Band width",
"Footprint",
"Zone"
]
},
{
"n": 16,
"stem": "Time division multiplexing is superior to Frequency division multiplexing because",
"opts": [
"interchannel cross talk is avoided.",
"circuitary required is digital.",
"noise is absent.",
"bandwidth requirement is reduced."
]
},
{
"n": 17,
"stem": "A system represented by its transfer function has some poles lying on the imaginary axis of the s- plane. The system is",
"opts": [
"Absolutely stable",
"Conditionally stable",
"Marginally stable",
"Unstable"
]
},
{
"n": 18,
"stem": "When switch is closed, it has a total resistance of____________________.",
"opts": [
"Infinity",
"zero",
"1000 Ohms at room temperature",
"None of the above"
]
},
{
"n": 19,
"stem": "The Nyquist Frequency of the signal x(t)= 3cos 50πt + 10 sin 300πt- cos 100πt is",
"opts": [
"50 Hz",
"100 Hz",
"200 Hz",
"300 Hz"
]
},
{
"n": 20,
"stem": "Which of the following is the main advantage of microwave?",
"opts": [
"Highly directive",
"Moves at the speed of light",
"Greater S/N ratio",
"High penetration power"
]
},
{
"n": 21,
"stem": "Term that is used for stationary or mobile wireless station and also have optional central base station is called",
"opts": [
"Point to point",
"Multi point",
"Access Point",
"Network Point"
]
},
{
"n": 22,
"stem": "In microwave circuit, Wage Guide section will act as a",
"opts": [
"Low Pass Filter",
"Band Pass Filter",
"High Pass Filter",
"Band Reject Filter"
]
},
{
"n": 23,
"stem": "Which of the following equation relates transmit power, antenna gains, distance and wavelength to received power?",
"opts": [
"Shannon transmission equation",
"Friis Transmission Equation",
"Faraday’s radiation Equation",
"Polarization Equation"
]
},
{
"n": 24,
"stem": "Find out the Transfer function for the closed loop control system given below:",
"opts": [
"G(s)/(1+G(s)*H(s))",
"G(s)/(1-G(s)*H(s))",
"G(s)+H(s)",
"G(s)-H(s)"
]
},
{
"n": 25,
"stem": "OP-amp have become very popular in industry mainly because",
"opts": [
"they are dirt cheap.",
"their external characteristics can be changed to suit any application.",
"of their extremely small size.",
"they are available in different packages."
]
},
{
"n": 26,
"stem": "Television transmission is an example of which type of transmission?",
"opts": [
"Simplex",
"Duplex",
"Half duplex",
"Half simplex"
]
},
{
"n": 27,
"stem": "What does ALU which carries arithmetic and logic operations process?",
"opts": [
"Binary coded decimal numbers",
"Hexadecimal numbers",
"Octal numbers",
"Binary numbers"
]
},
{
"n": 28,
"stem": "The current of an electric circuit is analogous to ____________ parameter of a magnetic circuit.",
"opts": [
"Flux density",
"Flux",
"Reluctivity",
"Mmf"
]
},
{
"n": 29,
"stem": "What type of diode is capable of both amplification and oscillation?",
"opts": [
"Junction diode",
"Tunnel diode",
"Point contact diode",
"Zener diode"
]
},
{
"n": 30,
"stem": "Routers work at the ________________ layer of the OSI model to connect networks of the same or different topologies.",
"opts": [
"transport",
"network",
"datalink",
"session"
]
}
]
"""

KEY = {
    1: ("b", "MATLAB = MATrix LABoratory."), 2: ("a", "Adding impurities to an intrinsic semiconductor is doping."),
    3: ("b", "A checksum is an error-detection field, not a QoS parameter (delay, throughput, reliability are)."),
    4: ("b", "A splice is a permanent joint between two fibres; a connector is demountable."),
    5: ("d", "Y = 1 exactly when B = 0, whatever A and C are: Y = B̅."), 6: ("b", "Sampling converts a continuous-time signal into a discrete-time one."),
    8: ("b", "The pulse runs from t = −2 to t = 0: 3u(t + 2) − 3u(t)."), 9: ("c", "IEEE 802.15 covers wireless personal area networks such as Bluetooth."),
    10: ("b", "Avoiding saturation removes the storage-time delay, so switching between active and cut-off is faster."),
    11: ("c", "An op-amp is direct-coupled, so it amplifies both DC and AC."), 13: ("d", "Fidelity is the ability to reproduce all modulating frequencies equally."),
    14: ("a", "Maximum conversion time = 2⁴ clock periods = 16 × 0.5 µs = 8 µs."), 15: ("c", "The area on Earth covered by a satellite beam is its footprint."),
    17: ("c", "Simple poles on the jω axis (none in the right half-plane) give sustained oscillation: marginally stable."),
    18: ("b", "An ideal closed switch has zero resistance."),
    19: ("d", "Highest frequency = 300π/2π = 150 Hz, so the Nyquist rate = 2 × 150 = 300 Hz."),
    22: ("c", "A waveguide passes only frequencies above its cut-off frequency: a high-pass filter."),
    23: ("b", "The Friis transmission equation gives Pr = Pt Gt Gr (λ/4πd)²."), 24: ("a", "Negative feedback: C/R = G/(1 + GH)."),
    25: ("b", "External components set an op-amp's gain and response for almost any application."),
    26: ("a", "TV broadcasting is one-way: simplex."), 27: ("d", "An ALU processes binary numbers."),
    28: ("b", "Current (electric) ↔ flux (magnetic); emf ↔ mmf; resistance ↔ reluctance."),
    29: ("b", "A tunnel diode's negative-resistance region lets it amplify and oscillate."), 30: ("b", "Routers work at the network layer (layer 3)."),
}
FIX = {
    5: {"stem": "For the truth table in the given figure, Y =", "opts": ["A + B + C", "A̅ + BC", "A̅", "B̅"], "image": IMG + "truth-table.png"},
    17: {"stem": "A system represented by its transfer function has some poles lying on the imaginary axis of the s-plane. The system is"},
    22: {"stem": "In a microwave circuit, a waveguide section will act as a"},
    24: {"image": IMG + "feedback.png"},
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "Free-space path loss between two antennas, at a fixed frequency, increases by about how much when the distance between them is doubled?",
            ["3 dB", "6 dB", "9 dB", "12 dB"], "b", "Free-space loss ∝ d², so doubling d adds 20 log 2 ≈ 6 dB."),
    new_mcq(2, T, "In a diode AND gate using positive logic, the output is HIGH only when",
            ["any one input is HIGH", "all inputs are HIGH", "all inputs are LOW", "any one input is LOW"], "b", "AND: output HIGH only when every input is HIGH."),
    new_mcq(3, T, "In time-division multiplexing (TDM), several signals share one channel by",
            ["using separate frequency bands", "taking turns in separate time slots", "using different spreading codes", "using different wavelengths of light"], "b",
            "TDM gives each signal its own time slot; FDM gives each a frequency band."),
    new_mcq(4, T, "Which microwave tube is used as the high-power oscillator in microwave ovens and many radars?",
            ["Magnetron", "Varactor diode", "Circulator", "Isolator"], "a", "The cavity magnetron is a high-power microwave oscillator."),
    new_mcq(5, T, "In an IEEE 802.11 (Wi-Fi) infrastructure network, wireless stations communicate with each other and the wired network through a central device called",
            ["an access point", "a repeater hub", "a modem", "a terminator"], "a", "In infrastructure mode, stations associate with an access point."),
    saq(1, T, "What is CDMA and GSM? Explain the difference between CDMA and GSM. (5 marks)",
        [("CDMA: code division multiple access - all users share the same band at the same time, separated by unique spreading codes (spread spectrum)", 1.5),
         ("GSM: Global System for Mobile communications - 2G digital cellular standard using TDMA with FDMA (200 kHz carriers, 8 time slots), SIM card", 1.5),
         ("Differences: access method (codes vs time slots/frequencies), SIM vs handset-based (originally), frequency reuse 1 vs cluster, soft vs hard handover, capacity/ power control, global coverage/roaming", 2)],
        """CDMA (Code Division Multiple Access) is a spread-spectrum multiple-access technique in which all users transmit in the same frequency band at the same time; each user's data is multiplied by a unique pseudo-random code, and the receiver uses the same code to extract that user's signal (used in IS-95/cdmaOne, CDMA2000, and in WCDMA for 3G).
GSM (Global System for Mobile communications) is the 2G digital cellular standard developed in Europe; it uses FDMA with TDMA - 200 kHz carriers, each divided into 8 time slots - and stores the subscriber identity on a SIM card. It is the most widely used 2G system (Bhutan's mobile networks began with GSM).
Differences: (1) access: CDMA separates users by codes, GSM by frequency and time slots; (2) frequency reuse: CDMA can reuse the same frequency in every cell, GSM needs a reuse pattern; (3) handover: CDMA uses soft handover (connected to several cells), GSM hard handover; (4) CDMA needs tight power control and has 'soft' capacity, GSM has a fixed number of slots; (5) GSM uses removable SIM cards and has global roaming; early CDMA phones had the identity built into the handset; (6) CDMA has better resistance to interference and multipath and higher security from spreading codes."""),
    saq(2, T, "Answer the following:\na) Find V and I for the circuits in the figures. Assume that each conducting diode has a voltage drop of 0.7 V. (3 marks)\nb) State the difference between a diode and a transistor. (2 marks)",
        [("a) Left circuit: only the +3 V diode conducts (others reverse-biased); V = 3 − 0.7 = 2.3 V; I = 2.3 V/1 kΩ = 2.3 mA", 1.5),
         ("a) Right circuit: only the +1 V diode conducts; V = 1 + 0.7 = 1.7 V; I = (5 − 1.7)/1 kΩ = 3.3 mA", 1.5),
         ("b) Diode: two terminals, one p-n junction, conducts one way - rectifying/switching; transistor: three terminals, two junctions (or FET channel), controls a large current with a small one - amplifies/switches", 2)],
        """a) Left circuit (diodes with anodes at the inputs, common cathodes to 1 kΩ to ground - a diode OR arrangement): the diode with the highest input (+3 V) conducts and holds the output at 3 − 0.7 = 2.3 V; the +2 V and +1 V diodes are then reverse-biased. V = 2.3 V, I = 2.3 V/1 kΩ = 2.3 mA.
Right circuit (diodes with cathodes at the inputs, common anodes fed from +5 V through 1 kΩ - a diode AND arrangement): the diode with the lowest input (+1 V) conducts and holds the output at 1 + 0.7 = 1.7 V; the others are reverse-biased. V = 1.7 V, I = (5 − 1.7)/1 kΩ = 3.3 mA.
b) A diode is a two-terminal device with one p-n junction that conducts mainly in one direction; it is used for rectification, clipping, protection and switching, and cannot amplify. A transistor (BJT or FET) is a three-terminal device with two junctions (or a controlled channel); a small base current or gate voltage controls a much larger collector/drain current, so it can amplify signals and act as a controlled switch.""", image=IMG + "diodes.png"),
    saq(3, T, "Answer the following:\na) There is a perception that wireless and radio technologies consume more power. Is this perception true? Explain your answer and state under what conditions the power requirements vary. (3 marks)\nb) Define the following in regard to a communication system: data throughput; latency. (2 marks)",
        [("a) Not always true: power depends on the technology and use - short-range low-power radios (BLE, Zigbee) use very little; long-range/high-data links and base stations use more", 1),
         ("a) Conditions: distance/path loss and obstacles, transmit power and antenna gain, data rate, modulation and bandwidth, duty cycle/sleep modes, interference and retransmissions, number of users, receiver sensitivity; wired links also consume power", 2),
         ("b) Throughput: actual rate of successful data delivery over a link, bits per second (less than the raw data rate); latency: time delay for data to travel from source to destination, milliseconds", 2)],
        """a) The perception is only partly true. A radio transmitter must radiate enough power to overcome path loss, which grows quickly with distance (free-space loss ∝ d², more in cluttered terrain), so long-range or high-data-rate links and cellular base stations (with power amplifiers, cooling and baseband equipment) consume a lot of power. But many radio technologies are designed for very low power - Bluetooth Low Energy, Zigbee, LoRa and RFID devices run for years on small batteries - and wired networks also consume power in switches and repeaters. Power requirements vary with: link distance and obstacles (path loss, fading), required data rate and bandwidth, modulation scheme, transmit power control and antenna gain, receiver sensitivity, duty cycle (how often the radio transmits or sleeps), interference and retransmissions, the number of users served, and the efficiency of power amplifiers.
b) Data throughput is the actual rate at which data is successfully delivered over a link or network, in bits per second; it is lower than the nominal data rate because of overheads, errors, retransmissions and congestion. Latency is the time delay for a packet or signal to travel from the source to the destination (propagation, transmission, processing and queuing delays), usually measured in milliseconds."""),
    saq(4, T, "A compact disc (CD) records audio signals digitally by using PCM. Assume the audio signal bandwidth to be 15 kHz.\na) What is the Nyquist rate? (1 mark)\nb) If the Nyquist samples are quantised into L = 65,536 levels and then binary coded, determine the number of binary digits required to encode a sample. (1 mark)\nc) Determine the number of binary digits per second (bits/s) required to encode the audio signal. (1 mark)\nd) For practical reasons, signals are sampled at a rate well above the Nyquist rate. Practical CDs use 44,100 samples per second. If L = 65,536, determine the number of bits per second required to encode the signal, and the minimum bandwidth required to transmit the encoded signal. (2 marks)",
        [("a) Nyquist rate = 2 × 15 kHz = 30 kHz (30,000 samples/s)", 1), ("b) n = log₂ 65,536 = 16 bits", 1), ("c) 30,000 × 16 = 480,000 bit/s = 480 kbit/s", 1),
         ("d) 44,100 × 16 = 705,600 bit/s ≈ 705.6 kbit/s; minimum bandwidth = bit rate/2 = 352.8 kHz", 2)],
        """a) Nyquist rate = 2 × highest frequency = 2 × 15 kHz = 30 kHz, i.e. 30,000 samples per second.
b) L = 65,536 = 2¹⁶, so n = log₂ 65,536 = 16 binary digits per sample.
c) Bit rate = 30,000 samples/s × 16 bits = 480,000 bit/s = 480 kbit/s.
d) Bit rate = 44,100 × 16 = 705,600 bit/s ≈ 705.6 kbit/s. The minimum (Nyquist) transmission bandwidth for binary signalling is half the bit rate: B = 705,600/2 = 352.8 kHz."""),
]
C1 = """CASE I
VHF radio communication is the primary means of communication between pilots and Air Traffic Controllers (ATC) to exchange critical flight and weather information. For Lingshi Airport, the VHF radios are installed in the airport tower located in a valley surrounded by mountains. The radio range is found to be very poor, especially when communicating with pilots more than 15 km away. Experts have recommended that the Airport Authority extend the radio range beyond 15 km for the safety of aircraft. The radio range can be extended only by establishing remote radio stations located somewhere within a 15 km radius of the airport. Separate VHF radio equipment using the same frequency can be installed at the remote station, and the remote station can be connected to the airport tower through a microwave link.
You are working with the airport as a Radio Communication Engineer. With regard to this case, your manager has asked you to prepare a response to the following questions."""
C2 = """CASE II
Thimphu city is planning to introduce a 'City Bus Information System' to provide bus information such as routes and travel time to passengers. The automatic bus information display will help passengers see where their buses are on their way, on display screens at designated bus stations and on smartphones, in real time. This system can reduce the uncertainty associated with public transport trips and improve the overall level of city bus service in Thimphu.
You are hired to develop a comprehensive proposal to design the 'City Bus Information System'. Your proposal should include a block diagram of the system with a clear explanation of its working methodology, technical details of the proposed system, the proposed display information format, and the use of GPS data and Google Maps. You may include as many technical details as you can."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("ece2021", 1, T, C1, items=[
    it("1. (i) Why is the range of the VHF radios installed at the airport tower poor when an aircraft is flying outside the 15 km radius? [1 mark] (ii) Explain VHF and LoS. How are they related? List at least two differences between VHF and HF. [4 marks]", 5,
       [("(i) VHF travels by line of sight; the surrounding mountains block the direct path (terrain shadow/radio horizon), so beyond about 15 km the aircraft is out of sight of the tower antenna", 1),
        ("(ii) VHF = 30-300 MHz (aviation voice 118-137 MHz); LoS = direct-wave propagation between antennas that can 'see' each other; VHF propagates mainly by LoS, range limited by the radio horizon and terrain", 2),
        ("(ii) Two differences: HF 3-30 MHz vs VHF 30-300 MHz; HF sky wave via ionosphere - long range beyond horizon vs VHF LoS - short range; HF noisier with fading vs VHF clearer; HF larger antennas", 2)],
       """(i) VHF signals travel essentially in straight lines (line of sight) and are not reflected back by the ionosphere. The tower is in a valley surrounded by mountains, so for aircraft more than about 15 km away the ridges block the direct path (terrain shadowing) and the aircraft is beyond the tower antenna's radio horizon; only weak diffracted signals arrive, so the range is poor.
(ii) VHF (very high frequency) is the band 30-300 MHz; aeronautical voice communication uses 118-137 MHz. LoS (line of sight) propagation is the direct (space-wave) path between a transmitting and receiving antenna that can 'see' each other, without obstacles. They are related because VHF propagates mainly by line of sight: its range is limited by the radio horizon, d ≈ 4.12(√h₁ + √h₂) km (heights in metres), and by terrain.
Differences: (1) HF is 3-30 MHz; VHF is 30-300 MHz. (2) HF can travel long distances (hundreds to thousands of km) by sky-wave reflection from the ionosphere; VHF is limited to line of sight. (3) HF suffers more atmospheric noise, fading and variation with time of day; VHF gives clearer, more reliable short-range voice. (4) HF needs much larger antennas; VHF antennas are small."""),
    it("2. Microwave radio link technology is used for the point-to-point connection between the airport and the remote station to improve the radio communication range. (i) What is a microwave communication link? [1 mark] (ii) What are the major elements in a microwave communication link? Explain the working of a microwave communication link with the help of a diagram. [7 marks]", 8,
       [("(i) Point-to-point radio link using microwave frequencies (about 1-100 GHz) between highly directional antennas in line of sight, carrying voice/data", 1),
        ("(ii) Elements: terminal/baseband equipment (multiplexer, modem), transmitter (modulator, up-converter, power amplifier), feeder (waveguide/coax), parabolic antennas on towers, propagation path (and repeaters), receiver (LNA, down-converter, demodulator), power supply; IDU/ODU", 3),
        ("(ii) Working explained in order (baseband → modulation → RF → antenna → path → antenna → RF → demodulation → baseband), both directions (duplex)", 2),
        ("(ii) Labelled block diagram of both terminals", 2)],
       """(i) A microwave communication link is a point-to-point radio link that uses microwave frequencies (roughly 1-100 GHz) and highly directional antennas, mounted on towers or buildings in line of sight of each other, to carry voice, data or control signals between two sites without cables.
(ii) Major elements: (1) terminal/baseband equipment - the VHF radio control and voice interfaces, multiplexer and modem (indoor unit, IDU); (2) transmitter - modulator, IF stage, up-converter and power amplifier (often in an outdoor unit, ODU); (3) feeder - waveguide or coaxial cable (or ODU mounted directly on the antenna); (4) antennas - parabolic dishes giving high gain and narrow beams; (5) the propagation path, with repeaters if there is no direct line of sight; (6) receiver - low-noise amplifier, down-converter, IF amplifier and demodulator; (7) power supply with battery backup, towers, earthing and lightning protection.
Working (diagram: tower site [VHF control/voice → MUX → modem/modulator → up-converter → PA → antenna] ~~~ radio path ~~~ [antenna → LNA → down-converter → demodulator → DEMUX → VHF radio] at the remote site, and the same in the return direction): the controller's voice and the radio control signals (push-to-talk, frequency, status) are digitised and multiplexed, modulated onto an intermediate frequency, converted up to the microwave frequency, amplified and radiated by the dish towards the remote station. The remote dish collects the signal, which is amplified, converted down, demodulated and demultiplexed, and the voice keys the remote VHF transmitter on the same frequency. The pilot's reply received at the remote VHF receiver returns to the tower over the reverse direction of the link (full duplex)."""),
    it("3. (i) List at least six factors to consider while designing and constructing a microwave link. [3 marks] (ii) List four applications of microwave links. [2 marks] (iii) Why is a microwave link considered a line-of-sight technology? [2 marks]", 7,
       [("(i) Any six: clear LoS and first Fresnel zone clearance (about 60%), path profile and tower heights, path length and Earth curvature (k-factor), frequency band and licensing, link budget (Tx power, antenna gain, Rx sensitivity, fade margin), rain/atmospheric attenuation and multipath fading, interference, availability target and redundancy, site access, power, earthing and lightning protection, antenna alignment and mounting/wind loading", 3),
        ("(ii) Four: mobile network backhaul, ATC/remote radio links, TV/broadcast studio-transmitter links, SCADA/utility communications, internet to remote areas, military/emergency links, satellite communication, radar", 2),
        ("(iii) Very short wavelength: travels in straight lines, not reflected by the ionosphere or bent round the Earth/mountains, blocked by obstacles; narrow beams need antennas to see each other with Fresnel clearance", 2)],
       """(i) Factors: (1) clear line of sight with at least about 60% clearance of the first Fresnel zone over the terrain profile; (2) path length, Earth curvature and atmospheric refraction (k-factor), which set antenna/tower heights; (3) choice of frequency band and licence from the regulator (BICMA); (4) link budget - transmit power, antenna gains, feeder losses, free-space loss, receiver sensitivity and an adequate fade margin; (5) rain attenuation (above about 10 GHz), atmospheric absorption and multipath fading; (6) interference with other links; (7) required availability (e.g. 99.99%) and redundancy (1+1 equipment, space or frequency diversity); (8) site access, reliable power with battery backup, earthing and lightning protection in mountain sites; (9) tower strength, wind and snow loading and accurate antenna alignment.
(ii) Applications: backhaul for mobile base stations; remote radio stations for ATC and police/emergency services; studio-to-transmitter links for TV and radio broadcasting; SCADA and communication for power utilities; internet connectivity to remote villages; military links; satellite and radar systems.
(iii) Microwaves have very short wavelengths, so they behave like light: they travel in straight lines, are not reflected back by the ionosphere and do not bend round the Earth's curvature or around mountains and buildings, which block them. Highly directional antennas produce narrow beams, so the two antennas must 'see' each other with the Fresnel zone clear; beyond the horizon or behind obstacles, repeaters are needed."""),
    it("4. Amplitude Modulation (AM) is used in VHF radio communication. (i) Define modulation. What is the need for modulation? [3 marks] (ii) What is AM? Explain AM with the help of sketches. What are the different types of AM? [5 marks]", 8,
       [("(i) Modulation: varying a parameter (amplitude, frequency or phase) of a high-frequency carrier according to the message signal", 1),
        ("(i) Need: practical antenna size (about λ/4), efficient radiation and longer range, multiplexing/channel separation, reduce noise and interference, match the channel", 2),
        ("(ii) AM: carrier amplitude varies with the instantaneous message amplitude, frequency constant; s(t) = Ac[1 + μ cos ωmt] cos ωct", 1.5),
        ("(ii) Sketches: message, carrier, AM wave with envelope following the message; spectrum with carrier and two sidebands (fc ± fm)", 2),
        ("(ii) Types: DSB-FC (conventional AM), DSB-SC, SSB (SSB-SC), VSB (and ISB)", 1.5)],
       """(i) Modulation is the process of varying one parameter - amplitude, frequency or phase - of a high-frequency carrier wave in accordance with the instantaneous value of the low-frequency message signal. It is needed because: (1) antennas must be about a quarter-wavelength long, which is impossible at audio frequencies (a 3 kHz signal would need a 25 km antenna) but easy at VHF; (2) high frequencies radiate efficiently and travel further; (3) different stations can use different carrier frequencies, allowing multiplexing and avoiding mutual interference; (4) it allows the signal to be matched to the channel and improves noise performance.
(ii) In amplitude modulation the amplitude of the carrier is varied in proportion to the instantaneous amplitude of the message, while its frequency and phase stay constant: s(t) = Ac[1 + μ cos(2πfmt)] cos(2πfct), with μ = Am/Ac.
Sketches: (a) the message - a low-frequency sine wave; (b) the carrier - a high-frequency sine wave of constant amplitude; (c) the AM wave - the high-frequency carrier whose upper and lower envelopes follow the shape of the message, with maximum Ac(1 + μ) and minimum Ac(1 − μ); (d) the spectrum - the carrier at fc with a lower sideband at fc − fm and an upper sideband at fc + fm, bandwidth 2fm.
Types of AM: double sideband full carrier (DSB-FC, conventional AM - used in aviation VHF voice), double sideband suppressed carrier (DSB-SC), single sideband (SSB-SC, e.g. HF aviation), vestigial sideband (VSB, used for analogue TV video), and independent sideband (ISB)."""),
    it("5. (i) How is AM different from FM (Frequency Modulation)? List three advantages and three disadvantages of AM. [4 marks] (ii) Why are carrier waves of higher frequency than the modulating signal? [1 mark] (iii) Why is the amplitude of the modulating signal kept less than the amplitude of the carrier wave? [1 mark]", 6,
       [("(i) AM varies carrier amplitude, FM varies frequency (amplitude constant); FM needs more bandwidth (Carson 2(Δf + fm)) but has better noise immunity and fidelity, capture effect", 1.5),
        ("(i) AM advantages: simple and cheap transmitters/receivers (envelope detector), narrow bandwidth, longer range; in aviation two simultaneous transmissions are both heard (no capture effect)", 1.25),
        ("(i) AM disadvantages: noise and interference affect amplitude, power inefficient (most power in carrier), lower fidelity/ dynamic range", 1.25),
        ("(ii) Carrier ≫ message so antennas are practical, radiation efficient, many channels fit, and the envelope can be recovered", 1),
        ("(iii) To keep μ ≤ 1 and avoid over-modulation (envelope distortion, extra sidebands)", 1)],
       """(i) In AM the carrier's amplitude follows the message and its frequency is constant; in FM the carrier's frequency follows the message and its amplitude is constant. FM needs much more bandwidth (Carson's rule B = 2(Δf + fm)) and more complex circuits, but rejects amplitude noise, gives better fidelity and shows the capture effect (the stronger station suppresses the weaker).
Advantages of AM: (1) simple, cheap transmitters and receivers (an envelope detector is enough); (2) narrow bandwidth (2fm), so more channels fit in the band; (3) longer range for a given power at lower frequencies; and for aviation, two pilots transmitting at once are both heard as a heterodyne instead of one being silently blocked.
Disadvantages: (1) noise, static and interference add directly to the amplitude, so reception is noisy; (2) power inefficient - at 100% modulation two-thirds of the power is in the carrier, which carries no information; (3) lower fidelity and dynamic range than FM.
(ii) Carrier frequencies are much higher than the modulating signal so that antennas are of practical size and radiate efficiently, many channels can be placed in the spectrum, and the carrier completes many cycles during each cycle of the message, so the envelope can faithfully carry and later recover the message.
(iii) The modulating amplitude is kept below the carrier amplitude so that the modulation index μ = Am/Ac stays at or below 1. Otherwise over-modulation occurs: the envelope is distorted, the message cannot be recovered by envelope detection, and extra sidebands cause interference."""),
    it("6. (i) What is demodulation? Explain the detection of AM signals using an envelope detector. List two advantages and two disadvantages of the envelope detector. [7 marks] (ii) What is the modulation index? What happens if μ > 1? [2 marks]", 9,
       [("(i) Demodulation: recovering the original message from the modulated carrier", 1),
        ("(i) Envelope detector: diode + RC low-pass load; diode conducts on positive peaks and charges C; between peaks C discharges slowly through R, so output follows the envelope; coupling capacitor removes DC; sketch", 2.5),
        ("(i) Time constant: 1/fc ≪ RC ≪ 1/fm (avoid ripple and diagonal clipping)", 1.5),
        ("(i) Advantages: simple, cheap, no carrier synchronisation (non-coherent). Disadvantages: works only for DSB-FC with μ ≤ 1 (not DSB-SC/SSB); distortion if RC wrong (ripple/diagonal clipping); poorer performance at low SNR (threshold effect)", 2),
        ("(ii) μ = Am/Ac (depth of modulation); μ > 1: over-modulation - carrier phase reversal, envelope distortion, message cannot be recovered by envelope detector, wider spectrum/splatter", 2)],
       """(i) Demodulation (detection) is the process of recovering the original message signal from the modulated carrier at the receiver.
Envelope detector: a diode in series with a parallel RC load (followed by a coupling capacitor). During each positive half-cycle of the AM wave the diode conducts and charges the capacitor almost to the peak value. When the input falls below the capacitor voltage the diode stops conducting and the capacitor discharges slowly through R until the next peak recharges it. The output is therefore a voltage that follows the peaks - the envelope - of the AM wave, with a small high-frequency ripple; a coupling capacitor removes the DC component, leaving the audio message. The time constant must satisfy 1/fc ≪ RC ≪ 1/fm: if RC is too small the output has large carrier ripple; if it is too large the capacitor cannot follow the falling envelope (diagonal clipping).
Advantages: very simple and cheap; non-coherent - it needs no locally generated carrier or synchronisation. Disadvantages: works only for full-carrier AM with μ ≤ 1 (cannot detect DSB-SC or SSB); distortion (ripple or diagonal clipping) if RC is wrongly chosen; poor performance at low signal-to-noise ratio (threshold effect).
(ii) The modulation index (depth of modulation) is μ = Am/Ac (or (Vmax − Vmin)/(Vmax + Vmin)), showing how much the carrier amplitude is varied. If μ > 1 the wave is over-modulated: the envelope crosses zero and the carrier phase reverses, so the envelope no longer follows the message; an envelope detector gives a distorted output, and extra sideband frequencies (splatter) interfere with adjacent channels."""),
    it("7. (i) A modulating signal m(t) = 10cos(2π × 1,000t) is amplitude modulated with a carrier signal c(t) = 50cos(2π × 100,000t). Calculate: the modulation index; the frequencies of the modulated signal; the bandwidth; the carrier power, assuming R = 1 Ω; the power required for transmitting the AM wave. [5 marks] (ii) Propose a redundancy for VHF radio communication for ATC-pilot communication. Why did you propose this communication system or technology as a redundancy? [2 marks]", 7,
       [("(i) μ = 10/50 = 0.2", 1), ("(i) Frequencies: carrier 100 kHz, sidebands 99 kHz and 101 kHz", 1), ("(i) Bandwidth = 2 × 1 kHz = 2 kHz", 1),
        ("(i) Pc = Ac²/(2R) = 50²/2 = 1250 W", 1), ("(i) Pt = Pc(1 + μ²/2) = 1250 × 1.02 = 1275 W", 1),
        ("(ii) A justified backup: standby VHF transmitter/receiver sets on separate power and antennas, plus an independent path (e.g. satellite voice/VSAT backup of the microwave link, HF radio) - reason: independent failure modes, availability for safety", 2)],
       """(i) Am = 10, Ac = 50, fm = 1 kHz, fc = 100 kHz.
Modulation index μ = Am/Ac = 10/50 = 0.2.
Frequencies in the AM wave: carrier fc = 100 kHz, lower sideband fc − fm = 99 kHz, upper sideband fc + fm = 101 kHz.
Bandwidth = 2fm = 2 kHz.
Carrier power Pc = Ac²/(2R) = 50²/(2 × 1) = 1250 W.
Total transmitted power Pt = Pc(1 + μ²/2) = 1250 × (1 + 0.04/2) = 1250 × 1.02 = 1275 W (sidebands 25 W).
(ii) Redundancy: main and standby VHF radios at the tower and at the remote station, each with its own power supply (UPS/battery) and antenna, plus an independent second path for the remote station - for example a satellite (VSAT) link as backup to the microwave link, and HF radio or satellite voice for ATC-pilot contact when VHF fails. Reason: ATC communication is safety-critical, so a single failure (equipment, power, microwave path or terrain) must not cut off contact; the backup uses different technology and paths so that it does not fail for the same reason, giving high availability as aviation standards require."""),
])
Q += case("ece2021", 2, T, C2, items=[
    it("1. Which technologies would you use for the City Bus Information System, and why? Outline your overall proposal.", 15,
       [("GPS/GNSS receivers on every bus for position and speed", 3), ("Vehicle-to-server communication: 4G/LTE mobile data (GPRS/LTE-M as fallback; LoRaWAN/NB-IoT alternatives) - existing coverage in Thimphu, low cost", 4),
        ("Cloud/central server with database, arrival-time prediction and APIs; Google Maps Platform for maps/routes; web/mobile app", 4),
        ("LED/LCD display boards at stops; justification: cost, coverage, scalability, reliability, data security; phased implementation", 4)],
       """Proposal: an automatic vehicle location (AVL) based passenger information system. Technologies and reasons: (1) a GPS/GNSS tracking unit on every bus, because satellite positioning gives accurate (a few metres) location and speed anywhere in the city at low cost; (2) 4G/LTE mobile data (with 2G/GPRS fallback) to send the position from each bus to the server every 10-15 seconds, because mobile coverage already exists throughout Thimphu and the data volume is tiny (low-power alternatives such as NB-IoT or LoRaWAN could be considered); (3) a central server (cloud or a local data centre) with a database and software that matches positions to routes and predicts arrival times; (4) Google Maps Platform (Maps, Directions/Routes and Distance Matrix APIs) to show buses on a map and help estimate travel times; (5) LED or LCD display boards at major bus stops, connected by 4G or Wi-Fi, and a smartphone app/website for passengers; (6) an operator dashboard for the bus company. These are proven, affordable and scalable technologies; the system can start on a few routes and expand, with cybersecurity and data privacy built in."""),
    it("2. Draw a block diagram of the proposed system and explain its working methodology, with technical details.", 20,
       [("Block diagram: GPS satellites → on-bus unit (GPS receiver, microcontroller, 4G modem, antenna, power from bus battery, optional driver console/passenger counter) → mobile network → server (data ingestion, database, ETA engine, web/API server) → display boards at stops, smartphone app/web, operator dashboard", 7),
        ("Working: bus gets position, speed, time; sends packets (bus ID, route, lat/long, speed, timestamp) every 10-15 s via MQTT/HTTP over 4G; server map-matches to route and stops, computes ETA from distance, speed and historical travel times, updates displays/app", 7),
        ("Technical details: GPS accuracy, update rate, data size and cost, power supply and backup, protocols, server redundancy, security (encryption, authentication), offline buffering, maintenance", 6)],
       """Block diagram (described): GPS satellites → on-bus unit [GPS/GNSS receiver + antenna → microcontroller/telematics unit (with memory buffer, driver console, optional passenger counter) → 4G/LTE modem + antenna; powered from the bus 24 V supply with a small backup battery] → mobile operator network/internet → central server [data-ingestion service (MQTT broker/HTTP API) → database (bus, route, stop, schedule and position data) → arrival-time (ETA) prediction engine → web/API server] → outputs: (a) LED/LCD display boards at bus stops (with their own 4G/Wi-Fi modem and controller), (b) passenger smartphone app and website using Google Maps, (c) operator control dashboard.
Working: (1) the on-bus unit reads its position (latitude, longitude), speed, heading and time from GPS every second; (2) every 10-15 seconds it sends a small packet - bus ID, route number, position, speed, timestamp, status - to the server over 4G using MQTT or HTTPS; if coverage is lost it stores the data and sends it later; (3) the server map-matches each position to the bus's route, works out the next stops and the remaining distance, and predicts arrival times from current speed, the distance along the route and historical travel times for that time of day (improved over time with data); (4) the server pushes updated arrival times to each stop's display and to the app; (5) operators monitor all buses, delays and bunching on the dashboard and can send service messages.
Technical details: GPS accuracy about 3-5 m; packet size about 100 bytes, so each bus uses only a few MB per month; the server is replicated with backups and monitoring; data is encrypted (TLS) and devices are authenticated; displays are low-power, sunlight-readable LED boards with UPS; the system logs data for planning, punctuality reports and passenger statistics, and offers open APIs for other apps."""),
    it("3. Describe the proposed display information format and the use of GPS data and Google Maps in the system.", 15,
       [("Stop display format: stop name, date/time, route number, destination, expected arrival in minutes (live), platform, service messages; clear, bilingual (Dzongkha/English), large readable fonts; ticker for alerts", 5),
        ("App/web format: map with live bus icons, route lines and stops, ETA list, trip planner, notifications, accessibility", 4),
        ("GPS data: position, speed, heading, time used for tracking, ETA, geofencing arrivals/departures at stops, schedule adherence and analytics", 3),
        ("Google Maps: base map, route plotting, Directions/Distance Matrix/traffic for travel times, geocoding stops; API keys/cost; or open alternatives", 3)],
       """Display format at a stop (LED/LCD board, bilingual Dzongkha and English, large high-contrast characters): header with stop name, date and time; then one row per approaching bus: route number | destination | expected arrival ('3 min', 'Arriving', or the scheduled time if no live data) | bus status (on time/delayed); a scrolling line at the bottom for service messages (diversions, weather, events). Rows refresh every 15-30 seconds, ordered by arrival time.
Smartphone app/website: a map showing live bus positions as moving icons on the route lines with stops; tapping a stop shows the arrival list; tapping a bus shows its next stops; trip planner, favourite stops, notifications ('your bus is 5 minutes away'), and accessibility features.
Use of GPS data: the GPS position, speed, heading and time from each bus are used to show live locations, calculate the distance to each stop and the arrival time, detect arrivals and departures at stops with geofences, measure schedule adherence and dwell times, detect bunching and breakdowns, and build historical travel-time data to improve predictions and plan routes.
Use of Google Maps: the Maps JavaScript/SDK provides the base map, street names and landmarks in Thimphu on which routes, stops and bus icons are drawn; the Directions/Routes and Distance Matrix APIs, with live traffic, help estimate road travel times between stops; geocoding locates stops and passengers' destinations for trip planning. Usage is billed through API keys, so request volumes must be managed (open alternatives such as OpenStreetMap can also be used)."""),
])
PATTERN = STANDARD
