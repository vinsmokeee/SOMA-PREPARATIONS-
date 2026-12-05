import datetime
# 14 mcg/kg/min -> ml/h (6)
for stem, drug, mcgkgmin, kg, mg, ml in [
    ("Dopamine 5 mcg/kg/min is ordered for a 60 kg patient. The solution is 400 mg in 250 ml. The pump rate in ml/h is", "dopamine", 5, 60, 400, 250),
    ("Dobutamine 10 mcg/kg/min for an 80 kg patient; the bag has 250 mg in 250 ml. What ml/h is needed?", "dobutamine", 10, 80, 250, 250),
    ("A 50 kg patient is to receive 4 mcg/kg/min of a drug supplied as 200 mg in 100 ml. The rate in ml/h is", "x", 4, 50, 200, 100),
    ("A drug at 2 mcg/kg/min for a 70 kg adult from a solution of 100 mg in 100 ml needs a pump rate (ml/h) of", "x", 2, 70, 100, 100),
    ("A 3 kg neonate is to receive 5 mcg/kg/min from a solution of 15 mg in 50 ml. The rate in ml/h is", "x", 5, 3, 15, 50),
    ("Nitroglycerin 20 mcg/min is ordered. The bag contains 50 mg in 250 ml. The rate in ml/h is", "x", None, None, 50, 250)]:
    if kg is None:
        mcgmin = 20
    else:
        mcgmin = mcgkgmin * kg
    conc = mg * 1000 / ml  # mcg per ml
    r = mcgmin * 60 / conc
    add(stem, f"{f(r)} ml/h", [f"{f(r*2)} ml/h", f"{f(r/2)} ml/h", f"{f(r/60)} ml/h", f"{f(r*10)} ml/h"],
        f"{f(mcgmin)} mcg/min x 60 = {f(mcgmin*60)} mcg/h; concentration {f(conc)} mcg/ml; rate = {f(r)} ml/h.")

# 15 Naegele (5)
def naegele(lmp):
    m = lmp.month - 3; y = lmp.year + 1
    if m <= 0: m += 12; 
    d = lmp + datetime.timedelta(days=7)
    # LMP + 7 days, -3 months, +1 year
    base = lmp + datetime.timedelta(days=7)
    mm = base.month - 3; yy = base.year + 1
    if mm <= 0: mm += 12; yy -= 0
    # handle year: months<=0 wraps back one year then +1 year -> same year as base+0
    if base.month - 3 <= 0: yy = base.year
    return datetime.date(yy, mm, base.day)
def fmt(d): return d.strftime("%d %B %Y").lstrip("0")
lmps = [datetime.date(2026,1,10), datetime.date(2026,4,20), datetime.date(2026,6,3), datetime.date(2026,8,25), datetime.date(2026,10,30)]
for l in lmps:
    e = naegele(l)
    ref = l + datetime.timedelta(days=280)
    assert abs((e-ref).days) <= 4, (l,e,ref)
    add(f"A woman's last menstrual period began on {fmt(l)}. Using Naegele's rule, her expected date of delivery is",
        fmt(e), [fmt(e + datetime.timedelta(days=30)), fmt(e - datetime.timedelta(days=30)), fmt(datetime.date(e.year, e.month, e.day) + datetime.timedelta(days=-14)), fmt(e + datetime.timedelta(days=7))],
        f"Naegele: add 7 days to the first day of LMP, subtract 3 months, add 1 year = {fmt(e)}.")

# 16 health statistics (12)
stats = [
 ("In a district 1,200 live births and 18 infant deaths occurred in a year. The infant mortality rate per 1,000 live births is", 18/1200*1000, "per 1,000 live births", "18 / 1200 x 1000", 1),
 ("A hospital recorded 4 maternal deaths among 2,000 live births in one year. The maternal mortality ratio per 100,000 live births is", 4/2000*100000, "per 100,000 live births", "4 / 2000 x 100000", 0),
 ("A population of 50,000 had 600 live births in a year. The crude birth rate per 1,000 population is", 600/50000*1000, "per 1,000 population", "600 / 50000 x 1000", 0),
 ("Of 80 children aged 12-23 months in a village, 72 are fully immunised. What is the full immunisation coverage?", 72/80*100, "%", "72 / 80 x 100", 0),
 ("A ward has 20 beds. On one day 17 beds were occupied. The bed occupancy rate is", 17/20*100, "%", "17 / 20 x 100", 0),
 ("An outbreak affected 45 of 900 exposed people. The attack rate is", 45/900*100, "%", "45 / 900 x 100", 0),
 ("In a year, 30 deaths occurred among 20,000 people. The crude death rate per 1,000 is", 30/20000*1000, "per 1,000", "30 / 20000 x 1000", 1),
 ("A clinic screened 400 women and 36 tested positive. The proportion positive is", 36/400*100, "%", "36 / 400 x 100", 0),
 ("A hospital had 20 cases of surgical site infection in 500 operations. The infection rate is", 20/500*100, "%", "20 / 500 x 100", 0),
 ("In one month 150 antenatal women registered and 120 completed 4 visits. The percentage who completed 4 visits is", 120/150*100, "%", "120 / 150 x 100", 0),
 ("A district has 5 doctors for 20,000 people. The doctor-to-population ratio expressed per 10,000 people is", 5/20000*10000, "per 10,000", "5 / 20000 x 10000", 1),
 ("Among 250 deliveries, 35 were by caesarean section. The caesarean section rate is", 35/250*100, "%", "35 / 250 x 100", 0)]
for stem, val, unit, calc, nd in stats:
    r = f(val, nd)
    sp = (lambda x: f"{x}%") if unit == "%" else (lambda x: f"{x} {unit}")
    cands = [val*2, val/2, val+5, val-3, val*3, val+1] if unit == "%" else [val*10, val/10, val*2, val+5, val/2, val-3]
    ws = [sp(f(c, nd)) for c in cands if f(c, nd) != r]
    add(stem, sp(r), ws, f"{calc} = {r}.")

# 17 oxygen cylinder time (4)
for stem, litres, lpm in [("An oxygen cylinder holds 1,800 litres of usable gas. At a flow of 3 litres per minute it will last about", 1800, 3),
                          ("A cylinder contains 2,880 litres of oxygen. At 4 L/min, how long will it last?", 2880, 4),
                          ("Oxygen at 5 L/min is given from a cylinder of 1,200 litres usable gas. Duration:", 1200, 5),
                          ("A patient needs 6 L/min from a cylinder of 2,160 litres. How many hours will the oxygen last?", 2160, 6)]:
    mins = litres/lpm
    add(stem, f"{f(mins/60)} hours", [f"{f(mins/30)} hours", f"{f(mins/120)} hours", f"{f(mins/60+2)} hours", f"{f(mins/60+3)} hours"], f"{litres} L / {lpm} L/min = {f(mins)} min = {f(mins/60)} h.")

# 18 Parkland (6)
for kg, pct in [(60, 20), (70, 30), (50, 40), (80, 25), (65, 15), (55, 35)]:
    tot = 4 * kg * pct
    add(f"Using the Parkland formula (4 ml x kg x % TBSA), a {kg} kg adult with {pct}% total body surface area burns needs how much crystalloid in the first 24 hours?",
        f"{tot} ml", [f"{tot//2} ml", f"{tot*2} ml", f"{2*kg*pct} ml" if 2*kg*pct != tot//2 else f"{tot+500} ml", f"{tot+1000} ml"], f"4 x {kg} x {pct} = {tot} ml (half in the first 8 hours).")
for kg, pct in [(60, 20), (70, 30)]:
    tot = 4*kg*pct
    add(f"For a {kg} kg adult with {pct}% burns, the Parkland total is {tot} ml. Half is given in the first 8 hours from the time of burn. What is the average rate (ml/h) over these 8 hours?",
        f"{f(tot/2/8)} ml/h", [f"{f(tot/8)} ml/h", f"{f(tot/24)} ml/h", f"{f(tot/2/16)} ml/h", f"{f(tot/2/8+50)} ml/h"], f"{tot}/2 = {tot//2} ml over 8 h = {f(tot/16)} ml/h.")
