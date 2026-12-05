from common import *
import itertools
LR="Logical reasoning"
out=[]
def add(stem, correct, wrongs, exp): out.append(mk("NA?", LR, stem, correct, wrongs, exp))
def seat(names, cons, ask, text):
    sols=[p for p in itertools.permutations(names) if all(c(p) for c in cons)]
    ans={ask(p) for p in sols}
    assert len(ans)==1,(text[:40],len(sols),ans)
    a=list(ans)[0]
    add(text, a, [n for n in names if n!=a], "Using every condition, the only possible order from left to right is "+", ".join(sols[0])+".")
i=lambda p,x:p.index(x)
N=["Ang","Bola","Chimi","Dema","Eden"]
adj=lambda p,x,y:abs(i(p,x)-i(p,y))==1
seat(N,[lambda p:i(p,"Ang")==0,lambda p:i(p,"Bola")==i(p,"Chimi")+1,lambda p:adj(p,"Eden","Dema"),lambda p:i(p,"Chimi")==3],lambda p:p[4],
 "Five friends sit in a row facing north. Ang sits at the extreme left. Bola sits immediately to the right of Chimi. Eden sits next to Dema. Chimi sits in the fourth seat from the left. Who sits at the extreme right?")
seat(N,[lambda p:i(p,"Eden")==4,lambda p:i(p,"Dema")==i(p,"Ang")+1,lambda p:i(p,"Bola")<i(p,"Ang"),lambda p:i(p,"Chimi")==3],lambda p:p[0],
 "Five teachers sit in a row. Eden is at the extreme right. Dema sits immediately to the right of Ang. Bola sits to the left of Ang. Chimi sits fourth from the left. Who sits at the extreme left?")
seat(N,[lambda p:i(p,"Chimi")==0,lambda p:i(p,"Ang")==i(p,"Eden")+1,lambda p:adj(p,"Bola","Chimi"),lambda p:i(p,"Dema")>i(p,"Ang")],lambda p:p[4],
 "Five students stand in a line. Chimi is first. Ang stands immediately to the right of Eden. Bola stands next to Chimi. Dema stands somewhere to the right of Ang. Who is last in the line?")
M=["Pema","Sonam","Tashi","Wangmo","Yangki","Zam"]
seat(M,[lambda p:i(p,"Pema")==0,lambda p:i(p,"Tashi")==5,lambda p:adj(p,"Sonam","Wangmo"),lambda p:i(p,"Yangki")==i(p,"Pema")+1,lambda p:i(p,"Zam")<i(p,"Wangmo")],lambda p:p[2],
 "Six people sit in a row facing north. Pema is at the left end and Tashi at the right end. Yangki sits immediately to the right of Pema. Sonam and Wangmo sit together, and Zam sits to the left of Wangmo. Who sits third from the left?")
seat(M,[lambda p:i(p,"Zam")==2,lambda p:adj(p,"Zam","Tashi"),lambda p:i(p,"Pema")==5,lambda p:i(p,"Sonam")<i(p,"Zam"),lambda p:i(p,"Yangki")==i(p,"Wangmo")-1 or i(p,"Yangki")==i(p,"Wangmo")+1],lambda p:p[1],
 "Six colleagues sit in a row. Zam sits third from the left. Tashi sits next to Zam. Pema sits at the extreme right. Sonam sits to the left of Zam. Yangki and Wangmo sit together. Who sits second from the left?")
seat(N,[lambda p:i(p,"Bola")==2,lambda p:adj(p,"Ang","Bola"),lambda p:i(p,"Eden")==0,lambda p:i(p,"Chimi")>i(p,"Bola"),lambda p:i(p,"Dema")==4],lambda p:p[3],
 "Five girls sit in a row. Bola sits in the middle. Ang sits next to Bola. Eden sits at the extreme left. Chimi sits to the right of Bola. Dema sits at the extreme right. Who sits fourth from the left?")
# statement-conclusion (9)
SC=[("Statement: Schools that start the day with a reading period report better comprehension scores. Conclusion I: Every school should start with a reading period. Conclusion II: A reading period may help comprehension.","Only conclusion II follows","II is a cautious reading of the report; I is a strong recommendation the statement does not make."),
("Statement: All students who submitted the project on time received a certificate. Ugyen did not receive a certificate. Conclusion I: Ugyen did not submit on time. Conclusion II: Ugyen submitted late but got a certificate.","Only conclusion I follows","If he had submitted on time he would have received one, so I follows; II contradicts the statement."),
("Statement: The school library will stay open until 6 pm during the exam month. Conclusion I: Students will have more time to study in the library. Conclusion II: All students will study there.","Only conclusion I follows","Longer hours give more time (I), but nobody is forced to attend (II)."),
("Statement: Dechen scored below 40 in each mock test, and she attended every revision class. Conclusion I: Revision classes always fail. Conclusion II: Dechen may need a different kind of support.","Only conclusion II follows","The facts do not show that classes always fail, but they suggest she may need other help."),
("Statement: A survey found that 90% of the teachers in a district use group work. Conclusion I: Some teachers in the district do not use group work. Conclusion II: Group work is the best method.","Only conclusion I follows","10% do not use it, so I follows; 'best' is a judgement not given."),
("Statement: If it rains, the sports day will be postponed. The sports day was not postponed. Conclusion I: It did not rain. Conclusion II: It rained but the plan was ignored.","Only conclusion I follows","If it had rained the sports day would have been postponed, so it did not rain (I)."),
("Statement: The principal said, 'No student will be allowed in the exam hall without an admit card.' Conclusion I: Students with admit cards will be allowed in. Conclusion II: Students without admit cards will be allowed in if they are early.","Neither I nor II follows","The statement only bars students without admit cards; it does not promise entry to all with cards (I), and II contradicts it."),
("Statement: Enrolment in the village school has doubled in five years. Conclusion I: The village has more school-age children now. Conclusion II: The school has improved in quality.","Neither I nor II follows","Enrolment could rise for many reasons (children moving in, a closed nearby school, awareness); neither is certain."),
("Statement: Only students with at least 75% attendance can sit the final test. Tshomo sat the final test. Conclusion I: Tshomo has at least 75% attendance. Conclusion II: Tshomo has 100% attendance.","Only conclusion I follows","Sitting the test means the condition was met (I); more than 75% is not stated (II).")]
OPT=["Only conclusion I follows","Only conclusion II follows","Both I and II follow","Neither I nor II follows"]
for st,c,e in SC: add(st, c, [o for o in OPT if o!=c], e)
# odd one out (10)
OD=[("Find the odd one out: Mathematics, Physics, Chemistry, Hockey","Hockey","The other three are school subjects of science; hockey is a sport."),
("Find the odd one out: 16, 25, 36, 48","48","16, 25 and 36 are perfect squares; 48 is not."),
("Find the odd one out: Paro, Haa, Wangdue, Gelephu","Gelephu","Paro, Haa and Wangdue are dzongkhag names; Gelephu is a town in Sarpang."),
("Find the odd one out: Triangle, Square, Sphere, Pentagon","Sphere","The others are flat (2-D) shapes; a sphere is solid."),
("Find the odd one out: 3, 5, 7, 9, 11","9","All others are prime; 9 is divisible by 3."),
("Find the odd one out: Whale, Dolphin, Seal, Shark","Shark","Whales, dolphins and seals are mammals; a shark is a fish."),
("Find the odd one out: Pen, Pencil, Marker, Eraser","Eraser","The others make marks; an eraser removes them."),
("Find the odd one out: JKL, MNO, PQR, STW","STW","The others are three consecutive letters; STW skips U-V."),
("Find the odd one out: Teacher, Principal, Student, Lecturer","Student","The others teach or lead a school; a student learns."),
("Find the odd one out: 2, 6, 12, 20, 31","31","The terms follow n(n+1): 2, 6, 12, 20, 30; 31 breaks it.")]
for q,c,e in OD:
    words=[x.strip() for x in q.split(":")[1].split(",")]
    add(q,c,[w for w in words if w!=c],e)
if __name__=="__main__": print(len(out))
