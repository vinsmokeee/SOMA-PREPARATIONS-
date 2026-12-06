"""ME Technical Paper III (Subject Specialisation Paper), Electronics and Communication Engineering: NEW questions, batch 2.
Written by Claude (not from a real paper): 9 short answers (5 marks each) and 3 case studies (50 marks each, split 20/15/15 like the
BCSE 2023 and 2025 papers). Every item is marked new, flagged for editors, and records no past-paper appearance (SOURCE year is None).
Topics are the ones earlier papers and batch 1 cover least, with worked numerical parts: Shannon capacity, RC filter, optical link budget,
free-space path loss, Karnaugh map, 8051 timer, Carson's rule, Zener regulator, subnetting; a microwave link budget with Fresnel zone
and earth bulge, a solar-powered remote telecom site, and a battery-powered IoT sensor node. All numbers were worked out with python3.
Only standard textbook formulas are used (no Bhutan-specific facts, standards or doses), so no web sources are needed. Everything is in
Claude's own words. Answer keys and models: please check before publishing.
"""
import os, runpy, math, ipaddress, itertools
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, saq_new, case_new = _c["RUBRIC"], _c["STANDARD"], _c["saq_new"], _c["case_new"]

BATCH = "ME Paper III (Technical, Electronics and Communication Engineering): new questions, batch 2"
GROUP_TAG = "electnew2"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "electronics-communication-engineering"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Electronics and Communication Engineering"
T = TOPIC

Q = []


def kp_ok(kp, m):
    assert abs(sum(x for _, x in kp) - m) < 1e-9, (m, sum(x for _, x in kp), kp[0][0][:40])


def sa(n, stem, kp, model, issues=()):
    kp_ok(kp, 5)
    Q.append(saq_new(n, T, stem, kp, model, marks=5, issues=issues))


# ------------------------------------------------------------ numbers
B, snr_db = 3100, 30
snr = 10 ** (snr_db / 10)
cap = B * math.log2(1 + snr)
nyq = 2 * B
assert round(cap) == 30898 and nyq == 6200, cap
levels = 2 ** (cap / nyq)  # levels M with 2B log2 M = C
assert round(levels, 1) == 31.6, levels

fc = 1000.0
C_f = 100e-9
R_f = 1 / (2 * math.pi * fc * C_f)
g10 = 1 / math.sqrt(1 + 10 ** 2)
db10 = 20 * math.log10(g10)
assert round(R_f) == 1592 and round(db10, 1) == -20.0, (R_f, db10)

pt, loss_km, n_conn, loss_conn, margin_req, sens = -3.0, 0.35, 2, 0.5, 3.0, -28.0
L = 20
fib_loss = L * loss_km + n_conn * loss_conn
rx = pt - fib_loss - margin_req * 0  # received power without margin
sys_margin = rx - sens
assert round(fib_loss, 2) == 8.0 and round(rx, 1) == -11.0 and round(sys_margin, 1) == 17.0

f_mhz, d_km = 900, 5
fspl = 32.44 + 20 * math.log10(d_km) + 20 * math.log10(f_mhz)
ptx, gtx, grx = 30.0, 2.0, 12.0
prx = ptx + gtx + grx - fspl
assert round(fspl, 1) == 105.5 and round(prx, 1) == -61.5, (fspl, prx)

# k-map
def fval(a, b, c, d):
    return int((not b and not c) or (not b and not d) or (not a and not c and d))
mins = [i for i in range(16) if fval(*[(i >> k) & 1 for k in (3, 2, 1, 0)])]
assert mins == [0, 1, 2, 5, 8, 9, 10], mins

mc = 12e6 / 12
count = 1000
init = 65536 - count
assert init == 64536 and hex(init) == "0xfc18"

df, fm_hz = 75e3, 15e3
beta = df / fm_hz
carson = 2 * (df + fm_hz)
assert beta == 5.0 and carson == 180e3

vin_min, vin_max, vz, il_max, iz_min = 10.0, 14.0, 5.1, 0.020, 0.005
rs_max = (vin_min - vz) / (iz_min + il_max)
rs = 180.0
iz_noload = (vin_max - vz) / rs
pz = vz * iz_noload
assert round(rs_max) == 196 and round(iz_noload * 1000, 1) == 49.4 and round(pz * 1000) == 252

net = ipaddress.ip_network("192.168.10.0/24")
subs = list(net.subnets(new_prefix=26))
assert len(subs) == 4 and subs[1].network_address == ipaddress.ip_address("192.168.10.64") and subs[0].num_addresses - 2 == 62

sa(1, f"""A telephone-grade channel has a bandwidth of {B} Hz and a signal-to-noise ratio of {snr_db} dB.
a) State the Shannon-Hartley capacity theorem. (1 mark)
b) Calculate the channel capacity. (2 marks)
c) Find the Nyquist rate for a noiseless binary channel of the same bandwidth and the number of signal levels that would be needed to reach the capacity. (2 marks)""",
   [("a) C = B log2(1 + S/N): the maximum error-free bit rate for bandwidth B and signal-to-noise power ratio S/N (1 mark)", 1),
    (f"b) S/N = 10^(30/10) = 1000; C = 3100 x log2(1001) = {cap:,.0f} bit/s (about 30.9 kbit/s) (2 marks)", 2),
    (f"c) Nyquist (noiseless, binary): 2B = {nyq:,} bit/s; levels M from 2B log2 M = C: M = 2^({cap:,.0f}/{nyq:,}) = about {levels:.0f} levels (2 marks)", 2)],
   f"""a) The Shannon-Hartley theorem states that the highest rate at which information can be sent with an arbitrarily small error probability over a channel with bandwidth B hertz and signal-to-noise power ratio S/N is C = B log2(1 + S/N) bit/s.
b) A signal-to-noise ratio of 30 dB is a power ratio of 10^3 = 1000. C = 3100 x log2(1001) = 3100 x 9.967 = {cap:,.0f} bit/s, about 30.9 kbit/s.
c) For a noiseless channel with two levels the Nyquist limit is 2B = {nyq:,} bit/s. A multilevel signal with M levels carries 2B log2(M) bit/s, so reaching the capacity needs log2(M) = {cap / nyq:.2f}, i.e. M = about {levels:.0f} levels. In practice noise limits how many levels can be distinguished, which is why the capacity is lower than an unlimited number of levels would suggest.""")

sa(2, f"""A first-order passive RC low-pass filter is to have a cut-off frequency of {fc:.0f} Hz.
a) Write the cut-off frequency formula and find R if C = 100 nF. (2 marks)
b) Calculate the attenuation (in dB) at 10 kHz. (2 marks)
c) State the roll-off rate. (1 mark)""",
   [("a) fc = 1/(2 pi R C); R = 1/(2 pi x 1000 x 100 x 10^-9) = 1.59 kohm (2 marks)", 2),
    (f"b) |H| = 1/sqrt(1 + (f/fc)^2) = 1/sqrt(101) = {g10:.4f}; 20 log10 = {db10:.1f} dB (2 marks)", 2),
    ("c) 20 dB per decade (6 dB per octave) above the cut-off frequency (1 mark)", 1)],
   f"""a) fc = 1 / (2 pi R C), so R = 1 / (2 pi x 1000 x 100 x 10^-9) = {R_f:,.0f} ohm, about 1.6 kohm (a standard 1.5 kohm gives fc = 1.06 kHz).
b) The gain of the filter is |H| = 1 / sqrt(1 + (f/fc)^2). At 10 kHz, f/fc = 10, so |H| = 1 / sqrt(101) = {g10:.4f}, which is 20 log10(0.0995) = {db10:.1f} dB.
c) Above the cut-off the output falls at 20 dB per decade of frequency (6 dB per octave), as shown by the answer to part (b): one decade above fc gives about -20 dB.""")

sa(3, f"""An optical fibre link of length {L} km uses a transmitter of {pt:.0f} dBm, fibre attenuation {loss_km} dB/km, {n_conn} connectors of {loss_conn} dB each, and a receiver with a sensitivity of {sens:.0f} dBm.
a) Calculate the total link loss and the received power. (2.5 marks)
b) Find the power margin. (1 mark)
c) State two ways to extend the link distance. (1.5 marks)""",
   [(f"a) Fibre loss = 20 x 0.35 = 7.0 dB; connectors = 2 x 0.5 = 1.0 dB; total = {fib_loss:.1f} dB; received power = -3 - 8 = {rx:.0f} dBm (2.5 marks)", 2.5),
    (f"b) Margin = received power - receiver sensitivity = -11 - (-28) = {sys_margin:.0f} dB (1 mark)", 1),
    ("c) Use a laser at 1550 nm (lower loss), higher transmit power, a more sensitive receiver (APD), fewer splices/ connectors, optical amplifier (EDFA) or repeater, single-mode fibre (1.5 marks)", 1.5)],
   f"""a) Fibre loss = 20 km x 0.35 dB/km = 7.0 dB. Connector loss = 2 x 0.5 = 1.0 dB. The total link loss is {fib_loss:.1f} dB, so the received power is -3 dBm - {fib_loss:.1f} dB = {rx:.0f} dBm.
b) The power margin is the received power minus the receiver sensitivity: -11 - (-28) = {sys_margin:.0f} dB. This margin must cover ageing, splices added for repairs, temperature and bending losses (a margin of 3 to 6 dB is usually kept), so the link is comfortable.
c) The link can be extended by using a longer wavelength with lower attenuation (1550 nm instead of 1310 nm), more transmit power, a more sensitive receiver (an avalanche photodiode), fewer connectors and splices, single-mode fibre, or optical amplifiers or repeaters along the route.""")

sa(4, f"""A mobile base station transmits {ptx:.0f} dBm at {f_mhz} MHz using an antenna of {gtx:.0f} dBi gain; the receiving antenna has a gain of {grx:.0f} dBi and is {d_km} km away in free space.
a) Write the free-space path loss formula for f in MHz and d in km. (1 mark)
b) Calculate the path loss. (2 marks)
c) Calculate the received power in dBm and in watts. (2 marks)""",
   [("a) FSPL (dB) = 32.44 + 20 log10(d km) + 20 log10(f MHz) (1 mark)", 1),
    (f"b) FSPL = 32.44 + 20 log10(5) + 20 log10(900) = 32.44 + 13.98 + 59.08 = {fspl:.1f} dB (2 marks)", 2),
    (f"c) Prx = 30 + 2 + 12 - {fspl:.1f} = {prx:.1f} dBm = {10 ** (prx / 10) * 1e-3:.2e} W (2 marks)", 2)],
   f"""a) Free-space path loss in decibels is FSPL = 32.44 + 20 log10(d) + 20 log10(f), with d in kilometres and f in megahertz.
b) FSPL = 32.44 + 20 log10(5) + 20 log10(900) = 32.44 + 13.98 + 59.08 = {fspl:.1f} dB.
c) Prx = Ptx + Gtx + Grx - FSPL = 30 + 2 + 12 - {fspl:.1f} = {prx:.1f} dBm. In watts, 10^({prx:.1f}/10) mW = {10 ** (prx / 10):.2e} mW = {10 ** (prx / 10) * 1e-3:.2e} W. Real mountain links also have diffraction, rain and obstruction losses on top of the free-space value.""")

sa(5, """Simplify the Boolean function F(A, B, C, D) = sum of minterms (0, 1, 2, 5, 8, 9, 10).
a) Draw the Karnaugh map and mark the groups. (2 marks)
b) Write the minimal sum-of-products expression. (2 marks)
c) State the advantage of implementing it with NAND gates only. (1 mark)""",
   [("a) 4-variable K-map with ones at m0, m1, m2, m5, m8, m9, m10; groups: B'C' (m0, m1, m8, m9), B'D' (m0, m2, m8, m10), A'C'D (m1, m5) (2 marks)", 2),
    ("b) F = B'C' + B'D' + A'C'D (2 marks)", 2),
    ("c) NAND is a universal gate: the two-level sum of products becomes NAND-NAND using one type of gate, simplifying fabrication and stocking, lower cost, fewer ICs (1 mark)", 1)],
   """a) Draw a 4 x 4 map with AB on the rows (00, 01, 11, 10) and CD on the columns (00, 01, 11, 10). Ones lie at m0 (0000), m1 (0001), m2 (0010), m5 (0101), m8 (1000), m9 (1001) and m10 (1010). The four corner-and-edge cells m0, m1, m8, m9 (B = 0, C = 0) make one group of four; the cells m0, m2, m8, m10 (B = 0, D = 0) make a second group of four (wrapping round the corners); the remaining one, m5, is paired with m1 (A = 0, C = 0, D = 1) in a group of two.
b) F = B'C' + B'D' + A'C'D. (Check: the expression is 1 exactly for the minterms 0, 1, 2, 5, 8, 9 and 10.)
c) Any sum-of-products can be built with two levels of NAND gates (NAND-NAND), so only one type of gate is needed, which reduces the number of ICs and cost and makes wiring simpler.""")

sa(6, f"""An 8051 microcontroller with a 12 MHz crystal is to generate a delay of 1 ms using Timer 0 in mode 1 (16-bit timer).
a) Find the machine cycle time. (1 mark)
b) Calculate the initial value to load in TH0 and TL0. (3 marks)
c) State what happens when the timer overflows. (1 mark)""",
   [("a) Machine cycle = 12 / 12 MHz = 1 microsecond (1 mark)", 1),
    (f"b) Count = 1 ms / 1 us = 1000; initial value = 65536 - 1000 = {init} = 0x{init:04X}, so TH0 = 0xFC and TL0 = 0x18 (3 marks)", 3),
    ("c) The timer rolls over from 0xFFFF to 0000 and sets the TF0 flag (and generates an interrupt if enabled); software or ISR must stop or reload the timer (1 mark)", 1)],
   f"""a) The 8051 takes 12 oscillator cycles for one machine cycle, so with a 12 MHz crystal the machine cycle is 12 / 12 MHz = 1 microsecond.
b) A delay of 1 ms needs 1000 machine cycles, so the timer must count 1000 pulses before overflowing. In mode 1 the timer overflows after 65536 counts, so the initial value is 65536 - 1000 = {init} = 0x{init:04X}. Load TH0 = 0xFC and TL0 = 0x18, then set TR0.
c) After 1000 counts the timer rolls over from 0xFFFF to 0x0000 and sets the overflow flag TF0 (if the Timer 0 interrupt is enabled, an interrupt is generated). The program clears TF0, stops the timer and reloads TH0 and TL0 before the next delay.""")

sa(7, f"""A carrier is frequency modulated by a {fm_hz / 1000:.0f} kHz sinusoid with a peak frequency deviation of {df / 1000:.0f} kHz (as in FM broadcasting).
a) Find the modulation index. (1 mark)
b) Use Carson's rule to find the bandwidth. (2 marks)
c) State two advantages of FM over AM. (2 marks)""",
   [(f"a) Modulation index = peak deviation / modulating frequency = 75/15 = {beta:.0f} (1 mark)", 1),
    (f"b) Carson's rule: B = 2 (deviation + highest modulating frequency) = 2 (75 + 15) = {carson / 1000:.0f} kHz (2 marks)", 2),
    ("c) Better noise immunity (amplitude noise removed by limiter), constant transmitted power/ efficient class C amplifiers, capture effect, better fidelity (2 marks)", 2)],
   f"""a) The modulation index is the ratio of the peak frequency deviation to the modulating frequency: 75 kHz / 15 kHz = {beta:.0f}.
b) Carson's rule gives the approximate bandwidth as B = 2 (delta f + fm) = 2 (75 + 15) kHz = {carson / 1000:.0f} kHz, which is why FM broadcast stations are spaced 200 kHz apart.
c) FM is less affected by noise and interference than AM because the information is in the frequency, and amplitude variations are removed by a limiter in the receiver; the transmitted power is constant, so efficient non-linear (class C) amplifiers can be used; and the capture effect lets the stronger of two stations on the same channel dominate, with good audio quality. The price is a much larger bandwidth.""")

sa(8, f"""A Zener diode regulator has a {vz} V Zener diode and is fed from an unregulated supply of {vin_min:.0f} V to {vin_max:.0f} V. The load current ranges from 0 to {il_max * 1000:.0f} mA, and the minimum Zener current needed for regulation is {iz_min * 1000:.0f} mA.
a) Calculate the maximum value of the series resistor. (2 marks)
b) If a {rs:.0f} ohm resistor is used, calculate the maximum Zener current and its power dissipation. (2 marks)
c) Select a Zener power rating. (1 mark)""",
   [(f"a) Worst case: lowest input and full load: Rs <= (10 - 5.1)/(5 mA + 20 mA) = {rs_max:.0f} ohm (2 marks)", 2),
    (f"b) Worst case: highest input and no load: Iz = (14 - 5.1)/180 = {iz_noload * 1000:.1f} mA; Pz = 5.1 x {iz_noload * 1000:.1f} mA = {pz * 1000:.0f} mW (2 marks)", 2),
    ("c) Choose a 500 mW (or 1 W) Zener to leave margin; resistor power = (14 - 5.1)^2/180 = 0.44 W so use a 1 W resistor (1 mark)", 1)],
   f"""a) For regulation the Zener must carry at least 5 mA even when the input is at its lowest (10 V) and the load takes the full 20 mA. The resistor must therefore pass 25 mA at 10 V: Rs = (10 - 5.1) / 0.025 = {rs_max:.0f} ohm at most. A standard 180 ohm resistor (below the limit) is chosen.
b) The worst case for the Zener is the highest input (14 V) with the load disconnected, when the whole current flows through the Zener: Iz = (14 - 5.1) / 180 = {iz_noload * 1000:.1f} mA, and the power is Pz = 5.1 V x {iz_noload * 1000:.1f} mA = {pz * 1000:.0f} mW.
c) A 500 mW (or 1 W) Zener gives a safe margin over {pz * 1000:.0f} mW. The series resistor dissipates (14 - 5.1)^2 / 180 = {(vin_max - vz) ** 2 / rs:.2f} W, so a 1 W resistor is used.""")

s0, s1, s2, s3 = subs
sa(9, """The network 192.168.10.0/24 is to be divided into four equal subnets for four departments of a hospital.
a) Find the new subnet mask and the number of usable hosts per subnet. (2 marks)
b) List the network address, usable range and broadcast address of each subnet. (2 marks)
c) State the reason why subnetting is done. (1 mark)""",
   [("a) Two bits borrowed: mask /26 = 255.255.255.192; 2^6 - 2 = 62 usable hosts per subnet (2 marks)", 2),
    (f"b) {s0.network_address} - .{int(s0.broadcast_address) & 255}; {s1.network_address}; {s2.network_address}; {s3.network_address} with ranges and broadcasts as in the model answer (2 marks)", 2),
    ("c) Smaller broadcast domains, better security and traffic control, efficient use of addresses, easier management (1 mark)", 1)],
   "a) Four subnets need two extra bits, so the prefix becomes 24 + 2 = /26, i.e. 255.255.255.192. Six host bits remain, so each subnet has 2^6 = 64 addresses and 64 - 2 = 62 usable hosts.\n"
   "b) " + "; ".join(f"Subnet {i + 1}: network {s.network_address}/26, usable {s.network_address + 1} to {s.broadcast_address - 1}, broadcast {s.broadcast_address}" for i, s in enumerate(subs)) + ".\n"
   "c) Subnetting divides a large network into smaller broadcast domains, which reduces broadcast traffic, allows security rules between departments, uses the address space efficiently and makes the network easier to manage and troubleshoot.")

# ------------------------------------------------------------ cases
CASEL = []


def cs(intro, items, issues=()):
    assert [it[1] for it in items] == [20, 15, 15], [it[1] for it in items]
    for it in items:
        kp_ok(it[2], it[1])
    CASEL.append((intro, items, list(issues)))


# ===== Case 1: microwave link budget
d_tot, f_ghz = 30.0, 5.8
fspl_l = 32.44 + 20 * math.log10(d_tot) + 20 * math.log10(f_ghz * 1000)
ptx2, gant, lcab, sens2 = 27.0, 34.0, 2.0, -80.0
prx2 = ptx2 + 2 * gant - 2 * lcab - fspl_l
fade = prx2 - sens2
d1 = d2 = d_tot / 2
r1 = 17.3 * math.sqrt(d1 * d2 / (f_ghz * d_tot))
clear60 = 0.6 * r1
k = 4 / 3
bulge = d1 * d2 / (12.75 * k)
req_h = bulge + clear60
assert (round(fspl_l, 1), round(prx2, 1), round(fade, 1), round(r1, 1), round(bulge, 1)) == (137.3, -46.3, 33.7, 19.7, 13.2), (fspl_l, prx2, fade, r1, bulge)
cs(f"""Case I: A microwave link across a valley
A telecom operator wants to connect a village exchange to the district headquarters by a point-to-point microwave radio link of {d_tot:.0f} km at {f_ghz} GHz across a deep valley. The transmitter output is {ptx2:.0f} dBm, each parabolic antenna has a gain of {gant:.0f} dBi, each cable and connector set has a loss of {lcab:.0f} dB, and the receiver sensitivity for the chosen data rate is {sens2:.0f} dBm. Assume free-space propagation, an effective earth radius factor k = 4/3, and a path with the highest obstacle in the middle of the path.""",
   [("1. Draw a block diagram of the link and calculate the free-space path loss, the received signal level and the fade margin.", 20,
     [("Block diagram: baseband/ modem - transmitter - cable - antenna ... air path ... antenna - cable - receiver - modem; tower, power, lightning protection", 5), (f"FSPL = 32.44 + 20 log10(30) + 20 log10(5800) = 32.44 + 29.54 + 75.27 = {fspl_l:.1f} dB", 5), (f"Received level = 27 + 34 + 34 - 2 - 2 - {fspl_l:.1f} = {prx2:.1f} dBm", 5), (f"Fade margin = received level - sensitivity = {prx2:.1f} - (-80) = {fade:.1f} dB; adequate, a margin of 30 dB or more is commonly used for good availability (rain, multipath)", 5)],
     f"Block diagram: data/baseband equipment and modem -> transmitter (radio unit) -> feeder cable -> antenna on the tower; across the {d_tot:.0f} km path; then antenna -> feeder cable -> receiver -> modem and baseband equipment at the other end; each site has tower, power supply with battery backup, earthing and lightning protection. Free-space path loss = 32.44 + 20 log10(30 km) + 20 log10(5800 MHz) = 32.44 + 29.54 + 75.27 = {fspl_l:.1f} dB. Received level = transmit power + both antenna gains - both cable losses - path loss = 27 + 34 + 34 - 2 - 2 - {fspl_l:.1f} = {prx2:.1f} dBm. Fade margin = {prx2:.1f} - (-80) = {fade:.1f} dB. A margin around 30 dB or more is usually considered good against multipath fading and rain, though the exact need depends on the required availability."),
    ("2. Calculate the first Fresnel zone radius and the earth bulge at the middle of the path, and find the minimum clearance height needed above the obstacle. Use r1 = 17.3 sqrt(d1 d2 / (f d)) in metres (d in km, f in GHz) and bulge = d1 d2 / (12.75 k) in metres.", 15,
     [(f"First Fresnel radius = 17.3 x sqrt(15 x 15 / (5.8 x 30)) = {r1:.1f} m", 5), (f"60 per cent of it = {clear60:.1f} m (clearance target)", 3), (f"Earth bulge = 15 x 15 / (12.75 x 4/3) = {bulge:.1f} m", 4), (f"Antenna height needed above the obstacle top at mid-path (line-of-sight must clear bulge plus 0.6 F1) = {bulge:.1f} + {clear60:.1f} = {req_h:.1f} m (above the straight line between towers)", 3)],
     f"At the mid-point d1 = d2 = 15 km, f = 5.8 GHz and d = 30 km: first Fresnel radius = 17.3 x sqrt(225 / 174) = 17.3 x 1.137 = {r1:.1f} m. Good practice is to keep at least 60 per cent of this radius clear of obstacles, i.e. {clear60:.1f} m. The earth bulge at the middle is 15 x 15 / (12.75 x 1.333) = {bulge:.1f} m. The straight line between the antennas must pass above the top of the obstacle by the bulge plus the clearance, a total of {bulge:.1f} + {clear60:.1f} = {req_h:.1f} m, so the tower heights (or the choice of hill-top sites) must be set to give this clearance."),
    ("3. Discuss how the availability of the link can be improved in a mountain area with heavy rain, snow and lightning.", 15,
     [("Larger fade margin, higher antenna gain/ lower frequency (rain attenuation increases with frequency), space/ frequency diversity", 5), ("Protection: lightning rods, surge arresters, grounding, shielded feeders, waterproof enclosures, radome, snow/ ice management", 5), ("Power: solar plus batteries, generator; remote monitoring (NMS), spares, maintenance access, alarms", 5)],
     "Raise the fade margin with higher antenna gain or lower-frequency bands (rain attenuation grows with frequency), and use space or frequency diversity or a protected (1+1 hot standby) radio for multipath and equipment failure. Protect the sites from lightning with air terminals, a good earthing system, surge arresters on the power and feeder lines, shielded cables and waterproof enclosures; use radomes and de-icing measures for snow. Provide reliable power with solar panels, batteries and a generator, remote monitoring with alarms (network management system), regular maintenance access and a spare-parts stock.")
   ])

# ===== Case 2: solar powered telecom site
load_w = 150
auto_days = 2
dod = 0.5
sun_h = 4.0
sys_eff = 0.75
batt_v = 48
batt_eff = 0.9
e_day = load_w * 24
pv_w = e_day / (sun_h * sys_eff)
e_batt = load_w * 24 * auto_days
cap_wh = e_batt / (dod * batt_eff)
cap_ah = cap_wh / batt_v
n_panels = math.ceil(pv_w / 300)
i_pv = pv_w / batt_v
assert (round(pv_w), round(cap_wh), round(cap_ah, 1), n_panels, round(i_pv, 1)) == (1200, 16000, 333.3, 4, 25.0), (pv_w, cap_wh, cap_ah, n_panels, i_pv)
cs(f"""Case II: A solar-powered mobile base station on a ridge
A mobile operator is installing a small base station on a remote ridge with no grid. The station draws {load_w} W continuously ({e_day:,} Wh a day). The design must run for {auto_days} days without sun. Use a 48 V battery bank with a permitted depth of discharge of {int(dod * 100)} per cent and a battery round-trip efficiency of {int(batt_eff * 100)} per cent, and assume {sun_h:.0f} equivalent full-sun hours per day and an overall system efficiency of {int(sys_eff * 100)} per cent for the solar part.""",
   [("1. Draw a block diagram of the power system and explain the function of each block. Calculate the solar array size in watts-peak and the number of 300 W panels.", 20,
     [("Block diagram: PV array - charge controller (MPPT) - battery bank - DC load (48 V telecom) via protection; optional generator/ rectifier; monitoring, lightning/ surge protection, earthing", 6), ("Functions: PV converts sunlight to DC; MPPT controller tracks maximum power and protects battery from overcharge; battery stores energy for night and cloudy days; protection (fuses, breakers, SPD)", 6), (f"PV size = daily energy / (sun hours x efficiency) = {e_day:,} / ({sun_h:.0f} x {sys_eff}) = {pv_w:,.0f} Wp", 4), (f"Panels = {pv_w:,.0f}/300 = {pv_w / 300:.1f}, so {n_panels} panels of 300 W (series/ parallel arrangement to match the controller)", 4)],
     f"Block diagram: solar array -> DC isolator and fuse -> MPPT charge controller -> 48 V battery bank -> DC distribution with breakers -> base station equipment; a diesel generator with a rectifier as a back-up charger; a monitoring unit; surge protection devices and a common earthing system. The solar array converts sunlight to DC. The MPPT charge controller adjusts the operating point for maximum power and prevents overcharge and deep discharge. The battery bank stores energy for the night and for cloudy days, and the protection devices guard against short circuits and lightning surges. Array size = daily energy / (equivalent sun hours x system efficiency) = {e_day:,} / ({sun_h:.0f} x {sys_eff}) = {pv_w:,.0f} Wp, which is {pv_w / 300:.0f} panels of 300 W each (for example two strings of two panels)."),
    ("2. Calculate the battery bank capacity in Wh and in Ah, and comment on the choice between lead-acid and lithium batteries.", 15,
     [(f"Energy for autonomy = {load_w} x 24 x {auto_days} = {e_batt:,} Wh", 3), (f"Required capacity = {e_batt:,}/({dod} x {batt_eff}) = {cap_wh:,.0f} Wh = {cap_ah:.0f} Ah at 48 V", 6), ("Lead-acid: low cost, heavy, 50 per cent DoD, 3-5 year life, maintenance; lithium iron phosphate: higher cost, deeper discharge, longer life, lighter, needs BMS; cold performance and transport in mountains matter", 6)],
     f"Energy for two days = {load_w} W x 24 h x {auto_days} = {e_batt:,} Wh. Allowing for the permitted depth of discharge (50 per cent) and efficiency (90 per cent) the bank must be {e_batt:,} / (0.5 x 0.9) = {cap_wh:,.0f} Wh, which is {cap_wh:,.0f} / 48 = {cap_ah:.0f} Ah at 48 V. Lead-acid (especially sealed or gel) batteries are cheaper but heavy, limited to about 50 per cent depth of discharge and last a few years; lithium iron phosphate batteries are lighter, accept deeper discharge and last much longer, but cost more and need a battery management system. In a cold mountain site, battery capacity falls with temperature and weight matters for transport, so these factors must be included in the choice."),
    ("3. State the checks and maintenance for the solar site and list the protection against lightning.", 15,
     [("Panels cleaning, tilt/ shading check, connectors, string voltage/ current; battery voltage/ temperature, terminals; controller settings and alarms", 5), ("Lightning: air terminal on a separate mast, down conductor, earthing electrode (low resistance), equipotential bonding, surge protection devices on PV, DC and signal lines", 5), ("Records, remote monitoring, spares, safety (DC isolators, PPE), snow removal", 5)],
     "Regular checks: clean the panels and look for shading, damage and loose connectors; measure string voltage and current; check battery voltage, temperature and terminals; verify the charge controller settings and alarms; and keep log records with remote monitoring. Lightning protection: an air terminal on its own mast, down conductors to a low-resistance earth electrode, equipotential bonding of the array frame, tower, equipment and battery negative, and surge protection devices on the PV, DC and communication lines. Keep spares, use DC isolators and personal protective equipment for safe work, and plan snow removal and access in winter.")
   ])

# ===== Case 3: IoT sensor node
v_ref, step = 5.0, 0.001
n_bits = math.ceil(math.log2(v_ref / step))
i_sleep, i_meas, t_meas, i_tx, t_tx = 20e-6, 15e-3, 2.0, 40e-3, 1.0
period = 600.0
q_cycle = i_sleep * (period - t_meas - t_tx) + i_meas * t_meas + i_tx * t_tx
i_avg = q_cycle / period
cap_mah = 2000
life_h = cap_mah * 1e-3 / i_avg
life_days = life_h / 24
bytes_pkt = 20
bits_day = bytes_pkt * 8 * (86400 / period)
assert n_bits == 13 and abs(i_avg * 1e6 - 136.6) < 0.1, (n_bits, i_avg)
cs(f"""Case III: A battery-powered landslide-monitoring sensor node
An engineer designs a wireless sensor node to monitor soil moisture and slope movement on a hillside. The sensor output is 0 to {v_ref:.0f} V and the controller must resolve changes of {step * 1000:.0f} mV. Every {period / 60:.0f} minutes the node wakes, measures for {t_meas:.0f} s drawing {i_meas * 1000:.0f} mA, then transmits a {bytes_pkt}-byte packet for {t_tx:.0f} s drawing {i_tx * 1000:.0f} mA, and sleeps otherwise drawing {i_sleep * 1e6:.0f} microamperes. It is powered by a {cap_mah} mAh battery.""",
   [("1. Draw a block diagram of the sensor node and gateway. Calculate the minimum ADC resolution in bits.", 20,
     [("Block diagram: sensors - signal conditioning (amplifier/ filter) - ADC (in MCU) - microcontroller - radio (LoRa/ GSM) - antenna; power: battery/ solar, regulator; gateway - internet/ cloud server - dashboard/ alert", 8), (f"Number of steps = {v_ref:.0f} V / {step * 1000:.0f} mV = {v_ref / step:.0f}", 4), (f"Bits n: 2^n >= 5000, so n = {n_bits} (2^12 = 4096 is too few, 2^13 = 8192)", 5), ("Add sampling/ reference/ noise considerations and filtering (anti-aliasing)", 3)],
     f"Block diagram: soil moisture and tilt sensors -> signal conditioning (amplifier and low-pass filter) -> ADC (inside the microcontroller) -> microcontroller with timer and sleep modes -> radio module (for example LoRa) and antenna -> gateway -> internet or cellular link -> cloud server and dashboard with alerts; the power block has a battery (optionally a small solar panel) and a regulator. Resolution: the range is {v_ref:.0f} V and the smallest change to detect is {step * 1000:.0f} mV, so at least {v_ref / step:.0f} steps are needed; 2^12 = 4096 is too few and 2^13 = 8192 is enough, so a 13-bit ADC is the minimum (a 16-bit ADC gives margin for noise). A low-pass filter before the ADC limits noise and aliasing."),
    ("2. Calculate the average current of the node and the expected battery life.", 15,
     [(f"Charge per cycle = sleep ({i_sleep * 1e6:.0f} uA x {period - t_meas - t_tx:.0f} s) + measure ({i_meas * 1000:.0f} mA x {t_meas:.0f} s) + transmit ({i_tx * 1000:.0f} mA x {t_tx:.0f} s) = {q_cycle * 1000:.3f} mC", 6), (f"Average current = {q_cycle:.4f} C / {period:.0f} s = {i_avg * 1e6:.0f} uA", 4), (f"Battery life = {cap_mah} mAh / {i_avg * 1000:.3f} mA = {life_h:,.0f} h = about {life_days:,.0f} days ({life_days / 365:.1f} years), ideal; real life shorter (self-discharge, cold, ageing: apply derating)", 5)],
     f"Charge in one cycle: sleep {i_sleep * 1e6:.0f} uA x {period - t_meas - t_tx:.0f} s = {i_sleep * (period - t_meas - t_tx) * 1000:.3f} mC; measuring {i_meas * 1000:.0f} mA x {t_meas:.0f} s = {i_meas * t_meas * 1000:.0f} mC; transmitting {i_tx * 1000:.0f} mA x {t_tx:.0f} s = {i_tx * t_tx * 1000:.0f} mC. The total is {q_cycle * 1000:.3f} mC every {period:.0f} s, so the average current is {q_cycle:.4f} / {period:.0f} = {i_avg * 1e6:.0f} uA. Battery life = {cap_mah} mAh / {i_avg * 1000:.3f} mA = {life_h:,.0f} hours = about {life_days:,.0f} days ({life_days / 365:.1f} years) in the ideal case. In practice self-discharge, cold weather and ageing reduce the usable capacity, so a derating of 30 to 50 per cent is applied, and a small solar panel can extend the life. Most of the energy goes to the measuring and transmitting phases, so shortening them or sending data less often is the best way to save power."),
    ("3. Compare LoRa, GSM/ cellular and satellite for sending the data from the hillside, and calculate the daily data volume.", 15,
     [(f"Data = {bytes_pkt} bytes x 8 = {bytes_pkt * 8} bits every 10 min, {int(86400 / period)} packets a day = {bits_day:,.0f} bits = {bits_day / 8:,.0f} bytes a day", 4), ("LoRa: long range (kilometres), low power, low data rate, needs a gateway, license-free band; higher spreading factor = longer range but lower data rate", 4), ("GSM/ cellular: existing coverage, higher power, SIM cost; satellite: remote areas, higher cost/ power; choose by coverage, power and cost", 4), ("Recommendation with reasoning (small packets, long battery life: LoRa to a gateway with a cellular or fixed back-haul)", 3)],
     f"Daily data volume: {bytes_pkt} bytes x 8 = {bytes_pkt * 8} bits per packet and {int(86400 / period)} packets a day gives {bits_day:,.0f} bits, which is only {bits_day / 8:,.0f} bytes a day, a very small amount. LoRa gives a range of several kilometres at very low power and low data rate (a higher spreading factor extends the range but reduces the data rate) and needs a gateway on a high point with a back-haul to the internet; it is ideal for small packets. GSM or other cellular modules use the existing mobile network and need no gateway, but where coverage exists they draw much more current and need a SIM subscription. Satellite links work anywhere but cost more in money and power. For this node, LoRa to a gateway with a cellular or fixed connection to the server is the best match for battery life and cost, and a second path (cellular or satellite) may be used for alerts if the slope starts to move.")
   ])

for c, (intro, items, iss) in enumerate(CASEL, 1):
    iss = list(dict.fromkeys(iss))
    Q += case_new(GROUP_TAG, c, T, intro, [it[:4] for it in items], issues=iss)
assert len([q for q in Q if q["type"] == "short_answer"]) == 9 and len(CASEL) == 3
PATTERN = STANDARD
