"""ME Technical Paper III (Subject Specialisation Paper), Chemistry, BCSE 2022 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2024 paper (the latest Chemistry paper), so it is ADDED to the pattern. Marks already match
the latest layout (30 MCQ, 4 short answers x 5 with printed part marks, Case I or II x 50; case questions as printed:
Case I 3 + 2 + 5 + 10 + 10 + 15 + 5, Case II 10 + 10 + 15 + 15).
The automatic MCQ parse failed; the MCQs were rebuilt by hand from the PDF (subscripts, units and wording tidied;
MCQ 8's options are structures - the figure is cropped from the paper: public/papers/me/tech3-chem-2022-aromatic.png).
Repeat of a question already live for Chemistry (not loaded again; 2022 recorded as an appearance): MCQ 15 (which is not
a parameter of electromagnetic radiation). Not padded with an invented question.
Replaced by new MCQs (marked new): 3 (pH meter with 2/3/5-point calibration - depends on the buffers, no single answer),
16 (column, liquid, gas and ion chromatography all force the mobile phase through a column), 19 (Fourier transform
'component' - no defensible option), 24 (silver chloride and silver nitrate are both photosensitive).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Chemistry): BCSE 2022, batch 1"
GROUP_TAG = "chem2022"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "chemistry"
ADDS_TO_PAPER = True  # 2024 is the latest Chemistry paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2022 Main Examination, Technical Paper III, Chemistry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Chemistry"

MCQ = r"""[
{
"n": 1,
"stem": "Phenolphthalein indicator indicates the endpoint in the pH range of_________________.",
"opts": [
"4.3 to 5",
"4.3 to 6",
"8.2 to 12",
"8.2 to 10"
]
},
{
"n": 2,
"stem": "Of the following, which will have the highest ionic strength assuming complete dissociation?",
"opts": [
"0.050 M AlCl₃",
"0.050 M CaCl₂",
"0.100 M NaCl",
"0.100 M HCl"
]
},
{
"n": 3,
"stem": "An analyst needs a result closest to the true value using a pH meter. Which pH meter should he/she choose?",
"opts": [
"pH meter calibrated in two points",
"pH meter calibrated in five points",
"pH meter calibrated in three points",
"Brand new pH meter"
]
},
{
"n": 4,
"stem": "An anhydride of Ba(OH)₂ is",
"opts": [
"Ba",
"BaO₂",
"BaO",
"BaH₂"
]
},
{
"n": 5,
"stem": "Which one of the following spectroscopic techniques is a light scattering technique?",
"opts": [
"Nuclear magnetic resonance",
"Raman",
"UV-Visible",
"Infrared"
]
},
{
"n": 6,
"stem": "A substance that is generally NOT considered a toxic pollutant in water is_____________.",
"opts": [
"Halogenated hydrocarbons",
"Lead",
"Mercury",
"Carbonic acid"
]
},
{
"n": 7,
"stem": "Which of the following sodium halides has the highest lattice energy?",
"opts": [
"NaI",
"NaF",
"NaCl",
"NaBr"
]
},
{
"n": 8,
"stem": "All of the following are aromatic EXCEPT (see the structures):",
"opts": [
"Structure a)",
"Structure b)",
"Structure c)",
"Structure d)"
],
"image": "/papers/me/tech3-chem-2022-aromatic.png"
},
{
"n": 9,
"stem": "Which one of the following is a conjugate acid-base pair?",
"opts": [
"H⁺ / Cl⁻",
"H₃O⁺ / H₂O",
"NaCl / NaOH",
"O₂ / H₂O"
]
},
{
"n": 10,
"stem": "The Henry's law constant of CO₂ dissolved in water at 25 °C is 30 atm M⁻¹. The concentration of dissolved CO₂ in a vessel pressurized with 2.0 atm of CO₂ is",
"opts": [
"0.067 M",
"0.100 M",
"0.050 M",
"0.006 M"
]
},
{
"n": 11,
"stem": "Which of the following is required for both ferromagnetism and paramagnetism?",
"opts": [
"Low spin electron configuration",
"Metallic physical properties",
"Strong oxidizing properties",
"Unpaired electrons"
]
},
{
"n": 12,
"stem": "Of the following colligative properties, which is most practical for determining the extent of protein aggregation?",
"opts": [
"Freezing point depression",
"Vapor pressure elevation",
"Osmotic pressure",
"Boiling point elevation"
]
},
{
"n": 13,
"stem": "Rutherford carried out experiments in which a beam of alpha particles was directed at a thin piece of metal foil. From these experiments he concluded that",
"opts": [
"electrons travel in circular orbits around the nucleus.",
"positively charged parts of atoms are extremely small and extremely heavy particles.",
"electrons are massive particles",
"positively charged parts of atoms are moving about with a velocity approaching the speed of light."
]
},
{
"n": 14,
"stem": "Consider the species ⁷²Zn, ⁷⁵As and ⁷⁴Ge. These species have",
"opts": [
"same number of neutrons.",
"same mass number.",
"same number of electrons.",
"same number of protons."
]
},
{
"n": 15,
"stem": "Which one of the following is not a parameter of electromagnetic radiation?",
"opts": [
"Wavelength",
"Frequency",
"Wave number",
"Amplitude"
]
},
{
"n": 16,
"stem": "In which of the chromatographic techniques is the mobile phase forced through a narrow tube in which the stationary phase is held?",
"opts": [
"Column chromatography",
"Liquid chromatography",
"Gas chromatography",
"Ion chromatography"
]
},
{
"n": 17,
"stem": "Pure water is known to be which one of the following?",
"opts": [
"Strong electrolyte",
"Neutral electrolyte",
"Weak electrolyte",
"None of the above"
]
},
{
"n": 18,
"stem": "Which one of the following is the principle of atomic absorption spectroscopy?",
"opts": [
"Medium absorbs radiation and transmitted radiation is measured.",
"Colour is absorbed and the energy is released upon dissipation.",
"Radiation is absorbed by non-excited atoms in the vapour state and they are excited to higher states",
"Radiation is absorbed by excited atoms in the vapour state and they are excited to higher states"
]
},
{
"n": 19,
"stem": "Fourier transform can be accomplished by using which of the following components?",
"opts": [
"Oscilloscope",
"Detector",
"Spectrum analyzer",
"Spin detector"
]
},
{
"n": 20,
"stem": "Which of the following is normally done to convert the sample into the gaseous state in mass spectrometry?",
"opts": [
"Sample is pressurized",
"Chemical reactions are made to occur",
"Sample is cooled",
"Sample is heated"
]
},
{
"n": 21,
"stem": "Which of the following is the lightest transition element?",
"opts": [
"Sc",
"Fe",
"Hg",
"Ti"
]
},
{
"n": 22,
"stem": "Which of the following has the maximum number of unpaired electrons?",
"opts": [
"Fe²⁺",
"Fe³⁺",
"Co³⁺",
"Co²⁺"
]
},
{
"n": 23,
"stem": "The process of reduction of ores with carbon is known as",
"opts": [
"Carbonization",
"Smelting",
"Thermite process",
"Zone refining"
]
},
{
"n": 24,
"stem": "Which one of the following is a photosensitive substance?",
"opts": [
"Titanium carbonate",
"Nickel chloride",
"Silver chloride",
"Silver nitrate"
]
},
{
"n": 25,
"stem": "The widely used commercial paint pigment is",
"opts": [
"SiO₂",
"MgO",
"Al₂O₃",
"TiO₂"
]
},
{
"n": 26,
"stem": "What is the oxidation number of chromium in CaCr₂O₇?",
"opts": [
"+7",
"-6",
"+2",
"None of the above"
]
},
{
"n": 27,
"stem": "Which of the following correctly describes how the DNA double helix is stabilised?",
"opts": [
"Hydrophilic sugar-phosphate groups are found on the exterior of the helix where interaction with water occurs.",
"Hydrophobic bases are present in the interior of the helix, each base-pair is stabilized by the same number of hydrogen bonds.",
"Covalent base stacking interactions may take place between neighbouring bases within the same strand in the helix.",
"Non-covalent N-glycosidic bonds may form between nitrogenous bases in opposite strands in the helix."
]
},
{
"n": 28,
"stem": "A certain mass of gas occupies 200 mL at 127 °C. If the gas is cooled to -73 °C at constant pressure, its new volume is",
"opts": [
"200 mL",
"400 mL",
"100 mL",
"300 mL"
]
},
{
"n": 29,
"stem": "Which of the following statements about a catalyst are true?\n1. A catalyst increases the rate of reaction without being destroyed.\n2. A catalyst does not change the position of equilibrium.\n3. A catalyst increases the rates of both the forward and backward reactions.\n4. A catalyst speeds up the reaction without taking part in the reaction.",
"opts": [
"1 & 2",
"1 & 3",
"1, 3 & 4",
"1, 2 & 3"
]
},
{
"n": 30,
"stem": "Which of the following statements about HClO₄ and HClO₃ is TRUE?",
"opts": [
"The oxidation number of chlorine in HClO₄ has been decreased in HClO₃",
"The oxidation number of chlorine in HClO₄ has increased in HClO₃",
"The oxidation numbers of all atoms are the same in both molecules",
"The oxidation number of oxygen in HClO₄ has been decreased in HClO₃"
]
}
]"""
KEY = {
    1: ("d", "Phenolphthalein is colourless below about pH 8.2 and pink at about pH 10."),
    2: ("a", "I = ½Σcz²: AlCl₃ 0.30, CaCl₂ 0.15, NaCl and HCl 0.10."),
    4: ("c", "Ba(OH)₂ minus water gives BaO (basic anhydride)."),
    5: ("b", "Raman spectroscopy measures inelastically scattered light."),
    6: ("d", "Carbonic acid (dissolved CO₂) is a weak, natural, non-toxic acid; lead, mercury and halogenated hydrocarbons are toxic."),
    7: ("b", "F⁻ is the smallest halide ion, so NaF has the highest lattice energy."),
    8: ("c", "The cyclopentadienyl cation has 4 π electrons (antiaromatic); pyridine, the cyclopropenyl cation (2 π) and furan obey Hückel's 4n + 2 rule."),
    9: ("b", "H₃O⁺ and H₂O differ by one proton."),
    10: ("a", "C = P/k = 2.0 atm / 30 atm M⁻¹ = 0.067 M."),
    11: ("d", "Both need unpaired electrons."),
    12: ("c", "Osmotic pressure gives measurable values even for large molecules like proteins at low concentration."),
    13: ("b", "Most alpha particles passed straight through; a few bounced back - the positive charge and mass are in a tiny nucleus."),
    14: ("a", "Zn (30), As (33) and Ge (32): 72 - 30 = 75 - 33 = 74 - 32 = 42 neutrons."),
    17: ("c", "Pure water ionises only slightly: a weak electrolyte."),
    18: ("c", "In AAS ground-state (non-excited) atoms in the vapour absorb radiation of their own wavelength and are excited."),
    20: ("d", "The sample is heated (vaporised) before ionisation."),
    21: ("a", "Scandium (Z = 21, about 45 g/mol) is the lightest transition element."),
    22: ("b", "Fe³⁺ is d⁵ with 5 unpaired electrons (Fe²⁺ and Co³⁺ 4, Co²⁺ 3)."),
    23: ("b", "Smelting reduces the ore with carbon (coke) at high temperature."),
    25: ("d", "Titanium dioxide is the main white paint pigment."),
    26: ("d", "Ca is +2 and O is -2: 2 + 2x - 14 = 0, x = +6, which is not offered."),
    27: ("a", "The hydrophilic sugar-phosphate backbone faces water on the outside; A-T has 2 and G-C 3 hydrogen bonds, base stacking is non-covalent and glycosidic bonds are covalent within a strand."),
    28: ("c", "Charles's law: V₂ = 200 × 200 K / 400 K = 100 mL."),
    29: ("d", "Statements 1, 2 and 3 are true; a catalyst does take part in the reaction (it is regenerated)."),
    30: ("a", "Cl is +7 in HClO₄ and +5 in HClO₃."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "For the most accurate pH measurement of a sample expected to be about pH 8.5, the pH meter should be calibrated with", ["two or more buffers that bracket the sample, e.g. pH 7 and pH 10", "a single pH 4 buffer", "distilled water only", "any one buffer"], "a",
            "Calibration buffers should bracket the expected sample pH."),
    new_mcq(2, T, "In gas chromatography the mobile phase is", ["an inert carrier gas such as helium or nitrogen", "a liquid solvent pumped at high pressure", "the liquid film coating the column", "a solid adsorbent"], "a",
            "GC uses an inert carrier gas as the mobile phase."),
    new_mcq(3, T, "In an FTIR spectrometer, the component that produces the interferogram is the", ["Michelson interferometer", "diffraction grating monochromator", "prism", "photomultiplier tube"], "a",
            "The interferometer creates the interferogram, which is converted to a spectrum by Fourier transform."),
    new_mcq(4, T, "Silver bromide is used in photographic film because it", ["decomposes on exposure to light, forming metallic silver", "is strongly magnetic", "dissolves readily in water", "emits light when heated"], "a",
            "Silver halides are photosensitive: light reduces Ag⁺ to silver."),
    saq(1, T, """Answer the following:
a) State zeroth law of thermodynamics. (2.5 marks)
b) What is the difference between mineral acid and organic acid? (1.25 marks)
c) Why does metallic bonding peak at about group 6 and decline thereafter? (1.25 marks)""",
        [("a) If two systems are each in thermal equilibrium with a third, they are in thermal equilibrium with each other; basis of temperature and thermometers", 2.5),
         ("b) Mineral acid: inorganic origin, no carbon chain (HCl, H₂SO₄, HNO₃), usually strong; organic acid: carbon compound, usually -COOH, usually weak (acetic, citric)", 1.25),
         ("c) Bonding electrons (s + unpaired d) rise to a maximum at group 6 (d⁵s¹, bonding band half full); after that extra electrons fill antibonding levels/ pair up, so bonding weakens", 1.25)],
        """a) Zeroth law of thermodynamics: if two systems A and B are each in thermal equilibrium with a third system C, then A and B are in thermal equilibrium with each other. It defines temperature and is the basis of using a thermometer.
b) A mineral (inorganic) acid is derived from inorganic compounds and usually contains no carbon chain, e.g. HCl, H₂SO₄, HNO₃, H₃PO₄; most are strong and fully ionised. An organic acid is a carbon compound, usually containing the carboxyl group -COOH (e.g. acetic, citric, oxalic acid); most are weak and only partly ionised.
c) Metallic bonding depends on the number of electrons available for bonding. Across the transition series the number of unpaired d electrons plus the s electrons increases up to group 6 (Cr, Mo, W: d⁵s¹), when the bonding part of the d band is full. Further electrons go into antibonding levels and pair up, so fewer are available for bonding; bond strength (e.g. melting point, enthalpy of atomisation - tungsten is highest) therefore falls after group 6."""),
    saq(2, T, """Answer the following:
a) What is radiocarbon dating? State its basic principles. (2 marks)
b) What is the oxidation number of an atom? Give one example. (1.5 marks)
c) What is the difference between end point and equivalence point in a titrimetric method? (1.5 marks)""",
        [("a) Method of finding the age of once-living material from its ¹⁴C content; ¹⁴C formed in the atmosphere, taken in while alive at constant ratio, decays after death (t½ ≈ 5730 years); age from remaining ¹⁴C/¹²C", 2),
         ("b) Charge an atom would have if all its bonds were ionic; example e.g. Mn in KMnO₄ = +7", 1.5),
         ("c) Equivalence point: titrant exactly stoichiometrically equivalent to analyte (theoretical); end point: observed change (indicator colour/ signal); difference = titration error", 1.5)],
        """a) Radiocarbon dating finds the age of materials that were once living (wood, bone, charcoal, cloth) up to about 50 000 years. Principles: ¹⁴C is formed in the upper atmosphere when neutrons from cosmic rays react with ¹⁴N; it is oxidised to CO₂ and taken in by plants and then animals, so living organisms keep a constant ¹⁴C/¹²C ratio. After death no new carbon is taken in, and ¹⁴C decays (β-emission) with a half-life of about 5730 years. Measuring the remaining ¹⁴C gives the age: t = (t½/ln 2) × ln(N₀/N).
b) The oxidation number of an atom is the charge it would have if all its bonds were completely ionic (electrons assigned to the more electronegative atom). Example: in KMnO₄, K = +1, O = -2, so Mn = +7.
c) The equivalence point is the theoretical point at which the amount of titrant added is exactly chemically equivalent (stoichiometric) to the analyte. The end point is the point actually observed, when the indicator changes colour (or the instrument signal changes). They should be very close; the difference is the titration error."""),
    saq(3, T, """Answer the following:
a) What is Friedel-Crafts acylation reaction? Show the mechanism. (2.5 marks)
b) What is a salt bridge in an electrochemical cell? Mention its functions. (1.5 marks)
c) Why does the 4s orbital have lower energy than 3d? (1 mark)""",
        [("a) Aromatic ring + acyl chloride/ anhydride with Lewis acid (AlCl₃) gives an aryl ketone; mechanism: acylium ion formation, electrophilic attack forming arenium (σ) complex, loss of H⁺ restoring aromaticity, AlCl₃ regenerated with HCl", 2.5),
         ("b) U-tube of inert electrolyte (KCl/ KNO₃ in agar) joining two half-cells; completes circuit by ion flow, keeps each half-cell electrically neutral, prevents mixing, reduces liquid junction potential", 1.5),
         ("c) 4s penetrates closer to the nucleus (less shielded), so before 3d fills (K, Ca) it is lower in energy; (n + l) rule: 4s = 4, 3d = 5", 1)],
        """a) Friedel-Crafts acylation is the electrophilic substitution of an aromatic ring by an acyl group, using an acyl chloride (or acid anhydride) and a Lewis acid catalyst such as anhydrous AlCl₃, giving an aryl ketone. Example: C₆H₆ + CH₃COCl → C₆H₅COCH₃ (acetophenone) + HCl.
Mechanism: (1) Formation of the electrophile: CH₃COCl + AlCl₃ → CH₃C≡O⁺ (acylium ion) + AlCl₄⁻. (2) The π electrons of benzene attack the acylium ion, giving a resonance-stabilised arenium ion (σ complex). (3) AlCl₄⁻ removes the H⁺ from the ring carbon, restoring aromaticity: product C₆H₅COCH₃ + HCl + AlCl₃ (regenerated). (The ketone complexes with AlCl₃, so about one equivalent of AlCl₃ is used; the acylium ion does not rearrange and the product does not react again.)
b) A salt bridge is a U-tube (or porous plug) containing a concentrated inert electrolyte such as KCl or KNO₃ in agar gel that connects the two half-cells of a galvanic cell. Functions: it completes the electrical circuit by allowing ions to move between the half-cells; keeps each half-cell electrically neutral, so the reaction and current continue; prevents the two solutions mixing; and minimises the liquid junction potential.
c) The 4s orbital penetrates closer to the nucleus than 3d and is less shielded, so for atoms such as K and Ca (before 3d is occupied) 4s is lower in energy and fills first; by the (n + l) rule 4s has n + l = 4 and 3d has 5."""),
    saq(4, T, """Answer the following:
a) What is a glycosidic bond? (2 marks)
b) Diamond does not conduct electricity but graphite is a good conductor of electricity. Use ideas about structure and bonding in diamond and graphite to explain these observations. (1.5 marks)
c) Write down the stable electronic configuration for phosphorus. (1.5 marks)""",
        [("a) Covalent bond joining the anomeric carbon of a sugar to another group (usually -OH of another sugar), formed by condensation with loss of water; e.g. α(1→4) in maltose; N-glycosidic in nucleosides", 2),
         ("b) Diamond: each C sp³ bonded to 4 others, all electrons in localised bonds - no free electrons; graphite: each C bonded to 3 in layers, fourth electron delocalised - mobile electrons conduct along layers", 1.5),
         ("c) P (Z = 15): 1s² 2s² 2p⁶ 3s² 3p³ = [Ne] 3s² 3p³; half-filled 3p, three unpaired electrons (Hund's rule)", 1.5)],
        """a) A glycosidic bond is the covalent bond formed between the anomeric (hemiacetal) carbon of a sugar and another group - usually an -OH group of another sugar (O-glycosidic bond) - by a condensation reaction with loss of water. It links monosaccharides into disaccharides and polysaccharides, e.g. the α(1→4) bond in maltose and starch; N-glycosidic bonds link sugars to bases in nucleosides.
b) In diamond each carbon is sp³ hybridised and covalently bonded to four other carbons in a rigid three-dimensional network; all four valence electrons are held in localised bonds, so there are no free electrons and it does not conduct. In graphite each carbon is bonded to only three others in flat hexagonal layers; the fourth electron of each carbon is delocalised over the layer, and these mobile electrons carry current along the layers.
c) Phosphorus (Z = 15): 1s² 2s² 2p⁶ 3s² 3p³, i.e. [Ne] 3s² 3p³. The three 3p electrons occupy separate orbitals with parallel spins (Hund's rule), a stable half-filled 3p subshell."""),
]
C1 = """CASE I
Carbohydrates are central to nutrition and are found in a wide variety of natural and processed foods. They are abundant in cereals (wheat, maize and rice), potatoes, and processed food based on cereal flour, such as bread, pizza or pasta. Chemically, they are polyhydroxyaldehydes, polyhydroxyketones, or compounds that give either of these compounds after hydrolysis."""
C2 = """CASE II
pH is a quantitative unit of measure that describes the degree of acidity or alkalinity of a substance. It is measured on a scale of 0 to 14. The formal definition of pH is the negative logarithm of the hydrogen ion concentration (i.e., pH = -log₁₀ [H⁺]). In practice, it is the hydrogen ion activity that is measured, rather than its concentration. The activity is a measure of the "effective concentration"."""
Q += case("chem2022", 1, T, C1, items=[
    ("1. What is a monosaccharide? Write down the general formula for a monosaccharide.", 3,
     [("Simplest carbohydrate - a single polyhydroxy aldehyde or ketone unit that cannot be hydrolysed into simpler sugars", 1.5), ("General formula Cₙ(H₂O)ₙ, i.e. CₙH₂ₙOₙ (n = 3-7)", 1.5)],
     "A monosaccharide is the simplest carbohydrate: a single polyhydroxy aldehyde or polyhydroxy ketone unit that cannot be hydrolysed into simpler sugars (e.g. glucose, fructose, ribose). General formula: Cₙ(H₂O)ₙ, i.e. CₙH₂ₙOₙ, where n is usually 3 to 7 (glucose C₆H₁₂O₆)."),
    ("2. Write down the classification of monosaccharides.", 2,
     [("By functional group: aldoses (aldehyde, e.g. glucose) and ketoses (ketone, e.g. fructose)", 1), ("By number of carbons: trioses, tetroses, pentoses, hexoses, heptoses; combined names e.g. aldohexose, ketohexose", 1)],
     "Monosaccharides are classified (1) by the carbonyl group: aldoses contain an aldehyde group (glucose, galactose, ribose, glyceraldehyde) and ketoses a ketone group (fructose, dihydroxyacetone); and (2) by the number of carbon atoms: trioses (3), tetroses (4), pentoses (5), hexoses (6) and heptoses (7). The two are combined, e.g. glucose is an aldohexose, fructose a ketohexose, ribose an aldopentose."),
    ("3. What is a chiral carbon/ centre in a carbohydrate?", 5,
     [("Carbon atom attached to four different groups; molecule not superimposable on its mirror image - optical isomers (enantiomers), optical activity", 2),
      ("In carbohydrates: the -CHOH carbons between the end carbons, e.g. glyceraldehyde 1, open-chain glucose 4 (C2-C5) → 2⁴ = 16 stereoisomers", 2), ("D/L set by the chiral carbon farthest from the carbonyl (OH on right = D); anomeric carbon becomes a new chiral centre on ring formation", 1)],
     "A chiral carbon (chiral or stereogenic centre) is a carbon atom bonded to four different atoms or groups. A molecule containing one cannot be superimposed on its mirror image, so it exists as optical isomers (enantiomers) that rotate plane-polarised light in opposite directions.\n"
     "In carbohydrates the -CH(OH)- carbons in the chain are chiral: glyceraldehyde has one (C2); open-chain glucose has four (C2, C3, C4 and C5), giving 2⁴ = 16 stereoisomers of the aldohexoses. The configuration of the chiral carbon farthest from the carbonyl group decides the D or L series (OH on the right in the Fischer projection = D). When the sugar forms a ring, C1 (the anomeric carbon) becomes a new chiral centre, giving α and β anomers."),
    ("4. What is a Fischer projection? Give two examples.", 10,
     [("Definition: 2-D way of drawing a 3-D molecule with chiral centres; each chiral carbon is a cross; horizontal bonds point towards the viewer, vertical bonds away; carbon chain vertical with C1 (most oxidised) at top", 4),
      ("Example 1 drawn correctly, e.g. D-glyceraldehyde (CHO; H-C-OH; CH₂OH)", 3), ("Example 2 drawn correctly, e.g. D-glucose (CHO; H-C-OH; HO-C-H; H-C-OH; H-C-OH; CH₂OH) or D-fructose", 3)],
     "A Fischer projection is a two-dimensional way of drawing a three-dimensional molecule with chiral centres. The carbon chain is written vertically with the most oxidised carbon (C1, the CHO or the carbon next to C=O) at the top. Each chiral carbon is the crossing point of a vertical and a horizontal line: horizontal bonds point towards the viewer and vertical bonds point away. The D/L label comes from the -OH on the lowest chiral carbon (right = D, left = L).\n"
     "Example 1, D-glyceraldehyde (top to bottom): CHO / H-C-OH (OH on the right) / CH₂OH.\n"
     "Example 2, D-glucose (top to bottom): CHO / H-C-OH (C2, OH right) / HO-C-H (C3, OH left) / H-C-OH (C4, OH right) / H-C-OH (C5, OH right) / CH₂OH.\n"
     "(D-fructose is also acceptable: CH₂OH / C=O / HO-C-H / H-C-OH / H-C-OH / CH₂OH.)"),
    ("5. What are disaccharides? Give three examples and write the structure of sucrose.", 10,
     [("Definition: two monosaccharide units joined by a glycosidic bond (condensation, loss of water); C₁₂H₂₂O₁₁; hydrolysed to two monosaccharides", 3),
      ("Three examples with units: sucrose (glucose + fructose), maltose (glucose + glucose, α1→4), lactose (galactose + glucose, β1→4)", 3),
      ("Sucrose structure: α-D-glucopyranose C1 linked to β-D-fructofuranose C2 by an α(1→2)β glycosidic bond (Haworth), both anomeric carbons used - non-reducing", 4)],
     "Disaccharides are carbohydrates made of two monosaccharide units joined by a glycosidic bond formed by condensation (loss of a water molecule); on hydrolysis they give two monosaccharides. Most have the formula C₁₂H₂₂O₁₁.\n"
     "Examples: sucrose (glucose + fructose, cane sugar); maltose (two glucose units joined α(1→4), malt sugar); lactose (galactose + glucose joined β(1→4), milk sugar).\n"
     "Structure of sucrose (Haworth): a six-membered α-D-glucopyranose ring whose anomeric C1 is joined through an oxygen bridge to the anomeric C2 of a five-membered β-D-fructofuranose ring - α-D-glucopyranosyl-(1→2)-β-D-fructofuranoside. Because both anomeric carbons are tied up in the glycosidic bond, sucrose has no free hemiacetal group: it is a non-reducing sugar and shows no mutarotation."),
    ("6. What are starches? Show the structural differences for the polysaccharides forming it.", 15,
     [("Starch: storage polysaccharide of plants (cereals, potatoes), (C₆H₁₀O₅)ₙ, polymer of α-D-glucose; mixture of amylose (~20-25%) and amylopectin (~75-80%)", 4),
      ("Amylose: unbranched chains of α-D-glucose joined by α(1→4) glycosidic bonds, coils into a helix, deep blue with iodine, more soluble in hot water", 5),
      ("Amylopectin: branched - α(1→4) chains with α(1→6) branch points about every 20-30 glucose units, larger molecule, red-violet with iodine; diagram/ description of linkages", 6)],
     "Starch is the main storage polysaccharide of plants, found in cereals, potatoes and other tubers. It is a polymer of α-D-glucose, (C₆H₁₀O₅)ₙ, and is a mixture of two polysaccharides:\n"
     "Amylose (about 20-25%): long, unbranched chains of several hundred to thousands of α-D-glucose units joined by α(1→4) glycosidic bonds. The chain coils into a helix; it gives a deep blue-black colour with iodine (iodine fits inside the helix) and is more soluble in hot water.\n"
     "Amylopectin (about 75-80%): a much larger, highly branched molecule. Its main chains are α(1→4)-linked glucose, with branches attached through α(1→6) glycosidic bonds roughly every 20-30 glucose units. It gives a red-violet colour with iodine and forms a paste/ gel.\n"
     "Sketch: amylose = ...-Glc-α(1→4)-Glc-α(1→4)-Glc-... (straight chain); amylopectin = the same chain with a C6-OH of one glucose linked to C1 of a side chain (α(1→6) branch). (Contrast: cellulose uses β(1→4) bonds and forms straight fibres.)"),
    ("7. What is mutarotation?", 5,
     [("Change in specific rotation of a freshly prepared solution of a reducing sugar with time until a constant equilibrium value", 2),
      ("Cause: α and β anomers interconvert through the open-chain form; glucose α +112°, β +18.7°, equilibrium +52.7° (~36% α : 64% β)", 3)],
     "Mutarotation is the gradual change in the specific rotation of a freshly prepared solution of a reducing sugar until it reaches a constant (equilibrium) value. It happens because the α and β anomers (cyclic hemiacetal forms) interconvert through the open-chain aldehyde form. For D-glucose, pure α-D-glucose has [α] = +112° and pure β-D-glucose +18.7°; either solution changes to the equilibrium value of +52.7°, a mixture of about 36% α and 64% β (with a trace of open chain). Non-reducing sugars such as sucrose do not show mutarotation."),
])
Q += case("chem2022", 2, T, C2, items=[
    ("1. What are the advantages of a pH meter over pH strips?", 10,
     [("Precision/ accuracy: reads to 0.01-0.001 pH vs about 0.5-1 unit for strips; calibrated, traceable", 3),
      ("Objective digital reading - no colour judgement; not affected by sample colour/ turbidity", 3), ("Temperature compensation, continuous/ in-line monitoring, titrations, data logging, reproducibility, records for QA", 4)],
     "1. Much higher precision and accuracy: a pH meter reads to 0.01 (or 0.001) pH unit, while strips give only about 0.5-1 unit by colour matching. 2. It can be calibrated with standard buffers, so results are traceable and suitable for quality assurance. 3. The reading is objective and digital - no human judgement of colour. 4. It works in coloured, turbid or cloudy samples where strip colours cannot be read. 5. Automatic temperature compensation. 6. It allows continuous or in-line monitoring, potentiometric titrations and data logging. 7. Results are reproducible and can be recorded and stored. (Strips are cheaper and quicker for rough field checks only.)"),
    ("2. What is the relationship between pH reading and temperature for pure water?", 10,
     [("Self-ionisation H₂O ⇌ H⁺ + OH⁻ is endothermic, so Kw increases with temperature", 3), ("[H⁺] rises, so pH of pure water falls with temperature: about 7.47 at 0 °C, 7.00 at 25 °C, 6.63 at 50 °C, 6.14 at 100 °C", 4),
      ("Water stays neutral ([H⁺] = [OH⁻]) - neutral pH changes; electrode slope also changes with temperature (Nernst 2.303RT/F, 59.16 mV/pH at 25 °C) - meter ATC corrects the slope, not the true pH change", 3)],
     "The self-ionisation of water, H₂O ⇌ H⁺ + OH⁻, is endothermic, so the ionic product Kw increases as temperature rises (Kw = 1.0 × 10⁻¹⁴ at 25 °C). Therefore [H⁺] increases and the pH of pure water decreases with temperature: about 7.47 at 0 °C, 7.00 at 25 °C, 6.63 at 50 °C and about 6.14 at 100 °C. The water is still neutral because [H⁺] = [OH⁻]; only the neutral point (½pKw) shifts. In addition, the response of the pH electrode depends on temperature through the Nernst slope 2.303RT/F (59.16 mV per pH unit at 25 °C), so pH meters use automatic temperature compensation for the electrode; this does not remove the real change of the sample's pH, so the temperature should be reported with the pH."),
    ("3. Demonstrate the steps to calibrate a pH meter. How often should the equipment be calibrated?", 15,
     [("Preparation: fresh certified buffers (e.g. pH 4.01, 7.00, 10.01) bracketing samples, at the same temperature; inspect/ condition electrode, ATC probe", 4),
      ("Steps: rinse with deionised water and blot; immerse in pH 7 buffer, wait for stable reading, set/ accept; rinse; pH 4 (and/or 10) buffer, set; check slope (95-105%) and offset (±30 mV); verify with a check buffer; record", 7),
      ("Frequency: daily/ before each use or batch (more often for accurate work), after cleaning, electrode change or if a check buffer drifts; per SOP/ manufacturer", 4)],
     "Steps:\n1. Use fresh, certified buffers that bracket the expected sample pH (usually pH 4.01, 7.00 and 10.01), at the same temperature as the samples; never reuse buffer.\n2. Inspect the electrode (filling solution level, no cracks or dry bulb), open the refill hole, and connect the temperature probe (ATC).\n3. Rinse the electrode with deionised water and blot gently with tissue (do not rub).\n4. Place it in pH 7.00 buffer (zero point), stir gently, wait for a stable reading and confirm/ set the value.\n5. Rinse and blot, then place in the second buffer (pH 4.01 for acidic samples or 10.01 for alkaline), wait for stability and confirm; add a third buffer for a three-point calibration if needed.\n6. Check the slope (acceptable about 95-105% of the theoretical 59.16 mV/pH) and offset (about ±30 mV at pH 7); if out of range clean, recondition or replace the electrode and recalibrate.\n7. Verify with an independent check buffer and record the calibration in the logbook.\n8. Rinse and store the electrode in storage solution (3 M KCl), not in deionised water.\n"
     "Frequency: at least daily or before each batch of measurements (more often - e.g. every few hours - for high-accuracy work), and also after cleaning or replacing the electrode, after a large temperature change, or whenever a check buffer reading drifts outside the tolerance, as set in the laboratory SOP and manufacturer's instructions."),
    ("4. Mention the working of a combination electrode. Pictorially represent when required.", 15,
     [("Combination = glass indicator electrode + reference electrode in one body", 3),
      ("Glass electrode: thin H⁺-sensitive glass bulb, inner buffer (pH 7, KCl) with Ag/AgCl wire; hydrated gel layers exchange H⁺ - potential across membrane depends on H⁺ activity difference", 4),
      ("Reference: Ag/AgCl in KCl (3 M) in outer chamber, contact with sample via porous junction/ diaphragm - constant potential", 3),
      ("Meter measures potential difference E = E° - 0.05916 pH (25 °C, about 0 mV at pH 7); labelled sketch (bulb, inner electrolyte, internal wires, outer reference electrolyte, junction, cable, refill hole)", 5)],
     "A combination pH electrode combines the glass (indicator) electrode and the reference electrode in one body.\n"
     "Glass electrode (inner tube): ends in a thin bulb of special pH-sensitive glass. Inside is a buffer of fixed pH (usually pH 7 with KCl) and an Ag/AgCl internal wire. When the bulb is in solution, thin hydrated gel layers form on both glass surfaces and exchange H⁺ ions with the solutions; the difference in H⁺ activity between the sample and the inner buffer produces a potential across the membrane.\n"
     "Reference electrode (outer chamber around the inner tube): an Ag/AgCl wire in saturated or 3 M KCl (saturated with AgCl), which gives a constant potential. It contacts the sample through a porous ceramic junction (diaphragm) near the bottom, allowing a slow flow of KCl that completes the circuit; a refill hole lets the electrolyte be topped up.\n"
     "The meter (a high-impedance voltmeter) measures the potential difference between the two internal wires: E = E° - (2.303RT/F) pH, i.e. about 59.16 mV per pH unit at 25 °C, close to 0 mV at pH 7 (positive in acid, negative in alkali); it converts this to pH using the calibration.\n"
     "Sketch (labels expected): cable and cap at the top; refill hole; outer tube with reference electrolyte (KCl) and Ag/AgCl reference wire; inner tube with internal buffer and Ag/AgCl wire; porous junction on the side near the tip; thin glass bulb at the bottom dipped in the sample."),
])
PATTERN = STANDARD
