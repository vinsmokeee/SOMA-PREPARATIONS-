"""ME Technical Paper III (Subject Specialisation Paper), ICT, BCSE 2010 (IT 4 Years, 'ICT (4 Years) Group') - real paper
(RCSC PDF; exam date 24 November 2010). The PDF is a SCANNED IMAGE with no text layer: every question, option and the
Case 2 spreadsheet were typed from the page images (200 dpi). All 9 of 9 pages present (cover; MCQs 1-30 on pages 2-5;
Part II on page 6; Case 1 on pages 7-8; Case 2 on pages 8-9). No figures needed: the binary search tree of MCQ 25 is
typed text in the paper (that MCQ is replaced anyway) and the Case 2 spreadsheet sample is typed as a table.
In 2010 RCSC set two ICT papers, 'IT 4 Years' (this module, group tag ict2010) and 'IT 3 Years'
(me_technical3_ict3y_2010.py, tag ict3y2010).
Layout: same as the 2025 ICT paper (the latest): Part II is one 20-mark group; Section B Case I or Case II x 50.

REPEATS (the same question is already live for ICT; recorded as a 2010 appearance, NOT loaded and not padded):
- MCQs 7 (DDL), 9 (binary search needs an ordered list), 10 (feasibility assessment), 12 (use case association),
  13 (coupling), 16 (Java methods), 17 (overloaded constructor), 19 (subclass), 20 (DNS query protocol/ port),
  21 (A >= B equivalent), 22 (do...while loop), 23 (asymmetric key), 24 (Iterator) - 13 MCQs, live word for word or
  nearly so. Part I therefore has 14 real + 3 new = 17 MCQs (not padded for the repeats).
- Short answer 1 (what is a web service and its use) = live Part II 'Answer the following on web services' (a/b);
  short answer 2 (C program for a multiplication table with input checks) = live Part II question 2, word for word.
- Case 2 (Khephen Company) questions 1 (E-R model with attributes, relationships, cardinalities) and 2 (3NF tables
  from the E-R model) = live Khephen Company case questions 2 and 5.
Similar only, kept: MCQ 18 ('none of the attributes has partial dependence on the concatenated key: the relation is in
__' - the live MCQ asks which normal form partial dependence violates; same fact from the other side, editor to
decide); MCQ 2 (PAT) beside the live 2025 NAT MCQ; MCQ 5 (hosts in a /27) beside the live subnet-address MCQ.
Case 2 questions 3-5 (views for reports, online order feature, distributed vs centralised databases) are not in the
live Khephen case and are kept with the 2010 case text.
Re-layout: Part II printed 4 x 5 marks; after the two repeats, short answers 3 (queue as a linked list in C) and 4 (four
UML diagrams) are re-marked 5 -> 10 each so Part II still totals 20 (numbered 1-2 here). Case 1 keeps its printed marks
(5 x 10 = 50; question 4 parts (i)/(ii) 5 + 5; question 5 five terms x 2). Case 2 had 5 x 10; after dropping questions 1
and 2 (repeats) the remaining questions 3, 4, 5 (numbered 1-3 here) are re-marked 15 + 20 + 15 = 50 (question 4 has four asks).
Replaced by new MCQs (marked new):
- 8 ('well-known ports range from': the keyed 1-1024 is wrong - IANA well-known/ system ports are 0-1023) -> N1.
- 15 ('.NET framework is an example of': 'software development environment' and 'all of the above' are both arguable;
  .NET is a software framework/ runtime platform) -> N2 (CLR).
- 25 (remove the root of the BST and replace it from the left subtree: the answer is 5, the largest key in the left
  subtree, which is not among the options 1, 2, 4, 16) -> N3 (in-order predecessor).
Text fixes: MCQ 1 'a 12- port switch' -> 'a 12-port switch'; MCQ 6 'fiber' -> 'Fibre'; MCQ 20 'DNS query' -> 'A DNS query';
MCQ 28 stem given its topic ('... about coding standards ...') because the bare stem matches another subject's live MCQ;
MCQ 5 given a short tag ('Subnetting: ...') because the stem is word for word a live Technical Paper II (General Subject
Knowledge, ICT group, BCSE 2022) MCQ - a different paper, so it is kept for Paper III (editor to decide);
Case 1 'head quarter' -> 'headquarters', 'others ICT aspects' -> 'other ICT aspects', 'During you involvement' ->
'During your involvement', 'nifty' kept; Case 2 dates kept as printed (2/3/2010, 5/4/2010).
Keys checked: MCQ 1 (a switch makes one broadcast domain and 12 collision domains); MCQ 5 (/27: 2^5 - 2 = 30 hosts);
MCQ 26 (selection sort and quicksort are both interchange (exchange) sorts - Main and Savitch's classification).
Drawing answers: Case 1 questions 1 (network diagrams) and Case 2 question 4 (flow chart).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, ICT): BCSE 2010, batch 1"
GROUP_TAG = "ict2010"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "ict"
ADDS_TO_PAPER = True  # 2025 is the latest ICT paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2010 Main Examination, Technical Paper III, ICT", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "ICT"
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]

_M = [
    (1, "How many broadcast domains are created when you segment a network with a 12-port switch?", ["1", "2", "5", "12"]),
    (2, "What type of Network Address Translation can be used to have one IP address allow many users to connect to the global Internet?", ["NAT", "Static", "Dynamic", "PAT"]),
    (3, "Which protocol does DHCP use at the transport layer?", ["IP", "UDP", "TCP", "ARP"]),
    (4, "When data is encapsulated, which is the correct order?", ["data, frame, packet, segment, bit", "segment, data, packet, frame, bit", "data, segment, packet, frame, bit", "data, segment, frame, packet, bit"]),
    (5, "Subnetting: what is the maximum number of IP addresses that can be assigned to hosts on a local subnet that uses the 255.255.255.224 subnet mask?", ["14", "30", "16", "62"]),
    (6, "If you need to use a cable that is not affected by EMI, then your choice should be:", ["UTP", "Coaxial cable", "Cat 5 UTP", "Fibre optic"]),
    (11, "What is the maximum data rate for the 802.11g wireless standard?", ["6 Mbps", "11 Mbps", "22 Mbps", "54 Mbps"]),
    (14, "Simple Object Access Protocol is a specification for exchanging structured information in", ["Unix", "Web services", "C++", "None of the above"]),
    (18, "When none of the attributes in a database relation have partial dependence on its concatenated key, the relation is said to be in ______.", ["1NF", "2NF", "BCNF", "Platform independent"]),
    (26, "Selection sort and quick sort both fall into the same category of sorting algorithms. What is this category?", ["O(n log n) sorts", "Divide-and-conquer sorts", "Interchange sorts", "Average time is quadratic"]),
    (27, "What is the primary purpose of template functions?", ["To allow a single function to be used with varying types of arguments", "To hide the name of the function from the linker (preventing duplicate symbols)", "To implement container classes", "To permit the use of the debugger without the -gstabs flag"]),
    (28, "Which of the following statements about coding standards is NOT true?", ["Coding standards address naming of constants.", "Coding standards address the number of errors encountered per 1000 lines of code.", "Coding standards address layout of code text.", "Coding standards address the use of program comments."]),
    (29, "Which form of software development model is most suited to a system where all the requirements are known at the start of a project and remain stable throughout the project?", ["Waterfall model", "Incremental model", "Evolutionary model", "Spiral model"]),
    (30, "The feature in a programming language to reclaim unreachable memory after it had been dynamically allocated is called", ["Memory leak", "Garbage collection", "Dynamic memory allocation", "Machine independence"]),
]
import json as _json
MCQ = _json.dumps([{"n": n, "stem": s, "opts": o} for n, s, o in _M])
KEY = {
    1: ("a", "A switch splits a network into separate collision domains (one per port, so 12) but all ports stay in ONE broadcast domain; only routers (or VLANs) split broadcast domains."),
    2: ("d", "Port Address Translation (NAT overload) maps many private addresses to one public IP address, using different source port numbers to tell the sessions apart."),
    3: ("b", "DHCP runs over UDP (server port 67, client port 68), since the client has no IP address yet and uses broadcasts."),
    4: ("c", "Encapsulation down the layers: data (application) -> segment (transport) -> packet (network) -> frame (data link) -> bits (physical)."),
    5: ("b", "255.255.255.224 = /27 leaves 5 host bits: 2^5 = 32 addresses, minus network and broadcast = 30 hosts."),
    6: ("d", "Fibre optic cable carries light, not electrical signals, so it is immune to electromagnetic interference; UTP and coaxial carry electrical signals."),
    11: ("d", "IEEE 802.11g works at 2.4 GHz with OFDM and a maximum data rate of 54 Mbps (802.11b: 11 Mbps)."),
    14: ("b", "SOAP is an XML-based messaging protocol for exchanging structured information in the implementation of web services."),
    18: ("b", "A relation in 1NF with no partial dependency of a non-key attribute on part of a composite (concatenated) key is in second normal form."),
    26: ("c", "Both work by swapping (interchanging) elements: selection sort swaps the smallest into place, quicksort swaps around a pivot. Only quicksort is divide-and-conquer or O(n log n) on average."),
    27: ("a", "A function template defines a function once with a type parameter, so the same function works with arguments of different types (e.g. max<int>, max<double>)."),
    28: ("b", "Coding standards cover naming, layout, comments and similar rules; the number of errors per 1000 lines (defect density) is a quality metric, not a coding standard."),
    29: ("a", "The waterfall model suits projects with well-understood, stable requirements fixed at the start; incremental, evolutionary and spiral models suit changing or unclear requirements."),
    30: ("b", "Garbage collection automatically finds memory that is no longer reachable by the program and frees it (e.g. Java, C#); a memory leak is the problem it prevents."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "According to IANA, the well-known (system) port numbers range from",
            ["0 to 1023", "1024 to 49151", "49152 to 65535", "0 to 65535"], "a",
            "IANA divides port numbers into well-known/ system ports 0-1023 (e.g. HTTP 80, DNS 53), registered ports 1024-49151 and dynamic/ private ports 49152-65535."),
    new_mcq(2, T, "In the .NET framework, which component manages the execution of programs, compiling the Common Intermediate Language (CIL) code to native code at run time and providing garbage collection?",
            ["The Common Language Runtime (CLR)", "The Java Virtual Machine (JVM)", "The Windows Registry", "The Global Assembly Cache (GAC)"], "a",
            "The CLR is the .NET execution engine: its just-in-time compiler turns CIL into native code, and it provides memory management (garbage collection), type safety and exception handling. The GAC only stores shared assemblies."),
    new_mcq(3, T, "In a binary search tree, a node with two children is deleted and replaced by a node from its LEFT subtree so that the tree remains a binary search tree. Which node is used?",
            ["The largest key in the left subtree (the in-order predecessor)", "The smallest key in the left subtree", "The left child of the deleted node, always", "Any leaf of the left subtree"], "a",
            "Only the largest key in the left subtree is greater than every other key on the left and smaller than every key on the right, so it keeps the BST order (the alternative is the smallest key of the right subtree, the in-order successor)."),
]
SA = [
    ("""Write a C function that implements a queue as a linked list. (10 marks)""",
     [("Node structure with data and next pointer; queue structure with front and rear pointers, initialised to NULL (2)", 2),
      ("Enqueue: allocate node with malloc, check for allocation failure, link at rear, update rear (and front when empty) (3)", 3),
      ("Dequeue: check for empty queue (underflow), take value at front, move front, free the node, set rear to NULL when the queue becomes empty (3)", 3),
      ("Other operations/ correctness: isEmpty/ peek/ display, FIFO order, O(1) operations, correct C syntax (2)", 2)],
     """#include <stdio.h>
#include <stdlib.h>

struct node {               /* one element of the queue */
    int data;
    struct node *next;
};
struct queue {              /* front = first to leave, rear = last added */
    struct node *front, *rear;
};

void init(struct queue *q) { q->front = q->rear = NULL; }

int isEmpty(struct queue *q) { return q->front == NULL; }

void enqueue(struct queue *q, int value) {      /* add at the rear */
    struct node *n = malloc(sizeof(struct node));
    if (n == NULL) { printf("Memory full\\n"); return; }
    n->data = value;
    n->next = NULL;
    if (q->rear == NULL)          /* queue was empty */
        q->front = q->rear = n;
    else {
        q->rear->next = n;
        q->rear = n;
    }
}

int dequeue(struct queue *q, int *value) {       /* remove from the front */
    struct node *t;
    if (isEmpty(q)) { printf("Queue underflow\\n"); return 0; }
    t = q->front;
    *value = t->data;
    q->front = t->next;
    if (q->front == NULL) q->rear = NULL;          /* queue is now empty */
    free(t);
    return 1;
}

void display(struct queue *q) {
    struct node *p;
    for (p = q->front; p != NULL; p = p->next) printf("%d ", p->data);
    printf("\\n");
}

Explanation: the queue is first-in, first-out. New nodes are linked after the rear node and removed from the front, so both enqueue and dequeue take O(1) time, and the queue grows and shrinks dynamically with no fixed size (no overflow except when memory runs out). Dequeue checks for an empty queue, and the freed node's memory is returned with free()."""),
    ("""Name any 4 UML diagrams and explain their use. (10 marks)""",
     [("Four correct UML diagrams named (e.g. use case, class, sequence, activity, state machine, component, deployment, object, communication) (2)", 2),
      ("Use of each explained: what it shows and when it is used in analysis/ design - 2 marks each (8)", 8)],
     """UML diagrams are either structural (static) or behavioural (dynamic). Any four, for example:
1. Use case diagram (behavioural): shows the actors (users and external systems) and the use cases (functions) the system offers them, with include/ extend relationships. Used in requirements analysis to agree the scope of the system with users, e.g. Customer - Place order, Track order.
2. Class diagram (structural): shows the classes with their attributes and operations, and the relationships between them (association with multiplicity, aggregation/ composition, generalisation/ inheritance). Used in object-oriented design and as the basis for code and database design.
3. Sequence diagram (interaction): shows objects as lifelines and the messages they exchange in time order for one scenario (e.g. the steps of a login or a payment). Used to design and check how objects collaborate to carry out a use case.
4. Activity diagram (behavioural): a flowchart-like diagram of actions, decisions, forks/ joins (parallel work) and swimlanes. Used to model business processes and workflows and the logic of complex operations.
Others: state machine diagram (states of one object and the events that change them, e.g. an order: placed -> paid -> shipped), component diagram (software components and interfaces), deployment diagram (hardware nodes and the software deployed on them), object diagram (a snapshot of instances), communication diagram (messages between linked objects)."""),
]
for i, (s, kp, mod) in enumerate(SA):
    Q.append(dict(key=f"S{i + 1}", real=True, type="short_answer", marks=10, topic=T, group="me-technical-3-ict2010-part2", pos=i + 1,
                  stem=f"Part II, question {i + 1}. {s}", key_points=kp, model=mod, issues=[]))

C1 = """Case I: Tiger Bank
Tiger Bank is a private bank that has just been licensed to start operations in a country called Tigerville. It plans to provide all kinds of banking and financial services such as deposits, loans, project-based financing, credit card facilities etc. It will be headquartered in the capital city in a big building. The headquarters will have five departments: finance, operations, human resources, policy and planning, and administration, all housed in the same building. The bank has identified branches throughout the big country, one in each of the 50 districts and each with about 100 people. The head office has about 2000 people.
When in operation it would have an enterprise banking software, a corporate website and other operations-related systems. All these systems will be housed with the head office.
You have been called in as an ICT expert to get their network infrastructure and other ICT aspects in place, both in individual offices and for the entire bank."""
C2 = """Case II: Khephen Company orders and invoices
Khephen Company deals in hardware trading. The company supplies different hardware items depending on orders received from customers.
Invoices are sent to customers for clearing payment after supplying the items in the order to the customers.
The company currently manages the information in a spreadsheet. A sample of the spreadsheet is shown below.
Invoice no | Date | Customer name | Customer address | Item ID | Item description | Item quantity | Item price | Total item price | Total order price
125 | 2/3/2010 | Tashi | Changangkha | T400 | Laptop | 1 | Nu. 40,000 | Nu. 40,000 | Nu. 44,100
 | | | | A89 | Adaptor | 4 | Nu. 400 | Nu. 1,600 | Nu. 44,100
 | | | | U21 | USB Drive | 5 | Nu. 500 | Nu. 2,500 | Nu. 44,100
126 | 5/4/2010 | Pema | Motithang | PC755 | Dell Desktop | 1 | Nu. 25,000 | Nu. 25,000 | Nu. 75,000
 | | | | M25 | Mobile Phone | 5 | Nu. 10,000 | Nu. 50,000 | Nu. 75,000
The company has realised that the current approach of information management will not be sustainable and efficient as the spreadsheet becomes larger. The company has decided to use a software solution that supports Relational Database Management capability.
The company also felt the need to provide an online order collection site which would be accessible to any customer who has an Internet connection. The feature would directly interact with the company's newly planned relational database and update related database tables for further processing of the order.
Based on the case given above, provide clear and concise solutions to the following questions."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, issues=DRAW, items=[
    it("1. Provide network design solutions for each individual office, i.e. one for the headquarters and a generic one for the branches, since all branches are similar in nature.", 10,
       [("Headquarters design: hierarchical core/ distribution/ access with redundant core (L3) switches, access switches per floor/ department, structured cabling (fibre backbone, Cat 6 to desks), Wi-Fi (3)", 3),
        ("Data centre/ server farm at HQ (banking software, website in DMZ, mail, AD/ DNS/ DHCP), firewalls, edge routers to ISP and WAN, UPS/ redundancy (3)", 3),
        ("Generic branch design: branch router to WAN/ HQ, firewall/ UTM, one or two access switches (~100 users), VLANs for staff/ ATM/ CCTV, Wi-Fi, local print, UPS; no servers - systems accessed centrally (3)", 3),
        ("Diagrams labelled; IP addressing plan/ private ranges (1)", 1)],
       """Headquarters (about 2000 users, data centre): a three-tier hierarchical LAN. Core: two Layer 3 core switches connected redundantly (fibre), doing inter-VLAN routing. Distribution: a pair of switches per building block/ floor group. Access: stackable PoE access switches on each floor for the departments' PCs, IP phones, printers and wireless access points (managed by a WLAN controller). Structured cabling: fibre backbone between floors, Cat 6 UTP to the desks. Data centre: servers for the core banking software, database, e-mail, directory (AD/ DNS/ DHCP) and backups in a separate server VLAN; the corporate website in a DMZ. Perimeter: two edge routers to two ISPs, next-generation firewalls (in a high-availability pair) with IPS and VPN, plus WAN routers that terminate the links to the 50 branches. UPS and generator power, network monitoring.
Generic branch (about 100 users): a branch router connecting to the WAN/ head office (with a backup link, e.g. 3G/ broadband VPN), a firewall/ UTM (often in the router), one or two 48-port managed PoE access switches, VLANs for staff PCs, tellers, ATM, CCTV and guest Wi-Fi, one or two access points, network printers and a UPS. Branches hold no main servers: they use the banking system at the head office over the WAN (perhaps a local caching/ authentication server).
Addressing: private ranges, e.g. 10.0.0.0/16 for HQ and 10.(100 + branch).0.0/24 per branch, with DHCP from HQ servers. The answer should include two labelled diagrams (HQ and branch)."""),
    it("2. At the headquarters, since the different departments would handle different aspects of the business with different levels of confidentiality in the information, the management (which has already been constituted) has decided that it might not be a good idea to keep them all on a single network. What nifty solution would you recommend? Explain some additional benefits that your solution provides other than handling sensitive data.", 10,
       [("Solution: VLANs (virtual LANs) per department on the same switches, with inter-VLAN routing through a Layer 3 switch/ firewall and access control lists (4)", 4),
        ("Additional benefits (any three, 2 each): smaller broadcast domains/ better performance; flexibility - users grouped by function regardless of location, moves and changes by configuration; easier management and troubleshooting; cost saving (no separate physical networks); QoS per VLAN; containment of faults/ attacks (6)", 6)],
       """Recommend Virtual LANs (VLANs, IEEE 802.1Q). Each department - finance, operations, human resources, policy and planning, administration - gets its own VLAN (and IP subnet) on the same physical switches; servers and management get their own VLANs too. Traffic between VLANs must pass through a Layer 3 switch or the firewall, where access control lists allow only the traffic each department needs (e.g. HR data reachable only by HR). This separates confidential traffic without building five separate physical networks.
Other benefits: 1. Performance - each VLAN is a smaller broadcast domain, so less broadcast traffic. 2. Flexibility - staff are grouped by function, not by location; a person who moves floors keeps the same VLAN by a configuration change, with no re-cabling. 3. Easier management and troubleshooting - problems are confined to one VLAN, and policies can be applied per department. 4. Lower cost - one set of switches and cabling serves all departments. 5. Quality of service - voice or critical banking traffic can be prioritised per VLAN. 6. Security in general - an infected PC or broadcast storm is contained in its VLAN."""),
    it("3. Explain to the management the different options that are available for them to connect the headquarters to the branch offices. Recommend one of them with good reasons.", 10,
       [("Options described (any four): leased lines (point-to-point), MPLS VPN from a service provider, Frame Relay/ ATM (older), site-to-site IPsec VPN over the Internet/ broadband, metro Ethernet/ fibre, wireless (microwave, VSAT/ satellite), 3G/ 4G as backup (6)", 6),
        ("Recommendation with reasons: e.g. MPLS VPN (or leased lines) for 50 branches - secure, reliable, guaranteed bandwidth and QoS, SLA, any-to-any hub-and-spoke, scalable; with Internet IPsec VPN or VSAT/ cellular backup for remote districts (4)", 4)],
       """Options: 1. Leased lines (point-to-point dedicated circuits, e.g. E1/ fibre) from each branch to HQ: private, guaranteed bandwidth and reliable, but expensive over long distances and for 50 sites (a hub-and-spoke of 50 circuits). 2. MPLS IP-VPN from a telecom provider: each site gets one connection to the provider's MPLS network, which keeps the bank's traffic separate; supports QoS and any-to-any connectivity and comes with a service-level agreement; cost is moderate. 3. Site-to-site IPsec VPN over the Internet (broadband/ DSL/ fibre): cheapest and quick to deploy, encrypted, but performance depends on the Internet and has no guarantee. 4. Wireless links: point-to-point microwave or VSAT satellite for remote districts with no terrestrial lines; satellite has high latency and cost per Mbps. 5. Older packet-switched services (Frame Relay, ATM, ISDN) - now being phased out. 6. Cellular (3G/ 4G) - mainly as a backup link.
Recommendation: an MPLS VPN (or leased lines where MPLS is not offered) as the primary WAN, with an encrypted IPsec VPN over broadband/ cellular (or VSAT for the most remote branches) as automatic backup. Reasons: a bank needs high availability for real-time core banking and ATMs, guaranteed bandwidth and QoS for transactions and voice, security (traffic kept private and also encrypted), central management, an SLA from the provider, and easy scaling when new branches open."""),
    it("""4. Based on your recommendations, the management has decided to establish the network and place the software systems. Recommend:
(i) an appropriate organisational set-up to manage the ICT systems in the bank at all levels (5 marks)
(ii) the different kinds of people required to manage the ICT systems, and their responsibilities (5 marks)""", 10,
       [("(i) ICT division/ department at HQ headed by a Chief Information Officer/ head of ICT reporting to top management; units for infrastructure/ network, systems and applications, database, security, service desk; IT steering committee; ICT focal person/ officer at each branch reporting to HQ; policies, SLAs (5)", 5),
        ("(ii) Roles with responsibilities (any five, 1 each): CIO/ IT manager, network administrator/ engineer, system/ server administrator, database administrator, information security officer, application/ software support (developers, business analysts), web administrator, help desk/ IT support technicians, branch IT officer (5)", 5)],
       """(i) Organisational set-up: an ICT Department at the head office headed by a Chief Information Officer (or Head of ICT) who reports to the CEO and sits on an IT steering committee with the heads of the business departments (to set ICT strategy, approve projects and budgets). The ICT Department has units for: infrastructure and networks (WAN/ LAN, data centre), systems and applications (core banking, website, other systems), database administration, information security (separate from operations, reporting to management/ risk), and a service desk/ user support. Each of the 50 branches has an ICT officer or focal person who handles first-line support and reports to the ICT Department; a few regional support hubs may cover groups of districts. The set-up works under written ICT policies (security, backup, disaster recovery, acceptable use) and service levels.
(ii) People and responsibilities: Chief Information Officer/ IT manager - ICT strategy, budget, policies, vendors, reporting to management. Network administrators/ engineers - design, configure and monitor the LAN/ WAN, routers, switches, firewalls and links. System (server) administrators - servers, operating systems, directory, e-mail, backups and the data centre. Database administrators - the core banking database: performance, security, backup and recovery. Information security officer - security policy, access control, monitoring, audits, incident response. Application support/ developers and business analysts - support and customise the banking software and website, handle changes and reports. Web administrator - the corporate website. Help desk and branch IT support technicians - user support, PCs, printers, troubleshooting at the branches."""),
    it("""5. During your involvement with the bank, a fresh IT graduate has been recruited as a trainee with the potential to be recruited if she is found good. Explain to her what these terms mean in networking (2 marks each):
(i) The command nslookup
(ii) Spanning tree protocol
(iii) Private IP addresses
(iv) Checksum
(v) Classless routing""", 10,
       [("(i) nslookup: command-line tool that queries DNS servers to find the IP address of a host name (or the reverse) and other records; used to troubleshoot DNS (2)", 2),
        ("(ii) STP (IEEE 802.1D): Layer 2 protocol that prevents switching loops in networks with redundant links by electing a root bridge and blocking redundant ports, re-opening them if a link fails (2)", 2),
        ("(iii) Private IP addresses: ranges reserved by RFC 1918 for internal networks, not routed on the Internet - 10.0.0.0/8, 172.16.0.0/12, 192.168.0.0/16; reach the Internet through NAT (2)", 2),
        ("(iv) Checksum: value computed from the data by the sender and recomputed by the receiver to detect errors in transmission (e.g. IP header, TCP/ UDP checksums; CRC in frames) (2)", 2),
        ("(v) Classless routing: routing that carries the subnet mask/ prefix length with each route (CIDR, VLSM), ignoring the old class A/B/C boundaries; protocols RIPv2, OSPF, EIGRP, BGP; allows route summarisation (2)", 2)],
       """(i) nslookup ('name server lookup') is a command-line tool (Windows, Linux) that sends queries to a DNS server: it finds the IP address of a host name (e.g. nslookup www.example.com), the name for an IP address (reverse lookup), and other records such as MX (mail) or NS. It is used to check and troubleshoot DNS.
(ii) Spanning Tree Protocol (STP, IEEE 802.1D) is a Layer 2 protocol for switched networks with redundant links. Switches exchange BPDUs, elect a root bridge and put redundant ports in a blocking state, so there is only one active path between any two points and no switching loops or broadcast storms; if an active link fails, a blocked port is opened (RSTP, 802.1w, converges faster).
(iii) Private IP addresses are address ranges reserved (RFC 1918) for use inside organisations and not routed on the public Internet: 10.0.0.0 - 10.255.255.255 (10.0.0.0/8), 172.16.0.0 - 172.31.255.255 (172.16.0.0/12) and 192.168.0.0 - 192.168.255.255 (192.168.0.0/16). They can be reused by any organisation; hosts reach the Internet through NAT/ PAT, which saves public IPv4 addresses and hides the internal network.
(iv) A checksum is a small value calculated from a block of data (e.g. by adding its words) and sent with it; the receiver recalculates it and, if it does not match, knows the data were corrupted in transit and discards or requests them again. Examples: the IPv4 header checksum, TCP and UDP checksums; Ethernet uses a stronger CRC (frame check sequence).
(v) Classless routing means routes are advertised and looked up with their subnet mask/ prefix length (e.g. 10.1.4.0/22), not assumed from the address class (A, B, C). It supports CIDR and VLSM, so address space is used efficiently and routes can be summarised (supernetting). Classless routing protocols include RIPv2, OSPF, EIGRP, IS-IS and BGP; classful ones (RIPv1, IGRP) do not send masks."""),
])
Q += case(GROUP_TAG, 2, T, C2, issues=DRAW, items=[
    it("1. As far as possible, you are required to limit accessing the database tables directly, especially while generating reports. One of the reports generated is a list of customers, with customer details, who made orders between 01/01/2009 and 01/03/2009. How would you generate this report while limiting access to the base tables? Write down SQL statements for generating this report.", 15,
       [("Approach: create a VIEW (and grant users SELECT on the view only, not on the base tables); report users/ applications query the view; optionally a stored procedure (4)", 4),
        ("Correct CREATE VIEW joining Customer and Order (Invoice) with the date condition BETWEEN '2009-01-01' AND '2009-03-01' (or the dates as dd/mm), DISTINCT customers (6)", 6),
        ("GRANT SELECT ON view TO report user/ role; REVOKE on base tables; SELECT * FROM view for the report (3)", 3),
        ("Assumed table/ column names stated; correct SQL syntax (2)", 2)],
       """Approach: build the report on a view. A view is a stored query (a virtual table): the report users or the report program are given permission to read the view only, and no rights on the base tables, so they see only the columns and rows the view exposes and cannot change the base data. (A stored procedure could also return the report.)
Assumed tables (from the 3NF design): Customer(CustomerID, Name, Address, Phone), Orders(OrderNo, OrderDate, CustomerID), OrderLine(OrderNo, ItemID, Quantity, UnitPrice), Item(ItemID, Description, Price).
CREATE VIEW CustomerOrders_JanMar2009 AS
SELECT DISTINCT c.CustomerID, c.Name, c.Address, c.Phone
FROM Customer c
JOIN Orders o ON o.CustomerID = c.CustomerID
WHERE o.OrderDate BETWEEN '2009-01-01' AND '2009-03-01';

GRANT SELECT ON CustomerOrders_JanMar2009 TO report_role;
REVOKE ALL ON Customer, Orders FROM report_role;

Report: SELECT * FROM CustomerOrders_JanMar2009 ORDER BY Name;
(If the dates are read as dd/mm/yyyy the range is 1 January to 1 March 2009, as above; if mm/dd, 1 January to 3 January - state the assumption. A general view without the date filter that includes OrderDate, queried with WHERE OrderDate BETWEEN ..., is equally acceptable.)"""),
    it("2. Upon receiving the orders online, the feature should generate a customer order report. The report shows date of order, customer name, customer address and item codes ordered. Explain how this online order collection feature can be developed. List down the software tools/ packages you would use in developing the feature. Draw a flow chart for generating an instance of the customer order report. Write an SQL statement that will generate the customer order report.", 20,
       [("Development explained: web application (three-tier: browser front end, server-side application, RDBMS); requirements, design of pages (catalogue, cart, order form, confirmation), validation, insert order and order lines in a transaction, login/ security (HTTPS), testing and hosting (6)", 6),
        ("Tools/ packages listed: e.g. HTML/ CSS/ JavaScript, PHP/ Java (JSP/ servlets)/ ASP.NET/ Python framework, web server (Apache/ IIS/ Tomcat), RDBMS (MySQL/ PostgreSQL/ Oracle/ SQL Server), IDE, version control (4)", 4),
        ("Flow chart: start -> customer submits order -> validate data -> save customer (if new), order and order lines -> retrieve order with join -> format report -> display/ e-mail -> end, with decision for invalid input (5)", 5),
        ("SQL: SELECT o.OrderDate, c.Name, c.Address, ol.ItemID FROM Orders o JOIN Customer c ... JOIN OrderLine ol ... WHERE o.OrderNo = given order (5)", 5)],
       """Development: build a three-tier web application. 1. Presentation tier - web pages for customers: item catalogue, shopping cart/ order form (customer details, items, quantities), confirmation page; client-side checks in JavaScript. 2. Application tier - server-side code that validates the input, checks stock and prices, and inside one transaction inserts the customer (if new), the order header and its order lines into the RDBMS, then produces the customer order report (on screen and by e-mail) and notifies staff. 3. Data tier - the relational database (Customer, Orders, OrderLine, Item). Also: user registration/ login, HTTPS (SSL certificate) for security, protection against SQL injection (prepared statements), testing, and hosting on a web server connected to the database.
Tools/ packages: HTML5, CSS and JavaScript (e.g. jQuery); a server-side language/ framework such as PHP, Java (JSP/ servlets), ASP.NET or Python (Django); a web server (Apache, IIS or Tomcat); an RDBMS (MySQL, PostgreSQL, Oracle or SQL Server); an IDE (Eclipse, Visual Studio, NetBeans); a reporting tool if needed (e.g. JasperReports, Crystal Reports); version control (Git).
Flow chart (drawn): Start -> customer fills in and submits the order form -> input valid? (No -> show error and return to form) -> Yes -> customer exists? (No -> insert customer) -> insert order header (date, customer) -> insert each order line (item code, quantity) -> commit -> run the report query for this order number -> format report (date, name, address, item codes) -> display to customer/ e-mail -> End.
SQL for the report (for order number :ord):
SELECT o.OrderDate, c.Name AS CustomerName, c.Address AS CustomerAddress, ol.ItemID AS ItemCode
FROM Orders o
JOIN Customer c ON c.CustomerID = o.CustomerID
JOIN OrderLine ol ON ol.OrderNo = o.OrderNo
WHERE o.OrderNo = :ord
ORDER BY ol.ItemID;"""),
    it("3. What is the difference between a distributed database system and a centralised client-server database system? Explain situations where each would be applicable. Name one company/ organisation in Bhutan which should adopt a distributed database approach, stating clear reasons.", 15,
       [("Difference: centralised - one database on one server/ site, clients connect over the network; distributed - data stored (fragmented/ replicated) across several sites linked by a network, appearing as one database to users (transparency), with local autonomy (5)", 5),
        ("Situations: centralised for a single site or small/ medium organisation, strong consistency, simpler administration, lower cost; distributed for organisations spread over many locations needing local access, availability if links fail, performance, scalability (5)", 5),
        ("Bhutanese organisation named with clear reasons, e.g. a bank with branches in all dzongkhags, Bhutan Power Corporation, Bhutan Telecom, Druk Air, health ministry/ hospitals - local data and operations, poor/ costly links, availability, local autonomy (5)", 5)],
       """Centralised client-server database: all the data are held in one database on one server (one site). Clients (PCs, applications, web servers) send queries over the network and the server processes them and returns results. It is simple to design, administer, back up and secure, and data are always consistent; but the server is a single point of failure and a bottleneck, and remote users depend completely on the network link.
Distributed database: the data are spread across several databases at different sites connected by a network, managed by a distributed DBMS so that users see one logical database (location and fragmentation transparency). Tables can be fragmented (e.g. each region's customers kept at that region) and/ or replicated at several sites. Each site can work on its local data even if the links are down (local autonomy), and the load is shared; but it is more complex (distributed queries, two-phase commit, keeping replicas consistent, security at many sites) and costs more.
When to use: centralised - a single office or campus, small to medium data volumes, reliable network, need for simple management and strict consistency (e.g. a company like Khephen with one shop). Distributed - an organisation with many geographically spread offices that mostly use their own local data, needs high availability even when WAN links fail, faster local response and growth by adding sites (e.g. banks, airlines, utilities, retail chains).
Example in Bhutan: a bank with branches in all dzongkhags (e.g. Bank of Bhutan or Bhutan National Bank) - each branch serves mostly its local customers, so keeping branch data locally gives fast service and lets the branch keep working when the link to Thimphu is slow or down in remote areas; replication to head office gives consolidated reporting and backup. (Other acceptable examples with reasons: Bhutan Power Corporation billing by dzongkhag, Bhutan Telecom, the health information system across hospitals and BHUs.)"""),
])
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions (6 questions)", "type": "short_answer", "count": 1, "marks_each": 20, "answer_any": None},
    {"title": "Section B: Case study (answer either Case I or Case II)", "type": "passage", "count": 2, "marks_each": 50, "answer_any": 1},
]
