"""ME Technical Paper III (Subject Specialisation Paper), Computer Science & Engineering, BCSE 2010 - real paper (PDF from the
RCSC site, sent by the founder; exam held 24 November 2010). The PDF has a text layer; the cover says 10 pages and all 10 are
present. Figures and formulas were checked on the page images.
Printed layout: 30 MCQ x 1, 4 short answers x 5, Case Study 1 or 2 x 50 = STANDARD, the same as the 2012 paper (the newest
paper of this specialisation), so it is ADDED to the pattern (ADDS_TO_PAPER = True, PATTERN = STANDARD).
Repeats: none. MCQ 17 (OSI layer for file formats) has the same stem form as 2011 MCQ 17 (OSI layer for SSH) and MCQ 22
(widget) is close in form to 2011 MCQ 22 (macro), but they ask other things - kept. MCQ 20 (EIGRP uses distance-vector and
link-state features) differs from the live RIP/ OSPF routing MCQs - kept.
Replaced by new MCQs (marked new):
- 2 (database: which is 'directly related to the attributes of the data' - field type or field length): vague, no single key.
- 7 (complement of 'AB + BC + AB'): the expression as printed has no complement among the options (any bars over letters
  were lost in the paper) - no right option.
- 9 (C++ enum 'associated with' encoding/ converting/ ordering/ hex): an enum declares named integer constants; none of the
  options says this - no right option.
- 10 ('key technique used for network convergence'): convergence algorithms and routing protocols can both be defended.
- 12 (technology deployed in designing PC processors - Hyper-Threading or VLSI): both are right.
- 13 (30 MHz is HF or VHF): 30 MHz is the boundary between HF (3-30 MHz) and VHF (30-300 MHz); by the ITU band rule the
  upper limit belongs to the lower band - ambiguous.
- 18 (emerging technology that 'pushes content to the user'): mobile, pervasive and ubiquitous computing can all be argued.
- 19 ('memory address of a variable is referenced by' call by reference or call by address): two right options.
- 21 (media needing repeaters at the shortest distance): shielded and unshielded twisted pair Ethernet both have a 100 m
  segment limit - two right options.
- 23 (drive with on-board controller - IDE, SCSI, both, neither): SCSI drives also carry their own controller electronics,
  so 'IDE' and 'both' can be defended.
- 26 (techniques that 'may be included in a data mining model'): decision trees, genetic algorithms and neural networks are
  all right.
- 27 (wireless last-mile technology for remote areas - WiMax or 3G): both can be argued, and the 2010 answer is out of date
  (4G LTE now does this job).
- 28 ('Device Driver Programming' associated with embedded design, shell, assembly or registry): no single defensible key.
- 29 (Java programs that connect applications to databases - 'servlets'): the Java technology for database access is JDBC;
  servlets are server-side web components - no right option.
Kept after checking: MCQ 6 (a Trojan does not replicate and a worm's purpose is to replicate, not to open a backdoor - both
technicians wrong, d); MCQ 11 (CASE tools are the software-engineering development tools; option a is misnamed 'Interactive
Development Environment'); MCQ 14 (algorithms are finite and independent of platform/ hardware; d is the only acceptable
statement); MCQ 15 (tunnelling is the named method for carrying IPv4 over IPv6); MCQ 16 (compute() is declared only inside
main(), so run() cannot call it - the code does not compile, b); MCQ 22 ('widget' is the general term for a small
self-contained program embedded in a web page; 'gadget' is a vendor name for the same idea); MCQ 25 (the bootstrap program is
stored in ROM/ firmware, not in the OS - c).
Fixed from the PDF: MCQ 3 options use ' for complement (the paper used `); MCQ 16 code laid out on separate lines. Short answer 3 was printed with the number '1.' (it is question 33).
Short answers: printed as 1 + 4, 2 + 3, 1 + 3 + 1 and 1 + 4 marks - kept; parts given a) b) c) and lead-in lines; the four
terms of short answer 4 are written (i)-(iv).
Re-layout: both cases printed only required parts a) and b) with no marks: each case is loaded as two 25-mark questions
(Case 2 a) keeps its five points (i)-(v) inside one question). 'complimentary' read as complementary.
Figures: MCQ 3 NAND-gate circuit cropped from page 3 - /papers/me/tech3-cse-2010-nand.png (X and Z each go to a NAND with
its inputs joined (an inverter); Y and NOT Z feed a NAND; NOT X and that output feed the output NAND; labels read clearly).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Computer Science & Engineering): BCSE 2010, batch 1"
GROUP_TAG = "cse2010"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "computer-science-engineering"
MIN_WORDS = 0
ADDS_TO_PAPER = True  # 2012 set this specialisation's pattern (STANDARD); this paper only adds questions
SOURCE = {"title": "BCSE 2010 Main Examination, Technical Paper III, Computer Science & Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Computer Science & Engineering"

MCQ = r"""[
{"n": 1, "stem": "Which of the following mode is based on the direction of data transmission?", "opts": ["Full-Duplex Transmission", "Synchronous Transmission", "Serial Transmission", "Parallel Transmission"]},
{"n": 2, "stem": "With regard to database programming, which of the following is directly related to the attributes of the data?", "opts": ["name of the Table", "number of Fields", "Field length", "Field type"]},
{"n": 3, "stem": "The following digital circuit using NAND gates represents which output?", "opts": ["X` + Y + Z`", "X + Y`Z", "X`Y + Z`", "X + YZ`"]},
{"n": 4, "stem": "The following type of image is defined as a grid whose cells are filled with colour.", "opts": ["bitmap", "vector", "printed", "interactive"]},
{"n": 5, "stem": "Cookies that are stored on your computer's hard disk until they expire or you delete them are known as:", "opts": ["session cookies", "persistent cookies", "first-party cookies", "third-party cookies"]},
{"n": 6, "stem": "Technician A says that a Trojan Horse is a malicious program that can replicate itself, while Technician B says that a Worm is a program whose purpose is to create a backdoor to the infected system.", "opts": ["Technician A is correct", "Technician B is correct", "Both Technician A and Technician B are correct", "Both Technician A and Technician B are incorrect"]},
{"n": 7, "stem": "What is the compliment of the following Boolean expression? AB + BC + AB", "opts": ["A' · (B' + C') · (A' + B')", "(A' + B) · (B' + C') · C'", "(A'+B') · (B + C') · B'", "(A' + B) · (B' + C') · (C' + B')"]},
{"n": 8, "stem": "Which of the following is NOT an example of a popular anti-virus program:", "opts": ["McAfee", "Moodle", "PC-cilin", "Avast"]},
{"n": 9, "stem": "In C++ Programming Language enum data type is associated with which of the following:", "opts": ["encoding the data into binary code", "converting numbers into text", "putting data into order", "enumerating data into hex code"]},
{"n": 10, "stem": "Which of the following is the key technique used for network convergence:", "opts": ["convergence algorithms", "routing protocols", "shortest path first method", "address resolution protocol"]},
{"n": 11, "stem": "Which of the following development tools are used in Software Engineering:", "opts": ["Interactive Development Environment (IDE) Tools", "Decision Support System (DSS) Tools", "CAD Tools", "CASE Tools"]},
{"n": 12, "stem": "Which of the following technology is deployed while designing processors for PCs:", "opts": ["Hyper Threading", "Tunneling", "Micro Kernel", "VLSI"]},
{"n": 13, "stem": "In the radio frequency spectrum, frequencies which are in the order of 30 MHz are categorized under:", "opts": ["SHF - Super High Frequencies", "UHF - Ultra High Frequencies", "VHF - Very High Frequencies", "VLF - Very Low Frequencies"]},
{"n": 14, "stem": "Which of the following is true regarding computer algorithms?", "opts": ["an infinite sequence of steps in determining a solution to a problem", "is determined by the software platform", "is determined by the hardware specifications", "is subject to tracing and coding the solution"]},
{"n": 15, "stem": "With reference to IP routing, which of the following methods is used to route IPv4 packets in an IPv6 network?", "opts": ["encapsulation", "tunneling", "phishing", "masking"]},
{"n": 16, "stem": "Which statement would be correct with regard to the following program?", "opts": ["The function compute( ) can be invoked globally", "The function run( ) cannot invoke the function compute( )", "The function run( ) can invoke the function compute( )", "There are no errors and the code will run properly"]},
{"n": 17, "stem": "Which OSI layer, in networking is concerned mainly with the file formats:", "opts": ["data link layer", "transport layer", "presentation layer", "applications layer"]},
{"n": 18, "stem": "Which of the following emerging technologies deals with pushing content to the user?", "opts": ["mobile computing", "pervasive computing", "wearable computing", "ubiquitous computing"]},
{"n": 19, "stem": "While using functional programming, the memory address of a variable is referenced by which of the following?", "opts": ["call by reference", "call by address", "call by value", "call by type"]},
{"n": 20, "stem": "Which of the following routing protocols use both vector-distance and link-state algorithms?", "opts": ["Routing Information Protocol (RIP)", "Enhanced Interior Gateway Routing Protocol (EIGRP)", "Open Shortest Path First (OSPF)", "Border Gateway Protocol (BGP)"]},
{"n": 21, "stem": "The following media requires signal repeaters at the shortest distance:", "opts": ["multi-mode optical fiber", "shielded twisted pair", "unshielded twisted pair", "microwave transmission"]},
{"n": 22, "stem": "A small self-contained program used within a web application is called:", "opts": ["widget", "wiki", "midget", "gadget"]},
{"n": 23, "stem": "A Disk drive where read/write control information is imbedded on the drive and thus not requiring a separate Disk Controller is known as:", "opts": ["IDE Drive", "Scuzzy Drive", "Both a. and b.", "neither a. nor b."]},
{"n": 24, "stem": "Data in the working memory of PCs are usually stored in which of the following physical forms:", "opts": ["LEDs", "pits and lands", "polarized magnetic particles", "charged capacitors"]},
{"n": 25, "stem": "Which of the following statement is incorrect with regard to operating systems:", "opts": ["it is a system software", "it is a platform for applications", "it stores the bootstrap program", "it manages all the resources on the computer"]},
{"n": 26, "stem": "Which of the following techniques maybe included in a Data Mining model:", "opts": ["decision trees", "genetic algorithms", "neural networks", "meshed architecture"]},
{"n": 27, "stem": "Which of the following wireless technology is generally used for last-mile connectivity in peri-urban and remote areas of difficult terrain?", "opts": ["Wi-Fi", "WiMax", "WAP", "3G"]},
{"n": 28, "stem": "The term: 'Device Driver Programming', is associated with which of the following:", "opts": ["Embedded System Design", "Shell Programming", "Assembly Language Programming", "Registry Design"]},
{"n": 29, "stem": "Interface programs written using Java to connect applications to resources such as databases are known as:", "opts": ["ActiveX controls", "Macros", "Applets", "Servlets"]},
{"n": 30, "stem": "Secure Hash Algorithms (SHA) maybe employed by which of the following security features:", "opts": ["WEP (Wireless Equivalent Privacy)", "Digital Signature", "Firewall", "Anti-Virus"]}
]"""

KEY = {
    1: ("a", "Simplex, half-duplex and full-duplex are modes defined by the direction of data flow; synchronous/ serial/ parallel describe timing or wiring."),
    3: ("d", "X and Z pass through NANDs with joined inputs (inverters): X' and Z'. NAND(Y, Z') = (YZ')'. Output = NAND(X', (YZ')') = X + YZ'."),
    4: ("a", "A bitmap (raster) image is a grid of pixels, each filled with a colour; vector images are made of shapes defined by maths."),
    5: ("b", "Persistent cookies stay on the disk until their expiry date or until deleted; session cookies are removed when the browser closes."),
    6: ("d", "A Trojan does not replicate (it hides inside a useful-looking program, often opening a backdoor); a worm's purpose is to replicate itself across networks."),
    8: ("b", "Moodle is a learning management system; McAfee, PC-cillin (Trend Micro) and Avast are anti-virus programs."),
    11: ("d", "CASE (computer-aided software engineering) tools support analysis, design, coding and testing in software engineering."),
    14: ("d", "An algorithm is a finite, platform-independent sequence of steps that can be traced (desk-checked) and then coded."),
    15: ("b", "Tunnelling carries IPv4 packets inside IPv6 packets (and vice versa) across a network of the other version."),
    16: ("b", "compute() is declared only inside main(), so the declaration is not visible in run(); run() cannot call it (compile error: compute not declared in this scope)."),
    17: ("c", "The presentation layer (layer 6) handles data formats, translation, encryption and compression."),
    20: ("b", "EIGRP is an advanced distance-vector (hybrid) protocol that also uses link-state-like features (DUAL, neighbour tables, triggered updates)."),
    22: ("a", "A widget is a small self-contained application embedded in a web page or web application (e.g. a weather or clock box)."),
    24: ("d", "Main memory (DRAM) stores each bit as charge on a tiny capacitor, refreshed regularly."),
    25: ("c", "The bootstrap (boot loader) program is stored in ROM/ firmware (BIOS/ UEFI) and loads the OS; the OS does not store it."),
    30: ("b", "Digital signatures hash the message with a secure hash such as SHA and sign the hash with the private key."),
}
FIX = {
    3: {"opts": ["X' + Y + Z'", "X + Y'Z", "X'Y + Z'", "X + YZ'"], "image": "/papers/me/tech3-cse-2010-nand.png"},
    16: {"stem": "Which statement would be correct with regard to the following program?\nint main( )\n{\n    float compute(float, float);\n    ...\n}\nvoid run(void)\n{\n    float a, b, r;\n    cin >> a >> b;\n    r = compute(a, b);\n}"},
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "In a relational database table, each column (field) represents", ["a record", "an attribute of the entity", "a relationship between tables", "an index"], "b",
            "Rows (tuples/ records) are entity instances; columns (fields) are attributes, each with a data type and length."),
    new_mcq(2, T, "By De Morgan's theorem, the complement of the Boolean expression AB + C is", ["A'B' + C'", "(A' + B')C'", "(A + B)C", "A'B'C'"], "b",
            "(AB + C)' = (AB)'C' = (A' + B')C'."),
    new_mcq(3, T, "In C++, an enum (enumeration) type is used to", ["store floating-point numbers", "define a set of named integer constants", "convert numbers into text", "allocate memory dynamically"], "b",
            "enum Colour {RED, GREEN, BLUE}; gives the names RED = 0, GREEN = 1, BLUE = 2 - named integral constants that make code readable."),
    new_mcq(4, T, "A routed network is said to have converged when", ["all routers have the same, consistent view of the network topology and routes", "all links run at the same speed", "the routing tables are empty", "every packet takes the longest path"], "a",
            "Convergence is reached when routing protocols have exchanged updates and every router agrees on the best routes; fast convergence reduces outages."),
    new_mcq(5, T, "Intel's Hyper-Threading technology allows", ["one physical core to run two threads at the same time", "two processors to share one cache only", "the clock speed to double", "the CPU to run without an operating system"], "a",
            "Hyper-Threading (simultaneous multithreading) makes each physical core appear as two logical processors that share its execution units."),
    new_mcq(6, T, "FM radio broadcasts at about 88-108 MHz fall in which band of the radio spectrum?", ["HF", "VHF", "UHF", "SHF"], "b",
            "VHF covers 30-300 MHz; HF is 3-30 MHz, UHF 300 MHz-3 GHz and SHF 3-30 GHz."),
    new_mcq(7, T, "In 'push' technology on the internet,", ["the user must request every update", "the server sends new content to the client without a request each time", "content is printed automatically", "only email can be used"], "b",
            "Push: the server initiates delivery (push notifications, push email); pull: the client requests content (web browsing, RSS polling)."),
    new_mcq(8, T, "When a function is called by value in C, the called function receives", ["the address of the argument", "a copy of the value of the argument", "a reference to a global variable", "nothing"], "b",
            "Call by value copies the argument; changes inside the function do not affect the caller. Passing a pointer (address) lets the function change the original."),
    new_mcq(9, T, "The maximum segment length of 100BASE-TX Ethernet over Category 5 unshielded twisted-pair cable is", ["10 m", "100 m", "500 m", "2 km"], "b",
            "Twisted-pair Ethernet (10/100/1000BASE-T) allows 100 m per segment; longer runs need a switch/ repeater or fibre."),
    new_mcq(10, T, "Which interface replaced parallel ATA (PATA/ IDE) for connecting hard disks in desktop PCs?", ["SCSI", "SATA", "USB 1.1", "PS/2"], "b",
            "Serial ATA (SATA) replaced the parallel IDE/ ATA interface from the mid-2000s."),
    new_mcq(11, T, "Which of the following is a clustering (unsupervised) data mining technique?", ["k-means", "decision tree", "linear regression", "naive Bayes classifier"], "a",
            "k-means groups data into k clusters without labels; decision trees, regression and naive Bayes are supervised methods."),
    new_mcq(12, T, "WiMAX broadband wireless access is defined by which IEEE standard?", ["802.3", "802.11", "802.15", "802.16"], "d",
            "IEEE 802.16 is WiMAX; 802.3 is Ethernet, 802.11 Wi-Fi and 802.15 wireless PAN (e.g. Bluetooth)."),
    new_mcq(13, T, "A device driver is", ["a program that lets the operating system communicate with a hardware device", "a user who installs hardware", "a compiler for assembly language", "a database of registry keys"], "a",
            "A device driver translates OS requests into commands for a particular device (printer, network card, disk) and handles its interrupts."),
    new_mcq(14, T, "Java programs connect to relational databases through the standard API called", ["JDBC", "JVM", "JSP", "AWT"], "a",
            "JDBC (Java Database Connectivity) provides drivers, connections, statements and result sets for SQL databases."),
]
Q += [
    saq(1, T, """Answer the following on software quality metrics.
a) What do you understand by the term software quality metrics? (1 mark)
b) Name four (4) metrics normally used and briefly describe each one of them. (4 marks)""",
        [("a) Quantitative measures of attributes of software products, processes or projects used to assess and improve quality", 1),
         ("b) Any four, 1 mark each, named and described: defect density (defects per KLOC/ function point); mean time to failure/ reliability; cyclomatic complexity; code coverage (test coverage); customer problems/ satisfaction; maintainability index/ mean time to repair; lines of code/ function points (size); defect removal efficiency", 4)],
        """a) Software quality metrics are quantitative measures of the attributes of a software product, of the process that produces it, or of the project, used to judge, predict and improve its quality (for example how reliable, maintainable or defect-free it is).
b) Four common metrics: (1) Defect density - number of confirmed defects per thousand lines of code (KLOC) or per function point; lower is better. (2) Mean time to failure (MTTF)/ reliability - average operating time between failures of the running system. (3) Cyclomatic complexity (McCabe) - the number of independent paths through a module (edges - nodes + 2); high values mean code that is harder to test and maintain. (4) Test (code) coverage - percentage of statements, branches or paths exercised by the tests. Others: customer problems/ satisfaction metrics, defect removal efficiency, mean time to repair, maintainability index, function points."""),
    saq(2, T, """Answer the following on web services architecture.
a) What is n-tier technology with respect to web services architecture? (2 marks)
b) For a 3-tier architecture, briefly outline the functions and technologies that may be used in each tier. (3 marks)""",
        [("a) Application split into n logical/ physical layers (tiers), each with a separate responsibility, communicating through defined interfaces; gives scalability, maintainability, security, reuse", 2),
         ("b) Presentation tier (user interface: HTML/ CSS/ JavaScript, browser, mobile app); application/ business logic tier (web/ application server: Java EE, .NET, PHP, Python, web services SOAP/ REST); data tier (DBMS: Oracle, MySQL, SQL Server, file storage) - 1 mark each", 3)],
        """a) n-tier (multi-tier) architecture divides an application into separate layers (tiers), each with its own job, that may run on different machines and talk to each other through defined interfaces such as web service calls. Because the tiers are separate, each can be changed, scaled, secured and reused independently.
b) 3-tier architecture: (1) Presentation tier - the user interface that shows data and takes input; runs in the browser or a mobile/ desktop client using HTML, CSS, JavaScript, or a mobile app. (2) Application (business logic) tier - processes requests, applies business rules and calls services; runs on a web/ application server using Java EE/ Spring, ASP.NET, PHP, Python or Node.js, exposing SOAP or REST web services. (3) Data tier - stores and retrieves data; a DBMS such as Oracle, MySQL, PostgreSQL or SQL Server, accessed through SQL/ JDBC/ ODBC."""),
    saq(3, T, """Answer the following on graphical user interfaces.
a) What do you understand by the term GUI? (1 mark)
b) Name three (3) devices and describe how they may be employed for GUI. (3 marks)
c) State an example of a non-GUI interface. (1 mark)""",
        [("a) Graphical user interface: interaction through graphical elements - windows, icons, menus, pointer (WIMP) - instead of typed commands", 1),
         ("b) Three devices, 1 mark each: mouse/ touchpad (point, click, drag), touch screen (tap, swipe, gestures), keyboard (shortcuts, text entry), stylus/ pen, joystick, trackball, monitor/ display", 3),
         ("c) Command-line interface (e.g. MS-DOS, Unix/ Linux shell) or menu/ text-based or voice interface", 1)],
        """a) A GUI (graphical user interface) lets users interact with a computer through graphical elements - windows, icons, menus, buttons and a pointer (WIMP) - instead of typing commands.
b) (1) Mouse (or touchpad/ trackball): moves the pointer on screen to point, click, double-click and drag icons, menus and windows. (2) Touch screen: the user taps, swipes, pinches and drags directly on the displayed objects (phones, tablets, kiosks). (3) Keyboard: types text into fields and uses shortcut keys and arrow/ tab keys to move between controls. (A stylus/ pen, joystick or the display itself are also accepted.)
c) A command-line interface such as the MS-DOS prompt or a Unix/ Linux shell (bash), where the user types text commands."""),
    saq(4, T, """Answer the following on the relational database model.
a) What do you understand by the term decomposition? (1 mark)
b) Briefly describe each of the following: (i) functional dependency; (ii) 3NF (third normal form); (iii) 4NF (fourth normal form); (iv) BCNF (Boyce-Codd normal form). (4 marks)""",
        [("a) Decomposition: splitting a relation into two or more smaller relations to remove redundancy/ anomalies, ideally lossless-join and dependency-preserving", 1),
         ("b) (i) FD X -> Y: each value of X determines exactly one value of Y; (ii) 3NF: in 2NF and no transitive dependency of a non-key attribute on the key; (iii) 4NF: in BCNF and no non-trivial multivalued dependency; (iv) BCNF: for every non-trivial FD X -> Y, X is a superkey - 1 mark each", 4)],
        """a) Decomposition is the replacement of one relation (table) by two or more smaller relations, each holding some of its attributes, in order to remove redundancy and update, insert and delete anomalies. A good decomposition is lossless (joining the parts gives back exactly the original relation) and preserves the functional dependencies.
b) (i) Functional dependency X -> Y: in every valid state of the relation, each value of attribute set X is associated with exactly one value of Y (e.g. StudentID -> StudentName).
(ii) 3NF: the relation is in 2NF and no non-key attribute depends transitively on the primary key (no non-key attribute depends on another non-key attribute); formally, for every FD X -> A, X is a superkey or A is part of a candidate key.
(iii) 4NF: the relation is in BCNF and has no non-trivial multivalued dependency X ->> Y unless X is a superkey (independent multi-valued facts are put in separate tables).
(iv) BCNF: a stronger form of 3NF - for every non-trivial functional dependency X -> Y, X must be a superkey (every determinant is a candidate key)."""),
]
C1 = """CASE STUDY 1: Bhutan Board Products Limited (BBPL) wants to go online.
You are an information technology (IT) consultant to Bhutan Board Products Limited (BBPL), a major particle board manufacturer and distributor. Its products include graded plain and pre-laminated particleboards and knockdown furniture. BBPL has been in business for over 30 years and sells more than Nu. 200 lakhs worth of board products each year to over 1000 customers. BBPL's customers are located all over the world, but most are in India and Bhutan.
Pema Wangdi, BBPL's director of sales, has retained you to help him with a new marketing idea. He has read about other companies that have created Web portal sites for customers, and he is interested in developing a portal site that BBPL could operate with three other companies that sell products (such as timber, equipment, chemicals) and services (such as design, standardization, transportation and distribution) that are complementary to BBPL products. The portal would provide BBPL customers with a Web site at which they could buy BBPL products, buy the products of three BBPL strategic partners, and obtain information about current trends in industrial design and technologies with regard to particle board products. The portal site would also include a second-hand furniture area in which BBPL customers could list used furniture for sale. Pema believes that giving customers a convenient way to liquidate old furniture will make it easier for his sales representatives to sell new products to those customers.
Pema has put together an internal team to examine the feasibility of the portal site, including key employees from BBPL Sales, Finance, Product Engineering, and IT Service departments. The team has identified several security and design issues which need to be finalized before deploying the portal. Pema would like you to help the team understand how the overall design (Web Service Architecture) should be done and also understand two security technologies, namely, digital certificates and encryption, and how these techniques might be used in BBPL's proposed portal site."""
C2 = """CASE STUDY 2: Daejong Honda Motors Bhutan wants a Customer Information System.
Daejong Motors Bhutan specializes in selling new vehicles from Honda. The company advertises in local newspapers and also is listed as an authorized dealer on the Honda Web site and major web sites for auto buyers. The company benefits from good local word of mouth reputation and name recognition and is a leading source of Honda vehicles in Bhutan.
When a prospective customer enters the showroom, he or she is greeted by a Daejong sales representative who fills out a form with information such as the prospective customer's name, address, telephone number, date of visit, and model and make of vehicle in which he or she is interested. The representative also asks where the prospect heard about Daejong - whether it was a newspaper ad, the Web, or word of mouth - and notes this information down on the form.
If the customer decides to purchase an auto, the dealer fills out a bill of sale form, listing the vehicle identification number, vehicle make and model, colour, options selected, the base price, total price, and date of purchase along with the purchaser's name, address and telephone number. Both forms are filed in manual folders - one for sales prospects and another for actual purchases.
Daejong does not feel it knows enough about its customers. It cannot easily identify repeat customers at its dealership and also cannot determine which prospects have made purchases. It also cannot identify which channels of advertising are working for them and also cannot tell which cars customers preferred most."""
Q += case(GROUP_TAG, 1, T, C1, issues=["Marks set by Claude (none printed): two required parts, 25 marks each. Diagrams may be uploaded as photos."], items=[
    ("Question 1: Prepare a briefing report of about 200 words (excluding diagrams/ sketches) for the BBPL portal team describing your overall design of the portal. The report should explain the technologies and describe the applications/ services that the portal is expected to provide.", 25,
     [("Architecture: multi-tier (presentation - web/ application - database) web service architecture, with a diagram; hosting, load balancing, DMZ/ firewall", 7),
      ("Integration with the three partners: web services/ APIs (REST/ SOAP, XML/ JSON), shared catalogue, single sign-on, order routing to each partner", 5),
      ("Applications/ services: customer registration/ login, product catalogue and search, shopping cart and online ordering/ payment, order tracking, partner storefronts, design and technology news/ content section, second-hand furniture listing (classifieds) with moderation, customer support", 8),
      ("Technologies named sensibly (web server, application platform, DBMS, CMS, payment gateway, HTTPS) and report format/ clarity within about 200 words", 5)],
     """Briefing report - BBPL customer portal design.
Architecture: a three-tier web service architecture. (1) Presentation tier - a responsive website (HTML5, CSS, JavaScript) for browsers and mobiles. (2) Application tier - web and application servers (e.g. Apache/ Nginx with Java, .NET or PHP) behind a firewall and load balancer; business logic is exposed as web services (REST/ SOAP with JSON/ XML) so that the three partner companies' systems can publish their catalogues, prices and stock and receive orders automatically. (3) Data tier - a relational database (e.g. MySQL/ Oracle) holding customers, products, orders and listings, with daily backups. The portal is hosted in a secure data centre or cloud, with HTTPS throughout.
Services: customer registration and single sign-on; a combined catalogue with search for BBPL and partner products; shopping cart, online ordering and a payment gateway, with orders routed to the right company; order tracking and invoices; partner services (design, transport, distribution) bookable online; a content section on trends in industrial design and particle-board technology (managed with a CMS); a second-hand furniture area where customers list used furniture with photos, moderated by BBPL, linked to offers on new products; customer support (FAQ, enquiry forms) and sales reports for management.
(Diagram: users -> Internet -> firewall -> web server -> application server/ web services <-> partners' systems; application server -> database server.)"""),
    ("Question 2: Prepare a security report (about 200 words) for the portal team explaining (i) digital certificates and (ii) encryption. The report may include diagrams and sketches, and should describe at least two applications on the portal where these technologies will be used.", 25,
     [("(i) Digital certificate: electronic document issued by a certificate authority (CA) binding a public key to an identity (X.509: owner, public key, CA signature, validity); used to authenticate the server/ users, trust chain", 8),
      ("(ii) Encryption: converting plaintext to ciphertext with a key; symmetric (same key, e.g. AES) and asymmetric/ public-key (public/ private key pair, e.g. RSA); how SSL/ TLS combines them", 8),
      ("At least two portal applications: HTTPS/ TLS for login and checkout/ payment; encrypted storage of customer and payment data; secure partner web-service exchange (mutual TLS, signed messages); digital signatures on orders/ invoices; secure email", 6),
      ("Diagram/ clarity", 3)],
     """Security report - BBPL portal.
(i) Digital certificates: a digital certificate is an electronic 'identity card' issued by a trusted certificate authority (CA). It contains the owner's name (e.g. www.bbpl.bt), the owner's public key, the validity period and the CA's digital signature (X.509 standard). A browser checks the CA's signature to confirm that it is really talking to BBPL's server and not an impostor. Certificates can also identify partner systems and, if needed, users.
(ii) Encryption: encryption turns readable data (plaintext) into unreadable ciphertext using a key, so only holders of the right key can read it. Symmetric encryption (e.g. AES) uses one shared secret key and is fast; asymmetric (public-key) encryption (e.g. RSA) uses a public key to encrypt and a private key to decrypt. SSL/TLS uses the certificate's public key to agree a session key, then encrypts the session with fast symmetric encryption.
Applications on the portal: (1) HTTPS (TLS with BBPL's certificate) on all pages, especially customer login, the shopping cart and online payment, protecting passwords and card details; (2) secure web-service links between the portal and the three partners' systems using certificates on both sides (mutual TLS) and signed, encrypted order messages; (3) encryption of stored customer data and backups; (4) digitally signed invoices and order confirmations.
(Diagram: browser <-> TLS handshake (certificate check, key exchange) <-> BBPL web server.)"""),
])
Q += case(GROUP_TAG, 2, T, C2, issues=["Marks set by Claude (none printed): two required parts, 25 marks each. Database design and sample records may be uploaded as photos."], items=[
    ("Question 1: Prepare a systems analysis report detailing Daejong's problem and a system solution that can be implemented using database management software. Your report should include: (i) description of the problem and its organisational and business impact; (ii) proposed solution, solution objectives and solution feasibility; (iii) costs and benefits of the solution you have selected (the company has a few PCs, Internet access and a full suite of desktop productivity tools); (iv) information requirements to be addressed by the solution; (v) management, organisation and technology issues to be addressed by the solution, including changes in business processes.", 25,
     [("(i) Problem: manual paper files, data not linked; cannot identify repeat customers, prospects who bought, effective advertising channels, preferred models; impact - wasted advertising, lost sales, poor customer service", 5),
      ("(ii) Solution: customer information database (e.g. MS Access/ desktop DBMS) linking prospects and sales; objectives; technical, economic and operational feasibility", 5),
      ("(iii) Costs (software already available/ low, design time, data entry, training, maintenance) and benefits (targeted marketing, more sales, repeat business, better reports)", 5),
      ("(iv) Information requirements: which prospects bought, repeat customers, sales by advertising source, most popular models/ colours/ options, conversion rates, sales by period", 5),
      ("(v) Management (support, data ownership), organisation (new procedures: enter every visit and sale into the database, data quality, training, privacy) and technology (DBMS, PCs, backup, security) issues", 5)],
     """(i) Problem: prospect forms and bills of sale are kept in two separate manual folders with no link between them. Daejong cannot tell which prospects bought a car, cannot recognise repeat customers, does not know which advertising channel (newspaper, web, word of mouth) brings buyers, and cannot see which models, colours and options are most popular. Impact: advertising money may be wasted, follow-up of prospects is weak, repeat and loyal customers are not recognised, stock ordering is guesswork, and sales are lost to competitors.
(ii) Solution: a customer information system built on a desktop DBMS (e.g. Microsoft Access, already in the office suite) that records every customer, every showroom visit and every sale, linked by customer ID. Objectives: identify repeat customers and converted prospects; measure the response to each advertising channel; find the most preferred models; support follow-up and marketing. Feasibility: technically feasible with the existing PCs and software; economically feasible because costs are low; operationally feasible because sales staff already collect the same data on forms - they only need to key it in.
(iii) Costs: database design and development (in-house or a consultant), data entry of past forms, staff training, a backup device, small ongoing maintenance; no new hardware or licences needed. Benefits: better-targeted advertising budget, higher conversion of prospects, more repeat sales, better stock planning, faster reports for management - benefits that clearly outweigh the small cost.
(iv) Information requirements: customer details; visit date, models of interest and source of the lead; sales with vehicle details and prices; reports of prospects who did/ did not buy, repeat customers, sales and prospects by advertising source, most popular models/ colours/ options, and sales by month.
(v) Management: managers must support the project, decide how the reports will be used and who owns the data. Organisation: new business process - the sales representative enters each visit and sale directly into the system (or the same day); data-quality checks; staff training; protecting customer privacy. Technology: choice of DBMS, form and report design, a shared database on a network or single PC, regular backup and password protection; later move to a web-based CRM if the business grows."""),
    ("Question 2: On the basis of the requirements you have identified, design the database and populate it with a few records per table. Show how the new system you have created would use this database to generate queries and reports that would be of most interest to the Daejong management.", 25,
     [("Table design with keys: Customer (CustomerID PK, name, address, phone), Vehicle/ Model (ModelID PK, make, model), Visit/ Prospect (VisitID PK, CustomerID FK, date, ModelID FK, LeadSource), Sale (SaleID PK, CustomerID FK, VIN, ModelID FK, colour, options, base price, total price, date); relationships (one-to-many) shown", 9),
      ("A few sample records per table, consistent with the keys", 5),
      ("Queries/ reports with SQL or query-design description: repeat customers (count of sales per customer > 1); prospects who bought (join visits and sales); sales/ prospects by lead source (conversion rate); most popular models/ colours; monthly sales", 9),
      ("Clarity of design and presentation", 2)],
     """Design (PK = primary key, FK = foreign key):
CUSTOMER (CustomerID PK, Name, Address, Phone)
MODEL (ModelID PK, Make, ModelName)
VISIT (VisitID PK, CustomerID FK, VisitDate, ModelID FK, LeadSource ['Newspaper', 'Web', 'Word of mouth'])
SALE (SaleID PK, CustomerID FK, VIN, ModelID FK, Colour, Options, BasePrice, TotalPrice, SaleDate)
Relationships: one customer has many visits and many sales; one model appears in many visits and sales.
Sample records: CUSTOMER - (C1, Karma Dorji, Thimphu, 17xxxxxx), (C2, Sonam Wangmo, Paro, 17xxxxxx), (C3, Tashi Penjor, Phuentsholing, 77xxxxxx). MODEL - (M1, Honda, City), (M2, Honda, CR-V), (M3, Honda, Jazz). VISIT - (V1, C1, 2010-03-02, M2, Web), (V2, C2, 2010-03-05, M1, Newspaper), (V3, C3, 2010-04-10, M3, Word of mouth), (V4, C1, 2010-06-01, M1, Web). SALE - (S1, C1, VIN001, M2, Silver, Sunroof, 1,800,000, 1,950,000, 2010-03-20), (S2, C3, VIN002, M3, Red, None, 900,000, 920,000, 2010-04-15), (S3, C1, VIN003, M1, White, Alloy wheels, 1,100,000, 1,160,000, 2010-06-10).
Queries and reports for management:
1. Repeat customers: SELECT c.Name, COUNT(*) AS Purchases FROM Customer c JOIN Sale s ON c.CustomerID = s.CustomerID GROUP BY c.Name HAVING COUNT(*) > 1; (Karma Dorji, 2).
2. Prospects who bought / did not buy: visits joined to sales on CustomerID (LEFT JOIN, where Sale is NULL = not converted) - list for follow-up calls.
3. Effectiveness of advertising: number of visits and number of resulting sales grouped by LeadSource, with the conversion rate (sales/ visits) - shows which channel works.
4. Most preferred models/ colours: COUNT of sales grouped by ModelName (and Colour), sorted descending.
5. Monthly sales report: total sales value and number of cars by month.
These reports, run from saved queries in the DBMS, give management the customer knowledge it lacked."""),
])
PATTERN = STANDARD
