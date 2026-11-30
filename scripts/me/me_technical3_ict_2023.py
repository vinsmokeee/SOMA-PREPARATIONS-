"""ME Technical Paper III (Subject Specialisation Paper), ICT, BCSE 2023 - real paper (PDF sent by the founder, 30 Nov 2026).
Same layout as the 2025 ICT paper (the latest): Part II short answers totalling 20 marks, kept together as one group
(question 2 and question 6 parts shown as separate items; marks unchanged). Question 6 b) mentions an "Orders" table that
the paper does not describe: the model answer assumes columns CustomerID and OrderAmount.
Replaced by new MCQs (marked new): 13 (ifconfig/ ipconfig behaviour depends on the operating system), 24 (AR features -
no single defensible option).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, ICT): BCSE 2023, batch 1"
GROUP_TAG = "ict2023"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "ict"
ADDS_TO_PAPER = True  # 2025 is the latest ICT paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2023 Main Examination, Technical Paper III, ICT", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "ICT"
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]

MCQ = r"""[
{
"n": 1,
"stem": "In a computer context, a byte corresponds to a_____ number of bits.",
"opts": [
"4",
"8",
"16",
"24"
]
},
{
"n": 2,
"stem": "Which of the following tags is used to insert more than one graphic in the webpage?",
"opts": [
"<img>",
"<image>",
"<images>",
"<imgs>"
]
},
{
"n": 3,
"stem": "Choose a valid statement that declares and initializes an array.",
"opts": [
"int [ ] A = {1,2,3}",
"int [ ] A = { }",
"int [ ][ ] A = {1,2,3}",
"int [ ] A = (1,2,3)"
]
},
{
"n": 4,
"stem": "What is the output when the following method has been executed? void funcA() { int i, s = 0; for (int k = 0; k < 5; k++) { i = 0; do { i++; s++; } while (i < k); } System.out.println(s); }",
"opts": [
"10",
"11",
"15",
"9"
]
},
{
"n": 5,
"stem": "What is the minimum header size of an IP packet?",
"opts": [
"17 bytes",
"14 bytes",
"24 bytes",
"20 bytes"
]
},
{
"n": 6,
"stem": "In IPv4, class _____________ has the greatest number of addresses in each block.",
"opts": [
"A",
"C",
"D",
"B"
]
},
{
"n": 7,
"stem": "You need to subnet a network that has 5 subnets, each with at least 16 hosts. Which classful subnet mask would you use?",
"opts": [
"255.255.255.248",
"255.255.255.240",
"255.255.255.192",
"255.255.255.224"
]
},
{
"n": 8,
"stem": "The process of evaluating data through analytical and statistical tools:",
"opts": [
"data exploration",
"data mining",
"data analysis",
"data rendering"
]
},
{
"n": 9,
"stem": "Data that sits outside the trend is referred to as a:",
"opts": [
"spike",
"outlier",
"trend",
"Both (a) and (c)"
]
},
{
"n": 10,
"stem": "What are the types of Machine learning?",
"opts": [
"semi-supervised, supervised, and unsupervised",
"semi-supervised, supervised, unsupervised, and reinforcement",
"supervised and unsupervised",
"None of the above"
]
},
{
"n": 11,
"stem": "The binary equivalent of the decimal number 10 is:",
"opts": [
"10",
"1010",
"0101",
"0010"
]
},
{
"n": 12,
"stem": "The first step in System Development Life Cycle is",
"opts": [
"Planning and analysis",
"Database design",
"System design",
"User interface design"
]
},
{
"n": 13,
"stem": "What command is used to display only the enabled network interfaces that are connected to a system?",
"opts": [
"ipconfig",
"ifconfig",
"Both A and B",
"None of the above"
]
},
{
"n": 14,
"stem": "The number of external nodes in a full binary tree with n internal nodes is:",
"opts": [
"n",
"n+2",
"n+1",
"n2"
]
},
{
"n": 15,
"stem": "Data encryption is primarily used to ensure",
"opts": [
"data integrity.",
"data availability.",
"data non-repudiation.",
"data confidentiality."
]
},
{
"n": 16,
"stem": "The two simultaneous VPN technologies used to guarantee privacy for an organization is _________ and __________.",
"opts": [
"SSL and tunneling",
"IPSec and SSL",
"SSL and telnet",
"IPSec and tunnelling"
]
},
{
"n": 17,
"stem": "Applications and services running on distributed networks using virtualized resources is known as",
"opts": [
"soft computing",
"distributed computing",
"cloud computing",
"virtualized computing"
]
},
{
"n": 18,
"stem": "Which of the following is not a DDL command?",
"opts": [
"update",
"create",
"truncate",
"alter"
]
},
{
"n": 19,
"stem": "How can you change \"Tshering\" into \"Pema\" in the \"LastName\" column in the Users table?",
"opts": [
"UPDATE User SET LastName = 'Tshering' INTO LastName = 'Pema'",
"MODIFY Users SET LastName = 'Pema' WHERE LastName = 'Tshering'",
"MODIFY Users SET LastName = 'Tshering' INTO LastName = 'Pema'",
"UPDATE Users SET LastName = 'Pema' WHERE LastName = 'Tshering'"
]
},
{
"n": 20,
"stem": "In the Bitcoin case, blockchain is used in a __________way.",
"opts": [
"centralized",
"decentralized",
"Both (a) and (b)",
"None of the above"
]
},
{
"n": 21,
"stem": "How is Web 3.0 different from Web 2.0?",
"opts": [
"Web 3.0 was created as the internet for big tech corporations.",
"The objectives of Web 3.0 focus on introducing interactive content to the internet.",
"Web 3.0 emphasizes allowing control and ownership over data.",
"Web 3.0 delivers a better user interface than web2"
]
},
{
"n": 22,
"stem": "Which of this is not a Web Server?",
"opts": [
"Nginx",
"Apache",
"Jigsaw",
"HTTP"
]
},
{
"n": 23,
"stem": "The primary function of a web server is to deliver web pages on the requests of clients using the",
"opts": [
"hypertext transfer protocol.",
"file transfer protocol.",
"user datagram transfer protocol.",
"simple mail transfer protocol."
]
},
{
"n": 24,
"stem": "Augmented reality (AR) provides features that are",
"opts": [
"collaborative, virtual, and simulated.",
"3D, Visual and interactive.",
"cost-efficient, sounds, and sensory.",
"computer-generated, sensory, and virtual."
]
},
{
"n": 25,
"stem": "Which of the following is NOT a design principle when it comes to allowing the users to maintain control?",
"opts": [
"Design for direct interaction with object that are displayed",
"Provide flexible interaction",
"Display technical internals from the casual users",
"Allow user interaction to be undo-able"
]
},
{
"n": 26,
"stem": "In the Model-view-controller (MVC) architecture ____________ receives events.",
"opts": [
"modulator",
"transmitter",
"receiver",
"controller"
]
},
{
"n": 27,
"stem": "Which of the following does not follow the MVC architecture pattern?",
"opts": [
"laravel",
"angular.JS",
"react",
"django"
]
},
{
"n": 28,
"stem": "Which of the following typically tracks every online activity a victim engages in, aggregates all data in the background and sends it to third parties?",
"opts": [
"Malware",
"Spyware",
"Adware",
"Ransomware"
]
},
{
"n": 29,
"stem": "Which of the following is the weakest secure encryption?",
"opts": [
"WPA2",
"WEP",
"WPA3",
"WPA"
]
},
{
"n": 30,
"stem": "Which of the following principles is violated if the computer system is inaccessible?",
"opts": [
"access control",
"Authentication",
"Availability",
"confidentiality"
]
}
]"""
FIX = {4: {"stem": "What is the output when the following method has been executed?\nvoid funcA() {\n  int i, s = 0;\n  for (int k = 0; k < 5; k++) {\n    i = 0;\n    do { i++; s++; } while (i < k);\n  }\n  System.out.println(s);\n}"},
       16: {"stem": "The two VPN technologies commonly used to guarantee privacy for an organization are _________ and __________."}}
KEY = {
    1: ("b", "1 byte = 8 bits."), 2: ("a", "Each graphic uses its own <img> tag."), 3: ("a", "int[] A = {1,2,3}; declares and initialises an array."),
    4: ("b", "The do-while runs at least once: k = 0..4 adds 1, 1, 2, 3, 4, so s = 11."), 5: ("d", "The minimum IPv4 header is 20 bytes."),
    6: ("a", "Class A blocks have the most addresses (2²⁴ each)."), 7: ("d", "/27 (255.255.255.224) gives 8 subnets of 30 hosts each."),
    8: ("c", "Data analysis."), 9: ("b", "An outlier."), 10: ("b", "Supervised, unsupervised, semi-supervised and reinforcement learning."),
    11: ("b", "10 = 1010₂."), 12: ("a", "Planning and analysis come first."), 14: ("c", "A full binary tree with n internal nodes has n + 1 leaves."),
    15: ("d", "Encryption protects confidentiality."), 16: ("b", "IPSec and SSL/TLS VPNs."), 17: ("c", "Cloud computing."), 18: ("a", "UPDATE is DML; CREATE, ALTER, TRUNCATE are DDL."),
    19: ("d", "UPDATE Users SET LastName = 'Pema' WHERE LastName = 'Tshering'."), 20: ("b", "Bitcoin's blockchain is decentralised."),
    21: ("c", "Web 3.0 emphasises user control and ownership of data (decentralisation)."), 22: ("d", "HTTP is a protocol, not a server."),
    23: ("a", "Web servers use HTTP."), 25: ("c", "Hiding technical internals from casual users is the principle; displaying them is not."),
    26: ("d", "The controller receives user events."), 27: ("c", "React is a view library, not an MVC framework."), 28: ("b", "Spyware."),
    29: ("b", "WEP is the weakest."), 30: ("c", "Availability."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Which Linux command shows the IP addresses of network interfaces on most modern distributions?", ["ip addr", "dir", "chmod", "ping -a"], "a",
            "'ip addr' (iproute2) replaces the older ifconfig."),
    new_mcq(2, T, "Which technology overlays computer-generated images on a live view of the real world?", ["Virtual reality", "Augmented reality", "Blockchain", "Cloud storage"], "b",
            "AR adds digital content to the real environment; VR replaces it."),
]
SA = [
    ("What is data encryption, and why is it important for data security?", 3,
     [("Converting plaintext into ciphertext with an algorithm and key so only authorised parties can read it", 1.5), ("Importance: confidentiality of data at rest/ in transit, protects against breaches/ theft, integrity and authentication (with hashing/ signatures), compliance/ trust", 1.5)],
     "Data encryption converts readable data (plaintext) into an unreadable form (ciphertext) using an algorithm and a key, so only someone with the correct key can decrypt it. It is important because it keeps data confidential when stored or transmitted - even if devices are stolen or traffic is intercepted - helps ensure integrity and authenticity (with digital signatures), protects personal and financial data, and meets legal and regulatory requirements."),
    ("What are the two main types of data encryption, and how do they differ? (2+2)", 4,
     [("Symmetric: one shared secret key for encryption and decryption; fast, for bulk data; key distribution problem; e.g. AES, DES", 2), ("Asymmetric (public key): public key encrypts, private key decrypts; slower; solves key exchange, digital signatures; e.g. RSA, ECC", 2)],
     "Symmetric encryption uses the same secret key to encrypt and decrypt; it is fast and suits large amounts of data, but the key must be shared securely (e.g. AES, 3DES). Asymmetric (public-key) encryption uses a key pair - a public key to encrypt and a private key to decrypt (or the reverse for signatures); it is slower but solves the key-distribution problem and enables digital signatures (e.g. RSA, ECC). In practice (e.g. HTTPS) asymmetric encryption exchanges a symmetric session key."),
    ("What is data pseudonymization, and how does it differ from data anonymization?", 3,
     [("Pseudonymisation: replacing identifiers with pseudonyms/ tokens; re-identification possible with separately kept key; still personal data", 1.5), ("Anonymisation: irreversibly removing identifying information so individuals cannot be re-identified; no longer personal data", 1.5)],
     "Pseudonymisation replaces direct identifiers (name, CID number) with pseudonyms or tokens, while the mapping key is kept separately; the data can be re-identified by whoever holds the key, so it is still personal data. Anonymisation irreversibly removes or alters identifying information (removing, aggregating, generalising) so that individuals can no longer be identified by any reasonable means; anonymised data is no longer personal data."),
    ("Given an IP address of 192.168.10.0/24, calculate the number of host addresses available on each subnet.", 2,
     [("/24 → 8 host bits → 2⁸ - 2 = 254 usable host addresses (network and broadcast excluded)", 2)],
     "A /24 leaves 32 - 24 = 8 host bits, giving 2⁸ = 256 addresses, of which 2 are reserved (network 192.168.10.0 and broadcast 192.168.10.255), so 254 usable host addresses (192.168.10.1 to 192.168.10.254)."),
    ("What is the subnet mask for the IP address range 172.16.0.0 to 172.16.31.255?", 2,
     [("Range = 32 × 256 = 8192 addresses = 2¹³ → 13 host bits → /19 → 255.255.224.0", 2)],
     "The range covers 32 × 256 = 8,192 addresses = 2¹³, so 13 host bits and 19 network bits: prefix /19, subnet mask 255.255.224.0."),
    ("Consider a database table named \"Employees\" with columns: EmployeeID, FirstName, LastName, Department, and Salary. a) Write an SQL query to retrieve the top 5 highest-paid employees along with their department.", 3,
     [("SELECT names, Department, Salary FROM Employees ORDER BY Salary DESC with LIMIT 5 (or TOP 5/ FETCH FIRST 5 ROWS ONLY)", 3)],
     "SELECT EmployeeID, FirstName, LastName, Department, Salary\nFROM Employees\nORDER BY Salary DESC\nLIMIT 5;\n(SQL Server: SELECT TOP 5 ...; Oracle: FETCH FIRST 5 ROWS ONLY.)"),
    ("b) Write an SQL query to calculate the total number of orders and the average order amount for each customer from the \"Orders\" table.", 3,
     [("SELECT CustomerID, COUNT(*) AS TotalOrders, AVG(OrderAmount) AS AvgAmount FROM Orders GROUP BY CustomerID", 3)],
     "Assuming Orders(OrderID, CustomerID, OrderDate, OrderAmount):\nSELECT CustomerID, COUNT(OrderID) AS TotalOrders, AVG(OrderAmount) AS AverageOrderAmount\nFROM Orders\nGROUP BY CustomerID;"),
]
for i, (s, mk, kp, mod) in enumerate(SA):
    Q.append(dict(key=f"S{i + 1}", real=True, type="short_answer", marks=mk, topic=T, group="me-technical-3-ict2023-part2", pos=i + 1,
                  stem=f"Part II, question {min(i + 1, 6)}. {s} ({mk} marks)", key_points=kp, model=mod))
C1 = """CASE I
Thimphu Thromde wants to implement a Database Management System (DBMS) along with a Mobile App to enable citizens to log in using their digital IDs and report water, drain, light, and garbage-related issues to the office. The system should store issue details, track their status, and allow the municipality to respond and resolve them efficiently. Based on the above information,"""
C2 = """CASE II
You are tasked with designing a logical network diagram to connect three different offices for a new business. The network should incorporate features such as redundancy, defining the necessary network layers, determining the appropriate media type to use, and preparing an IPv4 addressing plan. Present your design holistically for ultimate connectivity, reliability, and security."""
SCHEMA = "Citizen(CitizenID, NDI_ID, Name, Phone, Email), Issue(IssueID, CitizenID, CategoryID, Description, Latitude, Longitude, PhotoURL, ReportedOn, Status), Category(CategoryID, Name), Staff(StaffID, Name, Department), Response(ResponseID, IssueID, StaffID, Remarks, UpdatedOn, NewStatus)"
Q += case("ict2023", 1, T, C1, items=[
    ("1. What are the main entities involved in the Citizen Issue Reporting system? Provide a list of their attributes and identify the keys.", 8,
     [("Entities: Citizen, Issue (Report), Issue Category/ Type, Staff/ Department, Response/ Status update (Location optional)", 3), ("Attributes for each", 3), ("Primary keys and foreign keys identified (e.g. Issue.CitizenID FK)", 2)],
     f"Entities with attributes (PK underlined as 'PK', FK as 'FK'): Citizen (CitizenID PK, NDI digital ID, Name, Phone, Email); Issue (IssueID PK, CitizenID FK, CategoryID FK, Description, Latitude, Longitude, PhotoURL, ReportedOn, Status); Category (CategoryID PK, Name - water, drain, light, garbage); Staff (StaffID PK, Name, Department, Phone); Response (ResponseID PK, IssueID FK, StaffID FK, Remarks, UpdatedOn, NewStatus). Schema: {SCHEMA}."),
    ("2. Create a Level 0 Data Flow Diagram (DFD) for the Mobile App, illustrating the main modules and their interactions.", 6,
     [("External entities: Citizen, Thromde staff/ admin, NDI (digital ID) service", 2), ("Processes: login/ authentication, report issue, track status, assign/ respond, notify, analytics/ reports", 2), ("Data stores (citizens, issues, responses) and labelled data flows", 2)],
     "Level 0 DFD (drawn): external entities Citizen, Thromde Staff and NDI Authentication Service. Processes: 1.0 Login (citizen credentials → NDI → token); 2.0 Report Issue (category, description, photo, GPS → Issues store); 3.0 Track Status (citizen queries Issues store); 4.0 Assign and Resolve (staff reads new issues, writes responses and status → Responses store); 5.0 Notify (status updates → citizen); 6.0 Reports/Analytics (Issues and Responses stores → management). Data stores D1 Citizens, D2 Issues, D3 Responses, with labelled arrows."),
    ("3. Identify the relationships between the entities. Specify the cardinality (one-to-one, one-to-many, or many-to-many) of each relationship.", 4,
     [("Citizen-Issue 1:M; Category-Issue 1:M; Issue-Response 1:M; Staff-Response 1:M (Staff-Issue M:N via assignment/ response)", 4)],
     "Citizen reports Issue: one-to-many (a citizen can report many issues; each issue has one reporter). Category classifies Issue: one-to-many. Issue has Responses: one-to-many (several status updates). Staff writes Responses: one-to-many; so Staff and Issue are many-to-many, resolved through Response (or an Assignment table)."),
    ("4. What security measures should be implemented to protect citizens' sensitive information in the Mobile App and DBMS? List down the potential privacy concerns that might arise when citizens use the Mobile App to report issues. (5 + 3)", 8,
     [("Security (5): NDI/ strong authentication and MFA, role-based access control, encryption in transit (TLS) and at rest, input validation/ prevent SQL injection, secure APIs, audit logs, backups, patching, data minimisation", 5),
      ("Privacy concerns (3): location tracking, exposure of identity/ contact details, photos showing people/ homes, misuse or sharing with third parties, data retention, profiling", 3)],
     "Security measures: authentication through the national digital ID (NDI) with multi-factor options; role-based access so staff see only what they need; HTTPS/TLS for all traffic and encryption of personal data at rest; secure APIs with tokens; parameterised queries to prevent SQL injection; audit logs; regular patching, backups and vulnerability testing; data minimisation and retention limits. Privacy concerns: continuous or precise location tracking; exposure of a reporter's identity to neighbours or staff (retaliation); photos capturing people, vehicles or homes; sharing data with third parties; keeping data longer than needed; profiling citizens' activity."),
    ("5. What role does data analytics play in the municipality's decision-making process using the DBMS data?", 4,
     [("Identify hotspots and trends (maps by area/ category/ season), measure response times/ KPIs, plan budgets and maintenance, predict problems, evidence-based policy, accountability dashboards", 4)],
     "Analytics turns reports into evidence: maps of hotspots show where drains block or lights fail most; trends by category and season help plan preventive maintenance (e.g. before monsoon); response and resolution times measure staff performance; budgets and staff can be allocated where demand is highest; predictive models anticipate failures; and public dashboards improve accountability and trust."),
    ("6. Explain the significance of implementing digital ID authentication and geolocation in the Mobile App.", 4,
     [("Digital ID: verified identity, prevents fake/ spam reports, accountability, single sign-on, secure, follow-up with citizen", 2), ("Geolocation: exact issue location, faster dispatch, mapping/ hotspot analysis, avoids duplicate reports, routing", 2)],
     "Digital ID (NDI) authentication verifies that reports come from real citizens, reducing spam and false reports, enables secure single sign-on without new passwords and lets the Thromde contact the reporter. Geolocation attaches the exact GPS position of the problem, so crews find it quickly, duplicates can be detected, issues can be mapped for analysis and work can be routed efficiently."),
    (f"7. Write an SQL query to retrieve all the issues that have an \"Unsolved\" status. (Assume tables: {SCHEMA}.)", 4,
     [("SELECT * FROM Issue WHERE Status = 'Unsolved';", 4)],
     "SELECT IssueID, CitizenID, CategoryID, Description, ReportedOn\nFROM Issue\nWHERE Status = 'Unsolved';"),
    ("8. Write an SQL query to retrieve the top 3 most reported issues between two specific dates, ordered by the number of times each issue has been reported.", 4,
     [("SELECT category/ issue type, COUNT(*) FROM Issue (join Category) WHERE ReportedOn BETWEEN date1 AND date2 GROUP BY type ORDER BY COUNT DESC LIMIT 3", 4)],
     "SELECT c.Name AS IssueType, COUNT(*) AS TimesReported\nFROM Issue i JOIN Category c ON c.CategoryID = i.CategoryID\nWHERE i.ReportedOn BETWEEN '2023-01-01' AND '2023-06-30'\nGROUP BY c.Name\nORDER BY TimesReported DESC\nLIMIT 3;"),
    ("9. Write an SQL query to retrieve the names and email addresses of citizens who reported issues that are still open.", 4,
     [("SELECT DISTINCT c.Name, c.Email FROM Citizen c JOIN Issue i ON i.CitizenID = c.CitizenID WHERE i.Status <> 'Resolved' (or = 'Open')", 4)],
     "SELECT DISTINCT c.Name, c.Email\nFROM Citizen c JOIN Issue i ON i.CitizenID = c.CitizenID\nWHERE i.Status IN ('Open', 'Unsolved', 'In progress');"),
    ("10. Write an SQL query to retrieve the total number of issues reported by each citizen.", 4,
     [("SELECT c.CitizenID, c.Name, COUNT(i.IssueID) FROM Citizen c LEFT JOIN Issue i ON ... GROUP BY c.CitizenID, c.Name", 4)],
     "SELECT c.CitizenID, c.Name, COUNT(i.IssueID) AS TotalIssues\nFROM Citizen c LEFT JOIN Issue i ON i.CitizenID = c.CitizenID\nGROUP BY c.CitizenID, c.Name\nORDER BY TotalIssues DESC;"),
])
Q += case("ict2023", 2, T, C2, items=[
    ("1. Prepare a logical network diagram that illustrates the connections between the three office locations, including devices and links. Provide clear labels and descriptions for each element.", 12,
     [("Three sites each with core/ distribution switches, access switches, Wi-Fi APs, end devices, edge router and firewall; servers/ data centre at HQ", 5), ("WAN links between offices (MPLS/ leased line/ site-to-site VPN over internet) with redundant paths (dual links/ ISPs, mesh or ring)", 4), ("Clear labels: device names, link types/ speeds, subnets/ VLANs", 3)],
     "Diagram (drawn): Office A (headquarters) - edge router with two ISP links, firewall, redundant core/distribution switches, access switches per floor/department, wireless access points, server farm (AD, DNS/DHCP, file, application) in a DMZ/server VLAN. Offices B and C - edge router/firewall, distribution and access switches, APs, local printers and PCs. WAN: each office connected to the other two (triangle/mesh) by leased lines or MPLS, with site-to-site IPsec VPN over the internet as backup, so the loss of one link does not isolate any office. Label each device, link type and speed, VLAN and subnet."),
    ("2. Identify and explain the layers of the network architecture required for this design. How does each layer contribute to the overall functionality of the network?", 10,
     [("Hierarchical model: core (high-speed backbone, redundancy, fast switching), distribution (routing between VLANs, policies/ ACLs, aggregation, QoS), access (connect end devices, port security, PoE, VLAN assignment)", 7), ("Plus WAN/ edge and data centre/ server layer; benefits - scalability, fault isolation, easier management", 3)],
     "Using the three-layer hierarchical model: Core layer - the high-speed backbone linking distribution blocks and WAN/edge; built for speed and redundancy with minimal policy. Distribution layer - aggregates access switches, routes between VLANs, applies access control lists, QoS and policies, and provides redundancy (dual uplinks, HSRP/VRRP). Access layer - connects users' PCs, phones, printers and APs, with VLAN assignment, port security and PoE. An edge/WAN block connects the offices and internet through routers and firewalls, and a server/data-centre block hosts shared services. This structure makes the network scalable, easier to manage and troubleshoot, and limits the impact of failures."),
    ("3. Develop an IPv4 addressing plan for the IP block of 172.33.32.0/21. Provide IP address ranges for each office location, including subnets for different departments if needed.", 5,
     [("Block 172.33.32.0-172.33.39.255 (2046 hosts)", 1), ("Split e.g. /23 per office: A 172.33.32.0/23, B 172.33.34.0/23, C 172.33.36.0/23, spare 172.33.38.0/23 for servers/ WAN /30 links/ growth; department subnets /24 or /25 with ranges, gateways", 4)],
     "172.33.32.0/21 covers 172.33.32.0-172.33.39.255 (2,048 addresses). Plan: Office A (HQ) 172.33.32.0/23 (hosts .32.1-.33.254), divided into 172.33.32.0/24 staff, 172.33.33.0/25 finance, 172.33.33.128/25 Wi-Fi; Office B 172.33.34.0/23 (172.33.34.1-172.33.35.254), e.g. /24 staff and /24 Wi-Fi; Office C 172.33.36.0/23 (172.33.36.1-172.33.37.254); remaining 172.33.38.0/23 for servers (172.33.38.0/25), management (172.33.38.128/26), WAN point-to-point links (/30s from 172.33.39.0) and future growth. First usable address in each subnet as the gateway."),
    ("4. Determine the appropriate types of media to use for connecting the three office locations. Justify your choices based on factors like distance, bandwidth, and interference.", 4,
     [("Between offices: single-mode fibre/ leased line/ MPLS for long distance, high bandwidth, immunity to EMI; wireless point-to-point/ microwave or 4G as backup", 2), ("Inside offices: Cat6/ Cat6A UTP to desks (≤100 m), multimode fibre for backbone between floors, Wi-Fi for mobility", 2)],
     "Between offices: single-mode optical fibre (own or ISP leased line/MPLS) - supports long distances (kilometres), very high bandwidth and is immune to electromagnetic interference; a point-to-point microwave or 4G/5G link as a backup path. Inside each office: Cat6/Cat6A copper to desks (up to 100 m, 1-10 Gbps), multimode fibre for the backbone between floors or buildings, and Wi-Fi 6 for mobile users."),
    ("5. Outline the security measures you will implement to protect the network from unauthorized access and data breaches.", 4,
     [("Firewalls/ NGFW and IDS/IPS, VPN encryption between sites, VLAN segmentation and ACLs, 802.1X/ NAC, strong authentication/ MFA, WPA3 Wi-Fi, patching, logging/ SIEM, backups, user training, physical security", 4)],
     "Next-generation firewalls at each edge with IDS/IPS; encrypted site-to-site VPNs; segmentation with VLANs and ACLs (guest, staff, servers); 802.1X network access control and port security; strong passwords and multi-factor authentication; WPA3-Enterprise Wi-Fi; regular patching and hardening of devices; centralised logging and monitoring (SIEM); antivirus/EDR on endpoints; backups; physical security of network rooms; and staff security awareness training."),
    ("6. What is a VLAN (Virtual Local Area Network)?", 3,
     [("Logical grouping of devices into separate broadcast domains on the same physical switches, regardless of location (IEEE 802.1Q tagging); benefits - security, reduced broadcasts, flexible management", 3)],
     "A VLAN is a logical grouping of switch ports and devices into a separate broadcast domain, independent of physical location, configured on switches and carried between them with IEEE 802.1Q tags on trunk links. VLANs separate traffic (e.g. finance, staff, guests), improving security, reducing broadcast traffic and making moves and changes easier; inter-VLAN traffic must be routed."),
    ("7. Explain the concept of subnetting and why it's important in IP networking.", 3,
     [("Dividing a large network into smaller subnetworks by borrowing host bits for the network (subnet mask/ prefix)", 1.5), ("Importance: efficient address use, smaller broadcast domains/ performance, security and segmentation, easier management/ routing", 1.5)],
     "Subnetting divides one IP network into smaller sub-networks by borrowing host bits to extend the network part, defined by the subnet mask or prefix (e.g. a /24 into four /26s). It uses addresses efficiently, reduces broadcast traffic and improves performance, separates departments for security and policy, and simplifies management and routing."),
    ("8. What is the purpose of DNS (Domain Name System) in a network?", 3,
     [("Translates human-readable domain names to IP addresses (and reverse); hierarchical distributed system; records A, AAAA, MX, CNAME; enables email, web, service discovery", 3)],
     "DNS translates human-readable domain names (e.g. www.rcsc.gov.bt) into IP addresses that computers use, and supports reverse lookups. It is a hierarchical, distributed database (root, top-level and authoritative servers) with records such as A/AAAA (addresses), MX (mail), CNAME (aliases); without DNS users would need to remember IP addresses and services like email and web would not be found easily."),
    ("9. What is latency in a network, and how does it affect network performance?", 3,
     [("Latency: time delay for data to travel from source to destination (ms); components - propagation, transmission, processing, queuing", 1.5), ("Effect: slow response, poor real-time apps (VoIP, video, gaming), lower throughput for TCP; reduce via better links, QoS, caching, CDNs", 1.5)],
     "Latency is the time taken for data to travel from source to destination, usually measured in milliseconds (round-trip time with ping). It comes from propagation, transmission, processing and queuing delays. High latency makes applications feel slow, causes poor quality in voice and video calls and online collaboration, and reduces TCP throughput; it can be reduced with shorter and faster links, QoS, less congestion, caching and content delivery networks."),
    ("10. Explain the difference between a router and a switch in a network.", 3,
     [("Switch: layer 2, forwards frames within a LAN using MAC addresses, one broadcast domain per VLAN", 1.5), ("Router: layer 3, forwards packets between different networks using IP addresses and routing tables, connects LAN to WAN/ internet, separates broadcast domains, NAT/ firewall", 1.5)],
     "A switch works at layer 2: it connects devices within the same local network and forwards frames using MAC addresses, learning which port each device is on. A router works at layer 3: it connects different networks (e.g. LAN to WAN or internet), forwarding packets using IP addresses and routing tables, separating broadcast domains and often providing NAT and firewall functions. (Layer 3 switches combine both roles inside a LAN.)"),
])
for x in Q:
    if x.get("key") == "C1Q2" or x.get("key") == "C2Q1":
        x["issues"] = DRAW
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions (6 questions)", "type": "short_answer", "count": 1, "marks_each": 20, "answer_any": None},
    {"title": "Section B: Case study (answer either Case I or Case II)", "type": "passage", "count": 2, "marks_each": 50, "answer_any": 1},
]
