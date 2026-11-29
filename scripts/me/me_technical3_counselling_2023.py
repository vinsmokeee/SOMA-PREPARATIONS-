"""ME Technical Paper III (Subject Specialisation Paper), Clinical Counselling, BCSE 2023 - real paper (PDF sent by the founder, 29 Nov 2026).
Same layout as the 2025 paper (the latest): Section A Part I 30 MCQ; Part II short questions (20 marks, one set; the 2023
paper's four questions with parts a) and b) are kept as eight items in that set); Section B five compulsory questions x 10.
Section B sub-questions numbered 1, 2, ... are shown as a), b), c).
Replaced by new MCQs (marked new): 2 (duration of panic attacks - sources differ, so two options can be read as false),
4 (next step with an agitated patient - sources differ), 6 (age of night-time bladder control - sources give 4 or 5 years),
10 (substances in Bhutan's urine drug test kit - could not be confirmed), 23 (therapist self-disclosure - sources differ).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Clinical Counselling): BCSE 2023, batch 1"
GROUP_TAG = "counsel2023"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "clinical-counselling"
ADDS_TO_PAPER = True  # 2025 is the latest Clinical Counselling paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2023 Main Examination, Technical Paper III, Clinical Counselling", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Clinical Counselling"

MCQ = r"""[
{
"n": 1,
"stem": "What is the most crucial factor for producing positive therapeutic outcomes in psychotherapy?",
"opts": [
"Biopsychosocial formulation",
"Assessment",
"Therapeutic alliance",
"Therapeutic strategies"
]
},
{
"n": 2,
"stem": "Which of the following is FALSE regarding panic attack?",
"opts": [
"Attacks may last from minutes to hours",
"They fear that they will die during the attack",
"It does not increase life time risk for suicide",
"They often go to the emergency departments to seek reassurances"
]
},
{
"n": 3,
"stem": "What does the term cognitive triad refer to",
"opts": [
"depression, anxiety, and mania.",
"negativity in views of the self, personal world, and future.",
"the thalamus, cingulate gyrus, and hippocampus.",
"perception, thought, and action."
]
},
{
"n": 4,
"stem": "During assessment of a psychiatric patient, the patient is starting to become agitated. What is the next best step?",
"opts": [
"Leave the room immediately",
"Call security",
"Find out reasons for agitation",
"Explain the patient to come next time when he is not agitated"
]
},
{
"n": 5,
"stem": "The risk for suicide is predicted to be highest among which of the following patients?",
"opts": [
"A patient with moderate depression",
"A patient with alcohol use disorder",
"A patient with past history of suicidal attempt",
"A patient with family history of suicide"
]
},
{
"n": 6,
"stem": "The control of nighttime urination is usually complete by the age of",
"opts": [
"2 years",
"3 years",
"4 years",
"5 years"
]
},
{
"n": 7,
"stem": "During a psychotherapy session, the patient says “It’s been so hard for me. I was very scared to go back after the trauma I had been through. I feel a bit guilty though. It was just so traumatic.” The therapist responds by saying “Anyone would be frightened and approach going back with some unease in your situation.” What technique did the therapist use?",
"opts": [
"Normalizing",
"Sustaining comment",
"Praise",
"Reassurance"
]
},
{
"n": 8,
"stem": "According to the standard DBT approach, which of the following skills should be taught to patients first and regularly practiced in order to facilitate learning of other skills?",
"opts": [
"Emotion regulation",
"Interpersonal effectiveness",
"Mindfulness",
"Distress tolerance"
]
},
{
"n": 9,
"stem": "A type of psychotherapy in which the therapeutic focus is on the patient’s current social functioning, patients are taught to realistically evaluate their interactions with others and the therapist offers direct advice and aids the patient in making decisions, while clarifying areas of conflict without any attention being given to transference issues, is called:",
"opts": [
"psychoeducation",
"cognitive behavioral therapy",
"interpersonal psychotherapy",
"supportive psychotherapy"
]
},
{
"n": 10,
"stem": "Which of the following substances is not detected in the routine urine drug test in the drug test kit presently available in Bhutan?",
"opts": [
"SP Plus",
"Nitrosun",
"Tramadol",
"Dendrites"
]
},
{
"n": 11,
"stem": "A 16-year-old boy has been referred from school by the school counselor with problems of substance abuse to you. The next best step that you would take is",
"opts": [
"refer the boy to a rehab",
"assessment",
"call the parents",
"discuss the long-term plan regarding his substance abuse"
]
},
{
"n": 12,
"stem": "Which one of the following is NOT a technique used in Motivational Interview?",
"opts": [
"Open ended questions",
"Avoid arguments",
"Reflection",
"Summarizing"
]
},
{
"n": 13,
"stem": "The concept of “theory of mind” is closely related to which of the following psychiatric disorders?",
"opts": [
"Autism and ADHD",
"Autism and Mood disorders",
"Autism and Schizophrenia",
"Autism and OCD"
]
},
{
"n": 14,
"stem": "During an assessment of alcohol use disorder patient, the patient tells his counselor that he drinks alcohol mainly to relive himself from his work stress and to ease his exhaustion. Further, he added that alcohol is available everywhere and it is culturally appropriate to drink during the gatherings. The patient is most probably exhibiting which of the following defense mechanism?",
"opts": [
"Regression",
"Repression",
"Rationalization",
"Reaction formation"
]
},
{
"n": 15,
"stem": "Which of the following is the CORRECT sequence in the Maslow’s hierarchy of needs?",
"opts": [
"Biological------belongingness------safety-------esteem-----self actualization",
"Biological------safety------ esteem ------- belongingness -----self actualization",
"Biological------esteem------safety-------belongingness-----self actualization",
"Biological------safety------ belongingness -------esteem-----self actualization"
]
},
{
"n": 16,
"stem": "A patient tells her therapist “My boyfriend yelled at me in the store yesterday again. I don’t know what to do. I wanted to yell back at him.” What would be an inappropriate response by the therapist?",
"opts": [
"\"Can you identify the emotional conflict that was happening in you at that time?\"",
"\"If that happens again you should say enough is enough and find another boyfriend.\"",
"\"How would you have handled the situation differently?\"",
"\"You need to look out for yourself more than before.\""
]
},
{
"n": 17,
"stem": "A male patient enters psychotherapy because of problems in his relationship with his wife. During the sessions the patient talks about his family of origin, his boss, and his problems at work, but never discusses details about his wife. This is an example of:",
"opts": [
"denial",
"repression",
"transference",
"resistance"
]
},
{
"n": 18,
"stem": "During a psychotherapy session, the therapist asks the patient “How did you first find out that your father had cancer?” The patient starts to cry in the office. What is the next best statement from the therapist?",
"opts": [
"\"Take a deep breath, it will soon pass. I am here for you.\"",
"\"You must feel so terrible inside that your whole world is crashing.\"",
"\"I'm sure this is a difficult time for you, and I'm sure knowing how strong you are you will get past this point soon.\"",
"\"I see that this is a very sensitive subject, and your feelings are quite understandable and normal.\""
]
},
{
"n": 19,
"stem": "According to Freud, which psychosexual stage is associated with a primary erotic focus on the genital area and unconscious fantasies of sexual involvement with the opposite-sex parent?",
"opts": [
"Anal",
"Latency",
"Phallic",
"Genital"
]
},
{
"n": 20,
"stem": "Salivation in response to the smell of dinner represents which element of classical conditioning?",
"opts": [
"Unconditioned response",
"Conditioned stimulus",
"Unconditioned stimulus",
"Conditioned response"
]
},
{
"n": 21,
"stem": "Which of the following is not true about motivational interviewing?",
"opts": [
"It uses partnership, acceptance, evocation, and compassion",
"It relies on a process of focused questioning",
"It is a patient-centered, collaborative approach",
"It elicits change talk in the patient"
]
},
{
"n": 22,
"stem": "Which of the following is characteristic of both interpersonal psychotherapy (IPT) and cognitive- behavioral therapy (CBT)?",
"opts": [
"Has a here and now focus",
"Strives to avoid the use of antidepressants",
"Explores childhood conflicts",
"Is based on interpretation of transference"
]
},
{
"n": 23,
"stem": "During a therapy session a patient asks the therapist where she graduated from. What is the best response by the therapist?",
"opts": [
"Let a moment of silence pass and continue with the therapy session",
"Ask the patient a question to put the focus back on the patient",
"Thank the patient for the question and explain that a therapist cannot reveal personal details such as this",
"Answer the question and ask the patient to reflect on why the question was asked"
]
},
{
"n": 24,
"stem": "Shortly after acute psychological trauma, a crisis therapist can decrease the risk of developing PTSD by doing which of the following?",
"opts": [
"Offer mentalization exercises focused on improving sleep",
"Encourage the patient to describe the event",
"Encourage the patient not to discuss the event for 3 to 4 days",
"Educate the patient about normal reactions to trauma and potential symptoms"
]
},
{
"n": 25,
"stem": "In which year the child care and protection act of Bhutan was enacted by the parliament?",
"opts": [
"2011",
"2013",
"2015",
"2009"
]
},
{
"n": 26,
"stem": "During the initial interview of a couple presenting for therapy it is helpful to point out that the focus of therapy is primarily on the:",
"opts": [
"differences in value systems",
"families of origin",
"social network",
"relationship problem"
]
},
{
"n": 27,
"stem": "Which of the following is not necessarily a risk factor of developing conduct disorder?",
"opts": [
"Punitive parenting",
"Divorce",
"Parental psychopathology",
"Child abuse"
]
},
{
"n": 28,
"stem": "A 12-year-old girl who was sexually abused would present in hospital with which of the following complains?",
"opts": [
"Headache",
"Abdominal pain",
"Social withdrawal",
"All of the above"
]
},
{
"n": 29,
"stem": "Which of the following is not a supportive psychotherapy technique?",
"opts": [
"Adopting a formal tactical style of communicating",
"Focusing on real relationships",
"Maintaining the frame of treatment",
"Being like a good parent"
]
},
{
"n": 30,
"stem": "A 3-year-old child first has a tantrum in a grocery store. The parent bought a piece a candy to placate the child. The tantrums then occurred at home, and the child would continue to escalate until the parent gave the child a piece of candy. You advise the parents not to give the child candy during a tantrum under any circumstances. The most likely course of this behavior is that over time the tantrums will:",
"opts": [
"slowly decrease",
"increase and then decrease",
"continue to increase",
"decrease and then increase"
]
}
]"""
FIX = {14: {"stem": "During an assessment of alcohol use disorder patient, the patient tells his counselor that he drinks alcohol mainly to relieve himself from his work stress and to ease his exhaustion. Further, he added that alcohol is available everywhere and it is culturally appropriate to drink during the gatherings. The patient is most probably exhibiting which of the following defense mechanism?"},
       25: {"stem": "In which year was the Child Care and Protection Act of Bhutan enacted by the parliament?"}}
KEY = {
    1: ("c", "The therapeutic alliance is the strongest common predictor of good outcome."),
    3: ("b", "Beck's cognitive triad: negative views of self, world and future."),
    5: ("c", "A previous suicide attempt is the strongest single predictor of suicide."),
    7: ("a", "Telling the patient that anyone would feel this way is normalising."),
    8: ("c", "Mindfulness is the core DBT skill, taught first and repeated."),
    9: ("c", "IPT: focus on current interpersonal functioning, direct advice and clarifying conflicts, without working on transference."),
    11: ("b", "Assess first before deciding on referral or plans."),
    12: ("b", "Avoiding argument is a principle (rolling with resistance), not one of the OARS techniques."),
    13: ("c", "Theory-of-mind deficits are described in autism and schizophrenia."),
    14: ("c", "Giving acceptable-sounding reasons for behaviour is rationalisation."),
    15: ("d", "Physiological → safety → belonging → esteem → self-actualisation."),
    16: ("b", "Telling her to leave her boyfriend is directive advice-giving - inappropriate."),
    17: ("d", "Avoiding the main topic is resistance."),
    18: ("d", "Acknowledge and validate the emotion without false reassurance."),
    19: ("c", "Phallic stage (Oedipal/ Electra fantasies)."),
    20: ("a", "Food smell naturally causes salivation: an unconditioned response."),
    21: ("b", "MI is guiding and collaborative, not driven by focused interrogation."),
    22: ("a", "Both IPT and CBT focus on the here and now."),
    24: ("d", "Psychoeducation about normal reactions helps; forced debriefing does not."),
    25: ("a", "The Child Care and Protection Act of Bhutan was enacted in 2011."),
    26: ("d", "Couple therapy focuses on the relationship problem."),
    27: ("b", "Divorce alone is not necessarily a risk factor; harsh parenting, abuse and parental psychopathology are."),
    28: ("d", "Abused children may present with headache, abdominal pain or withdrawal."),
    29: ("a", "Supportive therapy uses a conversational, not formal tactical, style."),
    30: ("b", "Extinction burst: tantrums rise at first, then fall."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "A panic attack typically reaches its peak intensity within about", ["10 minutes", "2 hours", "1 day", "1 week"], "a",
            "Panic attacks peak within minutes (about 10) and usually settle within 20-30 minutes."),
    new_mcq(2, T, "When interviewing a patient who is becoming agitated, which seating arrangement is safest for the counsellor?", ["Sitting with the patient between you and the door", "Sitting with clear access to the exit for both", "Standing very close to the patient", "Locking the door to prevent leaving"], "b",
            "Both counsellor and patient should have a clear way out; never block the exit or crowd the patient."),
    new_mcq(3, T, "In DSM-5-TR, enuresis is diagnosed only if the child is at least", ["2 years old", "3 years old", "5 years old", "8 years old"], "c",
            "Enuresis requires a chronological (or developmental) age of at least 5 years."),
    new_mcq(4, T, "Which test detects drugs in urine using antibodies on a rapid strip?", ["Breathalyser", "Immunoassay (rapid test kit)", "Blood alcohol test", "Hair follicle test"], "b",
            "Rapid urine drug test kits are immunoassays; positives are confirmed by laboratory methods such as GC-MS."),
    new_mcq(5, T, "In counselling, an appropriate self-disclosure by the counsellor should mainly", ["serve the client's needs and goals", "help the counsellor feel understood", "be detailed and frequent", "shift the focus to the counsellor"], "a",
            "Self-disclosure is used sparingly and only when it benefits the client."),
]
P2 = [
    ("Part II 1. a) What is a rapport?", 2,
     [("Trusting, harmonious working relationship between counsellor and client based on mutual understanding, respect and empathy", 2)],
     "Rapport is a warm, trusting and harmonious working relationship between the counsellor and the client, built on empathy, respect and mutual understanding, which helps the client feel safe to talk openly."),
    ("Part II 1. b) List 3 verbal and 3 non-verbal cues of a counselor that can enhance rapport building with a patient/client.", 3,
     [("Verbal (any 3): greeting and introduction, open-ended questions, reflection/ paraphrasing, summarising, empathic statements, encouragers ('go on'), validating, appropriate tone", 1.5),
      ("Non-verbal (any 3): eye contact, open relaxed posture, leaning forward, nodding, facial expression/ smile, appropriate distance, attentive silence (SOLER)", 1.5)],
     "Verbal: warm greeting and introduction; open-ended questions; reflecting feelings and paraphrasing; summarising; empathic and validating statements; minimal encouragers ('mm', 'go on'); a calm, gentle tone. Non-verbal (SOLER): sitting squarely, open posture, leaning slightly forward, appropriate eye contact, relaxed manner, nodding, a warm facial expression and comfortable distance."),
    ("Part II 2. a) List 6 points of universal sleep hygiene that you would advise to a patient with sleep onset insomnia.", 3,
     [("Any six (0.5 each): fixed sleep and wake times; bed only for sleep (and sex); get up if not asleep in ~20 min; avoid caffeine/ nicotine/ alcohol in evening; no heavy meals late; regular exercise but not close to bedtime; dark, quiet, cool room; avoid screens before bed; relaxing routine; avoid daytime naps", 3)],
     "Any six: go to bed and wake up at the same time every day; use the bed only for sleep; if not asleep within about 20 minutes, get up and do something relaxing until sleepy; avoid tea, coffee, doma, nicotine and alcohol in the evening; avoid heavy meals late at night; exercise regularly but not just before bedtime; keep the bedroom dark, quiet and comfortable; avoid phones and screens for an hour before bed; follow a relaxing bedtime routine; avoid daytime naps."),
    ("Part II 2. b) What is a biofeedback?", 2,
     [("Technique using instruments to measure and feed back physiological signals (heart rate, muscle tension/ EMG, skin temperature, GSR, EEG) so the person learns voluntary control; used for anxiety, headache, insomnia", 2)],
     "Biofeedback is a technique in which instruments measure body functions such as muscle tension (EMG), heart rate, skin temperature, sweating or brain waves and show them to the person as sounds or images, so the person learns to control them voluntarily - for example to relax in anxiety, tension headache or insomnia."),
    ("Part II 3. a) What is a defense mechanism?", 2,
     [("Unconscious mental process (ego) that protects the person from anxiety/ unacceptable thoughts and feelings by distorting or managing reality", 2)],
     "A defence mechanism is an unconscious mental process used by the ego to protect a person from anxiety, conflict and unacceptable thoughts or feelings, by changing how reality or the feeling is experienced."),
    ("Part II 3. b) List 3 mature and 3 neurotic defense mechanisms.", 3,
     [("Mature (any 3): sublimation, altruism, humour, suppression, anticipation, asceticism", 1.5), ("Neurotic (any 3): repression, displacement, reaction formation, intellectualisation, isolation of affect, rationalisation, undoing, dissociation", 1.5)],
     "Mature: sublimation, altruism, humour, suppression, anticipation. Neurotic: repression, displacement, reaction formation, intellectualisation, isolation of affect, rationalisation, undoing, dissociation."),
    ("Part II 4. a) List 2 disorders characterized by disruption of development of normal attachment behavior in children according to the DSM-5TR.", 2,
     [("Reactive attachment disorder; disinhibited social engagement disorder", 2)],
     "Reactive attachment disorder and disinhibited social engagement disorder."),
    ("Part II 4. b) List 2 clinical features of each.", 3,
     [("RAD: rarely seeks or responds to comfort when distressed, emotionally withdrawn, limited positive affect, unexplained irritability/ sadness/ fearfulness", 1.5),
      ("DSED: overly familiar with strangers, little reticence, wanders off without checking back with caregiver, willing to go off with unfamiliar adults", 1.5)],
     "Reactive attachment disorder: the child rarely seeks or responds to comfort when distressed; is emotionally withdrawn with little positive emotion and episodes of unexplained irritability, sadness or fear. Disinhibited social engagement disorder: the child approaches and interacts with unfamiliar adults without hesitation, is overly familiar (verbally or physically), does not check back with the caregiver, and will go off with a stranger."),
]
for i, (s, mk, kp, mod) in enumerate(P2):
    Q.append(dict(key=f"S{i + 1}", real=True, type="short_answer", marks=mk, topic=T, group="me-technical-3-counsel2023-part2", pos=i + 1,
                  stem=f"{s} ({mk} marks)", key_points=kp, model=mod))
B = [
    ("""A 33-year-old female came to the emergency department with shortness of breath for 20 minutes. She also complaints of palpitations, tingling sensation of limbs, and dizziness for the same duration. She expressed significant fear that she would die and these symptoms are alarms for that. All the physical exam, blood reports, ECG were normal. Her past psychiatric history reveals that she is diagnosed with panic disorder and had been taking medications for the last one year. However, she missed medications for the past 2 weeks.
a) Describe the pathophysiology of symptoms of panic attacks. (3 marks)
b) The next day, she was referred to you by the psychiatrist and you found out that she was not taking medications because her neighbors discouraged her taking the prescribed medications fearing its side effects and that she would become dependent to those medications. As a clinical counsellor, how would you address this issue of poor compliance to treatment? (3 marks)
c) Outline the management of obsessive-compulsive disorder. (4 marks)""",
     [("a) Fear circuit: amygdala hyperactivity, locus coeruleus noradrenaline surge → sympathetic activation (palpitations, tremor); hyperventilation → respiratory alkalosis/ low CO₂ → tingling, dizziness, breathlessness; CO₂ hypersensitivity (false suffocation alarm); serotonin/ GABA dysregulation; catastrophic misinterpretation", 3),
      ("b) Empathic exploration of beliefs; psychoeducation on panic disorder and SSRIs (non-addictive, side effects mostly mild/ temporary); address myths; involve family; shared decision-making; discuss with psychiatrist; reminders, follow-up; MI for ambivalence", 3),
      ("c) OCD: psychoeducation; CBT with exposure and response prevention (first line); SSRIs at higher doses (fluoxetine, sertraline) or clomipramine; augmentation (antipsychotic) for resistant cases; family involvement; treat comorbidity; follow-up", 4)],
     """a) Panic attacks arise from an over-sensitive fear network centred on the amygdala, with connections to the hypothalamus, locus coeruleus and brainstem. A sudden noradrenaline surge from the locus coeruleus activates the sympathetic system - palpitations, sweating, tremor; over-breathing lowers blood CO₂ (respiratory alkalosis), causing tingling, dizziness and breathlessness; a hypersensitive CO₂ 'suffocation alarm' and reduced serotonin and GABA regulation contribute. Cognitively, the person catastrophically misinterprets bodily sensations ('I am dying'), which increases fear in a vicious cycle.
b) Explore her and her neighbours' concerns empathically without judgement; give clear information that panic disorder is a treatable illness and that SSRIs are not addictive, with mostly mild and temporary side effects (benzodiazepines are used only briefly); correct myths; explain the risk of relapse when stopping suddenly; use motivational interviewing for ambivalence; involve a trusted family member; make shared decisions and inform the psychiatrist about side effects; use reminders and regular follow-up; also offer CBT for panic.
c) Assess severity (Y-BOCS), comorbidity and risk; psychoeducation for patient and family; CBT with exposure and response prevention as first-line therapy; SSRIs (fluoxetine, sertraline, fluvoxamine) at higher doses for 8-12 weeks, or clomipramine; for resistant cases, augmentation with low-dose antipsychotics; family work to reduce accommodation; treat depression; regular follow-up and relapse prevention."""),
    ("""36-year-old female was admitted for alcohol detoxification. She also reported symptoms such as low mood, reduced energy and loss of pleasures in previously pleasurable activities. She lost her mother when she was 13-year-old. She is married and has two children. Her husband is a taxi driver. Her husband reported that she is too weak mentally and cannot control her drinking habit.
a) You have been assigned as her case manager in the ward. List what information would you want to know while assessing her. (3 marks)
b) Explain how alcohol use disorder and depression are related. (3 marks)
c) Describe the management for this case. (4 marks)""",
     [("a) Drinking history (onset, quantity, pattern, last drink, withdrawal/ seizures/ DTs, previous detox), consequences; depression details and suicide risk; grief/ trauma; family, marital relationship, children's welfare, domestic violence; finances, work; physical health; other substances; motivation and supports", 3),
      ("b) Bidirectional: alcohol is a depressant and causes/ worsens depression (substance-induced); depression leads to self-medication; shared risk factors (genetics, trauma, early loss); together increase suicide risk and worse outcome; re-assess mood after 2-4 weeks abstinence", 3),
      ("c) Safe detox (benzodiazepine taper, thiamine), monitor withdrawal; assess and treat depression (antidepressant if persists, CBT), suicide risk; MI, relapse prevention, anti-craving drugs; grief work; family/ couple counselling - address husband's stigma; children's welfare; peer support (AA), follow-up and community links", 4)],
     """a) Drinking: age of onset, amount, pattern, type, last drink, withdrawal history (tremors, seizures, delirium), previous treatment and relapses, consequences (health, family, work, legal). Mood: duration and severity of depression, suicidal thoughts or attempts, other psychiatric history. Background: the loss of her mother at 13 and grief or trauma since then, childhood, family history of alcohol or mental illness. Current situation: marital relationship and support, domestic violence, care of the children, finances, work. Physical health and other substance use. Her own view of the problem, motivation to change and supports.
b) The relationship is two-way: heavy drinking is a depressant and can cause or worsen depression (alcohol-induced depressive disorder), while depressed people often drink to cope (self-medication); both share risk factors such as genetics, early loss and trauma, and stress. Together they increase suicide risk and worsen outcome. Mood should be re-assessed after 2-4 weeks of abstinence to see whether an independent depression persists.
c) Medically supervised detoxification with a tapering benzodiazepine, thiamine and vitamins, monitoring for withdrawal; assessment of suicide risk and a safety plan; treat persisting depression with an antidepressant and CBT; motivational interviewing and relapse prevention, with anti-craving medicines if indicated; grief work about her mother's death; family and couple sessions to educate her husband that addiction is an illness, not weakness, and to build support; check the children's welfare; link to peer support groups and follow-up in the community."""),
    ("""A 16-year-old, class XI student was brought to you for evaluation after her teacher discovered that she was cutting her wrist.
a) Describe how you will assess this case. (5 marks)
b) Discuss safety planning in this girl. (5 marks)""",
     [("a) Private, non-judgemental rapport; confidentiality and its limits; history of self-harm (method, frequency, function, triggers, medical care), suicidal intent/ plan/ means, hopelessness; psychiatric conditions (depression, anxiety, trauma, substance, eating); stressors (school, relationships, bullying, abuse, family); protective factors; collateral from parents/ teacher; medical check of wounds; risk formulation", 5),
      ("b) Collaborative written plan: warning signs/ triggers; internal coping strategies; people/ places for distraction; trusted adults to contact; professionals and helplines (crisis numbers); reducing access to means (blades, medicines); involve parents/ school; review regularly; follow-up", 5)],
     """a) See her in private, build rapport and explain confidentiality and its limits (her safety). Ask about the self-harm: when it started, method, frequency, triggers, what it does for her (relief of tension, punishment, communication), medical treatment needed. Assess suicidal thoughts, intent, plans, access to means and hopelessness. Screen for depression, anxiety, trauma or abuse, substance use, eating problems. Explore stressors - exams, relationships, bullying, online problems, family conflict - and protective factors such as supportive people, reasons for living and coping skills. Get information from parents and teacher with her consent, check wounds medically, and form an overall risk assessment.
b) Develop a written safety plan with her: (1) recognise her warning signs and triggers; (2) coping strategies she can use alone (breathing, music, writing, holding ice, exercise); (3) people and places that help distract her; (4) trusted adults she can tell - parents, teacher, school counsellor; (5) professionals and crisis helplines with numbers; (6) make the environment safe - remove blades and medicines with parents' help. Involve the family and school, keep a copy with her, and review it at each follow-up."""),
    ("""Answer the following questions on children and adolescents.
a) Discuss some salient points that needs to be considered during the psychiatric assessment of children and adolescents. (5 marks)
b) What are some of the possible reasons for school refusal in children and adolescents? How would you go about to address them? (5 marks)""",
     [("a) Multiple informants (parents, teachers), see child alone and with parents; developmentally appropriate language, play/ drawing; developmental history; school functioning; family dynamics; confidentiality limits and consent/ assent; child protection/ abuse screening; observation; rating scales; medical causes", 5),
      ("b) Reasons: separation anxiety, social anxiety/ phobia, bullying, depression, learning difficulties, family problems, trauma, rewards of staying home; address: assess cause, early graded return to school, CBT/ exposure, parent training, school collaboration (anti-bullying, academic support), treat comorbidity", 5)],
     """a) Gather information from several sources (parents, teachers, the child); see the child alone as well as with the family; use language suited to the child's age, and play or drawing for young children; take a developmental history (pregnancy, milestones, temperament); assess school performance and peer relationships; understand family dynamics and stressors; explain confidentiality and its limits, get parental consent and the child's assent; screen for abuse and child protection issues; observe behaviour; use rating scales; and rule out medical causes.
b) Reasons: separation anxiety (younger children), social anxiety or specific fears, bullying, depression, learning difficulties or exam stress, family problems (conflict, illness, violence), trauma, conflict with teachers, and rewards at home (TV, games). Address them by assessing the cause carefully; arranging an early, graded return to school; CBT with exposure and coping skills; training parents to be firm and consistent and to remove rewards for staying home; working with the school on bullying, academic support and a safe person; and treating any underlying anxiety or depression."""),
    ("""Kinley is a 24-year-old patient who is diagnosed with schizophrenia.
a) Describe the process and components of psychoeducation that you will do with Kinley's family. (6 marks)
b) Discuss about expressed emotions in schizophrenia. (4 marks)""",
     [("a) Process: engage family, assess their knowledge/ beliefs/ burden, structured sessions, two-way discussion, written material, follow-up; components: nature/ causes of schizophrenia (stress-vulnerability), symptoms, treatment and medication adherence/ side effects, early warning signs of relapse, crisis plan, communication and problem-solving, reducing stigma, caregiver self-care, services", 6),
      ("b) EE: family attitudes of criticism, hostility and emotional over-involvement; high EE predicts relapse; reduce through family interventions/ psychoeducation, communication skills, reducing contact time", 4)],
     """a) Process: build a relationship with the family; assess their knowledge, beliefs (including spiritual explanations), stress and burden; hold structured, interactive sessions in simple language, with written material; encourage questions and practise skills; review at follow-up. Components: what schizophrenia is and the stress-vulnerability model; symptoms; treatment and the importance of regular medication, side effects and depot options; early warning signs of relapse (sleep problems, withdrawal, suspiciousness) and a crisis plan; avoiding alcohol and drugs; communication and problem-solving skills; reducing stigma and supporting rehabilitation, work and social life; caring for the caregivers' own health; and available services.
b) Expressed emotion (EE) describes the emotional climate in the family: critical comments, hostility, and emotional over-involvement (over-protection, self-sacrifice). Patients living with high-EE families relapse much more often than those in low-EE families, especially with many hours of contact. Family interventions - psychoeducation, communication and problem-solving training - lower EE and reduce relapse, together with medication adherence."""),
]
for i, (s, kp, mod) in enumerate(B):
    Q.append(dict(key=f"B{i + 1}", real=True, type="long_answer", marks=10, topic=T, stem=f"Section B, question {i + 1}. " + s, key_points=kp, model=mod))
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 1, "marks_each": 20, "answer_any": None},
    {"title": "Section B: Five compulsory questions", "type": "long_answer", "count": 5, "marks_each": 10, "answer_any": None},
]
