"""ME Technical Paper III (Subject Specialisation Paper), Electronics and Communication Engineering, BCSE 2012 - real paper
(PDF from the RCSC site, sent by the founder), held on 14 October 2012. Standard pattern, same as the 2025 paper (the latest),
so it is ADDED to the pattern.
The PDF is a scanned image (no text layer): all text was typed from the page images.
INCOMPLETE SCAN: the paper has 9 pages; page 7 (MCQs 26-30) is missing - only the last two options of one question ('C. 4.3 V',
'D. 0.2 V') show at the foot of the scan of page 6. MCQs 1-25, Part II and Section B are complete.
Layout printed: 30 MCQs x 1, 4 short answers x 5 (no parts, no part marks), Section B 'answer one question only': two 50-mark
questions with no sub-questions (the latest layout).
Repeats (already live for ECE, not loaded again; to be recorded as 2012 appearances): MCQ 2 (atomic number), MCQ 3 (a voltage
will influence current only if the circuit is), MCQ 5 (primary batteries, unlike secondary batteries), short answer 3 ('What
is a repeater? When and where it is used?' = live 'What is a repeater?'), short answer 4 ('What is a feedback? Explain
different types of feedback.' = live 'Define feedback. Explain the different types of feedback used in communication
systems.'), and the whole of Section B question 1 (Case I: design a cable TV network for a new cable operator, with the design
process and a network diagram = the live Case I 'You are hired as a consultant by a Cable Operator to design a cable
distribution network ...', three questions). Not padded: Part I has 27 MCQs, Part II 2 short answers, Section B one case.
Replaced by new MCQs (marked new): 11 (more secondary turns: with a fixed load both the secondary current and the primary
current increase - options A and D are both right), 13 (computer's internal parallel channels: 'parallel bus' and 'data bus'
both defensible), 15 (programming used for DSPs: assembly was usual in 2012, C is now the norm - no single answer), 19 (cellular
technology used in Bhutan: in 2012 the answer was GSM; Bhutan's operators now also run 3G/4G LTE networks, so the 2012 answer
is out of date). The 5 missing MCQs (26-30) are replaced by new MCQs of the usual kinds (diode circuit, op-amp, transistor
amplifier, number systems (hexadecimal), AM bandwidth), marked new. Part I: 18 real + 9 new = 27.
Short answer 2 ('What is AM and FM? Describe a digital modulation?') gets a lead-in line and parts a) 2 marks / b) 3 marks (by
Claude). Similar but kept: the live short answer 'What do you understand by the terms AM and FM? Where do we use them?' shares
the first ask but not the digital-modulation ask; short answer 1 (basic elements of a communication system) - no live match.
Section B question 2 (cellular mobile networking, one 50-mark question with several asks) is set as Case II and split along its
asks into three questions (marks by Claude): 1. basic principle 15, 2. system and technologies 15, 3. block diagram of the
signal path between two subscribers with modulation, processing, transmission and spectrum 20. Total 50. The case text is the
paper's question; a short heading was added.
Model answers for Case II use typical international band and system values (GSM 900/1800 MHz, UMTS 2100 MHz, LTE bands, 200 kHz
GSM carriers, 5 MHz WCDMA, 1.4-20 MHz LTE): the bands actually assigned to Bhutan's operators are set by the national regulator
- FLAGGED for an expert.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2012, batch 1"
GROUP_TAG = "ece2012"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "electronics-communication-engineering"
ADDS_TO_PAPER = True  # 2025 is the latest ECE paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2012 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Electronics and Communication Engineering"

MCQ = r"""[
{"n": 1, "stem": "If 60 J of energy are available for every 15 C of charge, what is the voltage?", "opts": ["4 V", "60 V", "15 V", "0.25 V"]},
{"n": 4, "stem": "Which resistive component is designed to be temperature sensitive?", "opts": ["Thermistor", "Rheostat", "Potentiometer", "Photoconductive cell"]},
{"n": 6, "stem": "With Ohm's law, if voltage increases and resistance stays the same", "opts": ["current remains the same", "power decreases", "current increases", "resistance decreases"]},
{"n": 7, "stem": "With 1 mA of current, what wattage rating should a 470 ohm resistor have?", "opts": ["1/4 watt", "1/2 watt", "1 watt", "2 watts"]},
{"n": 8, "stem": "When does maximum power transfer happen from the source to the load?", "opts": ["When the source resistance is greater than the load resistance", "When the source resistance is less than the load resistance", "When there is negligible source resistance", "When the source resistance equals the load resistance"]},
{"n": 9, "stem": "A transformer is plugged into a 120 V rms source and has a primary current of 300 mA rms. The secondary is providing 18 V across a 10 Ω load. What is the efficiency of the transformer?", "opts": ["88%", "90%", "92%", "95%"]},
{"n": 10, "stem": "The coefficient of coupling between two coils is 0.45. The first coil has an inductance of 75 mH and the second coil has an inductance of 105 mH. What is the mutual inductance between the coils?", "opts": ["3.54 mH", "7.88 mH", "39.9 mH", "189.3 mH"]},
{"n": 11, "stem": "Increasing the number of turns of wire on the secondary of a transformer will", "opts": ["increase the secondary current", "decrease the secondary current", "have no effect on the secondary current", "increase the primary current"]},
{"n": 12, "stem": "What is the turns ratio of the transformer needed to match a 1 kΩ source resistance to a 160 Ω load?", "opts": ["2.5:1", "0.4:1", "6.25:1", "16:1"]},
{"n": 13, "stem": "Internally, a computer's binary data are almost always transmitted on parallel channels, commonly referred to as the", "opts": ["parallel bus", "serial bus", "data bus", "memory bus"]},
{"n": 14, "stem": "Which bus is bidirectional?", "opts": ["Data bus", "Control bus", "Address bus", "Multiplexed bus"]},
{"n": 15, "stem": "Which type of programming is typically used for digital signal processors?", "opts": ["Assembly language", "Machine language", "C language", "Java language"]},
{"n": 16, "stem": "A microprocessor unit, a memory unit and an input/output unit form a", "opts": ["CPU", "compiler", "microcomputer", "ALU"]},
{"n": 17, "stem": "A signal is modulated to", "opts": ["reduce noise and interference", "allow channel assignment", "allow multiplexing or transmission of several messages over a single channel", "All of the above"]},
{"n": 18, "stem": "The analog television systems in use around the world are", "opts": ["NTSC", "PAL", "SECAM", "All of the above"]},
{"n": 19, "stem": "Which cellular mobile technology is used in Bhutan?", "opts": ["Global System for Mobile Communications (GSM)", "Code Division Multiple Access (CDMA)", "Both", "None of the above"]},
{"n": 20, "stem": "An AM demodulator can be implemented with a linear multiplier followed by a ________ filter.", "opts": ["low-pass", "high-pass", "band-pass", "band-stop"]},
{"n": 21, "stem": "Light may be propagated along a fiber-optic cable in which of the following modes?", "opts": ["Multi-mode step index", "Single-mode step index", "Multi-mode graded index", "All of the above"]},
{"n": 22, "stem": "The output spectrum of a ________ modulator includes upper-side and lower-side frequencies and the carrier frequency.", "opts": ["balanced", "standard amplitude", "both", "none of the above"]},
{"n": 23, "stem": "Amplitude modulation is a ________ process.", "opts": ["multiplication", "division", "sum/difference", "none"]},
{"n": 24, "stem": "A phase-locked loop (PLL) is a feedback circuit consisting of a", "opts": ["phase detector", "low-pass filter", "VCO", "All of the above"]},
{"n": 25, "stem": "In an analog-to-digital converter, the output of each comparator is connected to an input of a", "opts": ["decoder", "encoder", "multiplexer", "demultiplexer"]}
]"""

KEY = {
    1: ("a", "V = W/Q = 60 J/15 C = 4 V."),
    4: ("a", "A thermistor is a resistor whose resistance changes strongly with temperature."),
    6: ("c", "I = V/R: with R constant, the current rises in proportion to the voltage."),
    7: ("a", "P = I²R = (10⁻³)² × 470 = 0.47 mW, so the smallest standard rating, 1/4 W, is enough."),
    8: ("d", "Maximum power is transferred when the load resistance equals the source (internal) resistance."),
    9: ("b", "Pout = 18²/10 = 32.4 W; Pin = 120 × 0.3 = 36 W; η = 32.4/36 = 90%."),
    10: ("c", "M = k√(L1L2) = 0.45 × √(75 × 105) mH = 0.45 × 88.7 ≈ 39.9 mH."),
    12: ("a", "Zp/Zs = n²: n = √(1000/160) = √6.25 = 2.5, i.e. 2.5:1."),
    14: ("a", "Data flow both to and from the processor on the data bus; the address bus is driven only by the processor."),
    16: ("c", "A microprocessor (CPU) together with memory and input/output units makes a microcomputer."),
    17: ("d", "Modulation lets signals be shifted to suitable frequencies for antennas and channel assignment, allows multiplexing, and (with FM, digital schemes) can reduce the effect of noise and interference."),
    18: ("d", "The three analog colour TV standards were NTSC, PAL and SECAM."),
    20: ("a", "Multiplying the AM signal by a carrier-frequency signal gives the message at baseband plus components at 2fc, which a low-pass filter removes (product/synchronous detection)."),
    21: ("d", "Fibres are made as multimode step-index, single-mode step-index and multimode graded-index types."),
    22: ("b", "Standard (full-carrier) AM contains the carrier and both sidebands; a balanced modulator suppresses the carrier."),
    23: ("a", "AM multiplies the carrier by (1 + m × message), which produces the sum and difference (sideband) frequencies."),
    24: ("d", "A PLL is made of a phase detector, a low-pass (loop) filter and a voltage-controlled oscillator in a feedback loop."),
    25: ("b", "In a flash ADC the comparator outputs (thermometer code) feed a priority encoder, which gives the binary output."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "A transformer has 200 turns on the primary and 50 turns on the secondary. If 240 V ac is applied to the primary, the secondary voltage is", ["60 V", "960 V", "48 V", "120 V"], "a",
            "V2 = V1 × N2/N1 = 240 × 50/200 = 60 V (a 4:1 step-down transformer)."),
    new_mcq(2, T, "A microprocessor with a 16-bit address bus can directly address how many memory locations?", ["65,536", "16", "256", "1,048,576"], "a",
            "2¹⁶ = 65,536 locations (64 K); a 20-bit bus would address 2²⁰ = 1,048,576."),
    new_mcq(3, T, "Digital signal processors usually use separate memories and buses for program instructions and data so that an instruction and data can be fetched at the same time. This is called the", ["Harvard architecture", "von Neumann architecture", "pipelined bus architecture", "stack architecture"], "a",
            "The Harvard architecture (separate program and data memories) lets a DSP fetch an instruction and operands in one cycle, speeding up multiply-accumulate operations."),
    new_mcq(4, T, "Which multiple-access scheme is used in the downlink of 4G LTE mobile networks?", ["OFDMA", "FDMA with 200 kHz carriers", "TDMA", "Wideband CDMA"], "a",
            "LTE uses OFDMA in the downlink (and SC-FDMA in the uplink); 200 kHz FDMA/TDMA is GSM and WCDMA is 3G UMTS."),
    new_mcq(5, T, "A 5 V dc source is connected in series with a forward-biased silicon diode and a resistor. Using the constant-voltage (0.7 V) model of the diode, the voltage across the resistor is", ["4.3 V", "5.0 V", "0.7 V", "5.7 V"], "a",
            "The silicon diode drops about 0.7 V, so the resistor has 5 − 0.7 = 4.3 V across it."),
    new_mcq(6, T, "An inverting op-amp amplifier has an input resistor of 10 kΩ and a feedback resistor of 100 kΩ. Its voltage gain is", ["−10", "+10", "−11", "+11"], "a",
            "Inverting amplifier gain = −Rf/Rin = −100/10 = −10 (the non-inverting gain would be 1 + Rf/Rin = 11)."),
    new_mcq(7, T, "In a common-emitter BJT amplifier, the output voltage is phase-shifted from the input voltage by", ["180°", "0°", "90°", "45°"], "a",
            "A rise in base voltage raises the collector current, which lowers the collector voltage: the common-emitter stage inverts the signal (180°)."),
    new_mcq(8, T, "The hexadecimal number 2F is equal to the decimal number", ["47", "32", "215", "42"], "a",
            "2F₁₆ = 2 × 16 + 15 = 47."),
    new_mcq(9, T, "A carrier is amplitude modulated by a single 5 kHz tone. The bandwidth of the AM (double-sideband with carrier) signal is", ["10 kHz", "5 kHz", "2.5 kHz", "20 kHz"], "a",
            "The sidebands are at fc ± 5 kHz, so the bandwidth is 2 × 5 = 10 kHz."),
    saq(1, T, "What are the basic elements of a communication system? Explain with a diagram. (5 marks)",
        [("Block diagram: information source and input transducer → transmitter → channel (with noise) → receiver → output transducer → destination", 2),
         ("Transmitter: processes, encodes and modulates the message onto a carrier, amplifies it for the channel", 1), ("Channel: wire, cable, optical fibre or radio path; attenuates and distorts the signal; noise added", 1),
         ("Receiver: amplifies, filters, demodulates/decodes and recovers the message for the output transducer", 1)],
        """A communication system carries information from a source to a destination. Block diagram (described): information source → input transducer → transmitter → channel (noise added here) → receiver → output transducer → destination.
Information source and input transducer: the message (speech, video, data) is converted into an electrical signal, e.g. by a microphone or camera.
Transmitter: processes the signal (filtering, source and channel coding, multiplexing), modulates it onto a carrier suitable for the channel and amplifies it; for radio it feeds an antenna.
Channel: the medium between transmitter and receiver - wire pair, coaxial cable, optical fibre or free space (radio). It attenuates and distorts the signal and noise and interference are added.
Receiver: picks up the weak signal, amplifies and filters it, demodulates and decodes it, and recovers the original message as closely as possible.
Output transducer and destination: converts the electrical signal back into its original form, e.g. a loudspeaker or display, for the user."""),
    saq(2, T, "Answer both parts on modulation.\na) What is AM and FM? (2 marks)\nb) Describe a digital modulation. (3 marks)",
        [("a) AM: amplitude of the carrier varied in step with the message, frequency constant", 1), ("a) FM: frequency of the carrier varied with the message amplitude, amplitude constant; better noise immunity, wider bandwidth", 1),
         ("b) Digital modulation: digital (binary) data varies a carrier parameter in discrete steps - ASK, FSK, PSK (and QAM)", 1), ("b) Description of one scheme, e.g. BPSK: carrier phase 0° for 1 and 180° for 0; sketch/waveform", 1),
         ("b) Features: bandwidth, noise immunity, uses (e.g. PSK/QAM in Wi-Fi, LTE; FSK in modems/RFID)", 1)],
        """a) Amplitude modulation (AM): the amplitude of a high-frequency carrier is varied in proportion to the instantaneous amplitude of the message signal, while the carrier frequency stays constant; it is simple and needs a bandwidth of twice the highest message frequency, but it is sensitive to noise (used in MW/SW broadcasting and aircraft VHF radio).
Frequency modulation (FM): the frequency of the carrier is varied in proportion to the message amplitude, while the amplitude stays constant; it needs more bandwidth but gives much better noise immunity and audio quality (used in FM broadcasting at 88-108 MHz and two-way radio).
b) Digital modulation conveys digital (binary) data by changing a property of the carrier in discrete steps: amplitude (amplitude shift keying, ASK), frequency (frequency shift keying, FSK) or phase (phase shift keying, PSK); QAM changes both amplitude and phase.
Example - binary phase shift keying (BPSK): the carrier keeps a constant amplitude and frequency, and its phase is 0° for a binary 1 and 180° for a binary 0, i.e. s(t) = ±A cos(2πfct). The receiver compares the received phase with a reference (coherent detection) to recover the bits. BPSK is very robust against noise; QPSK carries 2 bits per symbol (four phases) in the same bandwidth, and higher-order QAM (16-QAM, 64-QAM) carries more bits per symbol at the cost of noise margin. Digital modulation is used in mobile networks (GSM GMSK, LTE QPSK/QAM), Wi-Fi, satellite and digital TV."""),
]

C2 = """CASE II
Explain the basic principle of cellular mobile networking. Outline the system and technologies involved in providing cellular mobile service. Explain with a block diagram how the signal is processed to connect two subscribers. Your answer should present modulation, processing and transmission with the right choice of radio spectrum."""


def it(q, m, kp, mod): return (q, m, kp, mod)


Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. Explain the basic principle of cellular mobile networking.", 15,
       [("Service area divided into small cells (hexagonal model), each served by a low-power base station", 3), ("Frequency reuse: a cluster of N cells shares the total spectrum; the same channels are reused in distant cells (reuse distance D = R√(3N)); co-channel interference controlled", 4),
        ("Capacity increase by cell splitting and sectoring; small cells in dense areas, large cells in rural areas", 3), ("Handover (handoff) as the user moves between cells; location management/paging; mobility and roaming", 3), ("Neat diagram of a cell cluster and reuse pattern", 2)],
       """A single high-power transmitter can serve only a limited number of users with the spectrum available. Cellular networking divides the service area into many small areas called cells (drawn as hexagons), each served by its own low-power base station (cell site) with a subset of the available channels.
Frequency reuse: the total spectrum is divided among a cluster of N cells (e.g. N = 3, 4, 7); the same set of channels is reused in cells of other clusters that are far enough apart. The reuse distance D = R√(3N) (R = cell radius) keeps co-channel interference acceptable (the C/I ratio depends on D/R). Reuse is what multiplies the capacity of the system.
Capacity growth: when traffic grows, large cells are split into smaller ones (cell splitting) and omnidirectional cells are divided into 120° sectors, so more channels are available per km²; dense towns get small cells, rural areas large cells.
Mobility: as a user moves from one cell to another, the call is transferred to the new cell's channel without interruption (handover/handoff), decided by measured signal strength and quality. The network keeps track of each subscriber's location area so that incoming calls can be paged, and roaming lets users work on other networks.
(Diagram: a 7-cell cluster of hexagons labelled with channel groups A-G repeated across the area.)"""),
    it("2. Outline the system and technologies involved in providing cellular mobile service.", 15,
       [("Mobile station (handset + SIM/USIM)", 2), ("Radio access network: base transceiver stations/NodeB/eNodeB with towers and antennas, base station controllers/RNC; backhaul by microwave or fibre", 4),
        ("Core network: MSC/MSC server, HLR/VLR (HSS), AuC, EIR, SMSC; packet core (SGSN/GGSN, LTE EPC: MME, S-GW, P-GW); gateway to PSTN, internet and other operators", 5),
        ("Technologies/generations: 2G GSM (TDMA/FDMA, GMSK), GPRS/EDGE, 3G UMTS (WCDMA)/HSPA, 4G LTE (OFDMA, MIMO), 5G NR; OSS/billing, power and tower infrastructure", 4)],
       """A cellular mobile service is built from three main parts, plus support systems.
1. Mobile station: the handset with its SIM/USIM card, which holds the subscriber identity (IMSI) and security keys.
2. Radio access network: base stations - BTS in GSM, NodeB in 3G, eNodeB in 4G, gNB in 5G - with antennas on towers or rooftops, radio units, power systems (grid, batteries, generator or solar) and controllers (BSC in GSM, RNC in 3G; in LTE the control is in the eNodeB). Base stations are linked to the core by backhaul over optical fibre or microwave links.
3. Core network: circuit-switched core with the mobile switching centre (MSC) for calls, the home and visitor location registers (HLR/VLR - in LTE the HSS) for subscriber data and location, the authentication centre (AuC) and equipment identity register (EIR), and the SMS centre; packet core for data (SGSN/GGSN in 2.5G/3G; the LTE evolved packet core with MME, serving and PDN gateways), with gateways to the PSTN, the internet and other operators (interconnection, roaming).
Technologies: 2G GSM (FDMA/TDMA, 200 kHz carriers, 8 time slots, GMSK modulation) with GPRS/EDGE for data; 3G UMTS using WCDMA (5 MHz carriers) and HSPA; 4G LTE (OFDMA downlink, SC-FDMA uplink, MIMO, QPSK-256QAM, all-IP with VoLTE); and 5G NR. Support systems: operation and maintenance (OSS/NMS), billing and customer care, spectrum licences and tower infrastructure."""),
    it("3. Explain with a block diagram how the signal is processed to connect two subscribers. Your answer should present modulation, processing and transmission with the right choice of radio spectrum.", 20,
       [("Call set-up: caller's handset requests a channel, authentication, MSC/core finds the called subscriber (HLR/VLR), pages the called handset, assigns channels, connects the path", 4),
        ("Transmitter chain: microphone → ADC (sampling, quantising) → speech coder → channel coding and interleaving → ciphering → burst formatting/multiplexing → digital modulation (GMSK/QPSK/QAM-OFDM) → up-conversion, power amplifier → antenna", 5),
        ("Transmission path: uplink radio to the base station → backhaul → core switching → backhaul → base station → downlink radio to the called handset", 3),
        ("Receiver chain: antenna → RF filter/LNA → down-conversion → demodulation/equalisation → deciphering → de-interleaving and channel decoding → speech decoder → DAC → loudspeaker", 4),
        ("Spectrum choice: low bands (700/800/900 MHz) for coverage in mountains and rural areas, mid bands (1800/2100 MHz and above) for capacity in towns; paired uplink/downlink bands (FDD), licensed by the regulator; neat block diagram", 4)],
       """Block diagram (described): Subscriber A handset [microphone → ADC → speech encoder → channel encoder/interleaver → cipher → modulator → RF up-converter and power amplifier → antenna] → uplink radio → base station A [receiver, demodulator, decoder] → backhaul (fibre/microwave) → core network (MSC or packet core, HLR/VLR) → backhaul → base station B [encoder, modulator, transmitter] → downlink radio → Subscriber B handset [antenna → LNA and down-converter → demodulator/equaliser → decipher → channel decoder → speech decoder → DAC → loudspeaker].
Call set-up: A's handset sends a channel request on the random-access channel; the network authenticates it (SIM keys, AuC) and starts ciphering; the dialled number goes to the MSC, which asks the HLR where B is, pages B in its location area through the base stations there, assigns traffic channels to both and connects the path. During the call, power control and handover keep the link good.
Processing and modulation at the transmitter: the voice is filtered and sampled at 8 kHz, quantised and compressed by a speech codec (e.g. 13 kbit/s in GSM, AMR, or VoLTE codecs); channel coding (convolutional/turbo codes) and interleaving add protection against fading; the bits are ciphered and formatted into bursts or resource blocks and multiplexed with other users (TDMA time slots, CDMA codes or OFDMA subcarriers). Digital modulation then puts the bits on the carrier: GMSK in GSM, QPSK in WCDMA, QPSK to 256-QAM on OFDM subcarriers in LTE. The signal is up-converted to the radio frequency, amplified and radiated.
Transmission: the uplink and downlink use separate paired frequency bands (FDD) or time slots (TDD); between the base stations and the core the traffic travels over fibre or microwave backhaul.
Receiver: the antenna and RF filter select the band, a low-noise amplifier boosts the weak signal, it is down-converted, then demodulated with channel estimation and equalisation to undo multipath, deciphered, de-interleaved and error-corrected, decoded back to speech samples, converted to analogue and played through the loudspeaker.
Right choice of spectrum: lower bands (700, 800, 900 MHz) travel further and penetrate buildings and valleys better, so they suit coverage of mountainous and rural areas with few towers; higher bands (1800, 2100, 2300/2600 MHz, and 3.5 GHz for 5G) give wider channels and more capacity for towns but shorter range. Typical channel widths: GSM 200 kHz, WCDMA 5 MHz, LTE 1.4-20 MHz. The bands and channel plan are licensed by the national regulator in line with the ITU allocations."""),
])

PATTERN = STANDARD
