"""ME Technical Paper III (Subject Specialisation Paper), Clinical Counselling, BCSE 2022 - real paper (PDF sent by the founder, 30 Nov 2026).
Re-laid to the 2025 layout (the latest, as in the 2023 module): Section A Part I 30 MCQ; Part II short questions (20 marks,
one set): the 2022 paper's three questions (5, 7.5 and 7.5 marks) are kept as three items in that set, marks as printed;
Section B five compulsory questions x 10. The 2022 Section B had four questions (15, 15, 15 and 5 marks), re-laid as:
B1 = Question 1 a)-c) (c re-marked 5 -> 6); B2 = Question 1 d)-e) (same case, shown as a), b); re-marked 3 -> 4 and
3 -> 6; "question d" changed to "part a)"); B3 = Question 2 (re-marked a 2, b 4 -> 2, c 4 -> 3, d 5 -> 3);
B4 = Question 3 (re-marked a 3 -> 2, b 4 -> 2, c 3 -> 2, d 5 -> 4; "question 3" in d changed to "question c)");
B5 = Question 4 (five terms, 1 -> 2 marks each). Wording otherwise as printed.
Replaced by new MCQs (marked new): 13 (options a and d are the same disorder, ADHD), 14 (follow-up frequency after a
suicide attempt - sources differ), 21 (brief intervention - options a and d are both true), 27 (Child Care and Protection
Act time limits - could not be confirmed), 29 (family system characteristics - triangulation is also a family-systems
concept, so no single answer), 30 (moral development - all options can be argued as examples).
Repeats: none (checked against the live Clinical Counselling bank; MCQ 20 (OARS) and Section B question 5 a), b)
(transference, rapport) are only similar to live items, not the same question).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Clinical Counselling): BCSE 2022, batch 1"
GROUP_TAG = "counselling2022"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "clinical-counselling"
ADDS_TO_PAPER = True  # 2025 is the latest Clinical Counselling paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2022 Main Examination, Technical Paper III, Clinical Counselling", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Clinical Counselling"

MCQ = r"""[
 {
  "n": 1,
  "stem": "Which statement is TRUE regarding school refusal in children?",
  "opts": [
   "Is associated with strict discipline at home",
   "The child is usually hyperkinetic",
   "Often reflects the family’s view that schooling is unimportant",
   "The parents are often emotionally over involved with the child."
  ]
 },
 {
  "n": 2,
  "stem": "Treatment options for borderline personality disorder have vastly improved over last three decades with the development of evidence-based psychotherapies. Which therapy is the first of these modern treatments to bring new hope?",
  "opts": [
   "CBT",
   "MI",
   "DBT",
   "EMDR"
  ]
 },
 {
  "n": 3,
  "stem": "The most common theme in Obsessive Compulsive Disorder (OCD) with which patients present is?",
  "opts": [
   "Contamination",
   "Pathological doubt",
   "Intrusive thoughts",
   "Symmetry"
  ]
 },
 {
  "n": 4,
  "stem": "The BEST predictor of suicide which should be asked routinely to patient with suicidal ideation is?",
  "opts": [
   "Alcohol history",
   "Past attempts",
   "Family history of suicide",
   "Family history of depression"
  ]
 },
 {
  "n": 5,
  "stem": "A 35-year-old lady has been having excessive and uncontrollable worry about her family. Furthermore, she reported of getting worried about her work and about most of the events in her life. She frequently worries about earthquakes and floods. She has been feeling edgy and reports that her mind going blank at times. What is the best probable diagnosis that fits her diagnosis is?",
  "opts": [
   "Post-traumatic stress disorder",
   "Generalized anxiety disorder",
   "Social anxiety disorder",
   "Obsessive compulsive disorder"
  ]
 },
 {
  "n": 6,
  "stem": "Which one of the following is NOT the core therapeutic process of ACT (Acceptance and Commitment Therapy?",
  "opts": [
   "Contacting the present moment",
   "Self as context",
   "Psychological flexibility",
   "Values"
  ]
 },
 {
  "n": 7,
  "stem": "Which of the following is an example of cluster A personality disorders?",
  "opts": [
   "Borderline personality disorder",
   "Antisocial personality disorder",
   "Paranoid personality disorder",
   "Dependent personality disorder"
  ]
 },
 {
  "n": 8,
  "stem": "Recurrent and intense sexual arousal from touching or rubbing against a nonconsenting person is",
  "opts": [
   "Voyeuristic disorder",
   "Frotteuristic disorder",
   "Sadism disorder",
   "Pedophilic disorder"
  ]
 },
 {
  "n": 9,
  "stem": "Which of the following psychological tool is used to assess a IQ of a person?",
  "opts": [
   "WIS",
   "ADOS",
   "PANSS",
   "M-chart"
  ]
 },
 {
  "n": 10,
  "stem": "Who is considered as the father of psychoanalysis?",
  "opts": [
   "Anna",
   "Winnicot",
   "Freud",
   "Erickson"
  ]
 },
 {
  "n": 11,
  "stem": "When the therapist projects their own unresolved conflicts onto the client is called",
  "opts": [
   "Transference",
   "Projection",
   "Countertransference",
   "Identification"
  ]
 },
 {
  "n": 12,
  "stem": "You were asked to see a 20-year-old girl for counselling. During the assessment you find out that the girl has active suicidal thought and has multiple past suicidal attempts. She is also requesting you not to tell anyone about her suicidal plan and past attempts. What would be your response?",
  "opts": [
   "Agree with maintaining confidentiality",
   "Inform the police",
   "Seek immediate Supervision",
   "Tell her to come back after one week"
  ]
 },
 {
  "n": 13,
  "stem": "You get a 12-year-old male child, referred from school saying that the child is always on the go and has difficulty sitting in one place. What would be the most likely diagnosis?",
  "opts": [
   "Attention deficit hyperactive disorder",
   "Intellectual disability",
   "Learning disability",
   "Attention deficit/hyperactivity disorder"
  ]
 },
 {
  "n": 14,
  "stem": "How often would you follow up on a client who had been recently discharged from the hospital after a lethal suicide attempt?",
  "opts": [
   "Once a month initially",
   "Once weekly initially",
   "Daily for a month",
   "Every two weeks initially"
  ]
 },
 {
  "n": 15,
  "stem": "Which of the following psychotherapy type suits for patients with Depression?",
  "opts": [
   "Individual therapy",
   "Family therapy",
   "Group therapy",
   "All of the above."
  ]
 },
 {
  "n": 16,
  "stem": "Carl Rogers developed an approach known as;",
  "opts": [
   "Cognitive therapy",
   "behavioral therapy",
   "Humanistic therapy",
   "cognitive behavioral therapy"
  ]
 },
 {
  "n": 17,
  "stem": "Adaptive information processing is a model used in:",
  "opts": [
   "DBT",
   "Motivational interviewing",
   "IPT",
   "EMDR"
  ]
 },
 {
  "n": 18,
  "stem": "Which of the following is the right match?",
  "opts": [
   "DBT - Aron Beck",
   "CBT- Marsha Linehan",
   "EMDR- Francine Shapiro",
   "IPT- Francine Shapiro"
  ]
 },
 {
  "n": 19,
  "stem": "“I am not good enough” fits in which of the following theme?",
  "opts": [
   "Responsibility: Defectiveness/action",
   "Safety/vulnerability",
   "Control/choice",
   "Connection and belonging"
  ]
 },
 {
  "n": 20,
  "stem": "Following are all components of Basic counselling skills used in Motivational interviewing (OARS) EXCEPT",
  "opts": [
   "Reflective listening",
   "Asking open ended questions",
   "Affirming",
   "Rolling with resistance."
  ]
 },
 {
  "n": 21,
  "stem": "Brief intervention for clients with substance use disorders is a",
  "opts": [
   "therapy with low intensity, short duration counselling.",
   "therapy that does not incorporate the stages of change.",
   "therapy that can only be used by the SUD professionals.",
   "therapy that uses Basic counselling skills."
  ]
 },
 {
  "n": 22,
  "stem": "Following are all signs and symptoms of Depression in “Teens” EXCEPT",
  "opts": [
   "Grades dropping",
   "Change in eating and sleeping habits.",
   "Trouble sitting still",
   "Goal directed hyperactivity"
  ]
 },
 {
  "n": 23,
  "stem": "In obsessive compulsive disorder, obsession means:",
  "opts": [
   "Repetitive and persistent thoughts, images and urges",
   "Repetitive and persistent thoughts",
   "Repetitive and persistent images",
   "Repetitive and persistent urges"
  ]
 },
 {
  "n": 24,
  "stem": "A group counsellor discusses confidentiality before starting a group because it",
  "opts": [
   "is a way to explore group dynamics.",
   "is an ethical standard.",
   "improves cohesion.",
   "promotes communication."
  ]
 },
 {
  "n": 25,
  "stem": "According to DSM 5, a substance use disorder involves patterns of symptoms caused by using a substance that an individual continues taking despite its negative effects. Following are all criteria for SUD, Except?",
  "opts": [
   "trying to cut down or stop using the substance but being unable to",
   "needing more of the substance to get the desired effect",
   "spending more time getting and using drugs and recovering from substance use",
   "not using substance in risky settings that puts them in danger"
  ]
 },
 {
  "n": 26,
  "stem": "A good group counsellor will spend more time on",
  "opts": [
   "content.",
   "control.",
   "role Play.",
   "process."
  ]
 },
 {
  "n": 27,
  "stem": "In your practice you get a child referred from a school with some mild psychopathology. In your assessment you discover that the child come from an unsafe home environment. According to child care and protection Act",
  "opts": [
   "you should inform the police and the child welfare office immediately.",
   "once the case is being recorded and taken into care of the police under this act shall be transferred to the child welfare officer within 12 hours after being taken into the care of the police excluding the time necessary for the journey from the place.",
   "once the case is being recorded and taken into care of the police under this act shall be transferred to the child welfare officer within 24 hours after being taken into the care of the police excluding the time necessary for the journey from the place",
   "whenever the information has been given to the police, then police decides what to do next."
  ]
 },
 {
  "n": 28,
  "stem": "Following are all criminogenic factors in a child with delinquent behavior EXCEPT",
  "opts": [
   "Delinquent sibling",
   "Young mother",
   "Low daring",
   "Depressed mother"
  ]
 },
 {
  "n": 29,
  "stem": "Following are all characteristics of family system, EXCEPT",
  "opts": [
   "Boundaries",
   "Rules",
   "Triangulation",
   "Subsystem"
  ]
 },
 {
  "n": 30,
  "stem": "Which of the following is an example of moral development?",
  "opts": [
   "don't want to make somebody else feel bad",
   "don't want to get into trouble",
   "don't want to feel guilty",
   "all of the above"
  ]
 }
]"""
FIX = {}
KEY = {
    1: ("d", "In school refusal, parents (often the mother) are typically over-involved and over-protective; the child is anxious, not hyperkinetic."),
    2: ("c", "Dialectical behaviour therapy (Linehan) was the first psychotherapy shown effective for borderline personality disorder."),
    3: ("a", "Contamination is the most common obsession, followed by pathological doubt."),
    4: ("b", "A previous suicide attempt is the strongest single predictor of suicide."),
    5: ("b", "Excessive, hard-to-control worry about many things, with restlessness and mind going blank: generalised anxiety disorder."),
    6: ("c", "Psychological flexibility is the overall aim of ACT; the six core processes are acceptance, defusion, present moment, self-as-context, values and committed action."),
    7: ("c", "Cluster A (odd, eccentric): paranoid, schizoid, schizotypal."),
    8: ("b", "Frotteuristic disorder: arousal from touching or rubbing against a non-consenting person."),
    9: ("a", "The Wechsler Intelligence Scales (WAIS/ WISC) measure IQ."),
    10: ("c", "Sigmund Freud founded psychoanalysis."),
    11: ("c", "The therapist's own unresolved feelings directed at the client are countertransference."),
    12: ("c", "Active suicidal risk is a limit of confidentiality; seek supervision immediately to plan her safety - never promise secrecy or send her away."),
    15: ("d", "Individual, family and group therapies all have a place in depression."),
    16: ("c", "Carl Rogers developed person-centred (humanistic) therapy."),
    17: ("d", "The adaptive information processing model underlies EMDR."),
    18: ("c", "EMDR was developed by Francine Shapiro (DBT - Linehan, CBT - Beck, IPT - Klerman and Weissman)."),
    19: ("a", "In EMDR, 'I am not good enough' is a responsibility (defectiveness) negative cognition."),
    20: ("d", "OARS = open questions, affirmations, reflective listening, summaries; rolling with resistance is an MI principle."),
    22: ("d", "Goal-directed hyperactivity is a feature of mania, not depression."),
    23: ("a", "Obsessions are recurrent, persistent thoughts, urges or images that are intrusive and unwanted."),
    24: ("b", "Explaining confidentiality and its limits is an ethical standard (informed consent)."),
    25: ("d", "Recurrent use in physically hazardous situations is a criterion; 'not using in risky settings' is not."),
    26: ("d", "Effective group leaders focus on group process (here-and-now interactions) rather than content."),
    28: ("c", "High daring (risk-taking) is a risk factor for delinquency; low daring is not."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "A 7-year-old boy has poor social give-and-take, little eye contact and delayed speech; he lines up his toys repeatedly and becomes very upset at small changes in routine. The most likely diagnosis is",
            ["Autism spectrum disorder", "Attention-deficit/hyperactivity disorder", "Specific learning disorder", "Conduct disorder"], "a",
            "Deficits in social communication plus restricted, repetitive behaviour and insistence on sameness = autism spectrum disorder."),
    new_mcq(2, T, "After discharge from hospital following a suicide attempt, the risk of suicide is highest", ["in the first weeks after discharge", "one year after discharge", "five years after discharge", "the same at all times"], "a",
            "Suicide risk is highest in the days and weeks after discharge, so early and frequent follow-up is needed."),
    new_mcq(3, T, "A brief intervention for hazardous drinking in primary care usually consists of",
            ["one to a few short sessions of personalised feedback and advice", "six months of residential rehabilitation", "medically supervised detoxification", "long-term psychoanalysis"], "a",
            "Brief interventions are low-intensity: one to four short sessions (about 5-30 minutes) of feedback, advice and motivational support."),
    new_mcq(4, T, "During counselling, a 10-year-old client tells you that she is being beaten severely at home. The most appropriate action is",
            ["keep it confidential to protect the therapeutic relationship", "ensure her safety and report to the child protection authorities as the law requires",
             "visit the parents alone to confront them", "wait until she is older to decide"], "b",
            "Child abuse is a limit of confidentiality: the child's safety comes first and it must be reported to the authorities."),
    new_mcq(5, T, "In structural family therapy, boundaries between family members that are too rigid lead to", ["enmeshment", "disengagement", "triangulation", "parentification"], "b",
            "Rigid boundaries cause disengagement; diffuse boundaries cause enmeshment (Minuchin)."),
    new_mcq(6, T, "According to Kohlberg, a child who obeys rules mainly to avoid punishment is at which level of moral development?", ["Pre-conventional", "Conventional", "Post-conventional", "Formal operational"], "a",
            "Obedience to avoid punishment is stage 1, in the pre-conventional level."),
]
P2 = [
    ("Part II 1. Briefly explain the behavioral factors in genesis of phobias?", 5,
     [("Classical conditioning: a neutral object/ situation paired with a frightening (unconditioned) event becomes a conditioned fear stimulus (Watson's Little Albert); generalisation", 1.5),
      ("Operant conditioning/ Mowrer's two-factor theory: avoidance reduces anxiety, so it is negatively reinforced and maintains the phobia; no chance for extinction", 1.5),
      ("Observational (vicarious) learning/ modelling of fearful parents or others, and information/ instruction (being told something is dangerous)", 1),
      ("Preparedness (Seligman): biological readiness to fear certain stimuli (snakes, heights); safety behaviours maintain fear", 1)],
     "Behavioural (learning) theory explains phobias as learned fears. Classical conditioning: a neutral object or situation becomes linked with a frightening event (the unconditioned stimulus), so that it later produces fear on its own - as in Watson's 'Little Albert', who learned to fear a white rat paired with a loud noise; the fear can generalise to similar objects. Operant conditioning and Mowrer's two-factor theory: once fear is learned, avoiding or escaping the feared object reduces anxiety, which negatively reinforces avoidance; because the person never stays in contact with the object, the fear is never extinguished and the phobia is maintained. Observational or vicarious learning: children can acquire fears by watching parents or others react fearfully (modelling), or through information and warnings that something is dangerous. Seligman's preparedness theory adds that humans are biologically prepared to learn fears of certain things (snakes, heights, darkness) more easily. Safety behaviours (always taking a companion) also keep the fear going. These ideas form the basis of exposure-based treatment."),
    ("Part II 2. Outline the non-pharmacological management of Obsessive Compulsive Disorder.", 7.5,
     [("Assessment (Y-BOCS, insight, comorbidity, risk) and psychoeducation of patient and family about OCD and the obsession-compulsion cycle", 1.5),
      ("Exposure and response prevention (ERP) - first-line: hierarchy, graded exposure to feared triggers while preventing rituals, until anxiety habituates; homework", 3),
      ("Cognitive therapy (inflated responsibility, overestimation of threat, thought-action fusion); ACT/ mindfulness; group/ self-help CBT", 1.5),
      ("Family interventions (reduce accommodation and reassurance), supportive therapy; for severe refractory cases: rTMS/ deep brain stimulation/ neurosurgery (capsulotomy, cingulotomy)", 1.5)],
     "Assessment and psychoeducation: assess severity (Y-BOCS), insight, comorbid depression and risk; explain to the patient and family that OCD is a treatable illness and how compulsions relieve anxiety briefly but keep the obsessions going. Exposure and response prevention (ERP), the first-line psychological treatment: build a hierarchy of feared situations with the patient, then expose him or her gradually (in session and as homework) to each trigger - for example touching a 'contaminated' doorknob - while resisting the ritual (washing, checking) until the anxiety falls by itself (habituation); progress up the hierarchy. Cognitive therapy targets beliefs such as inflated responsibility, overestimation of danger, need for certainty and thought-action fusion; acceptance and commitment therapy and mindfulness are also used, individually, in groups or as guided self-help. Family interventions reduce family accommodation and reassurance-giving and lower conflict. Supportive measures: stress management, treating comorbid problems. For severe, treatment-resistant OCD, physical non-drug treatments include repetitive transcranial magnetic stimulation, deep brain stimulation and, rarely, neurosurgery (anterior capsulotomy, cingulotomy)."),
    ("Part II 3. Enumerate clinical features of generalized anxiety disorder.", 7.5,
     [("Excessive, persistent worry/ apprehension about many everyday events (work, family, health, money), difficult to control, most days for at least 6 months (free-floating anxiety)", 2.5),
      ("Psychological/ DSM features (at least 3 in adults): restlessness/ feeling on edge, easy fatigue, poor concentration/ mind going blank, irritability, muscle tension, sleep disturbance", 3),
      ("Autonomic/ physical symptoms: palpitations, sweating, tremor, dry mouth, dizziness, epigastric discomfort, frequent urination, headache", 1.5),
      ("Causes distress or impairment; not due to a substance or medical condition (e.g. hyperthyroidism)", 0.5)],
     "Generalised anxiety disorder is marked by excessive, persistent worry and apprehension ('free-floating anxiety') about many everyday matters - work, family, health, finances, minor events - occurring on most days for at least six months, and which the person finds hard to control. It is accompanied by at least three of the following (one in children): restlessness or feeling keyed up and on edge; being easily fatigued; difficulty concentrating or the mind going blank; irritability; muscle tension (aches, tension headache, trembling); and sleep disturbance (difficulty falling or staying asleep, unrefreshing sleep). Autonomic and physical symptoms are common: palpitations, sweating, tremor, dry mouth, dizziness, shortness of breath, epigastric discomfort, nausea, frequent urination. Patients often seek reassurance, avoid situations and present to doctors with physical complaints. The symptoms cause significant distress or impairment and are not due to substances or a medical condition such as hyperthyroidism."),
]
for i, (s, mk, kp, mod) in enumerate(P2):
    Q.append(dict(key=f"S{i + 1}", real=True, type="short_answer", marks=mk, topic=T, group=f"me-technical-3-{GROUP_TAG}-part2", pos=i + 1,
                  stem=f"{s} ({mk} marks)", key_points=kp, model=mod))
CASE1 = """A 14-year-old class ten student was referred from her school to the hospital for assessment. History revealed that she had low mood, reduced attention and concentration and sleep disturbances. She gets flash backs about incidents which occurred when she was 12 years old. She was raped by her father's friends on several occasions. She reported that she gets repeated intrusive thoughts about the incident. She has also become over sensitive to noises and got startled easily. She has been withdrawing from her family and friends, especially her male friends. And she has been in a constant worry if the incidents might be repeated again."""
B = [
    (CASE1 + """
a) What is the most probable diagnosis with the available information? (2 marks)
b) What information in the history supports your diagnosis mentioned in question (a)? (2 marks)
c) Outline the management of this case. (6 marks)""",
     [("a) Post-traumatic stress disorder (PTSD), with depressive symptoms", 2),
      ("b) Traumatic event (repeated rape); intrusions - flashbacks, intrusive thoughts; avoidance - withdrawal, especially from males; arousal - startle, hypervigilance, sleep and concentration problems; negative mood; duration > 1 month (2 years)", 2),
      ("c) Safety and child protection: assess ongoing risk/ contact with perpetrators, mandatory reporting to police/ child welfare authorities, safe placement; suicide/ self-harm risk assessment", 2),
      ("c) Medical/ sexual health check; psychoeducation for her and a safe caregiver; trauma-focused psychotherapy (TF-CBT/ EMDR); SSRI by psychiatrist if severe/ depressed; sleep hygiene, school liaison and support, legal support, regular follow-up", 4)],
     """a) Post-traumatic stress disorder (PTSD), with associated depressive symptoms.
b) She was exposed to severe trauma (repeated rape at age 12). She has intrusion symptoms (flashbacks and repeated intrusive thoughts of the incidents), avoidance (withdrawing from family and friends, especially males), negative changes in mood and thinking (low mood, constant fear that it will happen again) and hyperarousal (oversensitive to noise, easily startled, poor sleep and concentration). The symptoms have lasted far longer than one month and affect her functioning.
c) First ensure safety: find out whether she is still exposed to the perpetrators, and follow child-protection law - report to the police and the child welfare/ protection authorities and arrange a safe place and a supportive caregiver; assess suicide and self-harm risk. Arrange a medical and sexual-health check. Give psychoeducation to her and a trusted caregiver about trauma reactions. Offer trauma-focused psychotherapy (TF-CBT, or EMDR) with a counsellor trained in it; refer to the psychiatrist for an SSRI (e.g. sertraline) if symptoms or depression are severe. Teach sleep hygiene and grounding/ relaxation skills; with her consent liaise with the school for academic support; link her to legal aid and support services; and follow up regularly."""),
    (CASE1 + """
a) Which psychotherapy would you recommend for this case? Why? (4 marks)
b) Describe briefly about the psychotherapy you mentioned in part a). (6 marks)""",
     [("a) Trauma-focused CBT (TF-CBT) (EMDR acceptable): first-line, evidence-based for PTSD in children and adolescents after sexual abuse; involves a caregiver; reduces PTSD, depression and shame", 4),
      ("b) TF-CBT: 12-16 sessions, child and caregiver; PRACTICE components - psychoeducation and parenting skills, relaxation, affect regulation, cognitive coping", 3),
      ("b) Trauma narrative and cognitive processing, in vivo exposure to avoided cues, conjoint child-caregiver sessions, enhancing safety and future development", 3)],
     """a) Trauma-focused cognitive behavioural therapy (TF-CBT). It is the first-line, best-evidenced psychotherapy for PTSD in children and adolescents, especially after sexual abuse; it reduces PTSD symptoms as well as depression, anxiety and shame, and it involves a non-offending caregiver who can support her. (EMDR is an acceptable alternative with good evidence.)
b) TF-CBT is a structured, short-term therapy of about 12-16 sessions with the young person and, in parallel and jointly, a safe caregiver. Its components are summarised as PRACTICE: Psychoeducation about trauma and PTSD, and Parenting skills for the caregiver; Relaxation skills (breathing, muscle relaxation); Affective expression and regulation (naming and managing feelings); Cognitive coping (linking thoughts, feelings and behaviour and challenging unhelpful thoughts); Trauma narrative and processing - she gradually tells and writes her story, and distorted beliefs such as self-blame are corrected; In vivo exposure to safe reminders she now avoids; Conjoint child-caregiver sessions to share the narrative and improve communication; and Enhancing safety and future development (body safety, personal safety plan)."""),
    ("""37-year-old male patient was brought by his family requesting for alcohol detox. Upon assessing the patient, you found out that he was quite ambivalent about quitting his drinking habit. Although he wanted to quit alcohol, he felt that his will power alone is more than enough. He admits that alcohol is a problem in his life. However, he feels that he can quit it by himself in the near future.
a) DiClemente and Prochaska proposed model of stages of change in substance use disorder. List the stages of change. (2 marks)
b) In which stage of change is this patient on? Write 2 characteristics of this stage. (2 marks)
c) What are the principles of motivational interview? (3 marks)
d) Using the principles of motivational interview, how would you manage this case? (3 marks)""",
     [("a) Precontemplation, contemplation, preparation, action, maintenance (and relapse/ termination)", 2),
      ("b) Contemplation (1); characteristics: aware of the problem but ambivalent, weighing pros and cons, intends to change in the near future (about 6 months) without a firm commitment or plan (1)", 2),
      ("c) Express empathy; develop discrepancy; roll with resistance (avoid argument); support self-efficacy", 3),
      ("d) OARS and empathy, decisional balance, develop discrepancy between goals and drinking, roll with resistance about 'willpower', support self-efficacy, information on withdrawal and safe detox, menu of options, elicit change talk and a change plan, follow-up", 3)],
     """a) Precontemplation (not considering change), contemplation (aware and ambivalent), preparation (planning, small steps), action (actively changing) and maintenance (keeping the change); relapse is recognised as a common return to an earlier stage, and some versions add termination.
b) He is in the contemplation stage. Characteristics: he is aware that alcohol is a problem and thinks about changing but remains ambivalent; he weighs the pros and cons and intends to change in the near future (usually within six months) but has made no firm commitment or concrete plan.
c) The principles of motivational interviewing are: express empathy (accepting, reflective listening); develop discrepancy between his goals and values and his drinking; roll with resistance (avoid argument and confrontation; invite new perspectives); and support self-efficacy (belief that he can change). Collaboration, evocation and respect for autonomy form the underlying spirit.
d) Build rapport with OARS and express empathy for his wish to quit on his own. Explore his ambivalence with a decisional balance of the good and less good things about drinking and about stopping. Develop discrepancy by linking his goals (family, health, work) to the effects of drinking. Roll with resistance about 'willpower is enough' - do not argue; respect his choice and ask permission to give information about withdrawal risks and why a supervised detox may be safer. Support self-efficacy by affirming past successes and his strengths, and offer a menu of options (supervised detox, outpatient follow-up, support groups). Elicit change talk, help him set a quit date and change plan when ready (moving to preparation), involve his family supportively, and arrange follow-up."""),
    ("""20-year-old female was referred for assessment from the emergency after medical stabilization. The patient had ingested unknown number of Paracetamol tablets after she was scolded by her mother for coming home late from school. The assessment findings revealed that she has had multiple self-harm incidences such as overdosing with medications and slashing her forearm. She has been on multiple romantic relationships and the longest relationship duration was 4 months. She reported difficulty in controlling her anger and often becomes angry quickly. She also noticed that there has been change in her mood, she becomes sad momentarily over small matters which resolves upon distraction. She also reports of acting without thinking about the consequences of her acts.
a) What is the most probable diagnosis of this patient with the available information? (2 marks)
b) Mention 2 common psychiatric comorbidities that patients with the diagnosis you mentioned in question a) can have. (2 marks)
c) What is the evidence-based psychotherapy of choice for this patient? (2 marks)
d) What are the components of the therapy you mentioned in question c)? (4 marks)""",
     [("a) Borderline personality disorder (emotionally unstable personality disorder, borderline type): recurrent self-harm, unstable relationships, anger, affective instability, impulsivity", 2),
      ("b) Any two (1 each): major depressive disorder, substance use disorder, PTSD, anxiety disorders, eating disorders, bipolar disorder, ADHD", 2),
      ("c) Dialectical behaviour therapy (DBT)", 2),
      ("d) Individual therapy (diary cards, chain analysis, hierarchy of targets); group skills training - mindfulness, distress tolerance, emotion regulation, interpersonal effectiveness; telephone coaching; therapist consultation team", 4)],
     """a) Borderline personality disorder (emotionally unstable personality disorder, borderline type): she shows recurrent self-harm and overdoses, a pattern of intense, unstable relationships, difficulty controlling anger, marked reactivity of mood (brief sadness over small matters) and impulsivity.
b) Common comorbidities include major depressive disorder, substance use disorders, post-traumatic stress disorder, anxiety disorders (panic, social anxiety), eating disorders and bipolar disorder - any two.
c) Dialectical behaviour therapy (DBT), developed by Marsha Linehan.
d) Standard DBT has four components: (1) weekly individual therapy, using diary cards and chain analysis and a hierarchy of targets (life-threatening behaviour first, then therapy-interfering behaviour, then quality of life); (2) weekly group skills training in four modules - mindfulness, distress tolerance, emotion regulation and interpersonal effectiveness; (3) telephone (between-session) coaching to apply skills in crises; and (4) a consultation team that supports the therapists. It balances acceptance (validation) with change strategies."""),
    ("""Define the following terms.
a) Transference (2 marks)
b) Rapport (2 marks)
c) Displacement (2 marks)
d) Attachment (2 marks)
e) Delusion (2 marks)""",
     [("a) Client unconsciously redirects feelings/ attitudes from significant past figures (e.g. parents) onto the therapist", 2),
      ("b) Trusting, harmonious working relationship of mutual understanding between counsellor and client", 2),
      ("c) Defence mechanism: feelings/ impulses shifted from the real source to a safer, less threatening target", 2),
      ("d) Deep, enduring emotional bond between a child and caregiver (Bowlby/ Ainsworth) that gives security; patterns secure/ insecure", 2),
      ("e) Fixed, false belief held firmly despite clear contrary evidence, not explained by the person's culture or religion", 2)],
     """a) Transference is the unconscious redirection by the client of feelings, wishes and attitudes from important people in the past (such as parents) onto the therapist - for example treating the counsellor with the anger once felt towards a strict father.
b) Rapport is a warm, trusting and harmonious working relationship between the counsellor and client, based on empathy, respect and mutual understanding, that helps the client talk openly.
c) Displacement is a defence mechanism in which feelings or impulses are shifted from their real source to a safer, less threatening target - for example shouting at a younger sibling after being scolded by the boss.
d) Attachment is the deep and lasting emotional bond between a child and a caregiver (Bowlby, Ainsworth) that gives the child security and a base from which to explore; attachment patterns may be secure or insecure (anxious, avoidant, disorganised).
e) A delusion is a fixed, false belief that is held with firm conviction despite clear evidence to the contrary and is not explained by the person's cultural or religious background - for example the belief of being persecuted."""),
]
for i, (s, kp, mod) in enumerate(B):
    Q.append(dict(key=f"B{i + 1}", real=True, type="long_answer", marks=10, topic=T, stem=f"Section B, question {i + 1}. " + s, key_points=kp, model=mod))
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 1, "marks_each": 20, "answer_any": None},
    {"title": "Section B: Five compulsory questions", "type": "long_answer", "count": 5, "marks_each": 10, "answer_any": None},
]
