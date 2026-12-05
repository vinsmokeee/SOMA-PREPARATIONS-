import random
from common import *
rng = random.Random(77)
C = []
def ue(vals, f=max):
    m = f(vals); assert list(vals).count(m) == 1, 'tie'; return m
def r1(x): return round(x + 1e-9, 1)
def uniq(rng, lo, hi, n):
    while True:
        v = [rng.randint(lo, hi) for _ in range(n)]
        if len(set(v)) == n: return v
def around(v, ds):
    return [v + d for d in ds]

# ---------- F1 ward census
DAYS = ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday"]
def f1(v):
    wards = ["Medical ward", "Surgical ward", "Paediatric ward", "Maternity ward", "Orthopaedic ward"][v]
    adm = uniq(rng, 6, 21, 6); dis = [max(2, a + rng.randint(-5, 4)) for a in adm]
    while len(set(dis)) < 6: dis = [max(2, a + rng.randint(-5, 4)) for a in adm]
    open_ = rng.randint(24, 36)
    table = "Day: Admissions / Discharges\n" + "\n".join(f"{d}: {a} / {b}" for d, a, b in zip(DAYS, adm, dis))
    head = f"{wards}, one week. Patients at the start of Monday: {open_}.\n{table}\n\n"
    ta, td = sum(adm), sum(dis)
    imax = adm.index(max(adm)); dmin = dis.index(min(dis))
    k = rng.randrange(6)
    cl = open_ + sum(adm[:k+1]) - sum(dis[:k+1])
    j = rng.randrange(6)
    kinds = [
     lambda: ("What was the total number of admissions during the week?", ta, around(ta, [-3, 3, 5, -6, 10]), f"Sum of the admissions = {ta}."),
     lambda: ("By how many did the number of patients in the ward change from the start of Monday to the end of Saturday?", ta - td, [td - ta, ta, td, ta - td + 4, ta - td - 3], f"Admissions {ta} - discharges {td} = {ta-td:+d}."),
     lambda: ("On which day were the admissions highest?", DAYS[imax], [d for d in DAYS if d != DAYS[imax]], f"The highest admissions figure is {adm[imax]} on {DAYS[imax]}."),
     lambda: ("What was the average number of discharges per day?", r1(td / 6), [r1(td / 6) + 0.5, r1(td / 6) - 0.7, r1(ta / 6), r1(td / 5), td], f"{td} / 6 = {r1(td/6)}."),
     lambda: (f"How many patients were in the ward at the end of {DAYS[k]}?", cl, around(cl, [-2, 2, 4, -4, 6]), f"Opening {open_} + admissions to {DAYS[k]} ({sum(adm[:k+1])}) - discharges ({sum(dis[:k+1])}) = {cl}."),
     lambda: (f"What percentage of the week's discharges took place on {DAYS[dmin]}? (to one decimal place)", r1(dis[dmin] * 100 / td), [r1(dis[dmin] * 100 / ta), r1(dis[dmin] * 100 / td) + 2.5, r1(dis[dmin] * 100 / td) - 1.8, r1(dis[dmin] * 100 / 6)], f"{dis[dmin]} / {td} x 100 = {r1(dis[dmin]*100/td)}%."),
     lambda: (f"On {DAYS[j]}, what was the ratio of admissions to discharges in its simplest form?", f"{adm[j]//__import__('math').gcd(adm[j],dis[j])}:{dis[j]//__import__('math').gcd(adm[j],dis[j])}", [f"{dis[j]//__import__('math').gcd(adm[j],dis[j])}:{adm[j]//__import__('math').gcd(adm[j],dis[j])}", f"{adm[j]+1}:{dis[j]}", f"{adm[j]}:{dis[j]+2}", f"{adm[j]+2}:{dis[j]+1}"], f"{adm[j]} : {dis[j]} reduced by their common factor."),
     lambda: ("What is the difference between the highest and the lowest number of admissions in the week?", max(adm) - min(adm), around(max(adm) - min(adm), [-2, 2, 3, -3, 5]), f"{max(adm)} - {min(adm)} = {max(adm)-min(adm)}."),
    ]
    return head, kinds
# ---------- F2 vital signs
def f2(v):
    times = ["6 a.m.", "10 a.m.", "2 p.m.", "6 p.m.", "10 p.m.", "2 a.m."]
    base = [(92, 38.6), (96, 39.1), (102, 39.4), (88, 38.4), (80, 37.6), (76, 37.2)]
    pl = [b + rng.randint(-6, 6) for b, _ in base]
    while len(set(pl)) < 6: pl = [b + rng.randint(-6, 6) for b, _ in base]
    tp = [round(t + rng.choice([-0.2, -0.1, 0, 0.1, 0.2]), 1) for _, t in base]
    while len(set(tp)) < 6: tp = [round(t + rng.choice([-0.3,-0.2, -0.1, 0, 0.1, 0.2,0.3]), 1) for _, t in base]
    who = ["a child with pneumonia", "a post-operative adult", "a patient with typhoid fever", "a patient with a urinary infection", "a woman after delivery"][v]
    head = "Observation chart of " + who + " (pulse beats per minute / temperature in degrees C)\n" + "\n".join(f"{t}: {p} / {c}" for t, p, c in zip(times, pl, tp)) + "\n\n"
    ip = pl.index(max(pl)); it = tp.index(max(tp))
    thr = int(sorted(pl)[3]) - 1  # threshold so that count is mixed
    cnt = sum(1 for x in pl if x > thr)
    rises = [(pl[i+1] - pl[i]) for i in range(5)]
    assert len(set(abs(x) for x in rises))==5; big = max(range(5), key=lambda i: abs(rises[i]))
    a, b = rng.sample(range(6), 2); a, b = min(a, b), max(a, b)
    kinds = [
     lambda: ("At what time was the temperature highest?", times[it], [t for t in times if t != times[it]], f"The highest temperature is {tp[it]} at {times[it]}."),
     lambda: ("What was the mean pulse rate of the six readings?", r1(sum(pl) / 6), [r1(sum(pl) / 6) + 1.5, r1(sum(pl) / 6) - 2.2, r1(sum(pl) / 6) + 3.4, round(sum(pl) / 6 - 5.1, 1)], f"{sum(pl)} / 6 = {r1(sum(pl)/6)}."),
     lambda: (f"By how many beats per minute did the pulse change between {times[a]} and {times[b]}?", abs(pl[b] - pl[a]), around(abs(pl[b] - pl[a]), [2, -1, 3, 5, 6]), f"|{pl[b]} - {pl[a]}| = {abs(pl[b]-pl[a])}."),
     lambda: (f"How many readings show a pulse of more than {thr} beats per minute?", cnt, [x for x in range(0, 7) if x != cnt][:5], f"Count the pulse values above {thr}: {cnt}."),
     lambda: ("Between which two consecutive readings was the largest change in pulse (up or down)?", f"{times[big]} and {times[big+1]}", [f"{times[i]} and {times[i+1]}" for i in range(5) if i != big], f"The change {pl[big]} to {pl[big+1]} = {abs(rises[big])}, the largest."),
     lambda: ("What is the difference between the highest and the lowest temperature recorded (in degrees C)?", round(max(tp) - min(tp), 1), [round(max(tp) - min(tp), 1) + d for d in (0.2, -0.2, 0.4, 0.6, -0.3)], f"{max(tp)} - {min(tp)} = {round(max(tp)-min(tp),1)}."),
     lambda: ("By what percentage did the pulse fall from its highest reading to the last reading? (to one decimal place)", r1((max(pl) - pl[5]) * 100 / max(pl)), [r1((max(pl) - pl[5]) * 100 / pl[5]), r1((max(pl) - pl[5]) * 100 / max(pl)) + 3, r1((max(pl) - pl[5]) * 100 / max(pl)) - 2.4, r1((max(pl) - pl[0]) * 100 / max(pl)) + 1], f"({max(pl)} - {pl[5]}) / {max(pl)} x 100 = {r1((max(pl)-pl[5])*100/max(pl))}%."),
     lambda: ("At what time was the pulse highest?", times[ip], [t for t in times if t != times[ip]], f"The highest pulse is {pl[ip]} at {times[ip]}."),
    ]
    return head, kinds
# ---------- F3 immunisation coverage
def f3(v):
    ants = ["BCG", "Penta 3", "MR 1", "HPV (girls)"] if v % 2 == 0 else ["Penta 1", "Penta 3", "MR 1", "PCV 3"]
    yrs = ["Year 1", "Year 2", "Year 3", "Year 4"]
    cov = {a: [rng.randint(82, 98) for _ in yrs] for a in ants}
    target = rng.choice([450, 600, 800, 1200, 1500])
    place = ["a district hospital catchment", "a health centre in a rural block", "an urban health centre", "a school-based programme", "a gewog catchment"][v]
    head = f"Illustrative immunisation coverage (%) in {place} (not official figures); target children per year = {target}\n" + "Antigen: " + " / ".join(yrs) + "\n" + "\n".join(f"{a}: " + " / ".join(str(x) for x in cov[a]) for a in ants) + "\n\n"
    ue([cov[a][3] for a in ants], max); ue([cov[a][3]-cov[a][0] for a in ants], max); A = ants[v % 4]; B2 = ants[(v + 1) % 4]; yi = v % 4
    mean = sum(cov[A]) / 4
    kinds = [
     lambda: (f"What is the average coverage of {A} over the four years (in %)?", r1(mean), [r1(mean) + 1, r1(mean) - 1.5, r1(mean) + 2.5, r1(mean) - 3.5], f"{sum(cov[A])} / 4 = {r1(mean)}."),
     lambda: (f"By how many percentage points did {A} coverage change from Year 1 to Year 4?", cov[A][3] - cov[A][0], [cov[A][0] - cov[A][3], abs(cov[A][3] - cov[A][0]) + 2, abs(cov[A][3] - cov[A][0]) + 5, cov[A][3] + cov[A][0]], f"{cov[A][3]} - {cov[A][0]} = {cov[A][3]-cov[A][0]:+d}."),
     lambda: (f"About how many children received {A} in {yrs[yi]} (coverage x target)?", round(cov[A][yi] * target / 100), [round(cov[A][yi] * target / 100) + d for d in (10, -12, 25, -30)], f"{cov[A][yi]}% of {target} = {round(cov[A][yi]*target/100)}."),
     lambda: ("Which antigen had the highest coverage in Year 4?", max(ants, key=lambda a: (cov[a][3], a)), [a for a in ants if a != max(ants, key=lambda a: (cov[a][3], a))], "Compare the Year 4 values."),
     lambda: (f"In Year 3, how many percentage points higher or lower was {A} than {B2}?", abs(cov[A][2] - cov[B2][2]), around(abs(cov[A][2] - cov[B2][2]), [1, 2, 3, 4, 6]), f"|{cov[A][2]} - {cov[B2][2]}| = {abs(cov[A][2]-cov[B2][2])}."),
     lambda: (f"What is the percentage change in {B2} coverage from Year 1 to Year 2 (relative to Year 1, to one decimal place)?", r1((cov[B2][1] - cov[B2][0]) * 100 / cov[B2][0]), [r1((cov[B2][1] - cov[B2][0]) * 100 / cov[B2][1]), cov[B2][1] - cov[B2][0], r1((cov[B2][1] - cov[B2][0]) * 100 / cov[B2][0]) + 1.5, r1((cov[B2][1] - cov[B2][0]) * 100 / cov[B2][0]) - 2.2], f"({cov[B2][1]} - {cov[B2][0]}) / {cov[B2][0]} x 100 = {r1((cov[B2][1]-cov[B2][0])*100/cov[B2][0])}%."),
     lambda: (f"In Year 2, about how many children of the target group did NOT receive {B2}?", round((100 - cov[B2][1]) * target / 100), [round((100 - cov[B2][1]) * target / 100) + d for d in (8, -9, 20, -22)], f"(100 - {cov[B2][1]})% of {target} = {round((100-cov[B2][1])*target/100)}."),
     lambda: ("Which antigen showed the largest rise in coverage between Year 1 and Year 4?", max(ants, key=lambda a: (cov[a][3] - cov[a][0], a)), [a for a in ants if a != max(ants, key=lambda a: (cov[a][3] - cov[a][0], a))], "Compute Year 4 minus Year 1 for each antigen; pick the largest."),
    ]
    return head, kinds
# ---------- F4 OPD attendance
def f4(v):
    months = ["January", "February", "March", "April", "May", "June"]
    depts = ["General", "Dental", "Eye"] if v % 2 == 0 else ["General", "Paediatrics", "Antenatal"]
    data = {d: [rng.randint(180, 520) if d == "General" else rng.randint(40, 190) for _ in months] for d in depts}
    tot = [sum(data[d][i] for d in depts) for i in range(6)]
    place = ["Hospital A OPD", "Hospital B OPD", "Basic health unit", "Health centre", "Referral hospital OPD"][v]
    head = f"{place}: monthly attendance (illustrative)\nMonth: " + " / ".join(depts) + "\n" + "\n".join(f"{m}: " + " / ".join(str(data[d][i]) for d in depts) for i, m in enumerate(months)) + "\n\n"
    d1 = depts[1]; i = rng.randrange(6); j = (i + 2) % 6
    ue(tot, max); ue(tot, min); imax = tot.index(max(tot)); imin = tot.index(min(tot))
    gtot = sum(tot)
    kinds = [
     lambda: (f"What was the total attendance in {months[i]} across all departments?", tot[i], around(tot[i], [-10, 10, 25, -30, 40]), f"Add the three departments: {tot[i]}."),
     lambda: ("Which month had the highest total attendance?", months[imax], [m for m in months if m != months[imax]], f"The highest total is {tot[imax]} in {months[imax]}."),
     lambda: (f"What was the average monthly attendance in the {d1} department?", r1(sum(data[d1]) / 6), [r1(sum(data[d1]) / 6) + 3.5, r1(sum(data[d1]) / 6) - 4.5, r1(sum(data[d1]) / 6) + 9, r1(sum(data[d1]) / 5)], f"{sum(data[d1])} / 6 = {r1(sum(data[d1])/6)}."),
     lambda: (f"In {months[j]}, what percentage of all attendance was in the {d1} department? (to one decimal place)", r1(data[d1][j] * 100 / tot[j]), [r1(data[d1][j] * 100 / tot[j]) + 2.1, r1(data[d1][j] * 100 / tot[j]) - 1.7, r1(data[d1][j] * 100 / data["General"][j]), r1(data[d1][j] * 100 / gtot)], f"{data[d1][j]} / {tot[j]} x 100 = {r1(data[d1][j]*100/tot[j])}%."),
     lambda: (f"How many more patients attended the General department than the {d1} department over the six months?", sum(data['General']) - sum(data[d1]), around(sum(data['General']) - sum(data[d1]), [-40, 40, 100, -120, 20]), f"{sum(data['General'])} - {sum(data[d1])} = {sum(data['General'])-sum(data[d1])}."),
     lambda: (f"What was the difference in total attendance between the busiest and the quietest month?", max(tot) - min(tot), around(max(tot) - min(tot), [-15, 15, 30, -35, 50]), f"{max(tot)} - {min(tot)} = {max(tot)-min(tot)}."),
     lambda: (f"By what percentage did the total attendance change from {months[imin]} (lowest) to {months[imax]} (highest)? (to one decimal place)", r1((max(tot) - min(tot)) * 100 / min(tot)), [r1((max(tot) - min(tot)) * 100 / max(tot)), r1((max(tot) - min(tot)) * 100 / min(tot)) + 4, r1((max(tot) - min(tot)) * 100 / min(tot)) - 3.3, max(tot) - min(tot)], f"({max(tot)} - {min(tot)}) / {min(tot)} x 100 = {r1((max(tot)-min(tot))*100/min(tot))}%."),
     lambda: (f"What fraction of the six-month attendance (all departments) is the {d1} department, as a percentage to one decimal place?", r1(sum(data[d1]) * 100 / gtot), [r1(sum(data[d1]) * 100 / gtot) + 3, r1(sum(data[d1]) * 100 / gtot) - 2.5, r1(sum(data['General']) * 100 / gtot), r1(sum(data[d1]) * 100 / sum(data['General']))], f"{sum(data[d1])} / {gtot} x 100 = {r1(sum(data[d1])*100/gtot)}%."),
    ]
    return head, kinds
# ---------- F5 lab values
def f5(v):
    cfg = [("haemoglobin (g/dL)", "a pregnant woman", [8.2, 8.9, 9.6, 10.3, 10.9], 0.7),
           ("random blood glucose (mg/dL)", "a diabetic patient on treatment", [312, 268, 231, 205, 176], 30),
           ("platelet count (x1000 per microlitre)", "a patient with dengue fever", [118, 92, 64, 71, 105], 25),
           ("serum creatinine (mg/dL)", "a patient with kidney injury", [2.8, 2.4, 2.1, 1.7, 1.4], 0.35),
           ("white cell count (x1000 per microlitre)", "a patient with appendicitis", [17.2, 15.1, 12.4, 10.8, 9.3], 1.8)][v]
    name, who, base, jit = cfg
    if isinstance(base[0], float):
        vals = [round(b + rng.choice([-0.1, 0.0, 0.1]), 1) for b in base]
    else:
        vals = [b + rng.randint(-8, 8) for b in base]
    days = ["Day 1", "Day 2", "Day 3", "Day 4", "Day 5"]
    head = f"Serial {name} of {who}\n" + "\n".join(f"{d}: {x}" for d, x in zip(days, vals)) + "\n\n"
    mean = sum(vals) / 5
    fl = lambda x: round(x, 1) if isinstance(vals[0], float) else round(x, 1)
    thr = sorted(vals)[2]
    cnt = sum(1 for x in vals if x > thr)
    ue(vals, max); ue(vals, min); assert len(set(abs(vals[i+1]-vals[i]) for i in range(4)))==4
    imax = vals.index(max(vals)); imin = vals.index(min(vals))
    ch = lambda a, b: round((vals[b] - vals[a]) * 100 / vals[a], 1)
    kinds = [
     lambda: ("What was the mean of the five values?", fl(mean), [fl(mean) + jit / 3, fl(mean) - jit / 2, fl(mean) + jit, fl(mean) - jit], f"Sum {round(sum(vals),2)} / 5 = {fl(mean)}."),
     lambda: ("On which day was the value highest?", days[imax], [d for d in days if d != days[imax]], f"The highest value is {vals[imax]} on {days[imax]}."),
     lambda: ("What was the difference between the highest and lowest values?", round(max(vals) - min(vals), 2), [round(max(vals) - min(vals) + d * jit / 3, 2) for d in (1, -1, 2, 3)], f"{max(vals)} - {min(vals)} = {round(max(vals)-min(vals),2)}."),
     lambda: (f"How many of the five values were above {thr}?", cnt, [x for x in range(0, 6) if x != cnt][:5], f"Values above {thr}: {cnt}."),
     lambda: ("What was the percentage change from Day 1 to Day 5 (to one decimal place; minus sign means a fall)?", ch(0, 4), [ch(0, 4) + 2.3, round((vals[4] - vals[0]) * 100 / vals[4], 1), ch(0, 4) - 3.1, -ch(0, 4) + 1.4], f"({vals[4]} - {vals[0]}) / {vals[0]} x 100 = {ch(0,4)}%."),
     lambda: ("Between which two consecutive days was the biggest change (up or down)?", (lambda k: f"{days[k]} and {days[k+1]}")(max(range(4), key=lambda i: abs(vals[i+1] - vals[i]))), [f"{days[i]} and {days[i+1]}" for i in range(4) if i != max(range(4), key=lambda i: abs(vals[i+1] - vals[i]))], "Compare the four day-to-day differences."),
     lambda: ("Which statement about the overall trend from Day 1 to Day 5 is correct?", "Rose" if vals[4] > vals[0] else "Fell", ["Rose" if vals[4] <= vals[0] else "Fell", "Stayed exactly the same", "Cannot be told from the data"], f"Day 1 = {vals[0]}, Day 5 = {vals[4]}."),
     lambda: (f"What was the mean of the values on Day 3, Day 4 and Day 5?", fl(sum(vals[2:]) / 3), [fl(sum(vals[2:]) / 3) + jit / 2, fl(sum(vals[:3]) / 3), fl(sum(vals[2:]) / 3) - jit / 3, fl(mean)], f"({vals[2]} + {vals[3]} + {vals[4]}) / 3 = {fl(sum(vals[2:])/3)}."),
    ]
    return head, kinds
# ---------- F6 outbreak
def f6(v):
    dis = ["diarrhoeal disease", "influenza-like illness", "dengue fever", "scabies", "hepatitis A"][v]
    cases = [rng.randint(3, 12)]
    for _ in range(5): cases.append(max(1, cases[-1] + rng.randint(-4, 9)))
    while len(set(cases)) < 6: cases = [rng.randint(2, 40) for _ in range(6)]
    pop = rng.choice([800, 1200, 2000, 2500, 4000, 5000])
    wk = [f"Week {i}" for i in range(1, 7)]
    head = f"Illustrative weekly cases of {dis} in a village of {pop} people\n" + "\n".join(f"{w}: {c}" for w, c in zip(wk, cases)) + "\n\n"
    ue(cases, max); tot = sum(cases); ar = r1(tot * 100 / pop)
    k = rng.randrange(1, 6)
    kinds = [
     lambda: ("How many cases were reported in total in the six weeks?", tot, around(tot, [-4, 4, 7, -9, 12]), f"Sum = {tot}."),
     lambda: ("What was the attack rate (total cases / population) as a percentage, to one decimal place?", ar, [r1(tot * 100 / pop) * 10, r1(ar + 1.1), r1(ar - 0.6), r1(max(cases) * 100 / pop)], f"{tot} / {pop} x 100 = {ar}%."),
     lambda: ("In which week did the number of cases peak?", wk[cases.index(max(cases))], [w for w in wk if w != wk[cases.index(max(cases))]], f"Maximum {max(cases)} in {wk[cases.index(max(cases))]}."),
     lambda: ("What was the mean number of cases per week?", r1(tot / 6), [r1(tot / 6) + 1.7, r1(tot / 6) - 2, r1(tot / 5), r1(tot / 7)], f"{tot} / 6 = {r1(tot/6)}."),
     lambda: (f"By what percentage did the cases change from {wk[k-1]} to {wk[k]}? (to one decimal place; minus means a fall)", r1((cases[k] - cases[k-1]) * 100 / cases[k-1]), [r1((cases[k] - cases[k-1]) * 100 / cases[k]), r1((cases[k] - cases[k-1]) * 100 / cases[k-1]) + 5, r1((cases[k] - cases[k-1]) * 100 / cases[k-1]) - 4.2, cases[k] - cases[k-1]], f"({cases[k]} - {cases[k-1]}) / {cases[k-1]} x 100."),
     lambda: ("How many cumulative cases had been reported by the end of Week 4?", sum(cases[:4]), around(sum(cases[:4]), [-3, 3, 6, -5, 9]), f"Sum of Weeks 1-4 = {sum(cases[:4])}."),
     lambda: ("What is the incidence per 1,000 population over the six weeks (to one decimal place)?", r1(tot * 1000 / pop), [r1(tot * 100 / pop), r1(tot * 1000 / pop) + 3, r1(tot * 1000 / pop) - 2, r1(tot / pop)], f"{tot} / {pop} x 1000 = {r1(tot*1000/pop)}."),
     lambda: ("What fraction of all the cases occurred in the last three weeks, as a percentage to one decimal place?", r1(sum(cases[3:]) * 100 / tot), [r1(sum(cases[:3]) * 100 / tot), r1(sum(cases[3:]) * 100 / tot) + 4, r1(sum(cases[3:]) * 100 / tot) - 3, 50.0], f"{sum(cases[3:])} / {tot} x 100 = {r1(sum(cases[3:])*100/tot)}%."),
    ]
    return head, kinds
# ---------- F7 pie / percentages
def f7(v):
    ctx = [("causes of admission in a medical ward", ["Pneumonia", "Gastroenteritis", "Hypertension", "Diabetes", "Others"]),
           ("reasons for visiting the antenatal clinic", ["Routine check-up", "Anaemia", "Raised BP", "Bleeding", "Others"]),
           ("types of injuries seen in the emergency room", ["Falls", "Road accidents", "Burns", "Cuts", "Others"]),
           ("causes of referral from health centres", ["Obstetric", "Surgical", "Medical", "Paediatric", "Others"]),
           ("sources of income of a hospital fund", ["Government", "Donor", "Services", "Donations", "Others"])][v]
    title, cats = ctx
    while True:
        p = [rng.randint(2, 8) * 5 for _ in range(4)]
        if sum(p) < 100 and len(set(p)) == 4 and 100 - sum(p) >= 5 and (100 - sum(p)) not in p: break
    p.append(100 - sum(p))
    N = rng.choice([400, 600, 800, 1000, 1200])
    head = f"Pie chart: {title}, total {N} (percentages)\n" + ", ".join(f"{c} {x}%" for c, x in zip(cats, p)) + "\n\n"
    a, b = 0, 2
    ue(p, max); ue(p, min); imax = p.index(max(p)); imin = p.index(min(p))
    kinds = [
     lambda: (f"How many were in the category '{cats[a]}'?", N * p[a] // 100, around(N * p[a] // 100, [N // 100, -N // 50, 2 * N // 100, -N // 25]), f"{p[a]}% of {N} = {N*p[a]//100}."),
     lambda: (f"How many more were in '{cats[imax]}' than in '{cats[imin]}'?", N * (p[imax] - p[imin]) // 100, around(N * (p[imax] - p[imin]) // 100, [N // 100, -N // 50, 2 * N // 100, -N // 25]), f"({p[imax]} - {p[imin]})% of {N}."),
     lambda: (f"What percentage is '{cats[a]}' and '{cats[b]}' combined?", p[a] + p[b], around(p[a] + p[b], [-5, 5, 10, -10]), f"{p[a]} + {p[b]} = {p[a]+p[b]}%."),
     lambda: (f"If '{cats[1]}' had {N*p[1]//100} cases, what was the total?", N, [N + 100, N - 100, N * 2, N // 2], f"{N*p[1]//100} / {p[1]}% = {N}."),
     lambda: (f"The angle of the sector for '{cats[2]}' on the pie chart is (degrees)", p[2] * 360 // 100, [p[2] * 3, p[2] * 360 // 100 + 18, p[2] * 360 // 100 - 18, p[2] * 4], f"{p[2]}% of 360 = {p[2]*360//100} degrees."),
     lambda: ("Which category is the largest?", cats[imax], [c for c in cats if c != cats[imax]], f"{cats[imax]} has {p[imax]}%."),
     lambda: (f"What is the ratio of '{cats[a]}' to '{cats[3]}' in simplest form?", f"{p[a]//__import__('math').gcd(p[a],p[3])}:{p[3]//__import__('math').gcd(p[a],p[3])}", [f"{p[3]//__import__('math').gcd(p[a],p[3])}:{p[a]//__import__('math').gcd(p[a],p[3])}", f"{p[a]+5}:{p[3]}", f"{p[a]}:{p[3]+5}", f"{p[a]+10}:{p[3]+5}"], f"{p[a]} : {p[3]} reduced."),
     lambda: (f"If the total increases to {N + 200} and the share of '{cats[b]}' stays the same, how many will be in '{cats[b]}'?", (N + 200) * p[b] // 100, around((N + 200) * p[b] // 100, [-8, 8, 20, -15]), f"{p[b]}% of {N+200} = {(N+200)*p[b]//100}."),
    ]
    return head, kinds
# ---------- F8 staff table
def f8(v):
    units = ["Medical ward", "Surgical ward", "Emergency", "Maternity", "ICU"][:4]
    shifts = ["Morning", "Evening", "Night"]
    nurses = {u: [rng.randint(3, 9) for _ in shifts] for u in units}
    pats = {u: rng.randint(18, 42) for u in units}
    hosp = ["Hospital P", "Hospital Q", "Hospital R", "Hospital S", "Hospital T"][v]
    head = f"{hosp}: nurses on duty per shift (illustrative)\nUnit: Morning / Evening / Night; patients admitted\n" + "\n".join(f"{u}: " + " / ".join(str(x) for x in nurses[u]) + f"; patients {pats[u]}" for u in units) + "\n\n"
    u0 = units[v % 4]; u1 = units[(v + 1) % 4]
    stot = [sum(nurses[u][i] for u in units) for i in range(3)]
    allt = sum(stot); ue(stot, min); ue([pats[u] / nurses[u][2] for u in units], max)
    import math
    kinds = [
     lambda: ("How many nurses are on duty in the Morning shift in total?", stot[0], around(stot[0], [-2, 2, 4, -3, 6]), f"Add the Morning column: {stot[0]}."),
     lambda: (f"What is the nurse-to-patient ratio in the Morning shift of the {u0} (nurses : patients, simplest form)?", f"{nurses[u0][0]//math.gcd(nurses[u0][0],pats[u0])}:{pats[u0]//math.gcd(nurses[u0][0],pats[u0])}", [f"{pats[u0]//math.gcd(nurses[u0][0],pats[u0])}:{nurses[u0][0]//math.gcd(nurses[u0][0],pats[u0])}", f"{nurses[u0][0]+1}:{pats[u0]}", f"{nurses[u0][0]}:{pats[u0]+3}", f"{nurses[u0][0]+2}:{pats[u0]-2}"], f"{nurses[u0][0]} : {pats[u0]} reduced to lowest terms."),
     lambda: ("Which shift has the fewest nurses in total?", shifts[stot.index(min(stot))], [s for s in shifts if s != shifts[stot.index(min(stot))]] + ["All three shifts have the same total"], f"Shift totals are {stot}."),
     lambda: (f"What percentage of all nurse-shifts in the table fall in the Night shift? (to one decimal place)", r1(stot[2] * 100 / allt), [r1(stot[2] * 100 / allt) + 3, r1(stot[2] * 100 / allt) - 2, r1(stot[0] * 100 / allt), 33.3], f"{stot[2]} / {allt} x 100 = {r1(stot[2]*100/allt)}%."),
     lambda: (f"What is the average number of nurses per shift in the {u1}? (to one decimal place)", r1(sum(nurses[u1]) / 3), [r1(sum(nurses[u1]) / 3) + 0.7, r1(sum(nurses[u1]) / 3) - 0.6, r1(sum(nurses[u1]) / 4), sum(nurses[u1])], f"{sum(nurses[u1])} / 3 = {r1(sum(nurses[u1])/3)}."),
     lambda: ("Which unit has the largest number of patients per Night-shift nurse?", max(units, key=lambda u: (pats[u] / nurses[u][2], u)), [u for u in units if u != max(units, key=lambda u: (pats[u] / nurses[u][2], u))], "Compute patients / Night nurses for each unit: " + ", ".join(f"{u} {pats[u]/nurses[u][2]:.2f}" for u in units) + "."),
     lambda: (f"How many more nurses work in the Morning than in the Night shift in the whole hospital?", stot[0] - stot[2], [stot[2] - stot[0], abs(stot[0] - stot[2]) + 3, abs(stot[0] - stot[2]) + 5, abs(stot[0] - stot[1])], f"{stot[0]} - {stot[2]} = {stot[0]-stot[2]}."),
     lambda: ("How many patients are there in the four units together?", sum(pats.values()), around(sum(pats.values()), [-5, 5, 8, -10, 12]), "Add the patient figures: " + str(sum(pats.values())) + "."),
    ]
    return head, kinds
# ---------- F9 stock
def f9(v):
    items = ["ORS packets", "Paracetamol tablets (strips)", "Disposable gloves (boxes)", "Syringes (boxes)", "Iron-folic acid (bottles)"]
    st = {}
    for it in items[:4]:
        op = rng.randint(20, 60) * 10; rc = rng.randint(5, 30) * 10; iss = rng.randint(15, 70) * 10
        st[it] = (op, rc, iss)
    names = list(st)
    place = ["District store", "Health centre store", "Ward store", "Hospital pharmacy", "Outreach clinic kit"][v]
    head = f"{place}: stock for one month (illustrative)\nItem: opening / received / issued\n" + "\n".join(f"{it}: {a} / {b} / {c}" for it, (a, b, c) in st.items()) + "\n\n"
    A = names[v % 4]; B2 = names[(v + 2) % 4]
    cl = lambda it: st[it][0] + st[it][1] - st[it][2]
    ue([st[n][2] for n in names], max); ue([st[n][0]+st[n][1]-st[n][2] for n in names], min); assert all(st[n][0]+st[n][1]-st[n][2] > 0 for n in names); maxiss = max(names, key=lambda n: st[n][2])
    kinds = [
     lambda: (f"What is the closing stock of {A}?", cl(A), around(cl(A), [-20, 20, 50, -40, 80]), f"{st[A][0]} + {st[A][1]} - {st[A][2]} = {cl(A)}."),
     lambda: ("Which item had the largest quantity issued?", maxiss, [n for n in names if n != maxiss], f"Issued: " + ", ".join(f"{n} {st[n][2]}" for n in names) + "."),
     lambda: (f"What percentage of the available stock (opening + received) of {B2} was issued? (to one decimal place)", r1(st[B2][2] * 100 / (st[B2][0] + st[B2][1])), [r1(st[B2][2] * 100 / st[B2][0]), r1(st[B2][2] * 100 / (st[B2][0] + st[B2][1])) + 5, r1(st[B2][2] * 100 / (st[B2][0] + st[B2][1])) - 4, r1(st[B2][1] * 100 / (st[B2][0] + st[B2][1]))], f"{st[B2][2]} / {st[B2][0]+st[B2][1]} x 100."),
     lambda: ("How many items in total (all four items) were received during the month?", sum(s[1] for s in st.values()), around(sum(s[1] for s in st.values()), [-30, 30, 50, -60, 100]), "Add the 'received' column."),
     lambda: (f"At the same monthly issue rate, for how many full months can the closing stock of {A} last?", cl(A) // st[A][2], [x for x in range(0, 6) if x != cl(A) // st[A][2]][:5], f"{cl(A)} / {st[A][2]} = {cl(A)/st[A][2]:.2f}, so {cl(A)//st[A][2]} full month(s)."),
     lambda: (f"What is the ratio of quantity received to quantity issued for {B2} (simplest form)?", f"{st[B2][1]//__import__('math').gcd(st[B2][1],st[B2][2])}:{st[B2][2]//__import__('math').gcd(st[B2][1],st[B2][2])}", [f"{st[B2][2]//__import__('math').gcd(st[B2][1],st[B2][2])}:{st[B2][1]//__import__('math').gcd(st[B2][1],st[B2][2])}", f"{st[B2][1]//10+1}:{st[B2][2]//10}", f"{st[B2][1]//10}:{st[B2][2]//10+2}", f"{st[B2][1]//10+3}:{st[B2][2]//10-1}"], f"{st[B2][1]} : {st[B2][2]} divided by the common factor."),
     lambda: ("Which item's closing stock is the LOWEST?", min(names, key=cl), [n for n in names if n != min(names, key=cl)], "Closing stocks: " + ", ".join(f"{n} {cl(n)}" for n in names) + "."),
     lambda: ("What is the mean quantity issued per item (over the four items)?", sum(s[2] for s in st.values()) / 4, [sum(s[2] for s in st.values()) / 4 + d for d in (10, -15, 25, -30)], "Total issued / 4."),
    ]
    return head, kinds

fams = [f1, f2, f3, f4, f5, f6, f7, f8, f9]
import sys
for fi, fam in enumerate(fams):
    for v in range(5):
        for attempt in range(200):
            try:
                head, kinds = fam(v)
                tmp = []
                for i in range(5):
                    k = kinds[(v * 2 + i) % len(kinds)]
                    st, cor, wr, ex = k()
                    tmp.append(mk(rng, head + st, cor, wr, ex))
                break
            except AssertionError:
                continue
        else:
            raise SystemExit("fail %s %s" % (fi, v))
        C.extend(tmp)
print(len(C), file=sys.stderr)
