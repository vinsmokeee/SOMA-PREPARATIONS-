"""ME Technical Paper III (Subject Specialisation Paper), OT Technology (Operation Theatre): NEW questions, batch 2.
Written by Claude (not from a real paper). 73 MCQs on topics batch 1 covers least: Spaulding classification and high-level
disinfection, airway devices and assessment, anaesthesia machine and breathing circuits, laparoscopy equipment, staplers, drains,
haemostasis, wound closure and dressings, skin grafts, stomas, urology and orthopaedic sets, basic life support, IV fluids and
blood products, PACU, surgical team roles and OT management. Every item is new, flagged for editors, no past-paper appearance.
Numeric facts were web-checked (search summaries only; pages not opened): CDC high-level disinfection, WHO hand hygiene,
WHO SSI hair removal, AHA 2020 BLS, Mallampati. Sources are in each question's ai_review.issues. Own words. Please check keys.
"""

import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, new_mcq = _c["RUBRIC"], _c["STANDARD"], _c["new_mcq"]

BATCH = "ME Paper III (Technical, OT Technology): new questions, batch 2"
GROUP_TAG = "ottechnew2"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "occupational-therapy-technology"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "OT Technologist"
T = TOPIC

_SRC = {
 "SPAULD": "Source: CDC Guideline for Disinfection and Sterilization in Healthcare Facilities, Disinfection of Healthcare Equipment (Spaulding classification; OPA 12 minute high-level disinfection claim, 2.4% glutaraldehyde needs about 45 minutes at 25 C) https://www.cdc.gov/infection-control/hcp/disinfection-sterilization/healthcare-equipment.html (search summary; pages not opened)",
 "HH": "Source: WHO AFRO, Hand Hygiene Why, How and When brochure (handrub 20-30 seconds, soap and water 40-60 seconds) https://www.afro.who.int/sites/default/files/2017-06/Hand_Hygiene_Why_How_and_When_Brochure.pdf (search summary; pages not opened)",
 "HAIR": "Source: WHO Global Guidelines for the Prevention of Surgical Site Infection (2016), hair removal: clippers, never razors https://www.who.int/news-room/questions-and-answers/item/surgical-site-infections (search summary; pages not opened)",
 "CPR": "Source: AHA 2020 Guidelines for CPR and ECC, Part 3 adult BLS (rate 100-120/min, depth at least 5 cm, 30:2) https://cpr.heart.org/en/test-cpr-pages/cpr-and-ecc-guidelines-2020/executive-summary (search summary; pages not opened)",
 "MALL": "Source: StatPearls, Mallampati Score https://www.ncbi.nlm.nih.gov/books/NBK470477/ (search summary; pages not opened)",
}
# (stem, options (first is correct), explanation, source key or None)
_M = [
 ("In the Spaulding classification, an item that contacts intact mucous membranes, such as a flexible endoscope, is called:", ["semicritical, needing at least high-level disinfection", "critical, needing sterilisation only", "non-critical, needing only wiping", "environmental, needing no processing"], "Semicritical items touch mucous membranes or non-intact skin and need high-level disinfection or sterilisation.", "SPAULD"),
 ("In the Spaulding classification, a surgical scalpel that enters sterile tissue is:", ["a critical item that must be sterilised", "a semicritical item needing high-level disinfection", "a non-critical item needing low-level disinfection", "an item needing only soap and water"], "Instruments entering sterile tissue or the vascular system are critical items and must be sterile.", "SPAULD"),
 ("A blood pressure cuff and the OT table surface touching intact skin are classed as:", ["non-critical items needing cleaning or low-level disinfection", "critical items", "semicritical items", "items needing steam sterilisation"], "Items that touch only intact skin are non-critical.", "SPAULD"),
 ("Ortho-phthalaldehyde (OPA) is used in the OT and endoscopy unit as:", ["a high-level disinfectant for heat-sensitive instruments", "a skin antiseptic", "a floor cleaner", "a sterilising gas"], "OPA is a high-level disinfectant with a 12-minute claim in the US; it needs no activation.", "SPAULD"),
 ("A common drawback of glutaraldehyde in the OT is that it:", ["gives irritating vapour, so rooms need ventilation and staff protection", "cannot kill bacteria", "corrodes all steel", "must be heated to 100 degrees C"], "Glutaraldehyde vapour irritates eyes, skin and airway; closed containers and ventilation are needed.", "SPAULD"),
 ("Before any chemical high-level disinfection of an endoscope, the first step is to:", ["clean it thoroughly to remove organic matter", "soak it dry", "wipe the outside only", "autoclave it"], "Organic soil blocks the disinfectant, so cleaning always comes first.", "SPAULD"),
 ("After high-level disinfection of a flexible endoscope, the channels should be:", ["rinsed with clean water, flushed with alcohol and dried", "left wet and stored closed", "sealed in a plastic bag while damp", "wiped on the outside only"], "Residual moisture allows bacterial growth, so drying is essential before storage.", None),
 ("According to WHO hand hygiene teaching, an alcohol-based handrub should be rubbed in for about:", ["20 to 30 seconds", "2 to 3 seconds", "5 minutes", "10 minutes"], "WHO materials give 20-30 seconds for handrub and 40-60 seconds for washing with soap and water.", "HH"),
 ("Hands that are visibly soiled with blood should be cleaned by:", ["washing with soap and water", "alcohol handrub only", "wiping with a dry towel", "wearing a second glove"], "Visible soiling needs washing; handrub is for hands that are not visibly dirty.", "HH"),
 ("When hair at the surgical site must be removed, the method recommended by WHO is:", ["clipping, preferably with single-use heads, just before surgery", "shaving with a razor the night before", "chemical depilation in all patients", "plucking with forceps"], "Razors cause tiny skin cuts that raise infection risk; clippers are advised and only when hair interferes.", "HAIR"),
 ("The correct order for donning PPE before an infectious case is usually:", ["gown, mask, eye protection, gloves", "gloves, gown, mask, goggles", "goggles, gloves, gown, mask", "mask, gloves, goggles, gown"], "Standard teaching: gown, then mask, then eye protection, then gloves over the cuffs.", None),
 ("When taking off PPE after an infectious case, the item removed first is usually the:", ["gloves", "mask", "eye protection", "cap"], "The most contaminated item, the gloves, comes off first, then hand hygiene.", None),
 ("In the Mallampati assessment, the patient is asked to:", ["sit and open the mouth wide and put out the tongue", "lie flat and close the mouth", "bend the neck forward only", "hold the breath"], "The view of the palate structures with the mouth open and tongue out gives the class.", "MALL"),
 ("A Mallampati class IV means that, with the mouth open, the examiner sees:", ["only the hard palate", "tonsils, uvula and soft palate fully", "soft palate and uvula base", "the soft palate and most of the uvula"], "Class IV shows only the hard palate and predicts a difficult airway.", "MALL"),
 ("The Macintosh laryngoscope blade is:", ["curved, with its tip placed in the vallecula", "straight, lifting the epiglottis directly", "a fibre-optic scope", "a blade for children only"], "The curved blade tip goes into the vallecula to lift the epiglottis indirectly.", None),
 ("The Miller laryngoscope blade is:", ["straight and lifts the epiglottis directly", "curved and used in the vallecula", "a video-only device", "used only for nasal intubation"], "Miller blades are straight and are often used in infants.", None),
 ("A Guedel oropharyngeal airway is used to:", ["keep the tongue from blocking the airway in an unconscious patient", "bypass the larynx", "deliver oxygen to the stomach", "suction the lungs"], "It holds the tongue forward; it is used only in patients without a gag reflex.", None),
 ("An oropharyngeal airway of the correct size usually reaches from:", ["the corner of the mouth to the angle of the jaw", "the nose to the ear", "the chin to the sternum", "the lip to the umbilicus"], "Measuring from the incisors or mouth corner to the angle of the mandible gives the right length.", None),
 ("A laryngeal mask airway (LMA) is placed:", ["over the laryngeal inlet, without entering the trachea", "inside the oesophagus", "through the vocal cords", "through the nose into the stomach"], "The LMA sits over the larynx; it does not fully protect against aspiration.", None),
 ("A cuffed endotracheal tube cuff is inflated to:", ["seal the trachea and protect the airway from aspiration", "ventilate the stomach", "lock the tube to the tongue", "reduce oxygen flow"], "The cuff seals against the tracheal wall to stop leaks and aspiration of stomach contents.", None),
 ("The pilot balloon on an endotracheal tube indicates:", ["whether the cuff is inflated", "the tube length", "the tube diameter", "the oxygen flow"], "It is a small external balloon connected to the cuff.", None),
 ("Pre-oxygenation with 100% oxygen before induction is done to:", ["build an oxygen reserve in the lungs that delays desaturation during apnoea", "cool the lungs", "sterilise the airway", "raise carbon dioxide"], "Replacing nitrogen in the lungs with oxygen gives extra minutes before the oxygen level falls.", None),
 ("Sellick's manoeuvre is:", ["pressure on the cricoid cartilage to reduce regurgitation", "pressure on the abdomen", "head tilt for suction", "neck traction"], "Cricoid pressure compresses the oesophagus against the vertebra.", None),
 ("In the anaesthesia machine, a flowmeter is used to:", ["set the flow of each gas to the circuit", "measure the patient pressure", "heat the gas", "filter bacteria"], "Rotameters show the gas flow rates, in L/min, of oxygen, air and nitrous oxide.", None),
 ("Soda lime in the circle breathing system is used to:", ["absorb carbon dioxide from the exhaled gas", "add moisture only", "absorb oxygen", "release anaesthetic gas"], "It lets exhaled gas be rebreathed after CO2 removal; the colour change shows exhaustion.", None),
 ("A vaporiser on the anaesthesia machine is meant to:", ["add a controlled concentration of volatile agent to the fresh gas", "heat the patient", "measure ETCO2", "remove carbon dioxide"], "Agent-specific vaporisers give a set percentage of anaesthetic vapour.", None),
 ("A vaporiser should be filled with:", ["only the anaesthetic agent it is made for", "any volatile agent that is available", "water", "alcohol"], "Filling with the wrong agent changes the delivered concentration and is dangerous.", None),
 ("The Mapleson D (Bain) circuit is mainly:", ["a circuit without a CO2 absorber, needing enough fresh gas flow to prevent rebreathing", "a closed circle with soda lime", "a face mask only", "a circuit for suction"], "Mapleson circuits have no CO2 absorber, so fresh gas flow must wash out the exhaled gas.", None),
 ("A pre-use check of the anaesthesia machine should include:", ["a leak test of the breathing system and checking suction and backup oxygen", "only checking the power cable", "changing the drapes", "cleaning the floor"], "A daily check covers gas supply, leak test, vaporisers, alarms, suction and a backup self-inflating bag.", None),
 ("The self-inflating resuscitation bag (Ambu bag) is kept ready in the OT because:", ["it can ventilate the patient if the machine or gas supply fails", "it sterilises the airway", "it measures pulse", "it delivers anaesthetic gas"], "It works without a gas supply and is the backup for ventilation.", None),
 ("A Boyle's anaesthesia machine receives gas from:", ["cylinders or a central pipeline", "only the room air", "only a vaporiser", "a suction unit"], "Both are sources; the pipeline is preferred in a large hospital.", None),
 ("The pin index safety system on gas cylinders is designed to:", ["prevent a cylinder being connected to the wrong yoke", "measure pressure", "check purity", "open the valve"], "Pin positions differ for each gas, so a wrong cylinder will not fit.", None),
 ("Oil or grease must never be applied to an oxygen cylinder valve because:", ["it can ignite or explode in the presence of pressurised oxygen", "it blocks the flow", "it cools the gas", "it lowers the pressure"], "Oxygen supports fierce combustion with oil under pressure.", None),
 ("Sterile saline for irrigation in the OT should be:", ["warmed to about body temperature and used from a fresh container", "stored open on the table all day", "used cold from the fridge", "mixed with disinfectant"], "Warm fluid prevents heat loss; an opened bottle is discarded after the case.", None),
 ("Ringer's lactate is classed as:", ["a balanced crystalloid intravenous fluid", "a colloid", "a blood product", "a nutrition fluid"], "It contains sodium, potassium, calcium and lactate in near-plasma proportion.", None),
 ("Normal saline 0.9% contains:", ["sodium chloride in water", "glucose only", "potassium only", "albumin"], "It is an isotonic crystalloid with 154 mmol/L of sodium and chloride.", None),
 ("Packed red cells are given mainly to:", ["raise the haemoglobin and oxygen-carrying capacity", "replace clotting factors", "replace platelets", "give nutrition"], "Packed cells carry oxygen; plasma and platelets correct clotting.", None),
 ("Fresh frozen plasma is given to correct:", ["clotting factor deficiency", "low platelets", "low sodium", "low glucose"], "FFP contains clotting factors.", None),
 ("Blood products taken to the OT but not used should be:", ["returned promptly to the blood bank under the storage rules", "kept on the shelf for later", "warmed on a heater", "discarded in the sink"], "Blood left out beyond the time limit is unsafe and is wasted if not returned in time.", None),
 ("The first sign of a transfusion reaction in an anaesthetised patient may be:", ["unexplained fall in blood pressure, rash or bleeding from the wound", "a rise in blood glucose", "a calm pulse", "a normal temperature"], "Under anaesthesia the signs are masked; stop the transfusion and call for help.", None),
 ("The recommended adult CPR compression rate is:", ["100 to 120 per minute", "40 to 60 per minute", "60 to 80 per minute", "150 to 180 per minute"], "AHA 2020 gives 100-120/min.", "CPR"),
 ("In adult CPR the chest should be compressed to a depth of at least:", ["5 cm (2 inches), avoiding more than about 6 cm", "1 cm", "2 cm", "10 cm"], "AHA 2020 states at least 5 cm and not more than about 6 cm.", "CPR"),
 ("For adult CPR without an advanced airway the compression to ventilation ratio is:", ["30:2", "15:1", "5:1", "10:5"], "30 compressions then 2 breaths.", "CPR"),
 ("The position of the hands for adult chest compressions is on:", ["the lower half of the sternum", "the upper abdomen", "the left rib", "the neck"], "Heel of the hand on the centre of the chest, lower half of the sternum.", "CPR"),
 ("The crash cart in the OT should be:", ["checked regularly, sealed and kept in a known place", "locked away in the store", "used for other purposes", "kept empty"], "Emergency equipment must be ready; checks and seals show whether it has been used.", None),
 ("The Aldrete score or a similar score in the PACU is used to:", ["decide when a patient is ready to leave recovery", "choose the anaesthetic", "select the suture", "count the instruments"], "Scores of activity, breathing, circulation, consciousness and colour guide discharge from PACU.", None),
 ("The most common early problem in the recovery room is:", ["airway obstruction and breathing problems", "hair loss", "poor appetite", "foot pain"], "The tongue falling back, laryngospasm and sedation affect airway first.", None),
 ("In the recovery room, an unconscious patient is best placed in the:", ["recovery (lateral) position", "prone position with head hanging", "sitting upright with the neck bent", "Trendelenburg with the legs high"], "The lateral position keeps the airway clear and reduces aspiration.", None),
 ("Shivering after surgery is mainly prevented by:", ["keeping the patient warm", "giving cold fluids", "opening the windows", "removing blankets"], "Hypothermia raises oxygen use and shivering; active warming helps.", None),
 ("Surgical staplers (skin staplers) are used to:", ["close skin quickly with metal staples", "cut the bone", "remove sutures", "burn tissue"], "Skin staples are removed later with a staple remover.", None),
 ("A linear cutting stapler in bowel surgery:", ["cuts and staples tissue in one firing", "only measures length", "sterilises the bowel", "irrigates the wound"], "It places staggered staple rows and cuts between them.", None),
 ("Haemostatic agents such as oxidised cellulose (Surgicel) are used to:", ["help stop oozing from a raw surface", "close skin", "dissolve stones", "hold drapes"], "It forms a clot-supporting mesh on a bleeding surface and is absorbed.", None),
 ("Bone wax is used in surgery to:", ["control bleeding from cut bone", "seal the skin", "lubricate instruments", "polish a bone"], "It is a mechanical plug for bleeding cancellous bone.", None),
 ("A Redivac or closed suction drain works by:", ["gentle vacuum collecting fluid into a bottle", "pushing fluid into the wound", "heating the wound", "adding antibiotics"], "Negative pressure keeps the wound dry and measures the output.", None),
 ("A drain should be measured and its contents:", ["recorded, including the colour and volume", "ignored", "thrown into a general bin", "left uncovered on the floor"], "A rise in bloody output may signal bleeding.", None),
 ("A tissue adhesive (cyanoacrylate glue) is used for:", ["closing small clean skin wounds", "closing deep bowel wounds", "bone fixation", "replacing blood vessels"], "It is a topical skin closure for low-tension wounds.", None),
 ("A split-thickness skin graft consists of:", ["the epidermis and part of the dermis", "the full skin with the fat", "only the fat", "only the nerve"], "A full-thickness graft has the whole dermis.", None),
 ("A dermatome is a device used to:", ["harvest skin grafts of a set thickness", "dissect nerves", "remove cataracts", "inflate the abdomen"], "It cuts a thin, even slice of skin.", None),
 ("A colostomy is:", ["an opening of the colon on to the abdominal wall", "an opening of the stomach", "removal of the colon", "closure of the bladder"], "Faeces are diverted into a bag.", None),
 ("A tracheostomy tube is placed:", ["in the trachea through an opening in the neck", "in the stomach", "in the oesophagus", "in the bladder"], "It gives an airway below the larynx.", None),
 ("For continuous bladder irrigation after prostate surgery, the catheter needs:", ["three channels: drainage, balloon inflation and irrigation inflow", "one channel only", "no balloon", "a side hole in the tip only"], "A three-way catheter lets irrigation fluid run in while urine and clots drain out.", None),
 ("In a laparoscopic set-up, the camera should be white-balanced:", ["before insertion, against a white swab", "after the surgery", "only at night", "never"], "White balance gives correct colours.", None),
 ("In laparoscopic surgery, the trocar is used to:", ["make a port for instruments and the camera", "cut the skin only", "suture the wound", "drain the abdomen"], "A trocar and cannula give a sealed access port.", None),
 ("A common complication of the Veress needle or first trocar insertion is:", ["injury to bowel or vessels", "hair loss", "skin colour change", "dry mouth"], "Blind entry can injure bowel or major vessels.", None),
 ("The light source cable used in laparoscopy should not be placed:", ["on the drapes while the light is on, because it can burn them", "on the Mayo stand", "in the sterile hold", "near the monitor"], "Fibre-optic light generates enough heat at the tip to burn drapes or skin.", None),
 ("Before incision, a surgical pneumatic tourniquet should be applied over:", ["padding on the upper arm or thigh, with exsanguination first", "bare skin of the wrist", "the knee joint", "the neck"], "Padding protects skin; the limb is exsanguinated then inflated, and the time is recorded.", None),
 ("In orthopaedic surgery, a C-arm is used for:", ["real-time X-ray imaging during the operation", "sterilisation", "suction", "warming"], "It gives fluoroscopy of the bone alignment and implants.", None),
 ("A sterile drape for the C-arm is used to:", ["keep the sterile field when the machine passes over it", "block X-rays", "warm the beam", "cool the lamp"], "Drape covers the non-sterile arm.", None),
 ("In the OT, the circulating nurse or technician is:", ["non-sterile and gets supplies and records for the team", "scrubbed and handing instruments", "the anaesthetist", "the surgeon"], "The circulator works outside the sterile field.", None),
 ("The scrub person is responsible for:", ["setting up the sterile table and passing instruments", "controlling anaesthetic gas", "selecting patients", "writing the discharge note"], "The scrub person stays sterile and anticipates the surgeon's needs.", None),
 ("Before the first incision, the OT technician should confirm that:", ["all instruments, suction and diathermy are working", "the patient has walked", "the floor is wet", "the cap is off"], "Equipment must be ready to avoid delay.", None),
 ("Between two cases in the same OT, cleaning should include:", ["removing waste and linen and wiping the table and visibly soiled surfaces with disinfectant", "closing the OT for 24 hours", "fumigating with formaldehyde each time", "only changing the gloves"], "Turnover cleaning covers soiled and high-touch surfaces; sterility standards are not lowered for emergencies.", None),
 ("Maintaining an OT register or log records:", ["the patient, procedure, team and times for each case", "only the staff birthdays", "only the weather", "the menu"], "It gives traceability for audit and medico-legal needs.", None),
]
import random
def _mk(i, s, o, e, k):
    o = list(o); right = o[0]; random.Random(i * 7919 + 13).shuffle(o)
    return new_mcq(i + 1, T, s, o, "abcd"[o.index(right)], e, [_SRC[k]] if k else [])
Q = [_mk(i, *m) for i, m in enumerate(_M)]
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 50, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 3, "marks_each": 10, "answer_any": None},
    {"title": "Section B: Case study (answer either Case I or Case II)", "type": "passage", "count": 2, "marks_each": 20, "answer_any": 1},
]
