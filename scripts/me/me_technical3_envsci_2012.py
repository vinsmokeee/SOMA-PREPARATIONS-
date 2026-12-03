"""ME Technical Paper III (Subject Specialisation Paper), Environmental Science, BCSE 2012 - real paper (PDF sent by the
founder; exam held 14 October 2012). The PDF is a scanned image with no text layer: every question was typed from the page
images. All words and numbers on the scanned pages were legible.
Standard pattern, the same as the 2025 Environmental Science paper (the latest), so it is ADDED to the pattern: 30 MCQs x 1,
four short answers x 5, Case I or II x 50.
MISSING PAGE: the paper says it has eight pages, but the scan has only seven - printed page 6 (MCQs 25-30) is missing.
The six missing MCQs are replaced by six new MCQs (marked new, N4-N9) so Part I keeps its 30 marks. Ask the founder for a
complete copy if one exists; then MCQs 25-30 can be typed in and these six new ones dropped.
Repeat (already live for Environmental Science; recorded as a 2012 appearance, NOT loaded and NOT padded): MCQ 24 (why the
population of an exotic species often grows rapidly - I/II/III = live 2015 MCQ 26). So Part I has 29 MCQs here.
Kept although similar to a live item: MCQ 4 (major pollutant causing acid rain; the only similar live item is a NEW
question written by Claude in the 2024 batch - the 2012 item is the real RCSC question).
Replaced by new MCQs (marked new): 2 (COD is greater than BOD "in" - COD is greater than BOD in almost every water sample,
so several options are right), 14 (how long CO2 takes to "disperse" - unclear whether atmospheric mixing (about a year) or
lifetime (a century or more) is meant), 17 (community-based ecotourism "EXCEPT" - sources describe community ecotourism in
Jigme Dorji, Jigme Singye Wangchuck and Thrumshingla National Parks and around Royal Manas, so no option is clearly the
exception).
Re-layout: the paper printed no marks for the parts of short answer 2 or of the case questions (the instructions say they
are shown in brackets, but none are). Short answer 2 is marked a) 2, b) 1.5, c) 1.5; Case I and Case II are each marked
15 + 15 + 20 = 50. Case parts printed a.-c. are numbered 1.-3.
Correction: short answer 4 printed "World Environment Day on 5th May"; World Environment Day is 5 June, and the first
Pedestrian Day was 5 June 2012 - corrected to 5 June.
Web checks (founder rule, 1 Dec 2026):
  MCQ 9 - the Waste Prevention and Management Act 2009 lists the precautionary principle, the polluter pays principle and
  the principle of 3Rs (with the waste minimisation hierarchy) - UNEP LEAP (https://leap.unep.org/en/countries/bt/national-legislation/waste-prevention-and-management-act-bhutan-2009)
  and NEC FAQ (https://nec.gov.bt/faq/waste-management);
  MCQ 16 - Bhutan lies in seismic zones IV and V of the Indian seismic code - Tribune India report
  (https://www.tribuneindia.com/news/world/earthquake-of-magnitude-4-2-strikes-bhutan) and a paper on Bhutan's
  traditional buildings (https://www.slideshare.net/ijeraeditor/seismic-vulnerability-and-mitigation-on-nonengineered-traditional-buildings-of-bhutan);
  MCQ 22 - Water Act of Bhutan 2011, text dated 31 May 2011, in force 5 July 2011 - AMPEID
  (https://ampeid.org/documents/bhutan/water-act-of-bhutan-2011/) and UNEP LEAP
  (https://leap.unep.org/en/countries/bt/national-legislation/water-act-bhutan-2011) - FLAGGED (one database gives 30 May);
  Short answer 1 - NEPA 2007 Chapter II principles (intergenerational equity, Middle Path, precautionary principle with the
  3Rs, polluter pays, payment for environmental services, right to information/ access to justice, fundamental right and
  duty) - ADB Law and Policy Reform copy of the Act (https://lpr.adb.org/resource/national-environmental-protection-act-2007-bhutan)
  - FLAGGED: the exact list and wording of the access-to-justice clause could not be read; an expert should check;
  Short answer 4 - Pedestrian Day: every Tuesday from 5 June 2012, changed to the first Sunday of each month from
  2 December 2012, and lifted by the new Cabinet in August 2013 - Down To Earth (https://www.downtoearth.org.in/environment/tuesdays-are-pedestrians-day-out-in-bhutan-38387),
  BBS (https://www.bbs.bt/?p=19464) and The Bhutanese "No more Ped-Day" (https://thebhutanese.bt/no-more-ped-day/);
  New MCQ N3 - Nabji-Korphu community ecotourism trail in Jigme Singye Wangchuck National Park (opened 2006) - University of
  Montana thesis (https://scholarworks.umt.edu/etd/496).
No figures in this paper.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1"
GROUP_TAG = "envsci2012"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "environmental-science"
ADDS_TO_PAPER = True  # 2025 is the latest Environmental Science paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2012 Main Examination, Technical Paper III, Environmental Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Environmental Science"

MCQ = r"""[
{"n": 1, "stem": "Which of the following greenhouse gases has the greatest heat-trapping ability per molecule?", "opts": ["Carbon dioxide", "Carbon monoxide", "Chlorofluorocarbon", "Methane"]},
{"n": 2, "stem": "The Chemical Oxygen Demand is greater than Biological Oxygen Demand in", "opts": ["Clean water", "Water with microbes", "Water with industrial effluent", "Lake water"]},
{"n": 3, "stem": "The Stockholm conference on environmental protection was held in", "opts": ["1973", "1992", "1972", "1987"]},
{"n": 4, "stem": "Which of the following is a major pollutant causing acid rain?", "opts": ["Carbon dioxide", "Sulphur dioxide", "Hydrogen peroxide", "Carbon monoxide"]},
{"n": 5, "stem": "The concept that species have changed over long period of time is known as", "opts": ["Ecology", "Embryology", "Spontaneous generation", "Organic evolution"]},
{"n": 6, "stem": "What does the process of photosynthesis produce?", "opts": ["Starch, which is metabolized into less complex molecules by dehydration synthesis", "Protein, which is metabolized into less complex molecules by dehydration synthesis", "Glycerol, which is metabolized into more complex carbohydrates by dehydration synthesis", "Glucose, which is metabolized into more complex carbohydrates by dehydration synthesis"]},
{"n": 7, "stem": "Which of the following is LEAST likely to be an effect of global warming?", "opts": ["Loss of fertile delta regions for agriculture", "Change in global patterns of precipitation", "Extinction of some species that have narrow temperature requirements", "Decreased rate of photosynthesis in vegetation"]},
{"n": 8, "stem": "Before being washed and reused, all discarded (disposed), infectious and contaminated materials should be made non-infectious by soaking these contaminated items for", "opts": ["10 minutes in 0.5% chlorine solution", "5 minutes in 0.5% chlorine solution", "15 minutes in 0.5% chlorine solution", "8 minutes in 0.5% chlorine solution"]},
{"n": 9, "stem": "The 'Waste Prevention and Management Act of Bhutan 2009' is based on which of the following three guiding principles:", "opts": ["Precautionary actions, Polluters pay principle and Good Governance", "Polluters pay principle, Principles of reduce, reuse, recycle and Precautionary actions", "Precautionary actions, Intergenerational equity principle and Good Governance", "Principles of reduce, reuse, recycle, Intergenerational equity principle and Good Governance"]},
{"n": 10, "stem": "NAMA is a new mechanism under the UN Framework Convention on Climate Change. What does the acronym NAMA stand for?", "opts": ["National Action Mitigation Adaptation", "Nationally Appropriate Mitigation Actions", "Nationally Appropriate Measures Achievements", "None of the above"]},
{"n": 11, "stem": "According to the laws of thermodynamics, which of the following can be recycled?", "opts": ["Both matter and energy", "Neither matter nor energy", "Matter", "Energy"]},
{"n": 12, "stem": "Which trophic level is incorrectly defined?", "opts": ["Carnivores - secondary or tertiary consumer", "Decomposers - microbial heterotrophs", "Herbivores - primary consumer", "Omnivores - molds, yeasts and mushrooms"]},
{"n": 13, "stem": "The energy from the sun travels to the earth as", "opts": ["Visible light", "Infrared rays", "Radiation", "Ultraviolet rays"]},
{"n": 14, "stem": "How long does it take for carbon dioxide in the atmosphere to disperse?", "opts": ["1 year", "10 years", "50 years", "100 years"]},
{"n": 15, "stem": "Which of the following found in Bhutan is not a globally threatened species?", "opts": ["Golden langur", "Dhole (wild dogs)", "Asiatic water buffalo", "Blue sheep"]},
{"n": 16, "stem": "Bhutan lies in one of the most seismically active zones in the world, classified under seismic zone", "opts": ["IV and V", "II and III", "III and IV", "I and II"]},
{"n": 17, "stem": "The community based ecotourism programs have been initiated in all of the following protected areas EXCEPT", "opts": ["Jigme Singye Wangchuck National Park", "Royal Manas National Park", "Thrumshingla National Park", "Jigme Dorji National Park"]},
{"n": 18, "stem": "Which of the following rocks are susceptible to damage due to acid deposition?", "opts": ["Granite", "Limestone", "Slate", "All of the above"]},
{"n": 19, "stem": "A disadvantage in using an old landfill site for cropland or pastureland is", "opts": ["The absence of many important micronutrients needed for proper plant growth", "Low soil pH conditions that result in proper plant growth", "The development of highly porous soils that drain away water too rapidly", "The possible incorporation of toxic chemicals into plant tissues"]},
{"n": 20, "stem": "The rate at which biomass becomes available to consumers is called", "opts": ["Gross primary production", "Net density", "Net primary productivity", "Ecosystem productivity"]},
{"n": 21, "stem": "Which of the following is the most energy efficient?", "opts": ["Coal-burning power plant", "Internal combustion engine", "Passive solar heating", "Incandescent light bulbs"]},
{"n": 22, "stem": "The Water Act of Bhutan was enacted on", "opts": ["31 June 2009", "31 May 2011", "31 June 2012", "31 May 2010"]},
{"n": 23, "stem": "The Clean Development Mechanism (CDM) is a flexible mechanism under the Kyoto Protocol that allows", "opts": ["Emission reduction projects in developed countries to earn Certified Emission Reductions which can be sold and used by developing countries to meet part of their emission reduction target under the Kyoto Protocol", "Emission reduction projects in developing countries to earn Certified Emission Reductions which can be sold and used by industrialized countries to meet part of their emission reduction target under the Kyoto Protocol", "Emission reduction projects to earn Certified Emission Reductions which can be sold and used by all the countries to meet part of their emission reduction target under the Kyoto Protocol", "Emission reduction projects for the developing countries to earn Certified Emission Reductions which can be sold and used by developing countries to meet part of their emission reduction target under the Kyoto Protocol"]},
{"n": 24, "stem": "The population size of an exotic species often grows rapidly when the species is introduced in a new environment because\nI. The exotic species is resistant to pesticides\nII. There is a large, underutilized food source in the new environment\nIII. The exotic species has few natural predators in the new environment", "opts": ["I only", "II only", "I and III only", "II and III only"]}
]"""

KEY = {
    1: ("c", "CFC molecules trap thousands of times more heat than a CO2 molecule (global warming potentials of several thousand); methane is about 25-30 times CO2; carbon monoxide is not a significant direct greenhouse gas."),
    3: ("c", "The UN Conference on the Human Environment was held in Stockholm in June 1972; it led to UNEP and World Environment Day."),
    4: ("b", "Sulphur dioxide (with nitrogen oxides) forms sulphuric acid in the atmosphere, the main cause of acid rain."),
    5: ("d", "Organic evolution is the gradual change of species over long periods of time."),
    6: ("d", "Photosynthesis makes glucose, which plants join by dehydration synthesis into more complex carbohydrates such as sucrose, starch and cellulose."),
    7: ("d", "More CO2 and longer growing seasons tend to raise, not lower, photosynthesis in many plants; delta flooding, changed rainfall and extinctions are expected effects."),
    8: ("a", "Standard infection-prevention practice: decontaminate items by soaking them in 0.5% chlorine solution for 10 minutes before cleaning."),
    9: ("b", "The Act's principles chapter lists the precautionary principle, the polluter pays principle and the principle of 3Rs (reduce, reuse, recycle) with the waste minimisation hierarchy."),
    10: ("b", "NAMA stands for Nationally Appropriate Mitigation Actions - voluntary emission-reduction actions by developing countries under the UNFCCC."),
    11: ("c", "Matter is conserved and can be recycled; energy is degraded to low-quality heat at each conversion (second law), so it cannot be recycled."),
    12: ("d", "Molds, yeasts and mushrooms are fungi - decomposers; omnivores eat both plants and animals."),
    13: ("c", "Solar energy reaches the Earth as electromagnetic radiation (ultraviolet, visible and infrared together); no other way of heat transfer crosses empty space."),
    15: ("d", "Blue sheep (bharal) is Least Concern on the IUCN Red List; golden langur, dhole and wild water buffalo are Endangered."),
    16: ("a", "Bhutan lies in seismic zones IV and V (the highest-hazard zones) of the Indian seismic code IS 1893."),
    18: ("b", "Limestone (and marble) is calcium carbonate, which dissolves in acid; granite and slate are much more resistant."),
    19: ("d", "Old landfills may hold heavy metals and other toxic chemicals that crops and pasture plants can take up and pass into the food chain."),
    20: ("c", "Net primary productivity (gross production minus plant respiration) is the rate at which new biomass becomes available to consumers."),
    21: ("c", "Passive solar heating uses sunlight directly through building design with almost no conversion losses; power plants, engines and incandescent bulbs waste most of their energy as heat."),
    22: ("b", "The Water Act of Bhutan 2011 is dated 31 May 2011 (in force 5 July 2011); 31 June does not exist."),
    23: ("b", "Under the CDM, projects in developing countries earn Certified Emission Reductions (CERs) that industrialised (Annex I) countries buy to meet part of their Kyoto targets."),
}
FLAG = {22: "Answer key: the Water Act text is dated 31 May 2011 in most databases (one gives 30 May 2011) - an expert should confirm the enactment date."}
T = TOPIC
Q = mcqs(MCQ, KEY, T)
for q in Q:
    n = int(q["key"][1:])
    if n in FLAG: q["issues"] = [FLAG[n]]
Q += [
    new_mcq(1, T, "The water-quality test that uses a strong chemical oxidant such as potassium dichromate to find the oxygen needed to oxidise the organic and inorganic matter in a sample is the",
            ["Biochemical oxygen demand (BOD) test", "Chemical oxygen demand (COD) test", "Dissolved oxygen (DO) test", "Total dissolved solids (TDS) test"], "b",
            "COD uses boiling acidic dichromate to oxidise almost all oxidisable matter, including material microbes cannot break down, so COD is normally higher than BOD."),
    new_mcq(2, T, "The largest cause of the rise in atmospheric carbon dioxide since the Industrial Revolution is",
            ["Volcanic eruptions", "Burning of fossil fuels", "Respiration of animals", "Evaporation from the oceans"], "b",
            "Burning coal, oil and gas (with land-use change such as deforestation) has raised CO2 from about 280 ppm to over 420 ppm."),
    new_mcq(3, T, "Bhutan's first community-based ecotourism trail, the Nabji-Korphu trail opened in 2006, lies in which protected area?",
            ["Jigme Dorji National Park", "Jigme Singye Wangchuck National Park", "Sakteng Wildlife Sanctuary", "Royal Manas National Park"], "b",
            "The Nabji-Korphu trail in Trongsa lies in Jigme Singye Wangchuck National Park; part of the tourism income goes to community development funds."),
    new_mcq(4, T, "The first organisms to colonise bare rock during primary succession are usually",
            ["Lichens", "Shrubs", "Trees", "Grazing mammals"], "a",
            "Lichens (and mosses) are pioneer species: they grow on bare rock, weather it and start soil formation for later plants."),
    new_mcq(5, T, "The air pollutant 'PM2.5' refers to",
            ["Particles with a diameter of 2.5 micrometres or less", "Particles larger than 2.5 millimetres", "Ozone measured at 2.5 parts per million", "Smoke produced after 2.5 hours of burning"], "a",
            "PM2.5 is fine particulate matter 2.5 µm or smaller; it reaches deep into the lungs and is linked to heart and lung disease."),
    new_mcq(6, T, "Greenhouse gases warm the Earth mainly by",
            ["Absorbing outgoing infrared (long-wave) radiation from the Earth's surface", "Reflecting incoming sunlight back to space", "Producing heat by chemical reactions in the air", "Destroying the ozone layer"], "a",
            "The surface gives off infrared radiation; greenhouse gases absorb it and re-emit part back down, warming the lower atmosphere."),
    new_mcq(7, T, "Which of the following is an example of a non-point source of water pollution?",
            ["Runoff of fertilisers from farmland over a whole valley", "A factory's effluent pipe", "A sewage treatment plant outfall", "An oil spill from one damaged tank"], "a",
            "Non-point pollution comes from diffuse sources such as farm and urban runoff; pipes and single outfalls are point sources."),
    new_mcq(8, T, "Which of the following is a secondary air pollutant?",
            ["Ground-level ozone", "Sulphur dioxide from a chimney", "Carbon monoxide from vehicle exhaust", "Dust from an unpaved road"], "a",
            "Ground-level ozone is not emitted directly; it forms when nitrogen oxides and volatile organic compounds react in sunlight."),
    new_mcq(9, T, "The layer of the atmosphere in which nearly all weather (clouds, rain, storms) occurs is the",
            ["Troposphere", "Stratosphere", "Mesosphere", "Thermosphere"], "a",
            "The troposphere, the lowest layer (about 8-16 km thick), holds almost all water vapour, so weather happens there."),
    saq(1, T, "Chapter II of the National Environment Protection Act of Bhutan (NEPA) 2007 deals with the principles applicable to environmental protection. Explain at least five environmental principles of NEPA, Bhutan, 2007.",
        [("Intergenerational equity: the present generation must keep the health, diversity and productivity of the environment for future generations", 1),
         ("Middle Path: economic development and environmental conservation get equal priority", 1),
         ("Precautionary principle: where there is a threat of serious or irreversible damage, lack of full scientific certainty is no reason to delay preventive measures; forestall/ limit impacts from the start, consider reduce, reuse, recycle", 1),
         ("Polluter pays: whoever pollutes or causes ecological harm bears the costs of avoidance, containment, abatement, medical compensation, mitigation, remediation and restoration", 1),
         ("Any one more: payment for environmental services (beneficiaries of ecosystem services pay those who provide them); right to information and public participation/ access to justice; fundamental right to a safe and healthy environment with a duty to protect it", 1)],
        """Chapter II of the National Environment Protection Act 2007 sets out principles that guide all environmental decisions in Bhutan. Important ones are:
1. Intergenerational equity: the present generation must make sure that the health, diversity and productivity of the environment are kept or improved for the benefit of future generations.
2. Middle Path: in line with the government's Middle Path strategy, economic development and environmental conservation receive equal priority - development must not destroy the environment, and conservation should support people's wellbeing.
3. Precautionary principle: where there is a threat of serious or irreversible damage, lack of full scientific certainty must not be used as a reason to postpone measures to prevent environmental harm; impacts should be avoided or limited from the start, including by applying reduce, reuse and recycle.
4. Polluter pays principle: a person who pollutes the environment or causes ecological harm is responsible for the costs of avoidance, containment, abatement, medical compensation, mitigation, remediation and restoration.
5. Payment for environmental services: those who benefit from ecosystem services (such as clean water from a protected watershed) should pay or reward those who maintain them.
6. Right to information, participation and access to justice: people have a right to environmental information, to take part in decisions that affect their environment, and to seek remedies.
Behind all of these is the fundamental right of every person to a safe and healthy environment, with an equal duty to protect it."""),
    saq(2, T, "How do the following aspects of Environmental Impact Assessment (EIA) provide checks on the Environmental Impact Statement (EIS) and the EIA process? Explain and provide a relevant example for each of the following:\na) Monitoring (2 marks)\nb) Surveillance (1.5 marks)\nc) Auditing (1.5 marks)",
        [("a) Monitoring: repeated measurement of environmental parameters (baseline, during construction and operation) to check that actual impacts stay within predicted levels and mitigation works; e.g. measuring river water turbidity/ dissolved oxygen downstream of a hydropower project or dust levels near a mine", 2),
         ("b) Surveillance: oversight/ inspection by the regulator or proponent to see that the conditions of the environmental clearance and the environmental management plan are actually carried out; e.g. site inspections of a road project to check spoil disposal and slope protection", 1.5),
         ("c) Auditing: a systematic, independent check after implementation comparing predicted and actual impacts and compliance, judging the accuracy of the EIS and effectiveness of mitigation, giving lessons for future EIAs; e.g. an environmental audit of a cement plant or a completed hydropower project", 1.5)],
        """These follow-up activities make sure that what was promised in the EIS actually happens, and test whether the EIS predictions were right.
a) Monitoring is the systematic and repeated measurement of environmental parameters before, during and after a project. It checks whether actual impacts stay within the levels predicted in the EIS and permitted in the clearance, and whether mitigation measures work; it gives early warning so corrective action can be taken. Example: regular measurement of turbidity, dissolved oxygen and minimum environmental flow below a hydropower dam, or of dust and noise near a stone quarry.
b) Surveillance is the oversight of the project by the competent authority or an independent body to make sure that the terms and conditions of the environmental clearance and the environmental management plan are actually being carried out on the ground. Example: inspectors visiting a road construction site to check that spoil is dumped only at approved sites, that slopes are protected and that streams are not blocked.
c) Auditing is a systematic, documented and independent examination, usually after the project is running, comparing predicted with actual impacts and checking compliance. It judges how accurate the EIS was, how well the EIA process and mitigation performed, and gives lessons to improve future EIAs. Example: an environmental compliance audit of an industrial estate or a completed hydropower project, after which the regulator can order corrective measures or penalties."""),
    saq(3, T, "Explain why an \"ozone hole\" has appeared only over Antarctica when ozone-depleting substances are present throughout the stratosphere.",
        [("Polar vortex: in the Antarctic winter a strong, stable circulation isolates very cold air over the pole for months", 1.25),
         ("Extreme cold (below about -78 °C) forms polar stratospheric clouds (PSCs)", 1.25),
         ("On PSC surfaces, chlorine reservoirs (HCl, ClONO2) are converted to active chlorine (Cl2, HOCl); denitrification removes nitrogen that would lock chlorine away", 1.25),
         ("When sunlight returns in spring (September-October) UV releases Cl atoms that destroy ozone in catalytic cycles very quickly; the Arctic is warmer and its vortex weaker, so losses there are smaller", 1.25)],
        """Ozone-depleting chlorine and bromine compounds are spread through the whole stratosphere, but large-scale loss needs special conditions that occur mainly over Antarctica.
1. Polar vortex: during the long Antarctic winter a strong ring of westerly winds forms around the continent. It isolates the air over the pole for months, so it cannot mix with warmer, ozone-rich air from lower latitudes.
2. Extreme cold and polar stratospheric clouds: inside the vortex the stratosphere becomes extremely cold (below about -78 °C), so polar stratospheric clouds of ice and nitric acid form.
3. Chemistry on cloud surfaces: on these cloud particles, normally harmless reservoir compounds (hydrogen chloride and chlorine nitrate) react to release chlorine gas and hypochlorous acid. The clouds also remove nitrogen compounds that would otherwise lock chlorine away again.
4. Return of sunlight: when the sun returns in spring (September-October), ultraviolet light splits these molecules into chlorine atoms, which destroy ozone in fast catalytic cycles (one chlorine atom can destroy thousands of ozone molecules). The ozone hole forms and lasts until the vortex breaks up in late spring.
The Arctic is warmer and its vortex weaker and shorter-lived because of the surrounding land and mountains, so polar stratospheric clouds are fewer and ozone losses there are usually smaller."""),
    saq(4, T, "Coinciding with World Environment Day on 5 June (2012), the Royal Government of Bhutan passed an order declaring all Tuesdays as Pedestrian Day throughout the country. Discuss its long-term benefits and negative impacts on the country's environment.",
        [("Benefits: fewer vehicles - less fuel burnt, lower CO2 and air pollution (PM, NOx, CO) and noise in towns; lower fuel imports", 1.5),
         ("Benefits: healthier lifestyle (walking, cycling), awareness and change in attitudes, more use of public transport, safer streets, supports Bhutan's carbon neutral pledge and GNH", 1),
         ("Negative impacts: vehicles used more on other days or detours, so savings small; hardship for businesses, the sick, elderly and emergencies; taxis/ few buses overloaded", 1.5),
         ("Balanced view: real long-term gains need better public transport, walkable towns, electric vehicles; the measure was reduced to one Sunday a month (Dec 2012) and lifted in Aug 2013", 1)],
        """Pedestrian Day (from 5 June 2012) banned private vehicles from the core areas of towns on Tuesdays.
Long-term benefits for the environment: with fewer vehicles on the roads, less petrol and diesel is burnt, so emissions of carbon dioxide and of local pollutants (particulate matter, carbon monoxide, nitrogen oxides) and traffic noise fall in the towns, especially in Thimphu's valley where pollution collects. It saves imported fuel and foreign currency and supports Bhutan's pledge to remain carbon neutral. People walk and cycle more, which is healthy; the day raises environmental awareness and can change attitudes, encourage public transport, car-pooling and walkable town planning, and make streets safer and more pleasant.
Negative impacts: the environmental gain is small if people simply drive more on other days or make detours around the restricted areas. It caused hardship for businesses, office-goers who live far away, the sick and elderly, and in emergencies; taxis and the few buses were overcrowded, and some people bought extra vehicles or used them outside the core areas. Without good public transport it can be seen as a burden, and resentment may weaken support for other environmental measures.
Conclusion: the idea is good for the environment, but lasting benefits need reliable public transport, footpaths and cycle lanes, and cleaner (electric) vehicles. Because of public hardship, the government changed it to the first Sunday of each month from December 2012, and the new Cabinet lifted it in August 2013."""),
]
C1 = """Case I
Even though Bhutan is endowed with plenty of fresh renewable water resources, with one of the highest per capita water availabilities, localised water scarcity is seen as an emerging issue in some parts of the country due to ever increasing conflicting demands from agriculture, industry, urban water supply and energy production. Therefore, the Integrated Water Resources Management (IWRM) approach has been accepted internationally as the way forward for efficient, equitable and sustainable development and management of the world's limited water resources. Given this scenario, answer the following:"""
C2 = """Case II
The referral hospital in Thimphu produces around 20-30 kilograms (kg) of infectious medical waste and around 10 kg of other waste materials, mostly comprising broken glass, every day. Disposal of medical waste is an environmental concern, as many medical wastes are classified as infectious or biohazardous and require specific treatment and management prior to final disposal. On this note, answer the following questions:"""
Q += case(GROUP_TAG, 1, T, C1, items=[
    ("1. What do you understand by Integrated Water Resources Management? Discuss the theoretical basis for Integrated Water Resources Management.", 15,
     [("Definition (GWP): a process that promotes the coordinated development and management of water, land and related resources to maximise economic and social welfare equitably without compromising the sustainability of vital ecosystems", 4),
      ("Dublin principles (1992): fresh water is finite and vulnerable; participatory approach at all levels; central role of women; water has economic value (and is a social good)", 5),
      ("Three Es: economic efficiency, social equity, environmental sustainability; enabling environment, institutions, management instruments", 3),
      ("Integration: river basin/ watershed as the planning unit; land and water, upstream and downstream, surface and groundwater, quantity and quality, all sectors (agriculture, hydropower, drinking water, industry, environment)", 3)],
     """Integrated Water Resources Management (IWRM) is, in the definition of the Global Water Partnership, a process that promotes the coordinated development and management of water, land and related resources in order to maximise the resulting economic and social welfare in an equitable manner without compromising the sustainability of vital ecosystems. Instead of each sector (irrigation, hydropower, drinking water, industry) planning separately, all uses are planned together.
Theoretical basis: IWRM rests on the Dublin Principles (1992), endorsed at Rio: (1) fresh water is a finite and vulnerable resource, essential to sustain life, development and the environment; (2) water development and management should be participatory, involving users, planners and policy-makers at all levels, with decisions taken at the lowest appropriate level; (3) women play a central part in providing, managing and safeguarding water; (4) water has an economic value in all its competing uses and should be recognised as an economic good, while access to safe water and sanitation is also a basic human right.
It aims at the 'three Es': economic efficiency (getting the most benefit from scarce water), social equity (fair access for all, including the poor and downstream users) and environmental sustainability (keeping enough water and quality for ecosystems).
It integrates: land and water management (forests and watersheds control water yield and sediment); upstream and downstream interests; surface water and groundwater; water quantity and quality; and all sectors. The natural unit for planning is the river basin or watershed, supported by three pillars - an enabling environment (policies and laws), institutions (such as river basin committees) and management instruments (assessment, allocation, pricing, monitoring, information)."""),
    ("2. In your opinion, what are the major constraints in applying the Integrated Water Resources Management process in Bhutan?", 15,
     [("Institutional: many agencies with overlapping mandates (hydropower, irrigation, drinking water, forests, environment, local governments); weak coordination; basin bodies new", 4),
      ("Data and knowledge: limited hydro-meteorological and groundwater data, few gauging stations, little water-use and water-quality data; limited trained staff", 4),
      ("Physical/ economic: rugged terrain, water in deep valleys far below villages and fields; high cost of infrastructure; seasonal (monsoon) flows; climate change and GLOFs", 3),
      ("Policy/ social: perception of abundance, low water tariffs, sectoral priority to hydropower revenue, limited public participation/ awareness, traditional water-sharing rights and disputes, weak enforcement of laws", 4)],
     """Major constraints in applying IWRM in Bhutan include:
1. Institutional fragmentation: water is handled by many agencies - hydropower and energy, irrigation (agriculture), rural and urban drinking water, forests and watershed management, environment, disaster management and local governments (Dzongkhags, Gewogs, Thromdes). Mandates overlap and coordination is weak; river basin committees and the national water framework set up under the Water Act 2011 were new and still finding their role.
2. Lack of data and capacity: there are few hydrological and meteorological stations and little long-term data on river flows, springs, groundwater, water use and water quality, so allocation and planning are difficult. There are few trained water-resource professionals, especially at local level.
3. Physical and economic difficulties: the terrain is steep and rugged; the large rivers flow in deep valleys far below villages and farmland, so water that is plentiful nationally is hard to reach locally. Infrastructure for storage, pumping and distribution is expensive, and the population is scattered. Flows are very seasonal, with most water during the monsoon and shortages in the dry season, and climate change (glacier retreat, erratic rainfall, GLOF risk) adds uncertainty.
4. Policy and social factors: the belief that Bhutan has abundant water reduces urgency; water is cheap or free, so there is little incentive to save; priority is often given to hydropower revenue over other uses; public awareness and participation of communities and women in planning are limited; traditional water-sharing rights cause disputes between villages; and enforcement of laws and regulations is weak.
5. Funding: limited budget for integrated basin plans, watershed protection and monitoring."""),
    ("3. Is there an urgency to manage water resources in an integrated manner in Bhutan? What will be the benefits for the different sectors?", 20,
     [("Urgency (yes): local drying springs and dry-season shortages, growing urban demand (Thimphu, Phuntsholing), many hydropower projects, competing uses, watershed degradation, pollution, climate change, conflicts between users", 6),
      ("Hydropower/ energy: protected watersheds give steady flows and less sediment; longer plant life; coordinated basin planning of cascades", 3),
      ("Agriculture: fair, reliable irrigation allocation; efficient irrigation; food security", 3),
      ("Urban and rural water supply/ health: safe drinking water and sanitation priority; less pollution; fewer water-borne diseases", 3),
      ("Industry, environment, tourism and disaster management: planned allocation, effluent control; environmental flows for fish/ wetlands; flood and GLOF preparedness; less conflict, better governance", 5)],
     """Yes, there is an urgency. Although Bhutan has one of the highest per capita water availabilities in the world, many communities already face shortages: springs and streams are drying, towns such as Thimphu, Phuntsholing and others face dry-season drinking-water shortages, and villages quarrel over irrigation water. Demand is growing quickly from urbanisation, industry and the many hydropower projects, while roads, mining, overgrazing and forest fires degrade watersheds and urban waste pollutes rivers. Climate change is shrinking glaciers, making rainfall more erratic and increasing floods, landslides and GLOF risk. Because hydropower is the backbone of the economy, poor water management threatens national revenue as well as livelihoods. Managing water sector by sector cannot resolve these competing demands; an integrated, basin-wide approach is needed now, before problems become serious.
Benefits for different sectors:
- Hydropower and energy: protected forests and watersheds give steady flows and less sediment, reducing turbine wear and reservoir silting and extending plant life; basin planning allows cascades to be designed together and to share data.
- Agriculture: fair and reliable allocation of irrigation water, efficient irrigation (canal lining, drip and sprinkler), better use of rainwater, and so more food security and farm income.
- Drinking water, sanitation and health: drinking water and sanitation get first priority; source protection and pollution control give safe water and fewer water-borne diseases.
- Industry: planned allocation and clear permits, with treatment of effluents so rivers are not polluted.
- Environment and forests: environmental flows keep rivers, fish and wetlands alive; watershed conservation is linked to water benefits (and can be paid for through payment for environmental services).
- Tourism and culture: clean rivers, rafting and fishing, sacred lakes and scenic beauty are kept.
- Disaster management and climate adaptation: shared data, early warning, flood and GLOF planning and land-use zoning reduce losses.
- Governance: fewer conflicts between users and agencies, better data, participation of communities and women, and better use of scarce public money."""),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    ("1. Classify medical wastes and discuss each class briefly.", 15,
     [("General (non-hazardous) waste, about 75-90%: paper, packaging, food waste - like household waste", 3),
      ("Infectious waste (blood, body fluids, swabs, dressings, cultures, isolation wards) and pathological/ anatomical waste (tissues, organs, body parts, placenta)", 4),
      ("Sharps: needles, syringes, scalpels, blades, broken glass", 2),
      ("Chemical and pharmaceutical waste (expired drugs, disinfectants, laboratory reagents), cytotoxic/ genotoxic waste (anticancer drugs)", 3),
      ("Radioactive waste; waste with high heavy-metal content (mercury thermometers, batteries); pressurised containers (gas cylinders, aerosol cans)", 3)],
     """Following the WHO classification, health-care waste is divided into general (non-hazardous) waste and hazardous waste.
1. General (non-hazardous) waste - about 75-90% of the total: paper, cardboard, packaging, food waste from kitchens and wards, and other waste that has not touched patients' blood or body fluids. It can be handled like municipal waste (recycling, composting, landfill).
2. Infectious waste: waste suspected to contain pathogens in enough quantity to cause disease - material soiled with blood or body fluids (dressings, swabs, gloves, tubing), cultures and stocks from laboratories, waste from isolation wards and used disposable items from infected patients.
3. Pathological (anatomical) waste: human tissues, organs, body parts, placentas, blood and body fluids, and animal carcasses from laboratories.
4. Sharps: items that can cut or pierce - needles, syringes with needles, scalpels, blades, infusion sets, broken glass (such as the broken glassware in this hospital's waste). They are dangerous because they both injure and infect.
5. Pharmaceutical waste: expired, unused or contaminated medicines, vaccines and sera, and the bottles and boxes that held them.
6. Cytotoxic (genotoxic) waste: anticancer drugs and the urine, faeces and vomit of patients treated with them; they can cause mutations and cancer.
7. Chemical waste: laboratory reagents, film developer, disinfectants and solvents, some of them toxic, corrosive or flammable.
8. Waste with high heavy-metal content: broken mercury thermometers and blood-pressure gauges, batteries, cadmium-containing items.
9. Pressurised containers: gas cylinders, cartridges and aerosol cans, which may explode if burnt or punctured.
10. Radioactive waste: material contaminated with radionuclides from radiotherapy, nuclear medicine and laboratory work."""),
    ("2. What are the risks associated with hazardous medical wastes for health and the environment?", 15,
     [("Health - infections: needle-stick and sharps injuries transmit hepatitis B and C and HIV; other infections (wound, respiratory, gastro-intestinal) to health workers, cleaners, waste handlers, rag pickers and the public; spread of antibiotic-resistant organisms", 5),
      ("Health - chemical/ drug/ radiation: burns and poisoning from chemicals and disinfectants; cytotoxic drugs; mercury; radiation injury; reuse of discarded syringes and drugs", 3),
      ("Environment - water and soil: leachate from dumps carries pathogens, drugs, chemicals and heavy metals into soil, groundwater and rivers", 3),
      ("Environment - air: open burning/ poor incinerators release dioxins, furans, particulates, mercury and other heavy metals; scavenging animals and flies spread disease; aesthetic and public nuisance", 4)],
     """Health risks: the people most at risk are doctors, nurses, cleaners, waste collectors, workers at disposal sites, scavengers and patients and visitors. Sharps can cause needle-stick injuries that transmit blood-borne viruses - hepatitis B, hepatitis C and HIV. Infectious waste can spread other infections: wound, skin, respiratory, gastro-intestinal (cholera, typhoid) and others, including antibiotic-resistant bacteria. Discarded syringes and medicines can be scavenged and reused or resold, spreading infection and causing poisoning. Chemicals and disinfectants can cause burns, poisoning and fires; cytotoxic drugs can cause cancer and birth defects; mercury from broken thermometers is a nerve poison; and radioactive waste can cause radiation injury.
Environmental risks: medical waste dumped with municipal waste or in open pits produces leachate containing pathogens, pharmaceutical residues, chemicals and heavy metals, which pollute soil, groundwater, streams and rivers used downstream for drinking. Open burning or poorly run incinerators release dioxins and furans (from burning PVC plastics), particulate matter, acid gases and mercury and other heavy metals into the air, which can accumulate in food chains. Waste at dumps attracts stray dogs, rats, crows and flies that carry pathogens to people. Badly managed waste also spoils the landscape, causes bad odour and creates fear and public complaints."""),
    ("3. Discuss the methods of prevention and management of medical wastes. Which methods would you recommend for Bhutan and why?", 20,
     [("Prevention/ minimisation: purchasing policy, less packaging, avoid PVC and mercury devices (digital thermometers), good stock management, reusable items where safe, injection safety (fewer injections)", 4),
      ("Segregation at source with colour-coded bins/ bags and puncture-proof sharps containers; labelling, safe collection, storage and transport; staff training and protective equipment; hepatitis B vaccination", 5),
      ("Treatment and disposal options: autoclaving/ steam, microwave, chemical disinfection (chlorine), well-run incineration with pollution control, encapsulation and sharps pits, deep burial/ placenta pits, needle destroyers; recycling of non-infected general waste", 5),
      ("Recommendation for Bhutan with reasons: segregation plus autoclaving and shredding at hospitals (no dioxins, suits small volumes), sharps pits/ encapsulation and placenta pits for rural BHUs, return of expired drugs, avoid open burning and small poor incinerators; national guidelines, monitoring, training, funding", 6)],
     """Prevention and minimisation: the best approach is to produce less hazardous waste - buy items with less packaging, avoid PVC plastics and mercury devices (use digital thermometers and BP gauges), manage stocks so medicines do not expire, use safe reusable items where possible after sterilisation, and avoid unnecessary injections.
Segregation at source: the single most important step. Waste is separated where it is produced into colour-coded bins and bags (for example black/ green for general waste, yellow or red for infectious waste, puncture-proof containers for sharps), so only the small hazardous part (10-25%) needs special treatment and general waste can be recycled or composted.
Safe handling: labelling, closed and leak-proof containers, collection on fixed routes, secure storage for short periods, safe transport to treatment sites, protective clothing, hepatitis B vaccination and training of all staff, and a waste management committee and plan in every hospital.
Treatment and disposal methods: (1) autoclaving (steam sterilisation) and microwaving, followed by shredding, for infectious waste and sharps; (2) chemical disinfection, e.g. 0.5% chlorine solution for reusable items and liquid waste; (3) incineration at high temperature (above 850-1,100 °C) with air-pollution control, for pathological, pharmaceutical and cytotoxic waste; (4) encapsulation or inertisation of sharps and drugs in cement in drums; (5) sharps pits and placenta/ burial pits lined and fenced, for small rural facilities; (6) needle cutters/ destroyers at the point of use; (7) take-back of expired medicines to suppliers; (8) disposal of treated waste in a sanitary landfill.
Recommendations for Bhutan: (a) strict segregation at source in all hospitals and BHUs with colour-coded bins, as it reduces the volume and cost of treatment; (b) autoclaves with shredders at the national referral and regional hospitals, because they treat infectious waste and broken glass without the dioxins and heavy metals released by burning, suit the small quantities produced (about 20-30 kg a day at the referral hospital) and protect Bhutan's clean air; (c) for remote BHUs and outreach clinics, needle destroyers, sharps pits and placenta pits, since transport over long mountain roads is costly; (d) encapsulation and return to suppliers for pharmaceutical and chemical waste, and safe storage of mercury items; (e) no open burning and no small, poorly operated incinerators; (f) recycling of clean general waste such as paper and cardboard; and (g) national guidelines and rules (under the Waste Prevention and Management Act 2009 and its regulation), training, monitoring by the regulator and enough budget. These choices are affordable, simple to operate, safe for health workers and suited to Bhutan's small volumes, difficult terrain and commitment to a clean environment."""),
])
PATTERN = STANDARD
