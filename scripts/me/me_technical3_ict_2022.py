"""ME Technical Paper III (Subject Specialisation Paper), ICT, BCSE 2022 - real paper (PDF sent by the founder, 30 Nov 2026).
Same layout as the 2025 ICT paper (the latest): Part II short answers totalling 20 marks, kept together as one group.
The 2022 paper has 3 short answers (10 + 5 + 5 = 20 marks) instead of 6: kept as printed, the group still totals 20.
Section B as printed (Case I 10/10/5/5/10/10, Case II 15/15/2/2/2/4/4/6 = 50 each). Case I question 6 offers two
alternatives (one INSERT/SELECT/DELETE/UPDATE set, OR four Employee queries); both are kept in one 10-mark question.
Fixes to the PDF: MCQ 1 options were printed b)-e) (re-lettered a)-d); the right code 214673 is printed c), here b);
MCQ 8 options "<!-- →" are Word's arrow autocorrection of "-->"; MCQ 30 option a) "255.255.0" read as 255.255.0.0.
Part II question 1: "int inputArray[SIZE] = {...}" with a variable SIZE does not compile in standard C (a variable-length
array cannot be initialised) - the model answer uses #define SIZE 10 and says so.
Replaced by new MCQs (marked new): 7 (bubble sort "4th iteration": after the 4th pass the answer is c, after the 4th
comparison it is d - both are options), 21 (permission/ grants/ authorization are all used, so "All of the above" is
defensible besides "Authorization"), 22 (no standard methodology is defined as "trial and error"; key not confirmable).
Drawing answers: Case I questions 1 (master page sketch) and 5 (ERD), Case II question 1 (network design).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, ICT): BCSE 2022, batch 1"
GROUP_TAG = "ict2022"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "ict"
ADDS_TO_PAPER = True  # 2025 is the latest ICT paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2022 Main Examination, Technical Paper III, ICT", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "ICT"
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]

MCQ = r"""[
{
"n": 1,
"stem": "If ROSE is coded as 6821, CHAIR is coded as 73456, and PREACH is coded as 961473, then what will be the code for SEARCH?",
"opts": [
"",
"246173",
"214673",
"214763 e) 216473"
]
},
{
"n": 2,
"stem": "Find the value of x in 42 : 20 :: 64 : x",
"opts": [
"31",
"32",
"33",
"34"
]
},
{
"n": 3,
"stem": "What tag is used in html to display a web page inside a web page?",
"opts": [
"<iframe>",
"<page>",
"<content>",
"<aside>"
]
},
{
"n": 4,
"stem": "Select the correct selector to hide an element with id=\"test\"?",
"opts": [
"$(\"test\").hide()",
"$(\"#test\").hide()",
"$(\".test\").hide()",
"$(\"$test\").hide()"
]
},
{
"n": 5,
"stem": "Convert the given infix notation into postfix notation. ((a + b) * c) - d",
"opts": [
"a + b * cd -",
"ab + c * d -",
"abc+c*d",
"a+bc*-d"
]
},
{
"n": 6,
"stem": "Which of the following range of IP addresses is Class C?",
"opts": [
"172.16.x.x",
"192.168.x.x",
"128.13.x.x",
"All of the above"
]
},
{
"n": 7,
"stem": "Choose the correct order of the bubble sort of the following given array in 4th iteration: Given array = [3, 1, 2, 7, 5, 8, 4]",
"opts": [
"[1,3,2,7,5,8,4]",
"[1,2,3,7,5,8,4]",
"[1,2,3,4,5,7,8]",
"[1,2,3,5,7,8,4]"
]
},
{
"n": 8,
"stem": "Which of the following is the HTML Comments?",
"opts": [
"<?-- →",
"<!-- →",
"<!-- --!>",
"</-- →"
]
},
{
"n": 9,
"stem": "What is the octal equivalent of decimal 425?",
"opts": [
"643",
"654",
"652",
"651"
]
},
{
"n": 10,
"stem": "____________is a collection of similar data elements stored at contiguous memory locations.",
"opts": [
"List",
"Collection",
"Array",
"None of the above"
]
},
{
"n": 11,
"stem": "What is one gigabyte equivalent to?",
"opts": [
"1024 KB",
"1024 MB",
"1024 BITS",
"1024 GB"
]
},
{
"n": 12,
"stem": "Which of the following is/are major issues arising out of the growing reliance on information technology? i. Profitability ii. Security threats iii. Privacy concerns Choose the correct option:",
"opts": [
"i and ii Only",
"i and iii Only",
"ii and iii Only",
"All of the above"
]
},
{
"n": 13,
"stem": "A variable which is declared inside a method is called ___________ variable.",
"opts": [
"Public",
"Private",
"Local",
"Static"
]
},
{
"n": 14,
"stem": "In OOP, when two or more methods in the same class have the same name but different parameters, it is called:",
"opts": [
"Overriding",
"Overloading",
"Multiplexing",
"Duplexing"
]
},
{
"n": 15,
"stem": "Which of the following is NOT the mobile app development framework?",
"opts": [
"Ionic",
"Flutter",
"React Native",
"Laravel"
]
},
{
"n": 16,
"stem": "Which topology combines characteristics of linear bus and star topologies?",
"opts": [
"Ring topology",
"A hybrid topology",
"A tree topology",
"Mesh topology"
]
},
{
"n": 17,
"stem": "How many hosts/machines can be attached to a network using a class B address?",
"opts": [
"65534",
"128",
"256",
"16,777,212"
]
},
{
"n": 18,
"stem": "Mapping of name to an IP address is done by:",
"opts": [
"Address Resolution Protocol",
"Domain Name Server",
"Reverse address resolution protocol",
"Ethernet"
]
},
{
"n": 19,
"stem": "What are the subnet masks in dotted decimal notation for /20 networks?",
"opts": [
"255.255.252.0",
"255.255.255.0",
"255.255.254.0",
"255.255.240.0"
]
},
{
"n": 20,
"stem": "____________ means that the data contained in the database is both accurate and consistent.",
"opts": [
"Data Binding",
"Data Mining",
"Data Integrity",
"Data Checking"
]
},
{
"n": 21,
"stem": "The DBA grants different types of ________for data access to the various users of the database.",
"opts": [
"Permission",
"Grants",
"Authorization",
"All of the above"
]
},
{
"n": 22,
"stem": "Which of the following methodologies seeks to develop software by a Trial and Error approach?",
"opts": [
"OOP",
"Structured Programming",
"Evolutionary Programming",
"None of above"
]
},
{
"n": 23,
"stem": "Choose the odd tag of the HTML:",
"opts": [
"table",
"td",
"tr",
"form"
]
},
{
"n": 24,
"stem": "A table column that contains values that are primary-key values in another table.",
"opts": [
"Primary Key",
"Relation Key",
"Foreign Key",
"Value Key"
]
},
{
"n": 25,
"stem": "If a relation has several candidate keys, one is chosen arbitrarily to be the __________ key.",
"opts": [
"Primary",
"Foreign",
"Candidate",
"Secondary"
]
},
{
"n": 26,
"stem": "In a hierarchical database, the parent-child relationship is:",
"opts": [
"Many to Many",
"Many to one",
"One to one",
"One to Many"
]
},
{
"n": 27,
"stem": "A sorting algorithm which can prove to be a best time algorithm in one case and a worst time algorithm at another time:",
"opts": [
"Selection Sort",
"Quick Sort",
"Heap Sort",
"All of the above"
]
},
{
"n": 28,
"stem": "Which of the following is the feature of queue?",
"opts": [
"LIFO",
"LILO",
"FIFO",
"FILO"
]
},
{
"n": 29,
"stem": "A new technology which provides the ability to create an artificial world and have people interact with it is called:",
"opts": [
"Tele-communication",
"Tele-virtuality",
"Virtual Reality",
"3D Reality"
]
},
{
"n": 30,
"stem": "As network administrator, what is the subnet mask that allows 510 hosts given the IP address 172.30.0.0?",
"opts": [
"255.255.0",
"255.255.248.0",
"255.255.252.0",
"255.255.254.0"
]
}
]"""
FIX = {1: {"opts": ["246173", "214673", "214763", "216473"]},
       5: {"stem": "Convert the given infix notation into postfix notation.\n((a + b) * c) - d"},
       8: {"opts": ["<?-- -->", "<!-- -->", "<!-- --!>", "</-- -->"]},
       12: {"stem": "Which of the following is/are major issues arising out of the growing reliance on information technology?\ni. Profitability\nii. Security threats\niii. Privacy concerns\nChoose the correct option:"},
       30: {"opts": ["255.255.0.0", "255.255.248.0", "255.255.252.0", "255.255.254.0"]}}
KEY = {
    1: ("b", "Letter codes from the three words: S=2, E=1, A=4, R=6, C=7, H=3, so SEARCH = 214673."),
    2: ("a", "42/2 - 1 = 20, so 64/2 - 1 = 31."), 3: ("a", "<iframe> embeds another web page."), 4: ("b", "jQuery selects an id with '#': $(\"#test\").hide()."),
    5: ("b", "(a + b) → ab+; × c → ab+c*; - d → ab+c*d-."), 6: ("b", "Class C covers 192.0.0.0-223.255.255.255; 172.16 and 128.13 are class B."),
    8: ("b", "HTML comments are written <!-- comment -->."), 9: ("d", "425 = 6 × 64 + 5 × 8 + 1, so 651 in octal."),
    10: ("c", "An array stores elements of the same type in contiguous memory."), 11: ("b", "1 GB = 1024 MB (binary units)."),
    12: ("c", "Security threats and privacy concerns; profitability is not an issue of reliance on IT."), 13: ("c", "A variable declared inside a method is local to it."),
    14: ("b", "Same name, different parameters in one class = method overloading."), 15: ("d", "Laravel is a PHP web framework; Ionic, Flutter and React Native build mobile apps."),
    16: ("c", "A tree topology links star-configured groups along a bus backbone."), 17: ("a", "Class B has 16 host bits: 2¹⁶ - 2 = 65,534 hosts."),
    18: ("b", "DNS maps names to IP addresses (ARP maps IP to MAC)."), 19: ("d", "/20 = 11111111.11111111.11110000.00000000 = 255.255.240.0."),
    20: ("c", "Data integrity is the accuracy and consistency of stored data."), 23: ("d", "<table>, <td> and <tr> are table tags; <form> is not."),
    24: ("c", "A foreign key holds primary-key values of another table."), 25: ("a", "The candidate key chosen is the primary key."),
    26: ("d", "In a hierarchical model each parent can have many children, each child one parent."),
    27: ("b", "Quick sort is O(n log n) on average/ best but O(n²) in the worst case."), 28: ("c", "A queue is first in, first out."),
    29: ("c", "Virtual reality creates an artificial world users interact with."),
    30: ("d", "510 hosts need 9 host bits (2⁹ - 2 = 510): /23 = 255.255.254.0."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Bubble sort is applied (ascending) to the array [5, 1, 4, 2, 8]. What is the array after the FIRST complete pass?", ["[1, 4, 2, 5, 8]", "[1, 2, 4, 5, 8]", "[1, 5, 4, 2, 8]", "[5, 1, 4, 2, 8]"], "a",
            "Pass 1 swaps (5,1), (5,4), (5,2), then 5 < 8: [1, 4, 2, 5, 8]."),
    new_mcq(2, T, "Which SQL statement gives a user the right to read a table?", ["GRANT SELECT ON table_name TO user_name;", "REVOKE SELECT ON table_name FROM user_name;", "COMMIT;", "ALTER USER user_name;"], "a",
            "GRANT gives privileges; REVOKE removes them."),
    new_mcq(3, T, "Which software development model delivers the system in short cycles (sprints), each producing working software?", ["Waterfall", "Agile (e.g. Scrum)", "Big Bang", "V-model"], "b",
            "Agile methods such as Scrum work in short iterations, each delivering working software."),
]
SA = [
    ("""Complete the following C program to sort the given array. (10 marks)
void main ()
{
  int SIZE = 10;
  int inputArray[SIZE] = {10, 23, 14, 12, 9, 4, 11, 5, 1, 2};
  //Declare required variables below (3 marks)
  .......
  //Write outer loop (1 mark)
  {
    //Write inner loop (1 mark)
    {
      //Complete condition check (1 mark)
      if(inputArray[?] > inputArray[?])
      {
        //Write code to swap numbers (3 marks)
      }
    } // inner loop end
  } //outer loop end
  //Print the sorted array (1 mark)
  .....
}""", 10,
     [("Declare loop counters and a temporary variable: int i, j, temp; (3)", 3), ("Outer loop: for (i = 0; i < SIZE - 1; i++) (1)", 1), ("Inner loop: for (j = 0; j < SIZE - 1 - i; j++) (1)", 1),
      ("Condition: if (inputArray[j] > inputArray[j + 1]) (1)", 1), ("Swap: temp = inputArray[j]; inputArray[j] = inputArray[j + 1]; inputArray[j + 1] = temp; (3)", 3),
      ("Print with a loop: for (i = 0; i < SIZE; i++) printf(\"%d \", inputArray[i]); (1)", 1)],
     """Bubble sort (ascending):
#include <stdio.h>
#define SIZE 10          /* standard C cannot initialise an array whose size is a variable */
int main(void)
{
    int inputArray[SIZE] = {10, 23, 14, 12, 9, 4, 11, 5, 1, 2};
    int i, j, temp;                                  /* required variables */
    for (i = 0; i < SIZE - 1; i++)                   /* outer loop: one pass per element */
    {
        for (j = 0; j < SIZE - 1 - i; j++)           /* inner loop: compare neighbours */
        {
            if (inputArray[j] > inputArray[j + 1])   /* condition check */
            {
                temp = inputArray[j];                /* swap */
                inputArray[j] = inputArray[j + 1];
                inputArray[j + 1] = temp;
            }
        }
    }
    for (i = 0; i < SIZE; i++)                       /* print the sorted array */
        printf("%d ", inputArray[i]);
    return 0;
}
Output: 1 2 4 5 9 10 11 12 14 23"""),
    ("What is DNS and IP? How are they related to each other, give one example? (2 + 2 + 1 marks)", 5,
     [("DNS: Domain Name System - hierarchical, distributed system that translates domain names into IP addresses (2)", 2),
      ("IP: Internet Protocol address - numeric logical address identifying a device on a network (IPv4 32-bit, IPv6 128-bit); IP routes packets (2)", 2),
      ("Relation and example: DNS resolves the name to the IP address the computer then uses, e.g. www.google.com → 142.250.x.x, or nslookup a site (1)", 1)],
     "DNS (Domain Name System) is the internet's hierarchical, distributed naming system that translates human-readable domain names into IP addresses (and back, in reverse lookups). An IP address (Internet Protocol address) is the numeric logical address that identifies a device on a network so that packets can be routed to it - IPv4 is 32 bits (e.g. 192.168.1.10), IPv6 128 bits. Relation: people use names, computers use IP addresses; when a user types a domain name, the computer asks a DNS server, which returns the matching IP address, and the browser then connects to that IP address. Example: typing www.google.com - DNS returns an address such as 142.250.183.4 and the browser connects to it (seen with nslookup www.google.com)."),
    ("""What do the following acronyms stand for? (5 marks)
a) DHCP
b) DNS
c) FQDN
d) WWW
e) ERP""", 5,
     [("a) DHCP - Dynamic Host Configuration Protocol (1)", 1), ("b) DNS - Domain Name System (1)", 1), ("c) FQDN - Fully Qualified Domain Name (1)", 1), ("d) WWW - World Wide Web (1)", 1), ("e) ERP - Enterprise Resource Planning (1)", 1)],
     "a) DHCP - Dynamic Host Configuration Protocol.\nb) DNS - Domain Name System (or Domain Name Server).\nc) FQDN - Fully Qualified Domain Name.\nd) WWW - World Wide Web.\ne) ERP - Enterprise Resource Planning."),
]
for i, (s, mk, kp, mod) in enumerate(SA):
    Q.append(dict(key=f"S{i + 1}", real=True, type="short_answer", marks=mk, topic=T, group="me-technical-3-ict2022-part2", pos=i + 1,
                  stem=f"Part II, question {i + 1}. {s}" if "marks)" in s.split("\n")[0] else f"Part II, question {i + 1}. {s} ({mk} marks)", key_points=kp, model=mod))
C1 = """CASE I
Recently one of the offices was set up with a new management team to provide public services. The management decided to have the following features in the database system:
- Online system to be developed, where users can lodge the appointment for the service.
- Publish public information and announcements on the site by webmaster.
- System should have secure user registration and integrated with the external system for validation.
- Different level of system users with different privileges to be maintained.
Based on the above requirements, answer the following questions."""
C2 = """CASE II
Recently, a new private company has called for a campus network design and you are being asked to lead the team in designing the campus network. The campus network is a network that has multiple LANs interconnected.
The LANs are located in multiple buildings close together and interconnected with switches and routers. So, you as the network team leader, you are required to do the planning and design of a very simple campus network that includes network design, IP subnetting, VLAN configuration, and routed network configuration.
Based on the above required information, answer the following questions."""
Q += case("ict2022", 1, T, C1, items=[
    ("1. Design/ sketch the master template page of the website containing: logo, header, footer, menus, main content, news link, vacancy link.", 10,
     [("Header with logo, site title and login/ register button; main navigation menu (Home, Services, Book appointment, Announcements, About, Contact)", 4),
      ("Main content area (welcome/ service information, appointment form or listings), side panel/ section with News and Vacancy links", 4), ("Footer (contact details, links, copyright, privacy policy); clear labelled layout, responsive", 2)],
     "Sketch (drawn as boxes): Header across the top - office logo on the left, site name, search box and Login/Register on the right. Navigation menu bar below it - Home, Services, Book an Appointment, Announcements, Downloads, About Us, Contact. Body in two columns - main content area (welcome text, service information, appointment form or the page's content) and a side bar with 'Latest News' links and 'Vacancies' links (and quick links). Footer across the bottom - address, phone, email, social media links, privacy policy, copyright and 'last updated'. The same master template (header, menu, footer) is reused on every page, and the layout is responsive for mobile phones."),
    ("2. What are the available front end, back end tools? Which one you will use in this project as front end and back end and why?", 10,
     [("Front end tools: HTML5, CSS3, JavaScript; frameworks React, Angular, Vue, Bootstrap/ Tailwind; mobile Flutter/ React Native", 3), ("Back end tools: PHP/ Laravel, Python/ Django/ Flask, Node.js/ Express, Java/ Spring, .NET; databases MySQL, PostgreSQL, Oracle, SQL Server", 3),
      ("A justified choice (e.g. React + Bootstrap front end; Laravel or Django with MySQL/ PostgreSQL back end): open source/ cost, security features (authentication, roles, CSRF), API integration with external validation, community, local skills, scalability", 4)],
     "Front-end tools (what the user sees): HTML5, CSS3 and JavaScript, with frameworks/ libraries such as React, Angular or Vue and CSS frameworks such as Bootstrap or Tailwind. Back-end tools (server logic and data): PHP (Laravel), Python (Django, Flask), JavaScript (Node.js/Express), Java (Spring Boot), C# (.NET), with databases such as MySQL, PostgreSQL, Oracle or SQL Server. Choice: front end React (or Vue) with Bootstrap - responsive pages that work on phones, reusable components for the master template, a large community. Back end Laravel (PHP) or Django (Python) with PostgreSQL/MySQL - open source (no licence cost), built-in authentication, role-based permissions for the different user levels, protection against SQL injection, CSRF and XSS, easy REST APIs to integrate with the external validation system (e.g. the national ID/ digital identity service), an admin panel for the webmaster to publish announcements, and local developers know these tools."),
    ("3. What is RDBMS and give 3 examples of databases that are commonly used?", 5,
     [("RDBMS: Relational Database Management System - stores data in related tables (rows and columns) linked by keys, uses SQL, enforces integrity, ACID transactions", 2), ("Examples (any 3): MySQL, PostgreSQL, Oracle Database, Microsoft SQL Server, MariaDB, SQLite, IBM Db2", 3)],
     "An RDBMS (Relational Database Management System) is software that stores data in tables (relations) of rows and columns, links tables through primary and foreign keys, uses SQL to define and query data, enforces integrity constraints and supports ACID transactions and multi-user access control. Common examples: MySQL, PostgreSQL, Oracle Database, Microsoft SQL Server (also MariaDB, SQLite, IBM Db2)."),
    ("4. CRUD is commonly used in system development, what is its acronym and who uses it?", 5,
     [("CRUD = Create, Read, Update, Delete - the four basic operations on stored data (SQL INSERT, SELECT, UPDATE, DELETE; HTTP POST, GET, PUT/PATCH, DELETE)", 3), ("Used by developers/ programmers, database administrators and through the application by end users and admins (e.g. webmaster publishing, users booking appointments), each according to privileges", 2)],
     "CRUD stands for Create, Read, Update and Delete - the four basic operations on data in a database or application (SQL INSERT, SELECT, UPDATE, DELETE; in REST APIs POST, GET, PUT/PATCH, DELETE). It is used by software developers when designing and coding applications and APIs, by database administrators managing data, and indirectly by end users through the system's screens - e.g. a citizen creates and views an appointment, the webmaster creates, updates and deletes announcements - with each role allowed only the operations its privileges permit."),
    ("5. Identify the required entities and attributes of the entity. Draw ERD diagrams and their relationships.", 10,
     [("Entities with attributes and keys, e.g. User (UserID PK, CID, Name, Email, Phone, PasswordHash, RoleID FK), Role (RoleID, RoleName, Privileges), Service (ServiceID, Name, Description), Appointment (AppointmentID, UserID FK, ServiceID FK, Date, Time, Status), Announcement (AnnouncementID, Title, Content, PublishedOn, PostedBy FK), Vacancy/ News", 5),
      ("ERD drawn with relationships and cardinality: Role-User 1:M, User-Appointment 1:M, Service-Appointment 1:M, User(webmaster)-Announcement 1:M", 5)],
     "Entities (PK, FK): User (UserID PK, CID number, Name, Email, Phone, PasswordHash, RoleID FK, Verified); Role (RoleID PK, RoleName - citizen, staff, webmaster, administrator; Privileges); Service (ServiceID PK, ServiceName, Description, Department); Appointment (AppointmentID PK, UserID FK, ServiceID FK, AppointmentDate, TimeSlot, Status, CreatedOn); Announcement (AnnouncementID PK, Title, Content, Type - news/ vacancy/ notice, PublishedOn, PostedBy FK → User). ERD (drawn with boxes and crow's-foot lines): Role 1 - M User (each user has one role); User 1 - M Appointment; Service 1 - M Appointment (so User and Service are M:N through Appointment); User (webmaster) 1 - M Announcement."),
    ("""6. Answer EITHER (i) OR (ii).
(i) Write one INSERT, SELECT, DELETE and UPDATE statements for any above one entity. What is the Primary key?
OR
(ii) Write the SQL query for the following: select a record from the Employee whose EmpID is '202201001' (2 marks); select all records from the Employee whose firstName starts with 'John' (2 marks); delete all records from the Employee whose EmpID is '202101002' (2 marks); update all lastName of the Employee to 'Dojee' whose EmpID starts with '2020' (4 marks).""", 10,
     [("(i) Correct INSERT, SELECT, DELETE and UPDATE statements on one entity (2 each) and primary key defined - a column (or columns) uniquely identifying each row, not null, e.g. AppointmentID (2). OR (ii) SELECT * ... WHERE EmpID = '202201001' (2); SELECT * ... WHERE firstName LIKE 'John%' (2); DELETE FROM Employee WHERE EmpID = '202101002' (2); UPDATE Employee SET lastName = 'Dojee' WHERE EmpID LIKE '2020%' (4)", 10)],
     """(i) On Appointment(AppointmentID, UserID, ServiceID, AppointmentDate, TimeSlot, Status):
INSERT INTO Appointment (AppointmentID, UserID, ServiceID, AppointmentDate, TimeSlot, Status) VALUES (1001, 25, 3, '2022-10-20', '10:00', 'Booked');
SELECT * FROM Appointment WHERE UserID = 25;
UPDATE Appointment SET Status = 'Completed' WHERE AppointmentID = 1001;
DELETE FROM Appointment WHERE AppointmentID = 1001;
Primary key: the column (or set of columns) whose value uniquely identifies each row and cannot be NULL - here AppointmentID.
OR (ii)
SELECT * FROM Employee WHERE EmpID = '202201001';
SELECT * FROM Employee WHERE firstName LIKE 'John%';
DELETE FROM Employee WHERE EmpID = '202101002';
UPDATE Employee SET lastName = 'Dojee' WHERE EmpID LIKE '2020%';"""),
])
Q += case("ict2022", 2, T, C2, items=[
    ("1. Provide a physical network design connecting 4 LANs illustrating the core, distribution and access layers of the required campus network. Label the required hardware appropriately with short description of the design to address traffic congestion and redundancy.", 15,
     [("Diagram: core layer (two redundant multilayer core switches), distribution switches per building, access switches for each of the 4 LANs, edge router/ firewall to the internet, server farm", 6), ("Labels for hardware and links (fibre uplinks, copper to desks, VLANs per LAN)", 3),
      ("Congestion: high-speed uplinks (10 Gbps fibre), link aggregation (EtherChannel/ LACP), VLANs to cut broadcasts, QoS, inter-VLAN routing at distribution; redundancy: dual core, dual uplinks from each switch, STP/ RSTP, HSRP/ VRRP gateways, redundant power/ ISPs", 6)],
     "Diagram (drawn): Internet → edge router(s) with firewall → two core multilayer switches (Core-1, Core-2) joined by an aggregated 10 Gbps link. Each building has a distribution multilayer switch (or a pair) with a fibre uplink to each core switch. Below each distribution switch, access switches serve the four LANs (e.g. LAN 1 Administration, LAN 2 Finance, LAN 3 Engineering, LAN 4 Staff/ Wi-Fi) with PCs, printers, IP phones and wireless access points on Cat6 cable. A server farm (web, email, DHCP, DNS) connects to the core/ data-centre switches. Congestion: 10 Gbps fibre uplinks, link aggregation (LACP), one VLAN/ subnet per LAN to limit broadcast domains, inter-VLAN routing at the distribution layer and QoS for voice/ critical traffic. Redundancy: two core switches, dual uplinks from every distribution and access switch, Rapid Spanning Tree to block loops, HSRP/VRRP for a redundant default gateway, redundant power supplies and two ISP links."),
    ("2. Prepare the IPv4 planning for 4 LANs that can support 200 users or devices.", 15,
     [("Each LAN needs ≥ 200 hosts → 8 host bits: /24 (254 usable hosts) per LAN; e.g. from private 192.168.0.0/22 (or 10.x.x.x)", 5),
      ("Table for each LAN: network address, mask 255.255.255.0, usable range, gateway, broadcast - LAN1 192.168.0.0/24, LAN2 192.168.1.0/24, LAN3 192.168.2.0/24, LAN4 192.168.3.0/24", 8), ("Extra: /30 point-to-point links between routers/ core, management VLAN, DHCP scopes, room for growth", 2)],
     """200 hosts per LAN need 8 host bits (2⁸ - 2 = 254 ≥ 200), so each LAN is a /24 (mask 255.255.255.0). Using the private block 192.168.0.0/22:
LAN 1: network 192.168.0.0/24, hosts 192.168.0.1-192.168.0.254 (gateway .1), broadcast 192.168.0.255.
LAN 2: network 192.168.1.0/24, hosts 192.168.1.1-192.168.1.254, broadcast 192.168.1.255.
LAN 3: network 192.168.2.0/24, hosts 192.168.2.1-192.168.2.254, broadcast 192.168.2.255.
LAN 4: network 192.168.3.0/24, hosts 192.168.3.1-192.168.3.254, broadcast 192.168.3.255.
Each LAN is its own VLAN (VLAN 10, 20, 30, 40) with the gateway on the distribution switch and a DHCP scope (e.g. .10-.250, reserving low addresses for printers and servers). Point-to-point links between routers/ core use /30 subnets from another block (e.g. 10.0.0.0/30, 10.0.0.4/30), plus a management VLAN (e.g. 192.168.10.0/24) and the server subnet; 54 spare addresses per LAN allow growth."""),
    ("3. Where is the campus backbone located in the layers of the campus network that you are proposing?", 2,
     [("In the core layer (high-speed backbone interconnecting the distribution blocks/ buildings)", 2)],
     "The campus backbone is the core layer: the high-speed, redundant switches and fibre links that interconnect the distribution switches of all the buildings and connect to the server farm and the internet edge."),
    ("4. In what layer are the campus network servers (web, email, DHCP, DNS etc.) located?", 2,
     [("In a server farm/ data-centre block connected to the core (distribution layer of the server block); not at the access layer of users", 2)],
     "Campus servers are placed in a server farm (data-centre block) attached to the core layer through its own distribution/ server switches - not in the users' access layer - so that every LAN reaches them over the high-speed backbone and they can be protected by a firewall."),
    ("5. Considering that there are no budget constraints, what type of media (fiber-optic cable or twisted-pair cable) would you choose to interconnect networks in the campus network and why?", 2,
     [("Fibre-optic: much higher bandwidth, long distances between buildings (beyond 100 m), immune to EMI/ lightning ground loops, more secure, future-proof", 2)],
     "Fibre-optic cable: it carries far higher bandwidth (10-100 Gbps), works over the long distances between buildings (twisted pair is limited to 100 m), is immune to electromagnetic interference and to ground-potential differences/ lightning between buildings, is hard to tap, and is future-proof."),
    ("6. What does AAA stand for in network security?", 4,
     [("Authentication - verifying who the user/ device is (passwords, certificates, MFA)", 1.5), ("Authorization - what the authenticated user may access/ do", 1.5), ("Accounting - recording what users did (logs, time, data used, audit); implemented with RADIUS/ TACACS+", 1)],
     "AAA stands for Authentication, Authorization and Accounting. Authentication verifies the identity of a user or device (username and password, certificates, multi-factor). Authorization decides what the authenticated user is allowed to access or do (privilege levels, permitted commands or resources). Accounting records what the user did - login times, commands, data used - for auditing and billing. AAA is usually implemented with a RADIUS or TACACS+ server."),
    ("7. What is HTTPS and SSL? Which among HTTPS and SSL is safer and why?", 4,
     [("HTTPS: HTTP over an encrypted TLS/ SSL connection (port 443) - confidentiality, integrity, server authentication with certificates", 1.5), ("SSL: Secure Sockets Layer - the cryptographic protocol (now replaced by TLS) that encrypts the connection; HTTPS uses SSL/TLS", 1.5),
      ("Comparison: they are not alternatives - HTTPS is as safe as the SSL/TLS version under it; SSL 2.0/3.0 are deprecated/ insecure (POODLE), so HTTPS with TLS 1.2/1.3 is the safer choice", 1)],
     "HTTPS (Hypertext Transfer Protocol Secure) is HTTP carried over an encrypted SSL/TLS connection (port 443): it encrypts web traffic, protects its integrity and authenticates the server with a digital certificate. SSL (Secure Sockets Layer) is the cryptographic protocol that creates that encrypted channel; it has been replaced by TLS (Transport Layer Security). They are not really alternatives: HTTPS uses SSL/TLS underneath. Old SSL versions (2.0, 3.0) are broken and deprecated (e.g. the POODLE attack), so HTTPS running over modern TLS 1.2/1.3 is the safer option."),
    ("8. What is VPN? What are some of the advantages of the VPN and list down the different types of VPN.", 6,
     [("VPN: Virtual Private Network - an encrypted tunnel over a public network (internet) that connects users or sites to a private network securely", 2), ("Advantages: confidentiality and integrity of data, secure remote access, cheaper than leased lines, hides IP/ privacy, connects branch offices, scalable", 2),
      ("Types: remote-access (client) VPN, site-to-site VPN (intranet/ extranet); by protocol IPsec, SSL/TLS VPN, PPTP, L2TP/IPsec, OpenVPN, WireGuard; MPLS VPN", 2)],
     "A VPN (Virtual Private Network) creates an encrypted tunnel across a public network such as the internet, so that a remote user or a branch office can use the private network as if directly connected. Advantages: data is encrypted and protected from eavesdropping and tampering; secure remote access for staff working from home or travelling; much cheaper than private leased lines between offices; hides the user's IP address and improves privacy; easy to scale to new sites and users. Types: remote-access VPN (client to network), site-to-site VPN (network to network - intranet or extranet), and by technology IPsec VPN, SSL/TLS VPN, L2TP/IPsec, PPTP (old, insecure), OpenVPN and WireGuard; providers also offer MPLS VPNs."),
])
for x in Q:
    if x.get("key") in ("C1Q1", "C1Q5", "C2Q1"):
        x["issues"] = DRAW
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions (6 questions)", "type": "short_answer", "count": 1, "marks_each": 20, "answer_any": None},
    {"title": "Section B: Case study (answer either Case I or Case II)", "type": "passage", "count": 2, "marks_each": 50, "answer_any": 1},
]
