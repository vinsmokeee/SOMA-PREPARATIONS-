"""ME Technical Paper III (Subject Specialisation Paper), Computer Science & Engineering, BCSE 2012 - real paper (PDF sent
by the founder; exam held 14 October 2012). The PDF is a scan with no text layer: every question was typed from the page
images.
FIRST Paper III module for the specialisation `computer-science-engineering` (it had no Paper III questions or pattern).
The 2012 paper is printed in the standard layout (30 MCQ x 1, 4 short answers x 5, Case I or Case II x 50), which is
STANDARD, so this module SETS this specialisation's Paper III pattern (ADDS_TO_PAPER = False). The build only deletes and
re-inserts paper_blueprint_sections rows for paper me-technical-3 WHERE subject_group_id IS NULL AND specialisation_id =
computer-science-engineering; no GROUP_TIMING, so paper_group_settings (the paper's shared timing) is not touched.
Repeats: none (no live questions for this specialisation).
Replaced by new MCQs (marked new): 4 (BCD 11011.1100 - "1011" is not a valid BCD digit, so no option is correct),
10 (top-down design "does not require" - loop invariants and flow charting are both defended in question banks),
20 (use-case cost estimation "problematic because" - no option matches the textbook reasons; no single defensible answer),
30 ("the cost of the network" with no context - the intended answer (switching complexity, for interconnection networks)
cannot be read from the stem).
Fixed from the PDF: MCQ 5 "DLL" printed for DDL (Data Definition Language) - corrected; MCQ 11 "from Last-to-Last" read as
"from host-to-host" (the standard wording of this question); MCQ 29 format string "% d" typed as "%d".
Kept: MCQ 25 keyed back propagation (squared-error score function; Hand, Mannila and Smyth, Principles of Data Mining, table
of algorithm components: CART uses a cross-validated loss, back propagation squared error); MCQ 28 keyed spam (the
textbook answer: spam is a nuisance rather than a real security/privacy risk).
Re-layout: none needed (Part II parts carry printed marks summing to 5). Case I keeps its six printed questions and marks
(5 + 10 + 10 + 10 + 10 + 5); Case II is one 50-mark question, as printed. The Case I charges table is typed into the text
(no figure).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Computer Science & Engineering): BCSE 2012, batch 1"
GROUP_TAG = "cse2012"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "computer-science-engineering"
MIN_WORDS = 0
ADDS_TO_PAPER = False  # first Paper III batch of this specialisation: sets its pattern (STANDARD), touches no other
SOURCE = {"title": "BCSE 2012 Main Examination, Technical Paper III, Computer Science & Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Computer Science & Engineering"

MCQ = r"""[
{"n": 1, "stem": "Design recovery from source code is done during:", "opts": ["reverse engineering", "re-engineering", "reuse", "all of the above"]},
{"n": 2, "stem": "BCC in the internet refers to:", "opts": ["Black carbon copy", "Blind carbon copy", "Blank carbon copy", "Back carbon copy"]},
{"n": 3, "stem": "Which of the following is a bad example of recursion?", "opts": ["Factorial", "Fibonacci numbers", "Tower of Hanoi", "Tree traversal"]},
{"n": 4, "stem": "What is the decimal equivalent of BCD 11011.1100?", "opts": ["22.0", "22.2", "20.2", "21.2"]},
{"n": 5, "stem": "Which data management language component enabled the DBA to define the schema components?", "opts": ["DML", "Sub-schema DDL", "Schema DDL", "All of the above"]},
{"n": 6, "stem": "In order to allow only one process to enter its critical section, binary semaphore are initialized to:", "opts": ["0", "1", "2", "3"]},
{"n": 7, "stem": "Technician A says that IPv6 supports broadcasting, while Technician B says that a MAC address is 48 bits.", "opts": ["Technician A is correct", "Technician B is correct", "Both Technician A and Technician B are correct", "Both Technician A and Technician B are incorrect"]},
{"n": 8, "stem": "Which of the following specifications for a member of a class allows access only to methods of the class?", "opts": ["private", "public", "protected", "derive"]},
{"n": 9, "stem": "What is the most appropriate data structure to implement a priority queue?", "opts": ["Heap", "Circular array", "Linked list", "Binary tree"]},
{"n": 10, "stem": "Top-down design does not require:", "opts": ["Step-wise refinement", "Loop invariants", "Flow charting", "Modularity"]},
{"n": 11, "stem": "End-to-End connectivity is provided from host-to-host in:", "opts": ["Network layer", "Transport layer", "Session layer", "Data link layer"]},
{"n": 12, "stem": "The idempotent law in Boolean algebra says that:", "opts": ["~(~x) = x", "x + x = x", "x + xy = x", "x(x + y) = x"]},
{"n": 13, "stem": "An example of a public key encryption is:", "opts": ["Caesar cipher algorithm", "DES algorithm", "AES algorithm", "Knapsack algorithm"]},
{"n": 14, "stem": "Which of the following routing protocols use only hop counts to measure distance?", "opts": ["OSPF", "EIGRP", "RIP", "BGP"]},
{"n": 15, "stem": "Assembler program is:", "opts": ["Dependent on the operating system", "Dependent on the compiler", "Dependent on the hardware", "Independent of the hardware"]},
{"n": 16, "stem": "A superkey for an entity consists of:", "opts": ["One attribute only", "At least two attributes", "At most two attributes", "One or more attributes"]},
{"n": 17, "stem": "In software development, value adjustment factors include the following among others:", "opts": ["The criticality of the performance and reusability of the code.", "Number of lines of code in the software.", "Number of technical manpower and hardware costs.", "Time period available and the level of user friendliness"]},
{"n": 18, "stem": "Which of the OSI layers, is ARP associated with?", "opts": ["Session and transport layers", "transport and network layers", "network and data link layers", "data link and physical layers"]},
{"n": 19, "stem": "Aggregate functions in SQL are:", "opts": ["GREATEST, LEAST and ABS", "SUM, COUNT and AVG", "UPPER, LOWER and LENGTH", "SQRT, POWER and MOD"]},
{"n": 20, "stem": "System development cost estimation with use-cases is problematic because:", "opts": ["of paucity of examples", "the data can be totally incorrect", "the expertise and resources available are not used", "the problem is being over simplified"]},
{"n": 21, "stem": "Which of the following application layer protocols use UDP?", "opts": ["TFTP", "POP", "SMTP", "HTTP"]},
{"n": 22, "stem": "When a language has the capability to produce new data type, it is said to be:", "opts": ["extensible", "encapsulated", "overloaded", "none of the above"]},
{"n": 23, "stem": "The approach to software testing is to design test cases to:", "opts": ["break the software", "understand the software", "analyse the design of sub processes in the software", "analyse the output of the software"]},
{"n": 24, "stem": "If the executing program size is greater than the existing RAM of the computer, it is still possible to execute the program if the OS supports:", "opts": ["multitasking", "virtual memory", "paging system", "none of the above"]},
{"n": 25, "stem": "An example of a data mining algorithm which uses squared error score function is:", "opts": ["CART algorithm", "back propagation algorithm", "a priori algorithm", "vector space algorithm"]},
{"n": 26, "stem": "A multiplexer is a logic circuit that:", "opts": ["accepts one input and gives many outputs", "accepts many inputs and gives many outputs", "accepts many inputs and gives one output", "accepts one input and gives one output"]},
{"n": 27, "stem": "Given a binary tree whose inorder traversal is EICFBGDJHK and preorder traversal is BCEIFDGHJK. The post order traversal of the above binary tree is:", "opts": ["IEFCJGKHDB", "IEFCGJKHDB", "IEFCGKJHDB", "IEFCGJKDBH"]},
{"n": 28, "stem": "All the following are examples of real security and privacy risks except:", "opts": ["Hackers", "Spam", "Viruses", "Identity theft"]},
{"n": 29, "stem": "The statement: printf(\"%d\", 10 ? 0 ? 5 : 1 : 12); will print:", "opts": ["10", "0", "12", "1"]},
{"n": 30, "stem": "The cost of the network is usually determined by:", "opts": ["time complexity", "switching complexity", "circuit complexity", "none of the above"]}
]"""

KEY = {
    1: ("a", "Reverse engineering analyses existing source code to recover its design (design recovery)."),
    2: ("b", "BCC = blind carbon copy: recipients receive the mail but their addresses are hidden from the others."),
    3: ("b", "Naive recursive Fibonacci recomputes the same values again and again (exponential time); a loop is far better."),
    5: ("c", "The schema DDL (data definition language) is used by the DBA to define the conceptual schema."),
    6: ("b", "A binary semaphore used for mutual exclusion starts at 1, so the first wait() succeeds and the rest block."),
    7: ("b", "IPv6 has no broadcast (it uses multicast and anycast); a MAC address is 48 bits, so only B is correct."),
    8: ("a", "A private member can be accessed only by the methods (member functions) of its own class."),
    9: ("a", "A (binary) heap gives O(log n) insert and remove-highest-priority, the standard priority queue structure."),
    11: ("b", "The transport layer gives end-to-end (host-to-host, process-to-process) delivery, e.g. TCP and UDP."),
    12: ("b", "Idempotent law: x + x = x (and x.x = x); a is involution, c and d are absorption."),
    13: ("d", "The (Merkle-Hellman) knapsack cryptosystem is a public-key scheme; Caesar, DES and AES are symmetric."),
    14: ("c", "RIP is a distance-vector protocol whose only metric is hop count (maximum 15)."),
    15: ("c", "An assembler translates the mnemonics of one processor's instruction set, so it depends on the hardware."),
    16: ("d", "A superkey is any set of one or more attributes that uniquely identifies an entity."),
    17: ("a", "The value adjustment factor of function points rates 14 general system characteristics, including performance and reusability."),
    18: ("c", "ARP maps a network-layer (IP) address to a data-link (MAC) address, so it works between layers 3 and 2."),
    19: ("b", "SUM, COUNT and AVG (also MIN, MAX) are aggregate functions; the others work on single values."),
    21: ("a", "TFTP runs over UDP (port 69); POP, SMTP and HTTP use TCP."),
    22: ("a", "A language that lets programmers define new data types is called extensible."),
    23: ("a", "A good test is designed to find errors - to 'break' the software (Pressman)."),
    24: ("b", "Virtual memory lets a program larger than physical RAM run by keeping parts of it on disk."),
    25: ("b", "Back propagation trains a neural network by minimising the sum of squared errors."),
    26: ("c", "A multiplexer selects one of many inputs and sends it to a single output."),
    27: ("b", "Root B; left subtree C(E(-,I),F); right subtree D(G, H(J,K)); postorder: I E F C G J K H D B."),
    28: ("b", "Spam is unwanted e-mail - a nuisance - while hackers, viruses and identity theft are real security and privacy risks."),
    29: ("d", "10 is true, so 0 ? 5 : 1 is evaluated; 0 is false, giving 1."),
}
FIX = {}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "What is the decimal value of the BCD (8421) number 0010 0101.0111?", ["25.7", "37.7", "25.07", "45.7"], "a",
            "Each 4-bit group is one decimal digit: 0010 = 2, 0101 = 5, 0111 = 7, so the value is 25.7."),
    new_mcq(2, T, "Breaking a problem into smaller sub-problems and refining each step by step until it can be coded is called", ["top-down design (stepwise refinement)", "bottom-up integration", "reverse engineering", "regression testing"], "a",
            "Top-down design starts from the whole problem and refines it step by step into modules (Wirth's stepwise refinement)."),
    new_mcq(3, T, "In the basic COCOMO model, the development effort (person-months) is estimated mainly from", ["the estimated size of the software in KLOC", "the number of test cases", "the number of users", "the hardware cost"], "a",
            "Basic COCOMO: Effort = a x (KLOC)^b, with a and b set by the project type (organic, semi-detached, embedded)."),
    new_mcq(4, T, "A crossbar switch connecting N inputs to N outputs needs how many crosspoints?", ["N^2", "N", "2N", "N log2 N"], "a",
            "Every input can connect to every output, so a crossbar needs N x N crosspoints; its cost grows with this switching complexity."),
    saq(1, T, """Answer the following on databases.
a) What is the most popular kind of database today? (1 mark)
b) Provide three examples of products that are based on this technology. (3 marks)
c) What is referential integrity, and how is it implemented in a relational database? (1 mark)""",
        [("a) The relational database (RDBMS), queried with SQL", 1),
         ("b) Any three relational products: Oracle Database, MySQL, Microsoft SQL Server, PostgreSQL, IBM Db2, SQLite, MariaDB (1 mark each)", 3),
         ("c) Referential integrity: every foreign key value must match an existing primary key value (or be null); implemented with FOREIGN KEY ... REFERENCES constraints, with ON DELETE/UPDATE rules (restrict, cascade, set null)", 1)],
        """a) The relational database (relational database management system, RDBMS), in which data is stored in tables (relations) of rows and columns linked by keys and queried with SQL. It remains the most widely used kind, although NoSQL databases (document, key-value, graph) are also common for special needs.
b) Products based on relational technology: Oracle Database, Microsoft SQL Server, MySQL, PostgreSQL, IBM Db2, SQLite and MariaDB (Microsoft Access for desktop use).
c) Referential integrity is the rule that a foreign key value in one table must always refer to an existing primary key value in the related table (or be null) - there must be no "orphan" rows, e.g. an ORDER cannot refer to a CUSTOMER_ID that does not exist. In a relational database it is implemented by declaring a FOREIGN KEY constraint, e.g. FOREIGN KEY (customer_id) REFERENCES customer(customer_id), so the DBMS rejects inserts or updates with no matching parent and handles deletes or updates of the parent by the declared rule (RESTRICT/NO ACTION, CASCADE, SET NULL or SET DEFAULT)."""),
    saq(2, T, """Answer the following on user interface design.
a) Explain three important user interface design principles. (3 marks)
b) What is whitespace and why is it important? (1 mark)
c) Under what circumstances would you use a drop-down menu versus a tab menu? (1 mark)""",
        [("a) Any three explained, e.g. consistency (same layout, terms and actions everywhere); visibility and feedback (system status shown, response to every action); user control and error prevention/ easy recovery (undo, confirmation, clear messages); simplicity/ minimise memory load (recognition rather than recall); know the user/ accessibility (1 mark each)", 3),
         ("b) Whitespace: empty space around and between elements; it groups related items, separates sections, reduces clutter and makes the screen easier to read and scan", 1),
         ("c) Tab menu: a few (about 2-7) main sections that users switch between often and should always see; drop-down menu: many options or sub-options, or limited screen space (options hidden until needed)", 1)],
        """a) Three important principles: (1) Consistency - the same layout, colours, terms, icons and ways of doing things throughout the system (and following platform conventions), so users can transfer what they learn from one screen to another. (2) Visibility of system status and feedback - the system tells the user what is happening (progress bars, confirmation messages, highlighting the selected item) and responds to every action within a reasonable time. (3) User control, error prevention and recovery - prevent errors with validation, defaults and confirmation before destructive actions, give clear error messages that say how to fix the problem, and provide undo/cancel. Others: keep it simple and reduce the user's memory load (recognition rather than recall), design for the users' tasks and skills, and make it accessible.
b) Whitespace (negative space) is the empty area between and around elements on a screen or page - margins, padding and line spacing. It is important because it groups related items and separates unrelated ones, draws attention to important content, reduces clutter and makes text easier to read and the page faster to scan.
c) A tab menu is used when there are a few main sections (about 2-7) of similar importance that users move between often and that should always be visible, e.g. Patient details / Admission / Billing. A drop-down menu is used when there are many options or sub-options, when space is limited, or for less frequently used commands, because the options stay hidden until the user opens the menu."""),
    saq(3, T, """Answer the following on memory management.
a) Write briefly on any three requirements that memory management is intended to satisfy. (3 marks)
b) Why is it not possible to enforce memory protection during compile time? (1 mark)
c) What is the difference between page and frame? (1 mark)""",
        [("a) Any three of: relocation (program can be loaded/ moved anywhere in memory; addresses translated at run time); protection (a process cannot access another's or the OS's memory without permission); sharing (controlled sharing of code/data between processes); logical organisation (modules/ segments); physical organisation (moving data between main and secondary memory) (1 mark each)", 3),
         ("b) The compiler does not know where in physical memory the program will be loaded (relocation, swapping), and many addresses are computed only at run time (pointers, array indices), so references must be checked by hardware at run time", 1),
         ("c) Page: fixed-size block of a process's logical (virtual) address space; frame: block of physical memory of the same size into which a page is loaded", 1)],
        """a) Requirements of memory management (Stallings): (1) Relocation - the programmer cannot know where a program will be placed in main memory, and it may be swapped out and back to a different place, so memory references in the code must be translated to actual physical addresses when the program runs. (2) Protection - each process must be protected against unwanted access, accidental or intentional, by other processes, and user processes must not access the operating system's memory. (3) Sharing - while protecting, the system must still allow several processes to share the same memory (e.g. one copy of a program's code or shared data) in a controlled way. (4) Logical organisation - programs are written as modules (code, data) that may be compiled separately and given different protection, e.g. segmentation. (5) Physical organisation - managing the flow of data between main memory and secondary memory (overlays, virtual memory), which the programmer should not have to do.
b) Memory protection cannot be enforced at compile time because the compiler does not know where the program will be placed in physical memory (it is relocatable and may be moved or swapped), and many addresses are calculated only while the program runs (dynamic addressing with pointers, array indices, dynamic allocation). Therefore every memory reference must be checked at run time by the hardware (base/limit registers, page/segment tables).
c) A page is a fixed-size block of a process's logical (virtual) address space, whereas a frame is a fixed-size block of physical main memory of exactly the same size; under paging, each page of the process is loaded into any free frame, and the page table maps page numbers to frame numbers."""),
    saq(4, T, """With regard to C programming, answer the following questions.
a) With an example, explain switch statement and significance of break in switch block. (3 marks)
b) What is the characteristic of sizeof() operator? (1 mark)
c) What do you understand by the term spaghetti code? (1 mark)""",
        [("a) switch: multi-way branch - the integer/char expression is compared with case constants and control jumps to the matching case (default if none); correct example", 2),
         ("a) break ends the switch; without it execution 'falls through' into the following cases", 1),
         ("b) sizeof is a compile-time unary operator (not a function) giving the size in bytes of a type or object, of type size_t; e.g. sizeof(int)", 1),
         ("c) Spaghetti code: badly structured, tangled code (e.g. heavy use of goto, no modules) whose flow of control is hard to follow and maintain", 1)],
        """a) The switch statement is a multi-way decision: the value of an integer (or char) expression is compared with constant case labels and control jumps to the matching case; if none matches, the default part runs. Example:
int day = 3;
switch (day) {
  case 1: printf("Monday"); break;
  case 2: printf("Tuesday"); break;
  case 3: printf("Wednesday"); break;
  default: printf("Invalid day");
}
This prints "Wednesday". Significance of break: break ends the switch block and passes control to the statement after it. Without break, execution "falls through" and the statements of all the following cases are also executed (here, without the break after case 3, "Invalid day" would also be printed). Fall-through is sometimes used deliberately to share code between cases.
b) sizeof is a unary compile-time operator (not a function) that gives the size, in bytes, of a data type or object, as a value of type size_t; e.g. sizeof(int) is usually 4, and sizeof(arr)/sizeof(arr[0]) gives the number of elements of an array. Its operand is not evaluated (except for variable-length arrays), and its result depends on the machine/compiler.
c) Spaghetti code is badly structured program code whose flow of control is tangled like a bowl of spaghetti - typically through many goto jumps, deep nesting and no clear modules or functions - so it is very hard to read, test, debug and maintain. Structured programming (sequence, selection, iteration, functions) avoids it."""),
]

C1 = """CASE STUDY 1: Thimphu Hospital Automation
Consider the operation of JDWNR Hospital in Thimphu. Patient's data are stored and retrieved. Further, data about the various types of and number of wards/beds/operation theatres available and allotment of wards to patients are also maintained. The hospital authorities are interested in computerizing this information.
The hospital has three types of operation theatres: A, B and C, respectively used for major, minor and small operations, respectively. Wards are of two types: general and special. General wards have capacities of 10 and 20 beds while special wards are either single or double beds. The hospital also has a maternity ward with 25 rooms, each of which can accommodate 2 beds. The hospital has 5 general wards of capacity 10 and 5 general wards of capacity 20. It has 10 special wards with 2 beds each and 10 special wards with single bed. Moreover, the hospital has an intensive care unit with a 5-bed capacity.
The charges are given in the table below (Nu.):
General Ward: 10-Bed Nu. 200; 20-Bed Nu. 150 | Special Ward: Double Nu. 300; Single Nu. 400 | Maternity Ward: Nu. 250
Intensive care unit (ICU) costs Nu. 1000/- per day.
The doctor notes down the clinical details on the patient's card, which contains the following details: the name of the patient, address, date of visit, doctor's name etc.
If the patient has to be admitted, other details such as bed no., ward no., type, and date of admission are noted. If the patient has been recommended or desires a special ward but is currently not available, he may be admitted in a general ward and later transferred when a bed is available.
Operation costs are not fixed and are determined on a case by case basis. When the patient is discharged, the bed charges should be computed. To this should be added costs of medicine, treatment, consultation fees, operation charges if any, and laboratory charges. Assume that another subsystem of hospital information system gives you these details and is available.
Your system will have to compute equipment charges for those used by patients. Whenever equipment is used by the patient, the details are noted. Assume that the available equipment are X-ray machine, infrared radiation generation machine, scanner, ultrasound machine. The charges are based on number of exposures in case of X-ray at Nu. 50 per exposure. The others are based on number of hours of usage, at Nu. 100, 150, and 200, respectively.
All the above costs are to be added and presented in the final bill. Your system should keep track of patient's data, history, ward/equipment usage to calculate other costs, ward/bed allotted or otherwise, operation theatre used.
The following problems are encountered by the hospital:
1. Currently the hospital is not able to keep track of the free/allotted wards/beds and their details due to frequent shifting of the patients, difficulty in tracking both ward-wise and patient-wise.
2. Patient's data, especially history is also difficult to extract.
Your system should be able to provide the following information:
1. Details of a patient such as when a patient was admitted, his or her charges, facilities used, date of discharge, etc.
2. State of beds/wards, free/occupied etc."""
Q += case(GROUP_TAG, 1, T, C1, items=[
    ("Given the above problems and requirements of the system, draw the context diagram for the new system.", 5,
     [("One process bubble 'Hospital Management (Ward, Bed and Billing) System' at the centre", 1),
      ("External entities: Patient, Doctor, Admission/ward staff (or Administration/ management), Hospital information subsystem (medicine, treatment, consultation, operation, lab charges)", 2),
      ("Correctly named data flows in and out: patient details, clinical/admission details, transfer and discharge details, equipment usage, other charges; outputs: bed/ward status, patient details/history, final bill, reports", 2)],
     """The context diagram (level-0 DFD) shows the whole system as one process and its interaction with external entities.
Centre: one process "0 Hospital Ward and Billing System".
External entities and data flows:
- Patient -> system: personal details (name, address), request for admission/special ward; system -> Patient: final bill, receipt.
- Doctor -> system: clinical details (date of visit, diagnosis, admission recommendation, ward type, operation required, equipment ordered); system -> Doctor: patient history and details.
- Ward/admission staff (nurse/receptionist) -> system: bed allotment, transfer, equipment usage (X-ray exposures, hours of infrared/scanner/ultrasound), operation theatre used, discharge date; system -> staff: state of beds/wards (free/occupied), allotment confirmation.
- Hospital information subsystem (pharmacy, laboratory, accounts) -> system: costs of medicine, treatment, consultation fees, operation charges, laboratory charges.
- Hospital management -> receives reports: bed occupancy, revenue, patient statistics.
The diagram has one circle in the middle, rectangles for each external entity, and labelled arrows for every flow; no data stores are shown at this level."""),
    ("Draw the logical DFD for the new system.", 10,
     [("Level-1 processes (about 5-6): 1 Register patient/ record visit; 2 Admit and allot bed (check availability, allot general if special not free); 3 Transfer patient; 4 Record equipment and theatre usage; 5 Discharge and compute bill; 6 Produce reports/ queries", 4),
      ("Data stores: D1 Patient (and history/visits), D2 Ward/Bed (type, status, rate), D3 Admission/ Allotment, D4 Equipment usage (and rates), D5 Theatre usage/ operations, D6 Bills", 3),
      ("Correct flows between entities, processes and stores (e.g. bed status read/updated on admission, transfer and discharge; charges from the hospital subsystem into billing), consistent with the context diagram, correct notation and naming", 3)],
     """Level-1 logical DFD (processes, data stores, flows), balanced with the context diagram:
Process 1.0 Register patient / record visit: Patient and Doctor supply personal and clinical details -> writes D1 Patient and D2 Visit/History (date of visit, doctor, diagnosis).
Process 2.0 Admit patient and allot bed: Doctor's admission recommendation (ward type) -> reads D3 Ward/Bed (ward no., bed no., type, capacity, rate, status) for a free bed of the requested type; if no special bed is free, allots a general bed and records a pending transfer request -> writes D4 Admission/Allotment (patient, ward, bed, type, date of admission) and updates bed status to occupied; confirmation to ward staff.
Process 3.0 Transfer patient: when a requested bed becomes free (read D3), closes the current allotment period and opens a new one in D4 (from/to dates for each bed, so bed charges are correct), updates the status of both beds.
Process 4.0 Record equipment and theatre usage: ward staff enter equipment used (X-ray: number of exposures; infrared, scanner, ultrasound: hours) and operation theatre used (A, B or C) -> write D5 Equipment usage and D6 Theatre/Operation records.
Process 5.0 Discharge and compute bill: reads D4 (days in each ward/bed x rate, ICU days x Nu. 1000), D5 (X-ray exposures x 50, hours x 100/150/200), D6, and receives medicine, treatment, consultation, operation and laboratory charges from the Hospital information subsystem -> writes D7 Bills, frees the bed in D3, records discharge date in D4, sends the final bill to the Patient.
Process 6.0 Enquiries and reports: reads D1, D2, D3, D4, D7 -> patient details (admission date, charges, facilities used, discharge date, history) and the state of beds/wards (free/occupied, ward-wise and patient-wise) to staff and management.
Notation: circles (or rounded rectangles) for processes, open-ended rectangles for data stores, squares for external entities and labelled arrows for data flows; no physical details (who/how) appear in a logical DFD."""),
    ("Explain the process modeling for calculating the final bill.", 10,
     [("Process modelling explained: breaking the 'compute final bill' process into sub-processes (level-2 DFD) and specifying each with structured English/ decision table/ pseudocode", 2),
      ("Bed charges: for each allotment period, days x daily rate by ward type (10-bed 200, 20-bed 150, double 300, single 400, maternity 250, ICU 1000); transfers handled period by period", 3),
      ("Equipment charges: X-ray exposures x 50; infrared hours x 100, scanner hours x 150, ultrasound hours x 200", 2),
      ("Other charges from the HIS subsystem (medicine, treatment, consultation, operation, laboratory) added; total, bill stored, bed released, bill printed; worked logic or example", 3)],
     """Process modelling describes what a process does - its inputs, the logic that transforms them and its outputs - using a levelled DFD and a process specification (structured English, decision table or pseudocode). The "5.0 Compute final bill" process is decomposed into sub-processes:
5.1 Get admission periods: read all allotment records of the patient from the Admission store (ward type, bed, date in, date out - a transfer creates a new period).
5.2 Compute bed charges: for each period, days = date out - date in (counting a part day as one day as per hospital rule), charge = days x daily rate, where rate = Nu. 200 (general 10-bed), 150 (general 20-bed), 300 (special double), 400 (special single), 250 (maternity), 1000 (ICU). Bed charge = sum over periods.
5.3 Compute equipment charges: from the Equipment usage store - X-ray: number of exposures x Nu. 50; infrared radiation machine: hours x Nu. 100; scanner: hours x Nu. 150; ultrasound: hours x Nu. 200. Equipment charge = sum.
5.4 Get other charges: request from the hospital information subsystem the costs of medicine, treatment, consultation fees, operation charges (variable, case by case, theatre A/B/C) and laboratory charges.
5.5 Prepare bill: total = bed charges + equipment charges + medicine + treatment + consultation + operation + laboratory; write the bill to the Bills store, record discharge date, set the bed status to free and print the itemised bill for the patient.
Structured English for 5.2-5.5:
FOR each allotment period of the patient: bed_total = bed_total + days x RATE[ward_type]
FOR each equipment use: IF X-ray THEN equip_total = equip_total + exposures x 50 ELSE equip_total = equip_total + hours x RATE[equipment]
total = bed_total + equip_total + medicine + treatment + consultation + operation + lab
Example: 3 days ICU (3000) + 4 days single special ward (1600) + 2 X-ray exposures (100) + 1 hour ultrasound (200) = Nu. 4,900 before medicine and other charges."""),
    ("Draw the E-R diagram for the new system.", 10,
     [("Entities with keys and main attributes: Patient (patient_id, name, address...), Doctor, Ward (ward_no, type, capacity, rate), Bed (bed_no, ward_no, status), Admission/Allotment, Equipment (equip_id, name, charge basis, rate), Operation theatre (theatre_id, type), Bill", 4),
      ("Relationships with cardinalities: Patient 1:M Visit; Doctor 1:M Visit/treats; Ward 1:M Bed; Patient M:N Bed through Admission/Allotment (dates); Patient M:N Equipment (uses: exposures/hours, date); Patient M:N Theatre (operation: date, cost); Patient 1:M Bill", 4),
      ("Correct notation (rectangles, diamonds, ovals, keys underlined, cardinality/participation), weak entity/associative entities where needed", 2)],
     """Entities (key underlined) and main attributes:
PATIENT (patient_id, name, address, phone, date_of_birth, sex); DOCTOR (doctor_id, name, specialisation); VISIT (visit_id, date_of_visit, clinical notes) - each visit of a patient to a doctor (patient history);
WARD (ward_no, ward_type [general 10/general 20/special single/special double/maternity/ICU], capacity, daily_rate); BED (ward_no + bed_no, status [free/occupied]) - weak entity of WARD;
ADMISSION / ALLOTMENT (admission_id, date_in, date_out) - associative entity between PATIENT and BED (one patient can occupy several beds over time because of transfers; a bed holds many patients over time);
EQUIPMENT (equip_id, name [X-ray, infrared, scanner, ultrasound], charge_basis [exposure/hour], rate); USES (relationship PATIENT-EQUIPMENT with attributes date, exposures/hours);
OPERATION_THEATRE (theatre_id, type [A major, B minor, C small]); OPERATION (relationship PATIENT-THEATRE with attributes date, operation_cost, surgeon);
BILL (bill_no, bill_date, bed_charge, equipment_charge, medicine, treatment, consultation, operation, lab, total).
Relationships and cardinalities: DOCTOR 1 - M VISIT; PATIENT 1 - M VISIT; WARD 1 - M BED (identifying); PATIENT M - N BED through ADMISSION; PATIENT M - N EQUIPMENT through USES; PATIENT M - N OPERATION_THEATRE through OPERATION; PATIENT 1 - M BILL (one bill per admission: ADMISSION 1 - 1 BILL).
Drawn in Chen notation: rectangles for entities (double rectangle for BED), diamonds for relationships, ovals for attributes with keys underlined, 1/M (or crow's foot) on each line, double lines for total participation (every BED belongs to a WARD)."""),
    ("Design the architecture for the system and also recommend what hardware and software specifications would be used.", 10,
     [("Architecture: client-server, three-tier (presentation - web/desktop client at wards, admission desk, billing; application/business logic server; database server) on the hospital LAN; integration with the hospital information subsystem", 4),
      ("Hardware: database/application server(s) with adequate CPU, RAM, RAID storage, UPS; client PCs at wards/ counters; printers; LAN switches, structured cabling/ Wi-Fi; backup (NAS/ offsite)", 3),
      ("Software: server OS (Linux/Windows Server), RDBMS (MySQL/PostgreSQL/Oracle/SQL Server), application platform (Java/.NET/PHP/Python web framework), web server, browser clients, antivirus/ firewall, backup software; security (user roles, logins, audit), justification", 3)],
     """Architecture: a three-tier client-server (web-based) system on the hospital LAN.
1. Presentation tier - browser-based screens on PCs at the admission desk, each ward/nursing station, the ICU, operation theatres, equipment rooms (X-ray, ultrasound) and the billing counter; role-based menus (admission clerk, nurse, doctor, billing, administrator).
2. Application tier - an application server holding the business logic: registration, admission and bed allotment, transfers, equipment and theatre usage, billing, enquiries and reports; it exchanges data with the existing hospital information subsystem (pharmacy, laboratory, accounts) through an interface/API.
3. Data tier - a central database server (RDBMS) holding patients, history, wards, beds, admissions, usage and bills, with daily backups and a standby copy.
Security: user logins and roles, encrypted connections (HTTPS), audit trail, firewall; patient data kept confidential.
Recommended hardware: one database server and one application/web server (or one server running both in a small set-up, or virtual machines) - e.g. multi-core Xeon-class CPU, 32 GB RAM or more, RAID 1/10 disks (about 2 TB), redundant power supply; UPS and generator backup; a NAS or tape/disk for backups (one copy kept off-site); about 20-40 client PCs (Core i5-class, 8 GB RAM) or thin clients; laser printers at admission and billing; managed Gigabit Ethernet switches, Cat6 structured cabling and Wi-Fi access points for wards; a firewall/router.
Recommended software: server operating system (Linux, e.g. Ubuntu Server/RHEL, or Windows Server); RDBMS (PostgreSQL or MySQL - free; or Oracle/SQL Server); web/application server and framework (e.g. Java with Tomcat, PHP/Laravel, Python/Django or .NET); clients need only an up-to-date web browser and office software; antivirus/endpoint protection, backup software and monitoring tools.
Justification: centralised data removes duplicate records and gives real-time bed status ward-wise and patient-wise; a web client needs no installation on each PC; open-source software lowers cost; the design can grow to other hospitals or modules later."""),
    ("Provide a snapshot of the user interface that might be designed for the above system.", 5,
     [("A sketched main screen/ form, e.g. Admission and Bed Allotment screen or Bed Status dashboard: patient search/ID, patient details, ward type selection, list of free beds, buttons (Admit, Transfer, Discharge, Bill)", 3),
      ("Good UI features: menu/ tabs for modules, consistent layout, validation and messages, bed status colours (free/occupied), clear labels and readable layout", 2)],
     """A sketch of the "Admission and Bed Allotment" screen (with a menu bar for the modules):
Top menu/tabs: Patients | Admission | Beds & Wards | Equipment/Theatre | Billing | Reports | Logout (user: Nurse Pema).
Left panel - Patient: [Search by ID/Name/CID ____ (Search)]; Patient ID: P2012-0451; Name; Age/Sex; Address; Phone; Doctor; Date of visit; button (View history).
Right panel - Allot bed: Ward type [drop-down: General 10-bed / General 20-bed / Special single / Special double / Maternity / ICU]; Daily rate (shown automatically); Available beds table: Ward no. | Bed no. | Status (green = free, red = occupied); [x] Special ward requested - not free, admit to general ward and place on transfer list; Date of admission [calendar].
Buttons at the bottom: (Admit) (Transfer) (Discharge and Bill) (Clear) (Cancel); status bar messages such as "Bed G2-07 allotted to P2012-0451".
A second screen, the Bed Status dashboard, shows each ward as a grid of coloured bed boxes with counts of free/occupied beds, and the Billing screen lists itemised charges with a Total and a Print button. The design follows consistency, clear labels, validation (no admission to an occupied bed) and feedback messages."""),
])

C2 = """CASE STUDY 2: Network Design Project
You are interested in opening your own sports and hobby shop, Ghakyed Games, in a suburban area of Thimphu. You need to design and build a network and computing solution. You have done some initial planning and you will start with one shop at Olakha and one remote warehouse at Babesa (but you plan to add another shop across town, probably at Taba within one year). Your shop will sell new and used sports and gaming products. You have identified the following requirements for your network:
1. A computer network that will connect two office computers and one computer used for Point-of-Sale (POS) services. You also want one computer in the lobby/shop where patrons can research upcoming sports and gaming products. Eventually the two offices will need to connect into one cohesive network, sharing POS services and other critical company information. For now, you need to connect the Olakha shop and office computers and connect to one computer in the warehouse which is located at the end of the expressway (about two miles away) at Babesa.
2. To save money, you need to have a Voice over IP solution between the store and the warehouse to check with warehouse personnel regarding stock, etc. This VOIP solution must be an inexpensive solution and provide messaging, voice and voicemail capabilities.
3. The network must provide adequate security for all of the company communications and documents (especially sensitive sales documents).
4. The network must be fast and have additional capacity as the company grows.
5. Provide for centralized printing among the three computers in the office and be able to print invoices from the store to a remote printer in the warehouse.
6. Support the eventual addition of the other shop to the network.
7. Provide customers with a general information Web site and a secure Web site where clients can buy services, and products.
8. Provide for limited downtime (48 hour downtime maximum).
9. Provide for centralized management and control of the computers at the two locations (shop and warehouse), so that an off-site consultant can maintain the network.
10. Provide for long-term cost effectiveness.
11. Provide a suite of software tools for the employees to effectively communicate.
12. Low cost is a very important factor and should be a critical part of your network design.
Additional information:
1. The company does not have any equipment. Your plan should include a complete network and computer system that meets these requirements and future expansion plans.
2. The shop and warehouse locations are within a two mile radius of each other. The locations are within a suburban area that has current technological infrastructures and related technology offerings. The shop will need a simple sales system and print services for invoices."""
Q += case(GROUP_TAG, 2, T, C2, items=[
    ("Given the above requirements and information, submit a network design proposal. Complete your proposal including costs for computing equipment, network infrastructure, network servers, printers, and related hardware, software, and accessories. Include as much detail as possible as well as justification as to your selections. Diagram and explain your physical network and computer design as well as the logical network design (server installation, domain layout, etc.). As you are a small business, cost is a major factor and should be minimized.", 50,
     [("Requirements analysis and overall approach: small LAN at Olakha shop, small LAN at Babesa warehouse, linked over the internet by site-to-site VPN (cheaper than a leased line), scalable to Taba", 6),
      ("Physical design (diagram): ISP broadband at each site, router/firewall with VPN, managed switch (Gigabit, spare/ PoE ports), Cat6 cabling, Wi-Fi AP; devices: 2 office PCs, POS PC with receipt printer/ barcode scanner/ cash drawer, kiosk PC (isolated), warehouse PC, IP phones/ softphones, network printers at shop and warehouse, UPS", 10),
      ("Logical design: IP addressing per site (e.g. 192.168.10.0/24 Olakha, 192.168.20.0/24 Babesa, 192.168.30.0/24 Taba), VLANs (staff, POS, guest/kiosk, voice), DHCP/DNS, single domain/ directory (or cloud directory) with users/ groups/ policies, server roles (file, print, POS database, VPN), centralized print queues incl. remote warehouse printer", 10),
      ("Services: low-cost VoIP (cloud PBX/ Asterisk-FreePBX or softphones) with messaging and voicemail; websites hosted with a provider, e-commerce with HTTPS/TLS and payment gateway; communication suite (e-mail, chat, calendar - cloud office suite)", 6),
      ("Security, availability and management: firewall, VPN encryption, separate guest network, antivirus/ endpoint, access rights, backups (local + offsite/cloud), UPS, spare parts/ support contract to meet 48-hour downtime, remote management/ monitoring (RMM, remote desktop over VPN) for the off-site consultant", 8),
      ("Itemised cost estimate (hardware, software/ licences, ISP/ hosting, installation) with justification of low cost and long-term cost effectiveness, and expansion plan for the Taba shop", 10)],
     """1. Requirements summary and approach. Two sites now (Olakha shop with offices, Babesa warehouse about 2 miles away) and a third (Taba) within a year. Needs: secure data sharing and a shared POS, cheap VoIP between sites, central and remote printing, public and secure e-commerce websites, central remote management, at most 48 hours downtime, room to grow, and low cost. Because both sites are in an area with good broadband, the cheapest reliable design is a small switched LAN at each site joined over the internet by an encrypted site-to-site VPN (no leased line or own cabling between sites), with cloud/hosted services where they are cheaper than own servers. Adding Taba later only needs one more router/firewall, switch and VPN tunnel.
2. Physical design (diagram: Internet cloud in the middle; each site: ISP modem -> firewall/VPN router -> managed switch -> devices).
Olakha shop: business broadband (fibre/ADSL) from a local ISP; one small-business firewall/VPN router (e.g. pfSense on a small appliance, or a MikroTik/Ubiquiti/Cisco small-business router); one 24-port managed Gigabit switch with PoE (for IP phones and the Wi-Fi access point, with spare ports for growth); one Wi-Fi access point (staff SSID and an isolated guest SSID); Cat6 structured cabling with a small wall rack and patch panel; two office PCs; one POS PC with receipt printer, barcode scanner and cash drawer; one customer kiosk PC (locked-down browser, on the guest VLAN); one small server (or a NAS) for files, the POS database and print queues; one networked laser multifunction printer; 2-3 IP phones; UPS units for the rack, server and POS.
Babesa warehouse: broadband line; firewall/VPN router; 8-port managed PoE switch; one PC; one networked laser printer (for invoices printed from the shop); one IP phone; UPS.
3. Logical design. Addressing: Olakha 192.168.10.0/24, Babesa 192.168.20.0/24, Taba (future) 192.168.30.0/24, so routes across the VPN are simple. VLANs at Olakha: 10 staff/office, 20 POS, 30 voice, 40 guest/kiosk (guest has internet only, no access to company data). DHCP on each router with reservations for servers and printers; internal DNS. Directory/domain: one domain (e.g. ghakyed.local with Samba AD, or Windows Server Essentials, or a cloud directory such as Microsoft Entra/Google Workspace for small firms) with user accounts, groups (Sales, Office, Warehouse, Admin), group policies, password rules and file-share permissions; the domain controller/file server sits at Olakha and the warehouse joins over the VPN. Server roles: file shares (sales documents with restricted access), POS application database, print server (queues for the office printer and the remote warehouse printer, so the POS can print invoices to Babesa), backup target. VPN: IPsec (or WireGuard) site-to-site tunnel between the routers, always on, encrypting all inter-site traffic.
4. Services. VoIP: a low-cost hosted (cloud) PBX or a free Asterisk/FreePBX on the server, with SIP desk phones or free softphones; extensions at both sites call free over the VPN, with voicemail-to-e-mail and messaging; QoS on the voice VLAN. Websites: hosted by a web-hosting company (cheaper and more reliable than hosting in the shop), a general information site plus an e-commerce shop (e.g. WordPress/WooCommerce or a hosted e-commerce service) with an SSL/TLS certificate (HTTPS) and a local payment gateway; card data handled by the gateway, not stored by the shop. Communication suite: a cloud office suite (e-mail on the company domain, calendar, chat/video, shared documents), e.g. Google Workspace or Microsoft 365 Business, or free alternatives.
5. Security, availability and management. Firewall rules and VPN encryption; separate guest/kiosk VLAN; strong passwords and least-privilege share permissions; antivirus/endpoint protection on all PCs; automatic updates; encrypted backups every night to the NAS and weekly off-site/cloud backup; UPS at both sites; a spare switch and PC image kept, and a support agreement with a local vendor (next-business-day hardware replacement) so any failure is fixed within 48 hours; POS can work offline and sync later. Central management: the consultant connects securely over a remote-access VPN and manages all PCs with a remote monitoring and management tool or remote desktop and the directory's group policies; router and switch configurations are backed up.
6. Cost estimate (indicative, to be confirmed with local quotations):
- 5 desktop PCs (2 office, POS, kiosk, warehouse): about Nu. 45,000 each = Nu. 225,000
- POS peripherals (receipt printer, barcode scanner, cash drawer): Nu. 30,000
- Small server or NAS with 2 x 2 TB RAID 1: Nu. 80,000-120,000
- 2 network laser printers/MFPs: Nu. 50,000
- 2 firewall/VPN routers: Nu. 40,000; 24-port and 8-port managed PoE switches: Nu. 50,000; 1-2 Wi-Fi access points: Nu. 15,000
- Cabling, rack, patch panel and installation: Nu. 40,000
- 4 IP phones (or free softphones): Nu. 20,000; 3 UPS units: Nu. 30,000
- Software: operating systems with the PCs; open-source server/PBX/firewall software (no licence cost) or small-business licences; antivirus about Nu. 2,000 per PC per year; POS software and cloud office suite as monthly subscriptions
- Recurring: two broadband lines, web hosting and domain, SSL certificate, backup storage, support contract.
Total one-time cost roughly Nu. 0.6-0.7 million plus monthly running costs.
Justification: VPN over existing broadband avoids costly leased lines; cloud/hosted services (web, e-mail, VoIP) avoid buying and running more servers; open-source software reduces licences; managed switches with spare ports, a /24 per site and a domain design mean the Taba shop is added by copying the Olakha set-up and adding one VPN tunnel - giving long-term cost effectiveness and growth."""),
])
PATTERN = STANDARD
