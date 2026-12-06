"""ME Technical Paper III (Subject Specialisation Paper), Aeronautical Engineering: NEW questions, batch 2 (non-MCQ).
Written by Claude (not from a real paper). 16 short-answer questions (5 marks each, with parts, the layout of the 2023-2025
papers) and 8 case studies (50 marks each, five questions of 10 marks). Topics differ from the live bank (stagnation
temperature, Brayton cycle, boundary layers, Pitot speed, isothermal duct, monocoque, safe-life/fail-safe, DME slant range, weight
and balance terms, MEL/CDL, CP/AC, hypersonic stagnation, VOR, AD/AC/SB/TC, F-15 speed, SMS, aspect ratio, stall, degrees of
freedom, propeller tip speed, four forces, shock position, avionics, Boyle's law, compressor stages, eVTOL, cargo UAS, noise and
emissions, tool control, runway incursion/overrun, human factors): ISA properties, glide performance, turning flight, climb,
Breguet range, take-off, normal shock, choked nozzle flow, static margin, V-n diagram, materials, beam stress in a wing spar,
turbojet performance, propeller coefficients, ICAO Annexes and the Bhutan regulator, airspeeds and altimeter settings; cases on
hot-and-high take-off performance, bird strike, composite repair, fatigue crack growth, helicopter performance at altitude,
fuel planning and fuel quality, a blocked Pitot probe, and a small satellite (CubeSat) in low Earth orbit.
Every number is computed by python3 inside this module. Facts checked on the web (search summaries only; pages not opened):
ISA constants (ISO 2533 / ICAO Doc 7488 as summarised), ICAO Annex 6 fuel (final reserve 30 minutes, contingency 5 percent)
via SKYbrary/UK CAA, ICAO Annexes (SKYbrary), Civil Aviation Act 2016 and the DoAT/BCAA roles (DoAT, MoIT), BHUTAN-1 CubeSat
(JAXA/Kyutech, nanosats.eu), 14 CFR 25.303 and airport elevation (as in batch 1). Sources are in each question's ai_review.issues.
Everything is in Claude's own words. Every item is marked new and flagged for editors; no past-paper appearance (SOURCE year
None). Answer keys: please check before publishing.
"""
import os, runpy, math
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, saq_new, case_new = _c["RUBRIC"], _c["STANDARD"], _c["saq_new"], _c["case_new"]

BATCH = "ME Paper III (Technical, Aeronautical Engineering): new questions, batch 2"
GROUP_TAG = "aeronew2"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "aeronautical-engineering"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Aeronautical Engineering"
T = TOPIC

S_ISA = "Source: ISO 2533 International Standard Atmosphere (sea level 288.15 K, 101,325 Pa, 6.5 K/km lapse to 11 km; ICAO Doc 7488) https://wikipedia.com/wiki/ISO_2533 (search summary only)"
S_ANNEX = "Source: SKYbrary, ICAO Annexes and Doc Series https://skybrary.aero/articles/icao-annexes-and-doc-series (search summary only)"
S_CFR303 = "Source: 14 CFR 25.303 Factor of safety (1.5 on limit loads) https://www.law.cornell.edu/cfr/text/14/25.303"
S_ELEV = "Source: Department of Air Transport, Bhutan, Airport Quick Facts https://www.doat.gov.bt/?p=504 (elevation about 2,235 m / 7,332 ft; sources differ slightly)"
S_FUEL = "Source: SKYbrary, Fuel - Flight Planning Definitions (ICAO Annex 6: final reserve 30 minutes at 1,500 ft holding speed; contingency recommended minimum greater of 5 percent of trip fuel or 5 minutes) https://www.skybrary.aero/articles/fuel-flight-planning-definitions (search summary only)"
S_DOAT = "Source: Department of Air Transport, About (DoAT established under the Civil Aviation Act 2016, airport and air navigation service provider; BCAA is the regulator; Bhutan joined ICAO on 17 May 1989) https://www.doat.gov.bt/about-us/ ; MoIT https://www.moit.gov.bt/en/department-of-air-transport/44714-2/ (search summaries only; the DoAT pages differ on some dates)"
S_BHUTAN1 = "Source: JAXA, Kibo ISS CubeSat deployment (BHUTAN-1, Birds-2 project with Kyutech) https://iss.jaxa.jp/en/kiboexp/jssod/1808_en_cubesats9.html ; nanosats.eu BHUTAN-1 https://www.nanosats.eu/sat/bhutan-1 (1U CubeSat 10 x 10 x 11.35 cm, 1.11 kg, launched 2018, re-entry 2020; search summaries only, sources differ on exact dates)"

G = 9.80665; R_AIR = 287.05; GAM = 1.4
Q = []
def kp_ok(kp, m):
    assert abs(sum(x for _, x in kp) - m) < 1e-9, (m, sum(x for _, x in kp), kp[0][0][:40])
def sa(n, stem, kp, model, issues=()):
    kp_ok(kp, 5)
    Q.append(saq_new(n, T, stem, kp, model, marks=5, issues=issues))

# ---------------------------------------------------------------- short answers 1-4
H = 5000.0
T5 = 288.15 - 0.0065 * H
p5 = 101325 * (T5 / 288.15) ** (G / (0.0065 * R_AIR))
r5 = p5 / (R_AIR * T5)
sa(1, f"""Answer the following on the International Standard Atmosphere (ISA).
a) State the sea-level values of temperature, pressure and density in the ISA and the temperature lapse rate in the troposphere. (1.5 marks)
b) Calculate the temperature, pressure and density of the ISA at a geopotential altitude of {H:.0f} m. (Use R = 287.05 J/kg K and g = 9.80665 m/s2.) (2.5 marks)
c) Distinguish between pressure altitude and density altitude. (1 mark)""",
 [("a) 288.15 K (15 C), 101,325 Pa, 1.225 kg/m3; temperature falls 6.5 K per km up to 11 km", 1.5),
  (f"b) T = 288.15 - 0.0065 x {H:.0f} = {T5:.2f} K", 0.5),
  (f"b) p = 101325 (T/288.15)^5.2559 = {p5:.0f} Pa (about {p5 / 1000:.1f} kPa)", 1),
  (f"b) rho = p/(R T) = {r5:.3f} kg/m3", 1),
  ("c) Pressure altitude: altitude in the ISA at which the pressure equals the actual pressure (altimeter set to 1013.25 hPa); density altitude: altitude in the ISA at which the density equals the actual density = pressure altitude corrected for non-standard temperature", 1)],
 f"a) At sea level the ISA has T = 288.15 K (15 C), p = 101,325 Pa and density 1.225 kg/m3. In the troposphere (up to 11 km) the temperature decreases by 6.5 K for every kilometre.\nb) T = 288.15 - 0.0065 x {H:.0f} = {T5:.2f} K ({T5 - 273.15:.1f} C). The pressure follows p = p0 (T/T0)^(g/(L R)) with g/(L R) = 9.80665/(0.0065 x 287.05) = 5.2559, so p = 101325 x ({T5:.2f}/288.15)^5.2559 = {p5:.0f} Pa. The density is rho = p/(R T) = {p5:.0f}/(287.05 x {T5:.2f}) = {r5:.3f} kg/m3, about 60 percent of the sea-level value.\nc) Pressure altitude is the height in the standard atmosphere at which the pressure equals the pressure at the aircraft, read from an altimeter set to 1013.25 hPa. Density altitude is the height in the standard atmosphere at which the density equals the density at the aircraft; it is the pressure altitude corrected for the actual temperature, and on a hot day it is higher than the pressure altitude, reducing engine power and lift.",
 issues=[S_ISA])

W = 4000.0; S = 14.0; CL = 0.8; LD = 18.0; rho0 = 1.225
V_g = math.sqrt(2 * W / (rho0 * S * CL)); CD = CL / LD; dist = LD * 1500 / 1000
sa(2, f"""Answer the following on gliding flight.
a) Write the relation between the glide angle and the lift-to-drag ratio of an aircraft in steady gliding flight. (1 mark)
b) A glider has a maximum lift-to-drag ratio of {LD:.0f}. How far can it glide in still air from a height of 1,500 m? (1 mark)
c) The same glider weighs {W:.0f} N and has a wing area of {S:.0f} m2. At sea level (density {rho0} kg/m3) it glides at CL = {CL}. Find the speed along the flight path and the drag coefficient at this condition. (3 marks)""",
 [("a) tan(gamma) = D/L = 1/(L/D); the glide angle depends only on L/D, not on weight", 1),
  (f"b) Glide distance = (L/D) x height = {LD:.0f} x 1.5 km = {dist:.0f} km", 1),
  (f"c) In a steady glide L is nearly equal to W: V = sqrt(2W/(rho S CL)) = {V_g:.1f} m/s", 1.5),
  (f"c) CD = CL/(L/D) = {CL}/{LD:.0f} = {CD:.4f}", 1.5)],
 f"a) In a steady glide the weight component along the path balances the drag and the component normal to the path balances the lift, so tan(gamma) = D/L = 1/(L/D). The glide angle depends only on the lift-to-drag ratio; weight changes the speed but not the angle.\nb) Horizontal distance = height x (L/D) = 1,500 m x {LD:.0f} = {dist * 1000:.0f} m = {dist:.0f} km.\nc) For a shallow glide L = W cos(gamma) is nearly W, so W = 0.5 rho V2 S CL and V = sqrt(2W/(rho S CL)) = sqrt(2 x {W:.0f}/({rho0} x {S:.0f} x {CL})) = {V_g:.1f} m/s. Since L/D = CL/CD = {LD:.0f}, CD = {CL}/{LD:.0f} = {CD:.4f}.")

phi = 60.0; Vt = 100.0
n = 1 / math.cos(math.radians(phi)); rad = Vt ** 2 / (G * math.tan(math.radians(phi))); rate = math.degrees(Vt / rad)
assert abs(n - 2) < 1e-9
sa(3, f"""An aeroplane flies a steady, level, coordinated turn with a bank angle of {phi:.0f} degrees at a true airspeed of {Vt:.0f} m/s.
a) Derive or state the expression for the load factor in a level turn and calculate its value. (1.5 marks)
b) Calculate the radius of the turn and the rate of turn in degrees per second. (2.5 marks)
c) By what factor does the stalling speed increase in this turn compared with level flight? (1 mark)""",
 [("a) Vertical balance L cos(phi) = W gives n = L/W = 1/cos(phi)", 0.5),
  (f"a) n = 1/cos {phi:.0f} = {n:.1f}", 1),
  (f"b) R = V^2/(g tan phi) = {Vt ** 2:.0f}/(9.81 x {math.tan(math.radians(phi)):.3f}) = {rad:.0f} m", 1.5),
  (f"b) Turn rate = V/R = {Vt / rad:.4f} rad/s = {rate:.1f} deg/s", 1),
  (f"c) Vs(turn) = Vs x sqrt(n) = {math.sqrt(n):.3f} times the level stall speed (41 percent higher)", 1)],
 f"a) In a level turn the vertical component of lift balances the weight, L cos(phi) = W, so the load factor n = L/W = 1/cos(phi). For phi = {phi:.0f} degrees, n = 1/{math.cos(math.radians(phi)):.1f} = {n:.1f}: the wing carries twice the weight (2 g).\nb) The horizontal component of lift gives the centripetal force: L sin(phi) = W V2/(g R), so R = V2/(g tan(phi)) = {Vt ** 2:.0f}/(9.81 x {math.tan(math.radians(phi)):.3f}) = {rad:.0f} m. Rate of turn = V/R = {Vt / rad:.4f} rad/s = {rate:.1f} degrees per second.\nc) At the stall CL is fixed at CLmax, so the speed needed to give a lift of n W is sqrt(n) times larger: stall speed in the turn = sqrt({n:.0f}) = {math.sqrt(n):.3f} times the level stall speed, an increase of about 41 percent. This is why steep turns at low speed (for example on the approach in a valley) are dangerous.")

Wc = 30000.0; Tc = 9000.0; Dc = 3000.0; Vc = 70.0
roc = (Tc - Dc) * Vc / Wc; gam = math.degrees(math.asin((Tc - Dc) / Wc))
sa(4, f"""Answer the following on climbing flight.
a) An aeroplane of weight {Wc / 1000:.0f} kN has a thrust of {Tc / 1000:.0f} kN and a drag of {Dc / 1000:.0f} kN at a speed of {Vc:.0f} m/s in a steady climb. Calculate the rate of climb and the climb angle. (3 marks)
b) Define the absolute ceiling and the service ceiling of an aeroplane. (1 mark)
c) Why does the rate of climb decrease as an aeroplane gains altitude? (1 mark)""",
 [(f"a) Rate of climb = (T - D)V/W = (9000 - 3000) x 70/30000 = {roc:.1f} m/s", 1.5),
  (f"a) sin(gamma) = (T - D)/W = 0.20, so gamma = {gam:.1f} degrees", 1.5),
  ("b) Absolute ceiling: altitude at which the maximum rate of climb is zero; service ceiling: altitude at which the maximum rate of climb falls to a stated small value (100 ft/min = 0.5 m/s for piston/ propeller aircraft; 500 ft/min for jets in some definitions)", 1),
  ("c) Air density falls, so engine power or thrust falls and power required rises; excess power (T - D) V shrinks until it reaches zero at the absolute ceiling", 1)],
 f"a) Along the flight path T - D = W sin(gamma), so sin(gamma) = (9000 - 3000)/30000 = 0.20 and gamma = {gam:.1f} degrees. The rate of climb is the vertical speed V sin(gamma) = (T - D)V/W = 6000 x 70/30000 = {roc:.1f} m/s (about {roc * 196.85:.0f} ft/min).\nb) The absolute ceiling is the altitude at which the maximum rate of climb is zero, so the aeroplane can only fly level there. The service ceiling is the altitude at which the maximum rate of climb has fallen to a small specified value (commonly 100 ft/min, about 0.5 m/s, for propeller aeroplanes), which is the practical working limit.\nc) With altitude the air density falls, so piston and turbine engines produce less power or thrust, and at a given speed the power required rises; the excess power, (T - D)V, is the source of climb and so it decreases until it is zero at the absolute ceiling.")

# ---------------------------------------------------------------- 5-10
Vj = 230.0; tsfc_h = 0.6; c_s = tsfc_h / 3600; LDj = 17.0; W1 = 60000.0; W2 = 48000.0
Rj = Vj / c_s * LDj * math.log(W1 / W2) / 1000
sa(5, f"""Answer the following on range and endurance.
a) Write the Breguet range equation for a jet aeroplane and name each term. (1.5 marks)
b) A jet aeroplane cruises at a true airspeed of {Vj:.0f} m/s with a lift-to-drag ratio of {LDj:.0f} and a thrust specific fuel consumption of {tsfc_h} per hour (fuel weight per unit thrust per hour). It starts the cruise at {W1 / 1000:.0f} t and ends at {W2 / 1000:.0f} t. Calculate the range. (2.5 marks)
c) For a jet aeroplane, at which condition is the endurance greatest? (1 mark)""",
 [("a) R = (V/c)(L/D) ln(W1/W2): V true airspeed, c thrust specific fuel consumption (1/s), L/D lift-to-drag ratio, W1 initial and W2 final weight", 1.5),
  (f"b) c = {tsfc_h}/3600 = {c_s:.3e} 1/s; V/c = {Vj / c_s:,.0f} m", 1),
  (f"b) ln(W1/W2) = ln({W1 / W2:.2f}) = {math.log(W1 / W2):.4f}", 0.5),
  (f"b) R = {Vj / c_s:,.0f} x {LDj:.0f} x {math.log(W1 / W2):.4f} = {Rj * 1000:,.0f} m = {Rj:.0f} km", 1),
  ("c) Maximum endurance for a jet at the speed of minimum drag (maximum L/D, i.e. minimum fuel flow)", 1)],
 f"a) For a jet in cruise at constant speed and L/D: R = (V/c)(L/D) ln(W1/W2), where V is the true airspeed, c the thrust specific fuel consumption (in 1/s, fuel weight per unit thrust per second), L/D the lift-to-drag ratio, W1 the weight at the start of cruise and W2 the weight at the end (the difference is the fuel burned).\nb) c = {tsfc_h}/3600 = {c_s:.3e} per second. R = ({Vj:.0f}/{c_s:.3e}) x {LDj:.0f} x ln({W1:.0f}/{W2:.0f}) = {Vj / c_s:,.0f} x {LDj:.0f} x {math.log(W1 / W2):.4f} = {Rj * 1000:,.0f} m = about {Rj:.0f} km.\nc) A jet burns fuel in proportion to thrust, and the thrust needed equals the drag, so fuel flow is least when drag is least. Maximum endurance therefore occurs at the speed of minimum drag, which is the speed for maximum L/D.")

Wt = 50000.0; St = 30.0; CLm = 1.8; a_t = 2.5
Vs_t = math.sqrt(2 * Wt / (rho0 * St * CLm)); Vlof = 1.2 * Vs_t; s_g = Vlof ** 2 / (2 * a_t)
rho_hi = 0.80; Vs_h = math.sqrt(2 * Wt / (rho_hi * St * CLm)); Vl_h = 1.2 * Vs_h; s_h = Vl_h ** 2 / (2 * a_t)
sa(6, f"""Answer the following on take-off performance.
a) An aeroplane weighs {Wt / 1000:.0f} kN, has a wing area of {St:.0f} m2 and CLmax = {CLm}. Calculate the stalling speed at sea level (density {rho0} kg/m3) and the lift-off speed, taken as 1.2 times the stalling speed. (2 marks)
b) Assuming a constant acceleration of {a_t} m/s2, estimate the ground roll at sea level. (1 mark)
c) The same aeroplane takes off from a high-altitude airport where the density is {rho_hi} kg/m3. Using the same acceleration, find the new ground roll and state two other effects of high altitude and high temperature on take-off. (2 marks)""",
 [(f"a) Vs = sqrt(2W/(rho S CLmax)) = {Vs_t:.1f} m/s", 1),
  (f"a) V_LOF = 1.2 x {Vs_t:.1f} = {Vlof:.1f} m/s", 1),
  (f"b) s = V_LOF^2/(2a) = {Vlof ** 2:.0f}/(2 x {a_t}) = {s_g:.0f} m", 1),
  (f"c) Vs = {Vs_h:.1f} m/s, V_LOF = {Vl_h:.1f} m/s, s = {s_h:.0f} m ({s_h / s_g:.2f} times longer)", 1),
  ("c) Engine thrust/ power falls with density (so acceleration is lower still), higher true ground speed (tyre/ brake limits), poorer climb gradient and obstacle clearance (any two)", 1)],
 f"a) Vs = sqrt(2W/(rho S CLmax)) = sqrt(2 x {Wt:.0f}/({rho0} x {St:.0f} x {CLm})) = {Vs_t:.1f} m/s. Lift-off speed V_LOF = 1.2 x {Vs_t:.1f} = {Vlof:.1f} m/s.\nb) With constant acceleration, s = V2/(2a) = {Vlof:.1f}2/(2 x {a_t}) = {s_g:.0f} m.\nc) At density {rho_hi} kg/m3: Vs = sqrt(2 x {Wt:.0f}/({rho_hi} x {St:.0f} x {CLm})) = {Vs_h:.1f} m/s, V_LOF = {Vl_h:.1f} m/s, and s = {Vl_h:.1f}2/(2 x {a_t}) = {s_h:.0f} m, which is {s_h / s_g:.2f} times the sea-level value (it is proportional to 1/density). In practice it is even longer, because the engine thrust or power also falls with density, so the acceleration is lower than {a_t} m/s2. Other effects: the true ground speed at lift-off is higher, which loads tyres and brakes, and the climb gradient after take-off is poorer, so the obstacle clearance margin is smaller. This is why aeroplanes operating from high airports such as Paro take reduced payload on hot days.",
 issues=["Constant-acceleration model is a simplification stated in the question; see also the airport elevation source in batch 1: " + S_ELEV])

M1 = 2.0
M2s = (1 + 0.2 * M1 ** 2) / (1.4 * M1 ** 2 - 0.2); M2 = math.sqrt(M2s)
pr = 1 + 2 * GAM / (GAM + 1) * (M1 ** 2 - 1)
rr = (GAM + 1) * M1 ** 2 / ((GAM - 1) * M1 ** 2 + 2)
trr = pr / rr
p0r = rr ** (GAM / (GAM - 1)) * ((GAM + 1) / (2 * GAM * M1 ** 2 - (GAM - 1))) ** (1 / (GAM - 1))
assert abs(pr - 4.5) < 1e-9 and abs(M2 - 0.5774) < 1e-4
sa(7, f"""A normal shock stands in a supersonic flow of air (gamma = 1.4) with an upstream Mach number of {M1}.
a) State three changes that occur across a normal shock. (1 mark)
b) Calculate the Mach number downstream of the shock and the ratios of static pressure, density and static temperature across it. (3 marks)
c) Why is the total (stagnation) pressure lower downstream of a shock, and why does this matter in an engine inlet? (1 mark)""",
 [("a) Flow changes from supersonic to subsonic; static pressure, density and temperature rise suddenly; total pressure falls (entropy rises)", 1),
  (f"b) M2 = sqrt((1 + 0.2 M1^2)/(1.4 M1^2 - 0.2)) = {M2:.4f}", 1),
  (f"b) p2/p1 = 1 + (2 gamma/(gamma + 1))(M1^2 - 1) = {pr:.2f}; rho2/rho1 = {rr:.3f}; T2/T1 = {trr:.3f}", 2),
  (f"c) The shock is irreversible (entropy increases), so total pressure falls (p02/p01 = {p0r:.3f}); less pressure available for the compressor/ nozzle - inlet losses reduce thrust", 1)],
 f"a) Across a normal shock the flow changes from supersonic to subsonic; the static pressure, density and temperature all increase abruptly; the total pressure decreases, because the process is irreversible.\nb) M2 = sqrt[(1 + 0.2 x {M1 ** 2:.0f})/(1.4 x {M1 ** 2:.0f} - 0.2)] = sqrt({1 + 0.2 * M1 ** 2:.1f}/{1.4 * M1 ** 2 - 0.2:.1f}) = {M2:.4f}. Pressure ratio p2/p1 = 1 + (2.8/2.4)({M1 ** 2:.0f} - 1) = {pr:.2f}. Density ratio = 2.4 x {M1 ** 2:.0f}/(0.4 x {M1 ** 2:.0f} + 2) = {rr:.3f}. Temperature ratio = (p2/p1)/(rho2/rho1) = {pr:.2f}/{rr:.3f} = {trr:.3f}.\nc) A shock is an irreversible process in which kinetic energy is turned to heat, so entropy rises and the total pressure falls; for this shock p02/p01 = {p0r:.3f}, a loss of about {(1 - p0r) * 100:.0f} percent. In an engine inlet the air should reach the compressor at the highest possible total pressure, so inlets use oblique shocks or a series of weaker shocks to reduce this loss.")

p0n = 500e3; T0n = 300.0; An = 0.002
mdot = An * p0n * math.sqrt(GAM / (R_AIR * T0n)) * (2 / (GAM + 1)) ** ((GAM + 1) / (2 * (GAM - 1)))
pcrit = (2 / (GAM + 1)) ** (GAM / (GAM - 1))
Tstar = T0n * 2 / (GAM + 1); Vstar = math.sqrt(GAM * R_AIR * Tstar)
sa(8, f"""Air (gamma = 1.4, R = 287.05 J/kg K) flows from a large tank at a total pressure of {p0n / 1000:.0f} kPa and a total temperature of {T0n:.0f} K through a convergent nozzle whose throat area is {An * 1e4:.0f} cm2. The atmosphere outside is at 101.3 kPa.
a) State the condition for a convergent nozzle to be choked and find the critical pressure ratio p*/p0 for air. (1.5 marks)
b) Is this nozzle choked? Calculate the mass flow rate through it. (2.5 marks)
c) What happens to the mass flow and to the exit pressure if the back pressure is lowered further? (1 mark)""",
 [(f"a) Choked when the throat reaches M = 1; p*/p0 = (2/(gamma + 1))^(gamma/(gamma - 1)) = {pcrit:.3f}", 1.5),
  (f"b) Pressure ratio outside/ tank = 101.3/500 = {101.3 / 500:.3f}, below {pcrit:.3f}, so the nozzle is choked", 1),
  (f"b) mdot = A p0 sqrt(gamma/(R T0)) (2/(gamma + 1))^((gamma + 1)/(2(gamma - 1))) = {mdot:.3f} kg/s", 1.5),
  ("c) Mass flow stays constant (choked); the exit pressure stays at p* and the extra expansion takes place outside the nozzle (in expansion waves)", 1)],
 f"a) A convergent nozzle is choked when the flow at the throat reaches Mach 1, which happens when the pressure ratio p_back/p0 is equal to or below the critical value p*/p0 = (2/(gamma + 1))^(gamma/(gamma - 1)) = (0.8333)^3.5 = {pcrit:.3f} for air.\nb) The ratio of the outside pressure to the tank pressure is 101.3/500 = {101.3 / 500:.3f}, which is less than {pcrit:.3f}, so the nozzle is choked. The mass flow of a choked nozzle is mdot = A p0 sqrt(gamma/(R T0)) (2/(gamma + 1))^((gamma + 1)/(2(gamma - 1))) = {An:.4f} x {p0n:.0f} x sqrt(1.4/({R_AIR} x {T0n:.0f})) x 0.5787 = {mdot:.3f} kg/s. (The throat conditions are T* = {Tstar:.0f} K, V* = {Vstar:.0f} m/s and p* = {pcrit * p0n / 1000:.1f} kPa.)\nc) Once the nozzle is choked, the throat conditions are fixed by the tank, so the mass flow cannot increase however low the back pressure is. The exit pressure stays at p* ({pcrit * p0n / 1000:.1f} kPa, which is higher than the atmosphere) and the jet expands further outside the nozzle exit through expansion waves.")

CLa = 5.0; h_n = 0.35; h_cg = 0.28; sm = h_n - h_cg; Cma = -CLa * sm
sa(9, f"""Answer the following on longitudinal static stability.
a) Define static stability and state the condition on the slope of the pitching-moment curve (Cm against alpha) for static longitudinal stability. (1 mark)
b) The neutral point of an aeroplane is at {h_n * 100:.0f} percent of the mean aerodynamic chord and its centre of gravity is at {h_cg * 100:.0f} percent. Find the static margin and the slope dCm/dalpha if the lift-curve slope of the aeroplane is {CLa} per radian. (2 marks)
c) What happens to the stability and to the control forces when the centre of gravity moves aft, and what happens if it moves behind the neutral point? (2 marks)""",
 [("a) Static stability: after a disturbance the aircraft tends to return to the trim attitude; requires dCm/dalpha < 0 (negative slope)", 1),
  (f"b) Static margin = h_n - h = {h_n:.2f} - {h_cg:.2f} = {sm:.2f} ({sm * 100:.0f} percent of MAC)", 1),
  (f"b) dCm/dalpha = -CLalpha x static margin = -{CLa} x {sm:.2f} = {Cma:.2f} per radian", 1),
  ("c) Aft CG: less stable (smaller margin), lighter stick forces, easier manoeuvre, more sensitive to disturbances", 1),
  ("c) CG behind neutral point: dCm/dalpha > 0, statically unstable - a nose-up disturbance grows; aircraft needs active stabilisation", 1)],
 f"a) An aeroplane is statically stable if, after a disturbance, the forces and moments created tend to bring it back towards the original trimmed condition. For pitch this requires that an increase in angle of attack produces a nose-down moment, so the slope dCm/dalpha must be negative.\nb) The static margin is the distance between the neutral point and the centre of gravity in fractions of the mean aerodynamic chord: {h_n:.2f} - {h_cg:.2f} = {sm:.2f}, or {sm * 100:.0f} percent. The slope of the moment curve is dCm/dalpha = -CLalpha (h_n - h) = -{CLa} x {sm:.2f} = {Cma:.2f} per radian, which is negative, so the aeroplane is stable.\nc) When the centre of gravity moves aft, the static margin decreases: the aeroplane is less stable, the stick forces per g become lighter and the aeroplane responds more readily to elevator, but it is more sensitive to disturbances. If the centre of gravity moves behind the neutral point, the static margin is negative and dCm/dalpha is positive: any nose-up disturbance grows, and the aeroplane is statically unstable and cannot be flown safely without a computer-controlled stabilisation system. This is why weight and balance limits are strictly followed.")

Vs1 = 30.0; nlim = 3.8; VA = Vs1 * math.sqrt(nlim); nult = 1.5 * nlim
sa(10, f"""Answer the following on the V-n (flight envelope) diagram.
a) Sketch (describe) a manoeuvring V-n diagram and name its main features. (2 marks)
b) An aeroplane has a 1 g stalling speed of {Vs1:.0f} m/s and a positive limit load factor of {nlim}. Calculate the design manoeuvring speed and the ultimate load factor (factor of safety 1.5). (2 marks)
c) What is the difference between limit load and ultimate load? (1 mark)""",
 [("a) Speed on horizontal axis, load factor n on vertical; stall curve n = (V/Vs)^2 rising parabola on positive and negative sides; positive and negative limit load factor lines; maximum speed (VD) line; manoeuvring speed VA at the intersection of stall curve and limit load", 2),
  (f"b) VA = Vs sqrt(n_limit) = {Vs1:.0f} x sqrt({nlim}) = {VA:.1f} m/s", 1),
  (f"b) Ultimate load factor = 1.5 x {nlim} = {nult:.1f}", 1),
  ("c) Limit load: the highest load expected in service, no permanent deformation; ultimate load = limit x 1.5; must be carried for 3 seconds without failure", 1)],
 f"a) The V-n diagram plots load factor n against equivalent airspeed V. On each side (positive and negative) a parabola n = (V/Vs)2 shows the maximum load factor the wing can make at a given speed before stalling. Horizontal lines show the positive and negative limit load factors. The parabola meets the positive limit load line at the manoeuvring speed VA. A vertical line at the design dive speed VD closes the envelope on the right, and the cruise speed VC lies below it. Gust lines can be added. Flight inside the envelope is within structural limits.\nb) VA = Vs sqrt(n) = {Vs1:.0f} x sqrt({nlim}) = {VA:.1f} m/s. Ultimate load factor = 1.5 x {nlim} = {nult:.1f}.\nc) Limit load is the largest load expected in service; the structure must carry it without permanent deformation. Ultimate load is the limit load multiplied by the factor of safety (1.5) and the structure must carry it without failure (for at least 3 seconds in tests).",
 issues=[S_CFR303])

# ---------------------------------------------------------------- 11-16
sa(11, """Answer the following on aircraft materials.
a) Compare the aluminium alloys 2024-T3 and 7075-T6 and state where each is typically used on an airframe. (2 marks)
b) State two advantages and two disadvantages of carbon-fibre reinforced polymer (CFRP) compared with aluminium alloy. (2 marks)
c) What is galvanic corrosion and how is it prevented where CFRP is fastened to aluminium? (1 mark)""",
 [("a) 2024-T3 (Al-Cu): good fatigue strength and damage tolerance, used in lower wing skin and fuselage skin; 7075-T6 (Al-Zn): highest strength, used in upper wing skin and spars/ highly stressed parts; but less fracture toughness and more prone to stress corrosion cracking", 2),
  ("b) Advantages: high specific strength and stiffness (low weight), good fatigue and corrosion resistance, tailored layup; disadvantages: costly, brittle/ barely visible impact damage, delamination, difficult inspection and repair, lightning protection needed (any two each, 0.5 each)", 2),
  ("c) Galvanic corrosion: electrochemical attack of the less noble metal (aluminium) when in electrical contact with a more noble material (carbon) in the presence of moisture; prevent by isolating layers (glass-fibre ply, sealant), coating, titanium or corrosion-resistant fasteners", 1)],
 "a) 2024-T3 is an aluminium-copper alloy with good fatigue strength and fracture toughness (damage tolerance), so it is used where tension and fatigue dominate, such as lower wing skins and pressurised fuselage skins. 7075-T6 is an aluminium-zinc alloy with the highest strength of the common aluminium alloys, used for highly loaded parts such as upper wing skins, spars and fittings, but it has lower fracture toughness and is more sensitive to stress corrosion cracking.\nb) CFRP gives a very high strength-to-weight and stiffness-to-weight ratio, reduces weight, resists fatigue and corrosion, and allows the fibres to be laid in the load direction. Its disadvantages are high cost, damage that can be hidden below the surface (barely visible impact damage and delamination), more difficult inspection and repair, and the need for lightning protection because it conducts poorly compared with metal.\nc) Galvanic corrosion occurs when two different metals (or a metal and carbon) are in electrical contact in the presence of an electrolyte such as moisture; the less noble material, aluminium, corrodes. When CFRP is attached to aluminium, the parts are separated by a glass-fibre layer or sealant, are coated, and titanium or suitably coated fasteners are used.",
 issues=["Textbook level; typical applications as in standard airframe materials texts. The Aeronautical Engineering expert should check."])

wl = 5000.0; Ls = 6.0; Mroot = wl * Ls ** 2 / 2; Vroot = wl * Ls; Ib = 2.5e-4; cb = 0.12
sig = Mroot * cb / Ib; sy = 400e6; ms = sy / sig - 1
sa(12, f"""A wing spar is idealised as a cantilever beam of length {Ls:.0f} m carrying a uniformly distributed lift load of {wl / 1000:.0f} kN per metre.
a) Calculate the shear force and the bending moment at the root. (2 marks)
b) The root cross-section has a second moment of area of {Ib:.1e} m4 and the extreme fibre is {cb * 1000:.0f} mm from the neutral axis. Calculate the maximum bending stress. (2 marks)
c) If the yield strength of the material is {sy / 1e6:.0f} MPa, find the margin of safety on yield. (1 mark)""",
 [(f"a) Shear force at root = w L = {wl:.0f} x {Ls:.0f} = {Vroot / 1000:.0f} kN", 1),
  (f"a) Bending moment at root = w L^2/2 = {wl:.0f} x {Ls ** 2:.0f}/2 = {Mroot / 1000:.0f} kN m", 1),
  (f"b) sigma = M c / I = {Mroot:.0f} x {cb} / {Ib:.1e} = {sig / 1e6:.1f} MPa", 2),
  (f"c) MS = yield/ stress - 1 = {sy / 1e6:.0f}/{sig / 1e6:.1f} - 1 = {ms:.2f}", 1)],
 f"a) For a cantilever with a uniformly distributed load w over the length L, the shear force is greatest at the root: V = wL = {wl:.0f} x {Ls:.0f} = {Vroot:.0f} N = {Vroot / 1000:.0f} kN. The bending moment at the root is M = wL2/2 = {wl:.0f} x {Ls:.0f}2/2 = {Mroot:.0f} N m = {Mroot / 1000:.0f} kN m.\nb) The bending stress is sigma = M c / I = {Mroot:.0f} x {cb} / {Ib:.1e} = {sig:.3e} Pa = {sig / 1e6:.1f} MPa (tension at the lower fibre and compression at the upper fibre in an upward-bending wing).\nc) The margin of safety is (allowable stress/ applied stress) - 1 = {sy / 1e6:.0f}/{sig / 1e6:.1f} - 1 = {ms:.2f}. A positive margin means the spar does not yield at this load; for design the load would also be multiplied by the factor of safety of 1.5 to check the ultimate load.",
 issues=["Idealised textbook beam problem; numbers are given in the question."])

mdot_a = 50.0; V0 = 250.0; Ve = 600.0; f_ = 0.02
F = mdot_a * ((1 + f_) * Ve - V0); mf = f_ * mdot_a; tsfc = mf / F; etap = 2 * V0 / (V0 + Ve)
sa(13, f"""A turbojet engine takes in {mdot_a:.0f} kg/s of air at a flight speed of {V0:.0f} m/s. The fuel-air ratio is {f_} and the exhaust gas leaves the nozzle at {Ve:.0f} m/s (the nozzle is fully expanded, so there is no pressure thrust).
a) Calculate the net thrust. (2 marks)
b) Calculate the thrust specific fuel consumption in kg/(N h). (1.5 marks)
c) Calculate the propulsive efficiency using 2V/(V + Ve) and explain why high-bypass turbofans are more efficient than turbojets at subsonic speed. (1.5 marks)""",
 [(f"a) F = mdot_a[(1 + f) Ve - V0] = {mdot_a:.0f} x [1.02 x {Ve:.0f} - {V0:.0f}] = {F:.0f} N", 2),
  (f"b) Fuel flow = {f_} x {mdot_a:.0f} = {mf:.1f} kg/s = {mf * 3600:.0f} kg/h; TSFC = {mf * 3600:.0f}/{F:.0f} = {tsfc * 3600:.3f} kg/(N h)", 1.5),
  (f"c) eta_p = 2 x {V0:.0f}/({V0:.0f} + {Ve:.0f}) = {etap:.3f}", 0.5),
  ("c) Bypass turbofan accelerates a large mass of air to a smaller velocity increase; exhaust speed closer to flight speed, so more efficient propulsive efficiency, lower fuel burn and noise", 1)],
 f"a) Thrust F = mdot_air [(1 + f) Ve - V0] = {mdot_a:.0f} x [(1.02 x {Ve:.0f}) - {V0:.0f}] = {mdot_a:.0f} x {1.02 * Ve - V0:.0f} = {F:.0f} N (about {F / 1000:.1f} kN).\nb) Fuel flow = f x air flow = {f_} x {mdot_a:.0f} = {mf:.1f} kg/s = {mf * 3600:.0f} kg/h. TSFC = fuel flow/thrust = {mf * 3600:.0f}/{F:.0f} = {tsfc * 3600:.3f} kg/(N h).\nc) Propulsive efficiency = 2V0/(V0 + Ve) = 2 x {V0:.0f}/({V0:.0f} + {Ve:.0f}) = {etap:.3f}. It is highest when the jet speed is close to the flight speed. A high-bypass turbofan produces its thrust by giving a small increase of speed to a very large mass of air, so its exhaust speed is lower and nearer to the flight speed than that of a turbojet; therefore it has better propulsive efficiency, burns less fuel for the same thrust and is quieter at subsonic speeds.")

nrev = 40.0; Dp = 1.9; Vp = 60.0; Pp = 150e3; Tp = 1900.0; a_sl = 340.3
J = Vp / (nrev * Dp); Vrot = math.pi * nrev * Dp; Vhel = math.hypot(Vrot, Vp); Mtip = Vhel / a_sl; etapp = Tp * Vp / Pp
sa(14, f"""A propeller of diameter {Dp} m turns at {nrev * 60:.0f} rpm. The aeroplane flies at {Vp:.0f} m/s at sea level (speed of sound {a_sl} m/s). The engine delivers {Pp / 1000:.0f} kW to the propeller, which produces a thrust of {Tp / 1000:.1f} kN.
a) Calculate the advance ratio. (1 mark)
b) Calculate the rotational tip speed, the helical tip speed and the tip Mach number. (2 marks)
c) Calculate the propeller efficiency and say why a constant-speed propeller is useful. (2 marks)""",
 [(f"a) n = {nrev * 60:.0f}/60 = {nrev:.0f} rev/s; J = V/(nD) = {Vp:.0f}/({nrev:.0f} x {Dp}) = {J:.3f}", 1),
  (f"b) Rotational tip speed = pi n D = {Vrot:.1f} m/s; helical = sqrt({Vrot:.1f}^2 + {Vp:.0f}^2) = {Vhel:.1f} m/s; M = {Mtip:.3f}", 2),
  (f"c) eta = T V/P = {Tp:.0f} x {Vp:.0f}/{Pp:.0f} = {etapp:.3f}", 1),
  ("c) Constant-speed propeller: governor changes blade pitch to keep rpm constant, so good efficiency at take-off, climb and cruise and fine control of engine power", 1)],
 f"a) The rotational speed is {nrev * 60:.0f}/60 = {nrev:.0f} rev/s, so J = V/(nD) = {Vp:.0f}/({nrev:.0f} x {Dp}) = {J:.3f}.\nb) The rotational tip speed is pi n D = pi x {nrev:.0f} x {Dp} = {Vrot:.1f} m/s. The tip also moves forward with the aeroplane, so the helical tip speed is sqrt({Vrot:.1f}2 + {Vp:.0f}2) = {Vhel:.1f} m/s, and the tip Mach number is {Vhel:.1f}/{a_sl} = {Mtip:.3f}. This is below the Mach number at which compressibility drag and noise rise sharply (about 0.85 and more), so it is acceptable.\nc) Efficiency = thrust power/shaft power = T V/P = {Tp:.0f} x {Vp:.0f}/{Pp:.0f} = {etapp:.3f} ({etapp * 100:.0f} percent). A constant-speed propeller has a governor that changes the blade pitch to hold the rpm set by the pilot as the speed and power change; the blades work at a good angle of attack in take-off, climb and cruise, giving good efficiency in all of them and letting the engine run at its best speed.")

sa(15, """Answer the following on international and national aviation regulation.
a) State the subject of each of the following ICAO Annexes: Annex 1, Annex 6, Annex 8, Annex 13, Annex 14 and Annex 19. (3 marks)
b) Explain the roles of the Department of Air Transport (DoAT) and the Bhutan Civil Aviation Authority (BCAA), and name the Act under which DoAT was established. (2 marks)""",
 [("a) Annex 1 personnel licensing; Annex 6 operation of aircraft; Annex 8 airworthiness of aircraft; Annex 13 aircraft accident and incident investigation; Annex 14 aerodromes; Annex 19 safety management (0.5 each)", 3),
  ("b) DoAT: provides airport services and air navigation services (owns and maintains the airports); BCAA: aviation safety regulator (licences, certification, oversight); separated in 2015 to avoid conflict of interest; DoAT established under the Civil Aviation Act 2016", 2)],
 "a) Annex 1: personnel licensing (pilots, controllers, engineers). Annex 6: operation of aircraft (including fuel, equipment and crew rules). Annex 8: airworthiness of aircraft (certification). Annex 13: aircraft accident and incident investigation. Annex 14: aerodromes (design and operation). Annex 19: safety management (state safety programme and safety management systems).\nb) The Department of Air Transport provides the airport and air navigation services, and owns and maintains Bhutan's airports. The Bhutan Civil Aviation Authority is the regulator: it sets and enforces national standards in line with ICAO, issues licences and certificates and oversees safety. The two roles were separated when the earlier Department of Civil Aviation was split in 2015, so that the regulator is independent of the operator of the airports and a conflict of interest is avoided. DoAT is a statutory department under the Ministry of Infrastructure and Transport, constituted by the Civil Aviation Act of 2016.",
 issues=[S_ANNEX, S_DOAT])

EAS = 150.0; rho_a = 0.70; TAS = EAS * math.sqrt(1.225 / rho_a)
sigma = rho_a / 1.225
sa(16, f"""Answer the following on airspeed and altimeter settings.
a) Define indicated airspeed (IAS), calibrated airspeed (CAS), equivalent airspeed (EAS) and true airspeed (TAS). (2 marks)
b) An aeroplane flies at an equivalent airspeed of {EAS:.0f} m/s where the air density is {rho_a} kg/m3. Calculate its true airspeed. (1.5 marks)
c) State the meaning of the altimeter settings QNH, QFE and QNE (standard setting). (1.5 marks)""",
 [("a) IAS: reading on the airspeed indicator (with instrument error); CAS: IAS corrected for instrument and position error; EAS: CAS corrected for compressibility; TAS: EAS corrected for density = speed relative to the air", 2),
  (f"b) TAS = EAS / sqrt(sigma) = {EAS:.0f}/sqrt({sigma:.3f}) = {TAS:.1f} m/s", 1.5),
  ("c) QNH: set to read altitude above mean sea level at the airfield (elevation on ground); QFE: set to read zero on the runway (height above aerodrome); QNE: 1013.25 hPa, gives pressure altitude/ flight levels", 1.5)],
 f"a) IAS is what the airspeed indicator shows, based on the dynamic pressure and the standard sea-level density, including the instrument's own errors. CAS is IAS corrected for instrument and pressure (position) error. EAS is CAS corrected for compressibility; it is the speed at sea level that would give the same dynamic pressure. TAS is the actual speed of the aeroplane through the air; it is EAS corrected for the density, TAS = EAS/sqrt(sigma), where sigma = rho/1.225.\nb) sigma = {rho_a}/1.225 = {sigma:.3f}, so TAS = {EAS:.0f}/sqrt({sigma:.3f}) = {EAS:.0f}/{math.sqrt(sigma):.3f} = {TAS:.1f} m/s, about {TAS / EAS:.2f} times the EAS.\nc) QNH is the pressure setting that makes the altimeter read altitude above mean sea level (on the ground at an airfield it shows the airfield elevation). QFE makes the altimeter read zero on the runway, so it shows height above the aerodrome. QNE is the standard setting of 1013.25 hPa, which gives pressure altitude and is used for flight levels above the transition altitude.",
 issues=["Textbook definitions; no outside data needed."])
assert len(Q) == 16
