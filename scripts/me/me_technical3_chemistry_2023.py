"""ME Technical Paper III (Subject Specialisation Paper), Chemistry, BCSE 2023 - real paper (PDF sent by the founder, 29 Nov 2026).
Standard pattern, same as the 2024 paper (the latest Chemistry paper), so it is ADDED to the pattern.
Replaced by a new MCQ (marked new): 6 (aqua regia: nitrosyl chloride and nascent chlorine are both cited as the active agents).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Chemistry): BCSE 2023, batch 1"
GROUP_TAG = "chem2023"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "chemistry"
ADDS_TO_PAPER = True  # 2024 is the latest Chemistry paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2023 Main Examination, Technical Paper III, Chemistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Chemistry"

MCQ = r"""[
{
"n": 1,
"stem": "The fundamental particles present in equal numbers in neutral atoms are:",
"opts": [
"Protons and electrons",
"Neutrons and electrons",
"Protons and neutrons",
"Protons and positrons"
]
},
{
"n": 2,
"stem": "Chemical formula of calcium nitride is",
"opts": [
"Ca2N3",
"Ca2N",
"Ca2N5",
"Ca3N2"
]
},
{
"n": 3,
"stem": "An atom has 7 electrons in its M-shell and contains 18 neutrons in its nucleus. What is its mass number?",
"opts": [
"25",
"35",
"27",
"43"
]
},
{
"n": 4,
"stem": "What is the most abundant element in the air we breathe?",
"opts": [
"Oxygen",
"Nitrogen",
"Argon",
"Helium"
]
},
{
"n": 5,
"stem": "Which of the following is a triatomic molecule?",
"opts": [
"Ammonia",
"Nitric acid",
"Ozone",
"Sulphur trioxide"
]
},
{
"n": 6,
"stem": "Which substance is mainly responsible for dissolving noble metals by aqua-regia?",
"opts": [
"Nitrosyl chloride",
"Nitroso ferrous sulphate",
"Aqua-fortis",
"Nascent chlorine"
]
},
{
"n": 7,
"stem": "Which of the following type of coal has maximum carbon content?",
"opts": [
"Peat",
"Lignite",
"Anthracite",
"Bituminous"
]
},
{
"n": 8,
"stem": "Brass is an alloy primarily composed of:",
"opts": [
"Copper and Zinc",
"Lead and Zinc",
"Copper and Lead",
"Zinc and Lead"
]
},
{
"n": 9,
"stem": "How many carbon and hydrogen atoms are there in propane, respectively?",
"opts": [
"2,4",
"3,8",
"2,6",
"4,7"
]
},
{
"n": 10,
"stem": "All of the following elements are native EXCEPT",
"opts": [
"Gold",
"Silver",
"Platinum",
"Aluminium"
]
},
{
"n": 11,
"stem": "The metal which reacts MOST vigorously with cold water is",
"opts": [
"Calcium",
"Potassium",
"Magnesium",
"Sodium"
]
},
{
"n": 12,
"stem": "Electromagnetic radiation with maximum wavelength is",
"opts": [
"Ultraviolet",
"Radio waves",
"X-rays",
"Infrared"
]
},
{
"n": 13,
"stem": "Washing soda is the common name for",
"opts": [
"Calcium carbonate",
"Calcium bicarbonate",
"Sodium carbonate",
"Sodium bicarbonate"
]
},
{
"n": 14,
"stem": "Which of the following is not a property or parameter of electromagnetic radiation?",
"opts": [
"Wavelength",
"Voltage",
"Wave number",
"Amplitude"
]
},
{
"n": 15,
"stem": "Buffer solutions are used with pH probes for the purpose of:",
"opts": [
"Electrode inspection",
"Cleaning",
"Calibration",
"None of the above"
]
},
{
"n": 16,
"stem": "Beer Lambert’s law gives the relation between which of the following?",
"opts": [
"Reflected radiation and concentration",
"Scattered radiation and concentration",
"Energy absorption and concentration",
"Energy absorption and reflected radiation"
]
},
{
"n": 17,
"stem": "Which element in glucose C6H12O6 is having percentage composition of 53.333%?",
"opts": [
"Carbon",
"Hydrogen",
"Oxygen",
"None"
]
},
{
"n": 18,
"stem": "A substance which gives hydronium ion on dissolving in water is",
"opts": [
"Acid",
"Base",
"Salt",
"Neutral substance"
]
},
{
"n": 19,
"stem": "A non-metal which remains liquid at room temperature is",
"opts": [
"Chlorine",
"Bromine",
"Phosphorus",
"Helium"
]
},
{
"n": 20,
"stem": "How many grams are there in 1 mole of H2O?",
"opts": [
"16 gms",
"18 gms",
"20 gms",
"22 gms"
]
},
{
"n": 21,
"stem": "Permanent hardness of water is due to the presence of:",
"opts": [
"Calcium Sulphate",
"Calcium bicarbonate",
"Sodium bicarbonate",
"Magnesium bicarbonate"
]
},
{
"n": 22,
"stem": "A scale measures the mass of objects as consistently 1 kg less than their actual mass. How do you describe the scale?",
"opts": [
"It is neither accurate nor precise",
"It is precise, but not accurate",
"It is accurate, but not precise",
"It is both accurate and precise"
]
},
{
"n": 23,
"stem": "The oxidation number of Cr in K2Cr2O7 is",
"opts": [
"+6",
"-5",
"+3",
"-4"
]
},
{
"n": 24,
"stem": "In a concentrated solution there is",
"opts": [
"No solute",
"A large amount of solvent",
"No solvent",
"A large amount of solute"
]
},
{
"n": 25,
"stem": "Identify the metalloid from the following:",
"opts": [
"Silicon",
"Lead",
"Cadmium",
"Bismuth"
]
},
{
"n": 26,
"stem": "Which group in the modern periodic table contains elements that are inert gases?",
"opts": [
"Group 15",
"Group 16",
"Group 17",
"Group 18"
]
},
{
"n": 27,
"stem": "Which of the following is a property of an acid?",
"opts": [
"Acids reacts with metals",
"Acids taste sour",
"Acids turn blue litmus paper red",
"All of the above"
]
},
{
"n": 28,
"stem": "The percentage composition of water in FeSO4.7H2O is: (Fe= 56; S = 32; O =16; H =1)",
"opts": [
"51.42%",
"45.32%",
"53.10%",
"51.05%."
]
},
{
"n": 29,
"stem": "Molecular weight of HNO3 is 63. The percentage composition of hydrogen is about________.",
"opts": [
"1.6",
"2.6",
"16.1",
"22.3"
]
},
{
"n": 30,
"stem": "The molarity of “concentrated” HCl purchased for laboratory use is 12.1 M. How many milliliters of this reagent should be diluted to 1.00 L to make 0.100 M HCl?",
"opts": [
"6.20 ml",
"8.26 ml",
"7.32 ml",
"5.34 ml"
]
}
]"""
KEY = {
    1: ("a", "A neutral atom has equal numbers of protons and electrons."), 2: ("d", "Ca²⁺ and N³⁻ give Ca₃N₂."),
    3: ("b", "7 electrons in the M shell means 2, 8, 7 = 17 protons (chlorine); 17 + 18 neutrons = 35."), 4: ("b", "Air is about 78% nitrogen."),
    5: ("c", "Ozone (O₃) has three atoms."), 7: ("c", "Anthracite has the highest carbon content (about 90%+)."), 8: ("a", "Brass = copper + zinc."),
    9: ("b", "Propane is C₃H₈."), 10: ("d", "Aluminium is never found native; gold, silver and platinum can be."), 11: ("b", "Potassium reacts most vigorously of those listed."),
    12: ("b", "Radio waves have the longest wavelength."), 13: ("c", "Washing soda is Na₂CO₃·10H₂O."), 14: ("b", "Voltage is not a property of EM radiation."),
    15: ("c", "Buffers of known pH calibrate pH electrodes."), 16: ("c", "Beer-Lambert: absorbance is proportional to concentration (A = εbc)."),
    17: ("c", "O: 96/180 = 53.33% (C is 40%)."), 18: ("a", "Acids give H₃O⁺ in water."), 19: ("b", "Bromine is the only liquid non-metal at room temperature."),
    20: ("b", "M(H₂O) = 18 g/mol."), 21: ("a", "Calcium (and magnesium) sulphates/ chlorides cause permanent hardness."),
    22: ("b", "A consistent error: precise (repeatable) but not accurate."), 23: ("a", "2(+1) + 2x + 7(-2) = 0, so x = +6."),
    24: ("d", "A concentrated solution has a large amount of solute."), 25: ("a", "Silicon is a metalloid."), 26: ("d", "Group 18: noble (inert) gases."),
    27: ("d", "Acids react with metals, taste sour and turn blue litmus red."), 28: ("b", "M = 278; water = 126/278 = 45.32%."),
    29: ("a", "1/63 × 100 ≈ 1.6%."), 30: ("b", "V = 0.100 × 1.00 / 12.1 = 0.00826 L = 8.26 mL."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "Aqua regia, which dissolves gold and platinum, is a mixture of", ["concentrated HNO₃ and concentrated HCl in the ratio 1:3", "concentrated H₂SO₄ and HCl in the ratio 1:1", "concentrated HNO₃ and H₂SO₄ in the ratio 1:3", "dilute HCl and water"], "a",
            "Aqua regia is 1 volume of nitric acid to 3 volumes of hydrochloric acid."),
    saq(1, T, """a) What do you mean by concentration of a solution? (1 mark)
b) Define normality and molarity. (2 marks)
c) State one difference between precision and accuracy with example. (2 marks)""",
        [("a) Amount of solute present in a given amount of solution/ solvent", 1), ("b) Molarity = moles of solute per litre of solution; normality = gram equivalents of solute per litre of solution", 2),
         ("c) Accuracy = closeness to true value; precision = closeness of repeated results to each other; example", 2)],
        """a) Concentration is the amount of solute present in a given quantity of solution (or solvent), e.g. mol/L, g/L, % w/v, ppm.
b) Molarity (M) is the number of moles of solute per litre of solution. Normality (N) is the number of gram-equivalents of solute per litre of solution (e.g. 1 M H₂SO₄ = 2 N).
c) Accuracy is how close a result is to the true value; precision is how close repeated results are to each other. Example: if the true value is 10.0 mg/L and repeated results are 12.1, 12.0, 12.1 mg/L, the analysis is precise but not accurate."""),
    saq(2, T, """a) What is a standard solution? (1 mark)
b) What is the purpose of using a standard solution in quantitative measurements? (2 marks)
c) What is the difference between a working standard and a reference standard? (2 marks)""",
        [("a) Solution of accurately known concentration", 1), ("b) To determine unknown concentrations by titration/ comparison; to calibrate instruments; check accuracy/ quality control", 2),
         ("c) Reference standard: highest-quality certified material traceable to SI/ CRM, used to calibrate/ verify other standards; working standard: routine standard prepared/ checked against reference, used daily", 2)],
        """a) A standard solution is a solution whose concentration is accurately known.
b) It is used to find the concentration of unknown samples (by titration or by comparison), to calibrate instruments and prepare calibration curves, and to check the accuracy of methods in quality control.
c) A reference (primary/certified) standard is a high-purity, certified material traceable to SI units, kept carefully and used to calibrate or verify other standards. A working standard is prepared from or checked against the reference standard and is used routinely in daily analyses, so the reference standard is preserved."""),
    saq(3, T, """a) What is spectroscopy? (1.5 marks)
b) What are some of the spectroscopic techniques used in analytical chemistry? (2 marks)
c) What is the purpose of a monochromator in atomic spectroscopy? (1.5 marks)""",
        [("a) Study of interaction of electromagnetic radiation with matter (absorption, emission, scattering) to identify/ quantify substances", 1.5), ("b) e.g. UV-Vis, IR/FTIR, AAS, ICP-OES, ICP-MS, fluorescence, NMR, XRF, Raman", 2),
         ("c) Isolates a narrow band/ specific wavelength (analyte line), removes other wavelengths and stray light; improves selectivity", 1.5)],
        """a) Spectroscopy is the study of the interaction of electromagnetic radiation with matter - absorption, emission or scattering - used to identify substances and measure their amounts.
b) UV-Visible spectrophotometry, infrared (FTIR) spectroscopy, atomic absorption spectroscopy (AAS), inductively coupled plasma optical emission spectroscopy (ICP-OES) and ICP-MS, fluorescence, NMR, X-ray fluorescence and Raman spectroscopy.
c) The monochromator selects the narrow wavelength band of the analyte's spectral line and blocks other wavelengths and emission lines, improving selectivity and reducing interference."""),
    saq(4, T, """a) What is a calibration curve? (1 mark)
b) What are the potential sources of error in analytical measurements? (2 marks)
c) What is the principle behind gravimetric analysis? (2 marks)""",
        [("a) Plot of instrument response against concentrations of standards, used to find unknown concentrations", 1), ("b) Systematic (instrument, method, reagent, personal) and random errors; sampling, contamination, calibration, matrix interferences", 2),
         ("c) Analyte converted to a pure, insoluble compound of known composition, separated, dried/ ignited and weighed; mass used to calculate amount", 2)],
        """a) A calibration curve is a graph of the instrument signal (e.g. absorbance) against the known concentrations of standard solutions; the concentration of an unknown is read from its signal.
b) Systematic errors - faulty or uncalibrated instruments, impure reagents, method errors (incomplete reactions, interferences), personal errors; random errors - small uncontrolled variations; also poor sampling, contamination, losses and matrix effects.
c) In gravimetric analysis the analyte is converted into a pure, stable, insoluble compound of known composition (e.g. sulphate precipitated as BaSO₄), which is filtered, washed, dried or ignited and weighed; the mass of analyte is calculated from the mass of precipitate and its formula."""),
]
C1 = """CASE I
As a chemist working for the National Water Testing Laboratory, you are given the responsibility to initiate a comprehensive water quality monitoring and assessment program for the Thimphu River (Thim Chu). The objective of this program is to gain valuable insights into the current state of the river's water quality through rigorous field sampling, on-site testing, and subsequent laboratory analysis and data interpretation.
The ultimate goal is to provide actionable recommendations to improve the river's water quality for the benefit of the environment and the communities relying on it."""
C2 = """CASE II
ABC Laboratory is a well-established mineral testing laboratory. With a track record of over a decade, the laboratory has earned a reputation for providing reliable and accurate sample analysis services. Their commitment to quality has earned them the trust of numerous government and private organizations. To further strengthen its position in the industry and provide an added level of assurance on the reliability and accuracy of the results, the management of ABC Laboratory decides to pursue laboratory accreditation for the ISO/IEC 17025, which is an international standard for testing and calibration laboratories.
The accreditation entails a rigorous evaluation of the laboratory's technical competence and quality management systems by an independent accrediting body."""
Q += case("chem2023", 1, T, C1, items=[
    ("1. Define water sampling and elaborate on the importance of monitoring water quality.", 10,
     [("Definition: collecting representative portions of water (grab/ composite, proper containers, preservation, chain of custody)", 4), ("Importance: public health (drinking water), aquatic life, detect pollution sources (sewage, construction, industry), trends, compliance, planning", 6)],
     "Water sampling is collecting a representative portion of water from a site, using proper methods (grab or composite samples, clean containers, preservation, labelling and chain of custody), so that its quality can be measured. Monitoring water quality is important to protect public health - the Thim Chu supplies drinking water and irrigation; to protect fish and aquatic ecosystems; to detect pollution from sewage, urban run-off, construction and industry; to track trends and seasonal changes; to check compliance with national standards; and to guide planning and corrective action."),
    ("2. Which water quality parameters are typically measured on-site, and what is the significance of conducting on-site measurement?", 10,
     [("On-site parameters: temperature, pH, dissolved oxygen, electrical conductivity/ TDS, turbidity, ORP; flow, colour/ odour", 5), ("Significance: these change quickly after sampling (gases, temperature, pH); real-time results; guide sampling; avoid preservation errors", 5)],
     "Parameters usually measured on-site with field meters: water temperature, pH, dissolved oxygen, electrical conductivity and total dissolved solids, turbidity, oxidation-reduction potential, plus flow and observations of colour and odour. On-site measurement matters because these values change quickly once the sample is taken (dissolved gases escape, temperature and pH change, micro-organisms act), so field readings are more accurate; they also give immediate information to spot pollution and decide where further samples are needed."),
    ("3. Which major cations and anions are commonly analysed in the laboratory, and how do their levels affect water quality?", 10,
     [("Cations: Ca²⁺, Mg²⁺ (hardness), Na⁺, K⁺, NH₄⁺, Fe, heavy metals", 4), ("Anions: Cl⁻, SO₄²⁻, NO₃⁻, NO₂⁻, PO₄³⁻, HCO₃⁻/ CO₃²⁻, F⁻", 3), ("Effects: hardness/ scaling, salinity/ taste, nutrients → eutrophication, nitrate health risk (blue baby), ammonia toxicity to fish, fluoride", 3)],
     "Major cations: calcium and magnesium (cause hardness and scaling), sodium and potassium (salinity, taste), ammonium (sign of sewage, toxic to fish), and iron/manganese (colour, staining). Major anions: chloride (salinity, taste, corrosion), sulphate (taste, laxative effect at high levels), nitrate and nitrite (fertiliser and sewage pollution; high nitrate causes 'blue baby' syndrome), phosphate (with nitrate causes eutrophication and algal blooms), bicarbonate/carbonate (alkalinity, buffering), and fluoride (protects teeth at low levels but causes fluorosis at high levels)."),
    ("4. Discuss some of the advanced analytical instruments used in the laboratory for determination of trace contaminants and pollutants.", 10,
     [("AAS (flame/ graphite furnace) for metals; ICP-OES/ ICP-MS for multi-element trace metals", 4), ("Ion chromatography for anions/ cations; GC-MS for organics (pesticides, VOCs); HPLC/ LC-MS", 4), ("UV-Vis, TOC analyser; principle and detection limits", 2)],
     "Atomic absorption spectrometry (flame and graphite furnace) measures metals such as lead, cadmium and arsenic at ppb levels. ICP-OES and ICP-MS measure many trace elements simultaneously, ICP-MS down to parts per trillion. Ion chromatography separates and measures anions and cations (nitrate, sulphate, fluoride). Gas chromatography-mass spectrometry identifies organic pollutants such as pesticides and volatile organics; HPLC and LC-MS analyse non-volatile organics and pharmaceuticals. UV-Visible spectrophotometers and TOC analysers measure nutrients and organic carbon."),
    ("5. Describe the importance of setting water quality standards. How do these standards help in comparing water quality data with regulatory limits?", 10,
     [("Importance: define safe/ acceptable limits for health and ecosystems for each use; basis for regulation, enforcement, permits (NEC Bhutan standards, WHO guidelines)", 5), ("Comparison: results checked against limits to classify water, flag exceedances, trigger action, trend reporting; need comparable methods and QA", 5)],
     "Water quality standards (e.g. Bhutan's National Environment Commission standards and the Bhutan Drinking Water Quality Standard, based on WHO guidelines) define safe limits for each parameter for drinking, aquatic life, irrigation or recreation. They protect health and ecosystems, give a legal basis for regulation, discharge permits and enforcement, and set clear targets for treatment. Measured results are compared with the limits to classify the river, identify parameters and sites that exceed limits, trigger investigation or corrective action, and report trends to authorities and the public; this works only if standard methods and quality assurance are used so that data are comparable."),
])
Q += case("chem2023", 2, T, C2, items=[
    ("1. What is laboratory accreditation? What are the potential benefits of laboratory accreditation?", 10,
     [("Definition: formal third-party recognition by an accreditation body that a lab is competent to carry out specific tests/ calibrations (ISO/IEC 17025)", 4), ("Benefits: confidence/ credibility, international acceptance (ILAC MRA), fewer re-tests, better quality system, more clients/ market, staff competence, risk reduction", 6)],
     "Laboratory accreditation is formal recognition by an independent accreditation body that a laboratory is technically competent to carry out specific tests or calibrations and operates a quality management system, assessed against ISO/IEC 17025. Benefits: greater confidence in results among clients and regulators; international acceptance of test reports through mutual recognition agreements (ILAC), reducing re-testing for exports; a stronger quality system and fewer errors; competitive advantage and new clients; better trained staff; and reduced legal and commercial risk."),
    ("2. What are the key steps involved in the laboratory accreditation process?", 10,
     [("Preparation: gap analysis, quality manual/ procedures, method validation, uncertainty, training, internal audit, management review, proficiency testing", 5), ("Application to accreditation body, document review, pre-assessment, on-site assessment, corrective actions for non-conformities, decision/ certificate, surveillance and reassessment", 5)],
     "1. Understand ISO/IEC 17025 and do a gap analysis. 2. Develop the management system: quality manual, procedures, records, document control. 3. Validate/verify test methods, estimate measurement uncertainty, ensure equipment calibration and traceability, train and authorise staff. 4. Take part in proficiency testing. 5. Conduct internal audits and a management review. 6. Apply to an accreditation body and submit documents. 7. Document review and (optional) pre-assessment. 8. On-site assessment by assessors, including witnessing tests. 9. Close non-conformities with corrective actions. 10. Accreditation decision and certificate for a defined scope, followed by surveillance visits and periodic reassessment."),
    ("3. According to you, what challenges might the laboratory encounter during the assessment process?", 10,
     [("Documentation gaps, incomplete records, uncontrolled documents", 3), ("Technical: method validation, measurement uncertainty, calibration/ traceability, reference materials, PT performance", 4), ("Resources/ staff: training, competence, workload, cost, resistance to change, management commitment", 3)],
     "Likely challenges: incomplete or inconsistent documentation and records; methods not fully validated and measurement uncertainty not estimated; equipment calibration and metrological traceability gaps, or lack of certified reference materials; poor or missing proficiency-testing results; staff competence and training records not complete; limited budget for calibration, PT and assessment fees; heavy workload; resistance to new procedures; and the time needed to close non-conformities before the deadline."),
    ("4. What strategies can be employed to address potential gaps and non-conformities during the assessment?", 10,
     [("Root cause analysis and corrective action plans with responsibilities and deadlines; verify effectiveness", 4), ("Training, consultant/ mentoring, internal audits and mock assessments, management support and resources", 4), ("Communication with assessors, document control, continual improvement", 2)],
     "Respond to each non-conformity with root-cause analysis, a corrective action plan with clear responsibilities and deadlines, and evidence that the action worked. Close documentation gaps quickly through document control. Provide training and, if needed, external experts or mentoring from an accredited laboratory. Run internal audits and mock assessments beforehand. Secure management commitment and resources (calibration, reference materials, PT schemes). Communicate openly with assessors and build continual improvement into daily work."),
    ("5. How can the laboratory leverage accreditation to expand collaborations and partnerships with other institutions?", 10,
     [("Use recognised status to bid for government/ private/ international contracts, export testing", 4), ("Partnerships: inter-laboratory comparisons, PT provider, training and research with universities, sharing methods/ equipment", 4), ("Marketing and reputation, networks (regional accreditation forums)", 2)],
     "Accreditation makes the laboratory's reports trusted nationally and internationally, so it can bid for testing contracts from government agencies, mining and construction companies and exporters, and its results are accepted abroad. It can partner with universities and research institutes for joint projects and student training, organise or join inter-laboratory comparisons and proficiency-testing schemes, share methods and specialised equipment, offer training to other laboratories seeking accreditation, and promote its accredited status to attract new clients and regional networks."),
])
PATTERN = STANDARD
