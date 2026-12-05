"""Generator for Section B (problem solving) nursing MCQs, part 1. Every answer is computed here."""
import math, datetime
B = []
def f(x, nd=2):
    x = round(x + 1e-9, nd)
    return ("%d" % x) if abs(x - round(x)) < 1e-9 else ("%.*f" % (nd, x)).rstrip("0").rstrip(".")
def add(stem, right, wrongs, exp):
    o = [right]
    for w in wrongs:
        if w not in o and len(o) < 4: o.append(w)
    assert len(o) == 4, (stem, o)
    o = [x.replace("1 tablets","1 tablet") for x in o]
    B.append((stem, o, "a", exp))
def U(vals, unit):
    return [f"{f(v)} {unit}" for v in vals]

# 1 dose by weight (6)
for stem, mgkg, kg, tail in [
    ("Paracetamol 15 mg/kg is ordered for a 12 kg child. The dose is", 15, 12, ""),
    ("A 18 kg child needs amoxicillin 25 mg/kg per dose. How much is one dose?", 25, 18, ""),
    ("Gentamicin 5 mg/kg once daily is prescribed for a 14 kg infant. The daily dose is", 5, 14, ""),
    ("Ceftriaxone 50 mg/kg IV is ordered for a 9 kg child. The dose to be given is", 50, 9, ""),
    ("A baby of 6 kg is on phenobarbitone 5 mg/kg/day. What is the total daily dose?", 5, 6, ""),
    ("The order for a 20 kg child reads: trimethoprim component 4 mg/kg per dose. The nurse calculates the dose as", 4, 20, "")]:
    r = mgkg * kg
    add(stem, f"{r} mg", [f"{r//2} mg", f"{r+mgkg} mg", f"{r*2} mg", f"{r+kg} mg"], f"{mgkg} mg/kg x {kg} kg = {r} mg.")

# 2 tablets (6)
for stem, dose, tab, div in [
    ("Metformin 1000 mg per dose is ordered; 500 mg tablets are in stock. How many tablets make one dose?", 1000, 500, 1),
    ("The doctor orders amlodipine 10 mg once daily. Only 5 mg tablets are available. Tablets per day:", 10, 5, 1),
    ("Prednisolone 40 mg daily is ordered and 5 mg tablets are supplied. How many tablets are needed for one day?", 40, 5, 1),
    ("Carbamazepine 600 mg per day is ordered in three equal doses; 200 mg tablets are in stock. Tablets per dose:", 600, 200, 3),
    ("Atenolol 75 mg is to be given and the tablets are 25 mg each. The number of tablets is", 75, 25, 1),
    ("A woman is prescribed folic acid 2 mg daily. Each tablet contains 500 micrograms (0.5 mg). How many tablets provide the dose?", 2, 0.5, 1)]:
    n = dose / tab / div
    add(stem, f"{f(n)} tablet{'s' if n!=1 else ''}", [f"{f(n*2)} tablets", f"{f(n/2)} tablets", f"{f(n+1)} tablets", f"{f(n*3)} tablets", f"{f(n+2)} tablets"], f"{dose} mg / {f(tab)} mg = {f(dose/tab)}" + (f", divided into {div} doses = {f(n)}." if div > 1 else f" = {f(n)} tablets."))

# 3 liquid volume from concentration (7)
for stem, dose, mg, ml in [
    ("Syrup paracetamol contains 120 mg in 5 ml. A dose of 180 mg is needed. Volume to give:", 180, 120, 5),
    ("Amoxicillin suspension is 250 mg per 5 ml. The child needs 375 mg. How many ml will the nurse measure?", 375, 250, 5),
    ("Furosemide injection is 20 mg in 2 ml. The order is 30 mg IV. Draw up", 30, 20, 2),
    ("Ampicillin is reconstituted to 500 mg in 2 ml. The order is 750 mg. Volume required:", 750, 500, 2),
    ("An injection contains 40 mg per ml. The prescribed dose is 30 mg. The nurse should give", 30, 40, 1),
    ("Phenytoin 100 mg per 2 ml is available. A dose of 175 mg is ordered. How many ml?", 175, 100, 2),
    ("Metoclopramide injection is 10 mg in 2 ml. The order is 7.5 mg IV. The volume to draw up is", 7.5, 10, 2)]:
    v = dose / mg * ml
    add(stem, f"{f(v)} ml", [f"{f(v*2)} ml", f"{f(v/2)} ml", f"{f(dose/mg)} ml", f"{f(v+1)} ml", f"{f(v+2)} ml"],
        f"{f(dose)} mg / {f(mg)} mg x {ml} ml = {f(v)} ml.")

# 4 ml/h = volume / hours (6)
for stem, vol, hrs in [
    ("1000 ml of Ringer's lactate is to run over 8 hours using an infusion pump. Set the pump at", 1000, 8),
    ("A unit of packed red cells of 300 ml must be given over 4 hours. The rate in ml/h is", 300, 4),
    ("A patient is to receive 480 ml of normal saline over 6 hours by pump. The rate is", 480, 6),
    ("Dextrose 5% 250 ml is to be infused over 2 hours. What pump rate (ml/h) is correct?", 250, 2),
    ("A child needs 840 ml of fluid in 24 hours, given at an even rate. Pump rate in ml/h:", 840, 24),
    ("1.5 litres of IV fluid is ordered for 12 hours. How many ml per hour?", 1500, 12)]:
    r = vol / hrs
    add(stem, f"{f(r)} ml/h", [f"{f(vol/(hrs+2),0)} ml/h", f"{f(vol/(hrs-1),0)} ml/h", f"{f(r*2)} ml/h", f"{f(r+10)} ml/h"], f"{vol} ml / {hrs} h = {f(r)} ml/h.")

# 5 drops/min (8)
for stem, vol, mins, df in [
    ("An IV set delivers 20 drops/ml. 500 ml is to run over 4 hours. The drip rate in drops per minute is", 500, 240, 20),
    ("Using a set with a drop factor of 15 drops/ml, give 1000 ml over 8 hours. Drops per minute:", 1000, 480, 15),
    ("A paediatric burette set is 60 drops/ml. 100 ml is to be given in 2 hours. Drops per minute:", 100, 120, 60),
    ("A blood transfusion set has 15 drops/ml. 350 ml is ordered over 3 hours. The drip rate is about", 350, 180, 15),
    ("A 20 drops/ml set is used to infuse 250 ml over 90 minutes. The rate in drops per minute is about", 250, 90, 20),
    ("Normal saline 1000 ml is ordered over 10 hours; the giving set is 20 drops/ml. Drops/min:", 1000, 600, 20),
    ("A child receives 60 ml of antibiotic infusion over 30 minutes with a 60 drops/ml microdrip set. Drops/min:", 60, 30, 60),
    ("A patient gets 750 ml over 5 hours with a 15 drops/ml set. The nurse sets the flow at", 750, 300, 15)]:
    r = vol * df / mins
    add(stem, f"{f(r,0)} drops/min", [f"{f(r*2,0)} drops/min", f"{f(r/2,0)} drops/min", f"{f(r+10,0)} drops/min", f"{f(r-8,0)} drops/min"],
        f"{vol} ml x {df} drops/ml / {mins} min = {r:.1f}, about {f(r,0)} drops/min.")

# 6 infusion time (6)
for stem, vol, rate, unit in [
    ("An infusion of 500 ml runs at 125 ml/h. How long will it take?", 500, 125, "h"),
    ("A 1-litre bag is running at 125 ml/h. About how many hours will it last?", 1000, 125, "h"),
    ("Blood of 450 ml runs at 150 ml/h. Time to complete the transfusion:", 450, 150, "h"),
    ("A 100 ml antibiotic infusion runs at 200 ml/h. How many minutes will it take?", 100, 200, "min"),
    ("An infusion pump is set at 60 ml/h with 240 ml to be given. When will it finish if started at 08:00?", 240, 60, "clock"),
    ("An IV of 750 ml runs at 100 ml/h. It was hung at 14:00. At what time will it be empty?", 750, 100, "clock")]:
    h = vol / rate
    if unit == "h":
        add(stem, f"{f(h)} hours", [f"{f(h*2)} hours", f"{f(h/2)} hours", f"{f(h+1)} hours", f"{f(h+2)} hours"], f"{vol} ml / {rate} ml/h = {f(h)} h.")
    elif unit == "min":
        add(stem, f"{f(h*60)} minutes", [f"{f(h*30)} minutes", f"{f(h*120)} minutes", f"{f(h*60+15)} minutes", f"{f(h*60-20)} minutes"], f"{vol}/{rate} = {f(h)} h = {f(h*60)} min.")
    else:
        st = 14*60 if "hung at 14:00" in stem else 8*60
        def t(m): m %= 1440; return "%02d:%02d" % (m//60, m%60)
        add(stem, t(st+h*60), [t(st+h*60+60), t(st+h*60-60), t(st+h*60+90), t(st+h*60+30)], f"{vol}/{rate} = {f(h)} h; start + {f(h)} h = {t(st+h*60)}.")

# 7 percentage solutions (6)
for stem, pct, vol, what in [
    ("How many grams of dextrose are present in 500 ml of a 10% dextrose solution?", 10, 500, "g"),
    ("A 0.9% sodium chloride solution of 1000 ml contains how many grams of salt?", 0.9, 1000, "g"),
    ("How many grams of glucose are in 250 ml of 5% dextrose?", 5, 250, "g"),
    ("A 25% dextrose injection is given as 40 ml. The glucose given is", 25, 40, "g"),
    ("How many mg of lignocaine are in 10 ml of a 2% solution?", 2, 10, "mg"),
    ("A 1% solution means 1 g in 100 ml. How many mg are in 5 ml of 1% lignocaine?", 1, 5, "mg")]:
    g = pct * vol / 100
    if what == "mg": g *= 1000
    add(stem, f"{f(g)} {what}", [f"{f(g*10)} {what}", f"{f(g/10)} {what}", f"{f(g*2)} {what}", f"{f(g+5)} {what}"], f"{f(pct)}% = {f(pct)} g per 100 ml; {vol} ml gives {f(g)} {what}.")
