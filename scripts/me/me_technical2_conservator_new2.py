"""ME Technical Paper II (General Subject Knowledge), CONSERVATOR group: NEW questions, batch 2.
Written by Claude (not from a real paper). 315 new Part I MCQs, 1 mark each, on conservation science and practice:
light, humidity, temperature, pests, mould, pollutants and storage materials, paper, textiles, wood, metals, stone,
ceramics and glass, thangka, wall paintings, leather/bone/ivory, photographs, cleaning, adhesives and consolidation,
reversibility and minimal intervention, treatment documentation, manuscripts and archives, digital preservation,
laboratory safety, terminology, handling and transport, analytical methods, salvage, pigments and dyes, risk and
monitoring, mounts and display. Museum studies, collections management, ethics, exhibition, education, security and
Bhutan heritage context are left to another batch.
Facts are standard conservation knowledge (textbooks could not be opened). Checked through web search summaries only
(pages could not be fetched): 50 lux limit and Blue Wool scale (Canadian Conservation Institute / CIE 157 summaries),
thangka materials and humidity behaviour (Western Association for Art Conservation and Himalayan Art Council summaries),
lemongrass oil on palm-leaf manuscripts (Oriental Research Institute Mysuru report). All items are marked new and flagged for review.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical2_common.py"))
RUBRIC = _c["RUBRIC"]

BATCH = "ME Paper II (Technical, Conservator): new questions, batch 2"
GROUP_TAG = "consnew2"
PAPER = "me-technical-2"
SUBJECT = "general-subject-knowledge"
SUBJECT_GROUP = "conservator"
MIN_WORDS = 0
ADDS_TO_PAPER = True
GROUP_TIMING = {"duration": 90, "reading": 15, "max_marks": 100}
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
PATTERN = [
    {"title": "Part I: Multiple choice questions", "type": "mcq", "count": 70, "marks_each": 1, "answer_any": None},
    {"title": "Part II: Short answer questions", "type": "short_answer", "count": 9, "marks_each": 5, "answer_any": 6},
]
TOPIC = "Conservator: general subject knowledge"

# (stem, correct option, three wrong options, explanation); the build shuffles the options.
# (stem, correct, wrong1, wrong2, wrong3, explanation)
P1 = [
("The unit used to measure the illuminance falling on an object's surface in a gallery is the", "lux", "candela", "decibel", "ohm", "One lux is one lumen per square metre; a lux meter reads it."),
("Because light damage is cumulative, exposure is best expressed as", "lux-hours (lux multiplied by hours of exposure)", "lux only", "watts per lamp", "degrees Celsius", "The same damage can come from a bright light for a short time or a dim light for a long time."),
("A textile is displayed at 50 lux for 8 hours a day for a full year of 365 days. The yearly exposure is", "146,000 lux-hours", "14,600 lux-hours", "400 lux-hours", "1,460,000 lux-hours", "50 x 8 x 365 = 146,000 lux-hours."),
("On the Blue Wool Standard scale, a sample that fades first and fastest is numbered", "1", "4", "6", "8", "Blue Wool 1 is the least lightfast and 8 the most lightfast."),
("Moving up the Blue Wool scale from 3 to 4 means the dye fades", "more slowly", "faster", "at the same speed", "to the colour red", "Higher numbers on the scale are more lightfast; 8 is the most resistant."),
("A commonly recommended upper limit of illumination for highly light-sensitive items such as watercolours, silk and manuscripts is", "50 lux", "500 lux", "5,000 lux", "50,000 lux", "Sensitive organic materials are usually shown at about 50 lux."),
("The ultraviolet content of museum light is commonly expressed in", "microwatts per lumen", "lux-hours", "degrees Celsius", "grams per cubic metre", "UV is measured relative to the visible light so that sources can be compared and filtered."),
("Which light source gives off almost no ultraviolet or infrared radiation?", "White LED lamps", "Tungsten filament lamps", "Mercury vapour lamps", "Direct sunlight", "White LEDs emit little UV and little infrared heat, though the lux limit still applies."),
("The main harm that infrared radiation does to a displayed object is", "heating and drying of the surface", "bleaching of dyes only by chemical change", "growth of mould", "formation of salts", "Infrared is felt as heat and raises surface temperature, causing drying and stress."),
("Which material is the LEAST sensitive to light damage?", "Glass", "Silk", "Newsprint", "Watercolour paint", "Inorganic materials such as glass, ceramic and stone do not fade easily."),
("Light damage to dyes and paper fibres is best described as", "irreversible and cumulative", "reversible after resting in the dark", "caused only by visible blue light", "harmless below 500 lux", "Photochemical change cannot be undone; rotation limits further exposure."),
("A UV-filtering film applied to a museum window mainly helps to", "cut the ultraviolet component of daylight", "raise the room temperature", "increase the lux level", "attract insects", "Films and glazing absorb UV; they do not remove visible light damage."),
("Which of these is a typical sign of light damage on a paper document?", "Yellowing and fading of inks", "White powdery salt on the surface", "Round exit holes", "Green copper corrosion", "Photo-oxidation yellows paper and fades colourants."),
("Relative humidity is defined as the", "water vapour present in the air compared with the most it could hold at that temperature, as a percentage", "weight of water in a kilogram of wood", "amount of rain per month", "temperature at which water boils", "RH relates the actual vapour to the saturation amount for that temperature."),
("If the temperature of a closed room rises and no moisture is added, the relative humidity will", "fall", "rise", "stay exactly the same", "reach 100%", "Warmer air can hold more water, so the same amount of vapour is a smaller percentage."),
("The dew point is the temperature at which", "air becomes saturated and water vapour begins to condense", "water freezes", "mould dies", "paper ignites", "Surfaces colder than the dew point become wet with condensation."),
("Mould growth on organic objects becomes likely when the relative humidity stays above about", "65%", "30%", "40%", "15%", "Sustained RH above 65 to 70% allows mould spores to germinate."),
("A sling psychrometer finds relative humidity by comparing", "readings of a wet-bulb and a dry-bulb thermometer", "two lux meters", "the weight of two samples", "the colour of two pigments", "The cooling of the wet bulb by evaporation depends on the humidity of the air."),
("A thermohygrograph is an instrument that", "records temperature and relative humidity over time on a chart", "measures only light level", "traps flying insects", "tests the acidity of paper", "It draws continuous traces so daily and seasonal cycles can be studied."),
("Materials such as wood, paper, leather and textiles are called hygroscopic because they", "take up and give off moisture as the air humidity changes", "repel all water", "do not change size", "burn easily", "Their moisture content follows the surrounding RH."),
("Repeated large swings in relative humidity are especially harmful to wooden panels and furniture because they cause", "repeated swelling and shrinking leading to warping and cracks", "permanent fading", "rapid insect growth only", "oxidation of gold", "Wood moves across the grain with moisture, producing stress."),
("To protect iron objects from active rusting, the relative humidity is generally best kept", "below about 40%", "around 80%", "around 95%", "between 90 and 100%", "Corrosion of iron speeds up sharply at moderate humidity, and chloride-contaminated iron needs even drier air."),
("Pre-conditioned silica gel used inside a showcase mainly acts as", "a humidity buffer that keeps RH near a set value", "a light filter", "an insecticide", "a pest trap", "It absorbs or releases moisture to hold the case at a chosen RH."),
("Soluble salts in stone and brick damage the material mainly when", "they dissolve and recrystallise as humidity rises and falls", "they stay perfectly dry", "they are cooled below zero only", "light falls on them", "Crystal growth inside pores creates pressure and flakes the surface."),
("Air at 20 degrees Celsius and 50% RH is cooled to 10 degrees Celsius with no change in the amount of moisture. The relative humidity then", "rises to about 90%", "falls to about 25%", "stays at 50%", "falls to zero", "Cold air holds less vapour, so the same moisture is a higher percentage; this is why cold walls grow mould."),
("A dehumidifier is most useful in a Bhutanese museum store during", "the humid summer monsoon", "the dry winter only", "a power cut only", "exhibition openings only", "It removes excess moisture and helps keep mould away in damp months."),
("A moisture meter is commonly used by conservators to check the", "water content of wood or a wall", "pH of paper", "pigment type", "age of a textile", "Pin or pinless meters give a quick reading of moisture content."),
("As a general rule, the speed of chemical decay of organic materials roughly doubles for each rise of about", "10 degrees Celsius", "1 degree Celsius", "40 degrees Celsius", "100 degrees Celsius", "This rule of thumb comes from reaction kinetics and explains why cool storage prolongs life."),
("Colour photographic film is best preserved for the long term by storing it in", "cold, dry conditions", "warm, humid conditions", "bright daylight", "a sealed hot room", "Cold lowers the rate of dye fading and base decay."),
("Before a cold-stored photographic album is opened in a warm room, it should be", "allowed to warm up slowly inside its sealed bag", "opened at once", "placed on a radiator", "sprayed with water", "Gradual warming stops water condensing on the cold surface."),
("An electronic data logger in a gallery is used to", "record temperature and humidity at set intervals", "clean the showcases", "light the displays", "test pigments", "The stored data show whether the environment stays within agreed limits."),
("An object left on top of a heating radiator is at risk mainly because of", "local drying and heat stress", "increased humidity", "pest attraction only", "light fading", "Heat dries the material and the large local change causes cracks."),
("Water vapour condenses on the inside of a cold window pane when the glass temperature is", "below the dew point of the room air", "above the dew point", "equal to 100 degrees Celsius", "above body temperature", "Air touching a surface colder than its dew point loses moisture as droplets."),
("High temperatures in a store can damage wax seals, natural resins and some adhesives because they", "soften and flow or become sticky", "turn to stone", "become magnetic", "dissolve in dry air", "Low-melting organic materials lose shape in heat."),
("Rapid and frequent changes of temperature harm objects because of", "repeated expansion and contraction stress", "increase of lux", "absorption of UV", "growth of lichen only", "Layered or composite objects move at different rates and crack."),
("A temperature of 20 degrees Celsius equals", "68 degrees Fahrenheit", "52 degrees Fahrenheit", "86 degrees Fahrenheit", "36 degrees Fahrenheit", "F = C x 9/5 + 32 = 36 + 32 = 68."),
("Cooler storage is generally better for collections because it", "slows chemical reactions and insect activity", "increases light levels", "dissolves salts", "dries ink", "Both decay chemistry and pest metabolism slow in the cold."),
("Silverfish damage paper mainly because they feed on", "starch, glue and paper sizing", "metal", "stone", "glass", "These insects eat starch-based pastes and surface sizing and graze the paper."),
("Fine powder pushed out of small holes under an old wooden object (frass) suggests", "active wood-boring beetle infestation", "mould only", "salt crystals", "light damage", "Fresh frass means larvae are still tunnelling."),
("Termites are a serious risk to timber buildings and collections because they", "digest cellulose in wood and paper and build mud tubes", "eat only metals", "live only in deserts", "need no moisture at all", "Subterranean termites travel in mud tubes to reach wood."),
("The larvae of clothes moths damage wool, fur and feathers because these materials contain", "keratin", "calcium carbonate", "silica", "copper", "Moth larvae digest the protein keratin."),
("In anoxic treatment for insect infestation, the object is sealed in a bag where", "oxygen is replaced by nitrogen or argon", "oxygen is doubled", "the air is heated to 100 degrees Celsius", "water is sprayed in", "Pests die from lack of oxygen without toxic chemicals."),
("A commonly used freezing treatment to kill insects in textiles or books is, after bagging, about", "-20 degrees Celsius for around two weeks", "+5 degrees Celsius for one hour", "-1 degree Celsius for one day", "+30 degrees Celsius for a week", "A slow, bagged freeze avoids condensation and kills all life stages."),
("Sticky blunt traps placed along walls in a store are used to", "monitor which insects are present and where", "kill all pests in the building", "measure humidity", "clean the floor", "Trap counts reveal activity and guide treatment."),
("New objects coming into a museum should first be", "isolated in quarantine and checked for pests", "placed straight beside the collection", "washed in water", "sprayed with perfume", "Quarantine prevents an infestation from spreading."),
("Using toxic fumigants on collections is regarded as a last resort because they", "can leave residues and endanger people and objects", "are too cheap", "increase humidity", "cannot kill insects", "Integrated pest management prefers non-toxic methods first."),
("To keep rodents out of a museum store, the best long-term measure is to", "seal gaps and remove food sources", "store food in the gallery", "leave doors open", "increase the humidity", "Exclusion and good housekeeping are the foundation of control."),
("Food and drink are kept out of galleries and stores mainly because crumbs", "attract insects and rodents", "increase UV", "reduce light", "lower humidity", "Food waste feeds pests and encourages infestation."),
("Booklice (psocids) in a store are a sign of", "damp, mould-prone conditions", "very dry air", "high light levels", "cold below freezing", "They feed on mould and thrive in humid, still air."),
]
P2 = [
("Hydrogen sulfide in polluted air is best known for causing", "black tarnish on silver", "fading of blue dyes", "swelling of wood", "growth of lichen on stone", "Silver reacts with sulfur gases to form black silver sulfide."),
("Fresh oak and some other woods release acetic acid vapour, which can damage objects made of", "lead", "glass", "gold", "ceramic", "Acetic acid attacks lead and shells, giving white corrosion crusts; such wood is avoided in showcases."),
("The Oddy test is used to", "judge whether a material is safe to place near objects by exposing metal coupons to it", "date a wooden object", "measure the lux level", "identify a pigment", "Lead, copper and silver coupons corrode if the material gives off harmful vapours."),
("Unbuffered acid-free tissue is preferred for wrapping silk, wool and albumen photographs because", "alkaline buffering can harm protein-based materials", "it is cheaper than every other tissue", "it repels all insects", "it is coloured", "Alkaline reserve may damage protein fibres and some photographic images."),
("Which plastic should be avoided for long-term storage of collections because it can release hydrochloric acid as it ages?", "Polyvinyl chloride (PVC)", "Polyethylene", "Polypropylene", "Polyester film", "PVC breaks down and gives off acidic gas; stable plastics are polyethylene, polypropylene and polyester."),
("Dust is a hazard to collections mainly because it", "is abrasive, holds moisture and carries spores", "increases lux", "keeps objects warm", "kills insects", "Settled dust scratches surfaces and encourages mould and staining."),
("Medium-density fibreboard (MDF) and chipboard are poor choices for sealed showcases because they", "emit formaldehyde and other harmful vapours", "are too heavy", "are too transparent", "cannot be painted", "Glues in these boards give off aggressive gases that attack metals and dyes."),
("Activated carbon or charcoal cloth is placed in a case to", "adsorb polluting gases", "give light", "raise the humidity", "feed pests", "The large internal surface of carbon traps acid and sulfur gases."),
("Ozone in a room with a photocopier is damaging to collections because it is", "a strong oxidising gas", "a harmless inert gas", "a source of ultraviolet", "a pest repellent", "Ozone attacks rubber, dyes and organic polymers."),
("A HEPA filter in a store ventilation system is used to", "remove fine dust particles from the air", "raise the temperature", "add moisture", "remove light", "High-efficiency particulate air filters trap very small particles."),
("Mould needs all of the following to grow EXCEPT", "strong ultraviolet light", "moisture", "an organic food source", "still air and moderate warmth", "Mould grows in damp, warm, still conditions on organic matter; it does not need light."),
("When mouldy items are cleaned, staff should wear", "a respirator mask, gloves and protective clothing", "no protection", "only a hat", "perfume", "Spores can cause allergy and respiratory illness."),
("Dry, inactive mould on paper is best removed after the item has", "dried out fully, using a soft brush or vacuum with a HEPA filter", "been soaked in water", "been rubbed with a wet cloth", "been put in a sealed plastic bag", "Wet mould smears into the fibres; dry mould lifts off."),
("Brown spots on old paper, known as foxing, can be caused by", "mould growth or iron impurities in the paper", "ultraviolet only", "excess glue", "insect eggs only", "Both biological and metal-catalysed oxidation produce rusty spots."),
("Lichens on stone monuments grow best on surfaces that are", "damp and exposed to air", "totally dry", "sealed with resin", "inside sealed cases", "Lichens are partnerships of fungus and alga that need moisture and light."),
("Fungi damage cellulose materials by", "releasing enzymes that digest the fibres", "heating them", "cooling them", "bleaching them with light", "Cellulase enzymes break paper and textile fibres down."),
("When the humidity of a mouldy store is lowered, the mould usually", "becomes dormant but can regrow if damp returns", "dies and can never return", "changes into metal", "spreads faster", "Spores survive dryness, so the cause of dampness must be removed."),
("Paper is made mainly from", "cellulose fibres", "protein fibres", "calcium carbonate", "keratin", "Plant fibres such as cotton, linen or wood pulp give paper its structure."),
("Lignin in groundwood paper such as old newsprint causes it to", "turn yellow and brittle", "stay white forever", "become waterproof", "gain strength", "Lignin oxidises in light and air and produces acids."),
("Acid hydrolysis in paper results in", "shortening of cellulose chains and loss of strength", "stronger fibres", "increase in whiteness", "waterproofing", "Acids break the long cellulose molecules, making paper brittle."),
("Compared with groundwood pulp paper, paper made from cotton rag is generally", "more durable", "less durable", "equally acidic", "more likely to yellow", "Rag fibres are almost pure cellulose with no lignin."),
("Deacidification of paper means", "neutralising its acids and leaving an alkaline reserve", "adding more acid", "bleaching to white", "laminating in plastic", "A deposit such as calcium or magnesium carbonate protects against future acidity."),
("Iron gall ink can damage paper over time because it", "contains iron and acid that corrode the fibres", "is waterproof", "is made of carbon", "reflects light", "The ink may eat through the paper, leaving brown haloes and holes."),
("A neutral pH value on the pH scale is", "7", "1", "10", "14", "Below 7 is acidic and above 7 is alkaline."),
("Paper tears are usually mended with", "thin Japanese tissue and wheat starch paste", "sticky tape", "super glue", "staples", "These are strong, reversible and chemically stable; pressure-sensitive tape stains and cannot be removed cleanly."),
("Large flat documents such as maps should preferably be stored", "flat in drawers or folders with interleaving", "folded many times", "rolled tightly with a rubber band", "pinned to a wall", "Flat storage avoids creases and fold breaks."),
("Rusting paper clips and staples should be replaced with", "stainless steel or plastic clips", "ordinary steel pins", "brass pins in damp rooms", "rubber bands", "Rust stains paper; stable clips avoid this."),
("Sizing added to paper during manufacture is used to", "reduce absorbency so that ink does not feather", "make the paper acidic on purpose", "give the colour", "kill insects", "Gelatin or rosin size makes the surface take ink cleanly."),
("A water-stained paper with a brown tide line has been", "wetted and dried unevenly, concentrating degraded material at the edge", "damaged by light only", "burnt", "attacked by termites only", "Moving water carries acids and dirt to the drying edge."),
("Which of these textile fibres is a protein fibre?", "Silk", "Cotton", "Linen", "Jute", "Silk and wool are protein fibres; cotton, linen and jute are cellulose fibres."),
("Weighted silk (treated with metal salts) is known to", "become brittle and split in long cracks", "last longer than unweighted silk", "resist light well", "repel insects", "Metal-salt weighting speeds up the breakdown of silk."),
("Large textiles are usually best stored", "rolled on a padded acid-free tube with tissue, or laid flat", "folded tightly in a drawer", "hung on a nail", "crushed into a box", "Rolling or flat storage avoids sharp folds that break fibres."),
("Surface dust is removed from a fragile textile by", "low-suction vacuuming through a fine screen", "scrubbing with a brush", "beating the textile", "washing with strong detergent", "A screen protects loose threads from being pulled up."),
("Before any wet cleaning of a coloured textile, the conservator must test", "dye fastness to water", "the lux level", "pest species", "the tag colour", "Fugitive dyes can bleed and ruin the piece."),
("A heavy textile hung for display is best supported by", "a full-length fabric backing and a Velcro or sleeve attachment", "a single row of nails", "tape along the top", "staples", "Spreading the load stops it tearing along the line of suspension."),
("Fold lines in stored textiles are risky because", "fibres weaken and break along repeated creases", "folds increase lux", "folds lower humidity", "folds repel moths", "Pads of tissue are used to soften the folds."),
("A mordant such as alum is used in natural dyeing to", "fix the dye to the fibre", "kill moth larvae", "clean the dust", "reduce the temperature", "Metal salts bind dye molecules to the fibre."),
("Metal-wrapped (gilt) threads in a textile are prone to", "tarnishing of the metal", "light-proofing", "freezing", "dissolving in air", "Silver-based threads blacken in polluted air."),
("Wood decay fungi generally need the wood moisture content to be above about", "20%", "2%", "5%", "10 percent only in winter", "Below about 20% moisture, rot fungi cannot grow."),
("Wood shrinks and swells most in which direction?", "Tangential, across the growth rings", "Along the grain", "Equally in all directions", "Only vertically", "Dimensional movement along the grain is very small compared with across it."),
("Sapwood is usually more susceptible to insect attack than heartwood because it", "contains starch and nutrients and fewer natural protective chemicals", "is always harder", "contains metals", "is darker", "Insect larvae feed on stored sugars and starches in the sapwood."),
("Waterlogged archaeological wood is commonly treated by", "impregnation with polyethylene glycol (PEG) and then controlled drying", "rapid air-drying in the sun", "heating in an oven", "coating with paint", "PEG replaces water in the cells and prevents collapse."),
("A synthetic resin often used in dilute solution to consolidate weak, decayed wood is", "an acrylic such as Paraloid B-72", "polystyrene foam", "ordinary school glue", "wax candle", "It is stable, reversible in solvent and strengthens the fibres."),
("Fine round exit holes of 1 to 2 mm in old furniture usually point to", "furniture beetle (woodworm)", "termites only", "light damage", "salt crystals", "Adult beetles bore out leaving round flight holes."),
("Painted wooden objects in a dry heated room often show", "cracking and flaking of the paint layer", "mould blooms", "tarnish", "efflorescence of copper", "As the wood dries and shrinks, the brittle paint cannot follow."),
("When rotten timber in a historic building is replaced, the new piece should", "follow the same species and details where possible and be recorded", "use any cheap wood", "be hidden with no record", "use plastic only", "Compatible materials and documentation respect the original."),
("Rust on iron is mainly made up of", "hydrated iron oxides", "copper chloride", "silver sulfide", "lead carbonate", "Iron reacts with oxygen and moisture to form hydrated oxides."),
("Chloride salts in archaeological iron are a problem because they", "keep corrosion going and cause weeping and flaking", "protect the metal", "turn it gold", "make it magnetic", "Chlorides are removed by washing so that corrosion does not restart."),
("The black tarnish on silver is", "silver sulfide", "silver oxide only", "silver chloride crystals only", "lead carbonate", "It forms when silver meets sulfur gases."),
("Gold objects rarely corrode in the ground or museum because gold is", "a noble, chemically unreactive metal", "very soft", "radioactive", "always alloyed with iron", "Pure gold resists oxidation and most chemicals."),
("The thin layer formed naturally on a metal surface by weathering and valued as part of an object's history is called", "patina", "frass", "sizing", "efflorescence", "A stable patina is often kept rather than cleaned away."),
("Benzotriazole (BTA) is used on copper alloy objects as", "a corrosion inhibitor", "an adhesive", "a pigment", "a pest killer", "It forms a protective film on copper surfaces."),
("Lead objects corrode into a white crust in the presence of", "organic acid vapours such as acetic acid", "dry nitrogen", "ultraviolet only", "cold air only", "Lead carbonate forms in acetic and formic acid vapours."),
("Brass objects can suffer dezincification, in which", "zinc is leached out leaving a weak, copper-rich layer", "copper is replaced by iron", "gold appears", "the surface becomes stronger", "Selective loss of zinc weakens the alloy."),
("Metal objects after cleaning are often protected with", "a thin coat of microcrystalline wax or acrylic lacquer", "a coat of salt water", "ordinary paint", "sticky tape", "The coating blocks air and moisture and can be removed again."),
("Gilding a copper object with gold applied as an amalgam with mercury and then heated is called", "fire gilding", "electroplating", "leaf gilding with size", "tinning", "The mercury is driven off by heat, leaving a gold layer; it is a hazard to workers."),
]
P3 = [
# stone
("Limestone and marble sculptures are damaged by acid rain because they are made of", "calcium carbonate", "silica quartz only", "iron oxide", "pure carbon", "Calcium carbonate dissolves slowly in acids."),
("White, powdery salt crystals on the surface of a stone wall are called", "efflorescence", "patina", "frass", "foxing", "Salts carried by moisture dry and crystallise on the surface."),
("Water increases in volume by about 9% when it freezes, which is why", "frozen water in pores can split stone", "stone becomes harder in cold", "stone shrinks", "mould grows in ice", "Freeze-thaw cycles cause flaking and cracking of porous stone."),
("Rising damp in a wall is caused by", "capillary action drawing groundwater up through the masonry", "rain falling on the roof", "condensation of kitchen steam only", "wind", "Water climbs through fine pores in brick, stone and mortar from the ground."),
("A poultice of absorbent paste is applied to stone to", "draw out salts or stains from the surface", "add new salts", "paint the stone", "attract insects", "Water in the poultice dissolves the contaminant and carries it into the paste as it dries."),
("For repointing an old stone building, a lime mortar is better than a hard cement mortar because lime mortar is", "softer and more permeable, so moisture and stress leave through the mortar", "waterproof and very hard", "always darker", "harder than the stone", "A hard cement mortar traps moisture and damages the softer stone around it."),
("Lichen on a monument can be treated by", "gentle cleaning and, if needed, an approved biocide", "scrubbing with strong acid", "sandblasting at once", "painting over it", "Aggressive methods damage the stone surface."),
("Stone consolidants such as ethyl silicate are used to", "strengthen decayed, powdering stone from within", "colour the stone", "stop the stone from being seen", "make the stone slippery", "They bind loose grains by forming silica-like deposits."),
# ceramics and glass
("Low-fired earthenware is more porous than porcelain because", "it is fired at a lower temperature and is not fully vitrified", "it is fired hotter", "it is made of glass", "it contains metal", "High firing fuses the body into a dense, almost non-absorbent material."),
("The glassy coating on a pot is called", "glaze", "slip only", "temper", "patina of silver", "Glaze is a thin layer of glass fused to the clay body."),
("A network of fine cracks in unstable glass, caused by repeated moisture and humidity changes, is called", "crizzling", "foxing", "rusting", "efflorescence of salts on wood", "Glass with too little stabiliser reacts with moisture and cracks."),
("Glass is made mainly by melting silica sand with", "an alkali flux (soda or potash) and lime", "iron and copper only", "paper pulp", "wax", "The flux lowers the melting point and lime makes it durable."),
("Soluble salts in unglazed pottery are commonly removed by", "soaking in changes of deionised water", "heating in an oven", "painting with oil", "sanding", "Salts dissolve and are drawn out into the water."),
("An unfired (sun-dried) clay object must not be", "washed or soaked in water", "kept in a dry store", "handled with clean gloves", "photographed", "Water dissolves the clay and the object may disintegrate."),
("A broken pottery vessel is commonly joined with", "a reversible adhesive such as Paraloid B-72 in solvent", "super glue only", "cement", "hot wax and nails", "A stable adhesive that can be softened later respects the object."),
("A ceramic cup should be lifted by", "supporting its body from beneath, not holding it by the handle", "its handle only", "its rim only", "two fingers at the lip", "Handles and rims are the weakest, most often broken parts."),
# thangka
("A thangka is typically painted on a support of", "cotton cloth sized with animal glue", "stone slab", "iron sheet", "plain glass", "The cloth is stretched and sealed with hide glue before painting."),
("The paint of a traditional thangka consists of", "mostly mineral pigments bound with an animal-glue (gelatin) medium", "oil paint only", "acrylic emulsion", "fluorescent dye", "Powdered mineral pigments are mixed with a dilute glue binder."),
("Damp air is harmful to a thangka mainly because the cotton support", "swells while the paint layer does not, causing the paint to lift", "turns to metal", "loses all colour at once", "becomes stronger", "Different movement of support and paint causes delamination."),
("Very dry air harms a thangka because the glue binder", "becomes brittle and the paint flakes", "dissolves", "becomes sticky", "multiplies", "Dried glue loses flexibility and cracks when the cloth moves."),
("A thangka should not be wrapped tightly in plastic sheeting because plastic", "traps moisture and encourages mould", "lets in all light", "repels all insects", "is too heavy", "Breathable acid-free wrappings are safer."),
("The silk brocade mount of a thangka is usually the first part to", "fade and split from light and age", "turn to metal", "gain strength", "become waterproof", "Silk is sensitive to light and becomes brittle."),
("Soot deposits from butter lamps and incense on a temple thangka are first dealt with by", "careful testing and gentle dry cleaning by a conservator", "scrubbing with soap and water", "painting over", "strong solvents", "A soft cleaning must be tested to ensure the paint is not disturbed."),
("Flaking paint on a thangka is usually re-attached with", "a dilute reversible adhesive such as gelatin, applied under controlled conditions", "epoxy resin", "ordinary glue stick", "clear nail polish", "A glue-bound paint is best consolidated with a compatible, reversible glue."),
("Some mineral pigments used in painting, such as orpiment and cinnabar, require care because they", "contain toxic arsenic or mercury compounds", "are harmless food colours", "are radioactive", "melt at room temperature", "Gloves and hygiene are essential when handling these pigments."),
# murals
("In true fresco (buon fresco) the pigment is painted onto", "wet lime plaster", "dry cloth", "bare stone only", "oiled wood", "As the plaster hardens, the pigment is locked in."),
("Lime plaster hardens by absorbing", "carbon dioxide from the air to form calcium carbonate", "oxygen to form iron", "sulfur dioxide only", "nitrogen", "Slaked lime turns slowly back to limestone."),
("A common cause of flaking and powdering of wall paintings is", "moisture carrying soluble salts through the wall", "perfectly dry air", "low lux", "moderate temperature", "Salt crystallisation pushes paint and plaster off the wall."),
("Before conserving a leaking temple's murals, the first priority should be to", "stop the source of water, such as a roof leak", "repaint the walls", "add more incense", "close the temple forever", "Treating images without curing the cause allows damage to return."),
("Fresco secco differs from true fresco because the paint is applied to", "dry plaster with a binding medium", "wet plaster without binder", "metal sheet", "paper", "A binder such as glue or egg holds pigment on a dry surface; it is less durable."),
("Loose plaster layers of a mural that have separated from the wall are re-attached by", "injecting a lime-based grout behind them", "nailing them", "tape", "silicone sealant", "Compatible grout restores contact without sealing in moisture."),
("Blisters on a wall painting are usually a sign of", "salts or moisture below the paint surface", "excess light", "insect eggs only", "too much dust", "Trapped moisture lifts the paint skin."),
("Protective facing tissue is glued on a fragile mural before treatment to", "hold flaking pieces in place during work", "change the colour", "add shine", "reduce moisture", "A removable facing supports the surface."),
# leather, parchment, bone, ivory
("Leather is made from animal skin, and the main protein it contains is", "collagen", "cellulose", "silica", "keratin only", "Tanning stabilises the collagen so the skin does not rot."),
("Red rot in old vegetable-tanned leather appears as", "a powdery, crumbling surface", "green crystals", "white salt", "shiny glaze", "Acid pollution and age break down the leather fibres."),
("Parchment is more sensitive to humidity than tanned leather because it is", "untanned skin that shrinks and cockles with moisture changes", "very hard metal", "fully waterproof", "plant fibre", "It remains strongly hygroscopic."),
("Dressing an old leather book binding with oil or grease should be", "avoided unless tested, as excess oil can darken and stain", "done every month", "done with cooking oil", "always required", "Oils may migrate, darken and attract mould."),
("Ivory objects crack and split when the air is", "too dry or changes humidity quickly", "perfectly stable", "cool and still", "dark", "Ivory is a layered natural material that moves with moisture."),
("Bone and teeth consist mostly of", "calcium phosphate (hydroxyapatite) and collagen", "cellulose", "iron oxide", "silicon carbide", "The mineral gives hardness and collagen gives toughness."),
("Shells and eggshells can be damaged by acid vapours because they are made of", "calcium carbonate", "wood", "leather", "keratin", "Acid dissolves calcium carbonate and leaves a white powder."),
("Horn, hair and feathers are mostly made of", "keratin", "cellulose", "chitin only", "glass", "Keratin is also the food of clothes moths and carpet beetles."),
("Rawhide differs from leather because it is", "untanned dried skin", "chrome-tanned", "made of plant fibre", "synthetic", "It has not been chemically stabilised by tanning."),
# photographs
("A silver gelatin print is made of", "silver image particles in a gelatin layer on a paper support", "ink only", "carved stone", "copper paint", "The gelatin binds the fine silver deposit."),
("A bluish metallic sheen at the edges of an old black-and-white print is called", "silver mirroring", "foxing", "efflorescence", "crizzling", "Silver migrates to the surface and oxidises, often because of pollutants or damp."),
("Old cellulose nitrate film is dangerous to store mainly because it", "is flammable and decomposes giving acidic gases", "is too heavy", "cannot be copied", "is edible to insects only", "Nitrate film ignites easily and deteriorates; it needs special cold storage and copying."),
("The smell of vinegar from old film indicates", "acetate film decay known as vinegar syndrome", "mould on glass", "fresh developing chemicals", "insect attack", "Cellulose acetate loses acetic acid as it breaks down."),
("Albumen prints, common in the 19th century, were coated with", "egg white", "wax", "gold leaf", "lime plaster", "The albumen layer yellows and fades with age and light."),
("Photographs should be handled with", "clean cotton or nitrile gloves, holding the edges", "bare wet hands", "tape", "pliers", "Fingerprints leave oils and acids on emulsions."),
("Glass plate negatives are best stored", "upright on edge in strong, supportive enclosures", "stacked flat in tall piles", "in a hot attic", "loose in a box", "Stacking can crush the lower plates."),
("Enclosures for photographs should pass the Photographic Activity Test, which checks that they", "will not cause fading or staining of images", "have a bright colour", "are cheap", "smell nice", "The test (ISO 18916) uses accelerated ageing with sensitive indicator strips."),
("A daguerreotype is an early photograph made on", "a polished silver-coated copper plate", "coated paper", "glass film", "cotton", "The image is extremely fragile and is protected under a sealed glass cover."),
# cleaning
("A conservator should always begin cleaning with", "the gentlest method, such as dry cleaning", "strong solvent", "abrasive tools", "a high-pressure jet", "Least aggressive first reduces risk of damage."),
("Before using any cleaning agent on an object, it is tested", "in a small inconspicuous area", "all over the surface", "on another museum's object", "never", "Spot testing shows if the agent harms the surface."),
("The saying 'like dissolves like' in solvent cleaning means that", "polar solvents dissolve polar dirt and non-polar solvents dissolve non-polar dirt", "any liquid dissolves any dirt", "water dissolves wax", "oil dissolves salt", "Choice of solvent matches the type of soil."),
("A soot or smoke sponge (vulcanised rubber) is used to", "dry clean dirt from paper or painted surfaces", "wet clean metal", "oil wood", "dissolve resin", "It lifts loose soot without water."),
("Using a swab on a painted surface, the conservator should", "roll the swab gently rather than rub back and forth", "scrub vigorously", "use the swab dripping wet", "press hard", "Rolling lifts dirt into the swab and limits abrasion."),
("Washing paper is normally done in", "deionised or distilled water of controlled pH", "salt water", "tap water with bleach", "hot soapy water", "Impurities in ordinary water can stain or deposit salts."),
("Gel cleaning is useful because the cleaning agent", "stays on the surface and acts in a controlled way", "spreads everywhere", "disappears at once", "is permanent", "Gels limit penetration into porous surfaces."),
("Laser cleaning of stone or metal is valued for", "precise removal of unwanted layers with careful control", "being cheap", "needing no training", "adding colour", "Pulses of light remove crusts without touching the surface, but it needs expert control."),
("Over-cleaning an object is a risk because it can", "remove original surface and historical evidence", "add more dirt", "make it older", "increase humidity", "Cleaning is not reversible, so it is kept to the minimum needed."),
("A chelating agent used in cleaning, such as EDTA or citrate, works by", "binding metal ions so they can be rinsed away", "adding light", "killing insects", "forming a coating of wax", "It sequesters ions such as calcium and iron."),
# consolidation and adhesives
("A consolidant is used to", "strengthen weak, friable material by filling its pores", "colour an object", "disguise damage", "add weight", "It binds loose particles together."),
("Paraloid B-72 is a popular conservation resin because it is", "an acrylic that is stable and can be dissolved again in solvents", "an epoxy that cannot be removed", "a rubber", "soluble only in blood", "Good ageing and reversibility make it widely used."),
("Epoxy resin is generally avoided on historic objects because it", "is very strong, hard to remove and yellows with age", "is weak", "is very cheap and reversible", "dissolves in water", "Poor reversibility conflicts with conservation ethics."),
("Cyanoacrylate (super glue) is not suitable for repairs on valued objects because it", "is brittle and difficult to reverse", "is too weak always", "melts at 30 degrees", "evaporates", "It forms a hard bond that stresses the object."),
("Wheat starch paste is a favoured adhesive for paper because it", "is reversible with water and chemically stable", "contains acid", "is permanent and waterproof", "is made of plastic", "It is mild, readily removed and does not discolour."),
("Hide or animal glue is reversible with", "warm water", "cold petrol", "ultraviolet light", "freezing", "Gelatin-based glues swell and dissolve when warmed with moisture."),
("Methyl cellulose and hydroxypropyl cellulose are", "cellulose ethers used as adhesives and gels in conservation", "pesticides", "pigments", "metals", "They are stable, clear and reversible."),
("A fill for a missing part of a pot or panel is generally made", "slightly distinguishable from the original and reversible", "identical so it cannot be told apart", "of lead", "of permanent cement", "Honest treatment lets viewers see what is original."),
("A thin consolidant solution penetrates deeper than a thick one because it has", "lower viscosity", "higher density", "higher colour", "higher melting point", "Thin liquids flow into small pores more easily."),
("An adhesive with a very low glass-transition temperature (Tg) remains soft at room temperature and therefore", "attracts dust and may allow joins to creep", "becomes hard as glass", "becomes brittle in the sun", "cannot be used", "It never hardens enough to hold a join securely."),
]
P4 = [
# reversibility, minimal intervention, practice principles
("In conservation, the principle of reversibility (retreatability) means that a treatment should", "be removable or not prevent later treatment without harming the object", "never be recorded", "change the object permanently", "hide original material", "Future conservators should be able to undo or redo the work as knowledge improves."),
("The conservation principle of doing no more than is needed to stabilise an object is known as", "minimum intervention", "total restoration", "complete replacement", "maximum cleaning", "Every treatment risks change, so it is kept as small as possible."),
("Materials added in a treatment should be compatible with the object, meaning they", "will not cause harm to the original over time", "are the cheapest", "are the same colour only", "are always plastic", "Compatibility includes chemical, physical and visual aspects."),
("In a repair, an added fill or retouch should be", "distinguishable on close inspection while visually blending from a distance", "completely undetectable even to the conservator", "painted over original paint", "done without records", "Honest repair respects authenticity."),
("Inpainting (retouching) in painting conservation is restricted to", "areas of loss only, without covering original paint", "the whole painting", "the frame", "the signature always", "Overpainting hides original material and is avoided."),
("The main aim of conservation as opposed to restoration is to", "stabilise and prolong the life of the object", "make it look brand new", "change its meaning", "increase its price", "Restoration aims to recover appearance; conservation aims first at stability."),
("When a treatment is beyond a conservator's skill, the correct action is to", "refer it to a suitably qualified colleague", "try anyway", "hide the problem", "ignore the object", "Professional codes demand working within one's competence."),
("Treatment of a living religious object in use should involve", "consultation with the community or custodians who use it", "no discussion", "removal of all sacred features", "public sale", "Meaning and use may be as important as physical form."),
("Curative (remedial) conservation refers to", "actions applied directly to an item to stop active deterioration", "controlling room humidity only", "training staff only", "fundraising", "Examples are consolidation, desalination or pest treatment of a specific object."),
("Preventive conservation differs from remedial conservation because it", "acts on the surroundings and risks of whole collections, not on one object", "treats only one object", "is the same thing", "restores appearance only", "Indirect measures protect many objects at once."),
("Traces of use, repairs and age on an object should generally be", "kept and recorded unless removal is justified", "removed automatically", "hidden with paint", "thrown away", "They are part of the object's history and evidence."),
("Before a treatment begins, the conservator should obtain", "a documented agreement from the owner or custodian on the proposed work", "no approval", "a lower price", "approval from a visitor", "Informed consent protects both parties."),
# documentation
("A conservation treatment report should record", "the materials used, methods, dates and the name of the conservator", "only the cost", "only the museum name", "nothing", "It allows later conservators to understand and, if needed, reverse the work."),
("Photographs used to document an object should include", "a scale bar and a colour reference card", "a vase of flowers", "a person's face", "a loud background", "These allow size and colour to be checked later."),
("Raking (low-angle) light photography is used to", "show surface texture, cracks and deformation", "measure the pH", "dissolve varnish", "kill insects", "Light from the side makes small surface irregularities visible."),
("Every treatment record must carry the object's", "unique identification number", "price", "weight of the box", "favourite colour", "It ties the record to one object without confusion."),
("A damage map (graphic documentation) is", "a diagram of the object on which condition and damage are drawn", "a map of the city", "a pest trap", "a lux table", "It shows where and what type of damage exists."),
("Documentation of earlier repairs on an object is important because", "it explains the object's history and affects later treatment choices", "repairs are always bad", "it is a legal fine", "it is never needed", "Old adhesives or fills may behave differently from the original material."),
("Ultraviolet fluorescence photography can reveal", "old varnishes and retouching that look the same in daylight", "the age of the wood by carbon dating", "radioactive material", "only dust", "Different materials glow differently under UV."),
("When marking an object with its number, the mark should be", "reversible, on a barrier coat, in an agreed location", "painted in large black letters", "carved with a knife", "stamped through the object", "A removable mark avoids damage to the original surface."),
("An examination record differs from a treatment report because it", "describes the object's condition and materials before any treatment", "lists only the costs", "is written after sale", "is kept secret", "It gives the evidence on which the treatment plan is based."),
("Treatment records should be kept", "permanently, with copies stored securely", "for one week only", "only in the conservator's head", "only on a phone", "They are part of the object's permanent history."),
# archives and manuscripts
("Palm-leaf manuscripts are best stored", "flat, wrapped in cotton or acid-free paper in a stable environment", "tightly bent", "wet", "in sunlight", "Dry leaves become brittle if flexed, and damp encourages mould."),
("Birch-bark manuscripts, which curl and crack easily, should be stored", "flat and supported between sheets of inert material", "rolled tightly", "folded in four", "under heavy weights", "Forcing flattening can break the fragile bark."),
("Archive boxes and folders for long-term storage should be", "lignin-free, acid-free and pass the Photographic Activity Test where needed", "made from newspaper", "made from cardboard of any kind", "plastic wrap only", "Poor boxes release acids that stain and weaken paper."),
("A bound volume should be supported when opened by using", "a book cradle or foam wedges so the spine is not forced flat", "a heavy weight", "pressing the spine flat", "a clamp", "Opening past 180 degrees breaks the binding."),
("Books on shelves should be", "upright, supported by neighbours of similar size, not packed tightly", "leaning in a slope", "squeezed very tightly", "stacked on spines", "A snug fit without strain protects bindings."),
("A pecha (traditional Himalayan loose-leaf book) is usually kept", "wrapped in cloth between protective boards", "bound with metal rings", "rolled tightly", "folded into four", "The loose leaves are stacked in order and protected by the covers."),
("Carbon-based inks are generally more stable than iron gall inks because", "carbon is chemically inert and does not corrode the paper", "carbon is acidic", "carbon is water soluble", "carbon contains iron", "Iron gall inks may become acidic and burn the paper."),
("Digitising manuscripts mainly helps conservation by", "reducing the need to handle fragile originals", "removing the need to keep originals", "increasing the humidity", "killing insects", "Users view images instead of handling the object."),
("An old parchment manuscript is best kept at", "a stable moderate relative humidity, avoiding extremes", "very high humidity", "freezing", "direct sunlight", "Parchment cockles and cracks if humidity swings."),
("Traditional lemongrass oil is applied to palm-leaf manuscripts in parts of South Asia to", "repel insects and keep the leaves supple", "make the leaves glow", "remove ink", "increase weight", "Essential oils have insect-repellent properties; the practice is widely documented."),
("Pressure-sensitive adhesive tapes on archival documents are harmful because", "the adhesive stains and the tape becomes hard to remove", "they are too sticky only", "they protect from light", "they are too cheap", "The tape can leave brown stains and weaken paper."),
("Microfilming a collection helps preservation mainly by", "creating a second copy on stable film for use", "making the originals last forever", "reducing room temperature", "removing acid", "Film copies protect originals from repeated use but do not replace them."),
# digital preservation
("Bit rot in digital preservation means", "gradual corruption of stored data", "damp on a hard drive only", "insects in a server room", "electrical cabling", "Data bits can change silently over time on stored media."),
("A checksum (such as SHA-256) is used to", "check that a file has not changed or become corrupted", "compress a file", "increase file size", "improve photo colour", "A stored value is recomputed later and compared."),
("The 3-2-1 backup rule advises keeping", "three copies on two kinds of media with one copy off-site", "one copy in one place", "two copies on one disk", "ten copies in one room", "Variety and distance protect against a single failure."),
("For long-term preservation of scanned images, a good master file format is", "uncompressed or lossless TIFF", "heavily compressed JPEG", "a screenshot", "a phone wallpaper", "Lossless formats keep all information."),
("PDF/A is a version of PDF designed for", "long-term archiving of documents", "video editing", "games", "wall paintings", "It forbids features that depend on external resources."),
("Moving digital content to new formats or media before the old ones become obsolete is called", "migration", "deletion", "encryption", "watermarking", "It keeps content readable as technology changes."),
("Emulation is a digital preservation strategy that", "recreates the original software environment on new hardware", "prints the file", "deletes the file", "compresses the disk", "It lets old programs run again to show the file as it was."),
("Metadata that records a file's format, size and the tools used to create it is called", "technical metadata", "descriptive metadata only", "artistic metadata", "financial metadata", "It helps future users to open and trust the file."),
("The OAIS reference model (ISO 14721) describes", "the functions of an archive for long-term preservation of digital information", "a painting technique", "a way to clean silver", "a fire standard", "It is the basic framework for digital repositories."),
("Recordable CD-R and DVD-R discs are NOT reliable for archival storage because", "their dyes degrade and lifespans are uncertain", "they are too heavy", "they contain mercury", "they melt at room temperature", "Copies need regular checking and migration."),
("Lossy compression such as JPEG at high compression is unsuitable for a preservation master because it", "permanently discards image information", "makes colours brighter", "increases lux", "adds metadata", "Only lossless or uncompressed files keep full detail."),
("A RAID disk array is not a substitute for backup because it", "does not protect against deletion, fire or corruption copied to all disks", "is too cheap", "makes data older", "is a type of tape", "RAID guards against some hardware failure only."),
("Periodic checking of stored digital collections for errors and fixity is called", "integrity (fixity) checking", "gilding", "framing", "tanning", "It finds corruption early so copies can be repaired."),
("A colour target photographed with an object during digitisation is used to", "calibrate and check colour accuracy", "increase file size", "confuse the viewer", "reduce light", "A known chart lets software correct colour."),
]
P5 = [
# laboratory safety and chemicals
("A Safety Data Sheet (SDS) for a chemical gives", "its hazards, safe handling, first aid and disposal information", "its price only", "the lux level", "the paint colour", "It must be read before a chemical is used."),
("Volatile solvents such as acetone should be used", "in a fume cupboard or well-ventilated area", "in a closed unventilated cupboard", "beside a naked flame", "while smoking", "Vapours are flammable and harmful to breathe."),
("When diluting a concentrated acid, always", "add the acid slowly to the water", "add water quickly to the acid", "mix them in a sealed bottle", "heat the acid first", "Adding water to acid can spatter violently."),
("Flammable solvents should be stored", "in a fire-resistant, ventilated cabinet away from heat and sparks", "next to the heater", "on an open shelf in the sun", "in an unlabelled bottle", "Vapours ignite easily and are heavier than air."),
("The hazard pictogram of a flame on a chemical label warns that it is", "flammable", "radioactive", "an explosive bomb", "harmless", "Flammable liquids need to be kept from ignition sources."),
("The hazard pictogram of a corroding hand and surface shows that the chemical is", "corrosive", "edible", "sterile", "magnetic", "Corrosive substances damage skin, eyes and metals."),
("Splashes of a chemical in the eye should be treated by", "flushing with clean running water for at least 15 minutes", "rubbing the eye", "adding more chemical", "waiting an hour", "Quick, prolonged rinsing limits damage."),
("The basic personal protective equipment in a conservation laboratory includes", "a lab coat, safety glasses and suitable gloves", "sandals", "a woollen scarf", "headphones", "PPE protects skin, eyes and clothing."),
("All containers of chemicals in a laboratory must be", "clearly labelled with contents and hazards", "left without labels", "labelled only in code", "stored in food jars", "Unmarked bottles can be mistaken for something harmless."),
("Waste solvents must be disposed of", "through an approved waste collection, not down the drain", "into the nearest river", "into the garden", "into a bin", "Solvents pollute water and may be hazardous."),
("Pipetting by mouth is", "never allowed because of the risk of swallowing chemicals", "recommended for acids", "allowed for water", "required", "Use a pipette filler or bulb."),
("Dust from lead, arsenic or mercury-containing pigments is hazardous because it", "is toxic if inhaled or swallowed", "is harmless", "smells nice", "improves health", "Masks and wet cleaning methods reduce exposure."),
("A fire involving a flammable solvent should NOT be put out with", "water", "a CO2 extinguisher", "a dry powder extinguisher", "a fire blanket on a small flame", "Water can spread burning solvent."),
("Oxidising agents such as hydrogen peroxide should be kept away from", "flammable or organic materials", "water", "glass", "labels", "They can start or intensify fires."),
("Latex gloves are not always used in the laboratory because", "some people are allergic and some solvents pass through them", "they are too strong", "they never tear", "they are too thick", "Nitrile gloves are a common alternative."),
("When working with solvent vapours for a long time, a respirator should use", "an organic vapour cartridge", "a paper dust mask only", "a cloth scarf", "no filter", "Only suitable filters remove solvent vapour."),
# terminology
("The fine network of cracks that appears on an old paint or varnish layer is called", "craquelure", "efflorescence", "patina", "lacuna", "Ageing and movement of the support produce the cracks."),
("A gap or area of loss in a painting, text or surface is called a", "lacuna", "craquelure", "mordant", "gloss", "Conservators decide whether and how to fill lacunae."),
("The waviness of a sheet of paper or parchment caused by moisture is known as", "cockling", "craquelure", "spalling", "pitting", "Uneven swelling of the fibres makes the sheet ripple."),
("The flaking away of surface layers from stone or brick is called", "spalling", "cockling", "foxing", "gilding", "Salt crystals and freeze-thaw cause it."),
("The separation of the layers of a laminated object such as a painting or plywood is called", "delamination", "consolidation", "accretion", "reduction", "Layers lose adhesion to each other."),
("A white, hazy film that appears on a varnished surface is called", "bloom", "patina", "craquelure", "gilding", "Moisture or migration of components causes it."),
("Reassembly of a collapsed monument using its original fallen parts is called", "anastylosis", "reburial", "veneering", "cockling", "It is an accepted method of reconstruction in archaeological conservation."),
("A fugitive colour is one that", "fades quickly on exposure to light", "never changes", "dissolves metal", "glows in the dark", "Such dyes and pigments are very sensitive."),
("Hygroscopic means", "able to absorb moisture from the air", "repelling water", "being unable to burn", "giving light", "Wood, paper and silica gel are hygroscopic."),
("Interleaving means", "placing sheets of protective paper or tissue between layers of objects", "burning a document", "cutting a page", "gluing two pages", "It prevents rubbing and offset of ink."),
("The process of strengthening a weak canvas by attaching a new support to the back is called", "lining", "facing", "cleaning", "framing", "A lining adds new material behind the original."),
("A temporary protective layer of tissue attached to a surface to hold it together during treatment is called a", "facing", "lining", "patina", "mordant", "It is removed once the work is completed."),
("In situ conservation means that the work is carried out", "where the object is, without removing it from its place", "in another country", "in a laboratory only", "after the object is destroyed", "Wall paintings and large monuments are often treated in situ."),
("Accretion on an object refers to", "foreign material that has built up on its surface", "loss of material", "an added label", "the original paint", "Soil, salts or corrosion crusts may be accretions."),
("A desiccant is a material that", "absorbs moisture to dry the surrounding air", "adds moisture", "repels dust", "gives light", "Silica gel is a common desiccant."),
("Verdigris is the name given to", "green copper corrosion products or pigment", "a type of leather", "a wood glue", "a silver tarnish", "It forms when copper reacts with acids and moisture."),
# handling, storage, packing, transport
("When lifting an object, you should", "support it from beneath with both hands and check it is sound", "hold it by its handle", "hold it by one hand", "drag it", "Handles and rims often break under the full weight."),
("Before handling objects, you should remove", "rings, watches, bracelets and anything that could snag", "your shoes", "your lab coat", "your glasses", "Jewellery can scratch or catch on the surface."),
("Only one object at a time should be carried unless", "they are safely held in a padded tray or trolley", "someone is watching", "the objects are small", "you are in a hurry", "Carrying several items risks collision and drops."),
("For slippery objects such as glazed ceramics and glass, which gloves are better?", "Close-fitting nitrile gloves", "loose cotton gloves", "no gloves for any object", "oily gloves", "Loose cotton can let the object slide."),
("Metal objects should be handled with gloves because", "skin salts and acids can etch and tarnish the surface", "gloves make metal heavier", "metal is hot", "metal is magnetic", "Fingerprints can leave permanent marks."),
("Heavy objects in a store should be placed", "on lower shelves", "on the top shelf", "on a chair", "hanging from the ceiling", "Low placement is safer for people and for the objects."),
("Objects in storage should be kept off the floor to", "protect them from floods and pests", "reduce light", "make them taller", "keep them cold", "Even a small leak can reach the floor first."),
("Padding for fragile objects in a box is best made of", "inert materials such as polyethylene foam and acid-free tissue", "newspaper", "raw cotton wool that sheds", "wood shavings", "Inert padding does not stain or corrode."),
("During transport, vibration and shock are reduced by", "cushioned crates with suitable packing and secure fastening", "loose packing in a car boot", "carrying by hand over rough ground", "stacking on top of each other", "Support and cushioning protect from jolts."),
("A crate that has travelled in cold weather should be", "opened only after it has warmed up to room temperature", "opened immediately", "placed in the sun", "sprayed with water", "Opening a cold crate in warm air may cause condensation on the objects."),
("A large painted board or panel is carried", "vertically, with two people and clean hands or gloves", "flat by the top edge only", "by a corner by one person", "dragged along the floor", "Two people give stable, safe support."),
("Costumes and heavy garments in storage are best kept", "on padded supports or flat in boxes with tissue", "hanging by thin wire hangers", "folded tightly in a bag", "squashed in a drawer", "Padding prevents stress at shoulders and folds."),
("Storage boxes should be labelled", "on the outside with number and content, so objects need not be handled to find them", "only inside", "with fine ink on the object", "with sticky tape on the object", "Less handling means less damage."),
("Objects stored on open shelves are protected from dust by", "covers or boxes made of breathable, inert material", "plastic that traps moisture", "newspaper", "cloth that is dirty", "A breathable cover keeps dust off without trapping damp."),
]
P6 = [
# analytical methods
("X-ray fluorescence (XRF) is useful in conservation because it", "identifies the chemical elements in a surface without taking a sample", "measures humidity", "cleans metals", "counts insects", "A portable XRF unit helps identify pigments and alloys non-destructively."),
("Infrared spectroscopy (FTIR) is mainly used to identify", "organic materials such as binders, resins and plastics", "only iron", "the weight of an object", "the lux level", "Each compound absorbs infrared light in a characteristic pattern."),
("Raman spectroscopy is often used to", "identify pigments and minerals on a surface", "measure temperature", "dry paper", "kill mould", "It gives a molecular fingerprint without damage when used carefully."),
("X-radiography of a wooden sculpture can reveal", "internal structure such as joints, nails and hidden repairs", "its pH", "its dye colour", "the origin of its owner", "X-rays pass through the object and record density differences."),
("Infrared reflectography is used on paintings to", "see the underdrawing beneath the paint layers", "clean the surface", "measure humidity", "date the canvas", "Many paints become transparent to infrared."),
("Radiocarbon (carbon-14) dating can be applied to", "organic materials such as wood, charcoal, bone and textile", "gold and silver", "glass", "stone only", "It measures remaining carbon-14 in once-living material."),
("Dendrochronology dates wooden objects by", "matching patterns in their tree rings", "measuring the colour", "measuring the weight", "counting insect holes", "Ring width patterns give exact calendar years in well-studied regions."),
("Thermoluminescence dating is commonly used for", "fired clay such as pottery", "wood", "paper", "leather", "It measures stored energy since the clay was last heated."),
("A paint cross-section viewed under a microscope shows", "the sequence of layers of paint, ground and varnish", "the colour of the light", "the room humidity", "the object's weight", "A tiny sample is mounted in resin and polished for study."),
("The scanning electron microscope with an energy-dispersive spectrometer (SEM-EDS) provides", "high magnification images and elemental analysis of tiny areas", "a way to cool objects", "protection from mould", "a type of adhesive", "It is often used on corrosion and pigment samples."),
("Sampling for analysis should follow the rule that", "the sample is as small as possible and taken only when really necessary", "any sample size is fine", "samples are taken from visible areas", "no records are needed", "Analysis should not damage the object more than necessary."),
("Fibre identification in textiles is normally done by", "examining fibres under a microscope", "smelling them in a drawer", "weighing them on a scale", "measuring the lux", "Cotton, linen, wool and silk have distinct microscopic shapes."),
# emergency salvage and recovery
("Mould can begin to grow on wet paper within about", "48 to 72 hours", "6 months", "2 years", "10 years", "Rapid drying or freezing is therefore urgent."),
("Wet books and papers that cannot be dried quickly can be stabilised by", "freezing them to stop mould and further damage", "leaving them in a hot room", "pressing them with weights", "spraying with perfume", "Freezing buys time for vacuum freeze-drying."),
("Wet photographs should be", "kept wet and rinsed in clean water until they can be dried properly", "left to dry stuck together in a pile", "wiped with a dry cloth", "burned", "Drying while stuck together can ruin the image."),
("Wet textiles should be dried by", "laying them flat and supported, avoiding wringing", "wringing out tightly", "ironing while wet", "hanging in the sun", "Wet fibres are weak and stretch."),
("Waterlogged wooden objects must be dried", "slowly, under controlled conditions", "very fast in the sun", "in an oven", "by a heater beside them", "Rapid drying leads to cracking and warping."),
("After a fire, soot-covered objects should not be", "wiped or wet-cleaned immediately by untrained people", "photographed", "recorded", "left for experts", "Smearing soot into the surface makes it far worse."),
("Metal objects soaked by flood water should be", "dried quickly and checked for corrosion", "left wet for a week", "wrapped in damp cloth", "buried", "Moisture starts corrosion within hours."),
("Before moving damaged objects after a disaster, the team should first", "photograph and record their condition and location", "throw away anything damaged", "move them without notes", "disperse them", "Records are needed for insurance and treatment."),
("In a salvage operation, objects are handled in order of", "the agreed priority list prepared beforehand", "random choice", "the lightest first", "the most visible", "Preplanning ensures the most important items are saved first."),
("A good emergency salvage kit includes", "plastic sheeting, gloves, torches, blotting paper and labels", "only a broom", "perfume", "newspapers", "These items allow quick protection and recording."),
# pigments, dyes, colourants
("Azurite, a mineral pigment used for blue in paintings, is a", "copper carbonate", "iron sulphide", "mercury sulphide", "carbon", "It is a copper-based blue mineral."),
("Cinnabar (vermilion) is a red pigment made of", "mercury sulphide", "iron oxide only", "lead oxide", "copper chloride", "It is toxic and is handled with care."),
("Orpiment is a yellow mineral pigment that is", "an arsenic sulphide and poisonous", "a plant dye", "made of gold", "calcium carbonate", "It was used in traditional painting but is hazardous."),
("A pigment differs from a dye because a pigment is", "insoluble particles suspended in a binder", "always dissolved in the medium", "always natural", "always colourless", "A dye dissolves and stains fibres; a pigment sits in a binder."),
("Indigo is a dye obtained from", "plants of the indigo group", "a mineral in the ground", "a mollusc only", "wool fat", "It gives blue to cotton and silk."),
("Lead white pigment may darken because", "it reacts with sulphur gases to form black lead sulphide", "it gains oxygen", "it turns to gold", "it dissolves in light", "Polluted air turns lead-containing paint grey or black."),
("Carbon black pigments (soot or lampblack) are", "very stable and lightfast", "highly fugitive", "water-soluble", "a type of salt", "Carbon does not fade or react easily."),
("Madder and cochineal give red dyes that are", "natural organic colourants that can fade with light", "very lightfast minerals", "metallic", "radioactive", "Organic dyes are among the most light-sensitive materials."),
# risk, survey, monitoring
("Which is one of the ten agents of deterioration used in risk assessment?", "Dissociation (loss of objects or information)", "Fashion", "Politics", "Advertising", "The agents include physical forces, thieves, fire, water, pests, contaminants, light, temperature, humidity and dissociation."),
("A condition survey of a collection is", "a systematic check of the state of the objects in order to set priorities", "a sale", "a ticket count", "a cleaning duty", "It identifies which objects most need attention."),
("Risk to a collection is commonly assessed as", "likelihood of a hazard multiplied by its consequence", "colour times weight", "price divided by size", "age plus value", "Risk takes into account both chance and size of loss."),
("A routine of regular housekeeping and inspection is valuable because it", "finds problems early when they are cheap to fix", "increases insurance", "prevents all disasters", "hides objects", "Early detection prevents small damage becoming big."),
("A data logger's alarm or action level is set so that staff", "are alerted when conditions go outside agreed limits", "stop recording", "are punished", "are never notified", "Alerts allow quick corrective action."),
("A sensible response to RH rising above the agreed limit in a store is to", "find the cause, increase ventilation or dehumidify and check for mould", "ignore it", "lock the door", "switch off the logger", "Address the cause as well as the symptom."),
("Reducing the number of staff and visitors who handle collections is a form of", "preventive conservation by controlling physical forces", "restoration", "tourism", "purchase", "Less handling means fewer accidental knocks and drops."),
("A clean, tidy store contributes to preservation because it", "removes food for pests and shows damage earlier", "makes it warmer", "makes it brighter", "makes objects older", "Good housekeeping is the first line of pest and dust control."),
# mounts and display
("Mounts used to hold objects on display should be made of", "inert materials such as stainless steel, polyethylene foam and acid-free board", "any wood", "PVC", "rusty iron", "Poor materials stain or corrode objects over time."),
("An object in an earthquake-prone region can be secured on a shelf using", "museum wax or barriers to resist movement", "no support", "a loose cloth", "wet paper", "Small restraints reduce toppling in shaking."),
("Lighting inside a case should be placed", "outside the case or with heat-free sources to avoid warming", "touching the object", "hot bulbs inside", "above the pigment", "Heat raises the temperature and lowers RH inside a sealed case."),
("A work on paper is hung in a frame with", "acid-free mount board and hinges of Japanese tissue and starch paste", "sticky tape", "wood pulp board", "staples", "Reversible hinges allow the paper to move without stress."),
("A frame glazing that filters UV is used to", "reduce fading of pictures", "increase light", "attract dust", "raise temperature", "It absorbs radiation that causes photochemical damage."),
("Rotating objects on display is useful because it", "limits total light exposure of sensitive objects", "increases the visitor count only", "dries the objects", "removes dust", "Rest periods in the dark reduce cumulative damage."),
("Objects displayed in a sealed case with silica gel and little air exchange are", "better protected from sudden changes of humidity", "more exposed to dust", "more likely to freeze", "more likely to be stolen", "The case forms a stable microclimate."),
]

ALL = P1 + P2 + P3 + P4 + P5 + P6
_WEB = {"50 lux": "Canadian Conservation Institute, Agent of deterioration: light, ultraviolet and infrared https://www.canada.ca/en/conservation-institute/services/agents-deterioration/light.html",
        "thangka": "Western Association for Art Conservation, The Conservation of Tibetan Thangkas https://cool.culturalheritage.org/waac/wn/wn15/wn15-2/wn15-207.html",
        "lemongrass": "Chromatographic Study on Traditional Natural Preservatives Used for Palm Leaf Manuscripts in India https://www.researchgate.net/publication/329397908"}
_STD = "Standard conservation knowledge (textbooks could not be opened); editor to confirm."


def _issues(stem):
    s = stem.lower()
    if "50 lux" in s and "limit" in s:
        return ["Source: " + _WEB["50 lux"], _STD]
    if "thangka" in s:
        return ["Source: " + _WEB["thangka"] + " (search summary only)", _STD]
    if "lemongrass" in s:
        return ["Source: " + _WEB["lemongrass"] + " (search summary only)", _STD]
    return [_STD]


Q = []
for i, (stem, ok, w1, w2, w3, exp) in enumerate(ALL, 1):
    Q.append(dict(key=f"NC{i}", new=True, type="mcq", topic=TOPIC, stem=stem, opts=[ok, w1, w2, w3], ans=0, exp=exp, issues=_issues(stem)))

# Dropped by the main session: repeats batch 1 question N63 (photograph for documenting an object).
Q = [x for x in Q if x["key"] != "NC190"]
