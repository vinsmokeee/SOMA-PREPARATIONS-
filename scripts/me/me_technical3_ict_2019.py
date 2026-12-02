"""ME Technical Paper III (Subject Specialisation Paper), ICT, BCSE 2019 - real paper (exam held 13 October 2019; PDF
sent by the founder).
Same layout as the 2025 ICT paper (the latest): Part II short answers totalling 20 marks, kept together as one group
(as for 2020-2022). The 2019 paper has 4 short answers x 5 marks = 20: kept as printed. Section B: Case I printed
16/12/8/14 and Case II 10/5/5/5/5/10/5/5 (= 50 each), kept as printed; sub-parts a)-d) written as (i)-(iv).
Fixes to the PDF: MCQ 4 straight quotes in the INSERT statement; MCQ 10 'instructor_ID = teaches_ID' -> 'instructor.ID =
teaches.ID' (the textbook query; as printed the two column names differ and no option would be equivalent); MCQ 14
options labelled (NOT, OR, AND); MCQ 15 and 25 code laid out on separate lines (MCQ 15 missing closing brace added);
MCQ 27 stem completed from the PDF ('... is one way of relating __________ relations.'); Case I question 4 table kept as
text.
Replaced by new MCQs (marked new): 7 (NVL(100/quantity, NONE): as printed NONE is an invalid identifier, and the usual
keys disagree between b and c - no single defensible answer) -> N1 (COALESCE); 22 (hexadecimal of 6578: printed with no
base, 6578 decimal = 19B2, which is not an option - no right option) -> N2 (431 decimal = 1AF); 23 (changing from
privileged to non-privileged mode: GATE 2001 question whose key is disputed between c and d) -> N3 (privileged
instruction: set the timer).
Repeat (recorded as a 2019 appearance, not loaded, not padded): MCQ 5 (protocol to find the hardware address of a host
= ARP) = live ICT 2020 MCQ ('The network protocol which is used to get MAC address of a node by providing IP address
is', answer ARP). So Part I has 29 MCQs.
Checked, kept (similar topic only): Case I question 1 (use case diagram, include/extend - a different case from the
live 2020 library case), Case I question 4 (normalise to 3NF - a different table from the live 2024 question).
Drawing answers: Case I questions 1 (use case diagram), 2 (ERD), 3 (prototype screen); Case II question 1 (network
diagram). No figures (the Case I question 4 table is text).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, ICT): BCSE 2019, batch 1"
GROUP_TAG = "ict2019"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "ict"
ADDS_TO_PAPER = True  # 2025 is the latest ICT paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2019 Main Examination, Technical Paper III, ICT", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "ICT"
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]

MCQ = r"""[
{
"n": 1,
"stem": "The Network Interface Card (NIC) in computer is usually used for",
"opts": [
"Connectivity",
"Scanning",
"Printing",
"Copying"
]
},
{
"n": 2,
"stem": "While entering the data using keyboard, the communication between a computer and a keyboard involves ______________ transmission.",
"opts": [
"automatic",
"half-duplex",
"full-duplex",
"simplex"
]
},
{
"n": 3,
"stem": "Which of the following network was first implemented using TCP/IP protocol?",
"opts": [
"CNNET",
"ARPANET",
"NSFNET",
"ASAPNET"
]
},
{
"n": 4,
"stem": "INSERT INTO instructor VALUES (10211, ’Smith’, ’Biology’, 66000); What type of statement is this?",
"opts": [
"Query",
"Relational",
"Data Manipulation Language (DML)",
"Data Definition Language (DDL)"
]
},
{
"n": 5,
"stem": "Which protocol is used to find the hardware address of a host machine?",
"opts": [
"RARP",
"IP",
"ARP",
"ICMP"
]
},
{
"n": 6,
"stem": "Following are the type of computer viruses EXCEPT",
"opts": [
"Boot sector",
"Polymorphic",
"Multipartite",
"Trojans"
]
},
{
"n": 7,
"stem": "You attempt to query the database with this command: SELECT nvl (100 / quantity, NONE) FROM inventory; Why does this statement cause an error when QUANTITY values are null?",
"opts": [
"The expression attempts to divide by a null value.",
"The data types in the conversion function are incompatible.",
"The character string none should be enclosed in single quotes (‘ ‘).",
"A null value used in an expression cannot be converted to an actual value."
]
},
{
"n": 8,
"stem": "The expanded form for BIOS is ________________.",
"opts": [
"Basic Input Output Server",
"Basic Input Output System",
"Basic Internet Output System",
"Battery-based Input Output System"
]
},
{
"n": 9,
"stem": "Which one of the following makes 1 zettabyte?",
"opts": [
"1024 PB",
"1024 ZB",
"1024 TB",
"1024 EB"
]
},
{
"n": 10,
"stem": "This Query can be replaced by which one of the following? SELECT name, course_id FROM instructor, teaches WHERE instructor_ID= teaches_ID;",
"opts": [
"Select name, course_id from teaches, instructor where instructor_id=course_id;",
"Select name, course_id from instructor natural join teaches;",
"Select name, course_id from instructor;",
"Select course_id from instructor join teaches;"
]
},
{
"n": 11,
"stem": "When do we require decoder?",
"opts": [
"Vertical Microinstruction",
"Horizontal Microinstruction",
"Multilevel Microinstruction",
"All types of Microinstruction"
]
},
{
"n": 12,
"stem": "What does the RAID stands for ______________________.",
"opts": [
"Redundant Array of Individual Disks",
"Reusable Array of Individual Disks",
"Reusable Array of Independent Disks",
"Redundant Array of Independent Disks"
]
},
{
"n": 13,
"stem": "The decimal equivalent of the given binary number 10101 is ________.",
"opts": [
"13",
"21",
"31",
"12"
]
},
{
"n": 14,
"stem": "From the given expression Y + X’.Y, which operator will be evaluated first?",
"opts": [
"‘",
"+",
".",
","
]
},
{
"n": 15,
"stem": "What does the following piece of code do? for (int i = 0; i < arr.length-1; i++) { for (int j = i+1; j < arr.length; j++) { if( (arr[i].equals(arr[j])) && (i != j) ) { System.out.println(arr[i]); } } }",
"opts": [
"Print the element with maximum frequency.",
"Print the unique elements in the array.",
"Print the duplicate elements in the array.",
"None of the above."
]
},
{
"n": 16,
"stem": "Which of the following gate is used to reverse the output and is also known as inverter?",
"opts": [
"NOR",
"NAND",
"EXOR",
"NOT"
]
},
{
"n": 17,
"stem": "__________ was the first neural network computer ever built.",
"opts": [
"RFD",
"SNARC",
"AM",
"AN"
]
},
{
"n": 18,
"stem": "In terms of speed and storage capacity, _________ computers are lower to mainframe computers.",
"opts": [
"Super",
"Mainframes",
"Mini",
"Hybrid"
]
},
{
"n": 19,
"stem": "What is the alternative name for base?",
"opts": [
"Radix",
"Root",
"Median",
"Entity"
]
},
{
"n": 20,
"stem": "The IEEE standard used for Wireless LAN is",
"opts": [
"IEEE 802.10",
"IEEE 802.11",
"IEEE 802.12",
"IEEE 802.13"
]
},
{
"n": 21,
"stem": "There are _______ versions of IP’s address.",
"opts": [
"6",
"4",
"2",
"0"
]
},
{
"n": 22,
"stem": "The hexadecimal representation of 6578 is",
"opts": [
"1AF",
"D78",
"D71",
"32F"
]
},
{
"n": 23,
"stem": "A CPU has two modes-privileged and non-privileged. In order to change the mode from privileged to non-privileged,",
"opts": [
"a hardware interrupt is needed.",
"a software interrupt is needed.",
"a privileged instruction (which does not generate an interrupt) is needed.",
"a non-privileged instruction (which does not generate an interrupt) is needed."
]
},
{
"n": 24,
"stem": "Everything below the system call interface and above the physical hardware is known as ______.",
"opts": [
"Bus",
"Shell",
"Stub",
"Kernel"
]
},
{
"n": 25,
"stem": "What should be the output: void main() { int a = 10/3; printf(\"%d\",a); }",
"opts": [
"3.33",
"3.0",
"3",
"0"
]
},
{
"n": 26,
"stem": "What is true about 'private' members of a class?",
"opts": [
"Private members can be accessed within a same package.",
"Private members can be accessed within class only.",
"Private members can be accessed within sub classes of same package.",
"All of the above."
]
},
{
"n": 27,
"stem": "Department (dept name, building, budget) and Employee (employee_id, name, dept name, salary) Here the dept_name attribute appears in both the relations. Here using common attributes in relation schema is one way of relating __________________ relations.",
"opts": [
"attributes of common",
"tuple of common",
"tuple of distinct",
"attributes of distinct"
]
},
{
"n": 28,
"stem": "“Black” in the “Black-box” testing refers to / means",
"opts": [
"Design is hidden",
"Characters of the movie “Black”",
"I – O is hidden",
"Users are hidden"
]
},
{
"n": 29,
"stem": "Top-down design in Software Engineering does not require",
"opts": [
"Step-wise refinement",
"Loop invariants",
"Modularity",
"Flow charting"
]
},
{
"n": 30,
"stem": "Which of the following is a mechanism that allows several objects in a class hierarchy to have different methods with the same name?",
"opts": [
"Aggregation",
"Polymorphism",
"Inheritance",
"All of the above."
]
}
]"""
FIX = {4: {"stem": "INSERT INTO instructor VALUES (10211, 'Smith', 'Biology', 66000);\nWhat type of statement is this?"},
       10: {"stem": "This query can be replaced by which one of the following?\nSELECT name, course_id\nFROM instructor, teaches\nWHERE instructor.ID = teaches.ID;"},
       14: {"opts": ["’ (NOT)", "+ (OR)", ". (AND)", ","]},
       15: {"stem": "What does the following piece of code do?\nfor (int i = 0; i < arr.length-1; i++)\n{\n    for (int j = i+1; j < arr.length; j++)\n    {\n        if( (arr[i].equals(arr[j])) && (i != j) )\n        {\n            System.out.println(arr[i]);\n        }\n    }\n}"},
       25: {"stem": "What should be the output:\nvoid main()\n{\n    int a = 10/3;\n    printf(\"%d\",a);\n}"},
       27: {"stem": "Department (dept_name, building, budget) and Employee (employee_id, name, dept_name, salary)\nHere the dept_name attribute appears in both the relations. Here using common attributes in relation schema is one way of relating __________________ relations."}}
KEY = {
    1: ("a", "A Network Interface Card connects the computer to a network (connectivity)."),
    2: ("d", "Data flows one way only, from the keyboard to the computer: simplex transmission."),
    3: ("b", "ARPANET switched to TCP/IP on 1 January 1983, the first network to run it."),
    4: ("c", "INSERT, UPDATE and DELETE change data: they are Data Manipulation Language statements (CREATE/ ALTER/ DROP are DDL)."),
    6: ("d", "Boot sector, polymorphic and multipartite are kinds of virus; a Trojan horse is a separate kind of malware that does not replicate itself."),
    8: ("b", "BIOS = Basic Input Output System, the firmware that starts the computer."),
    9: ("d", "1 zettabyte = 1024 exabytes (binary units)."),
    10: ("b", "instructor and teaches share only the attribute ID, so a natural join matches on instructor.ID = teaches.ID and gives the same result."),
    11: ("a", "Vertical microinstructions are highly encoded (short fields), so a decoder is needed to produce the control signals; horizontal microinstructions use one bit per signal."),
    12: ("d", "RAID = Redundant Array of Independent (originally Inexpensive) Disks."),
    13: ("b", "10101 = 16 + 4 + 1 = 21."),
    14: ("a", "Boolean precedence: NOT (complement, ') first, then AND (.), then OR (+)."),
    15: ("c", "Each element is compared with every later element; when two are equal the element is printed, so duplicates are printed."),
    16: ("d", "The NOT gate inverts its input and is called an inverter."),
    17: ("b", "SNARC (Stochastic Neural Analog Reinforcement Calculator), built by Marvin Minsky in 1951, was the first neural network machine."),
    18: ("c", "Minicomputers are smaller, slower and have less storage than mainframes."),
    19: ("a", "The base of a number system is also called its radix."),
    20: ("b", "IEEE 802.11 is the wireless LAN (Wi-Fi) standard."),
    21: ("c", "Two versions of IP addresses are in use: IPv4 (32-bit) and IPv6 (128-bit)."),
    24: ("d", "The kernel is everything below the system-call interface and above the physical hardware."),
    25: ("c", "10/3 between two integers is integer division = 3, printed with %d as 3."),
    26: ("b", "private members are accessible only inside the class that declares them."),
    27: ("c", "Using common attributes in relation schemas is one way of relating tuples of distinct relations."),
    28: ("a", "In black-box testing the internal design/ code is hidden; only inputs and outputs are tested."),
    29: ("b", "Top-down design uses stepwise refinement, modularity and flowcharts; loop invariants belong to program correctness proofs, not top-down design."),
    30: ("b", "Polymorphism lets objects in a class hierarchy have different methods with the same name (overriding)."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "In SQL, which expression returns 0 instead of NULL for employees whose commission is NULL?", ["COALESCE(commission, 0)", "NULLIF(commission, 0)", "commission IS NULL", "COUNT(commission)"], "a",
            "COALESCE returns the first non-NULL argument, so a NULL commission gives 0. NULLIF(x, 0) does the opposite (returns NULL when x = 0)."),
    new_mcq(2, T, "The hexadecimal representation of the decimal number 431 is", ["1AF", "1BF", "1A7", "26F"], "a",
            "431 = 1 x 256 + 175, and 175 = 10 x 16 + 15 = AF, so 431 = 1AF in hexadecimal."),
    new_mcq(3, T, "Which of the following instructions should be allowed only in kernel (privileged) mode?", ["Set the value of the timer", "Read the value of the time-of-day clock", "Issue a trap (system call) instruction", "Add the contents of two registers"], "a",
            "Setting the timer would let a user program keep the CPU for ever, so it is privileged; reading the clock, adding registers and issuing a trap are allowed in user mode."),
]
CUST = """CustomerID | CustomerName
1 | Sonam
2 | Sangay
3 | Pema
4 | Dema
5 | Namgay
6 | Karma
7 | Tshering"""
SA = [
    ("What are zero-day threats and what are the methods used for stopping them? (5 marks)", 5,
     [("Zero-day threat: an attack that exploits a software/ hardware vulnerability unknown to the vendor (or with no patch yet) - the vendor has had 'zero days' to fix it; no signature exists, so signature-based antivirus misses it (2)", 2),
      ("Methods, any three explained: patch and update quickly when fixes appear (virtual patching/ IPS); behaviour- and anomaly-based detection (EDR, next-generation antivirus, heuristics, sandboxing); network segmentation, firewalls and least privilege; application whitelisting; email/ web filtering; threat intelligence and vulnerability management; backups and incident response; user awareness (3)", 3)],
     "A zero-day threat (zero-day exploit/ attack) is an attack that uses a security flaw in software, firmware or hardware that is not yet known to the vendor, or for which no patch has been released - the developers have had 'zero days' to fix it. Because the flaw is new, there is no antivirus signature or patch, so such attacks often succeed and are highly valued by attackers (e.g. Stuxnet used several zero-day flaws). Methods to stop or limit them: (1) Keep all systems patched and updated, and apply vendor fixes or temporary workarounds (virtual patching through an IPS/ web application firewall) as soon as they appear. (2) Use behaviour- and anomaly-based protection instead of signatures alone: endpoint detection and response (EDR), next-generation antivirus with heuristics, sandboxing of suspicious files, intrusion prevention systems. (3) Reduce the attack surface: least privilege, application whitelisting, disabling unused services, network segmentation and firewalls so one compromised machine cannot spread the attack. (4) Email and web filtering, since most zero-days arrive through phishing or malicious websites. (5) Threat intelligence, vulnerability scanning and monitoring of logs (SIEM) to detect unusual activity early. (6) Regular backups and an incident response plan to recover quickly, and user awareness training."),
    ("""Data mining is the process of looking at large banks of information to generate new information. With regard to this answer the following questions.
a) What are the techniques used in data mining? (2 marks)
b) Provide three each benefits and drawbacks of data mining. (3 marks)""", 5,
     [("a) Any four techniques, 0.5 each: classification, clustering, association rule mining (market-basket), regression/ prediction, outlier/ anomaly detection, sequential patterns, decision trees, neural networks, summarisation (2)", 2),
      ("b) Three benefits (e.g. better decisions, customer insight and targeted marketing, fraud detection, prediction/ forecasting, cost saving) and three drawbacks (e.g. privacy and security risks, misuse of data, cost and skills needed, inaccurate results from poor data, wrong conclusions) - 0.5 each (3)", 3)],
     """a) Main data mining techniques: classification (putting records into known classes, e.g. a loan applicant as low or high risk, using decision trees or neural networks); clustering (grouping similar records without predefined classes, e.g. customer segments); association rule mining (finding items that occur together, e.g. market-basket analysis: bread and butter); regression and prediction (predicting a numeric value such as sales); outlier/ anomaly detection (finding unusual records, e.g. fraud); sequential pattern mining (patterns over time) and summarisation.
b) Benefits: (1) better and faster decision-making based on evidence; (2) understanding customers - targeted marketing and better services; (3) detecting fraud and anomalies (banking, insurance, tax); also forecasting and cost savings. Drawbacks: (1) privacy concerns - personal data can be collected and analysed without people's knowledge; (2) security and misuse - mined data can be stolen, sold or used to discriminate; (3) results are only as good as the data - poor or biased data and wrong interpretation give misleading conclusions; also high cost of tools and skilled staff."""),
    (f"""You have table name Customer with CustomerID and CustomerName as follows:
{CUST}

a) Write SQL queries to display the records with even CustomerID numbers. (1.5 marks)
b) Write SQL queries to display the records with odd CustomerID numbers. (1.5 marks)
c) Why do you prefer Iterative and Incremental Development Model over Water Fall Model in the Software Development Life Cycle. Give two reasons. (2 marks)""", 5,
     [("a) SELECT * FROM Customer WHERE CustomerID % 2 = 0 (or MOD(CustomerID, 2) = 0) - returns 2, 4, 6 (1.5)", 1.5),
      ("b) SELECT * FROM Customer WHERE CustomerID % 2 = 1 (or MOD(CustomerID, 2) <> 0) - returns 1, 3, 5, 7 (1.5)", 1.5),
      ("c) Two reasons, 1 each: working software delivered early and in increments; changing requirements handled in later iterations; early user feedback; risks and defects found early; easier testing of small parts; less risk than waterfall's single delivery at the end (2)", 2)],
     """a) SELECT CustomerID, CustomerName
FROM Customer
WHERE MOD(CustomerID, 2) = 0;
(In SQL Server/ MySQL: WHERE CustomerID % 2 = 0.) Result: 2 Sangay, 4 Dema, 6 Karma.
b) SELECT CustomerID, CustomerName
FROM Customer
WHERE MOD(CustomerID, 2) = 1;
(Or WHERE CustomerID % 2 <> 0.) Result: 1 Sonam, 3 Pema, 5 Namgay, 7 Tshering.
c) (1) Changing requirements: in the waterfall model requirements are frozen at the start and later changes are costly; in the iterative and incremental model each iteration can take in new or changed requirements, which is realistic because users often know what they want only after seeing the system. (2) Early delivery and feedback, lower risk: a working part of the system is delivered after each increment, so users give feedback early, problems and risks are found and fixed early, and testing is easier on small increments - whereas in waterfall the users see the product only at the end, when defects are expensive to fix."""),
    ("""Write a program in this code provided to Print all the Prime Numbers: (5 marks)
Void Main ()
{
  Int n = 30;

  printf("Prime Numbers are: \\n");
  PrintPrimeNumber();
}

void PrintPrimeNumber(int n)
{
  ..........
  ..........
  ..........
}""", 5,
     [("Corrects the given code: int main/ void main, int (lower case), #include <stdio.h>, prototype or function placed before main, n passed as the argument: PrintPrimeNumber(n) (1)", 1),
      ("Outer loop for each number i from 2 to n (1)", 1),
      ("Inner loop/ test for a divisor j from 2 to sqrt(i) (or i/2, or i - 1) with a flag; a number with no divisor is prime (2)", 2),
      ("Prints each prime; correct output for n = 30: 2 3 5 7 11 13 17 19 23 29 (1)", 1)],
     """#include <stdio.h>

void PrintPrimeNumber(int n);   /* prototype, because the function is defined after main */

int main(void)
{
    int n = 30;
    printf("Prime Numbers are: \\n");
    PrintPrimeNumber(n);          /* n must be passed to the function */
    return 0;
}

void PrintPrimeNumber(int n)
{
    int i, j, isPrime;
    for (i = 2; i <= n; i++)      /* 0 and 1 are not prime */
    {
        isPrime = 1;
        for (j = 2; j * j <= i; j++)   /* test divisors up to the square root */
        {
            if (i % j == 0)
            {
                isPrime = 0;
                break;
            }
        }
        if (isPrime)
            printf("%d ", i);
    }
    printf("\\n");
}
Output: Prime Numbers are: 2 3 5 7 11 13 17 19 23 29
Notes: the code in the paper has errors that must be fixed - C is case-sensitive (Void/ Int must be void/ int; main should return int), stdio.h must be included, the function must be declared before it is called, and the call must pass n (PrintPrimeNumber(n))."""),
]
for i, (s, mk, kp, mod) in enumerate(SA):
    Q.append(dict(key=f"S{i + 1}", real=True, type="short_answer", marks=mk, topic=T, group="me-technical-3-ict2019-part2", pos=i + 1,
                  stem=f"Part II, question {i + 1}. {s}", key_points=kp, model=mod, issues=[]))
C1 = """CASE I
The objective of this case study is to design and develop a simple Online Bus Ticketing System.
Description:
ABC Company desires to automate the ticketing system as part of the business transformation. The following information and processes are provided as an initial requirement gathering:
- Any user can login and check for schedule of buses using a username and password. User registration shall include name, address, contact number, email, gender.
- The Route details has schedule of every buses with information on departure date, departure time, bus number, capacity, status, fare, route name, source, destination and distance. Status attribute is to check the availability of the seat.
- User can book/reserve from the available seats for one or many passengers. The passenger information shall include name, address, date of birth, gender.
- Booking/reservation will generate a ticket that has information like ticket number, mode of payment which can be either by cash or online payment.
Based on the above requirement specifications, answer all the following questions:"""
RES = """RESERVATION:
BusNo | BusName | Type | Status | BookingDate | TicketNo | Amount | SeatNo | Payment Mode
BP-1-1234 | Meto | AC | Booked | 1/5/2019 | 1231 | 200 | 21 | Cash
BP-1-1234 | Meto | AC | Booked | 1/5/2019 | 1232 | 200 | 22 | Online
BP-1-4321 | Bumpa | Non-AC | Booked | 1/5/2019 | 1233 | 150 | 23 | Cash
BP-1-3412 | Khorlo | AC | Booked | 1/5/2019 | 1234 | 250 | 24 | Online"""
C2 = """CASE II
Network Design
You as an ICT Officer working at Pemagatshel Dzongkhag is tasked to design the network for the upcoming new Dzong that is being built at Denchi town. In total there are over 100 users that will be working inside the Dzong premises. As per the architectural design and organizational structure of the Dzongkhag Administration, it is divided into various sections such as Administrative, Engineering, Accounts, Education and Health. These small units are spread across within the Dzong block. All the telecommunication links will be terminated at special room called meet me room. For the efficiency of day to day management and paperless initiative, the Dzongkhag uses local application such as Dispatching System, Human Resource Management Systems, Education Management System, Attendance System and Network Monitoring System. With the new Dzongkhag Administration being shifted to the new complex, other regional offices such as BAFRA, RSTA, RBP, Election Commission, Forest Range offices will be moving along with the Dzongkhag. The Dzongkhag has decided to build Wide Area Network (DzWAN) interconnecting all these regional offices with Dzongkhag enabling high speed connectivity. Convergence of this infrastructure will not only enhance the network security but will also eases the management. It is your responsibility to monitor and administer the network and services centrally from the Dzongkhag but at the same time users within Dzong and connected through DzWAN must have full confidence in the Dzongkhag WAN."""
Q += case("ict2019", 1, T, C1, items=[
    ("""1. Answer the following questions:
(i) What is use-case Diagram? (2 marks)
(ii) Explain Include and Extend relationships in use-case diagram. Show examples. (4 marks)
(iii) Draw a use-case diagrams with at least 4 use cases. Show their relationships (Association, Include, Extend and Generalization). (10 marks)""", 16,
     [("(i) UML behavioural diagram showing the system's functions (use cases, ovals) and the actors (users/ external systems) who use them, inside a system boundary - what the system does from the user's view (2)", 2),
      ("(ii) Include: a base use case always uses another (mandatory, common behaviour), dashed arrow <<include>> from base to included, e.g. Book Ticket includes Login/ Make Payment (2)", 2),
      ("(ii) Extend: optional/ conditional behaviour added to a base use case at an extension point, dashed arrow <<extend>> from extending to base, e.g. Print Ticket or Cancel Booking extends Book Ticket; Pay Online extends Make Payment (2)", 2),
      ("(iii) Actors (User/ Passenger, Admin/ Operator, Payment gateway) and system boundary 'Online Bus Ticketing System' (2)", 2),
      ("(iii) At least four use cases from the case: Register, Login, Check Schedule, Book/ Reserve Seat, Make Payment, Generate Ticket, Manage Routes/ Schedules (2)", 2),
      ("(iii) Association lines actor-use case; <<include>> correct (e.g. Book Seat includes Login, Generate Ticket) (2)", 2),
      ("(iii) <<extend>> correct (e.g. Cancel Reservation/ Add Passengers extends Book Seat) and generalisation (e.g. Cash Payment and Online Payment specialise Make Payment; Registered User specialises User) (2)", 2),
      ("(iii) Correct UML notation and neat, labelled diagram (2)", 2)],
     """(i) A use case diagram is a UML behavioural diagram that shows what a system does from the point of view of its users. It shows the actors (people or external systems, drawn as stick figures), the use cases (functions of the system, drawn as ovals) inside a rectangle marking the system boundary, and the relationships between them. It is used in requirements analysis to agree the scope of the system with users.
(ii) Include: the base use case always contains the behaviour of the included use case; it is used to take out behaviour that is common to several use cases. Drawn as a dashed arrow labelled <<include>> from the base use case to the included one. Example: 'Book Ticket' <<include>> 'Login' and 'Book Ticket' <<include>> 'Make Payment' - booking cannot happen without them. Extend: the extending use case adds optional or conditional behaviour to a base use case at an extension point; the base use case is complete without it. Drawn as a dashed arrow labelled <<extend>> from the extending use case to the base. Example: 'Cancel Booking' or 'Print Ticket' <<extend>> 'Book Ticket'; 'Apply Discount' <<extend>> 'Make Payment'.
(iii) Diagram (drawn): system boundary 'Online Bus Ticketing System'. Actors: User/ Passenger (left), Administrator/ Bus Operator (right), Payment Gateway (external system, right). Use cases: Register, Login, Check Bus Schedule, Book/ Reserve Seat, Make Payment, Generate Ticket, Cancel Reservation, Manage Routes and Schedules. Association lines: User - Register, Login, Check Bus Schedule, Book/ Reserve Seat; Admin - Login, Manage Routes and Schedules; Payment Gateway - Make Payment. Include: Book/ Reserve Seat --<<include>>--> Login; Book/ Reserve Seat --<<include>>--> Make Payment; Book/ Reserve Seat --<<include>>--> Generate Ticket. Extend: Cancel Reservation --<<extend>>--> Book/ Reserve Seat (only when the user cancels); Add Passenger --<<extend>>--> Book/ Reserve Seat (booking for many passengers). Generalisation (solid line with hollow triangle towards the parent): Cash Payment and Online Payment --|> Make Payment; Registered User --|> User (or Admin --|> User for shared Login)."""),
    ("""2. Answer the following:
(i) What is ER-Diagram? (2 marks)
(ii) Draw ER-Diagram for the database design. (10 marks)""", 12,
     [("(i) Entity-Relationship diagram: a conceptual data model showing entities (rectangles), their attributes (ovals, key underlined) and relationships (diamonds) with cardinality - used to design the database (2)", 2),
      ("(ii) Entities with attributes and primary keys: USER (UserID, username, password, name, address, contact, email, gender), BUS (BusNo, capacity), ROUTE/ SCHEDULE (ScheduleID, route name, source, destination, distance, departure date and time, fare, status), PASSENGER (PassengerID, name, address, DOB, gender), RESERVATION/ BOOKING, TICKET (TicketNo, payment mode), SEAT (4)", 4),
      ("(ii) Relationships with correct cardinality: User makes Booking 1:N; Booking for Passenger 1:N; Booking generates Ticket 1:1 (or per passenger); Schedule/ Route has Bus N:1; Booking on Schedule N:1; Seat booked per Booking (4)", 4),
      ("(ii) Correct notation (Chen or crow's foot), keys and foreign keys shown, neat and consistent with the case (2)", 2)],
     """(i) An Entity-Relationship (ER) diagram is a conceptual data model that shows the data a system must store: the entities (things about which data is kept, drawn as rectangles), their attributes (ovals, with the primary key underlined) and the relationships between entities (diamonds), with cardinality (1:1, 1:N, M:N) and participation. It is drawn before the tables are created and is turned into the relational schema.
(ii) ER diagram (drawn):
USER (UserID PK, Username, Password, Name, Address, ContactNo, Email, Gender)
BUS (BusNo PK, BusName, Type, Capacity)
ROUTE (RouteID PK, RouteName, Source, Destination, Distance)
SCHEDULE (ScheduleID PK, RouteID FK, BusNo FK, DepartureDate, DepartureTime, Fare, Status)
BOOKING/ RESERVATION (BookingID PK, UserID FK, ScheduleID FK, BookingDate)
PASSENGER (PassengerID PK, BookingID FK, Name, Address, DateOfBirth, Gender, SeatNo)
TICKET (TicketNo PK, BookingID FK, Amount, PaymentMode {Cash, Online}, PaymentDate)
Relationships: USER 1 - N BOOKING ('makes'); BOOKING 1 - N PASSENGER ('includes', one or many passengers); BOOKING 1 - 1 TICKET ('generates'); ROUTE 1 - N SCHEDULE ('has'); BUS 1 - N SCHEDULE ('runs'); SCHEDULE 1 - N BOOKING ('is booked on'). Seat availability (Status) is kept per schedule, or a SEAT entity (ScheduleID, SeatNo, Status) linked to PASSENGER. In crow's foot notation the many side is drawn with a crow's foot; in Chen notation the relationships are diamonds with 1 and N on the lines."""),
    ("""3. Answer the following:
(i) What is prototype? Why do you use prototyping for the system development? (4 marks)
(ii) Design simple prototype for the Reservation component. (4 marks)""", 8,
     [("(i) Prototype: an early, simplified working model (mock-up) of the system or part of it, built quickly to show users how it will look and work (1.5)", 1.5),
      ("(i) Why, any three: clarify and validate unclear requirements; early user feedback and involvement; find errors/ misunderstandings early, reducing cost and risk; test the user interface/ usability; better estimates and user acceptance (2.5)", 2.5),
      ("(ii) Reservation screen with: route/ source-destination and date selection, list of buses with departure time, fare and available seats, seat selection (seat map), passenger details (name, address, DOB, gender; add passenger), payment mode (cash/ online), Confirm/ Book button and ticket summary (3)", 3),
      ("(ii) Sensible flow and layout (search -> select bus -> select seats -> passenger details -> payment -> ticket) (1)", 1)],
     """(i) A prototype is an early, simplified working model or mock-up of a system (or of part of it, such as its screens) built quickly and cheaply to show users how the final system will look and behave. It can be a paper sketch, a clickable wireframe or a partly working program, and is refined through feedback. Why use prototyping: (1) users often cannot state all requirements at the start - seeing a prototype helps them clarify and confirm what they need; (2) users are involved early and give feedback, so the final system fits their needs and is accepted; (3) misunderstandings, missing functions and design errors are found early, when they are cheap to fix, reducing the risk of project failure; (4) the user interface and usability can be tested before full development.
(ii) Reservation prototype (drawn as screens/ wireframe):
Screen 1 - Search Bus: From [drop-down: Thimphu], To [drop-down: Phuentsholing], Travel date [calendar], No. of passengers [1-6], [Search] button.
Screen 2 - Available buses: table with Bus No, Bus Name, Type (AC/ Non-AC), Departure time, Fare, Seats available and a [Select] button per row.
Screen 3 - Select seats: seat map of the bus (available seats green, booked seats grey, selected seats blue), selected seats shown with the total fare.
Screen 4 - Passenger details: for each seat - Name, Address, Date of birth, Gender; [Add passenger] link.
Screen 5 - Payment: Payment mode (o Cash  o Online), booking summary (route, date, bus, seats, passengers, total amount), [Confirm Booking] and [Cancel] buttons.
Screen 6 - Ticket: Ticket number, details and [Print/ Download] button; seat status updated to Booked."""),
    (f"""4. While you are going through data from above case study, you see data in the following format:
{RES}

(i) What is Normalization? (2 marks)
(ii) Mention three advantages of functional dependency. (3 marks)
(iii) Mention three Anomalies. (3 marks)
(iv) Normalize the above table to 3rd Normal Form. (6 marks)""", 14,
     [("(i) Normalisation: systematic process of organising tables (decomposing them using functional dependencies and keys) into normal forms to reduce redundancy and avoid insert/ update/ delete anomalies, keeping data consistent (2)", 2),
      ("(ii) Three advantages of identifying functional dependencies, 1 each: show which attributes determine others, so keys can be found; guide normalisation/ decomposition; remove redundancy; maintain data integrity/ consistency; help a good, lossless design (3)", 3),
      ("(iii) Insertion, update (modification) and deletion anomalies, each explained with an example from the table (e.g. bus details repeated for every ticket) (3)", 3),
      ("(iv) Key and dependencies identified: TicketNo -> all attributes; BusNo -> BusName, Type (transitive dependency through BusNo); table already in 1NF (atomic values) and 2NF (single-attribute key) (2)", 2),
      ("(iv) 3NF result: BUS (BusNo PK, BusName, Type) and RESERVATION/ TICKET (TicketNo PK, BusNo FK, SeatNo, BookingDate, Status, Amount, PaymentMode); optionally PAYMENT_MODE lookup; with the data rows shown (4)", 4)],
     """(i) Normalisation is the process of organising the columns and tables of a relational database to reduce data redundancy and avoid insertion, update and deletion anomalies. Tables are decomposed step by step into normal forms (1NF, 2NF, 3NF, BCNF) using the functional dependencies between attributes, so that each fact is stored once and the data stays consistent.
(ii) Advantages of functional dependencies: (1) they show which attributes determine others, so candidate and primary keys can be identified; (2) they are the basis of normalisation - they show where to split a table into smaller ones without losing information (lossless decomposition); (3) they help remove redundant data and keep the database consistent and its integrity maintained.
(iii) Anomalies: (1) Insertion anomaly - a new bus (e.g. BP-1-5555 'Druk') cannot be recorded until a ticket is sold on it, because TicketNo is the key. (2) Update anomaly - BusName and Type of BP-1-1234 are repeated in every ticket row; changing the bus type from AC to Non-AC must be done in many rows, or the data becomes inconsistent. (3) Deletion anomaly - deleting ticket 1233 (the only ticket on BP-1-4321) also deletes the only record of the bus Bumpa.
(iv) Functional dependencies: TicketNo -> BusNo, Status, BookingDate, Amount, SeatNo, PaymentMode; BusNo -> BusName, Type. 1NF: all values are atomic and there are no repeating groups - satisfied. 2NF: the key TicketNo is a single attribute, so there are no partial dependencies - satisfied. 3NF: BusName and Type depend on BusNo, which is not a key, so TicketNo -> BusNo -> BusName, Type is a transitive dependency. Remove it:
BUS (BusNo PK, BusName, Type)
BP-1-1234 | Meto | AC
BP-1-4321 | Bumpa | Non-AC
BP-1-3412 | Khorlo | AC
RESERVATION (TicketNo PK, BusNo FK -> BUS, SeatNo, BookingDate, Status, Amount, PaymentMode)
1231 | BP-1-1234 | 21 | 1/5/2019 | Booked | 200 | Cash
1232 | BP-1-1234 | 22 | 1/5/2019 | Booked | 200 | Online
1233 | BP-1-4321 | 23 | 1/5/2019 | Booked | 150 | Cash
1234 | BP-1-3412 | 24 | 1/5/2019 | Booked | 250 | Online
Both tables are now in 3NF: every non-key attribute depends on the key, the whole key and nothing but the key. (If the fare depends on the bus type or route, Amount can also be moved to a FARE table; PaymentMode can be a lookup table.)"""),
])
Q += case("ict2019", 2, T, C2, items=[
    ("1. As per the given case study, design the network diagram for Pemagatshel Dzongkhag WAN. Your diagram should be properly labelled with IP address from the IP block of 172.16.0.0/18, nodes, physical media and segments.", 10,
     [("Core at the Dzong: meet-me room with ISP/ Internet link, border router/ firewall, core (layer 3) switch; server farm (Dispatching, HRMS, EMS, Attendance, Network Monitoring) in its own segment (2)", 2),
      ("Dzong LAN segmented by section with VLANs/ subnets: Administrative, Engineering, Accounts, Education, Health (+ management, Wi-Fi) through access switches (2)", 2),
      ("DzWAN links from the Dzong to BAFRA, RSTA, RBP, Election Commission and Forest Range offices (router/ layer 3 switch at each), point-to-point links (2)", 2),
      ("Correct IP plan from 172.16.0.0/18 (172.16.0.0-172.16.63.255): non-overlapping subnets sized for users, e.g. /24 per section and office, /30 or /31 for WAN links, gateways shown (2)", 2),
      ("Physical media labelled (fibre for backbone/ WAN, Cat6 UTP to desks, wireless) and a neat, labelled diagram (2)", 2)],
     """Diagram (drawn), with the IP block 172.16.0.0/18 (172.16.0.0 - 172.16.63.255, 64 x /24):
Meet-me room (Dzong): ISP/ Internet link (fibre) -> border router -> firewall (UTM) -> two core layer 3 switches (redundant, inter-VLAN routing), connected by fibre.
Dzong LAN (access switches per wing, Cat6 UTP to desks, VLAN per section, gateway .1):
- VLAN 10 Administrative 172.16.1.0/24 (GW 172.16.1.1)
- VLAN 20 Engineering 172.16.2.0/24
- VLAN 30 Accounts 172.16.3.0/24
- VLAN 40 Education 172.16.4.0/24
- VLAN 50 Health 172.16.5.0/24
- VLAN 60 Wi-Fi (staff/ guest) 172.16.6.0/23
- VLAN 90 Network management 172.16.9.0/24
- Server farm 172.16.10.0/24: Dispatching System 172.16.10.11, HRMS .12, Education MS .13, Attendance .14, Network Monitoring (NMS) .15.
DzWAN (single-mode fibre or leased lines from the meet-me room to each regional office; a router or layer 3 switch at each office):
- BAFRA 172.16.16.0/24, RSTA 172.16.17.0/24, RBP 172.16.18.0/24, Election Commission 172.16.19.0/24, Forest Range office 172.16.20.0/24 (room for more offices up to 172.16.31.0/24).
- Point-to-point WAN links /30 from 172.16.63.0/24: Dzong-BAFRA 172.16.63.0/30 (.1 and .2), Dzong-RSTA 172.16.63.4/30, Dzong-RBP 172.16.63.8/30, Dzong-ECB 172.16.63.12/30, Dzong-Forest 172.16.63.16/30.
Labels: media on each link (fibre for backbone/ WAN, UTP Cat6 for access, wireless APs), device names, VLAN IDs, subnets and gateways. The rest of the /18 is kept for growth."""),
    ("2. Do you think that the Dzongkhag should have dedicated servers to host those applications or is it a good option to host in the cloud service provided by others?", 5,
     [("A clear position with reasons (either answer accepted if justified) (1)", 1),
      ("Dedicated (on-premises) servers: full control of data and security, local access fast even if the Internet fails, no recurring fees; but high initial cost, power/ cooling, backup, skilled staff and maintenance needed, single site risk (2)", 2),
      ("Cloud/ government data centre: no hardware to buy, scalable, managed backup and high availability, pay per use, access from anywhere; but depends on the Internet link, recurring cost, data privacy/ sovereignty and vendor lock-in concerns (2)", 2)],
     """Either choice can be defended; the answer should weigh both. Dedicated servers at the Dzong: the Dzongkhag has full control of its applications and data (HR records, attendance), access over the LAN/ DzWAN is fast and continues even when the Internet link is down, and there is no monthly fee. But servers are expensive to buy and replace, need a proper server room (power backup, cooling, fire protection), regular backup, patching and skilled staff, and a single site can be lost to fire, earthquake or power failure. Cloud or a shared government/ national data centre: no hardware to buy, capacity can grow or shrink as needed, the provider handles power, cooling, backup, high availability and physical security, and staff can reach the systems from anywhere. But every user depends on a reliable Internet/ WAN link, there are recurring costs, and sensitive government data raises privacy, data-sovereignty and vendor lock-in concerns. Recommendation (one reasonable answer): host the common systems (HRMS, Attendance, Dispatching) in a secure government or national data centre/ private cloud that meets government data rules, with a reliable link and backup, and keep only local services (network monitoring, file/ print, a local cache) at the Dzong - a hybrid model that gives reliability with lower cost and less maintenance for a small ICT team."""),
    ("3. Describe the common technologies that are used in Wide Area Network (WAN). Which technology would be most suitable for your DzWAN.", 5,
     [("Common WAN technologies, any four described briefly: leased lines (point-to-point), MPLS, Metro Ethernet/ dark fibre, Frame Relay/ ATM (legacy), DSL/ broadband, VPN over the Internet (IPsec), SD-WAN, wireless (microwave, 4G/ LTE), satellite (VSAT) (3)", 3),
      ("Choice for DzWAN with justification: offices in or near the same town, so fibre (own fibre/ Metro Ethernet or leased fibre links) for high speed, low latency and security; VPN/ 4G or microwave as backup; SD-WAN or MPLS where links go through an ISP (2)", 2)],
     """Common WAN technologies: (1) Leased lines - dedicated point-to-point circuits from a service provider; reliable and secure but costly. (2) MPLS (Multiprotocol Label Switching) - provider network that forwards packets by labels, giving private layer 3 VPNs between many sites with quality of service. (3) Metro Ethernet/ dark fibre - Ethernet carried over optical fibre across a town; very high bandwidth and simple to manage. (4) Older circuit/ packet-switched services - ISDN, Frame Relay, ATM (now largely replaced). (5) Broadband (DSL, cable, fibre-to-the-home) with site-to-site IPsec VPN over the Internet - cheap but best-effort. (6) SD-WAN - software that manages several links (MPLS, broadband, 4G) centrally and picks the best path. (7) Wireless WAN - point-to-point microwave/ radio links, 3G/ 4G/ 5G cellular, and satellite (VSAT) for remote sites.
Most suitable for DzWAN: the regional offices (BAFRA, RSTA, RBP, Election Commission, Forest Range) are in or near the new Dzong complex and Denchi town, so a fibre-based WAN - the Dzongkhag's own fibre or leased fibre/ Metro Ethernet links terminated in the meet-me room - gives high speed, low latency and security for central management, at reasonable cost. Offices further away can be joined by a leased line/ MPLS service from the telecom operator or a point-to-point microwave link, with an IPsec VPN over a 4G/ broadband link as backup."""),
    ("4. Give advantages and disadvantages of establishing the DzWAN.", 5,
     [("Advantages, any three: shared applications and data across offices; central management, monitoring and security; shared Internet link and resources (cost saving); faster communication and coordination, paperless work; easier support and standard policies (2.5)", 2.5),
      ("Disadvantages, any three: high set-up cost (fibre, equipment); running and maintenance cost and skilled staff; single point of failure at the hub; a security breach can spread across all offices; dependency on the Dzongkhag; coordination/ ownership issues between agencies (2.5)", 2.5)],
     """Advantages: (1) All offices can share the Dzongkhag's applications, data and services (Dispatching, HRMS, Attendance), supporting paperless and faster government work. (2) Central management - the network, security policies, updates and monitoring are handled from one place by the Dzongkhag ICT team. (3) Cost saving - one Internet connection, firewall and set of servers is shared instead of each office buying its own. (4) Better communication and coordination between agencies (e-mail, file sharing, video conferencing, IP telephony). (5) Consistent security and easier troubleshooting with a network monitoring system.
Disadvantages: (1) High initial cost of fibre, routers, switches and installation. (2) Ongoing running and maintenance cost and the need for skilled staff. (3) The Dzong hub becomes a single point of failure - if the core or the Internet link fails, all offices are affected unless there is redundancy. (4) Security risk - malware or an intruder in one office can reach the others if the network is not well segmented. (5) Agencies may have their own head-office networks and policies, so ownership, responsibilities and data sharing must be agreed."""),
    ("5. Dzongkhag Administration is quite sceptical about the initiative of establishing of DzWAN. How you would be able to materialize this project?", 5,
     [("Business case: needs assessment, benefits, cost-benefit analysis and options; link to government e-governance/ ICT policies and the paperless initiative (1.5)", 1.5),
      ("Stakeholder engagement: present to Dzongkhag leadership, consult the regional offices and their head offices, address concerns (security, cost, ownership), MoU/ agreement on roles (1.5)", 1.5),
      ("Implementation plan: funding source, phased roll-out/ pilot with one or two offices, technical design, security policy, SLA with ISP, training and support, monitoring and showing results (2)", 2)],
     """(1) Prepare a clear business case: study current problems (separate connections, slow file exchange, high Internet cost, poor security), the benefits of DzWAN (shared applications, central management, savings, faster services to the public), the costs and a cost-benefit analysis, and show how it supports the government's e-governance and paperless initiatives. (2) Engage stakeholders: present the proposal to the Dzongkhag Administration (Dzongdag, Dzongkhag Tshogdu) with simple facts and examples of similar networks; consult BAFRA, RSTA, RBP, the Election Commission and the Forest office and their head offices; answer their concerns about security, data ownership and cost, and agree roles in an MoU. (3) Secure funding and technical support from the Dzongkhag budget, the relevant ministry/ government ICT agency or development partners. (4) Start small: run a pilot linking two or three offices, measure the results and use the success to win support for the full roll-out in phases. (5) Plan implementation properly - network design, security policies, SLAs with the service provider, training for users and staff, and a monitoring and maintenance plan, with regular progress reports to the administration."""),
    ("""6. Managing of DzWAN often becomes tedious task for network administrator as other regional offices will be connected to the Dzongkhag network besides the Dzongkhag users. Some of the most common issues of the network are because of rogue devices.
(i) What are rogue devices? (2 marks)
(ii) What are types of rogue devices? (3 marks)
(iii) How does rogue devices get connected to the network? (3 marks)
(iv) What are the methods used to detect and prevent those rogue devices? (2 marks)""", 10,
     [("(i) Any device connected to the network without the administrator's authorisation/ knowledge (not managed or approved), which can bypass security and cause attacks or disruption (2)", 2),
      ("(ii) Types, any three: rogue wireless access point; rogue DHCP server; rogue switch/ router/ hub; unauthorised personal laptops, phones, USB/ IoT devices; rogue/ evil-twin access point set up by an attacker (3)", 3),
      ("(iii) How, any three: users plug personal Wi-Fi routers/ APs or switches into wall sockets; open/ unused switch ports; visitors' and staff personal devices (BYOD); weak wireless security; attackers with physical access or an evil twin AP; misconfigured devices acting as DHCP servers (3)", 3),
      ("(iv) Detect/ prevent: 802.1X/ NAC and port security (MAC limits), disable unused ports, DHCP snooping, wireless IDS/ rogue AP detection, NMS scans/ inventory, policy and awareness (2)", 2)],
     """(i) A rogue device is any device - access point, router, switch, server, computer, phone or IoT gadget - connected to the network without the knowledge and authorisation of the network administrator. Because it is not managed or secured, it can open a back door around the firewall, hand out wrong addresses, capture traffic or disrupt the network.
(ii) Types: (1) rogue wireless access points (e.g. a cheap Wi-Fi router plugged in by a staff member, or an 'evil twin' AP set up by an attacker with the same SSID); (2) rogue DHCP servers that hand out wrong IP addresses/ gateways (often a home router plugged in the wrong way); (3) unauthorised switches, hubs or routers that extend the network; (4) unauthorised end devices - personal laptops, phones, USB modems, IoT devices.
(iii) How they connect: staff plug personal routers, APs or small switches into network sockets to get more ports or Wi-Fi; unused switch ports and wall sockets are left active; visitors and staff connect personal devices (BYOD) without control; weak Wi-Fi security (shared passwords, WPS) lets outsiders join; attackers with physical access plug in devices or set up evil-twin APs; misconfigured devices start acting as DHCP servers.
(iv) Detection and prevention: network access control with 802.1X authentication and port security (limit/ bind MAC addresses), shut down unused ports, DHCP snooping and dynamic ARP inspection, wireless intrusion detection/ prevention and regular scans for unknown APs, network monitoring and an up-to-date device inventory, plus a clear acceptable-use policy and user awareness."""),
    ("7. What do you understand by classful IP addressing and discuss some of its challenges? How are these problems addressed?", 5,
     [("Classful addressing: IPv4 space divided into fixed classes by the first bits - A (/8, 1-126), B (/16, 128-191), C (/24, 192-223), D multicast (224-239), E reserved (240-255); network/ host boundary fixed by class (2)", 2),
      ("Challenges: wasteful allocation (class B too big, class C too small) and fast exhaustion of IPv4; large routing tables (no aggregation); inflexible subnet sizes (1.5)", 1.5),
      ("Solutions: subnetting and VLSM, CIDR (classless prefixes, route aggregation/ supernetting), private addresses with NAT, IPv6 (1.5)", 1.5)],
     """Classful IP addressing is the original IPv4 scheme (1981) in which the address space is divided into fixed classes, identified by the leading bits of the first octet, and the class decides where the network part ends: Class A - first octet 1-126, default mask /8 (255.0.0.0), 126 networks of about 16.7 million hosts; Class B - 128-191, /16, about 16,384 networks of 65,534 hosts; Class C - 192-223, /24, about 2 million networks of 254 hosts; Class D - 224-239 for multicast; Class E - 240-255 reserved for experiments.
Challenges: (1) Waste of addresses - an organisation with 500 hosts needed a class B (65,534 addresses) because a class C (254) was too small, so most addresses were unused and IPv4 space ran out quickly. (2) Routing tables grew very large because every class C network had to be advertised separately - there was no way to summarise routes. (3) Network sizes were inflexible.
Solutions: subnetting and variable-length subnet masks (VLSM) to divide networks to the size needed; CIDR (Classless Inter-Domain Routing, 1993), which allocates blocks with any prefix length (e.g. /22) and lets routes be aggregated (supernetting); private address ranges (RFC 1918) with NAT/ PAT to share a few public addresses; and in the long term IPv6 with its 128-bit address space."""),
    ("8. The network security systems help protect the assets, but a security system alone cannot prevent assets from being vulnerable to threat. To what extend do you agree?", 5,
     [("A clear position: largely agree - technology is necessary but not sufficient (1)", 1),
      ("Why systems alone fail: human factor (phishing, weak passwords, insider threats, social engineering); misconfiguration and unpatched systems; zero-day and new attacks; physical security; lack of policies, monitoring and response (2)", 2),
      ("What else is needed: security policies and procedures, user awareness training, patch and configuration management, risk assessment, monitoring/ audits, incident response and backup, physical security - defence in depth (people, process, technology) (2)", 2)],
     """I largely agree. Firewalls, intrusion prevention, antivirus, encryption and access control are essential, but they cannot by themselves keep assets safe, because security depends on people, processes and technology together. (1) People are the weakest link: phishing e-mails, social engineering, weak or shared passwords and careless use of USB drives let attackers walk past the technical controls; insiders with legitimate access can misuse it. (2) Systems are only as good as their configuration and upkeep: a wrongly configured firewall rule, default passwords or unpatched software leave holes. (3) New and zero-day attacks are not recognised by signature-based tools. (4) Physical security matters - a stolen laptop or an open server room bypasses network defences. (5) Without monitoring, attacks that do get through are not noticed or contained.
So security systems must be part of a defence-in-depth approach: clear security policies and procedures (acceptable use, passwords, access control); regular user awareness training; patch, configuration and vulnerability management; risk assessment and audits; continuous monitoring and logging; an incident response plan with tested backups; and physical security. The technology reduces risk, but it is the combination with good management and aware users that protects assets."""),
])
for x in Q:
    if x.get("key") in ("C1Q1", "C1Q2", "C1Q3", "C2Q1"):
        x["issues"] = DRAW
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions (6 questions)", "type": "short_answer", "count": 1, "marks_each": 20, "answer_any": None},
    {"title": "Section B: Case study (answer either Case I or Case II)", "type": "passage", "count": 2, "marks_each": 50, "answer_any": 1},
]
