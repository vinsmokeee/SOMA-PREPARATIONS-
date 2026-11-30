"""ME Technical Paper III (Subject Specialisation Paper), ICT, BCSE 2021 - real paper (PDF sent by the founder, 30 Nov 2026).
Same layout as the 2025 ICT paper (the latest): Part II short answers totalling 20 marks, kept together as one group
(as for 2022). The 2021 paper has 4 short answers x 5 marks = 20: kept as printed. Section B as printed (Case I
4/10/15/2/10/4/5, Case II 5/3/7/10/15/1/2/3/4 = 50 each); Case I question 7 parts a)-d) written as (i)-(iv).
Fixes to the PDF: MCQ 4 options are powers of two (2^32, 2^8, 2^48, 2^16 - superscripts lost in the text); MCQ 6 router
chain written as text; MCQ 22 'delimeter' -> 'delimiter'. Part II question 4 'Depratment' (printed column heading)
kept in the stem; the model answer uses the column name Department.
Figures: Part II question 3 LCM flowchart (public/papers/me/tech3-ict-2021-lcm-flowchart.png - as printed it has no
Yes/No labels and the condition reads 'max % num2==)', meaning == 0); Case I question 2 sample swim-lane process flow
(public/papers/me/tech3-ict-2021-process-flow.png - the third lane is printed 'Actor2' again, meaning Actor3).
Replaced by new MCQs (marked new): 16 (the type of system RCSC's MaX (Managing for Excellence) is could not be confirmed -
it is a performance management system, and 'management control system' and 'decision support' are both arguable),
21 (an ethical hacker's 'primary goal' - testing security controls vs resolving vulnerabilities - quiz sources differ).
Repeat (recorded as a 2021 appearance, not loaded, not padded): MCQ 28 (spyware observes the victim's activity and sends
it to someone else) = live ICT 2023 MCQ ('typically tracks every online activity...'). So Part I has 29 MCQs.
Part II question 1 (RMA - Ripple pilot): the model answer says Ripple's CBDC solution is a private (permissioned)
ledger based on XRP Ledger technology, as reported in 2021 - expert to confirm.
Drawing answers: Case I questions 2 (process flow) and 5 (ERD), Case II question 1 (logical network diagram).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, ICT): BCSE 2021, batch 1"
GROUP_TAG = "ict2021"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "ict"
ADDS_TO_PAPER = True  # 2025 is the latest ICT paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2021 Main Examination, Technical Paper III, ICT", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "ICT"
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]

MCQ = r"""[
{
"n": 1,
"stem": "Which testing is concerned with behaviour of whole product as per specified requirements?",
"opts": [
"Component testing",
"System testing",
"Acceptance testing",
"Integration testing"
]
},
{
"n": 2,
"stem": "What is the size of MSS if the MTU is 1500 bytes, and the IP and TCP headers are 20 bytes each?",
"opts": [
"1460 bytes",
"1540 bytes",
"1480 bytes",
"1520 bytes"
]
},
{
"n": 3,
"stem": "Which one of the following is the most important language for Data Science?",
"opts": [
"Java",
"Ruby",
"R or Python",
"None of the above"
]
},
{
"n": 4,
"stem": "How many /48 networks can you build from a /32 IPv6 allocation?",
"opts": [
"232",
"28",
"248",
"216"
]
},
{
"n": 5,
"stem": "The huge numbers of devices connected to the IoT has to communicate automatically, not via humans is called as",
"opts": [
"Bot to Bot (B2B)",
"Machine to Machine (M2M)",
"InterCloud",
"Skynet"
]
},
{
"n": 6,
"stem": "Assume that the source “S” and the destination “D” are connected through four intermediate routers labeled R as shown in the diagram. Determine how many times each packet must visit the network layer and the data link layer during a transmission from S to D. S R R R R D",
"opts": [
"Network layer – 6 times and Data link layer – 10 times",
"Network layer – 4 times and Data link layer – 4 times",
"Network layer – 4 times and Data link layer – 6 times",
"Network layer – 6 times and Data link layer – 6 times"
]
},
{
"n": 7,
"stem": "What is the MAC address used to send Layer 2 broadcast traffic in the IPv4 broadcast domain?",
"opts": [
"FF:FF:FF:FF:FF:FF",
"AA:AA:AA:AA:AA",
"FF:FF:FF:FF:FF:11",
"11:FF:FF:FF:FF:11"
]
},
{
"n": 8,
"stem": "Each block of a Blockchain consist of __________________.",
"opts": [
"a hash pointer to the previous block",
"timestamp",
"list of transactions",
"All of the above"
]
},
{
"n": 9,
"stem": "___________________ is an “umbrella” activity that is applied throughout the software engineering process.",
"opts": [
"Debugging",
"Software quality assurance",
"Testing",
"Designing"
]
},
{
"n": 10,
"stem": "Which of the following is IPv6 loopback address?",
"opts": [
"::/128",
"FE80::/48",
"::1/128",
"FF00::/64"
]
},
{
"n": 11,
"stem": "Which one of the following is Database Language?",
"opts": [
"Query Language",
"Data Definition Language",
"Data Manipulation Language",
"All of the above"
]
},
{
"n": 12,
"stem": "Which of the following keys are known only to the owner in the Public-key Infrastructure?",
"opts": [
"Protected key",
"Private key",
"Public key",
"Unique key"
]
},
{
"n": 13,
"stem": "Which of the following is the broadcast address of 10.1.1.0/26?",
"opts": [
"10.1.1.64",
"10.1.1.63",
"10.1.1.255",
"255.255.255.255"
]
},
{
"n": 14,
"stem": "Conversion method in which users being used to an old system continue to use the old system along with the new system is",
"opts": [
"Multi processing",
"Multitasking",
"Parallel run",
"None of the above"
]
},
{
"n": 15,
"stem": "Which one of the following is NOT one of the Data Link layer features?",
"opts": [
"VLAN",
"STP",
"LACP",
"OSPF"
]
},
{
"n": 16,
"stem": "The RCSC’s MaX-Managing for Excellence System is an example of",
"opts": [
"Transaction processing system",
"Interactive decision support system",
"Management control system",
"Expert system"
]
},
{
"n": 17,
"stem": "FF02::1 is __________________.",
"opts": [
"Global IPv6 Address",
"Loopback IPv6 Address",
"Link-local IPv6 Address",
"Multicast IPv6 Address"
]
},
{
"n": 18,
"stem": "Which of the following statements is TRUE about blockchain?",
"opts": [
"A blockchain is a decentralized, distributed, and oftentimes public, digital ledger consisting of records called blocks.",
"A blockchain database is managed autonomously using a peer-to-peer network and a distributed timestamping server.",
"A blockchain has been described as a value-exchange protocol.",
"All of the above."
]
},
{
"n": 19,
"stem": "What types of errors are not done by Black-Box Testing and can be uncovered by White-Box testing?",
"opts": [
"Performance errors",
"Behavioral errors",
"Logic errors",
"None of the above."
]
},
{
"n": 20,
"stem": "After obtaining the IPv4 address from the DHCP server, which protocol is used by the DHCP client to prevent the IP conflict?",
"opts": [
"Internet relay chat",
"Border gateway protocol",
"Address resolution protocol",
"Neighbor discovery protocol"
]
},
{
"n": 21,
"stem": "What is the primary goal of an Ethical Hacker?",
"opts": [
"Avoiding detection",
"Determining return of investment (RoI) for security measures",
"Resolving security vulnerabilities",
"Testing security controls"
]
},
{
"n": 22,
"stem": "Which of the following byte is the start frame delimeter (SFD) in the ethernet frame?",
"opts": [
"10101010",
"10101011",
"00000000",
"11111111"
]
},
{
"n": 23,
"stem": "Which multiple access technique is used by IEEE 802.11 standard for wireless LAN?",
"opts": [
"CSMA/CA",
"CDMA",
"TDMA",
"CSMA/CD"
]
},
{
"n": 24,
"stem": "Bluetooth transceiver devices operate in _______________ band.",
"opts": [
"2.7 GHz ISM",
"2.5 GHz ISM",
"2.6 GHz ISM",
"2.4 GHz ISM"
]
},
{
"n": 25,
"stem": "The TTL field has value 10. How many routers (maximum) can process this datagram?",
"opts": [
"11",
"5",
"10",
"210"
]
},
{
"n": 26,
"stem": "A websites URL contains index.php?page=home.php. The page=parameter allows remote URLs to be passed and it loads them. What is this an example of?",
"opts": [
"Remote File Inclusion",
"Remote File Injection",
"Remote File Impersonation",
"Remote File Implementation"
]
},
{
"n": 27,
"stem": "What makes cryptocurrency secure?",
"opts": [
"Servers",
"Cryptographic Math",
"Government Banks",
"Insurance Companies"
]
},
{
"n": 28,
"stem": "Which of the following usually observe each activity on the Internet of the victim, gather all information in the background, and send it to someone else?",
"opts": [
"Malware",
"Spyware",
"Adware",
"All of the above"
]
},
{
"n": 29,
"stem": "What is a node in Cryptocurrency?",
"opts": [
"A computer connected to a blockchain network",
"A blockchain server",
"A type of cryptocurrency",
"An exchange"
]
},
{
"n": 30,
"stem": "The keys used in cryptography is/are",
"opts": [
"Secret key",
"Private key",
"Public key",
"All of the above"
]
}
]"""
FIX = {4: {"opts": ["2³²", "2⁸", "2⁴⁸", "2¹⁶"]},
       6: {"stem": "Assume that the source “S” and the destination “D” are connected through four intermediate routers labeled R as shown in the diagram. Determine how many times each packet must visit the network layer and the data link layer during a transmission from S to D.\nS — R — R — R — R — D"},
       22: {"stem": "Which of the following byte is the start frame delimiter (SFD) in the ethernet frame?"}}
KEY = {
    1: ("b", "System testing tests the complete, integrated product against its specified requirements."),
    2: ("a", "MSS = MTU - IP header - TCP header = 1500 - 20 - 20 = 1460 bytes."),
    3: ("c", "R and Python are the main languages of data science (libraries for statistics, data handling and machine learning)."),
    4: ("d", "48 - 32 = 16 extra prefix bits, so 2¹⁶ = 65,536 /48 networks."),
    5: ("b", "Automatic device-to-device communication without humans is Machine to Machine (M2M)."),
    6: ("a", "Network layer: S, 4 routers, D = 6. Data link layer: S once, each router twice (in and out), D once = 1 + 8 + 1 = 10."),
    7: ("a", "The Ethernet broadcast MAC address is FF:FF:FF:FF:FF:FF."),
    8: ("d", "Each block holds a hash of the previous block, a timestamp and transaction data."),
    9: ("b", "Software quality assurance is an umbrella activity applied throughout the software process (Pressman)."),
    10: ("c", "The IPv6 loopback address is ::1/128 (:: /128 is the unspecified address)."),
    11: ("d", "Query language, DDL and DML are all database languages."),
    12: ("b", "In PKI the private key is kept secret by its owner; the public key is shared."),
    13: ("b", "/26 = blocks of 64: 10.1.1.0-10.1.1.63, so the broadcast address is 10.1.1.63."),
    14: ("c", "Parallel run: old and new systems run together until the new one is trusted."),
    15: ("d", "OSPF is a Layer 3 routing protocol; VLAN, STP and LACP are Layer 2 features."),
    17: ("d", "FF02::1 is the link-local scope all-nodes multicast address (FF00::/8 = multicast)."),
    18: ("d", "All three are standard descriptions of a blockchain."),
    19: ("c", "Logic errors in the internal code paths are found by white-box testing; black-box testing sees only behaviour."),
    20: ("c", "The DHCP client uses ARP (ARP probe/ gratuitous ARP) to check that the offered address is not already in use."),
    22: ("b", "The SFD byte is 10101011 (after seven preamble bytes of 10101010)."),
    23: ("a", "IEEE 802.11 Wi-Fi uses CSMA/CA (collision avoidance)."),
    24: ("d", "Bluetooth works in the 2.4 GHz ISM band."),
    25: ("c", "Each router decrements TTL by 1, so a datagram with TTL 10 can be processed by at most 10 routers."),
    26: ("a", "Loading a remote URL passed in a parameter is Remote File Inclusion (RFI)."),
    27: ("b", "Cryptocurrency security rests on cryptography (hashing, digital signatures) and consensus."),
    29: ("a", "A node is a computer connected to the blockchain network that keeps a copy of the ledger and relays/ validates transactions."),
    30: ("d", "Secret (symmetric), private and public (asymmetric) keys are all cryptographic keys."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "An information system that records the routine day-to-day transactions of an organisation, such as payroll, sales and leave records, is a", ["Transaction processing system", "Decision support system", "Expert system", "Executive information system"], "a",
            "A transaction processing system (TPS) captures and processes routine business transactions."),
    new_mcq(2, T, "A security professional who is authorised by an organisation to attack its systems in order to find weaknesses is called a", ["white-hat (ethical) hacker", "black-hat hacker", "script kiddie", "hacktivist"], "a",
            "White-hat (ethical) hackers test systems with permission; black-hat hackers attack without authorisation."),
]
EMP = """Table: Employee
ID | FirstName | MiddleName | LastName | DeptID | Position | Salary
1 | Sonam | | Dorji | 1 | Chief | 30000
2 | Pema | Dorji | Tshering | 2 | DCFO | 25000
3 | Sangay | Lhamo | Dorji | 3 | Adm | 20000
4 | Tshering | | Dema | 1 | ITO | 20000

Table: Department
ID | DeptName
1 | IT
2 | Accounts
3 | ADM"""
SA = [
    ("Recently, RMA had partnered with Ripple Tech to pilot digital currency. What do you understand by Private blockchain/ledger and Public ledger/blockchain? What type of ledger/blockchain technology will be used for this collaboration with Ripple by RMA? Why? (2 + 1 + 2 = 5 marks)", 5,
     [("Public blockchain: open, permissionless - anyone can join, read, transact and validate (e.g. Bitcoin, Ethereum); decentralised, transparent, slower. Private blockchain: permissioned - controlled by one organisation/ consortium, only authorised nodes read/ validate; faster, private (2)", 2),
      ("RMA-Ripple pilot: a private (permissioned) ledger - Ripple's CBDC solution based on XRP Ledger technology (1)", 1),
      ("Why: a central bank must control issuance and the validators, protect privacy of transactions, meet regulation/ AML-KYC, need high speed/ scalability and low energy, and keep monetary sovereignty (2)", 2)],
     "A public blockchain (public ledger) is open and permissionless: anyone can join the network, read the ledger, send transactions and take part in validation (consensus); it is fully decentralised and transparent, e.g. Bitcoin and Ethereum, but is usually slower and needs costly consensus. A private blockchain (private or permissioned ledger) is controlled by one organisation or a consortium: only authorised participants can join, read or validate, so it is faster, more scalable and keeps data private, but is more centralised. For the digital ngultrum (CBDC) pilot announced in 2021, the RMA uses Ripple's CBDC solution, a private ledger built on XRP Ledger technology. Reason: a central bank's currency must be issued and controlled by the central bank alone; it needs to choose and control the validating nodes, keep citizens' transaction data private, meet regulations such as anti-money-laundering and know-your-customer rules, process many transactions quickly at low cost and energy, and protect monetary sovereignty - none of which an open public blockchain guarantees."),
    ("What do you mean by DHCP? Explain how DHCP works by describing/illustrating the DHCP operation. (5 marks)", 5,
     [("DHCP: Dynamic Host Configuration Protocol - automatically assigns IP address, subnet mask, default gateway, DNS server and lease time to hosts (UDP 67/68), client-server (1)", 1),
      ("DORA, with direction and broadcast/ unicast: Discover (client broadcast), Offer (server offers address), Request (client requests the offered address), Acknowledge (server confirms, lease starts) (3)", 3),
      ("Lease renewal (T1 50%, T2 87.5%), release; DHCP relay agent for other subnets; client checks the address with ARP (1)", 1)],
     "DHCP (Dynamic Host Configuration Protocol) is a client-server protocol (UDP ports 67 server and 68 client) that automatically gives a host its IP configuration - IP address, subnet mask, default gateway, DNS servers and lease time - from a pool (scope), so addresses need not be set by hand and are not duplicated. Operation (DORA): 1. Discover - the client, which has no address yet, broadcasts a DHCPDISCOVER message (source 0.0.0.0, destination 255.255.255.255) to find a server. 2. Offer - a DHCP server replies with DHCPOFFER containing an available IP address and options. 3. Request - the client broadcasts DHCPREQUEST asking for the offered address (telling other servers their offers were declined). 4. Acknowledge - the server sends DHCPACK confirming the address and lease; the client checks the address with ARP and starts using it. The client renews the lease at 50% of the lease time (T1) with the same server and at 87.5% (T2) with any server; it can release the address with DHCPRELEASE. When the server is on another subnet, a DHCP relay agent (ip helper-address on the router) forwards the broadcasts."),
    ("Write a simple program to find LCM (Lowest Common Multiple) for the two numbers.\nHint: LCM flowchart given for reference. (5 marks)", 5,
     [("Read the two numbers (input) (1)", 1), ("Set max to the larger number (if/ conditional) (1)", 1), ("Loop: test max % num1 == 0 && max % num2 == 0 (1.5)", 1.5),
      ("Increment max when not divisible; on success LCM = max, print it and stop (1); correct syntax, any language (0.5)", 1.5)],
     """Following the flowchart (C):
#include <stdio.h>
int main(void)
{
    int num1, num2, max;
    printf("Enter two positive integers: ");
    scanf("%d %d", &num1, &num2);
    max = (num1 > num2) ? num1 : num2;       /* start from the larger number */
    while (1)
    {
        if (max % num1 == 0 && max % num2 == 0)
        {
            printf("LCM of %d and %d is %d\\n", num1, num2, max);   /* LCM = max */
            break;
        }
        max++;                                 /* try the next number */
    }
    return 0;
}
Example: 4 and 6 -> max starts at 6; 6 % 4 != 0, 7, 8 (8 % 6 != 0), ... 12 % 4 == 0 and 12 % 6 == 0, so LCM = 12.
(Python: a, b = int(input()), int(input()); m = max(a, b)
while m % a or m % b: m += 1
print(m). A faster method is LCM = a * b / GCD(a, b).)"""),
    (f"""A central office is maintaining the record of their employees as follows:
{EMP}

Based on the above record, answer the following questions:
a) Write SQL query to fetch employees who belongs to IT department as below. (2 marks)
FirstName | LastName | Depratment | Position | Salary
Sonam | Dorji | IT | Chief | 30000
Tshering | Dema | IT | ITO | 20000
b) Write SQL query to insert all the records from the above two tables into table TempEmployee where the last name starts with 'd' as in the following table. (3 marks)
Table: TempEmployee
ID | FirstName | MiddleName | LastName | Depratment | Position | Salary
1 | Sonam | | Dorji | IT | Chief | 30000
3 | Sangay | Lhamo | Dorji | ADM | Adm | 20000
4 | Tshering | | Dema | IT | ITO | 20000""", 5,
     [("a) SELECT FirstName, LastName, DeptName AS Department, Position, Salary with a JOIN of Employee and Department on DeptID = Department.ID, WHERE DeptName = 'IT' (2)", 2),
      ("b) INSERT INTO TempEmployee (columns) SELECT ... FROM Employee JOIN Department ... WHERE LastName LIKE 'D%' (or LOWER(LastName) LIKE 'd%'); column list matches; CREATE TABLE ... AS SELECT/ SELECT ... INTO also accepted (3)", 3)],
     """a) SELECT e.FirstName, e.LastName, d.DeptName AS Department, e.Position, e.Salary
FROM Employee e
JOIN Department d ON e.DeptID = d.ID
WHERE d.DeptName = 'IT';
b) INSERT INTO TempEmployee (ID, FirstName, MiddleName, LastName, Department, Position, Salary)
SELECT e.ID, e.FirstName, e.MiddleName, e.LastName, d.DeptName, e.Position, e.Salary
FROM Employee e
JOIN Department d ON e.DeptID = d.ID
WHERE LOWER(e.LastName) LIKE 'd%';
(LOWER makes the test case-insensitive; in MySQL LIKE 'd%' is already case-insensitive. If TempEmployee does not exist yet: CREATE TABLE TempEmployee AS SELECT ... with the same SELECT, or SELECT ... INTO TempEmployee in SQL Server.) Rows inserted: 1 Sonam Dorji IT, 3 Sangay Lhamo Dorji ADM, 4 Tshering Dema IT."""),
]
for i, (s, mk, kp, mod) in enumerate(SA):
    Q.append(dict(key=f"S{i + 1}", real=True, type="short_answer", marks=mk, topic=T, group="me-technical-3-ict2021-part2", pos=i + 1,
                  stem=f"Part II, question {i + 1}. {s}" if i < 3 else f"Part II, question {i + 1}. {s}\n(5 marks)", key_points=kp, model=mod,
                  image="/papers/me/tech3-ict-2021-lcm-flowchart.png" if i == 2 else None))
C1 = """CASE I
The Royal Government of Bhutan provides free health services to the people in the country. However, it has been challenging to keep track of the patient history and their treatments. With the objective to enhance health services, the government hired you to develop e-PIS (electronic Patient Information System).
e-PIS is to manage the patient information, their medical and treatment histories. With this system, doctors from different hospitals should be able to access the details of the patients, their treatments, and the diagnostic results. The doctor shall update their findings and new advice/treatments into the e-PIS for record keeping and for further necessary actions that may require. Diagnostic Department will carry out the test/investigation based on Doctor's advice and accordingly update the findings. Pharmacy Department will have access to the information to prepare for the medication and dispatch medicines accordingly.
Based on the above scenario, answer the following questions:"""
C2 = """CASE II
The Ministry of Agriculture and Forests (MoAF) is revamping their Local Area Network (LAN) to improve their network performance. You have been hired as a consultant to design their LAN.
The MoAF has five departments located in four buildings with following details:
Building No. | Department Name | Divisions | No. of Users
1 | Department of Agriculture | Agriculture Research and Extension | 32
1 | Department of Agriculture | Agriculture Production | 50
1 | Department of Agriculture | Agriculture Engineering | 55
1 | Department of Agriculture | Research and Development Centre | 75
2 | Department of Livestock | Livestock Research and Extension | 20
2 | Department of Livestock | Livestock Production | 62
2 | Department of Livestock | Animal Health | 200
2 | Department of Livestock | Animal Nutrition | 40
2 | Department of Livestock | Livestock Development Centre | 100
3 | Department of Forests and Park Services | Nature Conservation | 20
3 | Department of Forests and Park Services | Forest Protection and Enforcement | 25
3 | Department of Forests and Park Services | Forest Resource Management | 64
3 | Department of Forests and Park Services | Social Forestry and Extension | 90
3 | Department of Forests and Park Services | National Park | 100
4 | Department of Agricultural Marketing and Cooperatives | Marketing Development | 90
4 | Department of Agricultural Marketing and Cooperatives | Cooperatives Development | 62
4 | Department of Agricultural Marketing and Cooperatives | Market Information and Research | 45
1 | Directorate | Human Resource (HR) | 10
1 | Directorate | Finance Division | 16
1 | Directorate | ICT Division | 20
All the divisions of the respective buildings are in separate floors.
Data center is in Building number 1 - it houses 12 critical G2C and 12 G2G services. G2C services are made available to public where as G2G services are made available only to government agencies. MoAF ICT Division has developed 16 different systems for Human Resource (HR) and Financial management including Network Monitoring and Management systems. MoAF ICT team wants to restrict the access to the HR and Financial management systems to the employees in the MoAF campus.
Border router is installed in the data center and is connected to Government Network (GovNET). GovNET interconnects all other government agencies and is further connected to the Internet Service Provider. GovNET team has assigned MoAF with 220.148.214.32/27 IPv4 and 2400:1440:1::/48 IPv6 addresses from its 220.148.212.0/22 and 2400:1440::/32 pool of addresses.
MoAF wants all their employees in the campus to access the Internet including their HR/Finance systems hosted in their data center using both Wired and Wireless LAN."""
Q += case("ict2021", 1, T, C1, items=[
    ("1. Identify the 4 key actors and their roles.", 4,
     [("Patient - registers/ visits, receives treatment; record keyed by CID (1)", 1), ("Doctor - views history and results, records findings, advice, orders tests and prescriptions (1)", 1),
      ("Diagnostic department (laboratory/ radiology technician) - carries out tests as advised and updates results (1)", 1), ("Pharmacy (pharmacist) - views prescriptions, prepares and dispenses medicines, updates dispensing (1); registration clerk/ system administrator accepted as an actor", 1)],
     "1. Patient: the person receiving care; registers (identified by CID), visits hospitals and receives tests and medicines; the e-PIS holds his or her record. 2. Doctor: views the patient's details, history, treatments and diagnostic results from any hospital; records findings, diagnosis and advice; orders tests and prescribes medicines. 3. Diagnostic department (laboratory/ radiology technician): receives the doctor's test orders, carries out the tests and investigations and updates the results in e-PIS. 4. Pharmacy department (pharmacist): views the prescriptions, prepares and dispatches the medicines and records dispensing. (A registration clerk or system administrator who registers patients and manages user accounts may also be named.)"),
    ("2. Based on the actors identified, draw a process flow diagram to capture the entire processes. Use the sample process flow diagram provided below.", 10,
     [("Swim lanes for each actor (Patient/ registration, Doctor, Diagnostic, Pharmacy) as in the sample", 2), ("Correct sequence: start - registration/ record retrieval - consultation - decision 'test needed?' - diagnostic test and result update - doctor reviews results - decision 'medication needed?' - prescription - pharmacy dispenses - record updated - end", 5),
      ("Decision symbols with Yes/ No branches, arrows and labels; start and end symbols", 3)],
     "Swim-lane diagram (drawn, following the sample): lanes Patient/ Registration, Doctor, Diagnostic Department and Pharmacy. Patient lane: Start -> patient arrives and is registered or the record is retrieved by CID. Doctor lane: doctor views history in e-PIS -> examines the patient and records findings -> decision 'Investigation needed?' Yes -> test order goes to the Diagnostic lane: carry out test -> update results in e-PIS -> back to the Doctor lane: doctor reviews results and updates diagnosis and advice. No (or after review) -> decision 'Medication needed?' Yes -> prescription goes to the Pharmacy lane: view prescription -> prepare and dispense medicine -> update dispensing record; No -> advice/ follow-up given. All updates are saved in the e-PIS record -> End. Decisions are drawn as diamonds with Yes/No arrows, actions as rounded boxes, start and end as circles.",
     ),
    ("3. From many Software Development Life Cycle (SDLC) models, write 4 important SDLC models and explain briefly and provide one use case each for the models. Which one do you prefer and why? (12 + 3 marks)", 15,
     [("Any four models, each explained with one suitable use case (3 marks each): Waterfall - sequential phases, fixed clear requirements (e.g. payroll, small fixed-scope system); V-model - testing planned for each phase (e.g. medical/ safety-critical software); Iterative/ Incremental - built in increments (e.g. large e-government portal in modules); Spiral - risk-driven iterations (e.g. large high-risk systems); Agile/ Scrum - short sprints, changing requirements, user feedback (e.g. mobile apps, e-PIS); Prototype - model built to clarify requirements (e.g. new user interfaces); RAD", 12),
      ("Preferred model for e-PIS with a reason, e.g. Agile/ incremental - requirements from doctors, labs and pharmacies change, early working modules, user involvement (3)", 3)],
     "Waterfall: phases (requirements, design, implementation, testing, deployment, maintenance) done one after another, each finished before the next; simple and well documented but inflexible. Use: a small system with fixed, well-understood requirements, e.g. a payroll or leave system. V-model: an extension of waterfall in which each development phase has a matching test phase (requirements - acceptance test, design - system/ integration test, coding - unit test). Use: safety-critical software such as medical device or banking core software. Iterative/ Incremental model: the system is built and delivered in increments, each adding functions. Use: a large e-government portal delivered module by module. Spiral model: repeated cycles of planning, risk analysis, engineering and evaluation. Use: large, complex, high-risk projects such as national ID or defence systems. Agile (Scrum): work in short sprints (2-4 weeks), each delivering working software; close user involvement and welcomes changing requirements. Use: mobile apps and web systems such as an online booking app. (Prototype and RAD models also accepted.) Preference for e-PIS: Agile (or iterative/ incremental), because the requirements of doctors, diagnostic staff and pharmacists are many and will change; working modules (patient registration, consultation records, test results, pharmacy) can be delivered and used early, users test each sprint and give feedback, and risks are found early."),
    ("4. Write two differences between UML and ER-Diagram.", 2,
     [("Any two: UML models the whole software system (structure and behaviour - class, use case, sequence, activity diagrams) vs ERD models only the data/ database structure (entities, attributes, relationships); UML is object-oriented with classes having methods vs ERD has no operations/ behaviour; UML is used across design/ programming vs ERD for database design; UML is a standard (OMG) family of 14 diagram types vs ERD one diagram type (Chen/ crow's foot notation)", 2)],
     "1. Scope: UML (Unified Modeling Language) models the whole software system - its structure and behaviour - with many diagram types (class, use case, sequence, activity, state), whereas an ER diagram models only the data: entities, attributes and relationships for designing a database. 2. Behaviour: UML is object-oriented - a class has attributes and methods (operations) and UML shows interactions over time - whereas an ERD shows no operations or behaviour, only data structure, keys and cardinality. (Also: UML is an OMG standard used by software designers and programmers; ERDs, in Chen or crow's-foot notation, are used mainly by database designers.)"),
    ("5. Using the actors identified, draw ER-Diagram and their relationship.", 10,
     [("Entities with attributes and keys, e.g. Patient (PatientID PK, CID, Name, DOB, Gender, Contact), Doctor (DoctorID, Name, Specialisation, HospitalID FK), Hospital, Visit/ Consultation (VisitID, PatientID FK, DoctorID FK, Date, Findings, Advice), DiagnosticTest (TestID, VisitID FK, TechnicianID FK, TestType, Result, Date), Prescription (PrescriptionID, VisitID FK, Medicine, Dose, Duration, PharmacistID FK, Status), Technician, Pharmacist", 5),
      ("Relationships with cardinality drawn correctly: Patient 1:M Visit, Doctor 1:M Visit, Hospital 1:M Doctor, Visit 1:M DiagnosticTest, Visit 1:M Prescription, Technician 1:M DiagnosticTest, Pharmacist 1:M Prescription", 5)],
     "Entities (PK, FK): Patient (PatientID PK, CID, Name, DateOfBirth, Gender, Phone, Address); Hospital (HospitalID PK, Name, Dzongkhag); Doctor (DoctorID PK, Name, Specialisation, HospitalID FK); Visit/ Consultation (VisitID PK, PatientID FK, DoctorID FK, VisitDate, Findings, Diagnosis, Advice); Technician (TechnicianID PK, Name, Department); DiagnosticTest (TestID PK, VisitID FK, TechnicianID FK, TestType, Result, TestDate, Status); Pharmacist (PharmacistID PK, Name, HospitalID FK); Prescription (PrescriptionID PK, VisitID FK, PharmacistID FK, Medicine, Dosage, Duration, DispensedOn, Status). Relationships (drawn with crow's-foot or Chen notation): Patient 1 - M Visit; Doctor 1 - M Visit (so Patient and Doctor are M:N through Visit); Hospital 1 - M Doctor; Visit 1 - M DiagnosticTest; Technician 1 - M DiagnosticTest; Visit 1 - M Prescription; Pharmacist 1 - M Prescription."),
    ("6. In DBMS, what does DDL and DML stands for? Briefly explain.", 4,
     [("DDL = Data Definition Language: defines/ changes the database structure - CREATE, ALTER, DROP, TRUNCATE, RENAME (2)", 2), ("DML = Data Manipulation Language: works with the data in tables - SELECT, INSERT, UPDATE, DELETE (2)", 2)],
     "DDL - Data Definition Language: the SQL commands that define and change the structure (schema) of the database - tables, columns, keys, indexes, views - e.g. CREATE TABLE, ALTER TABLE, DROP TABLE, TRUNCATE, RENAME; changes are usually auto-committed. DML - Data Manipulation Language: the commands that work with the data stored in the tables - INSERT (add rows), UPDATE (change rows), DELETE (remove rows) and SELECT (retrieve rows, sometimes classed as DQL); DML changes can be committed or rolled back as transactions."),
    ("""7. Based on above ER-Diagram you have created, answer the following:
(i) Create one of the tables identified in your ER-Diagram. (2 marks)
(ii) Insert one record into your newly created table. (1 mark)
(iii) Now you realised that you have missed one field. Alter table to include the missing field. (1 mark)
(iv) Write SQL statement to update the record with Primary Key = 1. (1 mark)""", 5,
     [("(i) CREATE TABLE with suitable columns, data types and a PRIMARY KEY (2)", 2), ("(ii) INSERT INTO ... VALUES (...) matching the columns (1)", 1), ("(iii) ALTER TABLE ... ADD column datatype (1)", 1), ("(iv) UPDATE ... SET ... WHERE PatientID = 1 (1)", 1)],
     """(i) CREATE TABLE Patient (
    PatientID   INT PRIMARY KEY,
    CID         CHAR(11) UNIQUE NOT NULL,
    Name        VARCHAR(100) NOT NULL,
    DateOfBirth DATE,
    Gender      CHAR(1)
);
(ii) INSERT INTO Patient (PatientID, CID, Name, DateOfBirth, Gender)
VALUES (1, '10000000001', 'Pema Wangmo', '1990-05-12', 'F');
(iii) ALTER TABLE Patient ADD Phone VARCHAR(15);
(iv) UPDATE Patient SET Phone = '17000000' WHERE PatientID = 1;"""),
])
Q += case("ict2021", 2, T, C2, items=[
    ("1. Prepare a logical network diagram of MoAF based on the information given in the case study.", 5,
     [("Border router in the data centre linked to GovNET (to other agencies and ISP/ Internet); firewall; DMZ for G2C and G2G servers; internal server farm (HR/ Finance, NMS)", 2),
      ("Core (multilayer) switch in Building 1 with fibre links to distribution/ building switches in Buildings 1-4; access switch per floor/ division (VLAN per division) and wireless access points/ controller", 2), ("Labels: VLANs/ subnets, links, Wi-Fi, IP blocks", 1)],
     "Diagram (drawn): GovNET (connected to other government agencies and the ISP/ Internet) - Border router (Building 1 data centre) - Firewall with three zones: outside (GovNET), DMZ (12 G2C servers on public addresses, 12 G2G servers reachable only from GovNET) and inside. Inside: core multilayer switch(es) in the data centre, connected to the internal server farm (16 HR/ Finance and Network Monitoring and Management systems, reachable only from campus VLANs) and by fibre to a distribution switch in each of Buildings 1, 2, 3 and 4. In each building an access switch on every floor serves one division (one VLAN per division, e.g. VLAN 10 Animal Health), with Wi-Fi access points on every floor managed by a wireless LAN controller, mapping the staff SSID to the division VLAN. Labels show VLAN IDs, IPv4/ IPv6 subnets and link types."),
    ("2. Shorten IPv6 address - 2400:1400:0001:0000:0000:0000:875B:031B.", 3,
     [("Drop leading zeros: 2400:1400:1:0:0:0:875B:31B (1.5)", 1.5), ("Replace the run of zero groups with :: once: 2400:1400:1::875B:31B (1.5)", 1.5)],
     "Step 1 - remove leading zeros in each group: 2400:1400:1:0:0:0:875B:31B. Step 2 - replace the longest run of all-zero groups (three groups) with '::' (allowed once): 2400:1400:1::875B:31B (lower case 2400:1400:1::875b:31b is the recommended form)."),
    ("3. A computer in the ICT division, MoAF has “06:f5:2a:e4:fe:d2” as its MAC Address. Calculate Link Local IPv6 Address using EUI-64 method.", 7,
     [("Split the MAC into two halves 06f5:2a | e4:fed2 and insert FFFE in the middle: 06f5:2aff:fee4:fed2 (2)", 2), ("Flip the 7th bit (U/L bit) of the first byte: 06 = 0000 0110 -> 0000 0100 = 04 (3)", 3),
      ("Interface ID 04f5:2aff:fee4:fed2; add the link-local prefix FE80::/64: FE80::4F5:2AFF:FEE4:FED2 (2)", 2)],
     "MAC address 06:f5:2a:e4:fe:d2. 1. Split into two 24-bit halves: 06f5:2a and e4fed2. 2. Insert FFFE between them: 06f5:2aff:fee4:fed2 (64 bits). 3. Invert the 7th bit (universal/ local bit) of the first byte: 06 hex = 0000 0110; flipping the bit with value 2 gives 0000 0100 = 04 hex. Interface ID = 04f5:2aff:fee4:fed2. 4. Add the link-local prefix FE80::/64: link-local address = FE80:0000:0000:0000:04F5:2AFF:FEE4:FED2, shortened FE80::4F5:2AFF:FEE4:FED2 (fe80::4f5:2aff:fee4:fed2)."),
    ("4. Prepare IPv4 Address Plan for MoAF. ICT Division has asked you to design the LAN with IPv4 address 10.10.0.0/21. GovNET team at Ministry of Information and Communications has assigned MoAF 220.148.214.32/27.", 10,
     [("Private 10.10.0.0/21 (10.10.0.0-10.10.7.255, 2,048 addresses) for the LAN, one subnet/ VLAN per division (floor), sized by VLSM from the largest: 200 users /24; 62-100 users /25; 32-55 users /26; 10-25 users /27 (users + gateway fit; 62 users need a /25)", 4),
      ("Table with network address, prefix/ mask, usable range/ gateway for all 20 divisions, without overlaps, within 10.10.0.0/21; remaining space for data-centre servers, management, point-to-point links/ Wi-Fi", 4),
      ("Public 220.148.214.32/27 (usable .33-.62): DMZ for the G2C/ G2G servers (static NAT or direct) and NAT/ PAT for staff Internet access on the border router/ firewall", 2)],
     """Private LAN block 10.10.0.0/21 = 10.10.0.0-10.10.7.255 (2,048 addresses); total users 1,176. VLSM, largest first (one VLAN per division/ floor; first usable address = gateway):
10.10.0.0/24 (255.255.255.0) - Animal Health, 200 users (254 hosts)
10.10.1.0/25 (255.255.255.128) - Livestock Development Centre, 100
10.10.1.128/25 - National Park, 100
10.10.2.0/25 - Social Forestry and Extension, 90
10.10.2.128/25 - Marketing Development, 90
10.10.3.0/25 - Research and Development Centre, 75
10.10.3.128/25 - Forest Resource Management, 64
10.10.4.0/25 - Livestock Production, 62 (a /26 has only 62 hosts including the gateway)
10.10.4.128/25 - Cooperatives Development, 62
10.10.5.0/26 (255.255.255.192) - Agriculture Engineering, 55
10.10.5.64/26 - Agriculture Production, 50
10.10.5.128/26 - Market Information and Research, 45
10.10.5.192/26 - Animal Nutrition, 40
10.10.6.0/26 - Agriculture Research and Extension, 32
10.10.6.64/27 (255.255.255.224) - Forest Protection and Enforcement, 25
10.10.6.96/27 - Livestock Research and Extension, 20
10.10.6.128/27 - Nature Conservation, 20
10.10.6.160/27 - ICT Division, 20
10.10.6.192/27 - Finance Division, 16
10.10.6.224/27 - Human Resource, 10
10.10.7.0/26 - data-centre internal servers (16 HR/ Finance and NMS systems)
10.10.7.64/27 - network device management; 10.10.7.96/27 - point-to-point links (/30s); 10.10.7.128/25 - spare/ growth.
Wireless: the staff SSID on each floor is mapped to that division's VLAN (or separate wireless VLANs from the spare space).
Public block 220.148.214.32/27 (mask 255.255.255.224; usable 220.148.214.33-.62, broadcast .63): .33 firewall/ DMZ gateway; .34-.45 the 12 G2C servers; .46-.57 the 12 G2G servers (static NAT or direct addressing in the DMZ); .58-.61 NAT/ PAT pool so campus users reach the Internet; .62 spare."""),
    ("5. Prepare IPv6 Address Plan for MoAF.", 15,
     [("Uses 2400:1440:1::/48 - 16 subnet bits = 65,536 /64 subnets; every LAN/ VLAN gets a /64 (SLAAC needs /64)", 3),
      ("Structured, readable scheme, e.g. one nibble for building, one for department, one/ two for division, wired vs wireless; a /52 or /56 per building/ department for summarisation", 4),
      ("Table: a /64 for each of the 20 divisions (wired, and wireless if separate) in Buildings 1-4 without overlaps", 5), ("Data centre: G2C DMZ, G2G DMZ, internal HR/ Finance servers, management, point-to-point links (/64 or /127)", 3)],
     """Block 2400:1440:1::/48: the 4th group (16 bits) numbers the subnets, each a /64. Scheme 2400:1440:1:BDWN::/64 - B = building (1-4, 0 = data centre/ infrastructure), D = department in that building, W = 0 wired / 8 wireless, N = division. Each building is a /52 (2400:1440:1:B000::/52) and each department a /56, so routes summarise cleanly.
Data centre/ infrastructure 2400:1440:1:0000::/52: G2C DMZ 2400:1440:1:10::/64; G2G DMZ 2400:1440:1:20::/64; internal HR/ Finance and NMS servers 2400:1440:1:30::/64; network management 2400:1440:1:40::/64; point-to-point links 2400:1440:1:ff00::/56 (a /64 or /127 per link).
Building 1, Department of Agriculture (2400:1440:1:1100::/56): Agriculture Research and Extension 2400:1440:1:1101::/64; Agriculture Production 2400:1440:1:1102::/64; Agriculture Engineering 2400:1440:1:1103::/64; Research and Development Centre 2400:1440:1:1104::/64; wireless 2400:1440:1:1181::/64 to 2400:1440:1:1184::/64.
Building 1, Directorate (2400:1440:1:1200::/56): HR 2400:1440:1:1201::/64; Finance 2400:1440:1:1202::/64; ICT 2400:1440:1:1203::/64; wireless 2400:1440:1:1281-1283::/64.
Building 2, Department of Livestock (2400:1440:1:2100::/56): Livestock Research and Extension :2101::/64; Livestock Production :2102::/64; Animal Health :2103::/64; Animal Nutrition :2104::/64; Livestock Development Centre :2105::/64 (all with prefix 2400:1440:1); wireless :2181-:2185.
Building 3, Department of Forests and Park Services (2400:1440:1:3100::/56): Nature Conservation :3101::/64; Forest Protection and Enforcement :3102::/64; Forest Resource Management :3103::/64; Social Forestry and Extension :3104::/64; National Park :3105::/64; wireless :3181-:3185.
Building 4, Department of Agricultural Marketing and Cooperatives (2400:1440:1:4100::/56): Marketing Development :4101::/64; Cooperatives Development :4102::/64; Market Information and Research :4103::/64; wireless :4181-:4183.
Hosts get addresses by SLAAC or DHCPv6; gateways use ::1 of each /64; the rest of the /48 is kept for growth."""),
    ("6. Explain how you would enable access to G2G services hosted in the MoAF data center to only government agencies.", 1,
     [("Firewall/ ACL on the border router allowing the G2G servers only from GovNET/ government address ranges (e.g. 220.148.212.0/22 pool and other agencies' blocks) and denying Internet sources; or publish them only on GovNET (not advertised to the ISP)", 1)],
     "Put the G2G servers in their own DMZ segment and apply firewall rules/ access control lists on the border router or firewall that permit traffic to them only from GovNET (government agencies' address ranges) and deny all other (Internet) sources; their addresses/ DNS names are published only within GovNET."),
    ("7. MoAF ICT division would like to extend G2G systems access to its employees over public Internet. Explain how you would ensure secure connection over Internet.", 2,
     [("Remote-access VPN (SSL/TLS or IPsec) to the MoAF firewall - encrypted tunnel, staff get an internal address (1)", 1), ("Strong authentication (MFA, certificates), access only to the G2G systems (least privilege), HTTPS/ TLS, logging (1)", 1)],
     "Set up a remote-access VPN (SSL/TLS VPN or IPsec) on the MoAF firewall: employees connect with a VPN client, all traffic is encrypted through the tunnel, and once inside they reach the G2G systems as if on the campus. Protect it with strong authentication (multi-factor authentication or certificates), allow VPN users only the G2G systems they need, keep the applications on HTTPS/ TLS, and log and monitor VPN sessions."),
    ("8. State and explain three types of IPv4 address.", 3,
     [("Unicast - one-to-one, a single interface (e.g. 10.10.0.5) (1)", 1), ("Broadcast - one-to-all in a network/ subnet (e.g. 10.10.0.255, 255.255.255.255) (1)", 1), ("Multicast - one-to-group, class D 224.0.0.0-239.255.255.255 (1). (Public/ private/ special such as loopback also accepted when explained)", 1)],
     "Unicast: identifies one interface - one-to-one communication, e.g. 10.10.0.5. Broadcast: delivered to all hosts in a network or subnet - one-to-all, e.g. the directed broadcast 10.10.0.255 of 10.10.0.0/24 or the limited broadcast 255.255.255.255. Multicast: delivered to a group of interested hosts - one-to-many, class D addresses 224.0.0.0 to 239.255.255.255, e.g. 224.0.0.5 for OSPF routers. (Classified by use, IPv4 addresses are also public, private (10/8, 172.16/12, 192.168/16) and special such as loopback 127.0.0.1.)"),
    ("9. Name all types of IPv6 unicast address. Give one example each.", 4,
     [("Global unicast 2000::/3, e.g. 2400:1440:1:1101::10 (1)", 1), ("Link-local FE80::/10, e.g. FE80::4F5:2AFF:FEE4:FED2 (1)", 1), ("Unique local FC00::/7 (FD00::/8), e.g. FD12:3456:789A:1::1 (1)", 1),
      ("Loopback ::1/128 and unspecified ::/128 (also IPv4-mapped ::FFFF:192.0.2.1; site-local FEC0::/10 is deprecated) (1)", 1)],
     "Global unicast (2000::/3) - publicly routable, e.g. 2400:1440:1:1101::10. Link-local (FE80::/10) - valid only on one link, created automatically, e.g. FE80::4F5:2AFF:FEE4:FED2. Unique local (FC00::/7, used as FD00::/8) - private addresses for use inside an organisation, e.g. FD12:3456:789A:1::1. Loopback - ::1/128. Unspecified - ::/128 (used as a source before an address is assigned). Also IPv4-mapped/ embedded addresses, e.g. ::FFFF:192.0.2.1 (site-local FEC0::/10 is deprecated)."),
])
for x in Q:
    if x.get("key") in ("C1Q2", "C1Q5", "C2Q1"):
        x["issues"] = DRAW
    if x.get("key") == "C1Q2":
        x["image"] = "/papers/me/tech3-ict-2021-process-flow.png"
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions (6 questions)", "type": "short_answer", "count": 1, "marks_each": 20, "answer_any": None},
    {"title": "Section B: Case study (answer either Case I or Case II)", "type": "passage", "count": 2, "marks_each": 50, "answer_any": 1},
]
