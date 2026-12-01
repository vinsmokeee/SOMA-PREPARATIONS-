"""ME Technical Paper III (Subject Specialisation Paper), Clinical Counselling, BCSE 2019 - real paper (PDF sent by the founder; exam held 13 Oct 2019).
Re-laid to the 2025 layout (the latest): Section A Part I 30 MCQ; Part II short questions (20 marks, one set): the 2019
paper's four 5-mark questions are kept as eight items in that set (total 20); Section B five compulsory questions x 10.
The 2019 Section B had two case studies (answer one, 50 marks each). Case I (Dorji, alcohol withdrawal) had seven
questions (5, 5, 10, 5, 5, 10, 10 marks); Case II (Pelden, paracetamol overdose) had five questions of 10 marks. Kept as
10-mark questions (ten in all; mocks draw five), sub-questions shown as a), b):
B1 = Case I Q1 (withdrawal signs; medical and social consequences; re-marked 5 -> 10, a) 5 + b) 5);
B2 = Case I Q2 (psychological assessment; re-marked 5 -> 10); B3 = Case I Q3 (stages of change, 10);
B4 = Case I Q5 (family psychoeducation; re-marked 5 -> 10); B5 = Case I Q6 (Alcoholics Anonymous, 10);
B6-B10 = Case II Q1-Q5 (10 each: suicide and risk factors; direct and indirect warning signs; depression;
screening for suicide risk; psychological first aid). Case I was re-marked to keep its total at 50 after two repeats
were dropped (below).
Part II kept as: 1 a) 2, b) 1, c) 2; 2 b) 2.5, c) 2.5 (re-marked from 2 + 2 after a) was dropped); 3 a) 2.5, b) 2.5
(re-marked from 1.5 + 1.5 after c) was dropped); 4) 5. Total 20.
Repeats (recorded as appearances, not loaded): Part II 2 a) "What is transference in counselling?" = live Part II 3 "Define
transference"; Part II 3 c) "Defense mechanisms" = live Part II 3 a) "What is a defense mechanism?"; Case I Q4 "Briefly
describe Motivational Interviewing" = live Part II 3 b) "What is Motivational Interviewing?"; Case I Q7 "What is relapse?
What are the various internal and external triggers?" = live Part II 3 b) "What is relapse?" and c) "What are the external
relapse triggers?".
Similar topics kept (not the same question): Case I Q3 (principles and strategies of each stage of change - other years asked
the list of stages or the stage of a given patient); Case I Q5 (family psychoeducation - other years asked the process for a
named patient); Case II Q1 and Q2 (risk factors and warning signs - other years asked a short list inside a larger question).
Replaced by new MCQs (marked new): 2 (confidentiality "even when ordered by a court" - courts can order disclosure, so the
stem is not accurate), 5 ("most stumbling block to treatment" - several options defensible, no standard answer), 7
(heredity versus environment in children of alcoholics - both contribute), 10 (failure of treatment "mostly" the result of
- opinion, not fact), 22 (present-and-future focus - solution-focused and reality therapy both fit), 23 (repeat of a live
MCQ), 24 (loss of recent memory in depression - cognitive complaints are common, so the "except" is not clear), 30
(learning by observation without reinforcement - social and cognitive learning both fit).
Fixed: spelling "Alderian" -> "Adlerian" (MCQ 3, 18).
Figures: none.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Clinical Counselling): BCSE 2019, batch 1"
GROUP_TAG = "counsel2019"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "clinical-counselling"
ADDS_TO_PAPER = True  # 2025 is the latest Clinical Counselling paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2019 Main Examination, Technical Paper III, Clinical Counselling", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Clinical Counselling"

MCQ = r"""[
 {
  "n": 1,
  "stem": "The personal feelings and attitudes (some of which may be subconscious) the counsellor has towards a client are part of what is known as",
  "opts": [
   "Regression",
   "Counter-transference",
   "Boundary interface",
   "Transference"
  ]
 },
 {
  "n": 2,
  "stem": "A principle that requires counsellors to hold in confidence anything clients tell them, even when ordered by a court is",
  "opts": [
   "Duty to warn",
   "Fidelity",
   "Subpoena",
   "Confidentiality"
  ]
 },
 {
  "n": 3,
  "stem": "The idea that clients with psychoactive substance use disorders are strongly influenced by their inner, unconscious drives, such as seeking immediate satisfaction and pleasure, is a guiding principle of",
  "opts": [
   "Family systems therapy",
   "Adlerian therapy",
   "Psychoanalytical therapy",
   "Cognitive behavioural therapy"
  ]
 },
 {
  "n": 4,
  "stem": "If a counsellor is uncomfortable with a painful topic, the counsellor should",
  "opts": [
   "change the subject.",
   "discuss the situation with a supervisor.",
   "discuss the situation with the client.",
   "assume the client will understand the counsellor’s feelings."
  ]
 },
 {
  "n": 5,
  "stem": "The most stumbling block to treatment is",
  "opts": [
   "irresponsibility.",
   "need to be loved.",
   "lack of commitment.",
   "low mental functioning."
  ]
 },
 {
  "n": 6,
  "stem": "Which is the most important goal for group counselling?",
  "opts": [
   "Eliminate individuality.",
   "Making decision for the client.",
   "Formulate healthy alternatives.",
   "Disclose painful childhood experiences."
  ]
 },
 {
  "n": 7,
  "stem": "What may cause a child of an alcoholic to become an alcoholic versus a child of a non-alcoholic?",
  "opts": [
   "Environment",
   "Heredity",
   "Physical conditioning",
   "Peer pressure"
  ]
 },
 {
  "n": 8,
  "stem": "What should help guide a counsellor daily?",
  "opts": [
   "Client issues or problems.",
   "Orders from supervisor.",
   "Professional standards and ethical guidelines.",
   "Theoretical counselling strategies."
  ]
 },
 {
  "n": 9,
  "stem": "Which demonstrates an effective group leader?",
  "opts": [
   "Holds very short group sessions.",
   "Members are allowed to control the group.",
   "Does not set long term goals since groups are very fluid.",
   "Includes goals that meet the individual and group needs."
  ]
 },
 {
  "n": 10,
  "stem": "Failure of substance abuse treatment is mostly the result of",
  "opts": [
   "inadequate finances.",
   "poor motivation.",
   "physical disability.",
   "psychological problems."
  ]
 },
 {
  "n": 11,
  "stem": "Which is the LEAST likely to result in relapse for drug dependency?",
  "opts": [
   "A long period of success.",
   "Negative emotional stress.",
   "Pressure to use from peers.",
   "Interpersonal conflict."
  ]
 },
 {
  "n": 12,
  "stem": "To prevent counter-transference you should follow all, EXCEPT",
  "opts": [
   "Be aware and maintain boundaries.",
   "Never lose sight of the objectives of the counselling relationship.",
   "Not deal with your past and present emotional issues.",
   "Use supervision/consultation."
  ]
 },
 {
  "n": 13,
  "stem": "Suicide Indirect warning signs include all of the following, EXCEPT",
  "opts": [
   "Sense of purposelessness and meaningless.",
   "Chronic anxiety leading to agitation and sleep disturbances.",
   "Suicidal communications.",
   "Social withdrawal and isolation."
  ]
 },
 {
  "n": 14,
  "stem": "The brain and the spinal cord comprise which nervous system?",
  "opts": [
   "Peripheral nervous system",
   "Autonomic nervous system",
   "Parasympathetic nervous system",
   "Central nervous system"
  ]
 },
 {
  "n": 15,
  "stem": "Tashi is experiencing tremors, visual and auditory hallucinations, has an exaggerated startle response and is brushing non-existent bugs off his back. He feels hot, his pulse is rapid and his blood pressure is elevated. Tashi is most likely experiencing",
  "opts": [
   "alcohol withdrawal.",
   "schizophrenia.",
   "malingering.",
   "stress reaction to incarceration."
  ]
 },
 {
  "n": 16,
  "stem": "Settling of affairs, giving away prized possessions and statements of worthlessness are often overt signs of",
  "opts": [
   "suicidal ideation.",
   "impending relapse.",
   "stress.",
   "impending change."
  ]
 },
 {
  "n": 17,
  "stem": "A dual relationship is best defined as when a counsellor",
  "opts": [
   "helps two clients at once.",
   "offers marital counselling.",
   "assumes two different roles with a client.",
   "counsels a mother and a child at the same time."
  ]
 },
 {
  "n": 18,
  "stem": "Levels of dissatisfaction or feelings of inferiority are considered key elements in",
  "opts": [
   "psychoanalytical therapy.",
   "rational emotive behaviour therapy.",
   "adlerian therapy.",
   "cognitive behavioural therapy."
  ]
 },
 {
  "n": 19,
  "stem": "When working with a client who has relapsed, it is the most important to",
  "opts": [
   "discontinue treatment.",
   "help the client identify his or her internal and external relapse triggers.",
   "make sure the client understands the very serious consequences of using.",
   "strongly confront the client on his or her behaviour."
  ]
 },
 {
  "n": 20,
  "stem": "Counsellor self-disclosure too early in the treatment process can often cause the client to feel",
  "opts": [
   "an enhanced bond with the counsellor.",
   "valued and understood.",
   "that he/she must follow the same treatment of the counsellor.",
   "that the counsellor is trustworthy."
  ]
 },
 {
  "n": 21,
  "stem": "“Being angry with the spouse and instead shouting at the child unnecessarily”; is an example of which defence mechanism?",
  "opts": [
   "Projecting",
   "Reaction formation",
   "Rationalization",
   "Displacement"
  ]
 },
 {
  "n": 22,
  "stem": "Which psychotherapy focuses on the present and future, and not on the past?",
  "opts": [
   "Solution focused brief therapy",
   "Family therapy",
   "Reality therapy",
   "Gestalt therapy"
  ]
 },
 {
  "n": 23,
  "stem": "Defence mechanisms include all of the following, EXCEPT",
  "opts": [
   "Denial",
   "Splitting",
   "Talking",
   "Sublimation"
  ]
 },
 {
  "n": 24,
  "stem": "Depression is characterized by all of the following, EXCEPT",
  "opts": [
   "Loss of libido",
   "Fatigability",
   "Complaints of forgetfulness",
   "Loss of recent memory"
  ]
 },
 {
  "n": 25,
  "stem": "Alcohol is a",
  "opts": [
   "stimulant.",
   "depressant.",
   "both stimulant and depressant.",
   "neither stimulant and depressant."
  ]
 },
 {
  "n": 26,
  "stem": "A chronic alcohol abuser suddenly abstains from alcohol consumption. Individual is admitted to the ICU and starts seeing snakes on the bed. He is experiencing a",
  "opts": [
   "delusion.",
   "illusion.",
   "hallucination.",
   "anxiety."
  ]
 },
 {
  "n": 27,
  "stem": "All of the following are characteristic of hallucinations, EXCEPT",
  "opts": [
   "Terminated at will.",
   "Originate in external space.",
   "Conviction of reality.",
   "Absence of a sensory stimulus."
  ]
 },
 {
  "n": 28,
  "stem": "Delusion is characterized by all of the following, EXCEPT",
  "opts": [
   "Fixed belief.",
   "Not amenable to logic and persuasion.",
   "Conforming with educational background.",
   "Culturally not confirming."
  ]
 },
 {
  "n": 29,
  "stem": "Al Anon is a self-help programme for",
  "opts": [
   "alcoholic patients.",
   "spouses of alcoholics.",
   "teenage children of alcoholics.",
   "None of the above."
  ]
 },
 {
  "n": 30,
  "stem": "The ability to learn by observing a model or receiving instructions, without reinforcement is called",
  "opts": [
   "Contingency",
   "Social learning",
   "Cognitive learning",
   "Instrumental learning"
  ]
 }
]"""
KEY = {
    1: ("b", "The counsellor's own feelings and attitudes towards the client are counter-transference."),
    3: ("c", "Psychoanalytic theory stresses unconscious drives such as the pleasure-seeking id."),
    4: ("b", "Discomfort with a topic should be taken to supervision, not avoided or imposed on the client."),
    6: ("c", "Group counselling helps members find and test healthy alternatives; it does not remove individuality or decide for members."),
    8: ("c", "Professional standards and ethical guidelines guide daily practice."),
    9: ("d", "An effective leader sets goals that meet both individual and group needs."),
    11: ("a", "A long period of success (abstinence) protects against relapse; stress, peer pressure and conflict are classic triggers."),
    12: ("c", "Counter-transference is prevented by dealing with, not ignoring, one's own emotional issues."),
    13: ("c", "Suicidal communications (direct statements) are direct, not indirect, warning signs."),
    14: ("d", "The brain and spinal cord make up the central nervous system."),
    15: ("a", "Tremor, hallucinations, startle, autonomic overactivity and formication after stopping alcohol point to alcohol withdrawal (delirium tremens)."),
    16: ("a", "Settling affairs, giving away possessions and worthlessness are classic signs of suicidal ideation."),
    17: ("c", "A dual relationship exists when the counsellor takes on two different roles with a client."),
    18: ("c", "Adler: feelings of inferiority and the striving for superiority are central."),
    19: ("b", "After a relapse, identify the internal and external triggers so that relapse prevention can be planned."),
    20: ("c", "Early self-disclosure may make the client feel they must copy the counsellor, and shifts focus from the client."),
    21: ("d", "Shifting anger from the real target (spouse) to a safer one (child) is displacement."),
    25: ("b", "Alcohol is a central nervous system depressant, although early effects can look stimulating."),
    26: ("c", "Seeing snakes that are not there is a hallucination (delirium tremens)."),
    27: ("a", "Hallucinations cannot be stopped at will; they seem real and come from outside space with no stimulus."),
    28: ("c", "A delusion is a fixed false belief out of keeping with the person's education and culture."),
    29: ("b", "Al-Anon is a self-help fellowship for families and friends (such as spouses) of people with alcohol problems."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "A client tells his counsellor that he plans to seriously harm a named person. The counsellor's first duty is to",
            ["Keep the information confidential in all circumstances", "Take steps to protect the intended victim, even if this means breaking confidentiality", "End the session and not record anything", "Ask the client to promise that he will not do it"], "b",
            "Confidentiality has limits: when there is a serious, foreseeable danger to an identifiable person the counsellor has a duty to warn or protect (and to consult the supervisor)."),
    new_mcq(2, T, "Which vitamin is given routinely to a person with chronic alcohol use to prevent Wernicke's encephalopathy?",
            ["Vitamin C", "Thiamine (vitamin B1)", "Vitamin K", "Vitamin D"], "b",
            "Thiamine (B1) deficiency causes Wernicke-Korsakoff syndrome; thiamine is given before or with glucose in people with heavy alcohol use."),
    new_mcq(3, T, "Twin and adoption studies show that the genetic contribution (heritability) to alcohol use disorder is about",
            ["5%", "10%", "50%", "100%"], "c",
            "Heritability of alcohol use disorder is about 50%; environment contributes the rest."),
    new_mcq(4, T, "The CAGE questionnaire is a brief screening tool for",
            ["Depression", "Alcohol use problems", "Anxiety", "Dementia"], "b",
            "CAGE (Cut down, Annoyed, Guilty, Eye-opener) screens for problem drinking."),
    new_mcq(5, T, "In Albert Ellis's rational emotive behaviour therapy (REBT), emotional disturbance is mainly caused by",
            ["Unconscious sexual drives", "Irrational beliefs about events", "Reinforcement by the environment", "Lack of unconditional positive regard"], "b",
            "REBT's ABC model: the activating event (A) does not cause the consequence (C); the irrational belief (B) does."),
    new_mcq(6, T, "Which sleep disturbance is typical of severe (melancholic) depression?",
            ["Early morning awakening", "Sleep-walking", "Sleep paralysis", "Night terrors"], "a",
            "Early morning awakening, often with worse mood in the morning, is a classic feature of melancholic depression."),
    new_mcq(7, T, "Delirium tremens usually starts how long after the last drink in a person who is physically dependent on alcohol?",
            ["Within 1 hour", "About 2 to 4 days", "About 2 weeks", "About 1 month"], "b",
            "Delirium tremens typically appears 48-96 hours after stopping heavy drinking."),
    new_mcq(8, T, "Albert Bandura is best known for the theory that people learn by",
            ["Free association", "Observing and imitating others (modelling)", "Interpreting dreams", "Unconditional positive regard"], "b",
            "Bandura's social learning theory: observational learning and modelling."),
]
P2 = [
    ("Part II 1. During the course of counselling with a client, the counsellor is expected to use core counselling skills for assessment, individual counselling, group counselling, family engagement and working with clients with co-occurring disorders. In the context of core counselling skills, briefly answer the following questions: a) List some of the core counselling skills.", 2,
     [("Any four: attending/ active listening; open questions; paraphrasing; reflection of feeling; clarifying; summarising; empathy; silence; focusing/ structuring; information giving; confrontation (challenging); goal setting; rapport building", 2)],
     "Core counselling skills include: attending behaviour and active listening (eye contact, posture, tone, following); building rapport and a trusting relationship; open-ended questions; paraphrasing (restating content); reflection of feeling; clarifying; summarising; empathy; use of silence; focusing and structuring the session; giving information and psychoeducation; gentle confrontation (challenging discrepancies); goal setting and planning; motivational interviewing skills (OARS); and assessment, documentation and referral skills."),
    ("Part II 1. During the course of counselling with a client, the counsellor is expected to use core counselling skills for assessment, individual counselling, group counselling, family engagement and working with clients with co-occurring disorders. In the context of core counselling skills, briefly answer the following questions: b) To encourage the client to put forward his problems, what type of questions should the counsellor ask the client?", 1,
     [("Open-ended (open) questions, e.g. 'Tell me about...', 'How did that feel?' - not closed yes/no questions", 1)],
     "The counsellor should ask open-ended (open) questions - questions that begin with 'what', 'how', 'could you tell me about...' and cannot be answered with just 'yes' or 'no' - for example 'How have things been at home since you stopped drinking?' Closed and leading questions are used only to get a specific fact."),
    ("Part II 1. During the course of counselling with a client, the counsellor is expected to use core counselling skills for assessment, individual counselling, group counselling, family engagement and working with clients with co-occurring disorders. In the context of core counselling skills, briefly answer the following questions: c) What are the benefits of asking such questions?", 2,
     [("Any four: encourage the client to talk freely and in his own words; give richer information; build rapport and trust; the client stays in control; explore thoughts and feelings; promote insight; avoid leading and one-word answers; show interest", 2)],
     "Benefits of open questions: they invite the client to talk freely, in his own words and at his own pace; they bring out fuller, richer information about thoughts, feelings and events; they show interest and build rapport and trust; they keep the client, not the counsellor, in control of the content; they encourage self-exploration and insight; they avoid leading the client or getting only 'yes' or 'no' answers; and they reduce the feeling of being interrogated, so the client is more willing to open up."),
    ("Part II 2. During a counselling session, the counsellor transfers onto a client feelings and attitudes about other people in their past or present personal life. For example, a counsellor raising a troublesome teenager may react to a teenage client in the same way the counsellor reacts to their own son or daughter. Briefly answer the following questions. b) What are the consequences of countertransference?", 2.5,
     [("Any four: loss of objectivity/ biased judgement; over-involvement or over-identification; over-protecting or rescuing the client; avoiding painful topics; hostility, irritation or punishing the client; boundary violations/ dual relationships; poor decisions and wrong interventions; counsellor stress and burn-out; client harmed or leaves treatment early", 2.5)],
     "Unrecognised countertransference harms the work. The counsellor may lose objectivity and judge the client unfairly; become over-involved or over-identified (rescuing, over-protecting, giving too much advice); become irritated, hostile or punishing; avoid topics that touch his or her own issues; cross boundaries (friendship, favours, dual or even sexual relationships); make wrong decisions and use unsuitable interventions; feel stressed and burnt out; and the client may feel misunderstood, make no progress or leave treatment. When recognised and managed, however, countertransference can give useful information about how others react to the client."),
    ("Part II 2. During a counselling session, the counsellor transfers onto a client feelings and attitudes about other people in their past or present personal life. For example, a counsellor raising a troublesome teenager may react to a teenage client in the same way the counsellor reacts to their own son or daughter. Briefly answer the following questions. c) How to prevent countertransference?", 2.5,
     [("Any four: self-awareness and reflection; resolve own issues (own therapy/ counselling); regular supervision and peer consultation; keep professional boundaries and objectives; training; self-care; refer the client when it cannot be managed", 2.5)],
     "Prevention and management: (1) build self-awareness - know your own history, values, triggers and 'hot buttons' and notice strong feelings about a client; (2) deal with your own past and present emotional issues, with personal counselling if needed; (3) use regular supervision or peer consultation and discuss the case honestly; (4) maintain clear professional boundaries and keep the objectives of the counselling relationship in view; (5) reflect after sessions (notes, journal); (6) keep up training and self-care to avoid burn-out; and (7) refer the client to another counsellor if the feelings cannot be managed."),
    ("Part II 3. Briefly answer the following questions: a) The structural model of personality by Freud.", 2.5,
     [("Id: instinctual drives, unconscious, pleasure principle, primary process; present at birth", 0.75),
      ("Ego: reality principle, mediates between id, superego and the outside world; rational thinking; uses defence mechanisms", 0.75),
      ("Superego: conscience and ego ideal, internalised parental and social morals, causes guilt", 0.75),
      ("Conflict among the three produces anxiety; a strong, balanced ego means healthy functioning", 0.25)],
     "Freud's structural model divides the mind into three parts. The id is present from birth; it holds the instinctual drives (sex and aggression), is wholly unconscious, works on the pleasure principle (immediate satisfaction) and uses primary-process (illogical, wish-fulfilling) thinking. The ego develops from the id in infancy; it works on the reality principle, delays gratification, thinks rationally and mediates between the demands of the id, the superego and the external world; it uses defence mechanisms to handle anxiety. The superego develops about the age of 5-6 from the internalised standards of parents and society; it has the conscience (punishes with guilt) and the ego ideal (rewards with pride). Conflict among the three produces anxiety; a strong, flexible ego keeps a healthy balance."),
    ("Part II 3. Briefly answer the following questions: b) List the stages of Erik Erikson's Theory of Psychosocial development.", 2.5,
     [("Trust vs mistrust (infancy); autonomy vs shame and doubt (toddler); initiative vs guilt (preschool); industry vs inferiority (school age)", 1.25),
      ("Identity vs role confusion (adolescence); intimacy vs isolation (young adult); generativity vs stagnation (middle adult); integrity vs despair (old age)", 1.25)],
     "Erikson's eight stages (each a crisis between two outcomes): (1) trust vs mistrust (infancy, 0-1 year); (2) autonomy vs shame and doubt (early childhood, 1-3 years); (3) initiative vs guilt (play age, 3-6 years); (4) industry vs inferiority (school age, 6-12 years); (5) identity vs role confusion (adolescence); (6) intimacy vs isolation (young adulthood); (7) generativity vs stagnation (middle adulthood); (8) ego integrity vs despair (late adulthood)."),
    ("Part II 4. Explain the concept of addiction as a disease model.", 5,
     [("Addiction is a chronic, primary, relapsing brain disease (NIDA/ ASAM), not a moral weakness or lack of willpower", 1),
      ("Causes: genetic vulnerability plus brain changes (reward, motivation, memory and control circuits); tolerance, withdrawal, craving; loss of control", 1),
      ("Course: progressive and relapsing like diabetes or hypertension; relapse means more treatment is needed, not failure; needs long-term management", 1),
      ("Implications: treat with medical, psychological and social care; reduces stigma and blame; abstinence/ recovery and support groups (12-step), family involvement", 1),
      ("Criticisms: may reduce a sense of personal responsibility; ignores social and psychological causes; the biopsychosocial model is broader", 1)],
     "The disease model (Jellinek; today the view of the WHO, ASAM and the US National Institute on Drug Abuse) holds that addiction is a chronic, primary, progressive and relapsing brain disease, not a moral failing, a bad habit or weak willpower. Repeated use of alcohol or drugs changes the brain circuits of reward, motivation, memory and self-control; this produces tolerance, withdrawal, craving and compulsive use despite harm. Genetic vulnerability and the environment (stress, trauma, availability, peers) increase the risk. Like diabetes or hypertension, the illness has a pattern of remission and relapse; relapse shows that treatment must be restarted or adjusted, not that the person has failed. Implications: addiction needs long-term management - medical treatment (detoxification, medicines), psychological therapies, social support and recovery groups (e.g. AA, which accepts the disease concept), and family involvement; and the model reduces stigma and blame. Criticisms: it may lessen the person's sense of responsibility, and it can overlook social and psychological causes; the biopsychosocial model gives a broader picture."),
]
for i, (s, mk, kp, mod) in enumerate(P2):
    Q.append(dict(key=f"S{i + 1}", real=True, type="short_answer", marks=mk, topic=T, group="me-technical-3-counsel2019-part2", pos=i + 1,
                  stem=f"{s} ({mk} marks)", key_points=kp, model=mod))
CASE1 = """Case I. In the middle of the night, 35-year-old Dorji is brought to the Emergency Department by his spouse with complaints of altered sensorium, aggression towards family members, talking to himself and claiming that there is a snake on his bed. According to his spouse, he had abruptly stopped alcohol consumption a day before as he had developed nausea, vomiting and yellowish discoloration of his skin and eyes. She also mentioned that he worked as a driver and was a chronic alcoholic for the past two decades. The emergency physician admitted him for further evaluation and management.
The next day, the case was transferred to the Psychiatric ward. He was managed with tapering doses of Diazepam and multivitamin supplementation over 10 days. He was then referred to the Substance Abuse Counsellor for psychological assessment and counselling sessions."""
CASE2 = """Case II. 21-year-old Ms Pelden was brought to the Emergency Room (ER) by her parents after she was found unconscious in her room. According to her parents, she had been staying aloof from her friends and family members for the past 2 months. She was absent from college on several occasions and was developing sleep disturbances and low mood. She had also given her favourite puppy to her neighbour. She was resuscitated by the ER team and her stomach wash report showed a high content of Paracetamol. During the psychiatric interview, she said she had taken about 30 Paracetamol tablets after an altercation with her boyfriend over the phone. She was referred to a counsellor for further assessment and management."""
B = [
    (CASE1 + """
a) In accordance with the case profile and scenario, what are the signs and symptoms of alcohol withdrawal? (5 marks)
b) State the medical and social consequences of chronic alcohol abuse. (5 marks)""",
     [("a) Early/ minor withdrawal (6-12 h): tremor, sweating, anxiety, nausea/ vomiting, insomnia, headache, raised pulse and blood pressure", 1.5),
      ("a) Alcoholic hallucinosis and seizures (12-48 h): hallucinations with clear sensorium; generalised seizures", 1),
      ("a) Delirium tremens (48-96 h): altered sensorium/ disorientation, vivid visual hallucinations (snakes, insects), agitation, severe tremor, fever, autonomic over-activity; Dorji fits this", 2.5),
      ("b) Medical: liver (fatty liver, hepatitis, cirrhosis), gastro-intestinal (gastritis, pancreatitis), brain and nerves (Wernicke-Korsakoff, dementia, neuropathy), heart, cancers, injuries, infections, psychiatric illness and suicide", 2.5),
      ("b) Social: family conflict and violence, divorce, child neglect, job loss (a driver: accidents, loss of licence), debt, legal trouble, isolation and stigma", 2.5)],
     """a) Alcohol withdrawal follows a sudden stop or fall in drinking in a person who is dependent. Stages: (1) minor withdrawal, 6-12 hours after the last drink - tremor of hands, sweating, anxiety, restlessness, nausea and vomiting, loss of appetite, insomnia, headache, fast pulse and raised blood pressure; (2) alcoholic hallucinosis (12-48 hours) - visual, auditory or tactile hallucinations while the person is still oriented; withdrawal seizures (generalised fits, usually 6-48 hours); (3) delirium tremens (usually 48-96 hours) - clouding of consciousness and disorientation, vivid visual hallucinations (snakes, insects), delusions, agitation and aggression, coarse tremor, fever, sweating, rapid pulse and high blood pressure; it is a medical emergency with a significant death rate. Dorji's altered sensorium, aggression, talking to himself, seeing a snake on his bed and the timing (a day after stopping) show alcohol withdrawal delirium (delirium tremens); his jaundice, nausea and vomiting also suggest alcoholic liver disease.
b) Medical consequences: liver - fatty liver, alcoholic hepatitis (jaundice), cirrhosis and liver failure; gastro-intestinal - gastritis, ulcers, pancreatitis, bleeding from varices; brain and nerves - Wernicke-Korsakoff syndrome (thiamine deficiency), alcohol-related dementia, peripheral neuropathy, seizures, blackouts; heart - cardiomyopathy, hypertension, arrhythmias, stroke; cancers (mouth, throat, oesophagus, liver, breast); malnutrition and infections (including tuberculosis); sexual dysfunction; harm to the unborn child (fetal alcohol spectrum disorder); injuries and accidents; psychiatric - depression, anxiety, psychosis, suicide.
Social consequences: quarrels, violence and abuse in the family, marital breakdown and divorce, neglect of children and their emotional harm; job loss, poor performance and absence (for a driver, road accidents and loss of the licence); debt and poverty; legal problems (drink-driving, assault); loss of friends, isolation, stigma and shame; and cost to society (accidents, health and police costs)."""),
    (CASE1 + """
How will you perform psychological assessment for his chronic alcohol abuse? (10 marks)""",
     [("Rapport, explanation, consent and confidentiality; wait until detoxification is complete and he is medically stable and sober; collateral history from the spouse", 1.5),
      ("History of drinking: age at first use, pattern and amount (units/ day), type, years of use, last drink, craving, loss of control, tolerance, withdrawals (and past complications such as fits or delirium), failed attempts to quit, attempts at treatment and relapses; other substances (tobacco, doma, drugs)", 2.5),
      ("Screening and rating tools: AUDIT, CAGE, severity of dependence/ ICD-10 criteria for dependence, craving scale; readiness to change (stage of change)", 1.5),
      ("Effects: physical (liver, nutrition), psychological (depression, anxiety, suicide), social, family, job and legal; triggers, high-risk situations; family history of alcohol or mental illness; personal history", 2),
      ("Mental status examination, cognitive screen, co-occurring psychiatric disorders, suicide and violence risk", 1.5),
      ("Strengths, motivation, supports (spouse), then formulation, feedback and a treatment/ relapse-prevention plan", 1)],
     """1. Preparation: assess after detoxification, when he is medically stable and sober and can take part; introduce yourself, build rapport, explain the purpose, obtain consent, assure confidentiality and its limits, and use a non-judgemental, empathic approach. With his permission, get a collateral history from his wife.
2. Alcohol history: age at first drink and progression; type, amount (standard drinks per day), frequency and pattern; years of heavy use (about two decades); time of last drink; craving, loss of control, tolerance, withdrawal symptoms (and earlier fits or delirium), drinking to avoid withdrawal, neglect of other activities, continued use despite harm; previous attempts to cut down or quit, treatment and relapses and what triggered them; use of other substances (tobacco, doma, cannabis, sedatives).
3. Standard tools: AUDIT (or CAGE) for the severity of use; ICD-10 or DSM-5 criteria to confirm dependence; craving and withdrawal scales; assessment of readiness to change (stage of change, decisional balance).
4. Consequences and context: physical (jaundice and liver disease, nutrition, injuries), psychological (depression, anxiety, suicidal thoughts, memory), family (marital conflict, violence, children), job (driver - safety and licence), legal and financial problems; triggers and high-risk situations (stress, peers, moods); family history of alcohol or mental illness; personal and developmental history, personality and coping.
5. Mental state and risk: mental status examination, cognitive screening (memory, attention), co-occurring mental disorders, and risk of suicide, aggression and relapse.
6. Strengths and supports: motivation, spouse and family support, job, beliefs and interests.
7. Formulation and plan: summarise the findings, give feedback, agree goals and an individual plan - motivational interviewing, relapse prevention, group and family work, mutual-help groups, follow-up and referral as needed."""),
    (CASE1 + """
Explain the principles and strategies of the stages of change model by Prochaska and DiClemente. (10 marks)""",
     [("The Transtheoretical Model: change is a process through stages, not an event; people move back and forth (a spiral); relapse is part of change", 1.5),
      ("Precontemplation: not considering change (denial, defensive); strategy: raise doubt and awareness, build rapport, give information, no pushing", 1.5),
      ("Contemplation: ambivalent, thinking about change within 6 months; strategy: explore pros and cons, tip the balance, increase self-efficacy", 1.5),
      ("Preparation: intends to act soon, small steps; strategy: help set goals, make a plan, choose a method, set a date, build supports", 1.5),
      ("Action: actively changing behaviour (up to 6 months); strategy: skills, coping, reinforcement, avoiding triggers, support", 1.5),
      ("Maintenance: sustained change, prevent relapse; strategy: relapse prevention, lifestyle change, continued support. Relapse/ termination; processes of change and the link to MI", 2.5)],
     """The stages of change (Transtheoretical Model) were proposed by Prochaska and DiClemente. Principles: change is a process that goes through stages, not a single event; people move through the stages at different speeds and may go back (relapse) and try again in a spiral, not a straight line; each stage needs a different strategy, so the counsellor must first assess the stage and match the intervention; and relapse is common and a chance to learn, not failure. Other parts of the model are decisional balance, self-efficacy, and ten processes of change (for example consciousness raising, dramatic relief, self-re-evaluation, helping relationships, counter-conditioning, stimulus control and reinforcement management).
Stages and strategies:
1. Precontemplation - no intention to change in the next 6 months; unaware of the problem or discouraged. Strategy: build rapport, avoid arguing, give feedback and information, raise doubt and awareness of the risks, keep the door open.
2. Contemplation - aware of the problem and thinking of change within 6 months, but ambivalent. Strategy: explore the pros and cons (decisional balance), strengthen reasons for change and confidence (self-efficacy), tip the balance; use motivational interviewing.
3. Preparation (determination) - intends to act within about a month and may have taken small steps. Strategy: help set clear goals, make a realistic plan and choose a method, set a quit date, involve support persons, and strengthen commitment.
4. Action - has changed behaviour in the last 6 months. Strategy: teach coping and refusal skills, avoid triggers, reinforce success, give support and follow-up, manage withdrawal and cravings.
5. Maintenance - the change has lasted over 6 months; the aim is to prevent relapse. Strategy: relapse-prevention plan, identify high-risk situations, lifestyle change, continued support and self-help groups.
6. Relapse (and termination) - return to old behaviour is common; respond without blame, learn from the slip, and re-enter the cycle at the right stage; termination is when there is no temptation and full confidence."""),
    (CASE1 + """
What is Family Psychoeducation? (10 marks)""",
     [("Definition: structured, evidence-based programme that gives the family information, support, coping and problem-solving skills about the illness (here alcohol dependence)", 2),
      ("Aims: improve understanding, reduce blame, stigma, stress and expressed emotion; improve adherence and recovery; prevent relapse", 2),
      ("Content: nature of alcohol dependence as a disease, withdrawal, treatment, relapse and triggers; how family can help (not enabling, not blaming); communication and problem-solving; dealing with crises; self-care of the carer", 3),
      ("Format: single-family or multi-family groups, regular sessions over months, engagement/ joining, education, skills training, follow-up; links with Al-Anon/ Alateen", 2),
      ("Evidence: lowers relapse and hospital admissions, helps family functioning", 1)],
     """Family psychoeducation is a structured, evidence-based approach in which the counsellor works with the patient and his family to give them information about the illness and its treatment, and to build their support, coping and problem-solving skills. It treats the family as an ally in recovery rather than as part of the problem.
Aims: to help the family understand that alcohol dependence is a health condition, not a moral weakness; to reduce blame, guilt, stigma and stress; to reduce high expressed emotion (criticism, hostility, over-involvement); to improve communication and support; to help the patient stay in treatment and take medicines; and to prevent relapse and readmission.
Content (for Dorji's family): what alcohol dependence is and how it harms the body and mind; withdrawal and why it must be treated medically; treatment (detoxification, medicines, counselling, mutual-help groups); relapse and its triggers and early warning signs; how the family can help - encouragement, a calm home free of alcohol, not covering up or giving money for drinking (enabling), not nagging; communication and problem-solving skills; handling crises and where to get help; and care of the carer - the spouse's own health, stress and support (for example Al-Anon).
Format: joining and engaging the family, an education workshop, then regular sessions (single-family or multi-family groups) over several months, with skills training, home practice and follow-up.
Evidence: family psychoeducation reduces relapse and readmission, improves adherence and the well-being of carers."""),
    (CASE1 + """
What is Alcoholics Anonymous? (10 marks)""",
     [("Definition and history: worldwide fellowship/ mutual-help (self-help) group of men and women who share experience, strength and hope to stay sober; founded 1935 by Bill W. and Dr Bob; anonymous, free, no professionals", 2),
      ("Only requirement for membership: a desire to stop drinking; abstinence one day at a time; not affiliated with any group, religion or politics", 1.5),
      ("The 12 Steps (admission of powerlessness, belief in a higher power, moral inventory, amends, service) and the 12 Traditions", 2.5),
      ("Meetings: open and closed, sharing, sponsor, slogans ('one day at a time'), birth-day chips; Al-Anon and Alateen for families", 2),
      ("Benefits and limits: peer support, role models, free, always available, reduces relapse; limited by spiritual language, dropout, may not suit everyone; counsellor can link clients with AA while continuing professional care", 2)],
     """Alcoholics Anonymous (AA) is an international fellowship of men and women who meet to share their experience, strength and hope with each other, so that they can solve their common problem and help others to recover from alcoholism. It began in the USA in 1935 (Bill W. and Dr Bob). It is a mutual-help (self-help) group, not a treatment programme run by professionals. Its only requirement for membership is a desire to stop drinking; there are no fees or dues, it is anonymous, and it is not allied with any sect, denomination, politics or institution.
The programme: the Twelve Steps - admitting powerlessness over alcohol and that life has become unmanageable, coming to believe in a power greater than oneself, making a searching moral inventory, admitting wrongs, making amends, continuing personal inventory, using prayer or meditation, and carrying the message to other alcoholics. The Twelve Traditions guide the groups (anonymity, no leaders, self-support, one purpose). 'One day at a time' is the key idea.
How it works: members attend regular meetings (open meetings for anyone, closed meetings for those who want to stop drinking), share their stories, and many have a sponsor - an experienced member who gives personal support. Families and friends can join Al-Anon, and teenage children Alateen.
Role in treatment: AA gives continuing peer support, role models, a sober social network and structure after detoxification, is free and available often, and is linked with better abstinence and fewer relapses. Limits: its spiritual language does not suit everyone, some members drop out, and it does not treat medical or psychiatric problems. The counsellor can refer clients and encourage attendance as an addition to, not a replacement for, professional care."""),
    (CASE2 + """
What is suicide? State the various risk factors of suicide. (10 marks)""",
     [("Definition: the act of deliberately ending one's own life; related terms: suicidal ideation, suicide attempt, self-harm; suicide is largely preventable", 2),
      ("Individual/ clinical risk factors: previous attempt (strongest), mental disorders (depression, bipolar, schizophrenia, personality disorder, substance use), hopelessness, impulsivity, chronic illness or pain, family history of suicide", 3),
      ("Social/ situational: recent loss, relationship breakdown (as here), bullying, academic, financial or legal trouble, isolation, abuse and trauma, exposure to suicide, stigma", 3),
      ("Access to lethal means (medicines, pesticides, firearms) and poor access to care; demographic: young people, men, older people; protective factors noted", 2)],
     """Suicide is the act of deliberately ending one's own life. Suicidal ideation means thinking about it; a suicide attempt is a non-fatal, self-directed act with some intent to die; self-harm is any act of self-injury, with or without intent to die. Most suicides are preventable.
Risk factors:
1. Individual and clinical: a previous suicide attempt (the strongest single predictor); mental disorders - depression, bipolar disorder, schizophrenia, personality disorders, anxiety; alcohol and drug use; hopelessness, impulsivity and poor problem-solving; chronic physical illness or pain; and a family history of suicide.
2. Social and situational: recent loss or crisis such as the break-up of a relationship (as in Pelden), bullying, academic, financial or legal problems, social isolation and loneliness, a history of abuse or trauma, and exposure to the suicide of a friend or family member.
3. Access to lethal means (medicines such as paracetamol, pesticides, firearms, ropes) and poor access to mental health care; stigma that prevents help-seeking; and media reporting that glamorises suicide.
4. Demographic: young adults and older people, and men (who die more often by suicide, while women attempt more often).
Protective factors (family and social support, reasons for living, coping skills, treatment, religious or cultural beliefs against suicide) lower the risk."""),
    (CASE2 + """
What are the direct and indirect warning signs of suicide? (10 marks)""",
     [("Direct warning signs: talking about wanting to die or kill oneself; statements such as 'I wish I were dead'; looking for means; making a plan; suicide notes; giving a date; previous attempt", 4),
      ("Indirect/ behavioural: withdrawal from friends and activities; giving away prized possessions (as the puppy); putting affairs in order; saying goodbye; sudden calm after depression; hopelessness and worthlessness", 3),
      ("Indirect/ emotional and physical: depressed mood, anxiety/ agitation, sleep disturbance, changes in appetite, drop in performance (absence from college), increased alcohol/ drug use, reckless behaviour, preoccupation with death", 3)],
     """Warning signs show that a person may be thinking about suicide and needs immediate attention. All must be taken seriously.
Direct (verbal) warning signs: saying 'I want to die', 'I will kill myself' or 'I wish I had never been born'; talking about a suicide plan or method; looking for or collecting means (tablets, pesticides, rope); writing a suicide note or farewell messages; fixing a date; and a recent suicide attempt.
Indirect (behavioural, emotional and physical) warning signs: veiled statements ('You will be better off without me', 'Soon I won't be a problem'); sense of hopelessness, worthlessness, purposelessness and being a burden; withdrawal from friends, family and activities (as Pelden stayed aloof); giving away prized possessions (she gave away her favourite puppy); putting affairs in order or saying goodbye; sudden calm or cheerfulness after a period of depression; low mood, anxiety, agitation, and sleep or appetite disturbance; dropping out of school or college or work (absent from college); increased use of alcohol or drugs; reckless or self-harming behaviour; preoccupation with death in talk, writing or drawing; and a recent loss or conflict (here, the quarrel with her boyfriend).
The counsellor should ask about suicide directly and calmly whenever such signs are noticed."""),
    (CASE2 + """
What is depression? List the signs and symptoms. (10 marks)""",
     [("Definition: common mental disorder with persistent low mood and/ or loss of interest and pleasure, with other symptoms, lasting at least 2 weeks and affecting functioning; mild/ moderate/ severe", 2),
      ("Core symptoms (ICD-10): depressed mood, loss of interest and enjoyment, reduced energy/ fatigue", 2),
      ("Other symptoms: reduced concentration and attention, reduced self-esteem, guilt/ worthlessness, bleak pessimistic view, ideas or acts of self-harm/ suicide, disturbed sleep, reduced appetite", 3),
      ("Somatic and psychotic features (early awakening, diurnal variation, psychomotor retardation, weight loss, loss of libido; delusions/ hallucinations); in this case: aloofness, low mood, sleep disturbance, absence, suicide attempt", 3)],
     """Depression is a common mental disorder in which a person has a persistently low mood and/ or loss of interest and pleasure in activities, with other emotional, thinking, physical and behavioural symptoms, for at least two weeks, causing distress and difficulty in daily life. It differs from normal sadness in its intensity, duration and effect on function. ICD-10 grades an episode as mild, moderate or severe (with or without psychotic symptoms).
Core symptoms: depressed mood most of the day, nearly every day; loss of interest and enjoyment in things once enjoyed; and reduced energy or increased tiredness.
Other symptoms: reduced concentration and attention; reduced self-esteem and self-confidence; ideas of guilt and worthlessness; a bleak and pessimistic view of the future; ideas or acts of self-harm or suicide; disturbed sleep (often early morning waking); and diminished appetite (sometimes increased).
Somatic and psychotic features: loss of pleasure, early morning awakening, mood worse in the morning (diurnal variation), psychomotor retardation or agitation, marked loss of appetite, weight loss and loss of libido; in severe cases delusions (guilt, poverty) or hallucinations. Also irritability, tearfulness, social withdrawal and poor performance at work or school.
In Pelden: two months of aloofness, low mood and sleep disturbance, absence from college and giving away her puppy, with a serious suicide attempt - a probable depressive episode needing full assessment of suicide risk and treatment."""),
    (CASE2 + """
How will you screen for suicide risk as a counsellor? (10 marks)""",
     [("Set the stage: private, calm, rapport, non-judgemental; ask directly about suicide - asking does not plant the idea; use her words", 2),
      ("Ask about ideation (frequency, intensity), plan, intent, means and access, rehearsal, timing, previous attempts, hopelessness, reasons for living", 3),
      ("Use a validated tool: PHQ-9 item 9, Columbia Suicide Severity Rating Scale (C-SSRS), Beck Scale for Suicide Ideation, ASQ, SAD PERSONS; for hopelessness the Beck Hopelessness Scale", 2),
      ("Identify risk and protective factors, collateral history from parents, mental state, substance use; classify risk as low/ moderate/ high", 1.5),
      ("Act on the findings: safety, do not leave alone if high, remove means, safety plan, inform team/ psychiatrist, family, refer, document, follow-up", 1.5)],
     """Screening means asking every person at risk, in a planned way, about suicide, and then judging the level of risk. For Pelden (recent overdose, depression, loss) the risk is high until shown otherwise.
1. Create the right setting: a private, calm place; build rapport; stay non-judgemental, warm and unhurried. Ask directly and plainly - 'Are you having thoughts of ending your life?' Asking does not plant the idea; it usually brings relief.
2. Explore: thoughts of death or suicide (how often, how strong, how long); a plan (how, where, when); intent (how much she wanted to die; the paracetamol overdose, whether she expected to be found, planning, a note); access to means and their lethality (tablets and other medicines at home); preparations or rehearsal; previous attempts or self-harm; hopelessness and reasons for living; current triggers (the quarrel with her boyfriend).
3. Use a validated tool along with the interview: question 9 of the PHQ-9, the Columbia Suicide Severity Rating Scale (C-SSRS), the Beck Scale for Suicide Ideation or the Beck Hopelessness Scale, or the SAD PERSONS scale as a checklist (tools support, and never replace, clinical judgement).
4. Gather risk and protective factors and information: depression and other mental disorders, alcohol or drugs, impulsivity, losses, family history, supports and coping; collateral history from the parents and friends; mental state examination.
5. Decide the risk level (low, moderate, high) and act: high risk - do not leave her alone, remove or lock away medicines, arrange admission or close supervision and urgent review by the psychiatrist; moderate or low - a written safety plan, involving her family, treatment of depression, counselling follow-up and crisis contacts. Document clearly and review the risk at every contact."""),
    (CASE2 + """
Describe psychological first aid. (10 marks)""",
     [("Definition: humane, supportive response to a person in distress after a crisis/ serious event; practical help, not therapy; anyone trained can give it (WHO 2011)", 2),
      ("Principles/ actions: Look (check safety, identify urgent needs and distressed people), Listen (approach, ask about needs, listen without pressing to talk, calm), Link (basic needs, information, services, social support)", 3),
      ("Do: provide comfort, safety and dignity; respect confidentiality and culture; listen and calm; meet basic needs; connect to family and services; protect from further harm", 2),
      ("Do not: force to tell the story, give simple reassurance, judge, make promises you cannot keep, make decisions for them", 1.5),
      ("Apply to Pelden: after medical stabilisation, safe and private place, listen to her story at her pace, calm, assess suicide risk, link with parents/ psychiatrist/ counselling; self-care for helper", 1.5)],
     """Psychological first aid (PFA) is a humane, supportive and practical response to a fellow human being who is suffering and may need support after a crisis event (WHO, War Trauma Foundation and World Vision, 2011). It is not professional counselling or therapy, and any trained helper can give it.
The core actions are Look, Listen and Link:
Look - check for safety; identify people with urgent basic needs (medical care, safety) and those who are very distressed.
Listen - approach respectfully; introduce yourself and ask what the person needs and worries about; listen carefully without pressing her to talk; stay calm and help her to feel calm.
Link - help her to meet basic needs and to get services and information; help her to cope with problems and make decisions; connect her with family, friends and community support; protect her from further harm.
Principles: provide comfort and safety, respect her dignity, culture and wishes, keep confidentiality, and give support at her own pace. Do not force her to tell her story; do not judge, give false reassurance or promises, or take over her decisions; do not lecture. Also look after yourself as the helper.
For Pelden: once she is medically stable, see her in a safe and private place, listen without judging, help her to feel calm and safe, ask about suicide and assess risk, involve her parents with her permission, explain what will happen next, and link her with the psychiatrist, ongoing counselling and support groups. PFA is a first step, followed by assessment and treatment of depression and the suicide risk."""),
]
for i, (s, kp, mod) in enumerate(B):
    Q.append(dict(key=f"B{i + 1}", real=True, type="long_answer", marks=10, topic=T, stem=f"Section B, question {i + 1}. " + s, key_points=kp, model=mod))
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 1, "marks_each": 20, "answer_any": None},
    {"title": "Section B: Five compulsory questions", "type": "long_answer", "count": 5, "marks_each": 10, "answer_any": None},
]
