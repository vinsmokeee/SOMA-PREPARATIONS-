"""ME Technical Paper III (Subject Specialisation Paper), Computer Science & Engineering: NEW questions, batch 1 (pilot).
Written by Claude (not from a real paper) to fill the bank for specialisation `computer-science-engineering`, which has
only the 2010-2012 papers. 70 MCQs, 8 short-answer questions (3 parts each, 5 marks per question, same style as the
2012 paper) and 2 case studies (3 questions each, 10 + 20 + 20 = 50 marks). Every item is marked new, flagged for
editors, and records no past-paper appearance (SOURCE year is None). Topics are spread over the CSE syllabus, fewest
covered first (AI/ML, cloud, compilers, theory of computation, discrete maths, web, programming, computer organisation).
Code outputs were run with gcc / python3. Facts checked on the web: HTTP idempotent methods (MDN / RFC 9110 summary),
NIST cloud definition (SP 800-145), AES block size (NIST FIPS 197), BtCIRT in GovTech (Bhutan). Sources are recorded in
the questions' ai_review.issues. Everything is in Claude's own words. Answer keys and model answers: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, new_mcq, saq_new, case_new = _c["RUBRIC"], _c["STANDARD"], _c["new_mcq"], _c["saq_new"], _c["case_new"]

BATCH = "ME Paper III (Technical, Computer Science and Engineering): new questions, batch 1"
GROUP_TAG = "csenew1"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "computer-science-engineering"
MIN_WORDS = 0
ADDS_TO_PAPER = True  # the pattern was set by the 2012 batch; this batch only adds questions
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Computer Science & Engineering"
T = TOPIC

S_HTTP = "Source: MDN Web Docs, Idempotent (glossary) https://developer.mozilla.org/en-US/docs/Glossary/Idempotent ; IETF RFC 9110 section 9.2.2"
S_NIST = "Source: NIST SP 800-145, The NIST Definition of Cloud Computing https://doi.org/10.6028/NIST.SP.800-145"
S_AES = "Source: NIST FIPS 197, Advanced Encryption Standard https://www.nist.gov/aes"
S_BT = "Source: GovTech Bhutan, Cybersecurity Division / BtCIRT https://tech.gov.bt/cybersecurity-division/ ; Cybil portal entry for BtCIRT"

# (stem, options, correct letter, explanation, issues)
_M = [
 ("What is the largest number of comparisons binary search can need to search a sorted array of 1000 elements?", ["10", "9", "11", "500"], "a",
  "Each comparison halves the range; 2^9 = 512 < 1000 <= 2^10 = 1024, so at most floor(log2 1000) + 1 = 10 comparisons.", []),
 ("The postfix expression 5 6 2 + * 12 4 / - evaluates to:", ["37", "29", "40", "34"], "a",
  "6 2 + = 8; 5 * 8 = 40; 12 4 / = 3; 40 - 3 = 37.", []),
 ("Keys 10, 20 and 30 are inserted, in this order, into an empty AVL tree. What is the key at the root afterwards?", ["20", "10", "30", "The tree stays unbalanced with 10 at the root"], "a",
  "After 30 the tree leans right at 10 (right-right case); a left rotation makes 20 the root with 10 and 30 as children.", []),
 ("Quick sort that always takes the first element as the pivot has which running time when the input array is already sorted?", ["O(n^2)", "O(n log n)", "O(n)", "O(log n)"], "a",
  "Each partition splits off only one element, giving n + (n-1) + ... + 1 comparisons, which is O(n^2).", []),
 ("Which shortest-path algorithm still works correctly when some edge weights are negative (but no negative cycle is reachable)?", ["Bellman-Ford", "Dijkstra", "Prim", "Kruskal"], "a",
  "Bellman-Ford relaxes all edges V-1 times and handles negative weights; Dijkstra assumes non-negative weights, and Prim and Kruskal build spanning trees.", []),
 ("A connected graph has 12 vertices and 30 edges. How many edges must be removed to leave a spanning tree?", ["19", "18", "11", "20"], "a",
  "A spanning tree of 12 vertices has 11 edges, so 30 - 11 = 19 edges are removed.", []),
 ("A hash table of size 7 uses h(k) = k mod 7 with linear probing. Keys 15, 22, 8 and 29 are inserted in this order. In which index is 29 stored?", ["4", "1", "3", "5"], "a",
  "15 goes to 1; 22 maps to 1, so 2; 8 maps to 1, so 3; 29 maps to 1, then 2, 3 are full, so it is stored at index 4.", []),
 ("Which normal form is reached by removing transitive dependencies of non-key attributes on the primary key (starting from 2NF)?", ["Third normal form", "First normal form", "Fourth normal form", "Second normal form"], "a",
  "3NF requires that no non-prime attribute depends on the key through another non-prime attribute.", []),
 ("The column salary of table EMP holds the values 100, NULL, 300, NULL, 200. What does SELECT COUNT(salary) FROM EMP return?", ["3", "5", "2", "600"], "a",
  "COUNT(column) counts only non-NULL values: three. COUNT(*) would return 5.", []),
 ("Which join returns every row of the left table, with NULLs for the right-table columns where there is no match?", ["LEFT OUTER JOIN", "INNER JOIN", "CROSS JOIN", "RIGHT OUTER JOIN"], "a",
  "A left outer join keeps all rows of the left table; unmatched ones get NULLs on the right side.", []),
 ("A schedule of transactions is conflict serialisable if its precedence (serialisation) graph:", ["has no cycle", "has exactly one cycle", "is a complete graph", "has a vertex of degree zero"], "a",
  "An acyclic precedence graph means the schedule is conflict-equivalent to a serial schedule (a topological order).", []),
 ("In SQL, which clause is used to filter groups after GROUP BY has been applied?", ["HAVING", "WHERE", "ORDER BY", "DISTINCT"], "a",
  "WHERE filters rows before grouping; HAVING filters the groups, usually on aggregate values.", []),
 ("Relation R has 4 tuples and relation S has 5 tuples. How many rows does SELECT * FROM R, S return (no WHERE clause)?", ["20", "9", "5", "4"], "a",
  "Listing two tables without a condition gives the Cartesian product: 4 x 5 = 20 rows.", []),
 ("Three processes arrive together at time 0 with CPU bursts of 9 ms, 3 ms and 3 ms, in this order, and are scheduled FCFS. What is the average waiting time?", ["7 ms", "5 ms", "9 ms", "3 ms"], "a",
  "Waiting times are 0, 9 and 12 ms; the average is 21/3 = 7 ms.", []),
 ("Thrashing in a virtual memory system means that:", ["the system spends most of its time swapping pages instead of executing", "the CPU is overheated by too many instructions", "two processes wait for each other forever", "a page is shared by many processes"], "a",
  "With too many processes and too few frames each page fault evicts a page that is needed soon, so useful work falls sharply.", []),
 ("A process uses 3 page frames with FIFO replacement and the page reference string 1, 2, 3, 4, 1, 2, 5, 1, 2, 3, 4, 5. How many page faults occur?", ["9", "10", "8", "12"], "a",
  "Simulating FIFO with 3 frames gives faults on 1,2,3,4,1,2,5,3,4: 9 faults (with 4 frames it would be 10 - Belady's anomaly).", []),
 ("In round-robin scheduling, if the time quantum is made extremely large, the behaviour approaches:", ["FCFS", "shortest job first", "priority scheduling with ageing", "multilevel feedback queue"], "a",
  "If the quantum exceeds every burst, each process runs to completion in arrival order, which is FCFS.", []),
 ("When the I/O a process was waiting for completes, the process moves from the waiting (blocked) state to the:", ["ready state", "running state", "terminated state", "new state"], "a",
  "It must wait in the ready queue until the scheduler gives it the CPU again.", []),
 ("How many times is X printed by this UNIX program: main() { fork(); fork(); printf(\"X\"); }?", ["4", "2", "3", "8"], "a",
  "The first fork gives 2 processes and the second makes 4; each prints X once.", []),
 ("How many usable host addresses does a /26 IPv4 subnet have?", ["62", "64", "30", "126"], "a",
  "26 network bits leave 6 host bits: 2^6 - 2 = 62 usable hosts (network and broadcast addresses excluded).", []),
 ("Which sequence of segments forms the TCP connection set-up (three-way handshake)?", ["SYN, SYN-ACK, ACK", "SYN, ACK, FIN", "ACK, SYN, SYN-ACK", "SYN, FIN, ACK"], "a",
  "The client sends SYN, the server replies SYN-ACK, and the client confirms with ACK.", []),
 ("The host 192.168.10.77/27 belongs to which network address?", ["192.168.10.64", "192.168.10.0", "192.168.10.32", "192.168.10.96"], "a",
  "A /27 has blocks of 32 addresses; 77 lies in the block 64-95, so the network address is 192.168.10.64.", []),
 ("In DHCP, the four messages exchanged by a client getting an address are, in order:", ["Discover, Offer, Request, Acknowledge", "Request, Offer, Discover, Acknowledge", "Offer, Discover, Acknowledge, Request", "Discover, Request, Offer, Acknowledge"], "a",
  "DHCP uses DORA: DISCOVER, OFFER, REQUEST, ACK.", []),
 ("The networks 192.168.0.0/24 and 192.168.1.0/24 can be summarised (aggregated) into a single route:", ["192.168.0.0/23", "192.168.0.0/25", "192.168.0.0/22", "192.168.1.0/23"], "a",
  "The two blocks differ only in the 24th bit, so one /23 (192.168.0.0 - 192.168.1.255) covers both exactly.", []),
 ("Which device forwards frames using a table of learned MAC addresses?", ["Layer-2 switch", "Repeater", "Passive hub", "Modem"], "a",
  "A switch learns the source MAC of each frame per port and forwards frames only to the right port.", []),
 ("In Scrum, who is responsible for ordering (prioritising) the items in the product backlog?", ["Product Owner", "Scrum Master", "Development team", "Project sponsor"], "a",
  "The Product Owner maximises the value of the product by managing and ordering the backlog.", []),
 ("The control-flow graph of a module has 9 nodes and 11 edges (one connected component). Its cyclomatic complexity V(G) = E - N + 2 is:", ["4", "2", "6", "20"], "a",
  "V(G) = 11 - 9 + 2 = 4, so four independent paths are needed for basis path testing.", []),
 ("A field accepts ages from 18 to 60. Which set contains the boundary values chosen by boundary value analysis?", ["17, 18, 19, 59, 60, 61", "0, 18, 39, 60, 100", "18, 30, 45, 60", "1, 17, 61, 99"], "a",
  "Boundary value analysis tests just below, on and just above each boundary: 17, 18, 19 and 59, 60, 61.", []),
 ("Which type of module cohesion is considered the best (strongest)?", ["Functional cohesion", "Coincidental cohesion", "Logical cohesion", "Temporal cohesion"], "a",
  "In a functionally cohesive module every element contributes to one single well-defined task.", []),
 ("Which UML diagram shows the messages exchanged between objects ordered by time?", ["Sequence diagram", "Class diagram", "Use-case diagram", "Component diagram"], "a",
  "A sequence diagram has lifelines running downwards, with messages drawn in time order.", []),
 ("A cache has an access time of 10 ns and main memory 100 ns. The hit ratio is 0.9 and on a miss the memory is accessed after the cache lookup (10 + 100 ns). The effective access time is:", ["20 ns", "19 ns", "11 ns", "110 ns"], "a",
  "0.9 x 10 + 0.1 x (10 + 100) = 9 + 11 = 20 ns.", []),
 ("The 8-bit two's complement representation of -25 is:", ["11100111", "10011001", "11100110", "00011001"], "a",
  "25 = 00011001; invert to 11100110 and add 1 to get 11100111 (E7 hex).", []),
 ("How many address lines does a 64 KB byte-addressable memory need?", ["16", "6", "10", "64"], "a",
  "64 KB = 2^16 bytes, so 16 address lines are required.", []),
 ("A k-stage instruction pipeline with no stalls has, for a very large number of instructions, a speed-up over the non-pipelined machine that approaches:", ["k", "1", "k^2", "log2 k"], "a",
  "After the pipeline fills one instruction completes per cycle, so the ideal speed-up approaches the number of stages, k.", []),
 ("How many 4-to-1 multiplexers are needed to build one 16-to-1 multiplexer?", ["5", "4", "8", "16"], "a",
  "Four 4-to-1 multiplexers take the 16 inputs and one more selects among their four outputs: 4 + 1 = 5.", []),
 ("What does this C code print? int x = 7; x >>= 1; x ^= 2; printf(\"%d\", x);", ["1", "3", "5", "2"], "a",
  "7 >> 1 = 3 (binary 11); 3 XOR 2 (10) = 01 = 1.", []),
 ("What does this C code print? int arr[5] = {1,2,3,4,5}; int *p = arr + 2; printf(\"%d\", *(p-1) + p[1]);", ["6", "5", "7", "4"], "a",
  "p points to 3; *(p-1) = 2 and p[1] = 4, so the sum is 6.", []),
 ("A function void f() { static int c = 0; c++; printf(\"%d\", c); } is called three times in a row. The output is:", ["123", "111", "012", "333"], "a",
  "A static local variable keeps its value between calls, so c becomes 1, 2 and 3.", []),
 ("In C++, a call through a base-class pointer that points to a derived object runs the derived class version of a function only if the function is:", ["declared virtual in the base class", "declared static", "declared private", "declared const"], "a",
  "Virtual functions are bound at run time (dynamic dispatch) on the real object type.", []),
 ("In Java, after String a = new String(\"abc\"); String b = new String(\"abc\"); what is printed by System.out.println((a == b) + \" \" + a.equals(b));?", ["false true", "true true", "true false", "false false"], "a",
  "== compares references (two different objects), while equals() compares the characters.", []),
 ("What does the Python expression [1, 2, 3, 4, 5][::-2] give?", ["[5, 3, 1]", "[5, 4, 3, 2, 1]", "[1, 3, 5]", "[4, 2]"], "a",
  "A step of -2 starts from the end and takes every second element: 5, 3, 1.", []),
 ("Python: def f(x, l=[]): l.append(x); return l. After f(1), what does f(2) return?", ["[1, 2]", "[2]", "[1]", "an error"], "a",
  "The default list is created once when the function is defined and is shared by all calls, so it now holds 1 and 2.", []),
 ("What does this C function return for fun(2345)? int fun(int n) { return n == 0 ? 0 : n % 10 + fun(n / 10); }", ["14", "5", "2345", "23"], "a",
  "It sums the digits: 5 + 4 + 3 + 2 = 14.", []),
 ("Which HTTP status code means that the requested resource has been moved permanently?", ["301", "200", "404", "500"], "a",
  "301 Moved Permanently tells clients and search engines to use the new URL; 404 is Not Found and 500 a server error.", []),
 ("Which of these HTTP methods is NOT idempotent?", ["POST", "PUT", "DELETE", "GET"], "a",
  "Repeating a POST can create another resource each time, while GET, PUT and DELETE have the same effect when repeated.", [S_HTTP]),
 ("Which CSS selector has the highest specificity?", ["#header", ".menu", "p", "p.menu"], "a",
  "An id selector outranks class selectors, which outrank element selectors (inline styles would be higher still).", []),
 ("What does the JavaScript expression typeof null return?", ["\"object\"", "\"null\"", "\"undefined\"", "\"number\""], "a",
  "This is a long-standing quirk of the language: typeof null is \"object\".", []),
 ("Which of the following is a digital-signature property that stops a sender from later denying a message?", ["Non-repudiation", "Availability", "Compression", "Anonymity"], "a",
  "A signature made with the sender's private key can be verified by anyone, so the sender cannot plausibly deny sending it.", []),
 ("The most effective defence against SQL injection in application code is:", ["parameterised (prepared) statements", "hiding the database port", "using longer table names", "turning off the browser cache"], "a",
  "Parameters are sent separately from the SQL text, so input can never change the structure of the query.", []),
 ("The Diffie-Hellman algorithm is mainly used for:", ["agreeing a shared secret key over an insecure channel", "compressing files", "detecting viruses", "hashing passwords"], "a",
  "Two parties derive the same secret using public values, without ever sending the secret.", []),
 ("In an RSA system p = 3 and q = 11 and the public exponent is e = 7. The private exponent d is:", ["3", "7", "13", "20"], "a",
  "n = 33 and phi = 2 x 10 = 20; d is the inverse of 7 mod 20: 7 x 3 = 21, which is 1 mod 20, so d = 3.", []),
 ("What is the block size of the Advanced Encryption Standard (AES)?", ["128 bits", "64 bits", "56 bits", "256 bits"], "a",
  "AES always works on 128-bit blocks; the key may be 128, 192 or 256 bits.", [S_AES]),
 ("In Bhutan, the national computer incident response team (BtCIRT) is part of which agency?", ["GovTech Agency", "Royal Audit Authority", "Election Commission of Bhutan", "Royal Monetary Authority"], "a",
  "BtCIRT, the national cyber-incident response point, works within the Government Technology Agency (GovTech).", [S_BT]),
 ("How many different arrangements are there of the letters of the word THIMPHU?", ["2520", "5040", "1260", "720"], "a",
  "There are 7 letters with H repeated twice: 7!/2! = 2520.", []),
 ("On the set {1, 2, 3} the relation R = {(1,1), (2,2), (3,3), (1,2), (2,1)} is:", ["an equivalence relation", "reflexive and antisymmetric only", "symmetric but not reflexive", "transitive but not symmetric"], "a",
  "It is reflexive, symmetric and transitive, giving classes {1,2} and {3}.", []),
 ("A simple graph has 6 vertices and every vertex has degree 3. How many edges does it have?", ["9", "18", "6", "12"], "a",
  "By the handshaking lemma the sum of degrees is 6 x 3 = 18 = 2E, so E = 9.", []),
 ("25 students are placed in 12 month groups by birth month. By the pigeonhole principle at least how many share a month?", ["3", "2", "4", "12"], "a",
  "ceil(25/12) = 3.", []),
 ("Which of the following languages is NOT regular?", ["{ a^n b^n : n >= 1 }", "strings over {a,b} ending in ab", "strings over {0,1} with an even number of 1s", "a*b*"], "a",
  "Recognising a^n b^n needs unbounded counting, which a finite automaton lacks (pumping lemma); it is context-free.", []),
 ("The minimal DFA over {0,1} accepting all strings that end in 01 has how many states?", ["3", "2", "4", "5"], "a",
  "Three states are enough: no progress, last symbol was 0, and last two symbols were 01 (accepting).", []),
 ("An NFA with n states can be converted to an equivalent DFA with at most how many states?", ["2^n", "n^2", "n + 1", "2n"], "a",
  "In subset construction each DFA state is a subset of the NFA states, so there are at most 2^n of them.", []),
 ("Which phase of a compiler groups the characters of the source program into tokens?", ["Lexical analysis", "Syntax analysis", "Code optimisation", "Semantic analysis"], "a",
  "The lexical analyser (scanner) reads characters and produces tokens such as identifiers, keywords and operators.", []),
 ("Shift-reduce parsing is a kind of:", ["bottom-up parsing that reduces handles", "top-down parsing with look-ahead", "lexical analysis", "code generation"], "a",
  "A shift-reduce parser builds the parse tree from the leaves, repeatedly reducing the handle on top of its stack.", []),
 ("How many tokens does a lexical analyser find in the C statement: if (x >= 10) y = y + 1;", ["12", "10", "14", "11"], "a",
  "if ( x >= 10 ) y = y + 1 ; are 12 tokens (>= is one token).", []),
 ("A model that gives very low error on training data but much higher error on unseen data is said to be:", ["overfitting", "underfitting", "well generalised", "regularised"], "a",
  "It has memorised noise in the training set rather than learning the general pattern.", []),
 ("Which of the following is an unsupervised learning algorithm?", ["k-means clustering", "linear regression", "decision tree classifier", "logistic regression"], "a",
  "k-means groups unlabelled data into clusters; the others need labelled examples.", []),
 ("A classifier produces TP = 40, FP = 10, FN = 20 and TN = 30 on a test set. Its precision is:", ["0.80", "0.67", "0.70", "0.60"], "a",
  "Precision = TP/(TP+FP) = 40/50 = 0.80 (recall would be 40/60 = 0.67, accuracy 70/100).", []),
 ("In A* search, a heuristic h(n) is called admissible when it:", ["never overestimates the true cost to the goal", "always equals the true cost", "is always zero", "always exceeds the path cost so far"], "a",
  "Admissibility (h never above the real remaining cost) guarantees that A* with tree search finds an optimal path.", []),
 ("Renting virtual machines on which you install your own operating system and software is which cloud service model?", ["Infrastructure as a Service (IaaS)", "Software as a Service (SaaS)", "Platform as a Service (PaaS)", "Desktop as a Service (DaaS)"], "a",
  "IaaS gives processing, storage and networks; the customer controls the OS and applications.", [S_NIST]),
 ("Which of these is NOT one of the five essential characteristics of cloud computing in the NIST definition?", ["Fixed capacity bought in advance", "On-demand self-service", "Rapid elasticity", "Measured service"], "a",
  "Cloud capacity is elastic and scaled on demand; buying fixed capacity in advance is the opposite.", [S_NIST]),
 ("What mainly distinguishes a container (such as Docker) from a virtual machine?", ["Containers share the host operating system kernel", "Containers need a full guest operating system", "Containers cannot run on Linux", "Containers always use more memory"], "a",
  "Containers isolate processes but use the host kernel, so they are lighter and start faster than VMs.", []),
]
assert len(_M) == 70, len(_M)

def _rot(i, o, l):
    """Move the correct option (listed first above) to a varied position (A-D used about equally)."""
    k = (i * 3 + i // 4) % 4
    ok = o[0]; rest = o[1:]
    new = rest[:k] + [ok] + rest[k:]
    return new, "abcd"[k]


Q = []
for i, (s, o, l, e, iss) in enumerate(_M):
    o2, l2 = _rot(i, list(o), l)
    Q.append(new_mcq(i + 1, T, s, o2, l2, e, issues=iss))


# ---------------------------------------------------------------- short answers (5 marks each, three parts)
Q += [
    saq_new(1, T, """Answer the following on data structures.
a) Differentiate a stack from a queue and give one application of each. (2 marks)
b) Convert the infix expression (A + B) * C - D / E into postfix form. (1 mark)
c) State two advantages of a doubly linked list over a singly linked list. (2 marks)""",
        [("a) Stack: LIFO, insert and remove at the same end (top); queue: FIFO, insert at rear and remove at front (1 mark)", 1),
         ("a) One application each, e.g. stack: function calls/ undo/ expression evaluation; queue: print spooling/ CPU scheduling/ buffering (1 mark)", 1),
         ("b) AB+C*DE/- (1 mark)", 1),
         ("c) Any two: traversal in both directions; a node can be deleted given only a pointer to it; easier insertion before a node (1 mark each)", 2)],
        """a) A stack is a last-in first-out structure: items are added (pushed) and removed (popped) only at one end, the top. A queue is first-in first-out: items are added at the rear and removed from the front. A stack is used for function-call management, undo operations and evaluating expressions; a queue is used for print spooling, CPU scheduling and buffering data between a fast and a slow device.
b) Using operator precedence (* and / above + and -): (A + B) becomes AB+; AB+ * C becomes AB+C*; D / E becomes DE/; the subtraction gives AB+C*DE/-.
c) A doubly linked list has two pointers per node. First, it can be traversed in both forward and backward directions. Second, a node can be deleted when only a pointer to that node is known, because its predecessor is reachable through the previous pointer, and insertion before a given node is simple. The price is extra memory for the second pointer."""),
    saq_new(2, T, """Answer the following on databases.
a) What is a view in a relational database? Write an SQL statement to create a view EMP10 that holds the name and salary of employees of department 10 from table EMP(empid, name, salary, deptno). (2 marks)
b) Differentiate the SQL commands DELETE and TRUNCATE. (2 marks)
c) What is the purpose of an index on a table column? (1 mark)""",
        [("a) A view is a stored query that behaves as a virtual table (no data stored separately); useful for security and simplicity (1 mark)", 1),
         ("a) CREATE VIEW EMP10 AS SELECT name, salary FROM EMP WHERE deptno = 10; (1 mark)", 1),
         ("b) DELETE removes selected rows (WHERE allowed), is logged row by row and can fire triggers (1 mark)", 1),
         ("b) TRUNCATE removes all rows quickly, no WHERE, resets the table, usually cannot be rolled back as easily (1 mark)", 1),
         ("c) An index speeds up searching and sorting on the column (like a book index) at the cost of extra space and slower inserts/ updates (1 mark)", 1)],
        """a) A view is a named query stored in the database that appears to the user as a table but holds no data of its own; the rows are produced from the base tables each time it is used. Views hide columns and rows (security) and simplify complex queries. Statement: CREATE VIEW EMP10 AS SELECT name, salary FROM EMP WHERE deptno = 10;
b) DELETE is a data-manipulation command that removes the rows chosen by a WHERE condition (or all rows if none is given); each deleted row is logged and delete triggers fire. TRUNCATE removes all the rows of a table in one fast operation, cannot use a WHERE clause, logs very little and normally resets space or identity counters; in many systems it is treated as a data-definition command and is harder to undo.
c) An index is an additional structure (usually a B+ tree) on one or more columns that lets the DBMS find rows without scanning the whole table, so searches, joins and sorts on that column become faster. It uses extra storage and makes inserts and updates slower because the index must also be maintained."""),
    saq_new(3, T, """Answer the following on operating systems.
a) Differentiate a process from a thread. (2 marks)
b) What is a context switch? (1 mark)
c) Name two criteria used to compare CPU scheduling algorithms and define each. (2 marks)""",
        [("a) Process: program in execution with its own address space and resources; heavier to create and switch (1 mark)", 1),
         ("a) Thread: unit of execution inside a process; threads of one process share code, data and files but have own stack and registers; lighter (1 mark)", 1),
         ("b) Saving the state of the running process and loading the state of the next one so the CPU can switch; it is overhead (1 mark)", 1),
         ("c) Any two criteria with definitions: CPU utilisation, throughput, turnaround time, waiting time, response time (1 mark each)", 2)],
        """a) A process is a program in execution; it has its own address space, open files and resources, and creating or switching between processes is relatively expensive. A thread is a smaller unit of execution inside a process. All threads of a process share its code, data and open files, but each has its own program counter, registers and stack, so threads are cheaper to create and communicate faster, but a faulty thread can damage the whole process.
b) A context switch is the act of saving the context (registers, program counter, process state) of the running process in its process control block and loading the saved context of another process, so that the CPU can be given to it. It is pure overhead because no useful work is done during the switch.
c) Two criteria: waiting time is the total time a process spends in the ready queue waiting for the CPU; turnaround time is the total time from submission of a process until it completes. Others are throughput (processes completed per unit time), CPU utilisation and response time (time from a request to the first response)."""),
    saq_new(4, T, """Answer the following on computer networks.
a) Give two differences between TCP and UDP. (2 marks)
b) What is the role of the Domain Name System (DNS)? (1 mark)
c) What is Network Address Translation (NAT) and why is it used? (2 marks)""",
        [("a) Any two: TCP is connection-oriented, reliable, ordered, with flow and congestion control; UDP is connectionless, no delivery guarantee, low overhead (1 mark each)", 2),
         ("b) DNS translates domain names (e.g. rcsc.gov.bt) into IP addresses and back (1 mark)", 1),
         ("c) NAT rewrites private source addresses/ports to a public address at the router (1 mark)", 1),
         ("c) Used to save public IPv4 addresses and to hide the internal network (1 mark)", 1)],
        """a) TCP is connection-oriented: it sets up a connection, numbers and acknowledges segments, retransmits lost ones, delivers data in order and applies flow and congestion control. UDP is connectionless: it simply sends datagrams with a small header, with no guarantee of delivery or order, so it is faster and suited to DNS queries, streaming and voice.
b) DNS is the distributed naming service of the internet that translates human-friendly domain names such as a ministry's website name into the IP addresses used by routers, so that users need not remember numbers.
c) NAT is performed by a router or firewall that replaces the private source address (and port) of outgoing packets by its own public address and reverses the change for replies. It is used because public IPv4 addresses are scarce - a whole office or school can share one public address - and it also hides internal addresses from the outside."""),
    saq_new(5, T, """Answer the following on software engineering.
a) Differentiate verification from validation. (2 marks)
b) State two principles of agile software development. (2 marks)
c) What is regression testing? (1 mark)""",
        [("a) Verification: are we building the product right - checks conformance to specification/ design (reviews, inspections) (1 mark)", 1),
         ("a) Validation: are we building the right product - checks that it meets the user's real needs (testing, acceptance) (1 mark)", 1),
         ("b) Any two principles, e.g. working software delivered frequently, welcome changing requirements, customer collaboration, face-to-face communication, simplicity (1 mark each)", 2),
         ("c) Re-running earlier tests after a change to make sure existing features still work (1 mark)", 1)],
        """a) Verification asks "are we building the product right?": it checks that each work product conforms to its specification, using reviews, walkthroughs and inspections without running the code. Validation asks "are we building the right product?": it checks, usually by running the software and through user acceptance testing, that the finished system satisfies the real needs of the user.
b) Two principles of agile development: (1) working software is delivered frequently, in short iterations of a few weeks, and is the main measure of progress; (2) changing requirements are welcomed even late in development, and the customer works with the team throughout. Others are face-to-face communication, simplicity and regular reflection on how to improve.
c) Regression testing is the repeated running of previously passed tests after a change (bug fix, new feature or configuration change) to confirm that the change has not broken existing functions."""),
    saq_new(6, T, """Answer the following on information security.
a) Differentiate symmetric from asymmetric encryption. (2 marks)
b) What is a firewall? (1 mark)
c) State two measures that help staff of an office avoid phishing attacks. (2 marks)""",
        [("a) Symmetric: same secret key encrypts and decrypts; fast; key distribution problem; e.g. AES (1 mark)", 1),
         ("a) Asymmetric: public/ private key pair; slower; solves key distribution, enables signatures; e.g. RSA (1 mark)", 1),
         ("b) A firewall filters network traffic between networks according to security rules (1 mark)", 1),
         ("c) Any two: check sender and link before clicking, never give passwords by e-mail, spam filters, multi-factor authentication, awareness training, report suspicious mails (1 mark each)", 2)],
        """a) In symmetric encryption the same secret key is used to encrypt and to decrypt; algorithms such as AES are fast, but the two parties must first share the key securely. In asymmetric encryption each user has a public key and a private key: data encrypted with one can be decrypted only with the other, as in RSA. It removes the need to share a secret in advance and supports digital signatures, but is much slower, so in practice it is used to exchange a symmetric session key.
b) A firewall is a hardware or software barrier between a trusted network and an untrusted one (such as the internet) that allows or blocks traffic according to rules on addresses, ports and protocols.
c) Phishing uses fake messages to steal passwords or install malware. Staff should (1) check the sender's address and hover over links before clicking, and never give a password or OTP in reply to an e-mail or call; and (2) use multi-factor authentication and report suspicious mails to the IT section, backed by regular awareness training and a mail filter."""),
    saq_new(7, T, """Answer the following on machine learning.
a) Differentiate supervised from unsupervised learning, with one example of each. (2 marks)
b) What is overfitting? State one way to reduce it. (2 marks)
c) Why is the data divided into a training set and a test set? (1 mark)""",
        [("a) Supervised: learns from labelled examples, e.g. classification of e-mail as spam (1 mark)", 1),
         ("a) Unsupervised: finds structure in unlabelled data, e.g. clustering of customers (1 mark)", 1),
         ("b) Overfitting: model fits training noise, low training error but poor performance on new data (1 mark)", 1),
         ("b) One remedy: more data, simpler model, regularisation, cross-validation, early stopping, pruning (1 mark)", 1),
         ("c) The test set, not used in training, gives an honest estimate of performance on unseen data (1 mark)", 1)],
        """a) In supervised learning the algorithm is trained on examples that carry the correct answer (label) and learns to predict it for new inputs, e.g. a spam filter trained on mails marked spam or not spam, or predicting house prices. In unsupervised learning there are no labels and the algorithm discovers structure by itself, e.g. k-means grouping customers or villages with similar patterns into clusters.
b) Overfitting happens when a model learns the noise and details of the training data so closely that its error on training data is very low but it performs poorly on new data. It can be reduced by using more training data, choosing a simpler model, regularisation, early stopping, pruning a decision tree, or checking with cross-validation.
c) A model must be judged on data it has not seen. The training set is used to fit the model and the test set, kept aside, gives an unbiased estimate of how well it will work in real use."""),
    saq_new(8, T, """Answer the following on cloud computing.
a) Name the three cloud service models and give one example of each. (3 marks)
b) State two concerns a government office should consider before keeping citizens' data in a public cloud. (2 marks)""",
        [("a) IaaS (e.g. virtual machines from a cloud provider) (1 mark)", 1),
         ("a) PaaS (e.g. a managed database or application platform) (1 mark)", 1),
         ("a) SaaS (e.g. web-based e-mail or office suite) (1 mark)", 1),
         ("b) Any two concerns: data privacy and legal jurisdiction/ data sovereignty, security of shared infrastructure, dependence on one provider (lock-in), internet availability, cost over time (1 mark each)", 2)],
        """a) Infrastructure as a Service (IaaS) gives virtual machines, storage and networks that the customer manages, e.g. renting virtual servers. Platform as a Service (PaaS) gives a ready platform to run applications without managing servers, e.g. a managed database or application hosting service. Software as a Service (SaaS) gives a complete application through the browser, e.g. web-based e-mail or an online office suite.
b) First, data protection and sovereignty: citizens' records may be stored in another country under its laws, so the office must check legal and privacy requirements and who can access the data. Second, availability and dependence: the service needs reliable internet (a concern in remote Dzongkhags) and the office may be locked in to one provider or face rising costs. Security of shared infrastructure, encryption and backup arrangements must also be agreed in the contract."""),
]

# ---------------------------------------------------------------- case studies (50 marks each: 10 + 20 + 20)
C1 = """CASE STUDY 1: Land Records of a Dzongkhag
The Dzongkhag Administration of a western Dzongkhag keeps land and household records in paper registers and separate spreadsheets in each Gewog office. Problems: the same landowner is entered with different spellings in different files, plots are sometimes registered to two owners, and a citizen must travel to the Dzongkhag office to get a copy of a land record.
The Administration wants a central database system with these needs:
1. Each citizen has a citizen ID number, a name, a date of birth and a Gewog; a citizen can own many plots, and a plot can be jointly owned by several citizens (with a share percentage).
2. Each plot has a plot number (unique within a Gewog), an area in acres, a land type (wet land, dry land, orchard) and a Gewog.
3. Every transfer of a plot (sale, inheritance or exchange) must be recorded with its date and the old and new owners.
4. Officers in Gewog offices update records, the Dzongkhag office approves transfers, and citizens may view only their own records over the internet."""
Q += case_new(GROUP_TAG, 1, T, C1, items=[
    ("Identify the entities, their attributes and keys, and the relationships between them, and describe the entity-relationship (ER) diagram for the system.", 10,
     [("Entities: Citizen, Plot, Gewog and Transfer (and Ownership as relationship with attribute share), with correct primary keys (citizen ID, plot number + Gewog, transfer ID)", 4),
      ("Attributes listed for each entity from the case (name, date of birth, area, land type, date, etc.)", 2),
      ("Relationships with cardinality: Citizen-Plot many-to-many (Owns, with share); Gewog-Citizen and Gewog-Plot one-to-many; Transfer links a plot to old and new owners", 3),
      ("Clear description or sketch of the diagram with notation", 1)],
     """Entities and keys: CITIZEN (citizen_id PK, name, date_of_birth, gewog_id FK); GEWOG (gewog_id PK, name); PLOT (gewog_id + plot_no as composite PK, area_acres, land_type); TRANSFER (transfer_id PK, date, type of transfer: sale, inheritance or exchange, approval status).
Relationships: a Gewog has many citizens and many plots (one-to-many each). CITIZEN owns PLOT is many-to-many because a citizen can own many plots and a plot can have several joint owners; it is turned into an associative entity OWNERSHIP (citizen_id, gewog_id, plot_no, share_percent) with a composite primary key. A TRANSFER concerns one plot, has one or more old owners and one or more new owners, so it is related to PLOT (many transfers per plot) and to CITIZEN twice (as seller/old owner and as buyer/new owner).
Diagram: rectangles for the four entities, a diamond (or an associative box) for Owns with the share attribute, ellipses for attributes with the keys underlined, and crow's-foot or 1/N labels on the lines. The weak nature of plot numbers (unique only within a Gewog) is shown by the composite key."""),
    ("Convert your design into a relational schema in third normal form. Write SQL statements to (i) create the table for plot ownership with proper keys, (ii) list the names of citizens who own more than one plot, and (iii) find the total area owned by each citizen.", 20,
     [("Relational schema of at least five tables with primary and foreign keys: Gewog, Citizen, Plot, Ownership, Transfer (with old/new owner details)", 6),
      ("Reason why the schema is in 3NF (no repeating groups, no partial or transitive dependencies; Gewog name stored once)", 3),
      ("(i) CREATE TABLE for Ownership with composite primary key, foreign keys to Citizen and Plot, and a check on share", 4),
      ("(ii) Correct query with join, GROUP BY and HAVING COUNT(*) > 1", 4),
      ("(iii) Correct query with join, SUM(area) and GROUP BY", 3)],
     """Relational schema (primary keys underlined in words, foreign keys marked FK):
GEWOG(gewog_id PK, name)
CITIZEN(citizen_id PK, name, date_of_birth, gewog_id FK)
PLOT(gewog_id FK, plot_no, area_acres, land_type; PK = gewog_id + plot_no)
OWNERSHIP(citizen_id FK, gewog_id FK, plot_no FK, share_percent; PK = citizen_id + gewog_id + plot_no)
TRANSFER(transfer_id PK, gewog_id, plot_no, transfer_date, transfer_type, approved_by, approved_on; FK to PLOT)
TRANSFER_PARTY(transfer_id FK, citizen_id FK, role ('old owner' or 'new owner'), share_percent; PK = transfer_id + citizen_id + role).
Third normal form: every table has a primary key and atomic values (no repeating groups, so the many owners are in OWNERSHIP rather than columns of PLOT); every non-key attribute depends on the whole key (area and land type depend on the whole plot key, share depends on the citizen-plot pair) - no partial dependency; and no non-key attribute depends on another non-key attribute, because the Gewog name is stored only in GEWOG - no transitive dependency.
(i) CREATE TABLE ownership (citizen_id INT NOT NULL REFERENCES citizen(citizen_id), gewog_id INT NOT NULL, plot_no INT NOT NULL, share_percent NUMERIC(5,2) NOT NULL CHECK (share_percent > 0 AND share_percent <= 100), PRIMARY KEY (citizen_id, gewog_id, plot_no), FOREIGN KEY (gewog_id, plot_no) REFERENCES plot(gewog_id, plot_no));
(ii) SELECT c.name FROM citizen c JOIN ownership o ON o.citizen_id = c.citizen_id GROUP BY c.citizen_id, c.name HAVING COUNT(*) > 1;
(iii) SELECT c.citizen_id, c.name, SUM(p.area_acres) AS total_area FROM citizen c JOIN ownership o ON o.citizen_id = c.citizen_id JOIN plot p ON p.gewog_id = o.gewog_id AND p.plot_no = o.plot_no GROUP BY c.citizen_id, c.name;
(If joint ownership shares are to be counted, SUM(p.area_acres * o.share_percent / 100) is used instead.)"""),
    ("Explain how the system should (i) prevent a plot being registered to two owners at once, (ii) control who can view and change records, and (iii) protect the data against loss, since citizens will access it over the internet.", 20,
     [("(i) Integrity: primary/ foreign keys, check that shares of a plot total 100%, transactions (ACID) so a transfer is applied fully or not at all, locking for concurrent updates", 6),
      ("(ii) Access control: authentication, role-based permissions (Gewog officer, Dzongkhag approver, citizen view-only own records), audit log of every change", 6),
      ("(iii) Backup and recovery plan, redundancy, encryption of data in transit (HTTPS) and at rest, patching, protection from SQL injection and attacks", 6),
      ("Clear organisation of the answer and link to the case", 2)],
     """(i) Preventing double registration. The database enforces the rules itself: the primary key of OWNERSHIP and the foreign keys to PLOT and CITIZEN stop invalid or duplicate entries, and a trigger or application check makes sure that the shares of all owners of one plot add up to exactly 100 per cent, so a plot cannot be given in full to two different people. A transfer is run as one transaction (ACID): the old ownership rows are closed, the new ones created and the transfer record written together, or nothing is changed if any step fails. Row locks or serialisable isolation make sure that two officers handling the same plot at the same time cannot both succeed. A transfer becomes effective only after the Dzongkhag approver has approved it.
(ii) Access control. Every user logs in with a unique account and a strong password plus a second factor for officers. Role-based access control gives Gewog officers the right to enter and update records of their own Gewog, the Dzongkhag approver the right to approve transfers, and citizens read-only access to their own records through the web portal (the query is always restricted to their own citizen ID). Rights follow the principle of least privilege, and an audit log records who changed what and when so that any misuse can be traced and corrected.
(iii) Protection of data. Take regular automatic backups (for example a nightly full or incremental backup) stored in a second location, test restoring them, and keep a replica database or standby server so the service recovers quickly after hardware failure or a power cut; use UPS and a documented disaster recovery plan. Since citizens use the internet, all traffic must use HTTPS (TLS), the database must not be directly reachable from the internet, inputs must go through parameterised queries to prevent SQL injection, the servers kept patched behind a firewall, and sensitive data encrypted at rest. Records are never physically deleted, so old owners remain in the transfer history."""),
])

C2 = """CASE STUDY 2: Network and E-learning for a Central School
A Central School in a rural Dzongkhag has about 600 students and 40 staff. It has two computer laboratories of 30 computers each, an administration block with 10 computers, a library with 6 computers and a staff room with Wi-Fi. At present the buildings are not connected; students share one slow broadband line from the nearest exchange and files are carried on USB drives, which have spread viruses several times. The school has been given the private network block 192.168.10.0/24 and wants to:
1. connect the buildings in a secure local network with separate networks for the labs, administration and library/ staff Wi-Fi,
2. give all users controlled internet access and an e-learning site where teachers put lessons, and
3. keep records of marks and attendance safe, even when the power or the internet fails, which happens often during the monsoon."""
Q += case_new(GROUP_TAG, 2, T, C2, items=[
    ("Design the school network. Draw (describe) a suitable topology, list the main devices needed, and divide 192.168.10.0/24 into four equal subnets (labs, administration, library, staff Wi-Fi), giving the subnet mask, network address, usable range and broadcast address of each.", 10,
     [("Star/ extended star topology with a core switch and a switch in each block, router/ firewall to the ISP, access points, UTP/ fibre between blocks; devices listed", 3),
      ("Subnet mask 255.255.255.192 (/26), 62 usable hosts in each, and reason for the choice", 2),
      ("Four correct subnets: .0, .64, .128, .192 with ranges and broadcasts .63, .127, .191, .255", 4),
      ("Assignment of subnets to the four groups and a sensible remark (e.g. labs need 60 hosts, so fits)", 1)],
     """Topology: an extended star. Each building (lab 1, lab 2, administration, library and staff room) has its own switch connected to a core switch in the administration block (fibre or good-quality Cat6 cable between buildings). The core switch connects to a router/firewall which connects to the ISP line. Wi-Fi access points in the staff room and library connect to the switches. A star is easy to manage and one failed cable affects only one building. Devices: router/firewall, core switch, five access/ floor switches, Wi-Fi access points, a server for e-learning and file storage, cabling, UPS units and a backup device.
Subnetting: 256 addresses are divided into four equal parts of 64, so 2 bits are borrowed and the mask is /26 = 255.255.255.192 (62 usable hosts in each, enough for the 60 computers of a lab).
- Subnet 1 (labs): network 192.168.10.0, usable 192.168.10.1 - 192.168.10.62, broadcast 192.168.10.63.
- Subnet 2 (administration): network 192.168.10.64, usable .65 - .126, broadcast .127.
- Subnet 3 (library): network 192.168.10.128, usable .129 - .190, broadcast .191.
- Subnet 4 (staff Wi-Fi): network 192.168.10.192, usable .193 - .254, broadcast .255.
(The two laboratories of 30 computers share the first subnet; if they should be separate, a /27 split of that block would be used.) Static addresses are given to servers and printers, and DHCP to other devices."""),
    ("Explain the security measures the school should adopt so that its network, student records and e-learning site are protected from viruses, unauthorised access and misuse.", 20,
     [("Perimeter: firewall, separation of networks (VLANs/ subnets) so labs cannot reach the administration records, restricted Wi-Fi with WPA2/ WPA3", 5),
      ("Endpoint protection: updated antivirus, patching, disable/ scan USB drives, least privilege accounts", 5),
      ("Authentication and authorisation: individual accounts, strong passwords, roles for teachers/ students/ administrators, logs", 5),
      ("Content filtering and user awareness/ policy (acceptable use, safe use by children), backup of records; link to the case", 5)],
     """Network protection. A firewall at the router allows only the services needed and blocks everything else coming from the internet. The administration subnet, which holds marks and attendance records, is separated from the student labs and the Wi-Fi by VLANs or subnets with firewall rules, so a student's infected computer cannot reach the records. The staff Wi-Fi uses WPA2 or WPA3 with a strong passphrase and the guest or student access is kept on its own network.
Protection of computers. Install antivirus and keep it and the operating systems updated (a central update server saves the limited bandwidth). Because USB drives have spread viruses, scan them automatically, disable auto-run and, where possible, teach users to share files through the school file server or the e-learning site instead. Ordinary users do not get administrator rights, so malware cannot install itself easily.
Accounts and access. Every teacher, student and staff member has an individual account with a strong password; roles decide access (students read lessons and submit work, teachers upload content and enter marks, only the administration can change the records). Remove accounts when people leave, and keep logs of logins and changes. The e-learning site uses HTTPS and is updated regularly.
Filtering, policy and awareness. Content filtering on the internet gateway blocks harmful sites and limits bandwidth-heavy use. The school adopts an acceptable-use policy and trains students and staff on passwords, phishing, safe social media use and reporting incidents to the ICT coordinator (and, for serious incidents, to the national agencies). Regular backups of the records complete the plan."""),
    ("Propose how the school can keep the e-learning site and the records of marks and attendance available through power and internet failures, and discuss whether the site should be hosted on a school server or in the cloud.", 20,
     [("Power: UPS for server and network devices, generator/ solar backup, graceful shutdown", 4),
      ("Data safety: regular backups (local plus offsite), RAID or replica, restore testing", 5),
      ("Internet failure: local server serves lessons inside the school (works offline), second link or mobile backup, sync later", 5),
      ("Comparison of school server vs cloud (cost, control, skills, bandwidth, privacy, availability) and a reasoned recommendation (e.g. hybrid)", 6)],
     """Power failures. Put the server, core switch and router on an uninterruptible power supply (UPS) that gives enough time for a safe shutdown, and add a small generator or solar battery system for the administration block so that attendance and marks can still be entered. Surge protection protects equipment during the monsoon storms.
Protecting the data. Keep an automatic nightly backup of the records and the e-learning content on a second disk or a network storage device in another building, and a weekly copy off site (for example another school office or an encrypted cloud backup when the connection works). Use RAID mirroring on the server so one disk failure does not stop work, and test restoring a backup at least once a term.
Internet failures. A local e-learning server inside the school lets students use lessons over the school network even when the line to the ISP is down; teachers can update content and upload it or synchronise it with outside systems when the internet returns. A second connection (for example a mobile data link) can serve as a backup for important work. Attendance can be entered locally and synchronised later.
School server or cloud. A school server gives the school full control over data, works without the internet and has no monthly fee, but needs skilled staff, power backup and security care and the hardware must be bought and replaced. A cloud service needs little maintenance, scales easily and is backed up by the provider, but depends on a good internet connection (a problem in a rural area with a slow line), has recurring fees and raises questions about where student data is kept. Recommended: a hybrid - keep the lessons and the records on a local server for reliability, and use the cloud for off-site backups and for services such as e-mail, with data protection rules agreed with the provider."""),
])
PATTERN = STANDARD
