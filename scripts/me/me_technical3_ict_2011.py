"""ME Technical Paper III (Subject Specialisation Paper), ICT, BCSE 2011 (IT 4 Years) - real paper (RCSC PDF with a text
layer; exam date 30 October 2011). All 11 of 11 pages present; questions taken from the text layer and checked against the
page images. No figures. In 2011 RCSC set two ICT papers, 'IT 4 Years' (this module, group tag ict2011) and 'IT 3 Years'
(me_technical3_ict3y_2011.py, group tag ict3y2011); they share no questions.
Same layout as the 2025 ICT paper (the latest): Part II short answers totalling 20 marks, kept together as one group. The
2011 paper has 4 short answers x 5 = 20 with marks printed for each ask: kept. The asks are lettered a), b), ... (short
answers 2, 3 and 4 printed four or three sub-terms worth 4 or 3 marks together; each sub-term becomes its own part of 1
mark).
Section B re-layout: both cases printed asks a) to e) / a) to c) with no marks. Case 1 (Drasindra Technologies) becomes
questions 1-5 of 10 marks each; Case 2 (Choki Handicrafts web server) questions 1-3 marked 20 + 15 + 15 = 50.
Repeats: none of the same question already live for ICT (checked against all live ICT stems, spstems.json, 2012-2025).
Similar only, kept: Case 1 questions 1, 3, 4 and 5 use the same wording as the live 2013 IT 3 Years bus-reservation case
('Create a Level 1 logical data flow diagram ...', 'Design database tables and populate them with likely records',
'Identify some reports ... sample SQL queries') but for a different business, so the answers differ; MCQ 7 (keyword that
hides data = private; the live MCQs ask who can access private members); MCQ 30 (Wireshark is a packet sniffer; the live
MCQ asks the role of packet sniffers); MCQ 17 (Bluetooth as a PAN; the live MCQ asks its frequency band).
Replaced by new MCQs (marked new):
- 6 (directly related to redundancy: duplication of fields was meant, but insertion and update anomalies are also direct
  results of redundancy) -> N1 (update anomaly).
- 10 ('dimensional modelling in data mining refers to': the options are vague and none clearly describes dimensional
  modelling, a data-warehouse design method) -> N2 (fact and dimension tables).
- 12 (int i = 0; while (i++ < 0) i--;: the loop terminates (a) and its body is never executed (d) - two true options)
  -> N3 (do-while loop output).
- 15 (identify the incorrect e-commerce statement: b is incorrect, and c and d about 'billboardware' cannot be confirmed
  either way) -> N4 (e-commerce models).
- 18 (an error message should have ...: none of the options states an accepted guideline) -> N5 (good error messages).
- 19 (subquery with '=': the intended answer b is only valid if one class has a student with 100 marks; with several
  classes the query fails) -> N6 (IN subquery).
- 23 (non-adaptive routing: flooding, selective flooding and shortest path routing are all static (non-adaptive)
  algorithms in Tanenbaum) -> N7 (distance vector is adaptive).
- 29 (routing protocols that require an autonomous system number: both EIGRP and BGP do) -> N8 (BGP path-vector protocol).
Small fixes: MCQ 26 stem given its topic ("... about normal forms ...") - the bare stem matches another live ICT MCQ word for word; MCQ 10 'Dimentional' noted (replaced); MCQ 13 statement 2 completed ('It is often difficult for the customer
to state all requirements explicitly', as in Pressman's list); MCQ 18 (replaced); MCQ 21 'servelet' -> 'servlet';
SAQ 1 'Trail version' -> 'trial version'; Case 1 'customer's' kept; Case 2 'Choki's' kept.
Keys checked by working: MCQ 14 ({A, D}+ = {A, B, C, D, E, F} and D appears on no right-hand side, so AD is the key);
MCQ 16 (30% have two majors, so P = 3/10; 6/23 would be the share of majors held by two-major graduates); MCQ 20 (dual of
x + yz swaps + and . : x(y + z)). Case 2 traffic: month 24 = 6000 x 1.2^23 = about 397,500 visitors; two-year total =
6000 x (1.2^24 - 1) / 0.2 = about 2.35 million visits; 50 pages x 2 MB = 100 MB per visit.
Short answer 1 b) asks how a 30-day trial is typically 'hacked' to run for ever: the model explains the general methods
(clock/ registry reset, patching the check, key generators) at textbook level only, and the legal and security risks.
Drawing answers: Case 1 questions 1 (DFD) and 2 (LDS/ ERD).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, ICT): BCSE 2011, batch 1"
GROUP_TAG = "ict2011"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "ict"
ADDS_TO_PAPER = True  # 2025 is the latest ICT paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2011 Main Examination, Technical Paper III, ICT", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "ICT"
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]

MCQ = r"""[
{"n": 1, "stem": "C++ introduces a new kind of variable known as the reference variable. Which operator is used to create a reference variable?", "opts": ["::", "&", "||", "$"]},
{"n": 2, "stem": "An inline function is used when", "opts": ["The function definition code is too long", "The function definition code is too complicated", "The code is small enough to be defined in one or two lines", "Functions are recursive"]},
{"n": 3, "stem": "Which of the following statements is true regarding program memory segments?", "opts": ["A program consists of three segments: code, data and heap", "A program consists of four segments: text, code, data and heap", "A program consists of five segments: text, code, heap, bss and stack", "A program consists of five segments: text, data, bss, heap and stack"]},
{"n": 4, "stem": "Which of the following refers to the byte order used by a 4-byte word on x86 processors?", "opts": ["Big endian", "Little endian", "Reverse order", "HSB first"]},
{"n": 5, "stem": "The type void was introduced in ANSI C. Two normal uses of void are:\n1. To specify the return type of a function when it is not returning any value\n2. To specify the return type of a function when it returns some value\n3. To specify the return type of a function when it returns 1\n4. To indicate an empty argument list to a function", "opts": ["1 and 3", "2 and 3", "1 and 2", "1 and 4"]},
{"n": 7, "stem": "Which keyword in a class specification helps to hide data?", "opts": ["Public", "Private", "Static", "Void"]},
{"n": 8, "stem": "A recursive foreign key is one that", "opts": ["References a relation", "References a table", "References its own relation", "References a foreign key"]},
{"n": 9, "stem": "The difference between a flowchart and a data-flow diagram is", "opts": ["There is no difference", "Usage in high-level design and low-level design", "Control flow and data flow", "Use in application programs and system programs"]},
{"n": 11, "stem": "Runtime polymorphism can be achieved by", "opts": ["Virtual functions and inheritance", "Accessing a virtual function through the object", "The derived class", "None of the above"]},
{"n": 13, "stem": "Problems with the waterfall model are:\n1. Real projects rarely follow the sequential flow that the model proposes\n2. It is often difficult for the customer to state all requirements explicitly\n3. A working version is available only at the end\n4. Developers are delayed unnecessarily\nWhich of the following is true?", "opts": ["1 and 4 only", "2 and 3 only", "1, 2 and 3 only", "All of 1, 2, 3 and 4"]},
{"n": 14, "stem": "A relation R = {A, B, C, D, E, F} is given with the following set of functional dependencies: F = {A -> B, AD -> C, B -> F, A -> E}. Which of the following is a candidate key?", "opts": ["A", "AC", "AD", "None of the above"]},
{"n": 16, "stem": "In a population of N graduates, 50% of the graduates have three majors, 30% of the graduates have two majors and the remaining graduates have one major. What is the probability that a randomly picked graduate has two majors?", "opts": ["3/23", "6/23", "3/10", "3/5"]},
{"n": 17, "stem": "The best known example of a PAN is", "opts": ["Ethernet", "FDDI", "IEEE 802.3", "Bluetooth"]},
{"n": 20, "stem": "The dual of the switching function F = x + yz is given by", "opts": ["x + yz", "x(y + z)", "x' + y'z'", "x'(y' + z')"]},
{"n": 21, "stem": "A small program written by a user within a software application is called", "opts": ["A widget", "A macro", "An applet", "A servlet"]},
{"n": 22, "stem": "Binary data in optical storage media are usually represented by which of the following physical forms?", "opts": ["Pits and lands", "Rods and cones", "Positive and negative polarities", "Charged and uncharged capacitors"]},
{"n": 24, "stem": "Function overloading is a concept in which", "opts": ["A function is used to implement multiple tasks at the same time", "A function is called repeatedly by another function", "A function provides a common interface to the user to carry out possibly different functions in each call", "A function is computationally too expensive for the system to handle"]},
{"n": 25, "stem": "In 'cleanroom' software engineering", "opts": ["Only eco-friendly hardware is used", "Only hired facilities are used for development", "Correctness of code is verified before testing", "Implementation is done only after ensuring correctness"]},
{"n": 26, "stem": "Which of the following statements about normal forms is correct?", "opts": ["A relation in 3NF is always in BCNF", "A relation in BCNF is always in 3NF", "BCNF and 3NF are totally different", "A relation in BCNF is in 2NF but not in 3NF"]},
{"n": 27, "stem": "While designing the user interface, one should", "opts": ["Use as many shortcuts as possible", "Use as many defaults as possible", "Use as many visual layouts as possible", "Reduce the demand on short-term memory"]},
{"n": 28, "stem": "Which of the following correctly describes a static variable?", "opts": ["It cannot be initialized", "It is initialized once at the time of execution and cannot be changed at run time", "It retains its value during the life of the program", "None of the above"]},
{"n": 30, "stem": "Which of the following statements is true regarding Wireshark?", "opts": ["It is a 3-D multi-player Internet game", "It is a network packet sniffer application", "It is a firewall for wired networks", "It is an open proxy server freely available for download"]}
]"""
KEY = {
    1: ("b", "In C++ a reference is declared with &, e.g. int &r = x; r is another name for x."),
    2: ("c", "inline asks the compiler to expand short, frequently called functions in place, saving call overhead; long or recursive functions are poor candidates."),
    3: ("d", "A running C program's memory is laid out as text (code), initialised data, bss (uninitialised data), heap and stack."),
    4: ("b", "x86 processors are little endian: the least significant byte is stored at the lowest address."),
    5: ("d", "void marks a function that returns no value (void f()) and an empty parameter list (int f(void))."),
    7: ("b", "Members declared private can be used only inside the class, which hides (encapsulates) the data."),
    8: ("c", "A recursive (self-referencing) foreign key refers to the primary key of the same relation, e.g. Employee.manager_id -> Employee.emp_id."),
    9: ("c", "A flowchart shows the flow of control (sequence, decisions, loops); a DFD shows how data move between processes, stores and external entities."),
    11: ("a", "Runtime polymorphism in C++ needs inheritance and virtual functions called through a base-class pointer or reference."),
    13: ("d", "Pressman lists all four: projects rarely follow the sequence, customers cannot state all requirements at the start, a working version comes late, and 'blocking states' delay developers."),
    14: ("c", "{A, D}+ = {A, B, C, D, E, F}; D is on no right-hand side so it must be in every key, and A alone does not give C or D: AD is the candidate key."),
    16: ("c", "30% of the graduates have two majors, so a randomly picked graduate has two majors with probability 0.3 = 3/10."),
    17: ("d", "Bluetooth (IEEE 802.15.1) is the best-known personal area network technology; Ethernet/ IEEE 802.3 and FDDI are LAN technologies."),
    20: ("b", "The dual swaps + and . (and 0 and 1): x + yz becomes x.(y + z)."),
    21: ("b", "A macro is a small user-written (or recorded) program inside an application such as a spreadsheet or word processor."),
    22: ("a", "CDs and DVDs store bits as pits and lands on the disc surface, read by reflected laser light."),
    24: ("c", "Overloading gives one function name (common interface) several versions with different parameters, each doing possibly different work."),
    25: ("c", "Cleanroom engineering verifies the correctness of the code formally (correctness verification) before it is tested, with statistical usage testing afterwards."),
    26: ("b", "BCNF is stricter than 3NF, so every BCNF relation is also in 3NF; the reverse is not always true."),
    27: ("d", "A golden rule of interface design is to reduce the user's memory load (demand on short-term memory), e.g. with recognition rather than recall."),
    28: ("c", "A static local variable is initialised once and keeps its value between calls for the whole life of the program."),
    30: ("b", "Wireshark is a free network protocol analyser (packet sniffer) that captures and decodes network traffic."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "A customer's address is stored in many rows of an orders table. When the address changes, some rows are updated and others are not, leaving inconsistent data. This problem caused by redundancy is called",
            ["An update anomaly", "A deadlock", "A lost transaction", "Referential integrity"], "a",
            "Redundant (repeated) data cause update anomalies: a change must be made in every copy. Normalisation removes the redundancy."),
    new_mcq(2, T, "In dimensional modelling for a data warehouse, a star schema consists of",
            ["A central fact table of measures linked to surrounding dimension tables",
             "A single table holding all data in third normal form",
             "Several fact tables with no dimension tables",
             "Tables linked in a hierarchy with no keys"], "a",
            "A star schema has one fact table (e.g. sales amounts) whose foreign keys point to dimension tables (date, product, customer, store) used to slice and filter the measures."),
    new_mcq(3, T, "What is printed by the following C code?\nint i = 0;\ndo {\n    i++;\n} while (i < 0);\nprintf(\"%d\", i);",
            ["1", "0", "-1", "Nothing: infinite loop"], "a",
            "A do-while body always runs at least once: i becomes 1, the test 1 < 0 is false, the loop ends and 1 is printed."),
    new_mcq(4, T, "An online shop that sells directly to individual consumers follows which e-commerce model?",
            ["B2C (business-to-consumer)", "B2B (business-to-business)", "C2C (consumer-to-consumer)", "G2B (government-to-business)"], "a",
            "B2C is business selling to consumers (e.g. Amazon's retail site); B2B is between firms, C2C between consumers (e.g. eBay auctions), and G2B government to business."),
    new_mcq(5, T, "Which of the following is a good guideline for error messages in an interactive system?",
            ["Describe the problem in plain language and suggest how to correct it",
             "Show only an error code so that the screen stays short",
             "Blame the user so that the mistake is not repeated",
             "Use technical terms from the program's source code"], "a",
            "Good error messages are polite, specific and constructive: they say what went wrong in the user's language and how to recover (Shneiderman; Nielsen's heuristics)."),
    new_mcq(6, T, "What does the query SELECT student_name FROM students WHERE class_name IN (SELECT class_name FROM students WHERE math_marks = 100); return?",
            ["The names of all students in every class in which at least one student scored 100 in mathematics",
             "Only the names of students who scored 100 in mathematics",
             "The names and classes of students who scored 100 in mathematics",
             "The names of students in classes where nobody scored 100 in mathematics"], "a",
            "The subquery lists the classes that have a student with 100 marks; IN then returns every student in any of those classes. (With = instead of IN the query fails if the subquery returns more than one class.)"),
    new_mcq(7, T, "Which of the following is an adaptive (dynamic) routing algorithm?",
            ["Distance vector routing", "Flooding", "Static shortest path routing", "Fixed routing tables entered by the administrator"], "a",
            "Distance vector (and link state) routing update their routes as the network changes; flooding and fixed/ static shortest-path routing are non-adaptive."),
    new_mcq(8, T, "Which routing protocol is used to exchange routes between autonomous systems on the Internet?",
            ["BGP", "OSPF", "RIP version 2", "EIGRP"], "a",
            "BGP (Border Gateway Protocol) is the path-vector exterior gateway protocol between autonomous systems; OSPF, RIP and EIGRP are interior gateway protocols."),
]
SA = [
    ("""Answer the following on software security.
a) What do you understand by the term reverse engineering? (1 mark)
b) Describe how a software application (30-day trial version) may typically be hacked into to be used for ever. (3 marks)
c) Briefly state the relationship between phishing and identity theft. (1 mark)""", 5,
     [("a) Analysing a finished product (compiled program) to work out its design, structure and how it works, e.g. by disassembling/ decompiling (1)", 1),
      ("b) Any three typical methods (1 each): setting back the system clock or resetting the trial counter/ dates stored in the registry or hidden files; patching the program (reverse engineering the trial/ licence check and changing the jump so the check always passes); key generators or stolen/ shared licence keys; reinstalling/ virtual machine snapshots; (note: illegal, breaks the licence, cracked copies often carry malware) (3)", 3),
      ("c) Phishing (fake e-mails/ websites that trick users into giving passwords, card or personal details) is a common method used to steal identities; the stolen details are then used for identity theft/ fraud (1)", 1)],
     """a) Reverse engineering is analysing a finished product to discover how it was designed and how it works. For software it means studying the compiled program (with disassemblers, decompilers and debuggers) to recover its logic, data formats or protocols - used legitimately for interoperability, security analysis and maintenance of old systems, and illegitimately to crack software.
b) A trial version usually checks the date of first use and the number of days used, and unlocks only with a valid licence key. Typical ways it is defeated:
1. Clock/ counter tampering - setting back the computer's date, or deleting/ resetting the trial information the program keeps in the registry or in hidden files, so the trial seems to start again (also by reinstalling in a virtual machine and restoring a snapshot).
2. Patching (cracking) - reverse engineering the program to find the code that checks the trial period or the licence and changing it (e.g. making the check always return 'registered'), then distributing the patched file.
3. Key generators and leaked keys - working out the algorithm that validates serial numbers and producing valid keys, or using keys shared on the Internet.
These acts break copyright and licence law, and cracked software is a common source of malware; vendors defend with online activation, code obfuscation and integrity checks.
c) Phishing is a method of identity theft: fraudsters send fake e-mails, messages or websites that look genuine to trick people into giving their user names, passwords, card numbers or personal details; those stolen details are then used to impersonate the victim (identity theft) for fraud."""),
    ("""With regard to client-server computing, answer the following.
a) What do you understand by the term middleware? (1 mark)
b) Briefly describe host-based processing. (1 mark)
c) Briefly describe server-based processing. (1 mark)
d) Briefly describe client-based processing. (1 mark)
e) Briefly describe cooperative processing. (1 mark)""", 5,
     [("a) Software layer between client applications and servers/ databases/ operating systems that lets them communicate and work together (e.g. RPC, message queues, ODBC/ JDBC, ORB, application servers) (1)", 1),
      ("b) Host-based: all processing (presentation, logic, data) on a central host; dumb terminals only display - mainframe model, not true client-server (1)", 1),
      ("c) Server-based: nearly all processing on the server; the client provides the graphical user interface only (thin client) (1)", 1),
      ("d) Client-based: all application logic (and often data validation) on the client; the server only stores/ manages the database (fat client) (1)", 1),
      ("e) Cooperative: processing split between client and server, each doing the part it does best (e.g. presentation and some logic on the client, database logic on the server) - optimised but complex (1)", 1)],
     """a) Middleware is the software 'glue' between client applications and the servers, databases and operating systems they use. It hides network and platform differences and provides services such as communication (remote procedure calls, message queues), database access (ODBC/ JDBC), transactions and security - e.g. CORBA, Java RMI, message brokers and application servers.
b) Host-based processing: virtually all the work - presentation, application logic and data - is done on a central host (mainframe); the user's terminal only sends keystrokes and displays results. It is the traditional mainframe environment, not true client-server computing.
c) Server-based processing: the server does almost all the application and data processing, while the client mainly provides the graphical user interface (a thin client).
d) Client-based processing: the application logic and most processing run on the client; the server mainly stores and manages the database and runs data validation/ queries (a fat client). It is the most common simple client-server approach.
e) Cooperative processing: the processing is split in an optimised way between client and server, each doing the tasks it does best (e.g. user interface and some logic on the client, database logic and shared rules on the server). It can give better performance and productivity but is more complex to design and maintain."""),
    ("""With regard to dynamic link libraries, answer the following.
a) What do you understand by the term DLL in programming? (1 mark)
b) Briefly describe the exports of a DLL. (1 mark)
c) Briefly describe the code and data of a DLL. (1 mark)
d) Briefly describe the import library. (1 mark)
e) Which of the above components may be built by using the dlltool? (1 mark)""", 5,
     [("a) DLL = dynamic-link library: a file of compiled code and data (Windows .dll) loaded at load/ run time and shared by several programs, instead of being linked into each executable (1)", 1),
      ("b) Exports: the list (table) of functions and variables the DLL makes available to other programs, by name or ordinal (from a .def file or __declspec(dllexport)) (1)", 1),
      ("c) Code and data: the compiled functions and the variables/ resources that actually do the work inside the DLL (1)", 1),
      ("d) Import library: a small static library (.lib/ .a) linked into the program that tells the linker which DLL and which exported names to call, so calls are resolved when the DLL is loaded (1)", 1),
      ("e) dlltool (GNU binutils) builds the exports table/ file and the import library (from a .def file); the code and data are built by the compiler and linker (1)", 1)],
     """a) A DLL (dynamic-link library) is a library of compiled functions, data and resources (a .dll file on Windows) that is loaded into a program's memory when the program starts or when it is needed, rather than being copied into each executable at link time. Several programs can share one copy, which saves memory and disk space and lets the library be updated separately.
b) The exports are the table of symbols (functions and variables) that the DLL makes available to other programs, identified by name or ordinal number; they are declared in a module-definition (.def) file or with __declspec(dllexport).
c) The code and data are the compiled functions and the variables/ resources inside the DLL that do the actual work when called.
d) The import library is a small static library (.lib for Microsoft tools, .a/ .dll.a for GNU) linked into the calling program; it records which DLL and which exported names the program uses, so the loader can connect the calls to the DLL at load time.
e) The GNU dlltool builds the exports (the export table/ .exp file, from a .def file) and the import library; the code and data themselves are produced by the compiler and linker."""),
    ("""With regard to designing system outputs, forms and reports, answer the following.
a) To which initial questions must the analyst gain answers in order to build an initial prototype of a system output? (1 mark)
b) Briefly describe lightweight graphics. (1 mark)
c) Briefly describe usability. (1 mark)
d) Briefly describe template-based HTML. (1 mark)
e) Briefly describe highlighting information. (1 mark)""", 5,
     [("a) Who will use the output, what is its purpose, when and how often is it needed, where will it be delivered/ used, and how many people need it (who, what/ why, when, where, how many) (1)", 1),
      ("b) Small, fast-loading images (compressed, few and small graphics) so that web pages and forms display quickly (1)", 1),
      ("c) How easily, efficiently and satisfactorily users can use the form/ report to do their task: speed, accuracy, ease of learning, satisfaction (1)", 1),
      ("d) Pages generated from a standard HTML template (layout with placeholders filled from the database), giving a consistent look and easy maintenance (1)", 1),
      ("e) Drawing attention to important or exceptional data using bold, colour, reverse video, blinking, boxes, size, sparingly and consistently (1)", 1)],
     """a) Before building the first prototype of an output, the analyst must find out: who will use the form or report (users and their skills); what its purpose is and what data it must contain (why it is needed); when and how often it is needed; where it will be delivered and used (screen, paper, web, mobile); and how many people need it (how many copies/ users).
b) Lightweight graphics: using few, small and compressed images on web pages and screens so that they download and display quickly, especially on slow connections.
c) Usability: the overall quality of a form or report that lets users do their task easily - effective (accurate), efficient (fast), easy to learn and remember, and satisfying to use; it is judged by speed, accuracy and user satisfaction.
d) Template-based HTML: using a standard HTML template (page layout with placeholders) that is filled with content from a database by a program, so that all pages have a consistent look and the site is easier to build and maintain.
e) Highlighting information: making important or unusual information stand out - by bold or larger text, colour, reverse video, boxes, underlining or blinking - used sparingly and consistently so it draws attention without confusing the user."""),
]
for i, (s, mk, kp, mod) in enumerate(SA):
    Q.append(dict(key=f"S{i + 1}", real=True, type="short_answer", marks=mk, topic=T, group="me-technical-3-ict2011-part2", pos=i + 1,
                  stem=f"Part II, question {i + 1}. {s}", key_points=kp, model=mod, issues=[]))

C1 = """Case I: Drasindra Technologies Pvt. Limited
In carrying out system analysis and design, entity relationship modelling is used in the design phase. In this context, read through the following case study carefully and then answer the questions that follow.
Drasindra Technologies Pvt. Ltd. is a business specialising in supplying computers and electronic components. The success of their business depends on a rapid response to their customers' orders, and they are considering the feasibility of updating their current computer system. As a matter of policy Drasindra Technologies have no outstanding orders. If parts cannot be delivered when ordered, the order/ part order is cancelled and customers must reorder at a later date. Their ordering procedure is as follows:
Customers place orders by post/ telephone/ fax/ mail. The orders are checked on receipt for the correct name, address and customer's order number. This is carried out using a VDU which queries the customer file to find the customer's number. If the order is from a new customer, their name and address are added to the customer file and a new customer number is allocated. As the items ordered are given over the telephone or read from the customer's order form, the stock file is queried to find out whether the correct amount of stock is available. If it is, the item's part number and description are automatically entered into the order shown on the VDU, the order is accepted and the invoice is printed together with a delivery note. When the invoice is printed, the system automatically makes an entry in the sales ledger file under the customer's number. As there is only one invoice per order, due to the 'no partial order' policy, the invoice number is the same as the order number. The delivery note is then sent to the dispatch unit, where the goods are picked and packed; the delivery notes are part of a multipart invoice set.
The invoice is sent to the customer by mail."""

C2 = """Case II: Choki Handicrafts Pvt. Limited
Mr. Choki Dhendup, the CEO/ proprietor of Choki Handicrafts Pvt. Limited, has asked you to help him as he launches his company's first e-commerce website. In college, Choki was a business major with an artistic bent. He helped to pay his way through college by decorating sneakers, T-shirts and banners with his hand-painted traditional designs. His business grew through word of mouth and through his participation in crafts fairs. By the time he earned his degree, Choki was running a successful business from his hostel room.
He expanded his sales efforts to include crafts fairs in nearby towns. He hired two college students to work for him, and he convinced several city gift shops to stock samples of his merchandise. The gift shops were not an ideal retail outlet for his products, however. Most people who want to buy traditionally decorated clothing and gift items want to choose specific designs or have special designs created just for them. Customers also want to choose the specific materials and items on which the design is placed. One of Choki's expatriate customers suggested that he consider selling his products on the Web.
Realising that the Web would give Choki Handicrafts a chance to reach a much wider audience and would allow customers to choose design-gift combinations, Choki began gathering information and developing estimates about his planned Web activity. He bought a digital camera and took several hundred pictures of clothes (both local and foreign), shoes, designs and gift item-design combinations. He then hired a local Web designer to create sample pages for the website, including catalogue pages that contained the digital images.
When the Web designer had completed a prototype of the site, Choki worked with the designer to calculate page sizes (including the images). The average page size was 2 MB. Choki and his employees then navigated the prototype site several hundred times to develop an estimate of how many pages an average visitor would download. They concluded that an average site visitor would visit 50 pages during each visit. Choki worked with the Web designer to develop estimates of the activity they expect on the website during its first two years of operation. These estimates include:
- The database of Web page information (including the images) will require about 500 GB of disk space.
- The database management software itself will require about 100 GB of disk space.
- The shopping cart software will require about 2 GB of disk space.
- About 6000 customers will visit the site during the first month, and site traffic will grow about 20 percent each month during the first two years.
- The site should accommodate a peak traffic load of 1000 visitors at one time.
Choki wants to include features on the site that are similar to those found on competing sites (such as Amazon.com, eBay, etc.). Choki wants the site to provide a good experience for visitors. If the site is successful, it will generate sufficient revenue to allow an upgrade after two years. However, he does not want to spend more money than is necessary to get the site up and keep it running for the next two years."""


def it(q, m, kp, mod): return (q, m, kp, mod)


Q += case(GROUP_TAG, 1, T, C1, issues=DRAW, items=[
    it("1. Create a Level 1 logical data flow diagram for the above scenario.", 10,
       [("External entities: Customer, Dispatch unit (and Supplier/ Accounts if shown) (2)", 2),
        ("Processes numbered and named: 1 Check/ register customer, 2 Check stock and record order (accept or cancel), 3 Produce invoice and delivery note, 4 Update sales ledger, 5 Dispatch goods/ send invoice (4)", 4),
        ("Data stores: D1 Customer, D2 Stock, D3 Orders, D4 Sales ledger (2)", 2),
        ("Correctly labelled data flows between entities, processes and stores; logical (no VDU/ physical media), DFD rules followed (2)", 2)],
       """Level 1 logical DFD (Gane & Sarson or Yourdon symbols):
External entities: CUSTOMER; DISPATCH UNIT.
Data stores: D1 Customers; D2 Stock; D3 Orders; D4 Sales ledger.
Processes and flows:
1.0 Validate customer - input 'order details (name, address, customer order no.)' from CUSTOMER; reads D1 Customers to find the customer number; for a new customer writes 'new customer details' to D1 and allocates a customer number; outputs 'validated order' to 2.0.
2.0 Check stock and record order - reads D2 Stock for the quantity of each part ordered; if any part is short, sends 'order cancelled - please reorder' to CUSTOMER (no partial orders); if all available, writes 'accepted order (order no., customer no., part no., description, quantity)' to D3 Orders and 'stock reduction' to D2 Stock; passes 'accepted order' to 3.0.
3.0 Produce invoice and delivery note - reads D3 Orders and D1 Customers; produces 'invoice' (invoice no. = order no.) and 'delivery note'; sends 'invoice details' to 4.0 and 'delivery note' to DISPATCH UNIT.
4.0 Update sales ledger - writes 'invoice amount' to D4 Sales ledger under the customer number.
5.0 Dispatch goods and send invoice - DISPATCH UNIT picks and packs using the delivery note; 'goods + delivery note' and 'invoice' go to CUSTOMER.
The DFD is logical: it shows what data move and are stored, not the VDU, post or fax used."""),
    it("2. Create a Logical Data Structure (LDS)/ Entity Relationship Diagram (ERD) for Drasindra Technologies Pvt. Limited.", 10,
       [("Entities: Customer, Order (= Invoice), Order Line, Part/ Stock item, Sales Ledger entry (and Delivery Note/ Dispatch if shown) (4)", 4),
        ("Relationships with cardinalities: Customer 1:N Order; Order 1:N Order Line; Part 1:N Order Line (resolves M:N between Order and Part); Customer 1:N Ledger entry; Order 1:1 Invoice/ Ledger entry; Order 1:1 Delivery note (4)", 4),
        ("Correct notation (crow's foot/ LDS boxes and lines), optionality shown, M:N resolved (2)", 2)],
       """Entities: CUSTOMER, ORDER (the order and its invoice share one number), ORDER_LINE, PART (stock item), LEDGER_ENTRY (sales ledger), DELIVERY_NOTE.
Relationships:
- CUSTOMER places ORDER: one to many (a customer may have many orders; each order belongs to one customer).
- ORDER contains ORDER_LINE: one to many (one order has one or more lines).
- PART appears on ORDER_LINE: one to many (a part can be on many order lines) - ORDER_LINE resolves the many-to-many relationship between ORDER and PART.
- ORDER generates LEDGER_ENTRY: one to one (each accepted order/ invoice makes one sales-ledger entry); CUSTOMER has LEDGER_ENTRY: one to many.
- ORDER has DELIVERY_NOTE: one to one (no partial orders, so one delivery per order).
Drawing: boxes for entities joined by lines with crow's feet at the 'many' end (LDS notation), with optionality (a customer may exist with no orders; an order must have at least one line)."""),
    it("3. List the attributes for the entities in question 2 and show the key attributes by underlining them.", 10,
       [("Customer: customer_no (key), name, address, phone/ fax/ e-mail (2)", 2),
        ("Order: order_no (key; = invoice no.), customer_no (FK), customer_order_ref, order_date, status/ total (2)", 2),
        ("Order_Line: order_no + part_no (composite key), quantity, unit_price (2)", 2),
        ("Part: part_no (key), description, unit_price, quantity_in_stock, reorder level (2)", 2),
        ("Ledger_Entry: entry_no or order_no (key), customer_no, date, amount, payment status; Delivery_Note: order_no (key), dispatch date (2)", 2)],
       """(Key attributes are underlined in the answer; here they are marked 'key'.)
CUSTOMER (customer_no - key, name, address, telephone, fax, e-mail)
ORDER (order_no - key, also the invoice number; customer_no - foreign key; customer_order_ref (the customer's own order number); order_date; order_total; status (accepted/ cancelled))
ORDER_LINE (order_no + part_no - composite key; quantity; unit_price)
PART (part_no - key; description; unit_price; quantity_in_stock; reorder_level)
LEDGER_ENTRY (entry_no - key, or order_no; customer_no - foreign key; entry_date; amount; amount_paid/ balance)
DELIVERY_NOTE (order_no - key, the same number as the invoice; dispatch_date; packed_by)"""),
    it("4. Design database tables and populate them with likely records.", 10,
       [("Tables with columns, keys and foreign keys matching the ERD (Customer, Orders, Order_Line, Part, Sales_Ledger) (5)", 5),
        ("Likely sample records (2-3 rows each) that are consistent across tables (keys match, invoice no. = order no., ledger amount = order total) (5)", 5)],
       """CUSTOMER (customer_no PK, name, address, phone)
C001 | Druk Computers | Norzin Lam, Thimphu | 02-321234
C002 | Pelden Enterprise | Phuentsholing | 05-252525
PART (part_no PK, description, unit_price, qty_in_stock)
P100 | 8 GB RAM module | 2500 | 40
P200 | 500 GB hard disk | 3200 | 25
P300 | 21-inch LCD monitor | 7500 | 10
ORDERS (order_no PK (= invoice no.), customer_no FK, customer_order_ref, order_date, total)
5001 | C001 | DC/45 | 2011-10-03 | 8200
5002 | C002 | PE/12 | 2011-10-04 | 7500
ORDER_LINE (order_no FK, part_no FK, quantity, unit_price; PK (order_no, part_no))
5001 | P100 | 2 | 2500   (line value 5000)
5001 | P200 | 1 | 3200   (line value 3200) -> order 5001 total 8200
5002 | P300 | 1 | 7500   (line value 7500) -> order 5002 total 7500
SALES_LEDGER (entry_no PK, customer_no FK, order_no FK, entry_date, amount)
L001 | C001 | 5001 | 2011-10-03 | 8200
L002 | C002 | 5002 | 2011-10-04 | 7500
Keys match across the tables, the invoice number equals the order number, each order total equals the sum of its lines, and each accepted order has one sales-ledger entry."""),
    it("5. Identify some reports that may be required from the system and write sample SQL queries that will be deployed for one of the reports you have identified.", 10,
       [("Reports identified (any four): daily/ monthly sales report, customer statement/ outstanding balance (sales ledger), stock level/ reorder report, cancelled orders report, best-selling parts, dispatch report, customer list (4)", 4),
        ("Correct SQL for one report with joins, aggregates, grouping/ ordering and conditions (6)", 6)],
       """Reports: (1) daily or monthly sales report (orders and value by day/ customer); (2) customer statement - sales ledger balance per customer; (3) stock level and reorder report (parts at or below the reorder level); (4) cancelled orders report (orders lost because of stock-outs, to plan purchasing); (5) best-selling parts; (6) dispatch report of orders delivered each day.
Sample SQL - monthly sales by customer for October 2011:
SELECT c.customer_no, c.name, COUNT(o.order_no) AS orders, SUM(o.total) AS sales_value
FROM Customer c
JOIN Orders o ON o.customer_no = c.customer_no
WHERE o.order_date BETWEEN '2011-10-01' AND '2011-10-31'
GROUP BY c.customer_no, c.name
ORDER BY sales_value DESC;
Stock reorder report:
SELECT part_no, description, qty_in_stock, reorder_level
FROM Part
WHERE qty_in_stock <= reorder_level
ORDER BY qty_in_stock;"""),
])

Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. Determine the features and capacities (RAM, disk storage, processor speed) that Choki should include in the web server computer he will need for his site. Recommend protection and security software packages such as anti-virus, anti-malware, anti-spam, etc. Summarise your purchase recommendation in a one-page memorandum to Choki. You may include information on vendors (such as Apple, Dell, Hewlett Packard, Acer, Sun, etc.).", 20,
       [("Load worked out: 100 MB per visit (50 x 2 MB); visits month 24 = 6000 x 1.2^23 = about 397,500; about 2.35 million visits in two years; peak 1000 concurrent users -> bandwidth of the order of 1 Gbps or more; advice to compress images/ use a CDN (5)", 5),
        ("Storage: 500 + 100 + 2 = 602 GB plus OS, logs, orders and growth -> about 2 TB usable on RAID 1/ 5/ 10 with hot-swap disks, plus separate backup (3)", 3),
        ("Processor and RAM: multi-core server-class CPU (e.g. 1-2 quad/ 8-core Xeon/ Opteron, 2+ GHz) and 16-32 GB+ ECC RAM for 1000 concurrent sessions and the database (3)", 3),
        ("Other features: rack server with redundant power supplies, dual NICs, UPS, remote management, warranty/ support; option of hosting/ cloud instead of own server (3)", 3),
        ("Security software: anti-virus/ anti-malware for the server, host firewall/ hardware firewall, anti-spam for mail, SSL certificate for checkout, intrusion detection, patching and backups (3)", 3),
        ("Presented as a one-page memo (To/ From/ Date/ Subject, recommendation, costs/ vendors, justification) (3)", 3)],
       """MEMORANDUM
To: Mr. Choki Dhendup, CEO, Choki Handicrafts Pvt. Ltd.  From: IT consultant  Subject: Web server purchase recommendation
1. Expected load. Each visit downloads about 50 pages x 2 MB = 100 MB. Visits grow from 6,000 in month 1 to about 6,000 x 1.2^23 = 397,500 in month 24 - about 2.35 million visits in two years. In month 24 the site would send about 40 TB of data, and 1,000 visitors at once each pulling 100 MB in a 10-minute visit need roughly 1.3 Gbps. Page sizes must therefore be cut (compressed and thumbnail images, caching) and a content delivery network (CDN) or good hosting bandwidth used; the server itself must handle 1,000 concurrent sessions.
2. Server specification (two-year life):
- Processor: server-class multi-core CPU(s), e.g. two quad-core or one 8-core Intel Xeon/ AMD Opteron at 2 GHz or more.
- RAM: at least 16-32 GB ECC memory (more if the database runs on the same machine).
- Storage: 500 GB catalogue + 100 GB DBMS + 2 GB shopping cart = 602 GB, plus OS, logs, orders and growth: about 2 TB usable on hardware RAID (RAID 1 or 10) with hot-swap disks, plus an external backup device or online backup.
- Other: rack-mounted server with redundant power supplies, two gigabit network cards, remote management, a UPS and a 3-year next-business-day warranty. Suitable models: Dell PowerEdge, HP ProLiant, Sun/ Oracle or IBM x-series servers (Apple and Acer offer fewer server options). If the budget is tight, renting a dedicated or cloud server from a hosting company is cheaper and easier to scale.
3. Security software: server anti-virus/ anti-malware (e.g. a business endpoint security suite or ClamAV on Linux), host firewall plus a hardware firewall, anti-spam filtering for the company mail, an SSL/ TLS certificate for the shopping cart and payments (PCI DSS), intrusion detection, regular security patches, and automated daily backups.
Recommendation: buy one mid-range rack server as above (or lease an equivalent hosted server), optimise the page sizes and use a CDN, and review capacity every six months as traffic grows."""),
    it("2. Consider the advantages and disadvantages of each major operating system that Choki might use on the new web server computer. In a one-page memorandum to Choki, make a specific recommendation and support it with facts and a logical argument. If you do not believe that one operating system is clearly superior for this application, explain why.", 15,
       [("Linux (e.g. Ubuntu Server, Red Hat/ CentOS): free/ low cost, stable, secure, efficient, huge open-source web stack (LAMP); needs Linux skills/ command line, support varies (4)", 4),
        ("Windows Server: familiar GUI, easy administration, IIS and .NET/ SQL Server integration, vendor support; licence costs, more frequent patching/ malware target, more resources (4)", 4),
        ("Unix/ others (Solaris, BSD, macOS Server): reliable but costly hardware/ skills or limited support (2)", 2),
        ("Specific, justified recommendation in memo format (e.g. Linux for low cost and the LAMP shopping-cart stack, or Windows if the cart/ DBMS needs it); notes that the choice depends on the software and skills (5)", 5)],
       """MEMORANDUM - Operating system for the web server
Options:
1. Linux (Ubuntu Server, Red Hat Enterprise Linux/ CentOS, Debian): free or low-cost, very stable and secure, efficient on modest hardware, runs the most popular web stack (Linux, Apache/ Nginx, MySQL/ PostgreSQL, PHP - LAMP) and most open-source shopping carts. Disadvantages: needs staff or a contractor with Linux skills; paid support only with commercial versions.
2. Microsoft Windows Server: familiar graphical tools, easy administration for Windows users, integrates with IIS, ASP.NET and SQL Server, and has strong vendor support. Disadvantages: licence costs (server and client access), heavier on resources, a frequent target of malware, needs regular patching and reboots.
3. Unix and others (Oracle Solaris, FreeBSD, macOS Server): very reliable, but Solaris needs costly hardware and skills, FreeBSD has a smaller support base, and macOS Server has limited server hardware and software choice.
Recommendation: Linux (e.g. Ubuntu Server LTS or Red Hat/ CentOS). It has no or low licence cost - important because Choki does not want to spend more than necessary for two years - it is stable and secure for a public e-commerce site, and the shopping cart, database and web server software he needs are all available free for it. The local designer and a hosting company can provide support. Windows Server would be the better choice only if the chosen shopping-cart or database software runs only on Windows; in that case the choice of application should drive the choice of OS."""),
    it("3. Consider the advantages and disadvantages of each major web server software package for accomplishing Choki's goals for this site. In a one-page memorandum to Choki, make a specific recommendation regarding which web server software package he should use, and explain your reasons.", 15,
       [("Apache HTTP Server: free, open source, runs on all OSs, most widely used, many modules (PHP, SSL, rewrite), large community; can use more memory under very high concurrency (4)", 4),
        ("Microsoft IIS: built into Windows Server, GUI management, best for ASP.NET; Windows only, licence cost via Windows (3)", 3),
        ("Nginx/ others (lighttpd, Sun Java System/ Oracle iPlanet): Nginx free, very fast for static files and many concurrent connections, good reverse proxy; fewer modules/ different configuration (3)", 3),
        ("Specific, justified recommendation in memo form consistent with the OS choice and goals (low cost, 1000 concurrent visitors, image-heavy pages, shopping cart, SSL) (5)", 5)],
       """MEMORANDUM - Web server software
Options:
1. Apache HTTP Server: free and open source, runs on Linux, Windows and Unix, the most widely used web server with a large community, many modules (PHP, SSL/ TLS, URL rewriting, caching) and support from almost all shopping-cart software. Disadvantage: with its classic process model it uses more memory per connection under very heavy concurrent load (tuning or the event module helps).
2. Microsoft Internet Information Services (IIS): included with Windows Server, easy graphical management, integrates with ASP.NET and Active Directory, good vendor support. Disadvantages: runs only on Windows, so it carries Windows licence costs, and fewer PHP-based carts are designed for it.
3. Nginx: free, very fast and light, excellent at serving large static files (images) and handling thousands of concurrent connections, and widely used as a reverse proxy/ cache in front of Apache. Disadvantages: fewer modules and a different configuration style; dynamic PHP needs a separate PHP-FPM process.
(Others such as lighttpd or Oracle iPlanet are less common and have smaller support communities.)
Recommendation: on the recommended Linux server, use Apache with PHP and SSL for the shopping cart and dynamic pages, with Nginx (or a CDN) in front to serve the many large catalogue images and handle the peak of 1,000 visitors at once. All are free, which keeps the two-year cost low, they are well supported by open-source carts, and the set-up can grow when the site is upgraded. If Windows Server is chosen instead, IIS is the natural choice."""),
])

PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions (6 questions)", "type": "short_answer", "count": 1, "marks_each": 20, "answer_any": None},
    {"title": "Section B: Case study (answer either Case I or Case II)", "type": "passage", "count": 2, "marks_each": 50, "answer_any": 1},
]
