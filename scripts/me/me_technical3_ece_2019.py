"""ME Technical Paper III (Subject Specialisation Paper), Electronics and Communication Engineering, BCSE 2019 - real paper (PDF
sent by the founder), held on 13 October 2019. Standard pattern, same as the 2025 paper (the latest), so it is ADDED to the pattern.
Figures cropped from the paper: MCQ 2 (switch), MCQ 5 (CMOS gate), MCQ 26 (the four symbols; options are typed as 'Symbol a-d in
the figure'). The option text of MCQ 26 was missing in the automatic parse and was read from the PDF.
Replaced by new MCQs (marked new): 8 (source coding: compressing, digitising and A/D conversion are all part of it in different
books), 13 (not a scripting language: HTML and XML are both markup languages), 19 (main features of a receiver: vague),
20 (satellite as a repeater: the printed options overlap), 22 (geosynchronous satellite: it need not be circular or equatorial).
Repeats (already in the bank, not loaded again; to be recorded as 2019 appearances): MCQ 21 (radio broadcasting is an example
of) and short answer 4 (explain multiplexing and attenuation: two live questions, one on multiplexing, one on attenuation).
Part I therefore has 29 MCQs and Part II 3 short answers, not padded.
Re-laid to the 2025 layout: the paper gives no marks for the two case studies (50 each). Case I (one design task) is set out as
three parts (20/15/15 split by Claude); Case II (five items) is 10 marks each. Each case totals 50.
The MCQ 5 gate is read as a CMOS NOR gate (two p-MOS in series to VDD, two n-MOS in parallel to ground).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2019, batch 1"
GROUP_TAG = "ece2019"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "electronics-communication-engineering"
ADDS_TO_PAPER = True  # 2025 is the latest ECE paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2019 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Electronics and Communication Engineering"
IMG = "/papers/me/tech3-ece-2019-"

MCQ = r"""[
{
"n": 1,
"stem": "Which circuit is called as regenerative repeaters?",
"opts": [
"Analog circuits",
"Digital circuits",
"Amplifiers",
"A/D converters"
]
},
{
"n": 2,
"stem": "What type of switch is this?",
"opts": [
"Push button",
"SPST",
"DPDT",
"SPDT"
]
},
{
"n": 3,
"stem": "What transmission medium is best suited for high-capacity and minimal interference?",
"opts": [
"Coaxial cable",
"Twisted pair copper wire.",
"Satellite",
"Optical Fiber"
]
},
{
"n": 4,
"stem": "What are the advantages of digital circuits?",
"opts": [
"Less noise",
"Less interference",
"More flexible",
"All of the above."
]
},
{
"n": 5,
"stem": "The circuit shown in the figure represents _________ gate.",
"opts": [
"AND",
"NAND",
"OR",
"NOR"
]
},
{
"n": 6,
"stem": "How many bytes does a gigabyte have?",
"opts": [
"1 million bytes",
"10 million bytes",
"1 billion bytes",
"10 billion bytes"
]
},
{
"n": 7,
"stem": "What is the ASCII value of space?",
"opts": [
"32",
"48",
"96",
"65"
]
},
{
"n": 8,
"stem": "Source coding block is used for",
"opts": [
"Compressing",
"Digitizing",
"A/D conversion",
"All of the above"
]
},
{
"n": 9,
"stem": "The range of frequencies of significant amplitude centered around a resonant frequency is called the _________________.",
"opts": [
"signal-to-noise ratio",
"bandwidth",
"quality factor",
"carrier frequency"
]
},
{
"n": 10,
"stem": "Digital communication _______________ to environmental changes?",
"opts": [
"is less sensitive",
"is more sensitive",
"does not depend",
"None of the above."
]
},
{
"n": 11,
"stem": "The most commonly used semiconductor material is",
"opts": [
"Silicon.",
"Germanium.",
"mixture of Silicon and Germanium.",
"None of the above."
]
},
{
"n": 12,
"stem": "Primary batteries, unlike secondary batteries, may be",
"opts": [
"charged once.",
"used once.",
"recharged over and over.",
"stored indefinitely."
]
},
{
"n": 13,
"stem": "Which of the following is not a scripting language?",
"opts": [
"HTML",
"XML",
"Postscript",
"Javascript"
]
},
{
"n": 14,
"stem": "Advantages of digital communication are",
"opts": [
"easy multiplexing.",
"easy processing.",
"reliable.",
"All of the above."
]
},
{
"n": 15,
"stem": "Which material may also be considered a semiconductor element?",
"opts": [
"Carbon",
"Ceramic",
"Mica",
"Argon"
]
},
{
"n": 16,
"stem": "Examples of digital communication are",
"opts": [
"ISDN",
"Modems",
"Cellular phone",
"All of the above."
]
},
{
"n": 17,
"stem": "The interval of frequencies outside which the spectrum is zero is called as ________.",
"opts": [
"null to null bandwidth",
"normalized bandwidth",
"absolute bandwidth",
"None of the above"
]
},
{
"n": 18,
"stem": "AI stands for",
"opts": [
"Atomic Interference",
"Artificial Intelligence",
"Automatic Intelligence",
"Artificial Interference"
]
},
{
"n": 19,
"stem": "What are the main features of a receiver?",
"opts": [
"Synchronization",
"Multiple parallel receiver chain.",
"Synchronization and Multiple parallel receiver chain.",
"None of the above."
]
},
{
"n": 20,
"stem": "A communication satellite is a repeater between",
"opts": [
"a transmitting station and a receiving station.",
"a transmitting station and many receiving station.",
"many transmitting station and many receiving station.",
"None of the above."
]
},
{
"n": 21,
"stem": "Radio broadcasting is a familiar example of",
"opts": [
"space multiplexing.",
"time multiplexing.",
"frequency multiplexing.",
"None of the above."
]
},
{
"n": 22,
"stem": "A geosynchronous satellite",
"opts": [
"has the same period as that of the earth.",
"has a circular orbit.",
"rotates in the equatorial plane.",
"has all of the above."
]
},
{
"n": 23,
"stem": "Ground wave communication occurs in",
"opts": [
"low frequency band.",
"medium frequency band.",
"low and medium frequency band.",
"None of the above."
]
},
{
"n": 24,
"stem": "A signal can be recovered from its sample by using",
"opts": [
"low pass filter.",
"high pass filter.",
"band pass filter.",
"band stop filter."
]
},
{
"n": 25,
"stem": "In the digital communication system, signals in different frequency bands are",
"opts": [
"Orthogonal.",
"Non orthogonal.",
"Orthogonal and Non orthogonal.",
"None of the above."
]
},
{
"n": 26,
"stem": "The battery symbol is (symbols a to d are shown in the figure)",
"opts": [
"Symbol a in the figure",
"Symbol b in the figure",
"Symbol c in the figure",
"Symbol d in the figure"
]
},
{
"n": 27,
"stem": "The causes for error performance degradation in communication systems are",
"opts": [
"interference.",
"electrical noise.",
"effect of filtering.",
"All of the above."
]
},
{
"n": 28,
"stem": "Which of the following diodes is operated in reverse bias mode?",
"opts": [
"P-N junction",
"Zener",
"Tunnel",
"None of the above."
]
},
{
"n": 29,
"stem": "An Atom’s atomic number is determined by the number of",
"opts": [
"neutron minus proton.",
"protons.",
"neutrons.",
"electrons."
]
},
{
"n": 30,
"stem": "A computer communication technology that provides a way to interconnect multiple computers across short distance is",
"opts": [
"Local Area Network.",
"Wide Area Network.",
"Metropolitan Area Network.",
"Wireless Network."
]
}
]"""

KEY = {
    1: ("b", "Digital signals can be regenerated (reshaped and retimed) by repeaters, so noise does not accumulate."),
    2: ("d", "One pole that can be thrown to either of two contacts is a single-pole double-throw (SPDT) switch."),
    3: ("d", "Optical fibre has very large bandwidth and is immune to electromagnetic interference."),
    4: ("d", "Digital circuits are less affected by noise and interference and are flexible (easy to process, store and multiplex)."),
    5: ("d", "Two p-MOS transistors in series to VDD and two n-MOS in parallel to ground: the output is low if either input is high - a NOR gate."),
    6: ("c", "1 gigabyte = 10⁹ bytes (1 billion) in SI usage."),
    7: ("a", "The ASCII code of the space character is 32 (decimal)."),
    9: ("b", "The band of frequencies around the resonant frequency with significant amplitude is the bandwidth."),
    10: ("a", "Digital signals are less sensitive to environmental changes (noise, temperature) than analogue ones."),
    11: ("a", "Silicon is the most widely used semiconductor material."),
    12: ("b", "Primary cells are not rechargeable: they are used once."),
    14: ("d", "Digital communication allows easy multiplexing, easy processing and reliable transmission."),
    15: ("a", "Carbon (a group IV element) is a semiconductor in forms such as diamond; ceramic and mica are insulating compounds, argon is a gas."),
    16: ("d", "ISDN, modems and cellular phones are all examples of digital communication."),
    17: ("c", "Absolute bandwidth is the interval of frequencies outside which the spectrum is zero."),
    18: ("b", "AI = Artificial Intelligence."),
    23: ("c", "Ground (surface) wave propagation is used at low and medium frequencies (up to about 2-3 MHz)."),
    24: ("a", "An ideal low-pass filter recovers a band-limited signal from its samples."),
    25: ("a", "Signals in non-overlapping frequency bands are orthogonal."),
    26: ("b", "Symbol b is a battery (cells drawn as long and short plates); a is the earth, c a resistor and d a capacitor."),
    27: ("d", "Interference, electrical noise and filtering effects (inter-symbol interference) all degrade error performance."),
    28: ("b", "A Zener diode is normally operated in the reverse-bias breakdown region."),
    29: ("b", "Atomic number = number of protons."),
    30: ("a", "A Local Area Network connects computers over a short distance (a building or campus)."),
}
FIX = {2: {"image": IMG + "switch.png"}, 5: {"image": IMG + "cmos.png"}, 26: {"image": IMG + "symbols.png"}}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "In a digital communication system, the block that removes redundancy from the message so that fewer bits are sent is the",
            ["source encoder", "channel encoder", "modulator", "demodulator"], "a", "Source coding (data compression) reduces the number of bits; channel coding adds redundancy for error control."),
    new_mcq(2, T, "Which of the following is a markup language rather than a programming language?",
            ["HTML", "Python", "C", "Java"], "a", "HTML marks up the structure of a web page; the others are programming languages."),
    new_mcq(3, T, "In a superheterodyne receiver, the intermediate frequency is produced by",
            ["mixing the incoming signal with a local oscillator signal", "amplifying the incoming signal in the audio stage", "rectifying the incoming signal", "filtering the carrier from the sidebands"], "a",
            "The mixer combines the received signal with the local oscillator and the difference frequency is the fixed IF."),
    new_mcq(4, T, "A geostationary satellite orbits the Earth at a height of about",
            ["36,000 km", "3,600 km", "500 km", "2,000 km"], "a", "The geostationary orbit is about 35,786 km above the equator."),
    new_mcq(5, T, "The orbital period of a geostationary satellite is",
            ["one sidereal day (about 24 hours)", "12 hours", "about 90 minutes", "1 hour"], "a", "It must match the Earth's rotation (one sidereal day, 23 h 56 min) to stay above one point."),
    saq(1, T, "What are the advantages and disadvantages of digital communication? (5 marks)",
        [("Advantages: less affected by noise and interference, regeneration by repeaters", 1.5), ("Advantages: easy multiplexing, processing, storage and encryption; error detection and correction; flexible (voice, data, video together)", 1.5), ("Disadvantages: needs larger bandwidth", 1), ("Disadvantages: needs synchronisation, sampling/quantisation (A/D) error and complex, costlier equipment", 1)],
        "Advantages: digital signals are much less affected by noise and interference and can be regenerated by repeaters, so noise does not build up over long distances; they can be easily multiplexed, processed, stored, compressed and encrypted by digital hardware and software; errors can be detected and corrected by coding; and voice, data and video can be carried on the same system with flexible, reliable and low-cost integrated circuits. Disadvantages: a digital signal needs a larger bandwidth than the equivalent analogue signal; it needs accurate synchronisation (bit, frame); analogue sources need A/D conversion, which adds quantisation noise and loss of information; and the terminal equipment is more complex."),
    saq(2, T, "In a communication system, what do you understand by the term 'crosstalk'? (5 marks)",
        [("Definition: unwanted coupling of a signal from one circuit/channel into another", 2), ("Causes: electromagnetic (capacitive/inductive) coupling between adjacent wires or channels, poor shielding, imperfect filtering", 1.5), ("Effects and remedies: noise/interference; twisting pairs, shielding, spacing, balanced lines, guard bands", 1.5)],
        "Crosstalk is the unwanted transfer of signal energy from one communication channel (or pair of wires) to another nearby channel, so that a conversation or signal can be heard or detected on a circuit it was not meant for. It is caused by capacitive and inductive (electromagnetic) coupling between adjacent wires, cables or channels, by poor shielding and by imperfect filtering or overlapping bands in multiplexed systems. It adds interference and noise and may cause loss of privacy. It is reduced by twisting the pairs, shielding, keeping cables apart, balanced lines, proper grounding, and guard bands or good filtering in multiplexed systems."),
    saq(3, T, "What is a repeater? (5 marks)",
        [("Definition: a device that receives a weak or distorted signal and retransmits it at restored strength", 2), ("Analogue repeater amplifies (also amplifies noise); digital (regenerative) repeater reshapes, retimes and regenerates", 1.5), ("Uses: extends distance in cable, fibre, microwave links, satellite transponders and networks (LAN repeater/hub)", 1.5)],
        "A repeater is a device placed along a communication link that receives a signal that has become weak (attenuated) or distorted, restores it and retransmits it so that the signal can travel a longer distance. An analogue repeater simply amplifies the signal (and the noise with it); a digital or regenerative repeater detects the bits, reshapes and retimes them and sends out a clean new signal, so noise does not accumulate. Repeaters are used in long copper and optical fibre lines, microwave and radio links (a communication satellite also acts as a repeater in space) and in computer networks (a LAN repeater extends the segment length)."),
]
C1 = """CASE I
You are hired as a consultant by a Cable Operator to design a cable distribution network. The Cable Operator wanted to have a network system that will ensure that there is no disruption to the distribution of his cable television service to his clients. Therefore, as a consultant, design a network system that will ensure that the clients could have access to cable services throughout the year. Explain with diagram which type of network you would suggest and why."""
C2 = """CASE II
You are hired to make a presentation on satellite communication system. As a presenter, you are required to explain the following: What is satellite communication system and how it works; its advantages and disadvantages; its applications; the different types of satellite and their applications; and why satellite communication is important for Bhutan."""
Q += case("ece2019", 1, T, C1, items=[
    ("1. Which type of network topology would you suggest for the cable distribution network, and why? Compare it with a bus, star and tree network.", 20,
     [("Suggest a ring (or hybrid fibre-coax network on a dual fibre ring backbone with a star/tree to homes)", 5), ("Why: two paths between any two points, so a single cable cut or node failure does not stop service (self-healing)", 6), ("Bus: one cable failure breaks the whole line, collisions; star: hub failure stops all; tree: failure of a branch cuts off everything below it", 6), ("Cost and trade-offs (more fibre, more equipment) justified by the need for no disruption", 3)],
     "I would suggest a hybrid fibre-coaxial (HFC) network whose backbone is a double fibre ring joining the headend and the hub or optical nodes, with a star/tree of coaxial cable from each node to the clients. The ring gives two independent paths between any two points: if a cable is cut or a node fails, traffic is switched to the other direction in milliseconds, so service continues (self-healing). A bus network has a single trunk, so one cable fault cuts off all clients beyond it; a star network depends on the central hub, whose failure stops everything and needs a separate cable to each client; a tree (the usual coaxial layout) has a single path to each branch, so a fault cuts off everything below it. The ring costs more (extra fibre and equipment) but this is justified by the operator's requirement that service must never be interrupted."),
    ("2. Explain, with a diagram, the main parts of the network you suggest and how the signal flows from the source to the client.", 15,
     [("Headend: satellite/terrestrial receivers, decoders, encoders, modulators, combiner, optical transmitter (redundant)", 4), ("Fibre ring backbone linking headend and hubs/optical nodes, with protection switching", 4), ("Optical node: converts light to RF; coaxial distribution (trunk, amplifiers, splitters/taps) to the clients; set-top boxes", 4), ("Diagram labelled correctly", 3)],
     """Diagram (describe or sketch): a headend at the centre-top, connected by a double fibre ring (primary and protection fibre, in opposite directions) to hubs or optical nodes A, B, C and D around the ring; from each node a coaxial tree (trunk cable, line amplifiers, splitters and taps) goes to the houses; each house has a set-top box.
Signal flow: channels are received at the headend (satellite dishes, terrestrial antennas, local studios), decoded, processed, modulated and combined; an optical transmitter converts the combined RF signal to light; the light travels round the fibre ring to the optical nodes; at each node the optical receiver changes it back to RF; the coaxial network, with amplifiers to make up the cable loss, splitters and taps, delivers it to the client's set-top box or television."""),
    ("3. Explain how your design ensures that clients receive the service throughout the year (redundancy, power supply, monitoring and maintenance).", 15,
     [("Redundant paths: dual fibre ring with automatic protection switching; redundant equipment at headend (N+1)", 4), ("Backup power: UPS/batteries and generator at headend and nodes; surge and lightning protection", 4), ("Monitoring: network management system, alarms, remote status monitoring", 3), ("Maintenance and restoration: spare parts, trained staff, preventive maintenance, quick repair; underground/protected cables in landslide and storm areas", 4)],
     "Redundancy: the double fibre ring switches automatically to the other path if one fibre fails, and the headend has duplicated (N+1) receivers, encoders, modulators and transmitters, with a second feed (for example two satellite or content sources). Power: UPS and battery backup with an automatic standby generator at the headend and at the nodes, and lightning and surge protection, so that power cuts, which are common in storms, do not interrupt service. Monitoring: a network management system with alarms and remote monitoring of signal levels, power supplies and equipment so faults are noticed and located quickly. Maintenance: preventive maintenance, spare parts in stock, a trained repair team on call and well-protected (buried or armoured) cables on landslide-prone and storm-prone routes, so faults are fixed quickly and the service is available throughout the year."),
])
Q += case("ece2019", 2, T, C2, items=[
    ("1. What is a satellite communication system? Explain how it works with an illustration.", 10,
     [("Definition: communication between earth stations using a satellite in orbit as a relay (repeater)", 2), ("Working: uplink to transponder, frequency changed, amplified, downlink to receiving earth stations", 4), ("Parts: space segment (satellite: transponders, antennas, power, control) and ground segment (earth stations, TT&C); illustration", 4)],
     "A satellite communication system uses an artificial satellite as a relay (repeater) in space to link earth stations that are far apart or cannot see each other. Working: the transmitting earth station sends the signal to the satellite on the uplink (for example about 6 GHz in C band); the satellite's transponder receives it, amplifies it and changes its frequency (for example to about 4 GHz) so that the weak downlink does not interfere with the strong uplink; it then retransmits it on the downlink to the receiving earth station or stations within its footprint. Illustration: a satellite at the top; an arrow up from the transmitting station (uplink), a transponder in the satellite and arrows down to receiving stations (downlink). The space segment consists of the satellite (transponders, antennas, solar panels and batteries, attitude and control system); the ground segment consists of earth stations and the tracking, telemetry and command (TT&C) station."),
    ("2. State the advantages and disadvantages of a satellite communication system.", 10,
     [("Advantages: wide coverage including remote and mountainous areas, broadcast to many receivers, quick installation, cost independent of distance, useful in disasters", 5), ("Disadvantages: high cost of building and launching, propagation delay (about 250 ms for geostationary), rain fade and weather effects, limited life, signal can be intercepted/jammed, space debris", 5)],
     "Advantages: a single satellite covers a very large area, including remote mountains, deserts and seas where cables are impractical; it can broadcast to many receivers at once; new users are easily added; the cost does not depend on the distance between stations; installation is fast; and it keeps working when ground networks are damaged by disasters. Disadvantages: the satellite and its launch are very expensive and cannot be repaired easily; a geostationary link has a long delay (about 250 ms one way up and down, causing echo and slowing interactive use); signals are attenuated by heavy rain (rain fade) and affected by sun-outage; the satellite has a limited life (fuel and battery); signals can be intercepted or jammed unless encrypted; and orbit space is limited and crowded with debris."),
    ("3. State the applications of a satellite communication system.", 10,
     [("Broadcasting: TV and radio (DTH), data broadcast", 2.5), ("Telephony and internet/VSAT, rural connectivity, mobile satellite phones", 2.5), ("Navigation (GPS/GNSS), remote sensing, weather forecasting", 2.5), ("Disaster management, defence, aviation and maritime communication, banking/ATM networks", 2.5)],
     "Applications include: television and radio broadcasting (direct-to-home), long-distance telephone and data trunk links, internet access and VSAT networks for banks, schools and remote offices, mobile satellite telephony, navigation and positioning (GPS and other GNSS), weather forecasting, earth observation and remote sensing (land use, forests, glaciers), disaster warning and emergency communication, military communication, air traffic and maritime communication, and scientific research and astronomy."),
    ("4. Describe the different types of satellite and their applications.", 10,
     [("LEO (about 500-2000 km): low delay; earth observation, satellite phones, broadband constellations", 2.5), ("MEO (about 2000-35,000 km): navigation systems (GPS)", 2.5), ("GEO (about 35,786 km): appears fixed; broadcasting, telecom, weather", 3), ("HEO/other (Molniya) for high latitudes; and by function: communication, navigation, weather, remote sensing", 2)],
     "By orbit: Low Earth Orbit (LEO, roughly 500-2000 km): short delay and small footprint, many satellites are needed; used for earth observation, satellite phones and broadband constellations. Medium Earth Orbit (MEO, about 2000-35,000 km): used mainly for navigation systems such as GPS and other GNSS. Geostationary Earth Orbit (GEO, about 35,786 km above the equator, period 24 h): the satellite appears fixed in the sky, so fixed dishes can be used; three satellites cover most of the globe; used for TV broadcasting, telephony, data and weather satellites. Highly elliptical orbit (HEO, e.g. Molniya): long dwell over high latitudes, used for communication in polar regions. By function: communication, navigation, weather, remote sensing and scientific satellites."),
    ("5. Why is a satellite communication system important for Bhutan?", 10,
     [("Mountainous terrain makes fibre/microwave to remote villages hard and costly; satellite reaches remote communities", 3), ("Broadcasting, education, health (tele-medicine), e-government to remote areas", 3), ("Backup communication in disasters (earthquake, landslide, floods) and for connectivity resilience", 2), ("Other: remote sensing, weather and navigation support, links to the outside world", 2)],
     "Bhutan is a small, mountainous country with scattered villages, steep valleys and heavy monsoons, so laying and maintaining fibre or microwave links to every community is difficult and costly. A satellite link can reach even the remotest village, school, health centre or border post directly, bringing television and radio, internet, e-government services, online education and tele-medicine. It also provides an independent backup route when terrestrial links are cut by landslides, floods or earthquakes, which is vital for disaster management and emergency communication, and it supports weather and earth observation, navigation and connection with the outside world."),
])
PATTERN = STANDARD
