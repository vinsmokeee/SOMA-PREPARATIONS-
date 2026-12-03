"""ME Technical Paper III (Subject Specialisation Paper), Library Science, BCSE 2012 - real paper (PDF sent by the founder;
exam held 14 October 2012). The PDF is a scan with no text layer: every question was typed from the page images. All
seven pages are present (the paper says seven pages).
FIRST Paper III module for the specialisation `library-science` (it had no Paper III questions or pattern). The 2012
paper is printed in the standard layout (30 MCQ x 1, 4 short answers x 5, Case 1 or Case 2 x 50), which is STANDARD, so
this module SETS this specialisation's Paper III pattern (ADDS_TO_PAPER = False). The build only deletes and re-inserts
paper_blueprint_sections rows for paper me-technical-3 WHERE subject_group_id IS NULL AND specialisation_id =
library-science; no GROUP_TIMING, so paper_group_settings (the paper's shared timing) is not touched.
Repeats: none (no live questions for this specialisation).
Replaced by new MCQs (marked new): 11 ("sixth law of library science 'Every reader his/her freedom'" - the author could
not be confirmed on the web: Wikipedia "Five laws of library science" lists later re-statements by Gorman, Simpson,
Noruzi and others but no such sixth law, so the key is uncertain) -> new MCQ on who formulated the five laws;
19 (LCSH, MeSH and Sears are "examples of" - subject heading lists are both cataloguing tools and subject description
tools, so a and c are both defensible) -> new MCQ on a subject heading list versus classification schemes.
Keys checked: 3 (Bhutan is -5498 in DDC Table 2, so the history of Bhutan is 954.98); 4 (OCLC bought Forest Press, the
DDC publisher, in 1988); 8 (phoenix schedules are completely revised DDC schedules); 18 (DDC 22, 2003, published by
OCLC); 20 (DDC 23 published in 2011); 21 (294.3 = Buddhism; Mahayana is 294.392); 29 (Dublin Core Metadata Element Set
has 15 elements).
Small fixes: MCQ 14 "Business metadata." full stop dropped; Case 2 "information.Provide"
spaced.
Re-layout: each case is printed as one 50-mark task ("mark for each sub-question is indicated in brackets", but no marks
are printed). Case 1 (Sherubtse College library automation proposal) is laid out as its four asked parts 10/15/10/15
= 50; Case 2 (Royal Thimphu College, Internet vs library) as four parts 15/12/12/11 = 50. Part II questions are printed
without sub-marks and are kept as single 5-mark questions. No figures.
Web checks (founder rule, 1 Dec 2026): Five laws of library science (Wikipedia,
https://en.wikipedia.org/wiki/Five_laws_of_library_science); OCLC Dewey history (https://www.oclc.org/en/dewey/resources.html);
Dublin Core Metadata Element Set 1.1, 15 elements (https://www.dublincore.org/specifications/dublin-core/dces/);
NISO "Understanding Metadata" (descriptive, structural, administrative; https://www.niso.org/publications/understanding-metadata-2017).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Library Science): BCSE 2012, batch 1"
GROUP_TAG = "library2012"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "library-science"
MIN_WORDS = 0
ADDS_TO_PAPER = False  # first Paper III batch of this specialisation: sets its pattern (STANDARD), touches no other
SOURCE = {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Library Science"

MCQ = r"""[
{"n": 1, "stem": "UKMARC is developed on the analogy of", "opts": ["UNIMARC", "CCF", "US MARC", "CANMARC"]},
{"n": 2, "stem": "Sear's List of Subject Headings (SLSH) is mainly used for", "opts": ["Small and medium libraries", "Special libraries", "Academic libraries", "College libraries"]},
{"n": 3, "stem": "The DDC number for Bhutan is", "opts": ["954", "954.98", "954.96", "954.92"]},
{"n": 4, "stem": "The Online Computer Library Center (OCLC) of Dublin, Ohio, United States, acquired the trademark and copyrights associated with", "opts": ["UDC", "CC", "LOC", "DDC"]},
{"n": 5, "stem": "Resource Description and Access is built on the foundations of", "opts": ["ISBD", "AACR2", "MARC21", "UNIMARC"]},
{"n": 6, "stem": "Where should be the publisher's name in a cataloguing record?", "opts": ["Before the edition statement", "After the date of publication", "Between the place of publication and the date of publication", "Before the place of publication"]},
{"n": 7, "stem": "Which one of the following is not a part of the MARC record structure?", "opts": ["Leader", "Directory", "Record terminator", "Check digit"]},
{"n": 8, "stem": "Phoenix schedules are part of which classification", "opts": ["DDC", "NLM", "LOC", "UDC"]},
{"n": 9, "stem": "Which one of the following is a client-server protocol for accessing bibliographic databases", "opts": ["Z39.2", "Z39.83", "Z39.50", "Z39.86"]},
{"n": 10, "stem": "RFID uses tiny microchips in tags to hold and transmit detailed data about the item tagged. RFID stands for", "opts": ["Radio Frequency Identification Directory", "Radio Frequency Identification", "Radio Frequency Inventory", "Radio Frequency Identity"]},
{"n": 12, "stem": "Resource Description and Access (RDA) is a standard for", "opts": ["Classification", "Cataloguing", "Searching", "Browsing"]},
{"n": 13, "stem": "The concept of Selective Dissemination of Information (SDI) was introduced by", "opts": ["Hans Peter Luhn", "Edward Housman", "S. R. Ranganathan", "Derek Austin"]},
{"n": 14, "stem": "Metadata is structured data about data. According to the National Information Standards Organization, metadata can be divided into 3 categories namely descriptive metadata, structural metadata, and", "opts": ["Technical metadata", "Business metadata", "Administrative metadata", "Guide metadata"]},
{"n": 15, "stem": "The third summary of DDC contains the", "opts": ["Thousand sections", "Hundred sections", "Ten sections", "The Standard Subdivisions"]},
{"n": 16, "stem": "Accession Number means", "opts": ["Call Number of a book", "Unique Number for a book inside a particular library", "Book Number", "Class number"]},
{"n": 17, "stem": "Relative Index is the starting point for practical classification in", "opts": ["DDC", "UDC", "LOC", "NLM"]},
{"n": 18, "stem": "Dewey Decimal Classification (DDC) 22nd edition is published by?", "opts": ["UNESCO", "CILIP", "ALA", "OCLC"]},
{"n": 20, "stem": "DDC 23rd edition was published in the year", "opts": ["2003", "2011", "1997", "1911"]},
{"n": 21, "stem": "The DDC number 294.3 is assigned to", "opts": ["Jainism", "Hinduism", "Mahayana Buddhism", "Buddhism"]},
{"n": 22, "stem": "Dublin Core is a", "opts": ["Content management tool", "E-Library software", "Metadata standard", "Internet Protocol"]},
{"n": 23, "stem": "AACR2 has been succeeded by", "opts": ["AACR", "International Standard Bibliographic Description", "MARC standards", "Resource Description and Access"]},
{"n": 24, "stem": "MeSH is the name of a", "opts": ["Medical library", "Library catalogue", "Controlled vocabulary", "Dictionary"]},
{"n": 25, "stem": "What is Trade bibliography?", "opts": ["List of Author Bibliography", "List of Special Bibliography", "List of books in print or for sale compiled by a publisher", "List of books of trade Library"]},
{"n": 26, "stem": "\"Royal Society for Protection of Nature\" is a", "opts": ["Personal Author", "Pseudonymous Author", "Periodical publication", "Corporate Author"]},
{"n": 27, "stem": "CIP is the information which is usually put on the verso of the title page of a book. CIP is the data for a work, prepared in advance of publication by the national library of the country where the work is principally published. CIP stands for", "opts": ["Cataloguing in Publication", "Classification in Publication", "Cataloguing in Print", "Call Number in Print"]},
{"n": 28, "stem": "Which table deals with 'Standard Subdivisions' in DDC?", "opts": ["Table 1", "Table 3", "Table 5", "Table 7"]},
{"n": 29, "stem": "Dublin core metadata consists of", "opts": ["13 elements", "15 elements", "14 elements", "16 elements"]},
{"n": 30, "stem": "Technical section of a library performs mainly two functions, namely classification and", "opts": ["Accessioning", "Bills payment", "Cataloguing", "Shelving"]}
]"""

KEY = {
    1: ("c", "UKMARC (British Library) was developed in 1969 on the model of the Library of Congress MARC II format, later called USMARC."),
    2: ("a", "Sears List of Subject Headings is a simpler list designed for small and medium-sized (school and public) libraries; large libraries use LCSH."),
    3: ("b", "In DDC Table 2 Bhutan is -5498, so the history of Bhutan is 954.98 (954 = South Asia/ India)."),
    4: ("d", "OCLC acquired Forest Press, the publisher of the Dewey Decimal Classification, in 1988, and with it the DDC trademarks and copyrights."),
    5: ("b", "RDA (2010) was developed as the successor to AACR2 and is built on its foundations, aligned with the FRBR/ FRAD models."),
    6: ("c", "In the publication area the order is place of publication : publisher's name, date of publication (e.g. Thimphu : KMT, 2012)."),
    7: ("d", "A MARC record has a leader, a directory, variable fields with field and record terminators; a check digit belongs to ISBN/ ISSN, not the MARC structure."),
    8: ("a", "Phoenix schedules are completely revised (re-built) schedules in the Dewey Decimal Classification, e.g. 004-006 and 780 Music."),
    9: ("c", "ANSI/NISO Z39.50 is the client-server protocol for searching and retrieving records from remote bibliographic databases."),
    10: ("b", "RFID = Radio Frequency Identification; libraries use it for self-check, security and stock-taking."),
    12: ("b", "RDA is a content standard for cataloguing (resource description and access), the successor of AACR2."),
    13: ("a", "Hans Peter Luhn of IBM proposed Selective Dissemination of Information in 1958."),
    14: ("c", "NISO divides metadata into descriptive, structural and administrative metadata."),
    15: ("a", "DDC summaries: first = ten main classes, second = hundred divisions, third = thousand sections."),
    16: ("b", "The accession number is a unique serial number given to each item as it is added to a particular library's stock."),
    17: ("a", "The Relative Index of the DDC brings together aspects of a subject scattered in the schedules and is the usual starting point for classifying."),
    18: ("d", "DDC 22 (2003) was published by OCLC (through its Forest Press division)."),
    20: ("b", "DDC 23 was published in 2011."),
    21: ("d", "294.3 is Buddhism (294.4 Jainism, 294.5 Hinduism; Mahayana Buddhism is 294.392)."),
    22: ("c", "Dublin Core is a metadata standard (a set of elements for describing web and digital resources)."),
    23: ("d", "AACR2 has been succeeded by Resource Description and Access (RDA), introduced in 2010 and adopted widely from 2013."),
    24: ("c", "MeSH (Medical Subject Headings) is the controlled vocabulary (thesaurus) of the US National Library of Medicine."),
    25: ("c", "A trade bibliography lists books in print or for sale, compiled by or for publishers and booksellers, e.g. Books in Print."),
    26: ("d", "An organisation responsible for a work, such as the Royal Society for Protection of Nature, is a corporate author (corporate body)."),
    27: ("a", "CIP = Cataloguing in Publication."),
    28: ("a", "DDC Table 1 is Standard Subdivisions (e.g. -03 dictionaries, -05 serials, -09 history)."),
    29: ("b", "The Dublin Core Metadata Element Set has 15 core elements (title, creator, subject, description, publisher, ... rights)."),
    30: ("c", "The technical section mainly classifies and catalogues the documents (technical processing)."),
}
FIX = {14: {"opts": ["Technical metadata", "Business metadata", "Administrative metadata", "Guide metadata"]}}
T = TOPIC

Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "The Five Laws of Library Science (\"Books are for use\", \"Every reader his or her book\" and so on) were formulated in 1931 by", ["S. R. Ranganathan", "Melvil Dewey", "Charles Ammi Cutter", "Paul Otlet"], "a",
            "S. R. Ranganathan set out the five laws in The Five Laws of Library Science (1931)."),
    new_mcq(2, T, "Which one of the following is a list of subject headings rather than a library classification scheme?", ["Sears List of Subject Headings", "Dewey Decimal Classification", "Universal Decimal Classification", "Colon Classification"], "a",
            "Sears (like LCSH and MeSH) gives controlled subject headings for catalogue entries; DDC, UDC and Colon Classification are classification schemes that give class numbers."),
    saq(1, T, "Define Inter Library Loan (ILL)? How does ILL work? What are the benefits of ILL?",
        [("Definition: ILL is a service by which a library borrows a book, or obtains a copy of an article, from another library for its own user, when the item is not in its own collection", 1),
         ("How it works: user request -> check own/ union catalogue (e.g. WorldCat) -> request sent to the lending library (form, e-mail, ILL system/ OCLC) -> item or copy sent -> user notified, uses it under the lender's conditions -> returned; costs/ copyright rules, ILL agreements/ consortia", 2),
         ("Benefits: wider access for users beyond the library's own stock; saves money and space (resource sharing, no need to buy rarely used items); supports research; better use of national resources and cooperation between libraries", 2)],
        """Inter Library Loan (ILL) is a resource-sharing service by which a library obtains, for one of its users, a book or other item (or a copy of a journal article or chapter) that it does not own, by borrowing it from another library.
How it works: (1) a user asks for an item not in the library's collection; (2) the library checks its own catalogue and then union catalogues or other libraries' catalogues (e.g. WorldCat, a national union catalogue) to find a library that holds it; (3) the borrowing library sends a request on a standard ILL form, by e-mail or through an ILL system (e.g. OCLC WorldShare ILL, ISO ILL protocol), usually under an agreement or consortium; (4) the lending library sends the item by post/ courier, or a scanned copy for articles (within copyright law); (5) the user is informed, uses the item under the lender's conditions (period, in-library use only), and the borrowing library returns it and pays any charges.
Benefits: users get access to far more material than one library can hold; libraries save money and shelf space by not buying rarely used items; research and teaching are better supported; national and regional resources are used fully and duplication is avoided; and it builds cooperation and networks between libraries."""),
    saq(2, T, "What is an OPAC? Describe its commonly available features.",
        [("OPAC = Online Public Access Catalogue: a computerised catalogue of a library's collection that users can search directly, on terminals in the library or over the web", 1),
         ("Search features: simple and advanced search by author, title, subject, keyword, ISBN/ ISSN, call number, series; Boolean operators, truncation, limits (year, language, format), browsing indexes", 1.5),
         ("Display/ access features: brief and full records, holdings, location/ call number, availability (on loan, due date), links to e-resources; sorting", 1),
         ("User services: My account (loans, renewals, reservations/ holds), new arrivals, saving/ e-mailing/ exporting records, citation formats, purchase suggestions; web/ mobile access 24x7; next-generation features (faceted search, cover images, reviews, relevance ranking)", 1.5)],
        """An OPAC (Online Public Access Catalogue) is the computerised catalogue of a library's collection that the public can search directly, on computers in the library or over the Internet. It is the user's module of an integrated library management system (e.g. Koha).
Common features:
1. Searching: simple (one box) and advanced search by author, title, subject, keyword, ISBN/ ISSN, call number, series or publisher; Boolean operators (AND, OR, NOT), truncation and phrase searching; limits by year, language, format or location; browsing of author and subject indexes.
2. Display: brief results lists and full bibliographic records (also in MARC view), with the call number, location (branch, shelf) and availability - whether the copy is on the shelf or on loan and its due date - and links to e-books, full text and other digital resources.
3. User account services: users log in to see their loans and fines, renew items, place holds/ reservations, and suggest purchases.
4. Other services: new-arrival lists, saving, printing, e-mailing or exporting records and citations, and access at any time from anywhere, including on mobile phones.
Modern ("next-generation") OPACs also offer relevance ranking, faceted navigation, spelling suggestions, book cover images, reviews and tags."""),
    saq(3, T, "Do you think Internet is going to replace traditional libraries in the future? Discuss the impact of Internet on libraries and information centres.",
        [("Reasoned view: the Internet will not replace libraries but transform them - libraries provide organised, quality, free/ licensed access, space, preservation, local/ print collections, information literacy and help for those without access", 1),
         ("Positive impacts: e-resources and databases, e-journals, e-books, digital libraries, remote 24x7 access, web OPACs, e-mail/ chat reference, resource sharing and consortia, automation and cloud services, social media promotion", 2),
         ("Challenges/ changes: fall in walk-in use and print circulation, users rely on search engines, information overload and unreliable information, copyright and licensing costs, need for ICT infrastructure and skilled staff; changing roles - librarian as information navigator/ trainer, digital preservation", 2)],
        """In my view the Internet will not replace traditional libraries, but it is changing them greatly. Much information is free on the web, yet it is unorganised, of mixed quality and often temporary, while much scholarly content is behind paywalls that libraries license for their users. Libraries also offer things the Internet cannot: selected and organised collections, print and local (e.g. Bhutanese) material, preservation of heritage, a place to study and meet, help from trained staff, information literacy teaching and equal access for people without devices or connections. Libraries will therefore become hybrid - physical and digital.
Impact of the Internet on libraries and information centres:
Positive: access to e-journals, e-books and online databases, and building of digital libraries and institutional repositories; web OPACs and remote 24x7 access to services; e-mail, chat and social media for reference and promotion; easier resource sharing, ILL and consortia (e.g. shared subscriptions); cooperative cataloguing (copy cataloguing from WorldCat/ LC) and cloud-based library systems; current awareness by e-mail/ RSS.
Challenges: fewer walk-in users and lower print circulation, as users go first to search engines; information overload and misinformation; high licensing costs and copyright issues; need for reliable ICT infrastructure, bandwidth and continuous staff training; digital preservation of born-digital material.
Changed role: the librarian becomes an information navigator, trainer and manager of e-resources, teaching users how to search and evaluate information."""),
    saq(4, T, "Explain the purposes of weeding and inventorying a library collection. How do you weed a general collection and a reference collection?",
        [("Purpose of weeding (deselection): remove outdated, inaccurate, worn, duplicate or unused items so the collection stays current, reliable and attractive; saves space; shows gaps for acquisition", 1),
         ("Purpose of inventory (stock verification): check the actual stock against records - find missing/ lost, misshelved or damaged items, correct the catalogue, plan replacement and security, accountability for public property", 1),
         ("Weeding the general collection: written weeding policy; criteria such as CREW/ MUSTIE (misleading, ugly, superseded, trivial, irrelevant, elsewhere), age by subject (e.g. computers/ medicine 3-5 years), no circulation for several years, duplicates, condition; staff/ faculty consultation; withdraw records, discard/ donate/ sell by rules", 1.5),
         ("Weeding the reference collection: keep only the latest editions of directories, yearbooks, almanacs, encyclopedias, handbooks; remove superseded editions or move to stacks/ archives; replace print with online versions; keep classics and local/ historical works; review regularly (e.g. yearly)", 1.5)],
        """Weeding (deselection) is the planned removal of items from the collection. Its purposes: to remove outdated, inaccurate, superseded, worn-out, duplicate and little-used material, so that the collection stays current, reliable and attractive; to free shelf space; to make good material easier to find; and to show which subjects need new acquisitions.
Inventory (stock verification) is the physical checking of the stock against the library's records (accession register, catalogue, circulation records). Its purposes: to find missing, lost, misshelved or damaged items; to correct the catalogue and records; to decide on replacement, repair or write-off; to review security; and to account for public property as required by the authorities.
Weeding a general collection: follow a written weeding policy approved by the authority; use criteria such as CREW/ MUSTIE - Misleading or out of date, Ugly (worn), Superseded by a new edition, Trivial, Irrelevant to users' needs, and obtainable Elsewhere; consider age by subject (fast-changing fields such as computing, medicine or law are weeded after about 3-5 years, literature and history kept longer), circulation data (e.g. not issued for 5 or more years), number of copies and physical condition; consult subject teachers/ staff; then withdraw the records, stamp the items withdrawn and dispose of them according to the rules (donate, sell, recycle).
Weeding a reference collection: reference works are judged mainly by currency - keep only the latest editions of yearbooks, almanacs, directories, statistical sources, encyclopedias, dictionaries and handbooks, and remove or move superseded editions to the general stacks or archives; drop titles now available online if the electronic version is subscribed; keep standard classics and local and historical reference sources; and review the reference shelves regularly, for example every year."""),
]

C1 = """CASE 1
You are a Librarian at Sherubtse College, serving around 2000 students and 300 teaching staff. You see a dire need to automate your library. Write a proposal to your college Director on the need to automate your library. Begin your proposal by explaining the purpose and benefits of an automated library both to the college library users and the library staff. You may also explain briefly the basic steps that you plan to undertake to automate your library."""

Q += case(GROUP_TAG, 1, T, C1, items=[
    ("Proposal part 1: the purpose of automating the Sherubtse College library (introduction to the Director: the present situation and why automation is needed).", 10,
     [("Proposal format: addressed to the Director, subject, background of the library (collection, 2000 students, 300 teachers), signature", 2),
      ("Present problems of a manual library: card catalogue/ registers slow and error-prone, long queues at the counter, hard to know availability, overdue tracking and fines by hand, stock-taking difficult, no remote access", 4),
      ("Purpose: use an integrated library management system (ILMS) to computerise acquisition, cataloguing, circulation, serials, OPAC; efficient, accurate service; access to e-resources; meet the needs of a growing college and RUB standards", 4)],
     """To: The Director, Sherubtse College
Subject: Proposal for the automation of the college library
Background: the library serves about 2000 students and 300 teaching staff with a collection of books, journals and other materials that is still managed manually with accession registers, card catalogues and issue cards.
Problems: searching the card catalogue is slow and users cannot tell whether a book is on the shelf; issue and return are slow, with long queues at peak times; keeping track of overdue books and fines, reservations and journal issues by hand causes errors and losses; stock verification takes weeks; statistics for planning are hard to produce; and nothing is available to users outside the library.
Purpose of automation: to use an integrated library management system (ILMS) - preferably open-source software such as Koha - to computerise all housekeeping operations (acquisition, cataloguing, circulation, serials control, stock-taking and reports) and provide a web OPAC, so that the library gives fast, accurate, user-friendly service, makes the best use of its collection and staff, connects to e-resources, and keeps pace with the needs of a growing college."""),
    ("Proposal part 2: the benefits of an automated library to the college library users (students and teaching staff).", 15,
     [("Web OPAC: search 24x7 from anywhere by author, title, subject, keyword; see availability, location and due date", 4),
      ("Faster, accurate circulation with barcodes/ RFID, self-check; online renewal and reservation; e-mail/ SMS alerts for due dates and new arrivals", 4),
      ("Access to e-resources and digital library/ institutional repository (theses, past papers), links from OPAC; remote access", 4),
      ("Better services: user accounts, reading lists for courses, current awareness/ SDI, quicker acquisition of requested books, more time of staff for reference and information literacy", 3)],
     """Benefits to users (students and teachers):
1. Easy searching: a web OPAC lets users search the whole collection at any time, from the library, hostels, departments or home, by author, title, subject, keyword or ISBN, and see at once whether a copy is available, where it is shelved and when a borrowed copy is due.
2. Faster circulation: barcode (or RFID) based issue and return takes seconds, reducing queues; users can renew and reserve books online and get e-mail or SMS reminders before due dates and alerts when reserved books arrive.
3. Access to digital resources: the OPAC can link to e-books, e-journals and databases subscribed by the college and to a digital repository of theses, projects and past question papers, including remote access.
4. Better information services: personal user accounts, course reading lists, new-arrival lists and selective dissemination of information (SDI) by subject; purchase suggestions online; and library staff freed from clerical work can spend more time helping users and teaching information literacy.
5. Fairness and accuracy: correct records of loans and fines, fewer lost books, and better availability of popular titles."""),
    ("Proposal part 3: the benefits of an automated library to the library staff.", 10,
     [("Saves time and labour: no repetitive manual work (registers, cards, filing); copy cataloguing (MARC records imported from LC/ other libraries); spine/ barcode labels printed", 3),
      ("Accuracy and control: automatic overdue and fine calculation, reservations, serials check-in and claims, budget/ order tracking, duplicate checking", 3),
      ("Management: instant statistics and reports for planning and the annual report, easy stock verification with barcode scanners, security; data backup", 2),
      ("Professional growth: staff move to user services, skills in ICT; resource sharing/ networking with other RUB colleges", 2)],
     """Benefits to the library staff:
1. Less routine work: the system replaces registers, catalogue cards and issue cards; cataloguing is quicker because MARC records can be imported (copy cataloguing) from the Library of Congress, other libraries or Z39.50 servers, and barcode and spine labels are printed automatically.
2. Accuracy and control: due dates, overdue notices and fines are calculated automatically; reservations, serials check-in and claims, orders and the book budget are tracked; duplicates are detected before ordering.
3. Better management: statistics and reports (circulation, most-used titles, acquisitions, user visits) are produced instantly for planning, budgeting and the annual report; stock verification is done with barcode scanners in days instead of weeks; records are backed up and secure.
4. Professional development and cooperation: staff learn ICT skills, spend more time on reference and user education, and the library can share catalogue records and resources with other colleges of the Royal University of Bhutan."""),
    ("Proposal part 4: the basic steps you plan to undertake to automate the library.", 15,
     [("Planning: automation committee, needs assessment/ feasibility study, objectives, budget (hardware, software, training, barcodes), time plan, approval", 3),
      ("Choice of software (ILMS such as Koha - open source, MARC 21, Z39.50, web OPAC) and hardware (server, PCs, barcode printers/ scanners, network, UPS, Internet)", 3),
      ("Data conversion (retrospective conversion): standard cataloguing (AACR2/ RDA, MARC 21, DDC), entering/ importing records, barcoding every item, entering member data", 4),
      ("Installation, configuration (circulation rules, patron categories), staff training and user orientation; module-wise implementation (cataloguing, circulation, OPAC, acquisition, serials); pilot test", 3),
      ("Go-live, evaluation, maintenance and backup, security, future upgrades (RFID, digital repository)", 2)],
     """Basic steps to automate the library:
1. Planning: form a small automation committee (librarian, IT staff, faculty representative); study present operations and users' needs; set objectives; prepare a budget for hardware, software, barcodes, training and data entry; prepare a time plan; and get the Director's approval.
2. Selection of software and hardware: choose an integrated library management system - an open-source system such as Koha is recommended (no licence fee, MARC 21 and Z39.50 support, web OPAC, active community) - and procure a server, computers, barcode printers and scanners, network connection, UPS and Internet access.
3. Data conversion (retrospective conversion): weed the collection first, then enter or import bibliographic records using standard rules (AACR2/ RDA, MARC 21, DDC call numbers), attach a barcode label to every item, and enter member records for students and staff.
4. Installation, configuration and training: install and configure the system (circulation rules, loan periods, fines, patron categories), train the library staff, and give orientation to users; implement module by module - cataloguing and OPAC, then circulation, acquisition and serials - with a pilot test.
5. Go-live and evaluation: switch over from the manual system, monitor problems, take regular backups, maintain security, and plan future upgrades such as RFID, a digital repository and remote access to e-resources."""),
])

C2 = """CASE 2
You are a Librarian at the Royal Thimphu College. It has been brought to your notice that most students rely on the Internet to find information to do their research and assignments, and that fewer students visit the library in person. Write a report to be submitted to the Dean of Academic Affairs what the library is doing to contribute to these students' learning. Also mention the strengths and limitations of free web-based search services (such as Google, Google Scholar) and commercial digital databases (such as Proquest, JSTOR) in terms of their value as tools for research and for retrieving information. Provide an analysis of their different appropriate uses."""

Q += case(GROUP_TAG, 2, T, C2, items=[
    ("Report part 1: what the library is doing to contribute to the students' learning (report to the Dean of Academic Affairs).", 15,
     [("Report format: to the Dean, subject, introduction of the issue (students relying on the Internet, fewer visits)", 2),
      ("Collections and access: curriculum-based print collection, reserve/ course books, e-resources and databases with remote access, web OPAC, links to quality open-access sources; digital repository", 4),
      ("Information literacy: orientation, workshops/ classes on searching, evaluating sources, citing and avoiding plagiarism, reference management; embedded in courses with faculty", 4),
      ("Services and space: reference/ research help (in person, e-mail, chat), subject guides, current awareness, ILL; quiet and group study space, computers/ Wi-Fi, extended hours; promotion through social media and events", 3),
      ("Plans/ recommendations: work with faculty to require scholarly sources, survey users, market the e-resources", 2)],
     """To: The Dean of Academic Affairs, Royal Thimphu College
Subject: The library's contribution to students' learning in the Internet age
Introduction: most students now go first to the Internet for their research and assignments and fewer visit the library in person. This report explains how the library supports their learning, both in the building and online.
1. Collections and access: the library keeps a print collection matched to the curriculum, with reserve copies of course texts; it subscribes (alone or through consortia) to e-journals, e-books and databases, available on campus and remotely; its web OPAC can be searched at any time; and it links students to quality open-access sources and to a digital repository of college publications and projects.
2. Information literacy: orientation for new students and workshops and class sessions, planned with teachers, on how to search effectively, evaluate sources, cite correctly, avoid plagiarism and use reference managers.
3. Research help and services: reference help in person, by e-mail and chat; subject guides; new-arrival and current awareness alerts; inter-library loan for material we do not hold.
4. Space and facilities: quiet and group study areas, computers, printing and Wi-Fi, and extended opening hours during examinations.
5. Promotion: the library markets its resources through the college website, social media, displays and events.
Recommendation: work with faculty so that assignments require scholarly sources, survey students' needs, and promote the e-resources so that students use the library online as well as in person."""),
    ("Report part 2: the strengths and limitations of free web-based search services such as Google and Google Scholar as tools for research and for retrieving information.", 12,
     [("Strengths: free, fast, easy (one search box), huge coverage including grey literature, news, open-access papers, books (Google Books); Google Scholar - scholarly focus, citation counts ('cited by'), related articles, links to library holdings and free versions; available anywhere", 6),
      ("Limitations: no quality control (Google) - unreliable, biased or commercial content; too many results, ranking by popularity/ algorithm not relevance to research; limited advanced search/ filters; many full texts behind paywalls; Google Scholar coverage and dates unclear, includes predatory/ non-peer-reviewed items, citation errors; privacy and advertising", 6)],
     """Free web-based search services (Google, Google Scholar)
Strengths: they are free and available anywhere at any time; very fast and easy to use with a single search box; they cover a huge range of material, including web pages, news, government and grey literature, open-access articles, theses and books (Google Books). Google Scholar focuses on scholarly literature from many publishers and repositories, shows how often a work is cited ("cited by") and related articles, finds free versions, and can link to the library's subscribed full text (library links). They are good for getting started, finding known items and seeing what exists.
Limitations: Google has no quality control - results include unreliable, biased, outdated or commercial content, and students may not judge it critically; searches return far too many results, ranked by an algorithm (popularity, links, advertising) rather than research relevance; there are few precise search fields and filters; much scholarly full text is behind paywalls; Google Scholar does not reveal what it covers or how up to date it is, includes non-peer-reviewed and predatory journal items and has citation errors; results cannot be exported or limited as reliably as in databases; and users' searches are tracked."""),
    ("Report part 3: the strengths and limitations of commercial digital databases such as ProQuest and JSTOR as tools for research and for retrieving information.", 12,
     [("Strengths: selected, peer-reviewed, authoritative content; full text and stable archives (JSTOR back runs); controlled vocabulary/ subject indexing, advanced search fields and filters (peer-reviewed, date, document type, subject), abstracts; export to reference managers, citation tools; theses (ProQuest Dissertations), newspapers; reliable for academic work", 6),
      ("Limitations: costly subscriptions (affordability for Bhutanese colleges), access only to members/ via library, sometimes only on campus or with login; coverage limited to licensed titles; JSTOR moving wall (recent issues missing); different interfaces need training; not all subjects/ local content covered", 6)],
     """Commercial digital databases (ProQuest, JSTOR)
Strengths: their content is selected and largely peer-reviewed and authoritative (scholarly journals, books, dissertations, newspapers); they give reliable full text and stable archives (JSTOR holds complete back runs of many journals from volume 1; ProQuest has dissertations, newspapers and multidisciplinary journals); records are indexed with subject headings and abstracts, so advanced searching by field, controlled vocabulary and filters (peer-reviewed only, date, document type, subject) give precise and relevant results; citations can be exported to reference managers and formatted; they are ideal for literature reviews and academic research.
Limitations: subscriptions are expensive, which is a burden for colleges in Bhutan; access is limited to registered members of the institution, often only on campus or by login/ proxy; coverage is limited to the titles licensed (no single database has everything), and JSTOR has a "moving wall" so the most recent years of many journals are missing; each database has its own interface and users need training; local and Bhutan-specific content and grey literature are poorly covered."""),
    ("Report part 4: an analysis of the different appropriate uses of free web search services and commercial databases, and your recommendation to students.", 11,
     [("Free web search: starting/ exploratory searches, background and current information, finding known items or open-access versions, government/ grey literature, news, checking citations; Google Scholar for broad scholarly overview and citation tracking", 4),
      ("Commercial databases: systematic literature searches, peer-reviewed sources for assignments and theses, historical/ archival journal runs, discipline-specific precise searches, reliable full text", 4),
      ("They complement each other: use both, evaluate sources (CRAAP - currency, relevance, authority, accuracy, purpose), access subscribed full text through the library; information literacy training; conclusion", 3)],
     """Analysis of appropriate uses:
Free web search services are best for: exploratory searches when starting a topic; quick background and current information (news, organisations, statistics); finding a known item or a free open-access version of an article; government reports and other grey literature; and, with Google Scholar, a broad overview of scholarly work on a topic and tracing who has cited a key paper.
Commercial databases are best for: systematic literature searches for assignments, projects and theses; finding peer-reviewed, authoritative sources; precise searching within a discipline using subject terms and filters; reliable full text, including older journal archives (JSTOR) and dissertations (ProQuest).
The two complement each other rather than compete: a good researcher may begin with Google or Google Scholar, then search the subject databases for quality sources, and use Google Scholar's library links to reach subscribed full text. Whatever the tool, students must evaluate each source (currency, relevance, authority, accuracy and purpose) and cite it properly.
Recommendation: the library will strengthen information literacy sessions in courses, link its databases from the website and Google Scholar, and promote remote access, so that students who rely on the Internet still benefit from the library's resources and expertise."""),
])

PATTERN = STANDARD
