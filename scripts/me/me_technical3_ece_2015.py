"""ME Technical Paper III (Subject Specialisation Paper), Electronics and Communication Engineering, BCSE 2015 - real paper (PDF
sent by the founder), held on 11 October 2015. Standard pattern, same as the 2025 paper (the latest), so it is ADDED to the
pattern.
Layout: the 2015 paper already matches the latest layout - 30 MCQs, 4 short answers of 5 marks (short answers 1 and 4 have
parts a) and b) of 2.5 marks each; a lead-in line was added before a)), and Case 1 (15 + 10 + 25 = 50) or Case 2 (5 + 15 + 30 =
50), as printed. Case parts a)-c) are numbered 1.-3. as in the other modules. Case 2 has no scenario text in the paper: a
one-line heading was added. Case 2 part b) 'plot differ digital shift keying modulated wave form' is reworded as 'plot the
different digital shift-keying modulated waveforms (ASK, FSK and PSK)'.
The automatic parse lost the options of MCQs 3, 4, 8, 12, 17, 20 and 21 (formulas and symbols printed as pictures): all MCQs
were read from the PDF and the formulas retyped. MCQ 8: the paper puts the poles at '-a ± jb' but writes the options in
alpha and beta; the stem now says -α ± jβ.
Figures cropped from the paper: MCQ 4 (R-L branch in parallel with C, labels R, L, C, Z(s)) tech3-ece-2015-network.png;
MCQ 16 (op-amp with R1 input and R1 feedback resistors on the inverting input, R2-C network on the non-inverting input)
tech3-ece-2015-filter.png. MCQ 16 is read as a first-order all-pass (phase-shift) circuit: Vo/Vi = (1 - sR2C)/(1 + sR2C),
so the key is 'None of above'.
Replaced by new MCQs (marked new): 11 (active-loaded MOS differential pair: both 'high CMRR' and 'high differential gain'
are true), 13 (CMOS property: 'high noise margin' and 'low static power dissipation' are both defensible), 26 (not a scripting
language: HTML and XML are both markup languages), 27 (not an ADC error: textbooks differ - Floyd lists differential
non-linearity as a DAC error, but it is also a standard ADC specification), 30 (data conversion system interfaces a computer
to analog input AND analog output devices - two answers).
Repeats (already live for ECE from the 2019 paper, not loaded again; to be recorded as 2015 appearances): MCQ 1 (atomic number),
MCQ 3 (battery symbol, same four symbols), MCQ 5 (primary batteries), MCQ 6 (type of switch, same SPDT drawing), MCQ 10 (same
CMOS NOR gate figure). Part I therefore has 25 MCQs, not padded.
Similar but kept: Case 2 Q3 (need for multiplexing and the types used in computer networks with diagrams, 30 marks) - a live
short answer asks 'Explain multiplexing and its importance to communication networks'; the 2015 question is much wider (types
with diagrams). Expert may decide to record it as a repeat instead.
Case 1 (people counting system at the Phuentsholing gate) is an open design question: the model answers describe one sound
design (camera-based counting with edge AI plus turnstile/ID integration) - other well-argued designs earn full marks.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1"
GROUP_TAG = "ece2015"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "electronics-communication-engineering"
ADDS_TO_PAPER = True  # 2025 is the latest ECE paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2015 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Electronics and Communication Engineering"
IMG = "/papers/me/tech3-ece-2015-"

MCQ = r"""[
{"n": 2, "stem": "A voltage will influence current only if the circuit is", "opts": ["open", "insulated", "of very high resistance", "closed"]},
{"n": 4, "stem": "The poles of the impedance Z(s) of the network shown in the figure (R in series with L, the branch in parallel with C) will be real and coincident if", "opts": ["R = 2√(L/C)", "R = 4√(L/C)", "R = (1/2)√(L/C)", "R = 2√(C/L)"]},
{"n": 7, "stem": "In practical applications, battery voltage", "opts": ["is restored as soon as the load is disconnected", "is lowered as the load increases", "may be stored indefinitely", "will be reduced to zero as power is drawn"]},
{"n": 8, "stem": "In a series RLC circuit with the output taken across C, the poles of the transfer function are located at -α ± jβ. The frequency of maximum response is given by", "opts": ["√(β² − α²)", "√(α² − β²)", "√(β² + α²)", "√(αβ)"]},
{"n": 9, "stem": "In a double-tuned circuit consisting of two magnetically coupled, identical high-Q tuned circuits, at the resonance frequency of either circuit the amplitude response has", "opts": ["a peak, always", "a dip, always", "either a peak or a dip", "neither a peak nor a dip"]},
{"n": 12, "stem": "An NPN transistor is not suitable as a good analog switch because", "opts": ["its I_C − V_CE characteristic curve passes directly through the origin", "the device has a very high input impedance", "the device is asymmetrical, with an offset voltage V_CE(off)", "it has a well-defined transition frequency f_T"]},
{"n": 14, "stem": "A notch filter is a", "opts": ["wide band-pass filter", "narrow band-pass filter", "wide band-reject filter", "narrow band-reject filter"]},
{"n": 15, "stem": "For which of the following flip-flops is the output clearly defined for all combinations of its two inputs?", "opts": ["D-type flip-flop", "R-S flip-flop", "J-K flip-flop", "None of these"]},
{"n": 16, "stem": "The circuit shown in the figure represents a", "opts": ["low-pass filter", "high-pass filter", "band-pass filter", "none of the above"]},
{"n": 17, "stem": "The polarisation P of a dielectric material is given by", "opts": ["P = εr E", "P = (εr − 1) E", "P = ε0 (εr − 1) E", "P = (εr − 1) ε0"]},
{"n": 18, "stem": "In a travelling electromagnetic wave, the E and H vector fields are", "opts": ["perpendicular in space", "parallel in space", "such that E is in the direction of wave travel", "such that H is in the direction of wave travel"]},
{"n": 19, "stem": "A plane electromagnetic wave is incident normally on a good conductor. If the frequency of the wave increases four times, the skin depth will", "opts": ["increase by a factor of 2", "decrease by a factor of 4", "remain the same", "decrease by a factor of 2"]},
{"n": 20, "stem": "The electric field intensity at a distance R from an infinitely long line charge of density ρL is", "opts": ["ρL/(2πεR)", "ρL/(4πεR)", "2ρL/(πεR)", "2ρL/(4πεR)"]},
{"n": 21, "stem": "The characteristic impedance Z0 of a transmission line in terms of its open-circuit (Zoc) and short-circuit (Zsc) impedances is", "opts": ["√Zoc/Zsc", "√Zsc/Zoc", "√(Zsc · Zoc)", "Zsc · Zoc"]},
{"n": 22, "stem": "DMSP stands for", "opts": ["Distributed Mail System Protocol", "Distributed Message System Protocol", "Distributed Message System Pool", "Distributed Mail System Pool"]},
{"n": 23, "stem": "Which layer is not present in the TCP/IP model?", "opts": ["Application layer", "Internet layer", "Transport layer", "Presentation layer"]},
{"n": 24, "stem": "In the TCP protocol header, the 'checksum' field is of", "opts": ["8 bits", "16 bits", "32 bits", "64 bits"]},
{"n": 25, "stem": "The main function of a browser is to", "opts": ["compile HTML", "interpret HTML", "de-compile HTML", "interpret CGI programs"]},
{"n": 28, "stem": "CMOS logic is probably the best all-round circuitry because of its", "opts": ["packing density", "low power consumption", "very high noise immunity", "low power consumption and very high noise immunity"]},
{"n": 29, "stem": "A digital logic device used as a buffer should have what input/output characteristics?", "opts": ["High input impedance and high output impedance", "Low input impedance and high output impedance", "High input impedance and low output impedance", "Low input impedance and low output impedance"]}
]"""

KEY = {
    2: ("d", "Current flows only around a closed (complete) circuit."),
    4: ("a", "Z(s) = (R + sL)/(s²LC + sRC + 1); real equal poles when (RC)² = 4LC, i.e. R = 2√(L/C)."),
    7: ("b", "The internal resistance causes a larger voltage drop as load current rises, so terminal voltage falls."),
    8: ("a", "ωn² = α² + β², ζωn = α; peak at ωr = √(ωn² − 2α²) = √(β² − α²)."),
    9: ("c", "Under- or critically coupled: a single peak at resonance; over-coupled: two peaks with a dip at resonance."),
    12: ("c", "A BJT switch is not bilateral and leaves an offset (saturation) voltage V_CE when on."),
    14: ("d", "A notch filter rejects a narrow band of frequencies."),
    15: ("c", "J-K defines all four input combinations (11 toggles); S = R = 1 is invalid for an R-S flip-flop."),
    16: ("d", "Vo = Vi[2/(1 + sR2C) − 1] = Vi(1 − sR2C)/(1 + sR2C): an all-pass (phase-shift) circuit, gain 1 at all frequencies."),
    17: ("c", "P = ε0 χe E = ε0(εr − 1)E."),
    18: ("a", "In a TEM wave E ⊥ H, both perpendicular to the direction of travel."),
    19: ("d", "δ = 1/√(πfμσ) ∝ 1/√f; 4f halves δ."),
    20: ("a", "Gauss's law: E = ρL/(2πεR)."),
    21: ("c", "Z0 = √(Zoc × Zsc)."),
    22: ("a", "DMSP is the Distributed Mail System Protocol (used by PCMAIL)."),
    23: ("d", "TCP/IP has no separate presentation layer (it is part of the application layer)."),
    24: ("b", "The TCP checksum field is 16 bits."),
    25: ("b", "A browser interprets (renders) HTML pages."),
    28: ("d", "CMOS combines very low power consumption with high noise immunity."),
    29: ("c", "A buffer should not load its source (high Zin) and should drive loads well (low Zout)."),
}
FIX = {4: {"image": IMG + "network.png"}, 16: {"image": IMG + "filter.png"}}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "The common-mode rejection ratio (CMRR) of a differential amplifier is the ratio of", ["common-mode gain to differential gain", "differential gain to common-mode gain", "output voltage to input voltage", "input offset voltage to output voltage"], "b",
            "CMRR = Ad/Acm; a good differential amplifier has a very large CMRR."),
    new_mcq(2, T, "A static CMOS logic gate draws almost no current from the supply when its output is steady because", ["the p-MOS and n-MOS networks are never both conducting in a steady state", "the transistors have a very low threshold voltage", "the load resistor has a very high value", "the gate oxide is very thick"], "a",
            "In either steady output state one network is off, so there is no DC path from VDD to ground."),
    new_mcq(3, T, "In HTML, a hyperlink to another web page is created with the", ["<a> tag and its href attribute", "<link> tag inside the page body", "<href> tag", "<url> tag"], "a",
            "Hyperlinks use the anchor element, e.g. <a href=\"page.html\">text</a>; <link> in the head links style sheets."),
    new_mcq(4, T, "An 8-bit ADC has an input range of 0 to 5.12 V. Its resolution (one LSB) is", ["5 mV", "10 mV", "20 mV", "40 mV"], "c",
            "LSB = 5.12/2⁸ = 5.12/256 = 0.02 V = 20 mV."),
    new_mcq(5, T, "A temperature sensor gives an analog voltage that must be read by a microcontroller. The device needed between them is", ["a DAC", "an ADC", "a multiplexer only", "a shift register"], "b",
            "An analog-to-digital converter turns the sensor voltage into a binary number the microcontroller can read."),
    saq(1, T, "Answer both parts.\na) What are the advantages of a digital system over an electromechanical system? (2.5 marks)\nb) Compare a Local Area Network (LAN) and a Wide Area Network (WAN). (2.5 marks)",
        [("a) Any five: no moving parts/wear, higher speed, accuracy and repeatability, programmable/flexible, smaller, lower power, easy storage/processing, noise immunity, self-diagnosis", 2.5),
         ("b) LAN: small area (building/campus), high speed, low error, privately owned, cheap (Ethernet/Wi-Fi); WAN: large geographic area (cities/countries), lower speed, higher delay/errors, leased/public links, costlier (e.g. Internet, MPLS)", 2.5)],
        """a) A digital system has no moving contacts, so there is no mechanical wear, arcing or contact bounce, and it is more reliable and needs less maintenance. It works much faster, is accurate and repeatable, and is immune to small noise because only two levels are used. It is programmable, so functions can be changed in software; it is smaller, lighter and uses less power; data can be stored, processed, displayed and transmitted easily, and the system can diagnose its own faults.
b) LAN: covers a small area such as a building or campus; high data rates (100 Mbit/s-10 Gbit/s), low delay and error rate; owned and managed by one organisation; cheap equipment (Ethernet switches, Wi-Fi). WAN: covers a large geographic area (between towns or countries); joins many LANs through leased lines, fibre, microwave or satellite links from carriers; lower speed per user, higher delay and error rate, higher cost and more complex management; the Internet is the largest WAN."""),
    saq(2, T, "With a neat block diagram, explain the data communication model. (5 marks)",
        [("Block diagram: source → transmitter → transmission system (medium) → receiver → destination", 2), ("Function of each block (source generates data; transmitter converts/encodes to signal; medium carries it; receiver converts back; destination uses it)", 2), ("Example (e.g. PC - modem - telephone/fibre line - modem - server) and mention of noise/protocol", 1)],
        """Block diagram (described): Source → Transmitter → Transmission system → Receiver → Destination.
1. Source: the device that generates the data to be sent (e.g. a computer or telephone).
2. Transmitter: converts and encodes the data into signals suitable for the medium (e.g. a modem or network interface card does line coding/modulation).
3. Transmission system: the medium or network carrying the signal - twisted pair, coaxial cable, optical fibre or radio - where noise and attenuation act on it.
4. Receiver: accepts the signal from the medium and converts it back into data the destination can use (demodulation, decoding, error checking).
5. Destination: the device that takes the incoming data (e.g. a server).
Example: a user's PC → modem → telephone/fibre line → modem → remote server. Protocols agreed by both ends govern the exchange (what, how and when data is sent)."""),
    saq(3, T, "What is meant by TDMA? How does it work? (5 marks)",
        [("TDMA = Time Division Multiple Access: users share the same carrier frequency by using different time slots", 1.5), ("Working: time divided into frames, each frame into slots; each user transmits bursts in its own slot; guard times and synchronisation/preamble bits", 2.5), ("Example and features: GSM (8 slots per 200 kHz carrier), digital only, discontinuous transmission saves battery, needs tight synchronisation", 1)],
        """TDMA (Time Division Multiple Access) is a channel access method in which several users share the same radio carrier frequency by transmitting in different time slots, one after the other.
How it works: time on the carrier is divided into repeating frames, and each frame into a fixed number of time slots. Each user is given one (or more) slots and transmits its data in short bursts only during its slot, buffering data between bursts; it then stays silent while others use the channel. Each burst carries synchronisation/training bits and is separated from the next by guard times so that bursts from users at different distances do not overlap. The base station keeps all users synchronised (timing advance in GSM).
Example: GSM uses TDMA with 8 time slots per 200 kHz carrier (combined with FDMA across carriers). Features: digital transmission only; the mobile transmits only part of the time, saving battery and allowing hand-off measurements between slots; but it needs precise synchronisation and has overhead for guard times and sync bits."""),
    saq(4, T, "Answer both parts.\na) What are the advantages and disadvantages of negative feedback in an amplifier? (2.5 marks)\nb) What do you mean by integrated circuits? What are the advantages of ICs compared with standard printed circuits? (2.5 marks)",
        [("a) Advantages: stable gain, wider bandwidth, less distortion and noise, controlled input/output impedance; disadvantage: reduced gain (needs more stages), possible instability/oscillation", 2.5),
         ("b) IC: complete circuit (transistors, resistors, capacitors) fabricated on one semiconductor chip; advantages over discrete PCB circuits: small size and weight, low cost in volume, higher reliability (fewer joints), lower power, higher speed, better matching", 2.5)],
        """a) Negative feedback returns part of the output in opposition to the input. Advantages: the gain becomes stable and almost independent of transistor parameters and temperature; bandwidth increases; non-linear distortion and noise generated inside the loop fall; input and output impedances can be set (e.g. voltage-series feedback raises input and lowers output impedance). Disadvantages: the overall gain falls by the factor (1 + Aβ), so more stages are needed; with too much phase shift the feedback can become positive and cause oscillation.
b) An integrated circuit (IC) is a complete electronic circuit - transistors, diodes, resistors and small capacitors with their interconnections - fabricated together on a single small chip of semiconductor (silicon). Compared with a circuit built from discrete components on a printed circuit board, ICs are far smaller and lighter, cheaper when made in large numbers, more reliable (few soldered joints), use less power, work at higher speed (short interconnections) and have well-matched components; the drawbacks are limited power handling and that large inductors and capacitors cannot be integrated."""),
]

C1 = """CASE 1
The Royal Government is planning to introduce a people counting system at the Phuentsholing gate to monitor the number of people leaving and entering Bhutan. Your team has been selected to design this people counting system."""
C2 = """CASE 2
This case is about transmitting digital data: encoding, digital modulation and multiplexing."""


def it(q, m, kp, mod): return (q, m, kp, mod)


Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. What type of system will be deployed for this project? Explain in detail.", 15,
       [("Names a suitable system: e.g. automated bidirectional people counting with overhead stereo/3D (or AI video) sensors at controlled lanes, integrated with gate/ID checking", 4),
        ("Components: sensors/cameras above each lane, edge processors running detection-tracking-line-crossing algorithms, turnstiles/lane barriers, local server/database, dashboard", 5),
        ("How it counts: direction of travel (in/out), tracking to avoid double counts, time stamps, accuracy target, peaks handled; integration with immigration records/ID scanners", 4),
        ("Power backup, environment (rain, crowds, lighting), privacy/data protection", 2)],
       """Proposed system: an automated, bidirectional people counting system using overhead 3D (stereo) or time-of-flight sensors with built-in video analytics, installed above every pedestrian lane of the gate, linked over a network to a central server and integrated with the immigration ID/permit scanners and lane turnstiles.
Components: (1) one overhead counting sensor per lane (stereo/ToF camera pointing down, so people are seen from above and not hidden behind each other; works in poor light); (2) an edge processor in or near each sensor that detects heads/shoulders, tracks each person across the field of view and counts a crossing of a virtual line in the 'into Bhutan' or 'out of Bhutan' direction; (3) lane barriers or turnstiles to channel people one at a time, and ID/permit readers at the immigration counters so counts can be matched with records; (4) a local server and database storing counts with time stamps per lane; (5) a dashboard for the gate office and secure link to the department headquarters; (6) UPS and backup power, and weather-proof housings.
Operation: each sensor counts entries and exits separately, ignoring people who turn back and avoiding double counts through tracking; children and groups are separated by height and shape; counts are sent every few seconds to the server, which gives totals per hour/day, peaks and the net number of people in the country through this gate. Accuracy of 95-98% is typical for overhead 3D counters; it is checked against manual counts and immigration records. Faces are not stored (overhead view), which helps privacy; data is protected and kept only as long as needed."""),
    it("2. Explain why you have chosen this system.", 10,
       [("Accuracy in crowds: overhead/3D view avoids occlusion, counts direction, better than IR beam/manual counting", 3), ("Real time, automatic, 24 h, low staff cost; data for planning, security, pandemic/emergency control", 3),
        ("Scalable and integrable with immigration/ID systems and network; low maintenance, works in poor light/weather", 2), ("Privacy and cost-effectiveness compared with alternatives (face recognition, RFID/ticketing, manual tally)", 2)],
       """Reasons: (1) Accuracy - an overhead 3D view separates people walking close together, so it is much more accurate in crowds than infrared beam counters (which miss people walking side by side and cannot tell direction reliably) or manual tally counters. (2) Direction - it counts entries and exits separately, which is the purpose of the project. (3) Real-time, automatic, 24-hour operation with little staff time; the data supports planning of immigration staffing, security monitoring, trade and tourism statistics, and emergency or pandemic control. (4) Integration - outputs can be linked with ID/permit scanners and the national network, and the system can be expanded to other gates. (5) Reliability - no moving parts, works in low light, needs little maintenance. (6) Privacy and cost - it counts without identifying faces, unlike face recognition, and is cheaper than RFID tags or ticketing for every traveller."""),
    it("3. Give the details of the network configuration and explain how it works.", 25,
       [("Topology/diagram: sensors per lane → PoE switch (star) in gate building → local server/NVR and firewall/router → WAN link (fibre/leased line, 4G backup) to central data centre; dashboard clients", 8),
        ("Addressing/protocols: IP addressing/VLAN for sensors, TCP/IP, HTTPS/MQTT/API to push counts, NTP time sync, SNMP monitoring", 5),
        ("Data flow: edge counting → count records with time stamp/lane/direction → local database → replication to HQ → reports/alerts", 6),
        ("Reliability and security: UPS, redundant links, local buffering when link fails, firewall, VPN, access control, encryption, backups", 6)],
       """Configuration (described diagram):
- Edge layer: one overhead counting sensor per lane (say 6 lanes in, 6 out), each with an IP address, powered and connected by a Cat6 cable to a Power-over-Ethernet (PoE) switch in the gate equipment room (star topology, cable runs under 100 m; fibre if longer). Turnstiles and ID scanners connect to the same switch on a separate VLAN.
- Local layer: the PoE switch connects to a local server (count database and dashboard service), a network video recorder if verification video is kept, a firewall/router and a UPS. Gate staff PCs show a live dashboard over the LAN.
- Wide-area layer: the router links over an optical-fibre leased line (with a 4G/LTE router as backup) through a secure VPN to the department's data centre in Thimphu, where a central server stores data from all gates and serves reports to authorised users.
How it works: each sensor detects and tracks people and generates a record (lane, direction, time stamp, count) for every crossing. Records are pushed every few seconds to the local server by a light protocol such as MQTT or HTTPS/REST, and time is synchronised by NTP so counts from all lanes line up. The local server totals entries, exits and net flow per lane, hour and day, shows them on the dashboard and raises alerts (e.g. unusual crowding or a sensor offline, monitored by SNMP/heartbeat). The data is replicated to the central server over the VPN; if the WAN link fails, the local server buffers data and sends it when the link returns. Reports are compared with immigration records to check accuracy.
Reliability and security: UPS and generator backup; redundant WAN links; sensors on a separate VLAN with no Internet access; firewall rules, VPN encryption, strong passwords and role-based access; regular backups and firmware updates; personal data minimised (counts only)."""),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. What factors should be considered when selecting a digital (line) encoding format? Explain them.", 5,
       [("Any five explained, 1 mark each: DC component/baseline wander, self-synchronisation (clock recovery), bandwidth/spectrum, error detection, noise immunity, complexity/cost, polarity insensitivity", 5)],
       """1. DC component: long runs of the same level create a DC component and baseline wander that cannot pass through transformers or AC-coupled links; formats like Manchester and AMI have no DC.
2. Self-synchronisation: the signal should have enough transitions for the receiver to recover the clock (Manchester has a transition in every bit; NRZ does not for long runs of 0s or 1s).
3. Signal spectrum and bandwidth: a code with a narrow spectrum (e.g. NRZ, AMI) needs less bandwidth; Manchester needs about twice as much.
4. Error detection: some codes (e.g. AMI, where consecutive 1s must alternate) let the receiver detect violations.
5. Noise immunity and cost/complexity: some codes give lower bit error rate for the same signal power, and simpler codes are cheaper to implement; insensitivity to reversed wire polarity (differential codes) is also useful."""),
    it("2. For the binary data 1101001, plot the different digital shift-keying modulated waveforms (ASK, FSK and PSK) and explain them.", 15,
       [("Data waveform 1101001 drawn with bit intervals", 2), ("ASK: carrier present for 1, absent (or low amplitude) for 0 - correct sketch for 1101001", 4), ("FSK: higher frequency for 1, lower frequency for 0 - correct sketch", 4), ("PSK (BPSK): carrier phase 0° for 1, 180° for 0, phase reversals at each change - correct sketch", 4), ("Brief comparison (noise immunity, bandwidth)", 1)],
       """Data: bits 1 1 0 1 0 0 1, each lasting Tb; draw the NRZ data waveform first.
ASK (amplitude shift keying, on-off keying): the carrier is sent with full amplitude for a 1 and switched off (or reduced) for a 0. Waveform: carrier bursts in bits 1, 2, 4 and 7; no signal in bits 3, 5 and 6. Simple, but sensitive to noise and fading.
FSK (frequency shift keying): a 1 is sent as frequency f1 (higher) and a 0 as f2 (lower), with constant amplitude. Waveform: closely spaced cycles in bits 1, 2, 4, 7; widely spaced cycles in bits 3, 5, 6. Better noise immunity than ASK but needs more bandwidth.
PSK (binary phase shift keying): constant amplitude and frequency; a 1 is sent with phase 0° and a 0 with phase 180°. Waveform: the carrier flips phase (a sudden reversal) at each boundary where the bit changes - between bits 2-3, 3-4, 4-5 and 6-7 - and continues unchanged between bits 1-2 and 5-6. BPSK gives the best noise performance of the three for the same power, with bandwidth similar to ASK.
(DPSK, where a phase change marks a 1, may be shown as an extra example.)"""),
    it("3. What is the need for multiplexing? Explain the different types of multiplexing used in computer networks, with diagrams.", 30,
       [("Need: share one expensive high-capacity link among many signals/users; efficient use of bandwidth, lower cost, fewer cables", 5),
        ("FDM: diagram (signals modulated onto different carriers, guard bands, MUX/DEMUX); used in radio/TV, cable, ADSL", 7),
        ("TDM: synchronous TDM (fixed slots in frames) and statistical/asynchronous TDM (slots on demand with addresses); diagram; used in T1/E1, SDH", 8),
        ("WDM: different light wavelengths on one fibre, prisms/gratings, DWDM; diagram", 6),
        ("CDM/CDMA (codes) or spatial multiplexing mentioned and explained; comparison", 4)],
       """Need: a high-capacity link (fibre, coaxial cable, satellite or microwave channel) costs a lot and usually has far more capacity than any single user needs. Multiplexing lets many signals share one link at the same time: a multiplexer (MUX) combines n inputs onto one link, and a demultiplexer (DEMUX) at the far end separates them. This uses bandwidth efficiently, reduces the number of cables and the cost per channel, and simplifies management.
1. Frequency-division multiplexing (FDM) - analog: each signal modulates a different carrier frequency; the modulated signals, separated by guard bands, are added and sent together. At the receiver band-pass filters separate them and each is demodulated. Diagram: three inputs → modulators at f1, f2, f3 → summer → link → filters f1, f2, f3 → demodulators → outputs. Uses: radio and TV broadcasting, cable TV, first-generation mobile, ADSL (voice, upstream and downstream bands).
2. Time-division multiplexing (TDM) - digital: the link's time is divided into frames, each with one slot per input; inputs take turns. Synchronous TDM gives each input a fixed slot in every frame (wasted if the input has nothing to send); frame bits keep sender and receiver synchronised. Example: E1 carries 32 slots × 64 kbit/s = 2.048 Mbit/s; SDH/SONET for higher rates. Statistical (asynchronous) TDM gives slots only to inputs with data, adding an address to each slot, so the link can be slower than the sum of inputs. Diagram: inputs A, B, C → rotating switch → frames | A1 B1 C1 | A2 B2 C2 | → demultiplexer switch → outputs.
3. Wavelength-division multiplexing (WDM) - optical FDM: several signals are carried by different wavelengths (colours) of light on one optical fibre, combined by a multiplexer (prism or diffraction grating) and separated at the far end. Dense WDM carries 40-80+ channels on one fibre and is the backbone of long-distance networks. Diagram: λ1, λ2, λ3 → combiner → fibre → splitter → λ1, λ2, λ3.
4. Code-division multiplexing (CDM/CDMA): all users send at the same time on the same band, each spread by a unique orthogonal code; the receiver recovers a user's data by correlating with that code (3G mobile, GPS). (Spatial multiplexing - MIMO - in Wi-Fi and 4G/5G sends separate streams from several antennas.)
Comparison: FDM suits analog signals, TDM digital signals, WDM fibre, and CDM gives robustness and security in radio."""),
])
PATTERN = STANDARD
