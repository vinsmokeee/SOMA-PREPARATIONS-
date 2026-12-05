"""ME Technical Paper III (Subject Specialisation Paper), Beautification Officer: NEW questions, batch 1.
Written by Claude (not from a real paper) to fill the bank for specialisation `beautification-officer`. 270 MCQs spread over
landscape design principles, urban streetscapes, parks and gardens, plant selection, horticulture (propagation, soil, nutrition,
irrigation, pruning, pests), nursery, lawns, hardscape, drainage and grading, estimating, urban planning, waste, public space and
accessibility, drawings and survey, EIA, urban forestry, climate-resilient landscape, tools and safety, and the Bhutan context.
Every item is marked new, flagged for editors, and records no past-paper appearance (SOURCE year is None). Numeric answers were
computed with python3. Bhutan-specific facts (NEC and the Waste Prevention and Management Act 2009, Environmental Assessment Act 2000,
National Environment Protection Act 2007, Thimphu Structure Plan 2023-2047, Thimphu green infrastructure masterplan, Memorial Chorten
stream corridor, agro-ecological zones) come from web SEARCH SUMMARIES only (full pages were not opened); sources are in ai_review.issues.
Everything is in Claude's own words. Answer keys: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, new_mcq = _c["RUBRIC"], _c["STANDARD"], _c["new_mcq"]

BATCH = "ME Paper III (Technical, Beautification Officer): new questions, batch 1"
GROUP_TAG = "beautnew1"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "beautification-officer"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Beautification Officer"
T = TOPIC

M1 = [
# --- landscape design principles and elements
("Repeating the same plant, colour or shape at regular intervals along a path mainly creates which design quality?", ["Rhythm", "Contrast", "Asymmetry", "Scale"], "Repetition at intervals produces rhythm that leads the eye along the space.", []),
("A single bright red-leaved tree standing alone in a green lawn is used as a focal point. Which principle is applied?", ["Emphasis", "Unity", "Balance by repetition", "Proportion"], "Emphasis draws attention to one feature that differs from its surroundings.", []),
("Which of these is an ELEMENT (not a principle) of landscape design?", ["Texture", "Unity", "Balance", "Harmony"], "Line, form, texture, colour and space are elements; unity, balance, proportion and rhythm are principles.", []),
("Plants of fine texture such as ornamental grasses look best when they are used:", ["Beside coarse-textured plants for contrast", "Only in the shade", "Only in containers", "Without any other plants"], "Fine texture contrasts with coarse leaves (e.g. banana, canna) and makes both stand out.", []),
("Warm colours (red, orange, yellow) in a garden bed viewed from a distance tend to make the bed appear:", ["Closer", "Further away", "Darker and smaller", "Invisible"], "Warm colours advance visually, while blues and greens recede and make a space look deeper.", []),
("A garden in which the left half mirrors the right half around a central axis shows:", ["Formal (symmetrical) balance", "Informal balance", "Random composition", "Naturalistic design"], "Mirror-image arrangement about an axis is symmetrical balance, typical of formal gardens.", []),
("In landscape drawing, 'scale' as a design principle refers to:", ["The size relationship of elements to each other and to people", "The ratio on the drawing sheet only", "The cost of materials", "The number of species used"], "Design scale is about how big things feel relative to the human body and to the site.", []),
("Which line type in a garden layout gives a calm, restful feeling?", ["Horizontal lines", "Sharp zig-zag lines", "Short broken lines", "Steeply vertical lines only"], "Horizontal lines (long lawns, low hedges) feel stable and restful; diagonals and zig-zags feel dynamic.", []),
("A planting plan uses a limited palette of three plant species repeated across a large park. This chiefly improves:", ["Unity", "Variety", "Contrast", "Enclosure"], "Repeating few elements ties a large area together, giving unity.", []),
("In landscape design, 'the vista' or 'axis' leading to a statue or building is used to:", ["Direct views to a point of interest", "Drain surface water", "Raise soil fertility", "Reduce noise"], "An axis or vista frames and directs the view towards a focal point.", []),
("Which is an example of 'enclosure' in outdoor space design?", ["A hedge or wall defining a garden room", "An open lawn without edges", "A level concrete slab", "A drainage channel"], "Walls, hedges and tree canopies form the vertical planes that enclose outdoor space.", []),
("The term 'sequence' in garden design means:", ["The planned order in which spaces and views are experienced while moving", "The order of planting dates", "The order of tenders", "The numbering of drawing sheets"], "Sequence is the controlled unfolding of spaces and views along a route.", []),
("A colour scheme built from colours next to each other on the colour wheel (e.g. yellow, yellow-orange, orange) is called:", ["Analogous", "Complementary", "Monochromatic", "Triadic"], "Analogous schemes use neighbouring hues and look harmonious.", []),
("Which pair is a complementary colour pair?", ["Blue and orange", "Red and orange", "Yellow and green", "Blue and violet"], "Complementary colours lie opposite each other on the wheel: blue-orange, red-green, yellow-violet.", []),
("The 'golden section' used in proportion is approximately the ratio:", ["1 : 1.618", "1 : 1", "1 : 3", "1 : 5"], "The golden ratio is about 1.618, often used to proportion beds and structures.", []),
# --- urban landscaping and streetscapes
("The strip of land between the footpath and the carriageway where street trees are planted is called the:", ["Verge (planting strip)", "Median", "Kerb inlet", "Setback"], "The verge or planting strip lies between footpath and road.", []),
("A raised or planted strip that separates opposing traffic lanes is called a:", ["Median", "Verge", "Swale", "Berm"], "A median (central reserve) separates opposite directions of traffic and can be planted.", []),
("Which feature of street trees most directly reduces summer heat on a footpath?", ["Dense shade from the crown", "Bright flowers", "Fast growth only", "Thorny stems"], "Shade lowers surface and air temperature and also protects the paving.", []),
("Trees planted close to a road junction should be pruned or selected so that they do NOT:", ["Block sight lines of drivers", "Give shade", "Produce leaves", "Absorb dust"], "Sight distance at junctions is a safety requirement; low, wide crowns can hide vehicles and pedestrians.", []),
("A tree pit on a paved footpath should ideally have a tree grate or open soil surface large enough mainly to:", ["Allow water and air to reach the roots", "Show the tree species", "Provide parking", "Store tools"], "Roots need water and gas exchange; a tiny pit leads to stress and heaved paving.", []),
("Which is the best choice of street tree where overhead power lines run above the verge?", ["A small-crowned tree that stays below the wires", "A tall spreading forest tree", "A climbing creeper on the pole", "Bamboo clumps"], "Select trees whose mature height is below the lines to avoid heavy lopping and outages.", []),
("Street furniture includes all EXCEPT:", ["Soil mixtures", "Benches", "Bins", "Bollards"], "Furniture is the fixed items like benches, bins, bollards and lights; soil is not furniture.", []),
("Bollards at the edge of a pedestrian plaza are mainly used to:", ["Keep vehicles out while allowing people through", "Hold water", "Support climbers", "Mark property taxes"], "Bollards are short posts that restrict vehicle entry.", []),
("A 'pocket park' is best described as:", ["A very small public green space on a small urban plot", "A park in a pocket-sized model", "A large regional forest reserve", "A roadside drain"], "Pocket parks are tiny, often under 0.1 ha, giving rest space in dense areas.", []),
("Roundabout (traffic island) planting should generally be kept:", ["Low and open at the approaches", "As a thick tall hedge", "With tall palms at the entry", "Completely covered with bitumen"], "Low planting keeps drivers' sight lines clear when entering.", []),
("The main purpose of lighting in a pedestrian streetscape is to:", ["Improve safety and use after dark", "Encourage weed growth", "Stop rain", "Increase soil temperature"], "Good lighting adds safety and allows evening use; it should avoid glare and light pollution.", []),
("Tactile paving (textured tiles) at crossings helps mainly:", ["Visually impaired pedestrians", "Cyclists", "Drivers of heavy trucks", "Water flow only"], "Tactile surfaces warn and guide blind and low-vision people.", []),
("A green wall (living wall) on a building facade chiefly contributes to:", ["Reducing heat gain and adding greenery in small space", "Raising the building height", "Replacing the foundation", "Increasing noise"], "It insulates, cools and adds green area where ground space is short.", []),
("In urban landscaping, 'urban heat island' effect means:", ["Cities are warmer than surrounding rural land", "Islands of trees in water", "Heat produced by trees", "Warm air on hill tops"], "Dark surfaces and few plants make built-up areas hotter than rural surroundings.", []),
("Which surface material is MOST effective in lowering temperature in a plaza?", ["Planted lawn or shaded permeable paving", "Black asphalt", "Dark metal sheet", "Plain dark concrete"], "Vegetation and light, permeable, shaded surfaces absorb less heat and cool by evapotranspiration.", []),
("Hanging flower baskets on street lamp posts need regular:", ["Watering and feeding", "Welding", "Surveying", "Levelling"], "Small containers dry out quickly and exhaust nutrients, so frequent watering and feeding are needed.", []),
("Which is a good practice when planting avenue trees?", ["Use uniform spacing and species for a continuous canopy", "Plant at random distances", "Plant right against the kerb", "Use a different species for every tree"], "Uniform spacing and species make a coherent avenue with an even canopy.", []),
("Typical spacing for large avenue trees such as those with wide crowns is about:", ["8-12 m", "0.5 m", "1 m", "25 m"], "Large-crowned trees need 8-12 m so that crowns touch without crowding.", []),
("A traffic-calmed 'shared street' (woonerf) is designed so that:", ["Pedestrians and vehicles share one level space at low speed", "Only trucks may enter", "Pedestrians are banned", "Vehicles run at high speed"], "Woonerf-type streets slow vehicles using planting, furniture and a single surface.", []),
("Signage in public landscapes should preferably be:", ["Clear, uncluttered and placed where decisions are made", "As large as possible everywhere", "Hidden behind shrubs", "Limited to one language always"], "Legibility and placement at decision points matter more than quantity.", []),
("The term 'streetscape' means:", ["All visual and physical elements along a street", "Only the paving", "Only trees", "A drawing scale"], "It covers buildings, paving, trees, lights, furniture and the way they look together.", []),
("Planting climbers on a boundary wall that faces the afternoon sun mainly:", ["Cools the wall and gives privacy", "Weakens the wall as a rule in all cases", "Stops all rain", "Raises noise"], "Foliage shades the wall and reduces heat gain; suitable climbers should be selected to avoid damage.", []),
("In a city centre, the preferred way to add green space where land is unavailable is:", ["Roof gardens and vertical greening", "Cutting trees", "Paving all open land", "Raising building height only"], "Roofs and walls give new green surface without extra land.", []),
# --- parks, gardens and open spaces
("A 'neighbourhood park' typically serves:", ["Residents within a short walking distance", "A whole country", "Only tourists", "Only schools"], "Neighbourhood parks serve a local catchment, usually within 5-10 minutes' walk.", []),
("Which function is NOT normally a primary function of a public park?", ["Industrial production", "Recreation", "Rest and relaxation", "Social gathering"], "Parks are for recreation, social use and ecology, not industry.", []),
("The 'children's play area' in a park should be:", ["Visible from surrounding paths with safe surfacing", "Hidden at the far edge", "Surfaced with broken stone", "Next to a busy road without fencing"], "Visibility supervises children and soft surfacing reduces injury from falls.", []),
("Which surface is most suitable under play equipment?", ["Rubber matting or wood-chip mulch", "Plain concrete", "Broken bricks", "Rough stone"], "Impact-absorbing surfaces cut injury from falls.", []),
("A 'botanical garden' is mainly meant for:", ["Collection, display, conservation and study of plants", "Selling only vegetables", "Parking vehicles", "Playing sport"], "Botanical gardens hold labelled collections for education, research and conservation.", []),
("A 'rock garden' (rockery) is best suited to:", ["Alpine and drought-tolerant plants on a sunny, well-drained slope", "Aquatic plants only", "Heavy clay waterlogged soil", "Dense shade with no drainage"], "Rockeries give sharp drainage that alpine plants prefer.", []),
("A 'sunken garden' is one that:", ["Lies below the general ground level", "Is built on a roof", "Is full of water always", "Is surrounded by tall trees only"], "A sunken garden is set in a depression, bounded by steps or slopes, for shelter and a view from above.", []),
("A 'water garden' is generally planned so that the pond receives:", ["At least 4-6 hours of sun and is away from heavy leaf fall", "No light", "Deep shade only", "Rain from a roof gutter with chemicals"], "Aquatic plants need sun and the pond should avoid excessive litter.", []),
("A Mughal garden is characteristic for its:", ["Charbagh layout with water channels and axial symmetry", "Random wild planting", "Absence of water", "Only vegetable beds"], "The charbagh divides the garden into four parts with water channels along the axes.", []),
("Open space standards in town planning are often stated as:", ["Hectares or square metres of open space per 1000 population", "Trees per car", "Kilograms of waste per hectare", "Litres of paint per park"], "Per-capita standards (e.g. m2 per person) are used to plan open space.", []),
("A greenway is a:", ["Linear green corridor for walking, cycling and wildlife", "Highway for trucks", "Type of lawn mower", "Fertiliser grade"], "Greenways link parks and neighbourhoods along rivers, rail lines or streets.", []),
("A community garden differs from a public park mainly because it is:", ["Managed and cultivated by local people", "Closed to all", "Unplanted", "Only for tourists"], "Community gardens give residents plots to grow food and flowers collectively.", []),
("Which feature best encourages elderly people to use a park?", ["Seating with shade at regular intervals and easy gradients", "Steep steps only", "No lighting", "Only high-speed cycle paths"], "Frequent rest points, shade and gentle slopes make parks usable for older people.", []),
("The ecological value of a park increases most when it contains:", ["A variety of native layers: canopy, shrubs, ground cover", "Only closely mown turf", "Only paving", "Only one species"], "Layered native vegetation supports insects, birds and soil life.", []),
("A 'riverfront promenade' should keep a buffer of vegetation chiefly to:", ["Reduce bank erosion and filter runoff", "Increase flood damage", "Prevent any access", "Raise water temperature"], "Riparian vegetation stabilises banks and traps sediment.", []),
]

S_AEZ = "Source: Bhutan agro-ecological zones as summarised in World Bank Climate Knowledge Portal, CSA in Bhutan https://climateknowledgeportal.worldbank.org/sites/default/files/2019-06/CSA-in-Bhutan.pdf (zone limits differ between sources, so only the broad order is used)"
M2 = [
# --- plant selection
("Which group of plants sheds all its leaves in the cold season and is used for autumn colour?", ["Deciduous trees", "Evergreen conifers", "Palms", "Aquatic plants"], "Deciduous species such as maple and ginkgo drop leaves in winter and often colour in autumn.", []),
("Which of the following is a conifer commonly planted as an ornamental in cool temperate areas?", ["Cupressus (cypress)", "Bougainvillea", "Hibiscus", "Canna"], "Cupressus is a conifer; the others are flowering shrubs or herbs.", []),
("Bougainvillea is best described as a:", ["Woody climbing shrub with colourful bracts", "Aquatic herb", "Tall evergreen conifer", "Bulb"], "The showy colour of bougainvillea is from bracts, not petals; it is a thorny scrambling shrub.", []),
("Which plant is a bulb?", ["Daffodil", "Rose", "Hibiscus", "Chrysanthemum"], "Daffodil (Narcissus) grows from a true bulb.", []),
("Which is a rhizomatous ornamental commonly used for bold tropical foliage and flowers?", ["Canna", "Pine", "Maple", "Juniper"], "Canna spreads by rhizomes.", []),
("Which plant would be BEST for a shady, moist corner of a garden?", ["Fern", "Cactus", "Bougainvillea", "Portulaca"], "Ferns prefer shade and humidity; the others like full sun and dry conditions.", []),
("Succulents such as aloe and agave are chosen for:", ["Dry sunny areas with low water", "Waterlogged soils", "Deep shade", "Cold wet bogs"], "They store water in fleshy leaves.", []),
("A plant is called a 'groundcover' when it:", ["Spreads low to cover soil and suppress weeds", "Grows over 10 m tall", "Lives only in water", "Is always an annual"], "Groundcovers form a dense low mat, reduce erosion and weeds.", []),
("Which of these is a hedge plant that tolerates repeated clipping?", ["Duranta / privet", "Banana", "Papaya", "Cosmos"], "Duranta and privet make dense hedges that take regular shearing.", []),
("Which tree is normally planted for roadside shade in the warm southern foothills but NOT in cool alpine areas?", ["Tropical species such as Ficus", "Birch", "Rhododendron", "Spruce"], "Tropical species suit warm climates; the others are typically cool-climate plants.", []),
("Rhododendron species are naturally found in Bhutan mainly in:", ["Cool and high-altitude forests", "Hot dry plains", "Salt marshes", "Desert"], "Bhutan has many rhododendron species, most at higher cool, moist elevations.", ["Source: Royal Botanic Garden Edinburgh / Bhutan rhododendron diversity (general; check) https://www.rbge.org.uk"]),
("A good rule when choosing plants for a new public garden is to prefer:", ["Species adapted to the local climate and soil", "Plants from any country regardless of climate", "Only plants with large flowers", "Only expensive plants"], "Adapted plants establish with less water, fertiliser and loss.", []),
("An invasive alien plant is one that:", ["Spreads aggressively and displaces native species", "Is only found in pots", "Produces no seed", "Is always poisonous"], "Invasives outcompete native vegetation and should not be planted.", []),
("For a roadside in a polluted urban area, trees should be tolerant of:", ["Dust and exhaust fumes", "Moist deep shade", "Salt spray from sea", "Very acidic bog soil"], "Choose species tolerant of air pollution and compacted soil.", []),
("Which description fits an 'annual' flowering plant?", ["Completes its life cycle in one season", "Lives for many years", "Flowers only after ten years", "Is a tree"], "Annuals such as marigold and petunia germinate, flower and die within a year.", []),
("A 'biennial' plant typically:", ["Grows leaves in the first year and flowers in the second", "Lives 20 years", "Flowers three times a year", "Never flowers"], "Examples include foxglove and sweet william.", []),
("Perennial flowers are valued in public gardens because they:", ["Return each year without replanting", "Die every year", "Cannot be propagated", "Need no soil"], "Perennials reduce replanting cost though they need division or renewal now and then.", []),
("Which of these is a climbing plant used on pergolas?", ["Wisteria", "Marigold", "Juniper", "Lantana as a lawn"], "Wisteria is a vigorous woody climber used on pergolas.", []),
("In the cool temperate zone of Bhutan (roughly above 2000 m), which crop-and-ornamental choice is more suitable than in the subtropical foothills?", ["Primula, blue poppy and temperate flowering trees", "Coconut and mango", "Bamboo palm only", "Orchids needing 30 C nights"], "Higher altitudes are cool; temperate species do better. Exact zone limits vary between sources.", [S_AEZ]),
("Which factor is MOST important in decisions of plant placement in a garden?", ["Light, water and soil needs of the plant", "Colour of the pot", "Name of the species", "Age of the gardener"], "Matching site conditions to plant needs controls survival.", []),
# --- horticulture practices: propagation
("Propagation by seed is called:", ["Sexual propagation", "Vegetative propagation", "Grafting", "Layering"], "Seeds result from sexual reproduction.", []),
("Which is an example of vegetative propagation?", ["Cuttings", "Seed sowing", "Pollination", "Fertilisation"], "Cuttings use plant parts to produce clones.", []),
("The main advantage of vegetative propagation over seed is that it:", ["Keeps the exact characters of the parent plant", "Always yields more genetic variety", "Needs no plant material", "Is always cheaper"], "Clones are true-to-type, unlike seedlings which may vary.", []),
("Rooting hormone (e.g. IBA) is used to:", ["Stimulate root formation on cuttings", "Kill fungus", "Raise soil pH", "Stop flowering"], "Auxins such as IBA promote adventitious roots.", []),
("In 'budding', a single bud from the desired variety is joined to:", ["A rootstock", "A leaf", "A seed", "A flower"], "Budding places one bud on a rootstock; rose budding is a common example.", []),
("Roses are most commonly propagated commercially by:", ["Budding (T-budding) on rootstock", "Tissue of coconut", "Spores", "Division of bulbs"], "T-budding on rootstock is standard practice.", []),
("Air layering is mainly used for plants that:", ["Are hard to root by cuttings", "Grow only from spores", "Are annuals", "Are aquatic"], "A ring of bark is removed and wrapped in moist medium to root on the branch.", []),
("Dividing a clump of perennials into smaller parts is called:", ["Division", "Grafting", "Budding", "Pollination"], "Division separates clumps with roots and shoots.", []),
("A 'stratification' treatment of seed means:", ["Chilling moist seeds to break dormancy", "Boiling seeds for hours", "Drying seeds in the sun", "Freezing seeds for years"], "Cold, moist storage meets the chilling need of many temperate seeds.", []),
("Scarification of hard-coated seeds is done to:", ["Allow water to enter the seed", "Add fertiliser", "Kill the embryo", "Colour the seed"], "Nicking or abrading the seed coat speeds germination.", []),
("Cuttings taken from the current season's soft green growth are called:", ["Softwood cuttings", "Hardwood cuttings", "Root cuttings", "Leaf-bud cuttings only"], "Softwood cuttings are taken in spring or early summer from new growth.", []),
("Tissue culture is used mainly to:", ["Produce large numbers of disease-free plants quickly", "Harvest timber", "Prune hedges", "Cut turf"], "Micropropagation multiplies plants from small tissue pieces under sterile conditions.", []),
("A 'scion' in grafting is:", ["The upper part joined to the rootstock", "The root part", "The soil", "The pot"], "The scion is the piece that gives the top growth.", []),
# --- soil, nutrition
("Soil texture refers to the proportion of:", ["Sand, silt and clay", "Nitrogen, phosphorus and potassium", "Water and air", "Organic and inorganic carbon"], "Texture classes depend on percentages of the mineral particle sizes.", []),
("A loam soil is generally considered ideal for gardens because it is:", ["A balanced mix of sand, silt and clay", "Pure sand", "Pure clay", "Pure peat"], "Loam holds water and nutrients but still drains.", []),
("Clay soils are best improved for planting by adding:", ["Organic matter and coarse sand/gypsum as needed", "More clay", "Only water", "Salt"], "Organic matter improves structure and drainage in heavy soil.", []),
("A soil with pH 5.0 is:", ["Acidic", "Neutral", "Alkaline", "Saline always"], "Below 7 is acidic.", []),
("Lime is added to a garden soil mainly to:", ["Raise soil pH of acidic soil", "Lower soil pH", "Kill earthworms", "Add nitrogen"], "Liming neutralises acidity and supplies calcium.", []),
("Which nutrient is mainly responsible for leafy green growth?", ["Nitrogen", "Potassium", "Calcium", "Iron"], "Nitrogen promotes vegetative growth.", []),
("Phosphorus is especially important for:", ["Root development and flowering", "Leaf colour only", "Wilting", "Water absorption through leaves"], "P supports roots, flowers and seed set.", []),
("A fertiliser labelled 20:10:10 contains N : P2O5 : K2O in the proportion of:", ["20% : 10% : 10%", "10% : 20% : 10%", "10% : 10% : 20%", "20 kg per bag"], "The NPK numbers are percentages by weight of N, P2O5 and K2O.", []),
("How many kilograms of nitrogen are in a 50 kg bag of fertiliser grade 20:10:10?", ["10 kg", "5 kg", "20 kg", "2 kg"], "50 x 20/100 = 10 kg N.", []),
("Yellowing of the young leaves with green veins is typically a sign of deficiency of:", ["Iron", "Nitrogen only", "Water", "Light"], "Iron deficiency causes interveinal chlorosis in young leaves.", []),
("Compost is made mainly by:", ["Aerobic decay of organic waste", "Burning plant waste", "Mixing sand and clay", "Freezing leaves"], "Microbes decompose organic matter into humus-like compost.", []),
("A good carbon : nitrogen ratio for starting a compost heap is around:", ["25-30 : 1", "1 : 1", "100 : 1", "1 : 25"], "A C:N near 25-30:1 feeds microbes well; this is the widely quoted range.", []),
("Mulching around plants helps by:", ["Conserving soil moisture and suppressing weeds", "Stopping all growth", "Raising the pH sharply", "Killing roots"], "Mulch cuts evaporation and weed growth.", []),
("Vermicompost is produced with the help of:", ["Earthworms", "Termites", "Bees", "Birds"], "Worms such as Eisenia fetida convert organic waste to castings.", []),
("Soil sampling for testing should be taken from:", ["Several spots at planting depth, mixed together", "One spot only at the surface", "Under a compost heap", "Only near the road"], "A composite sample represents the area.", []),
# --- irrigation
("Drip irrigation is most efficient mainly because it:", ["Delivers water slowly to the root zone with little loss", "Sprays water high in the air", "Floods the area", "Wets the leaves entirely"], "Drip systems reduce evaporation and runoff.", []),
("Which system is best for irrigating a large lawn?", ["Pop-up sprinklers", "Drip lines", "Bubblers only", "Hand-pouring"], "Sprinklers cover turf areas evenly.", []),
("Watering in the early morning is preferred because:", ["Evaporation is low and leaves dry quickly", "Water is hotter", "Plants are asleep", "Wind is highest"], "Cool, calm conditions reduce loss and disease.", []),
("Over-watering most commonly causes:", ["Root rot from lack of oxygen", "Greater drought resistance", "Salt crust only", "Better flowering always"], "Waterlogged soil starves roots of oxygen.", []),
("Evapotranspiration (ET) is the:", ["Combined loss of water by evaporation and plant transpiration", "Water stored in tanks", "Rainfall on slopes", "Water in the roots only"], "ET sets the water that irrigation must replace.", []),
("A tensiometer is used to measure:", ["Soil moisture tension", "Wind speed", "Soil pH", "Air pressure"], "It shows how strongly soil holds water.", []),
("Rainwater harvesting for a garden is best stored in:", ["A covered tank or cistern", "An open uncovered pit", "A drain", "A sealed lawn"], "Covered storage prevents mosquito breeding and contamination.", []),
("A pressure-compensating dripper is used to:", ["Give the same flow along a long or sloping line", "Raise water pressure", "Filter sand", "Add fertiliser"], "It keeps flow uniform despite pressure changes.", []),
("A screen or disc filter is needed in a drip system to:", ["Prevent emitters from clogging", "Increase pressure", "Add salts", "Cool the water"], "Small emitter holes block easily with debris.", []),
# --- pruning
("The best general time to prune most spring-flowering shrubs is:", ["Immediately after flowering", "Before flowering in winter", "During flowering", "Never"], "They flower on last year's wood; pruning earlier removes the buds.", []),
("Cutting back the top of a shoot to encourage branching is called:", ["Pinching / heading back", "Grafting", "Layering", "Weeding"], "Removing the growing tip releases side buds.", []),
("A pruning cut should be made:", ["Just above a bud, sloping away from it", "Far above a bud leaving a long stub", "Exactly through the bud", "Tearing the branch by hand"], "A clean angled cut just above a bud heals quickly and avoids dieback.", []),
("Removal of dead, diseased and damaged wood is known as the:", ["Three D's of pruning", "Heading only", "Topping", "Pollarding"], "Dead, diseased, damaged wood should be removed first.", []),
("'Topping' of trees (cutting main stems to stubs) is discouraged because it:", ["Causes weak regrowth and decay", "Makes trees stronger", "Saves all cost over time", "Is the only correct method"], "Topping produces weakly attached shoots and decay.", []),
("Deadheading flowers means:", ["Removing spent flowers", "Pruning the roots", "Killing the plant", "Removing leaves"], "Deadheading prevents seed set and prolongs flowering.", []),
("Pruning tools should be sterilised between plants to:", ["Avoid spreading disease", "Make them sharper", "Add rust", "Colour the cuts"], "Cutters can carry pathogens from plant to plant.", []),
("Pollarding is:", ["Regular cutting back of a tree's main branches to a framework", "Planting trees in a row", "A type of weeding", "Cutting roots only"], "Pollards are pruned heavily at intervals to keep size small.", []),
("A pruning saw is used for branches thicker than about:", ["2.5-3 cm", "2 mm", "0.5 cm", "Never"], "Secateurs cut to ~2 cm; thicker branches need loppers or saws.", []),
# --- pests and diseases
("Integrated pest management (IPM) aims to:", ["Combine cultural, biological and chemical control only when needed", "Use pesticide weekly", "Ignore pests", "Burn all plants"], "IPM uses monitoring and thresholds and chooses the least harmful control.", []),
("Aphids damage plants by:", ["Sucking sap", "Boring into the trunk", "Eating roots only", "Rotting the soil"], "Aphids are sap-sucking insects that also spread viruses.", []),
("Powdery mildew appears as:", ["A white powder-like coating on leaves", "Large holes in leaves", "Red stems", "Rotting roots"], "It is a fungal disease covering leaf surfaces with white growth.", []),
("Damping-off disease of seedlings is caused by:", ["Soil-borne fungi in wet conditions", "Frost only", "Birds", "Too little water"], "Pythium and Rhizoctonia rot stems at soil level in wet, crowded seedbeds.", []),
("Biological control of aphids can use:", ["Ladybird beetles", "More fertiliser", "Rain", "Pruning only"], "Ladybirds are predators of aphids.", []),
("A fungicide is used against:", ["Fungal diseases", "Weeds", "Insects", "Rodents"], "Fungicides control fungi.", []),
("Before spraying any pesticide, the operator should:", ["Read the label and wear protective gear", "Mix it with bare hands", "Spray against wind", "Eat first"], "Label instructions and personal protective equipment are essential for safety.", []),
("Crop rotation and removing infected debris are examples of which pest control approach?", ["Cultural control", "Chemical control", "Genetic engineering", "Quarantine only"], "Cultural methods change the environment so pests do not build up.", []),
("Slugs and snails are best excluded from seedlings in a nursery by:", ["Barriers, traps and removing hiding places", "Heavy watering at night", "Leaving debris", "Planting in dense shade"], "Cleanliness and barriers reduce damage.", []),
("Which symptom indicates spider-mite infestation?", ["Fine webbing and stippled leaves", "Large holes in leaves", "Swollen roots", "Black bark"], "Mites feed on cell contents causing speckling and silk threads.", []),
("A systemic pesticide is one that:", ["Is taken up by the plant and moves in its sap", "Only stays on the leaf surface", "Works only on soil", "Needs no water"], "Systemics are absorbed and translocated within the plant.", []),
("Weeds are best controlled in a young plantation by:", ["Mulching and timely hand weeding", "Letting them grow", "Watering only", "Planting more weeds"], "Mulch and early weeding prevent competition.", []),
("Pesticide containers should be disposed of by:", ["Following label and waste rules, never reusing them for food or water", "Using them as drinking cups", "Burning near the garden", "Throwing in a stream"], "Empty containers remain hazardous and must not be reused.", []),
]

M3 = [
# --- nursery management
("A shade house (shade net) in a nursery is used mainly to:", ["Reduce light and heat for young plants", "Increase wind speed", "Store fertiliser", "Cut timber"], "Shade netting gives 25-75% shade to protect delicate seedlings and cuttings.", []),
("A 'hardening-off' period before field planting means:", ["Gradually exposing seedlings to outdoor sun, wind and less water", "Freezing the seedlings", "Adding extra fertiliser", "Keeping seedlings indoors"], "Hardening adapts nursery-grown plants to field conditions and reduces transplant shock.", []),
("A good potting medium must be:", ["Light, well-drained and able to hold moisture", "Heavy clay only", "Pure sand only", "Waterlogged"], "Balanced air and water-holding space suits container roots.", []),
("Polybags used for raising tree seedlings should have:", ["Drainage holes at the base", "No holes", "Holes only at the top", "Metal bottoms"], "Holes prevent waterlogging.", []),
("Which is the best time to transplant seedlings from the nursery bed?", ["Evening or cloudy weather", "Noon in strong sun", "During a dry wind", "Any hour without watering"], "Cool conditions reduce wilting.", []),
("Seed viability is tested quickly by:", ["A germination test on a sample", "Weighing the whole lot", "Colouring the seeds", "Counting packets"], "A sample is sown or placed on moist paper and the germination percentage counted.", []),
("If 80 out of 100 tested seeds germinate, the germination percentage is:", ["80%", "20%", "100%", "8%"], "80/100 x 100 = 80%.", []),
("Seed rate for a lot with 80% germination: to obtain 400 seedlings, the number of seeds to sow is:", ["500", "320", "400", "800"], "400 / 0.80 = 500 seeds.", []),
("A nursery record book should note:", ["Sowing dates, species, quantities, sales and losses", "Only prices", "Only names of visitors", "Weather in other countries"], "Records help planning, stock control and costing.", []),
("Pricking out means:", ["Transplanting small seedlings from seedbed to larger space or containers", "Cutting weeds", "Spraying", "Pruning the trunk"], "It is done when seedlings have first true leaves to give more room.", []),
# --- lawns and turf
("Which grass is a warm-season turf grass?", ["Bermuda grass (Cynodon dactylon)", "Kentucky bluegrass", "Perennial ryegrass", "Tall fescue"], "Bermuda is a warm-season species; the others are cool-season.", []),
("Cool-season grasses grow best at about:", ["15-24 C", "35-45 C", "0 C only", "50 C"], "Cool-season grasses prefer moderate temperatures; they slow in heat.", []),
("A lawn of 12 m x 8 m is to be laid with turf sods. Allowing 5% extra for cutting, the turf to be bought is:", ["100.8 m2", "96 m2", "105 m2", "101.2 m2"], "Area = 12 x 8 = 96 m2; plus 5% = 96 x 1.05 = 100.8 m2.", []),
("Establishing a lawn by planting small pieces of stolons or sprigs is called:", ["Vegetative (sprigging) planting", "Seeding", "Hydroseeding", "Sodding with seed"], "Sprigging uses stolons and rhizomes to spread.", []),
("The recommended principle for mowing is the '1/3 rule', which says:", ["Never remove more than one third of the leaf height at one mowing", "Mow only one third of the lawn", "Mow every third day", "Leave one third unmown"], "Excess removal stresses grass and weakens roots.", []),
("Aeration of a lawn is carried out to:", ["Relieve compaction and improve air and water entry", "Reduce shade", "Add colour", "Remove all grass"], "Spiking or coring opens the soil.", []),
("Thatch in a lawn is:", ["A layer of dead and living organic matter between grass and soil", "A mowing machine", "A type of grass", "A drainage pipe"], "Excess thatch hinders water and air; dethatching removes it.", []),
("A lawn area measures 100 m2 and needs 20 g of nitrogen per m2. If urea (46% N) is used, the urea needed is about:", ["4.35 kg", "2.0 kg", "9.2 kg", "0.92 kg"], "N required = 100 x 20 = 2000 g; urea = 2000 / 0.46 = 4348 g = 4.35 kg.", []),
("Patches of broadleaf weeds in a lawn are best treated with:", ["Selective herbicide or hand removal", "Salt", "Burning", "Over-watering"], "Selective products kill broadleaves without killing the grass.", []),
("Lawn edge maintenance (edging) mainly gives:", ["A neat boundary and keeps grass out of beds", "More weeds", "Water saving", "Pest control"], "Cut edges keep turf from creeping into beds.", []),
("The ideal slope for a lawn that is to be mown by machine is not steeper than about:", ["1 in 3 (about 33%)", "1 in 1", "1 in 0.5", "2 in 1"], "Steeper slopes are unsafe to mow and are better planted with groundcover; 1 in 3 is the common upper limit.", []),
("Top-dressing a lawn with sand-soil mix is used to:", ["Level small hollows and improve the surface", "Kill weeds", "Add shade", "Stop mowing"], "A thin layer fills dips and improves the root zone.", []),
("Seeding a lawn is preferably done in:", ["The growing season with mild temperatures and moisture", "The coldest freeze", "Heavy floods", "Mid-day in drought"], "Warm, moist conditions favour quick germination.", []),
# --- hardscape materials and construction
("Which is the usual binder in concrete?", ["Cement", "Sand", "Gravel", "Water"], "Cement hydrates and binds the aggregates.", []),
("A 1:2:4 concrete mix (by volume) means:", ["1 part cement : 2 parts sand : 4 parts coarse aggregate", "1 sand : 2 cement : 4 stone", "1 water : 2 cement : 4 sand", "1 brick : 2 sand : 4 stone"], "The order is cement : fine aggregate : coarse aggregate.", []),
("A garden path 20 m long, 1.5 m wide and 100 mm thick needs how much concrete?", ["3 m3", "30 m3", "0.3 m3", "300 m3"], "20 x 1.5 x 0.1 = 3 m3.", []),
("Curing of concrete means:", ["Keeping it moist after placing so it gains strength", "Drying it quickly in the sun", "Painting it", "Hammering it"], "Moist curing for several days (commonly 7) allows hydration to continue.", []),
("A tile 300 mm x 300 mm covers 0.09 m2. Number of tiles needed for 27 m2 with no wastage is:", ["300", "270", "90", "900"], "27 / 0.09 = 300 tiles.", []),
("Permeable paving is chosen mainly to:", ["Let rainwater soak into the ground", "Increase runoff", "Block roots", "Raise temperature"], "It reduces runoff and recharges groundwater.", []),
("A sub-base layer under paving is placed to:", ["Give a stable, load-spreading and draining foundation", "Add colour", "Stop weeds from drawing light", "Hold water in"], "Compacted aggregate base prevents settlement.", []),
("Retaining walls of height greater than about 1 m should be:", ["Designed by an engineer with drainage behind", "Built without foundations", "Built from loose soil", "Built without any drainage"], "Soil pressure and water pressure make taller walls structurally critical.", []),
("Weep holes in a retaining wall are provided to:", ["Release water pressure from behind the wall", "Let in light", "Hold plants", "Add weight"], "Without drainage water builds up and may cause failure.", []),
("Dry stone walling is typical in Bhutan for terraces and landscaping because it:", ["Uses local stone and allows drainage through gaps", "Needs no skill", "Is made of steel", "Is waterproof"], "Dry stone walls drain freely and use local materials; locally-built examples are widespread.", []),
("Expansion joints in paved slabs are provided to:", ["Allow movement caused by temperature changes", "Increase slipperiness", "Make the slab heavier", "Prevent drainage"], "Joints prevent cracking from thermal expansion.", []),
("Which edging keeps paving units from spreading apart?", ["A kerb or edge restraint", "Loose sand", "Grass", "Mulch"], "Edge restraints hold the units in place.", []),
("A pergola is:", ["An open framework structure supporting climbing plants", "A kind of lawn", "A sewage pipe", "A road marking"], "It gives shade and support for climbers.", []),
("Timber used outdoors in contact with ground should be:", ["Treated against rot and termites", "Untreated softwood", "Wet", "Painted white only"], "Preservative treatment extends life.", []),
# --- drainage and grading
("A slope of 1 in 20 is equal to a gradient of:", ["5%", "20%", "2%", "0.5%"], "1/20 = 0.05 = 5%.", []),
("Ground rises 1.5 m over a horizontal distance of 30 m. The gradient is:", ["1 in 20", "1 in 2", "1 in 45", "1 in 200"], "30 / 1.5 = 20, so 1 in 20 (5%).", []),
("A path with a gradient steeper than 1 in 12 (about 8.3%) is generally not suitable for:", ["Wheelchair users without help", "Walking dogs", "Pushing a pram never", "Cyclists only"], "1 in 12 is a common maximum for ramps; flatter is better for wheelchair access.", []),
("A paved surface is given a cross-fall (camber) so that:", ["Rainwater runs off to the sides", "Water collects in the centre", "Ice forms", "The path looks wider"], "A slight cross-slope, often 1-2%, sheds water.", []),
("A swale is:", ["A shallow, vegetated channel that carries and filters runoff", "A deep well", "A solid wall", "A roof tank"], "Swales slow, filter and infiltrate stormwater.", []),
("A French drain consists of:", ["A perforated pipe in a gravel-filled trench", "A solid steel pipe", "A concrete pond", "A tank"], "It collects and carries away subsurface water.", []),
("The rational method for peak runoff is Q = C i A / 360 (Q in m3/s, i in mm/h, A in ha). For C = 0.3, i = 60 mm/h and A = 5 ha, Q is:", ["0.25 m3/s", "0.75 m3/s", "25 m3/s", "0.025 m3/s"], "Q = 0.3 x 60 x 5 / 360 = 0.25 m3/s.", []),
("The runoff coefficient C is highest for:", ["Roof and asphalt", "Forest", "Sandy lawn", "Meadow"], "Impervious surfaces send most rain to runoff (C near 0.9).", []),
("Contour lines that are close together on a plan show:", ["Steep ground", "Flat ground", "A lake", "A road"], "Close contours mean a quick rise in height over short distance.", []),
("A catchbasin (gully) is placed at:", ["The low point where surface water enters the drain", "The highest point", "The tree trunk", "Inside buildings"], "It collects runoff and traps silt.", []),
("The main aim of grading a site is to:", ["Shape the ground for drainage, use and appearance", "Plant trees", "Raise the soil pH", "Measure rainfall"], "Grading controls slopes and moves water away from buildings.", []),
("Water should drain away from a building at a minimum gradient of about:", ["2% (1 in 50) or more", "0%", "Towards the building", "50% only"], "A fall away from foundations of at least 2% is common practice.", []),
("A soakpit is used to:", ["Let drainage water soak into the ground", "Store drinking water", "Grow rice", "Mix concrete"], "It is a pit filled with stone that releases water into the soil.", []),
("A spot level on a plan gives:", ["The height at one point", "Slope of whole site", "The north direction", "The scale"], "Spot levels give the elevation at a point.", []),
# --- estimating and costing
("The first step in preparing an estimate for landscape work is to:", ["Take off quantities from the drawings", "Order the plants", "Pay the contractor", "Start planting"], "Quantities are measured from drawings and then priced.", []),
("A Bill of Quantities (BoQ) for landscape works contains:", ["Items of work with quantities, units and rates", "Names of workers only", "Weather records", "Drawing symbols"], "The BoQ forms the basis of the tender and payment.", []),
("A rate analysis for an item of work includes:", ["Materials, labour, machinery and overheads/profit", "Only labour", "Only profit", "Only machinery"], "The rate is built from the cost of all resources plus overheads.", []),
("Turf laying 250 m2 at Nu 80 per m2 costs:", ["Nu 20,000", "Nu 2,000", "Nu 200,000", "Nu 3,125"], "250 x 80 = Nu 20,000.", []),
("5 labourers work for 12 days at Nu 500 per person per day. Labour cost is:", ["Nu 30,000", "Nu 3,000", "Nu 6,000", "Nu 60,000"], "5 x 12 x 500 = Nu 30,000.", []),
("A 5% contingency on an estimate of Nu 4,00,000 amounts to:", ["Nu 20,000", "Nu 2,000", "Nu 200,000", "Nu 5,000"], "400,000 x 0.05 = 20,000.", []),
("Topsoil 150 mm deep spread over 200 m2 requires:", ["30 m3", "3 m3", "300 m3", "13.3 m3"], "200 x 0.15 = 30 m3.", []),
("A bed of 6 m x 4 m is planted at 0.4 m square spacing. The number of plants is:", ["150", "60", "100", "24"], "Area 24 m2 / (0.4 x 0.4 = 0.16 m2) = 150 plants.", []),
("A hedge 30 m long is planted with a plant every 0.5 m, including both ends. Plants needed are:", ["61", "60", "30", "15"], "30 / 0.5 = 60 intervals, so 61 plants.", []),
("A straight avenue 120 m long is planted with trees every 8 m (one at each end) on both sides. The total number of trees is:", ["32", "30", "16", "15"], "120 / 8 + 1 = 16 per side; 16 x 2 = 32.", []),
("In triangular (equilateral) spacing at 0.5 m, area occupied per plant is about 0.866 x 0.5 x 0.5 = 0.2165 m2. Plants for 10 m2 are about:", ["46", "40", "100", "20"], "10 / 0.2165 = 46.2, so about 46.", []),
("A tender is:", ["A written offer to carry out work at a stated price", "A kind of fertiliser", "A survey instrument", "A plant disease"], "Contractors submit tenders in response to a bid document.", []),
("A completed work is measured and paid by:", ["Measurement book and running or final bill", "Guess", "Weight of the contractor", "Lottery"], "Work done is measured, recorded and billed.", []),
("Rainwater from a roof of 100 m2, annual rainfall of 800 mm, runoff coefficient 0.8, gives about:", ["64 m3 per year", "80 m3 per year", "6.4 m3 per year", "640 m3 per year"], "100 x 0.8 m x 0.8 = 64 m3.", []),
]

S_WPMA = "Source: UNEP LEAP, Waste Prevention and Management Act of Bhutan 2009 summary https://leap.unep.org/en/countries/bt/national-legislation/waste-prevention-and-management-act-bhutan-2009 ; NEC legislation page https://nec.gov.bt/publications/legislations"
S_EAA = "Source: Environmental Assessment Act 2000 (Bhutan), listed at NEC https://nec.gov.bt/publications/legislations and ECOLEX https://www.ecolex.org/details/legislation/environmental-assessment-act-2000-lex-faoc061169/"
S_NEPA = "Source: ADB Law and Policy Reform, National Environment Protection Act 2007 (Bhutan) https://lpr.adb.org/resource/national-environmental-protection-act-2007-bhutan"
S_TSP = "Source: The Bhutanese, Thimphu Structure Plan 2023 to 2047 https://thebhutanese.bt/thimphu-structure-plan-2023-to-2047-transforming-thimphu-for-a-sustainable-future/ ; Arup project page https://www.arup.com/projects/thimphu-structure-plan/"
S_GIOS = "Source: World Landscape Architect, Thimphu Green Infrastructure and Open Space Masterplan https://worldlandscapearchitect.com/thimphu-green-infrastructure-and-open-space-masterplan/"
S_DCR = "Source: UNEP LEAP, Thimphu Thromde Development Control Regulations 2016 https://leap.unep.org/en/countries/bt/national-legislation/thimphu-thromde-development-control-regulations-2016-dcr-2016"
S_DESIGN = "Source: Thimphu Thromde, Updated Thimphu City Wide Design Code 2024 https://thimphucity.bt/wp-content/uploads/2025/08/Updated-Thimphu-City-Wide-Design-Code-2024-Book.pdf (listing only)"
S_UNDP = "Source: UNDP Bhutan, Memorial Chorten stream corridor press release https://www.undp.org/bhutan/press-releases/thimphus-memorial-chorten-stream-corridor-set-be-transformed-safer-greener-and-more-inclusive-urban-space"
M4 = [
# --- urban planning basics
("A 'master plan' of a town shows:", ["Long-term land use, roads and open space proposals", "Only the day's budget", "Only plant names", "Staff duty rosters"], "It guides growth for a planning period.", []),
("Zoning in urban planning means:", ["Dividing land into areas for specified uses", "Cutting trees", "Measuring slopes", "Counting buildings"], "Zones such as residential, commercial, industrial and green set permitted uses.", []),
("A 'setback' is:", ["The minimum distance a building must stand back from a boundary or road", "A failed project", "A type of slope", "A lawn tool"], "Setbacks provide light, air, safety and space for planting.", []),
("A Local Area Plan is prepared for:", ["A smaller part of a town in more detail than the structure plan", "The whole country", "An individual flower", "A district hospital only"], "Local Area Plans detail land use, roads and open space for a neighbourhood.", [S_DCR]),
("Floor area ratio (FAR) is:", ["Total floor area of a building divided by plot area", "Plot area divided by floor area", "Number of trees per plot", "Road width ratio"], "FAR controls density of building on a plot.", []),
("A plot of 400 m2 has a ground coverage of 50%. The built-up ground area is:", ["200 m2", "50 m2", "800 m2", "350 m2"], "400 x 0.5 = 200 m2.", []),
("'Compact city' planning aims to:", ["Use land efficiently with mixed use and walkable distances", "Spread cities widely", "Remove all open space", "Ban public transport"], "Compact development saves land and reduces travel.", []),
("Urban sprawl is:", ["Unplanned outward spread of a city onto rural land", "Planned tree planting", "A park layout", "A type of lawn"], "Sprawl consumes farmland and increases infrastructure cost.", []),
("The Thimphu Structure Plan currently guiding the city's growth covers the period:", ["2023 to 2047", "1990 to 2000", "2001 to 2005", "2050 to 2100"], "The Thimphu Structure Plan 2023-2047 is a 25-year plan for the city.", [S_TSP]),
("Thimphu's Development Control Regulations 2016 were prepared as part of:", ["The Thimphu structure plan and Local Area Plans", "A school curriculum", "A forest management plan", "A tourist brochure"], "The regulations are linked to the structure plan and Local Area Plans.", [S_DCR]),
# --- urban environment, waste management
("The 3Rs of waste management stand for:", ["Reduce, Reuse, Recycle", "Remove, Reject, Return", "Reduce, Rebuild, Retain", "Recover, Rent, Resell"], "The 3Rs are the standard waste hierarchy actions.", []),
("Segregation of waste at source means separating:", ["Biodegradable and non-biodegradable waste where it is produced", "All waste into one bin", "Waste at the landfill only", "Waste after burning"], "Source separation makes composting and recycling easier.", []),
("Which of the following is biodegradable waste?", ["Kitchen vegetable peels", "Plastic bottles", "Glass jars", "Aluminium cans"], "Food waste decomposes naturally.", []),
("Composting of garden waste is best done in:", ["A heap or pit kept moist and turned for air", "A sealed airtight plastic bag", "Open burning", "Sewer"], "Aeration and moisture support aerobic composting.", []),
("Open burning of garden and plastic waste is discouraged because it:", ["Releases harmful smoke and toxic fumes", "Adds nutrients to all soil", "Is free of any pollution", "Improves air quality"], "Burning pollutes air and plastics release toxic gases.", []),
("Under the Waste Prevention and Management Act 2009 of Bhutan, which agency is the regulatory authority for waste?", ["National Environment Commission", "Department of Roads", "Bhutan Post", "Royal Monetary Authority"], "The NEC is the regulatory authority for waste management in Bhutan.", [S_WPMA]),
("A sanitary landfill differs from an open dump because it has:", ["Liner, compaction, daily cover and leachate control", "No rules", "No waste", "Open burning"], "Engineered landfills control leachate and gas.", []),
("Leachate is:", ["Liquid that drains from waste and carries pollutants", "A kind of mulch", "A pesticide", "Treated drinking water"], "It can contaminate groundwater if not collected.", []),
("Greywater from kitchens and washing, after simple treatment, can be used for:", ["Irrigating ornamental plants where rules allow", "Drinking", "Filling baby pools", "Washing food"], "Reusing greywater cuts freshwater demand for gardens.", []),
("Noise in urban parks can be reduced by:", ["Dense planting of trees and shrubs combined with earth mounds", "Removing all plants", "Adding more paving", "Using bare walls"], "Planted buffers and berms absorb and deflect some noise.", []),
# --- public space and accessibility
("The ideal maximum gradient for an accessible ramp is commonly:", ["1 in 12", "1 in 3", "1 in 2", "1 in 5"], "1 in 12 is widely used as the maximum for wheelchair ramps; a gentler slope is better.", []),
("The clear width of an accessible footpath should be at least about:", ["1.5 m", "0.3 m", "0.5 m", "0.2 m"], "1.5 m lets a wheelchair user and a pedestrian pass; more is better on busy routes.", []),
("Universal design means design that:", ["Can be used by all people as far as possible without adaptation", "Is only for the disabled", "Is only for tourists", "Uses one colour"], "It serves children, elderly, disabled and everyone else.", []),
("Handrails on steps and ramps should be placed at a height of about:", ["0.85-0.9 m", "2.5 m", "0.2 m", "1.5 m"], "Typical handrail height is 0.85-0.9 m above the surface.", []),
("A dropped (flush) kerb is provided at crossings for:", ["Wheelchairs, prams and walkers", "Heavy trucks", "Rain only", "Parking"], "It removes the step between footpath and road.", []),
("Seating in a public space is best placed:", ["In shade, with views and back support at intervals", "In full sun on a hot plaza", "In the middle of a path", "Only at the park entrance"], "Comfort and sight lines encourage use.", []),
("CPTED (Crime Prevention Through Environmental Design) recommends:", ["Good visibility and lighting, avoiding hidden corners", "Dense high hedges hiding paths", "No lights", "Blocked views"], "Natural surveillance and lighting reduce opportunities for crime.", []),
("Public toilets and water points in parks are planned because they:", ["Increase comfort and length of stay for all users", "Reduce visitors", "Harm plants", "Increase noise"], "Basic services make parks usable by families, elderly and tourists.", []),
("Wayfinding in a large park is best supported by:", ["Clear maps, signs and recognisable landmarks", "No signs", "Identical paths everywhere", "Fences only"], "People orient using signs and landmarks.", []),
("A 'plaza' is generally:", ["A paved public square used for gathering", "A swamp", "A tree nursery", "A wall"], "Plazas host events, markets and social interaction.", []),
# --- landscape drawings and survey
("A drawing at a scale of 1:500 has a line of 4 cm. The real length is:", ["20 m", "2 m", "200 m", "0.8 m"], "4 cm x 500 = 2000 cm = 20 m.", []),
("On a 1:200 plan a bed measures 5 cm x 3 cm. Its real area is:", ["60 m2", "15 m2", "600 m2", "30 m2"], "Real size is 10 m x 6 m = 60 m2.", []),
("A north point on a plan is shown to:", ["Indicate orientation", "Show the scale", "Show cost", "Show planting times"], "It shows direction so sun and wind can be judged.", []),
("A 'site analysis' drawing records:", ["Existing slopes, soils, vegetation, views, access and climate", "Only the budget", "Only plant lists", "Only names"], "Analysis precedes design to see opportunities and limits.", []),
("A 'planting plan' shows:", ["Location, species, number and spacing of plants", "Only roads", "Only pipes", "Only costs"], "Together with a plant schedule it tells the contractor what to plant where.", []),
("A 'section' drawing shows:", ["A vertical cut through the site or structure", "The view from above", "Only the cost", "The plant list"], "Sections show levels and heights.", []),
("A 'plant schedule' (list) gives:", ["Botanical name, common name, size and quantity of plants", "Rainfall data", "Labour wages", "Contour intervals"], "It is the table accompanying the planting plan.", []),
("A theodolite or total station is used to measure:", ["Horizontal and vertical angles and distances", "Soil nutrient", "Plant height only", "Rainfall"], "These instruments are standard for site surveys.", []),
("A dumpy (auto) level is used for:", ["Finding differences in ground level", "Measuring angles only", "Finding pH", "Drawing circles"], "It gives staff readings from which levels are reduced.", []),
("If a backsight (BS) reading on a benchmark of RL 100.00 m is 1.50 m, the height of instrument (HI) is:", ["101.50 m", "98.50 m", "100.00 m", "1.50 m"], "HI = RL + BS = 100.00 + 1.50 = 101.50 m.", []),
("With HI = 101.50 m and a foresight (staff reading) of 2.30 m, the reduced level of the point is:", ["99.20 m", "103.80 m", "2.30 m", "101.50 m"], "RL = HI - reading = 101.50 - 2.30 = 99.20 m.", []),
("A benchmark (BM) is:", ["A fixed point of known elevation", "A bench in a park", "A type of survey chain", "A garden border"], "Levelling starts and closes on benchmarks.", []),
# --- environmental impact
("An Environmental Impact Assessment (EIA) is done:", ["Before a project is approved and begins", "After the project is complete", "Only in winter", "Only for gardens"], "EIA predicts impacts early so they can be avoided or reduced.", [S_EAA]),
("In Bhutan, environmental clearance for projects under the Environmental Assessment Act 2000 is issued through the:", ["National Environment Commission (and competent authorities)", "Bhutan Olympic Committee", "Royal Bhutan Police only", "Ministry of Education only"], "NEC's framework is the legal basis for environmental clearance in Bhutan.", [S_EAA]),
("The National Environment Commission is described as the highest decision-making body on environmental matters under the:", ["National Environment Protection Act 2007", "Tourism Levy Act", "Land Act of 1900", "Penal Code only"], "The NEPA 2007 designates NEC as the apex body for environmental matters.", [S_NEPA]),
("A mitigation measure in an EIA is:", ["An action to reduce or avoid a negative impact", "A positive impact", "A cost table", "A land title"], "Mitigation reduces the severity of impacts.", []),
("Retaining existing mature trees on a construction site is an example of:", ["Avoidance of impact", "Compensation only", "Delaying the plan", "A cost increase only"], "Avoiding damage is better than replacing.", []),
("Soil erosion on newly graded slopes can be controlled by:", ["Quick vegetation cover, mulching and silt fences", "Leaving soil bare", "Increasing slope", "Removing drains"], "Cover and sediment control prevent topsoil loss.", []),
("Topsoil stripped from a construction site should be:", ["Stored separately and reused in landscaping", "Dumped in a river", "Mixed with rubble", "Burnt"], "It is the most fertile layer and is valuable for planting.", []),
("A 'buffer zone' of vegetation along a stream reduces:", ["Pollution and bank erosion", "Rainfall", "Soil fertility", "Biodiversity"], "Vegetation filters runoff and holds banks.", []),
# --- urban forestry
("Urban forestry means:", ["Planning and management of trees and woodlands in and around towns", "Cutting forests for timber", "Making paper", "Planting crops only"], "It covers street trees, parks and urban woodlands.", []),
("A tree inventory (survey) records:", ["Species, size, condition and location of trees", "Only prices", "Only flowering times", "The sale of timber"], "It is the basis for management and risk checks.", []),
("Tree risk assessment is done mainly to:", ["Find hazardous trees that may fall or drop limbs", "Increase leaf area", "Count birds", "Plan roads"], "Regular inspection prevents injury and damage.", []),
("A tree is 'protected' during construction by:", ["Fencing the root protection zone beyond the dripline", "Piling soil against the trunk", "Parking vehicles beneath", "Paving the roots"], "Root zones are damaged by compaction and cuts.", []),
("The 'dripline' of a tree is:", ["The ground beneath the outer edge of the canopy", "The main stem", "The tap root", "A water pipe"], "It helps estimate the root protection area.", []),
("Planting depth for a tree sapling should place the root collar:", ["At or slightly above ground level", "Deep under soil", "Far above the ground", "In water"], "Burying the collar leads to rot.", []),
("Staking a newly planted tree should be:", ["Loose enough to allow some trunk movement, and removed after about a year or two", "Tight forever", "With wire against the bark", "Never done"], "Movement builds trunk strength; ties must be removed to avoid girdling.", []),
("Trees benefit cities mainly by:", ["Shade, air cleaning, carbon storage and habitat", "Increasing noise", "Raising temperatures", "Blocking drains"], "These are the standard ecosystem services of urban trees.", []),
# --- climate-resilient and sustainable landscape
("A rain garden is designed to:", ["Collect and soak up stormwater from roofs and paving", "Grow only cacti", "Store drinking water", "Keep soil dry"], "It is a shallow planted depression that infiltrates runoff.", []),
("Xeriscaping is landscaping that:", ["Uses little irrigation through drought-tolerant plants and good design", "Needs heavy irrigation", "Uses only turf", "Uses plastic plants"], "It is water-wise design.", []),
("Using native plants in public landscapes mainly:", ["Lowers water, fertiliser and pesticide needs and supports local wildlife", "Increases watering", "Raises cost always", "Prevents any growth"], "Natives are adapted to local conditions.", []),
("Green infrastructure refers to:", ["A planned network of green and blue spaces providing services", "Plastic pipes", "Roads painted green", "Greenhouses only"], "It manages water, heat and biodiversity in a connected way.", [S_GIOS]),
("Bioswales along roads help:", ["Slow and clean stormwater", "Raise flooding", "Block footpaths", "Eliminate trees"], "Vegetated channels filter pollutants.", []),
("A tree-lined street helps climate adaptation because it:", ["Lowers local temperatures", "Raises them", "Removes shade", "Increases glare"], "Shade and transpiration cool streets.", []),
("In a landslide-prone slope, which landscape measure is helpful?", ["Deep-rooted native vegetation and terracing with drainage", "Removing all plants", "Pouring water on the slope", "Heavy buildings on top"], "Roots bind soil and drainage reduces pore pressure.", []),
("Solar-powered garden lights are an example of:", ["Renewable energy use in landscaping", "Fossil fuel use", "Water harvesting", "Pruning"], "They avoid grid electricity and cables.", []),
# --- safety and tools
("A hand tool used to cut small branches up to about 2 cm is:", ["Secateurs", "Axe", "Crowbar", "Spade"], "Secateurs are for stems up to roughly 2 cm.", []),
("The correct way of lifting a heavy bag of soil is to:", ["Bend the knees and keep the back straight", "Bend the back with straight legs", "Jerk it up quickly", "Lift with the arms only"], "Using the legs protects the back.", []),
("When using a power mower, you should NEVER:", ["Clear a blockage with the engine running", "Wear closed shoes", "Check the area for stones", "Switch off to refuel"], "Blades may move; always stop and disconnect first.", []),
("Safety goggles are worn during:", ["Brush-cutting and chipping", "Watering only", "Planting seeds by hand", "Reading plans"], "Flying debris is a hazard to the eyes.", []),
("A hoe is used mainly for:", ["Weeding and loosening surface soil", "Cutting trees", "Measuring levels", "Mixing concrete only"], "Hoes cut weeds and cultivate topsoil.", []),
("A first-aid box for a work site should contain:", ["Bandages, antiseptic and basic supplies", "Seeds", "Fertiliser", "Paint"], "First aid helps with cuts and minor injuries.", []),
("Before digging in a public road verge, workers should first:", ["Check for underground pipes and cables", "Dig quickly", "Remove signs", "Blow whistles"], "Striking services can cause injury and outages.", []),
("Grease and oil on a mower are used to:", ["Reduce friction on moving parts", "Colour the grass", "Cool the lawn", "Stop growth"], "Regular lubrication extends equipment life.", []),
# --- Bhutan context
("Bhutan is usually divided into six agro-ecological zones. Plants for a town are best chosen:", ["According to the altitude zone of the town", "Without regard to elevation", "Only from catalogues", "Only by colour"], "Elevation largely controls temperature and which species grow well; sources differ slightly in exact zone limits.", [S_AEZ]),
("Thimphu's Green Infrastructure and Open Space Masterplan forms part of:", ["The Thimphu Structure Plan", "A forest rule of 1900", "A tourism brochure", "A school textbook"], "The masterplan is part of the structure plan work.", [S_GIOS]),
("The Thimphu Thromde has proposed turning the Memorial Chorten stream corridor into:", ["A safer, greener and more inclusive blue-green urban space", "A parking lot", "A factory", "A landfill"], "The UNDP-supported plan creates a flood-resilient green corridor.", [S_UNDP]),
("The Thimphu City Wide Design Code (updated 2024) is a Thimphu Thromde document that sets out:", ["Design guidance for the built environment of the city", "A rice recipe", "School exam rules", "Forest fire dates"], "It is a design guidance document published by the Thromde.", [S_DESIGN]),
("A Thromde in Bhutan is:", ["An urban local administration area (municipality)", "A type of flower", "A mountain pass", "A river"], "Thromdes such as Thimphu, Phuentsholing, Gelephu and Samdrup Jongkhar are urban areas.", ["Source: Thimphu Thromde https://thimphucity.bt ; Samdrup Jongkhar Thromde https://sjthromde.gov.bt"]),
]

_DROP = ("Rhododendron species", "A Thromde in Bhutan", "The Thimphu City Wide", "Hanging flower baskets", "Grease and oil on", "A first-aid box")
_M = [m for m in M1 + M2 + M3 + M4 if not m[0].startswith(_DROP)]
assert len(_M) == 270, len(_M)


def _rot(i, o):
    """Move the correct option (listed first above) to a varied position (A-D used about equally)."""
    k = (i * 3 + i // 4) % 4
    ok = o[0]; rest = o[1:]
    return rest[:k] + [ok] + rest[k:], "abcd"[k]


Q = []
for i, (s, o, e, iss) in enumerate(_M):
    o2, l2 = _rot(i, list(o))
    Q.append(new_mcq(i + 1, T, s, o2, l2, e, issues=iss))
PATTERN = STANDARD
