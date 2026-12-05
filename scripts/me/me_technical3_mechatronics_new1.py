"""ME Technical Paper III (Subject Specialisation Paper), Mechatronic Engineering: NEW questions, batch 1.
Written by Claude (not from a real paper) to fill the bank for specialisation `mechatronic-engineering`, which has only
the 2025 paper. 270 MCQs over sensors, actuators, microcontrollers, PLC, automation and SCADA, control systems,
electronics, signal conditioning, power electronics, robotics, machine elements, CAD/CAM and CNC, mechanical
measurement, communication protocols, IoT, electrical machines, instrumentation, safety and maintenance, and system
design. Every numeric answer was computed with python3. Every item is marked new, flagged for editors, and records no
past-paper appearance (SOURCE year is None). Everything is in Claude's own words. Standard-reference facts (MQTT, Modbus,
CAN, RS-485, I2C, SPI, IEC 61131-3) are recorded with their sources in ai_review.issues.
Answer keys: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, new_mcq = _c["RUBRIC"], _c["STANDARD"], _c["new_mcq"]

BATCH = "ME Paper III (Technical, Mechatronic Engineering): new questions, batch 1"
GROUP_TAG = "mechnew1"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "mechatronic-engineering"
MIN_WORDS = 0
ADDS_TO_PAPER = True  # the pattern was set by the 2025 module; this batch only adds questions
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Mechatronic Engineering"
T = TOPIC

# (stem, correct option, wrong, wrong, wrong, explanation); the correct option is rotated through a-d by position
_M = []
# ---- sensors and transducers
_M += [
("A Pt100 RTD has a resistance of 100 ohm at 0 degC and a temperature coefficient of about 0.00385 per degC. Its approximate resistance at 100 degC is:", "138.5 ohm", "100.385 ohm", "185 ohm", "38.5 ohm", "R = 100 x (1 + 0.00385 x 100) = 138.5 ohm."),
("A strain gauge with gauge factor 2.0 and nominal resistance 120 ohm is strained by 1000 microstrain. The change in its resistance is:", "0.24 ohm", "2.4 ohm", "0.12 ohm", "24 ohm", "dR/R = GF x strain = 2.0 x 0.001 = 0.002, so dR = 0.002 x 120 = 0.24 ohm."),
("An incremental encoder has 1024 pulses per revolution on channel A. Using x4 decoding of the A and B channels, how many counts are produced per revolution?", "4096", "1024", "2048", "512", "x4 decoding counts both edges of both channels: 1024 x 4 = 4096 counts."),
("An ultrasonic range finder measures an echo time of 11.6 ms for the round trip. Taking the speed of sound as 343 m/s, the distance to the object is about:", "1.99 m", "3.98 m", "0.99 m", "7.96 m", "Distance = speed x time / 2 = 343 x 0.0116 / 2 = 1.99 m (the pulse travels there and back)."),
("An LVDT is used mainly to measure:", "linear displacement", "temperature", "light intensity", "liquid pH", "A linear variable differential transformer gives an AC output proportional to the displacement of its core."),
("Which sensor type produces its own voltage without any external excitation?", "Thermocouple", "Strain gauge", "Thermistor", "Potentiometer", "A thermocouple generates a small emf (Seebeck effect) from the temperature difference of its junctions; the others need excitation."),
("A thermistor with a negative temperature coefficient (NTC) shows:", "falling resistance as temperature rises", "rising resistance as temperature rises", "constant resistance", "zero resistance above 0 degC", "NTC thermistors are semiconductor devices whose resistance decreases with increasing temperature."),
("A Hall-effect sensor is commonly used in mechatronic systems to detect:", "magnetic field or the position of a magnet", "gas concentration", "sound pressure", "humidity", "A Hall element gives a voltage proportional to the magnetic flux density, used for proximity, speed and current sensing."),
("Which proximity sensor can detect only metallic objects?", "Inductive sensor", "Capacitive sensor", "Ultrasonic sensor", "Photoelectric sensor", "An inductive sensor responds to eddy currents in metal; capacitive, ultrasonic and photoelectric types also sense non-metals."),
("The resolution of a sensor is best described as:", "the smallest change in input that gives a detectable change in output", "the difference between measured and true value", "the largest value it can measure", "the time to reach 63 percent of final value", "Resolution is the smallest input increment the sensor can distinguish; the other statements describe accuracy, range and time constant."),
("A potentiometer of 10 kohm is connected across 5 V and its wiper is at 30 percent of the travel. The output voltage is:", "1.5 V", "3.5 V", "0.3 V", "3.0 V", "Vout = 5 x 0.30 = 1.5 V for an unloaded potentiometer used as a voltage divider."),
("A load cell is basically made from:", "strain gauges bonded to an elastic member", "a coil and a ferrite core", "a photodiode and an LED", "a piezoelectric buzzer", "Force deforms the elastic body and the bonded strain gauges in a bridge convert the strain to a voltage."),
("Which sensor is most suitable for measuring the rotation speed of a shaft without touching it?", "Optical or magnetic pickup with a toothed or slotted disc", "Thermocouple", "Strain gauge", "Float switch", "A non-contact pickup counts pulses from the disc, and the pulse frequency is proportional to speed."),
("Hysteresis in a sensor means that:", "the output for a given input depends on whether the input is rising or falling", "the output changes with temperature only", "the output is always zero at zero input", "the sensor has no noise", "Hysteresis is the difference in output at the same input value when approached from opposite directions."),
("A piezoelectric sensor is best suited to measuring:", "dynamic force, pressure or vibration", "steady static force for hours", "temperature", "magnetic field", "Piezoelectric charge leaks away, so it suits changing signals, not truly static loads."),
]
# ---- actuators
_M += [
("A stepper motor has a step angle of 1.8 degrees. How many full steps are needed for 5 revolutions?", "1000", "200", "500", "360", "One revolution = 360/1.8 = 200 steps, so 5 revolutions = 1000 steps."),
("A DC motor draws 4 A from a 24 V supply and has an efficiency of 75 percent. Its mechanical output power is:", "72 W", "96 W", "128 W", "18 W", "Input = 24 x 4 = 96 W; output = 0.75 x 96 = 72 W."),
("Which statement about a permanent-magnet DC motor is correct?", "Its speed is controlled by the armature voltage and its torque is proportional to armature current", "Its speed is fixed by supply frequency", "Its torque does not depend on current", "It cannot be reversed", "In a PMDC motor T = Kt x I, and speed rises with applied voltage; reversing the voltage reverses rotation."),
("The main advantage of a brushless DC (BLDC) motor over a brushed DC motor is:", "no brush wear and longer life", "it needs no controller", "it is cheaper", "it works only on AC", "BLDC motors commutate electronically, so there are no brushes to wear, but they need an electronic driver."),
("A pneumatic cylinder has a piston diameter of 50 mm and works at 6 bar gauge pressure. The theoretical push force is about:", "1178 N", "2356 N", "589 N", "11 780 N", "Area = pi x 0.05^2 / 4 = 1.963 x 10^-3 m2; force = 6 x 10^5 x 1.963 x 10^-3 = 1178 N."),
("A hydraulic cylinder with a piston area of 20 cm2 must give a force of 10 kN. The required pressure is:", "50 bar", "5 bar", "200 bar", "500 bar", "p = F/A = 10 000 / (20 x 10^-4) = 5 x 10^6 Pa = 50 bar."),
("A servo motor system differs from a stepper motor system mainly because a servo:", "uses feedback to correct position error", "has no motor", "cannot hold position", "always runs open loop", "Servo systems compare the commanded and measured positions, so errors are corrected; basic steppers run open loop."),
("A 5/2 directional control valve in pneumatics has:", "5 ports and 2 positions", "5 positions and 2 ports", "5 cylinders and 2 pumps", "5 bar and 2 bar settings", "The first number is the count of ports and the second the number of switching positions."),
("In hydraulic systems, the pressure relief valve is used to:", "protect the circuit from excess pressure", "increase the flow rate", "reverse the cylinder", "cool the oil", "It opens at a set pressure and sends oil back to the tank, protecting pump and components."),
("Stepper motor holding torque is the torque:", "that holds the shaft at rest with the winding energised", "available at maximum speed", "needed to start the load when the supply is off", "produced by the load", "Holding torque is the maximum static torque the energised motor can resist without losing position."),
("A DC motor has a back emf of 18 V when running from a 24 V supply with an armature resistance of 2 ohm. The armature current is:", "3 A", "12 A", "9 A", "6 A", "I = (V - Eb)/Ra = (24 - 18)/2 = 3 A."),
("Which actuator gives a very large force from small size and is typical for excavators and presses?", "Hydraulic cylinder", "Pneumatic cylinder", "Stepper motor", "Piezo actuator", "Oil is almost incompressible and works at high pressure, giving large forces compactly."),
("The pulse-width modulation (PWM) duty cycle of 25 percent applied to a 12 V DC motor drive gives an average voltage of about:", "3 V", "6 V", "9 V", "12 V", "Average voltage = duty cycle x supply = 0.25 x 12 = 3 V."),
("Microstepping in a stepper motor driver is used to:", "obtain smoother motion and finer resolution", "increase supply voltage", "remove the need for coils", "make the motor brushless", "The driver sets coil currents in fractions, giving positions between full steps."),
("A solenoid valve converts an electrical signal into:", "the opening or closing of a fluid path", "rotation of a shaft", "a temperature signal", "a digital word", "An energised coil pulls a plunger that shifts the valve spool or seat."),
]
# ---- microcontrollers
_M += [
("A 10-bit ADC has a reference voltage of 5 V. The voltage step (resolution) per count is about:", "4.88 mV", "5 mV", "9.77 mV", "1.22 mV", "5 / 1024 = 4.88 mV per count."),
("An Arduino Uno analogRead() returns 512 with a 5 V reference. The input voltage is about:", "2.5 V", "5 V", "1.25 V", "3.3 V", "512/1024 x 5 V = 2.5 V."),
("A 12-bit ADC with a 3.3 V reference reads a count of 2482. The input voltage is about:", "2.0 V", "3.3 V", "1.0 V", "2.48 V", "V = 2482 / 4096 x 3.3 = 2.0 V."),
("An 8-bit DAC with a 5 V full scale is loaded with the code 128. The output is about:", "2.5 V", "5 V", "1.28 V", "0.128 V", "Output = 128/256 x 5 = 2.5 V."),
("A microcontroller timer clocked at 16 MHz with a prescaler of 64 ticks at:", "250 kHz", "1 MHz", "64 kHz", "25 kHz", "16 000 000 / 64 = 250 000 Hz, so each tick is 4 microseconds."),
("An 8-bit timer overflows after 256 counts. With a 250 kHz timer clock, the overflow period is:", "1.024 ms", "256 ms", "1 ms exactly", "4 ms", "256 x 4 microseconds = 1024 microseconds = 1.024 ms."),
("What is the main purpose of an interrupt in a microcontroller?", "To respond immediately to an event by running a special routine", "To erase flash memory", "To increase the clock speed", "To stop the program permanently", "An interrupt suspends the main code, runs the interrupt service routine, then resumes."),
("A watchdog timer is used to:", "reset the processor if the program hangs", "measure temperature", "generate the clock", "store variables", "The program must clear the watchdog regularly; if it fails to, the timer resets the system."),
("Which of these is a Harvard architecture feature?", "Separate memories and buses for program and data", "Single shared memory for code and data", "No registers", "No program counter", "Harvard devices such as AVR and PIC fetch instructions and data over separate buses."),
("The ARM Cortex-M series is based on a:", "32-bit RISC core", "4-bit CISC core", "8-bit core with no pipeline", "64-bit server core only", "Cortex-M cores are 32-bit RISC processors designed for embedded use."),
("A pull-up resistor on a push-button input is used to:", "keep the input at a defined high level when the button is open", "increase button current", "reduce the supply voltage", "make the input analogue", "Without it, an open input would float; the resistor pulls it to logic high until the button grounds it."),
("In embedded systems, button contact bounce is usually handled by:", "debouncing in hardware or software", "increasing baud rate", "adding more RAM", "using a bigger crystal", "Contacts make and break several times within a few milliseconds, so a filter or a delay check is used."),
("A PWM signal on a microcontroller is produced mainly by which on-chip peripheral?", "Timer/counter", "UART", "Watchdog", "EEPROM", "A timer compares its count with a set value to switch the output, setting frequency and duty cycle."),
("An LED needs 10 mA at 2 V forward drop and is driven from a 5 V pin. The series resistor should be about:", "300 ohm", "500 ohm", "30 ohm", "3 kohm", "R = (5 - 2) / 0.010 = 300 ohm."),
("Memory that keeps its contents with the power off and can be rewritten byte by byte in a microcontroller is:", "EEPROM", "SRAM", "DRAM", "Register file", "EEPROM is non-volatile and byte-erasable; SRAM and DRAM lose data without power."),
]
# ---- PLC and ladder logic
_M += [
("In ladder logic, a normally open (NO) contact passes power flow when:", "its input bit is ON (1)", "its input bit is OFF (0)", "the PLC is in stop mode", "the output coil is de-energised", "A NO contact is true only when the addressed bit is 1; a NC contact is true when it is 0."),
("A rung has contacts A and B in series driving coil Y. The logic function is:", "Y = A AND B", "Y = A OR B", "Y = NOT A", "Y = A XOR B", "Series contacts must all be true for power flow, which is AND logic; parallel branches give OR."),
("A start button, a stop button and a seal-in (latching) contact are used in a motor rung. The seal-in contact is placed:", "in parallel with the start button", "in series with the start button", "across the motor terminals", "in the power supply", "The motor's own contact keeps the coil energised after the start button is released."),
("In the stop-start circuit of a PLC, the stop button is normally wired as normally closed (NC) so that:", "a broken wire stops the motor (fail-safe)", "the button is cheaper", "the PLC needs fewer inputs", "the motor starts faster", "If the wire breaks, the input goes off and the motor stops, which is the safer failure."),
("An on-delay timer (TON) with a preset of 5 s starts timing when:", "its enabling rung condition becomes true", "the PLC is powered down", "the output coil turns OFF", "the preset is changed", "A TON accumulates time while the rung is true and sets its done bit when the preset is reached."),
("A PLC scan cycle consists of:", "reading inputs, executing the program, updating outputs", "only updating outputs", "only reading inputs", "compiling and downloading", "The CPU reads inputs into the image table, runs the logic, writes outputs, then repeats."),
("Which IEC 61131-3 language is a graphical language that resembles electrical relay circuits?", "Ladder diagram", "Structured text", "Instruction list", "Sequential function chart", "Ladder diagram (LD) uses rails, contacts and coils drawn like relay schematics."),
("Which IEC 61131-3 language is similar to Pascal and suited to complex calculations?", "Structured text", "Ladder diagram", "Function block diagram", "Instruction list", "Structured text (ST) is a high-level textual language with IF, CASE and loops."),
("A count-up counter (CTU) with a preset of 10 sets its done bit when:", "the accumulated count reaches 10", "the input is held ON for 10 s", "10 inputs are ON together", "the PLC has run 10 scans", "A CTU adds one on each false-to-true transition of its input until the accumulator equals the preset."),
("Digital output modules of a PLC driving heavy inductive loads usually use:", "relay or interposing relay outputs for isolation and current", "analogue inputs", "no protection", "direct connection to 415 V coils", "Relay outputs give isolation and higher switching current; interposing relays protect the module."),
("A PLC analogue input module accepts a 4-20 mA signal. A reading of 12 mA corresponds to what percent of the range?", "50 percent", "60 percent", "12 percent", "75 percent", "(12 - 4)/(20 - 4) = 8/16 = 50 percent."),
("In a 4-20 mA loop, a current of 0 mA indicates:", "a fault such as a broken wire", "zero process value", "maximum value", "normal operation", "The live zero at 4 mA lets a break (0 mA) be distinguished from a true zero reading."),
("A one-shot (rising-edge) instruction in ladder logic is used to:", "turn an output on for a single scan when an input changes from 0 to 1", "keep an output on forever", "reset the whole program", "count the scan time", "It detects a transition so an action runs once per button press."),
("Which device is commonly used to program or monitor a PLC on the plant floor with a touch screen?", "HMI (human-machine interface)", "Encoder", "Solenoid", "Contactor", "An HMI shows process data and allows operators to enter commands."),
("The Boolean expression Y = A.B + C is implemented in ladder logic as:", "A and B in series, in parallel with C", "A, B and C all in series", "A in parallel with B, in series with C", "A in series with C only", "The product A.B is a series path; the + C adds a parallel branch."),
]
# ---- industrial automation and SCADA
_M += [
("In SCADA, the field device that collects data at remote sites and sends it to the master station is the:", "RTU (remote terminal unit) or PLC", "printer", "UPS only", "keyboard", "RTUs and PLCs read field sensors and transmit data to the SCADA master."),
("SCADA stands for:", "Supervisory Control And Data Acquisition", "System Control And Digital Analysis", "Safe Control And Data Administration", "Supervised Computer Aided Data Access", "SCADA supervises and collects data from remote industrial processes."),
("In the automation pyramid, the level closest to the physical process is the:", "field level (sensors and actuators)", "enterprise level (ERP)", "management level", "planning level", "Field devices are at the bottom, followed by control (PLC), supervisory (SCADA/MES) and enterprise levels."),
("A DCS (distributed control system) is generally preferred over a single PLC when:", "a large continuous process with many control loops must be managed", "only one switch is controlled", "a lamp is turned ON", "no operator is present", "DCSs are designed for continuous process plants with many loops and integrated operator stations."),
("OPC UA is used in automation mainly to:", "exchange data between different vendors' systems in a standard way", "weld metal", "supply power to motors", "measure torque", "OPC UA is a platform-independent standard for industrial data communication."),
("In an industrial plant, an emergency stop circuit should be:", "hard-wired and independent of normal PLC logic", "controlled only by software", "without any reset requirement", "wired to a lamp only", "Emergency stops should act through hard-wired safety relays so that they work even if the PLC fails."),
("A variable frequency drive in an automated conveyor system is used mainly to:", "control the speed of an AC motor", "measure temperature", "store data", "convert DC to light", "A VFD changes the frequency and voltage applied to the motor to vary its speed."),
("Which of the following is an advantage of automation over manual operation?", "Consistent quality and repeatability", "Zero initial cost", "No maintenance needed", "No training needed", "Automated systems repeat tasks identically, but they still need investment, training and maintenance."),
("Alarm flooding in a SCADA system refers to:", "too many alarms at once that operators cannot handle", "no alarms at all", "alarms being too loud", "a power surge", "Poorly set alarms can overload operators during an upset, so they should be rationalised."),
("A historian in a SCADA system is used to:", "store process data over time for trends and reports", "control motor starters", "supply the 24 V power", "measure pressure", "Historians log tag values with time stamps for trending, analysis and reporting."),
("In PLC networks, a 'tag' in SCADA software means:", "a named data point linked to an address in a device", "a physical label on a wire", "a type of fuse", "a security badge", "Tags map names such as TankLevel to registers or I/O addresses in controllers."),
("Which is the main purpose of a Safety Integrity Level (SIL) rating?", "To state how reliable a safety function must be", "To rate motor speed", "To measure sensor accuracy", "To state paint quality", "SIL (IEC 61508) classes the required risk reduction of a safety function."),
("Predictive maintenance in an automated plant relies on:", "monitoring vibration, temperature or current to forecast failures", "repair only after breakdown", "replacing parts every day", "ignoring sensors", "Condition data are used to plan maintenance before a failure occurs."),
("The term 'interlock' in machine control means:", "a condition that prevents an unsafe or wrong operation", "a gear coupling", "a type of bearing", "a data cable", "An interlock stops a machine from starting or running unless required conditions, such as a closed guard, are met."),
("A programmable logic controller differs from a general PC mainly because it is:", "built for harsh industrial environments with deterministic I/O", "unable to run programs", "only used for word processing", "always battery powered", "PLCs are rugged and give predictable real-time scanning of field I/O."),
]
# ---- control systems
_M += [
("The characteristic equation of a system is s^2 + 4s + 16 = 0. The undamped natural frequency is:", "4 rad/s", "16 rad/s", "2 rad/s", "8 rad/s", "wn^2 = 16 so wn = 4 rad/s."),
("For s^2 + 4s + 16 = 0 the damping ratio is:", "0.5", "1.0", "0.25", "2.0", "2 zeta wn = 4 and wn = 4, so zeta = 4/(2 x 4) = 0.5."),
("A second-order system with damping ratio 0.5 has a percentage overshoot of about:", "16 percent", "50 percent", "5 percent", "0 percent", "Mp = exp(-pi x 0.5 / sqrt(1 - 0.25)) = 16.3 percent."),
("A second-order system has zeta = 0.5 and wn = 4 rad/s. Its 2 percent settling time (4/(zeta wn)) is:", "2 s", "4 s", "0.5 s", "8 s", "ts = 4/(0.5 x 4) = 2 s."),
("The first-order system G(s) = 1/(2s + 1) has a time constant of:", "2 s", "1 s", "0.5 s", "4 s", "In the form 1/(Ts + 1), T = 2 s; the output reaches 63.2 percent of final value at t = T."),
("The steady-state value of the unit-step response of G(s) = 10/(s + 5) is:", "2", "10", "5", "0.5", "Final value = G(0) = 10/5 = 2."),
("The roots of s^2 + 3s + 2 = 0 lie at:", "-1 and -2, so the system is stable", "+1 and +2, so it is unstable", "0 and -3", "-3 and +2", "(s + 1)(s + 2) = 0; both roots are in the left half plane."),
("Using the Routh criterion, the system with characteristic equation s^3 + 2s^2 + 3s + K = 0 is stable for:", "0 < K < 6", "K > 6", "K < 0", "0 < K < 3", "First column: 1, 2, (6 - K)/2, K; all positive requires K > 0 and K < 6."),
("A gain of 100 expressed in decibels is:", "40 dB", "20 dB", "100 dB", "10 dB", "20 log10(100) = 40 dB."),
("For G(s) = 1/(0.1s + 1), the corner (break) frequency on the Bode plot is:", "10 rad/s", "0.1 rad/s", "1 rad/s", "100 rad/s", "The corner is at 1/T = 1/0.1 = 10 rad/s, where the gain is 3 dB down."),
("A root locus plot of an open-loop transfer function with 3 poles and 1 zero has how many branches?", "3", "1", "4", "2", "The number of branches equals the number of open-loop poles (or zeros if more)."),
("For G(s)H(s) = K/[s(s + 2)(s + 4)], the centroid of the root locus asymptotes is at:", "-2", "-6", "-3", "0", "Centroid = (sum of poles - sum of zeros)/(n - m) = (0 - 2 - 4)/3 = -2."),
("A unity feedback system has G(s) = 10/[s(s + 3)]. The steady-state error for a unit ramp input is:", "0.3", "3.33", "0.1", "0", "Kv = lim s G(s) = 10/3; ess = 1/Kv = 0.3."),
("In a PID controller, the derivative term mainly:", "reacts to the rate of change of error and improves damping", "removes steady-state error", "amplifies only constant error", "has no effect on stability", "Derivative action anticipates error trends and reduces overshoot, but it amplifies noise."),
("Integral action in a PID controller is used mainly to:", "remove steady-state error", "increase noise", "make the system faster than any other term", "stop the plant", "Integrating the error keeps changing the output until the error is zero."),
]
# ---- analogue and digital electronics
_M += [
("An inverting op-amp amplifier has Rin = 10 kohm and Rf = 100 kohm. Its voltage gain is:", "-10", "+10", "-11", "+11", "Gain = -Rf/Rin = -100/10 = -10; the output is inverted."),
("Find the closed-loop gain when the input signal is applied to the + terminal and the feedback network is 100 kohm (output to - terminal) with 10 kohm from the - terminal to ground:", "11", "10", "-10", "9", "Gain = 1 + Rf/R1 = 1 + 10 = 11."),
("The binary number 10110110 is equal to which decimal number?", "182", "180", "186", "154", "128 + 32 + 16 + 4 + 2 = 182."),
("The 8-bit two's complement representation of -5 is:", "11111011", "10000101", "00000101", "11111010", "Invert 00000101 to get 11111010 and add 1 to give 11111011."),
("The hexadecimal sum 0xAF + 0x1B equals:", "0xCA", "0xBA", "0xCB", "0xDA", "175 + 27 = 202 = 0xCA."),
("How many select lines does an 8-to-1 multiplexer need?", "3", "8", "4", "2", "2^3 = 8, so three select lines choose one of eight inputs."),
("The output of a 2-input NAND gate is LOW only when:", "both inputs are HIGH", "both inputs are LOW", "either input is HIGH", "either input is LOW", "NAND is the inverse of AND, so the output is 0 only for inputs 1 and 1."),
("Which gate gives output 1 when the two inputs are different?", "XOR", "XNOR", "NOR", "AND", "XOR is true when exactly one input is true."),
("A 555 timer in astable mode with R1 = 1 kohm, R2 = 10 kohm and C = 10 microfarad oscillates at about:", "6.9 Hz", "69 Hz", "0.69 Hz", "14 Hz", "f = 1.44 / ((R1 + 2R2) C) = 1.44 / (21 000 x 10^-5) = 6.86 Hz."),
("A 555 timer monostable with R = 100 kohm and C = 10 microfarad gives a pulse width of about:", "1.1 s", "0.1 s", "11 s", "1 ms", "T = 1.1 R C = 1.1 x 100 000 x 10^-5 = 1.1 s."),
("A zener diode of 5.1 V is fed from 12 V through a series resistor so that 20 mA flows (no load). The resistor value is about:", "345 ohm", "600 ohm", "255 ohm", "100 ohm", "R = (12 - 5.1)/0.02 = 345 ohm."),
("In a flip-flop, the JK input combination J = K = 1 on a clock edge causes the output to:", "toggle", "set", "reset", "hold", "A JK flip-flop toggles when both inputs are 1."),
("A 4-bit synchronous binary counter has how many distinct states?", "16", "4", "8", "15", "2^4 = 16 states, counting 0000 to 1111."),
("A BJT works as a closed switch when it is operated in:", "saturation", "cut-off", "the active region", "breakdown", "In saturation the collector-emitter voltage is very low, like a closed switch; cut-off is the open switch."),
("The input impedance of an ideal op-amp is:", "infinite", "zero", "100 ohm", "equal to its gain", "An ideal op-amp draws no input current; the output impedance is zero and gain is infinite."),
]
# ---- signal conditioning
_M += [
("The cut-off frequency of a first-order RC low-pass filter with R = 10 kohm and C = 0.1 microfarad is about:", "159 Hz", "1.59 kHz", "15.9 Hz", "100 Hz", "fc = 1/(2 pi R C) = 1/(2 pi x 10 000 x 10^-7) = 159 Hz."),
("According to the Nyquist theorem, a signal containing frequencies up to 5 kHz must be sampled at a rate greater than:", "10 kHz", "5 kHz", "2.5 kHz", "20 kHz", "The sampling rate must exceed twice the highest frequency: 2 x 5 = 10 kHz."),
("Aliasing in sampled systems is prevented by using a:", "low-pass anti-aliasing filter before the ADC", "high-pass filter after the DAC", "larger resistor", "bigger battery", "Removing frequencies above half the sampling rate before sampling prevents them folding into the band."),
("A strain gauge bridge produces a few millivolts. The first stage of signal conditioning is usually:", "an instrumentation amplifier", "a rectifier only", "a relay", "a transformer for 415 V", "An instrumentation amplifier amplifies small differential signals with high common-mode rejection."),
("The gain of a three-op-amp instrumentation amplifier is G = 1 + 2R/Rg. With R = 25 kohm and Rg = 1 kohm, the gain is:", "51", "50", "26", "25", "G = 1 + 2 x 25 / 1 = 51."),
("A sensor with 4-20 mA output is converted to voltage using a 250 ohm resistor. The voltage at 20 mA is:", "5 V", "1 V", "4 V", "20 V", "V = I R = 0.020 x 250 = 5 V (and 1 V at 4 mA)."),
("Common-mode rejection ratio (CMRR) of an amplifier measures its ability to:", "reject signals common to both inputs", "amplify noise", "increase supply voltage", "drive heavy loads", "A high CMRR means interference present equally on both inputs is suppressed."),
("A 12-bit ADC has an ideal signal-to-noise ratio of about:", "74 dB", "48 dB", "96 dB", "12 dB", "SNR = 6.02 N + 1.76 = 6.02 x 12 + 1.76 = 74 dB."),
("A sample-and-hold circuit before an ADC is used to:", "keep the input steady during conversion", "amplify the signal ten times", "generate PWM", "rectify the signal", "It holds the sampled voltage constant while the ADC converts it."),
("Shielded twisted-pair cable is used for low-level sensor signals mainly to:", "reduce electromagnetic interference", "increase signal voltage", "store energy", "reduce cable colour", "Twisting cancels induced magnetic noise and the shield blocks electric-field interference."),
("An analogue sensor signal of 0 to 10 V must be read by a 0 to 5 V ADC. The best simple conditioning is:", "a voltage divider or attenuator with a 2:1 ratio", "an amplifier of gain 2", "a diode only", "no change", "Halving the voltage maps 0-10 V into 0-5 V; a gain of 2 would exceed the ADC limit."),
("A Wheatstone bridge with all four resistors of 100 ohm is excited by 5 V. One arm changes to 101 ohm. The output is approximately:", "12.4 mV", "50 mV", "1.24 mV", "124 mV", "Vout = 5 x (101/201 - 1/2) = 12.4 mV; for small changes it is about V x dR / (4R) = 12.5 mV."),
("A notch filter at 50 Hz in an instrument is used to:", "remove mains interference", "pass only 50 Hz", "increase gain at 50 Hz", "convert AC to DC", "A notch filter strongly attenuates a narrow band around the mains frequency."),
("An opto-isolator in a signal path provides:", "electrical isolation between circuits", "extra gain only", "a clock signal", "mechanical support", "The light link between LED and phototransistor isolates the two sides electrically."),
("Linearisation of a thermistor signal is needed because:", "its resistance-temperature relation is non-linear", "it has no output", "it is digital", "it works only at 0 degC", "A thermistor curve is exponential, so hardware or look-up tables correct it."),
]
# ---- power electronics and drives
_M += [
("The average output voltage of a single-phase full-wave bridge rectifier with peak input 10 V (ideal diodes, resistive load) is:", "6.37 V", "3.18 V", "7.07 V", "10 V", "Vavg = 2 Vm / pi = 6.37 V."),
("The average output of an ideal half-wave rectifier with a peak of 10 V is:", "3.18 V", "6.37 V", "5 V", "7.07 V", "Vavg = Vm / pi = 3.18 V."),
("A buck converter has a 24 V input and a duty ratio of 0.25 (continuous conduction). The output voltage is:", "6 V", "96 V", "18 V", "24 V", "Vout = D x Vin = 0.25 x 24 = 6 V."),
("A boost converter with 12 V input and duty ratio 0.5 gives an output of:", "24 V", "6 V", "12 V", "18 V", "Vout = Vin/(1 - D) = 12/0.5 = 24 V."),
("A thyristor (SCR), once triggered, stops conducting when:", "the anode current falls below the holding current", "the gate current is removed", "the gate voltage is reversed always", "the temperature drops", "Only reducing the anode current below holding current (or reverse voltage) turns an SCR off; the gate loses control after turn-on."),
("A single-phase half-wave controlled rectifier with a 100 V peak supply fires at 90 degrees. The average load voltage is:", "15.9 V", "31.8 V", "50 V", "0 V", "Vavg = Vm (1 + cos alpha)/(2 pi) = 100 x 1/(6.283) = 15.9 V."),
("An H-bridge circuit is used to:", "reverse the direction of a DC motor", "step up AC voltage", "measure speed", "filter noise", "Switching diagonal pairs of transistors reverses the voltage across the motor."),
("A 4-pole, 50 Hz induction motor has a synchronous speed of:", "1500 rpm", "3000 rpm", "1000 rpm", "750 rpm", "Ns = 120 f / P = 120 x 50 / 4 = 1500 rpm."),
("A 4-pole induction motor on a 50 Hz supply runs at 1425 rpm. The slip is:", "5 percent", "1.5 percent", "10 percent", "25 percent", "s = (1500 - 1425)/1500 = 0.05."),
("A VFD supplies a 4-pole induction motor at 40 Hz. Its synchronous speed is:", "1200 rpm", "1500 rpm", "800 rpm", "2400 rpm", "Ns = 120 x 40 / 4 = 1200 rpm."),
("Freewheeling (flyback) diode across a relay coil or motor winding is used to:", "absorb the voltage spike when current is switched off", "increase coil current", "reverse the motor", "reduce the supply voltage permanently", "It gives the inductive current a path when the switch opens, protecting the transistor."),
("A MOSFET is preferred over a BJT for high-frequency switching mainly because:", "it is voltage-controlled and switches fast", "it needs large base current", "it conducts at zero gate voltage always", "it is only for AC", "A MOSFET gate draws almost no steady current and has no minority-carrier storage delay."),
("Which device is a three-phase thyristor converter used for?", "controlled DC supply to large DC motors", "storing digital data", "wireless links", "sensing temperature", "Phase-controlled converters supply adjustable DC to the armature of large DC drives."),
("In a PWM inverter driving an AC motor, increasing the carrier frequency generally:", "reduces current ripple but raises switching losses", "removes all losses", "stops the motor", "reduces voltage to zero", "Higher switching frequency smooths the current but each switching causes loss."),
("Regenerative braking in a drive means:", "braking energy is returned to the supply or storage", "the motor is short-circuited with no energy return", "the brake pads are cooled", "the motor stops being a motor", "The machine acts as a generator and sends energy back to the DC link or supply."),
]
# ---- robotics (kinematics, grippers, mobile robots)
_M += [
("A planar two-link arm has L1 = 0.5 m and L2 = 0.3 m, joint angles theta1 = 30 degrees and theta2 = 60 degrees (relative). The x coordinate of the end effector is about:", "0.433 m", "0.80 m", "0.55 m", "0.25 m", "x = L1 cos 30 + L2 cos 90 = 0.433 + 0 = 0.433 m (y = 0.25 + 0.30 = 0.55 m)."),
("The maximum reach of a planar two-link arm with L1 = 0.5 m and L2 = 0.3 m is:", "0.8 m", "0.2 m", "0.4 m", "0.15 m", "The arm is fully stretched when the links are aligned: 0.5 + 0.3 = 0.8 m (minimum reach is 0.2 m)."),
("A differential-drive mobile robot has right wheel speed 0.6 m/s and left wheel speed 0.4 m/s. Its forward speed is:", "0.5 m/s", "0.2 m/s", "1.0 m/s", "0.24 m/s", "v = (vr + vl)/2 = 0.5 m/s."),
("For the same robot with a wheel separation of 0.4 m, the turning rate is:", "0.5 rad/s", "0.2 rad/s", "2.0 rad/s", "0.8 rad/s", "omega = (vr - vl)/L = 0.2/0.4 = 0.5 rad/s, counter-clockwise."),
("A robot wheel of radius 0.1 m turns at 60 rpm. The linear speed of the robot (no slip) is about:", "0.63 m/s", "6.3 m/s", "0.1 m/s", "0.31 m/s", "v = omega r = (2 pi x 1 rev/s) x 0.1 = 0.628 m/s."),
("A two-finger parallel gripper must hold a 2 kg object using friction only, with friction coefficient 0.3 per finger. The minimum gripping force per finger (g = 9.81 m/s2) is about:", "32.7 N", "19.6 N", "65.4 N", "6.5 N", "2 mu F = m g, so F = 2 x 9.81 / (2 x 0.3) = 32.7 N."),
("A vacuum gripper is most suitable for handling:", "flat, smooth objects such as glass sheets or cartons", "rough porous bricks", "very hot liquids", "loose powders", "Suction needs a good seal, which flat non-porous surfaces provide."),
("A SCARA robot is best suited for:", "fast assembly and pick-and-place in a horizontal plane", "heavy vertical lifting only", "underwater welding", "painting car bodies with six axes", "SCARA arms are stiff vertically and compliant horizontally, ideal for assembly."),
("The Denavit-Hartenberg (DH) convention is used to:", "describe the frames and geometry of robot links systematically", "measure motor current", "program a PLC", "calibrate a camera only", "DH parameters (a, alpha, d, theta) define each link's frame so forward kinematics can be computed by matrix multiplication."),
("A 4 x 4 homogeneous transformation matrix combines:", "rotation and translation", "only speed", "only force", "only temperature", "The upper-left 3 x 3 block holds the rotation and the last column holds the position."),
("A singularity of a manipulator is a configuration where:", "the robot loses the ability to move in some direction", "the robot is switched off", "the gripper opens", "the program ends", "At a singularity the Jacobian loses rank, so some end-effector motions need very large joint speeds."),
("A six-axis arm is called a 6-DOF robot, which allows the end effector to reach:", "any position and orientation within its workspace", "only a single line", "only a plane", "only fixed positions", "Three degrees of freedom set position and three set orientation."),
("In a robot, a teach pendant is used to:", "move the robot and record points for a program", "cool the motors", "supply power", "measure air pressure", "The operator jogs the arm to positions and stores them for later playback."),
("An AGV (automated guided vehicle) following a magnetic tape on the floor is an example of:", "line-following navigation", "SLAM mapping", "GPS navigation", "teleoperation", "The vehicle detects the tape with magnetic sensors and steers along it."),
("SLAM in mobile robotics stands for:", "simultaneous localisation and mapping", "sensor load and motion", "static line and map", "simple laser and motor", "The robot builds a map while estimating its own position in it."),
]
# ---- mechanics and machine elements
_M += [
("A solid shaft of diameter 40 mm carries a bending moment of 200 N m. The maximum bending stress is about:", "31.8 MPa", "63.7 MPa", "15.9 MPa", "318 MPa", "sigma = 32 M / (pi d^3) = 32 x 200 / (pi x 0.04^3) = 31.8 MPa."),
("A 30 mm solid shaft twisted by 100 N m develops a peak shear stress of about:", "18.9 MPa", "37.7 MPa", "9.4 MPa", "189 MPa", "tau = 16 T / (pi d^3) = 16 x 100 / (pi x 0.03^3) = 18.9 MPa."),
("A motor delivers 50 N m at 1500 rpm. The power is about:", "7.85 kW", "75 kW", "0.785 kW", "78.5 kW", "P = T omega = 50 x (2 pi x 1500/60) = 7854 W."),
("A steel rod of 10 mm diameter carries a tensile load of 20 kN. The stress is about:", "255 MPa", "127 MPa", "510 MPa", "64 MPa", "Area = pi x 0.01^2/4 = 78.5 mm2; stress = 20 000/78.5 = 254.6 MPa."),
("A steel with E = 200 GPa is stressed to 100 MPa within elastic limit. The strain is:", "0.0005", "0.005", "0.002", "0.05", "Strain = stress/E = 100/200 000 = 5 x 10^-4."),
("A simply supported beam of span 3 m carries a central point load of 2 kN. The maximum bending moment is:", "1.5 kN m", "3 kN m", "6 kN m", "0.75 kN m", "M = W L / 4 = 2 x 3 / 4 = 1.5 kN m."),
("Over a 2 m simply supported span a uniform load of 4 kN/m acts along the whole length. What is the largest bending moment in the beam?", "2 kN m", "4 kN m", "8 kN m", "1 kN m", "M = w L^2 / 8 = 4 x 4 / 8 = 2 kN m at midspan."),
("A gear pair has a 20-tooth pinion driving a 60-tooth gear. The pinion torque is 5 N m and efficiency is 90 percent. The output torque is:", "13.5 N m", "15 N m", "1.5 N m", "4.5 N m", "Torque ratio = 3; output = 5 x 3 x 0.9 = 13.5 N m."),
("Two meshing spur gears of module 2 mm have 30 and 50 teeth. The distance between their centres is:", "80 mm", "160 mm", "40 mm", "100 mm", "Centre distance = m (z1 + z2)/2 = 2 x 80 / 2 = 80 mm."),
("A rolling bearing has basic dynamic capacity C = 20 kN and carries an equivalent load P = 10 kN. By the L10 formula for ball bearings, the life in million revolutions is:", "8", "2", "20", "6", "L10 = (C/P)^3 = 2^3 = 8 million revolutions."),
("A component yields at 250 MPa and the working stress is 100 MPa. The factor of safety is:", "2.5", "0.4", "150", "25", "FoS = yield stress / working stress = 250/100 = 2.5."),
("A motor pulley of 100 mm diameter runs at 1440 rpm and drives a 300 mm pulley by belt (no slip). The driven speed is:", "480 rpm", "4320 rpm", "1440 rpm", "240 rpm", "N2 = N1 x D1/D2 = 1440 x 100/300 = 480 rpm."),
("A ball screw with a lead of 5 mm turns at 3000 rpm. The nut moves at:", "250 mm/s", "15 mm/s", "500 mm/s", "25 mm/s", "Speed = lead x rev/s = 5 x 50 = 250 mm/s."),
("A spring of stiffness 5 N/mm is compressed by 12 mm. The force is:", "60 N", "0.42 N", "17 N", "600 N", "F = k x = 5 x 12 = 60 N."),
("Which of the following is used to transmit motion between two parallel shafts at a fixed speed ratio without slip?", "Spur gears", "Flat belt", "Friction clutch", "Universal joint", "Gears have positive engagement, so there is no slip; belts and friction drives can slip."),
]
# ---- CAD/CAM and CNC
_M += [
("In CNC programming, the G-code G01 commands:", "linear interpolation at the programmed feed rate", "rapid positioning", "clockwise circular interpolation", "dwell", "G00 is rapid traverse, G01 is straight-line cutting at feed, and G02/G03 are arcs."),
("In G-code, the M03 command means:", "spindle on, clockwise", "program end", "coolant off", "tool change", "M03 starts the spindle clockwise; M05 stops it and M30 ends the program."),
("A milling cutter with 4 teeth runs at 1200 rpm with a feed of 0.05 mm per tooth. The table feed rate is:", "240 mm/min", "60 mm/min", "24 mm/min", "2400 mm/min", "F = fz x z x N = 0.05 x 4 x 1200 = 240 mm/min."),
("The cutting speed for a 50 mm diameter workpiece turning at 800 rpm is about:", "126 m/min", "40 m/min", "1257 m/min", "12.6 m/min", "V = pi D N / 1000 = pi x 50 x 800 / 1000 = 125.7 m/min."),
("The spindle speed needed for a cutting speed of 100 m/min with a 20 mm diameter drill is about:", "1592 rpm", "5000 rpm", "159 rpm", "3183 rpm", "N = 1000 V / (pi D) = 100 000 / (pi x 20) = 1592 rpm."),
("A milling cut is 10 mm wide and 2 mm deep at a feed of 300 mm/min. The material removal rate is:", "6000 mm3/min", "600 mm3/min", "60 000 mm3/min", "3000 mm3/min", "MRR = width x depth x feed = 10 x 2 x 300 = 6000 mm3/min."),
("A drilled hole 30 mm long is made with a feed of 0.2 mm/rev at 500 rpm. The drilling time is:", "0.3 min", "3 min", "0.03 min", "0.6 min", "t = L / (f N) = 30 / (0.2 x 500) = 0.3 min."),
("In a Cartesian CNC machine, the point (0, 0) of the work coordinate system is the:", "work zero or program origin", "tool length", "spindle speed", "coolant point", "The programmer sets the part zero from which all coordinates are measured."),
("An absolute programming mode (G90) specifies coordinates:", "from the program origin", "from the previous point", "from the tool tip only", "as angles only", "In G90 all positions are absolute; in G91 they are incremental from the current point."),
("CAM software is mainly used to:", "generate tool paths and machine code from a CAD model", "draw circuits only", "test software", "design a logo", "CAM converts the geometry into toolpaths and post-processes them into G-code."),
("The STEP and IGES file formats are used mainly for:", "exchanging 3D CAD models between different software", "storing voice", "sending emails", "controlling motors", "They are neutral CAD data exchange formats."),
("In 3D printing by fused deposition modelling (FDM), the part is made by:", "extruding melted thermoplastic layer by layer", "cutting a block with a mill", "casting molten metal", "etching with acid", "A heated nozzle deposits filament along the sliced paths."),
("Tool nose radius compensation in a CNC lathe is used to:", "correct errors on tapers and arcs due to the rounded tool tip", "increase spindle speed", "change the coolant", "reduce program length", "The control offsets the path by the radius so the profile is cut accurately."),
("In a CNC machine, a closed-loop positioning system uses:", "feedback from encoders or scales on the axes", "no sensors", "only stepper counts", "manual hand wheels", "Position feedback lets the controller correct following errors."),
("Parametric modelling in CAD means that:", "dimensions and constraints drive the shape and can be edited later", "the part cannot be changed", "only 2D drawings are possible", "the model is stored as paper", "Changing a parameter updates the whole model automatically."),
]
# ---- mechanical measurement
_M += [
("A vernier caliper has 49 mm of the main scale divided into 50 vernier divisions (main scale division 1 mm). Its least count is:", "0.02 mm", "0.1 mm", "0.01 mm", "0.05 mm", "Least count = 1 mm - 49/50 mm = 0.02 mm."),
("A metric micrometer screw gauge has a pitch of 0.5 mm and 50 divisions on the thimble. The least count is:", "0.01 mm", "0.02 mm", "0.5 mm", "0.001 mm", "Least count = pitch / divisions = 0.5/50 = 0.01 mm."),
("A mercury (density 13 600 kg/m3) U-tube manometer shows a height difference of 100 mm. The pressure difference is about:", "13.3 kPa", "1.33 kPa", "133 kPa", "98 kPa", "p = rho g h = 13 600 x 9.81 x 0.1 = 13.34 kPa."),
("A water column manometer reads a height of 250 mm. The gauge pressure is about:", "2.45 kPa", "24.5 kPa", "0.245 kPa", "250 kPa", "p = 1000 x 9.81 x 0.25 = 2452 Pa."),
("A Pitot tube in an air duct (density 1.2 kg/m3) measures a dynamic pressure of 500 Pa. The air velocity is about:", "28.9 m/s", "20.4 m/s", "41.7 m/s", "14.4 m/s", "v = sqrt(2 p / rho) = sqrt(2 x 500/1.2) = 28.9 m/s."),
("Five readings of a length are 10.1, 10.0, 9.9, 10.2 and 9.8 mm. The mean is:", "10.0 mm", "10.1 mm", "9.9 mm", "50.0 mm", "Sum = 50.0 mm; mean = 50.0/5 = 10.0 mm."),
("For the same five readings (10.1, 10.0, 9.9, 10.2, 9.8), the sample standard deviation is about:", "0.158 mm", "0.5 mm", "0.0 mm", "0.025 mm", "Squared deviations sum to 0.10; divided by n - 1 = 4 gives 0.025, whose root is 0.158 mm."),
("Accuracy and precision differ because:", "accuracy is closeness to the true value, precision is repeatability", "they are the same thing", "precision is closeness to the true value", "accuracy is about sensor price", "A gauge can give very repeatable (precise) readings that are consistently off (inaccurate)."),
("A systematic error in a measurement:", "is consistent in size and direction and can often be corrected", "is always random", "cannot be reduced by calibration", "has zero effect", "Systematic errors such as zero error shift all readings the same way and are removed by calibration."),
("Two independent errors of 0.3 mm and 0.4 mm are combined. The root-sum-square total error is:", "0.5 mm", "0.7 mm", "0.1 mm", "0.12 mm", "sqrt(0.3^2 + 0.4^2) = sqrt(0.25) = 0.5 mm."),
("A temperature gauge of range 0-200 degC has an accuracy of 0.5 percent of full scale. The maximum error is:", "1 degC", "0.5 degC", "2 degC", "0.1 degC", "0.005 x 200 = 1 degC at any reading."),
("A magnetic pickup counts 600 pulses per second from a 12-tooth gear. The shaft speed is:", "3000 rpm", "50 rpm", "7200 rpm", "600 rpm", "Revolutions per second = 600/12 = 50; times 60 gives 3000 rpm."),
("The Bourdon tube is used to measure:", "pressure", "temperature", "flow of solids", "humidity", "A curved flattened tube straightens under internal pressure and moves a pointer."),
("Calibration of an instrument means:", "comparing it with a more accurate standard and adjusting or recording errors", "painting it", "replacing the battery", "making it larger", "Calibration relates instrument readings to a traceable reference."),
("An orifice plate flow meter measures flow by relating it to:", "the pressure drop across the restriction", "temperature of the pipe wall", "the colour of the fluid", "the pipe length only", "The flow rate is proportional to the square root of the differential pressure."),
]
# ---- communication protocols
_M += [
("A UART link works at 9600 baud with 8 data bits, no parity and 1 stop bit (10 bits per character in total). The time to send one character is about:", "1.04 ms", "10.4 ms", "0.104 ms", "9.6 ms", "10 bits / 9600 bits per second = 1.04 ms."),
("In SPI communication, the signal that selects which slave is active is called:", "chip select (CS or SS)", "SDA", "TX", "CANH", "The master pulls the slave's CS line low to select it."),
("A SPI master sends 16 bits at a 2 MHz clock. The transfer time is:", "8 microseconds", "32 microseconds", "0.8 microseconds", "80 microseconds", "16 bits / 2 000 000 = 8 microseconds."),
("The I2C bus uses how many signal wires (apart from ground)?", "2 (SDA and SCL)", "4", "1", "3 with chip select", "I2C needs only the data line SDA and the clock line SCL with pull-up resistors."),
("In I2C, a device is addressed by:", "a 7-bit (or 10-bit) address sent after the start condition", "a chip select line", "its baud rate", "its serial number only", "Each slave has an address and the master puts it on the bus after the start condition."),
("Sending an address byte and two data bytes on I2C at 100 kHz (9 clock pulses per byte, ignoring start and stop) takes about:", "270 microseconds", "30 microseconds", "2.7 ms", "90 microseconds", "3 bytes x 9 bits = 27 clocks; 27 / 100 000 = 270 microseconds."),
("The standard CAN 2.0A identifier is 11 bits long. How many different identifiers can be formed?", "2048", "256", "1024", "4096", "2^11 = 2048."),
("In a CAN bus, which message wins arbitration when two nodes transmit together?", "The message with the lowest identifier value", "The message with the highest identifier", "The longest message", "The one from the oldest node", "A dominant 0 beats a recessive 1 bitwise, so the lowest ID has the highest priority."),
("CAN uses differential signalling on the lines:", "CAN_H and CAN_L", "SDA and SCL", "TX and RX only", "MOSI and MISO", "Differential pairs improve noise immunity in vehicles and plants."),
("Modbus RTU frames are checked for errors using:", "a 16-bit CRC", "an 8-bit parity only", "a SHA-256 hash", "a check digit on the address", "Modbus RTU appends two CRC-16 bytes to each frame."),
("In Modbus, function code 03 is used to:", "read holding registers", "write a single coil", "read discrete inputs", "restart the device", "Code 03 reads one or more holding registers; 01 reads coils, 02 inputs, 05 writes a coil."),
("RS-485 is widely used in industry because it:", "uses differential signals over long distances with several nodes", "is wireless", "needs no wires", "works only over one metre", "RS-485 can span up to about 1200 m and supports multi-drop networks."),
("Which protocol is most suited for connecting a PLC to remote I/O through a deterministic industrial Ethernet network?", "PROFINET or EtherCAT", "HTTP only", "SMTP", "Bluetooth audio", "Industrial Ethernet systems such as PROFINET and EtherCAT offer real-time performance."),
("In the OSI model, the protocol TCP works at the:", "transport layer", "physical layer", "application layer", "data link layer", "TCP is a transport protocol giving reliable connection-oriented delivery."),
("A device on an IPv4 network 192.168.1.0/24 can have how many usable host addresses?", "254", "256", "24", "255", "A /24 has 256 addresses; subtracting the network and broadcast addresses leaves 254."),
]
# ---- IoT basics
_M += [
("MQTT is an IoT protocol based on:", "publish and subscribe through a broker", "direct request and reply between two PCs only", "serial cable only", "a mechanical link", "Clients publish to topics and subscribers receive them through a broker."),
("MQTT typically uses which default TCP port (without encryption)?", "1883", "80", "502", "25", "The standard unencrypted MQTT port is 1883; 8883 is used with TLS."),
("In MQTT, quality of service level 2 means that a message is delivered:", "exactly once", "at most once", "at least once with no check", "never", "QoS 0 is at most once, QoS 1 at least once and QoS 2 exactly once."),
("LoRaWAN is chosen for IoT sensors mainly because it offers:", "long range with very low power and low data rate", "very high video bandwidth", "short range only", "high power draw", "LoRa trades speed for range and battery life."),
("An IoT node draws 80 mA for 1 s every 60 s and 0.01 mA while sleeping. Its average current is about:", "1.34 mA", "0.08 mA", "80 mA", "13.4 mA", "(80 x 1 + 0.01 x 59)/60 = 1.34 mA."),
("A 2400 mAh battery powers the node above (average 1.34 mA). The life is about:", "74 days", "7.4 days", "1 year", "180 days", "2400/1.34 = 1790 h, about 74.5 days."),
("A gateway in an IoT system:", "connects local sensor networks to the internet or cloud", "only stores power", "measures temperature", "controls the motor shaft", "Gateways translate protocols and forward data between devices and the cloud."),
("The ESP32 microcontroller commonly used in IoT projects has built-in:", "Wi-Fi and Bluetooth", "a diesel engine", "a display only", "no memory", "The ESP32 integrates Wi-Fi and Bluetooth radios with a dual-core processor."),
("Ten sensor nodes each send a 4-byte value every minute. The data per 30-day month is about:", "1.73 MB", "17.3 MB", "0.17 MB", "173 MB", "4 x 10 x 60 x 24 x 30 = 1 728 000 bytes."),
("Edge computing in IoT means:", "processing data near the source instead of only in the cloud", "storing data only on paper", "using an old computer", "disabling networks", "Local processing reduces delay and network traffic."),
("TLS in an IoT connection is used to:", "encrypt and authenticate the communication", "increase the clock rate", "convert analogue to digital", "cool the device", "TLS protects data from eavesdropping and tampering."),
("Which is a common security weakness in IoT devices?", "Default passwords left unchanged", "Using encryption", "Regular updates", "Strong authentication", "Unchanged default credentials let attackers take control of devices."),
("HTTP REST APIs in IoT typically exchange data in the format:", "JSON", "WAV", "JPEG only", "Morse code", "JSON is a light text format widely used by web APIs."),
("OTA update on an IoT device means:", "updating the firmware over the air or network", "replacing the battery", "reading the sensor", "changing the antenna", "OTA lets firmware be fixed or upgraded remotely."),
("A digital twin is:", "a virtual model of a physical system updated with real data", "a copy of a sensor", "two identical motors", "a backup battery", "Live data keep the model in step with the real machine for monitoring and simulation."),
]
# ---- electrical machines basics
_M += [
("A transformer steps 230 V down to 23 V. If the primary has 1000 turns, the secondary has:", "100 turns", "10 000 turns", "230 turns", "23 turns", "N2 = N1 x V2/V1 = 1000 x 23/230 = 100 turns."),
("An ideal transformer steps 230 V down to 23 V and the secondary current is 10 A. The primary current is:", "1 A", "100 A", "10 A", "0.1 A", "Power is equal on both sides: 23 x 10 = 230 x I1, so I1 = 1 A."),
("The rated line current of a three-phase 100 kVA, 400 V machine is about:", "144 A", "250 A", "83 A", "433 A", "I = S / (sqrt(3) V) = 100 000 / (1.732 x 400) = 144.3 A."),
("A 6-pole induction motor is connected to a 50 Hz supply. The synchronous speed is:", "1000 rpm", "1500 rpm", "750 rpm", "3000 rpm", "Ns = 120 x 50 / 6 = 1000 rpm."),
("A single-phase load takes 5 A at 230 V and power factor 0.8. The real power is:", "920 W", "1150 W", "1437 W", "736 W", "P = V I cos phi = 230 x 5 x 0.8 = 920 W."),
("A 4-pole alternator turning at 1500 rpm generates a frequency of:", "50 Hz", "60 Hz", "25 Hz", "100 Hz", "f = P N / 120 = 4 x 1500 / 120 = 50 Hz."),
("The line voltage of a balanced star-connected system is 400 V. The phase voltage is about:", "231 V", "400 V", "693 V", "133 V", "Vphase = Vline / sqrt(3) = 400/1.732 = 231 V."),
("A motor takes 10 kW from the supply and delivers 8 kW at the shaft. The efficiency is:", "80 percent", "125 percent", "20 percent", "92 percent", "Efficiency = output / input = 8/10 = 80 percent."),
("A star-delta starter reduces the starting line current of a squirrel-cage motor to about:", "one third of the direct-on-line value", "double the direct-on-line value", "the same value", "one tenth of the value", "In star the phase voltage is 1/sqrt(3), so the starting current drops to 1/3."),
("Which motor develops the highest starting torque?", "DC series motor", "DC shunt motor", "Synchronous motor", "Squirrel-cage motor with large rotor reactance", "A series motor's torque rises with the square of current at start, giving very high starting torque."),
("The function of the commutator in a DC machine is to:", "reverse the armature current in the coils so that torque keeps one direction", "supply the field", "cool the rotor", "convert AC to DC supply", "The commutator with brushes switches coil currents as the coils pass the neutral zone."),
("Copper loss in a winding of 0.5 ohm carrying 10 A is:", "50 W", "5 W", "500 W", "20 W", "P = I^2 R = 100 x 0.5 = 50 W."),
]
# ---- instrumentation
_M += [
("A level transmitter gives 4-20 mA for a tank level of 0-5 m. At 10 mA the level is:", "1.875 m", "2.5 m", "2.0 m", "3.75 m", "Fraction = (10 - 4)/16 = 0.375; level = 0.375 x 5 = 1.875 m."),
("A pressure transmitter of range 0-10 bar outputs 16 mA. The pressure is:", "7.5 bar", "8.0 bar", "6.0 bar", "10 bar", "Fraction = (16 - 4)/16 = 0.75, so 7.5 bar."),
("The hydrostatic pressure at the bottom of a tank with 3 m of oil of density 800 kg/m3 is about:", "23.5 kPa", "2.4 kPa", "235 kPa", "78 kPa", "p = 800 x 9.81 x 3 = 23 544 Pa."),
("If the differential pressure across an orifice meter is increased four times, the flow rate increases by a factor of:", "2", "4", "16", "1.41", "Flow is proportional to sqrt(dP): sqrt(4) = 2."),
("A first-order instrument with time constant T reaches about what fraction of its final value after 5T?", "99.3 percent", "63.2 percent", "86.5 percent", "50 percent", "1 - exp(-5) = 0.9933."),
("A first-order instrument has a time constant of 3 s. After 6 s from a step input it reaches about:", "86.5 percent", "63.2 percent", "95 percent", "50 percent", "t = 2T gives 1 - exp(-2) = 0.865."),
("The span of an instrument with a range of 20 to 100 degC is:", "80 degC", "120 degC", "20 degC", "100 degC", "Span = upper range value - lower range value = 100 - 20 = 80 degC."),
("A thermocouple needs cold junction compensation because:", "the emf depends on the difference between the hot junction and reference junction temperatures", "it has no output", "it is digital", "its wires are very long", "The voltage reflects the temperature difference, so the reference temperature must be known or compensated."),
("A rotameter measures flow using:", "a float that rises in a tapered tube", "an ultrasonic pulse", "a strain gauge", "a turbine", "The float height shows the flow rate, since the annular area grows with height."),
("A P and ID (piping and instrumentation diagram) is used to:", "show pipes, equipment and instruments with their tags", "show the building roof", "list salaries", "give employee schedules", "It is the main document for control and instrumentation design and maintenance."),
("A HART signal on a 4-20 mA loop carries:", "digital data superimposed on the analogue current signal", "only video", "a power supply of 415 V", "mechanical torque", "HART adds a low-level digital communication to the 4-20 mA wires for configuration and diagnostics."),
]
# ---- safety and maintenance
_M += [
("A machine has an availability defined by MTBF/(MTBF + MTTR). With MTBF = 1000 h and MTTR = 10 h, the availability is about:", "99.0 percent", "90 percent", "99.9 percent", "10 percent", "1000/1010 = 0.990."),
("A component has a constant failure rate with MTBF = 1000 h. The probability it survives 500 h is about:", "0.61", "0.5", "0.37", "0.95", "R = exp(-500/1000) = 0.607."),
("Three components with reliabilities 0.9, 0.95 and 0.98 are in series. The system reliability is about:", "0.838", "0.943", "0.95", "0.98", "0.9 x 0.95 x 0.98 = 0.8379."),
("Two identical components with a reliability of 0.9 each are placed in parallel (redundancy). The system reliability is:", "0.99", "0.81", "0.9", "1.8", "1 - (1 - 0.9)^2 = 0.99."),
("Preventive maintenance is carried out:", "at planned intervals to avoid failures", "only after breakdown", "never", "only by operators", "It is scheduled by time or usage to reduce unexpected failures."),
("Lock-out/tag-out (LOTO) is used to:", "keep energy sources isolated while maintenance is done", "speed up the machine", "lubricate bearings", "measure vibration", "Locks and tags prevent anyone re-energising the machine during work."),
("A residual current device (RCD) of 30 mA is installed mainly to protect against:", "electric shock from earth leakage", "overheating of fuses", "low voltage", "short circuits only", "It trips when the current leaving and returning in the live and neutral wires differs by the trip rating."),
("Vibration analysis in condition monitoring is mainly used to detect:", "bearing wear, imbalance and misalignment of rotating machines", "software bugs", "paint quality", "network speed", "Changes in vibration amplitude or frequency reveal developing mechanical faults."),
("Which colour is normally used for safety signs that prohibit an action (such as no entry)?", "Red", "Green", "Blue", "Yellow-black", "Red with a white background and slash is used for prohibition; green signs show safe condition and yellow signs warn."),
("A fuse is rated 10 A for a 2 kW, 230 V heater. The heater current is about:", "8.7 A", "11.5 A", "0.87 A", "87 A", "I = P/V = 2000/230 = 8.7 A, so a 10 A fuse is suitable."),
("Lubrication in machines mainly reduces:", "friction and wear", "supply voltage", "signal noise", "magnetic field", "A lubricant film separates the moving surfaces and carries heat away."),
]
# ---- mechatronic system design
_M += [
("The V-model in mechatronic design links:", "each design stage with a matching test and verification stage", "only mechanical drawings", "only software code", "purchase and sales", "Requirements are tested against acceptance, design against integration, and so on up the right side of the V."),
("In selecting a motor for a load, the first step is usually to:", "calculate the load torque, speed and duty cycle", "choose the cheapest motor", "choose the largest motor", "pick the colour", "Required torque, speed and duty cycle define the motor and driver ratings."),
("A load needs 12 N m at 1000 rpm. With a 4:1 reduction gear at 90 percent efficiency, the motor torque required is about:", "3.33 N m", "48 N m", "2.7 N m", "13.3 N m", "Motor torque = 12 / (4 x 0.9) = 3.33 N m at 4000 rpm."),
("For the same load and gearbox, the motor speed required is:", "4000 rpm", "250 rpm", "1000 rpm", "3600 rpm", "Speed on the motor side = 1000 x 4 = 4000 rpm."),
("The inertia reflected to the motor shaft through a gear ratio N (motor turns N times the load) is:", "load inertia divided by N squared", "load inertia multiplied by N", "load inertia divided by N", "load inertia unchanged", "J_reflected = J_load / N^2."),
("In mechatronic design, 'concurrent engineering' means:", "mechanical, electrical and software teams work together from the start", "tasks done one after another in separate departments", "designing without testing", "buying a finished product", "Early integration across disciplines avoids late redesign."),
("Failure mode and effects analysis (FMEA) is used to:", "identify possible failures, their causes and effects before they occur", "program a PLC", "calibrate sensors", "draw a circuit", "Each failure mode is rated for severity, occurrence and detection to prioritise actions."),
("Which feature best describes a mechatronic system?", "Integration of mechanics, electronics, sensing and control software", "Only mechanical parts", "Only a computer program", "Only hydraulic hoses", "Mechatronics combines these disciplines to give intelligent products."),
("Hardware-in-the-loop (HIL) testing is used to:", "test a real controller against a simulated plant", "build a house", "measure dimensions", "cool electronics", "The controller hardware runs while a real-time model imitates the machine."),
("A motor delivers 2 N m continuously and 6 N m for short peaks. The selection should check that the continuous (RMS) torque is within the:", "rated torque of the motor", "peak torque of the load only", "colour code", "supply fuse only", "The thermal limit depends on RMS torque, which must be below the motor's continuous rating, while peaks must be below peak torque."),
("Modularity in mechatronic product design helps because:", "modules can be replaced, upgraded and tested separately", "all parts must be changed for a repair", "it makes assembly impossible", "it removes all sensors", "Modular designs ease maintenance, variants and re-use."),
]

S_REF = {
    "MQTT": "Reference (spec pages not opened; port/QoS/function-code facts seen in vendor docs via search, 1200 m RS-485 figure from general knowledge, flag for editor): OASIS MQTT Version 3.1.1 / 5.0 specification (QoS levels, port 1883/8883) https://mqtt.org/mqtt-specification/",
    "Modbus": "Reference (spec pages not opened; port/QoS/function-code facts seen in vendor docs via search, 1200 m RS-485 figure from general knowledge, flag for editor): Modbus Organization, Modbus Application Protocol Specification V1.1b3 (function codes) https://modbus.org/specs.php",
    "CAN": "Reference (spec pages not opened; port/QoS/function-code facts seen in vendor docs via search, 1200 m RS-485 figure from general knowledge, flag for editor): Bosch CAN Specification 2.0 / ISO 11898-1 (arbitration, 11-bit identifier) https://www.can-cia.org/can-knowledge/",
    "RS485": "Reference (spec pages not opened; port/QoS/function-code facts seen in vendor docs via search, 1200 m RS-485 figure from general knowledge, flag for editor): TIA/EIA-485 overview (differential, multi-drop, about 1200 m) https://www.ti.com/lit/an/slla070d/slla070d.pdf",
    "PLC": "Reference (spec pages not opened; port/QoS/function-code facts seen in vendor docs via search, 1200 m RS-485 figure from general knowledge, flag for editor): IEC 61131-3 programming languages overview (PLCopen) https://plcopen.org/iec-61131-3",
}
def _src(stem):
    s = stem.lower(); r = []
    if "mqtt" in s: r.append(S_REF["MQTT"])
    if "modbus" in s: r.append(S_REF["Modbus"])
    if "can " in s or "can_" in s or "can bus" in s: r.append(S_REF["CAN"])
    if "rs-485" in s: r.append(S_REF["RS485"])
    if "iec 61131" in s: r.append(S_REF["PLC"])
    return r

Q = []
for _i, (_st, _c0, _w1, _w2, _w3, _ex) in enumerate(_M):
    _o = [_w1, _w2, _w3]; _p = _i % 4; _o.insert(_p, _c0)
    Q.append(new_mcq(_i + 1, T, _st, _o, "abcd"[_p], _ex, issues=_src(_st)))

PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions (5 questions)", "type": "short_answer", "count": 1, "marks_each": 20, "answer_any": None},
    {"title": "Section B: Case study (answer either Case I or Case II)", "type": "passage", "count": 2, "marks_each": 50, "answer_any": 1},
]
