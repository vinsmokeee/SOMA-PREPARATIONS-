"""ME Technical Paper III (Subject Specialisation Paper), Veterinary Science, BCSE 2015 (exam held 11 October 2015) - real
paper (PDF sent by the founder). Re-laid to the 2025 layout (the latest): 30 MCQs; Part II any 5 of 6 short answers x 6;
Section B any 2 of 4 long questions x 20. The 2015 paper had 30 MCQs, four short answers x 5 (1+2+2 or 1+2+1+1) and two 50-mark
cases (Case 1: setting up a poultry layer farm; Case 2: foot and mouth disease).
MCQs - repeats of questions already live for Veterinary Science (recorded as 2015 appearances, NOT loaded and NOT padded):
MCQ 3 (animal source of Trichinella), 5 (spread of malignant tumours = metastasis), 7 (clinical signs = pathognomonic),
9 (rabies FAT brain sample preservation), 25 (CMT, same text).
Replaced (marked new): MCQ 1 (drug of choice for haemorrhagic septicaemia - streptopenicillin and sulphadimidine are both
accepted treatments), 12 (main FMD reservoir in Bhutan - not settled), 13 (swine disease introduced with imported pigs in the
early 2000s - cannot be confirmed), 16 (duration of immunity of one manufacturer's rabies vaccine - label-specific), 18 (apex body
coordinating clinical services - Bhutan structure has changed), 22 (most commonly reported poisoning in yaks - cannot be
confirmed), 29 (metabolic acidosis from grains, fruits, root crops - 'all of the above' is not a clean answer). 18 real MCQs +
7 new load.
MCQ 6: the plant is Eupatorium adenophorum (Ageratina adenophora, crofton weed); it is the recognised cause of the horse lung
disease (pneumotoxicity), see Equine Crofton Weed (Ageratina spp.) Pneumotoxicity, https://www.ncbi.nlm.nih.gov/pmc/articles/PMC10339876/
(the local name 'Adha Rukha' could not be confirmed on the web, the answer does not depend on it).
Short answers: re-marked 5 -> 6 (SAQ 1 and 3: 1 + 2.5 + 2.5; SAQ 2 and 4: 1.5 + 2 + 1.5 + 1). The paper has only four short
answers, so four load (no padding). SAQ 1 (Fasciola, bottle jaw) is kept although a live NEW question (marked new, 7-year-old
Jersey cross cow with bottle jaw) covers the same disease; SAQ 4 (infectious bursal disease in 5-week-old chicks) is kept: the live
IBD case asks about a different outbreak (investigation and control).
Section B (50 + 50 -> four 20-mark questions): Case 1 (poultry layer farm): Question 1 = location (10) + deep litter housing
(10); Question 2 = inputs and equipment (10) + biosecurity and vaccination (10); Question 3 = brooder preparation (5 -> 10) +
coccidiosis and Newcastle disease (5 -> 10), re-marked to make 20. Case 2 (FMD): items (i) clinical signs and morbidity, (ii)
samples and laboratory diagnosis, (iii) serotypes, (iv) species important in transmission, (vii) control in endemic versus
FMD-free country and (viii) challenges are repeats of the live 2022/2023 FMD questions and are NOT loaded. The remaining items,
(v) vaccination schedule for the National Jersey Breeding Centre, Samtse (5 -> 10) and (vi) FMD at the Indian border and cattle
migration (5 -> 10), form Question 4 (20), re-marked so the case question totals 20.
Answer keys and model answers were written by Claude: please check before publishing. For a veterinary expert to check:
poultry farm space and equipment figures, vaccination schedules, and drug doses (standard textbook values).
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1"
GROUP_TAG = "vet2015"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "veterinary-science"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Veterinary Science"

MCQ = r"""[
 {
  "n": 1,
  "stem": "What is the drug of choice for treatment of Haemorrhagic Septicaemia (Pasteurellosis) in cattle?",
  "opts": [
   "Streptopenicillin",
   "Gentamycin",
   "33.3% Sulphadimidine",
   "Erythromycin"
  ]
 },
 {
  "n": 2,
  "stem": "The act of parturition in cats is called as",
  "opts": [
   "Whelping",
   "littering",
   "queening",
   "kidding"
  ]
 },
 {
  "n": 3,
  "stem": "Which of the following animals would be the most likely to serve as a source of Trichinella spp. infection to humans in Bhutan?",
  "opts": [
   "Cattle",
   "Dogs",
   "Pigs",
   "Poultry"
  ]
 },
 {
  "n": 4,
  "stem": "The term \"Measly Beef\" refers to the presence of:",
  "opts": [
   "metacestodes of Taenia solium in muscle tissue",
   "tissue cysts of Toxoplasma gondii in muscle tissue",
   "eggs of Taenia saginatta in muscle tissue",
   "metacestodes of Taenia saginatta in muscle tissue"
  ]
 },
 {
  "n": 5,
  "stem": "The technical term that describes the spread of malignant tumours across different organs and systems in the body is called:",
  "opts": [
   "Transmigration",
   "Metastasis",
   "Haemoptysis",
   "Benignation"
  ]
 },
 {
  "n": 6,
  "stem": "Which of the following plants is associated with Chronic Obstructive Pulmonary Disease in horses in Bhutan commonly called as Adha Rukha Horse Disease:",
  "opts": [
   "Eupatorium Adenophorum (Ageratina Adenophora)",
   "Lantana Camara",
   "Quercus Griffithi",
   "Salix Babylonica"
  ]
 },
 {
  "n": 7,
  "stem": "If a clinician bases his diagnosis depending on the classical clinical signs and lesions exhibited by the sick/dead animals for that disease, then such clinical signs/lesions observed are termed as:",
  "opts": [
   "Presumptive",
   "Authoritative",
   "Pathognomonic",
   "Suspected"
  ]
 },
 {
  "n": 8,
  "stem": "One of the classical features seen in the urine of a cow affected with Brackern fern (Pteridium aquilinum) poisoning is:",
  "opts": [
   "Haematuria",
   "Haemoglobinuria",
   "Oliguria",
   "Anuria"
  ]
 },
 {
  "n": 9,
  "stem": "For diagnosis of rabies disease in a cow using fluorescent antibody test (FAT), brain samples should be preserved in:",
  "opts": [
   "10% Formalin",
   "50% glycerol phosphate buffered saline",
   "Absolute alcohol",
   "2% Citric Acid"
  ]
 },
 {
  "n": 10,
  "stem": "One of the following poultry diseases has never been reported in Bhutan:",
  "opts": [
   "Infectious Bursal Disease",
   "Highly Pathogenic Avian Influenza H5N1",
   "Avian Influenza H7N9",
   "Lymphoid Leukosis (Avian Leucosis Complex)"
  ]
 },
 {
  "n": 11,
  "stem": "The drug of choice to treat a case of acid indigestion (acidosis) in cattle would be:",
  "opts": [
   "Sodium acid phosphate",
   "Sodium citrate",
   "Sodium bicarbonate",
   "Sodium chloride"
  ]
 },
 {
  "n": 12,
  "stem": "Foot and Mouth Disease is an endemic viral disease in Bhutan. Which of the following species of animal act as the main reservoir/carrier for the FMD virus in Bhutan?",
  "opts": [
   "Goats",
   "Cattle",
   "Sheep",
   "Wild Gaur"
  ]
 },
 {
  "n": 13,
  "stem": "One of the exotic swine diseases that was introduced into Bhutan following the import of pigs from abroad in the early 2000s.",
  "opts": [
   "Classical Swine Fever",
   "Swine Influenza",
   "Porcine Reproductive and Respiratory Syndrome",
   "Foot and Mouth Disease"
  ]
 },
 {
  "n": 14,
  "stem": "GID or Coenurosis is a common parasitic disease of Yaks in Bhutan caused due to the larval stage (Coenuros cerebralis) of which dog tapeworm:",
  "opts": [
   "Dipillydium Caninum",
   "Multiceps Multiceps",
   "Taenia Taeniformis",
   "Echinococcus Granulosus"
  ]
 },
 {
  "n": 15,
  "stem": "Over the years, prevention and control of zoonotic diseases are increasingly being considered under the umbrella of a new concept termed as:",
  "opts": [
   "One World One Health",
   "One World One Ecosystem",
   "Wildlife and Human Health",
   "Public and Animal Health"
  ]
 },
 {
  "n": 16,
  "stem": "As per the manufacturer (Indian Immunologicals), the inactivated tissue culture rabies vaccine used in Bhutan confers immunity up to:",
  "opts": [
   "1 year",
   "5 years",
   "3 years",
   "10 years"
  ]
 },
 {
  "n": 17,
  "stem": "Choose the CORRECT statement below for Avian Influenza H5N1 and Avian Influenza H7N9 virus:",
  "opts": [
   "H5N1 is Influenza type A whereas H7N9 is type B",
   "H5N1 do not cause mortality in humans whereas H7N9 does",
   "H5N1 produces clinical signs in poultry whereas infection with H7N9 is largely asymptomatic in poultry",
   "Both H5N1 and H7N9 can be diagnosed at field level using rapid tests"
  ]
 },
 {
  "n": 18,
  "stem": "The apex body that is mandated to coordinate the veterinary clinical services in the country is:",
  "opts": [
   "National Centre for Animal Health, Serbithang",
   "National Dairy Development Centre, Yusepang",
   "National Animal Hospital, Chubachu",
   "Regional Livestock Development Centre, Tsimasham"
  ]
 },
 {
  "n": 19,
  "stem": "Stacking of red blood cells, a phenomenon termed as Rouleaux is observed in the blood of which species:",
  "opts": [
   "Bovine",
   "Avian",
   "Equine",
   "Porcine"
  ]
 },
 {
  "n": 20,
  "stem": "Which of the following best describes a \"clutch\" in poultry husbandry?",
  "opts": [
   "A group of eggs laid by hen in a year",
   "A group of eggs laid by hen in a single season",
   "A group of eggs laid by hen during her life time",
   "A group of eggs laid by a hen on consecutive days"
  ]
 },
 {
  "n": 21,
  "stem": "For diagnosis of Anthrax disease in the laboratory, the encapsulated bacilli, usually in large numbers, can be visualised in a blood smear (M’Fadyean reaction) stained with the following chemical reagant:",
  "opts": [
   "Methylene blue",
   "Polychrome methylene blue",
   "Gram's stain",
   "Giemsa stain"
  ]
 },
 {
  "n": 22,
  "stem": "The most commonly reported poisoning in Yaks in Bhutan is:",
  "opts": [
   "Lantana camara poisoning",
   "Pyrrolizidine poisoning",
   "Aflatoxin poisoning",
   "Insecticide poisoning"
  ]
 },
 {
  "n": 23,
  "stem": "Fenbendazole is available as 25% w/w powder and is used @ 5mg per kg body weight for deworming of animals. If a cow weighing 250 Kg needs to be dewormed once, calculate the total dose of fenbendazole in grams to be dispensed for that animal:",
  "opts": [
   "6 grams",
   "8 grams",
   "5 grams",
   "10 grams"
  ]
 },
 {
  "n": 24,
  "stem": "Veterinary drugs such as Buparvaquone, Quinapyramine salts and Diminazine aceturate are classed as:",
  "opts": [
   "Analgesics",
   "Antibiotics",
   "Antiprotozoals",
   "Anthelmintics"
  ]
 },
 {
  "n": 25,
  "stem": "The field diagnostic test for mastitis that is based on the detection of leucocytosis in milk is termed as:",
  "opts": [
   "AGID",
   "CMT",
   "Udder test",
   "Milk ring test"
  ]
 },
 {
  "n": 26,
  "stem": "The vitamin that is closely associated with infertility in animals is:",
  "opts": [
   "Vitamin B12",
   "Vitamin C",
   "Vitamin D",
   "Vitamin A"
  ]
 },
 {
  "n": 27,
  "stem": "A farmer reports to you that his cow has been bellowing repeatedly in spite of recent artificial insemination. The cow is reportedly displaying signs of nymphomania with frequent attempts to mount on other animals. On rectal palpation, a thumb-sized cyst could be felt on the right ovary. What would be your choice of drug to treat such case:",
  "opts": [
   "Prostaglandin (PGF2α)",
   "Buserelin acetate (Receptal)",
   "Oxytocin",
   "Estrogen"
  ]
 },
 {
  "n": 28,
  "stem": "All of the following fish species were introduced into Bhutan except:",
  "opts": [
   "Common Carp",
   "Brown Trout",
   "Rainbow Trout",
   "Golden Mahaseer"
  ]
 },
 {
  "n": 29,
  "stem": "Metabolic acidosis results from the excessive ingestion of:",
  "opts": [
   "Starch-rich grains",
   "Fruits",
   "Root crops",
   "All of the above"
  ]
 },
 {
  "n": 30,
  "stem": "For treatment of Bovine Enzootic Haematuria (Brackern fern poisoning) in cattle, we normally first dose the cattle with sodium acid phosphate at least 4 hours before giving hexamine as urinary antiseptic.This is done to:",
  "opts": [
   "To kill the microbes in the urinary tract",
   "To alkalise the urine",
   "To acidify the urine",
   "No specific action as such ---------------------------------------------------------------------------------------------------------------------"
  ]
 }
]"""

KEY = {
    2: ("c", "A female cat giving birth is queening (bitch = whelping, ewe/ goat = lambing/ kidding)."),
    4: ("d", "'Measly beef' is beef containing the cysticerci (metacestodes) of Taenia saginata."),
    6: ("a", "Eupatorium adenophorum (Ageratina adenophora, crofton weed) causes a chronic lung disease (pneumotoxicity) in horses."),
    8: ("a", "Bracken fern (ptaquiloside) causes enzootic haematuria in cattle - blood in the urine from bladder lesions."),
    10: ("c", "H7N9 avian influenza has never been reported in Bhutan; H5N1, IBD and lymphoid leukosis have been."),
    11: ("c", "Sodium bicarbonate (an alkalinising agent) neutralises rumen and systemic acidosis."),
    14: ("b", "Coenurus cerebralis is the larva of Multiceps multiceps (Taenia multiceps) of dogs; it causes gid (coenurosis)."),
    15: ("a", "'One World, One Health' is the concept that links human, animal and environmental health for zoonoses control."),
    17: ("c", "H5N1 is highly pathogenic in poultry (clinical disease, high mortality) while H7N9 is low pathogenic in poultry and largely silent; both are influenza type A and H5N1 kills humans."),
    19: ("c", "Rouleaux (stacking of red cells) is marked in horse blood."),
    20: ("d", "A clutch is a series of eggs laid by a hen on consecutive days before a pause day."),
    21: ("b", "M'Fadyean's reaction: polychrome methylene blue shows blue bacilli with a pink capsular material in blood smears."),
    23: ("c", "5 mg/kg x 250 kg = 1250 mg of fenbendazole; a 25% powder holds 250 mg per g, so 1250/250 = 5 g."),
    24: ("c", "Buparvaquone, quinapyramine and diminazene are antiprotozoal drugs (theileriosis, trypanosomosis, babesiosis)."),
    26: ("d", "Vitamin A deficiency is closely linked with infertility, abortion and retained placenta."),
    27: ("b", "Nymphomania with a follicular cyst is treated with GnRH (buserelin) which causes luteinisation/ ovulation; PGF2alpha is for luteal cysts."),
    28: ("d", "Golden mahseer (Tor putitora) is native to Bhutan's rivers; carp and trout were introduced."),
    30: ("c", "Sodium acid phosphate acidifies the urine, because hexamine releases formaldehyde (the urinary antiseptic) only in acid urine."),
}
T = TOPIC
saq6 = lambda *a, **k: saq(*a, marks=6, **k)
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "Which of the following is the causative agent of bovine mastitis that is typically contagious and spreads at milking?", ["Streptococcus agalactiae", "Escherichia coli", "Clostridium tetani", "Salmonella gallinarum"], "a",
            "Streptococcus agalactiae (like Staphylococcus aureus) lives in the udder and spreads from cow to cow during milking; E. coli is an environmental pathogen."),
    new_mcq(2, T, "The virus that causes foot and mouth disease belongs to the family", ["Picornaviridae", "Herpesviridae", "Paramyxoviridae", "Rhabdoviridae"], "a",
            "FMD virus is an Aphthovirus in the family Picornaviridae; rabies is a Rhabdovirus and Newcastle disease a Paramyxovirus."),
    new_mcq(3, T, "Cattle become infected with liver fluke when they swallow the infective stage of Fasciola, called the", ["Metacercaria", "Miracidium", "Redia", "Egg"], "a",
            "Fasciola eggs hatch to miracidia, develop in Lymnaea snails and leave as cercariae that encyst as metacercariae on grass; the metacercaria is the infective stage for cattle."),
    new_mcq(4, T, "Rabies vaccines used for dogs in routine control programmes are mainly", ["Inactivated cell-culture vaccines", "Live bacterial vaccines", "Toxoids", "Autogenous vaccines"], "a",
            "Modern animal rabies vaccines are inactivated tissue (cell) culture vaccines; they are safe and give protection for a defined period after a booster schedule."),
    new_mcq(5, T, "Poisoning of cattle by Lantana camara mainly causes", ["Liver damage with photosensitisation and jaundice", "Haematuria", "Acute respiratory failure", "Bone fractures"], "a",
            "Lantana toxins (lantadenes) damage the liver and block bile flow, causing jaundice and photosensitisation of unpigmented skin."),
    new_mcq(6, T, "In acute rumen acidosis (grain overload) the rumen pH falls mainly because of accumulation of", ["Lactic acid", "Ammonia", "Methane", "Bicarbonate"], "a",
            "Rapid fermentation of starch by Streptococcus bovis and lactobacilli produces large amounts of lactic acid, so pH falls below 5."),
    new_mcq(7, T, "Which of the following is an anthelmintic of the benzimidazole group?", ["Albendazole", "Ivermectin", "Levamisole", "Diminazene"], "a",
            "Albendazole, fenbendazole and oxfendazole are benzimidazoles; ivermectin is a macrocyclic lactone, levamisole an imidazothiazole and diminazene an antiprotozoal."),
    saq6(1, T, """A jersey cross cow at Rama village, Chang geog, shows diarrhoea, off-feed, weakness and bottle-jaw (oedema in the inter-mandibular region). Faecal samples tested at the NCAH laboratory showed 900 eggs per gram (EPG) of Fasciola.
a) Diagnose the condition shown by the animal. (1 mark)
b) What will be your line of treatment, including the drug(s) and dose(s)? (2.5 marks)
c) What advice would you give the farmer to prevent and control the disease in the other animals in the herd? (2.5 marks)""",
        [("a) Chronic fascioliasis (liver fluke disease) with hypoproteinaemia causing bottle jaw", 1),
         ("b) Flukicide: triclabendazole 10-12 mg/kg orally (kills immature and adult flukes) or oxyclozanide 15 mg/kg/ closantel 10 mg/kg/ albendazole 10 mg/kg (adults); supportive: good feed, iron/ vitamin B12 and minerals, treat anaemia", 2.5),
         ("c) Treat all in-contact animals and repeat dosing; strategic deworming (spring and autumn); fence off/ drain marshy pastures, snail control; avoid grazing wet land; clean water, stall-feed harvested and dried fodder; manure management; faecal egg counts", 2.5)],
        """a) The signs (diarrhoea, loss of appetite, weakness, bottle jaw) with 900 eggs per gram of Fasciola in the faeces indicate chronic fascioliasis (liver fluke disease). The adult flukes in the bile ducts cause anaemia and low blood protein (hypoproteinaemia), which produces the bottle-jaw oedema.
b) Treatment: give a flukicide - triclabendazole at 10-12 mg/kg body weight orally, which acts on both immature and adult flukes; alternatives against adult flukes are oxyclozanide (15 mg/kg), closantel (10 mg/kg) or albendazole (10 mg/kg). Support the cow with good-quality feed, minerals, haematinics (iron, vitamin B12) and fluids if she is dehydrated. Repeat the faecal examination after 3-4 weeks.
c) Advice to the farmer: treat all animals in the herd and repeat treatment as advised; deworm strategically (for example before and after the rainy season); do not graze animals on marshy, waterlogged pastures and fence off or drain such areas; control the lymnaeid snail intermediate host; give clean drinking water from troughs, not ponds; feed hay or fodder harvested from fluke-free land; keep new animals separate and treat them before mixing; and have the farm's faecal egg counts checked regularly."""),
    saq6(2, T, """Several stray dogs of various ages in Mongar town are off-feed and show muco-purulent oculo-nasal discharges and bi-phasic fever. Three pups have pustules on the inner abdomen and one pup shows fits and muscle twitching (chorea).
a) What is your tentative diagnosis? (1.5 marks)
b) Outline the line of treatment, including the drug(s) and dosage. (2 marks)
c) How would you ensure that the disease does not spread to other dogs, including pets, in the town? (1.5 marks)
d) Comment on the type of vaccine and the vaccination schedule to prevent this disease in pet dogs of Mongar. (1 mark)""",
        [("a) Canine distemper (canine distemper virus; respiratory, skin pustules and nervous forms)", 1.5),
         ("b) No specific antiviral: supportive and symptomatic - broad-spectrum antibiotic for secondary infection (e.g. amoxicillin-clavulanate 12.5-20 mg/kg twice daily or enrofloxacin), fluids, vitamins, anticonvulsant (diazepam 0.5 mg/kg/ phenobarbital 2-3 mg/kg) for fits, clean eyes and nose", 2),
         ("c) Isolate sick dogs, disinfect, restrict movement of dogs, vaccinate in-contact and pet dogs, stray dog management, avoid contact with sick dogs, report to authorities", 1.5),
         ("d) Modified live canine distemper vaccine (usually combined DHPP): puppies at 6-8 weeks, boosters every 3-4 weeks until 16 weeks, booster at 1 year, then every 1-3 years", 1)],
        """a) Tentative diagnosis: canine distemper. The bi-phasic fever, oculo-nasal discharge, pustules on the abdomen of pups and later nervous signs (chorea, fits) are characteristic of canine distemper virus infection.
b) There is no specific antiviral drug, so treatment is supportive and symptomatic: a broad-spectrum antibiotic to control secondary bacterial infection (amoxicillin-clavulanate 12.5-20 mg/kg twice daily, or enrofloxacin 5 mg/kg daily); intravenous or subcutaneous fluids for dehydration; vitamins B-complex and C and good nursing; cleaning of eyes and nose; anticonvulsant for fits (diazepam 0.5 mg/kg, or phenobarbital 2-3 mg/kg); and an antipyretic if needed. Prognosis is poor once nervous signs appear.
c) Isolate sick dogs and keep them away from healthy ones; disinfect premises (the virus is easily killed by common disinfectants); restrict movement and mixing of dogs; vaccinate all in-contact and healthy pet dogs; manage the stray dog population (catch, vaccinate); and inform the municipal authority and dog owners about hygiene and the need for vaccination.
d) Use a modified live canine distemper vaccine, usually in a combined vaccine (distemper, hepatitis, parvovirus, parainfluenza). Puppies are vaccinated at 6-8 weeks with boosters every 3-4 weeks until 16 weeks of age, a booster at one year and then every one to three years."""),
    saq6(3, T, """At the National Jersey Breeding Centre, Samtse, where cows are machine-milked twice a day, the incidence of clinical and sub-clinical mastitis is above 25%.
a) How do you differentiate clinical mastitis from sub-clinical mastitis clinically? (1 mark)
b) List the possible factors and aetiological agents that could contribute to mastitis in such organised farms. (2.5 marks)
c) List the general preventive measures the farm management could use to prevent such high incidence of mastitis in future. (2.5 marks)""",
        [("a) Clinical: visible abnormal milk (clots, flakes, blood, watery) and/ or signs in the udder (heat, swelling, pain, hardness) +/- fever; sub-clinical: udder and milk look normal, detected only by tests (CMT, somatic cell count, culture)", 1),
         ("b) Agents: Staphylococcus aureus, Streptococcus agalactiae/ uberis/ dysgalactiae, E. coli, Klebsiella, Mycoplasma, Corynebacterium, fungi. Factors: faulty milking machine (vacuum, liners), poor milking hygiene, no teat dipping, dirty/ wet housing and bedding, teat injuries, high yielding cows, dry-period infections, stress, poor nutrition, infected cows as reservoir, poor milker hygiene", 2.5),
         ("c) Regular maintenance and testing of milking machine, pre- and post-milking teat dipping, wash hands, milk infected cows last, dry-cow therapy, regular CMT screening, culture and treatment, cull chronic cases, clean dry housing, balanced diet (vitamin E, selenium), record keeping, training of milkers, isolate infected cows", 2.5)],
        """a) In clinical mastitis the milk is visibly abnormal (clots, flakes, watery or blood-stained) and the udder may be hot, swollen, painful and hard, sometimes with fever and loss of appetite. In sub-clinical mastitis both the udder and the milk look normal, so it is recognised only by tests such as the California Mastitis Test, somatic cell count or milk culture, but milk yield and quality fall.
b) Causes: contagious pathogens (Staphylococcus aureus, Streptococcus agalactiae, Mycoplasma, Corynebacterium bovis) and environmental pathogens (Streptococcus uberis and dysgalactiae, Escherichia coli, Klebsiella, fungi and yeasts). Contributing factors on an organised farm: faulty milking machines (wrong vacuum level, worn liners, pulsation faults), poor milking routine and hygiene of milkers, no teat dipping, over-milking, dirty, wet or crowded housing and bedding, teat injuries, dry-period infections, high-yielding cows and stress, poor nutrition (vitamin E, selenium), infected cows acting as a reservoir, and poor record keeping.
c) Prevention: regular servicing and checking of milking machines; strict milking hygiene - washing hands and udders, pre- and post-milking teat dipping, individual towels; milking infected cows last; regular California Mastitis Test or somatic cell counts and culture, with early treatment of clinical cases; dry-cow therapy; culling chronic cases; clean, dry bedding and well-drained housing; balanced feeding; isolation of infected animals and new arrivals; training of milkers and keeping records of cases."""),
    saq6(4, T, """At a layer farm at Samtenling, Sarpang, birds aged 5 weeks show droopiness, ruffled feathers, whitish diarrhoea (soiled vents) and off-feed. Post-mortem shows petechial haemorrhages on the breast and thigh muscles and a swollen, haemorrhagic bursa of Fabricius. The farmer bought new drinkers from a local supplier four days before the first sick bird.
a) What is your tentative diagnosis? (1.5 marks)
b) What samples and tests would be most appropriate to confirm the disease? (2 marks)
c) What immediate control measures would you advise the farmer? (1.5 marks)
d) Comment on the vaccination schedule for this disease in a layer farm. (1 mark)""",
        [("a) Infectious bursal disease (Gumboro disease); virus brought in with contaminated drinkers/ fomites", 1.5),
         ("b) Samples: bursa of Fabricius, spleen, (cloacal swab), paired sera; tests: histopathology (bursal necrosis/ lymphoid depletion; 10% formalin), antigen detection (AGID, ELISA), RT-PCR, virus isolation, serology (ELISA/ AGID)", 2),
         ("c) Isolate and cull/ dispose dead birds (burn/ bury), stop movement of birds, people and equipment, disinfect (formalin, iodophor) the drinkers and house, supportive care (electrolytes, vitamins, good feed), antibiotics for secondary infection, report to livestock office", 1.5),
         ("d) Live intermediate vaccine in drinking water at about 10-14 days, repeat/ booster at 21-28 days (timed by maternal antibody level); for layers, an inactivated oil-emulsion booster before lay (about 16-18 weeks) to protect chicks via maternal antibody", 1)],
        """a) Tentative diagnosis: infectious bursal disease (IBD, Gumboro disease). The age (3-6 weeks), whitish diarrhoea, haemorrhages in the thigh and breast muscles and an enlarged, haemorrhagic bursa of Fabricius are typical. The virus is very stable and was probably brought in on the newly bought drinkers (fomite).
b) Samples: bursa of Fabricius (fresh and in 10% formalin), spleen, and paired blood serum samples; whole dead birds can be sent to the National Centre for Animal Health. Tests: histopathology of the bursa (necrosis and loss of lymphoid cells), antigen detection by agar gel immunodiffusion or ELISA, RT-PCR for the virus genome, virus isolation if facilities exist, and serology (ELISA) for antibodies.
c) Control: stop movement of birds, people and equipment; remove and burn or deep-bury dead birds; clean and disinfect the house, drinkers and equipment (formalin, iodophors, hypochlorite); do not use the contaminated drinkers; give supportive treatment (electrolytes, vitamins, soluble feed, antipyretic) and antibiotics for secondary infection; and report to the livestock office. There is no specific antiviral drug.
d) Vaccination: live (intermediate) IBD vaccine in drinking water at about 10-14 days of age, with a booster 2-3 weeks later, the date depending on the level of maternal antibodies; layer and breeder flocks also receive an inactivated oil-emulsion vaccine before the start of lay (about 16-18 weeks) so that the chicks are protected by maternal antibodies."""),
]
C1 = """Question 1: Setting up a poultry layer farm (location and housing)
To reduce the negative trade balance, the government launched the economic stimulus plan (ESP) with about Nu 5 billion to be injected into the economy. The Department of Livestock facilitates the setting up of livestock farms under the ESP, so as to contribute to self-sufficiency in livestock products and alleviate poverty, especially in rural areas. Farmers can get funds through the Business Opportunity and Information Centre (BOIC) at very low interest. As the newly appointed Veterinary Officer at Lhuentse Dzongkhag you are approached by farmers who want technical advice on their proposals to set up poultry layer farms (500-1000 bird capacity). You have to review and analyse all technical requirements for setting up and operating a poultry layer farm so the farmers understand them before they decide to venture into the business. In this context answer the following questions."""
C2 = C1.replace("Question 1: Setting up a poultry layer farm (location and housing)", "Question 2: Setting up a poultry layer farm (inputs, biosecurity and vaccination)")
C3 = C1.replace("Question 1: Setting up a poultry layer farm (location and housing)", "Question 3: Setting up a poultry layer farm (brooding and common diseases)")
FMD = """Question 4: Foot and mouth disease (vaccination and border control)
Foot and Mouth Disease (FMD) is one of the most economically important diseases in Bhutan; it affects cloven-footed domestic animals and has serious socio-economic implications. About 90% of Bhutanese livestock farmers rear cattle for their sustenance and income, so the government gives high importance to its prevention and control. As a veterinarian in the district veterinary hospital, you are required to lead the FMD prevention and control programme in the district in accordance with the National FMD control plan developed by the Department. In this context answer the following questions."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("vet2015", 1, T, C1, items=[
    it("1. Describe the factors to be considered in determining the location of a poultry farm.", 10,
       [("Site and land: well-drained, gently sloping, slightly raised, non-flood, enough area with room to expand, soil type, not near marshy land", 2),
        ("Isolation and biosecurity: away from other poultry farms, hatcheries, slaughter houses, markets, wildlife/ migratory bird areas and residential areas (at least 500 m-1 km), downwind of settlements", 3),
        ("Access: motorable road for feed, eggs and inputs, closeness to market, veterinary services, labour", 2),
        ("Services: reliable water (quality, quantity), electricity, drainage and waste disposal, climate (temperature, wind, rain), orientation of houses east-west, environmental clearance", 3)],
       """The factors to consider when choosing the location for a layer farm in Lhuentse are:
1. Land and site: a well-drained, raised or gently sloping site that does not flood or get waterlogged; firm soil; sufficient area for the planned houses with space for later expansion, a store, feed room, egg room, manure pit and staff quarters. Avoid marshy land, steep unstable slopes and landslide-prone areas.
2. Isolation and biosecurity: the farm should be away from other poultry farms, hatcheries, slaughter places, markets, garbage dumps, wetlands and migratory bird or wild bird habitats, and away from residential areas and roads with heavy poultry traffic - at least about 500 m to 1 km - and downwind of settlements so that smell and flies do not annoy neighbours.
3. Access: close to a motorable road for feed, chicks, eggs and manure transport, but not directly on a main road; near the egg market and the veterinary and extension services; and with available labour.
4. Water and power: a reliable supply of clean water of suitable quality (about 250-300 ml per bird per day or more in hot weather); electricity for lighting and pumps with a back-up plan.
5. Climate and orientation: moderate temperature, good natural ventilation and protection from strong winds, hail and heavy rain; houses oriented east-west so that sun does not enter the sides.
6. Environment and legal: drainage and manure/ waste disposal without polluting streams; clearance from the Dzongkhag, agriculture/ livestock and environment authorities."""),
    it("2. Describe the critical factors to be considered in building a deep litter system of housing, including floor space, design of house, ventilation, insulation and lighting.", 10,
       [("Floor space: layers about 1.5-2 sq ft (0.14-0.18 sq m) per bird in deep litter (about 5-6 birds per sq m); 500-1000 birds needs about 75-180 sq m; stocking density not too high", 2),
        ("Design: long axis east-west, width 7-9 m (max 10 m), length as needed, height 2.5-3 m at the eaves, 3.5-4 m ridge, low walls 0.3-0.5 m with wire mesh to the roof, concrete/ rat-proof floor raised 30-45 cm, litter 8-10 cm (rice husk, saw dust, wood shavings), roof with overhang", 3),
        ("Ventilation and insulation: open sides with wire mesh and curtains to adjust, ridge ventilation, roof insulated (thatch, bamboo, false ceiling) in cold Lhuentse winter, curtains, avoid draughts; ammonia low", 3),
        ("Lighting: 14-16 hours of light a day for layers (natural + artificial), about 1 W per sq ft/ 10 lux; gradual increase, no decrease; bulbs 2.5 m high", 2)],
       """A deep litter house for layers should be built as follows:
Floor space: about 1.5-2 square feet (0.14-0.18 m2) per layer, i.e. about 5-6 birds per square metre; for 500-1000 birds a house of about 75-180 m2 is needed. Over-crowding causes stress, cannibalism and disease.
Design: the long axis east-west; width not more than 9-10 m for good natural ventilation, length as required; height of about 2.5-3 m at the eaves; a low side wall (30-45 cm) with wire mesh above up to the roof; a raised, rat-proof concrete floor that is easy to clean; a gable roof with a good overhang to keep out rain (GCI sheet or other material); a covered verandah/ foot bath at the entrance; a litter depth of 8-10 cm (rice husk, wood shavings or saw dust) which is turned and kept dry.
Ventilation: open wire-mesh sides with adjustable curtains and a ridge opening so that hot air and ammonia escape without draughts.
Insulation: Lhuentse is cold in winter, so use roof insulation (false ceiling, thatch, straw or bamboo mats), side curtains and the sun-facing sides open in the day, to keep the temperature of about 18-24 C.
Lighting: layers need 14-16 hours of light a day (natural plus artificial); give about 10 lux (a 15-40 W bulb for every 10-12 m2, hung about 2-2.5 m above the floor); increase day length gradually and never reduce it during lay; use a timer."""),
]) + case("vet2015", 2, T, C2, items=[
    it("3. Describe the various inputs required, including equipment, for setting up a layer farm and their dimensions/ specifications/ spacing.", 10,
       [("Inputs: day-old/ point-of-lay pullets from good source, feed (chick, grower, layer), water, medicines/ vaccines, litter, disinfectants, labour, electricity, records", 3),
        ("Equipment (feeders): tube/ trough feeders about 10 cm (4 in) of feeder space per bird (1 hanging tube feeder of 25 cm diameter per 20-25 birds); drinkers: 2.5 cm per bird, 1 bell drinker per 50-60 birds or nipple 1 per 8-10 birds; nest boxes 1 per 5 hens, about 30 x 30 x 30 cm", 4),
        ("Brooder: brooder/ heater, hover or infrared bulb (about 1 W per chick), brooder guard 45 cm high 1.2-1.5 m diameter for 300 chicks, thermometer, curtains; others: egg trays, weighing scale, perches, foot bath, feed store, egg storage", 3)],
       """Inputs for a 500-1000 bird layer farm:
- Birds: day-old chicks or point-of-lay pullets from a reliable, disease-free source (about 10% extra for mortality).
- Feed: chick starter (0-8 weeks), grower (8-18 weeks) and layer mash with 16-18% protein and calcium; feed store; about 100-120 g per bird per day for layers.
- Water: clean drinking water, about 250 ml/ bird/ day; water tank.
- Health inputs: vaccines, dewormers, antibiotics, vitamins, disinfectants; litter material; records and egg trays.
Equipment and spacing: feeders - about 10 cm of linear feeder space per adult bird (or one hanging tube feeder of 30-40 cm diameter for 20-25 birds); drinkers - about 2.5 cm of linear trough space or one bell drinker for every 50-60 birds or one nipple for 8-10 birds, at back height of the birds; nest boxes - one for every four to five hens, about 30 cm x 30 cm x 30 cm, placed along the wall; perches optional; brooder - a hover or infrared lamp (about 1 W per chick, or 250 W lamp for 50-100 chicks), a brooder guard (cardboard or wire 45 cm high) with about 1.2-1.5 m diameter for 300 chicks; thermometer, curtains, foot bath at the door, weighing scale, egg trays and a clean egg storage room."""),
    it("4. What biosecurity and sanitary measures would you recommend to prevent occurrence of diseases in the farm? Also comment on the vaccination schedule you would recommend for a layer farm.", 10,
       [("Biosecurity: restrict visitors and vehicles, foot bath, change clothes, fenced farm, bird/ rodent/ wild bird proof, all-in-all-out, separate age groups, quarantine of new birds, no sharing of equipment, clean feed and water, proper disposal of dead birds and manure, dog/ cat control", 4),
        ("Sanitation: cleaning and disinfection between batches (formalin, iodophor), litter management, fumigation, vermin control, record keeping, regular health monitoring, early reporting", 2),
        ("Vaccination: Marek's day 1 (hatchery); Newcastle disease (Lasota/ B1) day 5-7, 3-4 weeks, then booster at 8-10 weeks and killed vaccine before lay at 16-18 weeks and every 3 months; IBD at day 10-14 and 21-28; fowl pox 8-10 weeks; (infectious bronchitis); deworming", 4)],
       """Biosecurity and sanitary measures: put the farm behind a fence with a single entrance and a foot bath or disinfectant mat; allow only essential visitors and vehicles, who must change clothes and boots; do not allow staff to keep other birds; make houses bird-, rodent- and wild-animal-proof and control flies, dogs and cats; follow the all-in-all-out system and keep chicks, growers and layers separate; quarantine and examine any new birds; do not share equipment with other farms; provide clean, chlorinated water and feed free of mould and storage pests; collect and dispose of dead birds by burning or deep burial, compost manure properly; clean and disinfect houses and equipment between flocks and leave the house empty for at least 2 weeks; manage litter to keep it dry; keep records of mortality, feed and production; monitor the flock and report unusual deaths early to the veterinary office.
Vaccination schedule (to be confirmed with the local veterinary office): Marek's disease vaccine at day one (hatchery); Newcastle disease (F1/ Lasota) at day 5-7, a second dose at 3-4 weeks and a booster at 8-10 weeks, with a killed oil-emulsion vaccine before the start of lay (16-18 weeks) and boosters every 3-4 months; infectious bursal disease at day 10-14 with a booster at 21-28 days; fowl pox at 8-10 weeks; and deworming and coccidiosis control as needed."""),
]) + case("vet2015", 3, T, C3, items=[
    it("5. Artificial brooding is a vital component of any organised poultry farm. Describe how you will prepare the brooder house before the arrival of the day-old chicks.", 10,
       [("Clean and disinfect: remove old litter, wash, scrub and disinfect (e.g. formalin/ iodophor), repair, fumigate, leave empty for 2 weeks, control rodents and insects", 3),
        ("Prepare litter 5-8 cm deep of dry husk/ shavings, brooder guard, curtains, spread paper", 2),
        ("Equipment: place brooder/ heater 2 days before, check temperature (about 32-35 C at chick level on day 1, reduce 3 C per week), feeders (chick trays) and drinkers with warm water, light, thermometer, foot bath", 3),
        ("Pre-heat house for 24-48 hours, get vaccines and medicines ready, records; chicks placed and observed (spread of chicks shows comfort)", 2)],
       """Preparing the brooder house: (1) Remove all old litter and dust, scrub the floor, walls, roof and equipment with detergent, wash and let dry, then disinfect with a suitable disinfectant (formalin, iodophor or quaternary ammonium); fumigate if possible and leave the house empty for about two weeks; control rats and insects; repair broken wire, doors and curtains. (2) Spread 5-8 cm of clean, dry litter (rice husk or wood shavings) and cover it with paper for the first days. (3) Put up the brooder guard (about 45 cm high, a circle of 1.2-1.5 m for 300 chicks) and curtains to prevent draughts. (4) Install the heater/ hover or infrared lamps 48 hours before arrival and pre-heat the house so that the temperature at chick level is 32-35 C on day one (reduced by about 3 C a week), with about 60-70% humidity; place thermometers. (5) Place chick feeders (trays, newspaper) and small drinkers with clean water (add glucose and vitamins), enough space for each chick; give 23 hours of light for the first days. (6) Set up the foot bath, keep vaccines, medicines and record sheets ready. After placing the chicks, watch their distribution: huddling means cold, scattering to the edge means hot."""),
    it("6. Describe the clinical signs, post mortem lesions and prevention measures for coccidiosis and Newcastle disease.", 10,
       [("Coccidiosis (Eimeria): clinical - bloody or brown diarrhoea (caecal), droopiness, ruffled feathers, poor growth, high mortality in 3-8-week-old chicks; PM: thickened caeca filled with blood/ cheesy core (E. tenella), thickened ballooned intestine with petechiae/ pale areas; prevention: dry litter, good hygiene, coccidiostats (amprolium/ toltrazuril) in feed or water, vaccines, avoid overcrowding", 5),
        ("Newcastle disease: clinical - sudden death, greenish watery diarrhoea, respiratory distress (gasping, cough), nervous signs (twisting of neck, paralysis), drop in egg production; PM: haemorrhagic lesions at the proventriculus tips and intestinal (caecal tonsil) lesions, tracheal haemorrhages; prevention: vaccination (Lasota/ B1, killed vaccine), biosecurity, quarantine, report outbreaks", 5)],
       """Coccidiosis (caused by Eimeria species) - clinical signs: mainly in chicks 3-8 weeks old - droopiness, ruffled feathers, huddling, loss of appetite and poor growth, blood-stained or brown watery diarrhoea (soiled vents), pale comb from anaemia, and deaths. Post-mortem lesions: in caecal coccidiosis (E. tenella) the caeca are swollen, filled with blood and later with a cheesy core; in the small intestine (E. necatrix, E. maxima) there is thickening, ballooning, petechial haemorrhages and white spots, with mucus and blood in the intestinal content. Prevention: keep litter dry and clean, avoid overcrowding and wet drinkers, all-in-all-out management, give a coccidiostat in feed or water (e.g. amprolium, toltrazuril as per label), use coccidiosis vaccines where available, good nutrition and treat early with anticoccidials.
Newcastle disease (a paramyxovirus) - clinical signs: sudden deaths, greenish-white watery diarrhoea, gasping, coughing and nasal discharge, drowsiness, swollen eyelids, nervous signs (twisting of the neck, paralysis, circling), and a sharp drop in egg production with soft-shelled eggs. Post-mortem lesions: haemorrhages at the tips of proventricular glands, haemorrhagic and necrotic ulcers in the intestine and caecal tonsils, tracheal haemorrhages and congestion. Prevention: regular vaccination (Lasota/ B1 live vaccines and killed oil-emulsion booster), strict biosecurity and quarantine, no contact with wild or backyard birds, and prompt reporting of outbreaks with disposal of dead birds."""),
]) + case("vet2015", 4, T, FMD, items=[
    it("1. Recommend a vaccination schedule for the prevention of FMD in cattle at the National Jersey Breeding Centre, Samtse, using the oil-adjuvant trivalent FMD vaccine (Raksha Ovac) produced by Indian Immunologicals.", 10,
       [("Vaccine: inactivated trivalent (O, A, Asia 1) oil adjuvant; dose 2 ml (check label) deep intramuscular, store 2-8 C, do not freeze", 3),
        ("Schedule: calves primary at 3-4 months (or about 4 months), booster 3-4 weeks later, then six-monthly boosters (or per label) to all animals (cows, bulls, heifers); whole herd vaccinated at the same time; pregnant animals can be vaccinated", 4),
        ("Good practice: cold chain, one needle per animal, records and tags, healthy animals only, serological check of response (NSP/ SPCE), vaccination before the high-risk season, biosecurity at farm", 3)],
       """I would use the oil-adjuvant inactivated trivalent vaccine (types O, A and Asia 1; Raksha Ovac) according to the manufacturer's label and the National FMD control plan: dose about 2 ml per animal by deep intramuscular injection (check the label for the volume for cattle), kept at 2-8 C and never frozen, shaken before use, one sterile needle for each animal.
Schedule: vaccinate the whole herd at the same time - calves for the first time at about 3-4 months of age (earlier if maternal antibody is low), with a booster 3-4 weeks after the first dose, then revaccinate every six months (as recommended for oil-adjuvant vaccine in endemic areas) so that antibody titres stay protective; adult cows, heifers and bulls are vaccinated twice a year; time one round before the high-risk season. All animals must be identified and the dates recorded; only healthy animals are vaccinated; new arrivals are quarantined and vaccinated; the cold chain must be kept; and antibody response can be checked by serology (SPCE) a month after vaccination. Biosecurity (restricting visitors, disinfecting vehicles) should continue alongside vaccination."""),
    it("2. As per research by NCAH Serbithang, FMD is more prevalent in sub-districts bordering India and in districts where cattle migration is very active. What could be the possible reasons for this, and what preventive measures do you recommend to mitigate this issue?", 10,
       [("Reasons: porous border and illegal/ uncontrolled movement of cattle and animal products from India (where FMD is endemic), migratory herds (transhumance, winter grazing in southern foothills, mixing of herds with Indian stray cattle), common grazing and water points, low immunity/ poor vaccine coverage, trade and markets, contact with infected animals/ vehicles, limited quarantine", 5),
        ("Preventive measures: vaccination of border and migratory herds (ring vaccination), vaccination before migration, check posts and quarantine, movement permit and health certificate, surveillance and early reporting, awareness, cross-border coordination with Indian authorities, controlled grazing, disinfection, ban on import of animals from infected areas, fencing", 5)],
       """Possible reasons: Bhutan's southern border with India is long and porous, and FMD is endemic in the neighbouring Indian states, so infected cattle and their products can cross by natural or illegal movement; stray and village cattle from India mix with Bhutanese cattle at common grazing and watering points; in districts with cattle migration (transhumance - herds moved seasonally between high and low altitude pastures and in the southern foothills in winter) animals from many herds mix, share pasture, water and shelters, and carry the virus from one place to another; vaccination coverage and herd immunity may be low in migratory and border herds; markets and trade, vehicles and people also carry the virus; and quarantine and surveillance at border points is limited.
Recommended measures: strengthen vaccination of border-area and migratory herds (including ring vaccination and vaccinating before the animals move); control of animal movement with check posts, movement permits and health certificates and quarantine of imported or returning animals; stricter control of illegal import and of animal products from infected areas; active surveillance and quick reporting and response to outbreaks; farmer awareness about reporting and keeping sick animals separate; coordination with Indian veterinary authorities on joint vaccination and information sharing; controlled grazing and separate camps for migratory herds; and disinfection of vehicles and premises."""),
])
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions (answer any five)", "type": "short_answer", "count": 6, "marks_each": 6, "answer_any": 5},
    {"title": "Section B: Long answer questions (answer any TWO)", "type": "passage", "count": 4, "marks_each": 20, "answer_any": 2},
]
