"""ME Technical Paper III (Subject Specialisation Paper), Microbiology, BCSE 2011 - real paper (RCSC PDF; exam held 30
October 2011). First Python module for Microbiology: the live 2013, 2020, 2021 and 2025 Microbiology papers were loaded
from SQL files (supabase/data/me_technical3_microbio*_questions_only.sql). This module only ADDS (ADDS_TO_PAPER = True):
it deletes nothing and does not re-create the Microbiology pattern (PATTERN = STANDARD, the 3-section pattern the
specialisation already has).
This PDF has a text layer: the text was taken with pdftotext and compared with the page images (no figures or tables). The
cover says nine pages: pages 1-9 are all present. MCQs 1-30 (options printed 1-4, written here as a-d), Part B short
answers 1-4, Section B Case 1 and 2.
Standard pattern (30 MCQs, 4 short answers x 5, Case I or Case II x 50): the 2011 paper already has this layout. Case 1
QA 25 + QB 10 + QC 15 = 50, kept; QA's three asks are shown as (i)-(iii) inside the one 25-mark question. No re-layout.
Repeats (already live in the 2013 Microbiology paper, which reused most of this 2011 paper; recorded as 2011 appearances,
not loaded again and not padded):
- MCQs 1 (Koch's postulates), 2 (buffers), 3 (chromosomes), 4 (ATP - live as 'Which statement about ATP (adenosine
  triphosphate) is correct?'), 5 (microorganisms are involved in), 8 (viruses that infect bacteria = live 'Viruses which
  infect bacteria is called-'), 11 (AIDS can best be classed as), 12 (DNA does NOT contain), 15 (oxygen lethal to), 23
  (NOT a characteristic of agar), 26 (NOT a reason for using microorganisms to study metabolism), 27 (commonest source of
  salmonellosis);
- short answer 4 (skin as a nonspecific defence mechanism);
- the whole of Case 2 (New Delhi 'Super Bug', QA-QC = live 2013 Case II Questions 1-3; 3 rows).
So this module has 18 MCQs (13 real + 5 new), 3 short answers and Case 1 only.
Similar topics kept (different questions): short answer 1 (dilute 8.4 x 10^7 cells/mL to below 100 cells/mL) beside the
live short answer on serial dilution (define, and the dilution factor of 0.2 mL in 3.8 mL); short answer 2 (explain PCR,
steps, components and conditions) beside the live MCQs on PCR components, the denaturation step and the PCR template;
short answer 3 (what a virus is and its structure) beside the live MCQ 'Viruses which infect bacteria' and the live
Baltimore classification short answer; MCQ 9 (pili - adhesion) beside the live 'Which bacterial structure helps in
attachment to host cells?' (2011 asks what a pilus is, with different options); MCQ 21 (virulence = degree of
pathogenicity) beside the live 'The ability of a microbial species to cause disease ... is termed' (pathogenicity).
Replaced by new MCQs (marked new):
- 6 (why fungi decompose plant material: the printed options all say what fungi 'can not' tolerate - all four are false;
  fungi tolerate low moisture, high osmotic pressure and acid pH better than bacteria) -> N1;
- 7 (the conjugative F plasmid is called both the fertility factor and the sex factor - options a and d both right) -> N2;
- 16 (deer and elk dying after relocation: options a and d are both plausible and the premise is not textbook fact) ->
  N3;
- 17 (sequences 'derived from' the template strand AGGCTACGA: both the mRNA UCCGAUGCU and the complementary DNA strand
  TCCGATGCT are derived from it, and strand direction (5'/3') is not given) -> N4;
- 18 (mixed-culture growth: from the doubling times the expected total after 3 h is about 4.8 x 10^7 cells/mL, but the
  observed total is 1.08 x 10^8 - higher, so neither scientific option fits; options c and d are jokes) -> N5.
Small fixes to the printed wording: MCQ 9 'A pili is ... Is a long thin protein rod' -> 'A pilus is ... a long thin
protein rod'; MCQ 10 options kept as printed; MCQ 19 option c leading space removed; MCQ 20 'A NOSOCOMIAL infection'
-> 'A nosocomial infection'; MCQ 28 'Chose' -> 'Choose'; MCQ 14 'A catalyst is:' -> 'A catalyst (such as an enzyme in a microbial
cell) is:' (the bare stem is word for word a live Chemistry question); MCQ 29 and 30 options 'By killing ...' / 'By lowering ...' kept
without the repeated 'By'. Case 1 'make shift' -> 'makeshift', 'symptom on the red blood cells' -> 'the changes seen in
the red blood cells'.
Keys noted: MCQ 10 is keyed d (chemotaxis: bacteria sense chemicals with membrane receptors and swim towards attractants
and away from repellents); option b is wrong because the receptors are not in the flagella. MCQ 19 keyed b (food
buffers stomach acid and shields organisms; large inocula survive) - the intended answer of the original quiz.
Case 1: P. knowlesi (a fifth species, zoonotic in South-East Asia) is mentioned in the model answer. Case 1 QB follows the
WHO view that P. falciparum is widely resistant to chloroquine and should be treated with an artemisinin-based
combination therapy (ACT); resistance is tested by therapeutic efficacy studies, in vitro tests and molecular markers
(pfcrt K76T, pfmdr1; WHO 'Methods for surveillance of antimalarial drug efficacy', 2009). Bhutan-specific vector
species and drug policy are not stated as facts.
Founder rule (2 Dec 2026): Claude writes all Microbiology answers (textbook level) - every item is for the Microbiology
expert to check.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Microbiology): BCSE 2011, batch 1"
GROUP_TAG = "microbio2011"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "microbiology"
ADDS_TO_PAPER = True  # adds to the existing Microbiology pattern; deletes nothing
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2011 Main Examination, Technical Paper III, Microbiology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Microbiology"

_M = [  # repeats (1-5, 8, 11, 12, 15, 23, 26, 27) are not listed
    (6, "Fungi, more than bacteria, are responsible for decomposition of plant materials because", ["They have fermentative metabolism", "They can not tolerate high osmotic pressure", "They can not tolerate low moisture condition", "They prefer a neutral environment (pH 7)"]),
    (7, "The plasmid responsible for conjugation is called a", ["Sex plasmid", "Resistance plasmid", "Virulent plasmid", "Fertility plasmid"]),
    (9, "A pilus is", ["A form of storage granule within the cell", "A long thin protein rod that is used for adhesion", "Generally composed of sugars", "Always present on a cell that has the ability to form a capsule"]),
    (10, "Bacteria can be said to have a NOSE because", ["They have a special structure on one end or side of the cell that contains a primitive \"brain\" to process odors", "Their flagella have special detectors in them that help a bacterium move towards desirable chemicals and away from undesirable ones", "The presence of a capsule blocks a bacterium's ability to detect chemicals", "They are able to detect chemicals and to move towards desirable ones and away from harmful ones"]),
    (13, "Which of the following materials is NOT a bacterial storage granule?", ["Sulfur", "Glycogen", "Phosphorus", "Ribosome"]),
    (14, "A catalyst (such as an enzyme in a microbial cell) is:", ["A type of DNA that carries the genetic code", "Chemically modified by the chemical reaction it controls", "Something that increases the speed of a chemical reaction", "Something that decreases the speed of a chemical reaction"]),
    (16, "When deer and elk are moved from one area to another several hundred miles away, they frequently die even though there is sufficient grass and water for them. Why does this happen?", ["These animals depend upon the microbes in their gut to digest the grasses they eat, but different grasses in different places can't be used by their gut microbes, so the animals starve.", "All of these animals carry latent pathogens which the stress of moving activates, leading to disease and death.", "The new areas contain pathogens that these animals are not immune to so they succumb rapidly to them.", "The nutrient content of the grasses from one area can not meet the needs of the animals born and raised in another region with different grass species."]),
    (17, "The following is a DNA sequence of the template strand of a gene: AGGCTACGA. Based on this sequence, identify the nucleic acid sequence that is derived from it.", ["AGGCTACGA", "AGGCUACGA", "UCCGAUGCU", "TCCGATGCT"]),
    (18, "Two bacterial strains from the same environment double every 68 minutes (species 1) and every 105 minutes (species 2) when grown separately in an oligotrophic broth. Grown together, starting with 5 x 10^6 cells/mL of each (10^7 cells/mL in total), the mixed culture reaches 1.08 x 10^8 cells/mL after 3 hours. From this you conclude", ["The mixed culture has grown in a manner that is consistent with your estimates based on growth rates for the isolated strains", "The mixed culture, while clearly showing growth, did not increase as rapidly as you estimated based on growth rates for the isolated strains, suggesting that one or both of the strains, when grown together, have a decreased generation time", "This question is entirely too complicated for me to answer", "I have decided not to become a microbiologist"]),
    (19, "One of our nonspecific defense mechanisms is the ACID in the stomach. Yet we get intestinal illnesses. Why?", ["Most of the intestinal pathogens are naturally resistant to acid conditions", "Because pathogens are protected in large pieces of food", "Intestinal pathogens enter first through breaks in the skin and are subsequently carried by the blood to the intestine", "The natural flora in the bowel mutates to produce pathogenic varieties that attack the intestines"]),
    (20, "A nosocomial infection is", ["An infection that one catches from an animal", "An infection that one gets from drinking contaminated water", "An infection that one gets from an insect bite; i.e., Lyme disease from the tick", "An infection that a hospital patient picks up at the hospital from the personnel or materials used in the hospital"]),
    (21, "VIRULENCE refers to", ["The number of people in a population who are infected by a certain pathogen", "The degree or intensity of pathogenicity", "A pathogen that has lost its ability to produce a disease", "Pathogens that are spread through the soil"]),
    (22, "The name of the enzyme that destroys red blood cells is", ["Endolysin", "DNase", "Hemolysin", "Lipase"]),
    (24, "MAST CELLS are involved in", ["Destroying cancer cells", "Attacking virus infected cells", "Immune cell differentiation", "Allergies"]),
    (25, "Death from AIDS is caused (the actual agent[s]) by", ["Massive growth of the HIV", "Opportunistic infections", "Herpes infections", "Tapeworms"]),
    (28, "Choose the best definition of an AQUIFER", ["A type of water-loving bacteria that is in activated sludge", "A type of water treatment facility", "A type of spring that flows all the time (without requiring a pump)", "An underground water bearing layer of soil, sand or rock"]),
    (29, "Pasteurization preserves food by", ["Killing the pathogens and generally decreasing the total numbers of microbes in a food", "Killing Clostridium botulinum spores", "Drying out the food to the point where nothing can grow", "Forming bacterial inhibiting chemicals in the heated foods"]),
    (30, "Organic acids, like vinegar and lactic acid, preserve foods by", ["Lowering the pH (making the food more acidic)", "Raising the pH (making the food more alkaline)", "Binding the free water so that microbes can't get enough to grow", "Inducing the formation of inhibitory chemicals in the foods"]),
]
import json as _json
MCQ = _json.dumps([{"n": n, "stem": s, "opts": o} for n, s, o in _M])
KEY = {
    9: ("b", "Pili (fimbriae) are thin protein (pilin) appendages that attach bacteria to host cells and surfaces; sex pili also take part in conjugation."),
    10: ("d", "Through chemotaxis bacteria sense chemicals with membrane receptors and swim towards attractants and away from repellents."),
    13: ("d", "Ribosomes make proteins; sulfur, glycogen and polyphosphate (volutin, metachromatic) granules are storage inclusions."),
    14: ("c", "A catalyst speeds up a reaction by lowering its activation energy and is not used up or changed by the reaction."),
    19: ("b", "Food buffers stomach acid and shields organisms, so some survive to reach the intestine (especially with a large dose)."),
    20: ("d", "A nosocomial (hospital-acquired) infection is one a patient acquires in hospital that was not present or incubating at admission."),
    21: ("b", "Virulence is the degree of pathogenicity - how severe a disease an organism can cause (e.g. measured as LD50)."),
    22: ("c", "Haemolysins (e.g. streptolysin, alpha-toxin) lyse red blood cells, seen as haemolysis on blood agar."),
    24: ("d", "Mast cells carry IgE on their surface and release histamine and other mediators in allergic (type I hypersensitivity) reactions."),
    25: ("b", "HIV destroys CD4 T cells; death in AIDS is caused by opportunistic infections (and cancers) the weakened immune system cannot control."),
    28: ("d", "An aquifer is an underground layer of permeable rock, sand or gravel that holds and yields groundwater."),
    29: ("a", "Pasteurisation (e.g. 72 °C for 15 s) kills pathogens and reduces spoilage organisms but does not kill bacterial spores."),
    30: ("a", "Organic acids lower the pH below the range in which most spoilage and pathogenic bacteria can grow."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T)
Q += [
    new_mcq(1, T, "Fungi are the main decomposers of wood and dead plant material mainly because they",
            ["Secrete extracellular enzymes such as cellulases and lignin-degrading enzymes, and tolerate drier and more acidic conditions than most bacteria", "Carry out photosynthesis", "Can grow only at neutral pH", "Can grow only in the absence of oxygen"], "a",
            "Filamentous fungi penetrate plant tissue with hyphae and secrete cellulases and ligninases; they grow at lower moisture and pH than most bacteria."),
    new_mcq(2, T, "Transfer of the F plasmid from a donor (F+) cell to a recipient (F-) cell through a sex pilus is called",
            ["Conjugation", "Transformation", "Transduction", "Transposition"], "a",
            "Conjugation is DNA transfer by direct cell-to-cell contact through a pilus; transformation uses free DNA and transduction a bacteriophage."),
    new_mcq(3, T, "Cattle and other ruminants can live on grass even though their own bodies make no cellulase, because",
            ["Microbes in the rumen produce cellulases that break cellulose down to fatty acids the animal absorbs", "Grass contains no cellulose", "Their saliva contains cellulase", "Cellulose is absorbed unchanged through the gut wall"], "a",
            "Rumen bacteria, protozoa and fungi ferment cellulose to volatile fatty acids (acetate, propionate, butyrate), the animal's main energy source."),
    new_mcq(4, T, "If the template strand of a DNA segment reads 3'-TACGGA-5', the mRNA transcribed from it reads",
            ["5'-AUGCCU-3'", "5'-UACGGA-3'", "5'-ATGCCT-3'", "5'-TACGGA-3'"], "a",
            "RNA polymerase pairs A-U, T-A, G-C and C-G and builds the mRNA antiparallel to the template, 5' to 3'; RNA has U in place of T."),
    new_mcq(5, T, "A culture contains 1 x 10^4 cells/mL and has a generation time of 30 minutes. Assuming exponential growth, how many cells/mL are present after 3 hours?",
            ["6.4 x 10^5", "6.0 x 10^4", "1.8 x 10^5", "3.2 x 10^5"], "a",
            "3 hours = 6 generations; N = N0 x 2^n = 1 x 10^4 x 2^6 = 1 x 10^4 x 64 = 6.4 x 10^5 cells/mL."),
]
Q += [
    saq(1, T, "You are given a test tube containing 10 mL of a solution with 8.4 x 10^7 cells/mL. You are to produce a solution that contains less than 100 cells/mL. What dilution must you perform in order to arrive at the desired result?",
        [("Required dilution: 8.4 x 10^7 / 100 = 8.4 x 10^5, so a dilution of at least 1 in 840,000; the practical choice is 10^-6 (1:1,000,000)", 2), ("Result: 8.4 x 10^7 x 10^-6 = 84 cells/mL (< 100); 10^-5 would give 840 cells/mL - too many", 1), ("Method: serial dilution - six ten-fold steps (1 mL into 9 mL sterile diluent each, mixing and changing pipettes) or three 1:100 steps (0.1 mL into 9.9 mL); sterile technique", 2)],
        """The cell count must fall from 8.4 x 10^7 to below 100 cells/mL, so the dilution factor must be greater than 8.4 x 10^7 / 100 = 8.4 x 10^5 (at least 1 in 840,000).
The convenient dilution is 10^-6 (1:1,000,000): 8.4 x 10^7 x 10^-6 = 84 cells/mL, which is less than 100. A 10^-5 dilution would leave 840 cells/mL - not enough.
How: do a serial dilution, because one step of 1 in a million is impractical. Either six ten-fold steps - transfer 1 mL of the culture into 9 mL of sterile diluent (saline or broth), mix well, then transfer 1 mL of that into the next 9 mL tube, and so on six times (10^-1 to 10^-6) - or three hundred-fold steps of 0.1 mL into 9.9 mL (10^-2, 10^-4, 10^-6). Use a fresh sterile pipette for each transfer and mix each tube thoroughly. The last tube contains about 84 cells/mL."""),
    saq(2, T, "Explain the PCR (polymerase chain reaction). List the steps in carrying it out; include all the components and special conditions, explaining why each one is used.",
        [("Definition: in vitro enzymatic amplification of a specific DNA sequence into millions of copies (2^n) by repeated temperature cycles in a thermal cycler (Kary Mullis, 1983)", 1), ("Components and roles: template DNA (target), two primers (define and start the region), heat-stable Taq DNA polymerase (survives 95 °C, extends at 72 °C), dNTPs (building blocks), buffer with MgCl2 (Mg2+ cofactor, pH), nuclease-free water", 2), ("Steps and conditions: denaturation 94-98 °C (separates strands), annealing 50-65 °C, about 5 °C below primer Tm (primers bind), extension 72 °C (Taq optimum; about 1 min/kb); 25-35 cycles; initial denaturation and final extension; detect by gel electrophoresis", 2)],
        """PCR is a laboratory method that makes millions of copies of a chosen DNA sequence in a few hours. It copies DNA in repeated cycles of heating and cooling in a thermal cycler; each cycle doubles the target, so after n cycles there are about 2^n copies.
Components and why each is used:
1. Template DNA - contains the target sequence to be copied.
2. Two primers (forward and reverse, about 18-25 bases) - short single-stranded DNA pieces complementary to the two ends of the target; they decide which region is copied and give the 3'-OH end the polymerase needs to start.
3. A heat-stable DNA polymerase (Taq polymerase from Thermus aquaticus) - adds nucleotides to the primers; it survives the 94-98 °C steps, so it does not have to be added each cycle.
4. Deoxynucleotide triphosphates (dATP, dCTP, dGTP, dTTP) - the building blocks of new DNA.
5. Buffer with magnesium chloride - keeps the pH and salt right; Mg2+ is the essential cofactor of the polymerase.
6. Nuclease-free water to make up the volume; thin-walled tubes for fast heat transfer.
Steps (one cycle, repeated 25-35 times):
1. (Initial denaturation at 94-95 °C for 2-5 min.)
2. Denaturation at 94-98 °C for 20-30 s - breaks the hydrogen bonds and separates the two DNA strands.
3. Annealing at about 50-65 °C (about 5 °C below the primers' melting temperature) for 20-40 s - primers bind to their complementary sequences; the temperature controls specificity.
4. Extension at 72 °C (Taq's optimum) - the polymerase builds the new strand 5' to 3', about 1 minute per 1,000 bases.
5. (Final extension at 72 °C for 5-10 min, then hold at 4 °C.)
The product is checked by agarose gel electrophoresis (or measured in real time in qPCR). Clean work areas and negative controls are used to avoid contamination."""),
    saq(3, T, "Describe what a virus is and tell how it is different from a bacterium or any other life form. Include a description of the general structure of all viruses, including their genetic material.",
        [("Definition: very small (about 20-300 nm) obligate intracellular, acellular infectious agent; replicates only inside living host cells using the host's machinery", 1.5), ("Differences: no cell structure, no ribosomes or metabolism/ ATP production, contains only DNA or RNA (never both), does not grow or divide by binary fission (assembly from parts), not affected by antibiotics, can be crystallised, passes bacterial filters", 1.5), ("Structure: nucleic acid genome - DNA or RNA, single- or double-stranded, linear/ circular/ segmented; protein capsid of capsomeres (helical, icosahedral or complex symmetry) = nucleocapsid; some have a lipid envelope with glycoprotein spikes from host membrane; some carry enzymes (e.g. reverse transcriptase)", 2)],
        """A virus is a very small infectious agent (about 20-300 nm, seen only with an electron microscope) made of genetic material in a protein coat. It is acellular and an obligate intracellular parasite: outside a host cell it is an inert particle (virion), and it can multiply only inside a living cell by taking over the cell's ribosomes, enzymes and energy.
How it differs from bacteria and other living things:
1. It has no cell - no cytoplasm, cell membrane or cell wall, and no ribosomes.
2. It contains only one type of nucleic acid - DNA or RNA, never both (cells have both).
3. It has no metabolism of its own - it makes no ATP and no proteins by itself.
4. It does not grow or divide by binary fission; new virions are assembled from separately made parts.
5. It is not affected by antibiotics (antiviral drugs act on viral steps), passes through bacterial filters and some can be crystallised.
General structure:
1. Genome - DNA or RNA, single-stranded or double-stranded, linear, circular or segmented; RNA genomes may be positive- or negative-sense.
2. Capsid - a protein shell made of subunits (capsomeres) that protects the genome; it has helical (e.g. tobacco mosaic virus), icosahedral (e.g. adenovirus) or complex symmetry (e.g. bacteriophage T4 with head and tail). Capsid plus genome = nucleocapsid.
3. Envelope (in some viruses, e.g. influenza, HIV) - a lipid bilayer taken from the host cell membrane, carrying viral glycoprotein spikes used to attach to host cells; non-enveloped viruses are 'naked'.
4. Some viruses carry enzymes in the virion, e.g. reverse transcriptase in HIV or RNA polymerase in negative-sense RNA viruses."""),
]
C1 = """Case 1: Malaria in a civil servant after a tour to southern Bhutan
A civil servant was on tour to southern Bhutan during the peak monsoon months, and his tour programme required him to stay in villages to study their socio-economic problems. He had to sleep with villagers in their makeshift accommodation without any protection from insects such as mosquitoes. Every day the rainfall was incessant, and the areas around the villages became clogged with stagnant pools of water. He completed the tour and came back to the office. After a few days he started developing intermittent headache, chills and fever. He consulted a physician and told him about his travel in malaria-endemic areas. The physician ordered tests for malaria parasites. You work in the pathology laboratory as the microbiologist, and blood samples from the suspected malaria patient were referred to you. You performed standard tests for malaria parasites. From your training at university, you know that malaria is caused by Plasmodium species and transmitted by female mosquitoes, and that different malaria parasite species infect red blood cells with different patterns of infection."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("QA. Answer the following: (i) List four major species of Plasmodium that cause malaria, and describe the changes seen in the red blood cells infected by each of these parasites. (ii) Which of the four species causes severe malaria? (iii) Do people infected with malaria parasites remain asymptomatic?", 25,
       [("(i) Four species named: P. falciparum, P. vivax, P. ovale, P. malariae (P. knowlesi also infects humans)", 4),
        ("(i) P. falciparum: RBCs of all ages infected, cells NOT enlarged; small delicate ring forms, often several per cell, double chromatin dots, accolé/ appliqué forms; Maurer's clefts; crescent/ banana-shaped gametocytes; trophozoites and schizonts rarely seen in peripheral blood (sequestered); high parasitaemia possible", 3),
        ("(i) P. vivax: prefers reticulocytes (young RBCs); infected cells enlarged and pale; Schüffner's dots; amoeboid trophozoites; schizonts with 12-24 merozoites; round gametocytes", 3),
        ("(i) P. ovale: young RBCs; cells enlarged, oval, with fimbriated (ragged) edges; prominent Schüffner's (James's) dots; compact trophozoites; schizonts with 6-14 (about 8) merozoites", 3),
        ("(i) P. malariae: old RBCs; cells normal size or smaller; band-form trophozoites across the cell; rosette ('daisy-head') schizonts with 6-12 merozoites; coarse pigment; low parasitaemia; Ziemann's dots (rare)", 3),
        ("(ii) P. falciparum causes severe/ complicated malaria: very high parasitaemia, cytoadherence and sequestration of infected RBCs in small vessels (cerebral malaria), severe anaemia, hypoglycaemia, acidosis, kidney failure, ARDS, shock; (P. knowlesi and sometimes P. vivax can also be severe)", 4),
        ("(iii) Yes: asymptomatic parasitaemia occurs in semi-immune people living in endemic areas (acquired immunity controls parasite density); low-density infections; they remain a reservoir for transmission; also dormant liver hypnozoites of P. vivax/ P. ovale cause no symptoms until relapse; P. malariae can persist for years; non-immune travellers usually become ill", 5)],
       """(i) The four classic human malaria species are Plasmodium falciparum, P. vivax, P. ovale and P. malariae (P. knowlesi, a monkey parasite of South-East Asia, also infects people). In thin blood films they change red cells differently:
- P. falciparum: infects red cells of all ages, so parasitaemia can be very high (more than 5-10% of cells). Infected cells are NOT enlarged. Small, fine ring forms, often two or more in one cell, with double chromatin dots and 'accolé' forms on the cell edge; coarse Maurer's clefts may be seen. Mature trophozoites and schizonts stick to blood vessel walls (sequestration), so usually only rings and the characteristic crescent- or banana-shaped gametocytes are seen in peripheral blood.
- P. vivax: prefers young red cells (reticulocytes). Infected cells are enlarged and pale, with fine pink Schüffner's dots; the trophozoite is large and amoeboid; schizonts contain 12-24 merozoites; gametocytes are round and fill the cell.
- P. ovale: also infects young cells; infected cells are enlarged and often oval with ragged (fimbriated) edges and prominent Schüffner's (James's) dots; trophozoites are compact; schizonts contain about 8 (6-14) merozoites.
- P. malariae: prefers older red cells, so parasitaemia is low; infected cells are normal size or smaller; trophozoites often form a band across the cell; schizonts have 6-12 merozoites arranged as a rosette ('daisy head') around coarse dark pigment.
The fever cycle also differs: tertian (48 h) for falciparum, vivax and ovale; quartan (72 h) for malariae.
(ii) P. falciparum causes severe (complicated) malaria. It can infect red cells of any age, giving very high parasitaemia, and infected cells develop knobs (PfEMP1) that make them stick to the endothelium of small vessels and to other cells (cytoadherence, sequestration, rosetting). This blocks blood flow in the brain, kidneys, lungs and placenta, causing cerebral malaria (coma, convulsions), severe anaemia, hypoglycaemia, metabolic acidosis, acute kidney injury, pulmonary oedema/ARDS, jaundice and shock, and it can kill within days. (P. knowlesi, and occasionally P. vivax, can also cause severe disease.)
(iii) Yes, some infected people remain asymptomatic. In endemic areas, adults who have had repeated infections develop partial (semi-) immunity that keeps the number of parasites low, so they carry parasites in their blood without fever (asymptomatic parasitaemia, often at densities below what microscopy can detect). These carriers are an important hidden reservoir: mosquitoes can pick up gametocytes from them and keep transmission going, which is why active case detection and sensitive tests (PCR) are used in elimination programmes. P. vivax and P. ovale also form dormant liver stages (hypnozoites) that cause no symptoms for weeks or months and then relapse, and P. malariae can persist at low levels for years. A non-immune visitor such as this civil servant usually becomes ill."""),
    it("QB. After examination of the samples, you sent the laboratory report to the physician indicating that the samples have a typical P. falciparum infection pattern. As usual, the physician prescribed a common antimalarial drug (chloroquine) to the sick civil servant. After a few days, sadly, the civil servant passed away. A post-mortem blood sample was taken from the deceased patient and, as part of your normal duty, you examined the blood sample. To your surprise, you found a heavy load of live P. falciparum even after administration of the antimalarial drug. What does this finding indicate? How are you going to test this evidence?", 10,
       [("Indicates: chloroquine-resistant P. falciparum (treatment failure); parasites survived/ multiplied despite the drug; (also consider wrong dose, poor absorption/ vomiting, poor-quality drug, late treatment, and that falciparum should be treated with ACT, not chloroquine)", 4),
        ("In vivo test: therapeutic efficacy study (WHO) - give a supervised standard dose, measure parasite counts on days 0, 1, 2, 3, 7, 14, 21, 28 (42); classify as early treatment failure, late failure or adequate response; PCR to tell recrudescence from new infection; check drug blood level", 3),
        ("In vitro and molecular tests: culture the parasites with graded chloroquine concentrations (WHO microtest/ schizont maturation, isotope or SYBR Green assay) to find the IC50; PCR/ sequencing for resistance markers - pfcrt K76T (chloroquine), pfmdr1; kelch13 for artemisinin", 3)],
       """What it indicates: the parasites were not killed by chloroquine - this is evidence of chloroquine-resistant P. falciparum (treatment failure leading to death). P. falciparum is resistant to chloroquine in most of the world, including South Asia, which is why WHO recommends that falciparum malaria be treated with an artemisinin-based combination therapy (ACT), and severe malaria with injectable artesunate. Other causes of failure must also be ruled out: wrong dose or incomplete course, vomiting or poor absorption of the drug, a fake or poor-quality medicine, or treatment started too late in severe disease.
How to test it:
1. In vivo (clinical) test - a WHO therapeutic efficacy study in other patients with falciparum malaria in the area: give a supervised, correct dose of the drug and count parasites on blood films on days 0, 1, 2, 3, 7, 14, 21 and 28; classify the response as early treatment failure, late failure or adequate clinical and parasitological response. PCR genotyping (msp1, msp2) distinguishes a recrudescence (same parasite, true failure) from a new infection, and the drug level in blood can be measured to show that the patient really received an adequate dose.
2. In vitro test - culture the patient's parasites (if collected alive) with a range of chloroquine concentrations (WHO microtest by schizont maturation, radio-isotope or SYBR Green fluorescence assays) and find the concentration that inhibits 50% of growth (IC50); a high IC50 compared with a sensitive reference strain shows resistance.
3. Molecular markers - PCR and sequencing of the parasite DNA for mutations linked to resistance: pfcrt K76T (chloroquine), pfmdr1 (chloroquine and other drugs), and kelch13 (artemisinin partial resistance). Results are reported to the national malaria programme so that treatment policy can be checked."""),
    it("QC. Due to the sad demise of an able civil servant, the Health Ministry ordered an area-wide malaria vector control campaign, and you are part of the team launching it. What vector are you targeting? What are your means to control the vector? What are other non-chemical methods to control malaria vectors?", 15,
       [("Vector: female Anopheles mosquitoes (night/ dusk-dawn biting; breed in clean, slow-moving or stagnant water - rain pools, streams, rice fields); only females take blood", 3),
        ("Chemical/ main means: long-lasting insecticidal nets (LLINs) for everyone, indoor residual spraying (IRS) of walls with approved insecticides (pyrethroids, etc.), larviciding of breeding sites (temephos), space spraying/ fogging in outbreaks, repellents; monitor insecticide resistance; with case detection and treatment", 6),
        ("Non-chemical: source reduction - drain or fill stagnant pools, clear blocked drains, manage water containers; environmental management (intermittent irrigation, clearing vegetation); biological control - larvivorous fish (Gambusia, guppies), Bacillus thuringiensis israelensis (Bti), Bacillus sphaericus; house improvement - screens on windows/ doors, closed eaves; untreated nets, protective clothing; zooprophylaxis; community education and participation (sterile insect/ genetic methods under research)", 6)],
       """Vector: the female Anopheles mosquito. Only the females bite (they need blood to produce eggs); most bite at night, from dusk to dawn, and rest indoors or outdoors depending on the species. They breed in clean, still or slow-moving water such as rain pools, stream edges, seepages and rice fields - exactly the conditions described during the monsoon.
Main (integrated vector management) means of control:
1. Long-lasting insecticidal nets (LLINs) for every sleeping space, with education on correct, nightly use.
2. Indoor residual spraying (IRS) of the inside walls of houses with an approved insecticide, so resting mosquitoes are killed.
3. Larviciding - treating breeding sites that cannot be removed with chemical larvicides (e.g. temephos) or biological larvicides.
4. Space spraying (fogging) only during outbreaks; personal repellents.
5. Monitoring of mosquito density, biting behaviour and insecticide resistance, combined with early diagnosis and full treatment of cases to stop transmission.
Non-chemical methods:
1. Source reduction - drain or fill stagnant pools, clear blocked drains, level ground, remove water-holding containers and tyres; intermittent irrigation of rice fields.
2. Biological control - larvivorous fish such as Gambusia and guppies in ponds and tanks; the bacteria Bacillus thuringiensis israelensis (Bti) and Lysinibacillus (Bacillus) sphaericus as biolarvicides.
3. Environmental and housing improvement - screens on windows and doors, closed eaves, houses sited away from breeding places, clearing bushes near houses.
4. Personal protection - untreated nets, long-sleeved clothing at dusk, keeping cattle near (zooprophylaxis for animal-biting species).
5. Community education and participation in weekly clean-up of breeding sites. (Genetic methods such as the sterile insect technique and gene drive are under research.)"""),
])
PATTERN = STANDARD
