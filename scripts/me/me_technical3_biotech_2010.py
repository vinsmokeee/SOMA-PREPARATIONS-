"""ME Technical Paper III (Subject Specialisation Paper), Biotechnology, BCSE 2010 - real paper (RCSC PDF; exam held 24
November 2010). First Python module for Biotechnology: the live 2015, 2018, 2021, 2023 and 2025 Biotechnology papers were
loaded from SQL files (supabase/data/me_technical3_biotech*_questions_only.sql). This module only ADDS (ADDS_TO_PAPER =
True): it deletes nothing and does not re-create the Biotechnology pattern. PATTERN = STANDARD, which matches the live 2025
Biotechnology blueprint (30 MCQ x 1; 4 short answers x 5; Case I or Case II x 50, answer any 1).
The PDF has a text layer: the text was taken with pdftotext and compared with the page images. The cover says nine pages:
pages 1-9 are all present. No figures or tables. Printed layout = STANDARD (30 MCQs, four short answers x 5, two 50-mark
case studies); the case questions printed no marks.
Repeats (already live for Biotechnology; recorded as 2010 appearances, NOT loaded and not padded):
- MCQs 7 (gene pairs on separate chromosome pairs assort independently at), 11 (purple x white gives pink - live word for
  word), 14 (plasmids are important in biotechnology because), 21 (SNP detection by extending a primer by a single base),
  24 (unit of measure of recombination frequency), 18 (time between the onset of infection and reproduction of the
  pathogen - live word for word), 30 (position of a gene whose alleles contribute to quantitative
  variation) - the later papers reused them.
- Short answer 2 (explain the procedure and steps of PCR; how many different 10-nucleotide-pair DNA molecules are
  possible): its main ask repeats the live short answer 'What are the basic steps of polymerase chain reaction (PCR)?
  Explain ...' - left out (recorded).
- Case 1 c (rice cultivar A resistant to blast, cultivar B with traits liked by Bhutanese farmers - conventional breeding
  and selection) = the live Case I question 5 (the same question set for wheat stripe rust). Case 1 e (should seed
  industries be allowed to engineer such sterile seeds to protect their intellectual property) = the live Case II
  question 1 ('possible benefits of Terminator technology, or is it simply a means to exercise control over farmers'
  right to grow their own seed?'). Both left out (recorded).
So this module has 23 MCQs (22 real + 1 new), 3 short answers, Case 1 (3 questions) and Case 2 (5 questions).
Kept although similar (different questions): MCQ 23 (the program family that searches sequence databases is BLAST) beside
the live 'What does the BLAST tool do?'; MCQ 26 (enzyme that makes DNA on an RNA template) beside the live 'Reverse
transcriptase is' (an RNA-dependent DNA polymerase); MCQ 27 (microarray on glass = DNA chip) beside the live 'primary
purpose of microarrays'; short answer 4 (Mendel's law and the guinea pig 29 black : 9 white cross) beside the live
'Explain Gregor Mendel's monohybrid cross in pea'; Case 1 a (should Bhutan choose GMOs or conventional breeding) beside
the live 'Is genetic engineering different from classical breeding ... Is GMO the answer?'; Case 1 b (what a GMO is and how
to make one) beside the live 'Expand GMO ... How is a GMO different from a hybrid?'; Case 2 e (moral implications of
herbicide resistance moving to a native plant) beside the live Case I question 6 (would you bring an insect-resistant GMO
rice with gene flow, keeping in mind the Seed Act).
Replaced by a new MCQ (marked new): 17 ('transfer of DNA from one bacterial cell to another can be done by' plasmid or
bacteriophage - both are right (conjugation and transduction), and 'virus' includes phages) -> N1.
Keys noted: MCQ 2 keyed protein (Griffiths, Introduction to Genetic Analysis: 'proteins are the main determinants of the
basic structural and physiological properties of an organism'); MCQ 8 keyed interphase (chromosomes are not condensed);
MCQ 20 keyed 'both a and c' (amino acid sequencing and peptide
fingerprinting, as Ingram found the sickle-cell change) - FLAGGED; MCQ 21 is a repeat (not loaded).
Fixed from the PDF: MCQ 8 'cromatids' -> 'chromatids'; 9 'Heterochomatin' -> 'Heterochromatin'; 13 'Epistatis' ->
'Epistasis'; 4/16/1 small grammar left as printed where harmless; short answer 4 'geneotypes' -> 'genotypes', 'offsprings'
-> 'offspring'.
Updated Bhutan details (founder rule - 2010 facts may be out of date): Case 1 a and d printed '55% food self sufficiency'
and '100% food self sufficiency in the first year of 10th FYP' (2008-2013 plan) - reworded to 'raise food
self-sufficiency' and 'within a year'; 'Ministry of Agriculture' -> 'Ministry of Agriculture and Livestock'. Case 2
'Sorchum' is read as Sochum/ Shochum (Potamogeton distinctus), the most serious weed of rice in Bhutan (WSSA weed
profile, https://old.wssa.net/wp-content/uploads/Potamogeton-distinctus.pdf ; NPPC Pests of Bhutan,
https://pestsofbhutan.nppc.gov.bt/crop-and-pest-identification/weeds/); 'RNR-RDC Bajo' kept as printed (a scenario).
Model answers cite the Biosafety Act of Bhutan 2015, which prohibits the import, transit, use, intentional introduction
and research of GMOs capable of reproducing, while non-reproducible GM food and feed need risk assessment and approval
(ADB Law and Policy Reform, https://lpr.adb.org/resource/biosafety-act-bhutan-2015 ; FAO GM Foods Platform country page,
https://www.fao.org/gm-platform/browse-information/country-details/bhutan/en).
Re-layout: short answers 1 and 4 split into a)/b) with marks (2 + 3); short answer 3 = five definitions x 1. Case 1 (after
dropping c and e) re-marked a 15, b 20, d 15 = 50; Case 2 a-e 10 each = 50.
Founder rule (2 Dec 2026): Claude writes all Biotechnology answers (textbook level) - every item is for the Biotechnology
expert to check.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy, json as _json
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Biotechnology): BCSE 2010, batch 1"
GROUP_TAG = "biotech2010"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "biotechnology"
ADDS_TO_PAPER = True  # adds to the existing Biotechnology pattern; deletes nothing
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2010 Main Examination, Technical Paper III, Biotechnology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Biotechnology"

_M = [  # repeats 7, 11, 14, 18, 21, 24, 30 are not listed
    (1, "Evolutionary relation between different organism can be determined by using", ["Family tree", "Phylogenetic tree", "Maternity tree", "Paternity tree"]),
    (2, "Main determinant of basic structural and physiological properties of an organism", ["Deoxyribonucleic acid (DNA)", "Ribonucleic acid (RNA)", "Protein", "Genome"]),
    (3, "Truly different version of the same basic genes which differ from each other generally in small ways. This specific forms of genes are called", ["Race", "Forma Specialis", "Isolates", "Alleles"]),
    (4, "RNA is composed of nucleotide which contains", ["Deoxyribose", "Sugar ribose", "Gene", "Amino acid"]),
    (5, "The polymerization of Ribonucleotides are catalyzed by enzyme known as", ["DNA polymerase", "RNA polymerase", "Reverse transcriptase", "Ribosome"]),
    (6, "Mendel’s experiment describes two pure-breeding parental lines that differed in one character, such lines produce progeny that are heterozygous for one gene, such heterozygote are also called", ["Dihybrid", "Meiosis", "Monohybrids", "None of the above"]),
    (8, "During cell division (Mitosis) sister chromatids which lie side by side do not become visible during", ["Telophase", "Prophase", "Metaphase", "Interphase"]),
    (9, "Region of chromosome to which spindle fiber attaches are called", ["Heterochromatin", "Euchromatin", "Chromomeres", "Centromeres"]),
    (10, "How many chromosome pairs are present in Triticum aestivum", ["30", "31", "16", "21"]),
    (12, "Independent assortment or crossing over results into", ["Recombination", "Interlocus", "Coupling", "Linkage"]),
    (13, "A situation in which the differential phenotypic expression of genotypes at one locus depends on the genotypes at another locus is", ["Replicons", "Epistasis", "Alleles", "Archea"]),
    (15, "A virus for which the natural host is a bacterial cell", ["Plasmid", "Clone genes", "DNA probe", "Phage"]),
    (16, "Primary structure of proteins are composed of an arrangement of", ["Nucleic Acid", "Amino Acid", "Monosaccharides", "Lipoproteins"]),
    (17, "Transfer of DNA from one bacterial cell to other can be done by", ["Plasmid", "Bacteriophages", "Virus", "Viriod"]),
    (19, "One important approach to gene cloning uses", ["Noncoding nucleotide sequences.", "Plasmids.", "Whole chromosomes.", "DNA strand"]),
    (20, "Specific amino acid changes can be detected in protein by", ["Amino acid sequencing", "chromosomal walking", "fingerprinting", "both a and c"]),
    (22, "The association of complementary DNA (or RNA) strands to form a double helix is known as", ["Amplimers", "Anticodon", "QTL", "Annealing"]),
    (23, "A family of programs that search sequence databases for matches to a query sequence is known as", ["PALMS", "BLAST", "SPSS", "None of the above"]),
    (25, "A measure of the likelihood of genetic linkage between loci.", ["Prior probability", "LOD score", "Quantitative trait locus", "Recombination fraction"]),
    (26, "Enzymes that can make a DNA strand using an RNA template. Used to make cDNA libraries and for RT-PCR", ["Reverse transcriptase", "DNA polymerase", "RNA polymerase", "PCR polymerase"]),
    (27, "A microarray of oligonucleotides or cDNA clones fixed on a glass surface.", ["DNA fingerprinting", "DNA footprinting", "DNA profiling", "DNA chip"]),
    (28, "A chromosomal region that remains highly condensed throughout the cell cycle and shows little or no evidence of active gene expression.", ["Heterochromatin", "Imprinting", "Intron", "Isochromosome"]),
    (29, "A mathematical equation describing the relation between recombination fraction and genetic distance.", ["Mapping function", "Probability", "Centi Morgan", "Recombination fraction"]),
]
MCQ = _json.dumps([{"n": n, "stem": s, "opts": o} for n, s, o in _M], ensure_ascii=False)

KEY = {
    1: ("b", "A phylogenetic tree shows the evolutionary relationships (common ancestry) among organisms or genes, built from morphological or sequence data."),
    2: ("c", "Proteins (enzymes, structural and transport proteins) carry out almost all functions and build structures; DNA carries the information, but the proteins it encodes determine the structural and physiological properties."),
    3: ("d", "Alleles are alternative forms of the same gene at the same locus, usually differing by small changes in sequence."),
    4: ("b", "RNA nucleotides contain the sugar ribose (DNA contains deoxyribose), a phosphate and a base (A, G, C, U)."),
    5: ("b", "RNA polymerase joins ribonucleotides into RNA during transcription, using DNA as the template."),
    6: ("c", "Crossing two pure lines differing in one character gives F1 heterozygous for one gene - monohybrids."),
    8: ("d", "In interphase the chromatin is uncoiled, so the two sister chromatids (after S phase) are not visible; they condense and become visible from prophase."),
    9: ("d", "The centromere carries the kinetochore, to which spindle microtubules attach during cell division."),
    10: ("d", "Bread wheat (Triticum aestivum) is hexaploid, 2n = 6x = 42, i.e. 21 pairs of chromosomes (A, B and D genomes)."),
    12: ("a", "Independent assortment of unlinked genes and crossing over between linked genes both produce recombinant combinations of alleles - recombination."),
    13: ("b", "Epistasis is the interaction in which the genotype at one locus alters (masks or modifies) the expression of genotypes at another locus."),
    15: ("d", "A bacteriophage (phage) is a virus that infects bacteria."),
    16: ("b", "The primary structure of a protein is its linear sequence of amino acids joined by peptide bonds."),
    19: ("b", "Plasmids are widely used cloning vectors: the gene is inserted into a plasmid, which is introduced into bacteria and replicated."),
    20: ("d", "A specific amino acid change can be found by sequencing the protein, or by peptide fingerprinting (Ingram found the sickle-cell glutamate-to-valine change this way)."),
    22: ("d", "Annealing (hybridisation) is the pairing of complementary single strands of DNA or RNA by hydrogen bonds to form a double helix."),
    23: ("b", "BLAST (Basic Local Alignment Search Tool) is a family of programs (blastn, blastp, blastx...) that search sequence databases for matches to a query."),
    25: ("b", "The LOD (logarithm of odds) score measures the likelihood of linkage between loci; a LOD of 3 or more is usual evidence of linkage."),
    26: ("a", "Reverse transcriptase is an RNA-dependent DNA polymerase that copies RNA into complementary DNA, used for cDNA libraries and RT-PCR."),
    27: ("d", "A DNA chip (DNA microarray) is a glass slide or chip carrying thousands of oligonucleotides or cDNA probes, used to study expression of many genes at once."),
    28: ("a", "Heterochromatin stays highly condensed through the cell cycle and is mostly transcriptionally inactive (e.g. centromeric regions)."),
    29: ("a", "A mapping function (e.g. Haldane's or Kosambi's) converts recombination fraction into map distance, correcting for multiple crossovers."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "Transfer of bacterial genes from one bacterium to another carried inside a bacteriophage particle is called", ["Transduction", "Transformation", "Conjugation", "Transposition"], "a",
            "In transduction a phage packages host DNA and carries it to a new bacterium; transformation is uptake of free DNA, conjugation is transfer through cell contact (plasmid, pilus), and transposition is movement of a transposon within a genome."),
    saq(1, T, """Answer the following on homologous genes.
a) Define paralogs, orthologs, homology and analogy. (2 marks)
b) Let's consider a gene A in species 1 which at a certain moment is duplicated to form genes A1 and A2. Many million years later species 1 has evolved into different species 2 and 3. Give examples of paralogs and orthologs by examining the genes A1 and A2 in species 1, 2 and 3, supported with examples. (3 marks)""",
        [("a) Homology: similarity due to shared common ancestry; analogy: similarity of function/ form without common ancestry (convergent evolution)", 1),
         ("a) Orthologs: homologous genes in different species that diverged by speciation; paralogs: homologous genes that arose by gene duplication within a genome", 1),
         ("b) Paralogs: A1 and A2 in species 1; A1 and A2 in species 2 (and in 3); also A1 of species 2 and A2 of species 3 (related through the duplication)", 1.5),
         ("b) Orthologs: A1 of species 2 and A1 of species 3; A2 of species 2 and A2 of species 3 (related through speciation); real examples - alpha and beta globin genes are paralogs; human and mouse beta-globin are orthologs", 1.5)],
        """a) Homology - similarity between genes (or structures) because they descend from a common ancestor. Analogy - similarity of function or form that has arisen independently, without common ancestry (convergent evolution), e.g. wings of birds and insects. Homologous genes are of two kinds: orthologs - homologous genes in different species that separated when the species diverged (speciation), and usually keep the same function; paralogs - homologous genes that arose by duplication of a gene within one genome, and often evolve new or specialised functions.
b) Gene A was duplicated in species 1 to give A1 and A2, which are therefore paralogs in species 1. After species 1 evolved into species 2 and 3, each new species carries A1 and A2. Paralogs: A1 and A2 within species 2; A1 and A2 within species 3; and also A1 of species 2 with A2 of species 3 (and A2 of species 2 with A1 of species 3), because their common ancestor was the duplication event. Orthologs: A1 of species 2 with A1 of species 3, and A2 of species 2 with A2 of species 3, because they diverged through speciation. Real examples: the human alpha-globin and beta-globin genes (and myoglobin) are paralogs from ancient duplications; human beta-globin and mouse beta-globin are orthologs."""),
    saq(3, T, """Define the following terms.
a) Inoculum (1 mark)
b) Necrotroph (1 mark)
c) Race-specific resistance (1 mark)
d) Saprophytes (1 mark)
e) Virulence (1 mark)""",
        [("a) Inoculum: the pathogen or its parts (spores, mycelium, bacteria, virus particles) that reach and can infect a host; primary and secondary inoculum", 1),
         ("b) Necrotroph: pathogen that kills host cells (toxins, enzymes) and feeds on the dead tissue, e.g. Botrytis, Rhizoctonia, Cochliobolus", 1),
         ("c) Race-specific (vertical) resistance: resistance effective against some races of a pathogen but not others, usually controlled by single major R genes (gene-for-gene); can break down", 1),
         ("d) Saprophytes: organisms that obtain nutrients from dead, decaying organic matter (many fungi and bacteria; decomposers)", 1),
         ("e) Virulence: the degree of pathogenicity - the ability/ severity with which a pathogen causes disease; in plant pathology, ability of a race to overcome a specific resistance gene", 1)],
        """a) Inoculum - the pathogen or any part of it (spores, sclerotia, mycelium, bacterial cells, virus particles, nematode eggs) that comes into contact with a host and can cause infection; primary inoculum starts the disease in a season, secondary inoculum spreads it.
b) Necrotroph - a pathogen that kills host cells, usually with toxins and cell-wall-degrading enzymes, and then lives on the dead tissue (e.g. Botrytis cinerea, Rhizoctonia solani); the opposite of a biotroph, which feeds on living cells.
c) Race-specific resistance - (vertical resistance) host resistance that is effective against certain races (strains) of a pathogen but not against others; usually controlled by single major resistance (R) genes following the gene-for-gene relationship, and can break down when a new virulent race appears.
d) Saprophytes - organisms that obtain their food from dead and decaying organic matter (e.g. many fungi and bacteria); they are decomposers and recycle nutrients.
e) Virulence - the degree of pathogenicity of a pathogen, i.e. how severe a disease it can cause; in plant pathology also the ability of a pathogen race to overcome a particular resistance gene."""),
    saq(4, T, """Answer the following on Mendelian inheritance.
a) Explain one of Mendel's laws. (2 marks)
b) Two black guinea pigs were mated and over several years produced 29 black and 9 white offspring. Explain these results, giving the genotypes of the parents and progeny. (3 marks)""",
        [("a) Law of segregation: each individual has two alleles (factors) for a character; they separate (segregate) during gamete formation so each gamete carries one; fertilisation restores the pair; (or law of independent assortment / dominance explained correctly)", 2),
         ("b) 29 : 9 is close to 3 : 1 (expected 28.5 : 9.5) - typical monohybrid F2 ratio; black (B) dominant over white (b)", 1),
         ("b) Both parents heterozygous Bb x Bb; gametes B and b; progeny 1 BB : 2 Bb : 1 bb; black = BB and Bb (3/4), white = bb (1/4)", 2)],
        """a) Mendel's law of segregation: every individual carries two alleles (Mendel's 'factors') for each character, one from each parent. During gamete formation (meiosis) the two alleles separate, so each gamete receives only one of them; at fertilisation the pairs are restored at random. In a heterozygote, the dominant allele determines the phenotype, but the recessive allele is not lost and reappears in the next generation. (Mendel's second law, independent assortment, states that alleles of different genes assort independently into gametes.)
b) The offspring are 29 black : 9 white, about 3 : 1 (expected 28.5 : 9.5 out of 38), the classical monohybrid ratio. Black (B) is dominant over white (b). Both black parents must be heterozygous, Bb - otherwise white (bb) offspring could not appear. Bb x Bb gives gametes B and b from each parent; the progeny are 1 BB : 2 Bb : 1 bb. BB and Bb (three-quarters) are black, bb (one-quarter) is white. Black offspring can be BB or Bb (one-third BB, two-thirds Bb); white offspring are all bb."""),
]

C1 = """CASE I
There are two ways of enhancing desired traits in varieties of crops: one is through conventional plant breeding and the other is genetic engineering. The best known example of genetic engineering is the use of Bt genes in corn and other crops against the corn borer."""
C2 = """CASE II
Sochum (Potamogeton distinctus, printed 'Sorchum') is one of the problematic weeds of rice production fields in Bhutan and is extremely difficult to control. There have been advances in biotechnology, and rice has been genetically engineered to have a herbicide-resistant gene. An international donor agency funded the research that engineered herbicide resistance in rice, but after examining the potential consequences to Japanese rice production, it refused to allow the rice to be released for Japanese rice production.
A scientist from RNR-RDC Bajo learned of the herbicide-resistant rice and requested and received seeds for commercial production. The scientist wanted the seed because using it would eliminate the chemical load on the environment and reduce production costs."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. Should Bhutan go for GMOs or conventional breeding in order to produce resistant cultivars for fighting against diseases and insects and ultimately raise its food self-sufficiency? Explain your answer and support it with justification for the position you have chosen.", 15,
       [("Clear position stated with justification (either is acceptable if well argued); most answers: conventional breeding (+ marker-assisted selection, participatory breeding) for Bhutan now", 3),
        ("Arguments for conventional/ MAS: Biosafety Act of Bhutan 2015 prohibits import, use, release and research of reproducible GMOs; national organic/ natural farming direction, GNH, biodiversity conservation (landraces, red rice); small farms, farmer-saved seed; consumer and export (organic) image; cheaper, no IPR dependence", 5),
        ("Arguments/ facts on GMOs: faster, can bring genes from unrelated species (Bt cry toxins, herbicide tolerance), higher yield and less pesticide; but biosafety risks - gene flow to wild relatives, resistance in pests, non-target effects, allergenicity, seed dependence, capacity for regulation lacking", 4),
        ("Strategy: conventional + MAS, tissue culture, use of local germplasm, IPM, irrigation, mechanisation, extension; review GMOs case by case under the Act in future", 3)],
       """Position: in Bhutan's present situation I would choose conventional breeding, strengthened by modern non-GM biotechnology tools (marker-assisted selection, tissue culture, participatory varietal selection), rather than genetically modified crops.
Justification:
1. Law and policy: the Biosafety Act of Bhutan 2015 prohibits the import, transit, use, intentional introduction and research of GMOs capable of reproducing (i.e. GM seeds and plants); only non-reproducible GM food and feed can be imported after risk assessment. Bhutan follows a precautionary, organic/ natural-farming direction under Gross National Happiness and its Constitution's commitment to environmental conservation.
2. Biodiversity: Bhutan is rich in crop landraces (red rice, maize, buckwheat varieties) and wild relatives; GM crops risk gene flow and genetic erosion.
3. Farmers: most are smallholders who save their own seed; GM seed is costly, patented and must be bought every season; dependence on foreign companies would increase.
4. Markets: an organic and 'GMO-free' image adds value to Bhutanese produce and tourism.
5. Capacity: strong regulatory, testing and monitoring capacity is needed for GMOs.
Arguments on the other side: genetic engineering is faster and can introduce genes from unrelated organisms - e.g. Bt (cry) genes give insect resistance and cut insecticide use, herbicide tolerance simplifies weeding - so yields may rise quickly. However, pests can develop resistance, there may be effects on non-target organisms and possible allergenicity concerns, and benefits depend on management.
Conclusion: food self-sufficiency depends as much on irrigation, mechanisation, soil fertility, integrated pest management, post-harvest handling and extension as on varieties. Bhutan can breed resistant, high-yielding varieties from its own and introduced germplasm with conventional methods and marker-assisted selection, and review GM crops case by case under the Biosafety Act if conditions change."""),
    it("2. What is a genetically modified organism (GMO)? Give one example and explain how to make a GMO.", 20,
       [("Definition: organism whose genetic material has been altered by genetic engineering (recombinant DNA) in a way that does not occur naturally by mating/ recombination, usually adding a gene from another species (transgenic)", 3),
        ("Example: Bt cotton/ Bt maize (cry gene from Bacillus thuringiensis - insect resistance); Golden Rice (beta-carotene); Roundup Ready soybean (EPSPS from Agrobacterium CP4 - glyphosate tolerance); insulin-producing E. coli", 2),
        ("Steps: identify and isolate gene of interest (PCR/ restriction enzymes); build construct - promoter (CaMV 35S), gene, terminator, selectable marker (nptII/ hpt), ligate into vector (Ti plasmid binary vector)", 5),
        ("Transformation: Agrobacterium tumefaciens-mediated (T-DNA transfer, vir genes) or biolistic gene gun, electroporation/ PEG for protoplasts; into explants (calli, embryos, leaf discs)", 4),
        ("Selection and regeneration: antibiotic/ herbicide selection medium, tissue culture regeneration of whole plants", 3),
        ("Confirmation and evaluation: PCR, Southern blot (integration, copy number), RT-PCR/ Western/ ELISA (expression), bioassay; greenhouse and field trials, biosafety assessment, regulatory approval", 3)],
       """A genetically modified organism (GMO) is an organism whose genetic material has been changed by genetic engineering (recombinant DNA technology) in a way that does not happen naturally through mating or natural recombination - usually by inserting one or more genes from another organism (a transgenic organism), or by deleting or editing its own genes.
Example: Bt cotton (or Bt maize) carries a cry gene from the soil bacterium Bacillus thuringiensis that makes a protein toxic to bollworms/ corn borers, so the crop resists these insects. (Others: Golden Rice with beta-carotene; glyphosate-tolerant soybean; bacteria making human insulin.)
How a GM plant is made:
1. Identify and isolate the gene of interest - e.g. the cry gene - by PCR or by cutting it from DNA with restriction enzymes; the codon usage may be optimised for plants.
2. Make the gene construct: join the gene to a promoter (e.g. CaMV 35S for constant expression or a tissue-specific promoter), a terminator (e.g. nos) and a selectable marker gene (e.g. nptII for kanamycin resistance or hpt for hygromycin), and insert it into a vector - usually the T-DNA region of a binary Ti plasmid - using DNA ligase; multiply the plasmid in E. coli.
3. Transformation: introduce the construct into plant cells, usually by Agrobacterium tumefaciens - the bacterium's vir genes transfer the T-DNA carrying the gene into the plant genome - or by direct methods such as the gene gun (biolistics, gold particles coated with DNA), electroporation or PEG treatment of protoplasts. Explants such as leaf discs, immature embryos or calli are used.
4. Selection and regeneration: grow the cells on a medium with the antibiotic or herbicide, so only transformed cells survive, and regenerate whole plants by tissue culture (shoot and root induction).
5. Confirmation: PCR and Southern blotting to show the gene is integrated (and its copy number); RT-PCR, Western blot or ELISA to show it is expressed; bioassays (e.g. insect feeding) to show the trait works.
6. Evaluation: grow in contained greenhouses and confined field trials over several generations, select stable lines, back-cross into good varieties, and carry out food, feed and environmental safety assessments before regulatory approval (in Bhutan, under the Biosafety Act 2015)."""),
    it("3. Some seed companies use biotechnology to sterilise second-generation seed. Should the Bhutan Government support this research and promote genetically modified seed which has three-fold more production than the present production, making it easy for the Ministry of Agriculture and Livestock to attain 100% food self-sufficiency within a year? Explain the consequences of this kind of technology in Bhutan.", 15,
       [("Explains the technology: genetic use restriction technology (GURT, 'terminator') - V-GURT makes second-generation seed sterile; T-GURT switches traits on/ off; not commercialised (moratorium under the CBD since 2000)", 3),
        ("Position with justification: should not support/ promote - contrary to Biosafety Act 2015 (reproducible GMOs prohibited), CBD/ Cartagena Protocol commitments, organic policy", 3),
        ("Consequences: farmers cannot save seed - must buy every season, cost and debt, dependence on foreign companies, loss of seed sovereignty; loss of landraces and agrobiodiversity; risk of gene flow (sterility to neighbours' crops); single-variety vulnerability to new pests/ climate; seed supply risk (imports, delays) - food security worse", 6),
        ("Some possible benefits: higher yield, biocontainment (prevents spread of transgenes), protects company investment; but 3-fold yield claim unrealistic without inputs; better: conventional high-yield varieties, irrigation, inputs, extension", 3)],
       """The technology described is genetic use restriction technology (GURT), popularly called 'terminator technology': variety-level GURT (V-GURT) makes the seed of the next generation sterile, so farmers cannot save and replant it; trait-level GURT switches a trait on only when a chemical is applied. It has never been commercialised, and the Convention on Biological Diversity has had a moratorium on its field testing and commercial use since 2000.
Should Bhutan support it? No. The Biosafety Act of Bhutan 2015 prohibits the import, use and research of GMOs that can reproduce, and Bhutan is a party to the CBD and the Cartagena Protocol on Biosafety; the national direction is organic and natural farming. Even a seed promising three times more production would not guarantee 100% self-sufficiency in a year - yields depend on water, fertiliser, labour, pests and climate as well as seed.
Consequences of adopting such seed in Bhutan:
1. Farmers could not save seed and would have to buy new seed every season, at high and rising prices, increasing costs and debt for smallholders.
2. Dependence on one or a few foreign companies for the national food supply - any delay in import, price change or trade problem would threaten food security (loss of seed sovereignty).
3. Loss of local landraces and agrobiodiversity (red rice, traditional maize) as farmers abandon them; loss of traditional knowledge and seed exchange.
4. Possible gene flow to neighbouring crops or wild relatives, and new pest or disease problems on a narrow genetic base.
5. Conflict with Bhutan's organic image, export markets and GNH values; difficult regulation and monitoring.
Possible advantages claimed: high yields, protection of the company's investment, and biocontainment (sterile seed prevents transgenes spreading). On balance, Bhutan should rely on improved conventional varieties, farmer-saved seed systems, irrigation, mechanisation and extension."""),
], issues=["Bhutan law points (Biosafety Act 2015) and GURT facts from ADB/ FAO/ CBD pages: the Biotechnology expert should check them."])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. What are the potential harms that could occur from using herbicide-resistant rice? Who would be harmed? Explain.", 10,
       [("Gene flow of the resistance gene to weedy/ red rice and wild relatives (rice cross-pollinates with weedy rice) - herbicide-resistant 'superweeds'", 2.5),
        ("Herbicide-resistant weeds from repeated use of one herbicide; more herbicide use, not less; residues in soil, water, fish, food; harm to non-target plants, aquatic life, biodiversity", 2.5),
        ("Loss of landraces, contamination of non-GM/ organic rice, loss of markets; illegal under Biosafety Act 2015; seed cost and dependence", 2.5),
        ("Who: farmers (neighbours, organic growers), consumers (residues, trust), the environment and biodiversity, exporters, the country (law, image), future generations", 2.5)],
       """Potential harms:
1. Gene flow: rice is mainly self-pollinated but crosses at low rates with neighbouring rice, weedy (red) rice and wild relatives; the herbicide-resistance gene could move into weedy rice and wild species, creating herbicide-resistant weeds that are even harder to control.
2. Herbicide-resistant weeds and more chemicals: relying on one herbicide selects resistant weeds (as with glyphosate-resistant weeds elsewhere), so farmers may end up using more and stronger herbicides - the opposite of the scientist's aim; residues can enter soil, irrigation water, fish and food, and drift can damage nearby crops.
3. Biodiversity: native aquatic and field plants (some used as fodder or food) and the organisms depending on them may be reduced; traditional rice landraces may be contaminated or abandoned.
4. Economic and legal: contamination of non-GM and organic rice could close premium or export markets; farmers may depend on costly, patented seed and its partner herbicide; releasing reproducible GM seed is against the Biosafety Act of Bhutan 2015.
Who would be harmed: farmers (those growing the rice and their neighbours, especially organic and traditional growers), consumers (possible residues, loss of choice and trust), the environment and biodiversity, exporters and the national image of 'organic Bhutan', and future generations who inherit resistant weeds and lost landraces."""),
    it("2. What are the potential benefits that could occur from using herbicide-resistant rice? Who would benefit from using the herbicide-resistant rice?", 10,
       [("Effective control of Sochum and other weeds with one broad-spectrum herbicide applied over the crop; less hand weeding (labour shortage), lower cost", 3),
        ("Higher yields (weed losses up to 30-50% avoided), more food self-sufficiency, income", 2.5),
        ("Can allow less total chemical/ less persistent herbicides, reduced tillage (soil conservation), timely planting", 2),
        ("Who benefits: rice farmers (labour, cost, yield), consumers (supply, price), the nation (import substitution), seed and herbicide companies, researchers", 2.5)],
       """Potential benefits:
1. Better weed control: Sochum (Potamogeton distinctus) is the most serious weed of Bhutanese rice and hard to remove by hand because its rhizomes regrow; a herbicide-resistant rice lets the farmer spray a broad-spectrum herbicide over the crop and kill the weeds without harming the rice.
2. Less labour and lower cost: hand weeding takes much labour, which is scarce in rural Bhutan because of migration; fewer weedings reduce production costs.
3. Higher yields: weeds can reduce rice yields by up to a third or more; better control raises yields, income and national food self-sufficiency, reducing rice imports.
4. Environmental claims: one or two applications of a less persistent herbicide may replace several applications of others, and herbicide use allows reduced tillage, conserving soil and moisture; timely weed control.
Who would benefit: rice farmers (less drudgery, lower cost, higher yields); consumers (more local rice, possibly lower prices); the country (less dependence on imported rice); the seed and herbicide companies who sell the technology; researchers and extension services."""),
    it("3. If you were the international research agency executive who decided to ban its use in Japan, how would you defend your position on moral grounds?", 10,
       [("Precautionary principle - uncertain, possibly irreversible harms (gene flow) justify not releasing", 2.5),
        ("Duty of non-maleficence/ responsibility to the environment, biodiversity and future generations; protect wild and weedy rice gene pool", 2.5),
        ("Respect for farmers' and consumers' rights and choice (non-GM/ cultural importance of rice in Japan), economic harm to growers and exporters, rule of law/ national regulation", 2.5),
        ("Consistency/ fairness: the same reasoning should apply to other countries - should not release in Bhutan if not safe in Japan (double standard); transparency", 2.5)],
       """Moral defence of the ban:
1. Precautionary principle: when an action may cause serious or irreversible harm (escape of the resistance gene into weedy and wild rice, resistant weeds), lack of full scientific certainty is not a reason to go ahead; it is right to wait until safety is shown.
2. Do no harm and stewardship: as the funder, the agency is responsible for the consequences of its technology; we owe care to the environment, biodiversity and the genetic resources of rice, and to future generations who cannot consent.
3. Respect for people's rights and choices: rice is central to Japan's food culture and farmers' livelihoods; consumers there do not want GM rice, and farmers growing conventional rice could lose markets through contamination; their autonomy and economic interests deserve respect.
4. Justice and responsibility: benefits would go mostly to companies while risks fall on farmers and the public.
5. Consistency: a decision made on moral grounds must apply equally everywhere - it would be a double standard to refuse release in Japan but supply the same seed to Bhutan or other developing countries. The agency should therefore also advise caution to the RNR-RDC scientist and follow Bhutan's biosafety law."""),
    it("4. Suppose you are a member of the Sierra Club, which opposes using herbicide-resistant crops. What arguments would you use to oppose its use?", 10,
       [("Environmental: gene flow to weedy/ wild relatives, superweeds, herbicide-resistant weeds, increased herbicide use, pollution of water/ soil, harm to wildlife, aquatic plants, biodiversity loss", 3.5),
        ("Health/ food safety: herbicide residues (e.g. glyphosate debate), long-term effects not fully known, labelling and consumer right to know", 2),
        ("Socio-economic: corporate control of seed and herbicide packages, patents, cost to farmers, loss of farmer-saved seed and landraces, contamination of organic farms", 2.5),
        ("Alternatives exist: integrated weed management - water management, transplanting, hand/ mechanical weeding, crop rotation, cover crops, resistant varieties by conventional breeding; Bhutan law (Biosafety Act 2015)", 2)],
       """Arguments against herbicide-resistant rice:
1. Environmental risks: the resistance gene can spread to weedy and wild rice by pollen, creating 'superweeds'; repeated use of one herbicide quickly selects resistant weeds (seen with glyphosate-tolerant crops), leading to more and stronger herbicides; herbicides pollute soil and water, harm aquatic life and non-target plants, and reduce farmland biodiversity (birds, insects, amphibians in paddies).
2. Health and food safety: more herbicide residues in rice and water; uncertainty about long-term health effects of residues; consumers' right to know and to choose non-GM food.
3. Social and economic: herbicide-resistant crops are sold as a package with the company's herbicide under patents; farmers must buy seed every season and become dependent on companies; organic and traditional farmers face contamination and lost markets; local landraces are displaced.
4. It treats the symptom, not the cause: weeds can be managed by integrated methods - good land preparation, water management (keeping fields flooded), timely transplanting, hand and mechanical weeding, crop rotation, mulches, competitive varieties bred conventionally, and careful use of approved herbicides.
5. Legal and ethical: releasing such seed in Bhutan would break the Biosafety Act 2015 and the precautionary principle; the international agency's own refusal in Japan shows the risks are real."""),
    it("5. Assume that the herbicide-resistant rice can be effectively grown for a long time, but the herbicide resistance is transferred to another native plant in the community. What are the moral implications of allowing this change in the native species to occur? Explain.", 10,
       [("Irreversible human-caused change to a native species/ ecosystem without consent - interferes with nature, integrity of species", 2.5),
        ("Harm to others: the native plant may become an invasive herbicide-resistant weed, affecting other farmers, ecosystems, future generations - intergenerational justice", 2.5),
        ("Responsibility and liability: who is accountable (scientist, agency, government, company)? polluter pays; duty of care and monitoring", 2.5),
        ("Weighing benefits to rice growers vs costs to others; precautionary principle; respect for biodiversity and Bhutanese values (GNH, Buddhist respect for life), legal obligations (Biosafety Act, Cartagena Protocol)", 2.5)],
       """Moral implications:
1. Irreversible change to nature: once the resistance gene has moved into a native species, it cannot be recalled. People would be deliberately allowing a human-made change in the genetic make-up of a wild species and the ecosystem, which many see as a violation of the integrity of nature and of our duty of stewardship.
2. Harm to others without consent: the native plant could become a herbicide-resistant weed that invades other farms, pastures or waterways; farmers, communities and ecosystems that gained nothing from the GM rice would bear the costs. Future generations would inherit the problem - an issue of intergenerational justice.
3. Unfair distribution of benefits and risks: a few rice growers (and the company) gain, while society and the environment carry the risks.
4. Responsibility and liability: it must be clear who is responsible - the scientist, the institute, the donor, the company or the government - and who pays to control the problem ('polluter pays'); allowing release without monitoring and remedies would be irresponsible.
5. Precaution and respect for life: the precautionary principle, Bhutan's constitutional duty to conserve the environment, Buddhist values of respect for all life and GNH, and legal obligations under the Biosafety Act 2015 and the Cartagena Protocol all argue against allowing such a change; if there is a real risk of gene transfer, the crop should not be released or should be strictly contained."""),
], issues=["Ethics answers: any well-argued position earns marks; the Biotechnology expert should check them."])

PATTERN = STANDARD
