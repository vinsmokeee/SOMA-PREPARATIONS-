from common import *
import datetime
LR = "Logical reasoning"
out = []
n = [0]
def add(stem, correct, wrongs, exp):
    n[0] += 1
    out.append(mk(f"NA{n[0]}", LR, stem, correct, wrongs, exp))

# ---- number series (16)
def ser(terms, nxt, rule, wrongs):
    add("Find the next number in the series: " + ", ".join(map(str, terms)) + ", ?", nxt, wrongs, rule)
ser([5,9,13,17,21], 25, "Each term is 4 more than the one before.", [24,26,27,29])
ser([2,6,18,54,162], 486, "Each term is 3 times the one before.", [324,468,648,486-10])
ser([5,10,17,26,37], 50, "Differences 5, 7, 9, 11 rise by 2 (the terms are n squared + 1 starting at 2 squared + 1 = 5): next difference 13.", [49,51,48,52])
ser([1,2,4,7,11,16], 22, "Differences 1, 2, 3, 4, 5 grow by 1; next difference is 6.", [21,23,24,20])
ser([3,5,8,13,21,34], 55, "Each term is the sum of the two terms before it.", [54,56,53,52])
ser([2,3,5,7,11,13], 17, "These are the prime numbers in order.", [15,19,18,16])
ser([1,8,27,64,125], 216, "Cubes of 1, 2, 3, 4, 5; next is 6 cubed.", [196,206,236,225])
ser([2,5,11,23,47], 95, "Each term is double the previous term plus 1.", [94,93,96,92])
ser([100,93,86,79,72], 65, "Each term is 7 less than the one before.", [64,66,63,58])
ser([4,9,16,25,36], 49, "Squares of 2, 3, 4, 5, 6; next is 7 squared.", [48,64,42,56])
ser([5,15,45,135], 405, "Each term is 3 times the one before.", [270,365,415,450])
ser([1,3,6,10,15], 21, "Triangular numbers: add 2, 3, 4, 5, then 6.", [20,22,25,18])
add("What number should replace the question mark? 6, 12, 11, 22, 21, 42, 41, ?", 82, [80,81,84,83], "Terms alternate: double (6 to 12, 11 to 22, 21 to 42, 41 to 82) and subtract 1 (12 to 11, 22 to 21, 42 to 41).")
add("Find the missing number: 7, 14, 28, ?, 112, 224", 56, [42,48,64,84], "Each term doubles, so the missing term is 28 x 2 = 56.")
add("In the series 10, 12, 9, 13, 8, 14, ? the terms follow two interleaved patterns. Find the next number.", 7, [6,8,15,16], "Odd positions fall by 1 (10, 9, 8, 7); even positions rise by 1 (12, 13, 14).")
add("Find the next number: 80, 40, 20, 10, 5, ?", 2.5, [0,1,2,3], "Each term is half the one before.")
# ---- letter series (8)
def alpha(c): return chr(64+c)
def lser(start, diffs, text):
    pos = [start]
    for d in diffs: pos.append(pos[-1]+d)
    return pos
pos = lser(2,[2,3,4],0)  # B D G K
add("Find the next letter: B, D, G, K, ?", "P", ["O","Q","N","R"], "Gaps between letters are 2, 3, 4, so the next gap is 5: K (11) + 5 = P (16).")
add("Find the next group: AZ, BY, CX, DW, ?", "EV", ["FV","EU","DV","EW"], "The first letter moves forward and the second moves backward by one each step.")
add("Find the next group: ACE, BDF, CEG, DFH, ?", "EGI", ["EFI","FGI","EGH","DGI"], "Every letter in a group moves one place forward each time.")
add("Find the next letter: Z, X, V, T, R, ?", "P", ["Q","O","N","S"], "Letters go back two places each time.")
add("Find the next letter: A, C, F, J, O, ?", "U", ["T","V","S","W"], "Gaps 2, 3, 4, 5, then 6: O (15) + 6 = U (21).")
add("Find the next group: AB, DE, GH, JK, ?", "MN", ["LM","NO","MO","KL"], "Each pair starts three letters after the previous pair starts.")
add("Find the next group: ZA, YB, XC, WD, ?", "VE", ["UE","VF","VD","WE"], "The first letter goes back one place and the second goes forward one place each time.")
add("Find the next group: CAT, DBU, ECV, FDW, ?", "GEX", ["GFX","HEX","GEY","FEX"], "Every letter of the word moves one place forward at each step.")
# ---- coding-decoding (12)
def shift(w, k): return "".join(chr((ord(c)-65+k)%26+65) for c in w)
def rev(w): return "".join(chr(90-(ord(c)-65)) for c in w)
def pairsum(w): return sum(ord(c)-64 for c in w)
for w,k,dec in [("SCHOOL",2,False),("TEACHER",1,False),("BHUTAN",3,False),("MARKS",2,False),("PAPER",4,False),("LEARN",1,False)]:
    c = shift(w,k)
    add(f"In a certain code, every letter is replaced by the letter {k} place{'s' if k>1 else ''} after it in the alphabet. How is {w} written in that code?", c,
        [shift(w,k+1), shift(w,k-1), shift(w[::-1],k), shift(w,k+2)], f"Move each letter {k} place(s) forward: {w} becomes {c}.")
for w in ["BAG","TEN"]:
    add(f"In a code language, A is written as Z, B as Y, C as X and so on (the alphabet is reversed). How is {w} written in this code?", rev(w),
        [shift(w,1), shift(w,-1), rev(w)[::-1], w[::-1]], f"Each letter is replaced by its mirror letter: {w} becomes {rev(w)}.")
add("If A = 1, B = 2, C = 3 and so on up to Z = 26, what is the value of the word BAG (sum of its letter values)?", 10, [9,11,12,8], "B + A + G = 2 + 1 + 7 = 10.")
add("If A = 1, B = 2, C = 3 and so on, what is the sum of the letter values of the word LEARN?", pairsum("LEARN"), [pairsum("LEARN")+2, pairsum("LEARN")-3, pairsum("LEARN")+5, pairsum("LEARN")-1], "L 12 + E 5 + A 1 + R 18 + N 14 = 50.")
add("In a code, 'MARK' is written as 'NBSL'. In the same code, how is 'GRADE' written?", shift("GRADE",1), [shift("GRADE",2), shift("GRADE",-1), "HSBED", "HSBEF"], "Each letter moves one place forward, so GRADE becomes HSBEF.")
add("In a certain code 'tea is hot' is written as 'ka lo mi', 'hot milk' as 'mi pu' and 'milk is good' as 'pu ka ra'. Which word stands for 'is'?", "ka", ["lo","mi","pu","ra"], "'is' is common to the first and third statements; 'ka' is the only code word common to both.")
# ---- direction sense (10)
H = [(0,1,"north"),(1,0,"east"),(0,-1,"south"),(-1,0,"west")]
def walk(h, legs):
    x=y=0
    for t,d in legs:
        if t=="R": h=(h+1)%4
        elif t=="L": h=(h-1)%4
        x+=H[h][0]*d; y+=H[h][1]*d
    return x,y,h
def turnword(t): return {"R":"turned right","L":"turned left"}[t]
dist_cases = [(0,[("F",8),("R",6)],"north"),(1,[("F",12),("L",5)],"east"),(2,[("F",9),("R",12)],"south"),(3,[("F",15),("L",8)],"west"),(0,[("F",20),("L",15)],"north"),
              (1,[("F",24),("R",7)],"east")]
for i,(h,legs,hn) in enumerate(dist_cases):
    x,y,_=walk(h,legs); d=math.hypot(x,y); assert abs(d-round(d))<1e-9
    names=["Pema","Dorji","Tshering","Sonam","Karma","Dechen"][i]
    a,b = legs[0][1], legs[1][1]
    add(f"{names} walks {a} m {hn}, then {turnword(legs[1][0])} and walks {b} m. How far is {names} from the starting point (in a straight line)?", int(round(d)),
        [a+b, abs(a-b), int(round(d))+2, int(round(d))-1], f"The two legs are at right angles, so distance = square root of {a} squared + {b} squared = {int(round(d))} m.")
dir_cases = [(0,10,"R",6,"R",10),(1,12,"L",5,"L",12),(2,8,"R",9,"R",8),(3,14,"L",7,"L",14)]
for i,(h,a,t,b,t2,c) in enumerate(dir_cases):
    x,y,hh=walk(h,[("F",a),(t,b),(t2,c)])
    wx,wy=x,y
    # final point from start
    if x==0 and y==0: raise
    dirn = "north" if y>0 else "south" if y<0 else ("east" if x>0 else "west")
    # x==0 or y==0 guaranteed? a vs c equal => along-axis cancels
    assert x==0 or y==0
    nm=["Lhamo","Ugyen","Yeshey","Ngawang"][i]
    wr=[w for w in ["north","south","east","west"] if w!=dirn]
    add(f"{nm} starts walking {H[h][2]} for {a} m, {turnword(t)} and walks {b} m, then {turnword(t2)} again and walks {c} m. In which direction is {nm} now from the starting point?", dirn, wr, f"Equal first and last legs cancel along the original line, leaving {b} m directly {dirn} of the start.")
add("A teacher faces east and turns 90 degrees clockwise, then 180 degrees anticlockwise. Which direction is the teacher facing now?", "East", ["North","South","West"], "East, turn clockwise 90 degrees to south, then 180 degrees anticlockwise to north... recheck")
out[-1] = mk(out[-1]["key"], LR, "A teacher faces east and turns 90 degrees clockwise, then turns 180 degrees anticlockwise. Which direction is the teacher facing now?", "North", ["East","South","West"], "Clockwise from east gives south; 180 degrees turns it to north.")
add("In the morning, Sonam stands facing the sun. In which direction is his shadow?", "West", ["East","North","South"], "In the morning the sun is in the east, so Sonam faces east and the shadow falls behind him, to the west.")
# ---- ranking (8)
for i,(p,q) in enumerate([(7,23),(12,19),(5,30),(9,16)]):
    add(f"In a class, Choki ranks {p}th from the top and {q}th from the bottom. How many students are in the class?", p+q-1, [p+q, p+q-2, p+q+1, p*2], f"Total = top rank + bottom rank - 1 = {p} + {q} - 1 = {p+q-1}.")
add("In a row of 40 students, Tashi is 15th from the left end. What is his position from the right end?", 26, [25,24,27,15], "Position from right = 40 - 15 + 1 = 26.")
add("In a row, Nima is 12th from the left and Kezang is 9th from the right. They exchange places and Nima is now 18th from the left. How many students are in the row?", 26, [25,27,30,28], "Nima now stands in Kezang's old place, which is 18th from the left and 9th from the right: total = 18 + 9 - 1 = 26.")
add("Among five friends, Wangmo is taller than Yangki but shorter than Zam. Zam is shorter than Rinzin, and Yangki is taller than Sherab. Who is the tallest?", "Rinzin", ["Zam","Wangmo","Yangki"], "Order: Rinzin > Zam > Wangmo > Yangki > Sherab.")
add("Five students scored different marks. Dawa scored more than Eden but less than Karma. Lobzang scored less than Eden. Pema scored more than Karma. Who scored the second lowest?", "Eden", ["Dawa","Lobzang","Karma"], "Order high to low: Pema, Karma, Dawa, Eden, Lobzang. Eden is second lowest.")
# ---- calendar, clock, age (10)
for d0,m0,days in [(5,1,46),(10,3,30),(15,6,100),(1,9,75)]:
    base=datetime.date(2026,m0,d0); new=base+datetime.timedelta(days=days)
    names=["Monday","Tuesday","Wednesday","Thursday","Friday","Saturday","Sunday"]
    c=names[new.weekday()]
    add(f"If {base.strftime('%d %B %Y').lstrip('0')} is a {names[base.weekday()]}, what day of the week will it be after {days} days?", c,
        [names[(new.weekday()+k)%7] for k in (1,2,3,5)], f"{days} days = {days//7} weeks and {days%7} extra day(s), so move {days%7} day(s) forward from {names[base.weekday()]}: {c}.")
for h,mi in [(3,0),(6,30),(9,0),(4,0),(10,10)]:
    ang=abs(30*h-5.5*mi); ang=min(ang,360-ang)
    ans = f(ang)+" degrees"
    add(f"What is the smaller angle between the hour hand and the minute hand of a clock at {h}:{mi:02d}?", ans, [f(ang+15)+" degrees", f(abs(ang-30))+" degrees", f(ang+30)+" degrees", f(360-ang)+" degrees" if ang!=180 else "120 degrees"], f"Angle = |30 x {h} - 5.5 x {mi}| = {f(30*h-5.5*mi if 30*h>=5.5*mi else 5.5*mi-30*h)} degrees; the smaller angle is {f(ang)} degrees.")
add("The sum of the present ages of a mother and her daughter is 48 years. Six years ago the mother was five times as old as the daughter. What is the mother's present age?", "36 years", ["30 years","40 years","42 years"], "Let daughter be d now: (48 - d - 6) = 5(d - 6), so 42 - d = 5d - 30, d = 12; mother 36.")
add("The ratio of the ages of a father and son is 7:2. After 10 years it will be 2:1. What is the son's present age?", "20 years", ["14 years","10 years","25 years"], "7k + 10 = 2(2k + 10): 7k + 10 = 4k + 20, k = 10/3... recheck")
out.pop()
add("The present ages of Phuntsho and his sister are in the ratio 5:3. Four years from now the ratio will be 3:2. What is Phuntsho's present age?", "20 years", ["15 years","25 years","30 years"], "(5k + 4)/(3k + 4) = 3/2 gives 10k + 8 = 9k + 12, k = 4, so Phuntsho is 5 x 4 = 20.")
import json
if __name__=="__main__": print(len(out))
