# 19 MAP / pulse pressure (6)
for sb, db in [(120, 80), (150, 90), (90, 60), (140, 100), (110, 70), (180, 110)]:
    mapv = (sb + 2*db)/3
    add(f"A patient's blood pressure is {sb}/{db} mmHg. The mean arterial pressure, calculated as (systolic + 2 x diastolic) / 3, is",
        f"{f(mapv,0)} mmHg", [f"{f((sb+db)/2,0)} mmHg" if f((sb+db)/2,0) != f(mapv,0) else f(mapv+8,0)+" mmHg", f"{sb-db} mmHg", f"{f(mapv+10,0)} mmHg", f"{f(mapv-12,0)} mmHg"], f"({sb} + 2 x {db}) / 3 = {mapv:.1f}, about {f(mapv,0)} mmHg.")
for sb, db in [(130, 70), (160, 90), (110, 80)]:
    add(f"The blood pressure is {sb}/{db} mmHg. The pulse pressure is", f"{sb-db} mmHg", [f"{sb+db} mmHg", f"{(sb+db)//2} mmHg", f"{sb-db+10} mmHg"], f"{sb} - {db} = {sb-db} mmHg.")

# 20 clock-based schedule (5)
for stem, r, w, e in [
    ("A drug is ordered every 8 hours and the first dose is at 06:00. The doses are given at", "06:00, 14:00, 22:00", ["06:00, 12:00, 18:00", "06:00, 13:00, 20:00", "06:00, 16:00, 02:00"], "06:00 + 8 h = 14:00; + 8 h = 22:00."),
    ("An antibiotic is ordered 6-hourly with the first dose at 10:00. The third dose is due at", "22:00", ["16:00", "04:00", "20:00"], "10:00, 16:00, 22:00: the third dose is at 22:00."),
    ("A drug is ordered thrice daily at equal intervals during a 24-hour day. The interval is", "8 hours", ["6 hours", "12 hours", "4 hours"], "24 / 3 = 8 hours."),
    ("A patient on 4-hourly medication last had a dose at 21:30. The next dose is due at", "01:30", ["00:30", "02:30", "03:30"], "21:30 + 4 h = 25:30 = 01:30."),
    ("A drug is ordered twice daily (BD) at 12-hourly intervals; the first dose is given at 07:00. The second dose is at", "19:00", ["17:00", "13:00", "21:00"], "07:00 + 12 h = 19:00.")]:
    add(stem, r, w, e)

# 21 ORS / feed volume (4)
for stem, r, w, e in [
    ("A child of 10 kg has some dehydration and needs ORS 75 ml/kg over 4 hours. The volume of ORS is", "750 ml", ["75 ml", "1,500 ml", "375 ml"], "75 ml x 10 kg = 750 ml."),
    ("A baby of 4 kg is to receive 150 ml/kg/day of milk in 8 equal feeds. The volume per feed is", "75 ml", ["50 ml", "100 ml", "150 ml"], "150 x 4 = 600 ml/day; 600 / 8 = 75 ml per feed."),
    ("A 2.5 kg neonate is to get 120 ml/kg/day in 8 feeds. How many ml per feed?", "37.5 ml", ["30 ml", "45 ml", "75 ml"], "120 x 2.5 = 300 ml; 300 / 8 = 37.5 ml."),
    ("A child with diarrhoea is to receive 100 ml of ORS after each loose stool. After 6 loose stools, the total ORS given is", "600 ml", ["100 ml", "60 ml", "1,200 ml"], "6 x 100 ml = 600 ml.")]:
    add(stem, r, w, e)

# 22 insulin / mEq / misc (7)
for stem, r, w, e in [
    ("Insulin 40 units/ml is available. The order is 12 units. How many ml will the nurse draw up?", "0.3 ml", ["0.12 ml", "3 ml", "1.2 ml"], "12 / 40 = 0.3 ml."),
    ("A sliding scale gives 2 units of insulin for every 50 mg/dL of blood glucose above 150 mg/dL. The blood glucose is 300 mg/dL. The dose is", "6 units", ["3 units", "12 units", "4 units"], "(300 - 150) / 50 = 3 steps x 2 units = 6 units."),
    ("A patient needs 20 mEq of potassium chloride. The solution has 2 mEq in each ml. How many ml are needed?", "10 ml", ["20 ml", "40 ml", "2 ml"], "20 / 2 = 10 ml."),
    ("A patient on insulin 0.5 units per kg per day weighs 64 kg. The total daily dose is", "32 units", ["64 units", "16 units", "128 units"], "0.5 x 64 = 32 units."),
    ("The vial of an antibiotic is 1 g powder reconstituted to 5 ml. The dose is 600 mg. The volume to be given is", "3 ml", ["6 ml", "5 ml", "2 ml"], "1000 mg in 5 ml = 200 mg/ml; 600 / 200 = 3 ml."),
    ("Magnesium sulphate 50% contains 500 mg per ml. A dose of 4 g is needed. The volume in ml is", "8 ml", ["4 ml", "2 ml", "20 ml"], "4 g = 4000 mg; 4000 / 500 = 8 ml."),
    ("Oxytocin 10 units is added to 500 ml of fluid. The flow is 100 ml/h. How many units per hour does the woman receive?", "2 units/h", ["10 units/h", "1 unit/h", "5 units/h"], "10 units / 500 ml = 0.02 units/ml; x 100 ml/h = 2 units/h.")]:
    add(stem, r, w, e)

# 23 ratios, percent change, mean (8)
for stem, r, w, e in [
    ("A ward has 3 nurses for every 12 patients. How many nurses are needed for 40 patients at the same ratio?", "10 nurses", ["12 nurses", "8 nurses", "13 nurses"], "3:12 = 1:4; 40 / 4 = 10."),
    ("The pulse rate of a patient measured on 5 occasions was 72, 80, 76, 88 and 84 per minute. The mean pulse rate is", "80 per minute", ["76 per minute", "84 per minute", "82 per minute"], "(72 + 80 + 76 + 88 + 84) / 5 = 400 / 5 = 80."),
    ("The weekly number of dengue cases rose from 40 to 50. The percentage increase is", "25%", ["20%", "10%", "50%"], "(50 - 40) / 40 x 100 = 25%."),
    ("A stock of 200 vials fell to 150 vials. The percentage decrease is", "25%", ["50%", "33%", "20%"], "(200 - 150) / 200 x 100 = 25%."),
    ("A child's weight increased from 8 kg to 9.2 kg in two months. The average gain per month is", "600 g", ["1.2 kg", "300 g", "900 g"], "1.2 kg / 2 = 0.6 kg = 600 g per month."),
    ("The respiratory rate of a child was counted for 30 seconds as 18. The rate per minute is", "36", ["18", "9", "54"], "18 x 2 = 36 per minute."),
    ("A pulse is counted for 15 seconds as 19 beats. The pulse rate per minute is", "76", ["19", "38", "57"], "19 x 4 = 76 per minute."),
    ("A nurse works 8-hour shifts. In a week of 6 working days, with one hour unpaid break each shift not counted as work, the nurse works", "42 hours", ["48 hours", "36 hours", "40 hours"], "(8 - 1) x 6 = 42 hours.")]:
    add(stem, r, w, e)
