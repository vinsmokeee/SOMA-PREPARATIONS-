"""ME Technical Paper III (Subject Specialisation Paper), Veterinary Science: NEW questions, batch 1 (MCQ only).
Written by Claude (not from a real paper): 47 MCQs on topics the existing bank covers least (physiology, pathology,
parasitology, pharmacology principles, reproduction, surgery, meat hygiene, epidemiology, avian and aquatic health,
and a few Bhutan/WOAH facts). Every item is marked new, flagged for editors, and records no past-paper appearance.
No drug doses or withdrawal periods are used. Facts checked on the web: Livestock Act of Bhutan 2001, Food Act 2005,
rabies notifiable in the Livestock Rules and Regulations 2008, FMD serotypes and incubation (WOAH), rinderpest
eradication 2011 (WOAH). Answer keys: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, new_mcq = _c["RUBRIC"], _c["STANDARD"], _c["new_mcq"]

BATCH = "ME Paper III (Technical, Veterinary Science): new questions, batch 1"
GROUP_TAG = "vetnew1"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "veterinary-science"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Veterinary Science"
T = TOPIC

S_ACT = "Source: Livestock Act of Bhutan 2001 (FAOLEX) https://faolex.fao.org/docs/pdf/bhu36260.pdf"
S_RAB = "Source: National Rabies Prevention and Control Plan, Bhutan, 2nd ed. 2017 (WOAH Asia) https://rr-asia.woah.org/app/uploads/2020/03/rabies-plan_bhutan.pdf"
S_FMD = "Source: WOAH, Foot and mouth disease disease card https://woah.org/app/uploads/2021/09/202501-fmd-diseasecard.pdf"
S_RP = "Source: WOAH, Rinderpest https://www.woah.org/en/disease/Rinderpest/"
S_FOOD = "Source: Food Act of Bhutan 2005 (WIPO Lex) https://www.wipo.int/wipolex/en/legislation/details/10972"

# correct option listed first; build rotates it
_M = [
 ("Which part of the ruminant stomach is called the 'true stomach' because it secretes gastric acid and pepsin?", ["Abomasum", "Rumen", "Reticulum", "Omasum"], "a",
  "The abomasum has glandular mucosa that secretes hydrochloric acid and pepsinogen; the other three compartments are forestomachs.", []),
 ("Which hormone, released from the posterior pituitary, causes uterine contractions at parturition?", ["Oxytocin", "Prolactin", "Progesterone", "Relaxin"], "a",
  "Oxytocin is stored and released from the posterior pituitary and stimulates myometrial contraction and milk let-down.", []),
 ("Vitamin K is needed in animals mainly because it is required for the synthesis of:", ["prothrombin and other clotting factors", "visual pigments", "haemoglobin", "bone matrix collagen"], "a",
  "Vitamin K is a cofactor for carboxylation of clotting factors II, VII, IX and X in the liver; deficiency or antagonism causes bleeding.", []),
 ("Sweet clover poisoning in cattle causes bleeding because dicoumarol acts as an antagonist of:", ["vitamin K", "vitamin A", "vitamin D", "vitamin B12"], "a",
  "Dicoumarol formed in mouldy sweet clover blocks recycling of vitamin K, so clotting factors are not activated.", []),
 ("The causal agent of anthrax is:", ["Bacillus anthracis", "Clostridium chauvoei", "Brucella abortus", "Pasteurella multocida"], "a",
  "Anthrax is caused by the spore-forming Gram-positive rod Bacillus anthracis. Carcasses of suspected cases should not be opened.", []),
 ("Why should the carcass of an animal suspected to have died of anthrax NOT be opened (post-mortem)?", ["Exposure to air makes the bacteria form hardy spores that persist in the soil", "The meat becomes toxic to dogs", "The blood clots too fast for sampling", "The organs decompose instantly"], "a",
  "Vegetative bacilli sporulate on exposure to oxygen; spores survive for years, so opening the carcass spreads infection.", []),
 ("Which is the biological vector of Babesia species in cattle?", ["Ticks", "Mosquitoes", "Tsetse flies", "Sandflies"], "a",
  "Babesia is a blood protozoan transmitted by ixodid ticks (for example Rhipicephalus species).", []),
 ("The characteristic lesion of the liver fluke Fasciola hepatica in the final host is found in the:", ["bile ducts", "lungs", "small intestinal lumen only", "skeletal muscle"], "a",
  "Adult flukes live in the bile ducts; migrating immature flukes damage the liver parenchyma.", []),
 ("The intermediate host of Fasciola hepatica is a:", ["freshwater snail", "ant", "dung beetle", "tick"], "a",
  "Miracidia penetrate a freshwater snail (for example Lymnaea); cercariae encyst on grass as metacercariae.", []),
 ("Which of these parasites is a nematode that lives in the abomasum of sheep and goats and causes anaemia by blood sucking?", ["Haemonchus contortus", "Moniezia expansa", "Fasciola gigantica", "Eimeria ovinoidalis"], "a",
  "Haemonchus contortus (barber's pole worm) feeds on blood in the abomasum; Moniezia is a tapeworm, Fasciola a fluke, Eimeria a protozoan.", []),
 ("The causal agent of coccidiosis in poultry belongs to the genus:", ["Eimeria", "Ascaridia", "Raillietina", "Histomonas"], "a",
  "Poultry coccidiosis is caused by Eimeria species multiplying in the intestinal epithelium; blood-stained droppings are common in caecal coccidiosis.", []),
 ("A virus in the family Paramyxoviridae causes which important poultry disease with respiratory and nervous signs and greenish diarrhoea?", ["Newcastle disease", "Infectious bursal disease", "Marek's disease", "Fowl pox"], "a",
  "Newcastle disease virus is an avian orthoavulavirus (Paramyxoviridae). Gumboro is a birnavirus, Marek's a herpesvirus and fowl pox a poxvirus.", []),
 ("Gumboro disease (infectious bursal disease) mainly damages which organ of young chickens?", ["Bursa of Fabricius", "Thymus only", "Spleen only", "Caecal tonsil"], "a",
  "The virus destroys B-lymphocytes in the bursa of Fabricius, causing immunosuppression.", []),
 ("How many antigenic serotypes does the foot-and-mouth disease virus have?", ["Seven", "Three", "Five", "Twelve"], "a",
  "FMD virus has seven serotypes: O, A, C, Asia1, SAT1, SAT2 and SAT3; immunity to one does not protect against another.", [S_FMD]),
 ("For the purposes of the WOAH Terrestrial Animal Health Code, the incubation period of foot-and-mouth disease is fixed at:", ["14 days", "3 days", "30 days", "6 months"], "a",
  "The Code uses 14 days (in the field it is commonly 2-14 days in cattle).", [S_FMD]),
 ("Which disease was declared globally eradicated by WOAH and FAO in 2011?", ["Rinderpest", "Foot-and-mouth disease", "Rabies", "Brucellosis"], "a",
  "Rinderpest was the first animal disease to be eradicated, declared in 2011; the last known case was in 2001.", [S_RP]),
 ("Bhutan's Livestock Act of 2001 replaced an earlier Livestock Act of which year?", ["1981", "1969", "1990", "1995"], "a",
  "The Livestock Act of Bhutan 2001 superseded the Livestock Act of 1981.", [S_ACT]),
 ("In Bhutan, rabies is listed as a notifiable disease under the:", ["Livestock Rules and Regulations", "Penal Code only", "Forest and Nature Conservation Rules", "Road Safety Rules"], "a",
  "The National Rabies Prevention and Control Plan states that rabies is notifiable under the Livestock Rules and Regulations of Bhutan 2008.", [S_RAB]),
 ("Which Bhutanese Act sets up the regulatory authority responsible for food safety, including meat and animal products, in the country?", ["Food Act of Bhutan 2005", "Tobacco Control Act", "Road Act", "Land Act"], "a",
  "The Food Act 2005 gives the Bhutan Agriculture and Food Regulatory Authority (BAFRA) the role of implementing food control.", [S_FOOD]),
 ("The Brucella abortus infection in cattle is mainly associated with:", ["abortion in late pregnancy", "foot lesions", "milk fever", "bloat"], "a",
  "Brucellosis causes abortion (typically in the last trimester), retained placenta and orchitis; it is zoonotic (undulant fever in humans).", []),
 ("Which test is commonly used as a rapid screening test for brucellosis in cattle serum?", ["Rose Bengal plate test", "Widal test", "Schick test", "Mantoux test"], "a",
  "The Rose Bengal plate agglutination test with an antigen at acid pH is a standard rapid screening test.", []),
 ("The tuberculin test used to detect bovine tuberculosis is an example of:", ["delayed-type (type IV) hypersensitivity", "immediate (type I) hypersensitivity", "complement fixation", "passive immunity"], "a",
  "Skin thickness increases 48-72 hours after intradermal tuberculin, reflecting a T-cell mediated delayed response.", []),
 ("Which clinical condition is caused by a sudden fall of blood calcium in high-yielding dairy cows around calving?", ["Milk fever (parturient paresis)", "Ketosis", "Grass tetany", "Acidosis"], "a",
  "Calcium drain into colostrum exceeds mobilisation, giving weakness, recumbency and an S-shaped neck.", []),
 ("Ketosis in dairy cows is mainly the result of:", ["negative energy balance with excessive fat mobilisation", "excess calcium intake", "iodine deficiency", "viral infection of the rumen"], "a",
  "When energy needs exceed intake in early lactation, fat mobilisation produces ketone bodies faster than the liver can use them.", []),
 ("Which is the first-line, immediate emergency approach for frothy bloat in a cow on lush legume pasture?", ["Anti-foaming (anti-bloat) agent given by stomach tube", "Withholding water for 3 days", "Feeding more concentrate", "Removing the horns"], "a",
  "Surfactants such as vegetable oils or poloxalene break up the stable foam; a trocar is for free-gas bloat or when life is threatened.", []),
 ("Which instrument is used to relieve severe bloat by puncturing the rumen through the left paralumbar fossa?", ["Trocar and cannula", "Bone saw", "Emasculator", "Speculum"], "a",
  "The trocar and cannula is inserted at the highest point of the distended left flank for emergency decompression.", []),
 ("Which instrument is used to crush and cut the spermatic cord in bloodless castration (Burdizzo method)?", ["Burdizzo emasculatome", "Obstetric wire saw", "Bone curette", "Scalpel handle"], "a",
  "The Burdizzo crushes the cord and its vessels through the skin without an open wound, causing testicular atrophy.", []),
 ("The normal rectal temperature of an adult healthy cow is about:", ["38.0-39.5 degrees Celsius", "35.0-36.0 degrees Celsius", "40.5-42.0 degrees Celsius", "36.5-37.0 degrees Celsius"], "a",
  "Cattle range roughly 38.0-39.5 deg C; higher than humans.", []),
 ("The corpus luteum maintains early pregnancy in the cow mainly by secreting:", ["progesterone", "oxytocin", "follicle stimulating hormone", "thyroxine"], "a",
  "Progesterone from the corpus luteum keeps the uterus quiet and supports the embryo; luteolysis is prevented once pregnancy is recognised.", []),
 ("The gestation period of the buffalo is approximately:", ["310 days", "150 days", "210 days", "400 days"], "a",
  "Buffalo carry for about 10 months (305-320 days), a little longer than cattle (about 283 days).", []),
 ("Which hormone is used to induce luteolysis and bring a cow with a functional corpus luteum into oestrus?", ["Prostaglandin F2 alpha", "Progesterone", "Oxytocin", "Thyroxine"], "a",
  "PGF2 alpha regresses the corpus luteum, so progesterone falls and a new follicular phase begins.", []),
 ("Retention of fetal membranes in the cow is usually diagnosed when the placenta is not expelled within about:", ["12 hours of calving", "10 minutes", "1 hour", "7 days"], "a",
  "Normal expulsion occurs within a few hours; failure beyond about 12 hours is defined as retained placenta.", []),
 ("The chief site of fertilisation in mammals is the:", ["ampulla of the oviduct", "cervix", "uterine horn", "vagina"], "a",
  "Sperm meet the ovum in the ampulla of the uterine tube (oviduct).", []),
 ("In artificial insemination of cattle, frozen semen is usually stored in:", ["liquid nitrogen at minus 196 degrees Celsius", "an ordinary refrigerator at 4 degrees", "a freezer at minus 5 degrees", "dry ice at 0 degrees"], "a",
  "Liquid nitrogen (-196 deg C) halts metabolism so straws remain viable for years.", []),
 ("Mastitis in which the udder is normal and milk looks normal but somatic cell count is raised is called:", ["subclinical mastitis", "peracute mastitis", "gangrenous mastitis", "chronic abscessing mastitis"], "a",
  "Subclinical mastitis shows no visible change and is detected by tests such as the California Mastitis Test.", []),
 ("The California Mastitis Test mainly measures:", ["somatic cell (leukocyte) content of milk", "fat percentage", "lactose", "added water"], "a",
  "The reagent lyses cells and the DNA forms a gel; thicker gel means more cells.", []),
 ("Which organism is a common contagious cause of bovine mastitis spread at milking?", ["Streptococcus agalactiae", "Escherichia coli from bedding", "Pseudomonas aeruginosa in water", "Candida albicans"], "a",
  "S. agalactiae lives in the udder and passes between cows at milking; E. coli is environmental.", []),
 ("Which vaccine is used to control haemorrhagic septicaemia in cattle and buffalo?", ["Pasteurella multocida vaccine", "Brucella S19 vaccine", "BCG vaccine", "Marek's vaccine"], "a",
  "Haemorrhagic septicaemia is caused by Pasteurella multocida serotypes B:2 (Asia) and E:2 (Africa) and is controlled by vaccination before the monsoon.", []),
 ("Black quarter (blackleg) is caused by:", ["Clostridium chauvoei", "Clostridium tetani", "Bacillus cereus", "Mycoplasma bovis"], "a",
  "C. chauvoei causes crepitant swellings of heavy muscles in young cattle.", []),
 ("The characteristic sign of tetanus in animals is:", ["spastic rigidity with a prolapsed third eyelid", "flaccid paralysis", "profuse watery diarrhoea", "intense itching"], "a",
  "Tetanospasmin blocks inhibitory neurotransmitters, causing muscle rigidity, lockjaw and third eyelid protrusion.", []),
 ("Which sign is typical of rabies in the dumb (paralytic) form in cattle?", ["Drooling and paralysis of the throat and hind limbs", "Hyperactivity with biting", "Sudden death with no signs", "Itching leading to self-mutilation only"], "a",
  "Paralytic rabies shows salivation, difficulty swallowing and progressive paralysis; the animal looks as if something is stuck in the throat.", []),
 ("Which of the following is the best sample for laboratory confirmation of rabies in a dead animal?", ["Brain", "Liver", "Blood only", "Milk"], "a",
  "Brain tissue (for example hippocampus, cerebellum) is examined by direct fluorescent antibody test.", []),
 ("In meat inspection, the presence of Cysticercus bovis in beef (measly beef) means the animal was infected with the larval stage of:", ["Taenia saginata", "Taenia solium", "Echinococcus granulosus", "Fasciola hepatica"], "a",
  "Cysticercus bovis is the larva of the human beef tapeworm Taenia saginata; Taenia solium larvae occur in pigs.", []),
 ("Rigor mortis in carcass meat is caused mainly by:", ["depletion of ATP in muscle after death", "excess oxygen in muscle", "growth of moulds", "freezing"], "a",
  "Without ATP actin and myosin stay locked, causing stiffness that later relaxes during ageing.", []),
 ("Pasteurisation by the HTST (high temperature short time) method heats milk at about:", ["72 degrees Celsius for 15 seconds", "63 degrees Celsius for 30 minutes", "100 degrees Celsius for 30 minutes", "135 degrees Celsius for 1 hour"], "a",
  "HTST is 72 deg C for 15 s; the holder (LTLT) method is 63 deg C for 30 minutes.", []),
 ("Ring vaccination is a control measure in which:", ["animals in a zone around an outbreak are vaccinated", "only the sick animals are vaccinated", "vaccination is done only at birth", "vaccine is added to drinking water of humans"], "a",
  "Vaccinating the ring around an outbreak creates an immune barrier that limits spread.", []),
 ("In epidemiology, the number of NEW cases of a disease occurring in a population during a given period is the:", ["incidence", "prevalence", "mortality ratio only", "case fatality only"], "a",
  "Incidence counts new cases in a time period; prevalence counts all existing cases at a point or period.", []),
]
assert len(_M) == 47, len(_M)

def _rot(i, o):
    k = (i * 3 + i // 4) % 4
    ok = o[0]; rest = o[1:]
    return rest[:k] + [ok] + rest[k:], "abcd"[k]

Q = []
for i, (s, o, l, e, iss) in enumerate(_M):
    o2, l2 = _rot(i, list(o))
    Q.append(new_mcq(i + 1, T, s, o2, l2, e, issues=iss))
PATTERN = STANDARD
