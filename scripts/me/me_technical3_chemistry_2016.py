"""ME Technical Paper III (Subject Specialisation Paper), Chemistry, BCSE 2016 - real paper (PDF sent by the founder; exam held 2 Oct 2016).
Standard pattern, same as the 2024 Chemistry paper (the latest), so it is ADDED to the pattern. The 2016 paper already has the
latest layout (30 MCQ x 1, 4 short answers x 5, Section B Case 1 or Case 2 x 50 (Case 1: 10+4+20+10+6; Case 2: 10+10+5+20+5)):
no re-layout was needed; each case part is loaded as one case question with its printed marks.
Repeat (same question already live for Chemistry; recorded as a 2016 appearance, NOT loaded and not padded): short answer 3
(how many mL of 37% HCl, density 1.19 g/mL, to make 1.00 L of 0.100 M HCl = 2023 MCQ 'The molarity of "concentrated" HCl
... 12.1 M. How many milliliters ... to make 0.100 M HCl?'). Part II therefore has 3 short answers here.
Replaced by a new MCQ of the same kind (marked new): 29 (Group VIA statement that is false - two options are false: the outer
configuration is ns2 np4, not ns2 np2, AND oxygen has the LOWEST, not the highest, melting and boiling point in the group).
Kept: 14 (phosphorous acid is H3PO3, so 'Phosphorous acid/ H3PO4' is the incorrect pair); 21 (ionic reactions in solution are
very fast - the textbook reason given in option c); 3 (saponification gives glycerol and soap).
Fixes: MCQ 5, 11, 14, 18 and 25 subscripts/ arrows retyped from the PDF.
No figures.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Chemistry): BCSE 2016, batch 1"
GROUP_TAG = "chem2016"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "chemistry"
ADDS_TO_PAPER = True  # 2024 is the latest Chemistry paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2016 Main Examination, Technical Paper III, Chemistry", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Chemistry"

MCQ = r"""[
{
"n": 1,
"stem": "Which one of the following is likely to be the most soluble base?",
"opts": [
"Ca(OH)2",
"Cu(OH)2",
"Ga(OH)3",
"Zn(OH)2"
]
},
{
"n": 2,
"stem": "What makes carbon such a unique element?",
"opts": [
"Elemental carbon comes in two forms, diamond and graphite.",
"Carbon has two stable isotopes, carbon-12 and carbon-13.",
"To a greater extent than any other element carbon can bond to itself to form straight chains, branched chains and rings.",
"Carbon forms covalent bonds rather than ionic bonds."
]
},
{
"n": 3,
"stem": "Hydrolysis or saponification of a fat would yield",
"opts": [
"ethanol and soap.",
"glycerol and soap.",
"water and alkene.",
"a triester of glycerol with fatty acids."
]
},
{
"n": 4,
"stem": "Analysis of a sample of a covalent compound showed that it contained 14.4% hydrogen and 85.6% carbon by mass. What is the empirical formula for the compound?",
"opts": [
"CH",
"CH2",
"CH3",
"C2H3"
]
},
{
"n": 5,
"stem": "When the following equation is balanced, the coefficients are: NH3 (g) + O2 (g) → NO2 (g) + H2O (g)",
"opts": [
"1,2,3,4",
"1,2,1,2",
"2,7,2,6",
"4,7,4,6"
]
},
{
"n": 6,
"stem": "Which hydrocarbon pair below has identical mass percentage of C?",
"opts": [
"C3H4 and C3H6",
"C2H4 and C3H4",
"C2H4 and C3H6",
"C2H4 and C4H2"
]
},
{
"n": 7,
"stem": "Determine the oxidation number of carbon in K2CO3",
"opts": [
"0",
"+2",
"-2",
"+4"
]
},
{
"n": 8,
"stem": "Which of the following has a positive charge?",
"opts": [
"Atom",
"Neutron",
"Proton",
"None of the above"
]
},
{
"n": 9,
"stem": "Which of the following statements is INCORRECT?",
"opts": [
"The atomic weight of carbon is about 12.",
"Nitrogen atom is larger than antimony atom.",
"The radius of a sodium atom is larger than that of a sodium cation.",
"Oxygen has less negative electron affinity than fluorine."
]
},
{
"n": 10,
"stem": "Which element has the lowest first ionisation energy?",
"opts": [
"He",
"Ne",
"Ar",
"Xe"
]
},
{
"n": 11,
"stem": "Consider the following reaction: 4NH3 + 5O2 → 4NO + 6H2O. The element being oxidized and the oxidizing agent are:",
"opts": [
"N and NH3",
"N and O2",
"O and NH3",
"H and NH3"
]
},
{
"n": 12,
"stem": "Which molecule has a linear arrangement of all component atoms?",
"opts": [
"CH4",
"NH3",
"H2O",
"CO2"
]
},
{
"n": 13,
"stem": "How many grams of Ca(OH)2 are contained in 1500 ml of 0.0250 M Ca(OH)2 solution?",
"opts": [
"1.85 g",
"2.35 g",
"2.78 g",
"3.17 g"
]
},
{
"n": 14,
"stem": "Which chemical name corresponding with its formula is INCORRECT?",
"opts": [
"Nitrogen oxide/ NO",
"Phosphorous acid/ H3PO4",
"Acetate ion / CH3COO-",
"Sodium chromate/ Na2CrO4"
]
},
{
"n": 15,
"stem": "What volume of 12.6 M HCl must be added to prepare a solution of 5.00 liters of 3.00 M HCl?",
"opts": [
"1.19 L",
"2.19 L",
"5.00 L",
"11.19 L"
]
},
{
"n": 16,
"stem": "According to the Lewis theory, a base",
"opts": [
"is a proton acceptor.",
"is a proton donor.",
"makes available in sharing a lone pair of electrons.",
"accepts a share in a pair of electrons."
]
},
{
"n": 17,
"stem": "Which of the following statements is false?",
"opts": [
"The density of a gas is constant as long as the temperature remains constant.",
"Gases can be expanded without limit.",
"The molecular weight of a gaseous compound is a non-variable quantity.",
"Pressure must be exerted on a sample of a gas in order to confine it."
]
},
{
"n": 18,
"stem": "A sample of oxygen occupies 47.2 liters under a pressure of 1240 torr at 25 °C. What volume would it occupy at 25 °C if the pressure were decreased to 730 torr?",
"opts": [
"23.6 L",
"47.2 L",
"80.2 L",
"94.4 L"
]
},
{
"n": 19,
"stem": "Under conditions of fixed temperature and amount of gas, Boyle’s law requires that: I. P1 V1 = P2 V2 II. PV = constant III. P1/P2 = V2/V1",
"opts": [
"I only",
"II only",
"III only",
"All of the above"
]
},
{
"n": 20,
"stem": "Which of the following boils at the highest temperature?",
"opts": [
"C2H6",
"C3H8",
"C4H10",
"C5H12"
]
},
{
"n": 21,
"stem": "The speed of a chemical reaction",
"opts": [
"is constant no matter what the temperature is.",
"is independent of the amount of contact surface of a solid involved.",
"between ions in aqueous solution is extremely rapid because there are no bonds that need to be broken.",
"varies inversely with absolute temperature."
]
},
{
"n": 22,
"stem": "Which one of the following substances can be melted without breaking chemical bonds?",
"opts": [
"Sodium sulphate",
"Sulphur dioxide",
"Zinc chloride",
"Silicon dioxide"
]
},
{
"n": 23,
"stem": "A catalyst",
"opts": [
"actually participates in the reaction.",
"changes the equilibrium concentration of the products.",
"always decreases the rate of reaction.",
"does not affect a reaction energy path."
]
},
{
"n": 24,
"stem": "Which one of the following thermodynamic quantity is not a state function?",
"opts": [
"Gibbs free energy",
"Enthalpy",
"Entropy",
"Work"
]
},
{
"n": 25,
"stem": "When the system A + B ⇌ C + D is at equilibrium,",
"opts": [
"the sum of the concentration of A and B must equal the sum of the concentrations of C and D.",
"the forward reaction has stopped.",
"neither the forward nor the reverse reaction has stopped.",
"both the forward and the reverse reactions have stopped."
]
},
{
"n": 26,
"stem": "“Equal volumes of all gases under the same condition of temperature and pressure contain the same number of molecules” was hypothesised by",
"opts": [
"Dalton-Berzellus",
"Berthollet",
"Avogadro",
"Faraday"
]
},
{
"n": 27,
"stem": "Which one of the following is a weak acid?",
"opts": [
"HCl",
"HF",
"HNO3",
"HClO3"
]
},
{
"n": 28,
"stem": "What is the electron configuration of Mn3+ ion?",
"opts": [
"[Ar] 3d5 4s2",
"[Ar] 3d5",
"[Ar] 3d4",
"[Ar] 3d3"
]
},
{
"n": 29,
"stem": "Which statement about the Group VIA elements in Periodic Table is false?",
"opts": [
"All elements have an outer electronic configuration of ns2 np2",
"The electronegativity of the elements in Group decreases as one goes down the group.",
"Most are found in sulphide deposits.",
"Oxygen has the highest boil and melting point in the group."
]
},
{
"n": 30,
"stem": "Which type of radiation is the least penetrating?",
"opts": [
"Alpha",
"Beta",
"Gamma",
"X-ray"
]
}
]"""

KEY = {
    1: ("a", "Ca(OH)2 is sparingly soluble (about 1.7 g/L); Cu(OH)2, Ga(OH)3 and Zn(OH)2 are practically insoluble."),
    2: ("c", "Catenation: carbon bonds to itself in chains, branches and rings more than any other element."),
    3: ("b", "Alkaline hydrolysis (saponification) of a fat (triglyceride) gives glycerol and the soap (salt of the fatty acids)."),
    4: ("b", "C: 85.6/12.0 = 7.13 mol; H: 14.4/1.008 = 14.3 mol; ratio 1 : 2, so CH2."),
    5: ("d", "4NH3 + 7O2 → 4NO2 + 6H2O (N: 4 = 4; H: 12 = 12; O: 14 = 8 + 6)."),
    6: ("c", "C2H4 and C3H6 both have the formula CnH2n, so the same % carbon (85.6%)."),
    7: ("d", "2(+1) + C + 3(-2) = 0, so C = +4."),
    8: ("c", "The proton carries a positive charge; the neutron is neutral and an atom is neutral overall."),
    9: ("b", "Atomic size increases down Group 15, so N is smaller than Sb - the statement is incorrect."),
    10: ("d", "Ionisation energy falls down the noble-gas group; xenon has the lowest."),
    11: ("b", "N goes from -3 in NH3 to +2 in NO (oxidised); O2 is reduced, so it is the oxidising agent."),
    12: ("d", "CO2 (O=C=O) is linear; CH4 is tetrahedral, NH3 pyramidal, H2O bent."),
    13: ("c", "1.500 L x 0.0250 mol/L = 0.0375 mol x 74.1 g/mol = 2.78 g."),
    14: ("b", "Phosphorous acid is H3PO3; H3PO4 is phosphoric acid."),
    15: ("a", "V1 = (3.00 x 5.00)/12.6 = 1.19 L."),
    16: ("c", "A Lewis base donates (makes available for sharing) a lone pair of electrons."),
    17: ("a", "Gas density also depends on pressure, so it is not constant at constant temperature alone."),
    18: ("c", "Boyle's law: V2 = 47.2 x 1240/730 = 80.2 L."),
    19: ("d", "All three are forms of Boyle's law (PV constant at fixed T and n)."),
    20: ("d", "Boiling point rises with chain length (stronger dispersion forces): C5H12 (pentane) boils highest."),
    21: ("c", "Reactions between oppositely charged ions in solution are very fast as no covalent bonds must be broken."),
    22: ("b", "SO2 is a molecular substance; melting only overcomes weak intermolecular forces. The others are ionic or a covalent network."),
    23: ("a", "A catalyst takes part in the reaction (gives a lower-energy path) and is regenerated; it does not shift equilibrium."),
    24: ("d", "Work depends on the path taken, so it is not a state function."),
    25: ("c", "Equilibrium is dynamic: forward and reverse reactions continue at equal rates."),
    26: ("c", "This is Avogadro's hypothesis (1811)."),
    27: ("b", "HF is a weak acid; HCl, HNO3 and HClO3 are strong acids."),
    28: ("c", "Mn is [Ar] 3d5 4s2; Mn3+ loses the two 4s and one 3d electron: [Ar] 3d4."),
    30: ("a", "Alpha particles are stopped by paper or a few cm of air - the least penetrating."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "The outer electronic configuration of the Group 16 (VIA) elements (oxygen to tellurium) is", ["ns2 np4", "ns2 np2", "ns2 np5", "ns2 np6"], "a",
            "Group 16 elements have six valence electrons: ns2 np4 (e.g. O 2s2 2p4, S 3s2 3p4)."),
]
Q += [
    saq(1, T, """Explain the following terms.
a) The Law of Conservation of Mass. (2 marks)
b) Isomerism and structural isomerism. (2 marks)
c) Heat capacity. (1 mark)""",
        [("a) Mass is neither created nor destroyed in a chemical reaction: total mass of reactants = total mass of products (closed system); example", 2),
         ("b) Isomerism: compounds with the same molecular formula but different arrangement of atoms (different properties); structural isomers differ in the order of bonding of atoms - chain, position, functional group isomers, with example (butane/ 2-methylpropane)", 2),
         ("c) Heat needed to raise the temperature of a substance (or object) by 1 K (1 °C); C = q/ΔT, unit J/K (specific heat per gram, molar per mole)", 1)],
        """a) Law of Conservation of Mass (Lavoisier): in a chemical reaction matter is neither created nor destroyed, so in a closed system the total mass of the reactants equals the total mass of the products. Atoms are only rearranged. Example: 2H2 (4 g) + O2 (32 g) → 2H2O (36 g).
b) Isomerism is the existence of two or more compounds (isomers) with the same molecular formula but a different arrangement of atoms, so they have different physical and/ or chemical properties. Structural (constitutional) isomerism is the type in which the atoms are joined in a different order: chain isomers (butane and 2-methylpropane, C4H10), position isomers (propan-1-ol and propan-2-ol) and functional group isomers (ethanol and dimethyl ether, C2H6O).
c) Heat capacity is the amount of heat needed to raise the temperature of a substance or object by one kelvin (1 °C): C = q/ΔT, unit J/K. Per gram it is the specific heat capacity (J/g K); per mole, the molar heat capacity."""),
    saq(2, T, "Given here is an equation: Zn + 2HCl → ZnCl2 + H2. What mass, in grams, of ZnCl2 can be prepared from the reaction of 3.27 grams of zinc with 3.30 grams of HCl? (5 marks)",
        [("Moles: Zn = 3.27/65.4 = 0.0500 mol; HCl = 3.30/36.5 = 0.0904 mol", 1.5),
         ("Limiting reagent: 0.0500 mol Zn needs 0.100 mol HCl, only 0.0904 available, so HCl is limiting", 1.5),
         ("ZnCl2 = 0.0904/2 = 0.0452 mol x 136.3 g/mol = 6.16-6.17 g (accept 6.2 g)", 2)],
        """Molar masses: Zn = 65.4, HCl = 36.5, ZnCl2 = 65.4 + 2(35.45) = 136.3 g/mol.
Moles of Zn = 3.27/65.4 = 0.0500 mol. Moles of HCl = 3.30/36.5 = 0.0904 mol.
From the equation 1 mol Zn reacts with 2 mol HCl, so 0.0500 mol Zn needs 0.100 mol HCl. Only 0.0904 mol HCl is present, so HCl is the limiting reagent (zinc is in excess).
Moles of ZnCl2 = 0.0904/2 = 0.0452 mol.
Mass of ZnCl2 = 0.0452 x 136.3 = 6.16 g (about 6.17 g with M(HCl) = 36.46) - about 6.2 g of ZnCl2 can be prepared."""),
    saq(4, T, "Calculate the number of moles and the number of grams of KMnO4 (MW = 158.0) in 3.00 litres of a 0.250 M solution. (5 marks)",
        [("Moles = M x V = 0.250 mol/L x 3.00 L = 0.750 mol (formula and answer)", 2.5), ("Mass = moles x MW = 0.750 x 158.0 = 118.5 g (about 119 g), with units", 2.5)],
        """Number of moles = molarity x volume = 0.250 mol/L x 3.00 L = 0.750 mol KMnO4.
Mass = moles x molar mass = 0.750 mol x 158.0 g/mol = 118.5 g (about 119 g) of KMnO4."""),
]
C1 = """Case 1: Volumetric analysis
Volumetric analysis is quantitative analysis involving the measurement of volumes of different solutions. These solutions are made to react completely, and the completion of the reaction is indicated by certain substances which change colour. The quantitative composition of the solutions is then determined. The success of volumetric analysis depends on the accuracy of the measuring apparatus and the quality of the other materials required."""
C2 = """Case 2: Purification by crystallisation
Solid organic compounds isolated from organic reactions are seldom pure. They are usually contaminated with small amounts of other compounds (impurities). The purification of impure crystalline compounds is usually done by crystallisation from a suitable solvent. Purification of solids by crystallisation is based on differences in their solubility in a given solvent."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("chem2016", 1, T, C1, items=[
    it("Question 1: Describe the terms commonly used in volumetric analysis.", 10,
       [("Titration, titrant and analyte (titrand)", 2), ("Standard solution, primary standard, standardisation", 2), ("Indicator, end point and equivalence point", 3), ("Concentration terms: molarity/ normality, aliquot, titre, concordant readings, blank", 3)],
       """Titration: the controlled addition of a solution from a burette to a measured volume of another solution until the reaction is just complete. Titrant: the solution of known concentration in the burette; analyte (titrand): the solution of unknown concentration in the flask.
Standard solution: a solution of accurately known concentration. Primary standard: a very pure, stable substance (e.g. anhydrous Na2CO3, potassium hydrogen phthalate, oxalic acid) weighed to make a standard solution directly. Standardisation: finding the exact concentration of a solution (e.g. NaOH, HCl) by titrating it against a primary standard (secondary standard).
Indicator: a substance that changes colour at or near the completion of the reaction (phenolphthalein, methyl orange, starch, EBT). Equivalence point: the point at which chemically equivalent amounts have reacted; end point: the point at which the indicator actually changes colour - ideally the same, the difference is the titration error.
Molarity (mol/L) and normality (g-equivalents/L); aliquot: an accurately measured portion of solution (pipetted); titre: the volume of titrant used; concordant titres: readings agreeing within about 0.1 mL; blank titration: titration without the sample to correct for reagents/ indicator."""),
    it("Question 2: List all the volumetric apparatus required for the titration process.", 4,
       [("Burette (with stand and clamp), pipette (with pipette filler), volumetric (standard) flask, conical (titration) flask; also measuring cylinder, funnel, beakers, wash bottle, white tile, analytical balance and weighing bottle (any 8, half mark each)", 4)],
       """Burette (with burette stand and clamp); volumetric pipette with pipette filler (bulb); volumetric (standard/ graduated) flask for making standard solutions; conical (Erlenmeyer/ titration) flask; measuring cylinder; small funnel for filling the burette; beakers; wash bottle with distilled water; white tile; analytical balance and weighing bottle for the primary standard; dropper for the indicator."""),
    it("Question 3: Describe in sequence how to prepare and use a burette for titration.", 20,
       [("Inspect: clean, no cracks, tap/ stopcock works and does not leak (grease glass stopcock lightly)", 3), ("Wash with detergent, rinse with tap water then distilled water; drains without droplets on the wall", 3), ("Rinse 2-3 times with a few mL of the titrant, running some through the tip, discard", 3), ("Clamp vertically; fill with a funnel above zero; remove the funnel; open tap to fill the tip and expel air bubbles; bring meniscus to/ near zero", 4), ("Read initial volume at eye level (bottom of meniscus, to 0.05 mL) and record", 2), ("Titrate: tap with left hand, swirl flask with right, white tile, fast then dropwise near end point, wash down walls, half drops; read final volume; repeat for concordant titres; empty and rinse burette after use", 5)],
       """1. Check the burette: it should be clean, undamaged, with a tap that turns freely and does not leak (a glass stopcock is lightly greased; a PTFE tap is checked for tightness).
2. Clean it with detergent and a burette brush, rinse well with tap water and then with distilled water; a clean burette drains without leaving droplets on the inner wall.
3. Rinse the burette two or three times with small portions (about 5 mL) of the titrant, tilting and rotating it so the solution wets the whole inside, and run some out through the tip each time; discard the rinsings. This prevents dilution of the titrant by water left inside.
4. Clamp the burette vertically in a burette stand. Using a small funnel, fill it with titrant to a little above the zero mark; remove the funnel (drops falling from it would change the reading).
5. Open the tap fully for a moment to fill the tip and drive out any air bubbles; then run out solution until the meniscus is at or just below zero.
6. Remove any hanging drop from the tip. Read the initial volume with the eye level with the bottom of the meniscus (for coloured solutions such as KMnO4, read the top), to the nearest 0.05 mL, and record it.
7. Pipette the analyte into a conical flask, add indicator and place it on a white tile under the burette.
8. Titrate: control the tap with one hand (normally the left, fingers around the tap) and swirl the flask with the other. Add titrant quickly at first, then dropwise as the colour starts to persist; near the end point wash the flask walls with distilled water and add half drops, until the colour change is permanent.
9. Read and record the final volume; the titre = final - initial reading. Do a rough titration first, then repeat accurate titrations until concordant titres (within 0.1 mL) are obtained.
10. After use, drain the burette, rinse it with distilled water and store it upside down or filled with distilled water."""),
    it("Question 4: What are the precautions to be observed while using a burette?", 10,
       [("Clean, rinsed with titrant (not water) before filling; no leaks; tap greased/ working", 2.5), ("Vertical clamping; remove funnel; no air bubbles in tip; no hanging drop", 2.5), ("Read at eye level, bottom of meniscus (top for dark solutions), use reading card, same person/ position; do not read in a hurry", 2.5), ("Add dropwise near end point, swirl, do not let solution fall on outside; never fill above eye level standing on chairs; do not use for hot solutions/ alkali left long (glass tap seizes); rinse after use", 2.5)],
       """- Use a clean burette rinsed with the titrant, never filled when wet with water.
- Check that the tap does not leak and turns smoothly; do not over-grease (grease can block the tip).
- Clamp the burette vertically; remove the funnel before reading or titrating.
- Remove air bubbles from the tip and any hanging drop before readings.
- Read with the eye level with the meniscus (avoid parallax), at the bottom of the meniscus for colourless solutions and the top for dark ones, using a white card or anti-parallax card; record to 0.05 mL.
- Start each titration from a recorded reading, not necessarily zero, and do not let the level fall below the last graduation.
- Add titrant slowly and dropwise near the end point while swirling; wash drops from the flask walls into the solution.
- Do not fill the burette above eye level without lowering it; fill carefully using a funnel.
- Do not leave alkaline solutions in a glass-tap burette (the tap seizes); do not heat the burette or use it for hot solutions.
- Rinse with distilled water after use and store safely."""),
    it("Question 5: What is a parallax? Describe and illustrate how to use an anti-parallax paper index to take the correct burette reading.", 6,
       [("Parallax: apparent shift in position of the meniscus against the scale when viewed from an angle; reading too high or too low", 2), ("Anti-parallax card: card with a black strip (half black, half white) held behind the burette with the top of the black strip just below the meniscus; the meniscus appears sharp and black; eye level with it; read bottom of meniscus", 3), ("Sketch: eye level, meniscus, card behind burette, correct and wrong lines of sight", 1)],
       """Parallax is the apparent change in the position of an object (here the meniscus) against a scale when it is viewed from different angles. If the eye is above the meniscus the reading appears too low (smaller volume); if below, too high. The reading is correct only when the line of sight is level with the meniscus and at right angles to the burette.
Anti-parallax card (reading card): a white card with a black band (or the lower half black). Hold it behind the burette with the upper edge of the black band 1-2 mm below the bottom of the meniscus. The meniscus then appears as a sharp black curve against the white background. Move your head until the graduation lines at the front and back of the burette coincide (they appear as one straight line) - your eye is then level with the meniscus - and read the scale at the bottom of the meniscus to 0.05 mL.
Sketch: a burette with meniscus, the card behind it, and three lines of sight - from above (reads low), level (correct) and from below (reads high)."""),
])
Q += case("chem2016", 2, T, C2, items=[
    it("Question 1: List the crystallisation processes (steps) involved in purification.", 10,
       [("Choosing the solvent; dissolving the impure solid in minimum hot solvent", 2), ("Decolourising with activated charcoal (if coloured) and hot (gravity) filtration of insoluble impurities", 2), ("Cooling slowly to crystallise (seeding/ scratching if needed)", 2), ("Collecting crystals by suction (vacuum) filtration and washing with a little cold solvent", 2), ("Drying the crystals; checking purity (melting point); recrystallise if needed", 2)],
       """1. Selection of a suitable solvent (by small solubility tests).
2. Dissolving the impure solid in the minimum volume of hot (near boiling) solvent to make a saturated solution.
3. Decolourising, if needed, with a small amount of activated charcoal.
4. Hot (gravity) filtration to remove insoluble impurities and charcoal.
5. Cooling the filtrate slowly (then in an ice bath) so that crystals form; induce crystallisation by scratching or seeding if needed.
6. Collecting the crystals by suction filtration (Buchner funnel).
7. Washing the crystals with a little ice-cold solvent.
8. Drying the crystals (air, oven or desiccator) and testing purity (melting point); repeating (recrystallisation) if necessary."""),
    it("Question 2: What are the desirable characteristics or qualities of the solvent required for crystallisation?", 10,
       [("Dissolves the compound well when hot and poorly when cold (large temperature coefficient of solubility)", 3), ("Impurities either very soluble (stay in solution) or insoluble (filtered off hot)", 2), ("Does not react with the compound", 2), ("Boiling point suitable - lower than the melting point of the compound, volatile enough to remove easily", 1.5), ("Gives well-formed crystals; non-toxic, non-flammable, cheap, available", 1.5)],
       """A good crystallisation solvent: (1) dissolves the compound readily when hot but only sparingly when cold, so that most of it crystallises on cooling (good recovery); (2) dissolves the impurities very well even when cold (so they stay in the mother liquor) or does not dissolve them at all (so they are removed by hot filtration); (3) does not react chemically with the compound; (4) has a boiling point lower than the melting point of the compound (to avoid 'oiling out') but not so low that it evaporates too fast - and is volatile enough to be removed easily from the crystals; (5) gives well-formed crystals; (6) is cheap, readily available, non-toxic and preferably non-flammable. Common solvents: water, ethanol, methanol, acetone, ethyl acetate, hexane or a mixed solvent pair (e.g. ethanol-water)."""),
    it("Question 3: Name the apparatus and materials required for the process.", 5,
       [("Apparatus: beakers/ conical flasks, hot plate or water bath, stirring rod, filter funnel (stemless) and fluted filter paper, Buchner funnel and filter flask with vacuum pump/ aspirator, watch glass, spatula, ice bath, desiccator/ oven, melting point apparatus (any 8)", 3.5), ("Materials: impure compound, suitable solvent, activated charcoal, filter paper, boiling chips, ice, seed crystal", 1.5)],
       """Apparatus: conical (Erlenmeyer) flasks and beakers, hot plate or water bath (heating mantle; no open flame with flammable solvents), glass stirring rod, boiling tubes for solvent tests, stemless funnel with fluted filter paper for hot filtration, Buchner funnel, filter (suction) flask and water aspirator or vacuum pump, watch glass, spatula, ice bath, desiccator or drying oven, balance, melting point apparatus with capillary tubes.
Materials: the impure solid, the chosen solvent (or solvent pair), activated charcoal, filter papers, boiling chips, ice, a seed crystal of the pure compound."""),
    it("Question 4: Describe how each step of the crystallisation process is carried out.", 20,
       [("Solvent selection by test-tube trials", 3), ("Dissolution in minimum hot solvent with boiling chips, adding solvent in small portions", 4), ("Decolourising with charcoal (cool slightly first) and hot gravity filtration with pre-heated stemless funnel and fluted paper", 4), ("Slow cooling, then ice bath; induce by scratching or seeding", 3), ("Suction filtration, washing with ice-cold solvent, drying, weighing and % recovery", 4), ("Safety: no flames with organic solvents, fume hood", 2)],
       """1. Choosing the solvent: put about 0.1 g of the solid in test tubes with about 1 mL of different solvents. A suitable one dissolves little at room temperature, dissolves all on heating and gives crystals on cooling.
2. Dissolving: put the impure solid in a conical flask with boiling chips, add a small amount of the solvent and heat to boiling on a water bath or hot plate; add more hot solvent in small portions with swirling until the solid just dissolves (minimum volume, to give a saturated solution and good recovery).
3. Decolourising: if the solution is coloured by impurities, cool it slightly (to avoid boiling over), add a little activated charcoal, and boil for a few minutes - coloured impurities are adsorbed.
4. Hot filtration: filter the hot solution quickly through a fluted filter paper in a pre-warmed stemless funnel into a warm flask, to remove insoluble impurities and charcoal without crystals forming in the funnel.
5. Crystallisation: cover the flask and let the filtrate cool slowly to room temperature undisturbed (slow cooling gives large, pure crystals), then cool in an ice bath to complete crystallisation. If no crystals appear, scratch the inside of the flask with a glass rod or add a seed crystal.
6. Collection: filter the crystals by suction using a Buchner funnel and filter flask; the soluble impurities stay in the mother liquor.
7. Washing: with the vacuum off, wash the crystals with a small amount of ice-cold solvent, then suck dry.
8. Drying: spread the crystals on a watch glass or filter paper and dry in air, in an oven below the melting point, or in a desiccator. Weigh and calculate the percentage recovery.
Safety: organic solvents are flammable - heat on a water bath or hot plate, never with an open flame, and work in a fume hood."""),
    it("Question 5: What method would you use for the final purity test, and how?", 5,
       [("Melting point determination: pure compound melts sharply (range 1-2 °C) at the literature value; impurities lower and broaden the range", 2), ("Procedure: dry, powdered sample in a sealed capillary, attached to thermometer in Thiele tube/ melting point apparatus, heat slowly (1-2 °C/min near m.p.), record start and end of melting; mixed melting point with authentic sample", 2), ("Other: TLC single spot (or repeat crystallisation until m.p. constant)", 1)],
       """Melting point determination. A pure crystalline compound melts sharply over a narrow range (about 1-2 °C) at its known (literature) melting point; impurities lower the melting point and make the range wider.
Method: grind a little of the dry crystals, fill a capillary tube (sealed at one end) to about 2-3 mm, and place it in a melting point apparatus (or attach it to a thermometer in a Thiele tube with liquid paraffin). Heat quickly to about 10-15 °C below the expected melting point, then slowly (1-2 °C per minute). Record the temperature at which melting starts and the temperature at which the solid has completely melted. A sharp range at the literature value shows purity; a mixed melting point with an authentic sample (no depression) confirms identity. If the range is low or broad, recrystallise again until the melting point is constant. Thin-layer chromatography (a single spot) can be used as an additional check."""),
])
PATTERN = STANDARD
