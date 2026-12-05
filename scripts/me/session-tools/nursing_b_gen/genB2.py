import datetime
# 8 dilution (6)
for stem, c1, v2, c2, what in [
    ("A ward needs 2 litres of 0.1% chlorine solution from a 5% stock solution. How many ml of stock are needed?", 5, 2000, 0.1, "stock"),
    ("How much 20% stock solution is required to make 500 ml of a 4% solution?", 20, 500, 4, "stock"),
    ("A nurse must prepare 1000 ml of 0.5% bleach from a 10% bleach solution. The volume of the 10% bleach needed is", 10, 1000, 0.5, "stock"),
    ("To make 300 ml of 2% disinfectant from a 6% concentrate, how many ml of concentrate are used?", 6, 300, 2, "stock"),
    ("A 70% alcohol is needed. How many ml of 95% alcohol are needed to make 190 ml of the 50% solution?", 95, 190, 50, "stock"),
    ("A 50% dextrose solution is to be diluted to 10% to make 250 ml. How many ml of 50% dextrose are drawn?", 50, 250, 10, "stock")]:
    v1 = c2 * v2 / c1
    add(stem, f"{f(v1)} ml", [f"{f(v2-v1)} ml", f"{f(v1*2)} ml", f"{f(v1/2)} ml", f"{f(v1+25)} ml"], f"C1 x V1 = C2 x V2, so V1 = {f(c2)} x {v2} / {f(c1)} = {f(v1)} ml.")
# fix stem for item 5 (wording)
B[-2] = ("How many ml of 95% alcohol are needed to make 190 ml of a 50% alcohol solution?",) + B[-2][1:]

# 9 unit conversions (10)
conv = [
 ("A prescription reads 0.25 mg. How many micrograms is this?", "250 micrograms", ["25 micrograms", "2500 micrograms", "0.25 micrograms"], "1 mg = 1000 micrograms; 0.25 x 1000 = 250."),
 ("A dose of 2500 micrograms is equal to", "2.5 mg", ["25 mg", "0.25 mg", "250 mg"], "2500 / 1000 = 2.5 mg."),
 ("A patient weighs 154 lb. Using 1 kg = 2.2 lb, the weight in kg is", "70 kg", ["338.8 kg", "77 kg", "65 kg"], "154 / 2.2 = 70 kg."),
 ("A baby weighs 3500 g. In kilograms this is", "3.5 kg", ["35 kg", "0.35 kg", "350 kg"], "3500 / 1000 = 3.5 kg."),
 ("The body temperature is 38.5 degrees Celsius. In Fahrenheit this is", "101.3 degrees F", ["98.6 degrees F", "104.0 degrees F", "93.2 degrees F"], "F = C x 9/5 + 32 = 69.3 + 32 = 101.3."),
 ("A thermometer reads 104 degrees Fahrenheit. In Celsius this is", "40 degrees C", ["44 degrees C", "36 degrees C", "42.2 degrees C"], "C = (104 - 32) x 5/9 = 40."),
 ("An infusion of 0.75 litre has run. How many ml is this?", "750 ml", ["75 ml", "7500 ml", "7.5 ml"], "1 litre = 1000 ml; 0.75 x 1000 = 750."),
 ("A patient's urine output was 1.2 litres in 24 hours. In ml per hour this is", "50 ml/h", ["120 ml/h", "12 ml/h", "28 ml/h"], "1200 ml / 24 h = 50 ml/h."),
 ("A child is 1 year 6 months old. How many months is this?", "18 months", ["16 months", "24 months", "15 months"], "12 + 6 = 18 months."),
 ("A height of 5 feet 6 inches (1 foot = 12 inches, 1 inch = 2.54 cm) is about", "168 cm", ["152 cm", "182 cm", "139 cm"], "66 inches x 2.54 = 167.6 cm, about 168 cm."),
 ("A dose of 1500 mg is how many grams?", "1.5 g", ["15 g", "0.15 g", "150 g"], "1500 / 1000 = 1.5 g."),
 ("A vaccine vial holds 5 ml; each child gets 0.5 ml. How many doses does one vial give?", "10 doses", ["5 doses", "2.5 doses", "25 doses"], "5 / 0.5 = 10."),
]
for s_, r, w, e in conv[:11]:
    add(s_, r, w, e)

# 10 paediatric maintenance fluid 4-2-1 (6)
for kg in [8, 12, 18, 25, 30, 6]:
    if kg <= 10: h = 4*kg
    elif kg <= 20: h = 40 + 2*(kg-10)
    else: h = 60 + (kg-20)
    d = h*24
    add(f"Using the 4-2-1 rule, what is the hourly maintenance fluid for a {kg} kg child?",
        f"{h} ml/h", [f"{kg*4} ml/h" if kg*4 != h else f"{h+8} ml/h", f"{kg*2} ml/h" if kg*2 != h else f"{h+6} ml/h", f"{h+10} ml/h", f"{h-6} ml/h"],
        "First 10 kg: 4 ml/kg/h; next 10 kg: 2 ml/kg/h; thereafter 1 ml/kg/h. " + f"Total {h} ml/h.")

# 11 BMI (6)
for w, h in [(70, 1.75), (90, 1.7), (50, 1.6), (62, 1.55), (100, 1.8), (45, 1.5)]:
    bmi = w / h**2
    cat = "underweight" if bmi < 18.5 else "normal" if bmi < 25 else "overweight" if bmi < 30 else "obese"
    add(f"A woman weighs {w} kg and is {h} m tall. Her BMI (kg/m2) to one decimal place is",
        f"{bmi:.1f}", [f"{w/h:.1f}", f"{w/(h*100):.1f}" if False else f"{bmi+4:.1f}", f"{bmi-5:.1f}", f"{bmi*2:.1f}"], f"BMI = {w} / ({h} x {h}) = {bmi:.1f}.")

# 12 fluid balance (6)
for oral, iv, urine, drain, in [(800, 1000, 900, 150), (600, 1500, 1200, 300), (1000, 500, 700, 100), (400, 1000, 1100, 0), (1200, 800, 1000, 250), (300, 1200, 950, 100)]:
    inn = oral + iv; out = urine + drain; bal = inn - out
    sign = "positive" if bal > 0 else "negative"
    add(f"A patient took {oral} ml orally and received {iv} ml IV fluid in 24 hours. Urine was {urine} ml and wound drain {drain} ml. The fluid balance is",
        f"{'+' if bal>0 else ''}{bal} ml", [f"{'+' if -bal>0 else ''}{-bal} ml" if bal != 0 else "+50 ml", f"{'+' if inn-urine>0 else ''}{inn-urine} ml", f"{'+' if inn+out>0 else ''}{inn+out} ml", f"{'+' if bal+100>0 else ''}{bal+100} ml"],
        f"Intake {inn} ml minus output {out} ml = {bal} ml ({sign}).")

# 13 heparin units/ml (5)
for stem, order, units, ml in [
    ("Heparin 5000 units/ml is available. The order is 7500 units subcutaneously. The volume is", 7500, 5000, 1),
    ("Heparin 25000 units in 500 ml of saline is running. What is the concentration in units/ml?", None, 25000, 500),
    ("A heparin infusion contains 20000 units in 500 ml. The rate is 20 ml/h. Units delivered per hour:", None, 20000, 500),
    ("The vial is labelled heparin 1000 units/ml. The order is 4000 units. Volume to draw up:", 4000, 1000, 1),
    ("Heparin 5000 units per ml. A nurse is to give 2500 units. The volume is", 2500, 5000, 1)]:
    if "concentration" in stem: r = units/ml; add(stem, f"{f(r)} units/ml", [f"{f(r*10)} units/ml", f"{f(r/10)} units/ml", f"{f(r*2)} units/ml"], f"{units} / {ml} = {f(r)} units/ml.")
    elif "per hour" in stem: r = units/ml*20; add(stem, f"{f(r)} units/h", [f"{f(r*2)} units/h", f"{f(r/2)} units/h", f"{f(units/ml)} units/h"], f"20000/500 = 40 units/ml; x 20 ml/h = {f(r)} units/h.")
    else: r = order/units*ml; add(stem, f"{f(r)} ml", [f"{f(r*2)} ml", f"{f(r/2)} ml", f"{f(r+1)} ml", f"{f(r+0.5)} ml"], f"{order}/{units} x {ml} = {f(r)} ml.")
