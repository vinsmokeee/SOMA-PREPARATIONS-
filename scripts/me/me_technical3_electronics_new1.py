"""ME Technical Paper III (Subject Specialisation Paper), Electronics and Communication Engineering: NEW questions, batch 1.
Written by Claude (not from a real paper) to give the specialisation more fresh questions. 47 MCQs (1 mark each, same style as the
BCSE 2025 paper). Every item is marked new, flagged for editors, and records no past-paper appearance (SOURCE year is None).
Topics are spread over the syllabus (network analysis, semiconductor devices, op-amps and timers, digital logic, signals and
systems, control systems, analogue and digital communication, information theory and coding, antennas and transmission lines,
satellite and mobile systems, fibre optics, computer networks, microcontrollers). All numerical answers were worked out with
python3. Only standard textbook facts are used (no Bhutan-specific or standards citations needed). Everything is in Claude's own
words. Answer keys: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, new_mcq = _c["RUBRIC"], _c["STANDARD"], _c["new_mcq"]

BATCH = "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 1"
GROUP_TAG = "electnew1"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "electronics-communication-engineering"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Electronics and Communication Engineering"
T = TOPIC

# (stem, options [correct first], explanation, issues)
_M = [
 ("A 12 V source is connected in series with a 3 kΩ resistor, and a 6 kΩ resistor is connected across the output terminals A-B. The Thevenin equivalent seen from A-B is:", ["8 V in series with 2 kΩ", "12 V in series with 9 kΩ", "4 V in series with 2 kΩ", "8 V in series with 9 kΩ"],
  "Vth = 12 x 6/(3 + 6) = 8 V (the open-circuit voltage with the load removed is the voltage across the 6 kΩ); Rth = 3 kΩ || 6 kΩ = 2 kΩ with the source shorted.", []),
 ("A 10 V step is applied to a series circuit of R = 10 kΩ and an uncharged C = 100 μF. After one time constant the capacitor voltage is about:", ["6.3 V", "3.7 V", "10 V", "9.5 V"],
  "Time constant = RC = 1 s; vc = 10(1 - e^-1) = 6.32 V.", []),
 ("The resonant frequency of a series circuit with L = 1 mH and C = 0.1 μF is about:", ["15.9 kHz", "159 kHz", "1.59 kHz", "5.0 kHz"],
  "LC = 10^-10 s^2, so √(LC) = 10^-5 s and f0 = 1/(2π x 10^-5) = 15.9 kHz.", []),
 ("For the series circuit with L = 1 mH, C = 0.1 μF and a resistance of 10 Ω, the quality factor at resonance is:", ["10", "100", "1", "0.1"],
  "Q = ω0L/R = (10^5 rad/s x 10^-3 H)/10 Ω = 10.", []),
 ("A heater is rated 1 kW at 230 V. Its resistance when working is about:", ["52.9 Ω", "4.35 Ω", "230 Ω", "23 Ω"],
  "R = V^2/P = 230^2/1000 = 52.9 Ω.", []),
 ("The Shannon capacity of a telephone channel of bandwidth 3 kHz and a signal-to-noise ratio of 30 dB is about:", ["29.9 kbit/s", "9.0 kbit/s", "90 kbit/s", "3.0 kbit/s"],
  "30 dB is a power ratio of 1000. C = B log2(1 + SNR) = 3000 x log2(1001) = 29.9 kbit/s.", []),
 ("Using Carson's rule, the bandwidth of a wideband FM broadcast signal with peak deviation 75 kHz and highest modulating frequency 15 kHz is:", ["180 kHz", "30 kHz", "90 kHz", "150 kHz"],
  "BW = 2(Δf + fm) = 2(75 + 15) = 180 kHz.", []),
 ("A carrier is amplitude modulated by a single tone with modulation index 0.6. The fraction of the total transmitted power carried in the sidebands is about:", ["15.3 %", "36 %", "60 %", "3.6 %"],
  "Sideband power / total = m^2/(2 + m^2) = 0.36/2.36 = 0.153.", []),
 ("An op-amp non-inverting amplifier has Rf = 90 kΩ and a resistor of 10 kΩ from the inverting input to ground. The closed-loop gain is:", ["10", "9", "-9", "-10"],
  "Gain = 1 + Rf/Rg = 1 + 9 = 10 (positive, no phase inversion).", []),
 ("A BJT has β = 100 and base current 40 μA. The collector current is:", ["4 mA", "0.4 mA", "40 mA", "4.04 mA"],
  "Ic = β Ib = 100 x 40 μA = 4 mA.", []),
 ("A transistor has a common-base current gain α = 0.98. Its common-emitter current gain β is:", ["49", "98", "0.02", "4.9"],
  "β = α/(1 - α) = 0.98/0.02 = 49.", []),
 ("The thermal voltage (kT/q) of a silicon junction at 300 K is approximately:", ["26 mV", "0.7 V", "2.6 mV", "260 mV"],
  "kT/q = 8.617 x 10^-5 eV/K x 300 K = 25.9 mV.", []),
 ("A 5.1 V Zener diode is fed from a 12 V supply through a 220 Ω series resistor and no load is connected. The Zener current is about:", ["31.4 mA", "54.5 mA", "23.2 mA", "7.0 mA"],
  "I = (12 - 5.1)/220 = 31.4 mA.", []),
 ("A full-wave rectifier delivers a sine wave of peak 10 V to its output stage (ideal diodes). The average (dc) output voltage is:", ["6.37 V", "3.18 V", "7.07 V", "10 V"],
  "Vdc = 2Vm/π = 20/π = 6.37 V (a half-wave rectifier would give 3.18 V).", []),
 ("A first-order RC low-pass filter has R = 1.6 kΩ and C = 0.1 μF. Its cut-off (-3 dB) frequency is about:", ["995 Hz", "160 Hz", "9.95 kHz", "625 Hz"],
  "fc = 1/(2πRC) = 1/(2π x 1.6 x 10^3 x 10^-7) = 995 Hz.", []),
 ("The 8-bit two's complement representation of -37 is:", ["11011011", "10100101", "11011010", "10100110"],
  "37 = 00100101; invert to 11011010 and add 1 to get 11011011.", []),
 ("The signal-to-quantisation-noise ratio of a uniform 10-bit quantiser for a full-scale sine wave is approximately:", ["62 dB", "48 dB", "80 dB", "10 dB"],
  "SQNR = 6.02N + 1.76 dB = 60.2 + 1.76 = 62 dB.", []),
 ("The physical length of a half-wave dipole for 100 MHz in free space (ignoring end effects) is:", ["1.5 m", "3 m", "0.75 m", "15 m"],
  "λ = c/f = 3 m, so λ/2 = 1.5 m.", []),
 ("The free-space path loss of a 2 GHz link over a distance of 10 km (formula 32.44 + 20 log f(MHz) + 20 log d(km)) is about:", ["118 dB", "98 dB", "138 dB", "78 dB"],
  "32.44 + 66.02 + 20 = 118.5 dB.", []),
 ("A 50 Ω transmission line is terminated by a 100 Ω resistive load. The voltage standing wave ratio (VSWR) on the line is:", ["2", "3", "1.5", "0.5"],
  "Γ = (100 - 50)/(100 + 50) = 1/3, VSWR = (1 + 1/3)/(1 - 1/3) = 2.", []),
 ("An amplifier raises the voltage of a signal by a factor of 100 (input and output resistances equal). The voltage gain in decibels is:", ["40 dB", "20 dB", "100 dB", "10 dB"],
  "Gain = 20 log10(100) = 40 dB (a power ratio of 100 would be 20 dB).", []),
 ("The thermal noise power available from a resistor at 290 K in a 1 MHz bandwidth (kTB) is about:", ["-114 dBm", "-174 dBm", "-90 dBm", "-60 dBm"],
  "kTB = 1.38 x 10^-23 x 290 x 10^6 = 4 x 10^-15 W, which is -114 dBm (-174 dBm per Hz).", []),
 ("A 4-bit binary ripple counter is clocked at 1 MHz. The frequency at the output of the last (most significant) flip-flop is:", ["62.5 kHz", "250 kHz", "125 kHz", "500 kHz"],
  "Each stage divides by 2, so four stages divide by 16: 1 MHz/16 = 62.5 kHz.", []),
 ("A memory chip organised as 4K x 8 needs how many address lines?", ["12", "8", "10", "14"],
  "4K = 4096 = 2^12 locations, so 12 address lines are needed (8 data lines).", []),
 ("A 12-bit ADC with a 3.3 V reference has a resolution (one LSB) of about:", ["0.81 mV", "3.3 mV", "0.081 mV", "8.1 mV"],
  "LSB = 3.3 V/4096 = 0.806 mV.", []),
 ("An optical fibre has a core refractive index of 1.48 and a cladding index of 1.46. The numerical aperture is about:", ["0.24", "0.02", "1.48", "0.97"],
  "NA = √(n1^2 - n2^2) = √(2.1904 - 2.1316) = 0.242.", []),
 ("A QPSK modem transmits 9600 bit/s. Its symbol (baud) rate is:", ["4800 baud", "9600 baud", "2400 baud", "19200 baud"],
  "QPSK carries 2 bits per symbol, so baud rate = 9600/2 = 4800.", []),
 ("The bit rate of a primary-rate E1 line carrying 32 time slots of 64 kbit/s each is:", ["2.048 Mbit/s", "1.544 Mbit/s", "2.0 Mbit/s", "64 Mbit/s"],
  "32 x 64 kbit/s = 2048 kbit/s, including slots used for framing and signalling.", []),
 ("A parallel-plate air capacitor has plate area 100 cm^2 and separation 1 mm. Its capacitance is about:", ["88.5 pF", "885 pF", "8.85 pF", "0.885 nF"],
  "C = ε0A/d = 8.854 x 10^-12 x 0.01/0.001 = 8.85 x 10^-11 F = 88.5 pF.", []),
 ("The reactance of a 0.1 H inductor at 50 Hz is:", ["31.4 Ω", "5 Ω", "314 Ω", "0.5 Ω"],
  "XL = 2πfL = 2π x 50 x 0.1 = 31.4 Ω.", []),
 ("A load takes 800 W of real power from a supply and the apparent power is 1000 VA. The reactive power is:", ["600 var", "200 var", "1800 var", "400 var"],
  "Q = √(S^2 - P^2) = √(10^6 - 6.4 x 10^5) = 600 var (power factor 0.8).", []),
 ("A red LED (forward voltage 2 V) is to be driven at 10 mA from a 5 V supply. The series resistor should be:", ["300 Ω", "500 Ω", "200 Ω", "700 Ω"],
  "R = (5 - 2)/0.010 = 300 Ω.", []),
 ("A radar receives an echo 200 μs after the pulse is sent. The target is at a range of:", ["30 km", "60 km", "3 km", "300 km"],
  "R = ct/2 = 3 x 10^8 x 200 x 10^-6 / 2 = 30 000 m.", []),
 ("The orbital period of a satellite in a circular low Earth orbit at about 550 km altitude is approximately:", ["95 minutes", "24 hours", "12 hours", "10 minutes"],
  "T = 2π√(r^3/μ) with r = 6921 km and μ = 3.986 x 10^14 m^3/s^2 gives about 95.5 minutes.", []),
 ("The decimal number 250 is equal to which hexadecimal number?", ["FA", "F5", "FF", "EA"],
  "250 = 15 x 16 + 10, so F (15) followed by A (10): FA.", []),
 ("In a half adder, the sum output is produced by an:", ["XOR gate", "AND gate", "OR gate", "NAND gate"],
  "Sum = A XOR B and carry = A AND B.", []),
 ("A 4-bit Johnson (twisted-ring) counter has how many distinct states in its sequence?", ["8", "4", "16", "2"],
  "A Johnson counter with n flip-flops has 2n states: 8 for n = 4.", []),
 ("A 555 timer monostable with R = 10 kΩ and C = 10 μF gives an output pulse of width about:", ["0.11 s", "0.69 s", "1.1 ms", "11 s"],
  "T = 1.1RC = 1.1 x 10^4 x 10^-5 = 0.11 s.", []),
 ("A 5 kHz sine wave is sampled at 8 kHz without any anti-aliasing filter. The frequency at which it appears after sampling is:", ["3 kHz", "5 kHz", "8 kHz", "13 kHz"],
  "The 5 kHz tone folds about fs/2 = 4 kHz: |5 - 8| = 3 kHz.", []),
 ("A second-order system has the characteristic equation s^2 + 4s + 16 = 0. Its percentage peak overshoot for a step input is about:", ["16 %", "50 %", "4 %", "0 %"],
  "ωn = 4 rad/s and ζ = 4/(2 x 4) = 0.5; overshoot = exp(-πζ/√(1 - ζ^2)) = 16.3 %.", []),
 ("The characteristic equation s^3 + 2s^2 + 3s + 10 = 0 has, according to the Routh array:", ["two roots in the right half of the s-plane", "all roots in the left half-plane", "one root in the right half-plane", "roots only on the imaginary axis"],
  "The first column is 1, 2, (2 x 3 - 10)/2 = -2, 10: two sign changes, so two right-half-plane roots and the system is unstable.", []),
 ("A superheterodyne receiver tuned to 1000 kHz has an intermediate frequency of 455 kHz and the local oscillator above the signal frequency. The image frequency is:", ["1910 kHz", "1455 kHz", "545 kHz", "910 kHz"],
  "Image = fs + 2 fIF = 1000 + 910 = 1910 kHz.", []),
 ("The minimum number of parity bits needed in a Hamming code to protect 4 data bits (single-error correction) is:", ["3", "2", "4", "1"],
  "The condition 2^p >= m + p + 1 gives 2^3 = 8 >= 4 + 3 + 1, so p = 3 (the Hamming (7,4) code).", []),
 ("The address field of an IPv6 packet header has a length of:", ["128 bits", "32 bits", "64 bits", "48 bits"],
  "An IPv6 address has 128 bits, against 32 bits for IPv4.", []),
 ("Which of the three main 5G service categories is intended for uses such as remote surgery or vehicle control that need very low delay and high reliability?", ["URLLC (ultra-reliable low-latency communication)", "eMBB (enhanced mobile broadband)", "mMTC (massive machine-type communication)", "GSM-R"],
  "5G NR defines eMBB, URLLC and mMTC; URLLC targets very small latency and high reliability.", []),
 ("The intrinsic impedance of free space is approximately:", ["377 Ω", "50 Ω", "75 Ω", "120 Ω"],
  "η0 = √(μ0/ε0) = 376.7 Ω.", []),
 ("The I2C serial bus uses how many signal lines (apart from ground and supply)?", ["Two: SDA and SCL", "Four: MOSI, MISO, SCK and SS", "One", "Three: TX, RX and CTS"],
  "I2C needs a serial data line (SDA) and a serial clock line (SCL); the four-wire description fits SPI.", []),
]

Q = [new_mcq(i + 1, T, s, o, "a", e, iss) for i, (s, o, e, iss) in enumerate(_M)]
PATTERN = STANDARD
