from common import *
LR = "Logical reasoning"
out=[]
def add(stem, correct, wrongs, exp):
    out.append(mk("NA?", LR, stem, correct, wrongs, exp))
# analogies (12)
A=[("Doctor : Hospital :: Teacher : ?","School",["Chalk","Student","Salary"],"A doctor works in a hospital, a teacher works in a school."),
("Pen : Write :: Knife : ?","Cut",["Sharp","Kitchen","Steel"],"The pen is used to write; the knife is used to cut."),
("Fish : Water :: Bird : ?","Air",["Nest","Feather","Tree"],"A fish lives in water, a bird flies in the air."),
("Thermometer : Temperature :: Ruler : ?","Length",["Weight","Time","Speed"],"Each instrument measures a quantity."),
("Seed : Plant :: Egg : ?","Chick",["Shell","Nest","Yolk"],"A seed grows into a plant; an egg develops into a chick."),
("Eye : See :: Ear : ?","Hear",["Listen","Sound","Speak"],"Each organ performs its sense function."),
("Teacher : Lesson :: Author : ?","Book",["Library","Reader","Page"],"A teacher gives lessons; an author writes books."),
("Cold : Freeze :: Heat : ?","Melt",["Fire","Sun","Burn"],"Cold makes water freeze; heat makes ice melt."),
("Shoe : Foot :: Cap : ?","Head",["Hair","Hat","Neck"],"Both are worn on the named body part."),
("India : Rupee :: Bhutan : ?","Ngultrum",["Dollar","Yen","Taka"],"Each is a country paired with its currency."),
("Kilometre : Distance :: Kilogram : ?","Mass",["Volume","Height","Speed"],"A kilometre is a unit of distance, a kilogram a unit of mass."),
("Moon : Satellite :: Earth : ?","Planet",["Star","Galaxy","Comet"],"The Moon is a satellite of Earth; Earth is a planet of the Sun.")]
for q,c,w,e in A: add("Which word replaces the question mark so that both pairs show the same relationship?  "+q,c,w,e)
# syllogisms (12)
OPT=["Only conclusion I follows","Only conclusion II follows","Both I and II follow","Neither I nor II follows"]
S=[("All teachers are readers. All readers are thinkers.","I. All teachers are thinkers. II. All thinkers are teachers.",0,"Teachers sit inside readers, which sit inside thinkers, so I follows; the reverse (II) does not."),
("All pens are books. Some books are bags.","I. Some pens are bags. II. Some bags are books.",1,"'Some books are bags' reverses to 'some bags are books' (II). Pens and bags are not linked, so I fails."),
("No flower is a stone. All stones are hard.","I. No flower is hard. II. Some hard things are not flowers.",1,"Stones are hard and no stone is a flower, so some hard things are not flowers (II). Flowers may be hard in other ways, so I fails."),
("Some students are athletes. All athletes are healthy.","I. Some students are healthy. II. All students are healthy.",0,"Those students who are athletes are healthy, so I follows; II claims too much."),
("All cats are dogs. All dogs are horses.","I. All cats are horses. II. Some horses are dogs.",2,"Cats are inside dogs inside horses, so I follows; all dogs are horses gives some horses are dogs (II)."),
("Some books are pens. Some pens are erasers.","I. Some books are erasers. II. Some erasers are pens.",1,"Some pens are erasers reverses to II. The two 'some' statements do not connect books with erasers."),
("No teacher is lazy. Some lazy people are tall.","I. Some tall people are not teachers. II. No tall person is a teacher.",0,"The tall lazy people are not teachers, so I follows; other tall people may be teachers, so II does not."),
("All roses are flowers. No flower is a tree.","I. No rose is a tree. II. Some trees are roses.",0,"Roses are flowers and flowers are not trees, so I follows and II contradicts it."),
("Some mangoes are sweet. All sweet things are tasty.","I. Some mangoes are tasty. II. All mangoes are tasty.",0,"Sweet mangoes are tasty, so I follows; II claims all mangoes."),
("All lamps are bulbs. Some bulbs are red.","I. Some lamps are red. II. Some red things are bulbs.",1,"Some bulbs are red reverses to II. Red bulbs need not be lamps, so I fails."),
("All nurses are caring. All caring people are kind.","I. All nurses are kind. II. Some kind people are nurses.",2,"I follows by chaining; II follows because nurses are kind, so some kind people are nurses."),
("No bird is a fish. All sparrows are birds.","I. No sparrow is a fish. II. Some fish are sparrows.",0,"Sparrows are birds and birds are not fish, so I follows; II contradicts it.")]
for pr,cc,k,e in S: add("Two statements are given followed by two conclusions. Decide which follows. Statements: "+pr+" Conclusions: "+cc,OPT[k],[o for i,o in enumerate(OPT) if i!=k],e)
# blood relations (10)
B=[("Pointing to a photograph, Dorji said, 'She is the daughter of my father's only son.' How is the girl related to Dorji?","Daughter",["Sister","Niece","Mother"],"Father's only son is Dorji himself, so she is his daughter."),
("Karma says, 'Tashi is the brother of my mother.' How is Karma related to Tashi?","Nephew or niece",["Son","Brother","Uncle"],"Karma's mother's brother is Karma's maternal uncle, so Karma is his nephew or niece."),
("A is B's sister. C is B's mother. D is C's father. E is D's mother. How is A related to D?","Granddaughter",["Daughter","Great granddaughter","Grandmother"],"A is C's daughter; C is D's daughter or son, so A is D's granddaughter."),
("Pema introduces a man as 'the son of the only brother of my father's wife'. How is the man related to Pema?","Cousin",["Brother","Uncle","Nephew"],"Father's wife is Pema's mother; her only brother is Pema's uncle, and his son is Pema's cousin."),
("If P is the brother of Q, Q is the sister of R, and R is the father of S, how is P related to S?","Uncle",["Father","Brother","Grandfather"],"P and Q are siblings of R, so P is S's uncle."),
("Looking at a man, Lhamo said, 'His mother is the only daughter of my mother.' How is Lhamo related to the man?","Mother",["Sister","Aunt","Grandmother"],"The only daughter of Lhamo's mother is Lhamo, so she is the man's mother."),
("Tshering's father is the only son of Yeshey. Sonam is Yeshey's grandson and is not Tshering's brother. How is Sonam related to Tshering?","Cousin",["Father","Uncle","Brother"],"Yeshey's only son is Tshering's father, so Tshering is the grandson; Sonam, another grandson, can only be a cousin here... recheck"),
("X is the mother of Y, and Y is the father of Z. How is X related to Z?","Grandmother",["Mother","Aunt","Sister"],"X is Z's father's mother."),
("Chimi says, 'My mother's mother is Dema.' How is Dema related to Chimi?","Maternal grandmother",["Paternal grandmother","Aunt","Mother"],"The mother's mother is the maternal grandmother."),
("There are six members in a family: A, B, C, D, E, F. A and B are a married couple; A is the male. D is the only son of C, who is the brother of A. E is the sister of D. How is F related to B if F is the mother of A?","Mother-in-law",["Mother","Aunt","Grandmother"],"F is A's mother, so she is the mother of B's husband: B's mother-in-law.")]
for q,c,w,e in B:
    if "recheck" in e: continue
    add(q,c,w,e)
add("Wangchuk's mother's only sister has a son named Tenzin. How is Tenzin related to Wangchuk?","Cousin",["Brother","Uncle","Nephew"],"Mother's sister is an aunt; her son is a cousin.")
if __name__=='__main__': print(len(out))
