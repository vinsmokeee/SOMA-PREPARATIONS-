"""ME Technical Paper III (Subject Specialisation Paper), ICT, BCSE 2011 (IT 3 Years) - real paper (RCSC PDF with a text
layer; exam date 30 October 2011). All 9 of 9 pages present; questions taken from the text layer and checked against the
page images (short answer 2 tables). In 2011 RCSC set two ICT papers, 'IT 3 Years' (this module, group tag ict3y2011, own
batch name) and 'IT 4 Years' (me_technical3_ict_2011.py, group tag ict2011); they share no questions.
Same layout as the 2025 ICT paper (the latest): Part II short answers totalling 20 marks, kept together as one group. The
2011 paper has 4 short answers x 5 = 20: kept. Printed as unlettered two-part questions; lettered a), b) with marks split by
Claude (1: 2 + 3; 2: 1 + 4; 3: 2 + 3; 4: 4 + 1).
Section B re-layout (repeats dropped, so each case is re-marked to 50):
- Case I (ChogJur University) printed 1) 10, 2) 10, 3a) 5, 3b) 5, 4) 10, 5a) 5, 5b) 5. Question 4 (referential integrity:
  meaning, advantages, how to apply it) is a repeat and is left out; the rest are re-marked 1) 12, 2) 12, 3) (i) 6 + (ii) 6,
  4) (was 5) (i) 7 + (ii) 7 = 50.
- Case II (Ministry X network) printed five questions of 10. Question 5 (how TCP achieves reliable, connection-oriented
  transmission) is a repeat and is left out; the rest are re-marked 12 + 13 + 12 + 13 = 50.
The lettered sub-parts inside a case question are written (i), (ii).
Repeats (already live for ICT; recorded as 2011 appearances, NOT loaded and NOT padded): MCQ 12 (an object is an instance
of a class = live 2020 MCQ '____ represents a particular instance of a class in OOP', same fact asked the other way),
MCQ 18 (all are RDBMS EXCEPT ASP.Net = live 2012 IT 3 Years MCQ 19, same options), MCQ 26 (tracert counts the hops to a
destination = live 2018 MCQ 'What command is used in order to find the number of hops between the routers?'), Case I
question 4 (= live 2012 IT 4 Years Case I question 5 'What do you mean by a referential integrity constraint in databases?
What are some advantages ...'), Case II question 5 (= live 2012 IT 4 Years short answer 2 'TCP is said to be a
connection-oriented, reliable data transmission protocol ...'). Part I therefore has 27 MCQs here (25 real + 2 new).
Kept although similar: MCQ 8 (SRS documents requirements analysis) - the only similar live item is the Claude-written 2013
new MCQ N6, so the real RCSC item is kept; MCQ 15 (DDL does all EXCEPT retrieve data; live 2023 MCQ asks which command
is not DDL); MCQ 21 (proxy server defined; live 2018 MCQ asks what a proxy keeps copies of); MCQ 22 (cloud computing as
an MCQ; the live item is a short-answer part 'What is cloud computing?'); Case I question 3 (i) (DDL meaning + create two
tables of this case; the live 2012 IT 3 Years part asks three DDL statements for a different case).
Replaced by new MCQs (marked new):
- 17 (a weak entity is one that does not have a super key/ primary key/ candidate key/ all of the above: a weak entity has
  no key of its own attributes, so b, c and d can all be argued) -> N1 (how a weak entity is identified).
- 27 (where the control unit looks for the address of the next instruction: the answer is the program counter, which is
  not among the options MAR, IR, MBR, ACC) -> N2 (program counter).
Small fixes: MCQ 2 'Link Control Layer (LCC)' -> 'Logical Link Control (LLC)'; MCQ 16 'Boyce Coded' -> 'Boyce-Codd';
MCQ 13/ 14 code typed as printed (C# syntax, 'Public' -> 'public'); Case I '10.000 students' -> '10,000 students',
'B.A. B.S., BTech.Ph.D.' -> 'B.A., B.S., B.Tech., Ph.D.'; Case II 'network equipments' -> 'network equipment',
'Department of Finance, Revenue Generation' kept as printed.
Keys checked by working: MCQ 30 (x = -1 ... 4 hit 'continue'; at x = 5 'break' runs before printf, so 'happy' is printed 0
times). MCQ 29 keyed <stdlib.h>, the standard C header (malloc.h is non-standard).
Case II question 2 asks whether Bhutan has a WAN: the model names the Thimphu Wide Area Network (TWAN) and today's
Government Network (GovNet) on the national fibre backbone (GovTech, 'Thimphu-Wide Area Network',
https://tech.gov.bt/thimphu-wide-area-network; GovTech IRU ToR, https://tech.gov.bt/sites/default/files/attachments/TOR_Bhutan_GovTech_IRU.docx%20%281%29%20%281%29.pdf)
- FLAGGED for an expert to confirm the details.
Drawing answers: short answer 3 (three-tier diagram); Case I questions 1 (E-R diagram) and 4 (ii) (diagram); Case II
questions 2 (LAN layout), 3 (IP addresses on the layout) and 4 (connection diagrams).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1"
GROUP_TAG = "ict3y2011"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "ict"
ADDS_TO_PAPER = True  # 2025 is the latest ICT paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "ICT"
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]

MCQ = r"""[
{"n": 1, "stem": "Which of the following is the correct order of layers in the OSI model?", "opts": ["Application, Presentation, Session, Transport, Network, Data Link, Physical", "Physical, Transport, Data Link, Presentation, Application, Internet", "Presentation, Session, Transport, Physical, Application, UDP, Network", "Sockets Layer, Internet Layer, Communications Layer, Application Layer"]},
{"n": 2, "stem": "The ______ layer has the Media Access Control (MAC) and Logical Link Control (LLC) sublayers.", "opts": ["Presentation", "Transport", "Data Link", "Internet"]},
{"n": 3, "stem": "The Transmission Control Protocol of the Internet Protocol Suite is a", "opts": ["Data encryption standard", "Connection-oriented protocol", "Connectionless protocol", "None of the above"]},
{"n": 4, "stem": "UDP can be used for all of the following EXCEPT", "opts": ["Voice over IP", "Video conference", "Viewing someone on a webcam over the Internet", "Updating a staff profile over the Internet to a backend database"]},
{"n": 5, "stem": "10.10.1.2 is a ______ private IP address.", "opts": ["Class E", "Class D", "Class A", "Class B"]},
{"n": 6, "stem": "Which of the following is NOT true about the Waterfall model of software engineering?", "opts": ["The completeness criteria of every SDLC stage are clearly defined", "It discourages revisiting and revising any prior phase once it is complete", "It is not a flexible model", "It is an iterative model"]},
{"n": 7, "stem": "'Implementation' is the SDLC phase during which", "opts": ["The software development work is presented to the company boss", "Software is tested for defects", "Software engineers program the software", "Software gets used by end users"]},
{"n": 8, "stem": "The Software Requirements Specification (SRS) is an artifact produced to document", "opts": ["Software deployment", "Implementation and coding", "Requirements analysis", "User acceptance testing"]},
{"n": 9, "stem": "Which of the following is NOT true about white box testing?", "opts": ["It tests the internal workings of an application", "It can be used in unit testing to test paths within a unit", "It can uncover all missing requirements", "It tests all conditional statements in a function"]},
{"n": 10, "stem": "Regression testing of software is done to", "opts": ["Ensure that a change in the program, after fixing a bug, did not result in any new bugs", "Ensure that the software development is completed on time", "Find out the stress threshold of the software", "None of the above"]},
{"n": 11, "stem": "Object-oriented programming is a", "opts": ["High-level programming language", "Low-level programming language", "Programming paradigm that simulates real-life scenarios", "Procedural programming language"]},
{"n": 13, "stem": "The following code snippet is a case of:\npublic class Car { }\npublic class Alto : Car { }", "opts": ["Polymorphism", "Inheritance", "Early binding", "None of the above"]},
{"n": 14, "stem": "The following code snippet is a case of:\npublic class ErrorLog {\n    public void DisplayError(Exception e) { }\n    public bool DisplayError(Exception e, string errorMessage) { }\n}", "opts": ["Method overloading", "Method overriding", "Operator overloading", "Inheritance"]},
{"n": 15, "stem": "Data Definition Language (DDL) does all of the following EXCEPT", "opts": ["Create tables, files, databases and data dictionaries", "Define integrity constraints on various tables", "Define security and authorization information of each table", "Retrieve information from the database"]},
{"n": 16, "stem": "When every non-key column of a relation in a relational database is non-transitively and fully dependent upon its primary key, the relation is said to be in", "opts": ["Boyce-Codd normal form", "1NF", "3NF", "None of the above"]},
{"n": 19, "stem": "A ______ in a SQL query outputs ONLY the matching records of its input tables in the resulting table.", "opts": ["Left outer join", "Right outer join", "Inner join", "Circular join"]},
{"n": 20, "stem": "XML stands for", "opts": ["External mail language", "Extensible markup language", "Exactly marked language", "External markup link"]},
{"n": 21, "stem": "A server on a local area network that caches web pages, filters web traffic and relays requests to external web services on behalf of client systems is called a", "opts": ["Web server", "Backup server", "Database server", "Proxy server"]},
{"n": 22, "stem": "______ is a way of IT service delivery whereby shared hardware and software resources are made available as services on the Internet, providing access to advanced software applications and high-end networks of server computers. (Hint: Amazon EC2 and Google Apps)", "opts": ["Joint computing", "Cloud computing", "Sun computing", "All of the above"]},
{"n": 23, "stem": "MVC architecture in system development stands for", "opts": ["Minimum View Control", "Model View Controller", "Middle View Component", "None of the above"]},
{"n": 24, "stem": "In the OSI model, HTTP is an example of a layer ______ protocol.", "opts": ["2", "4", "5", "7"]},
{"n": 25, "stem": "The default port number for the Simple Mail Transfer Protocol (SMTP) is", "opts": ["110", "2030", "450", "25"]},
{"n": 28, "stem": "In which gate is the output LOW whenever one or more inputs are zero?", "opts": ["OR gate", "NAND gate", "XOR gate", "AND gate"]},
{"n": 29, "stem": "Which header file should be included to use functions like malloc() and calloc() in C?", "opts": ["<stdlib.h>", "<stdio.h>", "<malloc.h>", "<math.h>"]},
{"n": 30, "stem": "How many times does the word \"happy\" get printed by the following C program?\n#include <stdio.h>\nint main()\n{\n    int x;\n    for (x = -1; x <= 10; x++)\n    {\n        if (x < 5)\n            continue;\n        else\n            break;\n        printf(\"happy\");\n    }\n    return 0;\n}", "opts": ["Infinite", "4", "0", "11"]}
]"""
KEY = {
    1: ("a", "Top to bottom the OSI layers are Application, Presentation, Session, Transport, Network, Data Link and Physical."),
    2: ("c", "IEEE divides the data link layer into the MAC sublayer (media access, MAC addresses) and the LLC sublayer (link to the network layer)."),
    3: ("b", "TCP sets up a connection (three-way handshake) before sending data and delivers it reliably and in order."),
    4: ("d", "Database updates need every byte delivered correctly, so they use TCP; VoIP, video calls and webcams tolerate loss and use UDP."),
    5: ("c", "10.0.0.0/8 is the class A private range (RFC 1918); class D is multicast and class E experimental."),
    6: ("d", "The Waterfall model is linear and sequential, not iterative; its phases have clear completion criteria and it resists going back."),
    7: ("c", "In the implementation (coding) phase the design is turned into program code."),
    8: ("c", "The SRS records the functional and non-functional requirements found during requirements analysis."),
    9: ("c", "White box testing checks the code that exists; it cannot reveal requirements that were never implemented (black box testing against the specification does that)."),
    10: ("a", "Regression testing re-runs earlier tests after a change or bug fix to make sure nothing that worked before has broken."),
    11: ("c", "OOP is a programming paradigm that models a problem as interacting objects (with data and behaviour), as in real life; it is not itself a language."),
    13: ("b", "Alto : Car means class Alto derives from (inherits) Car."),
    14: ("a", "Two methods with the same name in one class but different parameter lists: method overloading."),
    15: ("d", "Retrieving data (SELECT) is data manipulation/ query language; DDL creates and alters structures, constraints and authorisation details."),
    16: ("c", "Full functional dependency on the key gives 2NF, and no transitive dependency gives 3NF."),
    19: ("c", "An inner join returns only the rows that match in both tables; outer joins also keep unmatched rows."),
    20: ("b", "XML is the eXtensible Markup Language."),
    21: ("d", "A proxy server acts for clients: it forwards their requests, caches pages and filters traffic."),
    22: ("b", "Cloud computing delivers shared computing resources (IaaS, PaaS, SaaS) as services over the Internet, e.g. Amazon EC2 and Google Apps."),
    23: ("b", "MVC = Model-View-Controller: the model holds data and logic, the view shows it and the controller handles input."),
    24: ("d", "HTTP is an application-layer protocol: layer 7 of the OSI model."),
    25: ("d", "SMTP uses TCP port 25 (587 for client submission); 110 is POP3."),
    28: ("d", "An AND gate outputs 1 only when all inputs are 1, so any 0 input gives a LOW output."),
    29: ("a", "malloc(), calloc(), realloc() and free() are declared in the standard header <stdlib.h>."),
    30: ("c", "For x = -1 to 4 'continue' skips the rest; at x = 5 'break' leaves the loop before printf, so 'happy' is never printed."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "In E-R modelling, a weak entity is identified by",
            ["Its partial key (discriminator) together with the primary key of its identifying (owner) entity",
             "Its own primary key only",
             "A surrogate key generated by the database",
             "Any foreign key in the table"], "a",
            "A weak entity has no key of its own attributes; it is identified through its owner entity (identifying relationship) plus its partial key, e.g. Dependent (employee_id, dependent_name)."),
    new_mcq(2, T, "Which CPU register holds the address of the next instruction to be fetched?",
            ["Program Counter (PC)", "Instruction Register (IR)", "Memory Buffer Register (MBR)", "Accumulator (ACC)"], "a",
            "The program counter holds the address of the next instruction; it is copied to the MAR at the start of each fetch and then incremented. The IR holds the instruction being executed."),
]
SA = [
    ("""Answer the following on web services.
a) What is a web service? (2 marks)
b) Explain the use of web services with the help of an example. (3 marks)""", 5,
     [("a) A software component/ application function made available over the network (HTTP) through a standard interface, so that different applications on different platforms can exchange data machine-to-machine; SOAP/ WSDL/ UDDI with XML or REST with JSON (2)", 2),
      ("b) Uses: interoperability between systems in different languages/ platforms, reuse of services, integration of government/ business systems (1)", 1),
      ("b) A clear example described with request and response, e.g. a payment gateway, a citizen-ID verification service called by other agencies' systems, a weather or exchange-rate service (2)", 2)],
     """a) A web service is a software function made available over a network (normally the Internet, using HTTP/ HTTPS) through a standard, platform-independent interface, so that one application can call another and exchange data machine-to-machine. Classic (SOAP) web services describe their interface in WSDL, exchange XML messages in SOAP envelopes and can be listed in UDDI registries; RESTful web services expose resources through URLs and usually exchange JSON.
b) Uses: they let systems written in different languages and running on different platforms work together (interoperability); a function written once can be reused by many applications; and organisations can integrate their systems without sharing databases directly.
Example: a census (citizen-ID) office exposes a web service GetCitizenDetails(CID). The licensing system of another ministry sends a request with the CID over HTTPS and receives the person's name, date of birth and address in XML/ JSON, so the officer does not retype the data and the details are always up to date. Other examples: an online shop calling a bank's payment-gateway service, or a website showing exchange rates from a central bank's service."""),
    ("""Answer the following on stored procedures, using the tables below.
Employee (CID, Name, Age, Gender): (001, Dorji, 23, Male); (002, Pema, 25, Female); (003, Dorji, 56, Male)
Payment (CID, Payment, Date): (001, 2000, 01/02/2001); (001, 2000, 01/03/2001); (002, 3000, 01/02/2001); (002, 3000, 01/03/2001); (001, 2000, 01/02/2009); (002, 2000, 01/02/2008)
a) What is a stored procedure in a database? (1 mark)
b) Write a stored procedure that accepts CID as a parameter and lists the names of employees with the sum of payments made in the year 2001. (4 marks)""", 5,
     [("a) A named, precompiled set of SQL statements stored in the database and executed by a call, with parameters (1)", 1),
      ("b) CREATE PROCEDURE with an input parameter for CID (1)", 1),
      ("b) Join (or subquery) of Employee and Payment on CID, filtered by the parameter (1)", 1),
      ("b) Year 2001 filter (YEAR(Date) = 2001 or a date range) (1)", 1),
      ("b) SUM(Payment) with GROUP BY name/ CID; correct syntax and a call example (1)", 1)],
     """a) A stored procedure is a named group of SQL statements (with optional parameters, variables and control flow) that is compiled and stored in the database and run by calling its name. It reduces network traffic, can be reused by many applications, improves security (users get EXECUTE rights instead of table rights) and keeps business logic in one place.
b) (MySQL syntax; Date is quoted because it is a keyword)
DELIMITER //
CREATE PROCEDURE GetPayments2001 (IN p_cid CHAR(3))
BEGIN
  SELECT e.Name, SUM(p.Payment) AS Total_2001
  FROM Employee e
  JOIN Payment p ON p.CID = e.CID
  WHERE e.CID = p_cid
    AND YEAR(p.`Date`) = 2001
  GROUP BY e.CID, e.Name;
END //
DELIMITER ;
CALL GetPayments2001('001');   -- returns Dorji, 4000 ('002' returns Pema, 6000)
(SQL Server equivalent: CREATE PROCEDURE GetPayments2001 @cid CHAR(3) AS SELECT e.Name, SUM(p.Payment) AS Total_2001 FROM Employee e JOIN Payment p ON p.CID = e.CID WHERE e.CID = @cid AND YEAR(p.[Date]) = 2001 GROUP BY e.CID, e.Name; then EXEC GetPayments2001 '001';)"""),
    ("""Answer the following on web application architecture.
a) What do you mean by three-tier architecture in web application development? (2 marks)
b) Explain it with the help of a diagram. (3 marks)""", 5,
     [("a) The application is split into three logical (and often physical) layers: presentation, application/ business logic and data, each with its own role, communicating only with the next layer (2)", 2),
      ("b) Diagram: client browser (presentation: HTML/ CSS/ JS) <-> web/ application server (business logic: PHP, Java, .NET) <-> database server (data: MySQL, Oracle); arrows for HTTP requests/ responses and SQL queries/ results (2)", 2),
      ("b) Advantages: separation of concerns, scalability, security (database not exposed to clients), easier maintenance (1)", 1)],
     """a) Three-tier architecture divides a web application into three layers that can run on separate machines:
1. Presentation tier - the user interface in the web browser (HTML, CSS, JavaScript), which shows data and collects input.
2. Application (business logic/ middle) tier - the web/ application server (e.g. PHP, Java EE, ASP.NET, Node.js) that processes requests, applies business rules and talks to the database.
3. Data tier - the database server (e.g. MySQL, PostgreSQL, Oracle) that stores and retrieves the data.
Each tier talks only to the next one.
b) Diagram: [Client PC with browser] --HTTP/HTTPS request--> [Web/ application server: business logic] --SQL query--> [Database server] and the results flowing back: database --result set--> application server --HTML/JSON page--> browser. A firewall is often drawn between the Internet and the web server and between the web server and the database.
Advantages: each tier can be developed, changed and scaled separately (e.g. add more web servers); security is better because clients never connect to the database directly; and maintenance and reuse are easier."""),
    ("""Answer the following on the software development life cycle (SDLC).
a) What are the basic stages in a software development life cycle? Explain each of them briefly. (4 marks)
b) Name a few software development models. (1 mark)""", 5,
     [("a) Planning/ feasibility study and requirements analysis (SRS) explained (1)", 1),
      ("a) Design (architecture, database, interface) explained (1)", 1),
      ("a) Implementation/ coding and testing (unit, integration, system, acceptance) explained (1)", 1),
      ("a) Deployment/ installation and maintenance explained (1)", 1),
      ("b) Any three models: Waterfall, V-model, iterative/ incremental, spiral, prototyping, RAD, Agile (Scrum) (1)", 1)],
     """a) Stages of the SDLC:
1. Planning and feasibility - define the problem, scope, costs and benefits, and decide whether the project is feasible (technical, economic, operational).
2. Requirements analysis - study users' needs and record functional and non-functional requirements in the Software Requirements Specification (SRS).
3. Design - plan the architecture, modules, database, user interfaces and security (high-level and detailed design).
4. Implementation (coding) - programmers write the code according to the design.
5. Testing - unit, integration, system and user acceptance testing to find and fix defects and check that the requirements are met.
6. Deployment - install the system, convert data, train users and change over (direct, parallel, pilot or phased).
7. Maintenance - correct errors, adapt to changes and improve the system during its life.
b) Models: Waterfall, V-model, iterative and incremental model, spiral model, prototyping model, Rapid Application Development (RAD) and Agile methods such as Scrum."""),
]
for i, (s, mk, kp, mod) in enumerate(SA):
    Q.append(dict(key=f"S{i + 1}", real=True, type="short_answer", marks=mk, topic=T, group="me-technical-3-ict3y2011-part2", pos=i + 1,
                  stem=f"Part II, question {i + 1}. {s}", key_points=kp, model=mod, issues=(DRAW if i == 2 else [])))

C1 = """Case I: ChogJur University database
ChogJur University is a highly reputed medium-sized university of about 10,000 students. The following describes how the university manages its courses. The university offers its courses on a semester system.
The university keeps track of each student's name, student number, citizenship identity number, current address, phone number, permanent address, date of birth, sex, class (newcomer, old), major department, minor department (if any) and degree programme (B.A., B.S., B.Tech., Ph.D.). Some other applications of the university need to refer to the dzongkhag, gewog and village of the student's permanent address and to the student's last name. Both the citizenship identity number and the student number are unique for each student. All students will have at least a major department.
Each department is described by a name, department code, office number and office phone. Both the name and the code have unique values for each department.
Each course has a course name, description, course number, number of credits and offering department. The course number is unique for each course. Courses are broken into different sections.
Each section has an instructor, semester, year, course and section number. The section number distinguishes sections of the same course that are taught during the same semester; its value is an integer (1, 2, 3, ... up to the number of sections taught during each semester).
A grade report must be generated for each student that lists the section, letter grade and numeric grade (0, 1, 2, 3 or 4) for each student and calculates his or her average GPA.
The university plans to develop an online registration system so that overseas students can register online for different courses offered by the departments of the university. However, the university is wary of potential security threats to the database server and does not intend to make the server directly accessible to users over the Internet."""

C2 = """Case II: ICT infrastructure for Ministry X
Ministry X is a newly established, fairly large ministry with 100-plus employees at the headquarters in the capital city and 250 more employees in the districts. The ministry has the following five departments: Department of Human Resources, Department of Finance, Department of Planning, Department of Revenue Collection and Management, and Services Department.
The ministry is housed in a newly built large building. The ministry plans to establish a strong IT infrastructure. The capital city has a high-speed fibre optic Wide Area Network (WAN) backbone that connects all the other government agencies and corporations. Ministry X will also be connected to the WAN. A local area network (LAN) will be set up with a high-speed dedicated Internet connection.
The Departments of Finance, Revenue Generation and Human Resources will have their own information management systems bought off the shelf from third-party vendors. These systems have to be hosted on the ministry LAN for secure access by registered users (employees of the ministry) stationed in the districts.
Budget proposals from district offices will go to the Department of Finance, and revenue collection information will be updated into the information system of the Department of Revenue Collection. Therefore these two systems require secure connectivity from the district offices. The Human Resource Department system will only be used by HR personnel in the ministry at the headquarters.
The ministry will also have a website hosted to share information with the public, which need not have secure connectivity. All the employees, both in the ministry and the districts, will have an e-mail address with the ministry domain.
The ministry also wants to maintain a redundancy failover system outside the ministry building.
You have been recruited as the IT manager of Ministry X and assigned the task of developing a clear and concise proposal to establish the ICT infrastructure of the ministry, fulfilling the given requirements."""


def it(q, m, kp, mod): return (q, m, kp, mod)


Q += case(GROUP_TAG, 1, T, C1, issues=DRAW, items=[
    it("1. What is an Entity Relationship Diagram? Design an Entity Relationship diagram for the above case. Your E-R model must capture all aspects of the given case, such as attributes of entities, relationships and their cardinalities, multi-valued attributes, derived attributes, etc.", 12,
       [("Definition: a diagram of the data model showing entities, attributes, relationships and cardinalities (2)", 2),
        ("Entities with keys and attributes: Student (student_no, CID unique, name composite with last name, permanent address composite dzongkhag/ gewog/ village, current address, phone, DOB, sex, class, degree), Department (code, name unique, office no, office phone), Course (course_no, name, description, credits), Section (weak: section_no, semester, year, instructor) (4)", 4),
        ("Relationships and cardinalities: Student MAJORS IN Department (N:1, total), MINORS IN (N:0..1); Department OFFERS Course (1:N); Course HAS Section (1:N, identifying); Student ENROLS IN/ GRADE Section (M:N with letter grade, numeric grade) (4)", 4),
        ("Special attributes shown: composite (name, address), multi-valued (phone if several), derived (GPA, age), unique keys (2)", 2)],
       """An Entity Relationship Diagram (ERD) is a graphical model of the data of a system: it shows the entities (things about which data are stored), their attributes, the relationships between entities and the cardinality/ participation constraints. It is drawn in the design phase and later mapped to tables.
Entities and attributes (keys underlined in the drawing):
- STUDENT: student_no (key), cid (unique, alternate key), name (composite: first_name, last_name), current_address, permanent_address (composite: village, gewog, dzongkhag), phone (multi-valued if a student has several numbers), date_of_birth, age (derived from date of birth), sex, class (newcomer/ old), degree_programme, GPA (derived from the grades).
- DEPARTMENT: dept_code (key), dept_name (unique), office_number, office_phone.
- COURSE: course_no (key), course_name, description, credits.
- SECTION: weak entity identified by course_no + semester + year + section_no; attribute instructor.
Relationships:
- STUDENT - MAJORS_IN - DEPARTMENT: many-to-one, total participation of STUDENT (every student has a major).
- STUDENT - MINORS_IN - DEPARTMENT: many-to-one, partial (0 or 1 minor).
- DEPARTMENT - OFFERS - COURSE: one-to-many, total participation of COURSE.
- COURSE - HAS - SECTION: one-to-many identifying relationship (double diamond), SECTION total.
- STUDENT - ENROLS_IN (GRADE_REPORT) - SECTION: many-to-many with attributes letter_grade and numeric_grade (0-4).
Drawing: rectangles for entities (double rectangle for SECTION), ovals for attributes (double oval for multi-valued phone, dashed oval for derived GPA and age, composite ovals for name and address), diamonds for relationships with 1/ N/ M labels and double lines for total participation."""),
    it("2. What does it mean when a database is said to be in third normal form? Based on your E-R model, design table schemas with appropriate data types for the columns identified. Your table design must be in third normal form.", 12,
       [("3NF meaning: in 2NF (1NF + no partial dependency on part of a key) and no transitive dependency - every non-key attribute depends on the key, the whole key and nothing but the key (3)", 3),
        ("Tables with keys and data types: Department, Student (with FKs major/ minor dept), StudentPhone (if multi-valued), Course (FK dept), Section (composite key, FK course), Enrolment/ Grade (FK student + section key) (7)", 7),
        ("Derived GPA not stored (computed by query/ view); design justified as 3NF (2)", 2)],
       """A relation is in third normal form (3NF) when it is in 2NF (atomic values, and no non-key attribute depends on only part of a composite key) and no non-key attribute depends transitively on the key through another non-key attribute - every non-key attribute depends on the key, the whole key and nothing but the key.
Table schemas (PK = primary key, FK = foreign key):
Department (dept_code CHAR(5) PK, dept_name VARCHAR(60) UNIQUE NOT NULL, office_no VARCHAR(10), office_phone VARCHAR(15))
Student (student_no CHAR(10) PK, cid CHAR(11) UNIQUE NOT NULL, first_name VARCHAR(40), last_name VARCHAR(40), current_address VARCHAR(150), perm_village VARCHAR(50), perm_gewog VARCHAR(50), perm_dzongkhag VARCHAR(50), date_of_birth DATE, sex CHAR(1), class VARCHAR(10) CHECK (class IN ('newcomer','old')), degree_programme VARCHAR(10), major_dept CHAR(5) NOT NULL FK -> Department, minor_dept CHAR(5) NULL FK -> Department)
StudentPhone (student_no CHAR(10) FK -> Student, phone VARCHAR(15), PK (student_no, phone)) - only if a student can have several numbers
Course (course_no CHAR(8) PK, course_name VARCHAR(80), description TEXT, credits SMALLINT, dept_code CHAR(5) FK -> Department)
Section (course_no CHAR(8) FK -> Course, semester VARCHAR(10), year SMALLINT, section_no SMALLINT, instructor VARCHAR(60), PK (course_no, semester, year, section_no))
Enrolment (student_no CHAR(10) FK -> Student, course_no, semester, year, section_no (FK -> Section), letter_grade CHAR(2), numeric_grade SMALLINT CHECK (numeric_grade BETWEEN 0 AND 4), PK (student_no, course_no, semester, year, section_no))
The GPA is derived (average of numeric grades, weighted by credits) and is calculated by a query or view, not stored. Each table has only attributes that depend on its whole key, with no transitive dependencies (e.g. department details are not repeated in Student), so the design is in 3NF."""),
    it("""3. Answer the following.
(i) What do you mean by data definition language in SQL? Write SQL statements to create any two tables identified in question 2. (6 marks)
(ii) What is a weak entity? Is there any weak entity in your E-R model? (6 marks)""", 12,
       [("(i) DDL: the part of SQL that defines and changes database structures - CREATE, ALTER, DROP, TRUNCATE, constraints (2)", 2),
        ("(i) Two correct CREATE TABLE statements with data types, PRIMARY KEY, FOREIGN KEY/ UNIQUE/ CHECK constraints (4)", 4),
        ("(ii) Weak entity: cannot be identified by its own attributes; depends on an owner entity through an identifying relationship, key = owner's key + partial key; total participation (3)", 3),
        ("(ii) Yes: SECTION (identified by course_no + semester + year + section_no), with reason; (StudentPhone/ Enrolment may also be argued) (3)", 3)],
       """(i) Data Definition Language (DDL) is the part of SQL used to define and change the structure of the database: CREATE (database, table, view, index), ALTER, DROP and TRUNCATE, together with the constraints (PRIMARY KEY, FOREIGN KEY, UNIQUE, CHECK, NOT NULL).
CREATE TABLE Department (
  dept_code    CHAR(5)     PRIMARY KEY,
  dept_name    VARCHAR(60) NOT NULL UNIQUE,
  office_no    VARCHAR(10),
  office_phone VARCHAR(15)
);
CREATE TABLE Section (
  course_no  CHAR(8)     NOT NULL REFERENCES Course(course_no),
  semester   VARCHAR(10) NOT NULL,
  year       SMALLINT    NOT NULL,
  section_no SMALLINT    NOT NULL CHECK (section_no >= 1),
  instructor VARCHAR(60),
  PRIMARY KEY (course_no, semester, year, section_no)
);
(ii) A weak entity is an entity that cannot be uniquely identified by its own attributes. It depends on an owner (strong) entity through an identifying relationship; its key is the owner's key plus its own partial key (discriminator), and it has total participation in that relationship. It is drawn as a double rectangle with a double diamond.
Yes - SECTION is a weak entity in this model: a section number (1, 2, 3, ...) only distinguishes sections of the same course in the same semester and year, so a section is identified by course_no + semester + year + section_no, and a section cannot exist without its course."""),
    it("""4. Answer the following.
(i) What RDBMS solution will you use to implement the ChogJur University database, and why? Explain how you will design the system for the online course registration functionality, and mention the software tools you will use to develop it. (7 marks)
(ii) How can you share the university database information on the online registration page without exposing the physical database server on the Internet? Explain with the help of a diagram. (7 marks)""", 14,
       [("(i) RDBMS named with reasons (e.g. PostgreSQL/ MySQL: free, ACID, foreign keys, security, scalability, support; or Oracle/ SQL Server with licence) (2)", 2),
        ("(i) Design of online registration: student login/ authentication, course and section catalogue, registration with checks (prerequisites, clashes, seats), confirmation and fee payment, admin functions; three-tier web application (3)", 3),
        ("(i) Tools named: web framework/ language (PHP/ Laravel, Java, ASP.NET, Python/ Django), web server (Apache/ Nginx/ IIS), HTML/ CSS/ JavaScript, IDE, version control (2)", 2),
        ("(ii) Three-tier set-up: web/ application server in a DMZ behind the firewall; database server on the internal network, reachable only from the application server on the database port; users never connect to the database (4)", 4),
        ("(ii) Security measures and a labelled diagram: HTTPS/ TLS, firewall rules, least-privilege DB account, stored procedures/ parameterised queries against SQL injection, optional web services/ API or replicated read-only database (3)", 3)],
       """(i) RDBMS: PostgreSQL (or MySQL with InnoDB) - free and open source, full ACID transactions, foreign keys and CHECK constraints for the grade and section rules, good security (roles, encryption), proven scalability for 10,000 students, and wide skills and community support. (Oracle or Microsoft SQL Server are also suitable if the university already has licences and support.)
Design of the online registration function (a three-tier web application):
- Students (including overseas students) create an account or log in securely (HTTPS, strong passwords, e-mail verification).
- They browse the course catalogue and the sections offered for the semester (course, credits, instructor, timetable, seats).
- They select sections; the system checks prerequisites, timetable clashes, credit limits and available seats, then saves the enrolment in a transaction and sends a confirmation (and fee/ payment details).
- Staff use an admin module to open/ close registration, manage sections and approve requests; reports list enrolments per section.
Tools: PHP (Laravel) or Java (Spring) or ASP.NET or Python (Django) for the application; Apache/ Nginx (or IIS) web server; HTML5, CSS and JavaScript for the interface; an IDE such as VS Code/ Eclipse, Git for version control, and a test environment.
(ii) Use a three-tier architecture with a demilitarised zone (DMZ):
Internet users -> firewall -> web/ application server in the DMZ (HTTPS, port 443 only) -> internal firewall -> database server on the university's internal network.
The database server has a private IP address and is not reachable from the Internet; the internal firewall allows connections to the database port (e.g. 5432/ 3306) only from the application server. The application connects with a least-privilege account and uses parameterised queries or stored procedures (no SQL injection), and only the data needed are shown on the registration page. Alternatively the application calls a web service/ API on the inside, or reads from a replicated read-only copy.
Diagram: [Student browser] --HTTPS--> [Firewall] --> [Web/ application server (DMZ)] --SQL on internal port--> [Internal firewall] --> [Database server (internal LAN)]."""),
])

Q += case(GROUP_TAG, 2, T, C2, issues=DRAW, items=[
    it("1. List all the network equipment, servers, power supply requirements and other required items from the ISP, such as domain name registration, that may be required in setting up the LAN and that will incur cost to the ministry. Also describe the utility of the network equipment.", 12,
       [("Network equipment with their use: core/ distribution switch (L3), access switches (PoE), router/ WAN edge router, firewall/ UTM, wireless access points + controller, structured cabling (Cat6, fibre, patch panels, racks) (5)", 5),
        ("Servers: application servers for the Finance, Revenue and HR systems (or virtualisation hosts), mail server, web server (DMZ), DNS/ DHCP/ directory (AD), backup server/ storage (NAS/ SAN), VPN server (3)", 3),
        ("Power: UPS for servers and network racks, generator, surge protection, server-room air conditioning and earthing (2)", 2),
        ("ISP and other items: dedicated Internet leased line, WAN connection, domain name registration (.gov.bt), public IP addresses, SSL certificates, software licences, off-site failover site/ hosting (2)", 2)],
       """Network equipment (and its use):
- Core/ distribution switch (layer 3, fibre uplinks): connects all floors, routes between VLANs of the five departments.
- Access switches (PoE) on each floor: connect PCs, printers, IP phones and access points.
- Edge router: connects the ministry to the city WAN and the ISP.
- Firewall/ UTM (with VPN): protects the LAN and the DMZ, filters traffic and terminates VPNs from the districts.
- Wireless access points and controller: Wi-Fi for staff and meeting rooms.
- Structured cabling: Cat6 cables, fibre backbone between floors, patch panels, network racks.
Servers: application servers (or virtualisation hosts) for the Finance, Revenue and HR information systems; database server; mail server; web server in the DMZ; DNS, DHCP and directory/ authentication server (e.g. Active Directory/ LDAP); backup server and storage (NAS/ SAN); antivirus/ update server.
Power and environment: online UPS for the server room and network racks, a standby generator, surge protection and earthing, precision air conditioning and fire protection for the server room.
From the ISP and others: a dedicated Internet leased line with public IP addresses; the WAN connection; registration of the ministry domain (e.g. ministryx.gov.bt) and DNS hosting; SSL/ TLS certificates for the website and the systems; software licences (server OS, database, mail, antivirus); and the off-site failover facility (data-centre space or a hosted site) with a link to it."""),
    it("2. Draw a layout of the local area network, with clear labels, that exhaustively captures the specified requirements of the ministry. The ministry will also be connected to the city Wide Area Network (WAN). What is a WAN? Do we have a WAN set up in Bhutan?", 13,
       [("Labelled layout: ISP/ Internet and WAN links -> edge router -> firewall with DMZ (web, mail servers) -> core switch -> VLANs/ access switches per department/ floor; server farm (Finance, Revenue, HR systems, DNS/ DHCP/ AD, backup); VPN for districts; off-site failover link (7)", 7),
        ("WAN defined: a network covering a large geographical area (city, country), linking LANs through leased lines/ fibre/ MPLS/ public carriers (2)", 2),
        ("Bhutan: yes - the Thimphu Wide Area Network (TWAN) linking government agencies in Thimphu; today the Government Network (GovNet) on the national fibre backbone, run by GovTech (4)", 4)],
       """Layout (described): Internet (ISP leased line) and city WAN -> edge router -> firewall/ UTM with three zones:
- DMZ: public web server and mail server (and the VPN gateway).
- Server farm (internal): Finance system, Revenue system, HR system, database server, DNS/ DHCP/ directory server, backup server/ storage.
- LAN: layer-3 core switch -> access switches on each floor; VLANs for each department (HR, Finance, Planning, Revenue, Services) and for management, Wi-Fi access points and printers.
- A separate VPN path for district offices (site-to-site or remote access) reaching only the Finance and Revenue systems; the HR system is reachable only from the HR VLAN.
- A link (WAN or leased line) to the off-site failover/ disaster recovery site with replicated servers.
All devices are labelled, with the UPS shown for the server room.
A Wide Area Network (WAN) is a network that covers a large geographical area - a city, a country or more - and links many LANs using leased lines, optical fibre, MPLS or carrier networks; the Internet is the largest WAN.
Yes, Bhutan has a government WAN: the Thimphu Wide Area Network (TWAN) was built to link the ministries and agencies in Thimphu on a fibre backbone, and today the Government Network (GovNet), run by the Government Technology Agency (GovTech), connects government offices across the country over the national fibre backbone (laid along the power grid down to the gewogs)."""),
    it("3. The ministry will have about 100-plus computers on the LAN. What class of IP addressing scheme would you use, and why? On your network layout diagram, assign the servers and other network equipment appropriate IP addresses. Name the protocol used for automatically assigning IP addresses to systems on a local area network.", 12,
       [("Private addressing chosen with reason: e.g. class C 192.168.x.0/24 per VLAN (254 hosts each, enough for 100+ with growth) or class B 172.16.0.0/16 subnetted / class A 10.0.0.0/8 for many VLANs; NAT on the firewall for Internet access (4)", 4),
        ("Sensible plan of subnets/ VLANs with gateways, and static addresses for servers, router, firewall, switches, printers; DHCP range for PCs (5)", 5),
        ("DHCP (Dynamic Host Configuration Protocol) named (and how it works: DORA) (3)", 3)],
       """Choice: private (RFC 1918) addressing with NAT on the firewall. For about 100 computers a class C private network such as 192.168.10.0/24 (254 usable hosts) is enough, but because the ministry will grow and has five departments plus servers, I would use the class B private block 172.16.0.0/16 (or class C networks 192.168.x.0/24) divided into one /24 subnet per VLAN. This gives room for growth, separates departments for security and keeps broadcast domains small; public addresses are needed only for the web and mail servers in the DMZ.
Example plan:
- Servers VLAN 172.16.1.0/24: gateway 172.16.1.1; Finance system 172.16.1.10, Revenue system .11, HR system .12, database .13, DNS/ DHCP/ AD .14, backup .15.
- DMZ 172.16.100.0/24: web server 172.16.100.10, mail server .11 (with public IPs mapped by static NAT).
- Management 172.16.0.0/24: core switch 172.16.0.2, access switches .3-.10, firewall inside interface 172.16.0.1; edge router WAN/ ISP interfaces use the addresses given by the ISP/ WAN.
- Department VLANs: HR 172.16.10.0/24, Finance 172.16.20.0/24, Planning 172.16.30.0/24, Revenue 172.16.40.0/24, Services 172.16.50.0/24 (gateway .1, printers .5-.9 static, PCs from DHCP .50-.250).
Servers, network devices and printers get static addresses; user PCs get addresses automatically.
The protocol is DHCP (Dynamic Host Configuration Protocol): a client broadcasts DHCPDISCOVER, the server offers an address (OFFER), the client requests it (REQUEST) and the server acknowledges (ACK), also giving the subnet mask, gateway and DNS servers for a lease period."""),
    it("4. While the ministry website could be hosted for the general public, two other systems need secure access. Provide options for connecting the district offices to the ministry headquarters securely. Explain your options with the help of diagrams.", 13,
       [("Option 1: site-to-site IPsec VPN over the Internet between each district office router/ firewall and the HQ firewall - encrypted tunnel; cheap (3)", 3),
        ("Option 2: remote-access/ SSL VPN for individual users (VPN client or web portal) with authentication (2FA) (3)", 3),
        ("Option 3: private WAN/ leased line or MPLS VPN from the carrier (or the government network where it reaches the district) - private, reliable, costlier; HTTPS/ TLS on the applications in all options (3)", 3),
        ("Diagrams for the options with labels, plus access control: only Finance and Revenue systems reachable from district VLAN/ VPN group; HR system HQ-only (4)", 4)],
       """Option 1 - Site-to-site IPsec VPN over the Internet: each district office has a router/ firewall with an Internet connection; an encrypted IPsec tunnel is set up permanently to the firewall/ VPN gateway at headquarters. All users in the district office reach the Finance and Revenue systems as if on the LAN. Low cost, strong encryption; depends on Internet quality.
Diagram: [District LAN] - [District router/ firewall] - Internet - (IPsec tunnel) - [HQ firewall/ VPN gateway] - [Server VLAN: Finance, Revenue].
Option 2 - Remote-access VPN (IPsec client or SSL VPN portal): individual registered users connect from any location with a VPN client or browser, authenticate (username/ password plus a second factor or certificate) and get access only to the two systems. Good for few users or travelling staff.
Diagram: [User laptop with VPN client] - Internet - (SSL/ IPsec VPN) - [HQ VPN gateway] - [Finance/ Revenue servers].
Option 3 - Private WAN: a leased line or MPLS VPN service from a telecom carrier, or the government WAN/ GovNet where it reaches the districts, linking each district office to HQ without crossing the public Internet. More reliable and private but costlier.
Diagram: [District LAN] - [Router] - carrier MPLS/ government WAN - [HQ edge router] - [Firewall] - [Servers].
In all options the applications also use HTTPS (TLS) and individual logins, the firewall allows district traffic only to the Finance and Revenue systems (the HR system stays HQ-only), and logs are monitored. Recommendation: site-to-site IPsec VPN for each district office now, moving to the government WAN as it is extended, with remote-access VPN as a backup."""),
])

PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions (6 questions)", "type": "short_answer", "count": 1, "marks_each": 20, "answer_any": None},
    {"title": "Section B: Case study (answer either Case I or Case II)", "type": "passage", "count": 2, "marks_each": 50, "answer_any": 1},
]
