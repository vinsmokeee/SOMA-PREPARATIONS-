"""ME Technical Paper III (Subject Specialisation Paper), Conservator: NEW MCQs, batch 3 (part B).
135 new MCQs on documentation, collection care, disaster/pest/security management, museum ethics and management, and Bhutan heritage.
Written by Claude, not from a real paper; flagged for the conservator to check. Own words throughout.
Web facts (search summaries only, WebFetch not used): ICOMOS charters dates, Bhutan tentative list, Bhutan Textile Museum, deh-sho paper,
Movable Cultural Property Act 2005, UNESCO 2003 Convention (Bhutan ratified 2005).
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, new_mcq = _c["RUBRIC"], _c["STANDARD"], _c["new_mcq"]

BATCH = "ME Paper III (Technical, Conservator): new questions, batch 3"
GROUP_TAG = "consnew3m"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "conservator"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
PATTERN = STANDARD
TOPIC = "Conservator"
T = TOPIC

S_LUX = "Source: Canadian Conservation Institute, Agent of Deterioration: Light, Ultraviolet and Infrared https://www.canada.ca/en/conservation-institute/services/agents-deterioration/light.html"
S_MCP = "Source: UNESCO legislation listing for Bhutan (Moveable Cultural Property Act 2005) ; Department of Culture, Bhutan https://doc.gov.bt/"
S_TENT = "Source: UNESCO World Heritage Centre, Bhutan Tentative List (8 properties, none inscribed) https://whc.unesco.org/en/statesparties/BT"
S_ICH = "Source: UNESCO World Heritage Centre / ICH pages on Bhutan (2003 Convention ratified 2005; Dramtse Ngacham) https://ich.unesco.org/en/state/bhutan-BT"
S_TEX = "Source: Bhutan Textile Museum, opened 2001 (Royal Textile Academy), Thimphu https://en.wikipedia.org/wiki/Bhutan_Textile_Museum"
S_PAPER = "Source: Mandala Collections (Univ. of Virginia) and Jungshi Handmade Paper Factory notes on deh-sho paper from daphne and Edgeworthia bark https://mandala.library.virginia.edu/subjects/7359/overview/nojs"
OWN = "Written by Claude from general museum and conservation knowledge; for the conservator to check."

Q = []
_n = [0]
def M(stem, right, wrong, exp, src=None):
    _n[0] += 1
    i = _n[0]
    pos = (i * 3 + i // 4) % 4
    opts = list(wrong); opts.insert(pos, right)
    Q.append(new_mcq(f"b{i}", T, stem, opts, "abcd"[pos], exp, issues=[src] if src else [OWN]))

# ---- Documentation (30) ----
M("A unique number is written on a new object in the museum register on the day it enters the permanent collection. This number is called the:",
  "Accession number", ["Catalogue price code", "Loan reference only", "Exhibition label number"],
  "The accession number is the permanent, unique identifier given when an object is formally entered in the collection.")
M("Which of the following should be recorded in the accession register at the time of acquisition?",
  "Description of the object, source, date, method of acquisition and the accession number",
  ["Only the market price paid", "Only the name of the exhibition hall", "Only the name of the photographer"],
  "The register is the basic legal record, so it records what the object is, where it came from, when and how it came, and its number.")
M("A museum decides to permanently remove an object from its collection through a formal procedure. The record of this action is part of:",
  "Deaccessioning documentation", ["Condition reporting only", "Insurance renewal", "Exhibition planning"],
  "Deaccession is a formal, approved and documented process; the reasons, approval and method of disposal must be kept on file.")
M("Which is the most acceptable use of money received from the sale of a deaccessioned object, under most museum codes of ethics?",
  "To buy new acquisitions or to pay for direct care of the collection",
  ["To pay general running costs such as salaries", "To give a bonus to the director", "To repair the museum car park"],
  "Professional codes say that proceeds should be used only for the collection, such as acquisitions or direct care, not for general expenses.")
M("The history of ownership and custody of an object from its creation to the present is called its:",
  "Provenance", ["Accession", "Valuation", "Typology"],
  "Provenance is the ownership and location history, which is vital for establishing authenticity and legal title.")
M("A gap in an object's ownership history between 1933 and 1945 is a concern mainly because:",
  "It may indicate that the object was stolen or illegally taken and needs research before acquisition",
  ["It always proves that the object is a forgery", "It reduces the weight of the object", "It means the object cannot be photographed"],
  "Gaps in provenance in periods of conflict or looting are red flags and call for due diligence before acquiring.")
M("A registrar notices that an object returned from loan has a new chip that the lender's departure report did not show. The best next step is to:",
  "Photograph and document the damage, compare with both condition reports, and notify the lender and insurer promptly",
  ["Repair it secretly and say nothing", "Ignore it because the loan is over", "Remove the departure report from the file"],
  "Prompt, honest documentation against the two reports supports insurance claims and keeps the lender's trust.")
M("Which method is best for a condition report if text is hard to understand for non-specialist staff?",
  "Standardised terms and a diagram or photograph with the damage marked",
  ["Long free-style stories without drawings", "Only one-word descriptions such as 'bad'", "Verbal reports given by phone"],
  "Using agreed terms and marked images makes the report clear, comparable and useful over time.")
M("In a photographic record of a flat object such as a painting, which item should be included in the frame to help future users judge size and colour?",
  "A scale bar and a colour reference chart", ["A flower for decoration", "The photographer's hand", "A coloured cloth of any shade"],
  "A scale and a colour chart are standard in documentation photography so the image can be measured and colour checked.")
M("To reduce reflections and shadows when photographing a glossy thangka for the record, a photographer should preferably:",
  "Use two lights at 45 degrees on both sides of the object, or crossed polarisation",
  ["Use a single flash directly from the camera", "Photograph with the sun behind the camera at noon", "Use only the camera's built-in flash"],
  "Even, side lighting at an angle (or polarised light) avoids glare and uneven illumination in record photographs.")
M("For long-term storage of digital master images of collections, which file format is most generally preferred?",
  "Uncompressed or losslessly compressed TIFF", ["Heavily compressed low-quality JPEG only", "Screenshot in a slide presentation", "A scanned print stored as a phone message"],
  "TIFF is an open, widely supported lossless format and is standard for preservation masters; JPEG is used for access copies.")
M("The '3-2-1 rule' for protecting digital archive files means:",
  "Three copies, on two different types of media, with one copy kept offsite",
  ["Three servers, two passwords, one hour backup", "Three scanners, two cameras, one tripod", "Three years, two reviews, one report"],
  "Redundancy across media and locations protects digital collections from loss.")
M("Descriptive information about a digital file such as who created it, when and in what format is called:",
  "Metadata", ["Provenance bias", "Watermark", "Thumbnail"],
  "Metadata is data about data and is needed to find, understand and preserve digital records.")
M("Which of these is a purpose of using a controlled vocabulary (thesaurus) when cataloguing objects?",
  "To use consistent terms so that searches find all similar objects",
  ["To make records longer", "To avoid recording the maker's name", "To replace photographs"],
  "Agreed terms prevent the same thing from being called by several names and make retrieval reliable.")
M("A museum database record for an object is incomplete if it lacks the object's:",
  "Current location", ["Favourite colour", "Photographer's age", "Name of the registrar's school"],
  "Location control is a core part of documentation; staff must be able to find any object quickly.")
M("The best practice for marking an accession number directly onto a fragile object is to:",
  "Use a reversible method on a barrier layer in an inconspicuous place, or use a tag if marking is not suitable",
  ["Write it in permanent marker on the front", "Engrave it deeply on the surface", "Stick a strong adhesive label across the decoration"],
  "Marking should be reversible, discreet and not harm the object; tags or labels are used where marking is unsafe.")
M("An inventory (stock check) of a collection is mainly done to:",
  "Confirm that each object is present, in the recorded location and in sound condition",
  ["Increase the entry fee", "Select objects for sale", "Replace the conservator"],
  "Regular inventories verify location and condition and detect loss early.")
M("Which record is the best legal evidence that a museum owns an object?",
  "A signed transfer of title, such as a deed of gift, filed with the accession record",
  ["A verbal promise by the donor", "A photograph of the donor", "The exhibition label"],
  "Written transfer of title by a person with the right to give it is the base of legal ownership.")
M("A 'deed of gift' is a document that:",
  "Transfers ownership of an object from the donor to the museum, ideally with any conditions stated",
  ["Lends an object for one year", "Gives the museum the right to sell without limit", "Records only the storage address"],
  "It is the formal instrument by which a donor gives title; restrictions should be minimal and clearly written.")
M("A temporary deposit of an object with a museum, where the owner keeps title and can ask for it back, is best handled with:",
  "A written loan or deposit agreement", ["An oral agreement only", "An accession number", "A deaccession record"],
  "Loans do not change ownership, so they need written terms covering duration, care, insurance and return.")
M("An 'object entry form' is used when:",
  "A museum receives an object temporarily, for example for identification or loan, before any decision on acquisition",
  ["An object is sold at auction", "An exhibition closes", "A catalogue is printed"],
  "The entry form records the object, its owner, the reason for entry and the museum's responsibility from the first day.")
M("Which is a proper reason to keep documentation separate from the collection stores, with at least one copy offsite?",
  "A disaster that destroys the stores would not also destroy the records needed for recovery",
  ["It makes the collection look bigger", "It prevents visitors from asking questions", "It reduces the need for numbering"],
  "Records are essential for identification and insurance after a loss, so duplicates should be stored away from the collection.")
M("Which of these is a good practice for the paper accession register?",
  "Use archival-quality paper and permanent ink, make no erasures, and correct errors by a single line and a dated initial",
  ["Use pencil so it can be erased", "Tear out wrong pages", "Allow any visitor to write in it"],
  "Registers are permanent legal records; changes are made openly and traceably.")
M("In museum documentation, the term 'object history file' means:",
  "A file that collects all information on an object, including acquisition papers, research, treatment and exhibition records",
  ["A list of all museum visitors", "A record of salary payments", "The museum's lease agreement"],
  "The file brings together everything known about one object and is added to over time.")
M("A conservation treatment record should be kept mainly so that:",
  "Future conservators know what was done, with which materials, and can judge or reverse it",
  ["The object's value rises automatically", "Visitors can read it on the label", "The conservator can avoid supervision"],
  "Treatment documentation is an ethical requirement and is essential for later care.")
M("Before and after treatment photographs should be taken:",
  "Under the same lighting and camera position so that changes are comparable",
  ["Only after treatment", "With different cameras at random", "Only of the back"],
  "Consistent setup makes the comparison fair and shows the real effect of the treatment.")
M("Which of these best describes 'digital preservation'?",
  "Managing digital files and their formats, storage and access over time so they remain usable",
  ["Printing images on glossy paper", "Keeping files on one USB stick", "Deleting old files each year"],
  "Digital preservation requires regular checks, copies and migration, not just one-time storage.")
M("What is 'fixity checking' in a digital archive?",
  "Comparing checksums of files over time to detect corruption or unwanted change",
  ["Fixing broken doors in the archive room", "Selecting the cheapest hard disk", "Translating files to another language"],
  "A checksum changes if even one bit of a file changes, so periodic comparison shows damage.")
M("The practice of copying digital files to newer formats or media before the old ones become unreadable is called:",
  "Migration", ["Accession", "Fumigation", "Provenance research"],
  "Migration is an essential strategy because file formats and media become obsolete.")
M("An 'access copy' of a digital manuscript image differs from the 'master copy' in that the access copy is:",
  "A smaller, compressed copy for viewing and sharing, so that the master stays protected",
  ["The only copy that is kept", "Always larger than the master", "A paper print locked in the store"],
  "Users get lower-resolution copies and the high-quality master is kept for preservation.")
M("When a rare manuscript is being digitised, which handling rule is correct?",
  "Support the book in a cradle, open it only to the angle it allows, and avoid pressing it flat",
  ["Press it flat under glass to get a sharp image", "Hold it open by the spine with one hand", "Wet the pages to remove creases"],
  "Forcing a binding flat can break the spine and sewing; cradles and controlled opening protect it.")
# ---- Handling, packing, transport, storage (20) ----
M("Before moving any museum object, the first step is to:",
  "Plan the route and the place of arrival, and check the object's condition and weak points",
  ["Pick it up quickly by the handle", "Remove its accession number", "Ask a visitor to hold it"],
  "Planning and examining the object before lifting prevents most handling accidents.")
M("A heavy ceramic jar with two handles should be lifted by:",
  "Supporting the base with both hands, not by the handles or rim",
  ["Its handles only", "Its rim with one hand", "Its lid"],
  "Handles and rims are weak points; the weight should be carried from underneath.")
M("When carrying several small objects on a tray, the best practice is to:",
  "Pad each object in the tray so they cannot touch and carry one tray at a time",
  ["Stack objects on each other for speed", "Carry the tray with one hand while opening a door", "Wrap all objects together in one cloth"],
  "Preventing contact and carrying a manageable load limits knocks and falls.")
M("Cotton gloves are generally NOT recommended for handling smooth glass or ceramics because:",
  "They reduce grip and fingers feel less, which increases the risk of dropping",
  ["Cotton damages glass chemically", "They are too expensive", "They carry static that attracts glass"],
  "Smooth glass and glazed ceramics are slippery; clean dry hands or well-fitting nitrile gloves give a firmer grip than loose cotton gloves.")
M("Which gloves are best when handling bare metal objects that corrode from skin salts?",
  "Clean nitrile or cotton gloves", ["No gloves, since bare hands are cleanest", "Wet rubber work gloves", "Leather gloves from the workshop"],
  "Skin oils and salts can etch metal; clean gloves prevent fingerprint corrosion.")
M("A painting on a stretcher should be carried:",
  "Held by the stretcher frame at its sides, with the painted face turned toward the carrier's body",
  ["By holding the canvas in the centre", "By its top edge with one hand", "Face up flat on one palm"],
  "The stretcher is the strong part; touching the canvas risks puncturing or cracking the paint.")
M("Which material is most suitable for packing an object, in direct contact with it, in a museum crate?",
  "Acid-free tissue or inert polyethylene foam",
  ["Newspaper", "Ordinary cardboard from used boxes", "PVC film for long periods"],
  "Newsprint is acidic and ink may transfer; inert materials do not harm the object.")
M("During transport, silica gel is sometimes placed in a sealed crate to:",
  "Buffer the relative humidity inside the crate",
  ["Increase the weight", "Kill all insects in the crate", "Give the crate a pleasant smell"],
  "Conditioned silica gel keeps the micro-climate in the package stable, protecting hygroscopic materials.")
M("The best way to reduce vibration damage to a fragile object on a road journey is to:",
  "Pack it in a rigid box with suitable cushioning and support so it cannot move",
  ["Fill the vehicle with loose objects", "Drive faster to shorten time", "Leave the object unwrapped on the seat"],
  "Secure support and cushioning absorb shocks and prevent movement.")
M("For a courier accompanying a loan object, the main role is to:",
  "Supervise packing, handling and condition checks at both ends of the journey",
  ["Sell the object abroad", "Keep the keys of the museum", "Print the exhibition catalogue"],
  "A courier is the lender's representative and takes responsibility for the object's safety in transit.")
M("An object that has been moved from a cold store into a warm, humid gallery should be:",
  "Kept in its packing until it reaches the temperature of the room, then unpacked",
  ["Unwrapped at once so it can breathe", "Placed under a hot lamp", "Sprayed with water"],
  "Rapid temperature change causes condensation on cold surfaces, which promotes corrosion and mould.")
M("Open shelving in a store is better than stacking boxes of objects directly on one another mainly because it:",
  "Avoids crushing and allows objects to be seen and removed without moving others",
  ["Looks more attractive for visitors", "Raises the temperature", "Eliminates the need for labels"],
  "Each object should be accessible with minimum handling and not carry the weight of another.")
M("Storage furniture for a museum store should preferably be made of:",
  "Powder-coated steel or well-sealed inert materials",
  ["Fresh, unseasoned wood", "Unsealed plywood", "Fibreboard with strong smell of glue"],
  "Fresh wood and some boards give off acids and volatile compounds that harm objects.")
M("Which of these is the best option for storing a rolled textile such as a ceremonial scarf?",
  "Rolled loosely, wrapped in clean unbleached cotton or acid-free tissue on a wide tube, or stored flat in a box",
  ["Folded tightly in the same creases for years", "Hung by a nail", "Wrapped in plastic bag sealed tight"],
  "Tight folds fatigue fibres, and sealed plastic can trap moisture; wide-diameter rolls or flat boxes avoid stress.")
M("To prevent heavy objects from slipping on a shelf during an earthquake in Bhutan's seismic region, the store should:",
  "Fit lips or restraints on shelves, and secure heavy items on lower shelves",
  ["Put heavy items on top shelves", "Keep all shelves empty", "Stack boxes as high as possible"],
  "Low centre of gravity and restraints reduce falls in earthquakes.")
M("Which is the correct practice for storing objects on the floor of a store in a place with flood risk?",
  "Keep them at least 10-15 cm above the floor on raised shelves or pallets",
  ["Put them on the bare floor", "Place them on wet cloth", "Leave them in open buckets"],
  "Raised storage protects against minor water ingress, cleaning and leaks.")
M("Dust in a store is harmful mainly because it:",
  "Is abrasive, holds moisture and is a food for pests and mould",
  ["Increases the weight of objects", "Always makes objects heavier in value", "Reflects UV"],
  "Regular, careful cleaning of storage areas reduces these risks.")
M("A 'quarantine' area for incoming objects is used to:",
  "Examine and isolate new items so that pests or mould do not spread to the collection",
  ["Display the new objects", "Reduce visitor traffic", "Store cleaning chemicals"],
  "New objects should be inspected and, if necessary, treated before entering the main collection.")
M("The best way to support a fragile bound manuscript on a shelf is:",
  "Lay it flat in a custom-made archival box, or store it wrapped and supported on its side if flat storage is not possible",
  ["Stand it loose with a lean", "Stack it under heavy books", "Hang it by a string"],
  "Support avoids distortion of the spine and covers.")
# ---- Display, lighting, exhibition (20) ----
M("For highly light-sensitive materials such as textiles, silk and watercolours, the recommended maximum illuminance in a gallery is about:",
  "50 lux", ["500 lux", "1000 lux", "5000 lux"],
  "Conservation guidance gives about 50 lux for the most sensitive materials, with limits on the total hours of exposure.", S_LUX)
M("If an object is lit at 50 lux for 8 hours a day for 300 days a year, its annual light exposure is:",
  "120,000 lux-hours", ["12,000 lux-hours", "400 lux-hours", "1,200,000 lux-hours"],
  "50 x 8 x 300 = 120,000 lux-hours.")
M("An object receives 150 lux for 6 hours a day. To keep its annual exposure to 150,000 lux-hours, for how many days a year can it be shown (nearest whole day)?",
  "167 days", ["100 days", "250 days", "365 days"],
  "Exposure per day is 150 x 6 = 900 lux-hours. 150,000 / 900 = 166.7, about 167 days.")
M("Ultraviolet radiation is particularly harmful to museum objects because:",
  "It has high energy and causes photochemical damage such as fading and embrittlement even at low visible light levels",
  ["It heats objects strongly", "It makes light look dim", "It has no effect on organic materials"],
  "UV is not visible but causes much of the light damage; it should be filtered.", S_LUX)
M("Why is the colour rendering index (CRI) of gallery lamps important in addition to low UV and heat?",
  "Lamps with poor CRI make colours look false, which misleads viewers and conservators judging an object",
  ["CRI measures the lamp's weight", "CRI shows the lamp's price", "CRI controls the number of visitors"],
  "Good colour rendering is needed for accurate viewing, even when LEDs have little UV and IR.")
M("A UV meter reading for museum lighting should preferably be below:",
  "10 microwatts per lumen", ["500 microwatts per lumen", "1000 microwatts per lumen", "No limit is applied"],
  "A commonly used guideline is UV content below 10 uW/lumen in galleries for sensitive collections.", S_LUX)
M("Which of these helps most to reduce the damage by light to a thangka on permanent display?",
  "Rotating it off display for rest periods, and keeping it in a low light level",
  ["Raising the light level to see its colours", "Placing it opposite a window", "Painting the case glass black on the outside only"],
  "Light damage is cumulative; rotation and low light limit total exposure.", S_LUX)
M("In a display case, which of these is the best choice of backing material for a textile?",
  "A fabric-covered board of inert material, with a barrier layer",
  ["Unsealed softwood board", "Wool felt dyed with strong dyes", "Fresh painted board"],
  "Inert, barrier-protected supports avoid acid and volatile emissions.")
M("To mount a flat paper object on a wall for display without damaging it, the usual method is:",
  "Hinge or support it with archival materials and reversible adhesive, with a mat and glazing that does not touch the surface",
  ["Glue it directly onto the wall", "Staple it through the edges", "Use sticky tape across the front"],
  "Mounting should be reversible and not add stress or acidity.")
M("Which of these glazing options for framed works on paper is preferred and why?",
  "UV-filtering glazing, because it removes much of the UV from light",
  ["Normal window glass, because it is cheaper", "No glazing, to make viewing easier", "Coloured plastic to make colours richer"],
  "UV filtering reduces fading and damage of papers and pigments.")
M("A visitor barrier in front of a display is needed mainly to:",
  "Keep visitors at a safe distance from objects and prevent touching and accidental contact",
  ["Increase the museum income", "Reduce lighting", "Replace labels"],
  "Barriers are cheap preventive measures against physical damage.")
M("A display case for a sensitive object is made to be air-tight partly so that it can:",
  "Maintain stable humidity with buffering material and exclude dust and pollutants",
  ["Raise the temperature", "Increase the sound level", "Save on lighting"],
  "A well-sealed case creates a stable micro-environment.")
M("Heat from lamps inside a small display case can be reduced by:",
  "Placing lamps outside the case, using fibre optics or low heat LEDs",
  ["Using more powerful bulbs", "Closing all vents of the case with the lamp inside", "Painting the lamp black"],
  "Heat raises temperature and lowers RH locally, which can stress objects.")
M("An exhibition label should preferably be:",
  "Clear, concise, correctly placed and at a readable height and size with good contrast",
  ["Written in a very small, decorative font", "Hung above head height", "Placed behind the object"],
  "Access and readability are central to good interpretation.")
M("Which of these is the best reason to provide labels in Dzongkha and English?",
  "It lets local and foreign visitors understand the objects",
  ["It reduces the number of visitors", "It protects the object from light", "It is required for fire safety"],
  "Interpretation should serve the main audiences of a museum.")
M("In planning an exhibition, a 'storyline' or 'concept' refers to:",
  "The central message and the order of themes that guide object selection and design",
  ["The list of ticket prices", "The cleaning schedule", "The fire alarm plan"],
  "A clear concept ties the objects and texts together for visitors.")
M("Which is a recommended step when designing an exhibition for people with disabilities?",
  "Provide step-free access, readable labels at suitable heights, and touchable or audio options where safe",
  ["Place all labels near the ceiling", "Use only small text", "Close the exhibition to those users"],
  "Inclusive design opens the museum to all visitors.")
M("When a fragile object has to be shown, but it cannot be exposed for long, one good solution is:",
  "To show a high-quality replica or photograph and keep the original in storage or rotate it",
  ["Show the original continuously", "Hide the replica", "Remove all labels"],
  "Replicas and rotation share the heritage without harming the original.")
M("A 'dummy' or 'mock-up' of a display layout is made before installation to:",
  "Test sightlines, spacing and flow before moving original objects",
  ["Replace the real objects", "Save lighting costs only", "Reduce visitor numbers"],
  "Testing with replicas avoids unnecessary handling of the real objects.")
M("After an exhibition closes, a conservator or registrar should:",
  "Check each object against its condition report and document any change before return to storage or the lender",
  ["Sell the objects", "Remove their numbers", "Place them back without any examination"],
  "Documenting the post-exhibition condition completes the loan or display record.")
M("Which of the following is a good rule for food and drink in galleries and stores?",
  "No food or drink, to avoid spills, stains, and attraction of pests",
  ["Allow picnics near textiles", "Serve tea beside manuscripts", "Allow food in the store if visitors ask"],
  "Food attracts pests and spills damage objects, so it is kept out of collection areas.")
S_ZC = "Source: Smithsonian Folklife Festival, Zorig Chusum: Bhutan's Living Arts and Crafts https://festival.si.edu/articles/2008/zorig-chusum-bhutan-s-living-arts-and-crafts ; Mandala Collections, Zorig Chusum https://texts.mandala.library.virginia.edu/book_pubreader/40767"
S_DZ = "Source: Architecture of Bhutan / Dzong architecture (search summaries: battered whitewashed walls, red band, central utse tower, dual religious and administrative function) https://en.wikipedia.org/wiki/Dzong_architecture ; Cambridge repository, Journal of Bhutan Studies https://www.repository.cam.ac.uk/bitstream/handle/1810/227052/JBS_05_02.pdf"
S_TA = "Source: National Museum of Bhutan, Department of Culture (Ta Dzong, Paro; watchtower of 1649) https://nationalmuseum.gov.bt/national-museum-at-a-glance ; https://doc.gov.bt/divisions/national-museum-of-bhutan/"
# ---- Disaster and emergency (12) ----
M("The first stage in a disaster plan for a museum is usually:",
  "Risk assessment and prevention, identifying hazards such as fire, flood, earthquake and theft",
  ["Buying a new building", "Printing posters", "Selling objects"],
  "Plans are based on the hazards that are most likely and most damaging to the collection.")
M("In collection salvage after a fire or flood, an object salvage priority list is useful because it:",
  "Shows which items to save first when time and staff are limited",
  ["Makes insurance cheaper", "Replaces the need for staff training", "Lists visitors' names"],
  "A priority list, prepared in advance, guides decisions under pressure.")
M("Wet paper and books after a flood should, if they cannot be dried within 48 hours, preferably be:",
  "Packed in crates and frozen to stop mould until they can be treated",
  ["Left in warm rooms to dry slowly", "Stacked in a pile in the sun", "Pressed under heavy boards while wet"],
  "Freezing stabilises wet material and prevents mould growth, which starts within 48-72 hours.")
M("Which of the following should be done first when a store catches fire?",
  "Raise the alarm, evacuate people and call the fire service; do not enter to save objects",
  ["Search for the most valuable object", "Open all windows", "Take photographs of the fire for the register"],
  "Human life always has priority over objects.")
M("A gaseous fire suppression system (such as inert gas) is sometimes preferred for stores of manuscripts and archives because:",
  "It extinguishes fire without leaving water that would damage paper",
  ["It is the cheapest system", "It cools the store to freezing", "It removes dust"],
  "Water damage can be as serious as fire damage to paper and textiles.")
M("Smoke detectors in a museum store should be:",
  "Tested regularly and connected to an alarm that reaches staff or the fire station day and night",
  ["Removed because they cause false alarms", "Covered to avoid dust", "Placed only in the office"],
  "Early detection is the most effective fire protection.")
M("After a minor flood, the best way to dry a wet cotton textile is to:",
  "Lay it flat on clean absorbent material in a ventilated room away from direct sun",
  ["Hang it on a hot radiator", "Wring it out tightly", "Iron it while wet"],
  "Gentle, supported drying avoids distortion and dye bleeding.")
M("Why should mould-affected objects be handled with an N95 or better mask and gloves?",
  "Spores can cause allergic and respiratory problems for staff",
  ["Mould spreads by light", "Gloves are cheap", "Masks prevent the objects from growing"],
  "Protection of health is part of safe mould response.")
M("An emergency response team in a museum should have:",
  "Assigned roles, contact lists, and a kit of supplies stored where it can be reached",
  ["A single untrained volunteer", "No written plan", "Keys held only by the director abroad"],
  "Preparedness depends on named roles, practised procedures and ready supplies.")
M("A 'recovery' phase after a disaster includes:",
  "Assessing damage, stabilising and treating objects, and reviewing the plan to improve it",
  ["Closing the museum permanently", "Removing all records", "Ignoring insurance"],
  "Recovery restores operations and uses lessons to improve the plan.")
M("Which action reduces the effect of earthquake damage on a display case with a heavy object?",
  "Fix the object to the base using inert supports such as museum wax or monofilament and secure the case to the wall or floor",
  ["Place the object loose on top", "Add more objects on the same shelf", "Move the case to the middle of the room"],
  "Anchoring prevents sliding and toppling during shaking.")
M("In a store with an electrical fire risk, the most important preventive measure is:",
  "Regular inspection of wiring, switching off non-essential equipment, and no use of heaters near objects",
  ["Use multiple extension cords", "Cover the wiring with cloth", "Leave heaters on overnight"],
  "Faulty electrics and heaters are common causes of museum fires.")
# ---- IPM (7) ----
M("The first step in an integrated pest management (IPM) programme is:",
  "Prevention and monitoring using inspection and traps to identify the pest",
  ["Routine spraying of all objects", "Fogging the gallery weekly", "Painting shelves with insecticide"],
  "IPM prefers prevention and correct identification before choosing any treatment.")
M("Blunder traps (sticky traps) in a museum are used mainly to:",
  "Monitor which insects are present and where they are active",
  ["Kill all insects in the building", "Hold the objects in place", "Reduce light"],
  "Traps give information on species and numbers and show where action is needed.")
M("Freezing at about -20 degrees C for a few days (in sealed bags) is used to treat infested textiles or books because:",
  "It kills all stages of many insects without chemicals, if cooling is done correctly",
  ["It always repairs holes", "It removes dust", "It increases strength"],
  "Low-temperature treatment is a common, non-toxic option for many organic objects; some materials are unsuitable.")
M("Anoxic treatment kills insects in an object by:",
  "Removing oxygen in a sealed bag using nitrogen or an oxygen absorber",
  ["Heating the object to 100 degrees C", "Adding more oxygen", "Soaking in water"],
  "Insects need oxygen; low-oxygen atmospheres kill them without toxic residues.")
M("Clothes moths and carpet beetles are significant pests mainly of:",
  "Wool, silk, fur, feathers and other protein materials",
  ["Stone and glass", "Iron objects", "Ceramics"],
  "Larvae feed on keratin and other proteins, so wool and silk textiles are at risk.")
M("Powderpost beetles and termites principally damage:",
  "Wood and other cellulose materials", ["Gold leaf", "Porcelain", "Glass"],
  "Wood-boring and wood-eating insects attack cellulose-based objects and structures.")
M("Why is the use of pesticides directly on museum objects discouraged?",
  "Residues can harm people and objects and are hard to remove, so non-chemical methods are preferred first",
  ["They never kill insects", "They are free", "They are always a legal requirement"],
  "IPM aims to reduce chemicals; any treatment is chosen with health, effects and documentation in mind.")
# ---- Security (6) ----
M("In museum security, 'layers of protection' means:",
  "Several barriers one after another, such as perimeter, building, room and case, each delaying a thief",
  ["A single strong lock", "Wearing many jackets", "Several levels of ticket prices"],
  "Defence in depth deters, detects, delays and responds.")
M("Keys to the collection store should be:",
  "Controlled with a log, issued only to authorised staff and retrieved at the end of the day",
  ["Left in the lock", "Given to all visitors", "Copied freely"],
  "Key control is a basic security measure.")
M("A good practice for security of objects on open display is:",
  "Fix the objects, use alarms or cases, and arrange the staff in line of sight",
  ["Leave the gallery unwatched", "Remove all labels", "Remove all lighting"],
  "Both physical protection and observation reduce theft and vandalism.")
M("The most common source of loss in museums is often:",
  "Insider theft or poor staff control, not just outside burglary",
  ["Rain", "Starlight", "Radio waves"],
  "Many losses involve people with access, so staff checks and procedures matter.")
M("A museum should report a theft of an object to:",
  "The police and the relevant heritage authority, with photographs and the accession record",
  ["No one, to avoid shame", "Only visitors", "Only the insurance of another museum"],
  "Prompt reports with good documentation improve the chance of recovery and prevent resale.")
M("Which of the following best ensures that a stolen object can be identified?",
  "A good photograph and detailed description in the register",
  ["An unlabelled shelf", "A memory of staff", "A tourist's postcard"],
  "Documentation is the key evidence for identification and return.")
# ---- Museum ethics and management (19) ----
M("A museum's governing body is mainly responsible for:",
  "Setting policy, protecting the mission and ensuring resources to care for the collections",
  ["Writing every label", "Cleaning the galleries", "Selling the collections for profit"],
  "Trustees or boards hold the collection in trust for the public and set the policy and direction.")
M("Under common museum ethics, a museum member should avoid:",
  "Conflict of interest, such as buying objects for personal collection from the museum's potential sources",
  ["Keeping records", "Training new staff", "Answering the public's questions"],
  "Staff must not use their position for personal gain; this protects public trust.")
M("Human remains and sacred objects in collections should be treated according to:",
  "Ethical guidelines that respect the beliefs of the communities concerned, with consultation",
  ["Whatever is the cheapest option", "Visitor popularity only", "Rules of an auction house"],
  "Professional codes require sensitivity and consultation for culturally sensitive material.")
M("Which of the following is the best example of 'repatriation' in museum practice?",
  "Returning an object or remains to its community or country of origin",
  ["Buying an object at auction", "Lending an object to a school", "Changing a label"],
  "Repatriation is the return of cultural property to the place or people from whom it came.")
M("The 1970 UNESCO Convention is concerned with:",
  "Means of prohibiting and preventing the illicit import, export and transfer of ownership of cultural property",
  ["Safeguarding intangible heritage", "Protecting natural heritage only", "Setting rules for museum café services"],
  "The convention is the major instrument against illicit trafficking in cultural property.")
M("The 1954 Hague Convention (and its protocols) deals with:",
  "Protection of cultural property in the event of armed conflict",
  ["Regulation of fishing", "Copyright of music", "Regulation of tourism taxes"],
  "It sets out duties to safeguard and respect cultural property during war.")
M("The UNESCO Convention concerning the Protection of the World Cultural and Natural Heritage was adopted in:",
  "1972", ["1954", "1989", "2003"],
  "The World Heritage Convention dates from 1972; the intangible heritage convention is of 2003.")
M("A property that a State has listed as intending to nominate for World Heritage status is said to be on its:",
  "Tentative List", ["Red List", "Watch Register", "Accession List"],
  "A State's Tentative List is the inventory of properties it intends to consider for nomination.", S_TENT)
M("A museum is 'accredited' or 'registered' when it:",
  "Meets agreed professional standards for governance, collections care and public service",
  ["Has the largest building", "Is the oldest in the country", "Sells the most tickets"],
  "Accreditation assures the public and owners that standards are met.")
M("A museum's 'mission statement' should:",
  "State its purpose, audience and the kind of public service it provides",
  ["List the daily visitor count", "Be kept secret", "Name the cleaning company"],
  "It guides planning, collections policy and decision-making.")
M("In a museum, the main role of the registrar is to:",
  "Manage documentation, loans, acquisitions, insurance and movement of objects",
  ["Paint the walls", "Sell tickets only", "Design the logo"],
  "The registrar keeps the collection's legal and practical records.")
M("A 'conservator' differs from a 'curator' in that the conservator mainly:",
  "Examines, preserves and treats objects based on technical knowledge",
  ["Decides the museum's budget alone", "Sells objects", "Guides tours only"],
  "Curators are responsible for research and interpretation of the collection, conservators for its physical care.")
M("The term 'visitor evaluation' means:",
  "Collecting information on visitors' experience and learning to improve services",
  ["Counting the number of rooms", "Evaluating the building roof", "Estimating the collection's value"],
  "Evaluation uses surveys, observation and feedback to improve exhibitions and programmes.")
M("Which of these describes a 'museum education' activity?",
  "A school programme with object handling and worksheets guided by trained staff",
  ["A night security patrol", "A fire drill", "A storage inventory"],
  "Education programmes use collections to help learners of all ages.")
M("A collections management plan or 'collections care plan' normally sets:",
  "Priorities, actions, responsibilities and a timetable for caring for the collections",
  ["Only the annual ticket price", "Staff birthdays", "Cafe menus"],
  "Planning makes limited resources go to the greatest risks.")
M("A 'risk assessment' for heritage collections often rates each hazard by:",
  "Its likelihood and the size of its effect on the collection",
  ["The colour of the building", "The number of staff members", "The price of tickets"],
  "Likelihood and magnitude give a ranking for priority action.")
M("Insurance for a loan of an object between museums is commonly arranged:",
  "On a 'nail-to-nail' basis, covering the object from leaving the lender's wall to returning to it",
  ["Only during the exhibition", "Only while on display in a case", "Only during the first week"],
  "Nail-to-nail insurance covers transport, storage and display of the loan.")
M("Which of these is a function of a 'community museum' or 'living heritage' approach?",
  "Involving the community in selecting, interpreting and caring for its own heritage",
  ["Excluding the community from decisions", "Selling the objects abroad", "Closing all public programmes"],
  "Participation gives the community ownership and respects living traditions.")
M("In a museum, volunteers working with collections should:",
  "Receive training and supervision and follow the same handling and ethics rules as staff",
  ["Work without any guidance", "Take objects home", "Be given master keys on day one"],
  "Training and supervision protect objects and people.")
# ---- Bhutan heritage (20) ----
M("Bhutan's Moveable Cultural Property Act was enacted in:",
  "2005", ["1985", "1995", "2015"],
  "UNESCO's legislation database lists the Moveable Cultural Property Act of Bhutan as of 2005.", S_MCP)
M("The Moveable Cultural Property Act of Bhutan is mainly concerned with:",
  "The protection and regulation of moveable cultural property such as statues, paintings and manuscripts",
  ["Regulation of road traffic", "Taxation of agricultural land", "Management of forests"],
  "As its name says, the Act regulates moveable heritage, which includes objects that can be moved.", S_MCP)
M("How many properties does Bhutan have on the UNESCO World Heritage Tentative List, and how many on the World Heritage List according to the UNESCO Bhutan country page consulted?",
  "Eight on the Tentative List and none inscribed", ["Eight inscribed and none tentative", "None on either list", "Twenty on the Tentative List and five inscribed"],
  "UNESCO's State Party page for Bhutan lists eight tentative properties and no inscribed sites (checked through search summaries; verify the current page, as lists can change).", S_TENT)
M("The Tentative List of Bhutan includes a group of fortress-monasteries, which in Bhutanese are called:",
  "Dzongs", ["Chortens", "Goendeys", "Lhakhangs only"],
  "The tentative entry groups dzongs such as those of Punakha, Paro, Trongsa, Wangdue Phodrang and Dagana.", S_TENT)
M("The ruined Drukgyel Dzong near Paro is a good example of heritage conservation work where:",
  "A ruin needs stabilisation rather than reconstruction to a new building",
  ["It must always be rebuilt with concrete", "Nothing may be recorded", "It must be moved to Thimphu"],
  "The ruin is on Bhutan's UNESCO Tentative List (submitted 2012); ruins are typically conserved as ruins, with careful documentation and stabilisation.", S_TENT)
M("Which statement about the Ta Dzong in Paro is supported by the Department of Culture and National Museum sources?",
  "It was built in 1649 as a watchtower above Rinpung Dzong and now serves as the National Museum",
  ["It was built in 1949 as a museum", "It was built as a hospital", "It is located in Thimphu beside the Textile Museum"],
  "The National Museum site describes the Paro Ta Dzong as the watchtower of Rinpung Dzong, now the national museum.", S_TA)
M("The Bhutan Textile Museum in Thimphu was opened in:",
  "2001", ["1901", "1951", "1981"],
  "The museum, run with the Royal Textile Academy, opened in 2001.", S_TEX)
M("Bhutan ratified the UNESCO Convention for the Safeguarding of the Intangible Cultural Heritage (2003) in:",
  "2005", ["1990", "1999", "2012"],
  "UNESCO's information on Bhutan states ratification in 2005.", S_ICH)
M("The 'Drametse Ngacham' (the drum dance of Drametse) is an example of:",
  "Intangible cultural heritage", ["Moveable cultural property only", "A historic building", "A natural heritage site"],
  "It was proclaimed a Masterpiece of the Oral and Intangible Heritage in 2005 and later inscribed on the Representative List.", S_ICH)
M("The 'Zorig Chusum' of Bhutan refers to:",
  "The thirteen traditional arts and crafts",
  ["The thirteen national parks", "The thirteen districts' budgets", "The thirteen dzongs"],
  "Zorig chusum is the traditional classification of thirteen arts and crafts, such as painting, carving and weaving, taught at the Institute for Zorig Chusum in Thimphu.", S_ZC)
M("Painting, including thangka painting, is called which of the following in the Zorig Chusum classification?",
  "Lhazo", ["Shingzo", "Dozo", "Parzo"],
  "Lhazo is the painting craft; shingzo is carpentry, dozo masonry and parzo carving.", S_ZC)
M("Traditional Bhutanese paper known as deh-sho is made mainly from:",
  "The bark of daphne and Edgeworthia plants", ["Cotton rags only", "Wood pulp from pine", "Banana leaves"],
  "Traditional paper is made from the inner bark (bast) of daphne and related Edgeworthia shrubs.", S_PAPER)
M("Handmade bark paper such as deh-sho is, in terms of fibre structure, most similar to:",
  "A long-fibre bast paper, which is generally strong and durable if stored well",
  ["Modern newsprint made of ground wood", "A plastic film", "A woven wool cloth"],
  "Bast fibre papers have long cellulose fibres and little lignin, which is why many old bark-paper manuscripts survive.", S_PAPER)
M("A traditional Bhutanese dzong is typically characterised by:",
  "Thick battered, whitewashed walls, a courtyard and a central tower called the utse",
  ["A glass curtain wall", "A circular tower of concrete", "A flat roof with no courtyard"],
  "Dzongs have sloping solid walls often with a red band at the top and a central utse; they combine monastic and administrative functions.", S_DZ)
M("Which pair of functions is the traditional dzong known for?",
  "Religious (monastic) and administrative", ["Airport and market", "Hospital and college only", "Factory and prison only"],
  "The dzong combines the seat of the monastic body with local government offices.", S_DZ)
M("Traditional Bhutanese rammed earth and stone walls need regular maintenance mostly against:",
  "Moisture from roof leaks and rising damp",
  ["Radio waves", "Winter sunshine only", "Moonlight"],
  "Water is the main enemy of earth and stone masonry with timber; roofs and drains need regular care.")
M("A thangka (painted scroll) in a Bhutanese temple should preferably be stored or displayed:",
  "Away from direct sunlight, butter-lamp smoke and damp, with respect for its sacred nature",
  ["Next to a smoking butter lamp", "In a damp cellar", "Facing a south window"],
  "Soot, light and damp harm the paint layers and cloth; sacredness of the object also guides its care.")
M("Bhutanese traditional manuscripts are often kept as loose folios between wooden covers (pecha) wrapped in cloth. This arrangement is helpful because:",
  "The cloth and boards protect the folios from dust and light and the loose folios avoid stress from a bound spine",
  ["It gives off acid", "It attracts pests", "It makes them heavier and less safe"],
  "The loose-leaf format and wrapping are a traditional form of preventive protection; each folio must stay in the right order.")
M("When a conservator works on an object in an active monastery, an essential first step is to:",
  "Consult the monastic community and respect their rituals and wishes, with the owner's written consent",
  ["Remove the object without telling anyone", "Ignore religious practice", "Apply treatment without records"],
  "Living heritage belongs to its community, and treatment of sacred objects needs their approval.")
M("Butter lamps near wall paintings and wooden statues in a temple are a conservation problem because:",
  "Soot, heat and fire risk may damage paint, wood and textiles",
  ["They give strong ultraviolet", "They remove all humidity", "They are made of glass"],
  "Smoke deposits and heat harm surfaces; solutions such as safer lamp holders or electric alternatives are discussed with the community.")

# Dropped: near-repeat of a question in conservator_new2 (6 Dec 2026).
Q = [q for q in Q if q["key"] != "Nb87"]
