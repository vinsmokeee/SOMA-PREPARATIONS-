"""ME Technical Paper III (Subject Specialisation Paper), Clinical Counselling, BCSE 2020 - real paper (PDF sent by the founder; exam held 27 Feb 2021).
Re-laid to the 2025 layout (the latest): Section A Part I 30 MCQ; Part II short questions (20 marks, one set): the 2020
paper's four 5-mark questions are kept as twelve items in that set, marks as printed (total 20);
Section B five compulsory questions x 10. The 2020 Section B had two case studies (answer one, 50 marks each): Case I
(panic attacks, Kesang: questions of 5, 10, 10, 10, 5, 10 marks) and Case II (borderline personality, Choden: 5, 10, 10,
5, 10, 10). Kept as 10-mark questions (eight in all; mocks draw five), sub-questions shown as a), b):
B1 = Case I Q1 + Q3 (diagnosis, anxiety disorders, agoraphobia, ICD-10 list; re-marked 5 + 10 -> 3 + 7);
B2 = Case I Q2 (10); B3 = Case I Q4 (10); B4 = Case I Q5 + Q6 (case management; re-marked 5 + 10 -> 3 + 7);
B5 = Case II Q1 + Q2 (diagnosis, defence mechanism, defences used; re-marked 5 + 10 -> 4 + 6);
B6 = Case II Q3 (10); B7 = Case II Q5 (10); B8 = Case II Q6 (10).
Repeats (recorded as appearances, not loaded): Case II Q4 "What is transference and counter transference?" = Clinical
Counselling 2025 Section B question 3 d); the first half of Case II Q2 "What is a defense mechanism?" = 2023 Part II 3 a)
(left out of B5; the rest of Q2 is kept).
Replaced by new MCQs (marked new): 14 (Kohlberg stage from attending church "because family and friends think he
should": conventional and "too little information" both defensible - stage depends on reasoning, not behaviour),
19 (psychological dependence "is known as" - none of the printed terms is a standard name), 20 (predicting violence:
"no effective method" is out of date - structured risk tools and past violence predict moderately well), 24 (humanistic
and behaviourist theories both minimise the unconscious), 28 (physical attractiveness statements - textbook-specific,
no defensible single answer).
Fixed: MCQ 16 statements I-III put on their own lines.
Similar topics kept (not the same question): Case II Q5 (DBT, 10 marks) - 2024 asked the therapy of choice for a BPD case
and its components (3 + 3 marks); Part II 3 b) "What is Motivational Interviewing" - 2022 asked its principles.
Figures: none.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Clinical Counselling): BCSE 2020, batch 1"
GROUP_TAG = "counsel2020"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "clinical-counselling"
ADDS_TO_PAPER = True  # 2025 is the latest Clinical Counselling paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2020 Main Examination, Technical Paper III, Clinical Counselling", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Clinical Counselling"

MCQ = r"""[
 {
  "n": 1,
  "stem": "Tashi is upset and has often felt stressed. She decides to visit a Psychologist, who then refers her to a Psychiatrist. Which of the reasons below is NOT true of Psychiatrists?",
  "opts": [
   "A Psychiatrist is a medically-trained doctor.",
   "A Psychiatrist prescribes medication.",
   "A Psychiatrist must complete a four year degree in Psychology.",
   "A Psychiatrist performs medical procedures."
  ]
 },
 {
  "n": 2,
  "stem": "Karma is visiting a counselor to deal with anxiety issues. A Cognitive Psychologist would approach therapy of him in which of the following way?",
  "opts": [
   "Interview him about his thought processes and self-talk.",
   "Provide him with medication.",
   "Give him positive or negative feedback, depending on the desired environmental outcome.",
   "Tell him he is only trying to reach his true potential and counsel him in an effort to find this."
  ]
 },
 {
  "n": 3,
  "stem": "Sonam is having trouble with his colleagues. Luckily, his workplace has some psychologist on hand for any issues. Sonam decides to go and visit them. The most likely type of Psychologist the workplace has is a/an",
  "opts": [
   "Clinical psychologist",
   "Behavioural psychologist",
   "Organisational psychologist",
   "Forensic psychologist"
  ]
 },
 {
  "n": 4,
  "stem": "Jigme is very orderly in the way he lives, and also very miserly with his money. According to Freud, these traits are associated with fixation at the _____________ stage of development.",
  "opts": [
   "oral",
   "anal",
   "phallic",
   "genital"
  ]
 },
 {
  "n": 5,
  "stem": "According to the Association for Advancement of Behaviour Therapy, each of the following is an ethical consideration in the use of psychotherapy EXCEPT",
  "opts": [
   "The goals of treatment.",
   "The fees (splitting the fees when necessary).",
   "The choice of treatment methods.",
   "Client confidentiality."
  ]
 },
 {
  "n": 6,
  "stem": "Wangdi has great admiration for his teacher. He attempts to imitate his teacher’s lifestyle and mannerisms. This is an example of",
  "opts": [
   "Displacement",
   "Projection",
   "Sublimation",
   "Introjection"
  ]
 },
 {
  "n": 7,
  "stem": "Which type of psychotherapy views the process of helping others as a form of teaching?",
  "opts": [
   "Humanistic therapy",
   "Behavior therapy",
   "Psychoanalytic therapy",
   "Client-centered therapy"
  ]
 },
 {
  "n": 8,
  "stem": "Which of the following is a situation where it is appropriate for a therapist to breach confidentiality?",
  "opts": [
   "Spouse inquiry",
   "Court order",
   "Insurance company order",
   "Relative asks a question"
  ]
 },
 {
  "n": 9,
  "stem": "Which one of the following is a fundamental concept of feminist psychotherapy?",
  "opts": [
   "An equal relationship between therapist and client.",
   "An awareness of anger over living in a sexist society.",
   "Encouragement to consider the clients' needs as valid and worthy.",
   "All of the above."
  ]
 },
 {
  "n": 10,
  "stem": "Which of the following would be good advice for someone considering a therapist?",
  "opts": [
   "Eclectic therapists are best because they can provide the widest variety of services.",
   "Student counseling centers are usually staffed by students and recent graduates who do not have much experience.",
   "Anybody can call themselves a \"psychologist.\"",
   "Referrals can be a good guide in choosing a psychologist."
  ]
 },
 {
  "n": 11,
  "stem": "__________________________ plays a significant role in equipping the student teacher for effectively guiding children and young people in their growth and development through learning.",
  "opts": [
   "Child psychology",
   "Clinical psychology",
   "Developmental psychology",
   "Educational psychology"
  ]
 },
 {
  "n": 12,
  "stem": "Which is NOT the type of question typically addressed by clinical assessment?",
  "opts": [
   "What is this person's diagnosis?",
   "What type of intervention might be optimal?",
   "Does this person have executive potential?",
   "Does this person need to be hospitalized?"
  ]
 },
 {
  "n": 13,
  "stem": "Which is the correct sequence of stages in Piaget's theory of cognitive development?",
  "opts": [
   "Sensorimotor, preoperational, concrete operational, formal operational",
   "Sensorimotor, preoperational, formal operational, concrete operational",
   "Preoperational, sensorimotor, concrete operational, formal operational",
   "Preoperational, sensorimotor, formal operational, concrete operational"
  ]
 },
 {
  "n": 14,
  "stem": "Lungten, a junior high school student, regularly attends church because his family and friends think he should. Which stage of moral reasoning is Lungten in?",
  "opts": [
   "Preconventional",
   "Conventional",
   "Postconventional",
   "Too little information to tell"
  ]
 },
 {
  "n": 15,
  "stem": "After a series of unfulfilling relationships, 30-year-old Penjor tells a friend that he doesn't want to marry because he is afraid of losing his freedom and independence. Erikson would say that Penjor is having difficulty with the psychosocial task of",
  "opts": [
   "trust versus mistrust.",
   "autonomy versus doubt.",
   "intimacy versus isolation.",
   "identity versus role confusion."
  ]
 },
 {
  "n": 16,
  "stem": "According to social learning theory, gender identity is I. A process which occurs when young children unconsciously identify with the same-sex parent. II. A result of being positively reinforced for acting in ways that conform to male and female roles. III. Learned through observing and imitating role models like their parents.",
  "opts": [
   "I only",
   "II only",
   "III only",
   "II and III only"
  ]
 },
 {
  "n": 17,
  "stem": "Which of the following is one reason given that more women than men are treated for psychological problems?",
  "opts": [
   "Women are subject to greater stress than men.",
   "As a result of cultural norms, women may be more willing to admit distress.",
   "Some forms of mental disorders are sex-linked recessive.",
   "Developmental tasks required of women are far more difficult than those required of men."
  ]
 },
 {
  "n": 18,
  "stem": "A psychosis arising from an advanced stage of syphilis, in which the disease attacks brain cells is called",
  "opts": [
   "Korsakoff's syndrome",
   "Delirium tremens",
   "Schizotypical psychosis",
   "General paresis"
  ]
 },
 {
  "n": 19,
  "stem": "Psychological dependence on mood- or behavior-altering drugs is known as",
  "opts": [
   "Drug psychosis",
   "Substance related disorder",
   "Orthopsychosis",
   "Psychotropic disorder"
  ]
 },
 {
  "n": 20,
  "stem": "The most effective method of predicting that a mental patient will commit an act of violence is by",
  "opts": [
   "Psychological tests",
   "Psychiatric interviews",
   "Psychological interviews",
   "There is no effective method"
  ]
 },
 {
  "n": 21,
  "stem": "________________ is an individual’s ability to appreciate the strengths and weaknesses of one’s own character.",
  "opts": [
   "Self-Efficacy",
   "Self-Esteem",
   "Self-Awareness",
   "Self-Regulation"
  ]
 },
 {
  "n": 22,
  "stem": "________________ is a process that chooses a preferred option or a course of actions from among a set of alternatives on the basis of given criteria or strategies.",
  "opts": [
   "Decision making",
   "Problem solving",
   "Conflict management",
   "Reasoning"
  ]
 },
 {
  "n": 23,
  "stem": "What is the appropriate order of four stages of Creative thinking?",
  "opts": [
   "Illumination, Incubation, Verification & Preparation",
   "Verification, Incubation, Illumination & Preparation",
   "Preparation, Incubation, Illumination & Verification",
   "Preparation, Illumination, Incubation & Verification"
  ]
 },
 {
  "n": 24,
  "stem": "___________ theory maximized and __________ theory minimized the role of the unconscious.",
  "opts": [
   "Trait; humanistic",
   "Psychoanalytic; behaviorist",
   "Psychoanalytic; humanistic",
   "Trait; behaviorist"
  ]
 },
 {
  "n": 25,
  "stem": "In most anxiety disorders, the person's distress is",
  "opts": [
   "focused on a specific situation.",
   "related to ordinary life stresses.",
   "greatly out of proportion to the situation.",
   "based on a physical cause."
  ]
 },
 {
  "n": 26,
  "stem": "Learning sex-appropriate behavior is greatly influenced by",
  "opts": [
   "self-reinforcement and resolution of unconscious conflicts.",
   "identification and imitation.",
   "toilet training and early feeding contacts.",
   "valuing and self-regard."
  ]
 },
 {
  "n": 27,
  "stem": "You are walking into a store when a man rudely cuts in front of you, almost shoving you, so that he may enter the store first. \"What a jerk!\" you think to yourself. As you enter the store, you see the same man performing an emergency tracheotomy on a woman with a collapsed windpipe. You have just",
  "opts": [
   "discounted a person's actions due to situational demands.",
   "self-handicapped.",
   "overemphasized the object in this action sequence.",
   "made the fundamental attribution error."
  ]
 },
 {
  "n": 28,
  "stem": "Which statement about physical attractiveness is FALSE?",
  "opts": [
   "Beauty is a factor mainly in initial acquaintances.",
   "Looks are less related to dating frequency for men than for women.",
   "For men, there is little relationship between attractiveness and the achievement of status.",
   "For marriage partners there is a tendency for attractive men to be paired with highly educated women with high incomes."
  ]
 },
 {
  "n": 29,
  "stem": "You are asked by a close friend to outline a complete text to aid her studying for a final exam. You refuse to help. Later, your friend asks if you would at least outline two chapters. Feeling guilty, you now agree to help. Your behavior is predicted by the",
  "opts": [
   "Foot-in-the-face technique",
   "High-ball effect",
   "Low-ball technique",
   "Door-in-the-face effect"
  ]
 },
 {
  "n": 30,
  "stem": "Defense mechanisms include all of the following, EXCEPT",
  "opts": [
   "Denial",
   "Splitting",
   "Talking",
   "Sublimation"
  ]
 }
]"""
FIX = {
    16: {"stem": "According to social learning theory, gender identity is\nI. A process which occurs when young children unconsciously identify with the same-sex parent.\nII. A result of being positively reinforced for acting in ways that conform to male and female roles.\nIII. Learned through observing and imitating role models like their parents."},
}
KEY = {
    1: ("c", "Psychiatrists are medical doctors who specialise in psychiatry; a psychology degree is not required."),
    2: ("a", "Cognitive therapy works on thought processes and self-talk."),
    3: ("c", "Organisational (industrial-organisational) psychologists deal with workplace issues."),
    4: ("b", "Freud linked orderliness, stinginess and obstinacy (the anal triad) to anal-stage fixation."),
    5: ("b", "Fees (and fee splitting) are not among the AABT ethical issues; goals, choice of methods and confidentiality are."),
    6: ("d", "Taking in another person's qualities and behaviour as one's own is introjection (identification)."),
    7: ("b", "Behaviour therapy treats helping as teaching (re-learning) new, adaptive behaviour."),
    8: ("b", "A court order is a legal exception to confidentiality."),
    9: ("d", "Equality, awareness of sexism and validating clients' needs are all core feminist-therapy ideas."),
    10: ("d", "Referrals from trusted sources are a good guide to choosing a therapist."),
    11: ("d", "Educational psychology prepares teachers to guide learning and development."),
    12: ("c", "Executive (management) potential is an occupational, not a clinical, question."),
    13: ("a", "Piaget: sensorimotor, preoperational, concrete operational, formal operational."),
    15: ("c", "Young adulthood: intimacy versus isolation."),
    16: ("d", "Social learning theory: reinforcement and observation/ imitation; unconscious identification is psychoanalytic."),
    17: ("b", "Cultural norms make women more willing to admit distress and seek help."),
    18: ("d", "General paresis is neurosyphilis affecting the brain."),
    21: ("c", "Knowing one's own strengths and weaknesses is self-awareness."),
    22: ("a", "Choosing a preferred option from alternatives is decision making."),
    23: ("c", "Wallas: preparation, incubation, illumination, verification."),
    25: ("c", "Anxiety disorders: distress out of proportion to the situation."),
    26: ("b", "Sex-appropriate behaviour is learned through identification and imitation."),
    27: ("d", "Blaming his character and ignoring the situation is the fundamental attribution error."),
    29: ("d", "A large request refused, then a smaller one accepted: door-in-the-face."),
    30: ("c", "Talking is not a defence mechanism."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "In Kohlberg's theory, a person who judges right and wrong by universal ethical principles of justice, even when these conflict with the law, is at which level of moral reasoning?",
            ["Preconventional", "Conventional", "Postconventional", "Concrete operational"], "c",
            "Postconventional reasoning rests on self-chosen universal principles (justice, human rights) rather than rules or approval."),
    new_mcq(2, T, "A person who needs increasing amounts of a drug to get the same effect is showing",
            ["Withdrawal", "Tolerance", "Craving", "Intoxication"], "b",
            "Tolerance: a markedly increased amount is needed for the same effect, or the same amount has much less effect."),
    new_mcq(3, T, "The single best predictor of future violence in a person with a mental disorder is",
            ["A history of past violence", "A diagnosis of schizophrenia", "Female sex", "Older age"], "a",
            "Past violent behaviour is the strongest single predictor of future violence; it is a core item of structured risk tools."),
    new_mcq(4, T, "The concept of the 'collective unconscious', containing inherited archetypes, was proposed by",
            ["Sigmund Freud", "Carl Jung", "Alfred Adler", "Carl Rogers"], "b",
            "Carl Jung described the collective unconscious and its archetypes."),
    new_mcq(5, T, "The tendency to like people or things more simply because we have seen them often is called the",
            ["Halo effect", "Mere-exposure effect", "Matching hypothesis", "Bystander effect"], "b",
            "Zajonc's mere-exposure effect: repeated exposure increases liking."),
]
CTX1 = "A client with alcohol use disorder has recently undergone medical detoxification at a hospital, and has been referred to a counselor to attend group therapy sessions. In the context of group therapy, briefly answer the following:"
CTX2 = "During a counseling session, the client expressed that she had experienced an overwhelming stress in the form of witnessing a close friend commit suicide and feeling helpless about it. Briefly answer the following:"
P2 = [
    (f"Part II 1. {CTX1} a) What is group counseling?", 1,
     [("Counselling of a small group (about 6-12) with similar concerns by a trained counsellor at the same time, using group interaction, support and feedback to bring change", 1)],
     "Group counselling is a form of counselling in which one or two trained counsellors work at the same time with a small group of clients (usually about 6-12) who share similar concerns, such as recovery from alcohol use. It uses the interaction among members - mutual support, sharing, feedback, modelling and a sense of not being alone (universality) - to help members understand themselves, learn skills and change behaviour."),
    (f"Part II 1. {CTX1} b) What are the various types of treatment groups?", 1,
     [("Any four: psychoeducational; skills development; cognitive-behavioural/ relapse prevention; support/ self-help (e.g. AA, 12-step); interpersonal process (therapy) groups", 1)],
     "Common types of treatment groups (SAMHSA's five models for substance use): psychoeducational groups (teach about alcohol, its effects and recovery); skills development groups (refusal, coping, communication and anger-management skills); cognitive-behavioural groups (change thinking and behaviour, relapse prevention); support groups (mutual support, including self-help/ 12-step groups such as Alcoholics Anonymous); and interpersonal process (psychotherapy) groups that use the group's relationships to bring change. Groups may also be open or closed, and specialised (e.g. women's, family or aftercare groups)."),
    (f"Part II 1. {CTX1} c) How do you prepare the client for the group counseling session?", 2,
     [("Pre-group screening/ assessment: readiness and suitability, physically stable after detox, motivation, risk, needs", 0.5),
      ("Explain purpose, format, schedule, size and what happens in the group; address fears and misconceptions (shame, privacy)", 0.5),
      ("Agree ground rules: confidentiality, attend sober, regular attendance, respect, no violence; informed consent", 0.5),
      ("Set personal goals, build rapport/ motivation, give an orientation session and link with individual care", 0.5)],
     "Preparation: (1) Screen and assess the client before the group - that he or she is medically stable after detoxification, motivated, suitable for a group (no acute psychosis or high suicide risk) and what his or her needs are. (2) Orient the client: explain the purpose of the group, how it works, who attends, how many sessions, time and place, and what members do; address fears (shame, stigma, speaking in front of others, privacy). (3) Agree the ground rules and obtain informed consent: confidentiality, coming sober, regular and punctual attendance, respect, listening, no violence or threats. (4) Help the client set personal goals for the group, strengthen motivation, and link group work with individual counselling and aftercare."),
    (f"Part II 1. {CTX1} d) List some group facilitation skills.", 1,
     [("Any four: active listening; reflecting; clarifying; summarising; questioning; linking; blocking; supporting; giving feedback; confronting gently; modelling; encouraging participation; managing conflict and time", 1)],
     "Group facilitation skills include active listening, reflecting feelings and content, clarifying, questioning, summarising, linking members' experiences, blocking harmful or off-task behaviour, supporting and encouraging participation of quiet members, giving and inviting feedback, gentle confrontation, modelling, self-disclosure used carefully, managing conflict, keeping time and structure, and opening and closing sessions well."),
    (f"Part II 2. {CTX2} a) What is crisis management?", 1,
     [("Immediate, short-term help for a person in acute crisis to ensure safety, reduce distress, restore coping and link to further support", 1)],
     "Crisis management (crisis intervention) is immediate, short-term, focused help given to a person whose usual coping has been overwhelmed by a stressful event. Its aims are to ensure safety, reduce acute distress, help the person regain at least the pre-crisis level of functioning and coping, and link him or her to ongoing support and treatment."),
    (f"Part II 2. {CTX2} b) What are some of the guidelines for crisis management?", 1,
     [("Ensure safety and assess risk (suicide); establish rapport, calm empathic listening; define the problem; give support; explore coping and alternatives; make a concrete plan; obtain commitment; follow up/ refer", 1)],
     "Guidelines (e.g. James and Gilliland's six steps, Roberts' seven stages): act quickly; ensure the client's safety and assess risk, including suicide; establish rapport and listen calmly and empathically; define the problem from the client's view; give support and normalise reactions; explore resources, coping and alternatives; make a concrete, short-term plan with the client; obtain commitment; involve family and supports; and follow up or refer for further care."),
    (f"Part II 2. {CTX2} c) What are suicide indirect warning signs?", 1,
     [("Any four: giving away possessions; putting affairs in order (will); saying goodbye; withdrawal from friends and activities; sudden calm after depression; hopeless or veiled statements ('soon I won't be a problem'); increased alcohol/ drug use; reckless behaviour; preoccupation with death; change in sleep/ appetite", 1)],
     "Indirect (veiled or behavioural) warning signs include: giving away valued possessions; putting affairs in order or making a will; saying goodbye; withdrawing from friends, family and activities; a sudden calm or cheerfulness after a period of depression; veiled statements such as 'soon you won't have to worry about me' or 'what's the point of living'; increased use of alcohol or drugs; reckless behaviour; preoccupation with death in talk, writing or drawing; and marked changes in sleep, appetite or self-care."),
    (f"Part II 2. {CTX2} d) List some risk factors for suicide.", 2,
     [("Previous suicide attempt; mental disorder (depression, bipolar, psychosis, personality disorder); substance use", 0.5),
      ("Exposure to/ bereavement by suicide (as this client); family history of suicide", 0.5),
      ("Hopelessness, recent loss or crisis, relationship, financial or work problems; social isolation", 0.5),
      ("Access to lethal means; chronic illness or pain; history of abuse/ trauma; male sex, older age or youth", 0.5)],
     "Risk factors for suicide: a previous suicide attempt (strongest); mental disorders - depression, bipolar disorder, schizophrenia, personality disorders; alcohol and drug use; exposure to the suicide of a family member or friend (as for this client) and a family history of suicide; hopelessness; recent loss, relationship breakdown, financial, legal or work problems; social isolation and lack of support; access to lethal means; chronic physical illness or pain; childhood abuse and trauma; stigma and barriers to care; and demographic factors (men, older people and young people)."),
    ("Part II 3. Briefly answer the following: a) List the dysfunctional roles taken on by people with co-dependency.", 1.5,
     [("Any of (Wegscheider-Cruse family roles): enabler/ caretaker, hero, scapegoat, lost child, mascot (clown); also rescuer, martyr, victim, people-pleaser", 1.5)],
     "Dysfunctional roles in families affected by addiction (Wegscheider-Cruse): the enabler or caretaker (covers up, rescues and takes over responsibilities of the dependent person), the family hero (over-achiever who brings pride to the family), the scapegoat (acting-out child who draws blame and attention), the lost child (quiet, withdrawn, avoids conflict) and the mascot or clown (uses humour to relieve tension). Co-dependent people also often take on rescuer, martyr, victim or people-pleaser roles."),
    ("Part II 3. Briefly answer the following: b) What is Motivational Interviewing?", 2,
     [("Collaborative, person-centred, goal-oriented counselling style (Miller and Rollnick) to strengthen a person's own motivation and commitment to change by exploring and resolving ambivalence", 1),
      ("Spirit (partnership, acceptance, compassion, evocation), OARS skills and four processes (engaging, focusing, evoking, planning); elicit change talk", 1)],
     "Motivational interviewing (Miller and Rollnick) is a collaborative, person-centred, goal-oriented style of counselling that strengthens a person's own motivation and commitment to change by exploring and resolving ambivalence, rather than persuading or confronting. Its spirit is partnership, acceptance, compassion and evocation; it uses OARS skills (open questions, affirmations, reflective listening, summaries) and four processes - engaging, focusing, evoking and planning - eliciting and strengthening the client's own change talk. It is widely used in substance use disorders."),
    ("Part II 3. Briefly answer the following: c) Family Therapy", 1.5,
     [("Psychotherapy that treats the family as a system, working with members together to improve communication, roles, boundaries and conflict", 0.75),
      ("Models (structural - Minuchin, strategic, systemic, Bowen, behavioural) and uses (addiction: reduce enabling, support recovery; child, eating and psychotic disorders)", 0.75)],
     "Family therapy is a form of psychotherapy that sees the family as a system and works with family members together, rather than only the identified patient, to change the patterns of interaction that maintain problems. It aims to improve communication, roles, boundaries, problem-solving and support. Main models: structural (Minuchin), strategic, systemic (Milan), Bowenian and behavioural/ psychoeducational. In addiction it helps the family understand the illness, stop enabling and co-dependent behaviour and support recovery; it is also used for child and adolescent problems, eating disorders and schizophrenia (reducing expressed emotion)."),
    ("Part II 4. Explain the addiction model of reward pathway or cycle in the brain.", 5,
     [("Reward (mesolimbic dopamine) pathway: ventral tegmental area -> nucleus accumbens -> prefrontal cortex; natural rewards release dopamine and reinforce behaviour", 1),
      ("Drugs cause a large, rapid dopamine surge -> euphoria and strong reinforcement (positive reinforcement); cues become conditioned", 1),
      ("Repeated use -> neuroadaptation: fewer dopamine receptors, tolerance, blunted response to natural rewards", 1),
      ("Addiction cycle (Koob and Volkow): binge/ intoxication (basal ganglia) -> withdrawal/ negative affect (extended amygdala, stress systems; negative reinforcement) -> preoccupation/ anticipation (prefrontal cortex: craving, poor control)", 1.5),
      ("Result: compulsive use despite harm and relapse with cues and stress", 0.5)],
     "The brain's reward pathway is the mesolimbic dopamine system: neurons from the ventral tegmental area (VTA) release dopamine in the nucleus accumbens, with links to the prefrontal cortex, amygdala and hippocampus. Natural rewards (food, sex, social contact) release dopamine, which produces pleasure and teaches us to repeat the behaviour. Addictive drugs (alcohol, opioids, nicotine, stimulants, cannabis) cause a much larger and faster dopamine surge, producing euphoria and powerful reinforcement; cues linked with use (people, places, objects) become conditioned and later trigger craving. With repeated use the brain adapts: dopamine receptors and release fall, tolerance develops and natural rewards feel less pleasurable. Koob and Volkow describe a three-stage cycle: (1) binge/ intoxication - reward and habit formation in the basal ganglia; (2) withdrawal/ negative affect - the extended amygdala and stress systems (CRF, noradrenaline) produce dysphoria, anxiety and irritability, so the person uses to relieve distress (negative reinforcement); (3) preoccupation/ anticipation - impaired prefrontal control and strong craving lead back to use. The cycle repeats and deepens, giving compulsive use despite harm and a high risk of relapse with cues and stress."),
]
for i, (s, mk, kp, mod) in enumerate(P2):
    Q.append(dict(key=f"S{i + 1}", real=True, type="short_answer", marks=mk, topic=T, group=f"me-technical-3-{GROUP_TAG}-part2", pos=i + 1,
                  stem=f"{s} ({mk} marks)", key_points=kp, model=mod))
CASE1 = """Case I. In the middle of the night, 29-year-old Kesang wakes up her husband with complaints of "I think I am going crazy"; and her husband brings her to the Emergency Department. She states that for the past 3 months she has been experiencing sudden episodes of palpitations, sweating, trembling, shortness of breath, chest pain, dizziness and feeling as if she was going to die. She states that the first time this happened was when she was walking down the street, not thinking about "anything in particular". The episode lasted approximately 15 minutes, although the patient says that it felt like it lasted much longer.
Since that time she has had similar episodes once or twice a day that have occurred unexpectedly in different situations. As a result, she finds herself worrying almost constantly about when she is going to have another attack. She denies having any other symptoms. She has been to the Emergency Department twice in the past 2 weeks, convinced that she is going to have another heart attack.
The next day, the case was transferred to the Psychiatric ward. Kesang was managed with anxiolytics and SSRI medications. She was then referred to the Clinical Counselor for psychological assessment and counseling sessions."""
CASE2 = """Case II. 23-year-old Choden is admitted to the inpatient psychiatric unit after slashing both wrists when her therapist left for a week's vacation. The cuts were superficial and did not require stitches. She says that she is angry with her psychiatrist for "abandoning her". She claims that she is often depressed, although the depression lasts "only a couple of hours". When she was first admitted to the hospital, she told the admitting psychiatrist that she heard a voice telling her that "she will never amount to anything", but she subsequently denies having heard the voice. This is the patient's fourth hospital admission, and all of them have been precipitated by someone in her life leaving. After three days in the unit, the patient's psychiatry resident doctor gets into an argument with the nursing staff. He says that she has been behaving very well, responding to his therapy, and is deserving of an out pass. The nurse claims that the patient has not been following unit rules, sleeping through her group meetings, and ignoring the limits set. Both parties go to the head of department complaining about the other."""
B = [
    (CASE1 + """
a) In accordance with the case profile and scenario, what is the most likely diagnosis? (1 mark)
b) What are anxiety disorders? (2 marks)
c) What is agoraphobia? (2 marks)
d) What are the various anxiety disorders as per WHO, ICD-10? (5 marks)""",
     [("a) Panic disorder (recurrent unexpected panic attacks with persistent worry about further attacks; no avoidance described - without agoraphobia)", 1),
      ("b) Group of mental disorders with excessive, persistent fear/ anxiety out of proportion to the situation, with physical (autonomic) symptoms, worry and avoidance, causing distress or impaired functioning", 2),
      ("c) Fear/ avoidance of situations where escape may be difficult or help unavailable if panic-like symptoms occur (crowds, queues, public transport, open or enclosed places, being away from home alone); with or without panic disorder", 2),
      ("d) F40 phobic anxiety disorders: agoraphobia (with/ without panic disorder), social phobias, specific (isolated) phobias", 2.5),
      ("d) F41 other anxiety disorders: panic disorder (episodic paroxysmal anxiety), generalized anxiety disorder, mixed anxiety and depressive disorder, other mixed anxiety disorders (related neurotic group: F42 OCD, F43 stress reactions/ PTSD)", 2.5)],
     """a) Panic disorder: recurrent, unexpected panic attacks (palpitations, sweating, trembling, breathlessness, chest pain, dizziness, fear of dying or going crazy, peaking within minutes) followed by persistent worry about further attacks for more than a month, with repeated emergency visits; physical causes such as a heart attack need to be excluded. No avoidance is described, so it is panic disorder without agoraphobia.
b) Anxiety disorders are a group of mental disorders in which fear and anxiety are excessive, persistent and out of proportion to the actual situation, with psychological symptoms (worry, apprehension, irritability, poor concentration), physical (autonomic) symptoms (palpitations, sweating, tremor, breathlessness) and behavioural avoidance, causing significant distress or impairment in daily functioning. They are among the commonest mental disorders and are treatable.
c) Agoraphobia is marked fear or anxiety about, and avoidance of, situations from which escape might be difficult or help might not be available if panic-like or embarrassing symptoms occur - for example crowds and queues, public transport, open spaces, shops or cinemas, and being outside the home alone. The person avoids these situations, needs a companion or endures them with intense fear. It can occur with or without panic disorder.
d) ICD-10 anxiety disorders (in the block 'neurotic, stress-related and somatoform disorders', F40-F48):
F40 Phobic anxiety disorders: F40.0 agoraphobia (without or with panic disorder); F40.1 social phobias; F40.2 specific (isolated) phobias; F40.8 other and F40.9 unspecified phobic anxiety disorder.
F41 Other anxiety disorders: F41.0 panic disorder (episodic paroxysmal anxiety); F41.1 generalized anxiety disorder; F41.2 mixed anxiety and depressive disorder; F41.3 other mixed anxiety disorders; F41.8 other specified and F41.9 unspecified anxiety disorder.
Closely related in the same block: F42 obsessive-compulsive disorder and F43 reaction to severe stress and adjustment disorders (acute stress reaction, PTSD). (ICD-11, now replacing ICD-10, groups 'anxiety or fear-related disorders' separately from OCD and stress-related disorders.)"""),
    (CASE1 + """
How will you perform psychological assessment in this case? (10 marks)""",
     [("Rapport, explanation and consent; safe, private setting; collateral history from the husband", 1.5),
      ("Detailed history: attacks (onset, frequency, duration, symptoms, triggers), anticipatory anxiety, avoidance, impact on work and family; past psychiatric and medical history (rule out cardiac, thyroid, hypoglycaemia); caffeine, alcohol, drugs; family and personal history; premorbid personality; stressors and coping", 3),
      ("Mental status examination: appearance, anxious affect, speech, thought content (fear of dying/ going crazy, catastrophic thoughts), perception, cognition, insight", 2),
      ("Rating scales and records: Panic Disorder Severity Scale, GAD-7/ Beck Anxiety Inventory/ HAM-A, PHQ-9 for depression; panic diary; cognitive assessment of catastrophic misinterpretation", 2),
      ("Risk assessment (suicide), comorbidity (depression, agoraphobia, substance use); formulation (5 Ps) and feedback/ plan", 1.5)],
     """1. Preparation and rapport: see her in a calm, private setting, introduce yourself, explain the purpose of assessment, obtain consent and build trust; with her permission, obtain a collateral history from her husband.
2. Clinical interview (history): presenting complaint - first attack, frequency, duration, symptoms during attacks, situations and triggers, what she does during an attack, the fear of a heart attack or going crazy; anticipatory anxiety and worry between attacks; any avoidance (agoraphobia); effect on sleep, work, household and marriage. History of present illness and recent stressors. Past psychiatric history and treatment; past medical history and results of medical tests (to exclude cardiac disease, thyroid disease, hypoglycaemia, asthma); medicines, caffeine, alcohol, tobacco, doma and drug use or withdrawal; family history of anxiety or depression; personal history (childhood, education, marriage, work, trauma); premorbid personality; social support and coping style.
3. Mental status examination: appearance and behaviour (restless, tremulous), speech, mood and affect (anxious), thought content (catastrophic thoughts, fear of dying, preoccupation with health), perception, cognition and orientation, insight into the psychological nature of the attacks, and judgement.
4. Standardised tools: Panic Disorder Severity Scale, GAD-7, Beck Anxiety Inventory or Hamilton Anxiety Rating Scale, Agoraphobic Cognitions Questionnaire, PHQ-9 to screen for depression; ask her to keep a panic diary (time, situation, sensations, thoughts, response). Assess her cognitive pattern - catastrophic misinterpretation of bodily sensations (Clark's model) and safety behaviours.
5. Risk and comorbidity: assess suicide risk, depression, agoraphobia and substance use.
6. Formulation and feedback: bring the information together in a formulation (predisposing, precipitating, perpetuating and protective factors), confirm the diagnosis with the team, explain the findings to her in simple words (panic attacks are not dangerous) and agree goals and a counselling plan (psychoeducation, breathing and relaxation, CBT with interoceptive exposure)."""),
    (CASE1 + """
What are some of the causes of anxiety? (10 marks)""",
     [("Genetic and family factors; temperament (behavioural inhibition, neuroticism)", 1.5),
      ("Neurobiology: amygdala/ fear circuit over-activity, GABA, serotonin and noradrenaline (locus coeruleus) imbalance, HPA-axis/ stress hormones; panic: CO2/ suffocation false alarm", 2),
      ("Medical conditions (hyperthyroidism, arrhythmias, hypoglycaemia, phaeochromocytoma, asthma/ COPD) and substances (caffeine, stimulants, alcohol/ benzodiazepine withdrawal, cannabis, steroids)", 2),
      ("Psychological: psychodynamic (unresolved conflict, signal anxiety); behavioural (conditioning, avoidance maintained by negative reinforcement); cognitive (catastrophic misinterpretation, overestimation of threat, anxiety sensitivity)", 2.5),
      ("Social/ environmental: stressful life events, trauma, childhood adversity, overprotective or anxious parenting, work, financial and relationship stress, loss", 2)],
     """Anxiety usually results from an interaction of biological, psychological and social factors.
1. Genetic and temperamental: anxiety disorders run in families (heritability about 30-50%); a temperament of behavioural inhibition and high neuroticism increases risk.
2. Neurobiological: over-activity of the fear circuit (amygdala) with weak prefrontal control; imbalance of neurotransmitters - reduced GABA activity, altered serotonin and increased noradrenaline from the locus coeruleus; over-active stress (HPA) axis and cortisol. In panic disorder, hypersensitivity to carbon dioxide (the 'suffocation false alarm' theory) and lactate.
3. Medical conditions that cause or mimic anxiety: hyperthyroidism, cardiac arrhythmias, hypoglycaemia, phaeochromocytoma, asthma and COPD, vestibular disorders.
4. Substances: caffeine, nicotine, stimulants (amphetamines, cocaine), cannabis, steroids and thyroxine; withdrawal from alcohol, benzodiazepines or opioids.
5. Psychological: psychodynamic - anxiety as a signal of unresolved unconscious conflict; behavioural - fear learned by classical conditioning and maintained by avoidance (negative reinforcement; Mowrer's two-factor theory) and by observing anxious models; cognitive - catastrophic misinterpretation of normal bodily sensations (e.g. palpitations read as a heart attack, as in Kesang), overestimation of danger, intolerance of uncertainty, high anxiety sensitivity and low sense of control.
6. Social and environmental: stressful life events (loss, illness, conflict), trauma and abuse, childhood adversity, overprotective or anxious parenting, work, financial and relationship pressures, lack of support."""),
    (CASE1 + """
a) What is case management? (3 marks)
b) What are the basic principles of case management? (7 marks)""",
     [("a) Collaborative process of assessment, planning, facilitation, care coordination, monitoring, evaluation and advocacy to meet a client's health and psychosocial needs using available services and resources", 2),
      ("a) A named case manager is the single point of contact who links the client with services and ensures continuity", 1),
      ("b) Client-centred, individualised and holistic (biopsychosocial) care; respect for autonomy and self-determination", 1.5),
      ("b) Strengths-based, recovery-oriented, empowering the client and family", 1),
      ("b) Collaboration and coordination with the multidisciplinary team and agencies; continuity of care", 1.5),
      ("b) Accessibility, advocacy and linking to resources; efficient use of resources", 1),
      ("b) Confidentiality, ethics and cultural sensitivity; documentation; regular monitoring and evaluation of outcomes", 2)],
     """a) Case management is a collaborative process of assessment, planning, facilitation, care coordination, monitoring, evaluation and advocacy for the options and services needed to meet a client's health and psychosocial needs, using communication and available resources to promote quality and cost-effective outcomes (Case Management Society of America). A named case manager acts as the single point of contact who links the client to services and ensures continuity of care. Its process: intake, assessment, care planning, linking, monitoring, advocacy, review and discharge.
b) Basic principles: (1) client-centred - the plan is built around Kesang's needs, goals and preferences; (2) individualised and holistic - covers medical, psychological, social and practical needs; (3) respect for autonomy and self-determination, with informed consent; (4) strengths-based and recovery-oriented - builds on her and her family's strengths and empowers them; (5) collaboration and coordination with the multidisciplinary team (psychiatrist, physician, nurse, counsellor, social worker) and outside agencies; (6) continuity of care - smooth transition from ward to outpatient and community follow-up; (7) accessibility and advocacy - linking her with services and resources and removing barriers; (8) confidentiality, ethical practice and cultural sensitivity; (9) accurate documentation and communication; (10) regular monitoring and evaluation of progress and outcomes, adjusting the plan; (11) efficient and equitable use of resources."""),
    (CASE2 + """
a) In accordance with the case profile and scenario, what is the most likely diagnosis? (2 marks)
b) What defense mechanism is being employed by the patient? (2 marks)
c) Enumerate defense mechanisms used by these patients. (6 marks)""",
     [("a) Borderline personality disorder (ICD-10 emotionally unstable personality disorder, borderline type): self-harm after real or perceived abandonment, intense anger, brief mood swings, transient stress-related psychotic symptoms, repeated admissions", 2),
      ("b) Splitting: staff seen as all-good (resident) or all-bad (nurses), so the team becomes divided (staff splitting)", 2),
      ("c) Any six, explained (1 each): splitting; projective identification; primitive idealisation and devaluation; projection; denial; acting out; dissociation; omnipotence; passive aggression; regression", 6)],
     """a) Borderline personality disorder (ICD-10: emotionally unstable personality disorder, borderline type). Supporting features: self-harm (wrist cutting) in response to separation, frantic efforts to avoid real or imagined abandonment, intense inappropriate anger ('abandoning her'), very brief episodes of depressed mood lasting hours (affective instability), a transient stress-related psychotic-like experience (a voice) later denied, recurrent admissions each precipitated by someone leaving, and unstable relationships with staff.
b) Splitting: she cannot hold good and bad aspects of a person together, so she presents her 'good' side to the resident (who idealises her) and her 'bad' side to the nurses (whom she devalues), and the staff themselves become divided and argue (staff splitting). Projective identification also contributes.
c) Defence mechanisms commonly used by patients with borderline personality disorder (Kernberg's primitive defences): (1) splitting - seeing self and others as all good or all bad; (2) projective identification - projecting unwanted feelings onto others and unconsciously pressuring them to feel or act them out; (3) primitive idealisation and devaluation - rapidly switching between over-valuing and despising people; (4) projection - attributing one's own unacceptable feelings to others; (5) denial - refusing to acknowledge painful reality (e.g. denying the voice); (6) acting out - expressing feelings through impulsive actions such as self-harm; (7) dissociation; (8) omnipotence; (9) passive aggression; (10) regression. Recognising these, the team should share information, keep consistent limits and discuss the patient together rather than blaming each other."""),
    (CASE2 + """
What are personality disorders? What are the categories of personality disorders? (10 marks)""",
     [("Definition: enduring, pervasive and inflexible pattern of inner experience and behaviour that deviates markedly from cultural expectations (cognition, affect, interpersonal functioning, impulse control), onset in adolescence/ early adulthood, stable over time, causing distress or impairment; not due to another mental disorder, substance or medical condition", 3),
      ("Cluster A (odd, eccentric): paranoid, schizoid, schizotypal", 2),
      ("Cluster B (dramatic, emotional, erratic): antisocial, borderline, histrionic, narcissistic", 2),
      ("Cluster C (anxious, fearful): avoidant, dependent, obsessive-compulsive", 2),
      ("ICD-10 F60 names (dissocial, emotionally unstable - impulsive and borderline types, anankastic, anxious/ avoidant) or ICD-11 severity with trait domains; also personality change due to a medical condition, other specified/ unspecified", 1)],
     """Personality disorders are enduring patterns of inner experience and behaviour that deviate markedly from the expectations of the person's culture, shown in at least two areas - thinking (ways of seeing self, others and events), emotional responses, interpersonal functioning and impulse control. The pattern is inflexible and pervasive across many situations, begins in adolescence or early adulthood, is stable over time, and causes significant distress or impairment in social, occupational or other functioning; it is not better explained by another mental disorder, a substance or a medical condition (DSM-5).
Categories (DSM-5 clusters):
Cluster A - odd or eccentric: paranoid (distrust and suspicion), schizoid (detachment, restricted emotion), schizotypal (eccentric behaviour, odd beliefs, discomfort in close relationships).
Cluster B - dramatic, emotional or erratic: antisocial (disregard for and violation of others' rights), borderline (instability of relationships, self-image and affect, impulsivity, self-harm - as in Choden), histrionic (excessive emotionality and attention-seeking), narcissistic (grandiosity, need for admiration, lack of empathy).
Cluster C - anxious or fearful: avoidant (social inhibition, feelings of inadequacy, sensitivity to criticism), dependent (excessive need to be taken care of, clinging), obsessive-compulsive (preoccupation with orderliness, perfectionism and control).
Others: personality change due to another medical condition; other specified and unspecified personality disorder. ICD-10 (F60) uses similar types - paranoid, schizoid, dissocial, emotionally unstable (impulsive and borderline types), histrionic, anankastic, anxious (avoidant) and dependent. ICD-11 replaces the types with a single diagnosis graded mild, moderate or severe, with trait domains (negative affectivity, detachment, dissociality, disinhibition, anankastia) and a borderline pattern specifier."""),
    (CASE2 + """
What is Dialectical Behavior Therapy (DBT)? (10 marks)""",
     [("Definition and origin: a cognitive-behavioural therapy developed by Marsha Linehan for chronically suicidal people with borderline personality disorder; dialectics - balancing acceptance (validation) and change", 2),
      ("Biosocial theory: emotional vulnerability plus an invalidating environment causes pervasive emotion dysregulation", 1.5),
      ("Modes: weekly individual therapy; group skills training; telephone (in-the-moment) coaching; therapist consultation team", 2),
      ("Four skills modules: mindfulness, distress tolerance, emotion regulation, interpersonal effectiveness", 2),
      ("Treatment targets hierarchy (life-threatening, therapy-interfering, quality-of-life-interfering behaviours, skills); tools - diary card, chain analysis, validation, problem-solving, contingency management", 1.5),
      ("Evidence and uses: reduces self-harm, suicide attempts and admissions; also used for substance use, eating disorders, adolescents (DBT-A)", 1)],
     """Dialectical Behaviour Therapy (DBT) is a structured, evidence-based cognitive-behavioural therapy developed by Marsha Linehan (late 1980s-1990s) for chronically suicidal people with borderline personality disorder. 'Dialectical' means balancing and combining opposites - above all acceptance (validating the person's feelings as understandable) and change (teaching new skills and behaviour) - and moving from 'either-or' thinking to 'both-and' thinking.
Theory: the biosocial model - a biological emotional vulnerability (high sensitivity, intense reactions, slow return to baseline) interacting with an invalidating environment leads to pervasive emotion dysregulation, of which self-harm and impulsive behaviours are attempts to cope.
Modes of standard DBT (about one year): (1) weekly individual therapy, which works on motivation and applies skills to the patient's problems; (2) weekly group skills training; (3) telephone coaching to help use skills in crises in real life; (4) a therapist consultation team that supports the therapists and keeps them effective and consistent (useful against staff splitting as in this case).
Skills modules: mindfulness (core skill - observing, describing, participating non-judgementally); distress tolerance (getting through crises without making things worse - distraction, self-soothing, radical acceptance, TIP skills); emotion regulation (understanding and naming emotions, reducing vulnerability, changing unwanted emotions, opposite action); interpersonal effectiveness (asking for what one needs, saying no, keeping relationships and self-respect - DEAR MAN, GIVE, FAST).
Structure: a hierarchy of targets - first life-threatening behaviours (suicide, self-harm), then therapy-interfering behaviours (missing sessions, breaking rules), then quality-of-life-interfering behaviours (substance use, unstable relationships), and building skills. Tools include diary cards, behavioural chain analysis of each self-harm episode, validation, problem-solving, exposure and contingency management.
Evidence: DBT reduces self-harm, suicide attempts, emergency visits and hospital admissions in borderline personality disorder; adapted versions are used for substance use, eating disorders, adolescents (DBT-A) and others. For Choden, DBT would address her self-harm after abandonment, anger and the splitting among staff."""),
    (CASE2 + """
How will you perform a four-step procedure for suicide intervention? (10 marks)""",
     [("Step 1 - Recognise and engage: notice warning signs (self-harm after separation, anger, hopelessness), build rapport, ask directly and calmly about suicidal thoughts", 2.5),
      ("Step 2 - Assess risk: ideation, plan, intent, means and lethality, previous attempts, risk factors (BPD, repeated self-harm, abandonment) and protective factors; classify low/ moderate/ high", 2.5),
      ("Step 3 - Intervene and keep safe: do not leave alone if high risk, remove means, observation on the ward, crisis support, collaborative safety plan, involve family/ supports", 2.5),
      ("Step 4 - Refer and follow up: inform the psychiatrist/ team, treat the underlying disorder (DBT, medication for comorbidity), consistent team approach, document, follow-up after discharge and review of the safety plan", 2.5)],
     """A four-step approach to suicide intervention (steps are named differently in different training models; the content is the same):
Step 1 - Recognise and engage: notice warning signs - in Choden, self-harm after separation, anger at being 'abandoned', brief depressive episodes and repeated admissions. Build rapport in a calm, private, non-judgemental way, show concern, and ask directly about suicide ('Are you having thoughts of killing yourself?'). Asking does not put the idea in a person's mind; listen without arguing, lecturing or promising secrecy.
Step 2 - Assess the risk: ask about suicidal thoughts (frequency, intensity), plan, intent, access to means and their lethality, preparations, previous attempts and self-harm, current triggers (separation), substance use, psychotic symptoms, hopelessness and impulsivity; identify protective factors (supports, reasons for living, engagement in treatment). Use a structured tool (e.g. Columbia Suicide Severity Rating Scale) and decide the level of risk - low, moderate or high - distinguishing chronic self-harm from acute risk.
Step 3 - Intervene to keep the person safe: if risk is high, do not leave her alone, arrange close observation on the ward and remove means (sharp objects, medicines); reduce immediate distress, validate her feelings and help with problem-solving; develop a written safety plan with her (warning signs, coping skills, people and places for distraction, people to call, professional and crisis contacts, making the environment safe, reasons for living); involve family or supports with consent; give crisis numbers.
Step 4 - Refer and follow up: inform the psychiatrist and team, treat the underlying condition (DBT for borderline personality disorder, treatment of any depression or substance use), agree a consistent team plan (to avoid staff splitting), plan leave and discharge carefully (avoid long gaps in care during separations such as the therapist's vacation), document the assessment and plan, and arrange early follow-up after discharge with regular review of risk and the safety plan."""),
]
for i, (s, kp, mod) in enumerate(B):
    Q.append(dict(key=f"B{i + 1}", real=True, type="long_answer", marks=10, topic=T, stem=f"Section B, question {i + 1}. " + s, key_points=kp, model=mod))
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 1, "marks_each": 20, "answer_any": None},
    {"title": "Section B: Five compulsory questions", "type": "long_answer", "count": 5, "marks_each": 10, "answer_any": None},
]
