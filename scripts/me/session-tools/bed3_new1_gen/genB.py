from common import *
from math import gcd
DI="Basic data interpretation"
out=[]
places=["Paro","Haa","Samtse","Trashigang","Mongar","Punakha","Bumthang","Zhemgang","Lhuentse","Tsirang","Dagana","Wangdue","Pemagatshel","Sarpang","Chukha","Gasa"]
def drv(fn, n, seed0):
    got=0; s=seed0
    while got<n:
        s+=1
        r=random.Random(s)
        try: res=fn(r)
        except AssertionError: continue
        stem,c,w,e=res
        try: m=mk("NB?",DI,"Illustrative data. "+stem,c,w,e)
        except AssertionError: continue
        out.append(m); got+=1
def tab(h,rows): return "\n".join([" | ".join(h)]+[" | ".join(str(x) for x in r) for r in rows])
def near(c,steps): return [c+s for s in steps]
def enrol(r):
    y0=r.choice([2018,2019,2020]); v=[r.randrange(300,900,10)]
    for _ in range(4): v.append(v[-1]+r.choice([-60,-30,20,40,50,70,90,110]))
    sch=r.choice(places)+" "+r.choice(["Central School","Middle Secondary School","Higher Secondary School"])
    ys=[y0+k for k in range(5)]
    return ys,v,sch,tab(["Year","Students enrolled"],list(zip(ys,v)))
def e_total(r):
    ys,v,s,t=enrol(r); a=sum(v)
    return f"The table gives yearly enrolment at {s}.\n{t}\nWhat is the total enrolment over the five years?",a,near(a,[50,-100,120,-30]),f"Add the five values: {' + '.join(map(str,v))} = {a}."
def e_avg(r):
    ys,v,s,t=enrol(r); a=sum(v); assert a%5==0; a//=5
    return f"The table gives yearly enrolment at {s}.\n{t}\nWhat is the average yearly enrolment over the five years?",a,near(a,[12,-8,25,-20]),f"Total {sum(v)} divided by 5 = {a}."
def e_great(r):
    ys,v,s,t=enrol(r); d=[v[j+1]-v[j] for j in range(4)]; assert d.count(max(d))==1; j=d.index(max(d))
    return f"The table gives yearly enrolment at {s}.\n{t}\nIn which period was the increase in enrolment greatest?",f"{ys[j]} to {ys[j+1]}",[f"{ys[x]} to {ys[x+1]}" for x in range(4) if x!=j],f"Year-to-year changes are {', '.join(map(str,d))}; the largest, {max(d)}, is from {ys[j]} to {ys[j+1]}."
def e_pct(r):
    ys,v,s,t=enrol(r); a,b=v[0],v[4]; p=(b-a)/a*100; assert abs(p-round(p))<0.06 and round(p)!=0
    k=round(p)
    return f"The table gives yearly enrolment at {s}.\n{t}\nBy what percentage did enrolment change from {ys[0]} to {ys[4]}?",f"{k}%",[f"{k+5}%",f"{k-4}%",f"{-k}%",f"{k+9}%"],f"({b} - {a}) / {a} x 100 = {k}%."
def e_diff(r):
    ys,v,s,t=enrol(r); a,b=v[1],v[3]; d=abs(a-b); assert d>0
    return f"The table gives yearly enrolment at {s}.\n{t}\nWhat is the difference between enrolment in {ys[3]} and in {ys[1]}?",d,near(d,[20,40,60,80]),f"{max(a,b)} - {min(a,b)} = {d}."
def e_range(r):
    ys,v,s,t=enrol(r); d=max(v)-min(v)
    return f"The table gives yearly enrolment at {s}.\n{t}\nWhat is the difference between the highest and the lowest yearly enrolment?",d,near(d,[30,-20,60,90]),f"Highest {max(v)} minus lowest {min(v)} = {d}."
drv(e_total,4,100);drv(e_avg,4,200);drv(e_great,4,300);drv(e_pct,6,400);drv(e_diff,3,500);drv(e_range,2,600)
# boys and girls by class
def bg(r):
    cls=r.sample(["Class VII","Class VIII","Class IX","Class X","Class XI","Class XII"],4)
    rows=[]
    for c in cls:
        g=r.randrange(20,60,2); b=r.randrange(20,60,2); rows.append((c,b,g))
    return rows, tab(["Class","Boys","Girls"],rows), r.choice(places)+" HSS"
def g_pct(r):
    rows,t,s=bg(r); c,b,g=rows[0]; p=g/(b+g)*100; assert abs(p*2-round(p*2))<1e-9
    ans=f(p)+"%"
    return f"The table shows the number of students in four classes of {s}.\n{t}\nWhat percentage of {c} are girls?",ans,[f(p+5)+"%",f(100-p)+"%",f(p-7)+"%",f(p+10)+"%"],f"Girls {g} out of {b+g} students: {g}/{b+g} x 100 = {ans}."
def g_tot(r):
    rows,t,s=bg(r); a=sum(x[1] for x in rows)
    return f"The table shows the number of students in four classes of {s}.\n{t}\nHow many boys are there in all four classes together?",a,near(a,[6,-8,12,-14]),f"Add the boys: {' + '.join(str(x[1]) for x in rows)} = {a}."
def g_ratio(r):
    rows,t,s=bg(r); c,b,g=rows[1]; assert g!=b; d=gcd(b,g); ans=f"{g//d}:{b//d}"; assert d>1
    return f"The table shows the number of students in four classes of {s}.\n{t}\nWhat is the ratio of girls to boys in {c} in its simplest form?",ans,[f"{b//d}:{g//d}",f"{g//d+1}:{b//d}",f"{g//d}:{b//d+1}",f"{g//d+2}:{b//d+1}"],f"{g}:{b} divided by {d} gives {ans}."
def g_hi(r):
    rows,t,s=bg(r); ps=[g/(b+g) for _,b,g in rows]; j=ps.index(max(ps)); assert sorted(ps)[-1]-sorted(ps)[-2]>0.01
    return f"The table shows the number of students in four classes of {s}.\n{t}\nIn which class is the share of girls highest?",rows[j][0],[x[0] for i,x in enumerate(rows) if i!=j],f"Girls' shares: {', '.join(f'{x[0]} {g/(b+g)*100:.1f}%' for x in rows for (_,b,g) in [x])}; the highest is {rows[j][0]}."
drv(g_pct,5,700);drv(g_tot,5,800);drv(g_ratio,4,900);drv(g_hi,4,1000)
# pie chart
def pie(r):
    cats=["Mathematics","English","Science","Dzongkha","Social studies"] if r.random()<.5 else ["Food","Books","Uniform","Transport","Savings"]
    p=r.choice([[10,15,20,25,30],[5,15,20,25,35],[10,10,20,30,30],[12,18,20,24,26],[8,12,20,28,32],[15,15,20,20,30]]); r.shuffle(p)
    return cats,p
def p_cnt(r):
    cats,p=pie(r); T=r.choice([400,500,600,800,1200]); i=r.randrange(5)
    unit="students in a survey of favourite subjects (total)" if cats[0]=="Mathematics" else "Nu of a family's monthly spending (in Nu)"
    if cats[0]!="Mathematics": T=T*10
    a=T*p[i]//100; assert T*p[i]%100==0
    d=", ".join(f"{c} {x}%" for c,x in zip(cats,p))
    what="students" if cats[0]=="Mathematics" else "Nu"
    return f"A pie chart shows how {T} {unit} is shared: {d}. How many {what} does the {cats[i]} share represent?",a,near(a,[T//50,-T//40,T//20,-T//25]),f"{p[i]}% of {T} = {a}."
def p_ang(r):
    cats,p=pie(r); i=r.randrange(5); d=", ".join(f"{c} {x}%" for c,x in zip(cats,p)); a=p[i]*3.6
    return f"A pie chart of a school's time allocation shows: {d}. What is the central angle of the sector for {cats[i]}?",f(a)+" degrees",[f(p[i]*3)+" degrees",f(p[i]*4)+" degrees",f(a+18)+" degrees",f(a-12)+" degrees"],f"{p[i]}% of 360 degrees = {f(a)} degrees."
def p_diff(r):
    cats,p=pie(r); T=r.choice([500,800,1000,2000]); i,j=r.sample(range(5),2); d=", ".join(f"{c} {x}%" for c,x in zip(cats,p)); a=abs(p[i]-p[j])*T//100
    return f"Out of {T} Grade X students, a pie chart shows the choice of elective: {d}. How many more students chose {cats[i]} than {cats[j]}?" if p[i]>p[j] else f"Out of {T} Grade X students, a pie chart shows the choice of elective: {d}. How many more students chose {cats[j]} than {cats[i]}?",a,near(a,[T//50,-T//50,T//25,T//20]),f"Difference of shares {abs(p[i]-p[j])}% of {T} = {a}."
drv(p_cnt,9,1100);drv(p_ang,5,1200);drv(p_diff,5,1300)
# pass results
def pass_(r):
    s=r.sample(places,3); rows=[]
    for x in s:
        ap=r.choice([40,50,60,80,100,120,150,200]); pc=r.choice([50,60,65,70,75,80,85,90,95]); rows.append((x+" HSS",ap,pc))
    return rows,tab(["School","Students appeared","Pass percentage"],rows)
def s_cnt(r):
    rows,t=pass_(); 
def s_cnt(r):
    rows,t=pass_(r); a,b,c=rows[r.randrange(3)]; n=b*c//100; assert b*c%100==0
    return f"The table shows the Class XII results of three schools.\n{t}\nHow many students passed at {a}?",n,near(n,[4,-6,10,-10]),f"{c}% of {b} = {n}."
def s_hi(r):
    rows,t=pass_(r); ps=[x[2] for x in rows]; assert len(set(ps))==3; j=ps.index(max(ps))
    return f"The table shows the Class XII results of three schools.\n{t}\nWhich school has the highest pass percentage?",rows[j][0],[x[0] for i,x in enumerate(rows) if i!=j]+["All have the same"],f"The highest pass percentage is {max(ps)}% at {rows[j][0]}."
def s_all(r):
    rows,t=pass_(r); P=sum(b*c for _,b,c in rows)/100; A=sum(b for _,b,_ in rows); assert P==int(P) and abs(P/A*100*10-round(P/A*1000))<1e-6
    pct=P/A*100
    ans=f(round(pct,1))+"%"
    simple=sum(c for *_,c in rows)/3
    assert abs(simple-pct)>1.0
    return f"The table shows the Class XII results of three schools.\n{t}\nWhat is the overall pass percentage of the three schools together (to one decimal place)?",ans,[f(round(simple,1))+"%",f(round(pct+3,1))+"%",f(round(pct-4,1))+"%",f(round(pct+7,1))+"%"],f"Passed {int(P)} of {A} students: {int(P)}/{A} x 100 = {ans}."
drv(s_cnt,5,1400);drv(s_hi,5,1500);drv(s_all,4,1600)
# attendance by month
months=["January","February","March","April","May","June"]
def att(r):
    v=[r.randrange(80,98) for _ in range(6)]; return v,tab(["Month","Attendance (%)"],list(zip(months,v)))
def a_avg(r):
    v,t=att(r); a=sum(v)/6; assert abs(a*2-round(a*2))<1e-9
    return f"The table shows average daily attendance of a class.\n{t}\nWhat is the average attendance over the six months?",f(a)+"%",[f(a+1.5)+"%",f(a-2)+"%",f(a+3)+"%",f(a-1)+"%"],f"Sum {sum(v)} / 6 = {f(a)}%."
def a_drop(r):
    v,t=att(r); d=[v[j]-v[j+1] for j in range(5)]; assert d.count(max(d))==1 and max(d)>0; j=d.index(max(d))
    return f"The table shows average daily attendance of a class.\n{t}\nBetween which two consecutive months was the fall in attendance greatest?",f"{months[j]} to {months[j+1]}",[f"{months[x]} to {months[x+1]}" for x in range(5) if x!=j][:4],f"Changes are {', '.join(str(-x) for x in d)} points; the biggest fall is {max(d)} points, {months[j]} to {months[j+1]}."
def a_pc(r):
    v,t=att(r); a,b=v[0],v[5]; d=b-a; assert d!=0
    return f"The table shows average daily attendance of a class.\n{t}\nBy how many percentage points did attendance change from {months[0]} to {months[5]}?",f"{abs(d)} points "+("higher" if d>0 else "lower"),[f"{abs(d)+2} points "+("higher" if d>0 else "lower"),f"{abs(d)} points "+("lower" if d>0 else "higher"),f"{abs(d)+5} points "+("higher" if d>0 else "lower"),f"{abs(d)+1} points "+("lower" if d>0 else "higher")],f"{b} - {a} = {d} percentage points, so June is {abs(d)} points {'higher' if d>0 else 'lower'} than January."
drv(a_avg,4,1700);drv(a_drop,4,1800);drv(a_pc,3,1900)
# teachers
def t_str(r):
    s=r.choice(places); T=r.randrange(8,40); ratio=r.choice([15,20,25,30,35]); S=T*ratio
    return f"{s} Middle Secondary School has {S} students and {T} teachers. What is the student-teacher ratio?",f"{ratio}:1",[f"{ratio+5}:1",f"{ratio-5}:1",f"{ratio+10}:1",f"1:{ratio}"],f"{S} / {T} = {ratio}, so the ratio is {ratio}:1."
def t_need(r):
    S=r.choice([360,420,480,540,600,720]); ratio=r.choice([20,30,40]); assert S%ratio==0; cur=S//ratio-r.choice([3,4,5,6]); n=S//ratio
    return f"A school has {S} students. The target is one teacher for every {ratio} students and the school has {cur} teachers. How many more teachers are needed?",n-cur,near(n-cur,[1,2,-1,3]),f"Teachers needed = {S}/{ratio} = {n}; {n} - {cur} = {n-cur}."
def t_qual(r):
    N=r.choice([40,50,80,100,120]); parts=[("B.Ed.",r.choice([50,60,65])),("PGDE",r.choice([15,20,25])),("M.Ed.",r.choice([10,5]))]; tot=sum(x[1] for x in parts); 
    assert tot<=100
    rest=100-tot; i=r.randrange(3); a=N*parts[i][1]//100; assert N*parts[i][1]%100==0
    d=", ".join(f"{n} {p}%" for n,p in parts)+f", others {rest}%"
    return f"A district has {N} teachers by qualification: {d}. How many teachers hold the {parts[i][0]} qualification?",a,near(a,[N//20,-N//20,N//10,-N//10]),f"{parts[i][1]}% of {N} = {a}."
drv(t_str,6,2000);drv(t_need,4,2100);drv(t_qual,4,2200)
# marks
def mk_list(r):
    n=r.choice([5,7]); v=[r.randrange(30,95) for _ in range(n)]; return v
def m_mean(r):
    v=mk_list(r); a=sum(v)/len(v); assert abs(a*10-round(a*10))<1e-9
    return f"{len(v)} students scored these marks in a test: {', '.join(map(str,v))}. What is the mean mark?",f(a),[f(a+2),f(a-3),f(a+4.5),f(a-1.5)],f"Sum {sum(v)} / {len(v)} = {f(a)}."
def m_med(r):
    v=mk_list(r); s=sorted(v); m=s[len(s)//2]
    return f"A teacher records these marks: {', '.join(map(str,v))}. What is the median mark?",m,[s[len(s)//2-1],s[len(s)//2+1],sum(v)//len(v),s[-1]],f"Arranged in order: {', '.join(map(str,s))}; the middle value is {m}."
def m_mode(r):
    v=mk_list(r); m=r.choice(v); v2=v+[m]; r.shuffle(v2); assert v2.count(m)==2 and max(v2.count(x) for x in set(v2))==2 and len([x for x in set(v2) if v2.count(x)==2])==1
    return f"Marks scored by a group of students: {', '.join(map(str,v2))}. What is the mode?",m,[x for x in v2 if x!=m][:4],f"{m} appears twice; every other mark appears once."
def m_rng(r):
    v=mk_list(r); d=max(v)-min(v)
    return f"Marks scored by a group of students: {', '.join(map(str,v))}. What is the range of the marks?",d,near(d,[5,-6,10,-3]),f"Highest {max(v)} minus lowest {min(v)} = {d}."
drv(m_mean,4,2300);drv(m_med,4,2400);drv(m_mode,3,2500);drv(m_rng,3,2600)
# budget
def b_amt(r):
    T=r.choice([2400000,5000000,6000000,8000000,1200000]); p=[("salaries",r.choice([40,50,60])),("books and materials",r.choice([10,15,20])),("repairs",r.choice([5,10]))]; 
    assert sum(x[1] for x in p)<=100
    i=r.randrange(3); a=T*p[i][1]//100
    d=", ".join(f"{n} {x}%" for n,x in p)
    return f"A school's annual budget is Nu {T:,}. It is spent as: {d}; the rest is kept as reserve. How much is spent on {p[i][0]}?",f"Nu {a:,}",[f"Nu {a//2:,}",f"Nu {a+T//20:,}",f"Nu {a-T//50:,}",f"Nu {a*2:,}"],f"{p[i][1]}% of {T:,} = {a:,}."
def b_res(r):
    T=r.choice([2000000,4000000,5000000,8000000]); p=[r.choice([40,50,55]),r.choice([15,20,10]),r.choice([5,10,15])]; res=100-sum(p); assert res>0 and res<30
    a=T*res//100
    return f"A school's annual budget is Nu {T:,}. Salaries take {p[0]}%, books {p[1]}% and repairs {p[2]}%; the rest is reserve. What is the reserve in Nu?",f"Nu {a:,}",[f"Nu {T*(res+5)//100:,}",f"Nu {T*(res-5 if res>5 else res+10)//100:,}",f"Nu {T*(100-res)//100:,}",f"Nu {T*(res+10)//100:,}"],f"Reserve share = 100 - {sum(p)} = {res}%; {res}% of {T:,} = {a:,}."
drv(b_amt,4,2700);drv(b_res,3,2800)
# inference
INF=[
("Enrolment in a school (illustrative): 2020 - 300, 2021 - 330, 2022 - 363, 2023 - 399. Which statement describes the trend best?","Enrolment rose each year by about 10%.",["Enrolment fell every year.","Enrolment stayed constant.","Enrolment doubled in two years.","Enrolment rose by exactly 30 each year."],"330/300 = 1.1, 363/330 = 1.1: each year is about 10% higher; the rise is not a constant 30."),
("Test results in two classes (illustrative): Class A mean 62, range 20; Class B mean 62, range 45. Which statement is correct?","Class B's marks are more spread out than Class A's.",["Class A's marks are more spread out.","Class B did better on average.","Class A did better on average.","Both classes have the same spread."],"The means are equal; the larger range of B shows more spread."),
("Number of library books borrowed in a week (illustrative): Mon 40, Tue 52, Wed 38, Thu 70, Fri 25. On which day was borrowing highest?","Thursday",["Monday","Tuesday","Wednesday","Friday"],"70 is the largest value, on Thursday."),
("A school's students: 55% walk, 25% take a bus, 20% are boarders (illustrative). Which statement is true?","More than half of the students walk.",["Boarders are the largest group.","Bus users and boarders together are fewer than walkers... recheck","Walkers are fewer than bus users.","Nobody takes a bus."],"55% is more than half."),
("Girls' share in Class XII over four years (illustrative): 2021 - 44%, 2022 - 47%, 2023 - 51%, 2024 - 54%. What does the data show?","The share of girls has risen every year.",["The share of girls has fallen every year.","Girls were the majority in 2021.","The share stayed the same.","The share rose in 2022 but fell in 2023."],"Each value is higher than the one before."),
]
for st,c,w,e in INF:
    if "recheck" in " ".join(w): w=["Boarders are the largest group.","Walkers are fewer than bus users.","Nobody takes a bus.","Bus users are the largest group."]
    out.append(mk("NB?",DI,"Illustrative data. "+st,c,w,e))
if __name__=="__main__": print(len(out))
