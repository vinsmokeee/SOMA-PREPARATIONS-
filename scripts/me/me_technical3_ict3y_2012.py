"""ME Technical Paper III (Subject Specialisation Paper), ICT, BCSE 2012 (IT 3 Years) - real paper (PDF sent by the
founder; exam date 14 October 2012). The PDF is a scan with no text layer: every question, option and case text was
typed from the page images (all 8 of 8 pages present). In 2012 RCSC set two ICT papers, 'IT 4 Years'
(me_technical3_ict_2012.py, group tag ict2012) and 'IT 3 Years' (this module, group tag ict3y2012, own batch name).
Unlike 2013 and 2015 the two 2012 papers share many questions; the shared ones are loaded once, in the IT 4 Years
module, and left out here (see Repeats).
Same layout as the 2025 ICT paper (the latest): Part II short answers totalling 20 marks, kept together as one group.
The 2012 paper has 4 short answers x 5 marks = 20; short answer 2 (TCP) is a repeat and is left out, so the remaining
three are re-marked to keep Part II at 20: short answer 1 (circuit vs packet switching) 5 -> 7, short answer 3 (Boolean
expression of a circuit) 5 -> 6, short answer 4 (Java interface) 5 -> 7, and numbered 1-3 here. Short answers 1 and 4
printed as unlettered questions are lettered a), b) with marks split by Claude. Section B: Case 1 printed five questions
of 10 and Case 2 1a) 5, 1b) 5, 2a) 5, 2b) 5, 3a) 5, 3b) 5, 4a) 5, 4b) 5, 5a) 5, 5b) 5 (= 50 each), kept as printed;
the lettered sub-parts inside a case question are written (i), (ii).
Fixes to the PDF: MCQ 1 option d 'no of spikes' -> 'number of spikes'; MCQ 25 the bar over C typed as C'; MCQ 26
operands typed as printed ('20, 30, +, 50, 40, -, *'); MCQ 19 'MySql' -> 'MySQL', 'ASP.Net' -> 'ASP.NET'. Case 1
'atleast' -> 'at least'. Case 2 'electronic equipments' -> 'electronic equipment', 'all the division are' -> 'all the
divisions are', 'dedicated Internet connection for available 24/7' -> 'dedicated Internet connection, available 24/7',
'These sales counter' -> 'These sales counters', 'network equipments' -> 'network equipment'.
Figure: short answer 3 logic circuit (inputs A, B, C; AND(A, B), OR(B, C), AND(B, C), an AND of the OR and the lower
AND, and a final OR giving Q; the B line crosses the C line with a hop, no junction), cropped from page 6 at 300 dpi ->
/papers/me/tech3-ict3y-2012-circuit.png; all labels read clearly.
Replaced by a new MCQ (marked new): 20 ('Which of the following is not a type of cloud computing': IaaS, Security as a
Service, PaaS, Connectivity as a Service - security as a service (SECaaS) is a recognised offering and 'connectivity as
a service' is also sold by carriers, so no single key) -> N1 (which is NOT one of the three NIST cloud service models).
Repeats (same question as in the 2012 IT 4 Years paper, which is loaded in me_technical3_ict_2012.py; NOT loaded here
and not padded): MCQ 2 (minimum TCP header size), 3 (SYN flag set), 4 (TCP field for flow control - adds 'during data
transfer'), 6 (IPv4 Destination Address and Protocol fields), 7 (spectrum of a signal), 8 (transmission impairments
EXCEPT), 9 (guided medium not affected by EM fields), 10 (microwave frequency range), 11 (IEEE 802.11), 12 (NOT a UML
behavioural diagram), 13 (fork in a UML activity diagram - options a/ b worded 'Decision making activity', 'Start
activity'), 14 (encapsulation), 15 (NOT TRUE about Java abstract classes - flawed; replaced by a new MCQ in the IT 4
Years module), 30 (most advanced WAN transmission technique = IT 4 Years MCQ 1), short answer 2 (TCP connection-
oriented, reliable; how a TCP data transfer takes place). Part I therefore has 16 MCQs here (15 real + 1 new).
No repeats of earlier live items: checked against all live ICT questions (spstems.json: 2013, 2015, 2016, 2018-2025).
Similar topic only, kept: MCQ 26 (evaluate the postfix 20 30 + 50 40 - *; live items CONVERT infix to postfix), MCQ 24
(push/ pop on stacks; the live MCQ asks which structure implements recursion), Case 1 (enhancing the RCSC CSIS: plan,
SDLC model, risk, quality, testing; the live RCSC case is a network design for the RCSC secretariat), Case 2 (DrukIT
LAN, e-mail, VPN, E-R; live network cases are for other organisations with different questions).
Keys checked by working: MCQ 25 (BC + BC' + BA = B(C + C') + BA = B + BA = B; option b is equal to B but not the
simplest form); MCQ 26 ((20 + 30) x (50 - 40) = 50 x 10 = 500); short answer 3 (Q = AB + (B + C).BC = AB + BC
= B(A + C)). MCQ 1 keyed a (instruction set, bandwidth and clock speed are the classic three characteristics:
HowStuffWorks, 'How Microprocessors Work', https://computer.howstuffworks.com/microprocessor.htm).
Drawing answers: Case 1 question 2 (model diagram optional); Case 2 questions 2(i) (LAN layout), 4(i) (connection
diagrams) and 5(i) (E-R diagram).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, ICT): BCSE 2012 (IT 3 Years), batch 1"
GROUP_TAG = "ict3y2012"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "ict"
ADDS_TO_PAPER = True  # 2025 is the latest ICT paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2012 Main Examination, Technical Paper III, IT 3 Years", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "ICT"
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]

# Only the MCQs of this paper that are not repeats of the 2012 IT 4 Years paper (see the docstring).
MCQ = r"""[
{"n": 1, "stem": "Three basic characteristics that differentiate microprocessors are:", "opts": ["Instruction set, bandwidth and clock speed", "Size, look and feel", "Design, size and number of chips", "Number of spikes, chip and processor speed"]},
{"n": 5, "stem": "______________ is a model for determining the cost of software.", "opts": ["COCOMO", "SDLC", "KLOC", "DFD"]},
{"n": 16, "stem": "The finalize method in Java programming is used for:", "opts": ["Releasing non-Java resources held by an object before it is garbage collected", "Finalising the types of variables declared in a class", "Deleting objects without references", "All of the above"]},
{"n": 17, "stem": "All the following are benefits of using stored procedures EXCEPT:", "opts": ["Create once, call many times and from many applications", "A single statement can execute multiple lines of T-SQL code", "Users can be given access to execute a stored procedure without giving permission to the objects accessed by the stored procedure", "Code reuse is minimal"]},
{"n": 18, "stem": "Locking, a concurrency control measure in databases, cannot prevent:", "opts": ["Lost updates", "Dirty reads", "Inconsistent analysis or non-repeatable reads", "Violation of a foreign key constraint"]},
{"n": 19, "stem": "The following are all relational database management solutions EXCEPT:", "opts": ["Oracle Express Edition", "MS SQL Server 2008", "MySQL", "ASP.NET"]},
{"n": 20, "stem": "Which of the following is not a type of cloud computing?", "opts": ["Infrastructure as a Service", "Security as a Service", "Platform as a Service", "Connectivity as a Service"]},
{"n": 21, "stem": "Pair programming is a(n):", "opts": ["Agile system development technique", "Programming language", "Scripting language", "Partnership between a software and a hardware programmer"]},
{"n": 22, "stem": "Which of the following cannot be used to determine the quality of software?", "opts": ["Conformance to requirements", "Fitness for purpose", "Level of satisfaction", "High cost"]},
{"n": 23, "stem": "IIS in the Windows operating system is the equivalent of ______________ in Linux.", "opts": ["Sendmail", "iptables", "Apache", "X Window"]},
{"n": 24, "stem": "The operations 'push' and 'pop' are applied on:", "opts": ["Arrays", "Enums", "Stacks", "Binary trees"]},
{"n": 25, "stem": "The simplest form of the Boolean expression F = BC + BC' + BA is: (C' means NOT C.)", "opts": ["F = B", "F = B + BA", "F = A + B", "F = A + BC"]},
{"n": 26, "stem": "The result of the postfix expression 20, 30, +, 50, 40, -, * is:", "opts": ["300", "500", "140", "60"]},
{"n": 27, "stem": "______________ is not a type of software testing.", "opts": ["Unit testing", "Integration testing", "Beta testing", "Boolean testing"]},
{"n": 28, "stem": "Shell scripting is mostly used to:", "opts": ["Program the operating system of Windows, UNIX, etc.", "Program the command line of an operating system", "All of the above", "None of the above"]},
{"n": 29, "stem": "Operator overloading in OOP is an example of:", "opts": ["Inheritance", "Polymorphism", "Garbage collection", "Encapsulation"]}
]"""

KEY = {
    1: ("a", "Microprocessors are compared by instruction set, bandwidth (bits processed per instruction/ bus width) and clock speed."),
    5: ("a", "COCOMO (Constructive Cost Model, Boehm) estimates software effort and cost, usually from KLOC."),
    16: ("a", "finalize() was meant to release non-Java resources (files, sockets) before the object is garbage collected; it is deprecated since Java 9."),
    17: ("d", "Stored procedures increase code reuse; 'code reuse is minimal' is not a benefit."),
    18: ("d", "Locking prevents lost updates, dirty reads and non-repeatable reads; foreign keys are enforced by integrity constraints, not by locking."),
    19: ("d", "ASP.NET is a web application framework, not a database management system."),
    21: ("a", "Pair programming (two programmers at one workstation) is an agile practice from Extreme Programming."),
    22: ("d", "Quality is judged by conformance to requirements, fitness for purpose and user satisfaction, not by high cost."),
    23: ("c", "IIS is Microsoft's web server; Apache HTTP Server is the common Linux equivalent."),
    24: ("c", "Push adds to and pop removes from the top of a stack (LIFO)."),
    25: ("a", "BC + BC' = B, and B + BA = B (absorption), so F = B."),
    26: ("b", "20 30 + gives 50; 50 40 - gives 10; 50 x 10 = 500."),
    27: ("d", "Unit, integration and beta testing are testing types; 'Boolean testing' is not."),
    28: ("b", "Shell scripts automate commands of the operating system's command-line interpreter (shell)."),
    29: ("b", "Operator overloading gives one operator different meanings for different types: compile-time polymorphism."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "In the NIST definition of cloud computing, which of the following is NOT one of the three service models?",
            ["Infrastructure as a Service (IaaS)", "Platform as a Service (PaaS)", "Software as a Service (SaaS)", "Community cloud"], "d",
            "NIST SP 800-145 lists three service models (IaaS, PaaS, SaaS); community cloud is one of its four deployment models (private, community, public, hybrid)."),
]
SA = [
    ("""On switching in networks:
a) Discuss the differences between circuit switching and packet switching. (5 marks)
b) Provide an example of each of the two modes of switching. (2 marks)""", 7,
     [("a) Any five differences (1 each): dedicated path set up before transfer vs no dedicated path, packets routed independently; call set-up/ tear-down phases vs none (datagram); resources reserved for the whole call (wasted when idle) vs shared on demand (efficient, statistical multiplexing); constant delay, guaranteed bandwidth vs variable delay, queuing, possible loss/ out-of-order packets; data in a continuous stream vs packets with headers and store-and-forward; billing by time/ distance vs by volume; less robust to link failure vs re-routes around failures (5)", 5),
      ("b) Examples (1 each): circuit switching - traditional telephone network (PSTN), ISDN; packet switching - the Internet/ IP networks, X.25, Frame Relay, e-mail/ web traffic (2)", 2)],
     """a) Differences:
1. Path - circuit switching sets up a dedicated physical/ logical path between the two ends before any data are sent; in packet switching there is no dedicated path, and each packet is routed through shared links (in datagram mode each packet may take a different route).
2. Phases - circuit switching has three phases (set-up, data transfer, tear-down); datagram packet switching sends at once with no set-up.
3. Use of resources - in circuit switching the bandwidth is reserved for the whole call even when nobody is talking, so it is wasted; packet switching shares links among many users on demand (statistical multiplexing), so it is efficient for bursty data.
4. Delay and quality - circuit switching gives a constant delay and guaranteed bandwidth, good for real-time voice; packet switching has variable delay (queuing at routers), and packets may be lost or arrive out of order, so protocols such as TCP must handle this.
5. Data format - circuit switching carries a continuous bit stream with no addressing per unit; packet switching splits data into packets with headers (addresses, sequence numbers) and routers store and forward them.
6. Robustness and cost - if a link fails a circuit is broken; packets can be re-routed around failures. Circuit calls are charged by time and distance; packet services are usually charged by volume or flat rate.
b) Examples: circuit switching - the traditional public switched telephone network (PSTN) and ISDN calls; packet switching - the Internet (IP networks), and X.25 and Frame Relay networks."""),
    ("""Write the Boolean expression for the circuit shown in the figure. (6 marks)""", 6,
     [("Top AND gate output = A.B (1)", 1),
      ("OR gate output = B + C; lower AND gate output = B.C (1)", 1),
      ("Middle AND gate output = (B + C).(B.C) (1)", 1),
      ("Q = A.B + (B + C).(B.C) (2)", 2),
      ("Simplified: (B + C).BC = BC, so Q = AB + BC = B(A + C) (1)", 1)],
     """Reading the circuit from left to right:
- Top AND gate: inputs A and B, output A.B.
- OR gate: inputs B and C, output B + C.
- Lower AND gate: inputs C and B, output B.C.
- Middle AND gate: inputs (B + C) and B.C, output (B + C).(B.C).
- Final OR gate: Q = A.B + (B + C).(B.C).
Simplification: (B + C).BC = B.BC + C.BC = BC + BC = BC, so Q = AB + BC = B(A + C).
Check with a truth table: Q = 1 only when B = 1 and at least one of A or C is 1 (rows ABC = 011, 110, 111)."""),
    ("""In Java programming:
a) What is an interface? (3 marks)
b) Explain briefly with the help of a Java code illustration. (4 marks)""", 7,
     [("a) Definition: a reference type that declares a set of abstract methods (and constants) that a class promises to implement - a contract; cannot be instantiated (1.5)", 1.5),
      ("a) Features/ uses (any two): a class can implement many interfaces (multiple inheritance of type); used for abstraction and loose coupling/ polymorphism; fields are public static final; since Java 8 default and static methods allowed (1.5)", 1.5),
      ("b) Correct code: interface declared with method signature(s) (1)", 1),
      ("b) Class(es) using 'implements' and providing the method bodies (2)", 2),
      ("b) Use through an interface reference showing polymorphism, with brief explanation (1)", 1)],
     """a) An interface in Java is a reference type that declares a set of method signatures (abstract methods) and constants, without implementations, which a class promises to provide - it is a contract. An interface cannot be instantiated. A class implements an interface with the keyword implements and must give bodies for all its abstract methods (or be declared abstract). A class can extend only one class but can implement many interfaces, so interfaces give a form of multiple inheritance of type. Interface fields are implicitly public static final, and methods are implicitly public abstract (since Java 8 interfaces may also have default and static methods). Interfaces support abstraction, loose coupling and polymorphism.
b) Example:
interface Shape {
    double area();            // abstract method: no body
}
class Circle implements Shape {
    private double r;
    Circle(double r) { this.r = r; }
    public double area() { return Math.PI * r * r; }
}
class Rectangle implements Shape {
    private double w, h;
    Rectangle(double w, double h) { this.w = w; this.h = h; }
    public double area() { return w * h; }
}
public class Test {
    public static void main(String[] args) {
        Shape s1 = new Circle(2);
        Shape s2 = new Rectangle(3, 4);
        System.out.println(s1.area());   // 12.566...
        System.out.println(s2.area());   // 12.0
    }
}
Shape defines what every shape must do (area()); Circle and Rectangle decide how. Code that uses a Shape reference works with any class that implements the interface (polymorphism)."""),
]
for i, (s, mk, kp, mod) in enumerate(SA):
    Q.append(dict(key=f"S{i + 1}", real=True, type="short_answer", marks=mk, topic=T, group="me-technical-3-ict3y2012-part2", pos=i + 1,
                  stem=f"Part II, question {i + 1}. {s}", key_points=kp, model=mod, issues=[],
                  image="/papers/me/tech3-ict3y-2012-circuit.png" if i == 1 else None))

C1 = """Case I: Enhancement of the Civil Service Information System (CSIS)
The RCSC would like to enhance its online information system for the civil service - the Civil Service Information System (CSIS) - to rationalise processes and include new features. Consider that you are the manager and know the following:
a. Enhancement of the existing, complex system will require experienced and expert programmers to do the work.
b. There is limited user involvement.
c. The system requires high reliability.
d. A budget is available for only this fiscal year."""

C2 = """Case II: LAN and IT services for DrukIT
You have been recruited as a systems administrator in a newly established company named DrukIT. The company deals in the sale of electronic equipment. The company has over 100 employees in different divisions, and all the divisions are housed in the same building. The company plans to open sales counters in other districts. The organisation has no IT infrastructure. The organisation, however, intends to set up a Local Area Network and have the following IT services:
1. A fast and secure local area network with a dedicated Internet connection, available 24/7.
2. A private e-mail facility for all the employees.
3. A small in-house database to manage the personnel information of the company. The database should be able to generate information on the personal details of employees (name, address, age and qualification). The system should generate details about employee leave status. Every employee is entitled to a total of one month of leave in a year. The leave can be taken as a full month or on random days.
4. A company website to upload information about the business of the company.
5. The company will buy business solution software to manage the business, which includes sales, accounting and supplier-related work.
6. The business solution software is a client-server, distributed .NET Windows application.
7. The sales counters in the districts will use the client version of the business solution to update sales information and check stock availability.
8. These sales counters must be able to access the business solution software in a reliable and secure manner.
9. The sales people in the districts should also be able to access resources on the company LAN at the head office."""


def it(q, m, kp, mod): return (q, m, kp, mod)


Q += case(GROUP_TAG, 1, T, C1, items=[
    it('1. Formulate a plan for the project "Enhancement of CSIS".', 10,
       [("Project scope and objectives defined (enhancements, processes to rationalise) and team/ roles (project manager, expert developers, analyst, tester, RCSC focal users) (2)", 2),
        ("Phases/ activities with timeline fitting the single fiscal year: requirements study of existing CSIS, design, development in increments, testing, deployment/ data migration, training, review (Gantt chart/ milestones) (4)", 4),
        ("Budget and resource plan matched to this year's funds; procurement/ hiring of experienced programmers (1)", 1),
        ("Quality/ reliability plan (reviews, testing, backup/ rollback) and risk plan (1)", 1),
        ("Communication/ user involvement plan despite limited involvement, monitoring and reporting, sign-off (2)", 2)],
       """Project plan: Enhancement of CSIS
1. Objectives and scope - list the processes to be rationalised and the new features (e.g. online transfers, leave, appraisal), what is out of scope, and success measures (e.g. processing time, uptime). Get sign-off from the RCSC management.
2. Organisation - project sponsor (RCSC), project manager, a small team of experienced developers who know the existing CSIS (or contracted experts), a business analyst, a tester/ QA, a database administrator and named RCSC focal persons.
3. Schedule (must finish within the fiscal year, e.g. 12 months):
- Month 1: study of the existing system and documentation, detailed requirements for the enhancements, prioritised list (must-have first).
- Months 2-3: design of changes (architecture, database, interfaces), test plan.
- Months 3-9: development in increments, each followed by testing and a short user review.
- Months 9-10: system, integration, performance and user acceptance testing; security testing.
- Month 11: data migration, deployment with a rollback plan, training of users and administrators.
- Month 12: support, review, close-out report; documentation handed over.
Shown as a Gantt chart with milestones.
4. Budget - costs of staff/ contracts, hardware/ software and training, matched to this year's budget, with a contingency; payments tied to milestones.
5. Quality and reliability - coding standards, code reviews, regression testing of existing functions, backups and a tested rollback.
6. Risk management - risk register (key risks: budget lapse, loss of expert staff, low user input) with owners and responses.
7. Communication - since user involvement is limited, plan fixed short review sessions, demos at the end of each increment and monthly progress reports to management; formal acceptance at the end."""),
    it("2. Which software development life cycle (SDLC) model would you recommend, and why? Explain the model's suitability.", 10,
       [("Model named and described (e.g. waterfall/ V-model, or incremental with a fixed plan) with its phases (3)", 3),
        ("Suitability linked to each condition: experienced/ expert programmers on a known existing system; limited user involvement (requirements fixed up front, little need for frequent feedback); high reliability (V-model test planning/ verification and validation at each phase); budget for one fiscal year (fixed scope, schedule and cost estimated early, clear milestones) (5)", 5),
        ("Why other models fit less well (e.g. prototyping, agile/ Scrum need high user involvement; spiral is costly and long), or limits of the choice and how they are handled (2)", 2)],
       """Recommended model: the V-model (a waterfall-type, plan-driven model). (A waterfall or incremental model with fixed scope is also acceptable if justified in the same way.)
The V-model follows sequential phases - requirements, system design, architectural design, module design, coding - and for each development phase a matching test level is planned at the same time: unit testing (module design), integration testing (architecture), system testing (system design) and acceptance testing (requirements).
Suitability for this project:
1. Experienced, expert programmers enhancing an existing system - the system and its domain are known, so requirements can be fixed at the start and a plan-driven model works well.
2. Limited user involvement - the V-model needs users mainly at the start (requirements) and the end (acceptance), unlike agile or prototyping, which depend on frequent user feedback.
3. High reliability - every phase has a planned verification and validation step and test cases are written early, so defects are found early and the system is thoroughly tested; good documentation supports maintenance.
4. Budget for only this fiscal year - scope, cost and schedule are estimated at the start with clear milestones, which makes it easier to finish within the year and to control spending.
Why not others: agile/ Scrum and prototyping need heavy, continuous user involvement and allow scope to change, which risks the budget; the spiral model suits large, high-risk new systems and is costly and slow.
Limitations: changes late in the project are costly, so requirements must be carefully reviewed and signed off at the start."""),
    it("3. What risk management activities/ processes would you undertake? Explain risk identification methods and treatments.", 10,
       [("Risk management process: plan, identify, analyse (probability x impact, risk register), plan responses, monitor and control/ review throughout (4)", 4),
        ("Risk identification methods (any three): brainstorming, checklists/ past project lessons, expert judgement/ Delphi, interviews, SWOT, assumption analysis, documentation/ WBS review, cause-and-effect diagrams (3)", 3),
        ("Treatments (avoid, reduce/ mitigate, transfer, accept) each explained with a project example (e.g. budget lapse, key programmer leaving, low user input, reliability failures) (3)", 3)],
       """Risk management activities:
1. Risk management planning - decide how risks will be handled, who is responsible, and how often they are reviewed.
2. Risk identification - list what could go wrong (e.g. budget lapses at the end of the fiscal year, expert programmers leave, users unavailable to give requirements or test, new features break existing functions, data loss during migration, security weaknesses).
3. Risk analysis - rate each risk's probability and impact (qualitatively, e.g. high/ medium/ low, or quantitatively), compute exposure (probability x impact), and rank them in a risk register.
4. Risk response planning - choose a treatment and an owner for each important risk.
5. Monitoring and control - review the register at every progress meeting, watch triggers, add new risks and check that responses work.
Risk identification methods: brainstorming with the team and stakeholders; checklists and lessons learned from earlier projects; expert judgement and the Delphi technique; interviews; SWOT analysis; assumption and constraint analysis; reviewing the plan, WBS and documentation; cause-and-effect (fishbone) diagrams.
Risk treatments:
- Avoid - change the plan to remove the risk, e.g. leave a high-risk feature out of this year's scope.
- Reduce/ mitigate - lower probability or impact, e.g. document the code and pair experts with in-house staff so knowledge is not lost; extensive regression testing and backups for reliability.
- Transfer - pass the risk to another party, e.g. a fixed-price contract with penalties, or warranties from vendors.
- Accept - for small risks, accept them and keep a contingency reserve of time and money."""),
    it("4. What do you think is the effect of software quality and schedule on cost? Describe at least five software quality attributes.", 10,
       [("Quality and cost: higher quality costs more to build (reviews, testing) but lowers rework and maintenance (cost of poor quality, defects cheaper to fix early); total life-cycle cost lower (2)", 2),
        ("Schedule and cost: compressing the schedule raises cost (more staff, overtime, Brooks's law) and lowers quality; delays also raise cost; the triple constraint of scope, time, cost and quality (3)", 3),
        ("Five quality attributes described (1 each): reliability, usability, efficiency/ performance, maintainability, portability, functionality/ correctness, security, scalability, availability (5)", 5)],
       """Effect of quality and schedule on cost:
- Quality: building in quality (reviews, standards, testing) adds cost during development, but defects found late - in testing or after release - cost many times more to fix than those found in requirements or design. Poor quality causes rework, failures, support and maintenance costs and loss of users' trust. So a moderate investment in quality lowers the total life-cycle cost; too little quality raises it.
- Schedule: cost, time, scope and quality are linked (the project management triangle). Shortening the schedule (crashing) usually raises cost - more staff, overtime, expensive experts - and adding people late can slow work further (Brooks's law); it also tends to lower quality. Delays raise cost too (staff and overheads for longer, and for CSIS the risk that the fiscal-year budget lapses). An optimal, realistic schedule gives the lowest cost.
Software quality attributes (ISO/IEC 25010 and McCall):
1. Reliability - the system works correctly without failure for a given time under given conditions (e.g. CSIS available and accurate).
2. Usability - easy to learn and use; clear screens, help and error messages.
3. Efficiency/ performance - good response time and sensible use of CPU, memory and network.
4. Maintainability - easy to understand, change, correct and test (modular, documented code).
5. Portability - can be moved to another platform/ environment with little effort.
6. Security - protects data from unauthorised access and changes (confidentiality, integrity).
7. Functionality/ correctness - does what the requirements say. (Also scalability, availability, interoperability.)"""),
    it("5. Explain software testing methods and the levels of testing.", 10,
       [("Testing methods: black-box (functional; equivalence partitioning, boundary values) and white-box (structural; statement/ branch/ path coverage) explained; grey-box; static (reviews, inspections, walkthroughs) vs dynamic; manual vs automated (5)", 5),
        ("Levels: unit testing; integration testing (top-down, bottom-up, big bang); system testing (functional and non-functional: performance, load, security, recovery); acceptance testing (UAT, alpha, beta); regression testing after changes (5)", 5)],
       """Testing methods:
1. Black-box (functional) testing - the tester checks inputs and outputs against the requirements without looking at the code; techniques include equivalence partitioning, boundary value analysis, decision tables and state transition testing.
2. White-box (structural, glass-box) testing - tests are designed from the internal code and logic to exercise statements, branches, conditions and paths (coverage); usually done by developers.
3. Grey-box testing - combines both, with partial knowledge of the internals (e.g. database structure).
4. Static testing - reviewing documents and code without running them (inspections, walkthroughs, code reviews, static analysis tools); dynamic testing runs the software.
5. Manual vs automated testing - automated test scripts are valuable for repeated regression tests.
Levels of testing:
1. Unit testing - each module, class or function is tested on its own, usually by the developer, often white-box.
2. Integration testing - units are combined and the interfaces between them are tested (top-down, bottom-up, sandwich or big-bang approaches).
3. System testing - the complete, integrated system is tested against the requirements: functional testing and non-functional testing such as performance/ load, security, usability, recovery and compatibility testing.
4. Acceptance testing - users or the client (here RCSC) test the system in a realistic environment to decide whether to accept it: user acceptance testing, alpha testing (at the developer's site) and beta testing (by real users at their sites).
Regression testing is repeated at every level after changes - very important when enhancing an existing system like CSIS, to make sure old functions still work."""),
])

Q += case(GROUP_TAG, 2, T, C2, issues=DRAW, items=[
    it("""1. Answer the following:
(i) List all the network equipment, servers, power supply requirements and other items required from the ISP, such as domain name registration, that may be required in setting up the LAN and will incur cost to the company. Also describe the use of the network equipment. (5 marks)
(ii) What is a layer 3 switch? How is it different from a bridge? (5 marks)""", 10,
       [("(i) Network equipment listed with use (any): router/ firewall (Internet and VPN), core/ layer 3 and access switches (connect PCs, VLANs), wireless access points, structured cabling, patch panels, racks, NICs (2)", 2),
        ("(i) Servers: file/ domain (AD/ DHCP/ DNS), mail server, database server, business application (.NET) server, web server (or hosted), backup (1)", 1),
        ("(i) Power: UPS, voltage stabilisers/ surge protection, generator; air conditioning in server room (1)", 1),
        ("(i) From ISP: dedicated leased line with static public IP addresses, domain name registration (.bt) and DNS hosting, web hosting if outside (1)", 1),
        ("(ii) Layer 3 switch: a switch that also routes - forwards frames by MAC address at layer 2 within a VLAN and routes between VLANs/ subnets by IP address at layer 3 in hardware (ASICs), fast inter-VLAN routing (2.5)", 2.5),
        ("(ii) Difference from a bridge: bridge works only at layer 2 using MAC addresses, joins two (few) LAN segments, one broadcast domain, usually software-based and slower, few ports; layer 3 switch many ports, separates broadcast domains, routes by IP (2.5)", 2.5)],
       """(i) Items that will cost the company:
Network equipment and its use:
- Router/ firewall (UTM) - connects the LAN to the Internet, gives NAT, firewall protection and terminates VPNs from the sales counters.
- Core layer 3 switch - the centre of the LAN; connects floor switches and servers, routes between VLANs (divisions).
- Access switches (managed, PoE) on each floor - connect PCs, printers and access points.
- Wireless access points and a controller - Wi-Fi for laptops and mobiles.
- Structured cabling (Cat 6, fibre between floors), patch panels, racks, NICs.
Servers: domain controller with DNS/ DHCP and file/ print services; mail server; database server for personnel and the business solution; .NET business application server; web server (or hosted outside); backup server/ NAS with tape or cloud backup.
Power and environment: online UPS for servers and network devices, voltage stabilisers and surge protection, a diesel generator for 24/7 operation, and air conditioning in the server room.
From the ISP: a dedicated leased line (with a backup link) for 24/7 Internet, static public IP addresses, registration of the domain name (e.g. drukit.bt or drukit.com.bt) and DNS hosting, and web/ mail hosting if not run in-house.
(ii) A layer 3 switch is a multilayer switch that does both switching and routing. It forwards frames inside a VLAN using MAC addresses (layer 2) like a normal switch, and it can also route packets between VLANs/ subnets using IP addresses (layer 3), in hardware (ASICs), so inter-VLAN routing is at wire speed. It is used as the core switch of a LAN.
Difference from a bridge: a bridge works only at layer 2, filtering and forwarding frames by MAC address between two (or a few) LAN segments; it cannot route between networks or understand IP addresses, so all connected segments remain one broadcast domain. Bridges have few ports and were often software-based and slower. A layer 3 switch has many ports, separates broadcast domains with VLANs/ subnets and routes between them, and gives much higher performance."""),
    it("""2. Answer the following:
(i) Draw a layout of the local area network, with clear labels, that exhaustively captures the specified requirements of the company. (5 marks)
(ii) Name the protocols that function on a local area network, along with their functions. (5 marks)""", 10,
       [("(i) Labelled LAN diagram: Internet/ ISP leased line - router/ firewall - DMZ (web, mail) - core layer 3 switch - access switches per division/ floor with VLANs - PCs, printers, Wi-Fi APs; server farm (AD/ DNS/ DHCP, database, .NET business application, file, backup); UPS (3)", 3),
        ("(i) Remote access shown: VPN from district sales counters and sales people to the firewall (2)", 2),
        ("(ii) Any five protocols with functions (1 each): Ethernet (IEEE 802.3) and Wi-Fi (802.11); ARP; IP; TCP/ UDP; DHCP; DNS; ICMP; STP (802.1D); VLAN tagging (802.1Q); SMB/ file sharing; SNMP; LDAP/ Kerberos (5)", 5)],
       """(i) Layout (drawn and labelled):
Internet (ISP leased line, plus backup link) -> edge router -> firewall/ UTM (also VPN gateway).
DMZ off the firewall: web server (company website) and mail gateway/ mail server.
Inside: core layer 3 switch (in the server room, on UPS) connected to:
- Server farm: domain controller with DNS/ DHCP, database server (personnel and leave database), business solution (.NET) application server, file/ print server, backup server/ NAS.
- Access switches on each floor, with a VLAN per division (e.g. Sales, Accounts, Administration/ HR, Management), connected to PCs, network printers and wireless access points (separate guest Wi-Fi VLAN).
Remote: district sales counters and travelling sales people connect over the Internet through VPN tunnels to the firewall (site-to-site VPN for counters, client VPN for sales people), reaching the business application and LAN resources.
UPS and generator supply the server room and network racks.
(ii) Protocols on a LAN and their functions:
1. Ethernet (IEEE 802.3) - frame format, MAC addressing and access to the wired medium; Wi-Fi (IEEE 802.11) for wireless access.
2. ARP - finds the MAC address that matches an IP address on the local network.
3. IP - logical addressing and routing of packets between subnets/ VLANs.
4. TCP and UDP - transport: TCP reliable, connection-oriented; UDP fast, connectionless.
5. DHCP - automatically gives IP address, mask, gateway and DNS to hosts.
6. DNS - translates names (e.g. server names, websites) into IP addresses.
7. ICMP - error reporting and diagnostics (ping).
8. STP (802.1D/ RSTP) - prevents switching loops; 802.1Q - VLAN tagging between switches.
9. SMB/ CIFS - file and printer sharing; LDAP/ Kerberos - directory look-ups and authentication; SNMP - network monitoring."""),
    it("""3. Answer the following:
(i) How would you set up the private e-mail facility? List all the required software and connectivity requirements. (5 marks)
(ii) What is SMTP? Briefly discuss how it works. (5 marks)""", 10,
       [("(i) Steps: register domain, DNS MX (and SPF/ DKIM/ DMARC) records; install and configure mail server (e.g. Microsoft Exchange, Postfix/ Dovecot, Zimbra) in DMZ or behind firewall; create user mailboxes; configure clients/ webmail; TLS, antispam/ antivirus, backup (2)", 2),
        ("(i) Software: server OS, mail server software (MTA + POP3/ IMAP), webmail, antivirus/ antispam, mail clients (Outlook/ Thunderbird), directory/ AD integration, SSL certificate (1.5)", 1.5),
        ("(i) Connectivity: dedicated Internet link with static public IP, firewall/ NAT rules for ports 25, 587, 993/ 995, 443; DNS; LAN connection for staff; VPN/ webmail for remote staff (1.5)", 1.5),
        ("(ii) SMTP: Simple Mail Transfer Protocol - application-layer protocol for sending and relaying e-mail between clients and servers and between servers; TCP port 25 (587 submission) (2)", 2),
        ("(ii) How it works: client/ MTA opens TCP connection, EHLO, MAIL FROM, RCPT TO, DATA, message, '.', QUIT; server reply codes; DNS MX look-up and relay to recipient's server, stored in mailbox; collected by POP3/ IMAP (3)", 3)],
       """(i) Setting up the private e-mail facility:
1. Register the company domain (e.g. drukit.bt) and create DNS records: an MX record pointing to the mail server, an A record for it, and SPF, DKIM and DMARC records against spoofing.
2. Install a mail server - e.g. Microsoft Exchange (fits a Windows/ .NET environment and Active Directory) or open-source Postfix (SMTP) with Dovecot (IMAP/ POP3) or Zimbra - on a server behind the firewall (or a mail gateway in the DMZ).
3. Create mailboxes for all employees (linked to directory accounts), set quotas, groups and policies.
4. Configure clients (Outlook/ Thunderbird) and webmail; secure everything with TLS (an SSL certificate), antispam and antivirus filtering, and regular backups.
Software needed: server operating system; mail server software (MTA plus IMAP/ POP3 service); webmail; antivirus/ antispam; mail clients; directory service; SSL certificate.
Connectivity needed: a dedicated 24/7 Internet connection with a static public IP address; DNS hosting; firewall/ NAT rules opening SMTP (25), submission (587), IMAPS/ POP3S (993/ 995) and HTTPS (443) for webmail; the LAN for staff; VPN or webmail for staff at the sales counters.
(ii) SMTP (Simple Mail Transfer Protocol) is the application-layer protocol used to send e-mail from a client to a mail server and to relay it between mail servers. It runs over TCP, on port 25 between servers (port 587 for client submission, with authentication and STARTTLS).
How it works: the sender's mail client (or server) opens a TCP connection to the SMTP server and they exchange text commands and numbered replies: EHLO (greeting), MAIL FROM:<sender>, RCPT TO:<recipient>, DATA, then the message headers and body ending with a line containing only '.', and QUIT. The server answers with codes such as 220 (ready), 250 (OK), 354 (start mail input) and 221 (closing). The sending server looks up the MX record of the recipient's domain in DNS, connects to that server and relays the message by SMTP; the receiving server stores it in the user's mailbox, from which the user reads it with POP3 or IMAP (SMTP only pushes mail)."""),
    it("""4. Answer the following:
(i) How would you connect the sales counter terminals securely to the company LAN? Explain your options with the help of diagrams. (5 marks)
(ii) What protocols are available for securing data transfer over the Internet? (5 marks)""", 10,
       [("(i) Option 1: site-to-site IPsec VPN over Internet (broadband/ 3G-4G) between counter router/ firewall and head-office firewall, with diagram (2)", 2),
        ("(i) Option 2: remote-access (client/ SSL) VPN for individual laptops of sales people; Option 3: leased line/ MPLS private WAN (reliable, costly); or remote desktop/ terminal services over VPN; backup link (2)", 2),
        ("(i) Recommendation with reasons (security, reliability, cost) and diagrams labelled (1)", 1),
        ("(ii) Any five protocols with purpose (1 each): TLS/ SSL (HTTPS, FTPS, SMTPS); IPsec (AH/ ESP, VPNs); SSH and SFTP/ SCP; S/MIME and PGP for e-mail; WPA2/ WPA3 for Wi-Fi links; L2TP/ IPsec, OpenVPN, WireGuard; DNSSEC; Kerberos (5)", 5)],
       """(i) Options:
1. Site-to-site IPsec VPN (recommended) - each sales counter has an Internet connection (broadband or 3G/ 4G) and a small router/ firewall that builds a permanent encrypted IPsec tunnel to the head-office firewall. Counter PCs then reach the .NET business application server as if they were on the LAN. A second link (e.g. mobile data) gives a backup.
Diagram 1: counter PCs - switch - counter router/ firewall - Internet - IPsec tunnel - head-office firewall/ VPN gateway - core switch - application and database servers.
2. Remote-access VPN - travelling sales people run a VPN client (IPsec or SSL VPN) on their laptops and log in with strong (two-factor) authentication, reaching LAN resources (file shares, application).
Diagram 2: laptop with VPN client - Internet - SSL/ IPsec VPN - head-office firewall - LAN.
3. Leased line or MPLS private WAN from the ISP - a private, reliable link to each counter with guaranteed bandwidth; secure but costly for many districts.
(Also: publish the application through remote desktop/ terminal services or a web front end over the VPN, so little data crosses the link.)
Recommendation: site-to-site IPsec VPN for counters and client VPN for sales people - secure (encryption, authentication), cheap and quick to set up; add firewall rules that let counters reach only the business application.
(ii) Protocols that secure data over the Internet:
1. TLS (successor of SSL) - encrypts and authenticates application traffic: HTTPS, secure SMTP/ IMAP/ POP3, FTPS.
2. IPsec (AH for authentication and integrity, ESP for encryption) - secures IP packets; used for VPNs (also L2TP over IPsec).
3. SSH - secure remote login and command execution; SFTP and SCP for secure file transfer.
4. S/MIME and PGP - end-to-end encryption and signing of e-mail.
5. VPN protocols such as OpenVPN and WireGuard; WPA2/ WPA3 for the wireless part; DNSSEC for authentic DNS answers; Kerberos for secure authentication."""),
    it("""5. Answer the following:
(i) Provide an E-R model for the in-house personnel database. Clearly label the E-R model with all the relevant properties such as cardinality, relationships, multi-valued attributes, etc. (5 marks)
(ii) What do you mean by Data Definition Language (DDL) in SQL? Write down three DDL statements in the context of your E-R model. (5 marks)""", 10,
       [("(i) Entities and keys: Employee (emp_id, name, address, date of birth -> derived age, qualification as multi-valued), Division/ Department, Leave (leave_id, start date, end date, days, type) (2)", 2),
        ("(i) Relationships and cardinality: Division 1:N Employee; Employee 1:N Leave; multi-valued qualification shown (double oval) or as Qualification entity; derived attributes age and leave balance (dashed oval); notation correct (3)", 3),
        ("(ii) DDL defined: SQL statements that define or change the structure (schema) of database objects - CREATE, ALTER, DROP, TRUNCATE (rename); not the data itself (2)", 2),
        ("(ii) Three correct DDL statements for the model, e.g. CREATE TABLE Employee/ Leave with keys, ALTER TABLE add column/ constraint, CREATE INDEX or DROP (3)", 3)],
       """(i) E-R model (drawn):
- Division (division_id, division_name).
- Employee (emp_id [key], name - composite (first, last), address, date_of_birth, age - derived from date_of_birth (dashed oval), qualification - multi-valued (double oval), e.g. Bachelor's degree and a diploma).
- Leave (leave_id [key], start_date, end_date, no_of_days, leave_type, approved_by).
Relationships:
- Division HAS Employee: 1 to many (each employee in one division).
- Employee TAKES Leave: 1 to many (an employee may take leave as one block of a month or on many random days; each leave record belongs to one employee) - total participation of Leave.
- Derived attribute leave_balance of Employee = 30 days (one month per year) minus the days taken in the year.
In tables, the multi-valued qualification becomes a separate relation Qualification(emp_id, qualification).
(ii) Data Definition Language (DDL) is the part of SQL used to define and change the structure (schema) of the database - tables, columns, keys, constraints, indexes and views - rather than the data in them. Main DDL commands: CREATE, ALTER, DROP, TRUNCATE (and RENAME).
Examples for this model:
1. CREATE TABLE Employee (
     emp_id INT PRIMARY KEY,
     name VARCHAR(100) NOT NULL,
     address VARCHAR(200),
     date_of_birth DATE,
     division_id INT REFERENCES Division(division_id)
   );
2. CREATE TABLE Leave (
     leave_id INT PRIMARY KEY,
     emp_id INT NOT NULL REFERENCES Employee(emp_id),
     start_date DATE NOT NULL,
     end_date DATE NOT NULL,
     no_of_days INT CHECK (no_of_days BETWEEN 1 AND 30)
   );
3. ALTER TABLE Employee ADD phone VARCHAR(15);
(Also: CREATE TABLE Qualification (emp_id INT REFERENCES Employee(emp_id), qualification VARCHAR(100), PRIMARY KEY (emp_id, qualification)); DROP TABLE ...; CREATE INDEX ...)"""),
])

PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions (6 questions)", "type": "short_answer", "count": 1, "marks_each": 20, "answer_any": None},
    {"title": "Section B: Case study (answer either Case I or Case II)", "type": "passage", "count": 2, "marks_each": 50, "answer_any": 1},
]
