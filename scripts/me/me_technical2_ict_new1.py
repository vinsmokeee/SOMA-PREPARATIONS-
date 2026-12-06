"""ME Technical Paper II (General Subject Knowledge), ICT group: NEW questions, batch 1.
Written by Claude (not from a real paper) to fill the bank for the ICT group of Paper II. 232 MCQs (Part I style, 1 mark each).
Every item is marked new, flagged for editors, and records no past-paper appearance (SOURCE year is None).
Topics are spread over 17 areas / 40+ sub-topics, choosing those the existing ICT questions cover least: number systems and
logic, hardware troubleshooting, C / Python / Java / OOP, algorithms, data structures, SQL, operating systems and Linux,
networking and subnetting, cryptography and security, web, software engineering, cloud, mobile and IoT, cyber ethics,
e-governance in Bhutan, IT project management and emerging technology.
Code outputs were run with gcc, python3, javac and node; SQL results with SQLite; subnet and crypto numbers with python3.
Bhutan facts (ICM Act 2018, BICMA, GovTech, BtCIRT, National Cybersecurity Strategy 2024-2029) were checked with web search
summaries only (official pages were not opened); sources are recorded in ai_review.issues. Please check before publishing.
"""
import json

BATCH = "ME Paper II (Technical, ICT): new questions, batch 1"
GROUP_TAG = "ictnew1"
PAPER = "me-technical-2"
SUBJECT = "general-subject-knowledge"
SUBJECT_GROUP = "ict"
MIN_WORDS = 0
ADDS_TO_PAPER = True
GROUP_TIMING = {"duration": 90, "reading": 15, "max_marks": 100}
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
PATTERN = [
    {"title": "Part I: Multiple choice questions", "type": "mcq", "count": 70, "marks_each": 1, "answer_any": None},
    {"title": "Part II: Short answer questions", "type": "short_answer", "count": 6, "marks_each": 5, "answer_any": None},
]
TOPIC = "ICT: general subject knowledge"
RUBRIC = [
    ("Content", "Correct facts, terms and reasoning; answers exactly what is asked.", 12),
    ("Explanation", "Explains clearly with examples, steps or a diagram description where useful.", 5),
    ("Expression", "Clear, concise and well-organised answer.", 3),
]
# (stem, options, correct letter, explanation, sources)
_DATA = json.loads(r'''[
  [
"Convert the hexadecimal value 2F into decimal. What is it?",
  [
"37",
"47",
"49",
"32"
],
"b",
"2 x 16 + 15 = 47.",
  []
],
  [
"What is the 8-bit two's complement representation of -13?",
  [
"10001101",
"11110010",
"10001100",
"11110011"
],
"d",
"13 = 00001101; invert to 11110010 and add 1 to get 11110011.",
  []
],
  [
"Which hexadecimal number is equal to binary 11010110?",
  [
"C6",
"D9",
"D6",
"B6"
],
"c",
"Group in fours: 1101 = D, 0110 = 6.",
  []
],
  [
"What is the range of numbers that can be stored in an 8-bit signed two's complement integer?",
  [
"-127 to +127",
"0 to 255",
"-256 to +255",
"-128 to +127"
],
"d",
"With n bits the range is -2^(n-1) to 2^(n-1) - 1, so -128 to 127.",
  []
],
  [
"Which is the Gray code equivalent of binary 1011?",
  [
"1110",
"1101",
"1010",
"1111"
],
"a",
"The top bit is copied; each next bit is the XOR of neighbouring binary bits: 1, 1^0 = 1, 0^1 = 1, 1^1 = 0.",
  []
],
  [
"What is the 8421 BCD representation of the decimal number 47?",
  [
"0010 1111",
"0100 1011",
"0100 0111",
"0011 0111"
],
"c",
"Each decimal digit is coded separately: 4 = 0100 and 7 = 0111.",
  []
],
  [
"For the 7-bit data 1011001, which parity bit makes the 8-bit word have EVEN parity?",
  [
"1",
"Both 0 and 1 give even parity",
"Neither works",
"0"
],
"d",
"The data already has four 1s (an even count), so the parity bit is 0.",
  []
],
  [
"The minimum number of parity bits r needed in a Hamming code for 7 data bits satisfies 2^r >= m + r + 1. What is r?",
  [
"4",
"3",
"5",
"2"
],
"a",
"r = 3 gives 8 < 11; r = 4 gives 16 >= 12, so 4 parity bits are needed.",
  []
],
  [
"Which single logic gate type can be used alone to build any other gate (a universal gate)?",
  [
"XOR",
"NAND",
"AND",
"XNOR"
],
"b",
"NAND (and NOR) can implement AND, OR and NOT, so they are universal.",
  []
],
  [
"How many inputs and outputs does a full adder circuit have?",
  [
"2 inputs and 2 outputs",
"3 inputs and 1 output",
"2 inputs and 3 outputs",
"3 inputs and 2 outputs"
],
"d",
"Inputs are A, B and carry-in; outputs are sum and carry-out.",
  []
],
  [
"In Linux, which option of the mkdir command creates all missing parent directories?",
  [
"-p",
"-r",
"-a",
"-m"
],
"a",
"mkdir -p path/to/dir creates the whole path and does not complain if it exists.",
  []
],
  [
"A 3-to-8 line decoder has how many input lines?",
  [
"8",
"3",
"5",
"2"
],
"b",
"A decoder with n inputs has 2^n outputs, so 3 inputs give 8 outputs.",
  []
],
  [
"In the IEEE 754 single-precision format, how many bits are used for the exponent?",
  [
"11",
"23",
"5",
"8"
],
"d",
"Single precision has 1 sign bit, 8 exponent bits and 23 fraction bits (32 total).",
  []
],
  [
"Which generation of computers is associated with the use of integrated circuits (ICs)?",
  [
"Third generation",
"First generation",
"Second generation",
"Fifth generation"
],
"a",
"Vacuum tubes, transistors and ICs belong to generations 1, 2 and 3 respectively.",
  []
],
  [
"Which software layer sits directly between application programs and the hardware, managing resources?",
  [
"Compiler",
"Word processor",
"Operating system",
"Web browser"
],
"c",
"The operating system manages CPU, memory, storage and I/O for applications.",
  []
],
  [
"Which register holds the address of the next instruction to be fetched by the CPU?",
  [
"Accumulator",
"Instruction register",
"Stack pointer",
"Program counter"
],
"d",
"The program counter points to the next instruction; the instruction register holds the current one.",
  []
],
  [
"Cache memory improves performance mainly because of the principle of",
  [
"virtual addressing",
"locality of reference",
"bus arbitration",
"interrupt handling"
],
"b",
"Programs tend to reuse recently used data and nearby addresses, so caching them speeds access.",
  []
],
  [
"Which memory type needs periodic refreshing to retain its data?",
  [
"SRAM",
"ROM",
"DRAM",
"Flash memory"
],
"c",
"DRAM stores bits as charge in capacitors that leak, so they must be refreshed.",
  []
],
  [
"What is the main advantage of DMA (direct memory access)?",
  [
"It makes the CPU clock faster",
"It increases the size of RAM",
"It encrypts data in transit",
"Data moves between I/O device and memory without CPU handling each byte"
],
"d",
"The DMA controller transfers blocks of data, leaving the CPU free for other work.",
  []
],
  [
"A CPU runs at 2 GHz. What is the duration of one clock cycle?",
  [
"0.5 ns",
"2 ns",
"5 ns",
"0.2 ns"
],
"a",
"Cycle time = 1 / (2 x 10^9) s = 0.5 ns.",
  []
],
  [
"In MS Excel, what does the formula =IF(B2>=50,\"Pass\",\"Fail\") return when B2 contains 49?",
  [
"Pass",
"49",
"Fail",
"FALSE"
],
"c",
"49 is not greater than or equal to 50, so the false branch \"Fail\" is returned.",
  []
],
  [
"Which function key combination is the standard shortcut for 'Paste' in most Windows applications?",
  [
"Ctrl + C",
"Ctrl + X",
"Ctrl + Z",
"Ctrl + V"
],
"d",
"Ctrl+V pastes; Ctrl+C copies, Ctrl+X cuts and Ctrl+Z undoes.",
  []
],
  [
"A computer shows the wrong date and time every time it is switched on after being unplugged. Which component is the most likely cause?",
  [
"A dead CMOS (BIOS) battery",
"A failed hard disk",
"A faulty graphics card",
"An overloaded power supply fan"
],
"a",
"The small coin-cell battery keeps the real-time clock and BIOS settings when power is off.",
  []
],
  [
"Two 1 TB disks are set up as RAID 1 (mirroring). What usable capacity is available?",
  [
"2 TB",
"0.5 TB",
"1 TB",
"1.5 TB"
],
"c",
"Mirroring stores identical copies, so usable space equals one disk.",
  []
],
  [
"Which command tests whether the TCP/IP stack of the local computer is working, by pinging itself?",
  [
"ping 255.255.255.255",
"ping 0.0.0.0",
"ping 169.254.0.1",
"ping 127.0.0.1"
],
"d",
"127.0.0.1 is the loopback address; a reply shows the local protocol stack is functional.",
  []
],
  [
"A PC powers on, fans spin, but there is no display and the monitor says 'No signal'. Which should be checked first?",
  [
"The video cable connection and input source",
"The operating-system licence",
"The keyboard layout",
"The printer driver"
],
"a",
"Simple cable and input-source problems are checked first before replacing parts.",
  []
],
  [
"Which tool reports a hard disk's health through its self-monitoring technology?",
  [
"BIOS beep code",
"S.M.A.R.T.",
"Task Scheduler",
"Device Manager shortcut"
],
"b",
"SMART data lets software warn about a disk that is likely to fail.",
  []
],
  [
"Which Windows boot option starts the system with only essential drivers, useful for removing a faulty driver or malware?",
  [
"Hibernate",
"Sleep mode",
"Fast startup",
"Safe Mode"
],
"d",
"Safe Mode loads a minimal set of drivers and services for troubleshooting.",
  []
],
  [
"A laser printer produces pages with vertical black streaks. What is the most probable cause?",
  [
"A dirty or damaged drum or toner cartridge",
"An incorrect IP address",
"Low RAM in the PC",
"A wrong paper size setting"
],
"a",
"Streaks repeated on every page usually come from a faulty drum or toner cartridge.",
  []
],
  [
"Which of the following is a non-volatile storage device with no moving parts?",
  [
"HDD",
"SSD",
"CD-ROM drive",
"Floppy drive"
],
"b",
"A solid-state drive stores data in flash memory chips.",
  []
],
  [
"Before opening a desktop computer to replace RAM, which safety step is most important?",
  [
"Disable the firewall",
"Format the hard disk",
"Update the antivirus",
"Disconnect power and discharge static electricity"
],
"d",
"Static discharge can damage chips, and power must be removed to prevent shock and damage.",
  []
],
  [
"The most common unit used to rate the capacity of an uninterruptible power supply (UPS) is",
  [
"VA (volt-amperes)",
"dpi",
"rpm",
"Gbps"
],
"a",
"UPS units are rated in VA or watts, which shows the load they can carry.",
  []
],
  [
"What is the output of the C statement printf(\"%d %d\", 7/2, -7/2); (C99 or later)?",
  [
"3 -4",
"3 -3",
"4 -3",
"3.5 -3.5"
],
"b",
"Integer division truncates towards zero: 7/2 = 3 and -7/2 = -3.",
  []
],
  [
"What is printed by printf(\"%d\", 5 > 3 > 1); in C?",
  [
"1",
"5",
"Compile-time error",
"0"
],
"d",
"5 > 3 is 1; then 1 > 1 is 0, because comparison operators associate from left to right.",
  []
],
  [
"What does the C code int a = 10, b = 6; printf(\"%d %d %d\", a & b, a | b, a ^ b); print?",
  [
"2 14 12",
"2 12 14",
"14 2 12",
"16 2 4"
],
"a",
"1010 & 0110 = 0010 (2); OR = 1110 (14); XOR = 1100 (12).",
  []
],
  [
"What is the value of the C expression ~5 on a machine with 32-bit two's complement integers?",
  [
"-5",
"-6",
"5",
"-4"
],
"b",
"~n = -(n+1), so ~5 = -6.",
  []
],
  [
"In C, a function contains static int c = 0; c++; return c; What is returned by the third call to this function?",
  [
"1",
"0",
"2",
"3"
],
"d",
"A static local variable keeps its value between calls, so the returns are 1, 2 and 3.",
  []
],
  [
"What is the output of printf(\"%.1f\", 5/2*2.0); in C?",
  [
"4.0",
"5.0",
"5.5",
"2.0"
],
"a",
"5/2 is integer division giving 2; 2 x 2.0 = 4.0.",
  []
],
  [
"What is the output of this C code? int x = 3; switch(x){ case 3: printf(\"A\"); case 4: printf(\"B\"); break; case 5: printf(\"C\"); }",
  [
"A",
"ABC",
"AB",
"B"
],
"c",
"There is no break after case 3, so execution falls through into case 4 and stops at its break.",
  []
],
  [
"What does this C loop print at the end? int i, c = 0; for (i = 1; i <= 10; i++) { if (i % 3 == 0) continue; if (i > 8) break; c++; } printf(\"%d %d\", c, i);",
  [
"7 10",
"6 9",
"7 11",
"6 10"
],
"d",
"c counts 1,2,4,5,7,8 = 6; i = 9 is skipped by continue and i = 10 triggers break.",
  []
],
  [
"In C, what is the result of the statement if (m = 5) printf(\"yes\"); when m was 0 before?",
  [
"It prints yes, because the assignment gives 5, which is true",
"It prints nothing, because m was 0",
"Compile-time error",
"It prints no"
],
"a",
"m = 5 is an assignment, not a comparison; its value 5 is non-zero, so the condition is true.",
  []
],
  [
"What does this C code print? unsigned char u = 255; u++; printf(\"%d\", u);",
  [
"256",
"255",
"0",
"-1"
],
"c",
"An unsigned char holds 0 to 255; incrementing 255 wraps around to 0.",
  []
],
  [
"What does this C code print? int n = 1234, r = 0; while (n) { r = r * 10 + n % 10; n /= 10; } printf(\"%d\", r);",
  [
"1234",
"10",
"1",
"4321"
],
"d",
"The loop extracts the last digit each time and builds the reversed number 4321.",
  []
],
  [
"Which header file must be included to use malloc() and free() in C?",
  [
"stdlib.h",
"stdio.h",
"string.h",
"math.h"
],
"a",
"Dynamic memory functions are declared in stdlib.h.",
  []
],
  [
"What does len({1, 2, 2, 3}) return in Python?",
  [
"4",
"2",
"3",
"Error"
],
"c",
"A set keeps unique elements only, so {1, 2, 3} has length 3.",
  []
],
  [
"In Python, the expression 2 ** 3 ** 2 evaluates to",
  [
"64",
"36",
"256",
"512"
],
"d",
"The ** operator is right-associative: 3 ** 2 = 9, then 2 ** 9 = 512.",
  []
],
  [
"Which list does the Python slice [1, 2, 3, 4, 5][1:4] give?",
  [
"[1, 2, 3, 4]",
"[2, 3, 4]",
"[2, 3, 4, 5]",
"[1, 2, 3]"
],
"b",
"A slice from index 1 up to but not including 4 gives 2, 3, 4.",
  []
],
  [
"Which list does the Python comprehension [x * x for x in range(4)] create?",
  [
"[1, 4, 9, 16]",
"[0, 1, 4, 9, 16]",
"[0, 1, 4, 9]",
"[0, 2, 4, 6]"
],
"c",
"range(4) gives 0, 1, 2, 3, whose squares are 0, 1, 4, 9.",
  []
],
  [
"What does list(range(2, 10, 3)) produce in Python?",
  [
"[2, 5, 8, 11]",
"[3, 6, 9]",
"[2, 4, 6, 8]",
"[2, 5, 8]"
],
"d",
"It starts at 2 and adds 3 each time while the value is less than 10.",
  []
],
  [
"In Python, x = [1, 2, 3]; y = x; y.append(4); print(x). What is printed?",
  [
"[1, 2, 3]",
"[1, 2, 3, 4]",
"[4]",
"Error"
],
"b",
"y and x refer to the same list object, so a change through y is visible through x.",
  []
],
  [
"What does print(\"abcdef\"[1:5:2]) display in Python?",
  [
"bcde",
"ace",
"bd",
"bdf"
],
"c",
"Indexes 1 and 3 are taken (step 2, stopping before 5), giving 'b' and 'd'.",
  []
],
  [
"What is the result of 0.1 + 0.2 == 0.3 in Python?",
  [
"False",
"True",
"Error",
"None"
],
"a",
"Binary floating point cannot store these decimals exactly; the sum is 0.30000000000000004.",
  []
],
  [
"Which Python data type is immutable?",
  [
"list",
"tuple",
"dict",
"set"
],
"b",
"Tuples cannot be changed after creation; lists, dictionaries and sets can.",
  []
],
  [
"What does {'a': 1}.get('b', 0) return in Python?",
  [
"None",
"KeyError",
"0",
"1"
],
"c",
"get() returns the supplied default value when the key is missing.",
  []
],
  [
"What is the result of round(2.5) in Python 3?",
  [
"2",
"3",
"2.5",
"2.0"
],
"a",
"Python 3 rounds halves to the nearest even integer (banker's rounding), so 2.5 becomes 2.",
  []
],
  [
"What does the Java statement System.out.println(\"10\" + 20 + 30) display?",
  [
"60",
"102030",
"1050",
"3030"
],
"b",
"Because the first operand is a String, each + concatenates: \"10\" + \"20\" + \"30\".",
  []
],
  [
"Predict the output in Java when 10 + 20 + \"30\" is passed to System.out.println.",
  [
"102030",
"60",
"3030",
"1020"
],
"c",
"10 + 20 is added first to give 30, then concatenated with \"30\".",
  []
],
  [
"In Java, what is the default value of an uninitialised int instance variable?",
  [
"0",
"null",
"-1",
"Undefined"
],
"a",
"Instance (field) variables of numeric types default to 0; local variables have no default.",
  []
],
  [
"In Java, class B extends A and overrides who(); A's method hi() calls who(). What does new B().hi() execute?",
  [
"A's version of who()",
"B's version of who()",
"Neither, it gives a compile error",
"Both versions"
],
"b",
"Method calls are resolved at run time by the actual object type (runtime polymorphism).",
  []
],
  [
"What is the main difference between method overloading and method overriding in Java?",
  [
"Overloading needs inheritance; overriding does not",
"Overloading changes the return type only; overriding changes the name",
"There is no difference",
"Overloading uses the same name with different parameters in one class; overriding redefines an inherited method in a subclass"
],
"d",
"Overloading is compile-time polymorphism; overriding is run-time polymorphism.",
  []
],
  [
"Which of the following cannot be instantiated directly in Java?",
  [
"An abstract class",
"A final class",
"A concrete class",
"A static nested class"
],
"a",
"An abstract class may have abstract methods, so objects can only be created from concrete subclasses.",
  []
],
  [
"Java does not support multiple inheritance of classes, but a class can implement multiple",
  [
"packages",
"interfaces",
"constructors",
"static blocks"
],
"b",
"A class may implement several interfaces, which provides a form of multiple inheritance of type.",
  []
],
  [
"In object-oriented programming, wrapping data and the methods that work on it in one unit, and hiding the internal details, is called",
  [
"polymorphism",
"recursion",
"abstraction only",
"encapsulation"
],
"d",
"Encapsulation bundles data with methods and restricts direct access using access modifiers.",
  []
],
  [
"What is the purpose of a constructor in a class?",
  [
"To initialise a new object when it is created",
"To destroy an object",
"To define a static method",
"To import a package"
],
"a",
"A constructor has the class name, no return type, and runs when an object is created.",
  []
],
  [
"In Python, which special method is the constructor of a class?",
  [
"__new_class__",
"__start__",
"__init__",
"__main__"
],
"c",
"__init__ is called to initialise a newly created object.",
  []
],
  [
"A subclass that inherits from one parent class which itself inherits from another is an example of",
  [
"hierarchical inheritance",
"multiple inheritance",
"hybrid inheritance",
"multilevel inheritance"
],
"d",
"A chain grandparent - parent - child is multilevel inheritance.",
  []
],
  [
"What is the greatest common divisor of 48 and 18, as found by Euclid's algorithm?",
  [
"6",
"3",
"9",
"12"
],
"a",
"gcd(48,18) = gcd(18,12) = gcd(12,6) = gcd(6,0) = 6.",
  []
],
  [
"How many moves are needed to solve the Tower of Hanoi puzzle with 4 disks?",
  [
"8",
"16",
"15",
"31"
],
"c",
"The minimum is 2^n - 1 = 15.",
  []
],
  [
"After one full pass of bubble sort (left to right) on the list 5, 1, 4, 2, what is the list?",
  [
"1, 2, 4, 5",
"5, 1, 2, 4",
"1, 5, 4, 2",
"1, 4, 2, 5"
],
"d",
"The largest element 5 bubbles to the end; others shift to 1, 4, 2.",
  []
],
  [
"The time complexity of the code for (i = 1; i < n; i = i * 2) { ... } is",
  [
"O(log n)",
"O(n)",
"O(n^2)",
"O(n log n)"
],
"a",
"i doubles each time, so the loop runs about log2(n) times.",
  []
],
  [
"Dijkstra's shortest path algorithm is an example of which design technique?",
  [
"Backtracking",
"Divide and conquer",
"Greedy method",
"Brute force"
],
"c",
"At each step it picks the nearest unvisited vertex, a greedy choice.",
  []
],
  [
"Memoisation in dynamic programming helps mainly by",
  [
"reducing the number of variables",
"sorting the input",
"removing recursion base cases",
"avoiding repeated computation of the same sub-problems"
],
"d",
"Results of sub-problems are stored and reused instead of being recomputed.",
  []
],
  [
"In a flowchart, which shape is used for a decision (yes/no) step?",
  [
"Rectangle",
"Diamond",
"Parallelogram",
"Oval"
],
"b",
"Diamonds represent decisions; rectangles are processes, parallelograms input/output, ovals start/stop.",
  []
],
  [
"How many edges does a minimum spanning tree of a connected graph with 8 vertices contain?",
  [
"8",
"6",
"7",
"9"
],
"c",
"A spanning tree on n vertices has n - 1 edges.",
  []
],
  [
"The best-case time complexity of bubble sort with an early-exit check (stop if no swap in a pass) is",
  [
"O(n^2)",
"O(log n)",
"O(1)",
"O(n)"
],
"d",
"On an already sorted list one pass finds no swaps and stops.",
  []
],
  [
"Which property of an algorithm requires that it must stop after a finite number of steps?",
  [
"Definiteness",
"Finiteness",
"Generality",
"Portability"
],
"b",
"An algorithm must terminate; finiteness is one of Knuth's standard properties.",
  []
],
  [
"A full binary tree has 15 nodes. How many of them are leaf nodes?",
  [
"7",
"9",
"8",
"6"
],
"c",
"In a full binary tree leaves = (n + 1) / 2 = 8.",
  []
],
  [
"What is the maximum number of nodes in a binary tree of height 4, taking the height of a single root node as 0?",
  [
"15",
"32",
"16",
"31"
],
"d",
"The maximum is 2^(h+1) - 1 = 31.",
  []
],
  [
"The keys 50, 30, 70, 20, 40 are inserted in this order into an empty binary search tree. What is the preorder traversal?",
  [
"20 30 40 50 70",
"20 40 30 70 50",
"50 30 70 20 40",
"50 30 20 40 70"
],
"d",
"The root is 50; left subtree 30 (20, 40); right subtree 70. Preorder is root, left, right.",
  []
],
  [
"An empty queue receives enqueue(1), enqueue(2), enqueue(3), dequeue(), enqueue(4), dequeue(). Which element is now at the front?",
  [
"3",
"1",
"2",
"4"
],
"a",
"Items leave in FIFO order: 1 and 2 are removed, leaving 3 then 4.",
  []
],
  [
"Push 1, 2, 3 on an empty stack, then pop, push 4, pop, pop. Which element is now on top?",
  [
"2",
"1",
"3",
"4"
],
"b",
"Pops remove 3, then 4, then 2, leaving 1 on top.",
  []
],
  [
"The space required to store a graph with V vertices as an adjacency matrix is",
  [
"O(V)",
"O(E)",
"O(V + E)",
"O(V^2)"
],
"d",
"The matrix has V x V entries regardless of the number of edges.",
  []
],
  [
"In a min-heap stored in an array with 1-based indexing, where are the children of the node at index 3?",
  [
"Indexes 4 and 5",
"Indexes 6 and 7",
"Indexes 5 and 6",
"Indexes 3 and 4"
],
"b",
"Children of i are 2i and 2i + 1.",
  []
],
  [
"Inserting a new node at the head of a singly linked list takes",
  [
"O(n) time",
"O(log n) time",
"O(1) time",
"O(n^2) time"
],
"c",
"Only the new node's pointer and the head pointer change.",
  []
],
  [
"In the worst case, searching a binary search tree with n nodes takes",
  [
"O(n)",
"O(log n)",
"O(1)",
"O(n log n)"
],
"a",
"A skewed tree (e.g., keys inserted in sorted order) is like a linked list.",
  []
],
  [
"In a binary search tree, which traversal visits the keys in ascending order?",
  [
"Preorder",
"Inorder",
"Postorder",
"Level order"
],
"b",
"Left, node, right visits smaller keys first.",
  []
],
  [
"A circular queue is preferred over a simple array queue because it",
  [
"uses less code",
"allows random access",
"reuses freed space at the front of the array",
"removes the need for a front pointer"
],
"c",
"Wrapping around the array lets space freed by dequeues be reused.",
  []
],
  [
"Count the employees with a missing salary: what does SELECT COUNT(*) FROM EMP WHERE sal IS NULL give? Data: Table EMP(id, name, dept, sal) has the rows (1, Karma, IT, 40), (2, Sonam, HR, 30), (3, Pema, IT, 50), (4, Dorji, HR, NULL), (5, Tashi, FIN, 20).",
  [
"0",
"2",
"5",
"1"
],
"d",
"Only Dorji has a NULL salary.",
  []
],
  [
"Which dept values are returned by SELECT dept FROM EMP GROUP BY dept HAVING SUM(sal) > 50? Data: Table EMP(id, name, dept, sal) has the rows (1, Karma, IT, 40), (2, Sonam, HR, 30), (3, Pema, IT, 50), (4, Dorji, HR, NULL), (5, Tashi, FIN, 20).",
  [
"IT and HR",
"IT only",
"HR and FIN",
"All three"
],
"b",
"SUM by dept is IT 90, HR 30, FIN 20, so only IT exceeds 50.",
  []
],
  [
"How many names does SELECT name FROM EMP WHERE sal BETWEEN 30 AND 40 return? Data: Table EMP(id, name, dept, sal) has the rows (1, Karma, IT, 40), (2, Sonam, HR, 30), (3, Pema, IT, 50), (4, Dorji, HR, NULL), (5, Tashi, FIN, 20).",
  [
"1",
"3",
"2",
"4"
],
"c",
"BETWEEN is inclusive: Karma (40) and Sonam (30).",
  []
],
  [
"Which employee names match the pattern in SELECT name FROM EMP WHERE name LIKE '_a%'? Data: Table EMP(id, name, dept, sal) has the rows (1, Karma, IT, 40), (2, Sonam, HR, 30), (3, Pema, IT, 50), (4, Dorji, HR, NULL), (5, Tashi, FIN, 20).",
  [
"Karma and Pema",
"Pema only",
"Sonam and Dorji",
"Karma and Tashi"
],
"d",
"'_a%' needs 'a' as the second letter: K-a-rma and T-a-shi.",
  []
],
  [
"How many records are produced when EMP is inner-joined with DEPT on dept = d? Data: Table EMP(id, name, dept, sal) has the rows (1, Karma, IT, 40), (2, Sonam, HR, 30), (3, Pema, IT, 50), (4, Dorji, HR, NULL), (5, Tashi, FIN, 20). Table DEPT(d, loc) has the rows (IT, Thimphu), (HR, Paro), (LEG, Punakha).",
  [
"5",
"4",
"3",
"15"
],
"b",
"Karma, Pema (IT) and Sonam, Dorji (HR) match; Tashi's FIN has no department row.",
  []
],
  [
"If EMP is left-joined to DEPT on dept = d, how many records come out? Data: Table EMP(id, name, dept, sal) has the rows (1, Karma, IT, 40), (2, Sonam, HR, 30), (3, Pema, IT, 50), (4, Dorji, HR, NULL), (5, Tashi, FIN, 20). Table DEPT(d, loc) has the rows (IT, Thimphu), (HR, Paro), (LEG, Punakha).",
  [
"4",
"3",
"5",
"8"
],
"c",
"All 5 employee rows are kept; Tashi gets NULLs from DEPT.",
  []
],
  [
"Which department is returned by SELECT d.d FROM DEPT d LEFT JOIN EMP e ON e.dept = d.d WHERE e.id IS NULL? Data: Table EMP(id, name, dept, sal) has the rows (1, Karma, IT, 40), (2, Sonam, HR, 30), (3, Pema, IT, 50), (4, Dorji, HR, NULL), (5, Tashi, FIN, 20). Table DEPT(d, loc) has the rows (IT, Thimphu), (HR, Paro), (LEG, Punakha).",
  [
"FIN",
"HR",
"IT",
"LEG"
],
"d",
"LEG has no employees, so its joined EMP columns are NULL.",
  []
],
  [
"Which SQL command is a DDL (data definition language) command?",
  [
"INSERT",
"CREATE",
"SELECT",
"GRANT"
],
"b",
"CREATE, ALTER and DROP define structure; INSERT/UPDATE/DELETE are DML; GRANT is DCL.",
  []
],
  [
"Which SQL command is a TCL (transaction control) command?",
  [
"DROP",
"UPDATE",
"ROLLBACK",
"REVOKE"
],
"c",
"COMMIT, ROLLBACK and SAVEPOINT control transactions.",
  []
],
  [
"In the ACID properties, 'A' (atomicity) means",
  [
"a transaction runs in isolation",
"committed data survives failures",
"data obeys all constraints",
"a transaction is executed completely or not at all"
],
"d",
"Atomicity is all-or-nothing: partial effects are undone.",
  []
],
  [
"A relation is in BCNF if, for every non-trivial functional dependency X -> Y,",
  [
"X is a super key",
"Y is a prime attribute",
"X is a single attribute",
"Y is a candidate key only"
],
"a",
"BCNF is stricter than 3NF: every determinant must be a super key.",
  []
],
  [
"What is the difference between UNION and UNION ALL in SQL?",
  [
"UNION keeps duplicates; UNION ALL removes them",
"UNION works on one table only",
"UNION removes duplicate rows; UNION ALL keeps them",
"UNION ALL sorts the result"
],
"c",
"UNION eliminates duplicates (and may sort); UNION ALL returns every row.",
  []
],
  [
"In the ER model, a student can enrol in many courses and a course has many students. This relationship is",
  [
"many-to-many",
"one-to-one",
"one-to-many",
"many-to-one"
],
"a",
"Both sides can have many instances; it needs a junction table in the relational schema.",
  []
],
  [
"A database view is",
  [
"a copy of the table on disk",
"a virtual table defined by a query",
"a backup file",
"an index on all columns"
],
"b",
"A view stores a query, not data, and shows its result like a table.",
  []
],
  [
"A trigger in a database is",
  [
"a command to start the server",
"a type of join",
"a backup schedule",
"code that runs automatically when an INSERT, UPDATE or DELETE event occurs"
],
"d",
"Triggers fire automatically on data-modifying events.",
  []
],
  [
"Which key constraint allows NULL values but still requires non-null values to be unique?",
  [
"UNIQUE",
"PRIMARY KEY",
"FOREIGN KEY with NOT NULL",
"CHECK"
],
"a",
"A primary key cannot be NULL; a UNIQUE constraint can (in most DBMSs) accept NULLs.",
  []
],
  [
"In the CAP theorem, a distributed system cannot guarantee all three of",
  [
"confidentiality, authenticity and privacy",
"consistency, availability and partition tolerance",
"capacity, access and performance",
"concurrency, atomicity and persistence"
],
"b",
"During a network partition one must choose between consistency and availability.",
  []
],
  [
"Which of the following is NOT one of the four necessary conditions for deadlock?",
  [
"Mutual exclusion",
"Hold and wait",
"Circular wait",
"Preemption"
],
"d",
"The conditions are mutual exclusion, hold and wait, no preemption and circular wait.",
  []
],
  [
"In round-robin scheduling, if the time quantum is made extremely large, the algorithm behaves like",
  [
"FCFS",
"SJF",
"priority scheduling",
"multilevel feedback queue"
],
"a",
"With a very large quantum every process finishes in its first turn, which is FCFS.",
  []
],
  [
"Thrashing in an operating system occurs when",
  [
"the CPU is overheated",
"the system spends more time swapping pages than executing processes",
"a process is waiting for I/O only",
"the disk is full"
],
"b",
"Too little memory causes constant page faults and little useful work.",
  []
],
  [
"Which Linux command shows the permissions, owner and size of files in the current directory in long format?",
  [
"pwd",
"cd -l",
"cat -l",
"ls -l"
],
"d",
"ls -l prints a long listing including permission bits.",
  []
],
  [
"In Linux, what do the permissions set by chmod 754 file mean?",
  [
"Owner rwx, group r-x, others r--",
"Owner rwx, group rwx, others r--",
"Owner r-x, group rwx, others r--",
"Owner rw-, group r-x, others r-x"
],
"a",
"7 = rwx, 5 = r-x, 4 = r-- for owner, group and others.",
  []
],
  [
"Which Linux command searches for a text pattern inside files?",
  [
"chmod",
"grep",
"ps",
"mkdir"
],
"b",
"grep prints lines that match the given pattern.",
  []
],
  [
"In a Linux shell, what does the command ls | wc -l do?",
  [
"Lists only large files",
"Writes the listing to a file named wc",
"Counts the lines of output of ls, i.e. the number of listed entries",
"Deletes the listed files"
],
"c",
"The pipe sends the output of ls as input to wc -l, which counts lines.",
  []
],
  [
"Which Linux command displays the free and used space of mounted file systems?",
  [
"df -h",
"du -f",
"top",
"free /disk"
],
"a",
"df reports file-system disk space; -h gives human-readable sizes.",
  []
],
  [
"Which Linux utility shows a snapshot of the running processes?",
  [
"ls",
"ps",
"cp",
"touch"
],
"b",
"ps shows process information; top shows it live.",
  []
],
  [
"Which file system is the default for modern versions of Microsoft Windows?",
  [
"ext4",
"HFS+",
"NTFS",
"FAT12"
],
"c",
"NTFS supports large files, permissions, journaling and encryption.",
  []
],
  [
"What does the 'kernel' of an operating system do?",
  [
"Manages the hardware resources and provides core services to other software",
"Draws the desktop icons only",
"Compiles programs",
"Stores user documents"
],
"a",
"The kernel is the core that controls CPU, memory and devices.",
  []
],
  [
"A page fault occurs when",
  [
"the CPU clock stops",
"a process accesses a page that is not currently in main memory",
"a disk sector is damaged",
"a file is deleted"
],
"b",
"The OS must then load the page from secondary storage.",
  []
],
  [
"Belady's anomaly is the observation that, with the FIFO page-replacement algorithm,",
  [
"page faults always fall with more frames",
"FIFO is the optimal algorithm",
"more page frames can sometimes cause more page faults",
"frames can never be increased"
],
"c",
"FIFO can show an increase in faults when frames are added, unlike LRU.",
  []
],
  [
"Which Linux command changes the owner of a file?",
  [
"chown",
"chmod",
"chgrp -o",
"passwd"
],
"a",
"chown changes the owner (and optionally the group) of files.",
  []
],
  [
"Who created the original Linux kernel in 1991?",
  [
"Richard Stallman",
"Linus Torvalds",
"Dennis Ritchie",
"Ken Thompson"
],
"b",
"Linus Torvalds released the first Linux kernel; GNU tools came from Stallman's project.",
  []
],
  [
"What is the network address of the host 172.16.37.200/20?",
  [
"172.16.37.0",
"172.16.0.0",
"172.16.32.0",
"172.16.36.0"
],
"c",
"A /20 mask is 255.255.240.0; 37 AND 240 = 32, so the network is 172.16.32.0.",
  []
],
  [
"What is the broadcast address of the subnet to which 10.1.1.77/28 belongs?",
  [
"10.1.1.78",
"10.1.1.95",
"10.1.1.255",
"10.1.1.79"
],
"d",
"A /28 has blocks of 16: 64 to 79, so the broadcast address is 10.1.1.79.",
  []
],
  [
"A Class C network 192.168.1.0/24 is divided into equal subnets by borrowing 3 bits. How many subnets and usable hosts per subnet result?",
  [
"8 subnets, 32 hosts each",
"6 subnets, 30 hosts each",
"8 subnets, 30 hosts each",
"3 subnets, 62 hosts each"
],
"c",
"Mask /27 gives 2^3 = 8 subnets with 2^5 - 2 = 30 usable hosts.",
  []
],
  [
"To which subnet does the host 192.168.5.77/27 belong?",
  [
"192.168.5.32/27",
"192.168.5.0/27",
"192.168.5.96/27",
"192.168.5.64/27"
],
"d",
"A /27 has blocks of 32: 64 to 95 contains .77.",
  []
],
  [
"What is the minimum prefix length that supports at least 50 usable hosts in one subnet?",
  [
"/26",
"/27",
"/25",
"/28"
],
"a",
"50 hosts + 2 needs 52 addresses, so 6 host bits (64 addresses) are needed: /26.",
  []
],
  [
"A host with no DHCP reply may assign itself an address in which range?",
  [
"127.0.0.0/8",
"224.0.0.0/4",
"192.0.0.0/8",
"169.254.0.0/16 (APIPA)"
],
"d",
"Automatic Private IP Addressing uses 169.254.x.x for link-local configuration.",
  []
],
  [
"Which protocol is used to find the MAC address that corresponds to a known IPv4 address on the local network?",
  [
"ARP",
"DNS",
"ICMP",
"DHCP"
],
"a",
"The Address Resolution Protocol maps an IP address to a hardware address.",
  []
],
  [
"The four-step process by which a DHCP client obtains an address is, in order,",
  [
"Request, Offer, Discover, Acknowledge",
"Discover, Offer, Request, Acknowledge",
"Offer, Discover, Acknowledge, Request",
"Discover, Request, Offer, Acknowledge"
],
"b",
"DORA: DHCPDISCOVER, DHCPOFFER, DHCPREQUEST, DHCPACK.",
  []
],
  [
"The TCP three-way handshake consists of which sequence?",
  [
"ACK, SYN, SYN-ACK",
"SYN, ACK, FIN",
"SYN, SYN-ACK, ACK",
"SYN, FIN, ACK"
],
"c",
"The client sends SYN, the server replies SYN-ACK, and the client ends with ACK.",
  []
],
  [
"Which well-known port number does the DNS service use?",
  [
"53",
"25",
"110",
"443"
],
"a",
"DNS uses port 53 (UDP for queries, TCP for large transfers).",
  []
],
  [
"Which well-known port is used by SMTP for sending mail between mail servers?",
  [
"110",
"25",
"143",
"3389"
],
"b",
"SMTP uses port 25; POP3 uses 110, IMAP 143 and RDP 3389.",
  []
],
  [
"An IPv6 address of a host is stored in a DNS zone using which resource record type?",
  [
"A",
"MX",
"CNAME",
"AAAA"
],
"d",
"AAAA is for IPv6, A for IPv4, MX for mail servers and CNAME for aliases.",
  []
],
  [
"Which HTTP status code means 'Moved Permanently'?",
  [
"200",
"301",
"404",
"500"
],
"b",
"301 tells clients the resource has a new permanent URL.",
  []
],
  [
"Which HTTP status code means the client is not allowed to access the resource even though it may be authenticated?",
  [
"401",
"404",
"403",
"502"
],
"c",
"403 Forbidden is about permission; 401 means authentication is missing or invalid.",
  []
],
  [
"A 100 Mbps link carries a 1000-byte packet. What is the transmission delay (ignore propagation)?",
  [
"0.8 ms",
"8 ms",
"0.008 ms",
"0.08 ms"
],
"d",
"1000 x 8 = 8000 bits divided by 10^8 bits per second = 0.08 ms.",
  []
],
  [
"A noiseless channel of 3 kHz bandwidth carries a signal with 4 voltage levels. By the Nyquist formula, what is the maximum bit rate?",
  [
"12,000 bps",
"6,000 bps",
"3,000 bps",
"24,000 bps"
],
"a",
"2 x B x log2(L) = 2 x 3000 x 2 = 12,000 bps.",
  []
],
  [
"Which routing protocol uses hop count as its metric and treats 16 hops as unreachable?",
  [
"OSPF",
"BGP",
"RIP",
"EIGRP"
],
"c",
"RIP counts hops; the maximum usable is 15.",
  []
],
  [
"OSPF is a link-state routing protocol that computes shortest paths using",
  [
"Bellman-Ford algorithm",
"Kruskal's algorithm",
"Prim's algorithm",
"Dijkstra's algorithm"
],
"d",
"Each router builds the link-state database and runs the SPF (Dijkstra) algorithm.",
  []
],
  [
"Which protocol is used to exchange routing information between different autonomous systems on the Internet?",
  [
"BGP",
"RIP",
"OSPF",
"ARP"
],
"a",
"The Border Gateway Protocol is the inter-domain routing protocol.",
  []
],
  [
"Which field in the IP header prevents packets from looping forever in the network?",
  [
"Checksum",
"TTL (time to live)",
"Protocol",
"Fragment offset"
],
"b",
"TTL is decreased by one at each router; the packet is dropped at zero.",
  []
],
  [
"A layer-2 switch builds its forwarding table by",
  [
"reading IP routing tables",
"querying a DNS server",
"broadcasting every frame always",
"learning source MAC addresses from incoming frames"
],
"d",
"It records which port each source MAC address was seen on.",
  []
],
  [
"What is the purpose of a VLAN?",
  [
"To logically separate a network into broadcast domains on the same switch",
"To increase the speed of cables",
"To translate private to public addresses",
"To encrypt web traffic"
],
"a",
"VLANs divide a switched LAN into separate logical networks.",
  []
],
  [
"Which access method is used by Wi-Fi (IEEE 802.11) to avoid collisions?",
  [
"CSMA/CD",
"CSMA/CA",
"Token passing",
"Polling only"
],
"b",
"Wireless stations cannot detect collisions, so they try to avoid them with CSMA/CA.",
  []
],
  [
"NAT (network address translation) on a home router allows",
  [
"faster fibre links",
"many private hosts to share one public IP address",
"domain names to be resolved",
"e-mail to be encrypted"
],
"b",
"NAT maps private addresses and ports to a public address.",
  []
],
  [
"Which protocol carries error and diagnostic messages such as 'destination unreachable' and is used by ping?",
  [
"TCP",
"ARP",
"ICMP",
"SNMP"
],
"c",
"ICMP echo request and reply messages are what ping uses.",
  []
],
  [
"HTTP/3 runs over which transport protocol?",
  [
"TCP",
"SCTP",
"ICMP",
"QUIC, which is built on UDP"
],
"d",
"HTTP/3 uses QUIC over UDP to reduce connection delays.",
  []
],
  [
"Which topology fails entirely if the central device (hub or switch) fails?",
  [
"Star",
"Mesh",
"Ring with dual links",
"Tree with redundancy"
],
"a",
"In a star topology all nodes connect through one central device.",
  []
],
  [
"In an RSA toy example with p = 3, q = 11 and e = 7, the private key d is",
  [
"7",
"13",
"3",
"20"
],
"c",
"n = 33, phi = 20; d is the inverse of 7 modulo 20, and 7 x 3 = 21 which is 1 mod 20.",
  []
],
  [
"With the RSA toy key n = 33, e = 7, what is the ciphertext of plaintext m = 2?",
  [
"14",
"2",
"11",
"29"
],
"d",
"2^7 = 128, and 128 mod 33 = 29.",
  []
],
  [
"Which key does a sender use to create a digital signature?",
  [
"The sender's private key",
"The receiver's private key",
"The sender's public key",
"The receiver's public key"
],
"a",
"Only the signer's private key can create a signature that others verify with the public key.",
  []
],
  [
"The Diffie-Hellman protocol is used for",
  [
"compressing files",
"hashing passwords",
"agreeing on a shared secret key over an insecure channel",
"scanning ports"
],
"c",
"The two parties compute the same secret without ever sending it.",
  []
],
  [
"What is the block size of the AES cipher?",
  [
"64 bits",
"56 bits",
"256 bits",
"128 bits"
],
"d",
"AES works on 128-bit blocks, with key sizes of 128, 192 or 256 bits.",
  [
"Source: NIST FIPS 197, Advanced Encryption Standard https://csrc.nist.gov/pubs/fips/197/final"
]
],
  [
"Which of these is an asymmetric encryption algorithm?",
  [
"RSA",
"AES",
"DES",
"RC4"
],
"a",
"RSA uses a public/private key pair; the others use a single shared key.",
  []
],
  [
"Adding a random 'salt' to a password before hashing mainly protects against",
  [
"denial of service",
"precomputed rainbow-table attacks",
"packet sniffing",
"screen glare"
],
"b",
"A unique salt makes identical passwords hash differently and breaks precomputed tables.",
  []
],
  [
"In a cross-site scripting (XSS) attack, the attacker mainly",
  [
"floods a server with packets",
"guesses passwords by brute force",
"steals the hard disk",
"injects malicious script that runs in other users' browsers"
],
"d",
"XSS inserts script into pages that victims view.",
  []
],
  [
"An attack where the attacker secretly sits between two communicating parties and can read or alter messages is called",
  [
"man-in-the-middle",
"brute force",
"phishing",
"watering hole only"
],
"a",
"The attacker relays and may modify traffic between the victims.",
  []
],
  [
"An IPS differs from an IDS because an IPS",
  [
"only logs traffic",
"can actively block detected malicious traffic",
"stores backups",
"assigns IP addresses"
],
"b",
"An intrusion prevention system sits in line and acts; an intrusion detection system only alerts.",
  []
],
  [
"A 'zero-day' vulnerability is one that",
  [
"has been patched for zero days",
"affects only zero-length files",
"needs zero privileges",
"is unknown to the vendor and has no patch yet"
],
"d",
"Attackers can exploit it before a fix exists.",
  []
],
  [
"What is the usual minimum recommended RSA key length for secure use today?",
  [
"256 bits",
"2048 bits",
"512 bits",
"64 bits"
],
"b",
"512-bit and 1024-bit RSA keys are considered weak; 2048 bits or more is recommended.",
  [
"Source: NIST SP 800-57 Part 1 Rev. 5, Recommendation for Key Management https://csrc.nist.gov/pubs/sp/800/57/pt1/r5/final"
]
],
  [
"The 'padlock' in a browser's address bar for an https site indicates that",
  [
"the site is guaranteed free from malware",
"the site is government-owned",
"the connection is encrypted with TLS, not that the site is trustworthy",
"the page is stored offline"
],
"c",
"TLS protects data in transit; it does not prove the site's intentions.",
  []
],
  [
"Which wireless security standard uses the Simultaneous Authentication of Equals (SAE) handshake instead of a pre-shared key exchange?",
  [
"WEP",
"WPA",
"WPS",
"WPA3"
],
"d",
"WPA3-Personal replaces the PSK handshake with SAE to resist offline guessing.",
  []
],
  [
"What value does the JavaScript expression \"5\" - 3 produce?",
  [
"53",
"2",
"NaN",
"\"2\""
],
"b",
"The minus operator converts the string to a number, giving the number 2.",
  []
],
  [
"Evaluating \"5\" + 3 in JavaScript gives",
  [
"8",
"NaN",
"\"53\"",
"2"
],
"c",
"With a string operand, + concatenates.",
  []
],
  [
"In JavaScript, which comparison is true?",
  [
"\"5\" === 5",
"null === undefined",
"NaN == NaN",
"\"5\" == 5"
],
"d",
"== converts types, so \"5\" == 5 is true; === also checks the type.",
  []
],
  [
"Which JavaScript keyword declares a block-scoped variable that can be reassigned?",
  [
"let",
"var",
"const",
"static"
],
"a",
"let is block scoped and reassignable; const is block scoped but not reassignable; var is function scoped.",
  []
],
  [
"In the CSS box model, going from the inside out, the layers are",
  [
"content, margin, border, padding",
"padding, content, border, margin",
"content, padding, border, margin",
"border, content, padding, margin"
],
"c",
"Content is surrounded by padding, then the border, then the margin.",
  []
],
  [
"Which attribute of the HTML img tag provides alternative text for screen readers and for when the image cannot load?",
  [
"alt",
"src",
"title",
"href"
],
"a",
"The alt attribute describes the image; src gives its location.",
  []
],
  [
"What is the difference between display: none and visibility: hidden in CSS?",
  [
"display: none removes the element from the layout; visibility: hidden keeps its space",
"They are identical",
"visibility: hidden removes the space; display: none keeps it",
"display: none only affects images"
],
"a",
"Hidden elements still occupy space; display none elements do not.",
  []
],
  [
"Which HTTP status code is normally returned when a resource is created successfully?",
  [
"200",
"204",
"201",
"301"
],
"c",
"201 Created indicates that a new resource has been made.",
  []
],
  [
"In REST, 'stateless' means that",
  [
"the server never stores any data",
"the API has no URLs",
"clients cannot send headers",
"each request carries all information the server needs; the server keeps no client session between requests"
],
"d",
"The server treats every request independently of earlier ones.",
  []
],
  [
"Which HTML element should be used for the main navigation links of a page, according to HTML5 semantics?",
  [
"<nav>",
"<div id=\"links\">",
"<section>",
"<aside>"
],
"a",
"<nav> marks a block of major navigation links.",
  []
],
  [
"Which meta tag is essential for making a web page scale properly on mobile screens?",
  [
"<meta charset=\"UTF-8\">",
"<meta name=\"viewport\" content=\"width=device-width, initial-scale=1\">",
"<meta http-equiv=\"refresh\">",
"<meta name=\"author\">"
],
"b",
"The viewport tag tells mobile browsers to use the device width.",
  []
],
  [
"Which JavaScript object represents the HTML document as a tree that scripts can change?",
  [
"BOM only",
"JSON",
"AJAX",
"DOM"
],
"d",
"The Document Object Model exposes the page structure to scripts.",
  []
],
  [
"What is the main advantage of using JSON over XML for web APIs?",
  [
"It is lighter and easier to parse in JavaScript",
"It supports comments and schemas natively",
"It requires closing tags",
"It cannot hold arrays"
],
"a",
"JSON is compact and maps directly to JavaScript objects.",
  []
],
  [
"Which web storage option keeps data only until the browser tab is closed?",
  [
"localStorage",
"sessionStorage",
"a persistent cookie",
"IndexedDB"
],
"b",
"sessionStorage is cleared when the tab or window session ends.",
  []
],
  [
"In MVC architecture, which component contains the application's data and business rules?",
  [
"View",
"Controller",
"Router",
"Model"
],
"d",
"The model holds data and logic; the view displays it; the controller handles input.",
  []
],
  [
"The browser security mechanism that restricts a web page from making requests to a different origin unless the server allows it is called",
  [
"CORS / same-origin policy",
"NAT",
"ARP",
"DHCP"
],
"a",
"Servers opt in to cross-origin requests with CORS headers.",
  []
],
  [
"Which SDLC model is best suited when requirements are unclear at the start and a working sample is built first to collect user feedback?",
  [
"Waterfall model",
"Prototype model",
"V-model",
"Big-bang integration only"
],
"b",
"A prototype is shown to users early so that requirements can be refined.",
  []
],
  [
"In the V-model of software development, the unit testing phase is matched with which development phase?",
  [
"Requirements analysis",
"System design",
"Maintenance",
"Detailed (module) design"
],
"d",
"Each development stage has a corresponding test level; unit tests verify module design.",
  []
],
  [
"In Scrum, who is responsible for maximising the value of the product and managing the product backlog?",
  [
"Product Owner",
"Scrum Master",
"Development team",
"Stakeholder"
],
"a",
"The Product Owner orders and maintains the backlog; the Scrum Master coaches the team on the process.",
  []
],
  [
"Which Agile ceremony is held at the end of a sprint to inspect the work done with stakeholders?",
  [
"Daily stand-up",
"Sprint review",
"Sprint planning",
"Backlog creation"
],
"b",
"The review demonstrates the increment; the retrospective then looks at the team's process.",
  []
],
  [
"A field accepts ages from 18 to 60. Using boundary value analysis, which set of test values is the most appropriate?",
  [
"18, 19, 59, 60 only",
"0, 30, 100",
"18 and 60 only",
"17, 18, 60, 61"
],
"d",
"Boundary testing checks values just outside and on each boundary.",
  []
],
  [
"Testing the internal logic and code paths of a program is known as",
  [
"white-box testing",
"black-box testing",
"acceptance testing",
"usability testing"
],
"a",
"White-box tests are designed with knowledge of the code structure.",
  []
],
  [
"A software design with high cohesion and low coupling is considered",
  [
"bad, because modules depend on each other",
"bad, because modules are too small",
"good, because modules are focused and independent",
"unrelated to quality"
],
"c",
"High cohesion keeps a module focused; low coupling reduces dependencies between modules.",
  []
],
  [
"Changing software to work with a new operating system version, without adding new features, is which type of maintenance?",
  [
"Corrective maintenance",
"Perfective maintenance",
"Preventive maintenance",
"Adaptive maintenance"
],
"d",
"Adaptive maintenance responds to changes in the environment.",
  []
],
  [
"'The system shall respond to a search request within 2 seconds' is an example of a",
  [
"non-functional requirement",
"functional requirement",
"business rule only",
"design constraint on the database"
],
"a",
"Response time is a performance quality attribute rather than a feature.",
  []
],
  [
"Verification asks 'Are we building the product right?'. Validation asks",
  [
"'Are we using the right language?'",
"'Is the code short?'",
"'Are we building the right product?'",
"'Is the team large enough?'"
],
"c",
"Validation checks that the product meets the user's real needs.",
  []
],
  [
"In Git, which command creates a local copy of a remote repository?",
  [
"git commit",
"git merge",
"git init --bare",
"git clone"
],
"d",
"git clone downloads the repository with its history.",
  []
],
  [
"Testing done by a small group of real users at their own site, before the general release, is called",
  [
"alpha testing",
"beta testing",
"unit testing",
"white-box testing"
],
"b",
"Alpha testing is in-house; beta testing is by external users in a real environment.",
  []
],
  [
"Which cloud service model gives developers a platform to deploy applications without managing the underlying servers and operating system?",
  [
"IaaS",
"SaaS",
"PaaS",
"DaaS only"
],
"c",
"Platform as a Service manages infrastructure and runtime; developers manage the app.",
  [
"Source: NIST SP 800-145, The NIST Definition of Cloud Computing https://doi.org/10.6028/NIST.SP.800-145"
]
],
  [
"A cloud service that runs small pieces of code on demand and charges only for execution time is called",
  [
"a dedicated server",
"colocation",
"a private line",
"serverless / Function as a Service"
],
"d",
"In FaaS the provider manages servers and bills per execution.",
  []
],
  [
"What do containers such as Docker containers share with each other on the same host?",
  [
"A separate virtual BIOS each",
"The host operating system kernel",
"A separate guest OS each",
"The CPU's firmware only"
],
"b",
"Containers are lightweight because they share the host kernel, unlike VMs.",
  []
],
  [
"In a hybrid cloud, an organisation",
  [
"uses only one private data centre",
"uses only a public cloud",
"uses a combination of private and public cloud together",
"avoids all virtualisation"
],
"c",
"A hybrid cloud connects private and public clouds so that workloads can move between them.",
  [
"Source: NIST SP 800-145 https://doi.org/10.6028/NIST.SP.800-145"
]
],
  [
"What is 'vendor lock-in' in cloud computing?",
  [
"Difficulty in moving to another provider because of proprietary technologies",
"A security lock on a server room",
"A fixed-price contract only",
"A firewall rule"
],
"a",
"Dependence on one provider's tools makes switching costly.",
  []
],
  [
"A load balancer in a cloud environment is used to",
  [
"encrypt stored data",
"distribute incoming traffic across multiple servers",
"store backups",
"assign domain names"
],
"b",
"It improves availability and performance by spreading requests.",
  []
],
  [
"Object storage services such as Amazon S3 are best suited for storing",
  [
"the operating system's kernel",
"CPU registers",
"unstructured data such as images, backups and logs",
"live database transaction logs only"
],
"c",
"Object storage keeps data as objects with metadata and is accessed through APIs.",
  []
],
  [
"Which operating system kernel is the base of the Android mobile operating system?",
  [
"Linux kernel",
"Windows NT kernel",
"XNU kernel",
"FreeBSD kernel"
],
"a",
"Android is built on a modified Linux kernel.",
  []
],
  [
"Which communication technology allows contactless payment by touching a phone to a reader at a distance of only a few centimetres?",
  [
"Wi-Fi",
"NFC",
"LoRa",
"Satellite"
],
"b",
"Near Field Communication works over about 4 cm.",
  []
],
  [
"MQTT, widely used in IoT, is based on which communication model?",
  [
"Client/server RPC only",
"Peer-to-peer file sharing",
"Broadcast radio",
"Publish/subscribe"
],
"d",
"Devices publish to topics on a broker; subscribers receive them.",
  []
],
  [
"CoAP, a protocol designed for constrained IoT devices, runs by default over which transport protocol?",
  [
"UDP",
"TCP",
"SCTP",
"ICMP"
],
"a",
"CoAP is a lightweight request/response protocol over UDP.",
  []
],
  [
"Which wireless technology is designed for long-range, low-power IoT communication over several kilometres?",
  [
"Bluetooth Classic",
"LoRaWAN",
"NFC",
"Infrared"
],
"b",
"LoRaWAN offers long range with low data rates and low power use.",
  []
],
  [
"The unique 15-digit number that identifies a mobile handset to the network is the",
  [
"IMSI",
"MAC",
"ICCID",
"IMEI"
],
"d",
"IMEI identifies the device; IMSI identifies the subscriber on the SIM.",
  []
],
  [
"Which of the following is a single-board computer commonly used in IoT and education projects?",
  [
"Raspberry Pi",
"Cisco Catalyst",
"Dell PowerEdge rack",
"Cray XC"
],
"a",
"The Raspberry Pi is a low-cost Linux-capable single-board computer.",
  []
],
  [
"Software that secretly records keystrokes to steal passwords is a",
  [
"firewall",
"compiler",
"keylogger",
"browser plug-in"
],
"c",
"A keylogger captures what a user types.",
  []
],
  [
"The '3-2-1' backup rule means",
  [
"3 servers, 2 users, 1 admin",
"3 passwords, 2 keys, 1 token",
"3 days, 2 weeks, 1 month",
"3 copies of data, on 2 different media, with 1 copy off-site"
],
"d",
"It protects against loss from device failure and disasters.",
  []
],
  [
"Using a copyrighted software program without buying a licence is called",
  [
"software piracy",
"open sourcing",
"beta testing",
"cloning a disk"
],
"a",
"Piracy is illegal copying or use of software without permission.",
  []
],
  [
"The trail of data that a person leaves online through browsing, posts and purchases is called a",
  [
"cookie jar",
"firewall log only",
"digital footprint",
"proxy chain"
],
"c",
"A digital footprint can affect privacy and reputation.",
  []
],
  [
"In risk terminology, the possibility that a threat will exploit a vulnerability and cause harm is called",
  [
"asset",
"control",
"patch",
"risk"
],
"d",
"Risk combines the likelihood of a threat exploiting a weakness and its impact.",
  []
],
  [
"Which of the following is the correct sequence of the first steps of an incident response process?",
  [
"Containment, preparation, detection",
"Preparation, detection and analysis, containment",
"Recovery, detection, preparation",
"Detection, recovery, preparation"
],
"b",
"Standard guidance starts with preparation, then detection and analysis, then containment, eradication and recovery.",
  [
"Source: NIST SP 800-61 Rev. 2, Computer Security Incident Handling Guide https://csrc.nist.gov/pubs/sp/800/61/r2/final"
]
],
  [
"Which Act is described as Bhutan's umbrella law covering information, communications, media and cybersecurity matters, passed in 2018?",
  [
"Bhutan Telecommunications Act 1990",
"Civil Service Act 2010",
"Information, Communications and Media Act 2018",
"Tobacco Control Act 2010"
],
"c",
"The 2018 Act brings ICT, media and cybersecurity under one law and also created the legal basis for a converged regulator.",
  [
"Source: Council of Europe Octopus Project, Bhutan page https://www.coe.int/en/web/octopus/-/bhutan ; BICMA Annual Report 2018-2019 https://www.bicma.gov.bt//data/reports/annual-reports/Annual_Report_2018_2019.pdf"
]
],
  [
"In Bhutan, the converged regulator for the ICT, communications and media sectors under the Information, Communications and Media Act 2018 is",
  [
"Royal Monetary Authority",
"Anti-Corruption Commission",
"Election Commission of Bhutan",
"Bhutan InfoComm and Media Authority (BICMA)"
],
"d",
"BICMA is established under the ICM Act as a converged regulator.",
  [
"Source: Council of Europe Octopus Project, Bhutan page https://www.coe.int/en/web/octopus/-/bhutan ; BICMA Annual Report 2018-2019 https://www.bicma.gov.bt//data/reports/annual-reports/Annual_Report_2018_2019.pdf"
]
],
  [
"In Bhutan, which agency was set up to lead and coordinate ICT and digital economy development in government?",
  [
"GovTech Agency",
"Bhutan Telecom Limited",
"Royal Audit Authority",
"Bhutan Standards Bureau"
],
"a",
"GovTech is the dedicated agency for government technology and digital development.",
  [
"Source: UNDP Bhutan Digital Development and Transformation Strategy (GovTech role) https://global-prod.acquia.undp.org/sites/g/files/zskgke326/files/2024-05/UNDP_Bhutan%20Digital%20Development%20and%20Transformation%20Strategy.pdf"
]
],
  [
"Bhutan's national computer incident response team, BtCIRT, now functions within which agency?",
  [
"Royal Bhutan Police only",
"GovTech Agency (Cybersecurity Division)",
"Bhutan Telecom",
"Druk Holding and Investments"
],
"b",
"BtCIRT is the national point of contact for cybersecurity incidents and is part of GovTech's Cybersecurity Division.",
  [
"Source: GovTech Agency, Cybersecurity Division https://tech.gov.bt/cybersecurity-division/ ; Cybil Portal, BtCIRT https://cybilportal.org/actors/bhutan-computer-incident-response-team-btcirt/"
]
],
  [
"In which year was the Bhutan Computer Incident Response Team (BtCIRT) formally established?",
  [
"2008",
"2013",
"2016",
"2021"
],
"c",
"BtCIRT was established in April 2016 under the Department of IT and Telecom, before moving to GovTech.",
  [
"Source: GovTech Agency, Cybersecurity Division https://tech.gov.bt/cybersecurity-division/ ; Cybil Portal, BtCIRT https://cybilportal.org/actors/bhutan-computer-incident-response-team-btcirt/"
]
],
  [
"The National Cybersecurity Strategy of Bhutan covers which period?",
  [
"2010 to 2015",
"2019 to 2022",
"2030 to 2035",
"2024 to 2029"
],
"d",
"It is a five-year strategy that includes frameworks for critical information infrastructure protection, data privacy and vulnerability disclosure.",
  [
"Source: National Cybersecurity Strategy of Bhutan 2024-2029, GovTech https://tech.gov.bt/wp-content/uploads/2025/05/National-Cybersecurity-Strategy_Published.pdf"
]
],
  [
"In e-governance, services such as online driving-licence renewal offered by a government to individual citizens belong to which category?",
  [
"G2C (government to citizen)",
"G2B (government to business)",
"G2G (government to government)",
"B2C (business to consumer)"
],
"a",
"G2C covers services delivered directly to citizens.",
  []
],
  [
"In a national digital identity system, a 'verifiable credential' is",
  [
"a printed ID card photocopy",
"a digitally signed claim about a person that can be checked without contacting the issuer each time",
"a username and password pair",
"a type of firewall"
],
"b",
"Issuers sign credentials, holders keep them in a wallet and verifiers check the signature.",
  []
],
  [
"A project has tasks A (3 days), B (4 days, after A), C (2 days, after A) and D (5 days, after B and C). What is the length of the critical path?",
  [
"10 days",
"14 days",
"9 days",
"12 days"
],
"d",
"The longest path A-B-D = 3 + 4 + 5 = 12 days; A-C-D is 10 days.",
  []
],
  [
"In the project above (A 3 days, B 4 days, C 2 days, D 5 days), how much float (slack) does task C have?",
  [
"2 days",
"0 days",
"4 days",
"3 days"
],
"a",
"Path A-C-D is 10 days against the critical 12, so C can slip by 2 days.",
  []
],
  [
"A project has a budget of 100,000, is 40% complete, was planned to be 50% complete, and has actually cost 45,000. What is the schedule performance index (SPI = EV / PV)?",
  [
"1.25",
"0.89",
"0.8",
"1.1"
],
"c",
"EV = 40,000, PV = 50,000, so SPI = 0.8; the project is behind schedule.",
  []
],
  [
"For the same project (EV 40,000, actual cost 45,000), what is the cost performance index (CPI = EV / AC)?",
  [
"1.125",
"0.8",
"1.0",
"0.89"
],
"d",
"40,000 / 45,000 = 0.89, so the project is over budget.",
  []
],
  [
"A software project costs 200,000 and brings a total benefit of 260,000. What is its ROI?",
  [
"30%",
"23%",
"60%",
"130%"
],
"a",
"ROI = (260,000 - 200,000) / 200,000 = 30%.",
  []
],
  [
"A project that needs an investment of 120,000 and returns 40,000 each year has a simple payback period of",
  [
"2 years",
"4 years",
"3 years",
"30 years"
],
"c",
"120,000 / 40,000 = 3 years.",
  []
],
  [
"Which chart shows the remaining work in a sprint against time, so the team can see whether it is on track?",
  [
"Pie chart",
"ER diagram",
"Network topology map",
"Burndown chart"
],
"d",
"A burndown chart plots remaining effort over the sprint days.",
  []
],
  [
"A model that performs very well on training data but poorly on new data is said to be",
  [
"underfitted",
"overfitted",
"normalised",
"regularised by default"
],
"b",
"Overfitting means it memorised noise in the training set instead of general patterns.",
  []
],
  [
"A classifier makes 100 positive predictions, of which 80 are correct. What is its precision?",
  [
"0.2",
"0.25",
"0.8",
"100"
],
"c",
"Precision = true positives / predicted positives = 80 / 100 = 0.8.",
  []
],
  [
"In the big-data '5 Vs', 'velocity' refers to",
  [
"the amount of data",
"the different formats of data",
"the trustworthiness of data",
"the speed at which data is generated and processed"
],
"d",
"Volume is size, variety is format, veracity is quality and value is usefulness.",
  []
],
  [
"In a blockchain, each block contains the hash of the previous block, which makes the chain",
  [
"faster to process",
"tamper-evident",
"smaller in size",
"readable only by the miner"
],
"b",
"Changing a block would change its hash and break the link to every later block.",
  []
],
  [
"A 'smart contract' is",
  [
"a paper agreement signed with a pen",
"a service-level agreement for ISPs",
"self-executing code stored on a blockchain",
"a firewall policy"
],
"c",
"It runs automatically when its programmed conditions are met.",
  []
],
  [
"A hallucination in a generative AI language model refers to",
  [
"output that sounds confident but is false or invented",
"a hardware failure",
"an image processing step",
"a network delay"
],
"a",
"Language models can generate plausible text that is not grounded in facts.",
  []
],
  [
"The basic unit of information in quantum computing is the",
  [
"bit",
"qubit",
"byte",
"nibble"
],
"b",
"A qubit can be in a superposition of 0 and 1.",
  []
],
  [
"Which technology overlays digital content onto the real-world view seen through a phone camera?",
  [
"Virtual reality",
"Blockchain",
"Augmented reality",
"Grid computing"
],
"c",
"AR adds digital elements to the real view; VR replaces it.",
  []
],
  [
"A digital twin is",
  [
"a virtual model of a physical object or system kept updated with real data",
"a duplicate user account",
"a backup server",
"a mirror website"
],
"a",
"Digital twins let engineers simulate and monitor real assets.",
  []
]
]''')

Q = []
for stem, opts, letter, exp, issues in _DATA:
    Q.append(dict(key=f"N{len(Q) + 1}", new=True, type="mcq", topic=TOPIC, stem=stem, opts=list(opts),
                  ans="abcd".index(letter), exp=exp, issues=list(issues)))
