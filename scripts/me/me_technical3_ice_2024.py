"""ME Technical Paper III (Subject Specialisation Paper), Instrumentation and Control Engineering, BCSE 2024 - real paper (PDF sent
by the founder, 29 Nov 2026). Standard pattern, same as the 2025 paper (the latest), so it is ADDED to the paper's pattern.
Exam held 5 October 2024.
Repeats of 2025 questions (not loaded again; year 2024 recorded on the 2025 questions: supabase/data/me_technical3_repeats_ice_2024.sql):
MCQ 7 (Ziegler-Nichols method), MCQ 11 ('span'), MCQ 16 (purpose of a signal conditioner), Part II Q4 (feedback and
feedforward control - word for word 2025 Part II Q1).
Replaced by new MCQs of the same kind (marked new): 6 ('output independent of the input' - wrongly worded), 12 (controller and
actuator both 'execute' control action), 15 (transfer functions: more than one option defensible), 21 (an ideal op-amp has both
infinite bandwidth and low output impedance), 29 ((c) and (d) both describe the Laplace transform's use).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Instrumentation and Control Engineering): BCSE 2024, batch 1"
GROUP_TAG = "ice2024"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "instrumentation-control-engineering"
ADDS_TO_PAPER = True  # 2025 is the latest Instrumentation and Control Engineering paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2024 Main Examination, Technical Paper III, Instrumentation and Control Engineering", "year": 2024, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Instrumentation and Control Engineering"

MCQ = r"""[
{
"n": 1,
"stem": "Which of the following devices converts physical parameters into electrical signals?",
"opts": [
"Actuator",
"Transducer",
"Amplifier",
"Oscillator"
]
},
{
"n": 2,
"stem": "In a PID controller, what does the \"D\" stand for?",
"opts": [
"Direct",
"Differential",
"Derivative",
"Discrete"
]
},
{
"n": 3,
"stem": "What is the primary function of a PLC?",
"opts": [
"Data storage",
"Process control",
"Signal amplification",
"Power supply regulation"
]
},
{
"n": 4,
"stem": "Which communication protocol is commonly used in industrial automation?",
"opts": [
"HTTP",
"FTP",
"HART",
"SMTP"
]
},
{
"n": 5,
"stem": "What is the purpose of a feedback loop in a control system?",
"opts": [
"To amplify the signal",
"To reduce noise",
"To provide system stability",
"To increase power supply"
]
},
{
"n": 6,
"stem": "In which type of control system is the output independent of the input?",
"opts": [
"Open-loop",
"Closed-loop",
"Feedback",
"Feedforward"
]
},
{
"n": 7,
"stem": "What is the Ziegler-Nichols method used for?",
"opts": [
"Signal filtering",
"System modelling",
"PID controller tuning",
"Data acquisition"
]
},
{
"n": 8,
"stem": "Which sensor is commonly used for temperature measurement?",
"opts": [
"LVDT",
"Thermocouple",
"Strain gauge",
"Tachometer"
]
},
{
"n": 9,
"stem": "What does SCADA stand for?",
"opts": [
"Supervisory Control and Data Acquisition",
"System Control and Data Analysis",
"Supervisory Computation and Data Administration",
"Systematic Control and Data Automation"
]
},
{
"n": 10,
"stem": "Which of the following is a non-contact type of sensor?",
"opts": [
"Thermistor",
"RTD",
"Ultrasonic sensor",
"Strain gauge"
]
},
{
"n": 11,
"stem": "What does the term \"span\" refer to in instrumentation?",
"opts": [
"The range of the input signal",
"The difference between maximum and minimum values of the measured variable",
"The width of the control signal",
"The delay in the feedback loop"
]
},
{
"n": 12,
"stem": "Which component in a control system is responsible for executing control actions?",
"opts": [
"Sensor",
"Transmitter",
"Controller",
"Actuator"
]
},
{
"n": 13,
"stem": "What is the term for the measure of a system's ability to maintain stability in the presence of disturbances?",
"opts": [
"Sensitivity",
"Robustness",
"Precision",
"Accuracy"
]
},
{
"n": 14,
"stem": "Which control strategy uses a model to predict future outputs and minimize error?",
"opts": [
"PID control",
"Adaptive control",
"Model Predictive Control (MPC)",
"Feedforward control"
]
},
{
"n": 15,
"stem": "In which type of system is a transfer function used to describe the input-output relationship?",
"opts": [
"Analog system",
"Digital system",
"Dynamic system",
"Static system"
]
},
{
"n": 16,
"stem": "What is the purpose of a signal conditioner?",
"opts": [
"To amplify signals",
"To convert signals to a desired form",
"To filter noise",
"All of the above"
]
},
{
"n": 17,
"stem": "Which device is used to measure pressure?",
"opts": [
"Potentiometer",
"Thermocouple",
"Manometer",
"Oscilloscope"
]
},
{
"n": 18,
"stem": "What does an LVDT measure?",
"opts": [
"Temperature",
"Pressure",
"Displacement",
"Velocity"
]
},
{
"n": 19,
"stem": "Which of the following is an example of an analog-to-digital converter?",
"opts": [
"DAC",
"ADC",
"PLC",
"PID"
]
},
{
"n": 20,
"stem": "In a control system, what is the purpose of a compensator?",
"opts": [
"To introduce additional poles and zeros",
"To adjust the gain",
"To improve the system's stability and performance",
"To convert analog signals to digital"
]
},
{
"n": 21,
"stem": "Which of the following is a characteristic of an ideal operational amplifier?",
"opts": [
"Infinite bandwidth",
"Zero input impedance",
"Finite gain",
"Low output impedance"
]
},
{
"n": 22,
"stem": "What does the term \"slew rate\" refer to in an operational amplifier?",
"opts": [
"Maximum output voltage",
"Maximum rate of change of output voltage",
"Input offset voltage",
"Bandwidth"
]
},
{
"n": 23,
"stem": "Which device is used to measure flow rate?",
"opts": [
"Thermistor",
"Turbine flow meter",
"Capacitive sensor",
"Inductive sensor"
]
},
{
"n": 24,
"stem": "What is the primary function of a relay in a control system?",
"opts": [
"Signal amplification",
"Switching",
"Signal conditioning",
"Data transmission"
]
},
{
"n": 25,
"stem": "What is the Nyquist criterion used for?",
"opts": [
"Determining system stability",
"Calculating control gains",
"Designing compensators",
"Measuring signal strength"
]
},
{
"n": 26,
"stem": "What is a Bode plot used to analyze?",
"opts": [
"Time domain response",
"Frequency domain response",
"Spatial domain response",
"Thermal response"
]
},
{
"n": 27,
"stem": "What is the purpose of a dead zone in a control system?",
"opts": [
"To filter noise",
"To prevent chattering",
"To increase sensitivity",
"To reduce response time"
]
},
{
"n": 28,
"stem": "Which of the following materials is commonly used for RTD (Resistance Temperature Detector) elements?",
"opts": [
"Copper",
"Platinum",
"Nickel",
"Iron"
]
},
{
"n": 29,
"stem": "What is the Laplace transform primarily used for in control engineering?",
"opts": [
"Time domain analysis",
"Signal amplification",
"Frequency domain analysis",
"System modeling and analysis"
]
},
{
"n": 30,
"stem": "What does the term \"hysteresis\" refer to in control systems?",
"opts": [
"The delay in the system response",
"The tendency of a system to oscillate",
"The dependence of the system's state on its history",
"The system's sensitivity to external noise"
]
}
]"""
KEY = {
    1: ("b", "A transducer converts a physical quantity into an electrical signal."), 2: ("c", "D = Derivative."),
    3: ("b", "A PLC's main job is process (machine) control."), 4: ("c", "HART is an industrial field communication protocol; the others are internet protocols."),
    5: ("c", "Feedback corrects deviations and keeps the system stable at the set point."), 7: None,
    8: ("b", "Thermocouples measure temperature."), 9: ("a", "Supervisory Control and Data Acquisition."),
    10: ("c", "An ultrasonic sensor measures without touching the object."), 13: ("b", "Robustness is the ability to stay stable and perform despite disturbances and uncertainty."),
    14: ("c", "Model Predictive Control uses a process model to predict future outputs and optimise control moves."),
    17: ("c", "A manometer measures pressure."), 18: ("c", "An LVDT measures linear displacement."),
    19: ("b", "ADC = analog-to-digital converter."), 20: ("c", "A compensator (lead/lag) improves stability and transient/steady-state performance."),
    22: ("b", "Slew rate is the maximum rate of change of the output voltage (V/us)."), 23: ("b", "A turbine flow meter measures flow rate."),
    24: ("b", "A relay is an electrically operated switch."), 25: ("a", "The Nyquist criterion determines closed-loop stability from the open-loop frequency response."),
    26: ("b", "A Bode plot shows gain and phase against frequency."), 27: ("b", "A dead zone stops small fluctuations from causing constant switching (chattering)."),
    28: ("b", "Platinum (e.g. Pt100) is the standard RTD element."), 30: ("c", "Hysteresis: the output depends on the history (direction) of the input."),
}
KEY = {k: v for k, v in KEY.items() if v}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "Which type of control system does NOT use feedback of the output to adjust the control action?", ["Open-loop control", "Closed-loop control", "Cascade control", "PID feedback control"], "a",
            "An open-loop system acts without measuring the output (e.g. a timed washing machine)."),
    new_mcq(2, T, "In a temperature control loop, which element measures the process variable?", ["Final control element", "Sensor (e.g. RTD)", "Controller", "Actuator"], "b",
            "The sensor/transmitter measures the process variable; the controller decides; the actuator/valve acts."),
    new_mcq(3, T, "A transfer function is defined as the ratio of the Laplace transform of the output to that of the input, assuming", ["all initial conditions are zero", "the input is a step", "the system is non-linear", "the output is constant"], "a",
            "Transfer functions apply to linear time-invariant systems with zero initial conditions."),
    new_mcq(4, T, "An ideal operational amplifier has", ["infinite input impedance", "zero input impedance", "finite open-loop gain", "high output impedance"], "a",
            "Ideal op-amp: infinite input impedance, infinite gain and bandwidth, zero output impedance."),
    new_mcq(5, T, "In control engineering, the Laplace transform converts a linear differential equation in time into", ["an algebraic equation in s", "a difference equation", "a non-linear equation", "a matrix of constants only"], "a",
            "Differentiation becomes multiplication by s, so differential equations become algebraic equations in s."),
    saq(1, T, "What are the steps involved in implementing a Genetic Algorithm for PID optimization?",
        [("Encode Kp, Ki, Kd as chromosomes; set ranges; create initial random population", 1.5), ("Fitness function from a performance index (ISE/IAE/ITAE, overshoot, settling time) by simulating the closed loop", 1.5),
         ("Selection, crossover, mutation to form new generations; elitism", 1.5), ("Repeat until stopping criterion; apply and verify best gains on the plant", 0.5)],
        """1. Define the problem: the parameters to optimise are Kp, Ki and Kd, each with a search range.
2. Encode each candidate (Kp, Ki, Kd) as a chromosome (binary or real-valued) and create a random initial population.
3. Evaluate fitness: simulate the closed-loop response for each candidate using the process model and compute a cost such as ISE, IAE or ITAE, with penalties for overshoot, settling time or instability (fitness = 1/cost).
4. Selection: choose the fitter individuals (roulette wheel, tournament) as parents; keep the best few (elitism).
5. Crossover and mutation: combine parent genes and randomly mutate some to explore new values, forming a new generation.
6. Repeat evaluation and reproduction for many generations until fitness stops improving or a maximum number of generations is reached.
7. Take the best gains, test them in simulation and then on the real plant, fine-tuning if needed."""),
    saq(2, T, "What is the role of a Distributed Control System (DCS) in industrial automation? Discuss the advantages and key features of a DCS compared to traditional control systems.",
        [("Role: plant-wide control with controllers distributed near the process, connected by a network to operator stations", 2), ("Advantages/ features: redundancy and reliability, centralised monitoring with distributed control, integrated HMI, alarms, historian, scalability, easier configuration, many PID loops, batch management", 3)],
        """Role: a DCS controls a whole plant (e.g. refinery, power station, chemical or cement plant). Control functions are distributed among controllers located near the process units, all linked by a high-speed network to central operator stations, engineering workstations and data historians.
Advantages and features compared with traditional (central or hard-wired/ single-loop) control: no single point of failure - controllers, networks and power supplies are often redundant; centralised monitoring with an integrated HMI, alarm management and trend history; handles many continuous PID loops and complex strategies (cascade, ratio, batch recipes); modular and scalable - new units can be added; consistent configuration from one engineering database, with online changes and diagnostics; better data for optimisation and reporting."""),
    saq(3, T, "Explain the importance of a control valve's Cv rating.",
        [("Cv definition: flow (US gpm) of water at 60 °F through the valve with 1 psi pressure drop", 2), ("Importance: correct sizing - too large gives poor control near closed/ hunting; too small cannot pass max flow; used with Q = Cv√(ΔP/SG) to select valve and trim; good rangeability", 3)],
        """The flow coefficient Cv is the flow of water (US gallons per minute at 60 °F) that passes through a valve with a pressure drop of 1 psi. It tells how much flow a valve can pass, so it is the basis of valve sizing: Q = Cv √(ΔP / SG) for liquids. Choosing the right Cv matters because an oversized valve operates almost closed, giving poor resolution, high gain and hunting, while an undersized valve cannot pass the maximum flow even when fully open. Matching Cv to the process (with suitable trim characteristic) gives good controllability over the operating range, stable loops and less wear and energy loss."""),
]
it = lambda text, m, kp, model: (text, m, kp, model)
C1 = """Case I: Optimization of Control System for a Chemical Plant Heating System
A chemical plant employs an electric heating system to maintain precise temperatures in multiple reaction vessels. The current control system uses a basic on/off control strategy implemented via a PLC. Recent performance reviews have highlighted issues with temperature stability and energy inefficiency. The plant has decided to upgrade the control system to enhance temperature control and reduce energy consumption.
Analyze the existing heating control system for the chemical plant and propose a comprehensive optimization strategy to improve temperature stability and energy efficiency."""
Q += case("ice2024", 1, T, C1, items=[
    it("1. Current System Analysis.", 10,
       [("On/off control causes cycling around set point, overshoot/ undershoot, poor stability", 4), ("Energy waste: full power switching, overshoot, heater wear; contactor wear; no tuning/ data", 3), ("Other: sensor placement/ calibration, interaction between vessels, no monitoring", 3)],
       "With on/off control the heater is either fully on or fully off, so temperature continuously cycles above and below the set point; the amplitude depends on the dead band and thermal lag, causing overshoot and poor stability that may affect product quality. Heating at full power and overshooting wastes energy, and frequent switching wears contactors and elements. The PLC logic gives no proportional action, no tuning and little data for analysis; sensors may be poorly placed or uncalibrated, and vessels may interact."),
    it("2. Optimization Strategy.", 15,
       [("Replace on/off with PID control per vessel, tuned (Z-N/ software), anti-windup", 5), ("Proportional power: SSR/ thyristor (SCR) power controller with time-proportioning or phase-angle control", 4),
        ("Better sensing (calibrated RTDs/ thermocouples), insulation, feedforward/ cascade where useful, energy monitoring and scheduling, peak-load management", 6)],
       "Use PID control for each vessel instead of on/off, tuned properly (e.g. Ziegler-Nichols then refined) with anti-windup and set-point ramping. Drive the heaters through solid-state relays or SCR power controllers so heating power is proportional to demand, avoiding full-power cycling. Improve measurement with calibrated RTDs in the right location. Add feedforward or cascade control where load changes are known (e.g. feed flow), improve insulation, schedule heating to avoid peak demand, and monitor energy use per vessel on an HMI/SCADA with alarms and trends."),
    it("3. Implementation Plan.", 15,
       [("Assessment and design: data collection, process models, specification", 4), ("Procurement, installation of SSR/SCR and sensors, PLC program update, HMI", 4),
        ("Testing: offline simulation, commissioning one vessel first, tuning, safety interlocks", 4), ("Training, documentation, phased roll-out with minimal downtime, review", 3)],
       "1. Assess: log current temperatures, energy use and cycling; build simple process models. 2. Design: select PID strategy, power controllers and sensors; update PLC/HMI design and safety interlocks (over-temperature cut-out). 3. Procure and install during planned shutdowns, one vessel or line at a time. 4. Program and simulate the new logic; commission on a pilot vessel, tune and verify. 5. Roll out to the remaining vessels. 6. Train operators and maintenance staff, update documentation, and review performance after a few weeks."),
    it("4. Expected Outcomes.", 10,
       [("Tighter temperature control (e.g. ±0.5-1 °C), less overshoot, consistent quality", 4), ("Energy saving, lower peak demand, longer equipment life, better data and maintenance, safety", 6)],
       "Temperature held closely at set point with little overshoot, giving consistent product quality and fewer rejected batches; lower energy consumption and peak demand because heating matches the load; less wear on heaters and switching devices; better monitoring, alarms and records for maintenance and audits; improved safety through proper interlocks."),
])
C2 = """Case II: Control System Optimization for a Chemical Plant
You have been assigned as a control engineer to optimize the control system of a chemical manufacturing plant. The plant produces various chemical products, and precise control of temperature, pressure, and flow rates is crucial to ensure product quality and safety. However, the existing control system is outdated and has limitations. Describe the steps you would take to assess the existing system, propose improvements, and implement the necessary changes to enhance the plant's control capabilities."""
Q += case("ice2024", 2, T, C2, items=[
    it("1. What are the key challenges and limitations of the existing control system in the chemical plant?", 5,
       [("Outdated hardware/ obsolete parts, limited capacity and diagnostics", 2), ("Poor loop performance, lack of integration/ data, safety and cyber gaps, operator difficulty", 3)],
       "Obsolete controllers with scarce spare parts; limited processing and I/O capacity; mostly simple single-loop control with poor tuning, so temperature, pressure and flow vary; little integration between units and poor data/historian; weak alarm management and diagnostics; outdated safety interlocks and no cybersecurity; operators depend on manual intervention."),
    it("2. How would you assess the performance of the current control system and identify areas that need improvement?", 10,
       [("Collect data: trends, alarms, downtime, quality records; interviews with operators", 3), ("Loop performance assessment: variability, oscillation, valve stiction, tuning, KPIs", 4), ("Instrument audit, safety/ HAZOP review, benchmark against standards; prioritise", 3)],
       "Gather historical trends, alarm logs, downtime and quality data and interview operators and maintenance staff. Perform a loop-by-loop performance assessment: measure variability, oscillation, offset and response, check valves for stiction and sensors for calibration, and review tuning. Audit field instruments and the control hardware/software for obsolescence. Review safety systems (HAZOP/ SIL). Compare KPIs with targets and benchmarks, then rank the problems by effect on quality, safety and cost."),
    it("3. Outline the steps involved in proposing and implementing control system improvements?", 15,
       [("Define objectives and requirements; feasibility and cost-benefit; options", 4), ("Detailed design: architecture (DCS/PLC/SCADA), instrumentation, control strategies, safety", 4),
        ("Procurement, FAT, installation, migration planning with minimal downtime, SAT/ commissioning, tuning", 4), ("Training, documentation, management of change, post-implementation review", 3)],
       "1. Define objectives (quality, safety, efficiency) and requirements. 2. Develop options and a cost-benefit case; get management approval. 3. Detailed design: system architecture (e.g. DCS with SIS), new instruments and valves, control strategies, alarm philosophy, cybersecurity. 4. Procure and carry out factory acceptance tests. 5. Plan the migration to minimise shutdown; install and wire. 6. Site acceptance testing, commissioning and loop tuning. 7. Train operators and maintenance staff; update documents under management of change. 8. Review performance and continue improving."),
    it("4. What control strategies and technologies would you consider to enhance temperature, pressure, and flow control?", 10,
       [("Strategies: well-tuned PID, cascade (e.g. temperature-flow), feedforward, ratio, split-range, override, MPC/ advanced control", 5), ("Technologies: DCS/ PLC with SCADA, smart HART/ fieldbus transmitters, smart valve positioners, historian, SIS", 5)],
       "Strategies: properly tuned PID loops; cascade control (reactor temperature → jacket/steam flow); feedforward for measured disturbances such as feed changes; ratio control for blending flows; split-range for heating/cooling; override/selective control for pressure limits; model predictive control for interacting multivariable units. Technologies: a modern DCS (or PLC/SCADA) with historian and alarm management, smart transmitters (HART/Fieldbus) with diagnostics, smart valve positioners, accurate flow meters (Coriolis, magnetic), and an independent safety instrumented system."),
    it("5. What benefits can the chemical plant expect to achieve after the control system optimization is complete?", 10,
       [("Product quality and consistency, less off-spec", 3), ("Safety and reliability, fewer trips", 3), ("Efficiency: energy and raw material savings, throughput, less maintenance, better data/ decisions", 4)],
       "More consistent product quality with less off-spec material; safer operation with tighter pressure and temperature control and modern interlocks; higher throughput and fewer unplanned shutdowns; lower energy and raw-material use; reduced maintenance through diagnostics; better data for decisions and compliance; less operator workload."),
])
PATTERN = STANDARD
