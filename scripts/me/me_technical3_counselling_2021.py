"""ME Technical Paper III (Subject Specialisation Paper), Clinical Counselling, BCSE 2021 - real paper (PDF sent by the founder, 30 Nov 2026).
Re-laid to the 2025 layout (the latest): Section A Part I 30 MCQ; Part II short questions (20 marks, one set): the 2021
paper's four 5-mark questions with parts a)-c) are kept as twelve items in that set, marks as printed (total 20);
Section B five compulsory questions x 10. The 2021 Section B had two case studies (answer one, 50 marks each): Case I
(Patient's profile 1: questions of 5, 10, 10 marks; profile 2: 5, 10, 10) and Case II (5, 15, 10, 10, 10). Both cases are
kept as 10-mark questions (seven in all; mocks draw five), sub-questions shown as a), b):
B1 = Case I profile 1 Q1 + Q2 (re-marked 5 -> 4 and 10 -> 6); B2 = profile 1 Q3 (10, as printed);
B3 = Case I profile 2 Q1 + Q2 (re-marked 5 -> 4 and 10 -> 6); B4 = profile 2 Q3 (10, as printed);
B5 = Case II Q1 + Q2 (re-marked 5 -> 4 and 15 -> 6); B6 = Case II Q4 (10); B7 = Case II Q5 (10).
Repeat (recorded as an appearance, not loaded): Case II Q3 "Explain the principles of Motivational Interviewing (MI)" =
Clinical Counselling 2022 Section B question 3 c) ("What are the principles of motivational interview?").
Replaced by new MCQs (marked new): 4 ("four main parts" of the mental status examination - sources divide the MSE
differently, so b and c can both be argued), 9 (which "part" of the MSE holds consciousness, speech, mood and affect -
depends on the same scheme), 22 (aggression - learned response and innate response to frustration are both argued),
28 (humanistic and client-centred views both hold that people are essentially good).
Fixed: MCQ 5 "self- ideal" -> "self-ideal". MCQ 27 keeps the printed option "Emotion/Effect" (meaning affect).
Figures: none.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Clinical Counselling): BCSE 2021, batch 1"
GROUP_TAG = "counsel2021"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "clinical-counselling"
ADDS_TO_PAPER = True  # 2025 is the latest Clinical Counselling paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2021 Main Examination, Technical Paper III, Clinical Counselling", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Clinical Counselling"

MCQ = r"""[
 {
  "n": 1,
  "stem": "Cognitive behaviour therapy often focuses on which of the following?",
  "opts": [
   "Repressed memories",
   "Genetic predisposition to mental health",
   "Traumatic incidents in childhood",
   "Problematic ways of thinking"
  ]
 },
 {
  "n": 2,
  "stem": "Alcohol primarily affects which neurotransmitter?",
  "opts": [
   "Dopamine",
   "GABA",
   "Anandamide",
   "Glutamate"
  ]
 },
 {
  "n": 3,
  "stem": "Counsellors who fear rejection or fear of closeness and affection may have difficulty developing ________________ in the helping relationship.",
  "opts": [
   "attending",
   "intimacy",
   "transference",
   "positive regard"
  ]
 },
 {
  "n": 4,
  "stem": "What are the four main parts of a mental status exam?",
  "opts": [
   "Appearance, behavior, consciousness, thought content",
   "Appearance, behavior, mood and affect, cognition",
   "Appearance, behavior, cognition, thought processes",
   "Abstract reasoning, behavior, language, orientation"
  ]
 },
 {
  "n": 5,
  "stem": "According to Adler’s theory of individual psychology, when an individual’s real self and self- ideal do not match",
  "opts": [
   "the reality principle becomes evident.",
   "the individual will seek ego gratification.",
   "the preconventional level has been reached.",
   "the feeling of inferiority arise."
  ]
 },
 {
  "n": 6,
  "stem": "A 68-year-old patient tells the physician that for the last 7 years his neighbour has been trying to get him evicted from his apartment by telling lies about him to the landlord. The patient is married and is retired for over 30 years. What is the most appropriate diagnosis for the patient?",
  "opts": [
   "Schizophrenia",
   "Schizophreniform disorder",
   "Delusional disorder",
   "Shared psychotic disorder"
  ]
 },
 {
  "n": 7,
  "stem": "The effect of neurotransmitters may be",
  "opts": [
   "chemical or electrical.",
   "excitatory or inhibitory.",
   "positive or negative.",
   "active or passive."
  ]
 },
 {
  "n": 8,
  "stem": "A method of learning that involves the conditioning of new stimuli to existing responses is",
  "opts": [
   "Counter conditioning",
   "Classical conditioning",
   "Extinction",
   "Modeling"
  ]
 },
 {
  "n": 9,
  "stem": "Level of consciousness, facial expression, speech, mood and affect are all part of which part of the mental status exam?",
  "opts": [
   "Appearance",
   "Behavior",
   "Cognition",
   "Thought processes"
  ]
 },
 {
  "n": 10,
  "stem": "A counsellor whose methods are based on learning theory approaches treatment",
  "opts": [
   "with an emphasis on rational thinking.",
   "by focusing on emotional content.",
   "from a behavioural standpoint.",
   "in a holistic manner."
  ]
 },
 {
  "n": 11,
  "stem": "A 32-year-old patient with schizophrenia tells the physician that the government has been listening in on all of his conversations for the past year. The patient’s false belief about the government is an example of a disorder of",
  "opts": [
   "thought processes.",
   "thought content.",
   "form of thought.",
   "perception."
  ]
 },
 {
  "n": 12,
  "stem": "Counsellors who follow Maslow’s theory believe people’s behaviours are directed by",
  "opts": [
   "Oral gratification",
   "Pleasure principle",
   "Pleasing others",
   "Need gratification"
  ]
 },
 {
  "n": 13,
  "stem": "Which of the following describes Roger’s view of humanity?",
  "opts": [
   "People are rational.",
   "People are irresponsible.",
   "People are inherently good.",
   "People are externally controlled."
  ]
 },
 {
  "n": 14,
  "stem": "A patient who has a fixed belief of no longer having a brain is likely exhibiting a particular type of a delusion referred to as",
  "opts": [
   "Delusion of reference",
   "Nihilistic delusion",
   "Somatic delusion",
   "Grandiose delusion"
  ]
 },
 {
  "n": 15,
  "stem": "Systematic desensitization is a technique whereby a client resolves irrational fears through gradual exposure to the fear producing stimulus. It was first developed as a therapy technique by",
  "opts": [
   "Rogers",
   "Wolpe",
   "Freud",
   "Bandura"
  ]
 },
 {
  "n": 16,
  "stem": "Which counsellor intervention most closely follows client verbalization?",
  "opts": [
   "Reflection of feeling",
   "Confrontation",
   "Restatement of content",
   "Positive regard"
  ]
 },
 {
  "n": 17,
  "stem": "A person who is drunk may have difficulty walking in a straight line because the alcohol has impacted their",
  "opts": [
   "Thalamus",
   "Reticular information",
   "Amygdala",
   "Cerebellum"
  ]
 },
 {
  "n": 18,
  "stem": "In Freud’s theory of personality,",
  "opts": [
   "the Id operates by secondary process.",
   "the Superego obeys the pleasure principle.",
   "the ego obeys the reality principle.",
   "the ego operates by primary process thinking."
  ]
 },
 {
  "n": 19,
  "stem": "When a group member projects feelings deriving from past relationship onto the therapist, it is called",
  "opts": [
   "Transference",
   "Counter transference",
   "Reframing",
   "Confrontation"
  ]
 },
 {
  "n": 20,
  "stem": "The psychoactive drug mescaline is obtained from which of the following plants?",
  "opts": [
   "Mushrooms",
   "Poppy",
   "Marijuana",
   "Peyote cactus"
  ]
 },
 {
  "n": 21,
  "stem": "Which of the following psychosexual development sequence is correct?",
  "opts": [
   "Oral phase, Anal phase, Latency, Phallic, Genital",
   "Anal, Oral, Phallic, Latency, Genital",
   "Oral, Anal, Phallic, Latency, Genital",
   "Oral, Phallic, Anal, Genital, Latency"
  ]
 },
 {
  "n": 22,
  "stem": "Most psychologist accept aggressions:",
  "opts": [
   "A learned response.",
   "Linked to sexual drive.",
   "An innate biological response to frustration.",
   "A drive that builds up over time and must be released."
  ]
 },
 {
  "n": 23,
  "stem": "Addiction involves an excessive",
  "opts": [
   "amount of debt or financial problems.",
   "risk of losing one's job or failing out of school.",
   "preoccupation with the addictive behaviour.",
   "tolerance for alcohol or drugs."
  ]
 },
 {
  "n": 24,
  "stem": "“Empty chair” is a group technique used by which type of group counsellors?",
  "opts": [
   "Gestalt",
   "Behavioural",
   "Transactional analysis",
   "Adlerian"
  ]
 },
 {
  "n": 25,
  "stem": "Excessive emotional attachment of a daughter to her father:",
  "opts": [
   "Electra complex",
   "Oedipus complex",
   "Inferiority complex",
   "Superiority complex"
  ]
 },
 {
  "n": 26,
  "stem": "Analysis of avoidance learning suggest that many phobias are acquired through _____________conditioning.",
  "opts": [
   "classical",
   "operant",
   "intermittent",
   "reinforcement"
  ]
 },
 {
  "n": 27,
  "stem": "Which of the 5 domains of negative symptoms of schizophrenia does the following question assess? “Is the patient actively engaged with hobbies and productive activity during the day?’’",
  "opts": [
   "Psychomotor activity",
   "Motivation",
   "Social activity",
   "Emotion/Effect"
  ]
 },
 {
  "n": 28,
  "stem": "The ______________ holds that individuals are essentially good in nature, with a tendency toward growth and productivity.",
  "opts": [
   "humanistic",
   "behavioristic",
   "client-centered view",
   "neo-freudian"
  ]
 },
 {
  "n": 29,
  "stem": "Systematic desensitization and graded exposure are two techniques used to treat",
  "opts": [
   "Schizophrenia",
   "Phobias",
   "Bipolar disorder",
   "Depression"
  ]
 },
 {
  "n": 30,
  "stem": "The behaviourist approach refers to",
  "opts": [
   "thoughts as an explanation of behaviour.",
   "chemicals as an explanation of behaviour.",
   "punishment and reinforcement as an explanation of behaviour.",
   "bodily changes and genetics as an explanation of behaviour."
  ]
 }
]"""
FIX = {
    5: {"stem": "According to Adler’s theory of individual psychology, when an individual’s real self and self-ideal do not match"},
    26: {"stem": "Analysis of avoidance learning suggest that many phobias are acquired through _____________ conditioning."},
}
KEY = {
    1: ("d", "CBT works on problematic (unhelpful) ways of thinking and the behaviour linked to them."),
    2: ("b", "Alcohol acts mainly by enhancing GABA-A (inhibitory) transmission."),
    3: ("b", "Fear of rejection or of closeness makes it hard for a counsellor to allow intimacy in the helping relationship."),
    5: ("d", "Adler: a gap between the real self and the self-ideal gives rise to feelings of inferiority."),
    6: ("c", "A single, non-bizarre persecutory belief lasting years with otherwise preserved functioning = delusional disorder."),
    7: ("b", "Neurotransmitters act on receptors to excite or inhibit the next neuron."),
    8: ("b", "Classical conditioning links a new (neutral) stimulus to an existing (reflex) response."),
    10: ("c", "Learning theory is the basis of the behavioural approach."),
    11: ("b", "A false, fixed belief (delusion) is a disorder of thought content."),
    12: ("d", "Maslow: behaviour is driven by the gratification of needs in a hierarchy."),
    13: ("c", "Rogers saw people as inherently good and growth-seeking."),
    14: ("b", "Believing that one's brain or body parts no longer exist is a nihilistic (Cotard) delusion."),
    15: ("b", "Joseph Wolpe developed systematic desensitisation (reciprocal inhibition)."),
    16: ("c", "Restatement (paraphrase) of content stays closest to what the client actually said."),
    17: ("d", "The cerebellum controls balance and coordination; alcohol impairs it (ataxic gait)."),
    18: ("c", "The ego obeys the reality principle (secondary process); the id obeys the pleasure principle."),
    19: ("a", "Projecting feelings from past relationships onto the therapist is transference."),
    20: ("d", "Mescaline comes from the peyote cactus."),
    21: ("c", "Freud: oral, anal, phallic, latency, genital."),
    23: ("c", "Addiction is marked by excessive preoccupation with (craving for) the addictive behaviour."),
    24: ("a", "The empty chair is a Gestalt technique."),
    25: ("a", "A daughter's attachment to her father and rivalry with her mother is the Electra complex."),
    26: ("a", "Phobias are acquired by classical conditioning and maintained by operant (avoidance) conditioning."),
    27: ("b", "Lack of engagement in hobbies and productive activity reflects avolition (motivation)."),
    29: ("b", "Systematic desensitisation and graded exposure are behavioural treatments for phobias."),
    30: ("c", "Behaviourism explains behaviour through reinforcement and punishment (learning)."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "In a mental status examination, 'mood' is best described as",
            ["the patient's sustained emotional state as the patient describes it", "the emotion the examiner observes in the patient's face and voice",
             "the patient's level of consciousness", "the speed and flow of the patient's thoughts"], "a",
            "Mood is the sustained, subjectively reported emotional state; affect is the emotion observed by the examiner."),
    new_mcq(2, T, "In a mental status examination, flight of ideas is recorded under",
            ["Thought content", "Form (process) of thought", "Perception", "Insight"], "b",
            "Flight of ideas is a disorder of the form or flow of thought (common in mania); delusions are disorders of content."),
    new_mcq(3, T, "In Bandura's 'Bobo doll' experiment, children who watched an adult hit a doll later hit the doll themselves. This shows that aggression can be learned through",
            ["Classical conditioning", "Observational learning (modelling)", "Insight learning", "Habituation"], "b",
            "Bandura's experiments showed aggression is learned by observing and imitating models (social learning theory)."),
    new_mcq(4, T, "In Maslow's hierarchy of needs, the highest level of need is",
            ["Esteem", "Love and belonging", "Self-actualisation", "Safety"], "c",
            "Maslow placed self-actualisation (realising one's full potential) at the top of the hierarchy."),
]
CTX1 = "During the course of counselling with a client, the counsellor is expected to use core counselling skills for assessment, individual counselling, group counselling, family engagement and working with clients with co-occurring disorders. In the context of core counselling skills:"
CTX2 = "\"One of the most sincere forms of respect is actually listening to what another has to say\" as stated by Bryant H McGill. Active listening is part of effective communication skills in counselling. Active listening is in fact a skill. It comes more natural to some; however it is something that needs to be practiced."
CTX3 = "One of the biggest risks during drug recovery is that someone who is recovering from using a substance will relapse. Often relapse is preceded by a trigger that causes someone to start thinking about relapsing or creates a craving for a substance that was previously used. To prevent relapse, it is important to educate patients on relapse prevention strategies before discharge from the hospital."
CTX4 = "Opioids are powerful drugs that help relieve pain. Although they're highly effective, using opioids can have some adverse effects. This is especially true if opioids are misused. If you take opioids without a prescription, consume higher doses than prescribed, or take the medication more often than instructed, you can experience drowsiness, nausea, dizziness, mental fog, constipation, and slowed breathing. Misusing opioids also affects the brain, which can negatively affect your entire well-being."
P2 = [
    (f"Part II 1. {CTX1} a) What is the purpose of attending behaviour in counselling?", 1,
     [("Shows the client the counsellor is fully present and listening; builds trust and rapport and encourages the client to talk openly and explore", 1)],
     "Attending behaviour shows the client, verbally and non-verbally, that the counsellor is fully present, interested and listening. It builds trust and rapport, encourages the client to talk freely and explore concerns, and helps the counsellor take in what the client says - the foundation of all other counselling skills."),
    (f"Part II 1. {CTX1} b) What are the four components of attending behaviour?", 1,
     [("Eye contact; attentive body language; vocal qualities (tone, rate, volume); verbal tracking (staying with the client's topic) - 0.25 each", 1)],
     "Ivey's four components of attending behaviour are: (1) culturally appropriate eye contact; (2) attentive body language; (3) vocal qualities (tone, speed and volume of voice); and (4) verbal tracking - staying with the client's story without jumping to new topics."),
    (f"Part II 1. {CTX1} c) Describe how counsellor displays the attending behaviour?", 3,
     [("Eye contact: natural, culturally appropriate, not staring", 0.75),
      ("Body language: faces client, open relaxed posture, slight forward lean, appropriate distance, nods, facial expression matching the client, no distracting gestures (SOLER)", 0.75),
      ("Vocal qualities: warm, calm tone, moderate pace and volume, pauses and silence allowed", 0.75),
      ("Verbal tracking: stays on the client's topic, minimal encouragers, brief follow-up questions/ paraphrases, does not interrupt or change topic", 0.75)],
     "Eye contact: the counsellor keeps natural, culturally appropriate eye contact - looking at the client while listening, without staring (in Bhutan some clients may prefer less direct eye contact). Body language: sits facing the client in an open, relaxed posture, leaning slightly forward at a comfortable distance, with nods and facial expressions that match the client's feelings, avoiding fidgeting, looking at the watch or phone (Egan's SOLER: Square, Open, Lean, Eye contact, Relaxed). Vocal qualities: speaks in a warm, calm tone at a moderate pace and volume, and allows pauses and silence for the client to think. Verbal tracking: stays with the client's topic, uses minimal encouragers ('mm', 'go on'), brief questions and paraphrases that follow what the client has just said, and does not interrupt, change the topic or give advice too early."),
    (f"Part II 2. {CTX2} a) List down the non-verbal cues used by the counsellor to show that the counsellors are actively listening.", 1.5,
     [("Any of: appropriate eye contact; nodding; facing the client, open posture, leaning forward; facial expressions matching the client (smiling, concern); attentive silence; no distractions or fidgeting", 1.5)],
     "Non-verbal cues: appropriate eye contact; nodding; facing the client with an open, relaxed posture and a slight forward lean; facial expressions that match what the client says (a smile, concern); allowing silence; avoiding distractions such as looking at the phone, watch or notes; mirroring the client's posture."),
    (f"Part II 2. {CTX2} b) List down the verbal cues used by a counsellor during the session.", 1.5,
     [("Any of: minimal encouragers ('mm-hmm', 'go on'); paraphrasing/ restating; reflecting feelings; open and clarifying questions; summarising; brief affirmations; warm tone and pacing", 1.5)],
     "Verbal cues: minimal encouragers ('mm-hmm', 'I see', 'go on'); paraphrasing or restating what the client said; reflecting feelings ('you sound frustrated'); open-ended and clarifying questions; summarising; brief affirmations and validation; using the client's own key words; a warm, calm tone."),
    (f"Part II 2. {CTX2} c) What are the advantages of active listening in a counselling session?", 2,
     [("Builds trust, rapport and the therapeutic alliance; client feels heard, respected and understood", 0.5),
      ("Encourages the client to open up and explore feelings; helps clarify problems and gather accurate information", 0.5),
      ("Reduces misunderstanding; helps accurate assessment and appropriate interventions", 0.5),
      ("Empowers the client to find own solutions, reduces emotional distress, models good communication, improves engagement and outcomes", 0.5)],
     "Active listening builds trust, rapport and a strong therapeutic alliance because the client feels heard, respected and understood. It encourages the client to open up and explore thoughts and feelings more deeply, and helps the counsellor gather accurate information and clarify the real problem, so misunderstandings are reduced and the assessment and interventions are appropriate. Being listened to itself relieves emotional distress, empowers the client to find his or her own solutions, models good communication, and improves engagement in counselling and its outcome."),
    (f"Part II 3. {CTX3} a) What is craving?", 1,
     [("A strong, intense desire or urge to use a substance, often triggered by cues, which can lead to relapse", 1)],
     "Craving is a strong, often intense subjective desire or urge to use a substance (or carry out an addictive behaviour). It is often set off by internal or external cues (triggers) and is a major cause of relapse."),
    (f"Part II 3. {CTX3} b) What is relapse?", 1,
     [("Return to substance use (to the previous pattern of use) after a period of abstinence or recovery; distinguished from a brief lapse/ slip", 1)],
     "Relapse is a return to substance use - usually to the previous problematic pattern of use - after a period of abstinence or recovery. A single, brief use is often called a lapse or slip; relapse is regarded as a process (emotional, mental and physical stages) rather than a single event."),
    (f"Part II 3. {CTX3} c) What are the external relapse triggers?", 3,
     [("People: friends/ drinking or using companions, dealers, family conflict, peer pressure", 0.75),
      ("Places: bars, places where substances were used or bought, parties, festivals/ celebrations", 0.75),
      ("Things/ cues: sight or smell of the substance, paraphernalia, advertisements, money/ payday", 0.75),
      ("Situations/ events: social gatherings, stressful life events (job loss, arguments, bereavement), certain times of day, holidays", 0.75)],
     "External triggers are cues in the environment that bring on thoughts of using or craving. People: old drinking or drug-using friends, dealers, people one argues with, peer pressure. Places: bars, places where the person used to drink or buy drugs, parties, festivals and celebrations (in Bhutan, tshechus and gatherings where alcohol is offered). Things: the sight or smell of the substance, drug paraphernalia, advertisements, having cash or receiving pay. Situations and events: social occasions, conflicts at home or work, job loss or bereavement, boredom and free time, holidays, certain times of day linked with using. Relapse prevention teaches patients to identify, avoid or plan for these triggers."),
    (f"Part II 4. {CTX4} a) List down the opioids?", 1,
     [("Any of: morphine, codeine, heroin (diacetylmorphine), opium, pethidine, fentanyl, tramadol, methadone, buprenorphine, oxycodone, hydrocodone (dextropropoxyphene)", 1)],
     "Opioids include natural opiates (opium, morphine, codeine), semi-synthetic opioids (heroin/ diacetylmorphine, oxycodone, hydrocodone, buprenorphine) and synthetic opioids (pethidine, methadone, fentanyl, tramadol, dextropropoxyphene)."),
    (f"Part II 4. {CTX4} b) What are the withdrawal features of opioids?", 1,
     [("Any of: craving, restlessness, anxiety, dysphoria; yawning, lacrimation, rhinorrhoea, sweating, piloerection (goose flesh), dilated pupils; muscle and bone aches; abdominal cramps, nausea, vomiting, diarrhoea; insomnia; tachycardia", 1)],
     "Opioid withdrawal produces craving, restlessness, anxiety, irritability and dysphoria; yawning, watery eyes (lacrimation), runny nose, sweating, goose flesh (piloerection) and dilated pupils; muscle and bone aches; abdominal cramps, nausea, vomiting and diarrhoea; insomnia, raised pulse and blood pressure. It is very unpleasant but rarely life-threatening in healthy adults."),
    (f"Part II 4. {CTX4} c) How do opioids affect brain?", 3,
     [("Bind to mu (and kappa, delta) opioid receptors in the brain and spinal cord, mimicking endorphins: pain relief, sedation", 0.75),
      ("Reward: release dopamine in the mesolimbic pathway (VTA to nucleus accumbens) causing euphoria and reinforcement - basis of addiction", 0.75),
      ("Brainstem: depress breathing (respiratory depression - cause of overdose death), cough reflex, cause pinpoint pupils and nausea", 0.75),
      ("Long-term: tolerance, physical dependence and withdrawal, changes in reward/ stress circuits and prefrontal control causing craving and compulsive use; hypoxic brain damage after overdose; impaired judgement and mood", 0.75)],
     "Opioids bind to opioid receptors (mainly mu, also kappa and delta) in the brain and spinal cord, mimicking the body's endorphins; this relieves pain and causes sedation and drowsiness. In the reward system they indirectly increase dopamine release in the mesolimbic pathway (ventral tegmental area to nucleus accumbens), producing euphoria and strongly reinforcing further use. In the brainstem they depress the breathing centre (respiratory depression, the cause of death in overdose), suppress cough and cause pinpoint pupils and nausea. With repeated use the brain adapts: tolerance develops, physical dependence and withdrawal appear when use stops, and lasting changes in the reward and stress circuits and weaker prefrontal (decision-making) control cause craving and compulsive use; mood, memory and judgement are affected, and an overdose can cause hypoxic brain damage."),
]
for i, (s, mk, kp, mod) in enumerate(P2):
    Q.append(dict(key=f"S{i + 1}", real=True, type="short_answer", marks=mk, topic=T, group=f"me-technical-3-{GROUP_TAG}-part2", pos=i + 1,
                  stem=f"{s} ({mk} marks)", key_points=kp, model=mod))
PROFILE1 = """Case I, patient's profile 1. The client is a 55-year-old male, divorced, living alone, admitted to hospital in a near comatose condition yesterday because of an overdose approximately thirty tablet Diazepam combined with alcohol intoxication. The client was given supportive care and is alert at the present time.

A heavy drinker, he has been unemployed from his work for past three months because of his drinking. He acknowledges feeling increasingly depressed since being fired, and for the past two weeks has had insomnia, anorexia, and a ten kg weight loss. He indicates he wanted to die, had been thinking of suicide for the past week, planned the overdose, but had to "get drunk" because "I didn't have the guts to kill myself". He is unhappy that the attempt failed and states that, "nobody can help me" and he sees no way to help himself. He denies having any close relationships or caring how others would feel if he dies by suicide. He views death as a "relief." His use of alcohol has increased considerably in the past month. He denies having any hobbies or activities but "just drinking".

He has a history of admission in a hospital in the past for few weeks following suicide attempt after his first wife left him."""
PROFILE2 = """Case I, patient's profile 2. Taupo started to be unwell at the age of 25 years. He was living with his partner and had a young son. He initially became more irritable, argumentative, and more unpredictable; eventually the relationship ended and he moved out. He began to drift socially and at work.
Taupo became increasingly preoccupied that he was the victim of a conspiracy that seemed to involve one of his neighbours. Over a period of months, Taupo became increasingly concerned that the neighbour was playing tricks on him - sending him messages and talking to him through the walls that separated their homes. Taupo did not know who to turn to, and eventually he brought a knife for protection. One night, Taupo decided to confront the neighbour. He was arrested shortly afterwards.
After collecting, presenting history and performing a mental status examination, Taupo was diagnosed with schizophrenia and he was admitted for treatment."""
CASE2 = """Case II. Dorji is a 66-year-old man whose wife has encouraged him to seek treatment. He has never been in therapy before, and has no history of depression or anxiety. However, he has become preoccupied with obtaining alcohol and obsessed with his need to drink. His alcohol use has recently been getting in the way of his marriage, and interfering with his newly-retired life.

He has been drinking considerable amount of alcohol over the last year. Currently, he consumes approximately 10-16 pegs of whiskey per day, however, it "doesn't give him the same booze as it used to." He reports experiencing "the shakes" and other withdrawal symptoms if he skips a day without drinking. He has also fallen twice while intoxicated, causing bruises both times and hit his head on one of the occasions. He gets argumentative and irritable when he drinks, though he does not always remember these incidents.

Dorji admits that his wife is his biggest motivation to decrease his alcohol use."""
B = [
    (PROFILE1 + """
a) Identify the suicide risk factors stated in the case scenario. (4 marks)
b) List down the components of safety plan and facilitate the client in developing "safety plan". (6 marks)""",
     [("a) Male, 55 (middle/ older age); divorced, living alone, no close relationships (isolation); unemployed/ recent job loss", 1),
      ("a) Depression with insomnia, anorexia, weight loss; hopelessness ('nobody can help me'), sees death as relief, regrets survival", 1),
      ("a) Planned, serious attempt (overdose of ~30 diazepam with alcohol, near coma), suicidal ideation for a week; previous suicide attempt and admission", 1),
      ("a) Heavy and increasing alcohol use (disinhibition 'to get the guts'), access to means (benzodiazepines); no hobbies/ protective factors", 1),
      ("b) Components (Stanley-Brown): warning signs; internal coping strategies; people/ social settings for distraction; people to ask for help; professionals/ crisis services and helplines; making the environment safe (means restriction); reasons for living", 3.5),
      ("b) Facilitation: collaborative, in his own words, built after rapport and risk assessment; identify his triggers (drinking, loneliness, thoughts of job loss); coping without alcohol; identify at least one contact; give crisis numbers; remove pills/ alcohol; written copy, review with him, follow-up", 2.5)],
     """a) Suicide risk factors in this case: male, 55 years old; divorced, living alone and socially isolated with no close relationships; recently lost his job (unemployed for three months) because of drinking; heavy and increasing alcohol use (and alcohol used to overcome his inhibition); depressive illness with insomnia, anorexia and 10 kg weight loss; hopelessness ("nobody can help me", sees no way to help himself) and seeing death as a "relief"; a planned, highly lethal recent attempt (overdose of about 30 diazepam tablets with alcohol, near comatose) after a week of suicidal ideation; regret that the attempt failed; lack of concern for how others would feel; no hobbies or protective activities; access to means (benzodiazepines); and a previous suicide attempt with hospital admission after his first wife left him (previous attempt is the strongest predictor).
b) Components of a safety plan (Stanley and Brown): (1) recognising personal warning signs and triggers (thoughts, moods, situations); (2) internal coping strategies he can use alone (walking, breathing, prayer, distraction); (3) people and social settings that provide distraction; (4) family members or friends he can ask for help; (5) professionals and agencies to contact in a crisis - counsellor, hospital, emergency number and helpline; (6) making the environment safe - restricting access to means; and (7) his reasons for living.
Facilitating it with him: after building rapport and assessing risk, explain the purpose of the plan and develop it together, written in his own words. Explore what happened before the overdose to identify his warning signs (loneliness, drinking, thoughts about the job loss, insomnia). Help him list coping activities that do not involve alcohol. Because he says he has no close relationships, explore carefully for any relative, neighbour, former colleague, monk or community member he could contact, and link him to peer or support groups. Give him the counsellor's, hospital's and crisis helpline numbers. Agree on removing stockpiled pills and alcohol from his home (involve a relative if possible) and on treatment for alcohol dependence and depression. Explore reasons for living, however small. Give him a copy, check that he believes he can use it, and arrange early follow-up and review of the plan."""),
    (PROFILE1 + """
After safety plan is developed, what are the next steps? Explain each step. (10 marks)""",
     [("Treat the underlying conditions: refer to psychiatrist - treatment of depression (antidepressant, careful prescribing, limited quantities) and of alcohol dependence (supervised detoxification, relapse prevention)", 2),
      ("Ongoing risk assessment and monitoring (inpatient observation while risk is high; reassess before discharge; plan level of care)", 2),
      ("Psychological interventions: counselling/ CBT for suicide prevention and depression, problem-solving, hopelessness, motivational interviewing for alcohol", 2),
      ("Social support and problem-solving: build a support network, involve family/ community, peer/ support groups (AA), help with unemployment, income, housing, activities", 2),
      ("Discharge planning and follow-up: early follow-up (within days of discharge - highest-risk period), continuity of care, review safety plan, crisis contacts, documentation and team communication", 2)],
     """After the safety plan, the next steps are:
1. Treat the underlying conditions: refer him to the psychiatrist for treatment of his depression (an antidepressant prescribed in limited amounts, as he has overdosed) and of alcohol dependence - medically supervised detoxification (he is drinking heavily and may withdraw), then relapse-prevention support.
2. Continue risk assessment and monitoring: his risk remains high, so keep him under appropriate observation in hospital, reassess suicide risk regularly and before any leave or discharge, and decide the level of care (inpatient, close outpatient follow-up).
3. Psychological interventions: individual counselling or CBT focused on suicide prevention, hopelessness and depression; problem-solving therapy for his job loss and isolation; motivational interviewing and relapse prevention for alcohol; behavioural activation (rebuilding activities other than drinking).
4. Strengthen social support and address problems: with his consent contact any family or friends, link him to community and peer support groups (such as Alcoholics Anonymous), and help with practical problems - employment, income, housing and meaningful activities - through social services.
5. Discharge planning and follow-up: make a clear discharge plan, give an early follow-up appointment within the first week after discharge (the period of highest risk), ensure continuity of care with the health centre and team, review and update the safety plan at each visit, keep crisis contacts available, and document and share the plan with the team."""),
    (PROFILE2 + """
a) List down the positive and negative symptoms of schizophrenia? (4 marks)
b) What observations on mental status exam indicate schizophrenia? (6 marks)""",
     [("a) Positive: delusions (persecution, reference, control), hallucinations (especially third-person/ commenting auditory), disorganised speech/ thought disorder, disorganised or catatonic behaviour, thought insertion/ withdrawal/ broadcasting", 2),
      ("a) Negative: blunted/ flat affect, alogia (poverty of speech), avolition (lack of motivation), anhedonia, asociality (social withdrawal); also attention deficits", 2),
      ("b) Appearance/ behaviour: self-neglect, guarded, suspicious, hostile or agitated, odd mannerisms, responding to voices (listening, muttering); speech: may be disorganised", 1.5),
      ("b) Mood/ affect: blunted, flat or incongruent affect; irritability", 1),
      ("b) Thought: persecutory delusions (conspiracy by neighbour), delusions of reference ('sending him messages'); formal thought disorder (loosening of associations, derailment)", 1.5),
      ("b) Perception: auditory hallucinations ('talking to him through the walls'); cognition usually clear (oriented); insight poor/ absent; judgement impaired (bought a knife, confronted neighbour)", 2)],
     """a) Positive symptoms (features added to normal experience): delusions (persecutory, reference, control, grandiose), hallucinations - especially auditory voices talking to or about the person, disorganised speech (formal thought disorder), disorganised or catatonic behaviour, and passivity phenomena (thought insertion, withdrawal, broadcasting). Negative symptoms (loss of normal function): blunted or flat affect, alogia (poverty of speech), avolition (lack of motivation and drive), anhedonia (loss of pleasure) and asociality (social withdrawal).
b) Observations on the MSE that indicate schizophrenia in Taupo: appearance and behaviour - possibly self-neglected, guarded, suspicious or hostile, restless or agitated, and seen to be listening or responding to voices; speech may be disorganised. Mood and affect - irritable, with blunted, flat or incongruent affect. Thought content - fixed persecutory delusions (a conspiracy involving his neighbour, the neighbour playing tricks on him) and delusions of reference (the neighbour sending him messages). Thought form - loosening of associations, derailment or vagueness. Perception - auditory hallucinations (the neighbour talking to him through the walls). Cognition - usually alert and oriented with clear consciousness (which separates it from delirium). Insight - poor or absent (he believes the experiences are real and did not see himself as ill). Judgement - impaired (bought a knife and confronted the neighbour), which also indicates risk to others."""),
    (PROFILE2 + """
Describe the components of a mental status examination? (10 marks)""",
     [("Appearance and behaviour: grooming, dress, hygiene, posture, eye contact, rapport, psychomotor activity, abnormal movements", 1.5),
      ("Speech: rate, volume, tone, quantity, fluency, coherence", 1),
      ("Mood (subjective) and affect (objective: range, intensity, appropriateness, congruence)", 1.5),
      ("Thought: form/ process (flight of ideas, loosening of associations, circumstantiality) and content (delusions, obsessions, preoccupations, suicidal/ homicidal ideas)", 2),
      ("Perception: hallucinations, illusions, depersonalisation/ derealisation", 1),
      ("Cognition: consciousness, orientation (time, place, person), attention and concentration, memory (immediate, recent, remote), intelligence/ abstract thinking", 2),
      ("Insight and judgement (and risk)", 1)],
     """The mental status examination (MSE) is a structured description of the patient's mental state at the time of the interview. Its components are:
1. Appearance and behaviour: general appearance, grooming, dress and hygiene, build, posture, eye contact, attitude and rapport (cooperative, guarded, hostile), psychomotor activity (agitation, retardation), abnormal movements and mannerisms.
2. Speech: rate, volume, tone, quantity (pressured, poverty of speech), fluency and coherence.
3. Mood and affect: mood is the sustained emotional state the patient reports (in his own words); affect is the observed emotional expression - its range, intensity, stability, appropriateness and congruence with mood.
4. Thought: form or process (logical and goal-directed, or flight of ideas, loosening of associations, tangentiality, circumstantiality, thought block) and content (delusions, obsessions, overvalued ideas, preoccupations, phobias, suicidal or homicidal ideas).
5. Perception: hallucinations (auditory, visual, tactile and others), illusions, depersonalisation and derealisation.
6. Cognition: level of consciousness, orientation to time, place and person, attention and concentration (serial sevens), memory (immediate, recent, remote), general knowledge, intelligence and abstract thinking.
7. Insight: the patient's awareness that he is ill and needs treatment (graded from complete denial to full insight).
8. Judgement: the ability to make sound decisions about his situation (personal and test judgement).
Risk (to self and others) is usually recorded with the MSE."""),
    (CASE2 + """
a) Write down the diagnostic criteria for alcohol use disorder. (4 marks)
b) List down and explain the consequences of alcohol use disorder on 5 domains. (6 marks)""",
     [("a) DSM-5: problematic pattern causing distress/ impairment, at least 2 of 11 within 12 months; severity mild 2-3, moderate 4-5, severe 6+", 1),
      ("a) Impaired control: larger amounts/ longer than intended; wish or failed efforts to cut down; much time spent; craving", 1),
      ("a) Social impairment: failure in major role obligations; continued use despite social/ interpersonal problems; giving up activities", 1),
      ("a) Risky use: use in physically hazardous situations; continued use despite physical/ psychological problems; pharmacological: tolerance, withdrawal", 1),
      ("b) Physical: liver disease, gastritis/ pancreatitis, injuries and falls/ head injury, Wernicke-Korsakoff, cardiovascular, cancers", 1.2),
      ("b) Psychological/ mental: depression, anxiety, suicide, blackouts, cognitive impairment, psychosis", 1.2),
      ("b) Family/ relationships: marital conflict, violence, neglect, divorce (Dorji's marriage)", 1.2),
      ("b) Social/ occupational: loss of work and roles, poor retirement activity, isolation, stigma", 1.2),
      ("b) Financial and legal: money spent on alcohol, debts; drink-driving, accidents, fights, crime", 1.2)],
     """a) Alcohol use disorder (DSM-5) is a problematic pattern of alcohol use causing clinically significant impairment or distress, shown by at least two of the following within a 12-month period: (1) drinking larger amounts or for longer than intended; (2) persistent desire or unsuccessful efforts to cut down; (3) a great deal of time spent obtaining, using or recovering from alcohol; (4) craving; (5) failure to fulfil major obligations at work, school or home; (6) continued use despite persistent social or interpersonal problems; (7) giving up important social, work or recreational activities; (8) recurrent use in physically hazardous situations; (9) continued use despite knowing it causes or worsens a physical or psychological problem; (10) tolerance; (11) withdrawal. Severity: mild 2-3 criteria, moderate 4-5, severe 6 or more. Dorji shows preoccupation and craving, tolerance ("doesn't give the same booze"), withdrawal ("the shakes"), hazardous use (falls, head injury), marital problems and interference with his life - severe alcohol use disorder. (ICD-11 alcohol dependence: impaired control, increasing priority of alcohol over other activities, and physiological features - tolerance and withdrawal.)
b) Consequences in five domains: (1) Physical health - liver disease (fatty liver, hepatitis, cirrhosis), gastritis and pancreatitis, high blood pressure and heart disease, cancers, falls and head injury (as in Dorji), withdrawal fits and delirium tremens, Wernicke-Korsakoff syndrome. (2) Psychological - depression, anxiety, suicide risk, blackouts and memory loss, cognitive decline, alcohol-induced psychosis, irritability and aggression. (3) Family and relationships - marital conflict, domestic violence, neglect of the family, separation or divorce; Dorji's drinking already harms his marriage. (4) Social and occupational - poor work performance or job loss, loss of social roles and activities (his retired life), isolation and stigma. (5) Financial and legal - money spent on alcohol and debts, accidents, drink-driving, fights and other offences."""),
    (CASE2 + """
Explain the components of Brief Intervention in relation to alcohol use disorder. (10 marks)""",
     [("Brief intervention: short (5-30 min, 1-4 sessions), structured, motivational, after screening (AUDIT); SBIRT", 1),
      ("FRAMES - Feedback: personalised feedback on his drinking and its harms (AUDIT score, falls, marriage)", 1.5),
      ("Responsibility: change is his own choice and responsibility", 1.5),
      ("Advice: clear advice to cut down/ stop; for dependence (withdrawal) advise abstinence with supervised detoxification", 1.5),
      ("Menu: options for change (detox, treatment, goals, support groups, strategies)", 1.5),
      ("Empathy: warm, non-judgemental, reflective listening style", 1.5),
      ("Self-efficacy: build confidence and optimism that he can change; use his motivation (wife); follow-up/ referral to treatment", 1.5)],
     """A brief intervention is a short, structured, client-centred counselling intervention (usually 5-30 minutes, in one to four sessions) given after screening (for example with the AUDIT) to motivate a person to reduce or stop harmful drinking; for a person with dependence like Dorji it is used to motivate him to accept referral for treatment (screening, brief intervention and referral to treatment - SBIRT). Its components are summarised as FRAMES:
Feedback - give personalised feedback about his drinking and its harms compared with safe limits: his screening score, tolerance, withdrawal ("the shakes"), falls and head injury, blackouts and the effect on his marriage and retirement.
Responsibility - emphasise that the decision to change is his own and that he is responsible for it.
Advice - give clear, non-judgemental advice to change; because he has withdrawal symptoms, advise stopping completely with medically supervised detoxification rather than cutting down alone.
Menu - offer a menu of options: detoxification, outpatient counselling, medicines to prevent relapse, support groups, setting goals and strategies such as avoiding triggers and finding new retirement activities.
Empathy - use a warm, empathic, reflective listening style that avoids confrontation and labels.
Self-efficacy - support his belief that he can change, build on his strengths and his main motivation (his wife), and arrange follow-up or referral."""),
    (CASE2 + """
By tailoring the interventions based on the patient's level of readiness to change, counselors address their needs, instead of rushing to find the solution. How do counselors help patients to move from precontemplation to contemplation stage and contemplation to preparation stage? (10 marks)""",
     [("Precontemplation features: not considering change, unaware/ denial, defensive", 1),
      ("Precontemplation to contemplation: build rapport, empathy, no confrontation or labelling; raise awareness/ doubt - personalised feedback and information about risks; explore concerns of others; develop discrepancy; consciousness raising and dramatic relief; leave the door open", 4),
      ("Contemplation features: aware of problem but ambivalent", 1),
      ("Contemplation to preparation: explore and resolve ambivalence - decisional balance (pros/ cons), elicit and reinforce change talk, develop discrepancy with values/ goals (wife, retirement), self re-evaluation, build self-efficacy, menu of options, small steps, set a quit date/ change plan, commitment", 4)],
     """Prochaska and DiClemente's stages-of-change model guides the counsellor to match interventions to readiness.
Precontemplation to contemplation: in precontemplation the person is not thinking about change and may be unaware of, or deny, the problem. The counsellor builds a trusting, empathic relationship and avoids arguing, lecturing or labelling (which increase resistance). The aim is to raise awareness and doubt: give personalised, non-judgemental feedback and information about the effects of drinking (screening results, health and relationship harms), ask what others close to him have noticed (his wife's concerns), help him notice the gap between his drinking and his own values and goals (develop discrepancy), use consciousness raising and emotional arousal about the risks, roll with resistance, and respect his autonomy while leaving the door open for later discussion.
Contemplation to preparation: in contemplation the person is aware of the problem but ambivalent. The counsellor explores and resolves ambivalence with a decisional balance (the good and less good things about drinking and about change), elicits and reinforces change talk with open questions and reflections, highlights discrepancy with what matters to him (his marriage and a healthy retirement), encourages self re-evaluation, builds self-efficacy by recalling past successes and strengths, offers a menu of options, and helps him take small steps - setting a goal and a quit date, planning detoxification and support - so that he commits to a concrete change plan (preparation)."""),
]
for i, (s, kp, mod) in enumerate(B):
    Q.append(dict(key=f"B{i + 1}", real=True, type="long_answer", marks=10, topic=T, stem=f"Section B, question {i + 1}. " + s, key_points=kp, model=mod))
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 1, "marks_each": 20, "answer_any": None},
    {"title": "Section B: Five compulsory questions", "type": "long_answer", "count": 5, "marks_each": 10, "answer_any": None},
]
