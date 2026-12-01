"""ME Technical Paper III (Subject Specialisation Paper), Electronics and Communication Engineering, BCSE 2020 - real paper (PDF
sent by the founder; exam held in February 2021). Standard pattern, same as the 2025 paper (the latest), so it is ADDED to the
paper's pattern: 30 MCQ x 1, 4 short answers x 5, Case I or Case II x 50.
Figures cropped from the paper: MCQ 2 (comparator, public/papers/me/tech3-ece-2020-comparator.png), MCQ 4 (two-diode circuit,
tech3-ece-2020-diodes.png).
Fixed: MCQ 2 options (fractions printed as pictures) and MCQ 3 options (formulas printed as pictures) retyped from the PDF;
small wording fixes in MCQs 5, 7 and 13.
Replaced by new MCQs (marked new): 11 (anti-jamming: frequency hopping is itself a spread-spectrum technique, so two options are
defensible), 16 (satellite telephone delay: 270 ms one way and 540 ms for the reply are both defensible readings), 17 (why PM is
used for data: no single defensible option), 21 (receiver sensitivity curve: scanned graph, the intended curve cannot be
confirmed), 22 (noise in FM: 'noise amplitude' as the sideband approaches the carrier is ambiguous - the sideband amplitude stays
constant but the demodulated noise falls), 30 (range of a transmitter: also depends on antenna heights, sensitivity etc.; no
single defensible option).
Repeats (already live, not loaded again; to be recorded as 2020 appearances): MCQ 23 (noise most likely affects the signal in the
channel = 2024 MCQ 22, transmission) and MCQ 25 (2's complement of 0101 = the 2025 question). Part I therefore has 28 MCQs, not
padded. Short answers 2 (modulation) and 4 (AM and FM) are on the same topics as parts of 2021 Case I questions but are different,
standalone questions: kept.
Re-layout: the paper gives no marks for case sub-questions; split by Claude: Case I 10/10/15/15, Case II 5 x 10. Each case
totals 50. Lunana and Gasa are as printed in the paper (a scenario); model answers do not rely on Bhutan-specific figures.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1"
GROUP_TAG = "ece2020"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "electronics-communication-engineering"
ADDS_TO_PAPER = True  # 2025 is the latest ECE paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Electronics and Communication Engineering"
IMG = "/papers/me/tech3-ece-2020-"

MCQ = r"""[
{
"n": 1,
"stem": "To prevent a DC return between source and load, it is necessary to use",
"opts": [
"resistor between source and load.",
"inductor between source and load.",
"capacitor between source and load.",
"both (a) or (b)."
]
},
{
"n": 2,
"stem": "If the input to the ideal comparator shown in the figure is a sinusoidal signal of 8 V (peak to peak) without any DC component, then the output of the comparator has a duty cycle of",
"opts": [
"1/2",
"1/3",
"1/6",
"1/12"
]
},
{
"n": 3,
"stem": "A half wave diode circuit using ideal diode has an input voltage 20 sin ωt volts. Then average and rms values of output voltage are:",
"opts": [
"10/π V and 10 V",
"20/π V and 10 V",
"10/π V and 5 V",
"20/π V and 5 V"
]
},
{
"n": 4,
"stem": "In the figure, v1 = 8 V and v2 = 4 V. Which diode will conduct?",
"opts": [
"D2 only",
"D1 only",
"Both D1 and D2",
"Neither D1 nor D2"
]
},
{
"n": 5,
"stem": "In a BJT circuit, a pnp transistor is replaced by an npn transistor. To analyse the new circuit,",
"opts": [
"all calculations done earlier have to be repeated.",
"replace all calculated voltages by reverse values.",
"replace all calculated currents by reverse values.",
"replace all calculated voltages and currents by reverse values."
]
},
{
"n": 6,
"stem": "A transponder is a satellite equipment which",
"opts": [
"receives a signal from Earth station and amplifies.",
"changes the frequency of the received signal.",
"retransmits the received signal.",
"does all of the above-mentioned functions."
]
},
{
"n": 7,
"stem": "For the sharing of a communication satellite by many geographically dispersed Earth stations, the term DAMA means",
"opts": [
"Demand-Assigned Multiple Access.",
"Decibel Attenuated Microwave Access.",
"Digital Analog Master Antenna.",
"Dynamically-Assigned Multiple Access."
]
},
{
"n": 8,
"stem": "To make antenna more directional, either its size must be increased or",
"opts": [
"the number of its feed horns must be increased.",
"the frequency of its transmission must be increased.",
"its effective isotropic radiated power (EIRP) must be increased.",
"its footprint must be increased."
]
},
{
"n": 9,
"stem": "Radio broadcasting is an example of",
"opts": [
"Space multiplexing",
"Time multiplexing",
"Frequency multiplexing",
"None of the above"
]
},
{
"n": 10,
"stem": "The quality of a space-link is measured in terms of the __________ ratio.",
"opts": [
"C/N",
"S/N",
"G/T",
"EIRP"
]
},
{
"n": 11,
"stem": "The most effective anti-jamming technique is",
"opts": [
"Frequency hopping",
"Spread-spectrum modulation",
"Frequency multiplexing",
"Time multiplexing"
]
},
{
"n": 12,
"stem": "For global communication, the number of satellites needed is",
"opts": [
"1",
"3",
"5",
"10"
]
},
{
"n": 13,
"stem": "The different access methods which permit many satellite users to operate in parallel through a single transponder without interfering with each other are known as",
"opts": [
"Frequency Division Multiple Access (FDMA).",
"Time Division Multiple Access (TDMA).",
"Code Division Multiple Access (CDMA).",
"All of the above."
]
},
{
"n": 14,
"stem": "Shannon's Law relates",
"opts": [
"Antenna gain to frequency",
"Noise power to bandwidth",
"Information-carrying capacity to s/n ratio",
"Transmission losses to noise"
]
},
{
"n": 15,
"stem": "A modem is",
"opts": [
"a form of commutator.",
"a device for digitizing speech.",
"a circuit used for suppressing microwave interference.",
"an electronic circuit which carries out modulation and demodulation of a carrier frequency."
]
},
{
"n": 16,
"stem": "A telephone user while talking to a person via a satellite has to wait for reply for about __________ millisecond.",
"opts": [
"100",
"270",
"470",
"540"
]
},
{
"n": 17,
"stem": "Phase modulation is commonly used for data transmission mainly because",
"opts": [
"phase can be varied from + 180° to 180°.",
"it is resistant to the effects of noise.",
"demodulation is very easy.",
"it gives highest data rates that can be transmitted over a given channel."
]
},
{
"n": 18,
"stem": "The echo heard by a telephone user on a satellite channel can be removed by using",
"opts": [
"A vocoder",
"A multiplexer",
"Echo suppressor",
"Digital techniques"
]
},
{
"n": 19,
"stem": "A duplexer is a device used to",
"opts": [
"feed more than one receiver from a single antenna.",
"connect two transmitters to the same antenna.",
"connect a receiver and a transmitter to the same antenna.",
"None of these."
]
},
{
"n": 20,
"stem": "The RF amplifiers are used in radio receivers for",
"opts": [
"improved image frequency rejection.",
"improved rejection of adjacent unwanted signals.",
"prevention of re-radiation of the local oscillator through the antenna of the receiver.",
"All of the above."
]
},
{
"n": 21,
"stem": "The sensitivity curve of a standard receiver is represented by",
"opts": [
"Curve A",
"Curve B",
"Curve C",
"Curve D"
]
},
{
"n": 22,
"stem": "It is known that noise phase modulates the FM wave. As the noise side band frequency approaches the carrier frequency, the noise amplitude",
"opts": [
"will increase.",
"will decrease.",
"will remain constant.",
"will reduce to negligible value."
]
},
{
"n": 23,
"stem": "In a communication system, noise is most likely to affect the signal",
"opts": [
"at the transmitter.",
"in the channel.",
"in the information source.",
"at the destination."
]
},
{
"n": 24,
"stem": "A notch filter is sometimes used in communication receivers to",
"opts": [
"reduce receiver gain at some specific frequency.",
"increase receiver gain at some specific frequency.",
"made selectivity more precise.",
"spread the bandwidth."
]
},
{
"n": 25,
"stem": "2's complement of binary number 0101 is",
"opts": [
"1011",
"1111",
"1101",
"1110"
]
},
{
"n": 26,
"stem": "Which of these are universal gates?",
"opts": [
"Only NOR",
"Only NAND",
"Both NOR and NAND",
"NOR, NAND, OR"
]
},
{
"n": 27,
"stem": "A mod 4 counter will count",
"opts": [
"From 0 to 4",
"From 0 to 3",
"From any number n to n + 4",
"None of the above"
]
},
{
"n": 28,
"stem": "In radar systems, PRF stands for",
"opts": [
"Power Return Factor",
"Pulse Return Factor",
"Pulse Repetition Frequency",
"Pulse Response Factor"
]
},
{
"n": 29,
"stem": "When the antenna diameter of a radar system is doubled, the maximum range will",
"opts": [
"be doubled.",
"become four times.",
"be halved.",
"decrease to one fourth."
]
},
{
"n": 30,
"stem": "The maximum range of a transmitter depends on",
"opts": [
"its frequency.",
"its power.",
"both its frequency and power.",
"None of the above."
]
}
]"""

KEY = {
    1: ("c", "A series capacitor blocks DC while passing the AC signal."),
    2: ("b", "Input 4 sin ωt exceeds 2 V when sin ωt > 0.5, i.e. from 30° to 150°: 120°/360° = 1/3."),
    3: ("b", "Half-wave: Vavg = Vm/π = 20/π V; Vrms = Vm/2 = 10 V."),
    4: ("b", "If D1 conducts, the output = 8 × 10/11 ≈ 7.3 V, which is above v2 = 4 V, so D2 is reverse-biased: D1 only."),
    5: ("d", "The npn circuit is the complement of the pnp one (supplies reversed): all voltages and currents reverse."),
    6: ("d", "A transponder receives, amplifies, changes the frequency of and retransmits the uplink signal."),
    7: ("a", "DAMA = Demand-Assigned Multiple Access."),
    8: ("b", "Beamwidth ≈ 70λ/D: a larger dish or a higher frequency (shorter wavelength) gives a narrower beam."),
    9: ("c", "Broadcast stations share the spectrum on different carrier frequencies: frequency-division multiplexing."),
    10: ("a", "Space-link quality is measured by the carrier-to-noise ratio C/N."),
    12: ("b", "Three geostationary satellites 120° apart cover the whole Earth except the polar regions."),
    13: ("d", "FDMA, TDMA and CDMA all let many users share one transponder."),
    14: ("c", "Shannon: C = B log₂(1 + S/N) - capacity versus signal-to-noise ratio."),
    15: ("d", "A modem (modulator-demodulator) modulates and demodulates a carrier."),
    18: ("c", "Echo suppressors (or cancellers) remove the echo on long-delay satellite circuits."),
    19: ("c", "A duplexer lets a transmitter and a receiver share one antenna."),
    20: ("d", "An RF amplifier improves image rejection, adjacent-signal rejection and stops local-oscillator re-radiation."),
    24: ("a", "A notch filter sharply reduces gain at one specific (interfering) frequency."),
    26: ("c", "NAND and NOR are both universal gates."), 27: ("b", "A mod-4 counter has four states, 0 to 3."),
    28: ("c", "PRF = pulse repetition frequency."),
    29: ("a", "Rmax ∝ (G Ae)^¼ with G and Ae ∝ D², so Rmax ∝ D: doubling D doubles the range."),
}
FIX = {2: {"image": IMG + "comparator.png"}, 4: {"image": IMG + "diodes.png"}}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "Which multiple-access technique lets all users transmit at the same time over the whole bandwidth, each with its own spreading code?",
            ["FDMA", "TDMA", "CDMA", "SDMA"], "c", "CDMA separates users by unique spreading codes, not by frequency or time slot."),
    new_mcq(2, T, "The one-way propagation delay of a signal from an Earth station via a geostationary satellite to another Earth station is about",
            ["25 ms", "250 ms", "1 s", "2.5 s"], "b", "Up and down ≈ 2 × 36,000 km at 3 × 10⁸ m/s ≈ 0.24-0.28 s, i.e. about 250 ms."),
    new_mcq(3, T, "In binary phase shift keying (BPSK), the bits 1 and 0 are represented by",
            ["two carrier amplitudes", "two carrier frequencies", "two carrier phases 180° apart", "two carrier phases 90° apart"], "c",
            "BPSK sends the carrier with phase 0° or 180°."),
    new_mcq(4, T, "The sensitivity of a radio receiver is its ability to",
            ["reject signals on adjacent channels", "amplify and receive weak signals", "reproduce the modulating signal faithfully", "reject the image frequency"], "b",
            "Sensitivity = ability to receive weak signals (selectivity, fidelity and image rejection are other properties)."),
    new_mcq(5, T, "In FM broadcasting, pre-emphasis at the transmitter",
            ["boosts the higher modulating frequencies before modulation", "boosts the lower modulating frequencies before modulation", "removes the carrier", "reduces the channel bandwidth"], "a",
            "FM output noise rises with frequency, so high audio frequencies are boosted before modulation (de-emphasis restores them at the receiver)."),
    new_mcq(6, T, "Using the 4/3-Earth radio horizon d ≈ 4.12√h km (h in metres), the radio horizon of an antenna mounted 100 m high is about",
            ["13 km", "41 km", "130 km", "412 km"], "b", "d ≈ 4.12 × √100 = 41.2 km."),
    saq(1, T, "What is the \"Internet of Things (IoT)\"? Give four applications of IoT. (5 marks)",
        [("Definition: network of physical objects with sensors, processors and connectivity that collect and exchange data over the internet and can be monitored/controlled with little human input", 1),
         ("Four applications, each briefly explained (e.g. smart home, smart agriculture, health monitoring, smart city/traffic/parking, industrial monitoring, environmental/disaster monitoring)", 4)],
        """The Internet of Things (IoT) is a network of physical objects ('things') - devices, vehicles, machines, appliances - fitted with sensors, actuators, processors and communication modules (Wi-Fi, cellular/NB-IoT, LoRa, Zigbee, Bluetooth) so that they collect data, exchange it over the internet, and can be monitored and controlled remotely or automatically with little human involvement; data are often processed in the cloud.
Applications:
1. Smart homes and buildings - remotely controlled lighting, heating, security cameras and energy meters.
2. Smart agriculture - soil-moisture and weather sensors that control irrigation, livestock tracking, greenhouse monitoring.
3. Healthcare - wearable devices that monitor heart rate, blood glucose or elderly patients and alert doctors.
4. Smart cities - smart parking, traffic lights, street lighting, waste-bin level monitoring, air-quality sensing.
(Also accepted: industrial IoT for predictive maintenance, environmental and disaster monitoring such as flood/GLOF early warning, vehicle fleet tracking, smart grids.)"""),
    saq(2, T, "What is modulation, and where is it applied? (5 marks)",
        [("Definition: varying amplitude, frequency or phase of a high-frequency carrier according to the message signal", 1.5),
         ("Why: practical antenna size, long-distance propagation, multiplexing/channel allocation, noise reduction, matching the channel", 1.5),
         ("Types/applications: AM (MW broadcasting, aviation VHF), FM (FM radio, two-way radio), PM/digital (ASK, FSK, PSK, QAM in mobile, Wi-Fi, satellite, modems, TV)", 2)],
        """Modulation is the process of varying one characteristic - amplitude, frequency or phase - of a high-frequency carrier wave in accordance with the instantaneous value of the low-frequency message (baseband) signal, so that the message can be transmitted over a channel. It is needed because: antennas must be about a quarter-wavelength long, which is practical only at high frequencies; high-frequency signals propagate further; different signals can share the medium on different carriers (multiplexing); and some types reduce noise and interference.
Applications: amplitude modulation (AM) in medium/short-wave broadcasting and aircraft VHF voice; frequency modulation (FM) in FM radio, TV sound and two-way radios; phase and digital modulation (ASK, FSK, PSK, QPSK, QAM, OFDM) in mobile networks (GSM, 4G/5G), Wi-Fi, satellite links, microwave links, cable/DSL modems and digital TV; pulse modulation (PAM, PWM, PCM) in telephony and digital systems."""),
    saq(3, T, "Define feedback. Explain the different types of feedback used in communication systems. (5 marks)",
        [("Definition: returning part of the output signal to the input (combined with it) to control the system", 1),
         ("Negative feedback: fed back out of phase, reduces gain but stabilises it, increases bandwidth, reduces distortion and noise - used in amplifiers, AGC", 1.5),
         ("Positive feedback: in phase, increases gain, causes oscillation - used in oscillators (local oscillator, carrier generation)", 1.5),
         ("Topologies: voltage-series, voltage-shunt, current-series, current-shunt (or other examples: AGC, AFC, PLL, ARQ)", 1)],
        """Feedback is the process of taking a part of the output of a system (amplifier, receiver, control loop) and returning it to the input, where it is combined with the input signal to control the system's behaviour.
Types:
1. Negative (degenerative) feedback: the returned signal is out of phase with the input and subtracts from it. Gain falls to A/(1 + Aβ) but becomes stable and independent of device changes; bandwidth increases; distortion and noise fall; input and output impedances can be set. Used in RF/IF and audio amplifiers and in automatic gain control (AGC) of receivers, automatic frequency control (AFC) and phase-locked loops (PLL).
2. Positive (regenerative) feedback: the returned signal is in phase and adds to the input, raising the gain; when Aβ = 1 (Barkhausen criterion) the circuit oscillates. Used in oscillators that generate carriers and local-oscillator signals, and in regenerative receivers.
By the way the output is sampled and mixed, negative-feedback amplifiers are voltage-series, voltage-shunt, current-series and current-shunt. In data communication, feedback from the receiver (acknowledgements, ARQ) is also used to request retransmission of corrupted data."""),
    saq(4, T, "What do you understand by the terms AM and FM? Where do we use them? (5 marks)",
        [("AM: carrier amplitude varies with the message, frequency constant; bandwidth 2fm", 1.5),
         ("FM: carrier frequency varies with the message amplitude, amplitude constant; wider bandwidth (Carson 2(Δf + fm)), better noise immunity", 1.5),
         ("Uses: AM - MW/SW broadcasting, aircraft VHF voice; FM - FM radio (88-108 MHz), TV sound, two-way/mobile radio, walkie-talkies", 2)],
        """AM (amplitude modulation): the amplitude of the high-frequency carrier is varied in proportion to the instantaneous amplitude of the message signal, while its frequency and phase stay constant: s(t) = Ac[1 + μ cos ωmt] cos ωct. Its bandwidth is twice the highest message frequency (about 10 kHz for broadcast); it is simple and cheap but sensitive to noise and power-inefficient.
FM (frequency modulation): the frequency of the carrier is varied in proportion to the instantaneous amplitude of the message, while its amplitude stays constant; the rate of variation follows the message frequency. It needs more bandwidth (Carson's rule B ≈ 2(Δf + fm), about 200 kHz for broadcast FM) but rejects amplitude noise, gives better fidelity and has the capture effect.
Uses: AM - medium-wave and short-wave broadcasting (long range via ground and sky waves), aircraft VHF air-traffic communication, citizens' band radio. FM - FM radio broadcasting (88-108 MHz), TV sound, two-way radios for police, ambulances and taxis, walkie-talkies, and some telemetry and microwave links."""),
]
C1 = """CASE I
Due to high altitude and rugged terrain, the people of Lunana gewog have been suffering from poor quality of mobile communication service. Besides the poor quality, some residents of Lunana gewog cannot access mobile service at all; they need to go to a mountain top to receive a mobile signal. The telecom operator has used a terrestrial wireless communication network to provide mobile service to Lunana gewog. Despite repeated requests to the telecom operator, the mobile quality of service has not improved. Therefore, the Gasa Dzongkhag Administration decided to conduct an internal study to find an alternative way to enhance the quality as well as the coverage of the mobile service for Lunana gewog. You are hired as the consultant to carry out this study."""
C2 = """CASE II
For your final examination, you are required to make a presentation on communication systems. Explain in detail the following communication systems, with clear network diagrams."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("ece2020", 1, T, C1, items=[
    it("1. Explain the drawbacks of the terrestrial wireless communication network.", 10,
       [("Needs line of sight / chain of microwave repeaters: mountains and deep valleys block signals, causing shadow areas", 3),
        ("Repeater sites on high, remote terrain: hard to build, power (no grid, snow, solar/battery) and maintain; long outages", 3),
        ("Weather/fading (rain, snow, multipath), limited capacity of long relay chains, poor reliability and quality", 2),
        ("High cost per user for a small, scattered population; long repair times; vulnerability to landslides/disasters", 2)],
       """Drawbacks of a terrestrial wireless (microwave relay plus base station) network in a place like Lunana:
1. Line-of-sight limitation: microwave links and cellular signals need a clear path; high ridges and deep valleys block signals, so many villages lie in radio shadow and people must climb to a mountain top for a signal.
2. Long repeater chains: reaching a remote high-altitude area needs several hop repeaters on mountain tops; each hop adds fading, delay and a point of failure, so quality is poor and outages frequent.
3. Power and access problems: repeater and base-station sites have no grid power and depend on solar/batteries that fail in long cloudy or snowy periods; heavy snow, avalanches and lack of roads make maintenance slow and expensive.
4. Propagation impairments: rain and snow attenuation, multipath fading, ducting and ice on antennas degrade the links.
5. Limited capacity and coverage: a single base station covers a small area in rugged terrain; the backhaul capacity is limited, so data services are poor.
6. Cost: high capital and operating cost per subscriber for a small, scattered population, so the operator has little incentive to improve service; vulnerable to landslides and disasters."""),
    it("2. What would be the best alternative technology choice? Give reasons for the choice of this technology.", 10,
       [("Choice: satellite-based backhaul (VSAT/LEO) for small cells/base stations in each village cluster (accept other justified choices, e.g. optical fibre where a route exists)", 4),
        ("Reasons: does not need line of sight across mountains or repeater chains; coverage anywhere with a sky view; quick to deploy; independent of terrain", 4),
        ("Also: scalable, supports voice and data, can use solar power, good for disaster communication", 2)],
       """Best alternative: satellite communication used as backhaul for small mobile base stations (small cells) placed in each village or cluster of Lunana - using a VSAT link through a geostationary satellite or, where available, a low-Earth-orbit (LEO) satellite service. (Other well-justified choices, such as an optical-fibre backhaul to new local base stations, are accepted.)
Reasons:
1. A satellite link only needs a clear view of the sky from each village, not a line-of-sight path through mountains, so no chain of mountain-top repeaters is needed.
2. Coverage is independent of terrain and distance; every settlement can be served by its own small cell, so people no longer have to climb for a signal.
3. It is quick to install with small dishes, small cells and solar power systems, and is easy to scale.
4. It carries both voice and data (internet), and remains working when roads and terrestrial links are cut - useful for disaster and GLOF emergency communication.
5. Running cost is predictable, and LEO services now give much lower latency and higher speeds than older GEO VSAT."""),
    it("3. Explain, with a clear network diagram, how this alternative technology will work.", 15,
       [("Diagram: mobile phones → small cell/BTS (eNodeB) in village → VSAT terminal (modem, BUC, LNB, dish) → satellite → teleport/gateway earth station → operator core network → internet/PSTN", 6),
        ("Uplink/downlink operation: frequency bands (C/Ku/Ka), transponder receives, translates frequency, amplifies and retransmits", 4),
        ("Supporting parts: power (solar + battery), network management, bandwidth allocation (TDMA/DAMA), local coverage planning", 3),
        ("Clear explanation of call/data flow both ways", 2)],
       """Network diagram (described): mobile phones in the village ↔ small cell/base station (BTS or eNodeB) with antenna on a mast ↔ cell-site router ↔ VSAT terminal (satellite modem, block up-converter, low-noise block down-converter and dish, about 1.2-2.4 m for GEO Ku-band) ↔ satellite (GEO transponder or LEO constellation) ↔ hub/gateway earth station (teleport) of the operator ↔ operator's core network (MSC/EPC) ↔ PSTN and internet.
How it works:
1. A user's phone connects over the air to the local small cell, which handles radio access within the village (a few km).
2. The small cell's voice and data traffic is packed into IP packets and passed to the VSAT modem, which modulates it onto a carrier; the BUC converts it to the uplink frequency (e.g. 14 GHz Ku-band) and the dish transmits it to the satellite.
3. The satellite transponder receives the uplink, changes its frequency to the downlink band (e.g. 11-12 GHz), amplifies it and retransmits it to the gateway earth station.
4. The gateway passes the traffic to the operator's core network, which routes calls and data to other mobile users, the PSTN or the internet. The return path works the same way in reverse; the hub allocates satellite capacity to each site as needed (TDMA/DAMA), and a network-management system monitors all sites remotely.
5. Each site is powered by solar panels with batteries (and a backup), sized for winter."""),
    it("4. Explain the advantages and disadvantages of your choice of technology.", 15,
       [("Advantages: coverage regardless of terrain, quick deployment, scalable, voice + data, reliable in disasters, few sites to maintain", 7),
        ("Disadvantages: propagation delay (GEO ≈ 250 ms one way, echo), rain/snow fade at Ku/Ka band, recurring satellite bandwidth cost, limited capacity, power needs, dish alignment/snow, dependence on foreign satellite operators", 8)],
       """Advantages:
1. Coverage anywhere with a view of the sky - not limited by mountains, valleys or distance; every village can have its own cell.
2. Fast deployment with small equipment that can be carried in; no long repeater chains or mountain-top sites to maintain.
3. Supports voice, SMS and broadband data; capacity can be increased by leasing more bandwidth.
4. Reliable in emergencies (floods, GLOFs, landslides) because it does not depend on terrestrial links.
5. Remote monitoring and management of all sites; fewer field visits.
Disadvantages:
1. Latency: a geostationary hop adds about 250 ms one way (about 0.5 s round trip), causing echo and delay in voice calls (LEO services reduce this to tens of ms).
2. Rain and snow fade at Ku/Ka-band frequencies, and snow on dishes, can interrupt the link.
3. Recurring cost of satellite capacity (per Mbit/s) is high; the capacity shared by many users is limited.
4. Sites still need reliable power (solar and batteries) in a harsh climate.
5. Dish alignment and equipment need trained staff; dependence on foreign satellite operators and their licensing."""),
])
Q += case("ece2020", 2, T, C2, items=[
    it("1. Radar communication system.", 10,
       [("Principle: transmit RF pulses, receive echoes; range R = c t/2; Doppler for velocity", 3), ("Block diagram: pulse modulator, transmitter (magnetron/klystron), duplexer, antenna, receiver (LNA, mixer, IF), signal processor, display", 4),
        ("Parameters/applications: PRF, radar range equation (R ∝ (Pt G Ae σ)^¼), air traffic control, weather, speed guns, defence", 3)],
       """Radar (radio detection and ranging) transmits short pulses of microwave energy and detects the echoes reflected from targets. Range R = c t/2, where t is the echo's round-trip time; bearing comes from the antenna direction; velocity from the Doppler shift.
Block diagram: timer/synchroniser → pulse modulator → high-power transmitter (magnetron, klystron or solid-state) → duplexer (switches the single antenna between transmit and receive) → directional antenna (rotating dish or phased array). Echo → antenna → duplexer → receiver (low-noise amplifier, mixer with local oscillator, IF amplifier, detector) → signal processor (filtering, moving-target indication, Doppler processing) → display (PPI screen) or computer.
Key parameters: pulse repetition frequency (sets the maximum unambiguous range c/2PRF), pulse width (range resolution), peak power and antenna gain; radar range equation Rmax = [Pt G Ae σ/((4π)² Smin)]^¼.
Applications: air traffic control at airports, weather radar, ship navigation, speed guns, defence and surveillance, and automotive collision-avoidance radar."""),
    it("2. Optical communication system.", 10,
       [("Principle: information carried by light in optical fibre by total internal reflection", 2), ("Block diagram: electrical input → modulator/driver → light source (LED/laser) → fibre (splices, connectors, amplifiers/repeaters) → photodetector (PIN/APD) → amplifier/decision → output", 4),
        ("Fibre types (single-mode/multimode), windows 1310/1550 nm, advantages (huge bandwidth, low loss, EMI immunity, security, light) and disadvantages/applications (backbone, FTTH, OPGW)", 4)],
       """An optical communication system carries information as light, usually through glass optical fibre. Light stays in the fibre core by total internal reflection because the core has a slightly higher refractive index than the cladding.
Block diagram: information source → electrical-to-optical transmitter (driver/modulator and a light source - LED or laser diode) → optical fibre link (connectors, splices, optical amplifiers such as EDFAs or regenerators for long distances, WDM multiplexers to carry many wavelengths) → optical receiver (PIN or avalanche photodiode converts light to current) → amplifier, filter and decision circuit → destination.
Fibre types: single-mode (long distance, laser, 1310/1550 nm low-loss windows, about 0.2 dB/km at 1550 nm) and multimode (short links, LED/VCSEL).
Advantages: very large bandwidth, low attenuation and long repeater spacing, immunity to electromagnetic interference and lightning, security, small size and weight, no crosstalk. Disadvantages: fragile, needs special splicing tools and skills, cost of termination. Applications: national and international backbones, OPGW on power lines, FTTH broadband, mobile backhaul, data centres."""),
    it("3. Radio communication system.", 10,
       [("Principle: information sent by modulated electromagnetic waves through free space", 2), ("Block diagram: transmitter (source, modulator, oscillator, RF amplifier, antenna) and superheterodyne receiver (RF amp, mixer, LO, IF amp, detector, audio amp)", 5),
        ("Propagation (ground, sky, space/LOS waves), frequency bands, applications", 3)],
       """A radio communication system sends information through free space using modulated electromagnetic waves (radio frequencies, roughly 3 kHz-300 GHz).
Transmitter: microphone/information source → audio amplifier → modulator (AM, FM or digital) acting on a carrier from a crystal oscillator → RF power amplifier → transmitting antenna.
Channel: the wave travels as a ground wave (LF/MF), sky wave reflected by the ionosphere (HF, long distance), or space/line-of-sight wave (VHF and above), subject to attenuation, fading and noise.
Receiver (superheterodyne): receiving antenna → RF amplifier (tuned, improves sensitivity and image rejection) → mixer with local oscillator → intermediate frequency (e.g. 455 kHz AM, 10.7 MHz FM) → IF amplifiers (most of the gain and selectivity) → detector/demodulator → audio amplifier → loudspeaker; AGC keeps the output level steady.
Applications: AM/FM broadcasting, two-way radios (police, emergency services), aviation and marine radio, amateur radio, mobile and satellite systems."""),
    it("4. Duplex communication system.", 10,
       [("Definition: both ends can transmit and receive; contrast with simplex", 2), ("Half duplex: both directions but one at a time (walkie-talkie, push-to-talk); full duplex: both directions simultaneously (telephone)", 4),
        ("How full duplex is achieved: FDD (separate frequencies + duplexer), TDD (time slots), separate pairs/fibres, echo cancellation; diagram", 4)],
       """A duplex communication system allows both parties to send and receive information, unlike a simplex system (one direction only, e.g. broadcast radio or TV).
1. Half duplex: communication in both directions, but only one direction at a time; users take turns, e.g. walkie-talkies and push-to-talk radios. Diagram: station A ⇄ station B over one channel, with a press-to-talk switch at each end.
2. Full duplex: both parties transmit and receive at the same time, e.g. telephone, mobile phones, Ethernet. Diagram: station A → channel 1 → station B, and station B → channel 2 → station A.
Ways to achieve full duplex: frequency-division duplex (FDD - separate uplink and downlink frequencies, with a duplexer filter so one antenna is shared, as in GSM and many 4G networks); time-division duplex (TDD - the same frequency in rapidly alternating time slots, as in many 5G and Wi-Fi systems); separate wire pairs or fibres for each direction; or echo cancellation on a single pair (DSL, 1000BASE-T).
Full duplex gives faster, natural conversation and higher throughput but needs more bandwidth or more complex equipment."""),
    it("5. Digital communication system.", 10,
       [("Block diagram: source → formatting/sampling and quantising (A/D) → source encoder → channel encoder → digital modulator → channel → demodulator → channel decoder → source decoder → D/A → destination", 5),
        ("Function of each block (sampling at ≥ 2fm, PCM, compression, error-control coding, ASK/FSK/PSK/QAM)", 3), ("Advantages (noise immunity, regeneration, error correction, encryption, multiplexing) and disadvantages (bandwidth, synchronisation)", 2)],
       """A digital communication system sends information as a sequence of discrete symbols (bits).
Block diagram: information source → formatter (for analogue signals: sampling at least at the Nyquist rate 2fm, quantising and encoding - PCM) → source encoder (compression, removes redundancy) → channel encoder (adds error-control bits, e.g. Hamming, convolutional or LDPC codes) → (encryption, multiplexing) → digital modulator (ASK, FSK, PSK, QAM, OFDM) → channel (cable, fibre or radio, adding noise and interference) → demodulator (with synchronisation and decision) → channel decoder (detects and corrects errors) → source decoder (decompression) → D/A conversion → destination.
Advantages: greater immunity to noise; signals can be regenerated without accumulating noise at repeaters; error detection and correction; easy encryption for security; easy multiplexing (TDM) of voice, data and video; uses cheap, reliable digital ICs; can be processed and stored by computers.
Disadvantages: needs more bandwidth than the analogue signal (unless compressed), needs accurate synchronisation, and has quantisation noise.
Applications: mobile networks, Wi-Fi, digital TV, satellite, optical-fibre networks, the internet."""),
])
PATTERN = STANDARD
