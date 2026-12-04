"""ME Technical Paper III (Subject Specialisation Paper), Computer Science & Engineering, BCSE 2011 - real paper (PDF from the
RCSC site, sent by the founder; exam held 30 October 2011; headed "Comuter Science & Engineering" - typo). The PDF has a text
layer (11 pages, all present); figures/ formulas were checked on the page images (MCQ 7 option b is 2^10 - 1).
Printed layout: 30 MCQ x 1, 4 short answers x 5, Case I or Case II x 50 = STANDARD, the same as the 2012 paper (the only
other paper of this specialisation), so it is ADDED to the pattern (ADDS_TO_PAPER = True, PATTERN = STANDARD).
Repeats: none (the only live questions of this specialisation are the 2012 paper; MCQ 6 uses the same "Technician A/B" form
as 2012 MCQ 7 but asks other facts, and MCQs 13/20 ask other things about routing protocols than 2012 MCQ 14 - kept).
Replaced by new MCQs (marked new):
- 2 (printf("%x", -1 >> 4)): right-shifting a negative int is implementation-defined and the result depends on the size of
  int ("ffff" only for a 16-bit int with arithmetic shift; "ffffffff" on today's 32-bit int) - out of date, no fair key.
- 3 (A XOR B = C): options a (A XOR C = B) and d (A XOR B XOR C = 0) are both true - two right options.
- 7 (maximum nodes in a binary tree of depth 10): 2^10 - 1 if the root is at depth 1, 2^11 - 1 ("none of the above") if the
  root is at depth 0 - the convention is not given.
- 13 (routing protocols that require an autonomous system number): both EIGRP (router eigrp <AS>) and BGP need one - two
  right options.
- 18 ("anytime, anywhere" computing): mobile, pervasive and ubiquitous computing are all described this way.
- 19 (Web 2.0 tools that "pull" content): RSS is the usual answer, but "all of the above" is also defended - ambiguous.
- 23 (industry standards for hardware "managed as" OEM/ISO/OSI/IEEE): no single defensible answer.
- 25 (incorrect statement about AM): the statements are vague (AM for digital data is really ASK; "recognize AM signals");
  no fair single key.
Fixed from the PDF: MCQ 15 "my deploy" -> "may deploy".
Kept after checking: MCQ 17 keyed application layer (SSH is an application-layer protocol); MCQ 30 keyed 0.0138 inch
(1 point = 1/72 inch = 0.01389 inch; the traditional printer's point is 0.01384 inch); MCQ 28 keyed 0% (only one
sequential process, so there is never more than one disk request waiting and the scheduling order cannot matter).
Short answers: printed as 1 + 3 + 1, 1 + 3 + 1, 1 + 4 and 1 + 4 marks - kept; parts given a) b) c) and lead-in lines; the
inner lists of short answers 2 and 4 are written (i)-(iv). Short answer 2 (DLL parts and dlltool) checked against the GNU
binutils dlltool manual (https://sourceware.org/binutils/docs/binutils/dlltool.html): dlltool builds the exports file and
the import library; the code and data come from the compiler.
Re-layout: both cases printed five required parts a)-e) with no marks: 10 marks each (by Claude), 50 per case. Case I
"warehouse in Changzamtok" (goal 3) is kept as printed although the passage puts the warehouse at Babesa; "supply change"
read as supply chain; "filed" read as field.
Case II model answers use an assumed visit length to size the peak bandwidth (stated in the answer).
Figures: none.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Computer Science & Engineering): BCSE 2011, batch 1"
GROUP_TAG = "cse2011"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "computer-science-engineering"
MIN_WORDS = 0
ADDS_TO_PAPER = True  # 2012 set this specialisation's pattern (STANDARD); this paper only adds questions
SOURCE = {"title": "BCSE 2011 Main Examination, Technical Paper III, Computer Science & Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Computer Science & Engineering"

MCQ = r"""[
{"n": 1, "stem": "Which of the following defines the byte order used by a 4-byte word on a x86 processor?", "opts": ["big endian", "little endian", "reverse order", "HSB First"]},
{"n": 2, "stem": "What is the output of the following ‘C’ program? main( ) {printf (“%×”, −1>>4);}", "opts": ["ffff", "0fff", "0000", "fff0"]},
{"n": 3, "stem": "If A XOR B = C, then:", "opts": ["A XOR C = B", "B XOR C = 0", "A XOR B XOR C = 1", "A XOR B XOR C = 0"]},
{"n": 4, "stem": "The following numbers are inserted into an empty binary search tree in the given order: 10, 1, 3, 5, 15, 12, 16. What is the height of the binary search tree (the height is the maximum distance of a leaf node from the root)?", "opts": ["2", "3", "4", "6"]},
{"n": 5, "stem": "Moving process from main memory to disk is called:", "opts": ["Caching", "Termination", "Swapping", "Interruption"]},
{"n": 6, "stem": "Technician A says that a spanning tree protocol prevents looping, while Technician B says that a VLAN is one collision domain.", "opts": ["Technician A is correct", "Technician B is correct", "Both Technician A and Technician B are correct", "Both Technician A and Technician B are incorrect"]},
{"n": 7, "stem": "The maximum number of nodes in a binary tree of depth 10 :", "opts": ["1024", "210 – 1", "1000", "None of the above"]},
{"n": 8, "stem": "Part of a program where the shared memory is accessed and which should be executed indivisibly, is called :", "opts": ["Semaphores", "Directory", "Critical section", "Mutual exclusion"]},
{"n": 9, "stem": "The parsing technique that avoids back tracking is :", "opts": ["Top-down parsing", "Recursive – descent parsing", "Predictive", "Syntax Tree"]},
{"n": 10, "stem": "How many distinct binary search trees can be created out of 4 distinct keys?", "opts": ["5", "14", "24", "42"]},
{"n": 11, "stem": "Which of the following technique is employed by routers while broadcasting so that packets are not sent back to the source?", "opts": ["first-come first-serve", "split horizon", "shortest path first", "cyclic redundancy check"]},
{"n": 12, "stem": "The best known example of a PAN is :", "opts": ["Ethernet", "FDDI", "IEEE 802.3", "Bluetooth"]},
{"n": 13, "stem": "Which of the following routing protocols require an autonomous system number?", "opts": ["OSPF", "EIGRP", "RIP version 2", "BGP"]},
{"n": 14, "stem": "Which of the following statement is true regarding Wireshark?", "opts": ["It is 3-D multi-player internet game", "It is a network packet sniffer application", "It is a firewall for wired networks", "It is an open proxy server freely available for download"]},
{"n": 15, "stem": "A hacker my deploy which of the following techniques to pirate a legal software?", "opts": ["Process re-engineering", "Reverse engineering", "Null byte termination", "Heap-based overflow"]},
{"n": 16, "stem": "A Priority-Queue is implemented as a Max-Heap. Initially, it has 5 elements. The level- order traversal of the heap is : 10, 8,5,3,2. Two new elements 1 and 7 are inserted in the heap in that order. The level-order traversal of the heap after the insertion of the elements is:", "opts": ["10,8,7,5,3,2,1", "10,8,7,2,3,1,5", "10,8,7,1,2,3,5", "10,8,7,3,2,1,5"]},
{"n": 17, "stem": "Which OSI layer, in networking is concerned mainly with SSH:", "opts": ["sessions layer", "transport layer", "presentation layer", "applications layer"]},
{"n": 18, "stem": "Which of the following emerging technologies deals with ‘anytime, anywhere’ computing ?", "opts": ["mobile computing", "pervasive computing", "wearable computing", "ubiquitous computing"]},
{"n": 19, "stem": "While using Web 2.0 programming tools, which of the following would pull content?", "opts": ["RSS", "Weblogs", "Social Networking", "All of the above"]},
{"n": 20, "stem": "Which of the following routing protocols use link-state advertisements?", "opts": ["Routing Information Protocol (RIP)", "Enhanced Interior Gateway Routing Protocol (EIGRP)", "Open Shortest Path First (OSPF)", "Border Gateway Protocol (BGP)"]},
{"n": 21, "stem": "The following network employs MAUs for efficiency:", "opts": ["Token Ring", "FDDI", "Fast Ethernet", "Frame Relay"]},
{"n": 22, "stem": "A small user created program within a software application is called:", "opts": ["Applet", "Servelet", "Shell", "Macro"]},
{"n": 23, "stem": "Computer hardware components are manufactured based on the following industry standards managed as:", "opts": ["OEM", "ISO", "OSI", "IEEE"]},
{"n": 24, "stem": "An organization has a class B network and wishes to form subnets for 64 departments. The subnet mask would be:", "opts": ["255.255.0.0", "255.255.64.0", "255.255.128.0", "255.255.252.0"]},
{"n": 25, "stem": "Which of the following statement is incorrect with regard to amplitude modulation (AM) for data transmission?", "opts": ["Method of transmitting digital signals over analog systems", "Only amplitude of carrier signal is controlled to represent data", "Radio transmission devices can be used to recognize AM signals", "FM range of transmission is more than AM transmissions"]},
{"n": 26, "stem": "Consider a relation scheme R = (A, B, C, D, E, H) on which the functional dependencies hold: (A -> B, BC -> D, E -> C, D -> A). What are the candidate keys of R?", "opts": ["AE, BE", "AE, BE, DE", "AEH, BEH, BCH", "AEH, BEH, DEH"]},
{"n": 27, "stem": "A context free grammar is:", "opts": ["Type 0", "Type 1", "Type 2", "Type 3"]},
{"n": 28, "stem": "Consider an operating system capable of loading and executing a single sequential user process at a time. The disk head scheduling algorithm used is First Come First Served (FCFS). If FCFS is replaced by Shortest Seek Time First (SSTF), claimed by the vendor to give 50% better benchmark results, what is the expected improvement in the I/O performance of user programs ?", "opts": ["50%", "40%", "25%", "0%"]},
{"n": 29, "stem": "An example of a distributed OS is :", "opts": ["Amoeba", "UNIX", "MS-DOS", "MULTICS"]},
{"n": 30, "stem": "Font sizes are usually expressed in points. One point is :", "opts": ["0.0069 inch", "0.0138 inch", "0.0207 inch", "0.0276 inch"]}
]"""

KEY = {
    1: ("b", "x86 processors store multi-byte words little-endian: the least significant byte at the lowest address."),
    4: ("b", "Tree: 10 -> left 1 -> right 3 -> right 5; right 15 with children 12 and 16. Longest root-to-leaf path 10-1-3-5 has 3 edges."),
    5: ("c", "Swapping moves a whole process out of main memory to disk (and back later)."),
    6: ("a", "STP blocks redundant paths to prevent switching loops; a VLAN is one broadcast domain, not one collision domain (each switch port is its own collision domain)."),
    8: ("c", "The critical section is the part of a program that accesses shared data and must run without interference (mutual exclusion is the requirement, semaphores the tool)."),
    9: ("c", "A predictive parser (e.g. LL(1)) chooses the production from the lookahead symbol, so it never backtracks; general recursive descent may backtrack."),
    10: ("b", "Number of distinct BSTs with n keys = Catalan number C(n) = (2n)!/((n+1)! n!); C(4) = 14."),
    11: ("b", "Split horizon: a router never advertises a route back out of the interface it learned it from, preventing routing loops."),
    12: ("d", "Bluetooth is the best-known personal area network (IEEE 802.15.1); Ethernet/IEEE 802.3 and FDDI are LAN technologies."),
    14: ("b", "Wireshark is a free, open-source network protocol analyser (packet sniffer)."),
    15: ("b", "Reverse engineering the program (e.g. disassembling it to remove licence checks) is how protected software is cracked."),
    16: ("d", "Insert 1 as child of 5: 10,8,5,3,2,1. Insert 7 as right child of 5, then swap with 5: 10,8,7,3,2,1,5."),
    17: ("d", "SSH (Secure Shell) is an application-layer protocol (TCP port 22) for secure remote login."),
    20: ("c", "OSPF is a link-state protocol: routers flood link-state advertisements (LSAs) and run Dijkstra's SPF algorithm."),
    21: ("a", "Token Ring uses multistation access units (MAUs) to which stations connect in a physical star, logical ring."),
    22: ("d", "A macro is a small user-recorded or user-written program that automates tasks inside an application."),
    24: ("d", "64 subnets need 6 subnet bits: 16 + 6 = /22 = 255.255.252.0."),
    26: ("d", "E and H appear on no right-hand side, so every key contains EH; AEH, BEH and DEH each determine all attributes and are minimal."),
    27: ("c", "In the Chomsky hierarchy context-free grammars are Type 2 (Type 0 unrestricted, 1 context-sensitive, 3 regular)."),
    28: ("d", "With one sequential process there is at most one pending disk request, so FCFS and SSTF serve requests in the same order: 0% gain."),
    29: ("a", "Amoeba (Tanenbaum, Vrije Universiteit) is a distributed operating system; UNIX, MS-DOS and MULTICS are not."),
    30: ("b", "1 point = 1/72 inch = 0.0139 inch (traditional printer's point 0.0138 inch)."),
}
FIX = {15: {"stem": "A hacker may deploy which of the following techniques to pirate a legal software?"}}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "In C, what does the following print? unsigned int x = 0xF0; printf(\"%x\", x >> 4);", ["f", "f0", "f00", "0"], "a",
            "Shifting an unsigned value right by 4 bits divides it by 16: 0xF0 >> 4 = 0x0F, printed by %x as f."),
    new_mcq(2, T, "If A XOR B = C, which of the following is always true?", ["A XOR C = B", "B XOR C = 0", "A XOR B XOR C = 1", "A AND B = C"], "a",
            "XOR is its own inverse: A XOR C = A XOR (A XOR B) = (A XOR A) XOR B = 0 XOR B = B."),
    new_mcq(3, T, "If the height of a tree with only a root node is 0, the maximum number of nodes in a binary tree of height h is", ["2^(h+1) - 1", "2^h - 1", "2^h", "2h + 1"], "a",
            "A full binary tree has 1 + 2 + 4 + ... + 2^h = 2^(h+1) - 1 nodes."),
    new_mcq(4, T, "Which routing protocol exchanges routes between autonomous systems on the internet?", ["BGP", "OSPF", "RIP version 2", "EIGRP"], "a",
            "BGP (Border Gateway Protocol) is the exterior gateway protocol of the internet; OSPF, RIP and EIGRP are interior protocols."),
    new_mcq(5, T, "The idea of computers embedded everywhere in the environment so that computing 'disappears' into everyday objects was named by Mark Weiser as", ["ubiquitous computing", "grid computing", "batch processing", "mainframe computing"], "a",
            "Mark Weiser at Xerox PARC coined 'ubiquitous computing' (around 1988) for computing woven invisibly into everyday life."),
    new_mcq(6, T, "Which web format lets a user subscribe to a website so that a feed reader automatically pulls new content as it is published?", ["RSS", "CSS", "FTP", "SMTP"], "a",
            "RSS (Really Simple Syndication) is an XML feed that feed readers poll to pull new items."),
    new_mcq(7, T, "Which organisation develops the IEEE 802.3 (Ethernet) and IEEE 802.11 (Wi-Fi) standards?", ["IEEE", "W3C", "IETF", "OEM"], "a",
            "The 802 standards for LANs and WLANs are developed by the IEEE 802 LAN/MAN Standards Committee."),
    new_mcq(8, T, "In amplitude shift keying (ASK), the binary data are represented by changes in the carrier's", ["amplitude", "frequency", "phase", "polarisation"], "a",
            "ASK is digital amplitude modulation: for example, carrier present = 1 and carrier absent (or low amplitude) = 0."),
    saq(1, T, """Answer the following on server virtualisation.
a) What do you understand by the term server virtualisation? (1 mark)
b) Name three (3) types of server virtualisation techniques normally deployed and briefly describe each one of them. (3 marks)
c) Briefly state how virtualisation helps in migration. (1 mark)""",
        [("a) Server virtualisation: dividing one physical server into several isolated virtual servers (virtual machines), each with its own OS and applications, using a hypervisor/ virtualisation software", 1),
         ("b) Any three described (1 mark each): full virtualisation (hypervisor fully emulates hardware; unmodified guest OS, e.g. VMware ESXi, Hyper-V, KVM with hardware assist); para-virtualisation (guest OS modified to call the hypervisor directly, e.g. Xen); OS-level virtualisation/ containers (one kernel, isolated user spaces, e.g. Docker, LXC, Solaris Zones); hardware-assisted virtualisation (Intel VT-x/ AMD-V)", 3),
         ("c) A VM is a set of files independent of the hardware, so it can be moved/ copied to another host; live migration (e.g. vMotion, Hyper-V Live Migration) moves a running VM with no downtime - for maintenance, load balancing, moving to new hardware or the cloud (P2V)", 1)],
        """a) Server virtualisation is the partitioning of one physical server into several isolated virtual servers (virtual machines). A thin software layer - the hypervisor or virtual machine monitor - shares the CPU, memory, storage and network of the physical machine among the virtual machines, and each virtual machine runs its own operating system and applications as if it had its own hardware. It raises server use, saves hardware, power and space, and makes servers easier to manage.
b) Three common techniques:
1. Full virtualisation - the hypervisor presents a complete simulated hardware platform, so unmodified guest operating systems run on it, unaware that they are virtualised; privileged instructions are trapped or binary-translated (today mostly with hardware assistance, Intel VT-x/ AMD-V). Examples: VMware ESXi, Microsoft Hyper-V, KVM.
2. Para-virtualisation - the guest operating system is modified so that it knows it is virtualised and calls the hypervisor directly (hypercalls) instead of executing privileged instructions; this lowers the overhead. Example: Xen with para-virtualised guests.
3. OS-level virtualisation (containers) - there is no hypervisor; one host operating system kernel runs many isolated user-space instances (containers), each with its own file system, processes and network settings. It is very light and fast, but all containers must use the host's kernel type. Examples: Docker, LXC, Solaris Zones, FreeBSD jails.
(Hardware-assisted virtualisation, where CPU extensions support the hypervisor, may be given as another type.)
c) Because a virtual machine is just a set of files (virtual disk, configuration and memory state) that is independent of the physical hardware, it can be copied or moved to any other host with a compatible hypervisor. Live migration (e.g. VMware vMotion, Hyper-V Live Migration) moves a running virtual machine between hosts with almost no downtime, so servers can be moved for hardware maintenance, load balancing or a data-centre/ cloud move, and old physical servers can be converted (P2V) and moved to new hardware without reinstalling."""),
    saq(2, T, """Answer the following on dynamic-link libraries.
a) What do you understand by the term DLL in programming? (1 mark)
b) Briefly describe each of the following: (i) the exports, (ii) the code and data, (iii) the import library. (3 marks)
c) Which of the above components may be built by using the dlltool? (1 mark)""",
        [("a) DLL = dynamic-link library: a Windows library file (.dll) of functions, data and resources loaded at load time or run time and shared by several programs, instead of being copied into each executable", 1),
         ("b) (i) Exports: the list/ table of the functions and variables the DLL makes available to other programs (declared in a .def file or with __declspec(dllexport)); the exports file/ export table links the DLL to the outside world", 1),
         ("b) (ii) Code and data: the compiled object code (functions) and data that form the body of the DLL and do its actual work", 1),
         ("b) (iii) Import library: a small static library (.lib/ .a) linked with programs that use the DLL; it holds stubs/ references so that calls are resolved to the DLL by the loader", 1),
         ("c) dlltool builds the exports (exports file) and the import library (from a .def file); the code and data are produced by the compiler", 1)],
        """a) A DLL (dynamic-link library) is a library of executable code, data and resources stored in a separate file (.dll on Windows) that programs link to dynamically - when they are loaded or while they run - instead of copying the code into each executable (static linking). Several programs can share one copy in memory, the program files are smaller, and the library can be updated without rebuilding the programs.
b) (i) The exports - the list of functions and variables that the DLL makes available to other programs (its interface), for example declared in a module-definition (.def) file or with __declspec(dllexport). They are built into an export table/ exports file that is linked with the DLL's object files and tells the loader the names (or ordinals) and addresses of the exported items.
(ii) The code and data - the compiled object code of the functions and the data (variables, constants, resources) that form the body of the DLL and actually do the work when called.
(iii) The import library - a small static library (.lib or .a) that a program using the DLL is linked with at build time. It contains stubs and references to the DLL's exported names, so the linker can resolve the calls and the Windows loader can connect them to the DLL when the program runs.
c) The GNU dlltool can build the exports (the exports file, with the -e option) and the import library (with the -l option), usually from a .def file. The code and data are produced by the compiler (e.g. gcc) and linked with the exports file to make the DLL."""),
    saq(3, T, """Answer the following on deadlock.
a) What conditions or policy must be present for deadlock to occur? (1 mark)
b) Once deadlock has been detected, some strategy is needed for recovery. Briefly describe four (4) possible approaches to deadlock recovery. (4 marks)""",
        [("a) All four (Coffman) conditions together: mutual exclusion, hold and wait, no pre-emption, circular wait (the first three are policy conditions, circular wait the event)", 1),
         ("b) Abort all deadlocked processes (simple, common, costly)", 1),
         ("b) Roll back each deadlocked process to an earlier checkpoint and restart it (deadlock may recur)", 1),
         ("b) Abort deadlocked processes one at a time (by least cost) until the deadlock no longer exists, rerunning detection after each", 1),
         ("b) Pre-empt resources one at a time from deadlocked processes (selecting a victim, rolling it back) until the deadlock no longer exists; avoid starvation", 1)],
        """a) Deadlock can occur only when all four conditions hold at the same time (Coffman conditions): (1) mutual exclusion - a resource can be used by only one process at a time; (2) hold and wait - a process holds resources while waiting for others; (3) no pre-emption - a resource cannot be taken away from a process that holds it; and (4) circular wait - a closed chain of processes exists in which each waits for a resource held by the next. The first three are policy conditions that make deadlock possible; circular wait is what actually happens.
b) Approaches to recovery (Stallings), roughly in order of increasing sophistication:
1. Abort all deadlocked processes - the simplest and one of the most common methods; certain, but all the work done by these processes is lost.
2. Back up each deadlocked process to a previously defined checkpoint and restart all of them - needs rollback and restart mechanisms in the system; the original deadlock may happen again, but the non-determinism of concurrent processing usually prevents this.
3. Successively abort deadlocked processes until the deadlock no longer exists - processes are chosen by a least-cost rule (least CPU time used, least output produced, most time remaining, fewest resources held, lowest priority), and the detection algorithm is run again after each abort.
4. Successively pre-empt resources until the deadlock no longer exists - resources are taken from a victim chosen by cost, the process that loses a resource is rolled back to a point before it acquired it, and care is taken that the same process is not always the victim (starvation)."""),
    saq(4, T, """Answer the following on information security threats.
a) What do you understand by the CIAA requirements? (1 mark)
b) Briefly describe the following types of threats: (i) interruption, (ii) interception, (iii) modification, (iv) fabrication. (4 marks)""",
        [("a) CIAA: confidentiality (only authorised access/ disclosure), integrity (no unauthorised change), availability (accessible to authorised users when needed), authenticity (genuine, verifiable source/ users) - some texts read the last A as accountability", 1),
         ("b) (i) Interruption: an asset is destroyed or made unavailable - attack on availability (e.g. DoS, cutting a line, deleting files)", 1),
         ("b) (ii) Interception: an unauthorised party gains access to an asset - attack on confidentiality (e.g. wiretapping/ sniffing, illicit copying)", 1),
         ("b) (iii) Modification: an unauthorised party accesses and tampers with an asset - attack on integrity (e.g. changing data, altering messages or programs)", 1),
         ("b) (iv) Fabrication: an unauthorised party inserts counterfeit objects - attack on authenticity (e.g. fake messages, spoofed records)", 1)],
        """a) The CIAA requirements are the core security objectives: Confidentiality - information is disclosed only to authorised people, processes or systems; Integrity - information and systems are changed only in authorised ways, so data stay accurate and complete; Availability - systems and data are accessible to authorised users when needed; and Authenticity - users, messages and data sources are genuine and can be verified and trusted. (Some texts give the fourth A as Accountability - actions can be traced to the entity responsible.)
b) Types of threats to the normal flow of information from source to destination:
(i) Interruption - an asset of the system is destroyed or becomes unavailable or unusable; it is an attack on availability. Examples: a denial-of-service attack, destruction of hardware such as a disk, cutting a communication line, deleting files or disabling the file management system.
(ii) Interception - an unauthorised party (person, program or computer) gains access to an asset; it is an attack on confidentiality. Examples: wiretapping or packet sniffing to capture data on a network, and illicit copying of files or programs.
(iii) Modification - an unauthorised party not only gains access to but tampers with an asset; it is an attack on integrity. Examples: changing values in a data file, altering a program so it behaves differently, and changing the content of messages being sent on a network.
(iv) Fabrication - an unauthorised party inserts counterfeit objects into the system; it is an attack on authenticity. Examples: inserting spurious messages into a network, adding a fake record to a file or database, or masquerading as a legitimate user."""),
]

C1 = """CASE STUDY I: DIGITAL SHANGRILA PVT. LIMITED
Digital Shangrila Pvt. Ltd. is a business entity based in Thimphu dealing in computers and electronic components supply and specializing in IT support services. Their Head Office and Service Center is located at Changzamtok and they have a PoS (point of sale) at their warehouse located at Babesa. Digital Shangrila's technicians and servicemen go out on-location for installation of hardware and troubleshooting of networks in Thimphu area and to nearby Dzongkhags and towns. The success of their business depends on a rapid response to their customer's orders and support service demands and they are considering the feasibility of updating their current computer system. As a matter of policy Digital Shangrila have no outstanding orders and pending service requests. If parts cannot be delivered when ordered, the order/part order is cancelled and customers must reorder at a later date. If the technical resources and manpower are unavailable at the time of request for services, they do not accept any service jobs. Their ordering and working procedure is as follows:
Customers place orders and service requests by post/telephone/fax/mail. Some customers bring damaged or problematic hardware and software to the Service counter in Changzamtok. For supply of computer and peripherals: The orders are checked on receipt for the correct name, address and customer's order number. This is carried out using a VDU which queries the customer file to find the Customer's Number. If the order is from new customer, their name and address is added to the customer file and a new customer's number is allocated. As the items ordered are given over the telephone or read from the customer's order form, the stock file is queried to ascertain whether the correct amount of stock is available. If it is, then the item's part number and description are automatically entered into the order shown on the VDU, and the order is then accepted and the invoice is printed together with a delivery note. When the invoice is printed, the system automatically makes an entry in the sales ledger file under the customer's number. As there is only one invoice per order, due to the "no partial order" policy, the invoice number is the same as the order number. The delivery note then sent to the dispatch unit where the goods are picked and packed and the delivery notes are part of a multipart invoice set.
For services, the service requisition form is completed and sent to the Services unit where nature of problem is identified into minor and major. The minor problems are serviced on the spot whereas for major ones availability of expertise is checked. If no expertise is available then the service requisition is returned along with the computer.
The invoice along with pick-up notification is sent to the customer by mail.
Digital Shangrila has identified the following goals/expectations for the new system:
1. They want to get rid of the current policy of "no partial order" since they are losing customers.
2. They want to set up a centralized network-based system where Technicians going to the field for services can access the Head office database for information on components and human resources.
3. The warehouse in Changzamtok needs to be connected to Head Office and suppliers for a smooth supply chain management system."""
Q += case(GROUP_TAG, 1, T, C1, items=[
    ("Feasibility report: prepare a brief report to determine whether it is cost effective to go ahead with the new system and whether it is actually possible in the present Bhutanese context.", 10,
     [("Report structure: purpose/ background, problems of the current system (no partial orders - lost sales; no field access; no supply-chain link; manual post/fax ordering), proposed system in brief", 2),
      ("Technical feasibility in Bhutan: broadband/ leased line and 4G mobile data in Thimphu and nearby towns, local ISPs, local IT vendors/ skills; off-the-shelf software or local development", 2),
      ("Economic feasibility: costs (hardware, software, network, training, maintenance) against benefits (orders no longer lost, faster service, fewer stock-outs, less paperwork); simple payback/ cost-benefit estimate", 3),
      ("Operational, schedule and legal feasibility: staff acceptance and training, phased implementation, data protection/ ICT rules; conclusion and recommendation (go ahead, phased)", 3)],
     """FEASIBILITY REPORT - New order, service and supply system for Digital Shangrila Pvt. Ltd.
1. Purpose: to decide whether a new networked system is worth building and can be built in Bhutan today.
2. Problems of the present system: the "no partial order" and "no pending service" policies send customers away (lost sales and goodwill); orders arrive by post, phone and fax and are keyed in again; technicians in the field cannot see stock, parts or who is free; the Babesa warehouse and suppliers are not linked to the head office, so stock-outs are discovered only when an order arrives.
3. Proposed system: a central database at the Changzamtok head office with order processing (allowing partial orders and back-orders), service job tracking (including queued jobs), stock and supplier ordering, a web/mobile front end for technicians in the field, and secure links to the Babesa warehouse/PoS and to suppliers.
4. Technical feasibility: Thimphu and the nearby Dzongkhag towns have fibre broadband from local ISPs and 4G mobile data, so a central server (or a hosted/cloud server) reached over the internet with a VPN is practical; reliable power can be backed with UPS. Ready-made packages (accounting/ERP, service-desk and inventory software) exist and local IT firms can develop or customise web applications. The firm is itself an IT company with technical staff. Technically feasible.
5. Economic feasibility (indicative, to be confirmed with quotations): one-time costs - server or cloud set-up, a few PCs and tablets/phones for technicians, network equipment, software development or licences and training - roughly Nu. 1-2 million; running costs - internet lines, mobile data, hosting, maintenance and support. Benefits - orders that are now cancelled become partial deliveries and back-orders (more sales), more service jobs accepted and scheduled instead of refused, fewer emergency purchases and stock-outs, less paperwork and re-keying, faster billing and better management information. If recovered sales are only a few percent of turnover, the payback period is about 1-2 years. Economically feasible.
6. Operational feasibility: staff are IT literate; the main change is in procedures (back-orders, job queues), which management wants. Training and a short parallel run reduce resistance. Schedule: about 4-6 months in phases (order/stock first, then service and field access, then supplier links). Legal: customer data must be protected; online payments and e-transactions follow Bhutan's ICT and media and financial rules.
7. Conclusion and recommendation: the new system is cost effective and possible in the present Bhutanese context; proceed in phases, starting with order and stock processing."""),
    ("Requirements analysis and specification: prepare a report identifying the requirements and needs of the system and modelling these needs in terms of the processes carried out. Also identify both the functional and non-functional requirements.", 10,
     [("Fact finding and stakeholders: customers, order clerks, service unit, technicians in the field, dispatch, warehouse/ PoS, suppliers, management; current processes described", 2),
      ("Process model: context diagram and level-1 DFD - process orders (partial orders/ back-orders), invoicing and sales ledger, dispatch, service requests (minor/ major, scheduling, queue), stock control and reordering from suppliers, field access, reports; data stores (Customer, Stock, Orders, Invoices/ Sales ledger, Service jobs, Technicians, Suppliers/ Purchase orders)", 4),
      ("Functional requirements (at least 4-5), e.g. register customers, accept partial orders and back-orders, check stock, print invoice/ delivery notes, record and queue service jobs, assign technicians, remote access for technicians, reorder from suppliers, reports", 2),
      ("Non-functional requirements (at least 4), e.g. security/ access control, availability, response time, usability, scalability, backup/ recovery, mobile access over 4G, maintainability", 2)],
     """1. Fact finding: interviews with management, order clerks, service unit staff, technicians, the dispatch unit and warehouse/PoS staff; study of order forms, invoices, delivery notes and service requisition forms; observation of the order and service procedures.
2. Users and needs: customers (place orders and service requests in any way, get partial deliveries instead of cancellations, know the status); order clerks (find customers quickly, see stock, accept partial orders); service unit (classify problems, schedule major jobs instead of refusing them); technicians in the field (see components, stock and job details from site, update jobs); warehouse/PoS (shared stock, dispatch); suppliers (receive purchase orders electronically); management (sales, stock and service reports).
3. Process model (logical DFD, level 1): 1.0 Maintain customers (Customer file); 2.0 Process order - check stock, allocate available quantity, create back-order for the rest (Orders, Stock); 3.0 Invoice and dispatch - print invoice and delivery note for each delivery, post to sales ledger (Invoices, Sales ledger); 4.0 Manage back-orders - deliver when stock arrives; 5.0 Process service request - register, classify minor/major, check expertise, schedule or queue (Service jobs, Technicians); 6.0 Field service - technicians view and update jobs, record parts used and time; 7.0 Stock control and purchasing - reorder levels, purchase orders to suppliers, goods received (Stock, Suppliers, Purchase orders); 8.0 Reports and enquiries. External entities: Customer, Supplier, Technician, Management.
4. Functional requirements: register and search customers; record orders from all channels; check stock in real time across head office and warehouse; accept partial orders and keep back-orders; generate invoice numbers separate from order numbers (several invoices per order); print invoices and delivery notes; update the sales ledger; record service requests, classify them and assign or queue them by technician skill and availability; give technicians remote access to stock, component data and job lists and let them close jobs; automatic reorder suggestions and purchase orders to suppliers; record goods received; produce sales, stock, back-order and service reports.
5. Non-functional requirements: security (user logins, roles, encrypted remote access, audit trail); availability during business hours (e.g. 99%) with daily backups and recovery within a day; performance (stock check and order entry within a few seconds); usability (simple screens, little training; mobile-friendly for technicians); scalability for more branches and users; reliability and data integrity; maintainability and use of standard platforms; works over local broadband and 4G links; compliance with data protection and financial rules."""),
    ("Logical system specification: create a technical system option and the logical design of the system. This should include the design of update and enquiry processing.", 10,
     [("Technical system options compared (e.g. stand-alone vs client-server on LAN + VPN vs web-based/ cloud) and one chosen with reasons (web-based centralised system, accessible to field technicians)", 3),
      ("Logical design: modules/ processes and logical data model (entities Customer, Order, Order line, Back-order, Invoice, Delivery, Stock item, Supplier, Purchase order, Service job, Technician, Skill)", 3),
      ("Update processing: on-line real-time transactions - e.g. order entry updates stock, back-order and sales ledger in one transaction; goods received updates stock and releases back-orders; job assignment/ closure updates technician availability; validation and integrity rules", 2),
      ("Enquiry processing: on-line queries (customer, stock availability, order/ back-order status, job status, technician availability) and periodic reports; access by role", 2)],
     """1. Technical system options:
Option A - stand-alone PCs with a local database at each site: cheapest, but no shared stock or field access - rejected.
Option B - client-server application on the head-office LAN with the warehouse joined by VPN: shared data, but field access needs a VPN client on each laptop and a desktop application to install.
Option C - centralised web-based system (three-tier: browser/mobile client, application server, database server), hosted at the head office or with a local data centre/cloud provider, with HTTPS access for the warehouse, technicians on 4G and a supplier portal or e-mail/EDI for purchase orders.
Chosen: Option C - it meets goals 2 and 3 directly, needs no client installation, works on phones and tablets, and can grow.
2. Logical design: modules - Customer management, Order processing (partial orders and back-orders), Invoicing and sales ledger, Dispatch, Service management (requests, classification, scheduling, queue), Field service (mobile), Stock and purchasing (supplier links), Reports.
Logical data model: CUSTOMER 1-M ORDER; ORDER 1-M ORDER_LINE M-1 STOCK_ITEM; ORDER_LINE has qty_ordered, qty_delivered, qty_backordered; ORDER 1-M INVOICE (one per delivery) 1-M INVOICE_LINE; INVOICE 1-1 DELIVERY_NOTE; SUPPLIER 1-M PURCHASE_ORDER 1-M PO_LINE M-1 STOCK_ITEM; CUSTOMER 1-M SERVICE_JOB M-1 TECHNICIAN; TECHNICIAN M-N SKILL; SERVICE_JOB M-N STOCK_ITEM (parts used).
3. Update processing (on-line, real-time, each as one database transaction): Order entry - validate customer, for each line read stock, allocate min(qty ordered, qty free), reduce stock, record back-order for the rest, create invoice and delivery note for the allocated quantity, post to the sales ledger; commit or roll back as a whole. Goods received - increase stock, then allocate to the oldest back-orders first and create invoices/delivery notes for them. Stock below reorder level - create a draft purchase order for the supplier. Service job - register, classify; if a skilled technician is free assign the job, otherwise put it in the queue with an expected date; technician closes the job from the field, recording parts (stock reduced) and hours, and the invoice is created. Validation: field checks, existence of customer/item, quantities not negative, user role checks; audit log of every update.
4. Enquiry processing: on-line queries by role - customer details and history; stock availability by item and location; order, back-order and delivery status; service job status and queue; technician availability and skills (also on mobile); supplier and purchase-order status. Periodic reports for management: daily sales, back-orders outstanding, stock below reorder level, jobs completed and pending, technician use. Enquiries read only and never lock records for update."""),
    ("Physical design: design a physical database and a set of queries that may be used to generate reports for management and technicians.", 10,
     [("Physical tables with data types, primary and foreign keys (at least Customer, Item/Stock, Orders, Order_line, Invoice, Service_job, Technician, Supplier, Purchase_order), normalised; indexes on keys/ search fields", 5),
      ("At least 3-4 correct SQL queries for reports, e.g. outstanding back-orders, stock below reorder level, sales by month/ customer, open jobs by technician, technician availability by skill", 5)],
     """Physical database (e.g. MySQL/PostgreSQL), main tables:
customer(customer_no INT PK, name VARCHAR(80), address VARCHAR(150), phone VARCHAR(20), email VARCHAR(60), created_on DATE)
item(part_no VARCHAR(20) PK, description VARCHAR(100), unit_price DECIMAL(10,2), qty_on_hand INT, reorder_level INT, location VARCHAR(20), supplier_no INT FK -> supplier)
supplier(supplier_no INT PK, name VARCHAR(80), contact VARCHAR(80), email VARCHAR(60))
orders(order_no INT PK, customer_no INT FK, order_date DATE, channel VARCHAR(10), status VARCHAR(12))
order_line(order_no INT FK, part_no VARCHAR(20) FK, qty_ordered INT, qty_delivered INT, PRIMARY KEY(order_no, part_no))
invoice(invoice_no INT PK, order_no INT FK, invoice_date DATE, amount DECIMAL(12,2), paid CHAR(1))
technician(tech_id INT PK, name VARCHAR(60), phone VARCHAR(20), skill VARCHAR(30), status VARCHAR(10))
service_job(job_no INT PK, customer_no INT FK, tech_id INT FK NULL, received_on DATE, problem VARCHAR(200), category CHAR(5) /* MINOR or MAJOR */, status VARCHAR(10), closed_on DATE, hours DECIMAL(5,1))
purchase_order(po_no INT PK, supplier_no INT FK, po_date DATE, status VARCHAR(10)); po_line(po_no, part_no, qty, PRIMARY KEY(po_no, part_no))
Indexes on all foreign keys and on customer.name, service_job.status and orders.order_date.
Queries:
1. Outstanding back-orders (management/dispatch):
SELECT o.order_no, c.name, l.part_no, l.qty_ordered - l.qty_delivered AS qty_pending FROM orders o JOIN customer c ON c.customer_no = o.customer_no JOIN order_line l ON l.order_no = o.order_no WHERE l.qty_delivered < l.qty_ordered ORDER BY o.order_date;
2. Items to reorder:
SELECT part_no, description, qty_on_hand, reorder_level FROM item WHERE qty_on_hand <= reorder_level;
3. Monthly sales:
SELECT EXTRACT(YEAR FROM invoice_date) AS yr, EXTRACT(MONTH FROM invoice_date) AS mon, SUM(amount) AS sales FROM invoice GROUP BY 1, 2 ORDER BY 1, 2;
4. Open jobs per technician (technicians and managers):
SELECT t.name, j.job_no, j.problem, j.received_on FROM service_job j JOIN technician t ON t.tech_id = j.tech_id WHERE j.status <> 'CLOSED' ORDER BY t.name, j.received_on;
5. Free technicians with a given skill:
SELECT tech_id, name, phone FROM technician WHERE skill = 'Networking' AND status = 'FREE';
6. Unassigned (queued) major jobs:
SELECT job_no, customer_no, received_on FROM service_job WHERE category = 'MAJOR' AND tech_id IS NULL ORDER BY received_on;"""),
    ("Networking options: suggest what networking technologies/services may be required for the new system and the available options on technologies, types of services and possible vendors.", 10,
     [("Head office LAN: structured cabling, managed switches, Wi-Fi, firewall/ router; servers or hosted/ cloud servers", 2),
      ("Site links: head office - Babesa warehouse/ PoS by leased line or fibre broadband with site-to-site VPN; supplier links by internet (web portal, e-mail, EDI)", 3),
      ("Field access: 3G/4G mobile data on phones/ tablets/ laptops with HTTPS or VPN; mobile-friendly web app", 2),
      ("Possible vendors/ services in Bhutan: internet and leased lines from Bhutan Telecom, Tashi InfoComm and the licensed ISPs; local IT firms for equipment and support; data centre/ cloud hosting options; security (VPN, firewall, backups)", 3)],
     """1. Head-office LAN (Changzamtok): Cat6 structured cabling, a managed Gigabit switch, Wi-Fi access points, a firewall/router with VPN, UPS; the application and database servers here, or hosted in a data centre/cloud.
2. Link to the Babesa warehouse/PoS: options - (a) a leased line/ dedicated fibre link from a telecom operator (reliable, fixed bandwidth, higher monthly cost), (b) business fibre/ broadband at each site with an always-on site-to-site IPsec VPN between the firewalls (cheaper, good enough for a small firm), (c) MPLS VPN service from an operator where offered. Recommended: broadband with a site-to-site VPN, with a 4G router as backup.
3. Field technicians: 3G/4G mobile data on smartphones, tablets or laptops; they use the web application over HTTPS (or a remote-access VPN client); a mobile-friendly design keeps data use low; Wi-Fi at customer sites where available.
4. Suppliers: internet e-mail, a supplier web portal or EDI/XML/API exchange for purchase orders and order confirmations; secure (HTTPS, logins).
5. Services and security: domain name and e-mail hosting, web hosting or cloud servers (IaaS/SaaS) as an alternative to own servers, VPN, firewall, antivirus, off-site/cloud backup, monitoring.
6. Possible vendors: telecom and internet - Bhutan Telecom and Tashi InfoComm (mobile 4G and leased lines/ broadband) and the licensed internet service providers in Thimphu; equipment - local IT suppliers selling Cisco, HPE/Aruba, TP-Link, MikroTik, Fortinet or Ubiquiti networking gear and Dell/HP/Lenovo servers and PCs; hosting - local data centre services or international cloud providers (Amazon Web Services, Microsoft Azure, Google Cloud); software - local software firms for customisation, or packaged ERP/service-desk systems. Choice is made by comparing cost, reliability, support in Thimphu and service-level agreements."""),
])

C2 = """CASE STUDY II: TRADITIONAL DESIGNS PVT. LIMITED
Mr. Sonam Dorji, the CEO/Proprietor, Traditional Designs Pvt. Limited, has asked you to help him as he launches his company's first e-commerce Web site. In college, Sonam was a B. Com student with an artistic bent. He helped to pay his way through college by decorating sneakers, t-shirts and banners with his hand-painted traditional designs. His business grew through word of mouth and through his participation in crafts fairs. By the time he earned his degree, Sonam was running a successful business from his hostel room.
He expanded his sales efforts to include crafts fairs in nearby towns. He hired two college students to work for him, and he convinced several city gift shops to stock samples of his merchandise. The gift shops were not an ideal retail outlet for his products, however. Most people who want to buy traditionally decorated clothing and gift items want to choose specific designs or have special designs created just for them. Customers also want to choose the specific materials and items on which the design is placed. One of Sonam's expat customers suggested that he consider selling his products on the Web.
Realizing that the Web would give Traditional Designs a chance to reach a much wider audience and would allow customers to choose design-gift combinations, Sonam began gathering information and developing estimates about his planned Web activity. He bought a digital camera and took several hundred pictures of clothes (both local and foreign), shoes, designs, and gift item-design combinations. He then hired a local Web designer to create sample pages for the Web site, including catalog pages that contained the digital images.
When the Web designer had completed a prototype of the site, Sonam worked with the designer to calculate page sizes (including the images). The average page size was 2 MB. Sonam and his employees then navigated the prototype site several hundred times to develop an estimate of how many pages an average visitor would download. They concluded that an average site visitor would visit 50 pages during each visit. Sonam worked with the Web designer to develop estimates of activity they expect to occur on the web site during its first two years of operation. These estimates include:
- The database of Web page information (including the images) will require about 500 GB of disk space.
- The database management software itself will require about 100 GB of disk space.
- The shopping cart software will require about 2 GB of disk space.
- About 6000 customers will visit the site during the first month, and site traffic will grow about 20 percent each month during the first two years.
- The site should accommodate a peak traffic load of 1000 visitors at one time.
Sonam wants to include features (shopping cart, shipping, security and e-payment) on the site that are similar to those found on competing sites (such as Amazon.com, eBay, etc.). Sonam wants the site to provide a good experience for visitors. If the site is successful, it will generate sufficient revenue to allow an upgrade after two years. However, he does not want to spend more money than is necessary to get the site up and keep it running for the next two years."""
Q += case(GROUP_TAG, 2, T, C2, items=[
    ("Determine the features and capacities (RAM, disk storage, processor speed) that Sonam should include in the web server computer he will need for his site. Summarise your purchase recommendation in a one-page memorandum to Sonam. You may include information on vendors (such as Apple, Dell, Hewlett Packard, Acer, Sun, etc.).", 10,
     [("Load estimate from the data: 100 MB per visit (50 pages x 2 MB); visits month 1 = 6,000, month 24 = 6,000 x 1.2^23 = about 397,000; total about 2.35 million visits in 2 years; month-24 traffic about 40 TB; peak 1,000 concurrent visitors", 3),
      ("Disk: 500 + 100 + 2 = 602 GB plus OS, logs, orders and growth -> about 2 TB usable in RAID 1/10 (SSD for the database) plus backup storage", 2),
      ("Processor and RAM: multi-core server CPU(s) (e.g. 2 x 8-16 cores, 2+ GHz); 32-64 GB RAM for 1,000 concurrent users, DBMS cache and image caching; redundant power, Gigabit/ 10 Gb NICs; bandwidth/ CDN note", 3),
      ("Memo format (To/From/Date/Subject), recommended configuration and vendors (Dell PowerEdge, HPE ProLiant, Lenovo, etc.) with approximate cost, warranty/ support, and justification", 2)],
     """MEMORANDUM
To: Mr. Sonam Dorji, CEO, Traditional Designs Pvt. Ltd.   From: IT Consultant   Subject: Web server purchase recommendation
1. Expected load (from your estimates): each visit downloads 50 pages x 2 MB = 100 MB. Visits grow from 6,000 in month 1 to 6,000 x 1.2^11 = about 44,600 in month 12 and 6,000 x 1.2^23 = about 397,000 in month 24; about 2.35 million visits in two years. Data sent in month 24 = 397,000 x 100 MB = about 40 TB, and at a peak of 1,000 visitors at once (if each spends about 20 minutes on 50 pages) the server must send about 1,000 x 100 MB / 1,200 s = about 83 MB/s, i.e. about 670 Mbit/s. This is heavy for one server and an internet link, so images should be compressed and cached, and a content delivery network (CDN) or hosting in a data centre with a high-capacity link is strongly advised.
2. Storage: page database 500 GB + DBMS 100 GB + shopping cart 2 GB = 602 GB, plus operating system, logs, customer and order data and growth: about 1.5-2 TB usable. Use RAID 1 or RAID 10 (two to four disks, SSDs for the database for speed) so one disk failure does not stop the site, plus a separate backup disk/NAS or cloud backup.
3. Processor: a server-class multi-core processor - e.g. one or two Intel Xeon or AMD EPYC CPUs with 8-16 cores each at 2-3 GHz - enough for the web server, application code, encryption (HTTPS) and database for about 1,000 simultaneous users.
4. Memory: 32 GB minimum, 64 GB recommended (ECC RAM), so the DBMS and web server can cache the most-viewed pages and images in memory.
5. Other features: dual Gigabit (or 10 Gigabit) network ports, redundant hot-swap power supplies and fans, remote management card (iDRAC/iLO), rack-mount chassis, UPS, 3-year on-site warranty.
6. Vendors: Dell PowerEdge (e.g. R-series rack servers), HPE ProLiant DL-series, Lenovo ThinkSystem, Acer/ others through local resellers (Sun servers are now sold by Oracle). Approximate cost of such a server: about Nu. 0.4-0.8 million, depending on configuration and local prices.
Recommendation: buy one mid-range rack server (e.g. Dell PowerEdge or HPE ProLiant: 1-2 x 12-core CPUs, 64 GB RAM, 4 x 960 GB SSD in RAID 10, dual power supplies), host it in a data centre with a fast internet link and use a CDN for images; this meets the two-year load at the lowest cost and can be upgraded with more RAM or a second server later."""),
    ("Consider the advantages and disadvantages of each major operating system that Sonam might use on the new web server computer. In a one-page memorandum to Sonam, make a specific recommendation and support it with facts and a logical argument. If you do not believe that one operating system is clearly superior for this application, explain why.", 10,
     [("Linux (Ubuntu Server, RHEL, Debian, Rocky): free/ low licence cost, stable, secure, widely used for web servers (LAMP), large community; needs command-line skills, paid support for enterprise versions", 3),
      ("Windows Server: familiar GUI, easy administration, IIS/.NET/ SQL Server integration, vendor support; licence and CAL costs, more frequent patches, higher resource use", 3),
      ("Others: UNIX (Solaris, FreeBSD - very stable, smaller skill base); macOS Server - discontinued/ not suitable", 1),
      ("Clear recommendation in memo form with reasons (e.g. Linux for cost, security, open-source web/ shopping-cart software), or reasoned argument that the choice depends on the chosen software and available skills", 3)],
     """MEMORANDUM - Choice of server operating system
Options:
1. Linux (e.g. Ubuntu Server, Debian, Red Hat Enterprise Linux, Rocky Linux). Advantages: free or low cost (paid support optional); very stable and secure, runs for long periods without restarts; the most common platform for web servers, with Apache/Nginx, MySQL/PostgreSQL, PHP/Python and most open-source shopping-cart software (e.g. WooCommerce, Magento, PrestaShop); light on hardware, so more of the server serves customers; large community and documentation; supported by every cloud provider. Disadvantages: administration is mostly by command line, so it needs a skilled administrator; enterprise support costs money; some Windows-only software will not run.
2. Microsoft Windows Server. Advantages: familiar graphical interface, easier for staff who know Windows; strong integration with IIS, ASP.NET and SQL Server; vendor support and regular updates. Disadvantages: licence costs (server and client access licences, SQL Server licences); larger resource use; frequent security patches and restarts; many open-source e-commerce packages are designed for Linux first.
3. UNIX variants (FreeBSD, Oracle Solaris). Very stable and secure, but fewer local administrators and fewer ready packages; macOS Server is discontinued and not suited to a production web server.
Recommendation: Linux (e.g. Ubuntu Server LTS or Rocky Linux) - no licence cost, which suits Sonam's wish to spend only what is necessary; proven security and stability for public web servers; and it runs the best low-cost web server, database and shopping-cart software. Windows Server would be the better choice only if the site were built on ASP.NET and SQL Server or if the only available administrator knew only Windows - so the operating system should follow the chosen web application and the skills available."""),
    ("Consider the advantages and disadvantages of each major web server software package for accomplishing the goals that Sonam has for this site. In a one-page memorandum to Sonam, make a specific recommendation regarding which web server software package he should use. Provide an explanation that supports your recommendation.", 10,
     [("Apache HTTP Server: free, open source, very widely used, modules (PHP, SSL, rewrite), .htaccess, rich documentation; process/ thread model uses more memory under heavy concurrency", 2.5),
      ("Nginx: free, event-driven, very fast for static content/ images and many concurrent connections, reverse proxy/ load balancer, low memory; configuration less flexible per directory", 2.5),
      ("Microsoft IIS: integrated with Windows Server/ ASP.NET, GUI management; Windows only, licence cost of the OS; others (LiteSpeed, Tomcat for Java)", 2),
      ("Clear recommendation with reasons tied to Sonam's goals (cost, 1,000 concurrent visitors, image-heavy pages, HTTPS, shopping cart), e.g. Nginx (possibly in front of Apache/ PHP) on Linux", 3)],
     """MEMORANDUM - Choice of web server software
1. Apache HTTP Server - free and open source, the longest-established web server; runs on Linux, Windows and UNIX; huge range of modules (PHP, SSL/TLS, URL rewriting, authentication), per-directory .htaccess configuration, very well documented and supported by all shopping-cart software. Disadvantage: its process/thread-per-connection model uses more memory and slows down when there are very many simultaneous connections.
2. Nginx - free and open source, event-driven (asynchronous) architecture that handles thousands of concurrent connections with little memory; very fast at serving static files such as images; also works as a reverse proxy, cache and load balancer, so a second server can be added easily. Disadvantages: no .htaccess, PHP is run through a separate PHP-FPM process, configuration is a little less flexible for beginners.
3. Microsoft IIS - comes with Windows Server, graphical management, tightly integrated with ASP.NET and SQL Server. Disadvantages: Windows only, so it brings Windows licence costs; less common for open-source e-commerce software.
4. Others - LiteSpeed (fast, Apache-compatible, commercial), Apache Tomcat (for Java applications).
Recommendation: Nginx on Linux. Sonam's pages are image-heavy (2 MB a page, 50 pages a visit) and he expects up to 1,000 visitors at once; Nginx serves static images and many concurrent connections efficiently with modest hardware, handles HTTPS well, can cache pages and can later balance load across more servers when the business grows - all at no licence cost. The shopping-cart application (e.g. a PHP-based cart) runs behind it through PHP-FPM; if the chosen cart needs Apache features, Nginx can be placed in front of Apache as a reverse proxy, combining the strengths of both."""),
    ("Recommend protection and security software packages to secure the site from virus, malware, spam, etc.", 10,
     [("Network protection: firewall (host firewall such as iptables/ ufw/ firewalld, or hardware/ next-generation firewall), intrusion detection/ prevention (e.g. Snort/ Suricata, Fail2ban)", 2),
      ("Web application protection: web application firewall (e.g. ModSecurity with OWASP rules, cloud WAF/ DDoS protection such as Cloudflare), HTTPS with TLS certificate (e.g. Let's Encrypt), secure coding/ patching of the cart, PCI DSS for card payments via a payment gateway", 3),
      ("Malware and spam: server antivirus/ anti-malware (e.g. ClamAV, commercial endpoint protection), file integrity monitoring; e-mail spam filtering (SpamAssassin/ hosted filter), CAPTCHA on forms", 3),
      ("Operations: regular updates/ patch management, strong passwords and two-factor authentication, least privilege, backups (off-site), logging and monitoring, vulnerability scanning", 2)],
     """Recommended layered security for the site:
1. Network level: a firewall that opens only the ports needed (80/443, and SSH limited to the administrator's addresses) - host firewall (ufw/iptables or firewalld on Linux) and, if hosted on own premises, a hardware next-generation firewall (e.g. Fortinet, Sophos, pfSense); intrusion detection/prevention (Snort or Suricata) and Fail2ban to block repeated login attempts; DDoS protection from the hosting provider or a CDN such as Cloudflare.
2. Web application level: HTTPS everywhere with a TLS certificate (Let's Encrypt free or a commercial certificate) to protect logins and payments; a web application firewall - ModSecurity with the OWASP Core Rule Set, or a cloud WAF - against SQL injection, cross-site scripting and similar attacks; keep the shopping-cart software, plug-ins and libraries up to date; secure coding and input validation; card payments through a PCI DSS-compliant payment gateway so card data are never stored on Sonam's server.
3. Virus and malware: server anti-malware scanning of uploaded files and the web root (ClamAV, Linux Malware Detect, or commercial endpoint security such as Sophos, ESET, Bitdefender, Kaspersky); file integrity monitoring (AIDE/Tripwire) to detect changed files; antivirus on staff PCs.
4. Spam: spam filtering on the company mail (SpamAssassin/ Rspamd or a hosted e-mail service with built-in filtering); CAPTCHA (e.g. reCAPTCHA) and rate limiting on contact, registration and review forms to stop spam bots.
5. Operations: automatic security updates for the OS and software; strong passwords, SSH keys and two-factor authentication for administrators; least-privilege user accounts and database accounts; daily encrypted backups kept off-site and tested restores; logging and monitoring with alerts; periodic vulnerability scans (e.g. OpenVAS) and a security review before launch."""),
    ("Recommend Cloud as an alternative solution to the above by listing the benefits and solutions provided by Cloud computing. Name some Cloud vendors and the services they provide.", 10,
     [("Cloud defined: on-demand, pay-as-you-go computing over the internet; service models IaaS, PaaS, SaaS", 2),
      ("Benefits for Sonam: no up-front server purchase (capex to opex), scale up/ down with the 20% monthly growth and peaks (auto-scaling, load balancing), high availability/ redundancy, CDN for images, managed backups and security, global reach, faster launch", 4),
      ("Solutions: virtual servers (e.g. EC2), managed databases, object storage + CDN for images, hosted e-commerce (SaaS shop platforms), payment and e-mail services", 2),
      ("Vendors with services named correctly, e.g. Amazon Web Services (EC2, S3, RDS, CloudFront), Microsoft Azure (Virtual Machines, App Service, Azure SQL), Google Cloud (Compute Engine, Cloud Storage, Cloud SQL), Shopify/ similar SaaS; drawbacks noted (internet dependence, recurring cost, data location)", 2)],
     """Cloud computing provides computing resources - servers, storage, databases, networking and software - over the internet on demand, paid for by use. Service models: IaaS (virtual servers and storage), PaaS (a managed platform to run the application) and SaaS (ready software, such as a hosted online shop).
Benefits for Traditional Designs:
1. No large up-front purchase: the server cost becomes a monthly operating cost, suitable for a new business that wants to spend only what is necessary.
2. Elastic scaling: traffic grows about 20% a month (from 6,000 to about 400,000 visits a month); cloud capacity can start small and grow, with auto-scaling and load balancers for peaks of 1,000 visitors - no need to buy for the peak at the start.
3. Performance: a content delivery network caches the 2 MB image-heavy pages close to visitors around the world (important for expat and foreign customers) and removes the bandwidth problem of hosting in Bhutan.
4. Reliability: data centres with redundant power and networks, managed backups and snapshots, high availability across zones.
5. Security and maintenance: the provider handles physical security, hardware and many patches; managed firewalls, DDoS protection and certificates are available.
6. Speed to market: ready e-commerce platforms include shopping cart, shipping options and payment integration.
Solutions: virtual machines to run the web server and cart; managed relational databases; object storage plus CDN for the product images; or a SaaS e-commerce platform that provides the entire shop.
Vendors and services: Amazon Web Services - EC2 (virtual servers), S3 (storage), RDS (managed databases), CloudFront (CDN), Elastic Load Balancing; Microsoft Azure - Virtual Machines, App Service, Azure SQL Database, Blob Storage, Azure CDN/Front Door; Google Cloud - Compute Engine, Cloud Storage, Cloud SQL, Cloud CDN; also DigitalOcean and Linode (simple low-cost virtual servers) and SaaS shops such as Shopify or BigCommerce. Points to consider: dependence on a good internet connection, recurring costs that must be monitored, where the data are stored, and local payment-gateway support."""),
])
PATTERN = STANDARD
