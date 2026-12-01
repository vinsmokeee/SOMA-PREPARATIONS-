"""ME Technical Paper III (Subject Specialisation Paper), ICT, BCSE 2020 - real paper (exam held in 2021; PDF sent by the
founder, 1 Dec 2026).
Same layout as the 2025 ICT paper (the latest): Part II short answers totalling 20 marks, kept together as one group
(as for 2021 and 2022). The 2020 paper has 4 short answers x 5 marks = 20: kept as printed. Section B: Case I printed
8/8/8/6/4/6/10 and Case II 2/5/2/5/3/5/10/10/5/3 (= 50 each); sub-parts a)-d) written as (i)-(iv).
Fixes to the PDF: MCQ 10 stem 'Which one of the following statements is FALSE?' -> '... statements about TCP is FALSE?'
(the bare stem is already in the bank); MCQ 4 C code laid out on separate lines with straight quotes; Part II question 1 Java code kept as text.
Figures: MCQ 12 S-R-R-D chain (public/papers/me/tech3-ict-2020-routers.png); MCQ 27 use case diagram
(public/papers/me/tech3-ict-2020-uml.png - low resolution as printed; labels read as User ID, Basic Salary, HRA, Bonus,
Penalty/Fine, Salary Calculator, actors Accountant and System).
Replaced by new MCQs (marked new): 1 ('based on DBMS' and 'based on RDBMS' are both defensible - an RDBMS is a DBMS),
7 (the TTL answer depends on how many routers are counted in the printed figure; 32 - 5 squares = 27 is not an option,
so the key could not be confirmed), 9 ('signature in binary form' and 'encrypting information' are both loose
descriptions - no single defensible answer).
Repeats (recorded as 2020 appearances, not loaded, not padded): MCQ 23 (most complete cloud service model = SaaS) = live
ICT MCQ ('most comprehensive solution for end-users'); MCQ 26 (/64 networks from a /48, answer 2^16) = live ICT 2021
MCQ (/48 networks from a /32, same options and answer); Case I question 6 (functional vs non-functional requirements,
specify two from the case) = live ICT case question (iii). So Part I has 28 MCQs.
Case I re-marked to keep 50 after dropping question 6: question 3 (activity diagram) 8 -> 10, question 5 (waterfall
advantages/ disadvantages) 4 -> 6, question 7 (ERD vs class diagram and ERD) 2+8 -> 2+10; questions renumbered 1-6.
Case II question 7: the printed private block '172.16.7.0/22' is not on a /22 boundary (the /22 that contains it is
172.16.4.0/22); the model answer says so and plans 172.16.4.0/22 - expert to confirm the intended block.
Drawing answers: Part II question 3 (IPv4 header), Case I questions 1 (use case diagram), 2 (class diagram), 3 (activity
diagram) and 6 (ERD), Case II question 2 (logical network diagram).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, ICT): BCSE 2020, batch 1"
GROUP_TAG = "ict2020"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "ict"
ADDS_TO_PAPER = True  # 2025 is the latest ICT paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2020 Main Examination, Technical Paper III, ICT", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "ICT"
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]

MCQ = r"""[
{
"n": 1,
"stem": "Data warehouse architecture is based on",
"opts": [
"DBMS",
"RDBMS",
"SQL",
"ORACLE"
]
},
{
"n": 2,
"stem": "Which of the following is NOT one of the standard message exchanges between a DHCP client and a DHCP server?",
"opts": [
"Acknowledge",
"Offer",
"Discover",
"Sync"
]
},
{
"n": 3,
"stem": "What are the attributes of good software?",
"opts": [
"Software maintainability and functionality.",
"Software maintainability and development.",
"Software functionality and development.",
"All of the above."
]
},
{
"n": 4,
"stem": "In C programming, the output of the following code will be #include <stdio.h> main( ) { int n = 0, m = 0; if ( n > 0) if (m > 0) printf(“True”); else printf(“False”); }",
"opts": [
"True",
"False",
"No output will be printed",
"Run Time Error"
]
},
{
"n": 5,
"stem": "What is the default size of the Maximum Transmission Unit (MTU) for Ethernet?",
"opts": [
"64,000 bytes",
"1500 bytes",
"2900 bytes",
"9000 bytes"
]
},
{
"n": 6,
"stem": "Key to represent relationship between tables in database is called",
"opts": [
"Primary key",
"Secondary key",
"Foreign key",
"Derived key"
]
},
{
"n": 7,
"stem": "In the diagram shown below, L1 is an Ethernet LAN and L2 is a Token-Ring LAN. An IP packet originates from sender S and traverses to R, as shown. The link within each ISP, and across two ISPs, are all point to point optical links. The initial value of TTL is 32. The maximum possible value of TTL field when R receives the datagram is:",
"opts": [
"24",
"25",
"26",
"28"
]
},
{
"n": 8,
"stem": "What is java bytecode?",
"opts": [
"Machine-specific code",
"Java code",
"Machine-independent code",
"None of the above"
]
},
{
"n": 9,
"stem": "A digital signature is",
"opts": [
"A scanned signature",
"Signature in binary form",
"Encrypting information",
"Signature stored in cloud"
]
},
{
"n": 10,
"stem": "Which one of the following statements is FALSE?",
"opts": [
"TCP guarantees a minimum communication rate.",
"TCP ensures in-order delivery.",
"TCP reacts to congestion by reducing sender window size.",
"TCP employs retransmission to compensate for packet loss."
]
},
{
"n": 11,
"stem": "During a team meeting, a team member suggests an enhancement to the scope of work that is beyond the scope of the project chart. The project manager points out that the team needs to concentrate on completing all the work and only the work requires. This is an example of",
"opts": [
"Change management process",
"Scope management",
"Quality analysis",
"Scope decomposition"
]
},
{
"n": 12,
"stem": "Assume that source “S” and destination “D” are connected through two intermediate routers labelled R as show in the diagram. Determine how many times each packet has to visit the network layer and the data link layer during a transmission from S to D.",
"opts": [
"Network layer – 4 times and Data link layer – 4 times",
"Network layer – 4 times and Data link layer – 3 times",
"Network layer – 4 times and Data link layer – 6 times",
"Network layer – 2 times and Data link layer – 6 times"
]
},
{
"n": 13,
"stem": "A network of physical objects or things embedded with electronics or software is",
"opts": [
"Artificial Intelligence (AI)",
"Machine Learning (ML)",
"Internet-of-Thing (IOT)",
"Internet"
]
},
{
"n": 14,
"stem": "Bit stuffing refers to",
"opts": [
"inserting a ‘0’ in flag stream to avoid ambiguity.",
"appending a nibble to the flag sequence.",
"inserting a ‘0’ in user stream to differentiate it with a flag.",
"appending a nibble to the use data stream."
]
},
{
"n": 15,
"stem": "____________ represents a particular instance of a class in object-oriented programming (OOP).",
"opts": [
"Module",
"Block",
"Object",
"Token"
]
},
{
"n": 16,
"stem": "One of the header fields in an IP datagram is the Time to Live (TTL) field. Which of the following statements best explains the need for this field?",
"opts": [
"It can be used to prioritize packets.",
"It can be used to reduce delays.",
"It can be used to optimize throughput.",
"It can be used to prevent packet looping."
]
},
{
"n": 17,
"stem": "What are the notations for the Use case Diagrams?",
"opts": [
"Use case",
"Actor",
"Prototype",
"Use case and Actor"
]
},
{
"n": 18,
"stem": "Identify the correct sequence in which the following packets are transmitted on the network by a host when a browser requests a webpage from a remote server, assuming that the host has just been restarted.",
"opts": [
"HTTP GET request, DNS query, TCP SYN",
"DNS query, HTTP GET request, TCP SYN",
"DNS query, TCP SYN, HTTP GET request",
"TCP SYN, DNS query, HTTP GET request"
]
},
{
"n": 19,
"stem": "What does a simple name in UML Class and objects consist of?",
"opts": [
"Letters",
"Digits",
"Punctuation Characters",
"All of the above"
]
},
{
"n": 20,
"stem": "The network protocol which is used to get MAC address of a node by providing IP address is",
"opts": [
"SMTP",
"RIP",
"BOOTP",
"ARP"
]
},
{
"n": 21,
"stem": "Which one of the following is used to define the structure of the relation, deleting relations and relating schemas?",
"opts": [
"Data Manipulation Language – DML",
"Data Definition Language – DDL",
"Query",
"Relational Schema"
]
},
{
"n": 22,
"stem": "Which protocol will be used to automate the IP configuration mechanism which includes IP address, subnet mask, default gateway, and DNS information?",
"opts": [
"SMTP",
"DHCP",
"ARP",
"TCP/IP"
]
},
{
"n": 23,
"stem": "Which one of the following is the most complete cloud computing service model?",
"opts": [
"PaaS",
"IaaS",
"CaaS",
"SaaS"
]
},
{
"n": 24,
"stem": "TCP/IP model does not have ______________ but OSI model have this layer.",
"opts": [
"session layer",
"transport layer",
"application layer",
"network layer"
]
},
{
"n": 25,
"stem": "Tables in Second Normal Form (2NF)",
"opts": [
"eliminate all hidden dependencies.",
"eliminate the possibility of an insertion anomalies.",
"have composite key.",
"have all non-key fields depend on the whole primary key."
]
},
{
"n": 26,
"stem": "How many /64 networks can be build from a /48 IPv6 allocation?",
"opts": [
"264",
"28",
"216",
"280"
]
},
{
"n": 27,
"stem": "Which UML diagram is shown below?",
"opts": [
"Use Case Diagram",
"Collaboration Diagram",
"Class Diagram",
"Object Diagram"
]
},
{
"n": 28,
"stem": "Which one of the following is not provided as a service in cloud computing?",
"opts": [
"Infrastructure as a service",
"Architecture as a service",
"Software as a service",
"Platform as a service"
]
},
{
"n": 29,
"stem": "An Internet Service Provider (ISP) has the following chunk of CIDR-based IP addresses available with it: 245.248.128.0/20. The ISP wants to give half of this chunk of addresses to Organisation A, and a quarter to Organisation B, while retaining the remaining with itself. Which of the following is a valid allocation of addresses to A and B?",
"opts": [
"245.248.136.0/21 and 245.248.128.0/22",
"245.248.128.0/21 and 245.248.128.0/22",
"245.248.132.0/22 and 245.248.132.0/21",
"245.248.136.0/24 and 245.248.132.0/21"
]
},
{
"n": 30,
"stem": "What are the first two hexadecimal characters in an IPv6 Multicast address?",
"opts": [
"FE",
"FF",
"20",
"1F"
]
}
]
"""
FIX = {4: {"stem": "In C programming, the output of the following code will be\n#include <stdio.h>\nmain( )\n{\n    int n = 0, m = 0;\n    if (n > 0)\n        if (m > 0)\n            printf(\"True\");\n    else\n        printf(\"False\");\n}"},
       10: {"stem": "Which one of the following statements about TCP is FALSE?"},
       12: {"image": "/papers/me/tech3-ict-2020-routers.png"},
       27: {"image": "/papers/me/tech3-ict-2020-uml.png"}}
KEY = {
    2: ("d", "DHCP uses Discover, Offer, Request and Acknowledge (DORA); there is no 'Sync' message."),
    3: ("a", "Maintainability and functionality are attributes of good software; 'development' is a process, not an attribute."),
    4: ("c", "An else pairs with the nearest if (the inner one). n > 0 is false, so the whole inner if-else is skipped and nothing is printed."),
    5: ("b", "The standard Ethernet MTU is 1500 bytes (9000 bytes is a jumbo frame)."),
    6: ("c", "A foreign key refers to the primary key of another table and so represents the relationship."),
    8: ("c", "Java bytecode is machine-independent code run by the Java Virtual Machine."),
    10: ("a", "TCP gives reliable, in-order delivery with retransmission and congestion control, but it does not guarantee any minimum rate."),
    11: ("b", "Scope management ensures the project includes all the work required, and only the work required."),
    12: ("c", "Network layer: S, R, R, D = 4 times. Data link layer: S once, each router twice (in and out), D once = 6 times."),
    13: ("c", "The Internet of Things is a network of physical objects embedded with electronics, software and sensors."),
    14: ("c", "Bit stuffing inserts a 0 into the user data after five consecutive 1s so the data never looks like the flag 01111110."),
    15: ("c", "An object is an instance of a class."),
    16: ("d", "TTL is decremented by each router and the packet is discarded at 0, so packets cannot loop for ever."),
    17: ("d", "A use case diagram uses actors and use cases (ovals), linked by associations."),
    18: ("c", "After a restart the host must first resolve the name (DNS query), then open a TCP connection (SYN), then send the HTTP GET."),
    19: ("d", "A UML simple name may contain letters, digits and some punctuation characters."),
    20: ("d", "ARP (Address Resolution Protocol) finds the MAC address for a known IP address."),
    21: ("b", "DDL defines the database structure: create, alter and drop relations and schemas."),
    22: ("b", "DHCP automatically assigns IP address, subnet mask, default gateway and DNS server."),
    24: ("a", "The TCP/IP model has no separate session (or presentation) layer; these are part of its application layer."),
    25: ("d", "2NF: in 1NF and every non-key attribute depends on the whole primary key (no partial dependency)."),
    27: ("a", "Actors (stick figures) linked to ovals (use cases) form a use case diagram."),
    28: ("b", "The cloud service models are IaaS, PaaS and SaaS; 'Architecture as a service' is not one."),
    29: ("a", "245.248.128.0/20 covers 128.0-143.255. A gets half: 136.0/21 (136.0-143.255); B gets a quarter: 128.0/22 (128.0-131.255); 132.0/22 stays with the ISP. No overlap."),
    30: ("b", "IPv6 multicast addresses are in FF00::/8, so they start with FF."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "In a star schema of a data warehouse, the central table that stores the measurable values (e.g. sales amount, quantity) is the", ["fact table", "dimension table", "lookup table", "staging table"], "a",
            "The fact table holds the measures and foreign keys to the surrounding dimension tables."),
    new_mcq(2, T, "An IP datagram leaves the source with a TTL of 64 and passes through 5 routers before reaching the destination host. What is the TTL value when it arrives at the destination?", ["59", "64", "60", "58"], "a",
            "Each router decrements the TTL by 1: 64 - 5 = 59. Hosts do not decrement it."),
    new_mcq(3, T, "A digital signature is created by encrypting the hash (message digest) of a message with the", ["sender's private key", "sender's public key", "receiver's public key", "receiver's private key"], "a",
            "The sender signs with its private key; anyone can verify the signature with the sender's public key."),
]
EMP = """ID | FirstName | MiddleName | LastName | Department | Position | Salary
1 | Sonam | | Dorji | IT | Chief | 30000
2 | Pema | Dorji | Tshering | Accounts | DCFO | 25000
3 | Sangay | Lhamo | Dorji | ADM | Adm | 20000
4 | Tshering | | Dema | IT | ITO | 20000"""
SA = [
    ("""Superclass called Animal have a method called animalSound() as shown below. Subclasses of Animals could be Pigs, Cats and Dogs with their own sound as "the pig oinks", "the cat meows" and "the dog barks". Using Polymorphism, write the subclasses and complete the main function to print all their sounds. (5 marks)
//Superclass
class Animal {
    public void animalSound() {
        System.out.println("The animal makes a sound");
    }
}

//Subclasses
........

class Main {
    public static void main(String[] args) {
        ........
    }
}""", 5,
     [("Three subclasses Pig, Cat and Dog that extend Animal (1.5)", 1.5),
      ("Each overrides animalSound() with its own message (method overriding, @Override optional) (1.5)", 1.5),
      ("main: superclass references to subclass objects (Animal a = new Pig() etc.) and calls to animalSound() - run-time polymorphism; correct output (2)", 2)],
     """class Animal {
    public void animalSound() {
        System.out.println("The animal makes a sound");
    }
}

class Pig extends Animal {
    @Override
    public void animalSound() {
        System.out.println("The pig oinks");
    }
}

class Cat extends Animal {
    @Override
    public void animalSound() {
        System.out.println("The cat meows");
    }
}

class Dog extends Animal {
    @Override
    public void animalSound() {
        System.out.println("The dog barks");
    }
}

class Main {
    public static void main(String[] args) {
        Animal myAnimal = new Animal();
        Animal myPig = new Pig();     // superclass reference, subclass object
        Animal myCat = new Cat();
        Animal myDog = new Dog();
        myAnimal.animalSound();
        myPig.animalSound();          // the subclass version runs (run-time polymorphism)
        myCat.animalSound();
        myDog.animalSound();
    }
}
Output: The animal makes a sound / The pig oinks / The cat meows / The dog barks.
Each subclass overrides animalSound(); because the calls are made through Animal references, Java decides at run time which version to run (dynamic method dispatch). An Animal[] array with a for-each loop is also correct."""),
    ("What is e-Governance? Describe four types of e-Governance. (1 + 4 marks)", 5,
     [("e-Governance: use of ICT (Internet, mobile, digital systems) by government to deliver services and information, exchange information and run its processes efficiently, transparently and accountably (1)", 1),
      ("Four types, 1 mark each with a short description and example: G2C (government to citizens), G2B (government to business), G2G (government to government), G2E (government to employees) (4)", 4)],
     "e-Governance is the use of information and communication technology (Internet, mobile phones, online systems) by the government to deliver its services and information to citizens, businesses and other agencies, and to run its own work, so that governance is faster, cheaper, more transparent and accountable. Types: (1) G2C - Government to Citizen: services to the public, e.g. online applications for certificates, licences and passports, tax payment, online public services portals. (2) G2B - Government to Business: services and transactions with businesses, e.g. online business licences, e-procurement/ e-tendering, customs and tax filing. (3) G2G - Government to Government: sharing data and services between ministries, agencies and local governments, e.g. shared citizen databases, inter-agency file and payment systems over the government network. (4) G2E - Government to Employee: services to civil servants, e.g. online HR systems for leave, payroll, performance management and training."),
    ("Illustrate IPv4 Header Format. List down and explain any five IP header fields. (5 marks)", 5,
     [("Diagram of the 20-byte (minimum) header in 32-bit rows: Version, IHL, Type of Service/ DSCP, Total Length; Identification, Flags, Fragment Offset; TTL, Protocol, Header Checksum; Source Address; Destination Address; Options (+ padding) (2)", 2),
      ("Any five fields explained correctly, e.g. Version (4 = IPv4), IHL (header length in 32-bit words), ToS/ DSCP (priority/ QoS), Total Length (header + data, max 65,535), Identification/ Flags/ Fragment Offset (fragmentation), TTL (hop limit, prevents loops), Protocol (6 TCP, 17 UDP, 1 ICMP), Header Checksum, Source and Destination IP addresses (3)", 3)],
     """IPv4 header (rows of 32 bits; minimum 20 bytes, up to 60 with options):
| Version (4) | IHL (4) | Type of Service/ DSCP+ECN (8) | Total Length (16) |
| Identification (16) | Flags (3) | Fragment Offset (13) |
| Time to Live (8) | Protocol (8) | Header Checksum (16) |
| Source IP Address (32) |
| Destination IP Address (32) |
| Options (variable) + Padding |
Fields: (1) Version - IP version, 4 for IPv4. (2) IHL (Internet Header Length) - header length in 32-bit words (5 = 20 bytes, up to 15 = 60 bytes). (3) Type of Service/ DSCP - priority and quality-of-service marking. (4) Total Length - length of the whole datagram (header + data), up to 65,535 bytes. (5) Identification, Flags (DF - don't fragment, MF - more fragments) and Fragment Offset - used to fragment and reassemble datagrams. (6) Time to Live - decremented by 1 by every router; the datagram is discarded at 0, so it cannot loop for ever. (7) Protocol - the upper-layer protocol carried (1 ICMP, 6 TCP, 17 UDP). (8) Header Checksum - error check of the header only, recalculated at each hop. (9) Source and Destination Address - 32-bit IP addresses of the sender and the final receiver."""),
    (f"""A central office is maintaining the record of their employees as follows:
{EMP}

Based on the above record, answer the following questions:
a) Write SQL query to create above table. (1.5 marks)
b) Write SQL query to insert new record with the following details. (1.5 marks)
Name: Sangay Penjor
Department: ADM
Position: Chief Adm
Salary: 30000
c) Write SQL query to fetch the records whose salary is more than 20000 and belongs to IT department. (2 marks)""", 5,
     [("a) CREATE TABLE with the seven columns, suitable data types, ID as PRIMARY KEY (MiddleName may be NULL) (1.5)", 1.5),
      ("b) INSERT INTO ... (columns) VALUES (5, 'Sangay', NULL, 'Penjor', 'ADM', 'Chief Adm', 30000) - name split into first and last name, new ID (1.5)", 1.5),
      ("c) SELECT * FROM Employee WHERE Salary > 20000 AND Department = 'IT' (returns Sonam Dorji) (2)", 2)],
     """a) CREATE TABLE Employee (
    ID          INT PRIMARY KEY,
    FirstName   VARCHAR(50) NOT NULL,
    MiddleName  VARCHAR(50),
    LastName    VARCHAR(50),
    Department  VARCHAR(30),
    Position    VARCHAR(50),
    Salary      DECIMAL(10, 2)
);
(The paper gives no table name; any name such as Employee is accepted. The four rows shown can then be added with INSERT statements.)
b) INSERT INTO Employee (ID, FirstName, MiddleName, LastName, Department, Position, Salary)
VALUES (5, 'Sangay', NULL, 'Penjor', 'ADM', 'Chief Adm', 30000);
c) SELECT *
FROM Employee
WHERE Salary > 20000 AND Department = 'IT';
Result: 1 | Sonam | | Dorji | IT | Chief | 30000 (Tshering Dema earns exactly 20000, so is not 'more than 20000')."""),
]
for i, (s, mk, kp, mod) in enumerate(SA):
    Q.append(dict(key=f"S{i + 1}", real=True, type="short_answer", marks=mk, topic=T, group="me-technical-3-ict2020-part2", pos=i + 1,
                  stem=f"Part II, question {i + 1}. {s}", key_points=kp, model=mod, issues=DRAW if i == 2 else []))
C1 = """CASE I
Jigme Dorji Wangchuk Public Library (JDWPL) has been a place for the public and student to get access to the public library for reading and/or to borrow the books for certain duration. With the increasing number of interested visitors, the JDWPL management is looking forward to the adoption of ICT system for the better management.
For the task, you are hired to design and develop Library Management System.
The Library management system is to manage asset collections as well as relationships with their members. Library management system helps librarians keep track of the books and their checkouts, as well as members' subscriptions and profiles.
Library management system also involve maintaining the database for entering new books and recording books that have been borrowed with their respective due dates.
You should consider the following set of requirements while designing the Library Management System:
- Any library member should be able to search books by their title, author, subject category as well by the publication date.
- Each book will have a unique identification number and other details including a rack number which will help to physically locate the book.
- There could be more than one copy of a book, and library members should be able to check-out and reserve any copy. We will call each copy of a book, a book item.
- The system should be able to retrieve information like who has taken the particular book or what are the books checked-out by a specific library member.
- There should be a maximum limit (5) on how many books a member can check-out.
- There should be a maximum limit (10) on how many days a member can keep a book.
- The system should be able to collect fines for books returned after the due date.
- Members should be able to reserve books that are not currently available.
- The system should be able to send notifications whenever the reserved books become available, as well as when the book is not returned within the due date.
- Each book and member card will have a unique barcode. The system will be able to read barcodes from books and members' library cards."""
C2 = """CASE II
Network Design
You are an ICT Officer at the Jigme Dorji Wangchuck National Referral Hospital (JDWNRH) and is responsible for managing the network. The hospital is growing and the management is moving towards digitalizing health system including introduction of electronic Patience Information System (e-PIS). The management of the hospital has released funds for network improvements. You are therefore asked to propose a network solution that will meet the hospital's requirements.
The hospital has two buildings - Building-I and Building-II. There are 4 departments, namely Dentistry (60 Computers), Dermatology (100 Computers), Forensic Medicine (90 Computers) and ENT (40 Computers) in Building-I. All the departments are required to operate in a separate network segments and are located in different floors. Dentistry is in the Ground Floor, Dermatology department in the 1st Floor, Forensic Medicine and ENT departments are in the 2nd and 3rd Floors respectively. Building-II has an Emergency department on 1st Floor with 200 Computers and has a data center located in the ground floor. Patient rooms are on floors 2 through 4 of the hospital Building-II.
The hospital has purchased 10 new servers to host 20 health services and 10 other Financial/Human Resource administration related services. All servers are placed in the data center and must have high availability. Only 10 health services should be made available to public over Internet while all the services should be made available for staffs accessing it from within hospital's local area network.
The hospital's border router located in the data center is connected to its upstream Internet Service Provider called Druk Research and Education Network (DrukREN). DrukREN has assigned 103.197.176.0/28 IPv4 and 2001:DB8:8::/48 IPv6 addresses.
The hospital wants to provide Internet access to all its staffs. Additionally, the medical staff would like to be able to access Internet and medical systems hosted in the data center using their portable devices from any of the patient rooms. Doctors and nurses should be able to access patient medical records, x-rays, prescriptions, and recent patient information. The wireless LAN (WLAN) has approximately 200 portable devices (laptops, Tablets and mobile devices). A radio-frequency report mentions that a single access point located in each communication closet can reach all the patient rooms on each floor."""
Q += case("ict2020", 1, T, C1, items=[
    ("""1. Identify the actors and design use case diagram for the following use cases:
(i) Add/Remove/Edit book: To add, remove or modify a book. (2 marks)
(ii) Search catalog: To search books by title, author, subject or publication date. (2 marks)
(iii) Librarian Issue book, and Member or Librarian checkout book. (2 marks)
(iv) Mention applicable Use case relationships to demonstrate <<include>> and <<extend>>. (2 marks)""", 8,
     [("(i) Actors identified (Librarian, Member; System for notifications/ fines) with a system boundary; Librarian associated with Add book, Remove book, Edit book (or one Add/Remove/Edit book use case) (2)", 2),
      ("(ii) Search catalog (by title, author, subject, publication date) associated with both Member and Librarian (2)", 2),
      ("(iii) Issue book linked to Librarian; Checkout book linked to Member and Librarian (2)", 2),
      ("(iv) Correct <<include>> (e.g. Checkout book includes Scan barcode/ Verify member; Issue book includes Checkout book) and <<extend>> (e.g. Pay fine extends Return book; Reserve book extends Search catalog/ Checkout when not available; Send notification extends Reserve book), with arrow directions right (2)", 2)],
     "Diagram (drawn): a rectangle labelled 'Library Management System' with use-case ovals inside; actors outside: Librarian and Member (stick figures) on the left and System (for automatic notifications and fines) on the right. (i) Librarian is linked to 'Add book', 'Remove book' and 'Edit book'. (ii) 'Search catalog' (by title, author, subject category or publication date) is linked to both Member and Librarian. (iii) Librarian is linked to 'Issue book'; 'Checkout book' is linked to both Member and Librarian. (iv) Relationships: 'Checkout book' --<<include>>--> 'Scan barcode' and 'Verify membership/ check limit' (always done, arrow from the base use case to the included one); 'Issue book' --<<include>>--> 'Checkout book'; 'Pay fine' --<<extend>>--> 'Return book' (only when the book is late; arrow from the extending use case to the base); 'Reserve book' --<<extend>>--> 'Search catalog' (only when no copy is available); 'Send notification' --<<extend>>--> 'Reserve book' (when the reserved book becomes available). System actor linked to 'Send notification' and 'Calculate fine'."),
    ("2. Draw a Class Diagram for the User class, Book class and other related classes to implement following methods checkoutStatus( ), getAuthorName( ), getBookTitle( ), getReturnDate( ). (2 + 2 + 2 + 2 marks)", 8,
     [("checkoutStatus() in a suitable class (e.g. BookItem/ Member) with the status attribute (enum Available, Reserved, Loaned, Lost) (2)", 2),
      ("getAuthorName() in Author (or Book) with Book-Author association (1..* authors) (2)", 2),
      ("getBookTitle() in Book; BookItem inherits from/ is a copy of Book (1 Book - * BookItem), with attributes ISBN, title, subject, publicationDate, rackNumber, barcode (2)", 2),
      ("getReturnDate() in BookLending/ BookItem (dueDate, returnDate); User superclass with Member and Librarian subclasses (generalisation) and correct multiplicities (Member 0..5 lendings) (2)", 2)],
     """Class diagram (drawn as boxes: name / attributes / methods):
User (abstract): -userId: String, -name: String, -email: String, -cardBarcode: String; +login(), +searchCatalog()
Member extends User: -dateOfMembership: Date, -totalBooksCheckedOut: int (max 5); +checkoutBook(), +reserveBook(), +returnBook(), +checkoutStatus(): List<BookLending>
Librarian extends User: +addBook(), +removeBook(), +editBook(), +issueBook()
Book: -ISBN: String, -title: String, -subject: String, -publisher: String, -publicationDate: Date; +getBookTitle(): String
Author: -name: String, -description: String; +getAuthorName(): String
BookItem extends Book (one copy): -barcode: String, -rackNumber: String, -status: BookStatus (Available, Reserved, Loaned, Lost), -dueDate: Date; +checkoutStatus(): BookStatus, +getReturnDate(): Date
BookLending: -lendingId, -issueDate: Date, -dueDate: Date (= issueDate + 10 days), -returnDate: Date; +getReturnDate(): Date
BookReservation: -reservationDate, -status; Fine: -amount; +calculateFine()
Relationships: Member and Librarian inherit from User (hollow triangle arrow); Book 1..* - 1..* Author; Book 1 - 0..* BookItem (or BookItem inherits Book); Member 1 - 0..5 BookLending; BookLending * - 1 BookItem; Member 1 - 0..* BookReservation; BookLending 1 - 0..1 Fine."""),
    ("3. Draw Activity Diagram for the \"Check-out a book\".", 10,
     [("Start and end nodes, actions in order: member brings book, scan member card, scan book barcode, create lending record, update status, issue (2)", 2),
      ("Decision: membership valid/ active? No -> show error and end (2)", 2),
      ("Decision: books already checked out < 5? No -> refuse and end (2)", 2),
      ("Decision: book item available/ not reserved by another member? No -> refuse (offer reservation) (2)", 2),
      ("Set due date = today + 10 days, update book item status to Loaned and member's count, complete any reservation, print slip/ notify; correct symbols (rounded actions, diamonds, arrows, optional swim lanes Member/ Librarian/ System) (2)", 2)],
     "Activity diagram (drawn): Start (filled circle) -> Member brings the book to the desk -> Librarian scans the member's library card barcode -> System checks membership. Decision 'Membership valid?' - No: show 'Invalid/ expired membership' -> End. Yes -> Decision 'Books checked out < 5?' - No: show 'Maximum limit reached' -> End. Yes -> Librarian scans the book item barcode -> Decision 'Book item available (not lost, not reserved by another member)?' - No: show 'Book not available' (option to reserve) -> End. Yes -> System creates a BookLending record with issue date = today and due date = today + 10 days -> updates book item status to 'Loaned' -> increases the member's checked-out count -> if the member had reserved this book, marks the reservation 'Completed' -> prints the slip/ sends a confirmation with the due date -> End (bullseye). Rounded rectangles for actions, diamonds for decisions with guard labels [Yes]/[No]; swim lanes Member, Librarian and System may be used."),
    ("4. What is Software Development Life Cycle (SDLC)? Explain briefly five major phases of SDLC. (1 + 5 marks)", 6,
     [("SDLC: a structured process/ framework of phases for planning, building, testing, delivering and maintaining software of good quality on time and within budget (1)", 1),
      ("Five phases, 1 mark each: planning and requirement analysis (gathering, feasibility, SRS); design (architecture, database, interfaces); implementation/ coding; testing (unit, integration, system, acceptance); deployment and maintenance (5)", 5)],
     "The Software Development Life Cycle (SDLC) is a structured framework of phases followed to plan, develop, test, deliver and maintain a software system so that it meets users' needs, with good quality, on time and within budget. Phases: (1) Planning and requirement analysis - study the problem, feasibility (technical, economic, operational), gather and document requirements in a Software Requirements Specification (SRS). (2) Design - turn requirements into system architecture, database design (ERD), user interface and module design. (3) Implementation/ coding - programmers write the code in the chosen language following the design. (4) Testing - unit, integration, system and user acceptance testing to find and fix defects and confirm the requirements are met. (5) Deployment and maintenance - install the system for users, train them, migrate data, then fix bugs, make improvements and adapt the system over time."),
    ("5. State two advantages and two disadvantages of Waterfall Model.", 6,
     [("Two advantages (1.5 each): simple, easy to understand and manage; clear phases, milestones and deliverables; good documentation; works well when requirements are fixed and well understood (3)", 3),
      ("Two disadvantages (1.5 each): inflexible - hard to go back and change requirements; working software only late in the cycle; late testing finds defects late and costly; little user involvement; high risk for large or changing projects (3)", 3)],
     "Advantages: (1) It is simple and easy to understand and manage - phases are done one at a time in a fixed order, with clear milestones, deliverables and reviews. (2) It produces thorough documentation and works well for small projects whose requirements are clear, fixed and well understood, making cost and schedule easier to estimate. Disadvantages: (1) It is inflexible - once a phase is finished it is difficult and costly to go back, so changing requirements are poorly handled. (2) Working software appears only late in the life cycle and testing comes at the end, so defects and misunderstandings are found late, users see the product late, and the risk is high for large, complex or long projects."),
    ("6. Differentiate Entity Relationship Diagram (ERD) from Class Diagram. Draw ER-Diagram in relation to Q2. (2 + 10 marks)", 12,
     [("Difference: ERD models only the data/ database (entities, attributes, keys, relationships with cardinality) for database design; class diagram (UML) models classes with attributes AND methods (behaviour), inheritance, visibility, for object-oriented software design (2)", 2),
      ("Entities with attributes and primary keys: Member, Librarian (or User), Book (ISBN), Author, BookItem (barcode, rack number, status), BookLending, Reservation, Fine, (Rack) (4)", 4),
      ("Foreign keys placed correctly (e.g. BookItem.ISBN, BookLending.Barcode and MemberID, Reservation.MemberID and Barcode, Fine.LendingID) (2)", 2),
      ("Relationships with correct cardinality: Book M:N Author (via BookAuthor), Book 1:N BookItem, Member 1:N BookLending (max 5 active), BookItem 1:N BookLending, Member 1:N Reservation, BookLending 1:0..1 Fine; correct notation (4)", 4)],
     """ERD vs class diagram: an ERD models only the data to be stored - entities, their attributes, primary and foreign keys and relationships with cardinality - and is used to design the database. A UML class diagram models the classes of object-oriented software: attributes and also methods (operations), visibility, inheritance/ generalisation, aggregation and composition; it shows behaviour as well as structure.
ER diagram (drawn, crow's foot or Chen notation):
MEMBER (MemberID PK, Name, Email, Phone, CardBarcode, DateOfMembership, Status)
LIBRARIAN (LibrarianID PK, Name, Email)
BOOK (ISBN PK, Title, Subject, Publisher, PublicationDate)
AUTHOR (AuthorID PK, Name)
BOOK_AUTHOR (ISBN FK, AuthorID FK) - resolves the many-to-many Book-Author
BOOK_ITEM (Barcode PK, ISBN FK, RackNumber, Status, Price)
BOOK_LENDING (LendingID PK, Barcode FK, MemberID FK, LibrarianID FK, IssueDate, DueDate, ReturnDate)
RESERVATION (ReservationID PK, Barcode/ ISBN FK, MemberID FK, ReservationDate, Status)
FINE (FineID PK, LendingID FK, Amount, PaidDate)
Relationships: BOOK 1 - N BOOK_ITEM ('has copies'); BOOK M - N AUTHOR ('written by'); MEMBER 1 - N BOOK_LENDING ('borrows', at most 5 active); BOOK_ITEM 1 - N BOOK_LENDING ('is lent in'); LIBRARIAN 1 - N BOOK_LENDING ('issues'); MEMBER 1 - N RESERVATION ('reserves'); BOOK_ITEM 1 - N RESERVATION; BOOK_LENDING 1 - 0..1 FINE ('incurs')."""),
])
Q += case("ict2020", 2, T, C2, items=[
    ("1. What is the network's technical requirements?", 2,
     [("Any four, 0.5 each: separate network segments (VLANs/ subnets) per department/ floor; wired LAN for about 490 computers and WLAN for about 200 devices in patient rooms; high availability (redundant servers, links, switches, power) for the data centre; Internet access for all staff; 10 health services published to the public (DMZ) and all 30 services internal only; security (firewall, NAT, access control, encryption); IPv4 and IPv6 (dual stack) addressing; scalability and performance", 2)],
     "The network must: (1) put each department/ floor in its own network segment (VLAN and subnet) - Dentistry 60, Dermatology 100, Forensic Medicine 90, ENT 40, Emergency 200 computers; (2) provide wireless LAN coverage in the patient rooms on floors 2-4 of Building-II for about 200 portable devices, with access to the Internet and the medical systems; (3) give the data centre's 10 servers (30 services) high availability - redundant servers, switches, links and power; (4) publish only the 10 public health services to the Internet (in a DMZ, behind a firewall) while all services are reachable from the LAN; (5) give all staff Internet access through the border router (NAT for private IPv4) and support both IPv4 and IPv6 (dual stack); (6) be secure, manageable and scalable for future growth."),
    ("2. Prepare a logical network diagram of JDWNRH based on the information given in the case study.", 5,
     [("DrukREN/ Internet - border router - firewall with DMZ for the 10 public health services (1)", 1),
      ("Redundant core (multilayer) switches in the Building-II data centre, server farm with the 10 servers (internal services, HR/ Finance), high availability (1)", 1),
      ("Building-I: distribution/ access switch per floor with VLANs Dentistry (GF), Dermatology (1F), Forensic Medicine (2F), ENT (3F), uplinked (fibre) to the core (1)", 1),
      ("Building-II: Emergency VLAN (1F); one access point per floor (2, 3, 4) in the communication closet, WLAN controller/ SSIDs (1)", 1),
      ("Labels: VLANs/ subnets, links, devices; diagram neat and logical (1)", 1)],
     "Diagram (drawn): DrukREN cloud (Internet) - border router (data centre, Building-II ground floor) - firewall with three zones: outside (DrukREN), DMZ (the 10 public health services on public IPv4/ IPv6 addresses, preferably on two servers or a load balancer for availability) and inside. Inside: two redundant core multilayer switches (inter-VLAN routing, HSRP/ VRRP) connected to the server farm (10 servers, clustered/ virtualised, dual-homed for high availability, hosting the 20 health and 10 Finance/ HR services) and a management VLAN. Building-II: access switch for the Emergency department (1st floor, 200 PCs, VLAN) and one access point in the communication closet of each of floors 2, 3 and 4 for the patient rooms, managed by a wireless LAN controller with a staff SSID (WLAN VLAN). Building-I (fibre uplinks to the core, ideally two): one access switch per floor - Dentistry (GF), Dermatology (1F), Forensic Medicine (2F), ENT (3F), each a separate VLAN. Each VLAN and link is labelled with its IPv4 subnet and IPv6 /64."),
    ("3. What do you mean by CIDR in IP Addressing? Give one example.", 2,
     [("CIDR = Classless Inter-Domain Routing: addresses allocated and routed with a variable-length prefix (/n) instead of fixed classes A/B/C; allows subnetting/ supernetting (route aggregation) and saves addresses (1)", 1),
      ("Example with meaning, e.g. 192.168.10.0/26 = 26 network bits, mask 255.255.255.192, 64 addresses; or 103.197.176.0/28 = 16 addresses (1)", 1)],
     "CIDR (Classless Inter-Domain Routing) is the method of allocating IP addresses and routing without the old fixed classes (A, B, C). The network part is given by a prefix length written after a slash (/n), so blocks of any size (powers of two) can be allocated, wasting fewer addresses, and many networks can be summarised into one route (supernetting/ route aggregation). Example: 103.197.176.0/28 - the first 28 bits are the network part, mask 255.255.255.240, 16 addresses (103.197.176.0-103.197.176.15, 14 usable hosts). Similarly 200.1.0.0/22 aggregates 200.1.0.0/24 to 200.1.3.0/24 into one route."),
    ("""4. A Network Engineer in the Ministry of Information and Communications has suggested you to implement NAT in your network.
(i) What does NAT stand for? (1 mark)
(ii) What does NAT do? (1 mark)
(iii) Explain three types of NAT. (3 marks)""", 5,
     [("(i) Network Address Translation (1)", 1),
      ("(ii) Translates private (inside) IP addresses to public (outside) addresses and back at the router/ firewall, so many private hosts share few public addresses and internal addresses are hidden (1)", 1),
      ("(iii) Static NAT - one-to-one fixed mapping (e.g. public servers); Dynamic NAT - private addresses mapped to a pool of public addresses on demand; PAT/ NAT overload - many private addresses share one public address using port numbers (1 each) (3)", 3)],
     "(i) NAT stands for Network Address Translation. (ii) NAT, done on the border router or firewall, changes the source/ destination IP addresses in packets as they pass between the inside (private) network and the outside (Internet). It lets many hosts with private addresses (e.g. 172.16.x.x) reach the Internet with few public addresses, saving IPv4 addresses and hiding the internal addressing. (iii) Types: Static NAT - a fixed one-to-one mapping of a private address to a public address, used for servers that must be reachable from the Internet (e.g. the 10 public health services). Dynamic NAT - private addresses are mapped to addresses taken from a pool of public addresses when needed, one-to-one while the session lasts. PAT (Port Address Translation, NAT overload) - many private addresses share one public address, told apart by different source port numbers; the usual way to give all staff Internet access."),
    ("5. State three differences between IPv4 and IPv6 Addresses.", 3,
     [("Any three, 1 mark each: 32-bit vs 128-bit; dotted decimal vs hexadecimal colon notation (with :: compression); about 4.3 billion vs 3.4 x 10^38 addresses; broadcast in IPv4 vs none in IPv6 (multicast/ anycast); manual/ DHCP vs SLAAC/ DHCPv6; NAT commonly needed vs end-to-end addressing; variable header with checksum vs fixed 40-byte header without checksum; IPsec optional vs built-in support", 3)],
     "(1) Size: an IPv4 address is 32 bits; an IPv6 address is 128 bits. (2) Notation: IPv4 is written in dotted decimal (e.g. 103.197.176.1); IPv6 in eight groups of hexadecimal separated by colons, with leading zeros dropped and one run of zero groups written '::' (e.g. 2001:db8:8::1). (3) Address space: IPv4 gives about 4.3 billion addresses, so private addresses and NAT are needed; IPv6 gives about 3.4 x 10^38, allowing end-to-end addressing. Also: IPv4 has broadcast addresses, IPv6 has none (it uses multicast and anycast); IPv6 hosts can configure themselves with SLAAC; the IPv6 header is a fixed 40 bytes without a checksum."),
    ("6. A computer in the Dentistry Department has auto-generated a Link Local IPv6 Address - \"FE80::C800:0EFF:FE74:0008\" using EUI-64 method. Calculate the MAC address of the computer.", 5,
     [("Take the interface ID (last 64 bits): C800:0EFF:FE74:0008 = C8 00 0E FF FE 74 00 08 (1)", 1),
      ("Remove the FFFE inserted in the middle: C8 00 0E | 74 00 08 (1.5)", 1.5),
      ("Invert the 7th bit (U/L bit) of the first byte: C8 = 1100 1000 -> 1100 1010 = CA (1.5)", 1.5),
      ("MAC address CA:00:0E:74:00:08 (CA-00-0E-74-00-08) (1)", 1)],
     "1. The link-local prefix is FE80::/64, so the interface ID is the last 64 bits: C800:0EFF:FE74:0008, i.e. bytes C8 00 0E FF FE 74 00 08. 2. EUI-64 inserted FF FE in the middle of the 48-bit MAC; removing it leaves C8 00 0E and 74 00 08 -> C8:00:0E:74:00:08. 3. EUI-64 also inverted the 7th bit (universal/ local bit) of the first byte, so invert it back: C8 hex = 1100 1000; flipping the 7th bit (value 02) gives 1100 1010 = CA. 4. MAC address = CA:00:0E:74:00:08."),
    ("7. Prepare IPv4 Address Plan for JDWNRH. In addition to DrukREN Public IP Addresses, you are provided with 172.16.7.0/22 private IPv4 Address space to design your LAN.", 10,
     [("Notes the block: 172.16.7.0 is not a /22 boundary - the /22 containing it is 172.16.4.0/22 (172.16.4.0-172.16.7.255, 1,024 addresses); uses it (2)", 2),
      ("VLSM from the largest need: Emergency 200 and WLAN ~200 -> /24 each; Dermatology 100 and Forensic Medicine 90 -> /25 each; Dentistry 60 and ENT 40 -> /26 each (2)", 2),
      ("Table with network address, mask/ prefix, usable range and gateway for every segment, no overlaps, within the block (3)", 3),
      ("Data-centre server segment (10 servers, 30 services), management and links planned from the remaining space (1)", 1),
      ("Public 103.197.176.0/28 (usable .1-.14, broadcast .15): border router/ firewall, static NAT for the 10 public health services, PAT address for staff Internet (2)", 2)],
     """Private block: 172.16.7.0 is not on a /22 boundary (a /22 must start at a multiple of 4 in the third octet), so the /22 that contains it, 172.16.4.0/22 (172.16.4.0-172.16.7.255, 1,024 addresses), is used. VLSM, largest first (gateway = first usable address):
Emergency (Bldg-II 1F, 200 PCs): 172.16.4.0/24, mask 255.255.255.0, hosts .4.1-.4.254, broadcast .4.255
WLAN, patient rooms Bldg-II 2F-4F (~200 devices): 172.16.5.0/24, hosts .5.1-.5.254
Dermatology (Bldg-I 1F, 100): 172.16.6.0/25, mask 255.255.255.128, hosts .6.1-.6.126
Forensic Medicine (Bldg-I 2F, 90): 172.16.6.128/25, hosts .6.129-.6.254
Dentistry (Bldg-I GF, 60): 172.16.7.0/26, mask 255.255.255.192, hosts .7.1-.7.62 (60 PCs + gateway = 61)
ENT (Bldg-I 3F, 40): 172.16.7.64/26, hosts .7.65-.7.126
Data-centre servers (10 servers, 30 services, virtual IPs for clusters): 172.16.7.128/26, hosts .7.129-.7.190
Network management and point-to-point links: 172.16.7.192/27 (management) and 172.16.7.224/27 (links /30, spare)
The whole /22 is used; for growth a larger block (e.g. a /21) would be requested.
Public block 103.197.176.0/28: mask 255.255.255.240, usable 103.197.176.1-.14, broadcast .15. .1 border router (or the DrukREN link), .2 firewall outside interface/ PAT address for all staff Internet access, .3-.12 static NAT for the 10 public health services (one each), .13-.14 spare. (With a reverse proxy/ load balancer the 10 services could share fewer addresses.)"""),
    ("8. Prepare IPv6 Address Plan for JDWNRH.", 10,
     [("Uses 2001:DB8:8::/48: 16 subnet bits = 65,536 /64 subnets; every LAN/ VLAN gets a /64 (2)", 2),
      ("Structured, readable scheme (e.g. one nibble for building, one for floor/ function, VLAN number) allowing summarisation per building (2)", 2),
      ("Table with a /64 for every segment: Dentistry, Dermatology, Forensic Medicine, ENT, Emergency, WLAN (patient rooms) (4)", 4),
      ("Data centre: public DMZ for the 10 public services, internal servers, management, point-to-point links (/64 or /127) (2)", 2)],
     """Block 2001:DB8:8::/48 (2001:db8::/32 is the documentation prefix, used here as given). The 4th group (16 bits) numbers the subnets, each a /64: scheme 2001:DB8:8:BFVV::/64 - B = building (0 = data centre/ infrastructure, 1 = Building-I, 2 = Building-II), F = floor, VV = VLAN/ function.
Data centre (2001:DB8:8:0000::/52):
  Public DMZ (10 public health services): 2001:DB8:8:0010::/64
  Internal servers (20 health + 10 Finance/ HR services): 2001:DB8:8:0020::/64
  Network management: 2001:DB8:8:0030::/64
  Point-to-point links: 2001:DB8:8:00FF::/64 (or /127s from it)
Building-I (2001:DB8:8:1000::/52):
  Dentistry (GF): 2001:DB8:8:1001::/64
  Dermatology (1F): 2001:DB8:8:1101::/64
  Forensic Medicine (2F): 2001:DB8:8:1201::/64
  ENT (3F): 2001:DB8:8:1301::/64
Building-II (2001:DB8:8:2000::/52):
  Emergency (1F): 2001:DB8:8:2101::/64
  WLAN patient rooms 2F, 3F, 4F: 2001:DB8:8:2210::/64, 2001:DB8:8:2310::/64, 2001:DB8:8:2410::/64 (or one WLAN /64 2001:DB8:8:2010::/64)
Gateways use ::1 in each /64; hosts use SLAAC or DHCPv6; servers get static addresses (e.g. 2001:DB8:8:10::11). The rest of the /48 is kept for growth."""),
    ("9. The management of the hospital has decided to provide Internet access to all the patients admitted in the patient rooms of the hospital. What changes would you make in your network and why?", 5,
     [("Separate guest SSID and VLAN/ subnet for patients, isolated from the staff and medical network (firewall/ ACL: Internet only, no access to e-PIS or servers) - to protect patient data (2)", 2),
      ("Capacity: more access points/ higher-capacity APs per floor and more addresses (bigger subnet/ DHCP pool, IPv6), because device numbers will grow beyond the 200 staff devices (1)", 1),
      ("Control: captive portal/ vouchers and authentication, bandwidth limits/ QoS giving priority to medical traffic, content filtering, client isolation, logging (2)", 2)],
     "Changes: (1) Create a separate guest wireless network (SSID 'Patient-WiFi') on its own VLAN and subnet, isolated from the staff WLAN and the hospital LAN; firewall rules/ ACLs allow it only to reach the Internet (through NAT/ PAT), never e-PIS, x-rays or other servers - patient and hospital data must stay protected. (2) Add capacity: patients and visitors will add many devices, so add access points (or higher-capacity APs) on floors 2-4 and plan a larger address pool (e.g. a new /23 or more IPv4 space, a separate IPv6 /64). (3) Control use: a captive portal with registration or vouchers, client isolation so patient devices cannot attack each other, bandwidth limits per user and QoS so that medical traffic always has priority, web content filtering and logging to meet legal requirements. (4) Possibly a separate Internet link or bandwidth allocation so patient traffic does not slow hospital systems."),
    ("10. JDWNRH Hospital Management has decided to extend e-PIS system access to doctors and nurses in Mongar Regional Referral Hospital over DrukREN. Explain how you would ensure secure connection between the two hospitals.", 3,
     [("Site-to-site VPN (IPsec) between the two hospitals' border routers/ firewalls over DrukREN: encryption, integrity, mutual authentication with certificates/ pre-shared keys (1)", 1),
      ("Access control: firewall rules/ ACLs allowing only Mongar's subnets to the e-PIS servers and ports (least privilege) (1)", 1),
      ("Application security: HTTPS/ TLS, user accounts with strong passwords/ MFA and role-based access, logging and monitoring (1)", 1)],
     "Set up a site-to-site IPsec VPN tunnel over DrukREN between the firewall/ border router at JDWNRH and the one at Mongar Regional Referral Hospital: all traffic is encrypted (e.g. AES), protected against tampering (integrity) and the two sites authenticate each other with certificates or strong pre-shared keys. On the JDWNRH firewall, allow only Mongar's internal subnets through the tunnel and only to the e-PIS servers and ports (least privilege). At the application level, use HTTPS/ TLS, individual user accounts for doctors and nurses with strong passwords or multi-factor authentication and role-based access to patient records, and log and monitor all access."),
])
for x in Q:
    if x.get("key") in ("C1Q1", "C1Q2", "C1Q3", "C1Q6", "C2Q2"):
        x["issues"] = DRAW
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions (6 questions)", "type": "short_answer", "count": 1, "marks_each": 20, "answer_any": None},
    {"title": "Section B: Case study (answer either Case I or Case II)", "type": "passage", "count": 2, "marks_each": 50, "answer_any": 1},
]
