"""ME Technical Paper III (Subject Specialisation Paper), Electronics and Communication Engineering, BCSE 2023 - real paper (PDF
sent by the founder, 29 Nov 2026). Standard pattern, same as the 2025 paper (the latest), so it is ADDED to the paper's pattern.
Each case study (one 50-mark task in the paper) is set out as the parts it asks for.
Repeat (not loaded again; year 2023 recorded: supabase/data/me_technical3_repeats_2023_r1.sql): MCQ 10 (purpose of a diode).
Replaced by new MCQs (marked new): 1 (asks for the technology used with Bluetooth speakers but Bluetooth is not an option),
15 (DSP 'paradigm': more than one defensible), 17 (both i and j denote the square root of -1), 23 (frequency and wavelength
both determine colour), 24 (MOSFETs, not the listed devices, are the usual high-frequency switches).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2023, batch 1"
GROUP_TAG = "ece2023"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "electronics-communication-engineering"
ADDS_TO_PAPER = True  # 2025 is the latest ECE paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2023 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Electronics and Communication Engineering"

MCQ = r"""[
{
"n": 1,
"stem": "Which wireless communication standard is commonly used for short-range data exchange between devices like smartphones and Bluetooth speakers?",
"opts": [
"Wi-Fi",
"4G LTE",
"NFC (Near Field Communication)",
"GPS"
]
},
{
"n": 2,
"stem": "What does the abbreviation \"FPGA\" stand for in the context of electronics and digital design?",
"opts": [
"Fast Processor Graphics Array",
"Field-Programmable Gate Array",
"Frequency Phase Gain Amplifier",
"Fully Programmable General Adapter"
]
},
{
"n": 3,
"stem": "Which component is used to amplify electronic signals?",
"opts": [
"Resistor",
"Diode",
"Transistor",
"Capacitor"
]
},
{
"n": 4,
"stem": "Which of the following is a digital modulation technique commonly used in wireless communication?",
"opts": [
"AM (Amplitude Modulation)",
"FM (Frequency Modulation)",
"PSK (Phase Shift Keying)",
"PM (Phase Modulation)"
]
},
{
"n": 5,
"stem": "What type of semiconductor material is typically used in the base region of a bipolar junction transistor (BJT)?",
"opts": [
"N-type",
"P-type",
"Insulator",
"Superconductor"
]
},
{
"n": 6,
"stem": "What is the Nyquist theorem primarily concerned with in signal processing?",
"opts": [
"Signal-to-noise ratio",
"Frequency modulation",
"Sampling rate",
"Amplitude modulation"
]
},
{
"n": 7,
"stem": "What is the Fourier Transform used for in signal processing?",
"opts": [
"To convert digital signals to analog signals",
"To analyze a signal in the frequency domain",
"To amplify weak signals",
"To demodulate AM signals"
]
},
{
"n": 8,
"stem": "Which of the following is a common modulation technique used in mobile cellular communication?",
"opts": [
"Frequency Modulation (FM)",
"Amplitude Modulation (AM)",
"Phase Modulation (PM)",
"Quadrature Amplitude Modulation (QAM)"
]
},
{
"n": 9,
"stem": "In an electrical circuit, what is the function of a resistor?",
"opts": [
"To store electrical energy",
"To amplify signals",
"To provide a path for current flow and control resistance",
"To convert AC to DC voltage"
]
},
{
"n": 10,
"stem": "What is the primary purpose of a diode in a circuit?",
"opts": [
"To amplify signals",
"To store electrical energy",
"To control resistance",
"To allow current to flow in one direction only"
]
},
{
"n": 11,
"stem": "In a typical operational amplifier (op-amp), which input is considered the inverting input?",
"opts": [
"Non-inverting input (+)",
"Inverting input (-)",
"Output",
"Ground (GND)"
]
},
{
"n": 12,
"stem": "In which programming language is the Arduino development environment primarily used for embedded electronics projects?",
"opts": [
"Python",
"C++",
"Java",
"Ruby"
]
},
{
"n": 13,
"stem": "Which of the following is an example of a high-level programming language commonly used in signal processing and communication systems?",
"opts": [
"Assembly language",
"C",
"Binary code",
"Machine language"
]
},
{
"n": 14,
"stem": "In Python, which library is commonly used for numerical and scientific computing tasks, making it useful in electronics and communications applications?",
"opts": [
"NumPy",
"matplotlib",
"TensorFlow",
"Django"
]
},
{
"n": 15,
"stem": "Which programming paradigm is often used in digital signal processing (DSP) algorithms to manipulate discrete signals?",
"opts": [
"Object-Oriented Programming (OOP)",
"Functional Programming",
"Procedural Programming",
"Logic Programming"
]
},
{
"n": 16,
"stem": "Which programming language is widely used for developing Android applications, including those related to communications?",
"opts": [
"Swift",
"Java",
"C#",
"Ruby"
]
},
{
"n": 17,
"stem": "In the context of complex numbers, what is the square root of -1 often denoted as?",
"opts": [
"j",
"π",
"e",
"i"
]
},
{
"n": 18,
"stem": "What mathematical concept is used to describe the rate of change of a signal with respect to time in calculus?",
"opts": [
"Derivative",
"Integral",
"Limit",
"Exponent"
]
},
{
"n": 19,
"stem": "In communication systems, which mathematical transform is commonly used to analyse and manipulate signals in the frequency domain?",
"opts": [
"Fourier Transform",
"Laplace Transform",
"Taylor Series",
"Differential Equation"
]
},
{
"n": 20,
"stem": "Which of the following is NOT an electromagnetic wave?",
"opts": [
"Visible light",
"Sound waves",
"Radio waves",
"X-rays"
]
},
{
"n": 21,
"stem": "What is the speed of electromagnetic waves (such as light) in a vacuum?",
"opts": [
"3,000,000 meters per second",
"299,792,458 meters per second",
"186,000 miles per hour",
"30,000 kilometers per second"
]
},
{
"n": 22,
"stem": "In which part of the electromagnetic spectrum are microwaves typically found?",
"opts": [
"Infrared",
"Ultraviolet",
"Radio",
"X-ray"
]
},
{
"n": 23,
"stem": "Which property of an electromagnetic wave is responsible for determining its color in the visible spectrum?",
"opts": [
"Frequency",
"Wavelength",
"Amplitude",
"Speed"
]
},
{
"n": 24,
"stem": "Which type of power semiconductor device is typically used for high-frequency switching applications?",
"opts": [
"Diode",
"Thyristor",
"IGBT",
"BJT"
]
},
{
"n": 25,
"stem": "In a buck converter, the output voltage is _____ than the input voltage.",
"opts": [
"Higher",
"Lower",
"Equal to",
"Unpredictable"
]
},
{
"n": 26,
"stem": "Which of the following is a common application of a flyback converter?",
"opts": [
"Voltage regulation",
"Current amplification",
"Isolation and voltage conversion",
"Power factor correction"
]
},
{
"n": 27,
"stem": "What is the main advantage of using pulse-width modulation (PWM) in power electronics?",
"opts": [
"Reduced switching losses",
"Lower output voltage",
"Decreased efficiency",
"Increased EMI"
]
},
{
"n": 28,
"stem": "Which of the following communication technologies is commonly used for remote control and automation in power electronics systems?",
"opts": [
"Bluetooth",
"Zigbee",
"NFC",
"GPS"
]
},
{
"n": 29,
"stem": "What is the main advantage of using optical fibers for communication over traditional copper wires?",
"opts": [
"Lower cost",
"Slower data transmission",
"Immunity to electromagnetic interference",
"Limited bandwidth"
]
},
{
"n": 30,
"stem": "Which modulation scheme is commonly used in Wi-Fi (IEEE 802.11) communication?",
"opts": [
"AM",
"FM",
"ASK",
"OFDM"
]
}
]"""
KEY = {
    2: ("b", "FPGA = Field-Programmable Gate Array."), 3: ("c", "A transistor amplifies signals."), 4: ("c", "PSK is a digital modulation; AM, FM and PM are analogue."),
    5: ("b", "In the common NPN transistor the base is p-type."), 6: ("c", "The Nyquist theorem sets the minimum sampling rate (twice the highest frequency)."),
    7: ("b", "The Fourier transform shows a signal's frequency content."), 8: ("d", "QAM is widely used in 4G/5G mobile systems."),
    9: ("c", "A resistor limits (controls) current by its resistance."), 
    11: ("b", "The inverting input is marked (-)."), 12: ("b", "Arduino sketches are written in C/C++."), 13: ("b", "C is a high-level language widely used in DSP and communications."),
    14: ("a", "NumPy is the core numerical computing library."), 16: ("b", "Java (and Kotlin) is used for Android apps."),
    18: ("a", "The derivative is the rate of change."), 19: ("a", "The Fourier transform moves signals to the frequency domain."),
    20: ("b", "Sound is a mechanical (pressure) wave, not electromagnetic."), 21: ("b", "c = 299,792,458 m/s."),
    22: ("c", "Microwaves (about 300 MHz-300 GHz) are the high-frequency end of the radio region."), 25: ("b", "A buck converter steps voltage down."),
    26: ("c", "Flyback converters give isolated voltage conversion (e.g. chargers)."), 27: ("a", "PWM switches devices fully on/off, keeping losses low and allowing efficient control."),
    28: ("b", "Zigbee is a low-power wireless protocol for monitoring and control."), 29: ("c", "Optical fibre is immune to electromagnetic interference."),
    30: ("d", "Wi-Fi (802.11a/g/n/ac/ax) uses OFDM."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "Which wireless standard is most commonly used to connect a smartphone to a wireless speaker or earphones over a few metres?", ["Bluetooth", "GPS", "4G LTE", "Satellite"], "a", "Bluetooth is the standard short-range link for audio accessories."),
    new_mcq(2, T, "In digital signal processing, the Fast Fourier Transform (FFT) is mainly used to", ["compute the discrete Fourier transform efficiently", "amplify analogue signals", "convert AC to DC", "encrypt data"], "a",
            "The FFT computes the DFT in O(N log N) operations."),
    new_mcq(3, T, "A complex impedance Z = 3 + j4 ohms has a magnitude of", ["5 ohms", "7 ohms", "1 ohm", "12 ohms"], "a", "|Z| = √(3² + 4²) = 5 Ω."),
    new_mcq(4, T, "The wavelength of a 300 MHz radio wave in free space is", ["1 m", "10 m", "0.1 m", "3 m"], "a", "λ = c/f = 3×10⁸ / 3×10⁸ = 1 m."),
    new_mcq(5, T, "Which power semiconductor device is most widely used for high-frequency switching (hundreds of kHz) in switch-mode power supplies?", ["Power MOSFET", "Thyristor (SCR)", "TRIAC", "Rectifier diode"], "a",
            "MOSFETs switch fast with low drive power; thyristors and TRIACs are for low-frequency AC control."),
    saq(1, T, "What is attenuation? Explain its effect on signals in relation to frequency and its measurement units.",
        [("Definition: loss of signal power/ amplitude as it travels through a medium", 1.5), ("Frequency: attenuation generally increases with frequency (copper skin effect, dielectric loss; radio path loss, rain fade); fibre has low-loss windows", 2),
         ("Units: decibels (dB), dB per km/ per 100 m; formula 10 log10(P_in/P_out); need for amplifiers/ repeaters", 1.5)],
        "Attenuation is the reduction in signal strength (power or amplitude) as a signal travels through a medium such as copper cable, optical fibre or air, caused by resistance, absorption, scattering and spreading. It usually increases with frequency: in copper the skin effect and dielectric losses rise at higher frequencies, and radio signals suffer more path loss and rain fade at higher frequencies, so high-frequency signals need repeaters more often (optical fibre has low-loss windows at 1310 and 1550 nm). Attenuation is measured in decibels: A(dB) = 10 log10(P_in/P_out), usually quoted per unit length (dB/km). Excessive attenuation lowers the signal-to-noise ratio and causes errors, so amplifiers or repeaters are used."),
    saq(2, T, "Explain multiplexing and its importance to communication networks.",
        [("Definition: combining several signals to share one channel/ medium; demultiplexing at receiver", 1.5), ("Types: FDM, TDM, WDM, CDM (OFDM)", 1.5), ("Importance: efficient bandwidth use, lower cost, more users/ capacity, backbone networks", 2)],
        "Multiplexing combines several signals so that they share a single communication channel, and a demultiplexer separates them at the receiver. Main types: frequency-division (FDM, each signal a different frequency band, e.g. radio, cable TV), time-division (TDM, each signal a time slot, e.g. digital telephone trunks), wavelength-division (WDM, different light wavelengths in one fibre) and code-division (CDMA). It is important because it uses expensive bandwidth and cables efficiently, reduces cost per user, increases capacity and makes large backbone and mobile networks possible."),
    saq(3, T, "Explain modem and its usage in networks.",
        [("MODEM = modulator-demodulator: converts digital data to analogue signals for the line and back", 2), ("Types: dial-up, DSL, cable, fibre ONT, wireless/ 4G modems", 1.5), ("Usage: connects homes/ offices to ISP/ internet, often combined with router/ Wi-Fi", 1.5)],
        "A modem (modulator-demodulator) converts the digital data of a computer into a signal suited to the transmission medium (modulation) and converts the received signal back into digital data (demodulation). Examples are dial-up and DSL modems over telephone lines, cable modems, fibre optical network terminals and 4G/5G wireless modems. In networks the modem links a home or office network to the internet service provider; today it is often combined with a router and Wi-Fi access point."),
    saq(4, T, "Differentiate analog and digital communication channels.",
        [("Analog: continuous signals, noise adds directly and accumulates, amplifiers amplify noise", 2), ("Digital: discrete (binary) signals, regeneration with repeaters, error detection/ correction, encryption, compression", 2), ("Bandwidth/ examples (AM/FM radio vs digital mobile/ internet)", 1)],
        "Analog channels carry continuous signals whose amplitude, frequency or phase varies smoothly (e.g. AM/FM radio, old telephone lines); noise and distortion add to the signal and accumulate, and amplifiers boost noise too. Digital channels carry discrete symbols (bits); repeaters regenerate clean pulses, error detection and correction, encryption and compression are possible and different services can be integrated, though they may need more bandwidth and synchronisation (e.g. mobile networks, internet, digital TV)."),
]
C1 = """CASE I
Digital currency such as bitcoins are one of the new developments in the country and as an electronic engineer discuss how it was initially invented, its differences and similarities in comparison to traditional money."""
C2 = """CASE II
AI is taking the world by storm. What do you know about AI? Explain its use cases with pros and cons."""
Q += case("ece2023", 1, T, C1, items=[
    ("1. Discuss how digital currency (Bitcoin) was initially invented and how it works.", 20,
     [("Origin: 2008 white paper by 'Satoshi Nakamoto' after the financial crisis; network launched 2009 (genesis block)", 6), ("Technology: blockchain (distributed ledger), cryptographic hashing, public/private keys, peer-to-peer network", 7), ("Mining/ proof-of-work, limited supply (21 million), decentralised; Bhutan context (e.g. Bhutan's Bitcoin mining with hydropower)", 7)],
     "Bitcoin was proposed in 2008 by the pseudonymous 'Satoshi Nakamoto' in the paper 'Bitcoin: A Peer-to-Peer Electronic Cash System', partly in response to the global financial crisis; the network started in January 2009 with the genesis block. It runs on a blockchain: a public, distributed ledger copied on thousands of computers. Transactions are signed with private keys and verified by the network; miners bundle them into blocks and compete to solve a proof-of-work puzzle using cryptographic hashing (SHA-256), and each block links to the previous one so records cannot easily be changed. Supply is capped at 21 million coins. Bhutan itself has invested in Bitcoin mining powered by hydropower."),
    ("2. Explain the differences between digital currency and traditional money.", 15,
     [("Issuer/ control: decentralised vs central bank (RMA) and government", 4), ("Form: purely digital, cryptographic vs notes/ coins and bank deposits", 3), ("Regulation, legal tender, volatility, anonymity, irreversibility, supply rule vs monetary policy", 8)],
     "Digital currencies like Bitcoin are decentralised - no central bank issues or controls them - whereas traditional money (the ngultrum) is issued by the Royal Monetary Authority and backed by the state as legal tender. Bitcoin exists only as entries on a blockchain secured by cryptography; traditional money exists as notes, coins and bank deposits. Bitcoin's supply follows a fixed rule, while central banks adjust money supply. Bitcoin prices are highly volatile, transactions are pseudonymous and irreversible, and regulation is limited; traditional money is stable, regulated, and protected by banking laws and consumer safeguards."),
    ("3. Explain the similarities between digital currency and traditional money.", 15,
     [("Both act as medium of exchange, unit of account (to a degree), store of value", 6), ("Both rely on trust/ acceptance by users; can be transferred electronically, divisible", 5), ("Both need security against fraud and are affected by supply and demand", 4)],
     "Both can be used as a medium of exchange to buy goods and services, both can serve (to varying degrees) as a store of value and unit of account, and both are divisible into small units. Both depend on trust and acceptance by users. Both can be transferred electronically, need protection against fraud and theft, and their value is influenced by supply and demand."),
])
Q += case("ece2023", 2, T, C2, items=[
    ("1. What do you know about Artificial Intelligence (AI)? Explain its main types and techniques.", 15,
     [("Definition: machines performing tasks needing human intelligence - learning, reasoning, perception, language", 5), ("Types: narrow vs general AI; machine learning, deep learning/ neural networks, NLP, computer vision, generative AI", 6), ("How it works: data, training models, inference", 4)],
     "Artificial Intelligence is the ability of computer systems to perform tasks that normally need human intelligence, such as learning, reasoning, recognising speech and images, and understanding language. Today's systems are 'narrow' AI, built for specific tasks; general AI remains a goal. Key techniques are machine learning (systems learn patterns from data), deep learning with neural networks, natural language processing, computer vision and generative AI such as large language models. They are trained on large data sets and then used to make predictions or generate content."),
    ("2. Explain the use cases of AI, especially in electronics and communication.", 20,
     [("Telecom: network optimisation, predictive maintenance, traffic forecasting, fraud detection, chatbots", 7), ("Electronics/ signal processing: image/ speech recognition, smart devices, IoT, chip design, autonomous systems", 7), ("Other sectors with Bhutan examples: health diagnosis, agriculture, education, government services", 6)],
     "In telecommunications AI optimises networks, predicts congestion and equipment failure, detects fraud and powers customer chatbots. In electronics and signal processing it enables speech and image recognition, noise cancellation, smart home and IoT devices, driver assistance and autonomous drones, and even helps design chips. Elsewhere it supports medical image diagnosis, crop disease detection for farmers, personalised learning, translation and digital government services - useful for Bhutan's digital transformation."),
    ("3. Discuss the pros and cons of AI.", 15,
     [("Pros: efficiency/ automation, accuracy, 24/7 service, data insights, new jobs and services", 6), ("Cons: job displacement, bias, privacy, misinformation/ deepfakes, cost, energy, lack of transparency, security", 6), ("Balanced conclusion: regulation, ethics, skills", 3)],
     "Pros: automates repetitive tasks, increases speed and accuracy, provides round-the-clock services, finds insights in large data, and creates new products and jobs. Cons: can replace some jobs, may be biased or opaque, threatens privacy, enables misinformation and deepfakes, needs costly infrastructure, data and energy, and can be misused for cyber attacks. With good regulation, ethical guidelines and skills training, the benefits can be gained while managing the risks."),
])
PATTERN = STANDARD
