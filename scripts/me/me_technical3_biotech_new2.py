"""ME Technical Paper III (Subject Specialisation Paper), Biotechnology: NEW questions, batch 2 (non-MCQ).
Written by Claude (not from a real paper). 17 short-answer questions (5 marks each, with parts, the layout of the real papers)
and 8 case studies (50 marks each, five questions of 10 marks or a mix such as 10 + 20 + 20, the layout of the 2010 and 2025
papers). Topics differ from the live bank (Ti plasmid, Cry protein, Southern blot, RT-PCR, PCR steps, rDNA steps, DNA structure,
tRNA, GMO/herbicide-resistant rice, agriculture biotechnology cases): restriction enzymes, enzyme kinetics, genetic code and
mutations, lac operon, ELISA, monoclonal antibodies, plant and animal cell culture, microbial growth, Hardy-Weinberg, sequencing,
CRISPR, vaccines, bioinformatics, biosafety levels and the Biosafety Act, protein quantification, biofertilisers; cases on
potato micropropagation, an animal-disease PCR laboratory, DNA barcoding of medicinal plants, a biogas digester, a starter
culture for traditional cheese, pedigree and carrier risk, marker-assisted breeding and ELISA donor screening.
All numbers (fragment sizes, kinetics, counts, probabilities, percentages) are computed by python3 inside this module.
Facts checked on the web (search summaries only; pages not opened): Cas9 PAM/repair (Sander and Joung 2014, PMC), BSL levels
(CDC/BMBL summaries), vaccine types (WHO/HHS), plant barcode rbcL+matK (CBOL 2009 PNAS), African swine fever (WOAH),
Cartagena Protocol and Biosafety Act of Bhutan (as in batch 1). Sources are in each question's ai_review.issues.
Everything is in Claude's own words. Every item is marked new and flagged for the Biotechnology expert; no past-paper
appearance (SOURCE year None). Answer keys: please check before publishing.
"""
import os, runpy, math
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, saq_new, case_new = _c["RUBRIC"], _c["STANDARD"], _c["saq_new"], _c["case_new"]

BATCH = "ME Paper III (Technical, Biotechnology): new questions, batch 2"
GROUP_TAG = "biotechnew2"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "biotechnology"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Biotechnology"
T = TOPIC

S_SANGER = "Source: Thermo Fisher Scientific, What is Sanger sequencing? https://www.thermofisher.com/us/en/home/life-science/sequencing/sequencing-learning-center/capillary-electrophoresis-information/what-is-sanger-sequencing.html (search summary only)"
S_CART = "Source: Secretariat of the CBD, The Cartagena Protocol on Biosafety (adopted 29 Jan 2000, in force 11 Sep 2003) https://www.cbd.int/biosafety/background/ (search summary only)"
S_BTA = "Source: Biosafety Act of Bhutan 2015 (UNEP LEAP / ADB LPR summaries) https://leap.unep.org/en/countries/bt/national-legislation/biosafety-act-bhutan-2015 (search summary only; Bhutan is a Party to the Cartagena Protocol and BAFRA is the competent authority)"
S_CAS = "Source: Sander and Joung, CRISPR-Cas systems for editing, regulating and targeting genomes, Nature Biotechnology 2014 https://pmc.ncbi.nlm.nih.gov/articles/PMC4022601/ (SpCas9: 20-nt guide, NGG PAM, cut about 3 bp upstream of PAM, NHEJ and HDR; search summary only)"
S_BSL = "Source: CDC training, Biosafety (BSL-1 to BSL-4, each level adds to the one below) https://www.cdc.gov/training/quicklearns/biosafety ; BMBL https://www.ncbi.nlm.nih.gov/books/NBK535351/ (search summaries only)"
S_VAC = "Source: HHS vaccines.gov, Vaccine types https://www.hhs.gov/immunization/basics/types/index.html ; WHO, How are vaccines developed? https://who.int/news-room/feature-stories/detail/how-are-vaccines-developed (search summaries only)"
S_BAR = "Source: CBOL Plant Working Group, A DNA barcode for land plants, PNAS 2009 (rbcL + matK recommended core barcode; ITS proposed as an addition by later work) https://pmc.ncbi.nlm.nih.gov/articles/PMC2722355 (search summary only)"
S_ASF = "Source: WOAH, African swine fever https://woah.org/en/disease/african-swine-fever/ (DNA virus of pigs, very high mortality, diagnosis mostly by PCR, control by biosecurity and movement control; search summary only)"

Q = []
def kp_ok(kp, m):
    assert abs(sum(x for _, x in kp) - m) < 1e-9, (m, sum(x for _, x in kp), kp[0][0][:40])
def sa(n, stem, kp, model, issues=()):
    kp_ok(kp, 5)
    Q.append(saq_new(n, T, stem, kp, model, marks=5, issues=issues))

# ---------------------------------------------------------------- short answers 1-6
sites = [1200, 3500, 6900]; L = 8000
frag = [sites[0], sites[1] - sites[0], sites[2] - sites[1], L - sites[2]]
assert sum(frag) == L
sa(1, """Answer the following on restriction enzymes.
a) What are restriction enzymes? How does a bacterium protect its own DNA from its restriction enzyme? (2 marks)
b) A linear DNA molecule of 8,000 bp has EcoRI recognition sites at 1,200 bp, 3,500 bp and 6,900 bp from its left end. How many fragments are produced by complete digestion and what are their sizes? (2 marks)
c) Differentiate between sticky ends and blunt ends. Give one enzyme that produces blunt ends. (1 mark)""",
 [("a) Enzymes (endonucleases) of bacteria that cut DNA at specific short recognition sequences (usually palindromic), a defence against phage; own DNA protected by methylation of the recognition sites by a modification methylase", 2),
  (f"b) Three cuts in a linear molecule give four fragments: {frag[0]}, {frag[1]}, {frag[2]} and {frag[3]} bp (total {sum(frag)} bp)", 2),
  ("c) Sticky (cohesive) ends: staggered cut leaves single-stranded overhangs that base-pair with a complementary end (EcoRI); blunt ends: cut straight across with no overhang (SmaI, EcoRV)", 1)],
 f"a) Restriction enzymes (restriction endonucleases) are bacterial enzymes that recognise a short specific sequence in DNA, often a palindrome of 4 to 8 bp, and cut the DNA there. In bacteria they destroy invading phage DNA. The bacterium's own DNA is protected because a companion modification enzyme (methylase) adds methyl groups to the same recognition sites in its genome, and methylated sites are not cut.\nb) n cuts in a linear molecule give n + 1 fragments, so three sites give four fragments: 0 to 1,200 = {frag[0]} bp; 1,200 to 3,500 = {frag[1]} bp; 3,500 to 6,900 = {frag[2]} bp; 6,900 to 8,000 = {frag[3]} bp. The sum is {sum(frag)} bp, which checks with the original length.\nc) Sticky ends: the enzyme cuts the two strands at different points, leaving short single-stranded overhangs that can pair with any complementary overhang; this makes ligation easy (EcoRI). Blunt ends: the enzyme cuts both strands at the same position, leaving no overhang (for example SmaI, EcoRV); they can be joined by ligase but less efficiently.")

Vmax, Km = 80.0, 4.0
v2 = Vmax * 2 / (Km + 2); s90 = 9 * Km
sa(2, f"""An enzyme obeys Michaelis-Menten kinetics with Vmax = {Vmax:.0f} umol/min and Km = {Km:.0f} mM.
a) Write the Michaelis-Menten equation and state what Km means. (1 mark)
b) Calculate the reaction velocity at a substrate concentration of 2 mM. (2 marks)
c) At what substrate concentration will the velocity be 90 percent of Vmax? (2 marks)""",
 [("a) v = Vmax [S] / (Km + [S]); Km = substrate concentration at which v = Vmax/2 (a measure of affinity, lower Km = higher affinity)", 1),
  (f"b) v = 80 x 2 / (4 + 2) = {v2:.2f} umol/min", 2),
  (f"c) 0.9 = [S]/(Km + [S]) gives [S] = 9 Km = {s90:.0f} mM", 2)],
 f"a) v = Vmax[S]/(Km + [S]). Km is the substrate concentration at which the velocity is half of Vmax; a small Km means the enzyme reaches half its top speed at low substrate, i.e. high affinity.\nb) v = (80 x 2)/(4 + 2) = 160/6 = {v2:.2f} umol/min.\nc) Put v = 0.9 Vmax: 0.9 = [S]/(Km + [S]), so 0.9 Km + 0.9 [S] = [S], hence [S] = 9 Km = 9 x 4 = {s90:.0f} mM. (This shows why it is hard to saturate an enzyme: 90 percent of Vmax needs nine times Km.)")

mrna = "GCAUGGCUAAAUGGUGAUCC"
codon = {"AUG": "Met", "GCU": "Ala", "AAA": "Lys", "UGG": "Trp", "UGA": "Stop"}
i0 = mrna.index("AUG"); cods = [mrna[j:j + 3] for j in range(i0, len(mrna) - 2, 3)]
prot = []
for c_ in cods:
    prot.append(codon[c_])
    if c_ == "UGA": break
assert prot == ["Met", "Ala", "Lys", "Trp", "Stop"], prot
sa(3, f"""Answer the following on the genetic code and mutations.
a) State four properties of the genetic code. (2 marks)
b) Translate the mRNA 5'-{mrna}-3', showing the codons and the amino acids (AUG = Met, GCU = Ala, AAA = Lys, UGG = Trp, UGA = stop). (2 marks)
c) Name the type of point mutation (silent, missense or nonsense) in which a codon changes (i) to another amino acid and (ii) to a stop codon. (1 mark)""",
 [("a) Triplet; degenerate (redundant); non-overlapping, commaless; nearly universal; start codon AUG; three stop codons (any four, 0.5 each)", 2),
  (f"b) Reading starts at the first AUG: {' '.join(cods[:5])}; protein = Met-Ala-Lys-Trp, then stop (UGA); the leading GC is not translated", 2),
  ("c) (i) missense; (ii) nonsense (silent = same amino acid)", 1)],
 f"a) The code is a triplet code (three bases code for one amino acid); degenerate (most amino acids have more than one codon); non-overlapping and read without gaps from a fixed start; nearly universal in all organisms; it starts with AUG (methionine) and ends at one of three stop codons (UAA, UAG, UGA) that code for no amino acid.\nb) Translation begins at the first AUG, so the leading GC is ignored. Codons: {' | '.join(cods[:5])}. Amino acids: Met - Ala - Lys - Trp, then UGA is a stop codon, so the peptide has four amino acids and the last bases (UCC) are not translated.\nc) (i) A change that makes a codon code for a different amino acid is a missense mutation. (ii) A change that makes a codon into a stop codon is a nonsense mutation and gives a shortened protein. A change to a synonymous codon (same amino acid) is a silent mutation.")

sa(4, """Answer the following on the lac operon of E. coli.
a) Name the main parts of the lac operon and state the function of the lacI gene. (2 marks)
b) Predict, with reasons, the level of lac operon expression in cells grown (i) with lactose but no glucose, (ii) with both glucose and lactose, and (iii) with neither lactose nor an inducer. (2 marks)
c) What is IPTG and why is it preferred to lactose in the laboratory? (1 mark)""",
 [("a) Regulatory gene lacI (repressor), promoter, operator, structural genes lacZ (beta-galactosidase), lacY (permease), lacA (transacetylase); lacI makes the repressor that binds the operator", 2),
  ("b) (i) high: inducer (allolactose) removes repressor and cAMP-CAP is high; (ii) low: glucose keeps cAMP low (catabolite repression) so little transcription; (iii) very low/ off: repressor bound to operator", 2),
  ("c) IPTG = isopropyl thiogalactoside, a gratuitous inducer that binds the repressor but is not broken down, so induction stays constant", 1)],
 "a) The lac operon has a promoter, an operator, and three structural genes: lacZ (beta-galactosidase, splits lactose), lacY (lactose permease, carries lactose in) and lacA (transacetylase). The separate lacI gene makes the Lac repressor protein, which binds to the operator and blocks RNA polymerase when no lactose is present.\nb) (i) Lactose without glucose: some lactose is changed to allolactose, which binds the repressor and releases it from the operator; low glucose means high cAMP, so the cAMP-CAP complex helps RNA polymerase bind: expression is high. (ii) Glucose and lactose: the repressor is released, but glucose keeps cAMP low, so CAP is inactive and transcription is low (catabolite repression); the cell uses glucose first. (iii) No lactose: the repressor stays on the operator and expression is very low (basal level).\nc) IPTG (isopropyl beta-D-thiogalactopyranoside) mimics allolactose and inactivates the repressor, but the cell cannot break it down, so the level of induction stays steady. It is used to switch on genes cloned under lac-type promoters.",
 issues=["Textbook level (Jacob-Monod model); no web source needed."])

sa(5, """Answer the following on the ELISA technique.
a) Describe the steps of an indirect ELISA used to detect antibodies to a virus in a serum sample. (3 marks)
b) What are the roles of the positive control, the negative control and the cut-off value? (2 marks)""",
 [("a) Coat wells with viral antigen; block with BSA/ casein; add diluted serum (antibodies bind antigen), wash; add enzyme-labelled anti-species secondary antibody, wash; add substrate (e.g. TMB) to give colour; stop reaction and read absorbance in a plate reader", 3),
  ("b) Positive control shows the assay works; negative control gives the background; cut-off (from negative controls) separates positive from negative samples; results close to it are repeated", 2)],
 "a) (1) Wells of a microtitre plate are coated with the viral antigen, which sticks to the plastic. (2) Unused surface is blocked with a protein such as BSA or casein to stop non-specific binding. (3) The diluted serum is added; any specific antibodies bind the antigen; unbound material is washed away. (4) A secondary antibody that recognises the species' antibodies and is linked to an enzyme (horseradish peroxidase or alkaline phosphatase) is added and washed. (5) The substrate (for example TMB) is added; the enzyme turns it into a coloured product. (6) The reaction is stopped with acid and absorbance is read in a plate reader; the colour is proportional to the antibody present.\nb) The positive control (known positive serum) must give a strong signal, proving the reagents and steps worked. The negative control (known negative serum) gives the background level and shows there is no contamination or non-specific binding. The cut-off value, calculated from the negative controls (for example mean plus a set number of standard deviations, as stated in the kit), is the absorbance above which a sample is called positive; samples near it are retested.",
 issues=["Textbook level; the exact cut-off rule differs between kits."])

sa(6, """Answer the following on monoclonal antibodies.
a) Describe how monoclonal antibodies are produced by the hybridoma technique. (3 marks)
b) Why is HAT medium used in the selection of hybridomas? (1 mark)
c) Give two uses of monoclonal antibodies. (1 mark)""",
 [("a) Immunise a mouse; take antibody-producing B cells from spleen; fuse with myeloma cells (PEG); select hybrids; screen supernatants (ELISA) for the wanted antibody; clone single hybridoma by limiting dilution; grow in culture or ascites to get antibody", 3),
  ("b) HAT (hypoxanthine, aminopterin, thymidine) kills unfused myeloma cells (HGPRT-deficient, de novo pathway blocked by aminopterin); unfused B cells die naturally; only hybrids survive", 1),
  ("c) Diagnostic kits (pregnancy tests, ELISA), cancer and autoimmune therapy, purification (immunoaffinity), blood group typing (any two, 0.5 each)", 1)],
 "a) A mouse is immunised with the antigen, so its B cells make many different antibodies. Spleen B cells are removed and fused, using polyethylene glycol, with myeloma (cancer) cells that grow for ever but make no antibody of their own. Fused cells (hybridomas) are selected, the culture fluid of each is tested (for example by ELISA) for the wanted antibody, and the best hybridoma is cloned by limiting dilution so that all cells come from one cell. These monoclonal cells are grown in flasks, bioreactors or in the mouse peritoneum to harvest large amounts of identical antibody.\nb) The myeloma cells used lack the enzyme HGPRT. In HAT medium aminopterin blocks the main (de novo) route of nucleotide synthesis, so cells must use the salvage route with hypoxanthine and thymidine. Unfused myeloma cells cannot, because they lack HGPRT, and die; unfused B cells die after a short time; hybrids have HGPRT from the B cell and the immortality of the myeloma, so only they grow.\nc) Uses: rapid diagnostic tests (pregnancy and infectious-disease kits) and ELISA; treatment of cancers and autoimmune diseases (for example antibody drugs); affinity purification of proteins; blood grouping.",
 issues=["Textbook level (Kohler and Milstein hybridoma method)."])

# ---------------------------------------------------------------- 7-12
sa(7, """Answer the following on plant tissue culture.
a) Define totipotency, explant and callus. (2 marks)
b) How does the ratio of auxin to cytokinin in the medium influence shoot and root formation? (1.5 marks)
c) List the stages of micropropagation. (1.5 marks)""",
 [("a) Totipotency: ability of a cell to form a whole plant; explant: piece of plant tissue put into culture; callus: unorganised mass of dividing cells", 2),
  ("b) High cytokinin : auxin favours shoots; high auxin : cytokinin favours roots; about equal gives callus (Skoog and Miller)", 1.5),
  ("c) Stage 0 stock plant preparation; 1 establishment (sterilised explant); 2 multiplication; 3 rooting; 4 hardening and transfer to soil", 1.5)],
 "a) Totipotency is the ability of a living plant cell to divide and develop into a complete plant. An explant is the piece of tissue (leaf, node, meristem, embryo) taken from the plant and placed on the medium. Callus is an unorganised mass of dividing, undifferentiated cells formed on the explant.\nb) The balance of the two hormone groups steers development: a high cytokinin to auxin ratio promotes shoot formation, a high auxin to cytokinin ratio promotes root formation, and similar levels favour callus growth.\nc) Micropropagation stages: preparation of the healthy mother plant; establishment of a surface-sterilised explant on medium; multiplication of shoots by repeated subculture; rooting of the shoots; and hardening (acclimatisation) of the plantlets in a humid, shaded greenhouse before planting out.",
 issues=["Textbook level (Murashige and Skoog medium; Skoog and Miller hormone balance)."])

sa(8, """Answer the following on animal cell culture.
a) Distinguish between a primary culture, a finite cell line and a continuous cell line. (2 marks)
b) Name four components of a complete animal cell culture medium and give the role of each. (2 marks)
c) Name two types of contamination in cell culture and one measure to prevent them. (1 mark)""",
 [("a) Primary: cells taken directly from tissue, limited life; finite line: subcultured cells that stop dividing after a limited number of passages (senescence); continuous line: transformed/ immortal cells that grow indefinitely (HeLa)", 2),
  ("b) Basal medium (nutrients: glucose, amino acids, vitamins, salts); serum (growth factors, attachment); buffer system/ CO2-bicarbonate with phenol red (pH); antibiotics (control bacteria); L-glutamine (any four, 0.5 each)", 2),
  ("c) Bacteria, fungi/ yeast, mycoplasma or cross-contamination by other cell lines; prevention: aseptic technique in a biosafety cabinet, filtered medium, regular testing", 1)],
 "a) A primary culture is made directly from the tissue of an animal and has a limited life span. A finite cell line arises when a primary culture is subcultured; it divides for a limited number of passages and then stops (senescence). A continuous (immortal) cell line, for example HeLa, has undergone a change that lets it divide indefinitely.\nb) Basal medium supplies sugars, amino acids, vitamins and salts; serum (usually 5 to 10 percent) supplies growth factors, attachment factors and carrier proteins; a bicarbonate buffer under 5 percent CO2, with phenol red as indicator, holds the pH near 7.4; antibiotics reduce bacterial growth; glutamine is an important amino acid and energy source.\nc) Bacteria, fungi and mycoplasma are common contaminants (cross-contamination with another cell line also happens). Work in a class II biosafety cabinet with strict aseptic technique, use filter-sterilised medium, keep new cultures in quarantine and test regularly for mycoplasma.",
 issues=["Textbook level."])

N0 = 5e5; Nt = 8e6; hrs = 4.0
gens = math.log2(Nt / N0); gtime = hrs * 60 / gens; N6 = N0 * 2 ** (6 * 60 / gtime)
assert abs(gens - 4) < 1e-9 and abs(gtime - 60) < 1e-9 and abs(N6 - 3.2e7) < 1
sa(9, f"""A bacterial culture in exponential growth has {N0:.1e} cells/mL at time zero and {Nt:.1e} cells/mL after {hrs:.0f} hours.
a) Name and briefly describe the four phases of a bacterial growth curve. (2 marks)
b) Calculate the number of generations and the generation (doubling) time. (2 marks)
c) How many cells/mL would be present after 6 hours of exponential growth from time zero? (1 mark)""",
 [("a) Lag (adaptation, no increase), log/ exponential (maximum rate), stationary (growth = death, nutrient limits), death/ decline phase", 2),
  (f"b) n = log2(8.0e6 / 5.0e5) = log2(16) = {gens:.0f} generations; generation time g = 240 min / 4 = {gtime:.0f} min", 2),
  (f"c) 360 min / 60 min = 6 generations; N = 5.0e5 x 2^6 = {N6:.1e} cells/mL", 1)],
 f"a) Lag phase: cells adjust to the medium and make enzymes; no increase in number. Log (exponential) phase: cells divide at a constant, maximum rate and the number doubles every generation time. Stationary phase: nutrients run low and wastes build up, so new cells formed balance the cells that die. Death phase: death exceeds division and the viable count falls.\nb) Number of generations n = log2(N/N0) = log2({Nt:.1e}/{N0:.1e}) = log2(16) = {gens:.0f}. Generation time g = time/n = {hrs:.0f} h x 60 / {gens:.0f} = {gtime:.0f} minutes.\nc) In 6 hours the number of generations = 360/60 = 6, so N = N0 x 2^6 = {N0:.1e} x 64 = {N6:.1e} cells/mL.")

q2 = 1 / 2500; q = math.sqrt(q2); p = 1 - q; carrier = 2 * p * q
assert abs(q - 0.02) < 1e-12 and abs(carrier - 0.0392) < 1e-12
sa(10, """Answer the following on population genetics.
a) State the Hardy-Weinberg principle and two conditions needed for a population to stay in Hardy-Weinberg equilibrium. (2 marks)
b) An autosomal recessive disorder affects 1 in 2,500 newborns in a large randomly mating population. Calculate the frequencies of the recessive allele (q) and the dominant allele (p), and the percentage of the population who are carriers. (3 marks)""",
 [("a) In a large randomly mating population with no selection, mutation, migration or drift, allele and genotype frequencies stay constant: p + q = 1 and p2 + 2pq + q2 = 1; any two conditions (random mating, large size, no mutation, no migration, no selection)", 2),
  (f"b) q2 = 1/2500 = 0.0004, q = {q:.2f}", 1),
  (f"b) p = 1 - q = {p:.2f}", 1),
  (f"b) Carriers = 2pq = 2 x {p:.2f} x {q:.2f} = {carrier:.4f}, about {carrier * 100:.2f} percent (1 in about {1 / carrier:.0f})", 1)],
 f"a) The Hardy-Weinberg principle says that in a large, randomly mating population, in which there is no mutation, migration (gene flow), natural selection or genetic drift, the allele frequencies and the genotype frequencies do not change from generation to generation. With two alleles, p + q = 1 and the genotype frequencies are p2 + 2pq + q2 = 1.\nb) Affected persons are homozygous recessive, so q2 = 1/2500 = 0.0004 and q = sqrt(0.0004) = {q:.2f}. Then p = 1 - 0.02 = {p:.2f}. Carriers are heterozygotes: 2pq = 2 x {p:.2f} x {q:.2f} = {carrier:.4f}, i.e. about {carrier * 100:.2f} percent of the population, or roughly 1 person in {1 / carrier:.0f}. Note that carriers are far more common than affected people.")

sa(11, """Answer the following on DNA sequencing.
a) Explain the principle of the Sanger (chain termination) method. (2 marks)
b) Give two differences between Sanger sequencing and next-generation sequencing (NGS). (2 marks)
c) Give one application of NGS in public health. (1 mark)""",
 [("a) DNA polymerase copies a template from a primer using normal dNTPs plus a small amount of fluorescent ddNTPs (no 3'-OH) that stop the chain at random positions; fragments of every length are separated by capillary electrophoresis and the colours read in order give the sequence", 2),
  ("b) NGS reads millions of fragments in parallel (Sanger one at a time/ per reaction); NGS gives huge throughput at low cost per base but shorter reads; Sanger gives longer, very accurate reads for single fragments (any two)", 2),
  ("c) Genomic surveillance of pathogens (virus variants, drug resistance), tracing outbreaks, diagnosis of genetic disease", 1)],
 "a) In Sanger sequencing a primer is extended on a single-stranded template by DNA polymerase. The mixture contains ordinary nucleotides and a small amount of dideoxynucleotides (ddNTPs), each labelled with a different fluorescent dye. A ddNTP has no 3' hydroxyl group, so when it is added the strand cannot grow and stops. This gives fragments ending at every base position. They are separated by size in capillary electrophoresis; the colour of the dye at the end of each fragment, read from shortest to longest, gives the sequence.\nb) (1) NGS sequences millions of DNA fragments at the same time (massively parallel), while Sanger reads one fragment per reaction, so NGS gives far higher throughput and much lower cost per base. (2) NGS reads are usually shorter and need computer assembly, whereas Sanger gives longer, highly accurate reads of one defined fragment, used to confirm clones and variants.\nc) NGS is used to sequence whole genomes of viruses and bacteria to follow variants, find drug-resistance genes and trace the spread of outbreaks (genomic surveillance); it is also used to find the cause of rare inherited diseases.",
 issues=[S_SANGER])

sa(12, """Answer the following on genome editing.
a) Describe how the CRISPR-Cas9 system cuts a target DNA sequence. (3 marks)
b) How do the repair pathways NHEJ and HDR differ in their outcome? (1 mark)
c) State one ethical concern about genome editing in humans. (1 mark)""",
 [("a) Guide RNA (about 20 nt, with the scaffold) pairs with the target DNA next to a PAM (5'-NGG-3' for SpCas9); Cas9 nuclease is guided to this site and cuts both strands about 3 bp upstream of PAM (double-strand break); changing the guide changes the target", 3),
  ("b) NHEJ: quick, error-prone, small insertions/ deletions that can disrupt a gene (knock-out); HDR: uses a donor template for precise change/ insertion (knock-in), less efficient, mainly in dividing cells", 1),
  ("c) Germline editing is inherited by future generations without their consent; off-target mutations; unequal access/ 'designer babies'; need for regulation (any one)", 1)],
 "a) CRISPR-Cas9 has two parts: the Cas9 enzyme (a nuclease) and a guide RNA of about 20 nucleotides whose sequence matches the chosen target. The guide RNA leads Cas9 to the DNA that matches it and that lies next to a short PAM sequence (5'-NGG-3' for Cas9 of Streptococcus pyogenes). Cas9 then cuts both strands of the DNA, about three base pairs from the PAM, making a double-strand break. By designing a new guide RNA any site next to a PAM can be targeted.\nb) The cell repairs the break in one of two ways. Non-homologous end joining (NHEJ) is fast but error-prone and often leaves small insertions or deletions that disable the gene (gene knock-out). Homology-directed repair (HDR) copies from a donor template supplied by the scientist and so can make a precise change or insert a new sequence, but is less efficient and works mainly in dividing cells.\nc) Changes made to embryos or germ cells are passed on to future generations who cannot consent; off-target cuts may cause new mutations; and uneven access or use for enhancement rather than treatment raises fairness concerns, so strict regulation is needed.",
 issues=[S_CAS])

# ---------------------------------------------------------------- 13-17
sa(13, """Answer the following on vaccines.
a) Name four types of vaccine and give one example of each. (3 marks)
b) Explain why a booster dose gives a stronger and longer-lasting immune response than the first dose. (2 marks)""",
 [("a) Live attenuated (MMR, BCG, oral polio); inactivated/ killed (injectable polio, rabies); subunit/ toxoid/ conjugate (hepatitis B, tetanus toxoid, Hib); mRNA or viral-vector (COVID-19 vaccines) (any four types with example, 0.75 each)", 3),
  ("b) First dose gives a primary response (slow, low IgM then IgG) and memory B and T cells; booster triggers a secondary response: memory cells react quickly, produce more, higher-affinity IgG (affinity maturation) and expand memory", 2)],
 "a) (1) Live attenuated vaccines use a weakened form of the microbe, for example MMR, BCG and oral polio vaccine. (2) Inactivated vaccines use killed microbes, for example injectable polio and rabies vaccine. (3) Subunit, toxoid or conjugate vaccines use only a part of the microbe or an inactivated toxin, for example the recombinant hepatitis B vaccine and tetanus toxoid. (4) Genetic vaccines (mRNA or viral vector) deliver instructions so that our own cells make an antigen, for example the COVID-19 mRNA vaccines.\nb) The first dose causes a primary response: it is slow, antibody levels are low and mainly IgM at first, but memory B and T cells are formed. A booster meets these memory cells, which respond within days, multiply more, switch to IgG and, through affinity maturation, make antibodies that bind more strongly. The antibody level is higher, lasts longer and the pool of memory cells grows.",
 issues=[S_VAC])

seq = "ATGCGCGATATCGCGTAGCCGCGATTAGGCCGCATATGCGC"
gc = (seq.count("G") + seq.count("C")); n_ = len(seq); gcp = 100 * gc / n_
tm = 4 * (seq[:20].count("G") + seq[:20].count("C")) + 2 * (seq[:20].count("A") + seq[:20].count("T"))
sa(14, f"""Answer the following on bioinformatics.
a) Name one database each for nucleotide sequences, protein sequences and protein 3-D structures. (1.5 marks)
b) What does the BLAST program do and what does a very small E-value mean? (1.5 marks)
c) A DNA sequence is {seq}. Calculate its length and its GC content in percent. (2 marks)""",
 [("a) Nucleotide: GenBank (NCBI)/ ENA/ DDBJ; protein: UniProt/ Swiss-Prot; structures: Protein Data Bank (PDB)", 1.5),
  ("b) BLAST aligns a query sequence with a database to find similar sequences (homologues); a very small E-value means the match is very unlikely to occur by chance, so it is statistically significant", 1.5),
  (f"c) Length = {n_} nt; G + C = {gc}; GC content = {gc}/{n_} x 100 = {gcp:.1f} percent", 2)],
 f"a) Nucleotide sequences: GenBank at NCBI (with ENA and DDBJ as partners). Protein sequences: UniProt (including Swiss-Prot). Three-dimensional structures: the Protein Data Bank (PDB).\nb) BLAST (Basic Local Alignment Search Tool) compares a query sequence with a database and lists the sequences that align best, which helps to identify a gene, a species or a related protein. The E-value is the number of matches with the same score expected by chance in a database of that size; a very small value (for example 1e-50) means the match is highly significant and the sequences are probably homologous.\nc) Counting gives a length of {n_} nucleotides, with {seq.count('G')} G and {seq.count('C')} C = {gc} G + C. GC content = {gc}/{n_} x 100 = {gcp:.1f} percent.",
 issues=["Database names are standard; GC count done by python3."])

sa(15, """Answer the following on biosafety.
a) Describe the four biosafety levels (BSL-1 to BSL-4) with one type of work suited to each. (3 marks)
b) State the main objective of the Cartagena Protocol on Biosafety and name the Bhutanese law that deals with genetically modified organisms. (2 marks)""",
 [("a) BSL-1: well-characterised agents not causing disease in healthy adults, open bench, standard practice (non-pathogenic E. coli); BSL-2: moderate hazard, biosafety cabinet for aerosols, PPE, restricted access (Salmonella, hepatitis B work); BSL-3: serious or lethal disease by inhalation, negative-pressure lab, respiratory protection (Mycobacterium tuberculosis cultures); BSL-4: dangerous exotic agents, Class III cabinet or positive-pressure suit (Ebola virus)", 3),
  ("b) Cartagena Protocol: ensure safe transfer, handling and use of living modified organisms (LMOs) that may harm biodiversity and human health, precautionary approach, advance informed agreement; Bhutan: Biosafety Act of Bhutan 2015", 2)],
 "a) Each biosafety level adds controls to those of the level below. BSL-1: work with well-characterised agents that do not usually cause disease in healthy adults (for example non-pathogenic E. coli K-12); open bench, handwashing and standard microbiological practice. BSL-2: agents of moderate hazard (for example Salmonella or hepatitis B virus work); training, PPE, restricted access and a biosafety cabinet for procedures that make aerosols. BSL-3: agents that can cause serious or lethal disease through inhalation (for example Mycobacterium tuberculosis cultures); controlled access, negative air pressure, all work in cabinets and respiratory protection. BSL-4: dangerous exotic agents with a high risk of life-threatening disease (for example Ebola virus); Class III cabinets or full positive-pressure suits and an isolated building.\nb) The Cartagena Protocol on Biosafety (under the Convention on Biological Diversity) aims to ensure the safe transfer, handling and use of living modified organisms resulting from modern biotechnology that may harm biodiversity or human health, using the precautionary approach and advance informed agreement for transboundary movements. In Bhutan the matter is regulated by the Biosafety Act of Bhutan 2015.",
 issues=[S_BSL, S_CART, S_BTA])

a0, b0 = 0.05, 0.010
c_dil = (0.45 - a0) / b0; c_orig = c_dil * 10; mass = c_orig * 2.0
assert abs(c_dil - 40) < 1e-9 and abs(c_orig - 400) < 1e-9 and abs(mass - 800) < 1e-9
sa(16, """Answer the following on protein purification and measurement.
a) Explain the principle of (i) ion-exchange chromatography and (ii) affinity chromatography. (2 marks)
b) In a Bradford assay the standard curve is a straight line A595 = 0.050 + 0.010 x c, where c is the protein concentration in ug/mL. A protein extract was diluted 1 in 10 and gave A595 = 0.450. Calculate the protein concentration of the original extract and the total protein in 2.0 mL of it. (3 marks)""",
 [("a) (i) Charged resin binds proteins of opposite net charge; bound proteins eluted by raising salt concentration or changing pH; (ii) a ligand fixed on the beads binds the target protein specifically (e.g. antibody, His-tag on nickel); other proteins wash through; target eluted with free ligand/ imidazole", 2),
  ("b) Diluted extract: c = (0.450 - 0.050)/0.010 = 40 ug/mL", 1),
  ("b) Original extract = 40 x 10 = 400 ug/mL", 1),
  ("b) Total in 2.0 mL = 400 x 2.0 = 800 ug (0.8 mg)", 1)],
 f"a) (i) Ion-exchange chromatography separates proteins by net charge. The column resin carries fixed charges (for example positive in an anion exchanger); proteins with the opposite charge stick, the others pass through, and the bound proteins are eluted by increasing the salt concentration or changing the pH. (ii) Affinity chromatography uses a specific interaction: a ligand (an antibody, a substrate analogue, or nickel for a His-tagged protein) is attached to the beads; only the target protein binds; everything else is washed away and the target is released with free ligand (for example imidazole).\nb) For the diluted sample 0.450 = 0.050 + 0.010 c, so c = 0.400/0.010 = {c_dil:.0f} ug/mL. The extract was diluted 1 in 10, so the original is {c_dil:.0f} x 10 = {c_orig:.0f} ug/mL. In 2.0 mL there are {c_orig:.0f} x 2.0 = {mass:.0f} ug = 0.8 mg of protein.")

sa(17, """Answer the following on microbes in agriculture and the environment.
a) Name four types of biofertiliser and state the role of each in crop production. (3 marks)
b) Define bioremediation and give two examples of how microorganisms are used for it. (2 marks)""",
 [("a) Rhizobium (nitrogen fixation in legume root nodules); Azotobacter/ Azospirillum (free-living or associative nitrogen fixers); phosphate-solubilising bacteria/ fungi (release phosphate); mycorrhiza (improve water and phosphorus uptake); blue-green algae/ Azolla (nitrogen in rice fields) (any four, 0.75 each)", 3),
  ("b) Use of living organisms (mainly microbes) to degrade or remove pollutants; examples: oil-degrading Pseudomonas for oil spills; anaerobic and aerobic microbes in sewage treatment; mercury-resistant bacteria; composting of waste (any two, 1 each)", 2)],
 "a) Rhizobium lives in nodules on the roots of legumes (beans, soybean) and fixes atmospheric nitrogen into ammonia for the plant. Azotobacter (free-living) and Azospirillum (associated with roots) fix nitrogen without nodules, mostly for cereals and vegetables. Phosphate-solubilising bacteria and fungi dissolve insoluble phosphates in soil so that crops can take them up. Mycorrhizal fungi form a network on roots that increases uptake of water and phosphorus. (Blue-green algae and Azolla supply nitrogen in rice fields.) Biofertilisers reduce the need for chemical fertiliser and suit organic farming.\nb) Bioremediation is the use of living organisms, mainly microorganisms, to break down or remove pollutants from soil, water or air. Examples: bacteria such as Pseudomonas that degrade the hydrocarbons of oil spills; the microbial communities of sewage treatment plants that remove organic matter; bacteria that detoxify heavy metals such as mercury; and composting, in which microbes convert organic waste into compost.",
 issues=["Textbook level."])
assert len(Q) == 17
