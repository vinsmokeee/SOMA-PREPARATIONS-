"""ME Technical Paper III (Subject Specialisation Paper), Instrumentation and Control Engineering, BCSE 2023 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2025 ICE paper (the latest), so it is ADDED to the pattern.
Repeats (already in the bank; recorded as 2023 appearances): short answers 1 (DCS) and 3 (feedback/ feedforward) - replaced by new
short answers on SCADA and the 4-20 mA loop; the whole of Case II (chemical plant optimisation = ICE 2024 Case II) - replaced by a
new Case II on a small hydropower plant (marked new).
Replaced by new MCQs (marked new): 20 (asks for the 'process variable' but the keyed answer is the setpoint),
25 (main advantage of pneumatics - several options defensible).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Instrumentation and Control Engineering): BCSE 2023, batch 1"
GROUP_TAG = "ice2023"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "instrumentation-control-engineering"
ADDS_TO_PAPER = True  # 2025 is the latest ICE paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2023 Main Examination, Technical Paper III, Instrumentation and Control Engineering", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Instrumentation and Control Engineering"

MCQ = r"""[
{
"n": 1,
"stem": "What is the primary role of an instrumentation engineer?",
"opts": [
"To design electrical circuits",
"To control industrial processes",
"To develop software applications",
"To construct buildings"
]
},
{
"n": 2,
"stem": "What does DCS stand for in the context of industrial automation?",
"opts": [
"Digital Control System",
"Distributed Control System",
"Dynamic Control System",
"Direct Control System"
]
},
{
"n": 3,
"stem": "What is the primary function of a transducer in instrumentation?",
"opts": [
"To convert electrical signals into physical parameters",
"To convert physical parameters into electrical signals",
"To transmit signals over long distances",
"To store historical data"
]
},
{
"n": 4,
"stem": "Which of the following is NOT a common temperature measurement unit?",
"opts": [
"Kelvin",
"Fahrenheit",
"Ampere",
"Celsius"
]
},
{
"n": 5,
"stem": "What does PID stand for in the context of control systems?",
"opts": [
"Proportional-Integral-Derivative",
"Pressure and Density",
"Process Instrumentation Device",
"Programmable Integration for Devices"
]
},
{
"n": 6,
"stem": "What is a PLC (Programmable Logic Controller) primarily used for in industrial automation?",
"opts": [
"To measure pressure",
"To control processes",
"To record historical data",
"To design graphical user interfaces"
]
},
{
"n": 7,
"stem": "Which communication protocol is commonly used for connecting networked sensors in industrial IoT (Internet of Things) applications?",
"opts": [
"HTTP",
"Modbus",
"Bluetooth",
"USB"
]
},
{
"n": 8,
"stem": "What is the primary advantage of using networked sensors in industrial applications?",
"opts": [
"Lower cost",
"Simplicity of installation",
"Enhanced data sharing and communication",
"Reduced power consumption"
]
},
{
"n": 9,
"stem": "What is the primary role of a safety instrumented system (SIS) in industrial processes?",
"opts": [
"To increase production efficiency",
"To enhance process control",
"To ensure process safety",
"To monitor environmental conditions"
]
},
{
"n": 10,
"stem": "In microcontroller programming, what does the term \"bit-banging\" refer to?",
"opts": [
"A method of debugging code by examining individual bits in the microcontroller's memory.",
"A technique for programming microcontrollers using binary code.",
"The process of manually setting or clearing individual bits in a microcontroller's I/O registers to control external devices.",
"A method for overclocking a microcontroller to achieve higher clock speeds."
]
},
{
"n": 11,
"stem": "In optimization techniques, what does the term \"GA\" typically stand for?",
"opts": [
"General Algorithm",
"Genetic Algorithm",
"Gradient Ascent",
"Global Adjustment"
]
},
{
"n": 12,
"stem": "What does HMI stand for in control systems?",
"opts": [
"Human-Machine Interaction",
"High-Memory Integration",
"Hardware Module Interface",
"Human-Machine Interface"
]
},
{
"n": 13,
"stem": "Which of the following signals is not considered a continuous-time signal in the context of signals and systems?",
"opts": [
"Sinusoidal signal",
"Impulse (Dirac delta) signal",
"Square wave signal",
"Discrete-time exponential signal"
]
},
{
"n": 14,
"stem": "In a control system, what is the term for the difference between the desired value and the actual value of the controlled parameter?",
"opts": [
"Error",
"Setpoint",
"Actuator",
"Sensor"
]
},
{
"n": 15,
"stem": "What is the primary purpose of a data logger in instrumentation?",
"opts": [
"To calibrate sensors",
"To archive real-time data",
"To control actuators",
"To interface with PLCs"
]
},
{
"n": 16,
"stem": "What is feedforward control in a control system?",
"opts": [
"A control strategy that uses feedback from sensors to make adjustments",
"A control strategy that anticipates disturbances and makes adjustments in advance",
"A control strategy that uses proportional control only",
"A control strategy that operates in open-loop mode"
]
},
{
"n": 17,
"stem": "What does the acronym SNR stand for in the context of instrumentation?",
"opts": [
"Signal-to-Noise Ratio",
"Sensor Network Range",
"Software Network Routing",
"Signal Network Response"
]
},
{
"n": 18,
"stem": "What is the term for the time it takes a system to return to equilibrium after a disturbance?",
"opts": [
"Dead time",
"Response time",
"Settling time",
"Delay time"
]
},
{
"n": 19,
"stem": "What is the primary purpose of a load cell in industrial applications?",
"opts": [
"To measure temperature",
"To measure force or weight",
"To measure pressure",
"To measure pH"
]
},
{
"n": 20,
"stem": "In control systems, what is the term for the process variable that the controller is trying to maintain at a specific value?",
"opts": [
"Error",
"Setpoint",
"Actuator",
"Sensor"
]
},
{
"n": 21,
"stem": "What is the primary purpose of a proximity sensor in industrial automation?",
"opts": [
"To measure humidity",
"To detect the presence or absence of an object",
"To control temperature",
"To calibrate instruments"
]
},
{
"n": 22,
"stem": "In industrial instrumentation, what is the purpose of a safety interlock system?",
"opts": [
"To calibrate sensors",
"To enhance communication between instruments",
"To prevent or mitigate hazardous incidents",
"To measure flow rates in a process"
]
},
{
"n": 23,
"stem": "What is the function of the Domain Name System (DNS) in computer communication?",
"opts": [
"It encrypts data for secure transmission.",
"It assigns IP addresses to devices on a network.",
"It translates domain names into IP addresses.",
"It establishes direct connections between devices."
]
},
{
"n": 24,
"stem": "In hydraulic systems, what is the primary function of a hydraulic pump?",
"opts": [
"To store hydraulic fluid for later use.",
"To control the flow of hydraulic fluid.",
"To generate pressure and provide the energy to move hydraulic actuators.",
"To filter and purify hydraulic fluid."
]
},
{
"n": 25,
"stem": "What is the main advantage of using pneumatic systems in industrial applications?",
"opts": [
"Higher power density compared to hydraulic systems.",
"Reduced maintenance requirements and longer lifespan.",
"Precision control and accuracy in positioning.",
"Compatibility with a wide range of fluids."
]
},
{
"n": 26,
"stem": "In power electronics, what is the primary function of an inverter?",
"opts": [
"To convert DC (Direct Current) into AC (Alternating Current).",
"To regulate the voltage supplied to electronic devices.",
"To store electrical energy in batteries.",
"To condition power quality for sensitive equipment."
]
},
{
"n": 27,
"stem": "What is the primary function of switchgear in an electrical distribution system?",
"opts": [
"To generate electrical power.",
"To protect electrical circuits from overloads and faults.",
"To measure electrical energy consumption.",
"To provide electrical outlets for appliances."
]
},
{
"n": 28,
"stem": "What is the purpose of a circuit breaker in electrical control gear?",
"opts": [
"To measure voltage and current.",
"To provide power to electrical loads.",
"To disconnect electrical circuits in case of overcurrent or short circuits.",
"To control the speed of electric motors."
]
},
{
"n": 29,
"stem": "In the context of instrumentation, what does the term \"calibration\" refer to?",
"opts": [
"The process of converting analog signals to digital signals.",
"Adjusting an instrument to ensure accurate and consistent measurements.",
"The maximum measurement range of an instrument.",
"The display unit used to visualize measurement values."
]
},
{
"n": 30,
"stem": "What is the primary purpose of a digital filter in digital signal processing?",
"opts": [
"To convert analog signals to digital signals.",
"To remove noise and unwanted components from digital signals.",
"To increase the sampling rate of a signal.",
"To modulate digital signals for transmission."
]
}
]"""
FIX = {}
KEY = {
    1: ("b", "Instrumentation engineers measure and control industrial processes."), 2: ("b", "Distributed Control System."), 3: ("b", "Physical quantity → electrical signal."),
    4: ("c", "Ampere is the unit of current."), 5: ("a", "Proportional-Integral-Derivative."), 6: ("b", "PLCs control machines and processes."), 7: ("b", "Modbus (also Modbus TCP) is widely used industrially."),
    8: ("c", "Networked sensors share data easily."), 9: ("c", "SIS brings the process to a safe state."), 10: ("c", "Bit-banging drives I/O pins directly in software."),
    11: ("b", "Genetic Algorithm."), 12: ("d", "Human-Machine Interface."), 13: ("d", "A discrete-time exponential is not continuous-time."), 14: ("a", "Error."),
    15: ("b", "Data loggers record and archive measurements."), 16: ("b", "Feedforward acts on measured disturbances before they affect the output."), 17: ("a", "Signal-to-Noise Ratio."),
    18: ("c", "Settling time."), 19: ("b", "Load cells measure force/ weight."), 21: ("b", "Detect presence or absence without contact."), 22: ("c", "Interlocks prevent hazardous conditions."),
    23: ("c", "DNS translates names to IP addresses."), 24: ("c", "The pump converts mechanical energy into hydraulic pressure and flow."), 26: ("a", "DC to AC."),
    27: ("b", "Switchgear protects, controls and isolates circuits."), 28: ("c", "Interrupts overcurrent and short-circuit faults."), 29: ("b", "Adjusting/ comparing against a standard for accuracy."),
    30: ("b", "Removing noise and unwanted components."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "In a feedback loop, the desired value that the controller tries to maintain is called the", ["setpoint", "error", "manipulated variable", "disturbance"], "a",
            "The setpoint is the target; the controlled (process) variable is compared with it to form the error."),
    new_mcq(2, T, "Compared with hydraulic systems, pneumatic systems are generally", ["cleaner and safer in explosive or food environments, but lower in force", "higher in force density", "more precise in positioning under load", "incompressible"], "a",
            "Air is clean, cheap and non-flammable, but compressible, so force and positioning accuracy are lower."),
    dict(saq(1, T, "What is a SCADA system? Describe its main components and give one application in Bhutan's power or water sector. (5 marks)",
        [("SCADA: supervisory control and data acquisition - centralised monitoring and supervisory control of geographically spread assets", 1.5), ("Components: field sensors/ actuators, RTUs/ PLCs, communication network, master station/ servers, HMI, historian, alarms", 2.5),
         ("Application: e.g. BPC grid/ substation monitoring, DGPC hydropower plants, thromde water supply pumping and reservoirs", 1)],
        "SCADA (Supervisory Control and Data Acquisition) is a system for monitoring and supervisory control of equipment spread over a large area. Components: field instruments and actuators; remote terminal units (RTUs) or PLCs that collect data and execute commands; a communication network (fibre, radio, GSM); master station servers; operator HMI screens with alarms; and a historian for data storage and reports. Applications in Bhutan: Bhutan Power Corporation's load dispatch centre monitoring substations and transmission lines, hydropower plant control by DGPC, and thromde water supply systems monitoring pumps, tanks and flows."), real=False, new=True),
    saq(2, T, "Explain the role of a circuit breaker in electrical switchgear, and describe the different types of circuit breakers commonly used in electrical distribution systems. (5 marks)",
        [("Role: automatically interrupts current on overload/ short circuit/ earth fault (with relays), manual switching, isolation and protection of equipment and people, reset and reuse", 2), ("Types: MCB, MCCB, ELCB/ RCCB (RCD), ACB, vacuum CB, SF6 CB, oil CB; voltage levels and uses", 3)],
        "A circuit breaker is an automatically operated switch that detects abnormal conditions (overload, short circuit, earth fault - directly or through protective relays) and interrupts the current to protect equipment and people; it can also be used to switch circuits on and off manually and, unlike a fuse, can be reset and reused. Types: low voltage - miniature circuit breakers (MCB) for final circuits, moulded case circuit breakers (MCCB) for feeders, residual current devices (RCCB/ ELCB) for earth leakage protection, air circuit breakers (ACB) for main LV panels; medium/ high voltage - vacuum circuit breakers (11-33 kV distribution), SF6 gas circuit breakers (33 kV and above), and older oil circuit breakers."),
    dict(saq(3, T, "Explain the 4-20 mA current loop used in industrial instrumentation. Why is 4 mA, not 0 mA, used as the minimum signal? (5 marks)",
        [("Analogue standard: transmitter sends current proportional to measured value (4 mA = 0%, 20 mA = 100%) over two wires, powered by loop supply (24 V DC)", 2), ("Advantages: current unaffected by wire resistance/ long distance, noise immunity, simple", 1.5),
         ("Live zero: 4 mA distinguishes 0% from a broken wire/ fault (0 mA), powers the transmitter; HART digital signal superimposed", 1.5)],
        "In a 4-20 mA loop a transmitter regulates the current in a two-wire circuit in proportion to the measured value - 4 mA represents 0% of range and 20 mA represents 100% (e.g. 0-10 bar). The loop is powered by a 24 V DC supply and read by a controller or PLC across a resistor. Because current is the same everywhere in a series loop, the signal is not affected by wire resistance over long distances and is resistant to electrical noise. A 'live zero' of 4 mA is used so that 0% can be told apart from a fault: a reading near 0 mA means a broken wire or failed transmitter; the 4 mA also provides power for two-wire transmitters. Digital HART signals can be superimposed on the loop."), real=False, new=True),
    saq(4, T, "Why and how important is calibration and maintenance in instrumentation and control engineering? (5 marks)",
        [("Calibration: compare instrument with traceable standard and adjust - ensures accuracy, compensates drift, traceability, regulatory/ quality compliance (ISO)", 2), ("Maintenance (preventive/ predictive): reliability, prevents failures and downtime, safety (SIS, interlocks), extends equipment life", 2),
         ("Impacts: product quality, safety, efficiency/ cost, records and schedules", 1)],
        "Calibration compares an instrument's readings with a traceable reference standard and adjusts it so measurements are accurate; instruments drift with time, temperature, vibration and wear, so without calibration control loops act on wrong values, giving poor product quality, waste, and unsafe conditions; calibration also provides traceability required by quality standards (ISO 9001, ISO/IEC 17025) and regulators. Maintenance - preventive, predictive and corrective - keeps sensors, valves, transmitters and controllers working reliably, prevents unplanned shutdowns, ensures safety systems and interlocks act when needed, and extends equipment life. Both should follow schedules with documented records."),
]
C1 = """Case I: Automated Water Treatment Plant
You are working as an instrumentation and control engineer for a municipal water treatment plant. The plant is responsible for treating and distributing clean drinking water to the city's residents. The plant utilizes various instruments, sensors, and control systems to ensure the water treatment process is efficient, safe, and meets regulatory standards. Recently, the plant has been experiencing challenges with the pH control system. The pH levels of the treated water are fluctuating outside the acceptable range, resulting in potential water quality issues. Your task is to investigate the issue and propose a solution by answering the following questions."""
C2 = """Case II: Instrumentation for a small hydropower plant (new case)
A 10 MW run-of-river hydropower plant in Bhutan is being modernised. Its old analogue panels must be replaced with a digital control and protection system. You are the instrumentation and control engineer responsible for the upgrade."""
Q += case("ice2023", 1, T, C1, items=[
    ("1. What instrumentation and control components are likely to be involved in monitoring and controlling pH levels in the water treatment process?", 5,
     [("pH sensors/ electrodes and transmitters, flow meters (water and chemical), controller (PID in PLC/ DCS/ SCADA), dosing pumps/ control valves for acid/ alkali (lime, soda ash, CO₂), mixing tanks/ static mixers, HMI, alarms, data logger", 5)],
     "pH electrodes (glass and reference) with transmitters (4-20 mA/ digital), sometimes duplicated for redundancy; flow meters on the water stream and chemical lines; a PID controller in a PLC/ DCS/ SCADA; final control elements - metering/ dosing pumps with variable speed drives or control valves for the acid/ alkali (e.g. lime, soda ash, caustic, CO₂); mixing tanks or static mixers; chemical tank level sensors; HMI screens, alarms and a data historian."),
    ("2. How would you approach diagnosing the problem with the pH control system?", 10,
     [("Review trends/ alarms and operating history; check when fluctuations started, related changes", 2), ("Check sensors: calibration with buffers, fouling/ coating, ageing electrode, reference junction, temperature compensation, compare with lab grab samples/ second probe", 3),
      ("Check final elements and chemicals: dosing pump/ valve performance, air locks, blockages, chemical strength and supply levels; mixing and sensor location/ dead time", 3), ("Check controller: tuning, mode, setpoint, nonlinearity of pH, feedforward on flow; raw water quality changes", 2)],
     "Use a systematic approach: (1) review historian trends, alarms and maintenance logs to see when and how the pH fluctuates and whether it correlates with flow changes, raw water quality or chemical deliveries; (2) check the measurement - clean and calibrate the pH electrodes with standard buffers, inspect for fouling, ageing or reference junction problems and temperature compensation, and compare readings with laboratory grab samples or a second probe; (3) check the final control elements - dosing pump stroke/ speed, valve response, blockages, air locks, chemical tank levels and chemical concentration; (4) check the process - mixing, sensor location (dead time between dosing point and sensor), changes in raw water alkalinity or flow; (5) check the controller - mode, setpoint, tuning (too aggressive gains cause oscillation, given pH's strongly nonlinear titration curve), and whether flow feedforward is used. Then identify the root cause."),
    ("3. What steps would you take to bring the pH control system back within the acceptable range?", 15,
     [("Immediate: manual control/ adjust dosing, verify with lab tests, protect supply (hold/ recirculate off-spec water), notify supervisors", 3), ("Fix instrumentation: clean/ calibrate/ replace pH probes, redundant probes with voting, repair/ replace dosing pump or valve, correct chemical strength", 4),
      ("Improve control: retune PID (or gain scheduling/ nonlinear pH control), add flow-paced feedforward dosing, reduce dead time (relocate sensor, improve mixing), staged/ two-stage neutralisation", 5), ("Verify and document: test under varying flows, alarms/ limits, update SOPs, train operators", 3)],
     "Immediate actions: switch to manual and adjust chemical dosing based on laboratory pH tests; if needed hold or recirculate off-specification water so it is not distributed; inform supervisors and the water quality team. Corrective actions: clean, recalibrate or replace faulty pH electrodes, install a redundant probe (two-out-of-three voting or comparison alarms); repair or replace worn dosing pumps or sticking valves, clear blockages, and check chemical strength and supply. Control improvements: retune the PID loop for the nonlinear pH process (or use gain scheduling/ characterised pH control); add flow-proportional feedforward so dosing follows water flow changes; reduce dead time by moving the sensor closer to a well-mixed point or improving mixing; use two-stage (coarse and trim) dosing if changes are large. Verification: test across low and high flows, set alarm limits and interlocks, document changes, update SOPs and train operators."),
    ("4. How can data logging and historical data analysis assist in resolving this issue?", 5,
     [("Trends show when/ how pH deviates, correlation with flow, raw water quality, dosing, maintenance; detect sensor drift; evaluate tuning; root-cause; verify fix; predictive maintenance; reporting/ compliance", 5)],
     "Historical data show the pattern of pH deviations (time of day, oscillation period, sudden steps) and allow correlation with flow rates, raw water quality, dosing pump output, chemical deliveries and maintenance events - pointing to the root cause; they reveal slow sensor drift (by comparison with lab data), help evaluate controller tuning, verify that the corrective actions worked, support predictive maintenance and provide records for regulatory compliance."),
    ("5. What preventive measures can be implemented to avoid similar problems in the future?", 15,
     [("Preventive maintenance and calibration schedule for pH probes, pumps, valves; spares", 4), ("Redundant sensors, alarms/ deviation alarms, automatic shutdown/ diversion interlocks", 3), ("Robust control design: feedforward, tuned/ adaptive control, good mixing and sensor placement", 3),
      ("Monitoring of raw water quality, chemical quality control, SOPs, operator training, data analytics/ predictive maintenance, periodic audits", 5)],
     "Establish a preventive maintenance and calibration schedule for pH electrodes (weekly checks, buffer calibration, replacement at end of life), dosing pumps, valves and flow meters, with spare parts in stock; install redundant pH measurement with deviation alarms and automatic alarms/ interlocks to stop distribution or divert off-spec water; keep the improved control strategy (feedforward, proper tuning or adaptive control) with good mixing and sensor placement; monitor raw water quality and adjust dosing ahead of seasonal changes (e.g. monsoon); check chemical quality at delivery; write clear SOPs and train operators in troubleshooting; use the historian for trend monitoring and predictive maintenance; and carry out periodic audits of the control system."),
])
Q += case("ice2023", 2, T, C2, items=[
    ("1. List the main process variables that must be measured in the plant and the instruments you would use for each.", 10,
     [("Water level (forebay/ intake - ultrasonic/ radar/ pressure level), flow (penstock - ultrasonic/ electromagnetic flowmeter)", 3), ("Pressure (penstock - pressure transmitters), turbine speed (speed sensors/ tacho), vibration (accelerometers/ proximity probes)", 3),
      ("Temperature (bearings, windings, oil - RTDs/ thermocouples), electrical (voltage, current, power, frequency - CTs/ PTs, multifunction meters), gate/ wicket gate position (encoders)", 4)],
     "Forebay/ intake water level - radar, ultrasonic or submersible pressure level transmitters; penstock flow - ultrasonic transit-time or electromagnetic flowmeters; penstock and spiral-case pressure - pressure transmitters; turbine/ generator speed - speed sensors (magnetic pick-ups/ encoders); vibration and shaft displacement - accelerometers and proximity probes; bearing, stator winding and oil temperatures - RTDs (Pt100) and thermocouples; oil levels and cooling water flow; gate and guide-vane position - position encoders; electrical quantities (voltage, current, active/ reactive power, frequency) - CTs, PTs and multifunction meters; also sediment and intake trash rack differential level."),
    ("2. Describe the control loops needed for turbine speed/ frequency and water level control.", 10,
     [("Governor loop: speed/ frequency measured, PID governor adjusts wicket gates/ needle valve - isolated and grid-connected (droop) modes", 5), ("Level control: forebay level maintained by adjusting gate/ load (level-based power control) to avoid overflow/ air entry; set points, limits", 5)],
     "Speed/ frequency control: the governor measures turbine speed (or grid frequency) and compares it with the setpoint; a PID controller drives the hydraulic actuator of the wicket gates (or Pelton needle valves) to change water flow and power - in isolated mode it holds frequency, in grid mode it follows a power setpoint with droop characteristics. Water level control: in a run-of-river plant the forebay level is measured and the turbine output is adjusted (level-based power control) to keep the level within limits - preventing spillage of available water at high flows and air entry into the penstock at low levels; with limits, alarms and coordination with the governor."),
    ("3. Explain the protection and safety systems (interlocks) you would include.", 10,
     [("Mechanical: overspeed trip, vibration high, bearing temperature high, low lube oil, penstock pressure/ surge, emergency shutdown closing gates/ valves", 5), ("Electrical: generator differential, over/ under voltage and frequency, overcurrent/ earth fault, reverse power; SIS with independent sensors, fail-safe design, interlocks for start-up sequence", 5)],
     "Mechanical protection: overspeed trips (independent mechanical/ electronic), high vibration and bearing temperature trips, low lubricating oil pressure and level, cooling water failure, penstock high pressure/ surge and penstock rupture detection (flow difference) closing the main inlet valve. Electrical protection via numerical relays: generator differential, over/ under voltage and frequency, overcurrent and earth fault, reverse power, loss of excitation. Safety design: a separate safety instrumented system with independent sensors, fail-safe (de-energise to trip) logic, start-up and shutdown sequence interlocks, and emergency stop buttons."),
    ("4. Describe the architecture of the new digital control system and how the plant could be monitored remotely.", 10,
     [("Architecture: field instruments → I/O/ PLC unit controllers per unit and common systems → redundant network (fibre Ethernet, IEC 61850 for protection) → SCADA/ HMI servers, historian, engineering station", 6), ("Remote monitoring: secure link to utility control centre (VPN, firewall), dashboards, alarms by SMS, cybersecurity", 4)],
     "Architecture: smart field instruments wired (4-20 mA/ HART) or networked to unit control PLCs (one per turbine-generator) and a common-services PLC (intake, spillway, auxiliaries); numerical protection relays communicating over IEC 61850; a redundant fibre-optic Ethernet ring; SCADA servers with operator HMI stations, a historian and an engineering workstation in the control room; GPS time synchronisation. Remote monitoring: a secure connection (VPN through firewalls) to the utility's central control centre so the plant can be monitored and dispatched remotely, with web dashboards, SMS/ email alarms and remote diagnostics; cybersecurity measures (segmentation, access control, patching)."),
    ("5. How would you plan testing, commissioning and maintenance of the new system?", 10,
     [("Testing: FAT at vendor, SAT on site, loop checks, calibration, protection relay testing, simulated trips", 4), ("Commissioning: staged dry and wet commissioning, governor tuning, load rejection tests, documentation, operator training", 3), ("Maintenance: preventive/ predictive plan, calibration schedule, spares, backups of programs, condition monitoring", 3)],
     "Testing: factory acceptance tests of panels and software; site acceptance tests; loop checks from each instrument to the HMI; calibration of transmitters; secondary injection testing of protection relays and simulated trips of every interlock. Commissioning: dry commissioning (without water), then wet commissioning - spin tests, synchronisation, governor tuning, load acceptance and load rejection tests up to full load; update as-built documentation; train operators and maintenance staff. Maintenance: a preventive and predictive maintenance plan using condition monitoring (vibration, temperature trends), calibration schedules, spare parts stock, regular backups of PLC and SCADA programs, and periodic review of alarms and performance."),
])
for x in Q:
    if x.get("key", "").startswith("C2Q"):
        x["real"] = False
        x["new"] = True
PATTERN = STANDARD
