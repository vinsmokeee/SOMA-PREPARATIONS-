"""ME Technical Paper II (General Subject Knowledge), CONSERVATOR group: NEW questions, batch 1.
Written by Claude (not from a real paper) to give the Conservator Paper II bank enough fresh questions for 10 fresh mocks.
315 MCQs for Part I, in the museum-studies area: museology and museum functions, acquisition, accessioning and documentation,
inventory and labelling, loans, deaccession, ethics and law (ICOM, UNESCO conventions), exhibition design, display, interpretation,
education, visitor studies, accessibility, storage, handling, security, fire and disaster preparedness, intangible heritage and
Bhutanese cultural heritage (laws, museums, institutions, living arts). Conservation science (materials, deterioration, treatments)
is covered by another batch.
Every item is marked new, flagged for editors, and records no past-paper appearance (SOURCE year None). Everything is in
Claude's own words; each question carries the source it was checked against in ai_review.issues. Bhutan facts use only what was
confirmed in search results from official or UNESCO pages (full page text could not be opened). Please have a conservator
or museum professional check the answer keys before publishing.
Each row of _M: (stem, correct option, wrong 1, wrong 2, wrong 3, explanation, source key). The correct option is moved to a
varied position by mk() (seeded by the question number).
"""
import os, random, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical2_common.py"))
RUBRIC = _c["RUBRIC"]

BATCH = "ME Paper II (Technical, Conservator): new questions, batch 1"
GROUP_TAG = "consnew1"
PAPER = "me-technical-2"
SUBJECT = "general-subject-knowledge"
SUBJECT_GROUP = "conservator"
MIN_WORDS = 0
ADDS_TO_PAPER = True
GROUP_TIMING = {"duration": 90, "reading": 15, "max_marks": 100}
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Conservator: general subject knowledge"
PATTERN = [
    {"title": "Part I: Multiple choice questions", "type": "mcq", "count": 70, "marks_each": 1, "answer_any": None},
    {"title": "Part II: Short answer questions", "type": "short_answer", "count": 9, "marks_each": 5, "answer_any": 6},
]

SRC = {
 "ic": "Source: ICOM Code of Ethics for Museums https://icom.museum/en/resources/standards-guidelines/code-of-ethics/",
 "imd": "Source: ICOM, Museum definition and Key Concepts of Museology https://icom.museum/en/resources/standards-guidelines/museum-definition/",
 "sp": "Source: Collections Trust, Spectrum collections management standard https://collectionstrust.org.uk/spectrum/",
 "oid": "Source: Object ID standard (Getty / ICOM) https://icom.museum/en/resources/standards-guidelines/objectid/",
 "u70": "Source: UNESCO 1970 Convention on illicit import, export and transfer of ownership of cultural property https://www.unesco.org/en/legal-affairs/convention-means-prohibiting-and-preventing-illicit-import-export-and-transfer-ownership",
 "uni": "Source: UNIDROIT Convention on Stolen or Illegally Exported Cultural Objects (1995) https://www.unidroit.org/instruments/cultural-property/1995-convention/",
 "u72": "Source: UNESCO World Heritage Convention (1972) https://whc.unesco.org/en/conventiontext/",
 "u03": "Source: UNESCO Convention for the Safeguarding of the Intangible Cultural Heritage (2003) https://ich.unesco.org/en/convention",
 "h54": "Source: UNESCO 1954 Hague Convention for the Protection of Cultural Property in the Event of Armed Conflict https://www.unesco.org/en/protection-cultural-property-event-armed-conflict",
 "bs": "Source: Blue Shield International https://www.theblueshield.org/ ; ICCROM first aid to cultural heritage in times of crisis https://www.iccrom.org/",
 "cci": "Source: Canadian Conservation Institute, preventive conservation guidelines https://www.canada.ca/en/conservation-institute/services/preventive-conservation.html",
 "gen": "Source: standard museum studies practice (ICOM Key Concepts of Museology https://icom.museum/en/resources/standards-guidelines/key-concepts-of-museology/ ; Collections Trust Spectrum https://collectionstrust.org.uk/spectrum/)",
 "bt": "Source: The Movable Cultural Property Act of Bhutan 2005 https://www.wipo.int/wipolex/en/text/490659",
 "bi": "Source: UNESCO Intangible Cultural Heritage, Bhutan https://ich.unesco.org/en/state/bhutan-BT",
 "bw": "Source: UNESCO World Heritage Convention, Bhutan (States Parties) https://whc.unesco.org/en/statesparties/BT",
 "bm": "Source: Museums of Bhutan, Department of Culture https://www.museums.gov.bt/ ; https://www.museums.gov.bt/our-museums/royal-heritage-museum",
 "bl": "Source: National Library of Bhutan https://en.wikipedia.org/wiki/National_Library_of_Bhutan ; Bhutan Textile Museum https://en.wikipedia.org/wiki/Bhutan_Textile_Museum",
 "zc": "Source: National Institute for Zorig Chusum, Thimphu, summaries https://www.drukasia.com/bhutan/thimphu/national-institute-for-zorig-chusum/",
}

_M = []
# ---- 1. Museology basics and definitions
_M += [
 ("The study of the history, theory and organisation of museums is called", "museology", "numismatics", "palaeography", "epigraphy", "Museology (museum studies) deals with the theory and practice of museums.", "imd"),
 ("The practical work of running a museum, such as collecting, documenting and displaying, is best called", "museography", "cartography", "iconography", "ethnography", "Museography covers the practical techniques of museum work; museology is the theory.", "imd"),
 ("In the ICOM definition, a museum is a permanent institution that", "is in the service of society and is open to the public", "is run only for profit", "is closed to researchers", "only displays art for sale", "ICOM describes museums as permanent, non-profit institutions serving society and open to the public.", "imd"),
 ("Which statement about a museum's collection is correct?", "It is held in trust for society and for future generations", "It belongs personally to the director", "It can be sold freely to pay any bill", "It is mainly meant to be kept hidden", "Collections are public trust items to be preserved and made accessible.", "ic"),
 ("A museum object that has a recorded history, meaning and context is more valuable for research mainly because", "its context makes it a source of evidence", "it is heavier", "it is older than every other object", "it costs more to insure", "Documentation and context turn an object into evidence of culture and history.", "imd"),
 ("Which group of activities makes up the core work of a museum?", "Collect, preserve, research, interpret and exhibit", "Print currency", "Collect taxes", "Run commercial banks", "These activities are the recognised functions of a museum.", "imd"),
 ("An 'open storage' or 'visible storage' area is one in which", "objects not on main display are stored where visitors can see them", "objects are hidden in a vault", "visitors must touch all objects", "objects are thrown away", "Visible storage shows reserve collections while keeping them protected.", "gen"),
 ("The word 'provenance' of an object refers to", "its history of ownership and place of origin", "its present market price", "its weight and size", "its display position", "Provenance records where an object has come from and who held it.", "gen"),
 ("A 'permanent collection' of a museum means", "objects formally accessioned for long-term keeping", "objects borrowed for one exhibition", "objects sold in the shop", "objects of visitors left in the cloakroom", "Permanent collection items are held in the public trust under the museum's policy.", "gen"),
 ("A 'temporary exhibition' is one that", "runs for a limited time and may include loaned objects", "stays unchanged for fifty years", "is never opened to the public", "has no theme", "Temporary shows have fixed dates and often bring in objects from other lenders.", "gen"),
 ("A museum's mission statement mainly", "states why the museum exists and whom it serves", "lists the daily ticket sales", "records every accession number", "gives the building's floor plan", "The mission guides policies and decisions of the museum.", "gen"),
 ("The 'collections development policy' of a museum guides", "what the museum should and should not acquire", "how to cook food for staff", "visitor parking rules", "who should be the next minister", "It sets the scope and criteria for acquisition so that the collection stays relevant.", "gen"),
]
# ---- 2. Museum types and history
_M += [
 ("The word 'museum' comes from the Greek word 'mouseion', meaning", "a seat or temple of the Muses", "a house of trade", "a place of punishment", "a soldier's camp", "The mouseion was a place dedicated to the Muses of learning and the arts.", "imd"),
 ("A museum dedicated to local community life and heritage and often run by the community is a", "community museum", "military museum", "planetarium", "zoo", "Community museums are managed with local people to keep their own heritage.", "gen"),
 ("An 'ecomuseum' is best described as a museum that", "treats a whole territory, its people and environment as the heritage", "contains only fossils", "has no visitors", "sells ecological products only", "Ecomuseums conserve and interpret heritage in situ with the community.", "gen"),
 ("A museum of a building such as a fortress or house, which keeps its original setting, is called a", "historic house or site museum", "science centre", "virtual gallery", "mobile library", "Site museums interpret a place in its original setting.", "gen"),
 ("A museum that has no physical building and exists on the internet is called a", "virtual museum", "storage museum", "heritage trail", "reserve museum", "Virtual museums present collections online.", "gen"),
 ("A 'living museum' or 'open-air museum' typically", "shows traditional buildings and ways of life in an outdoor setting", "is a closed warehouse", "displays only paintings", "is a bank vault", "Open-air museums re-erect or preserve buildings with demonstrations of traditional life.", "gen"),
 ("A science centre differs from a traditional museum mainly because it", "focuses on interactive exhibits rather than a historic collection", "never has visitors", "must be built underground", "sells only art", "Science centres often have few or no collections and stress hands-on exhibits.", "gen"),
 ("An 'art museum' mainly collects and displays", "works of visual art", "live animals", "weather data", "ration cards", "Art museums focus on painting, sculpture and similar works.", "gen"),
 ("The museum type that collects objects of a country's past events and conflicts is a", "history museum", "natural history museum", "herbarium", "aquarium", "History museums interpret human past through objects and documents.", "gen"),
 ("A natural history museum mainly collects", "specimens of fauna, flora, minerals and fossils", "royal costumes", "modern sculptures", "stage props", "Natural history museums hold biological and geological collections.", "gen"),
 ("Collections of curiosities of the sixteenth and seventeenth centuries in Europe, kept by wealthy collectors, were known as", "cabinets of curiosities", "sacred groves", "national archives", "heritage trails", "These private cabinets were forerunners of modern museums.", "imd"),
 ("In many countries national museums are often established and funded by", "the government", "only private visitors", "foreign banks", "shops nearby", "National museums normally represent the state and are publicly funded.", "gen"),
]
# ---- 3. Museum functions, governance and staff
_M += [
 ("The person who has overall care of and knowledge about a collection and its interpretation is the", "curator", "cashier", "security guard", "driver", "Curators are responsible for research, development and interpretation of collections.", "gen"),
 ("The staff member who looks after the physical condition and treatment of objects is the", "conservator", "ticket clerk", "gardener", "receptionist", "Conservators examine, document and treat objects and advise on preventive care.", "gen"),
 ("A registrar in a museum is mainly responsible for", "legal and documentary control of objects such as loans and accession records", "preparing tea", "driving visitors", "drawing posters", "Registrars manage records, loans, insurance and shipping paperwork.", "gen"),
 ("A museum board of trustees is mainly responsible for", "governance, policy and ensuring the museum's mission is met", "daily cleaning of floors", "writing every label", "driving objects to the gallery", "Trustees hold the collection in trust and set the direction of the museum.", "ic"),
 ("A 'collections management policy' is useful because it", "sets written rules for acquisition, care, access, loans and disposal", "lists visitor names", "advertises the shop", "replaces the building plan", "A written policy gives consistent, accountable decisions.", "sp"),
 ("An 'exhibition designer' in a museum is responsible for", "the visual and spatial planning of an exhibition", "legal accession of objects", "chemical analysis of metals only", "preparing the payroll", "Designers shape layout, graphics, lighting and display systems.", "gen"),
 ("A museum 'educator' mainly", "plans programmes that help visitors learn from the museum", "collects entrance fees only", "repairs the building roof", "audits the accounts", "Education staff design tours, workshops and school resources.", "gen"),
 ("A 'strategic plan' for a museum is", "a document setting goals and priorities for several years", "a daily cleaning list", "an insurance claim", "an object label", "Strategic plans help the museum use resources to achieve its mission.", "gen"),
 ("Which of these is an income source that is NOT earned by the museum itself?", "Government grant", "Ticket sales", "Shop sales", "Cafe sales", "Grants are given funds; the others are earned income.", "gen"),
 ("When a museum staff member has a conflict of interest, the proper action is to", "declare it and avoid the decision", "hide it", "use it for personal gain", "sell objects privately", "Conflicts of interest must be disclosed and managed.", "ic"),
]
# ---- 4. Acquisition, provenance and due diligence
_M += [
 ("An object given to a museum without payment is called a", "gift or donation", "purchase", "loan", "exchange", "A gift transfers title to the museum without cost.", "gen"),
 ("An object handed temporarily to a museum, with ownership staying with the lender, is a", "loan", "gift", "bequest", "purchase", "A loan does not transfer title.", "gen"),
 ("An object left to a museum through a person's will is a", "bequest", "deposit", "levy", "royalty", "A bequest transfers title when the donor dies.", "gen"),
 ("Before buying an object, a museum should first confirm that the seller has", "good title and that the object was legally obtained", "a nice shop", "a long name", "a large car", "Valid title and legal origin are basic due diligence requirements.", "ic"),
 ("The 'due diligence' required before acquisition means", "making every reasonable effort to establish the object's history and legal status", "buying at the lowest price", "accepting the first offer", "ignoring the owner's papers", "ICOM requires that the museum not acquire objects with doubtful provenance.", "ic"),
 ("A museum should NOT acquire an object if", "there is reason to believe it was illegally exported or stolen", "it is made of wood", "it is small", "it is a donation", "Objects of illicit origin must not be acquired.", "ic"),
 ("A 'deed of gift' form is signed by", "the donor and the museum", "visitors only", "the tax office alone", "the printer", "It records the transfer of title with no conditions unless agreed.", "gen"),
 ("A museum accepting an object with unreasonable restrictions on its use should", "negotiate or decline", "accept silently", "ignore the restrictions later", "sell it at once", "Restrictive conditions can limit access and care and must be assessed.", "gen"),
 ("A 'field collection' is an acquisition made by", "staff collecting objects or specimens directly in the field with records", "buying from catalogues", "receiving by post", "copying images", "Field collecting needs permission, documentation and context records.", "gen"),
 ("The acquisition committee of a museum usually", "reviews proposed acquisitions against the collecting policy", "prints the tickets", "cleans the exhibits", "tunes the lights", "A committee gives a second opinion on suitability and legality.", "gen"),
 ("A 'temporary custody' receipt is issued when", "objects are left for identification or examination without becoming accessions", "objects are bought", "objects are sold", "objects are destroyed", "It records the museum's responsibility for objects not yet accepted.", "sp"),
 ("An object with no documented history before 1970 and a doubtful export story needs particular care because of", "the 1970 UNESCO Convention on illicit trade in cultural property", "the 1990 postal rules", "the school calendar", "local traffic rules", "The 1970 Convention is the main international instrument against illicit trafficking.", "u70"),
]
# ---- 5. Accessioning, registers and numbering
_M += [
 ("A unique number given to an object when it is formally accepted into the collection is its", "accession number", "street number", "telephone number", "page number", "The accession number identifies one object or group permanently.", "sp"),
 ("A common accession number such as 2026.14.3 means, in the usual three-part form,", "year 2026, the 14th acquisition of that year, the 3rd object in it", "room 2026, shelf 14, box 3", "weight 2026 grams", "page 14 of volume 3", "Year, acquisition number and item number is the standard pattern.", "gen"),
 ("Once an accession number is given it should", "never be reused for another object", "be changed every year", "be erased on display", "be shared by all objects", "Numbers are permanent unique identifiers.", "sp"),
 ("The accession register is best kept as", "a permanent bound book or secure digital record with backup", "loose notes on a table", "a verbal memory", "a visitor sign-in sheet", "A permanent, secure record is the museum's primary legal register.", "sp"),
 ("Accessioning is different from cataloguing because accessioning", "gives legal and administrative recognition, while cataloguing gives detailed description", "describes the exact pigment", "arranges the exhibition", "sets ticket prices", "Accession is the entry; catalogue is the detailed description.", "sp"),
 ("An object that is part of a group, such as 50 beads of one necklace, may be given", "one accession number with sub-numbers, such as 2026.5.1 to 2026.5.50", "a different building for each bead", "no number", "the same number as another group", "Related components can be numbered with sub-numbers.", "gen"),
 ("The 'entry record' of a museum is used for", "recording objects that come in temporarily for any reason", "recording only sold items", "recording staff attendance", "recording tickets sold", "Entry records give a receipt of objects that come into the museum.", "sp"),
 ("An 'exit record' documents", "objects leaving the museum such as loans or returns", "visitor entry", "staff leave", "heating schedules", "It documents when and to whom objects leave.", "sp"),
 ("If the accession number of an old object is lost, the proper action is to", "research the records and assign a documented new or retro number with notes", "discard the object", "give it the number of another object", "paint over all other numbers", "Lost numbers are recovered or reassigned with careful documentation.", "gen"),
 ("A 'retrospective inventory' is aimed at", "documenting objects in the collection that were never properly recorded", "buying new objects", "selling objects", "auditing the cafe", "It brings older collections up to current documentation standards.", "sp"),
 ("An accession record should include", "object name, description, source, date of acquisition and accession number", "visitor names", "ticket number", "tea menu", "These are standard accession data.", "sp"),
 ("The correct place to record the source from which an object was acquired is the", "accession record", "ticket machine", "gate register", "staff payroll", "The source or donor is a required accession data item.", "sp"),
]
# ---- 6. Documentation, cataloguing standards
_M += [
 ("Object ID is an international standard for", "describing objects to help identify them if stolen or lost", "pricing objects", "painting display walls", "training guards", "Object ID lists key information and photographs that help recover stolen objects.", "oid"),
 ("Which of these is one of the categories of information recommended by Object ID?", "Type of object", "Name of the shop assistant", "Weather outside", "Ticket price", "Object ID categories include type of object, materials, measurements, inscriptions, distinguishing features and date.", "oid"),
 ("A 'controlled vocabulary' or thesaurus in cataloguing is used to", "make sure the same terms are used consistently", "increase the weight of objects", "block visitors", "reduce the number of staff", "Consistent terms improve searching and sharing of records.", "gen"),
 ("Cataloguing an object by measuring and recording height, width and depth is part of its", "physical description", "provenance only", "insurance premium", "label colour", "Measurements and materials form the physical description.", "gen"),
 ("A photograph used for documenting an object should include", "a scale and a neutral background", "a person in front", "a colourful cloth", "visitors at the back", "A scale and neutral background make the image a reliable record.", "gen"),
 ("The 'catalogue card' system has now largely been replaced by", "computer-based collections databases", "bird feeders", "paper boats", "telegrams", "Electronic databases allow searching and sharing of records.", "gen"),
 ("The Spectrum standard is a", "collections management standard that defines museum documentation procedures", "paint brand", "type of lighting", "pest spray", "Spectrum, from the Collections Trust, describes common museum procedures such as acquisition and loans.", "sp"),
 ("The 'primary procedures' of Spectrum include", "object entry, acquisition, location and movement control, cataloguing, loans and exit", "building painting", "ticket pricing", "wall decoration", "These are among the fundamental collections procedures in Spectrum.", "sp"),
 ("Recording the history of an object's use and treatment so that later staff understand it is the purpose of an object's", "file or history record", "label printer", "price tag", "wall text", "An object file gathers all documents about the object.", "gen"),
 ("Dating an undated object as 'c. 1900' means", "about the year 1900", "exactly 1900", "after 2000", "before 1000", "The abbreviation 'c.' (circa) means approximately.", "gen"),
 ("The record of when an object was last checked in a particular place is part of", "location and movement control", "gift aid", "visitor surveys", "wall painting", "Movement records track where each object is and when it was moved.", "sp"),
 ("In documentation, 'metadata' means", "data that describes other data or objects", "damaged data", "visitor opinions only", "a type of wooden box", "Metadata provides the descriptive information that identifies an object or file.", "gen"),
 ("A 'unique identifier' for each object in a database is important because", "it prevents confusion between objects with similar descriptions", "it makes objects heavier", "it increases temperature", "it lowers light", "Unique IDs let records be reliably linked to objects.", "sp"),
]
# ---- 7. Inventory, audit and location control
_M += [
 ("A regular check that compares the objects physically present with the records is called an", "inventory check or audit", "advertisement", "exhibition opening", "workshop", "Inventory verification confirms the presence and location of objects.", "sp"),
 ("During an inventory, an object that cannot be found should be", "recorded as missing and searched for under a set procedure", "removed from the record silently", "replaced by a copy secretly", "ignored", "Missing objects must be documented and investigated.", "sp"),
 ("Which is the best practice for recording the location of an object?", "Use a clear system of building, room, shelf and box with updates for every move", "Remember it in your head", "Write on scrap paper", "Tell a colleague verbally", "Written, structured and current location data is essential.", "sp"),
 ("Using barcodes on storage boxes and shelves helps", "quick and accurate tracking of object locations", "increase pests", "block ventilation", "reduce documentation", "Scanning links the object to its location in the database.", "gen"),
 ("In a 'spot check' inventory, the staff", "check a sample of objects against the records", "check no object", "check only visitors", "count the staff", "Spot checks test the accuracy of records without a full inventory.", "gen"),
 ("A complete inventory is often performed", "at regular intervals and after any theft or disaster", "never", "only on Sundays", "only once in a century", "Regular and event-triggered checks are good practice.", "sp"),
 ("Whenever an object moves from storage to display, the museum should", "update its location record", "do nothing", "paint its number", "ask visitors to approve", "Movement control prevents lost objects.", "sp"),
 ("The 'master list' of every object in the collection with number and location is also called a", "collections register or inventory list", "price list", "guest list", "menu", "Such a list underlies audit and insurance.", "gen"),
 ("If a database is the only record of the collection, the museum should", "keep regular backups in a separate place", "avoid using passwords", "delete paper records", "share the password publicly", "Digital records need backup and security.", "gen"),
 ("The term 'collections management system' refers to", "software for recording and managing information about collections", "a type of cleaning cloth", "a heating plant", "a visitor map", "A CMS holds object, loan, location and conservation records.", "sp"),
 ("An audit of a museum collection should be carried out by", "staff independent of daily custody where possible", "visitors", "the thief", "no one", "Independent checks improve accountability.", "gen"),
 ("The best way to keep records of storage areas up to date is to", "assign responsibility and require updating at every movement", "update once in ten years", "leave it to chance", "let visitors decide", "Assigned responsibility keeps data accurate.", "gen"),
]
# ---- 8. Labelling and marking of objects
_M += [
 ("The accession number on an object should be marked using", "a reversible method in an inconspicuous place", "permanent paint across the face", "a deep engraving on the front", "a nail", "Marking must be reversible and not harm or distract.", "gen"),
 ("A common safe marking method for non-porous surfaces is to apply", "a barrier layer of varnish, then ink, then another layer of varnish", "a sticker with acidic glue", "a paper clip", "a felt pen directly on the surface", "A barrier coat protects the surface and allows later removal.", "gen"),
 ("For textiles, an accession number is usually attached by", "sewing a cotton tape with the number to an inconspicuous edge", "writing with a ballpoint on the face", "gluing with acidic glue", "stapling", "Sewn-on labels cause minimal damage and can be removed.", "gen"),
 ("Which is NOT suitable for numbering an object?", "Self-adhesive tape that leaves residues", "Archival ink on a barrier coat", "Sewn-on cotton tag", "Tag tied with cotton tape", "Adhesive tape can stain and damage objects.", "gen"),
 ("A tie-on label for a storage object should be made of", "acid-free paper or polyester tag with cotton tape", "newspaper", "plastic wrap with glue", "metal wire that scratches", "Materials in contact should be stable and non-damaging.", "gen"),
 ("The label for a display case in an exhibition normally carries", "object name, date, material, and a short interpretation", "the thief's name", "only a price", "nothing", "Labels give the visitor basic identification and meaning.", "gen"),
 ("A label placed too low or too high in a gallery is a problem for", "readability and access", "storage only", "insurance only", "pest control", "Label height must suit people of different heights and wheelchair users.", "gen"),
 ("Label text is best written in", "simple clear language suited to the target audience", "long technical words only", "very small light grey text", "mixed unrelated languages", "Clear writing improves understanding.", "gen"),
 ("Good contrast between text and background in labels", "helps people read comfortably, including those with low vision", "should be avoided", "reduces the object value", "increases pests", "High contrast supports legibility.", "gen"),
 ("A multilingual label in a national museum is useful because", "it serves local people and foreign visitors", "it increases the shelf life of objects", "it is required by pests", "it reduces humidity", "Several languages widen access.", "gen"),
 ("If the accession number can wear off a handled object, the museum should", "re-mark it and keep a record of the marking method", "stop numbering", "throw it away", "burn it", "Marking must be monitored and renewed when needed.", "gen"),
]
# ---- 9. Loans, insurance and couriers
_M += [
 ("A loan agreement between a lender and a museum should include", "the object description, loan period, conditions of care and insurance", "only a thank-you note", "the visitor list", "a catering plan", "A written agreement protects both parties.", "sp"),
 ("A 'facility report' is a document that", "describes a borrowing venue's building, security and environment", "lists visitor numbers", "records ticket sales", "describes the cafe", "Lenders use facility reports to decide if the venue can care for their objects.", "gen"),
 ("A 'courier' on a museum loan is a person who", "accompanies the object and supervises its handling and installation", "sells tickets", "repairs the roof", "cleans windows", "Couriers protect valuable objects during transport and installation.", "gen"),
 ("Insurance for loaned objects commonly covers", "loss or damage from the time the object leaves the lender until return, 'nail to nail'", "only the display period", "only visitor accidents", "only transport by land", "Nail-to-nail cover protects the whole loan.", "gen"),
 ("A government indemnity scheme is", "state protection against loss or damage in place of commercial insurance", "a ticket discount", "a type of lighting", "a pest control method", "Indemnity schemes lower the cost of insurance for loans.", "gen"),
 ("The 'agreed value' of a loaned object is", "the value declared by the lender for insurance purposes", "the price in the shop", "the weight of the object", "the ticket cost", "Agreed values are set in the loan agreement.", "gen"),
 ("Before an object travels on loan, a detailed condition report should be", "made and signed by both sides, with photographs", "avoided", "made after it returns only", "made by the driver", "Reports record condition before and after.", "sp"),
 ("If damage is discovered on arrival of a loaned object, the borrower should", "stop unpacking, document and inform the lender immediately", "hide the damage", "repair it without telling the lender", "throw away the object", "Prompt reporting and documentation are required.", "sp"),
 ("A long-term loan to a museum that stays for many years is best formalised with", "a written agreement that is reviewed regularly", "an oral promise", "a handshake only", "no records", "Long-term loans can become legally unclear without review.", "sp"),
 ("The museum receiving an unsolicited object left at the front desk should", "issue a receipt and follow a policy on unclaimed objects", "keep it without records", "sell it at once", "throw it away", "Unsolicited deposits need documented procedure.", "sp"),
 ("Loaned objects may be photographed by the borrower only if", "the lender's permission is given", "visitors wish", "the object is small", "the borrower likes it", "Loan agreements cover reproduction rights.", "gen"),
 ("During a loan the borrower may NOT, without the lender's consent,", "treat, alter or re-mount the object", "put the object on display as agreed", "keep records", "protect the object from theft", "Treatment or alteration needs the lender's written consent.", "gen"),
]
# ---- 10. Deaccessioning, disposal, repatriation and restitution
_M += [
 ("The formal process for removing an object from the permanent collection is", "deaccessioning", "accessioning", "cataloguing", "framing", "Deaccessioning should follow written policy and approval.", "ic"),
 ("Under ICOM ethics, money raised from disposal of collection objects should be used", "solely for the benefit of the collection", "to pay staff bonuses", "to build a car park", "for private gifts", "ICOM says proceeds should be used only for collections.", "ic"),
 ("Before any disposal, the museum should be sure that it has", "legal title and the formal approval of the governing body", "a good photograph", "a new building", "a beautiful label", "Disposal needs title, a policy and approval.", "ic"),
 ("A suitable first step for objects that the museum decides to dispose of is to", "offer them to other public museums", "sell on the street", "bury them", "give to a staff member", "Offers to public institutions keep objects in the public domain.", "ic"),
 ("The return of cultural property to the country or community of origin is called", "repatriation", "accession", "valuation", "taxidermy", "Repatriation is the return of objects to their origin.", "ic"),
 ("The return of property to its original owner, such as property lost during war, is called", "restitution", "evaluation", "interpretation", "cataloguing", "Restitution concerns return to the original owner.", "ic"),
 ("When a museum holds human remains, it should", "treat them with dignity and respect the beliefs of the community of origin", "put them on open display to attract visitors", "sell them", "ignore their origin", "ICOM requires respectful care of human remains.", "ic"),
 ("A museum holding sacred items of a living community should", "consult the community about care and display", "display them without consulting", "sell them", "hide the records", "Respect for source communities is an ethical duty.", "ic"),
 ("An object that is damaged beyond repair and has no research value may be considered for", "deaccession through a documented process", "immediate disposal without records", "gift to staff", "sale on the internet without approval", "Even damaged objects are disposed of only by procedure and with records.", "sp"),
 ("Which of the following is an unethical reason for deaccessioning?", "To raise money for general running costs of the museum", "Duplicates with no further use", "Object returned to rightful owner", "Object beyond repair and hazardous", "ICOM says proceeds must go only to collections care.", "ic"),
 ("A museum should keep records of a deaccessioned object", "permanently, including the reason, date and where it went", "for one week", "not at all", "only if it was expensive", "Records must remain for accountability.", "sp"),
]
# ---- 11. ICOM Code of Ethics and professional conduct
_M += [
 ("ICOM stands for", "International Council of Museums", "International Committee of Monuments", "Indian Council of Museums", "International Centre of Memory", "ICOM is the international organisation of museums and museum professionals.", "ic"),
 ("The first principle of the ICOM Code of Ethics states that museums", "preserve, interpret and promote the natural and cultural inheritance of humanity", "exist to make profit", "may sell any object", "need not keep records", "Museums are responsible for tangible and intangible heritage.", "ic"),
 ("According to the ICOM code, museums that hold collections do so", "in trust for the benefit of society and its development", "for the personal gain of staff", "for secret use", "only for tourists", "Collections are held in public trust.", "ic"),
 ("ICOM Code of Ethics says museum staff should not", "collect for themselves in competition with the museum", "document objects", "help visitors", "protect the collection", "Staff should not compete with the museum in personal collecting.", "ic"),
 ("A museum professional who accepts a valuable private gift from a dealer who supplies the museum risks", "a conflict of interest", "better lighting", "lower humidity", "better security", "Gifts from suppliers can affect impartial decisions.", "ic"),
 ("According to ICOM, museums should provide access to their collections", "as far as is practical and subject to safety and legal limits", "to no one", "only to the director", "only to foreigners", "Access should be as wide as security and care permit.", "ic"),
 ("The ICOM Red List of Cultural Objects at Risk is used to", "help identify objects likely to be illegally traded", "list museum shops", "list staff salaries", "list cleaning products", "Red Lists show categories of objects at high risk of illicit trade.", "ic"),
 ("ICOM, the International Council of Museums, was founded in", "1946", "1846", "1976", "2006", "ICOM was created in 1946 and is based in Paris.", "imd"),
 ("Under the ICOM code, exhibitions should be", "accurate, balanced and based on sound research", "invented", "biased in one direction", "unreferenced", "Exhibits must present material honestly.", "ic"),
 ("Cultural heritage from a community should be displayed", "with respect for the community's values and, where appropriate, with its consent", "without any consultation", "for pure shock value", "with mocking text", "ICOM urges consultation with source communities.", "ic"),
 ("A museum staff member that is offered a loan of an object that the staff member suspects is stolen should", "report the concern and refuse to take part", "accept quietly", "hide it", "sell it", "Museums must not take part in illicit traffic.", "ic"),
 ("The International Museum Day is celebrated every year on", "18 May", "1 January", "15 August", "25 December", "ICOM has celebrated 18 May as International Museum Day since 1977.", "imd"),
]
# ---- 12. Legal frameworks and conventions
_M += [
 ("The 1970 UNESCO Convention deals with", "prohibiting and preventing illicit import, export and transfer of ownership of cultural property", "tourism visas", "labour standards", "marine fishing", "It is the main treaty against illicit traffic in cultural property.", "u70"),
 ("The 1972 UNESCO Convention is known as the", "World Heritage Convention", "Intangible Heritage Convention", "Hague Convention", "Ramsar Convention", "It protects cultural and natural heritage of outstanding universal value.", "u72"),
 ("The 2003 UNESCO Convention concerns", "safeguarding of intangible cultural heritage", "underwater heritage", "illicit trade", "armed conflict", "It created the lists of intangible heritage.", "u03"),
 ("The 1954 Hague Convention protects cultural property", "in the event of armed conflict", "from pests", "from floods caused by climate", "from tourists", "The Hague Convention concerns cultural property in war.", "h54"),
 ("The distinctive blue and white shield symbol marks", "cultural property protected under the Hague Convention", "a tourist cafe", "a hospital in peacetime", "a police post", "The Blue Shield emblem marks protected cultural property.", "h54"),
 ("The 1995 UNIDROIT Convention concerns", "stolen or illegally exported cultural objects", "textile trade", "carbon trading", "river water", "It supports return of stolen objects.", "uni"),
 ("An 'export permit' for cultural objects is needed to", "control and record legal movement of cultural property out of a country", "reduce visitors", "increase humidity", "paint the objects", "Permits help prevent illicit export.", "bt"),
 ("In Bhutan the Movable Cultural Property Act was enacted in", "2005", "1905", "1985", "2015", "The Movable Cultural Property Act of Bhutan is dated 2005.", "bt"),
 ("Under Bhutan's Movable Cultural Property Act 2005, the body that is the final authority for identifying cultural property is the", "Department of Culture", "Department of Tourism", "Royal Bhutan Police", "Customs only", "The Act gives the Department of Culture the authority to identify cultural property.", "bt"),
 ("In Bhutan, cultural property of a Lhakhang or owner that is registered in a thram under the Movable Cultural Property Act may NOT be", "sold, gifted or exchanged without legal authority", "photographed for records", "cleaned with a dry cloth", "recorded in the register", "The Act restricts sale, exchange, gift or damage of registered property.", "bt"),
 ("The documents in which the Movable Cultural Property Act of Bhutan records registered movable cultural property are called a", "thram", "ticket", "passport", "exhibition label", "Registered cultural property is entered in a thram.", "bt"),
 ("A museum's copyright policy should deal with", "reproduction and use of images of collections", "rainfall data", "bus timetables", "employee leave", "Image rights and reproductions are managed by policy.", "gen"),
 ("A 'repatriation claim' by a community must be examined by the museum", "fairly, with evidence and under a published policy", "by ignoring it", "by selling the object first", "by hiding the object", "ICOM stresses open, fair response to claims.", "ic"),
]
# ---- 13. Exhibition planning and design
_M += [
 ("The first step in planning a new exhibition is usually to", "define the concept, theme, audience and objectives", "order paint", "print tickets", "buy food", "Clear aims guide every later decision.", "gen"),
 ("A 'storyline' of an exhibition means", "the planned sequence of messages told through objects and text", "its electricity bill", "the staff list", "the pest control plan", "The storyline organises themes and key messages.", "gen"),
 ("A 'big idea' of an exhibition is", "a single main message the visitor should take away", "a type of lamp", "a ticket type", "a cleaning rule", "A focused big idea keeps the exhibition coherent.", "gen"),
 ("An exhibition brief is a document that", "sets out aims, audience, budget, timeline and requirements for the exhibition", "records visitor opinions", "lists collection pests", "gives staff holidays", "The brief is used by the design team.", "gen"),
 ("A 'circulation plan' or visitor flow plan in a gallery shows", "how visitors are expected to move through the exhibition", "where the pests live", "the staff car park only", "weather forecasts", "Flow design avoids crowding and confusion.", "gen"),
 ("A 'mock-up' in exhibition design is", "a rough model to test a display or graphic before final production", "a theft of objects", "an insurance claim", "a final invoice", "Mock-ups help catch errors early.", "gen"),
 ("The 'critical path' in exhibition production refers to", "the sequence of tasks that determines the minimum time needed for the project", "a path to the shop", "a corridor for guards", "a fire exit only", "Critical-path planning helps schedule dependent tasks.", "gen"),
 ("A 'formative evaluation' during exhibition development is done to", "test ideas with visitors and improve the exhibit before it opens", "count tickets after closing", "price the objects", "check pests", "Formative evaluation takes place while design is still flexible.", "gen"),
 ("A 'summative evaluation' of an exhibition is done", "after it opens, to judge whether goals were achieved", "before the idea", "only by designers", "to buy objects", "Summative evaluation assesses overall results.", "gen"),
 ("In a thematic exhibition, objects are arranged by", "subject or idea", "alphabet only", "weight only", "colour only", "Thematic display groups objects around a concept.", "gen"),
 ("In a chronological exhibition, objects are arranged by", "time order", "price", "size", "donor name", "Chronological display follows time.", "gen"),
 ("A permanent exhibition is usually renewed", "from time to time, since content and technology age", "never", "every day", "only after theft", "Even permanent displays need periodic refresh.", "gen"),
 ("When designing an exhibition, a conservator should be consulted early to", "advise on environmental and display risks to objects", "choose paint colours", "write the ticket price", "pick a restaurant", "Conservation advice is needed at the planning stage.", "gen"),
]
# ---- 14. Display, mounts, cases and lighting for display
_M += [
 ("A showcase used for sensitive objects should be", "made from stable materials that do not emit harmful vapours", "built from fresh unsealed timber and fresh paint", "made of soft rubber with strong smell", "open to any visitor touch", "Materials in cases must be tested for off-gassing.", "gen"),
 ("A mount for an object on display should", "support it fully without stress and be reversible", "pierce the object with nails", "glue the object permanently", "squeeze the object with wire", "Mounts must support and not damage.", "gen"),
 ("Fibre-optic or LED lighting is often chosen in cases because it", "produces little heat and little or no ultraviolet", "gives only red light", "has heavy cables", "is always very hot", "Cool, UV-free light protects objects.", "cci"),
 ("A UV filter on a window or lamp is used to", "reduce ultraviolet radiation that fades materials", "make lamps hotter", "increase visitor numbers", "trap insects", "UV causes fading and chemical breakdown.", "cci"),
 ("Exposure of an object to light is measured by", "lux-hours (illuminance multiplied by time)", "kilograms", "metres per second", "litres", "Light dose is lux multiplied by hours.", "cci"),
 ("Lighting levels for very light-sensitive materials such as textiles and works on paper are usually kept", "low", "very high", "equal to sunlight", "as bright as stage light", "Light damage is cumulative and irreversible, so low levels are used.", "cci"),
 ("Rotating light-sensitive objects out of display for rests helps", "limit total light exposure", "increase insects", "reduce records", "increase dust", "Rotation reduces cumulative light dose.", "cci"),
 ("A dust cover or sealed showcase helps to protect objects from", "dust, pollutants and uncontrolled humidity changes", "visitors' opinions", "label errors", "ticket sales", "Cases create a stable microenvironment.", "gen"),
 ("Silica gel in a display case is used to", "buffer relative humidity", "increase pests", "produce light", "glue objects", "Conditioned silica gel stabilises RH.", "cci"),
 ("Objects in a gallery should not be placed", "directly in front of a sunny window without protection", "on a stable plinth", "in a case", "under filtered light", "Direct sunlight raises light, UV and temperature.", "cci"),
 ("A 'sightline' in display design refers to", "the line of sight of a visitor to an object", "a long rope", "a type of rope barrier", "a security wire", "Sightlines decide visibility and label position.", "gen"),
 ("Recommended practice for placing objects at an easy viewing height should consider", "both standing adults and wheelchair users and children", "tall adults only", "guards only", "nobody", "Inclusive design means varied viewers.", "gen"),
 ("Hanging a heavy object on a thin hook is poor practice mainly because", "the load may exceed the fixing and the object may fall", "it reduces pests", "it increases light", "it cleans the object", "Mounting must be strong enough for the weight.", "gen"),
]
# ---- 15. Interpretation and labels
_M += [
 ("Interpretation in a museum means", "helping visitors understand meaning and significance of objects", "hiding objects", "translating books only", "selling items", "Interpretation connects objects to ideas and people.", "gen"),
 ("A 'text panel' at the start of a gallery is usually", "an introduction to the theme of the gallery", "a price list", "a fire notice only", "an advertisement for pests", "Introductory panels provide the main theme.", "gen"),
 ("A good label length for most visitors is", "short, often under about 50 to 75 words", "more than 1000 words", "a full book", "a single letter", "Labels must be concise because visitors read little.", "gen"),
 ("A 'multi-sensory' exhibit may use", "touchable replicas, sound and smell as well as sight", "only locked cases", "only dust", "only boxes", "Multi-sensory methods include more visitors.", "gen"),
 ("An audio guide is mainly used to", "give spoken interpretation as visitors move through the exhibition", "record visitors' heartbeats", "detect pests", "increase humidity", "Audio guides add layered information.", "gen"),
 ("Interactive exhibits are useful because they", "involve visitors actively in learning", "reduce interest", "damage objects always", "avoid all learning", "Active involvement helps understanding.", "gen"),
 ("A replica or handling object is provided so that visitors can", "touch and handle without risk to original objects", "damage the originals", "steal the objects", "play outside", "Replicas protect originals.", "gen"),
 ("Labels for objects from a living culture should be written", "with accurate local names and community input", "without checking facts", "to mock the people", "with invented stories", "Accuracy and respect are essential.", "ic"),
 ("A 'tombstone label' gives", "basic facts such as title, maker, date, material and number", "a long story only", "a joke", "a price", "It identifies the object in brief.", "gen"),
 ("A 'thematic label' or interpretive label", "explains the significance of an object within a story", "lists inventory numbers only", "gives staff names", "shows ticket costs", "It goes beyond identification.", "gen"),
 ("A 'hands-on' station in a children's gallery should be", "durable, safe and easy to maintain", "fragile and sharp", "toxic", "unsupervised and dangerous", "Children's exhibits should be robust and safe.", "gen"),
 ("Storytelling in an exhibition helps to", "make information memorable and emotionally engaging", "hide objects", "reduce interest", "delay opening", "Stories link facts to meaning.", "gen"),
]
# ---- 16. Museum education and learning
_M += [
 ("A school programme in a museum is best designed to", "link with the school curriculum and learning goals", "ignore teachers", "avoid objects", "be only entertainment", "Curriculum links make visits useful for schools.", "gen"),
 ("Learning through direct experience with real objects is often called", "object-based learning", "rote memorising", "distance reading", "silent copying", "Object-based learning uses real objects to build understanding.", "gen"),
 ("A 'pre-visit' resource for teachers helps by", "preparing students before they arrive", "closing the museum", "reducing learning", "stopping questions", "Preparation improves the quality of the visit.", "gen"),
 ("A guided tour is useful because it", "gives interpretation and allows questions", "prevents learning", "hides objects", "charges the visitors extra for all", "A guide connects the visitor with ideas.", "gen"),
 ("The different ways in which people prefer to learn, such as seeing, hearing or doing, are often referred to as", "learning styles or preferences", "pest types", "insurance types", "paint types", "Museums try to offer varied activities.", "gen"),
 ("A museum outreach programme takes", "museum resources and activities to people outside the museum", "visitors into storage", "objects to the thief", "staff to holiday", "Outreach reaches schools and communities.", "gen"),
 ("A 'museum kit' or 'loan box' for schools usually contains", "handling objects, replicas and teaching notes", "original rare treasures", "dangerous chemicals", "ticket machines", "Loan boxes use safe handling collections.", "gen"),
 ("Learning in museums is often described as 'free-choice learning' because", "visitors choose what to see and how long to stay", "visitors are tested daily", "visitors cannot move", "everything is compulsory", "Visitors direct their own learning.", "gen"),
 ("A workshop on traditional craft in a museum is an example of", "participatory education", "pest control", "storage design", "loan documentation", "Participation helps to teach heritage skills.", "gen"),
 ("A good museum educational activity for young children should be", "short, active and age appropriate", "very long and silent", "technical and abstract", "dangerous", "Age-appropriate design keeps attention.", "gen"),
 ("The use of worksheets in a museum is a way to", "focus observation and encourage questions", "reduce looking", "damage objects", "increase noise", "Worksheets guide students' attention.", "gen"),
 ("Teacher training in a museum aims to", "help teachers use museum resources in classes", "replace all schools", "close the museum", "reduce visits", "Teachers become partners in learning.", "gen"),
]
# ---- 17. Visitor studies and evaluation
_M += [
 ("Visitor studies are carried out to", "understand who visits, why, and how they experience the museum", "sell objects", "paint galleries", "design pest traps", "Research shapes better services.", "gen"),
 ("A 'visitor survey' is an example of", "gathering data directly from visitors", "pest monitoring", "condition survey", "audit of objects", "Surveys collect opinions and demographics.", "gen"),
 ("Watching and recording how visitors move through galleries without disturbing them is called", "tracking observation", "taxidermy", "auditing", "accessioning", "Observation shows behaviour.", "gen"),
 ("'Dwell time' in visitor studies means", "the time a visitor spends at an exhibit", "the time an object is in storage", "the time of the loan", "the time the museum closes", "It measures engagement.", "gen"),
 ("An exit survey is usually given", "as visitors leave the museum", "before they enter", "one year before", "to objects", "It captures visits fresh in memory.", "gen"),
 ("A 'focus group' in museum research is", "a small group discussion led to explore opinions", "a lighting device", "a storage unit", "a pest trap", "Focus groups provide in-depth views.", "gen"),
 ("A comment book in the gallery gives", "informal feedback from visitors", "storage data", "legal title", "pest counts", "It provides simple qualitative feedback.", "gen"),
 ("A 'non-visitor' study aims to find out", "why some people do not visit the museum", "how many pests exist", "how heavy an object is", "what the staff eat", "Understanding barriers helps widen access.", "gen"),
 ("Visitor 'demographics' refers to", "characteristics such as age, gender and place of residence", "weather data", "pest species", "object age", "Demographics describe the audience.", "gen"),
 ("Sampling in a visitor survey should be", "representative of the visitor population", "limited to friends", "limited to staff", "limited to one visitor", "Representative sampling gives reliable findings.", "gen"),
 ("If a survey shows that many visitors cannot read the labels, the museum should", "improve legibility and language of the labels", "ignore the result", "remove all objects", "close the museum", "Evidence should lead to changes.", "gen"),
 ("The 'front-end evaluation' is carried out", "at the very beginning to learn what the public knows and wants", "after closing", "after theft", "after the loan", "Front-end studies inform concepts.", "gen"),
]
# ---- 18. Accessibility and inclusion
_M += [
 ("A ramp at the museum entrance mainly helps", "wheelchair users and people with prams", "pests", "thieves", "objects only", "Ramps give step-free access.", "gen"),
 ("Tactile models and Braille labels mainly help", "visually impaired visitors", "hearing aids", "moths", "security guards", "These resources make exhibits accessible by touch.", "gen"),
 ("Subtitles or sign-language interpretation in a video mainly help", "deaf and hard-of-hearing visitors", "blind visitors", "pests", "the conservator", "They give access to audio content.", "gen"),
 ("'Universal design' in museums aims at", "creating spaces and exhibits usable by as many people as possible", "serving only experts", "serving only the director", "excluding families", "Inclusive design benefits everyone.", "gen"),
 ("Seating at intervals in the galleries is helpful for", "older visitors and people who tire easily", "pests", "thieves", "staff only", "Rest points improve comfort and access.", "gen"),
 ("Large print labels help", "visitors with low vision", "pest control", "loan admin", "insurance", "Readable text widens access.", "gen"),
 ("Offering free or discounted entry for local school children mainly supports", "access for people who might otherwise not visit", "pest control", "higher insurance", "lower security", "Fee policies can reduce barriers.", "gen"),
 ("Cultural inclusion in a museum means", "reflecting the heritage and voices of different communities", "serving one group only", "excluding minorities", "ignoring local history", "Museums should represent diverse communities.", "ic"),
 ("A quiet hour for visitors with sensory sensitivities is an example of", "an accessibility initiative", "a security breach", "a pest problem", "a loan", "Adjusted sessions help people with sensory needs.", "gen"),
 ("Width of the pathways in a gallery should allow", "wheelchairs to pass and turn", "only slim persons", "none", "only staff", "Adequate width is essential.", "gen"),
 ("Information about a museum in the local language is important because", "it ensures local people can understand and take part", "it reduces pests", "it increases heat", "it reduces labels", "Language access supports inclusion.", "gen"),
 ("Staff training on visitor needs, including disability awareness, helps to", "give respectful and effective service", "slow the museum", "raise insurance", "increase pests", "Trained staff make visits easier.", "gen"),
]
# ---- 19. Storage
_M += [
 ("A good storage room for a collection should be", "clean, secure, stable in climate and free from pests", "damp and dark with leaks", "next to the kitchen", "open to the public", "Storage must protect from all agents of deterioration.", "cci"),
 ("Objects in storage should be kept", "off the floor on shelves or pallets", "directly on the ground", "next to leaking pipes", "in direct sun", "Raising objects protects from floods and pests.", "cci"),
 ("Heavy objects should generally be stored", "on lower shelves", "on the highest shelves", "on top of fragile items", "hanging from ceilings", "Low placement reduces fall risk and injury.", "gen"),
 ("Textiles such as flags and robes are best stored", "flat or rolled on large-diameter acid-free tubes with tissue", "folded tightly in plastic bags", "hung by thin wire", "crumpled in a wooden box", "Rolling or flat storage with padding limits creasing and stress.", "cci"),
 ("Paintings on canvas or thangkas stored in racks should be", "supported without the surface touching other objects", "stacked face to face", "rolled very tight", "leaned on hot pipes", "Separation prevents abrasion and damage.", "gen"),
 ("A 'storage mount' or padded cradle for an object in a drawer is used to", "support its shape and prevent movement", "colour the object", "hide the object", "increase weight", "Custom supports reduce handling stress.", "gen"),
 ("Archival polyethylene foam and acid-free tissue are commonly used in storage as", "inert padding materials", "adhesives", "paints", "poisons", "They are stable cushioning materials.", "cci"),
 ("Storage furniture of powder-coated metal is often preferred to unsealed timber because", "it does not release acidic vapours", "it is cheaper always", "it attracts pests", "it burns well", "Metal furniture avoids off-gassing.", "cci"),
 ("Compact mobile shelving in a store requires", "checks for weight, vibration and earthquake safety", "no planning", "no floor strength", "darkness only", "Structural capacity and movement must be controlled.", "gen"),
 ("A store should be cleaned using", "regular dry methods such as vacuuming with a filter", "heavy water jets", "strong acids", "wet mops on objects", "Dry methods reduce moisture and chemicals.", "cci"),
 ("Food and drink are not allowed in storage areas because they", "attract pests and risk spills", "improve humidity", "protect objects", "help ventilation", "Pests find food sources inside stores.", "cci"),
 ("A 'quarantine' or isolation area is used for", "new or incoming objects to be checked for pests and mould before entering the store", "visitors who are ill", "finished displays", "ticket sales", "Quarantine prevents infestation of the main collection.", "cci"),
 ("A store that receives sunlight through windows should have", "blinds or filters and few or no windows", "large bare windows", "mirrors", "bright lamps all day", "Stores should be dark when not in use.", "cci"),
]
# ---- 20. Handling, packing and transport
_M += [
 ("Before moving an object, the first thing to do is to", "plan the route, check the object's condition and prepare the space", "pick it up quickly", "run with it", "ask visitors to help", "Planning reduces accidents.", "gen"),
 ("A fragile object should be carried", "with both hands or on a tray with support under the object", "by its handle only", "by a thin rim", "tucked under the arm", "Handles and rims may be weak.", "gen"),
 ("Wearing jewellery or watches when handling objects is not advised because", "they can scratch or catch on objects", "they increase humidity", "they attract insects", "they reduce light", "Accessories may snag or damage.", "gen"),
 ("For handling metal objects, clean cotton or nitrile gloves are used to", "prevent skin oils and salts from touching the surface", "increase heat", "avoid reading labels", "reduce sound", "Perspiration can cause corrosion on metals.", "cci"),
 ("When handling unglazed paper or photographs, the best practice is to", "use clean dry hands or nitrile gloves and support the whole sheet", "grab by one corner", "use sticky tape", "hold with wet hands", "Support prevents tears.", "gen"),
 ("A trolley used to move museum objects should have", "padded shelves, brakes and stable wheels", "no brakes", "sharp edges", "high speed", "Safe trolleys reduce movement and shock.", "gen"),
 ("Packing an object for transport should absorb", "shocks and vibration and stop movement inside the box", "all visitors", "all light", "all labels", "Cushioning protects from vibration.", "gen"),
 ("A 'crate' used for transport of fine art is often lined with", "polyethylene foam or similar cushioning", "stones", "wet newspaper", "metal chips", "Foam absorbs shock.", "gen"),
 ("A sealed transport case with silica gel may be used to", "keep humidity stable during transport", "make the object heavier", "reduce records", "increase vibration", "Humidity buffering protects from changes.", "cci"),
 ("An object being carried upstairs by two people should be", "moved with clear communication and a spotter on the stairs", "carried in the dark", "thrown", "dragged", "Clear instructions prevent accidents.", "gen"),
 ("Heavy objects such as stone sculptures should be lifted using", "proper equipment and enough trained staff", "bare hands only", "visitors", "ropes without testing", "Lifting equipment prevents injury.", "gen"),
 ("Objects moved from cold storage to a warm room should be", "allowed to acclimatise gradually before unpacking", "unpacked at once", "dipped in water", "heated by hair-dryer", "Sudden temperature change can cause condensation.", "cci"),
]
# ---- 21. Security
_M += [
 ("The idea of 'defence in depth' in museum security means", "using several layers of protection around the collection", "relying on one lock", "hiring one guard", "keeping no records", "Layers of deterrence, detection, delay and response give stronger protection.", "gen"),
 ("The four basic functions of security are deterrence, detection, delay and", "response", "decoration", "disposal", "display", "Response completes the security chain.", "gen"),
 ("A sensor that detects movement inside a gallery after closing is a", "motion or intrusion detector", "humidity data logger", "light meter", "pest trap", "Intrusion detectors raise an alarm.", "gen"),
 ("The main purpose of CCTV in a museum is", "to deter theft and record incidents", "to heat the galleries", "to measure RH", "to print labels", "Cameras help deter and investigate.", "gen"),
 ("Key control in a museum means", "recording who holds keys and limiting copies", "leaving keys in doors", "making many copies", "hiding keys in the garden", "Strict key control limits unauthorised access.", "gen"),
 ("Many serious museum thefts are linked to", "insiders with access, so staff vetting and access limits matter", "pests only", "weather", "tourists only", "Insider risk is real and managed by procedures.", "gen"),
 ("A visitor bag policy such as bag checks or cloakrooms is intended to", "reduce theft and accidental damage", "increase heat", "attract insects", "raise fees", "Bags can hide stolen items or hit objects.", "gen"),
 ("A 'two-person rule' in storage areas means", "no single person works alone in sensitive areas", "two people paint the area", "two keys on a ring", "two objects per box", "Two people limit theft risk.", "gen"),
 ("A display case can be better protected against theft by", "using laminated glass and secure fixings", "using thin glass", "leaving it unlocked", "putting the key on top", "Laminated glass resists breaking.", "gen"),
 ("An alarm system is of little value unless", "there is a trained response when it sounds", "it makes noise", "it is painted", "it is hidden", "Detection without response is ineffective.", "gen"),
 ("The photographs and detailed descriptions of objects help in recovery after theft because", "they help police and dealers identify the stolen objects", "they raise insurance", "they attract thieves", "they reduce pests", "Object ID records are used to trace stolen items.", "oid"),
 ("After a theft is discovered, the first action by staff should be to", "secure the scene, inform the security manager and the police", "clean the area", "move other objects", "tell the press first", "Preserving evidence helps recovery.", "gen"),
]
# ---- 22. Fire protection
_M += [
 ("Smoke detectors in a museum are used to", "give early warning of fire", "measure light", "reduce humidity", "kill pests", "Early detection reduces damage.", "cci"),
 ("A suitable portable extinguisher for fires in electrical equipment is one containing", "carbon dioxide", "plain water", "foam on live equipment", "wet sand only", "Water on live electrics is dangerous.", "cci"),
 ("Water sprinklers in museums can be used when they are", "well designed and maintained, balancing damage by water and fire", "never allowed anywhere", "always dangerous", "irrelevant to buildings", "Systems must be designed with the risks in mind.", "cci"),
 ("Gaseous fire suppression systems using inert gases are sometimes chosen for stores because they", "put out fires without leaving water damage", "add water", "increase fires", "melt objects", "They avoid wetting objects.", "cci"),
 ("Fire doors and compartments in a museum building help to", "slow the spread of fire and smoke", "increase fire spread", "help pests", "increase heat", "Compartmentation limits damage.", "cci"),
 ("A common cause of museum fires is", "faulty electrical wiring", "moths", "labels", "silica gel", "Electrical faults are a leading cause.", "cci"),
 ("Open flames such as candles and butter lamps inside historic buildings are a particular risk because", "they can ignite wood, textiles and paper", "they cool the building", "they remove pests", "they reduce light", "Open flame must be controlled and supervised.", "cci"),
 ("A 'fire evacuation plan' should show", "exits, assembly points and staff roles", "ticket prices", "pests", "collection value", "Clear plans guide safe exit.", "cci"),
 ("Regular fire drills are needed so that", "staff and visitors know what to do", "objects are polished", "labels are renewed", "pests leave", "Practice prepares the people.", "cci"),
 ("Fire extinguishers must be", "checked and serviced regularly and staff trained to use them", "locked in cupboards", "hidden", "never used", "Maintenance and training make them effective.", "cci"),
 ("Duplicate records of the accession register should be kept in a fire-resistant cabinet or off-site mainly because", "the register is the museum's primary record and cannot easily be replaced", "paper attracts pests", "it makes the register lighter", "it improves label colours", "Duplicates and fireproof storage protect records.", "cci"),
]
# ---- 23. Disaster and risk preparedness and recovery
_M += [
 ("The four phases of disaster management are commonly known as", "prevention, preparedness, response and recovery", "buying, selling, hiding and lending", "painting, framing, hanging and lighting", "dusting, mopping, sweeping and washing", "These phases are used internationally.", "bs"),
 ("A 'risk assessment' for a museum is done to", "identify hazards, their likelihood and their effect on the collection", "fix the ticket price", "design labels", "count visitors", "Risk assessment guides priorities.", "cci"),
 ("The Blue Shield is an international organisation concerned with", "protecting cultural heritage from disasters and conflict", "selling museum tickets", "pest control", "flower shows", "Blue Shield supports heritage emergency response.", "bs"),
 ("A disaster plan should contain a list of", "emergency contacts, responsibilities and procedures", "only visitors' names", "pests", "tea suppliers", "Plans must be usable in a crisis.", "bs"),
 ("The first priority in any disaster is", "the safety of people", "the safety of the shop", "the safety of labels", "the safety of tickets", "Human life comes before collections.", "bs"),
 ("Wet paper and books that cannot be dried within about 48 hours may be", "frozen to stop mould until they can be treated", "burnt", "left in a warm room", "thrown immediately", "Freezing buys time because mould grows within two to three days.", "bs"),
 ("After a flood, mould can begin to grow on wet organic materials within about", "48 to 72 hours", "one year", "ten years", "never", "Mould grows quickly in damp warm conditions.", "bs"),
 ("A disaster 'salvage team' usually includes", "trained staff who know the collection priorities", "random visitors", "thieves", "pests", "Trained people reduce further loss.", "bs"),
 ("A 'disaster kit' stored in the museum usually holds", "gloves, torches, plastic sheeting and absorbent materials", "paintings", "tickets", "decorative paper", "A ready kit speeds the response.", "bs"),
 ("A museum in an earthquake region should", "secure objects, shelves and mounts against shaking", "put objects on loose stands", "stack objects high", "remove all records", "Seismic mitigation reduces damage.", "gen"),
 ("The plan for the continuity of museum services after a disaster is called", "business continuity plan", "label plan", "tour plan", "ticket plan", "It helps the institution to resume operation.", "gen"),
 ("After an emergency, the damage to objects should be", "documented with photographs and notes before and during recovery", "ignored", "hidden", "burnt", "Documentation supports recovery and insurance.", "bs"),
 ("A 'salvage priority list' is useful because it", "tells responders which objects to rescue first", "tells visitors the way", "prices the shop", "labels the store", "Priorities guide limited resources.", "bs"),
]
# ---- 24. Intangible cultural heritage in general
_M += [
 ("According to the 2003 UNESCO Convention, intangible cultural heritage includes", "practices, expressions, knowledge and skills that communities recognise as heritage", "only buildings", "only paintings", "only coins", "ICH is living heritage passed from generation to generation.", "u03"),
 ("Which is a domain of intangible cultural heritage under the 2003 Convention?", "Performing arts", "Mining equipment", "Bank notes", "Highway roads", "Performing arts is one of five domains.", "u03"),
 ("Which is a domain of intangible cultural heritage?", "Traditional craftsmanship", "Aeroplanes", "Tax rules", "Mining machinery", "Traditional craftsmanship is a listed domain.", "u03"),
 ("Oral traditions and expressions, including language as a vehicle of heritage, are", "a domain of ICH", "not heritage", "only a museum case", "banned", "Oral traditions are the first domain in the Convention.", "u03"),
 ("Social practices, rituals and festive events are", "a domain of ICH", "not heritage", "damaging", "only decoration", "They are one of five domains.", "u03"),
 ("Knowledge and practices concerning nature and the universe are", "a domain of ICH", "unrelated to heritage", "only chemical", "only metals", "Traditional ecological knowledge is ICH.", "u03"),
 ("The word 'safeguarding' in the 2003 Convention means", "measures to ensure the viability of ICH, including identification, documentation and transmission", "locking in a store", "sale of heritage", "freezing it forever", "Safeguarding keeps the heritage alive.", "u03"),
 ("A key principle of ICH is that it is", "recreated by communities in response to their environment and history", "fixed forever", "owned only by museums", "owned by tourists", "ICH evolves and is community based.", "u03"),
 ("The role of communities in safeguarding ICH is", "central, they are the bearers and must give free prior consent", "unnecessary", "limited to ticket buying", "only observational", "Communities must be involved.", "u03"),
 ("The UNESCO list that includes ICH needing urgent action to keep it alive is the", "List of Intangible Cultural Heritage in Need of Urgent Safeguarding", "World Heritage Danger List only", "Memory of the World Register", "Red List", "This is the Urgent Safeguarding List under the 2003 Convention.", "u03"),
 ("Museums can help safeguard ICH by", "documenting it with communities and supporting its transmission", "taking it away from the people", "banning performance", "selling it", "Museums play a role through documentation and education.", "u03"),
 ("An 'inventory' of ICH is prepared to", "identify and define elements of living heritage with community participation", "count tourists", "measure rainfall", "plan roads", "Inventories are required by the Convention.", "u03"),
 ("A 'living human treasure' is a person who", "holds exceptional knowledge or skill of a traditional art and passes it on", "is wealthy", "is a government guard", "is a museum thief", "The term is used for bearers of traditional skills.", "u03"),
]
# ---- 25. Bhutanese heritage laws and institutions
_M += [
 ("Bhutan ratified the UNESCO Convention for the Safeguarding of the Intangible Cultural Heritage in", "2005", "1975", "1995", "2015", "UNESCO records Bhutan's ratification on 12 October 2005.", "bi"),
 ("Bhutan ratified the UNESCO World Heritage Convention in", "2001", "1972", "1985", "2010", "Bhutan became a State Party in October 2001.", "bw"),
 ("The Drametse Ngacham (drum dance of Drametse) was proclaimed a Masterpiece of the Oral and Intangible Heritage of Humanity in", "2005", "1955", "1985", "2020", "It was proclaimed in 2005 and later inscribed on the Representative List in 2008.", "bi"),
 ("The Drametse Ngacham was inscribed on the UNESCO Representative List of the Intangible Cultural Heritage of Humanity in", "2008", "1998", "2018", "1968", "It moved from the Masterpieces proclamation to the Representative List in 2008.", "bi"),
 ("The Drametse Ngacham is mainly a", "sacred mask dance performed at the Drametse festival", "boat race", "tea-making ritual", "archery contest", "It is a sacred mask dance honouring Guru Padmasambhava.", "bi"),
 ("The National Library and Archives of Bhutan was established in", "1967", "1867", "1987", "2007", "It was founded in 1967 in Thimphu.", "bl"),
 ("The National Library and Archives of Bhutan is chiefly known for holding", "manuscripts, xylographs and printing blocks", "only modern novels", "only tickets", "only machines", "It holds a collection of Bhutanese and Tibetan texts.", "bl"),
 ("The Ta Dzong of Trongsa today serves as which museum?", "the Royal Heritage Museum", "the Textile Museum", "the Folk Heritage Museum", "the National Library", "The Royal Heritage Museum occupies the Trongsa Ta Dzong.", "bm"),
 ("The Royal Heritage Museum in Trongsa officially opened in", "2008", "1968", "1928", "1988", "It opened in 2008 after restoration.", "bm"),
 ("The National Museum of Bhutan is housed in the old Ta Dzong at", "Paro", "Trongsa", "Haa", "Gelephu", "The National Museum occupies the Ta Dzong above Rinpung Dzong in Paro.", "bm"),
 ("A 'Ta Dzong' in Bhutan is originally a", "watchtower of a dzong", "market", "school", "rice mill", "Ta Dzongs were built as watchtowers.", "bm"),
 ("The Bhutan Textile Museum is located in", "Thimphu near the National Library", "Phuentsholing", "Mongar", "Sarpang", "It is in Thimphu close to the National Library.", "bl"),
 ("Under Bhutan's Movable Cultural Property Act 2005, permission from the Department of Culture is required to export", "non-valuable ritual objects and traditional arts and crafts", "no objects", "foodstuffs only", "newspapers only", "Export of such items needs a permit; valuable cultural property cannot be exported.", "bt"),
]
# ---- 26. Bhutanese living heritage and traditional arts
_M += [
 ("'Zorig Chusum' means", "thirteen traditional arts and crafts", "five sacred peaks", "seven rivers", "ten laws", "The term refers to the thirteen traditional arts and crafts of Bhutan.", "zc"),
 ("The National Institute for Zorig Chusum in Thimphu was established in", "1971", "1871", "1931", "2001", "It was started in 1971 to preserve traditional arts.", "zc"),
 ("Thangka is a", "painting on cloth of religious subjects", "wood carving", "stone wall", "tea cup", "A thangka is a scroll painting usually of Buddhist figures.", "zc"),
 ("In Zorig Chusum, 'Lhazo' is the art of", "painting", "weaving", "carpentry", "paper making", "Lhazo is traditional painting.", "zc"),
 ("Items sold in a museum shop should be", "consistent with the museum's mission and ethics", "any cheap goods whatever", "stolen objects", "unlabelled originals from the store", "Shop products should support the museum's purpose and respect heritage.", "gen"),
 ("A museum that charges an entrance fee should use the income mainly for", "running the museum and caring for its collections", "personal use of staff", "private gifts", "buying unrelated property", "Earned income supports the museum's public purpose.", "gen"),
 ("In Zorig Chusum, 'Tshemazo' is the art of", "embroidery and appliqué", "painting", "bronze casting", "paper making", "Tshemazo is embroidery.", "zc"),
 ("A tshechu in Bhutan is", "an annual religious festival with mask dances", "a boat race", "a type of tea", "a market in the summer", "Tshechus are festivals with cham mask dances held in dzongs and monasteries.", "bi"),
 ("A dzong in Bhutan is a", "fortress that serves as administrative and monastic centre", "private house", "shopping centre", "airport", "Dzongs have combined religious and civil roles.", "bm"),
 ("Conservation of a dzong should respect that it is", "a living building in use for religion and administration", "an empty ruin only", "a car park", "a warehouse only", "Living heritage buildings need conservation with their users.", "bt"),
 ("The traditional dress of Bhutanese men is the", "gho", "kira", "sari", "kimono", "The gho is the knee-length robe for men; the kira is for women.", "bi"),
 ("A museum documenting a living craft should record", "the maker, techniques, materials and the community context", "only the price", "only the weight", "nothing", "Context makes the record useful.", "gen"),
]

# ---------------------------------------------------------------------------------------------
def mk():
    out = []
    for i, (stem, ok, w1, w2, w3, exp, src) in enumerate(_M):
        opts = [ok, w1, w2, w3]
        random.Random(2000 + i).shuffle(opts)
        out.append(dict(key=f"N{i + 1}", new=True, type="mcq", topic=TOPIC, stem=stem, opts=opts, ans=opts.index(ok), exp=exp,
                        issues=[SRC[src]]))
    return out

Q = mk()
