"""ME Technical Paper III (Subject Specialisation Paper), Audiology and Speech Language Pathology: NEW questions, batch 1.
Written by Claude (not from a real paper) so the subject can reach 5 fresh mocks: 33 MCQs (30 needed + 3 spare) and 10 short
answers of 5 marks (9 needed + 1 spare). No case studies in this batch (batch 2 writes the cases). Every item is marked new,
flagged for editors, and records no past-paper appearance (SOURCE year is None). Style, level and layout follow the real BCSE
2019-2022 Audiology papers (Section A Part I one-mark MCQs with four options; Part II 5-mark short answers with printed part marks).

Topics chosen because the four real papers cover them least: hearing aids (RECD, compression ratio, CROS), cochlear and
auditory brainstem implants, tinnitus, vestibular tests (Epley, cVEMP, calorics, VOR, Dix-Hallpike), masking (interaural
attenuation), immittance (1000 Hz probe tone, reflex decay), OAE/ABR (wave generators, ANSD, newborn AABR in NICU), paediatric
audiometry, acoustics and decibel scales, cochlear physiology (endocochlear potential), middle ear muscles, language
development and components of language, fluency (Lidcombe, cluttering), voice (LSVT LOUD, puberphonia), resonance
(hyponasality), motor speech (ataxic dysarthria, dysarthria versus apraxia), aphasia (transcortical motor), dysphagia
(penetration-aspiration scale, Mendelsohn manoeuvre), AAC (PECS), aural rehabilitation (Ling six sounds, Erber levels).
Bhutan-specific facts are left out (none could be confirmed).
Facts are standard textbook facts; reference pages are recorded in ai_review.issues as "Source: ..." (pages were not opened in
this session, so the editor should treat them as pointers). Everything is in Claude's own words.
Answer keys and model answers were written by Claude: an audiologist / speech-language pathologist must check them before
publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, new_mcq, saq_new = _c["RUBRIC"], _c["STANDARD"], _c["new_mcq"], _c["saq_new"]

BATCH = "ME Paper III (Technical, Audiology and Speech Language Pathology): new questions, batch 1"
GROUP_TAG = "audnew1"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "audiology"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Audiology and Speech Language Pathology"
T = TOPIC

S_ASHA_HA = "Source: ASHA, Hearing Aids (Practice Portal / public pages) https://www.asha.org/public/hearing/hearing-aids/ (standard textbook fact; page not opened)"
S_CI = "Source: NIDCD, Cochlear Implants https://www.nidcd.nih.gov/health/cochlear-implants (standard textbook fact; page not opened)"
S_JCIH = "Source: Joint Committee on Infant Hearing, Year 2019 Position Statement, Journal of Early Hearing Detection and Intervention 4(2) https://digitalcommons.usu.edu/jehdi/vol4/iss2/1/ (page not opened)"
S_VEST = "Source: ASHA Practice Portal / VeDA, Vestibular testing and BPPV https://vestibular.org/article/diagnosis-treatment/types-of-vestibular-disorders/benign-paroxysmal-positional-vertigo-bppv/ (standard textbook fact; page not opened)"
S_PAS = "Source: Rosenbek JC et al. (1996), A penetration-aspiration scale, Dysphagia 11:93-98 https://doi.org/10.1007/BF00417897 (page not opened)"
S_LSVT = "Source: LSVT Global, LSVT LOUD https://www.lsvtglobal.com/LSVTLoud (page not opened)"
S_LID = "Source: Australian Stuttering Research Centre, The Lidcombe Program https://www.uts.edu.au/asrc/resources/lidcombe-program (page not opened)"
S_PECS = "Source: Pyramid Educational Consultants, PECS phases https://pecsusa.com/pecs/ (page not opened)"
S_ANSD = "Source: ASHA Practice Portal, Auditory neuropathy spectrum disorder (part of Permanent Childhood Hearing Loss) https://www.asha.org/practice-portal/clinical-topics/permanent-childhood-hearing-loss/ (page not opened)"
S_AAC = "Source: ASHA Practice Portal, Augmentative and Alternative Communication https://www.asha.org/practice-portal/professional-issues/augmentative-and-alternative-communication/ (page not opened)"

# (stem, options with the correct one FIRST, explanation, issues)
_M = [
 # hearing aids
 ("The real-ear-to-coupler difference (RECD) is measured mainly to", ["fit hearing aids accurately in infants and young children with small ear canals", "find the speech recognition threshold", "measure the stapedial reflex threshold", "calibrate a bone vibrator"],
  "RECD converts 2-cc coupler values to the child's own real-ear values, because a small canal gives a much higher SPL than the coupler.", [S_ASHA_HA]),
 ("In a hearing aid with wide dynamic range compression, the input rises from 50 to 80 dB SPL and the output rises from 90 to 100 dB SPL. The compression ratio is", ["3:1", "1:3", "1:1", "10:1"],
  "Compression ratio = change in input / change in output = 30 dB / 10 dB = 3:1.", []),
 ("A CROS (contralateral routing of signal) hearing aid is mainly fitted for a person with", ["an unaidable (dead) ear on one side and normal hearing in the other ear", "bilateral mild conductive hearing loss", "bilateral profound loss in both ears", "bilateral normal hearing with tinnitus"],
  "CROS picks up sound on the poor side and sends it to the good ear, removing the head-shadow effect in single-sided deafness.", [S_ASHA_HA]),
 # cochlear implants
 ("In cochlear implant surgery, the electrode array is normally inserted into the", ["scala tympani", "scala media", "scala vestibuli", "internal auditory canal"],
  "The array is placed through the round window or a cochleostomy into the scala tympani, close to the spiral ganglion cells.", [S_CI]),
 ("An auditory brainstem implant (ABI) is the usual choice instead of a cochlear implant in", ["neurofibromatosis type 2 with bilateral vestibular schwannomas removed, or absent cochlear nerves", "presbycusis with mild loss", "otitis media with effusion", "unilateral mild noise-induced loss"],
  "When the cochlear nerve is absent or destroyed, the ABI stimulates the cochlear nucleus in the brainstem directly.", [S_CI]),
 # tinnitus
 ("Which of the following is an example of OBJECTIVE tinnitus?", ["Pulsatile tinnitus from a glomus tympanicum tumour that the examiner can also hear", "High-pitched ringing after loud music", "Tinnitus in age-related hearing loss", "Roaring tinnitus in Meniere's disease"],
  "Objective tinnitus is a real body sound (vascular or muscular) that an examiner can hear or record; the others are subjective.", []),
 # vestibular
 ("The Epley (canalith repositioning) manoeuvre is used to treat", ["benign paroxysmal positional vertigo of the posterior semicircular canal", "vestibular schwannoma", "bilateral vestibular hypofunction", "vestibular migraine"],
  "Epley moves free otoconia out of the posterior canal into the utricle; it is the standard treatment of posterior-canal BPPV.", [S_VEST]),
 ("The cervical vestibular evoked myogenic potential (cVEMP), recorded from the sternocleidomastoid muscle, mainly tests the", ["saccule and inferior vestibular nerve", "lateral semicircular canal and superior vestibular nerve", "cochlea and cochlear nerve", "utricle and facial nerve"],
  "cVEMP is a sacculo-collic reflex carried by the inferior vestibular nerve; the ocular VEMP reflects mainly the utricle.", [S_VEST]),
 ("During bithermal caloric testing, warm water in the RIGHT ear of a normal person produces nystagmus whose fast phase beats towards the", ["right ear", "left ear", "upward direction only", "no direction (no nystagmus)"],
  "COWS: Cold - Opposite, Warm - Same; warm irrigation beats towards the irrigated ear.", []),
 # masking
 ("The minimum interaural attenuation usually assumed for bone-conduction testing is about", ["0 dB", "40 dB", "55 dB", "70 dB"],
  "A bone vibrator sets the whole skull vibrating, so both cochleae are stimulated almost equally; interaural attenuation is taken as 0 dB.", []),
 # immittance
 ("For tympanometry in an infant younger than about 6 months, the recommended probe tone is", ["1000 Hz", "226 Hz", "125 Hz", "4000 Hz"],
  "A 226 Hz probe can give normal-looking tracings in young infants with fluid; a 1000 Hz probe tone is recommended below about 6 months.", [S_JCIH]),
 ("Acoustic reflex decay of more than 50% within 10 seconds for a 500 or 1000 Hz tone presented 10 dB above the reflex threshold suggests", ["a retrocochlear (eighth nerve) lesion", "otosclerosis", "normal hearing", "a cochlear lesion with recruitment"],
  "Rapid adaptation of the stapedial reflex is a classic sign of an auditory nerve lesion such as vestibular schwannoma.", []),
 # OAE / ABR / ANSD / screening
 ("Present otoacoustic emissions and/or cochlear microphonic with an absent or grossly abnormal ABR is the typical pattern of", ["auditory neuropathy spectrum disorder", "otitis media with effusion", "noise-induced hearing loss", "otosclerosis"],
  "In ANSD the outer hair cells work (OAE/CM present) but neural synchrony is poor, so the ABR is absent or abnormal.", [S_ANSD]),
 ("Wave V of the auditory brainstem response is generated mainly at the", ["lateral lemniscus as it ends in the inferior colliculus", "distal part of the auditory nerve", "auditory cortex", "medial geniculate body"],
  "Wave I comes from the distal eighth nerve, wave III from the cochlear nucleus/lower pons, and wave V from the lateral lemniscus/inferior colliculus.", []),
 ("According to the JCIH 2019 statement, babies admitted to the NICU for more than 5 days should be screened with", ["automated ABR, so that auditory neuropathy is not missed", "OAE alone", "behavioural observation audiometry", "tuning fork tests"],
  "NICU babies are at higher risk of auditory neuropathy, which OAE screening alone would miss.", [S_JCIH]),
 ("Conditioned play audiometry is most suitable for children aged about", ["2 to 5 years", "0 to 6 months", "6 to 12 months", "12 to 18 years"],
  "From about 2 to 2.5 years the child can learn to do a game action (drop a block) each time the sound is heard.", []),
 # acoustics / psychoacoustics
 ("If the distance from a sound source is doubled in a free field, the sound pressure level falls by about", ["6 dB", "3 dB", "10 dB", "20 dB"],
  "By the inverse square law, intensity falls to one quarter when the distance doubles: 10 log(1/4) = -6 dB.", []),
 ("The reference sound pressure for 0 dB SPL is", ["20 micropascals", "20 pascals", "1 pascal", "0.0002 micropascals"],
  "0 dB SPL is defined at 20 micropascals, about the faintest pressure a normal young ear detects at 1 kHz.", []),
 # anatomy / physiology
 ("The tensor tympani muscle is supplied by the", ["mandibular division of the trigeminal nerve (V3)", "facial nerve (VII)", "glossopharyngeal nerve (IX)", "vagus nerve (X)"],
  "Tensor tympani comes from the first pharyngeal arch and is supplied by V3; stapedius is supplied by the facial nerve.", []),
 ("The positive endocochlear potential of about +80 mV in the scala media is produced mainly by the", ["stria vascularis", "inner hair cells", "spiral ganglion", "Reissner's membrane"],
  "The stria vascularis pumps potassium into the endolymph and creates the endocochlear potential that drives hair cell transduction.", []),
 # language development
 ("Typically developing children usually begin to combine two words (for example 'more milk') at about", ["18 to 24 months", "6 to 9 months", "3 to 4 years", "5 to 6 years"],
  "First words come at about 12 months; two-word combinations appear between about 18 and 24 months, when vocabulary reaches roughly 50 words.", []),
 ("Mean length of utterance (MLU), used to measure early grammatical development (Brown's stages), is usually counted in", ["morphemes", "syllables", "phonemes", "sentences"],
  "MLU is the total number of morphemes divided by the number of utterances in a language sample (usually 50-100 utterances).", []),
 # fluency
 ("The Lidcombe Program is a", ["parent-delivered behavioural treatment for stuttering in preschool children", "voice therapy for vocal nodules", "aphasia therapy using melody", "hearing aid fitting formula"],
  "In the Lidcombe Program parents give verbal contingencies for stutter-free and stuttered speech under an SLP's guidance.", [S_LID]),
 ("A fluency disorder with a rapid and/or irregular speech rate, collapsed or omitted syllables and often little awareness of the problem is", ["cluttering", "stuttering", "spasmodic dysphonia", "palilalia"],
  "Cluttering differs from stuttering by its fast, irregular rate and the speaker's poor awareness; there is usually little fear of speaking.", []),
 # voice
 ("The Lee Silverman Voice Treatment (LSVT LOUD) was developed mainly for people with", ["Parkinson's disease", "vocal nodules in teachers", "puberphonia", "laryngeal cancer after laryngectomy"],
  "LSVT LOUD trains high-effort loud voice to overcome the reduced loudness (hypophonia) of hypokinetic dysarthria in Parkinson's disease.", [S_LSVT]),
 ("Gutzmann's pressure test (pressing the thyroid cartilage backwards to lower the pitch) is used in", ["puberphonia (mutational falsetto)", "vocal fold paralysis", "laryngomalacia", "functional aphonia only"],
  "Backward pressure on the thyroid prominence slackens the vocal folds and produces a lower voice, which is used to diagnose and treat puberphonia.", []),
 # resonance
 ("Hyponasal (denasal) speech, where /m/ sounds like /b/, is most often caused by", ["enlarged adenoids or nasal obstruction", "a repaired cleft palate with a short velum", "an oronasal fistula", "velopharyngeal incompetence after adenoidectomy"],
  "Hyponasality means too little nasal resonance, usually from an obstruction in the nasopharynx or nose; the other options cause hypernasality.", []),
 # motor speech / aphasia
 ("Excess and equal stress, irregular articulatory breakdowns and a 'drunken', scanning speech are typical of", ["ataxic dysarthria from a cerebellar lesion", "flaccid dysarthria from a lower motor neuron lesion", "hypokinetic dysarthria from Parkinson's disease", "spastic dysarthria from a bilateral upper motor neuron lesion"],
  "In the Mayo (Darley, Aronson and Brown) classification, ataxic dysarthria reflects poor timing and coordination from cerebellar damage.", []),
 ("A patient has non-fluent speech with poor initiation but can repeat long sentences well, and comprehension is good. The most likely type is", ["transcortical motor aphasia", "Broca's aphasia", "global aphasia", "conduction aphasia"],
  "Transcortical motor aphasia resembles Broca's aphasia but repetition is preserved, because the perisylvian repetition pathway is spared.", []),
 # dysphagia
 ("On the Rosenbek penetration-aspiration scale, a score of 8 means that material", ["passes below the vocal folds and the patient makes no effort to eject it (silent aspiration)", "does not enter the airway", "enters the airway but stays above the vocal folds and is ejected", "passes below the vocal folds and is coughed out of the airway"],
  "PAS 1 = no entry into the airway; 8 = aspiration below the vocal folds with no effort to eject, i.e. silent aspiration.", [S_PAS]),
 ("The Mendelsohn manoeuvre in dysphagia therapy aims to", ["prolong laryngeal elevation and upper oesophageal sphincter opening", "close the airway before the swallow by holding the breath only", "turn the head to the weaker side", "increase saliva production"],
  "The patient holds the larynx at its highest point for a few seconds mid-swallow, which keeps the upper oesophageal sphincter open longer.", []),
 # AAC / autism
 ("In Phase I of the Picture Exchange Communication System (PECS), the child learns to", ["hand a single picture to a partner in exchange for a desired item", "build sentences such as 'I want cookie'", "answer 'What do you see?'", "use a speech-generating device"],
  "Phase I teaches the physical exchange with full prompting; distance, discrimination and sentence structure come in later phases.", [S_PECS]),
 # aural rehabilitation
 ("The Ling Six Sound Test uses the sounds", ["/m/, /u/, /a/, /i/, /sh/, /s/", "/p/, /t/, /k/, /b/, /d/, /g/", "/a/, /e/, /i/, /o/, /u/, /y/", "/f/, /v/, /th/, /z/, /l/, /r/"],
  "The six sounds cover the speech frequency range from low (/m/, /u/) to high (/sh/, /s/) and are used for quick daily checks of hearing aids and implants.", []),
]

assert len(_M) == 33, len(_M)
for s, o, e, iss in _M:
    assert len(o) == 4 and len(set(o)) == 4, s


def _rot(i, o):
    """Move the correct option (listed first above) to a varied position (A-D used about equally)."""
    k = (i * 3 + i // 4) % 4
    return o[1:][:k] + [o[0]] + o[1:][k:], "abcd"[k]


Q = []
for i, (s, o, e, iss) in enumerate(_M):
    o2, l2 = _rot(i, list(o))
    Q.append(new_mcq(i + 1, T, s, o2, l2, e, issues=iss))


def sa(n, stem, kp, model, issues=()):
    assert abs(sum(x for _, x in kp) - 5) < 1e-9, (n, sum(x for _, x in kp))
    Q.append(saq_new(n, T, stem, kp, model, marks=5, issues=issues))


sa(1, """Answer the following on hearing aids.
a) Name the basic components of a hearing aid and state the function of each. (3 marks)
b) List four styles of hearing aid and give one advantage or limitation of any two. (2 marks)""",
   [("a) Microphone (changes sound into an electrical signal); amplifier / digital signal processor (increases and shapes the signal: gain, frequency response, compression, noise reduction, feedback control); receiver or loudspeaker (changes the signal back into sound in the ear canal); battery (power); controls / programming interface; earmould or dome / tubing (delivers sound and seals the ear) (3 marks)", 3),
    ("b) Any four styles: body-worn, behind-the-ear (BTE), receiver-in-canal (RIC/RITE), in-the-ear (ITE), in-the-canal (ITC), completely-in-canal (CIC), bone-conduction / bone-anchored, CROS/BiCROS; one valid advantage or limitation for two of them, e.g. BTE powerful and robust for children, CIC cosmetic but small battery and needs good dexterity (2 marks)", 2)],
   """a) A hearing aid is a small electro-acoustic amplifier. The microphone picks up sound and turns it into an electrical signal. The amplifier, which in modern aids is a digital signal processor, increases the signal and shapes it to the person's hearing loss: it sets gain at each frequency, applies compression so soft sounds are audible and loud sounds are not uncomfortable, and reduces noise and feedback. The receiver (a tiny loudspeaker) turns the processed signal back into sound and delivers it into the ear canal. A battery (disposable or rechargeable) powers the circuit, and volume or programme controls and a programming link let the user and audiologist adjust it. An earmould, dome or tube carries the sound into the canal and keeps it sealed to prevent feedback.
b) Styles: body-worn aids; behind-the-ear (BTE) aids; receiver-in-canal (RIC) aids; in-the-ear (ITE), in-the-canal (ITC) and completely-in-canal (CIC) aids; bone-conduction and bone-anchored devices; CROS and BiCROS systems. For example, a BTE aid is powerful, durable and easy to handle and suits children (only the earmould needs changing as the ear grows), while a CIC aid is almost invisible and uses the natural pinna effect but has little power, a small battery and needs good finger dexterity.""",
   issues=[S_ASHA_HA])

sa(2, """Answer the following on cochlear implants.
a) Explain briefly how a cochlear implant works. (3 marks)
b) State four candidacy criteria for a cochlear implant. (2 marks)""",
   [("a) External parts: microphone picks up sound, speech processor analyses it into frequency bands and codes it (coding strategy), transmitting coil sends the code and power across the skin by radio-frequency (inductive) link to the internal receiver-stimulator held by a magnet; internal part decodes the signal and sends electric pulses to the electrode array in the scala tympani; electrodes stimulate the spiral ganglion / auditory nerve fibres tonotopically (base = high, apex = low) and the brain perceives sound (3 marks)", 3),
    ("b) Any four: bilateral severe-to-profound sensorineural loss; little or no benefit from well-fitted hearing aids after a trial; cochlea and cochlear nerve present on CT/MRI; medically fit for surgery and anaesthesia; realistic expectations and family support; commitment to rehabilitation; early implantation in prelingual children (from about 9-12 months); no active middle ear infection (2 marks)", 2)],
   """a) A cochlear implant bypasses the damaged hair cells and stimulates the auditory nerve directly. The external microphone picks up sound, and the speech processor divides it into frequency bands and changes it into a digital code using a coding strategy. A transmitting coil, held over the implant by a magnet, sends this code and power through the skin by a radio-frequency link to the internal receiver-stimulator placed under the skin behind the ear. The receiver decodes the signal and sends electrical pulses to the electrode array lying in the scala tympani. Each electrode stimulates nearby spiral ganglion cells in tonotopic order (basal electrodes for high pitches, apical ones for low pitches), and the brain learns to interpret these signals as sound.
b) Candidacy: bilateral severe-to-profound sensorineural hearing loss; limited or no benefit from properly fitted hearing aids after a trial period (poor aided speech scores); a cochlea and cochlear nerve that can be implanted, confirmed by CT and MRI; general health fit for surgery; no active ear infection; realistic expectations, motivation and family support; and willingness to attend long-term auditory rehabilitation. Congenitally deaf children do best when implanted early, usually around 1 year of age.""",
   issues=[S_CI])

sa(3, """Answer the following on the auditory brainstem response (ABR).
a) Describe the normal ABR waveform and the generators of waves I, III and V. (3 marks)
b) Write any two clinical uses of the ABR. (2 marks)""",
   [("a) A series of 5-7 vertex-positive peaks within about 10 ms after a click (Jewett waves); at high levels wave V latency about 5.5-6 ms; interpeak I-V about 4 ms (I-III and III-V about 2 ms each); wave I = distal auditory nerve, wave III = cochlear nucleus / lower pons (superior olivary region), wave V = lateral lemniscus ending at inferior colliculus; wave V is the largest and the last to disappear as level falls (3 marks)", 3),
    ("b) Any two: estimating hearing thresholds in infants and difficult-to-test persons (threshold ABR, tone-burst ABR); newborn hearing screening (AABR); identifying retrocochlear lesions (prolonged I-V or III-V interpeak latency, interaural wave V difference above about 0.4 ms); diagnosing auditory neuropathy; intraoperative monitoring; suspected non-organic hearing loss (2 marks)", 2)],
   """a) The ABR is an evoked potential recorded with scalp electrodes in the first 10 milliseconds after a click or tone burst. It shows five to seven peaks labelled with Roman numerals (Jewett waves). Wave I comes from the distal part of the auditory nerve, wave II from its proximal part, wave III from the cochlear nucleus and lower pons, wave IV from the superior olivary complex, and wave V from the lateral lemniscus where it ends in the inferior colliculus. In an adult at a high click level, wave V appears at about 5.5 to 6 ms and the I-V interpeak interval is about 4 ms. Wave V is the most robust peak and is followed down to threshold.
b) Uses: estimating hearing thresholds in newborns, young children and people who cannot respond reliably; automated ABR for newborn screening; detecting retrocochlear lesions such as vestibular schwannoma (longer interpeak latencies or a large interaural wave V difference); diagnosing auditory neuropathy spectrum disorder together with OAEs; monitoring the auditory nerve during surgery; and checking suspected non-organic hearing loss.""")

sa(4, """Answer the following on otoacoustic emissions (OAEs).
a) What are otoacoustic emissions? Name their types. (2 marks)
b) Why are OAEs useful for newborn hearing screening, and what are their limitations? (3 marks)""",
   [("a) Low-level sounds produced by the active movement of the outer hair cells (cochlear amplifier) and recorded in the ear canal with a sensitive probe microphone (1 mark); types: spontaneous OAE, transient-evoked OAE (click), distortion-product OAE (two tones f1, f2, usually 2f1-f2), stimulus-frequency OAE (1 mark)", 2),
    ("b) Useful: objective, quick, non-invasive, no sedation, cheap portable equipment, pass/fail by trained non-specialist; present OAEs suggest outer hair cell function and hearing better than about 30-40 dB HL (1.5 marks); limitations: affected by debris/vernix and middle ear fluid (false referrals in the first days), miss auditory neuropathy / retrocochlear loss, do not give the degree of loss, need a quiet baby and room, mild losses may pass (1.5 marks)", 3)],
   """a) Otoacoustic emissions are faint sounds produced by the cochlea itself. They come from the active, electromotile movement of the outer hair cells, which amplify soft sounds inside the cochlea. Part of this energy travels back through the middle ear and can be picked up by a sensitive microphone sealed in the ear canal. The types are spontaneous OAEs (present without any stimulus in some normal ears), transient-evoked OAEs (after a click), distortion-product OAEs (after two pure tones f1 and f2, measured at 2f1-f2), and stimulus-frequency OAEs.
b) OAE screening is objective, quick (a few minutes), painless, needs no sedation and can be done at the bedside by trained screeners with portable equipment, giving a pass or refer result. Present OAEs show that the middle ear and outer hair cells are working and that hearing is probably better than about 30 to 40 dB HL. Limitations: vernix, debris or fluid in the ear canal and middle ear in the first days of life cause false referrals; OAEs are normal in auditory neuropathy and other neural losses, so these babies are missed (hence AABR for NICU babies); they do not tell the degree or type of loss; mild losses may pass; and the baby and room must be quiet.""",
   issues=[S_JCIH])

sa(5, """Answer the following on the vestibular system.
a) What is the vestibulo-ocular reflex (VOR)? Explain its purpose. (2 marks)
b) Describe the Dix-Hallpike test and its positive finding. (3 marks)""",
   [("a) A reflex that moves the eyes in the direction opposite to head movement, at equal speed, through the pathway semicircular canals / otoliths - vestibular nerve - vestibular nuclei - oculomotor nuclei (III, IV, VI) (1 mark); purpose: keeps the image steady on the fovea (gaze stability) during head movement so vision is clear while walking or turning (1 mark)", 2),
    ("b) Patient sits on the couch, head turned 45 degrees to the side being tested; examiner quickly lays the patient back so the head hangs about 20-30 degrees below the horizontal, holds 30-60 seconds while watching the eyes (Frenzel goggles helpful); repeat for the other side (1.5 marks); positive (posterior-canal BPPV): after a short latency (a few seconds) vertigo with upbeating torsional nystagmus towards the lower ear, lasting less than about a minute, reversing on sitting up and fatiguing on repetition (1.5 marks)", 3)],
   """a) The vestibulo-ocular reflex is a fast reflex that turns the eyes in the opposite direction to a head movement by the same amount. Head movement is sensed by the semicircular canals (rotation) and otolith organs (linear movement); the signal travels by the vestibular nerve to the vestibular nuclei and then to the nuclei of cranial nerves III, IV and VI that control the eye muscles. Its purpose is gaze stabilisation: it keeps the image on the fovea so that we can see clearly while walking, running or turning the head. When it fails, people have oscillopsia (the world seems to jump).
b) Dix-Hallpike test: the patient sits upright on the couch with the head turned 45 degrees towards the side being tested. The examiner holds the head and quickly lowers the patient onto the back so that the head hangs about 20 to 30 degrees below the level of the couch, keeping the head turned. The eyes are watched for 30 to 60 seconds, preferably with Frenzel or video goggles, then the patient is brought back to sitting, and the other side is tested. A positive test for posterior-canal BPPV shows, after a latency of a few seconds, vertigo with upbeating torsional nystagmus with the upper pole of the eye beating towards the lower (affected) ear; it lasts less than a minute, reverses direction on sitting up and becomes weaker when repeated (fatigue).""",
   issues=[S_VEST])

sa(6, """Explain the components of language (form, content and use) with an example of each. (5 marks)""",
   [("Form: phonology - the sound system and rules for combining sounds (e.g. /ŋ/ cannot start an English word) (1 mark)", 1),
    ("Form: morphology - rules of word structure, free and bound morphemes (e.g. 'cats' = cat + plural -s) (1 mark)", 1),
    ("Form: syntax - rules for word order and sentence structure (e.g. 'The dog bit the boy' versus 'The boy bit the dog') (1 mark)", 1),
    ("Content: semantics - meaning of words and sentences, vocabulary, word relations (e.g. 'cold' as temperature or illness) (1 mark)", 1),
    ("Use: pragmatics - social use of language: turn-taking, topic maintenance, requests, adapting to the listener, eye contact (e.g. greeting a teacher politely) (1 mark)", 1)],
   """Language is a rule-governed code used to share ideas. Bloom and Lahey described it as form, content and use, and these are usually divided into five components.
Form covers how language is put together. Phonology is the system of speech sounds and the rules for combining them; for example, in English the sound /ŋ/ (as in 'sing') never begins a word. Morphology is the system of word structure: the smallest units of meaning are morphemes, either free (cat) or bound (the plural -s in 'cats', the past tense -ed in 'played'). Syntax is the set of rules for ordering words into phrases and sentences; changing the order in 'The dog bit the boy' changes who did what.
Content is semantics: the meaning of words and sentences, the size of vocabulary and how words relate to one another (synonyms, opposites, categories, words with several meanings such as 'cold').
Use is pragmatics: the social rules of communication, such as greeting, requesting, taking turns, staying on the topic, repairing a breakdown and changing the style for the listener (speaking politely to a teacher but casually to a friend). Children with autism often have most difficulty with pragmatics, while children with developmental language disorder often struggle with morphology and syntax.""")

sa(7, """Differentiate between dysarthria and apraxia of speech under the following headings: definition, site of lesion, consistency of errors, effect on speech subsystems and automatic versus voluntary speech. (5 marks)""",
   [("Definition: dysarthria = motor speech disorder from weakness, slowness, incoordination or abnormal tone of speech muscles; apraxia of speech = disorder of planning / programming the movements for speech without muscle weakness (1 mark)", 1),
    ("Site of lesion: dysarthria - central or peripheral nervous system anywhere along the motor pathway (UMN, LMN, cerebellum, basal ganglia, neuromuscular junction, muscle); apraxia - usually left (dominant) hemisphere, Broca's area / premotor cortex / insula (1 mark)", 1),
    ("Errors: dysarthria - consistent, predictable distortions; apraxia - inconsistent errors (substitutions, distortions, additions), more errors on longer and more complex words (1 mark)", 1),
    ("Subsystems: dysarthria affects all subsystems (respiration, phonation, resonance, articulation, prosody); apraxia mainly articulation and prosody, with groping and trial-and-error movements (1 mark)", 1),
    ("Automatic versus voluntary: in dysarthria automatic and voluntary speech are equally affected; in apraxia automatic speech (counting, greetings, songs) is better than voluntary/purposeful speech; non-speech oral movements may be normal in apraxia but weak in dysarthria (1 mark)", 1)],
   """Definition: Dysarthria is a group of motor speech disorders caused by weakness, paralysis, slowness, incoordination or abnormal tone of the muscles used for speech. Apraxia of speech is a disorder of the motor planning and programming of speech movements; the muscles are not weak, but the brain cannot organise the sequence of movements correctly.
Site of lesion: Dysarthria can follow damage anywhere in the motor system: upper motor neurons (spastic), lower motor neurons and cranial nerves (flaccid), cerebellum (ataxic), basal ganglia (hypokinetic or hyperkinetic), or mixed. Acquired apraxia of speech usually follows a lesion of the left (dominant) frontal lobe, around Broca's area, the premotor cortex or the insula, and often occurs with Broca's aphasia.
Errors: In dysarthria the errors are mainly distortions and are consistent from one attempt to the next. In apraxia the errors are inconsistent, include substitutions, additions and distortions, and increase with the length and complexity of the word.
Subsystems: Dysarthria can affect respiration, phonation, resonance, articulation and prosody, giving for example a weak, breathy or nasal voice. Apraxia mainly affects articulation and prosody: the speaker gropes for positions, makes trial-and-error attempts and speaks slowly with equal stress.
Automatic versus voluntary speech: In dysarthria automatic and voluntary speech are equally impaired. In apraxia automatic, over-learned speech such as counting, days of the week or greetings is much better than purposeful speech, and the speaker is aware of the errors and tries to correct them.""")

sa(8, """Answer the following on augmentative and alternative communication (AAC).
a) Define AAC and differentiate aided from unaided AAC with two examples of each. (3 marks)
b) Name four groups of people who may benefit from AAC. (2 marks)""",
   [("a) AAC = all forms of communication other than oral speech used to supplement (augment) or replace (alternative) speech for people with complex communication needs (1 mark); unaided = uses only the person's body, e.g. gestures, sign language, facial expression, finger spelling (1 mark); aided = needs an external tool, low-tech (picture/communication boards, PECS, alphabet board, communication book) or high-tech (speech-generating devices, tablet apps, eye-gaze systems) (1 mark)", 3),
    ("b) Any four: autism spectrum disorder; cerebral palsy; severe intellectual disability / Down syndrome; childhood apraxia of speech; aphasia after stroke; severe dysarthria; motor neurone disease (ALS) / Parkinson's / multiple sclerosis; traumatic brain injury; after laryngectomy or tracheostomy / ventilated patients in ICU (2 marks)", 2)],
   """a) Augmentative and alternative communication means every method of communication other than spoken words that helps a person with little or no functional speech to express needs, wants and ideas. It is augmentative when it adds to the person's limited speech and alternative when it replaces speech completely. Unaided AAC uses only the person's own body, for example gestures, pointing, facial expressions, sign language and finger spelling. Aided AAC needs something outside the body: low-technology aids such as picture boards, communication books, PECS cards and alphabet boards, and high-technology aids such as speech-generating devices, tablet communication apps and eye-gaze controlled computers. AAC does not stop speech from developing; research shows it often supports speech and language.
b) People who may benefit include children with autism spectrum disorder, cerebral palsy, severe intellectual disability or childhood apraxia of speech; adults with aphasia or severe dysarthria after stroke or brain injury; people with progressive conditions such as motor neurone disease, Parkinson's disease or multiple sclerosis; and patients who temporarily cannot speak, for example after laryngectomy, with a tracheostomy or on a ventilator in intensive care.""",
   issues=[S_AAC])

sa(9, """Answer the following on aural rehabilitation.
a) What is aural (audiological) rehabilitation? List its main components. (2 marks)
b) Explain Erber's four levels of auditory training with an example of each. (3 marks)""",
   [("a) Services that reduce the communication and psychosocial effects of hearing loss and help the person and family use residual hearing (1 mark); components (any): diagnosis and fitting of amplification / cochlear implant / assistive listening devices, auditory training, speechreading (lip-reading), communication strategies and counselling, speech and language therapy, family and school/workplace support (1 mark)", 2),
    ("b) Detection - aware whether sound is present or absent (e.g. responds/raises hand when a drum or Ling sound is presented); discrimination - tells whether two sounds are same or different (e.g. 'ba' versus 'pa', long versus short); identification - recognises and names or points to the sound/word (e.g. points to picture of 'cup' from a set); comprehension - understands meaning (e.g. answers 'What is your name?' or follows an instruction without visual cues) (0.75 mark each = 3 marks)", 3)],
   """a) Aural rehabilitation is the set of services that helps a person with hearing loss, and the family, to overcome the communication, social, emotional and educational or work effects of the loss and to make the best use of residual hearing. Its components are: assessment and fitting of hearing aids, cochlear implants and assistive listening devices (FM or remote microphone systems); auditory training; speechreading and use of visual cues; teaching communication strategies to the person and family (good lighting, facing the speaker, reducing noise, repair strategies); counselling about the hearing loss and realistic expectations; and speech and language therapy and educational support for children.
b) Erber described four levels of auditory skill, from simple to complex. Detection is knowing whether a sound is there or not, for example raising a hand each time the therapist says a Ling sound. Discrimination is telling whether two sounds are the same or different, for example hearing that 'bat' and 'pat' are different, or that one drum beat is long and another short. Identification is recognising a sound or word by naming, repeating or pointing to it, for example pointing to the picture of a cup when the word 'cup' is said from a set of pictures. Comprehension is understanding the meaning of speech, for example answering 'What colour is your bag?' or following a spoken instruction without lip-reading. Training moves from closed sets with visual support to open sets in noise.""")

sa(10, """Answer the following on the decibel.
a) Why is the decibel used to measure sound? Write the formula for sound pressure level. (2 marks)
b) Differentiate dB SPL, dB HL and dB SL with an example of each. (3 marks)""",
   [("a) The ear's range of pressures is huge (about 1 to 10 million times from threshold to pain) and loudness grows roughly logarithmically, so a logarithmic ratio scale (decibel) compresses this into about 0-140 dB (1 mark); SPL (dB) = 20 log10 (P / P ref), P ref = 20 micropascals (intensity level = 10 log10 I / I ref, I ref = 10^-12 W/m2) (1 mark)", 2),
    ("b) dB SPL - physical level relative to 20 micropascals, used in acoustics and hearing aid measurement (e.g. conversation about 60-65 dB SPL) (1 mark); dB HL - relative to average normal hearing threshold at each frequency (audiometric zero), used on the audiogram, so 0 dB HL is normal at every frequency even though the SPL differs (e.g. threshold 40 dB HL at 1 kHz) (1 mark); dB SL - level above a particular person's own threshold (e.g. a tone at 70 dB HL to a person with a threshold of 30 dB HL is 40 dB SL; speech tests given at 40 dB SL above SRT) (1 mark)", 3)],
   """a) The ear can hear an enormous range of sound pressures: the loudest bearable sound has a pressure about ten million times greater than the faintest audible one. Writing these numbers directly is awkward, and our sense of loudness changes roughly with the ratio rather than the difference of intensities. The decibel is a logarithmic ratio unit that compresses this range into a convenient scale of about 0 to 140 dB. Sound pressure level is SPL = 20 log10 (P / Pref) dB, where Pref is 20 micropascals; for intensity the formula is 10 log10 (I / Iref) with Iref = 10^-12 W/m2.
b) dB SPL is the physical sound pressure level relative to 20 micropascals; it is used in acoustics, noise measurement and hearing aid testing (normal conversation is about 60 to 65 dB SPL). dB HL (hearing level) is relative to the average threshold of young normal-hearing adults at each frequency; because the ear is less sensitive at low and very high frequencies, the SPL equal to 0 dB HL differs from frequency to frequency, but on the audiogram normal hearing is a straight line near 0 dB HL. A threshold of 40 dB HL at 1000 Hz means a mild loss. dB SL (sensation level) is the level above a particular person's own threshold for that sound: a 70 dB HL tone given to someone whose threshold is 30 dB HL is at 40 dB SL; word recognition is often tested at about 40 dB SL above the speech recognition threshold.""")

PATTERN = STANDARD
