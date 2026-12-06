"""ME Technical Paper III (Subject Specialisation Paper), Library Science: NEW questions, batch 2 (non-MCQ sections).
Written by Claude (not from a real paper) for the fresh-mock target (founder, 5 Dec 2026). 36 short-answer questions
(5 marks each, in parts, same style as the 2012 paper) and 6 case studies (3 questions each, 10 + 20 + 20 = 50 marks, the
standard Case I / Case II layout). Every item is new, flagged for the Library Science editor, and records no past-paper
appearance. Topics avoid the 2012 paper (ILL, OPAC, Internet and libraries, weeding, library automation proposal, web search
vs commercial databases) and the MCQs of batch 1: foundations, collection development, processing, classification (DDC, LCC,
Colon), cataloguing (RDA, MARC 21, LRM), subject indexing, searching, reference, current awareness, Koha, repositories,
metadata, preservation, information literacy, research methods, statistics, bibliometrics, copyright, legal deposit, resource
sharing, serials, circulation, user studies, management, records. Worked examples (precision/recall, mean/median/mode)
were checked by calculation. Web checks (search summaries only; pages not opened): IFLA LRM user tasks (find, identify, select,
obtain, explore; accepted 2017), Bhutan Legal Deposit Act 1999 (three months, copy allocation), Koha/DSpace origins as in batch 1.
Textbooks could not be opened. Everything is in Claude's own words. Answer keys and model answers: please check before publishing.
"""
import os, re, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, saq_new, case_new = _c["RUBRIC"], _c["STANDARD"], _c["saq_new"], _c["case_new"]

BATCH = "ME Paper III (Technical, Library Science): new questions, batch 2"
GROUP_TAG = "libnew2"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "library-science"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Library Science"
T = TOPIC
PATTERN = STANDARD

S_LRM = "Source: IFLA Library Reference Model (LRM), accepted as IFLA standard 2017; user tasks find, identify, select, obtain, explore https://www.ifla.org/publications/node/11412 ; RDA Toolkit 'IFLA LRM what and why' (checked via search summary; full text not opened)"
S_LD = "Source: Legal Deposit Act of Bhutan 1999, WIPO Lex https://www.wipo.int/wipolex/en/legislation/details/10976 (checked via search summary: deposit within three months with the National Library and Archives; copies kept for preservation, reference and inter-library use)"
S_CR = "Source: Copyright Act of Bhutan 2001, WIPO Lex https://www.wipo.int/wipolex/en/legislation/details/10976 (general protection only; exact exceptions and terms not quoted)"
S_KOHA = "Source: Koha Library Software Community https://koha-community.org/ (open-source integrated library system; first used by Horowhenua Library Trust, New Zealand; checked via search summary)"

def S(n, intro, parts, issues=()):
    """parts: (question, marks, key point (str, or list of (text, marks)), model text). Builds stem, key points and model with a), b)... prefixes."""
    strip = lambda t: re.sub(r"\s*\(\d+(?:\.\d+)? marks?\)\s*$", "", t)
    stem = intro.strip() + "\n" + "\n".join(f"{'abcde'[i]}) {strip(p[0])} ({p[1]} mark{'s' if p[1] != 1 else ''})" for i, p in enumerate(parts))
    kps = []
    for i, p in enumerate(parts):
        L = "abcde"[i]
        if isinstance(p[2], str):
            kps.append((f"{L}) {p[2]}", p[1]))
        else:
            kps += [(f"{L}) {t}", m) for t, m in p[2]]
    model = "\n".join(f"{'abcde'[i]}) {p[3]}" for i, p in enumerate(parts))
    return saq_new(n, T, stem, kps, model, marks=5, issues=issues)

Q = []
# ---------------------------------------------------------------- short answers 1-12
Q += [
 S(1, "Answer the following on the foundations of library science.", [
  ("State Ranganathan's five laws of library science. (2 marks)", 2, "Five laws: books are for use; every reader his/her book; every book its reader; save the time of the reader; the library is a growing organism (any five correct = 2; 3-4 correct = 1)",
   "The five laws (S. R. Ranganathan, 1931) are: (1) books are for use; (2) every reader his or her book; (3) every book its reader; (4) save the time of the reader; (5) the library is a growing organism."),
  ("Explain how the fourth law, 'save the time of the reader', is applied in a modern college library.", 2, "Two applications explained: e.g. open access shelving, classified arrangement and guiding, OPAC/ discovery search, quick issue-return with barcode/RFID, reservation, remote access",
   "Time is saved when the library uses open-access shelves arranged by a classification scheme with clear guides, so readers find items without asking; a well-kept OPAC or discovery tool lets users search from anywhere and shows availability; barcode or RFID issue and return removes queues; and reservation, renewal and e-resource access from home save the visit altogether."),
  ("Which law is shown by a library that regularly adds new editions and weeds old material? Give a reason.", 1, "Fifth law (growing organism), because the collection, space, staff and services keep changing and must be renewed",
   "The fifth law, the library is a growing organism: like a living thing it takes in new material, discards what is out of date and adapts its space, staff and services as users and knowledge change.")]),
 S(2, "Answer the following on types of libraries.", [
  ("Distinguish an academic library from a public library in terms of users and collection. (2 marks)", 2, [("Academic: students and staff of a college or university; collection tied to the curriculum and research; journals and databases", 1), ("Public: general community of all ages; recreational and informational books, local material, newspapers, children's section", 1)],
   "An academic library serves the students, teachers and researchers of an institution and builds a collection around its courses and research, with textbooks, reference works, journals and subscribed databases. A public library serves the whole community, including children, with general reading, recreational and information material, newspapers and local-interest items."),
  ("Name two functions of a national library. (1 mark)", 1, "Any two: collects and preserves the national published output (legal deposit), compiles the national bibliography, acts as a centre for resource sharing and standards, preserves national heritage",
   "A national library receives and preserves the country's published output through legal deposit, compiles the national bibliography and acts as a leading centre for standards and resource sharing."),
  ("State two features that make a school library different from a special library. (2 marks)", 2, "Two differences: school - curriculum and reading habit of children, small general collection, teacher-librarian; special - narrow subject for a parent organisation, in-depth and current information, services such as abstracts and literature searches",
   "A school library supports the curriculum and builds a reading habit in children; its collection is small and general, and it is often run by a teacher-librarian. A special library serves the staff of one organisation (a hospital, research body or ministry) with deep, current material in a narrow subject and provides personal services such as literature searches and abstracts.")]),
 S(3, "Answer the following on collection development.", [
  ("What is a collection development policy? (1 mark)", 1, "Written statement of the aims, scope and rules by which the library selects, acquires, maintains and withdraws material",
   "A collection development policy is a written statement that guides the library in choosing, acquiring, maintaining and discarding materials according to its users and aims."),
  ("List four items that a good policy contains. (2 marks)", 2, "Any four, half mark each: objectives and users served, subject/ language/ format scope, selection criteria and responsible persons, budget allocation, gifts and exchange policy, weeding policy, handling complaints/ intellectual freedom, review of policy",
   "A good policy states the objectives and users served; the subjects, languages (for example English and Dzongkha) and formats covered; the criteria and people responsible for selection; how the budget is divided; how gifts are treated; how and when items are weeded; how complaints are handled; and when the policy will be reviewed."),
  ("Give two reasons why a library needs such a policy. (2 marks)", 2, "Two reasons: consistent and fair selection, justifies budget, avoids duplication/ gaps, handles gifts/ complaints, guides new staff, continuity",
   "It makes selection consistent and fair rather than dependent on one person's taste, helps justify budget requests, prevents gaps and duplication, gives a clear answer to complaints and unwanted gifts, and guides new staff.")]),
 S(4, "Answer the following on selection of materials.", [
  ("List four criteria for selecting a book for a college library. (2 marks)", 2, "Any four, half mark each: relevance to curriculum/ users, authority of author/ publisher, accuracy and currency, language/ level, price/ budget, physical quality, reviews, availability of similar titles",
   "Relevance to courses and users, authority of the author and publisher, accuracy and up-to-date content, suitable language and level, reasonable price within the budget, good physical quality and favourable reviews are the main criteria."),
  ("Name three tools that help a librarian select books. (2 marks)", 2, "Any three: published book reviews, publishers' catalogues, national bibliography, subject bibliographies, standard lists, faculty/ user recommendations, book fairs and exhibitions",
   "Selection tools include book reviews in journals and websites, publishers' and vendors' catalogues, national and subject bibliographies, standard lists of recommended titles, recommendations from teachers and students, and book fairs where books can be examined."),
  ("Why is user participation important in selection? (1 mark)", 1, "Users know their needs, so recommendations make the collection more relevant and used; builds support",
   "Users know what they need and what is useful, so their suggestions make the collection more relevant and better used, and they feel the library belongs to them.")]),
 S(5, "Answer the following on technical processing of a newly purchased book.", [
  ("List the steps from receiving the book to placing it on the shelf. (3 marks)", 3, [("Check against order and invoice, stamp ownership, accession (accession number in register/ database)", 1), ("Classify and catalogue (assign call number and subject headings, make catalogue record)", 1), ("Label (spine label, barcode), book card/ security strip, then shelve and display as new arrival", 1)],
   "The book is checked against the order and invoice and stamped with the library's ownership stamp. It is accessioned: given a unique accession number entered in the accession register or database. It is then classified and catalogued so that it has a call number and a catalogue record. Finally a spine label, barcode and, if used, a security strip are attached, and the book is shelved or displayed as a new arrival."),
  ("What is an accession number and why is it unique? (1 mark)", 1, "Serial number given to each physical item as it enters the library; unique so each copy can be identified for inventory, loss and discard",
   "An accession number is a serial number given to each item when it enters the library. It is unique to the copy, so every copy can be identified in stock verification and when it is lost or withdrawn."),
  ("Why is the call number different from the accession number? (1 mark)", 1, "Call number = class number + book number (+ year/ copy) shows place on shelf and groups the same subject; accession number is just a serial",
   "The call number (class number plus book number) tells where the item stands on the shelf and brings books on the same subject together, while the accession number only records the order of arrival of a copy.")]),
 S(6, "Answer the following on the Dewey Decimal Classification (DDC).", [
  ("Name the ten main classes of DDC with their numbers. (3 marks)", 3, [("Ten classes with correct numbers (000 computer science, information and general works; 100 philosophy and psychology; 200 religion; 300 social sciences; 400 language; 500 science; 600 technology; 700 arts and recreation; 800 literature; 900 history and geography); 8-10 correct = 3, 5-7 = 2, 3-4 = 1", 3)],
   "000 Computer science, information and general works; 100 Philosophy and psychology; 200 Religion; 300 Social sciences; 400 Language; 500 Science (natural sciences and mathematics); 600 Technology; 700 Arts and recreation; 800 Literature; 900 History and geography."),
  ("State two features of the scheme that help in using it. (2 marks)", 2, "Two: decimal, hierarchical notation allowing infinite subdivision; Relative Index; tables of standard subdivisions and other tables; mnemonic numbers",
   "The notation is decimal and hierarchical, so a subject can be divided as finely as needed by adding digits. The Relative Index brings together all aspects of a subject and points to the class number, and the tables (such as standard subdivisions) can be added to any number.")]),
 S(7, "Answer the following on the Colon Classification.", [
  ("Who devised the Colon Classification and what kind of scheme is it? (1 mark)", 1, "S. R. Ranganathan; analytico-synthetic (faceted) scheme",
   "S. R. Ranganathan devised it (first edition 1933); it is an analytico-synthetic or faceted scheme."),
  ("Name the five fundamental categories (PMEST). (2 marks)", 2, "Personality, Matter, Energy, Space, Time (all five = 2; 3-4 = 1)",
   "Personality, Matter, Energy, Space and Time."),
  ("Explain how a subject is turned into a call number in this scheme. (2 marks)", 2, "Subject analysed into facets, each assigned to a fundamental category, arranged in the facet formula, joined by connecting symbols (colon, comma, semicolon, full stop, apostrophe) to make a class number",
   "The subject is analysed into its facets, each facet is placed in one of the fundamental categories, and the facets are arranged in the order of the facet formula (for example Personality, then Matter, Energy, Space, Time). The facet numbers are taken from the schedules and joined by the connecting symbols, so the number is built, or synthesised, for each subject.")]),
 S(8, "Answer the following on the Library of Congress Classification (LCC).", [
  ("Write the subjects of the letters H, K, L, Q and T. (2 marks)", 2, "H social sciences; K law; L education; Q science; T technology (4-5 correct = 2, 2-3 = 1)",
   "H is Social sciences; K is Law; L is Education; Q is Science; T is Technology."),
  ("State two features of LCC and the kind of library for which it is more suitable. (2 marks)", 2, "Two features: alphanumeric notation; enumerative scheme with schedules by subject; developed for the Library of Congress collection; suited to large academic/ research libraries",
   "LCC uses letters followed by numbers and is mainly enumerative: each subject has its own number in a separate schedule written by subject experts. It was built for the Library of Congress's own large collection and suits large academic and research libraries."),
  ("What does the number after the class letters in a call number such as QA76.73 usually show? (1 mark)", 1, "A more specific topic in the schedule (QA76.73 = programming languages; QA mathematics/ computer science); followed by a Cutter number for the author/ title",
   "It shows the specific topic within the subject (QA is mathematics; QA76.73 covers programming languages); a Cutter number then follows for the author or title.")]),
]
# ---------------------------------------------------------------- short answers 9-18
Q += [
 S(9, "Answer the following on cataloguing codes and standards.", [
  ("Name the standard that replaced AACR2 and state the model on which it is based. (2 marks)", 2, "RDA: Resource Description and Access; based on the FRBR (and FRAD) conceptual models, now aligned to IFLA LRM",
   "Resource Description and Access (RDA) replaced AACR2. It is built on the FRBR family of conceptual models (Functional Requirements for Bibliographic Records and for Authority Data), now aligned with the IFLA Library Reference Model."),
  ("Give two differences between RDA and AACR2. (2 marks)", 2, "Two: RDA is based on entity-relationship model/ AACR2 on card-catalogue tradition; RDA records the item 'as seen' with core elements and relationships; no rule of three or general material designation; content/ media/ carrier types replace GMD",
   "RDA is built on an entity-relationship model and focuses on relationships between works, expressions and manifestations, while AACR2 follows the older card-catalogue tradition. RDA drops the general material designation, such as [sound recording], and records content, media and carrier types instead, and it follows the principle of recording what is seen on the resource with fewer abbreviations."),
  ("What is the use of an authority file? (1 mark)", 1, "Controls the forms of names/ subjects so that all works of one person or topic are brought together under one heading",
   "An authority file fixes one standard form of each name or subject heading, with references from variants, so that all works of one author or on one topic gather under a single heading.")], issues=[S_LRM]),
 S(10, "Answer the following on MARC 21.", [
  ("What does MARC stand for and why was it developed? (2 marks)", 2, "MARC = Machine-Readable Cataloguing; developed by the Library of Congress in the 1960s so that bibliographic records can be read and exchanged by computers",
   "MARC stands for Machine-Readable Cataloguing. It was developed at the Library of Congress in the 1960s so that catalogue records could be stored, read and exchanged between computer systems."),
  ("Name the three structural parts of a MARC record. (1 mark)", 1, "Leader, directory, variable fields (control and data fields)",
   "The leader, the directory and the variable fields."),
  ("State what is recorded in MARC fields 020, 245 and 650. (2 marks)", 2, "020 ISBN; 245 title statement; 650 subject added entry - topical term (all three = 2; two = 1)",
   "Field 020 holds the ISBN, field 245 the title statement (title proper and statement of responsibility), and field 650 a topical subject heading.")]),
 S(11, "Answer the following on the IFLA Library Reference Model and the catalogue.", [
  ("List the five user tasks defined by the IFLA Library Reference Model. (2 marks)", 2, "Find, identify, select, obtain, explore (all five = 2; three or four = 1)",
   "The five user tasks are find, identify, select, obtain and explore."),
  ("Explain the user task 'select'. (1 mark)", 1, "Decide whether a resource found is suitable (right edition, format, level) and accept or reject it",
   "Select means judging whether a resource that has been found suits the user's need, for example the right edition, language, format or level, and then accepting or rejecting it."),
  ("Name the four entities of FRBR Group 1 (products of intellectual work) and explain any two. (2 marks)", 2, "Work, expression, manifestation, item (any two explained = 2): work = abstract idea; expression = realisation (language/ translation); manifestation = published embodiment; item = single copy",
   "The Group 1 entities are work, expression, manifestation and item. For example, a work is the abstract intellectual creation (the story of a novel), an expression is a particular realisation of it such as its Dzongkha translation, a manifestation is a published edition of that expression, and an item is one physical copy on the library shelf.")], issues=[S_LRM]),
 S(12, "Answer the following on subject headings and thesauri.", [
  ("Name two general subject heading lists. (1 mark)", 1, "Any two: Library of Congress Subject Headings (LCSH), Sears List of Subject Headings, (MeSH is a subject-specific list)",
   "Library of Congress Subject Headings (LCSH) and the Sears List of Subject Headings (used in small and school libraries)."),
  ("Differentiate a subject heading list from a thesaurus. (2 marks)", 2, "List: pre-coordinated headings for a library catalogue, general; thesaurus: controlled vocabulary of single descriptors with relationships, often subject specific and used for indexing and post-coordinate searching",
   "A subject heading list gives ready-made, often pre-coordinated headings (such as 'Education - Bhutan') for general library catalogues. A thesaurus is a controlled vocabulary of individual descriptors for a subject area, showing their relationships, and is used in indexing and for searching by combining terms."),
  ("Explain the symbols BT, NT, RT and UF in a thesaurus. (2 marks)", 2, "BT broader term; NT narrower term; RT related term; UF used for (non-preferred term) - all four = 2; two or three = 1",
   "BT is a broader (more general) term, NT a narrower (more specific) term, RT a related term, and UF 'used for', which lists the non-preferred synonyms that point to the preferred descriptor.")]),
 S(13, "Answer the following on indexing languages.", [
  ("Distinguish pre-coordinate from post-coordinate indexing. (2 marks)", 2, "Pre-coordinate: terms combined by the indexer into a heading (chain index, LCSH); post-coordinate: single terms combined by the searcher at the time of search (Uniterm, keywords, Boolean)",
   "In pre-coordinate indexing the indexer combines terms into one heading when the record is made (for example 'Libraries - Automation'). In post-coordinate indexing single terms are stored and the searcher combines them at search time with Boolean operators."),
  ("Give one example of each type. (1 mark)", 1, "Pre: chain indexing/ PRECIS/ LCSH; post: Uniterm/ keyword indexing/ descriptors",
   "Pre-coordinate: chain indexing or LCSH. Post-coordinate: Uniterm or keyword indexing."),
  ("State one advantage of post-coordinate systems for computer searching. (2 marks)", 2, "Flexible combination of terms from any angle, no fixed order of terms, suits computers/ databases, new combinations without new headings",
   "Any combination of terms can be searched from any angle without a fixed heading order, so one record can be found in many ways, and the system works naturally with databases and Boolean search without needing a new heading for every new combination.")]),
 S(14, "Answer the following on searching electronic catalogues and databases.", [
  ("Explain the Boolean operators AND, OR and NOT with the effect of each on the result set. (3 marks)", 3, [("AND: both terms must be present; narrows results", 1), ("OR: either term; broadens results (synonyms)", 1), ("NOT: excludes a term; narrows, but may remove relevant records", 1)],
   "AND retrieves records containing both terms and so narrows the search (rice AND disease). OR retrieves records containing either term and so broadens it, useful for synonyms (paddy OR rice). NOT excludes records containing a term, which narrows the search but may also remove relevant records."),
  ("What is truncation? Give an example. (1 mark)", 1, "Using a symbol to search all endings of a word stem, e.g. librar* finds library, libraries, librarian",
   "Truncation uses a symbol, usually an asterisk, to retrieve all words with the same stem: librar* finds library, libraries and librarian."),
  ("Name one other search technique that improves precision. (1 mark)", 1, "Any one: phrase searching, field searching (author/ title/ subject), limits by date/ language/ format, proximity operators",
   "Phrase searching in quotation marks, or limiting the search to a field such as title or to a date or language.")]),
 S(15, "Answer the following on evaluation of retrieval.", [
  ("Define recall and precision. (2 marks)", 2, "Recall = relevant retrieved / total relevant in the system; precision = relevant retrieved / total retrieved",
   "Recall is the share of all relevant documents in the system that the search retrieved. Precision is the share of retrieved documents that are relevant."),
  ("A database holds 40 relevant documents on a topic. A search retrieves 50 documents, 30 of them relevant. Calculate recall and precision. (2 marks)", 2, [("Recall = 30/40 = 75%", 1), ("Precision = 30/50 = 60%", 1)],
   "Recall = 30 / 40 = 0.75 = 75 per cent. Precision = 30 / 50 = 0.60 = 60 per cent."),
  ("What usually happens to precision when recall is increased? (1 mark)", 1, "Precision usually falls (inverse relationship) because broader searches bring more irrelevant documents",
   "Precision usually falls, because broadening a search to catch more relevant items also brings in more irrelevant ones.")]),
 S(16, "Answer the following on reference service.", [
  ("Distinguish ready reference service from long-range reference service. (2 marks)", 2, "Ready reference: quick short factual answers from reference tools at once; long-range: takes time, search in several sources/ compile a bibliography, answered later",
   "Ready reference answers short factual questions immediately from handy sources such as a dictionary, directory or almanac. Long-range reference takes time and several sources, such as compiling a bibliography or collecting detailed information for a researcher, and the answer is given later."),
  ("Name four types of reference sources with one example of the kind of question each answers. (2 marks)", 2, "Any four types with a matching question, half mark each: dictionary (meaning), encyclopaedia (background), directory (address), atlas/ gazetteer (place), yearbook/ almanac (current facts), handbook, biographical source",
   "A dictionary answers 'what does this word mean'; an encyclopaedia gives background on a topic; a directory gives the address or phone number of an organisation; an atlas or gazetteer locates a place; a yearbook or almanac gives current statistics."),
  ("What is the role of a bibliography in reference work? (1 mark)", 1, "Lists books/ articles on a subject or by an author so the user can trace further reading",
   "A bibliography lists books and articles on a subject or by an author, helping users find further reading and helping the librarian locate material for a question.")]),
 S(17, "Answer the following on the reference interview.", [
  ("What is a reference interview and why is it needed? (2 marks)", 2, "Conversation between librarian and user to understand the real information need, since users often ask vague or different questions from what they need",
   "It is the conversation in which the librarian finds out what the user really needs. It is necessary because users often state a vague or broad question that differs from the real need."),
  ("Describe three techniques a librarian uses during the interview. (3 marks)", 3, [("Open and closed questions to clarify", 1), ("Paraphrasing/ restating and active listening to confirm understanding", 1), ("Asking about purpose, level, amount, deadline and sources already used; follow-up to check satisfaction", 1)],
   "The librarian begins with open questions ('tell me more about your topic') and then closed questions to narrow it. The question is restated in the librarian's own words to confirm that it is understood. The librarian also asks about the purpose, level, amount of information, deadline and sources already tried, and at the end checks that the answer has met the need.")]),
 S(18, "Answer the following on current awareness services.", [
  ("Define current awareness service (CAS) and selective dissemination of information (SDI). (2 marks)", 2, "CAS: keeping users informed of new information in their field (new arrivals, contents pages); SDI: matching new documents to individual user interest profiles and sending them regularly (H. P. Luhn)",
   "CAS keeps users informed of recent additions and developments in their fields, for example through lists of new arrivals or contents pages of journals. SDI is a personalised service in which each user's interest profile is matched against new documents and relevant ones are sent regularly; the idea is credited to H. P. Luhn."),
  ("List three products of CAS that a college library can provide. (2 marks)", 2, "Any three: new arrivals list/ display, contents-page service, newsletter/ bulletin, e-mail or WhatsApp alerts, RSS/ journal alerts, press clippings",
   "A list or display of new arrivals, a service giving copies of contents pages of new journal issues, a library newsletter, e-mail or messaging alerts, and a news clipping service."),
  ("Why is SDI more costly than general CAS? (1 mark)", 1, "Needs individual profiles, regular matching and updating, and staff time/ software",
   "It needs a profile for each user, regular matching and updating of the profiles, and more staff time or software.")]),
]
# ---------------------------------------------------------------- short answers 19-36
Q += [
 S(19, "Answer the following on library management software.", [
  ("What is an integrated library system (ILS)? (1 mark)", 1, "Software that links the housekeeping modules (acquisition, cataloguing, circulation, serials, OPAC) on one database",
   "An integrated library system is software in which acquisition, cataloguing, circulation, serials control and the OPAC share a single database."),
  ("Name Koha and state two reasons why it suits a small college library in Bhutan. (2 marks)", 2, "Koha is open-source ILS (no licence fee), web-based with OPAC, supports MARC 21, active community; low cost; can be run on modest hardware/ local server; customisable",
   "Koha is a free and open-source integrated library system. It carries no licence fee, works through a web browser, supports MARC 21 and has a large user community, so a small college can start with modest hardware and a trained staff member."),
  ("Describe three Koha modules and their use. (2 marks)", 2, "Any three, 2/3 mark each approx.: Circulation (issue/return/fines/holds), Cataloguing (MARC records), Acquisitions (orders/ budgets), Serials, Patrons, OPAC, Reports",
   "The circulation module handles issue, return, renewal, holds and fines. The cataloguing module creates and edits MARC records and items. The acquisitions module manages orders, vendors, budgets and receipt of items.")], issues=[S_KOHA]),
 S(20, "Answer the following on institutional repositories.", [
  ("What is an institutional repository? (1 mark)", 1, "Online archive that collects, preserves and gives access to the digital intellectual output of an institution (theses, papers, reports)",
   "An institutional repository is an online archive that collects, stores, preserves and provides access to the digital scholarly output of an institution, such as theses, articles, reports and teaching material."),
  ("Name one open-source repository software and the protocol that lets repositories share metadata. (2 marks)", 2, [("DSpace (or EPrints, Greenstone, Invenio)", 1), ("OAI-PMH (Open Archives Initiative Protocol for Metadata Harvesting)", 1)],
   "DSpace is one such software, and metadata are shared through OAI-PMH, the Open Archives Initiative Protocol for Metadata Harvesting."),
  ("Distinguish green open access from gold open access. (2 marks)", 2, "Green: author self-archives a version in a repository; gold: article published open access in an OA journal (often with a fee)",
   "In green open access the author deposits a copy of the paper in a repository. In gold open access the article is made freely available by the publisher in an open access journal, sometimes after payment of a processing charge.")]),
 S(21, "Answer the following on metadata.", [
  ("Define metadata. (1 mark)", 1, "Data about data: structured information describing a resource so it can be found, managed and used",
   "Metadata is structured information that describes a resource so that it can be found, managed and used."),
  ("List the three main types of metadata with an example of each. (2 marks)", 2, "Descriptive (title, author), structural (page order, file relationships), administrative (rights, file format, creation date); any two correct with examples = 2 (three types named = 2)",
   "Descriptive metadata identifies a resource (title, author, subject). Structural metadata shows how parts relate (chapters or page order of a digitised book). Administrative metadata supports management (file format, date of creation, access rights)."),
  ("Name any six of the fifteen Dublin Core elements. (2 marks)", 2, "Any six of: title, creator, subject, description, publisher, contributor, date, type, format, identifier, source, language, relation, coverage, rights (six = 2; four or five = 1)",
   "Title, creator, subject, publisher, date and language (the others are description, contributor, type, format, identifier, source, relation, coverage and rights).")]),
 S(22, "Answer the following on preservation of library materials.", [
  ("List four natural or biological agents that damage books, with one protective measure for each. (3 marks)", 3, [("Four agents named (damp/ humidity and fungus, light, dust, insects such as silverfish and termites, heat, water)", 2), ("Matching measures (dehumidifier/ ventilation, curtains or UV film, cleaning, pest control/ fumigation, air conditioning)", 1)],
   "Damp and mould, which are serious in the monsoon, are controlled with ventilation, dehumidifiers and keeping books off floors. Strong light fades and weakens paper, so windows are screened or fitted with UV film. Dust is removed with regular cleaning. Insects such as silverfish and termites are controlled by regular inspection, clean food-free rooms and safe pest control."),
  ("State two good handling practices that readers and staff should follow. (2 marks)", 2, "Any two: pull a book from the middle of the spine rather than the top, do not fold pages, use bookmarks, clean hands, no food and drink, shelve upright with support, use trolleys",
   "Staff and readers should not pull a book from the shelf by the top of its spine but hold it firmly, should not fold pages or use pens as bookmarks, should not eat or drink near books, and books should be supported upright on shelves.")]),
 S(23, "Answer the following on preservation of digital material.", [
  ("Why is digital information at risk of being lost even if the files are stored safely? (2 marks)", 2, "Media decay, hardware/ software/ file-format obsolescence; links and storage failures; need of active management",
   "Storage media decay and fail, and the hardware, software and file formats needed to read the files become obsolete, so the information may be stored but no longer readable without active management."),
  ("Explain two preservation strategies. (2 marks)", 2, "Any two explained: migration (convert to new format), refreshing (copy to new media), emulation (mimic old software), backup with multiple copies (LOCKSS), use of open standard formats (PDF/A, TIFF)",
   "Migration converts files to a newer format before the old one becomes unreadable. Backup keeps several copies in different places, so a failure of one does not lose the content (this is the idea of LOCKSS: lots of copies keep stuff safe)."),
  ("Why are checksums useful? (1 mark)", 1, "A value calculated from a file; if it changes the file has been altered or corrupted - used to check integrity",
   "A checksum is a value calculated from the contents of a file, so if the value changes later the file has been corrupted or altered.")]),
 S(24, "Answer the following on information literacy.", [
  ("Define information literacy. (1 mark)", 1, "Ability to recognise an information need and locate, evaluate and use information effectively and ethically",
   "Information literacy is the ability to recognise when information is needed and to find, evaluate and use it effectively and ethically."),
  ("List the six stages of the Big6 model of Eisenberg and Berkowitz. (3 marks)", 3, [("Task definition; information seeking strategies; location and access (any three stages = 1.5)", 1.5), ("Use of information; synthesis; evaluation (remaining three = 1.5)", 1.5)],
   "The Big6 stages are: (1) task definition, (2) information seeking strategies, (3) location and access, (4) use of information, (5) synthesis and (6) evaluation."),
  ("Why should a student learn to evaluate websites? (1 mark)", 1, "Anyone can publish on the web; evaluate authority, accuracy, currency, purpose to avoid misinformation",
   "Anyone can publish on the web, so the student must check the authority, accuracy, currency and purpose of a source to avoid misinformation.")]),
 S(25, "Answer the following on sampling in research.", [
  ("Define population and sample. (1 mark)", 1, "Population: whole group studied; sample: part of it selected to represent it",
   "The population is the whole group the researcher wants to study; the sample is the part of it that is actually studied."),
  ("Distinguish probability from non-probability sampling and name two methods of each. (3 marks)", 3, [("Probability: every unit has a known chance of selection; e.g. simple random, systematic, stratified, cluster (two named)", 1.5), ("Non-probability: selection not by chance; e.g. convenience, purposive, quota, snowball (two named)", 1.5)],
   "In probability sampling each member of the population has a known chance of being chosen, as in simple random and stratified sampling. In non-probability sampling selection depends on the researcher's judgement or convenience, as in convenience and purposive sampling."),
  ("Why is a larger random sample generally better? (1 mark)", 1, "Reduces sampling error, so results are closer to the population values",
   "A larger random sample reduces sampling error, so the results are closer to those of the whole population.")]),
 S(26, "Answer the following on a simple statistical calculation. The number of books borrowed by seven students in a week was: 12, 15, 15, 18, 20, 22, 30.", [
  ("Calculate the arithmetic mean. (2 marks)", 2, [("Sum = 132", 1), ("Mean = 132/7 = 18.86 (about 18.9)", 1)],
   "Sum = 12 + 15 + 15 + 18 + 20 + 22 + 30 = 132; mean = 132 / 7 = 18.86 books."),
  ("Find the median and the mode. (2 marks)", 2, [("Median = 18 (fourth value)", 1), ("Mode = 15", 1)],
   "The data are already in order; with seven values the median is the fourth, 18. The value 15 occurs twice, so the mode is 15."),
  ("Find the range. (1 mark)", 1, "30 - 12 = 18",
   "Range = highest - lowest = 30 - 12 = 18.")]),
 S(27, "Answer the following on bibliometrics.", [
  ("State Bradford's law of scattering. (2 marks)", 2, "Journals on a subject can be divided into a core zone and further zones, each with about the same number of articles, but the number of journals in zones rises in ratio 1 : n : n2",
   "Bradford's law says that if journals on a subject are ranked by the number of relevant articles, they can be divided into a core group and further zones that each yield about the same number of articles, while the number of journals in the successive zones increases in the ratio 1 : n : n squared."),
  ("What does Lotka's law describe? (1 mark)", 1, "Distribution of author productivity: the number of authors making n contributions is about 1/n squared of those making one",
   "Lotka's law describes author productivity: the number of authors producing n papers is roughly 1/n squared of the number producing one paper, so a few authors write most papers."),
  ("Define the h-index and impact factor. (2 marks)", 2, [("h-index: a researcher has h papers each cited at least h times", 1), ("Impact factor: citations in a year to the articles published in a journal in the previous two years divided by number of citable items in those years", 1)],
   "A researcher has an h-index of h if h of his or her papers have each been cited at least h times. A journal's impact factor for a year is the number of citations in that year to items it published in the previous two years, divided by the number of citable items it published in those two years.")]),
 S(28, "Answer the following on copyright in libraries.", [
  ("What is copyright and what does it protect? (2 marks)", 2, "Exclusive legal right of the creator over reproduction and distribution of original works (literary, artistic, music, software); protects the expression, not the idea",
   "Copyright is the legal right of an author or creator to control copying, distribution and adaptation of an original work such as a book, music, picture or software. It protects the form of expression, not the underlying ideas."),
  ("Explain 'fair use' or 'fair dealing' with one library example. (2 marks)", 2, "Limited copying without permission for purposes such as research, private study, criticism, teaching; e.g. photocopying a short extract for a student's study",
   "Fair use or fair dealing allows limited use of copyright material without permission for purposes like private study, research, criticism or teaching; for example a library may copy a short extract from a book for a student's own study."),
  ("Name the Bhutanese law that protects copyright. (1 mark)", 1, "Copyright Act of Bhutan 2001",
   "The Copyright Act of Bhutan 2001.")], issues=[S_CR]),
 S(29, "Answer the following on legal deposit in Bhutan.", [
  ("What is legal deposit? (1 mark)", 1, "Legal duty of publishers/ producers to deposit copies of what they publish with a designated library so the national heritage is collected and preserved",
   "Legal deposit is the duty of publishers and producers to give copies of what they publish to a designated library, so that the nation's published output is collected and preserved."),
  ("Which Bhutanese Act deals with legal deposit and which institution receives the deposit? (2 marks)", 2, [("Legal Deposit Act (1999)", 1), ("National Library and Archives of Bhutan", 1)],
   "The Legal Deposit Act of 1999, and the deposit is made with the National Library and Archives of Bhutan."),
  ("State the time limit for deposit and how the copies are used. (2 marks)", 2, [("Within three months of publication/ production", 1), ("Copies kept for preservation, reference and inter-library use", 1)],
   "Publishers must deposit within three months of publication. The copies received are kept for preservation, for reference use and for lending between libraries.")], issues=[S_LD]),
 S(30, "Answer the following on library cooperation.", [
  ("Define resource sharing and library consortium. (2 marks)", 2, "Resource sharing: libraries share materials/ services to meet users' needs beyond their own collections; consortium: group of libraries joined by agreement to share resources, e.g. joint subscriptions/ licences",
   "Resource sharing is the arrangement by which libraries share their collections and services so that users can get material that their own library does not hold. A consortium is a formal group of libraries that cooperate, for example to subscribe jointly to e-resources at lower cost."),
  ("List three benefits of a consortium of Bhutanese college libraries. (2 marks)", 2, "Any three: lower subscription cost, access to more e-resources, shared union catalogue, shared training, stronger bargaining, reduced duplication",
   "Joint licences reduce the cost of electronic journals and databases; colleges gain access to far more resources than any one could buy; a union catalogue shows who holds what; training and standards can be shared; and duplication of purchases is reduced."),
  ("What is a union catalogue? (1 mark)", 1, "Catalogue showing holdings of several libraries with location",
   "A union catalogue is a single catalogue that lists the holdings of several libraries and shows where each item is held.")]),
 S(31, "Answer the following on serials.", [
  ("Define a serial and give two examples. (1 mark)", 1, "Publication issued in successive parts at regular or irregular intervals, intended to continue indefinitely; e.g. journals, magazines, newspapers, annual reports",
   "A serial is a publication issued in parts, usually numbered, with no planned end, such as a journal, magazine, newspaper or annual report."),
  ("What is the purpose of the ISSN and how many digits has it? (1 mark)", 1, "Unique identifier of a serial title; eight digits",
   "The ISSN identifies a serial title uniquely; it has eight digits."),
  ("Describe four routine tasks in serials control. (3 marks)", 3, [("Subscription and renewal of titles", 1), ("Check-in of each issue (Kardex or software) and claiming missing issues", 1), ("Binding of volumes and shelving/ displaying current issues; cancellation review", 1)],
   "The library selects and subscribes to titles and renews them every year. Each issue is recorded as it arrives (check-in) and missing issues are claimed from the supplier. Completed volumes are bound for preservation, current issues are displayed, and titles are reviewed periodically for cancellation based on use and cost.")]),
 S(32, "Answer the following on circulation.", [
  ("Name three methods of charging books and describe one. (3 marks)", 3, [("Three methods named: Browne, Newark, ticket/ token, card, computerised barcode/ RFID", 1.5), ("One described correctly", 1.5)],
   "Methods include the Browne, Newark, and ticket systems and computerised charging with barcode or RFID. In barcode charging, the reader's card and the book's barcode are scanned; the system records the loan and due date and removes it on return."),
  ("State two advantages of RFID in circulation. (2 marks)", 2, "Any two: several items read at once without line of sight, fast self-service issue/ return, stock-taking quick, doubles as security",
   "Many items can be read together without line-of-sight, so self-service issue and return is fast; stock-taking is quicker; and the tag also serves as an anti-theft device.")]),
 S(33, "Answer the following on user studies.", [
  ("Define user study. (1 mark)", 1, "Systematic investigation of the information needs and information-seeking behaviour/ use of library by users",
   "A user study is a systematic investigation of users' information needs and how they seek and use information and library services."),
  ("Name three methods of collecting data in a user study and mention one weakness of the questionnaire. (3 marks)", 3, [("Three methods (questionnaire, interview, observation, diary, citation analysis, transaction log)", 1.5), ("Weakness of questionnaire: low response, unclear questions, superficial answers, bias", 1.5)],
   "Questionnaires, interviews and observation are common methods; others are citation analysis and transaction logs. The questionnaire often has a low response rate, cannot clear up misunderstandings and may give superficial or biased answers."),
  ("What can the library do with the findings? (1 mark)", 1, "Improve collection, services, hours and spaces; plan training; justify budget",
   "It can improve the collection, hours, spaces and services, plan user training and support its requests for funds.")]),
 S(34, "Answer the following on library management.", [
  ("List the functions of management according to POSDCORB. (3 marks)", 3, [("Seven functions: planning, organising, staffing, directing, coordinating, reporting, budgeting (all 7 = 3; 5-6 = 2; 3-4 = 1)", 3)],
   "POSDCORB (Luther Gulick): Planning, Organising, Staffing, Directing, Coordinating, Reporting, Budgeting."),
  ("Explain 'budgeting' in a library with two heads of expenditure. (2 marks)", 2, "Preparing a financial plan of income and expenditure for a year; heads: books and journals, e-resources, binding, equipment, salaries, maintenance",
   "Budgeting means preparing a plan of expected income and spending for the year. Typical heads are books and journals, electronic resources, binding and preservation, equipment and furniture, and staff or maintenance costs.")]),
 S(35, "Answer the following on records and archives.", [
  ("Distinguish between a record and an archive. (2 marks)", 2, "Record: recorded information created or received in the course of work, evidence of business; archives: records of lasting value kept permanently",
   "A record is information created or received while doing business and kept as evidence of it. Archives are the records that have lasting value and are therefore kept permanently."),
  ("Describe the life cycle of records. (3 marks)", 3, [("Creation/ receipt and active use", 1), ("Semi-active storage and retention schedule", 1), ("Disposal: destruction or transfer to archives after appraisal", 1)],
   "Records are created or received and used actively in the office. When they are needed less often they become semi-active and are stored under a retention schedule in a records centre. At the end they are appraised and are either destroyed or transferred to the archives for permanent preservation.")]),
 S(36, "Answer the following on library services.", [
  ("Name four services that a college library offers to its users. (2 marks)", 2, "Any four: lending, reference, current awareness, inter-library loan, photocopying/ scanning, user orientation, e-resource access, reading room, bibliographic service",
   "Lending, reference and information service, current awareness service, user orientation and instruction, access to e-resources and photocopying or scanning."),
  ("Explain 'marketing of library services' and give two methods. (2 marks)", 2, "Promoting services to meet user needs: displays, library week/ exhibitions, newsletter, social media, orientation, feedback",
   "It means making users aware of services and matching them to user needs. Methods include a display of new arrivals, orientation programmes, a newsletter, social media posts and a suggestion box for feedback."),
  ("State one quantitative measure used to evaluate a library. (1 mark)", 1, "Any one: loans per user, gate count/ visits, number of database searches/ downloads, circulation per item, reference questions answered, collection turnover",
   "The number of loans per user, or the number of visits.")]),
]
# ---------------------------------------------------------------- case studies (50 marks each: 10 + 20 + 20)
C1 = """CASE STUDY 1: A Library for a New Central School
A new Central School with 700 students (Classes PP to XII) and 35 teachers will open in a Dzongkhag in the east of Bhutan. The Ministry has given a small room of about 60 square metres, shelves for 3000 books, 2 computers and a first book grant of Nu 400,000. About 800 donated books have arrived in boxes; many are old, in poor condition or not suited to children. There is no trained librarian: a teacher will manage the library for four periods a week with help from student library prefects. The principal wants the library ready within one term and asks you, as the District Librarian, for a plan."""
Q += case_new(GROUP_TAG, 1, T, C1, items=[
 ("Prepare a plan for the first collection: how the grant and the donated books should be handled, the kinds of materials to buy and the criteria for selection.", 10,
  [("Sorting the donations with stated criteria (condition, relevance, language, currency, duplicate); accept/ discard/ pass on; thank donors", 3),
   ("Budget split across categories: reference, curriculum support, story and reading books (English and Dzongkha), magazines/ newspapers, non-book/ e-material, with reasons", 3),
   ("Selection criteria and sources: age and reading level, language, local content, quality, reviews, teacher input, bulk buying/ approved vendors; short policy", 3),
   ("Clear, organised answer linked to the case (700 students, 3000-book space)", 1)],
  """Donations. A small committee of the in-charge teacher and two subject teachers should sort the 800 donated books. A book is accepted if it is in good condition, suits the age and language levels of the school, is fairly current and is not a duplicate; torn, mouldy, out-of-date (old science and career books), unsuitable or unnecessary duplicates are set aside, passed on to another school or discarded. A short record of accepted donations is kept and a thank-you letter is sent, which also tells donors what the school needs in future. The donation should not fill shelves that are needed for new, planned purchases.
Use of the Nu 400,000 grant. The money should be divided according to need, for example: reading and story books in simple English and in Dzongkha for all age groups, since reading habit is the first aim (about 40 per cent); curriculum support and reference books such as dictionaries, an atlas, an encyclopaedia and subject guides for teachers and senior classes (about 30 per cent); magazines, newspapers, and a few audio-visual or digital items (about 10 per cent); and a reserve for processing supplies, labels, a book card or barcode system and repairs (about 20 per cent). The figures are only a guide; the allocation should be written down.
Selection criteria. Each book is checked for suitability to the age and reading level of the students, language (English, Dzongkha and a few local-language items), accuracy and authority, local and Bhutanese content, attractive illustrations and print, durable binding and fair price. Teachers and students are asked to suggest titles, reviews are used, and books are bought from a reliable vendor or book fair after examination of samples. A short written selection policy keeps the work consistent when the teacher-in-charge changes."""),
 ("Describe how the books should be organised so that students can find them: accessioning and registers, classification and cataloguing suited to a school library, labelling, shelving and layout of the 60-square-metre room.", 20,
  [("Accession register and ownership stamp; unique numbers; simple processing steps in order", 4),
   ("Classification: abridged DDC (or a simple colour/ subject scheme for story books) with call numbers; explanation of why a simple scheme", 4),
   ("Cataloguing: simple catalogue cards or a free software (Koha/ spreadsheet) with author, title, subject, with basic rules (a standard such as RDA or simplified AACR2); shelf list", 4),
   ("Labelling and shelving: spine labels, shelf guides, arrangement order, open access, reading corner; space for 3000 books, child-height shelves", 4),
   ("Layout and circulation: reading area, borrowing desk, display, issue system (book card/ register), rules; practical for one part-time teacher", 4)],
  """Processing. Every book that is accepted is stamped with the school's ownership stamp and given an accession number in the accession register (or a spreadsheet), giving the date, author, title, publisher, year, price and source. It is then classified and catalogued, labelled and shelved. These steps are repeated in the same order for every book so that mistakes are few and students can help.
Classification. A school library should use a simple scheme. The abridged Dewey Decimal Classification is suitable for non-fiction: its ten main classes (for example 500 science, 800 literature, 900 history and geography) are easy to teach to teachers and prefects, and the numbers can be shortened to three digits and one decimal. Story books can be arranged separately in alphabetical order of author's surname with coloured labels for reading levels so that young children can find books at their level. Each book gets a call number made of the class number and the first letters of the author's name.
Cataloguing. Each book needs a record with author, title, edition, publisher, year, pages, class number, and one or two subject headings from a simple list such as Sears. A free system like Koha, or at least a spreadsheet, can store these records and serve as a computer catalogue; if no computer is available, catalogue cards in author, title and subject order, plus a shelf list in shelf order, serve for now. Standard rules such as RDA or simplified AACR2 give a uniform way of writing the entries.
Labelling and shelving. A label with the call number is fixed on the spine; books are arranged on open shelves in class number order, story books by author. Clear shelf guides with pictures for younger children, signs for sections and bookends keep the shelves tidy. The lowest shelves should be used for the youngest children's books; the top shelves for the least-used items.
Layout and circulation. In 60 square metres, shelves should be placed along the walls with a reading space and a few tables in the middle, a reading corner with mats for small children, a display stand for new books and the borrowing desk near the entrance. Because the library is open only four periods a week at first, a simple card or register system is enough: a book card records borrower and date. Rules such as the number of books per child, loan period and care of books are explained in orientation and posted. Prefects are trained to help with shelving and issue."""),
 ("Suggest the services and activities that will build a reading habit in the school, and describe how the library will be staffed, managed and evaluated in its first year with its limited resources.", 20,
  [("Reading-promotion activities: story hour, reading corner, reading challenge, book week/ exhibition, book clubs, Dzongkha and English, link with teachers' lessons", 6),
   ("Information skills/ orientation of students and teachers; reference/ homework help; class-visit timetable", 4),
   ("Staffing and training: teacher-in-charge, prefects, volunteers, training from District/ Education Office; clear duties", 4),
   ("Management and evaluation: opening hours, rules, stock-check, statistics (loans, visits), feedback and improvement plan, budget for next year", 4),
   ("Realistic, links to the case and resources", 2)],
  """Reading promotion. The first aim is to make children want to read. The library can run a weekly story hour for young classes, a reading challenge in which each student records books read and earns a certificate, a library week with book displays and a quiz, a book club for senior students, and read-aloud periods in Dzongkha and English. Teachers are asked to link the library with their lessons through project work and class visits on a timetable so that every class uses the library at least once a week.
Information skills. In the first weeks every class should have an orientation to the library: how books are arranged, how to find a book, how to take care of it, and the rules. Older students learn to use a dictionary, an encyclopaedia and the index of a book, and to avoid copying directly from a source, so the library supports homework and project work.
Staffing. A teacher-in-charge manages the library, with student prefects trained in shelving, issue and tidying, and parents or community volunteers helping with covering and repair. The Dzongkhag education office can train the teacher in basic classification and cataloguing. Duties and a rota are written down so that the library does not depend on one person.
Management and evaluation. The library opens for fixed times (for example lunch breaks as well as the four periods), rules for loans and fines are clear and kind, and the stock is checked once a year. Simple statistics - number of books issued, visits per class, most borrowed titles - and feedback from students and teachers show whether services are working. The findings are reported to the principal and used to plan the next budget, to replace worn books and to adjust the collection. With limited resources the library should start small and grow, which follows Ranganathan's law that the library is a growing organism."""),
])

C2 = """CASE STUDY 2: A Dzongkhag Public Library That Few People Use
The public library in a Dzongkhag headquarters has 9000 books, mostly in English, a reading room and one librarian. Visitors are mainly students from the nearby higher secondary school at examination time. Farmers, women's groups, monks, the elderly and young children rarely come. The collection has few Dzongkha and local-interest books, newspapers are a day or two late, the library closes at 4 pm, and there are no activities. The Dzongkhag Education Officer has asked you to propose how the library can serve the whole community."""
Q += case_new(GROUP_TAG, 2, T, C2, items=[
 ("Explain how the librarian should find out the needs of the community and list the probable reasons why the library is under-used.", 10,
  [("Community analysis: who lives in the area (age, occupation, literacy, languages), observation, survey/ interviews/ focus groups with groups named, records of use", 4),
   ("Probable reasons: collection language and relevance, hours, awareness, distance/ transport, lack of services/ activities, newspaper delay, building/ comfort", 4),
   ("Use of findings to plan: priority groups and services", 2)],
  """Community analysis. The librarian should first learn who lives in the Dzongkhag: the numbers of children, students, farmers, women, monks and elderly people, their languages and literacy, their work seasons and their information needs. Information is collected from census and Dzongkhag records, through a short questionnaire or interviews with Gewog officials, teachers, women's groups and community leaders, a few focus-group discussions in different villages, observation of who enters the library and when, and the library's own records of borrowing and enquiries.
Reasons for low use. The collection is mostly English and has little in Dzongkha and on local subjects such as farming, health, local history and crafts, so many people cannot use it. Opening hours end at 4 pm, which is when working people are free. People are not aware of what the library offers and there are no activities. Distance and transport make coming difficult for villagers, newspapers arrive late, and the building may not be welcoming for children and elderly people.
Use of findings. The findings are written up and the groups with the greatest unmet needs are given priority: for example, a children's corner, farmers' information, and Dzongkha reading for adults. Services are then planned for them within the budget."""),
 ("Propose improvements to the collection and to services, including outreach to people who cannot come to the library.", 20,
  [("Collection improvements: Dzongkha and local-language, local-interest (agriculture, health, law, culture), children's books, newspapers/ magazines promptly, large-print/ audio for elderly, weeding", 6),
   ("In-library services: longer hours, children's story hour, adult literacy and homework support, computers/ internet and e-resources, display", 5),
   ("Outreach: mobile/ box library to Gewogs and schools, deposit collections at community centres/ monasteries, link with community learning centres", 5),
   ("Partnerships and funding: schools, Gewog, NGOs, National Library, donors; volunteers; cost-effective", 4)],
  """Collection. The library should add Dzongkha books, easy-reading material for new literate adults, books on farming, livestock, health, law and Bhutanese culture and history, children's picture books and story books in Dzongkha and English, and large-print books for older readers. Newspapers should arrive on time through a subscription with prompt delivery. Old, damaged or irrelevant items should be weeded to make the useful books more visible.
In-library services. Opening hours should be extended into the evening and weekends. A children's corner with a weekly story hour, reading help for school pupils, and homework space gives families a reason to visit. Computers with internet access, and training on how to use them, can serve youth and job-seekers; displays of new books and a notice board with local information attract people. Programmes such as talks by the agriculture or health extension officers bring in farmers and mothers.
Outreach. Those who cannot come should be reached by a mobile library or a box library: boxes of 50-100 books are taken regularly to Gewog centres, schools, monasteries and community learning centres, left for a few weeks and then exchanged, with a volunteer in charge in each place. Reading is also supported through book clubs in villages and talks on radio.
Partnerships. The library should work with schools, the Gewog administration, the Education Office, the National Library and non-governmental organisations, who can provide books, funds, vehicles or volunteers. Volunteers from the schools and colleges can help with the story hour and boxes. Because the funds are limited, the new services should be introduced in steps starting with the cheapest and most useful."""),
 ("Describe how the library should promote its services and how its success should be measured after one year.", 20,
  [("Marketing/ promotion: awareness, events (library week, reading campaign), posters, radio/ social media, school visits, word-of-mouth, membership drive, simple membership", 6),
   ("Quantitative measures: members, visits, loans per member, loans by group, programme attendance, mobile library use", 5),
   ("Qualitative measures: user satisfaction surveys, interviews, stories of impact, suggestion box", 4),
   ("Using results: report to the authority, adjust services, plan budget, set targets", 3),
   ("Link with the case and clear structure", 2)],
  """Promotion. People must know the library exists and what it offers. A membership campaign and a library week with displays, quizzes and a story festival, posters at Gewog centres, schools, monasteries and shops, announcements by local radio, a social media page, visits to schools and community meetings, and a leaflet in Dzongkha are suitable. The most effective promotion is through trusted people such as teachers, health workers and community leaders, and by satisfied users telling others. Membership should be simple and free or very cheap.
Quantitative measures. The librarian records the number of new members, visits (a door counter or tally), loans, loans per member and loans by group (children, women, farmers), the attendance at each programme, the use of computers, and the use of the mobile library boxes. These are compared with the figures of the previous year.
Qualitative measures. A short satisfaction questionnaire, interviews with users and non-users, and a suggestion box reveal whether needs are being met; stories of how a farmer, student or mother used information show the impact in a way that numbers cannot.
Using the results. A short annual report is sent to the Dzongkhag administration and the Education Officer, showing what changed, what was not successful and what the library plans next, along with a budget request supported by the figures. Targets for the next year, such as 20 per cent more members from the villages, are set. This continuous cycle of finding needs, providing services and checking results keeps the public library useful to the whole community."""),
])

C3 = """CASE STUDY 3: An Institutional Repository for a College
A college of the Royal University of Bhutan produces many student dissertations, staff research papers, conference presentations, project reports and Dzongkha and cultural documents. These are kept as printed copies in departments or on teachers' laptops, and several have already been lost. The Principal wants the library to start an institutional repository (IR) and make as much of this work as possible freely available online. Teachers worry about copyright, plagiarism and whether publishers will allow it."""
Q += case_new(GROUP_TAG, 3, T, C3, items=[
 ("Explain what an institutional repository is and the benefits it would bring to the college, its authors and the nation.", 10,
  [("Definition: digital archive of the institution's output; open access; preservation; persistent URL", 3),
   ("Benefits to the college: visibility, prestige, central record, preservation, rankings, evidence for accreditation", 3),
   ("Benefits to authors and the nation: wider readership and citation, safe storage; local knowledge available; supports research and policy; Bhutan content preserved", 3),
   ("Clear explanation", 1)],
  """An institutional repository is an online archive, run by the institution, which collects, stores, preserves and gives access to the digital output of its members: theses, articles, reports, conference papers, teaching material, photographs and cultural documents. Each item has a description (metadata) and a permanent web address, so it can always be found and cited, and the repository is usually open to anyone on the internet.
Benefits to the college. It brings together work that is now scattered and in danger of loss, keeps it safely, shows the college's research strength to the world, supports accreditation and rankings, and gives the Principal a record of what the college produces.
Benefits to authors and to the nation. Authors' work is read and cited more widely, a permanent copy is kept safe, and students can see good examples of past work. Bhutan-specific research on its culture, environment and development, which is often not found in international journals, becomes available to policy-makers, researchers and the public, and is preserved for future generations."""),
 ("Describe the steps for setting up and running the repository, including software, policy, metadata and workflow.", 20,
  [("Planning and policy: team, scope (what is accepted, who may deposit), submission, access levels, rights and licences, withdrawal and takedown", 5),
   ("Software and infrastructure: open-source (DSpace/ EPrints), server and backup, domain/ permanent identifiers, OAI-PMH, registered in directories", 5),
   ("Metadata: Dublin Core fields, controlled vocabulary, consistency, file formats (PDF/A)", 4),
   ("Workflow: submission, checking (copyright and plagiarism), approval, publication, embargo; training and advocacy; mandate for theses", 4),
   ("Realistic phasing and responsibilities", 2)],
  """Planning and policy. The Principal appoints a small team (a librarian, an IT officer and a teacher representative). A written policy states what is collected (theses, papers, reports, cultural documents), who may deposit, which versions are accepted, how access is controlled (open, restricted or embargoed), the rights that authors give the college (a non-exclusive licence to store and display), how the college handles complaints and removal of an item, and how long items are kept.
Software and infrastructure. An open-source system such as DSpace, which was created by MIT and HP and is widely used for repositories, avoids licence cost. It needs a server in a safe place with regular backup (for example in another building), a stable web address, and a permanent identifier for each item. The repository should support OAI-PMH so that it can be harvested by search services and national and international directories of repositories.
Metadata. Each item is described with Dublin Core elements such as title, creator, subject, description, date, type, language, identifier and rights, with controlled author names and subject terms so that searches are reliable. Preferred formats are non-editable and preservation-friendly such as PDF/A.
Workflow. The author or a library staff member submits the item with the licence; the librarian checks metadata, file quality, copyright status and a plagiarism check, then approves and publishes it, applying an embargo if the item should not be released at once. The college makes deposit of final theses compulsory, with training and advocacy for teachers. The work is introduced in phases: first theses and reports of the last few years, then research papers and cultural materials."""),
 ("Discuss the copyright, quality and long-term preservation problems the college must manage, and how it will measure whether the repository is succeeding.", 20,
  [("Copyright and permissions: author keeps copyright, licence to the college, publisher policies (green open access, version allowed, embargo), third-party material, Creative Commons licences; Copyright Act of Bhutan", 6),
   ("Quality and ethics: plagiarism check, review of items, personal data and sensitive/ sacred cultural content, access restrictions", 4),
   ("Preservation: backup and multiple copies, format migration, checksums, persistent identifiers, staff continuity, funding", 5),
   ("Evaluation: number of items, downloads, citations, visibility in search engines, user feedback, deposit rate", 3),
   ("Structure and links to case", 2)],
  """Copyright. Authors usually keep copyright in their own work, and give the college permission to store and display it. For papers that have been published in journals, the college must check the journal's policy: many publishers allow a version to be placed in a repository (green open access), sometimes after an embargo. Material that includes other people's pictures or text must be cleared or left out. Creative Commons licences let authors say how others may reuse their work. All of this should follow the Copyright Act of Bhutan 2001 and the college's own policy, with advice from a legal officer.
Quality and ethics. Items are checked for plagiarism and completeness before publication. Some material, such as sacred religious texts, information given by informants who asked for privacy, and personal data, must be held back or restricted with the advice of the owners or community.
Preservation. A repository is only useful if it lasts. The data must be copied regularly to a second location, the checksum of files is checked from time to time, files in obsolete formats are migrated to new ones, permanent identifiers keep links from breaking, and the repository must have an assured budget and trained staff so that it does not collapse when one person leaves.
Evaluation. The college counts the number of items deposited and the share of theses deposited, the downloads and the countries from which they come, citations to repository items, the ranking in web search, and feedback from authors and users. Success is shown when authors deposit their work voluntarily and the number of downloads rises each year."""),
])

C4 = """CASE STUDY 4: From Registers and Spreadsheets to Koha
The library of a college of 1500 students holds about 30,000 books. Records are in accession registers and in several Excel files made by different staff over ten years. The same author appears in many forms (for example the same name spelt in three ways), many records have no class number or subject, and some books have no record at all. The college has decided to adopt the open-source library system Koha, with barcodes, and an online catalogue. The library has three staff and only two months of lean time before the next semester."""
Q += case_new(GROUP_TAG, 4, T, C4, items=[
 ("Explain why the college needs a standard format such as MARC 21 and cataloguing rules such as RDA when moving to Koha, and the problems expected when old records are converted.", 10,
  [("MARC 21: standard structure so data can be imported, exported, shared and searched; fields (020, 100, 245, 260/264, 300, 650, 082/ 090) explained", 3),
   ("Cataloguing rules (RDA/ AACR2) and authority control: consistent headings; one form of each name/ subject; user finding", 3),
   ("Expected problems: inconsistent spellings, missing fields, duplicates, incorrect data, books without records, character sets (Dzongkha), mapping Excel columns to MARC", 3),
   ("Clear organisation", 1)],
  """Koha stores each catalogue record in MARC 21, the international standard for bibliographic records, with numbered fields such as 020 (ISBN), 100 (main author), 245 (title), 264 or 260 (publication), 300 (physical description), 650 (subject) and 082 (Dewey number). Using the standard means that records can be imported from other libraries, shared with a consortium, exported later to another system, and searched by author, title or subject in the OPAC.
Cataloguing rules such as RDA, and authority control, make sure that the same author, title and subject are always written in the same form. Otherwise one person's books would appear under three headings and users would find only part of them.
Problems in the old data are expected: different spellings of the same name; records without class number, subject or ISBN; duplicates; typing errors; items without records; difficulty in mapping free-form Excel columns to MARC fields; and the need to display Dzongkha text correctly (Unicode). These must be cleaned before or during migration, or the new system will repeat the old confusion."""),
 ("Prepare a plan for the retrospective conversion and migration with the three staff and two months available.", 20,
  [("Data audit and priority: count records, clean and standardise Excel files, decide fields; start with most-used collection; shelf-reading and stock verification", 5),
   ("Tools and method: Koha import tools, MARC mapping, copy cataloguing from other catalogues (Z39.50), temporary short records, barcode generation and labelling", 5),
   ("Authority and quality control: standard name forms, duplicate check, sample checking, testing in a trial database", 4),
   ("Schedule and staffing: weekly targets, division of tasks, student helpers, training in Koha, backup, running manual issue until completion", 4),
   ("Risks and realistic assumptions", 2)],
  """Stage 1: audit and preparation (weeks 1-2). Count how many records exist and where, standardise the Excel files into one master sheet with fixed columns (accession number, author, title, edition, place, publisher, year, pages, ISBN, class number, subject), and decide which fields are essential. Check the shelves against the lists (shelf reading) to find books without records. Priority is given to the most used books and the current course collection.
Stage 2: data conversion (weeks 2-6). Map the columns of the master sheet to MARC 21 fields and import them into a test Koha database with its data import tool; check a sample and correct the mapping. For books with ISBN, better records can be copied from other libraries through Z39.50 searches, saving time. Books without records get short temporary records now and are completed later. Barcodes are generated, printed and stuck on the books as each shelf is finished.
Stage 3: quality control. A single standard form of each author name is fixed, with the authority file created in Koha and the duplicates found by sorting and merged. A second staff member checks a sample of each batch. Only when the error rate is low is the data moved to the live database.
Stage 4: staff and schedule. The three staff share the work: one for data cleaning and import, one for barcoding and labelling, one for copy cataloguing and training; trained students help with shelf reading and labelling for a small honorarium. Staff attend training on Koha modules. Weekly targets, such as 2000 records per week, are set and followed. The library continues manual issue until the new system is tested, and a backup of the data is taken each day to guard against loss.
Risks. The two months may not be enough to convert everything, so the plan puts the most-used books first, accepts temporary records and goes live in phases."""),
 ("Describe the policies, training and support needed when the system goes live: circulation rules, patron records, security of data, reports and the online catalogue for users.", 20,
  [("Circulation policy: categories of patrons, loan periods, number of items, fines/ renewals, reserves, lost items", 5),
   ("Patron data: import student/ staff records, barcodes/ ID cards, privacy and access rights of staff roles", 4),
   ("Security and backup: user accounts and passwords, daily/ weekly backups, server maintenance, updates, power failure", 4),
   ("OPAC and user training: promote OPAC, orientation, search tips, feedback; reports/ statistics for management", 5),
   ("Clear organisation and link to case", 2)],
  """Circulation policy. Define patron categories (undergraduate, postgraduate, teaching staff, non-teaching staff), the number of items each may borrow, the loan period, renewals, reservations, fines or other penalties, and the procedure for lost or damaged books, and set these up in Koha. The rules are put on the notice board and the website.
Patron records. Student and staff lists from the registrar's office are imported, each member gets a barcode on the college ID card, and staff in the library are given different permissions (for example only the librarian can waive fines or delete records). The library should keep personal data confidential and use it only for library purposes.
Security and backup. Each staff member has a personal login and a strong password; the server runs on a UPS to prevent damage during power failure; the system is backed up daily and a copy kept in another building; software updates are done by a trained person. 
OPAC and training. The online catalogue is shown to users in orientation sessions, with tips for searching by author, title, subject and keywords, for placing a hold and for checking one's own account. A link is put on the college website, a feedback form collects suggestions, and a notice informs users that all records are in the new system. Reports from Koha, such as the books issued by class, most borrowed titles and overdue lists, give the librarian figures for the management and for planning purchases."""),
])

C5 = """CASE STUDY 5: Research Skills and Plagiarism in a College
Teachers of a Bhutanese college report that many final-year students copy and paste text from websites and from earlier students' dissertations, cite sources wrongly or not at all, and use only the first few results of a general search engine. A recent dissertation was found to contain pages copied from an online article. The Dean asks the library to design an information literacy programme for final-year students and to explain how academic honesty can be improved."""
Q += case_new(GROUP_TAG, 5, T, C5, items=[
 ("Design a short information literacy programme for final-year students: its aims, content and methods of teaching.", 10,
  [("Aims: recognise need, search effectively, evaluate, use ethically, cite", 2),
   ("Content: topic analysis and keywords, Boolean search, databases and catalogue, evaluating sources (authority, accuracy, currency, purpose), note-taking and paraphrasing, citing and referencing, plagiarism", 4),
   ("Methods: workshops, hands-on lab practice, assignments linked to dissertation, online tutorials, one-to-one consultation, co-teaching with supervisors", 3),
   ("Clear organisation", 1)],
  """Aims. By the end students should be able to define their research topic, search effectively in the catalogue, databases and the web, evaluate what they find, use it honestly and cite it correctly.
Content. Session 1: analysing the topic, choosing keywords and synonyms, using Boolean operators and truncation. Session 2: finding sources in the library catalogue, journal databases, Google Scholar and open repositories. Session 3: evaluating a source for authority, accuracy, currency, purpose and bias, with examples of unreliable websites. Session 4: note-taking, paraphrasing and summarising in one's own words, quoting correctly and keeping a record of each source. Session 5: citing and referencing in the style required by the college and avoiding plagiarism.
Methods. Short workshops of one to two hours in the computer lab with hands-on tasks on the student's own dissertation topic, an online tutorial and a guide on the library website, individual consultation with the librarian, and joint planning with dissertation supervisors who give assignments requiring a search log and a reference list."""),
 ("Explain plagiarism and how a library and the college can help students avoid it, including the use of referencing styles, plagiarism-checking software and reference-management tools.", 20,
  [("Definition and forms of plagiarism: copying without acknowledgement, paraphrasing too close, self-plagiarism, copying from peers, buying work; why it matters (honesty, learning, legal)", 5),
   ("Referencing: purpose of citations, in-text and reference list, a standard style (APA/ Harvard/ MLA) with a correct example format", 5),
   ("Tools: plagiarism-checking software with limits (similarity not proof), reference managers (Zotero, Mendeley)", 4),
   ("Institutional measures: academic honesty policy, orientation, penalties, supervision, assignments designed to prevent copying", 4),
   ("Organised answer with link to the case", 2)],
  """Plagiarism means presenting another person's words, ideas or work as one's own without acknowledgement. It includes copying and pasting text from a website, paraphrasing so closely that the original structure remains, copying from fellow students or an earlier dissertation, reusing one's own earlier work without saying so, and submitting work written by someone else. It is dishonest, defeats the purpose of learning, harms the college's reputation, and may break copyright law.
Citation and referencing. Every idea or quotation taken from a source is acknowledged in the text and listed in a reference list at the end, so that the reader can find the source. The college should adopt one style, for example APA, in which a book is cited in the list as: Author, A. A. (Year). Title of the book. Publisher. and in the text as (Author, Year). Students are taught the style with examples for books, journal articles, websites and Dzongkha sources.
Tools. Plagiarism-checking software compares a document with a large database and gives a similarity report; it does not by itself prove plagiarism, because quotations and references also match, so the teacher must read the report. Reference-management tools such as Zotero or Mendeley store citations, insert them into a document and produce the reference list in the required style, saving time and reducing errors.
Institutional measures. The college should have a written academic honesty policy with clear penalties, explain it at orientation, require a draft and progress meetings with the supervisor so that the work develops step by step, and design assignments that ask for the student's own analysis rather than general summaries. Showing students that checking is done also discourages copying."""),
 ("Show how a student should plan a search for the topic 'Effects of mobile phone use on the study habits of Class XI students', and how the success of the information literacy programme can be assessed.", 20,
  [("Analyse topic into concepts, keywords and synonyms; Boolean strategy example: (mobile phone OR smartphone) AND (study habits OR academic performance) AND (students OR adolescents)", 6),
   ("Choose sources: catalogue, databases, Google Scholar, repositories, government/ organisation reports, evaluation of results; refine, record; follow citations", 5),
   ("Assessment methods: pre/ post-test, review of dissertation references and use of sources, similarity reports, student feedback, supervisor feedback", 5),
   ("Using results to improve the programme", 2),
   ("Structure and clarity", 2)],
  """Topic analysis. The main concepts are mobile phone use, study habits (or academic performance) and the group of students (Class XI, adolescents). For each concept synonyms are listed: mobile phone, smartphone, cell phone; study habits, learning, academic achievement; students, adolescents, secondary school. A search is built with OR between synonyms and AND between concepts, for example (mobile phone OR smartphone) AND (study habits OR academic performance) AND (students OR adolescents), using truncation such as adolescen* where the database allows it.
Sources. The student searches the library catalogue for books, then journal databases and Google Scholar for articles, institutional repositories and the websites of the Ministry of Education and national bodies for local reports. Results are checked for authority, currency and relevance; if too many or too few results appear, the terms are broadened with OR or narrowed with additional words or limits such as year. The reference lists of good papers lead to more sources. Each search and source is recorded in a search log.
Assessment of the programme. The library can give a short test or exercise before and after the sessions, review the quality of the references and the variety of sources in the finished dissertations compared with the earlier year, check the similarity reports, and collect feedback from students and supervisors. 
Using the results. If students still cite poorly or use few databases, the sessions on these topics are extended or the programme starts earlier in the programme. The findings are reported to the Dean and the programme is repeated each year with improvements."""),
])

C6 = """CASE STUDY 6: Saving the Old Books and Manuscripts of a Dzong Library
A dzong library in western Bhutan keeps several hundred old printed volumes and hand-written manuscripts on traditional paper, together with some old photographs and a collection of audio recordings of teachings on cassette tapes. The room is damp during the monsoon, there are signs of mould and insects in some volumes, the manuscripts are stored in cloth wraps on open wooden shelves, and visitors and students handle them often. A cultural heritage agency has offered small funds to protect the collection and to make digital copies. Some of the texts are sacred and certain texts may be read only by permitted people."""
Q += case_new(GROUP_TAG, 6, T, C6, items=[
 ("Identify the main threats to the collection described in the case and explain how each can be reduced.", 10,
  [("Environmental: damp/ high humidity, temperature changes, light, dust - with control measures (ventilation, dehumidifier, shelves off floor and away from walls, UV-filtered light, cleaning)", 3),
   ("Biological: mould and insects - inspection, isolation of infected items, cleaning, pest control with safe methods, no food", 3),
   ("Physical/ human: handling, open shelves, fire and water risk - supervised reading, handling rules, boxes, fire extinguishers, wiring check; media decay of cassettes and photographs", 3),
   ("Organised answer", 1)],
  """Environmental threats. High humidity in the monsoon encourages mould and weakens paper, and big changes in temperature and humidity make paper expand and crack. Reduce the damp by improving ventilation, using dehumidifiers or silica gel in cupboards, keeping shelves off the floor and away from outside walls, and checking for roof leaks. Light, especially sunlight, fades and weakens paper and ink, so windows are screened and items are not left exposed. Dust is removed by regular gentle cleaning with a soft brush.
Biological threats. Mould and insects such as silverfish and termites damage paper. Affected items are separated from the rest, gently cleaned and monitored; the room is inspected regularly; food and drink are not allowed; and the pest control used must be safe for the old paper and for people.
Physical and human threats. Frequent handling wears out the volumes, so readers use copies where possible and handle originals only under supervision with clean dry hands. Manuscripts are better stored in acid-free boxes or folders, with proper support, than in open stacks. Fire and water are major risks, so electrical wiring is checked, extinguishers are provided and nothing is stored on the floor. Cassette tapes and old photographs also deteriorate and need cool, dry storage and copying."""),
 ("Prepare a conservation and care plan: surveying and listing the collection, storage and environment, handling rules, and the extent to which repair should be attempted by staff.", 20,
  [("Survey and inventory: list each item with condition, priority for treatment, record before treatment, photograph", 5),
   ("Storage and environment: stable temperature and humidity monitoring (thermo-hygrometer), good ventilation, shelves/ cabinets, boxes, wrappers, light control, separation of formats", 5),
   ("Handling and access: written rules, clean hands, supports, no food, reading room supervision, limited access to fragile items, training of staff and monks", 4),
   ("Repair: staff do only minor safe work (cleaning, simple enclosures); expert conservator for repair, with reversible materials; no tape or glue", 4),
   ("Realistic phased plan within small funds", 2)],
  """Survey and inventory. First, every item is listed with its title, form, condition (good, fair, poor), the kind of damage and a priority for treatment, and photographed before any work. This record helps plan the work, keep track of items and guard against loss. The most valuable and most damaged items are treated first.
Storage and environment. A thermo-hygrometer is placed in the room to record temperature and humidity and the readings are logged, so that action can be taken when humidity rises. The manuscripts are placed flat in acid-free boxes or folders with their traditional wrappers, on closed shelves or cabinets with ventilation and off the floor. Light is limited and different materials (paper, photographs, tapes) are stored separately.
Handling and access. Written rules are posted: clean dry hands, no food or drink, no pressing or folding, careful support for the item, and the use of reading stands. Fragile items are used only by permission and under supervision in a reading room. Staff and monks are trained in these practices.
Repair. Staff should do only safe work such as dusting, making simple enclosures and moving items from damp places. Mending torn paper, treating mould or deacidification should be carried out by a trained conservator using reversible, suitable materials; household tape and glue must never be used because they cause permanent damage.
Plan. Because funds are small, the plan is carried out in steps: environmental control and inventory in the first months, then storage materials and training, and expert repair for the highest-priority items."""),
 ("Describe how the collection can be digitised and the digital copies preserved, and how access and the sacred nature of some texts, copyright and community permission should be handled.", 20,
  [("Digitisation plan: selection and priorities, equipment (overhead/ flatbed scanner or camera), image quality (e.g. high-resolution TIFF master, derivatives), handling during scanning, file naming, metadata", 6),
   ("Preservation of digital copies: master files, backups in several places, checksums, migration, trained staff, storage plan", 5),
   ("Access and ethics: restricted access to sacred or restricted texts, permission from the monastic community/ owners, copyright (Copyright Act of Bhutan), terms of use, safe online display or in-house access only", 5),
   ("Sustainability: funding, partnership with National Library and Archives, training, copies for national backup", 2),
   ("Structure and clarity", 2)],
  """Digitisation. Items are selected by priority: the most at risk, the most important or most used. Careful non-destructive scanning with a camera on a copy stand or an overhead scanner is used for old manuscripts, never a press scanner that stresses the binding. Each page is imaged at high resolution into a master file in a stable format such as uncompressed TIFF, and smaller copies (JPEG or PDF) are made for viewing. Files are named by a standard pattern, such as the collection code, item number and page, and described with metadata (title, author, date, language, subject, condition, rights and a note on the copy). Cassette tapes are transferred to standard audio files.
Preservation of digital copies. The master files are stored in at least three copies, on different types of media and in different places (for example the dzong, a district office and the National Library and Archives). Checksums are checked every year, files are migrated to new formats when needed, and a trained person is responsible. Storage and software should be documented so the work can continue after staff change.
Access and ethics. The monastic community and the owners decide which texts can be shown; sacred or restricted texts are kept offline or available only to permitted persons, while other items may be available online or in the reading room. The Copyright Act of Bhutan 2001 and the wishes of authors, owners and communities are respected, and terms of use are shown on the website. The original is then handled less, which also protects it.
Sustainability. A continuing budget, a partnership with the National Library and Archives for training and for a national backup copy, and a staff member responsible for the project are needed so that the work does not end when the first grant is finished."""),
])

_CASE_SRC = {"NC3": [S_CR], "NC4": [S_KOHA], "NC6": [S_CR, S_LD]}
for _x in Q:
    for _k, _v in _CASE_SRC.items():
        if _x["key"].startswith(_k):
            _x["issues"] = list(_v)
