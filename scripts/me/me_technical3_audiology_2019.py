"""ME Technical Paper III (Subject Specialisation Paper), Audiology and Speech Language Pathology, BCSE 2019 - real paper
(PDF sent by the founder; exam held 13 October 2019).
Same layout as 2022 (the latest Audiology paper): 30 MCQs x 1, 4 short answers x 5, two 50-mark cases (answer one), so it
is ADDED to the 2022 pattern (ADDS_TO_PAPER = True).

Re-layout: none needed. MCQ 21 is one of three MCQs (19-21) that share a case and an audiogram: the shared text is put in its
stem and the audiogram is cropped from the paper (public/papers/me/tech3-aud-2019-audiogram.png; the patient's name and
the hospital header are cropped out).

Replaced by new MCQs (marked new): 1 (child with velopharyngeal incompetence AND a mild conductive loss - palatal lift and
a hearing aid are both defensible 'assistive devices'), 15 (provisional diagnosis: c 'consequent to ASD' and d 'consequent
to (?) ASD' - a speech therapist's provisional label would usually be '?ASD': two defensible answers), 16 (immediate advice:
paediatrician, psychologist or starting speech therapy are all defensible), 18 (word recognition at 40 dB SL - no hearing
status given, so no option is clearly 'most likely'), 19 (recommendation: 'refer back to ENT' alone or 'IEP and ENT' are
both defensible for a minimal-mild conductive loss), 20 ('minimal to mild' and 'mild to minimal' conductive loss describe
the same audiogram: two answers).
MCQ 10 (noise-induced hearing loss, 4 kHz notch) is kept: the 2020 version of this question is garbled and was replaced
there, so this is the only clean copy.

Repeats left out (already in a newer Audiology paper; recorded as appearances on the newer question):
- MCQ 3 (Broca's area = Brodmann 44 and 45) = 2022 MCQ 5.
- MCQ 6 (sound energy converted to electrical impulses) = 2020 MCQ 7 (the 2019 options also lack the correct answer,
  hair cells, which 2020 corrected).
- MCQ 7 (masking in pure tone audiometry) = 2020 MCQ 6.
- MCQ 8 (bone conduction elevation at 2 kHz; 2019 says 'genetic hearing loss', 2020 corrected it to otosclerosis) = 2020 MCQ 8.
- MCQ 12 (primary auditory cortex 41, 42) = 2020 MCQ 12.
- MCQs 22-27 (bilateral atresia at 6 months; sensitivity; amplification with chronic drainage; paracusis of Willis; colour
  of vocal cords; cranial nerve of vocal cord movement) = 2020 MCQs 23-28.
- Short answer 2 (Eustachian tube dysfunction) = 2021 short answer 1.
- Short answer 3 (consonants by place and manner) = 2021 short answer 2.
- Short answer 4 (middle ear conditions from the graph) = 2021 short answer 3.
- Case I questions 1-5 (singer with nodules; worker with tinnitus; hearing aid review; 30-month-old with no verbal speech;
  medico-legal functional loss) = 2021 Case I questions 1, 2, 3, 2021 Case II questions 4, 5 (and 2022 Case II question 5).
- Case II questions 1-4 (laryngectomy; stuttering in Dzongkha; NICU baby; learning difficulty with mild autism) = 2021 Case I
  questions 4, 5 and 2021 Case II questions 1, 2.
- Case II question 5 (11-year-old with repaired cleft lip and palate, articulation) = 2020 Case II question 5.
So this module has 30 MCQs (13 real, 17 new), only 1 short answer and no case study (every 2019 case question is loaded
with a newer year).

Answer keys and model answers were written by Claude: an audiologist / speech-language pathologist must check them before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Audiology and Speech Language Pathology): BCSE 2019, batch 1"
GROUP_TAG = "aud2019"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "audiology"
ADDS_TO_PAPER = True  # 2022 is the latest Audiology paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2019 Main Examination, Technical Paper III, Audiology and Speech Language Pathology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Audiology and Speech Language Pathology"
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]
UNCERTAIN = []
REPEATS = [
    ("area number responsible for motor speech function is", "2022", "2019 MCQ 3"),
    ("Sound energy is converted to electrical impulses at", "2020", "2019 MCQ 6"),
    ("Masking in pure tone audiometry test is done in order to", "2020", "2019 MCQ 7"),
    ("In otosclerosis, hearing loss audiogram shows bone conduction elevation at", "2020", "2019 MCQ 8"),
    ("Primary Auditory cortex is represented by Brodmann classification numbered", "2020", "2019 MCQ 12"),
    ("A child born with bilateral Atresia is brought to the Audiologist for consultation", "2020", "2019 MCQ 22"),
    ("The accuracy of hearing screening test in correctly identifying those individuals", "2020", "2019 MCQ 23"),
    ("Which of the following will you choose for amplification for a person with bilateral", "2020", "2019 MCQ 24"),
    ("Phenomenon known as paracusis of willis is", "2020", "2019 MCQ 25"),
    ("The colour of the normal vocal cords is", "2020", "2019 MCQ 26"),
    ("The cranial nerve concerned with vocal cord movement is", "2020", "2019 MCQ 27"),
    ("How will you describe eustachian tube dysfunction? What test will you administer", "2021", "2019 short answer 2"),
    ("What is the main difference between vowel and consonants? Elaborate consonants", "2021", "2019 short answer 3"),
    ("Describe and explain middle ear conditions using the graph below.", "2021", "2019 short answer 4"),
    ("A 28-year-old female singer has developed gradual increase of hoarseness in her voice", "2021", "2019 Case I question 1"),
    ("A 44-years-old man working at the road division has come with the complaint", "2021", "2019 Case I question 2"),
    ("A 10-year-old girl is referred to you for review of her hearing aid and related services.", "2021", "2019 Case I question 3"),
    ("A 36-month-old baby boy has been brought to you by her mother for consultation of", "2021", "2019 Case I question 4"),
    ("A 19-year-old male was escorted by police for the hearing assessment.", "2021", "2019 Case I question 5"),
    ("A 22-years-old male was escorted by police for the hearing assessment.", "2022", "2019 Case I question 5"),
    ("A 53-years-old laryngectomee has visited the ENT specialist after undergoing total", "2021", "2019 Case II question 1"),
    ("A student has been brought to you with a complaint of not speaking fluently", "2021", "2019 Case II question 2"),
    ("Neonatologist has referred 1-month-old baby boy for the hearing assessment to you", "2021", "2019 Case II question 3"),
    ("11-years-old male child has been brought to you with the complaint of attentive listening issue.", "2021", "2019 Case II question 4"),
    ("A 9-year-old female student has been brought to the speech therapy with the complaint", "2020", "2019 Case II question 5"),
]

MCQ = r"""[
{"n": 2, "stem": "Which of the following describes best for the sound /s/ ?", "opts": ["affricate consonant", "fricative consonant", "dental plosive", "voiced consonant"]},
{"n": 4, "stem": "Format of words and phrases to construct a sentence in speech is known as ____________ skills.", "opts": ["semantics", "syntax", "pragmatics", "prelinguistics"]},
{"n": 5, "stem": "Which cranial nerve is affected by an acoustic neuroma?", "opts": ["VI", "VII", "VIII", "X"]},
{"n": 9, "stem": "Melodic intonation therapy (MIT) aims to", "opts": ["emphasize melodic pattern of speech.", "convert singing into speech.", "speak with tapping feet.", "both (a) and (b)"]},
{"n": 10, "stem": "Noise induced hearing loss is diagnosed when", "opts": ["audiogram shows 2 KHz notch.", "audiogram shows 4 KHz notch.", "audiogram shows 6 KHz notch.", "None of the above."]},
{"n": 11, "stem": "Type A Tympanogram is always associated with", "opts": ["ossicles.", "fluid in the cochlea.", "normal tympanic membrane.", "All of the above."]},
{"n": 13, "stem": "Basal Part of cochlea is responsible for hearing sounds at", "opts": ["low frequencies.", "high frequencies.", "mid frequencies.", "None of the above."]},
{"n": 14, "stem": "Biological mechanisms of noise induced hearing loss is", "opts": ["damage of inner hair cells.", "damage of outer hair cells.", "damage of basal part of cochlea.", "demage of apex part of cochlea."]},
{"n": 17, "stem": "Vocal cord nodule is also known as", "opts": ["readers nodule.", "whisperers nodule.", "singers nodule.", "cheer leaders nodule."]},
{"n": 21, "stem": "Pema Lhamo, 7 years old female has been referred for the hearing test. She is brought with the complaint of being inactive in the classroom. She is usually found staying blank in the classroom and her academic performance is found to be average. She had been treated for sinus infection for last 8 months. Copy of her audiogram is shown below.\n\nIf you happen to administer impedance audiometry for Pema lhamo, which of the following results defines her situation?", "opts": ["Bilateral B tympanogram with no ipsi reflexes.", "Bilateral A tympanogram with no contra reflexes.", "Bilateral As tympanogram with no ipsi and contra reflexes.", "Bilateral B tympanogram with no ipsi and contra reflexes."], "image": "/papers/me/tech3-aud-2019-audiogram.png"},
{"n": 28, "stem": "AC masking is needed when", "opts": ["difference in AC of TE and BC of NTE exceeds more than 40dBHL.", "difference in AC of TE and AC of NTE exceeds more than 40dBHL.", "difference in BC of TE and BC of NTE exceeds more than 40dBHL.", "None of the above."]},
{"n": 29, "stem": "Non organic hearing loss is seen in", "opts": ["chronic suppurative otitis media.", "sensorineural hearing loss.", "malingering.", "acute suppurative otitis media."]},
{"n": 30, "stem": "Tinnitus is the perception of noise or ringing in the ears. Following are the common causes of tinnitus EXCEPT", "opts": ["presbycusis and NIHL", "hypertension", "ototoxicity", "dehydration"]}
]"""
FIX = {}
KEY = {
    2: ("b", "/s/ is a voiceless alveolar fricative."),
    4: ("b", "Syntax is the rule system for ordering words and phrases into sentences."),
    5: ("c", "Acoustic neuroma (vestibular schwannoma) arises from the vestibular part of the VIII (vestibulocochlear) nerve."),
    9: ("d", "MIT uses exaggerated melody (intoned/ sung phrases with hand tapping) and gradually fades the melody so that intoned phrases become normal speech."),
    10: ("b", "NIHL typically shows a notch at 4 kHz (3-6 kHz) with recovery at 8 kHz."),
    11: ("c", "Type A (normal peak and pressure) indicates normal middle ear and tympanic membrane mobility."),
    13: ("b", "Tonotopy: the narrow, stiff base of the basilar membrane responds to high frequencies."),
    14: ("b", "Noise damages the outer hair cells first (metabolic and mechanical injury, stereocilia damage); inner hair cells are affected later."),
    17: ("c", "Vocal nodules are called singer's (or screamer's) nodules, from voice misuse/ overuse."),
    21: ("d", "Months of sinus infection and a low-frequency conductive loss with normal bone conduction suggest bilateral middle ear effusion: flat type B tympanograms with absent ipsilateral and contralateral reflexes."),
    28: ("a", "Mask for air conduction when the test ear's AC threshold exceeds the non-test ear's BC threshold by the interaural attenuation (about 40 dB for supra-aural earphones)."),
    29: ("c", "Non-organic (functional) hearing loss includes malingering (deliberate exaggeration)."),
    30: ("d", "Presbycusis, noise, ototoxic drugs and hypertension are recognised causes; dehydration is not a common cause."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Hypernasal speech with audible nasal emission in a child after cleft palate repair most strongly suggests",
            ["velopharyngeal insufficiency", "vocal fold nodules", "enlarged adenoids", "laryngeal web"], "a",
            "If the velum cannot close the nasopharynx, air and sound escape through the nose; enlarged adenoids cause hyponasality."),
    new_mcq(2, T, "A lesion of the left angular gyrus (Brodmann area 39) is classically associated with",
            ["alexia with agraphia", "apraxia of speech", "spasmodic dysphonia", "hypokinetic dysarthria"], "a",
            "The angular gyrus links visual word forms with language; damage causes loss of reading and writing (part of Gerstmann's features)."),
    new_mcq(3, T, "The scala media is separated from the scala tympani by the",
            ["basilar membrane", "Reissner's membrane", "tectorial membrane", "spiral ligament"], "a",
            "Reissner's (vestibular) membrane separates scala vestibuli from scala media; the basilar membrane, carrying the organ of Corti, separates scala media from scala tympani."),
    new_mcq(4, T, "Central masking refers to",
            ["a small threshold shift (about 5 dB) in the test ear when masking noise is put in the non-test ear", "masking noise crossing over to the test ear by bone conduction", "the noise level needed to mask a pure tone exactly", "masking of high frequencies by low-frequency noise"], "a",
            "Even when noise does not cross over, masking in one ear raises the threshold of the other ear slightly through central (efferent) pathways."),
    new_mcq(5, T, "The commonest single gene cause of congenital non-syndromic sensorineural hearing loss in many populations is a mutation in",
            ["GJB2 (connexin 26)", "COL4A5", "PAX3", "MYO7A"], "a",
            "GJB2 (connexin 26) mutations cause a large share of autosomal recessive non-syndromic deafness (DFNB1); COL4A5 is Alport, PAX3 is Waardenburg, MYO7A is Usher 1B.",
            issues=["Source: NIH MedlinePlus Genetics, GJB2 gene https://medlineplus.gov/genetics/gene/gjb2/"]),
    new_mcq(6, T, "Fibres of the auditory (cochlear) nerve make their first synapse in the",
            ["cochlear nucleus", "superior olivary complex", "inferior colliculus", "medial geniculate body"], "a",
            "Every auditory nerve fibre ends in the cochlear nucleus of the brainstem; the pathway then goes to the superior olive, lateral lemniscus, inferior colliculus, medial geniculate and cortex."),
    new_mcq(7, T, "In DSM-5, the symptoms of autism spectrum disorder are grouped into",
            ["two domains: social communication/ interaction, and restricted, repetitive behaviours", "three domains: language, social and cognitive", "four separate disorders including Asperger's disorder", "a single domain of language delay"], "a",
            "DSM-5 (2013) merged the DSM-IV subtypes into one spectrum with two symptom domains and severity levels.",
            issues=["Source: CDC, Clinical testing and diagnosis for autism spectrum disorder (DSM-5 criteria) https://www.cdc.gov/autism/hcp/diagnosis/"]),
    new_mcq(8, T, "A parent-report screening tool for autism risk in toddlers aged 16-30 months is",
            ["M-CHAT-R/F", "SSI-4", "GRBAS", "Boston Naming Test"], "a",
            "The Modified Checklist for Autism in Toddlers, Revised with Follow-Up screens for autism; SSI-4 rates stuttering, GRBAS rates voice, BNT tests naming.",
            issues=["Source: M-CHAT official site https://mchatscreen.com/"]),
    new_mcq(9, T, "'Rollover' of the performance-intensity function for phonetically balanced words (PI-PB) suggests",
            ["a retrocochlear lesion", "a conductive hearing loss", "normal hearing", "a cochlear (outer hair cell) loss only"], "a",
            "A marked fall in word recognition at high levels after the maximum score (rollover index above about 0.45) points to an VIII nerve/ brainstem lesion."),
    new_mcq(10, T, "Under the Joint Committee on Infant Hearing '1-3-6' goals, newborn hearing screening should be completed by",
            ["1 month of age", "3 months of age", "6 months of age", "12 months of age"], "a",
            "Screen by 1 month, diagnose by 3 months and begin intervention by 6 months (JCIH 2019 encourages 1-2-3 where possible).",
            issues=["Source: JCIH Year 2019 Position Statement https://digitalcommons.usu.edu/jehdi/vol4/iss2/1/"]),
    new_mcq(11, T, "Air-conduction thresholds of 40 dB HL with bone-conduction thresholds of 5 dB HL at the same frequencies indicate",
            ["a conductive hearing loss", "a sensorineural hearing loss", "a mixed hearing loss", "a functional hearing loss"], "a",
            "Normal bone conduction with an air-bone gap (here 35 dB) means the loss is in the outer or middle ear."),
    new_mcq(12, T, "In the Marx classification of microtia, a small vestige of soft tissue ('peanut ear') with an absent or stenotic canal is",
            ["grade III", "grade I", "grade II", "grade IV"], "a",
            "Grade I: small ear with most structures; II: some structures missing; III: small peanut-shaped vestige; IV: anotia."),
    new_mcq(13, T, "Distortion product otoacoustic emissions in humans are usually measured at the frequency",
            ["2f1 - f2", "f1 + f2", "f2 - f1", "2f2 + f1"], "a",
            "Two primary tones f1 and f2 (f2/f1 about 1.2) produce the largest distortion product at 2f1 - f2."),
    new_mcq(14, T, "In a cochlear implant, signals from the external speech processor reach the internal receiver-stimulator by",
            ["radio-frequency (electromagnetic) transmission across the skin", "bone conduction through the skull", "an acoustic tube into the ear canal", "a wire passing through the tympanic membrane"], "a",
            "The transmitting coil, held by a magnet, sends power and coded signals through the intact skin to the implanted receiver, which drives the electrode array."),
    new_mcq(15, T, "A 'false negative' Rinne test (bone conduction heard louder than air conduction although the ear has no conductive loss) occurs in",
            ["severe or total unilateral sensorineural hearing loss", "bilateral normal hearing", "mild presbycusis", "bilateral symmetrical noise-induced hearing loss"], "a",
            "The bone-conducted tone is heard by the other (good) cochlea, so BC seems better than AC in the dead ear; masking or Weber testing reveals it."),
    new_mcq(16, T, "The average fundamental frequency of an adult male speaking voice is about",
            ["120 Hz", "220 Hz", "300 Hz", "60 Hz"], "a",
            "Typical speaking F0 is about 100-130 Hz in men, about 200-230 Hz in women and higher in children."),
    new_mcq(17, T, "The only intrinsic laryngeal muscle that abducts (opens) the vocal folds is the",
            ["posterior cricoarytenoid", "lateral cricoarytenoid", "thyroarytenoid", "interarytenoid"], "a",
            "The posterior cricoarytenoid rotates the arytenoids outward; the lateral cricoarytenoid and interarytenoids adduct, the thyroarytenoid shortens and relaxes the folds."),
    saq(1, T, "Briefly discuss the different types of hearing loss.",
        [("Conductive: lesion in outer/ middle ear; BC normal, AC raised, air-bone gap ≥ 10-15 dB; causes wax, OME/ CSOM, perforation, otosclerosis, atresia; Rinne negative, Weber to affected ear; often medically/ surgically treatable", 1.5),
         ("Sensorineural: cochlea (sensory) or VIII nerve/ retrocochlear (neural); AC and BC both raised, no gap; causes presbycusis, noise, ototoxic drugs, meningitis, genetic, Ménière's, acoustic neuroma; Rinne positive, Weber to better ear; usually permanent - hearing aids/ CI", 1.5),
         ("Mixed: both components - BC raised plus air-bone gap (e.g. CSOM with cochlear damage, advanced otosclerosis)", 1),
         ("Others: central auditory processing disorder, functional/ non-organic loss, auditory neuropathy spectrum disorder; also classified by degree, onset (congenital/ acquired), laterality and configuration", 1)],
        "Hearing loss is classified by the part of the auditory system affected. 1) Conductive hearing loss: the problem is in the outer or middle ear, so sound is not carried efficiently to the cochlea. Air-conduction thresholds are raised while bone conduction is normal, giving an air-bone gap; the loss rarely exceeds about 60 dB. Rinne is negative and Weber lateralises to the affected ear. Causes: wax, foreign body, otitis externa, atresia, perforation, otitis media with effusion, chronic suppurative otitis media, otosclerosis and ossicular discontinuity. It is often treatable medically or surgically, and bone conduction aids help. 2) Sensorineural hearing loss: the lesion is in the cochlea (sensory - hair cell damage) or the auditory nerve (neural/ retrocochlear). Air and bone thresholds are raised equally with no gap; Rinne is positive and Weber goes to the better ear; recruitment occurs in cochlear loss and poor speech discrimination or rollover in neural loss. Causes: ageing (presbycusis), noise, ototoxic drugs, genetic and congenital causes (rubella, CMV), meningitis, Ménière's disease, sudden SNHL, head injury and acoustic neuroma. It is usually permanent and managed with hearing aids or cochlear implants. 3) Mixed hearing loss: a conductive and a sensorineural component together - bone conduction is raised and there is also an air-bone gap, e.g. chronic otitis media with cochlear involvement or advanced otosclerosis. 4) Other types: central hearing loss/ central auditory processing disorder (difficulty processing sound despite normal thresholds, lesions of brainstem or cortex); auditory neuropathy spectrum disorder (OAEs present but ABR absent or abnormal); and functional (non-organic) hearing loss, where the reported loss is not explained by organic pathology. Hearing loss is also described by degree (mild to profound), laterality (unilateral/ bilateral), onset (congenital or acquired, prelingual or postlingual), configuration (flat, sloping, rising, notched) and course (sudden, progressive, fluctuating)."),
]
PATTERN = STANDARD
