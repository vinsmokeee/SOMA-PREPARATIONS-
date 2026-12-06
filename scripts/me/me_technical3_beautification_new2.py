"""ME Technical Paper III (Subject Specialisation Paper), Beautification Officer: NEW non-MCQ questions, batch 2.
Written by Claude (not from a real paper) for the fresh-mock target (founder, 5 Dec 2026). 36 short answers (5 marks each,
same style as the BCSE 2024 paper) and 6 case studies of 3 questions each (50 marks per case: 18 case parts, 15 + 20 + 15 like the
2024 cases). Topics avoid the real 2024 questions (garden types, floriculture prospects, urban gardening, flower offerings,
GMC landscaping, RBFE) and batch 1. Numbers were computed with python3. Bhutan-specific statements are few and carry
sources in ai_review.issues (search summaries only; official pages could not be opened). All answers are in Claude's own
words: flagged for the Beautification / Horticulture expert to check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, saq_new, case_new = _c["RUBRIC"], _c["STANDARD"], _c["saq_new"], _c["case_new"]

BATCH = "ME Paper III (Technical, Beautification Officer): new questions, batch 2"
GROUP_TAG = "beautnew2"
ADDS_TO_PAPER = True
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "beautification-officer"
MIN_WORDS = 0
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Beautification Officer"
T = TOPIC
S_CON = "Source: Constitution of the Kingdom of Bhutan 2008, Article 5 (60 % forest cover for all time) https://lpr.adb.org/resource/constitution-kingdom-bhutan ; Ministry of Foreign Affairs, Bhutan at a glance: environment https://www.mfa.gov.bt/rbedelhi/bhutan-at-glance/environment/ (checked via search summaries only)"
S_SYM = "Source: National symbols of Bhutan (Himalayan blue poppy = national flower; cypress = national tree) https://en.wikipedia.org/wiki/National_symbols_of_Bhutan and tourism pages (search summaries only; scientific names differ between sources so none is asked)"

Q = []


def sq(n, head, parts, issues=()):
    """parts: [(question, marks, [(key point, marks)], model)] -> one 5-mark short answer with parts a), b)."""
    tot = sum(p[1] for p in parts)
    assert abs(tot - 5) < 1e-9, (n, tot)
    stem, kp, mod = head.strip(), [], []
    for i, (q, m, k, model) in enumerate(parts):
        L = "abc"[i]
        assert abs(sum(x[1] for x in k) - m) < 1e-9, (n, L)
        stem += f"\n{L}) {q} ({m:g} marks)"
        kp += [(f"{L}) {t}", mk) for t, mk in k]
        mod.append(f"{L}) {model}")
    Q.append(saq_new(n, T, stem, kp, "\n".join(mod), 5, list(issues)))


# ------------------------------------------------------------ short answers 1-18
sq(1, "Garden plants are grouped by their life cycle.", [
    ("Differentiate annuals, biennials and perennials, with one flower example of each.", 3,
     [("Annual: completes the life cycle (seed to seed) in one season; e.g. marigold, petunia, zinnia (1)", 1), ("Biennial: vegetative growth in the first year, flowers and dies in the second; e.g. foxglove, sweet william, hollyhock (1)", 1), ("Perennial: lives for more than two years, flowers year after year; e.g. chrysanthemum, rose, canna, dahlia (1)", 1)],
     "An annual germinates, flowers, sets seed and dies within one growing season, for example marigold, petunia or zinnia. A biennial makes only leaves and roots in the first year and flowers in the second year before it dies, for example foxglove or sweet william. A perennial lives for several years and flowers again each season, for example chrysanthemum, canna, dahlia or rose."),
    ("State two advantages of using perennials in public landscaping.", 2,
     [("No yearly replanting, saving labour, seedlings and money (1)", 1), ("Established roots give a stable bed, resistance to drought and weeds, reliable seasonal colour (1)", 1)],
     "Perennials do not need to be replanted every year, which saves the cost of seedlings and labour for the thromde or dzongkhag. Their established root systems give a stable planting that tolerates drought better and suppresses weeds, and they return with dependable seasonal colour.")]),
sq(2, "A new lawn is to be made in a public park of 200 square metres.", [
    ("Describe the steps for establishing a lawn from seed.", 3,
     [("Clear weeds and stones, dig, level and add compost/ fertiliser (1)", 1), ("Rake fine, sow evenly at the recommended seed rate (e.g. 40 g/m2), lightly rake in and roll (1)", 1), ("Water lightly and regularly until germination, first mowing at about 7-8 cm (1)", 1)],
     "Clear the site of weeds, roots and stones, dig or till it, level it with a slight slope for drainage and mix in compost and a base fertiliser. Rake the surface to a fine tilth, sow the seed evenly (about 40 g per square metre, i.e. 8 kg for 200 square metres), rake lightly to cover it and roll. Keep the soil moist with a fine spray until the seedlings emerge, and do the first mowing when the grass is about 7 to 8 cm high, removing no more than one third of the height."),
    ("Calculate the seed needed and state two routine maintenance operations for the lawn.", 2,
     [("Seed = 40 g/m2 x 200 m2 = 8000 g = 8 kg (1)", 1), ("Any two: regular mowing, watering, top-dressing/ fertilising, weeding, aeration (1)", 1)],
     "Seed = 40 x 200 = 8000 g = 8 kg (rate assumed for the problem). Routine work: mowing at the correct height, watering early in the day, feeding with a nitrogen fertiliser, weeding, aerating compacted soil and top-dressing with sand and compost.")]),
sq(3, "Hedges and topiary are used in formal landscaping.", [
    ("State the purposes of a hedge in a landscape.", 2.5,
     [("Boundary/ screen for privacy and wind (1)", 1), ("Noise and dust barrier, wildlife habitat, background for flower beds, direction of movement (1.5)", 1.5)],
     "A hedge marks a boundary, screens an unpleasant view and gives privacy, shelters from wind, reduces dust and noise, provides a green background for flower beds and a home for birds and insects, and can guide people along a path."),
    ("Describe the correct way to trim a formal hedge and why it is wider at the base.", 2.5,
     [("Trim in the growing season, regularly, with sharp shears; use a line/ guide for a straight top (1)", 1), ("Slightly wider base (A-shape) lets light reach the lower branches so the hedge stays dense to the ground (1.5)", 1.5)],
     "Trim regularly during the growing season with sharp clean shears or a hedge trimmer, using a string line or frame to keep the top level, and remove the cuttings. The sides are cut with a slight slope so that the base is wider than the top; then sunlight reaches the lower branches and the hedge remains thick down to the ground instead of becoming bare and open at the bottom.")]),
sq(4, "Propagation of ornamental plants.", [
    ("Distinguish sexual and asexual propagation and name two asexual methods.", 2.5,
     [("Sexual: by seed, offspring vary (1)", 1), ("Asexual: parts of the plant (cuttings, layering, division, budding/ grafting) give identical plants (1.5)", 1.5)],
     "Sexual propagation uses seeds, which come from fertilisation and give plants that may vary from the parent. Asexual (vegetative) propagation uses a part of the parent plant such as cuttings, layering, division of clumps, budding or grafting, and the new plants are identical to the parent."),
    ("Describe how a hardwood or semi-hardwood stem cutting of a shrub is prepared and rooted.", 2.5,
     [("Cut 15-20 cm with 3-4 nodes, cut below a node, remove lower leaves (1)", 1), ("Dip in rooting hormone, plant in sand/ cocopeat mixture, keep moist, shaded and humid until roots form (1.5)", 1.5)],
     "Select a healthy shoot, cut about 15 to 20 cm with three or four nodes using a sharp knife, making a slanting cut just below a node, and remove the lower leaves. Dip the base in a rooting hormone, set it in a well-drained medium such as sand and cocopeat, firm it, and keep it moist, shaded and humid (for example under a polythene cover) until roots appear, then harden the plant and pot it.")]),
sq(5, "Potted plants and containers are used on balconies, entrances and in public squares.", [
    ("State the properties of a good potting mixture.", 2.5,
     [("Light and well drained, but holds moisture (1)", 1), ("Rich in organic matter and nutrients, free of weeds, pests and disease, suitable pH (1.5)", 1.5)],
     "A potting mixture must be light enough to allow roots to breathe and drain freely, yet hold enough moisture; it should contain organic matter (compost, leaf mould) for nutrients, be free of weeds, pests and diseases, and have a suitable pH. A common mixture is garden soil, sand and compost or cocopeat in about equal parts."),
    ("Give three points to follow when repotting a plant.", 2.5,
     [("Water the plant first; remove gently and loosen/ trim circling roots (1)", 1), ("Choose a pot slightly larger with a drainage hole and crock (1)", 1), ("Fill, firm, water, keep in shade for a few days (0.5)", 0.5)],
     "Water the plant before repotting so the root ball comes out whole, loosen or trim roots that circle, and select a pot a little larger than the old one with a drainage hole covered by a piece of broken pot. Fill with fresh mixture, firm gently, water well and keep the plant in light shade for a few days.")]),
sq(6, "A municipality wants to make compost from the garden waste of its parks.", [
    ("Describe how compost is made in a pit or heap.", 3,
     [("Layers of green (nitrogen-rich) and brown (carbon-rich) material, chopped (1)", 1), ("Keep moist and aerated; turn the heap every 2-3 weeks (1)", 1), ("Ready in about 2-3 months when dark, crumbly and earthy-smelling (1)", 1)],
     "Collect leaves, grass cuttings, pruned twigs and flower waste, chop the large pieces, and build a heap or pit in layers of fresh green material (rich in nitrogen) and dry brown material (rich in carbon), with a little soil or old compost to add microbes. Keep it as moist as a squeezed sponge, turn it every two or three weeks to supply air and mix the material; after about two to three months it becomes dark, crumbly and earthy-smelling."),
    ("State two benefits of compost for park soils and two materials that should not go into the heap.", 2,
     [("Benefits: improves soil structure and water holding, supplies nutrients and feeds soil life (1)", 1), ("Avoid: meat/ cooked food, diseased plants, weeds with seeds, plastics (1)", 1)],
     "Compost improves soil structure, water retention and aeration, supplies nutrients slowly and feeds soil organisms, reducing the need for chemical fertilisers. Do not add plastic, meat or cooked food (they attract animals), diseased plants or weeds carrying seed.")]),
sq(7, "Integrated pest management (IPM) in flower beds.", [
    ("Explain the principle of IPM.", 2,
     [("Combines several methods to keep pests below damaging level rather than killing all (1)", 1), ("Monitoring first; chemicals as the last choice (1)", 1)],
     "IPM combines cultural, physical, biological and, only when necessary, chemical methods to keep pests and diseases below the level that causes damage, rather than aiming to kill every insect. The garden is monitored regularly and action is taken when a threshold is reached; chemical pesticides are the last resort."),
    ("Describe three non-chemical control methods.", 3,
     [("Cultural: healthy soil, correct spacing, crop rotation, removing diseased parts, resistant varieties (1)", 1), ("Physical/ mechanical: hand picking, traps, nets (1)", 1), ("Biological: natural enemies (ladybirds), neem products, encouraging birds (1)", 1)],
     "Cultural: choose resistant varieties, give the plants proper spacing and balanced fertiliser, rotate beds, and remove and destroy diseased leaves. Physical: hand-pick caterpillars, use sticky traps and nets. Biological: protect and encourage natural enemies such as ladybird beetles, lacewings and birds, and use botanical sprays such as neem oil, which are safer for pollinators.")]),
sq(8, "Rose plants in a town garden.", [
    ("When and how are rose bushes pruned?", 3,
     [("At the end of the dormant/ cold season, before new growth in spring (1)", 1), ("Remove dead, diseased, weak and crossing stems; cut 5 mm above an outward-facing bud with a slanting cut (1)", 1), ("Use clean sharp secateurs; apply paste to large cuts; feed and water after pruning (1)", 1)],
     "Hybrid tea and similar roses are pruned in late winter, when the plants are still dormant and before new buds break. First remove dead, diseased and weak stems and those that cross, then shorten the healthy canes, cutting about 5 mm above an outward-facing bud with a clean slanting cut so that water runs off. Use sharp, clean secateurs, seal large cuts with a protective paste and give manure and water after pruning."),
    ("Name two common rose diseases and their control.", 2,
     [("Black spot (fungal) - remove fallen leaves, spray fungicide, water at the base (1)", 1), ("Powdery mildew - good air movement, sulphur/ fungicide spray, avoid crowding (1)", 1)],
     "Black spot appears as black spots on leaves which then fall; collect and destroy fallen leaves, water at the base rather than on the leaves and use a recommended fungicide if severe. Powdery mildew forms a white powder on young leaves and buds; allow air movement through the bush, avoid overcrowding, and spray sulphur or another fungicide.")]),
sq(9, "Orchids are popular ornamental plants in the Himalayan region.", [
    ("Differentiate epiphytic (e.g. Dendrobium) and terrestrial orchids and their growing media.", 2.5,
     [("Epiphytic: grow on trees, aerial roots; medium: bark, charcoal, moss, coconut husk (1.25)", 1.25), ("Terrestrial: grow in soil; medium: loose humus-rich soil with sand and leaf mould (1.25)", 1.25)],
     "Epiphytic orchids such as Dendrobium and Vanda grow on tree trunks and branches, hold on with aerial roots and need a very open, fast-draining medium such as bark pieces, charcoal, moss or coconut husk in a basket or on a log. Terrestrial orchids such as Cymbidium and Paphiopedilum grow in the ground and need a loose, humus-rich mixture of soil, sand and leaf mould."),
    ("State the general growing conditions required by orchids.", 2.5,
     [("Light: bright, filtered (not direct harsh sun) (1)", 1), ("Humidity and water: high humidity, good air movement, water without waterlogging (1)", 1), ("Temperature suited to the type and light feeding with balanced fertiliser (0.5)", 0.5)],
     "Most orchids need bright but filtered light (shade net of about 50 percent), high humidity with good air movement, regular watering without water standing around the roots, and a temperature range suited to the type (cool-growing types such as Cymbidium for higher altitudes, warm-growing ones for the lowlands). They are fed lightly with a balanced fertiliser at a weak strength.")]),
sq(10, "Bulbous flowers such as lilies and gladiolus are planted in spring.", [
    ("Explain how bulbs, corms and tubers differ, with one example of each.", 3,
     [("Bulb: fleshy scales around a short stem; e.g. lily, onion/ tulip (1)", 1), ("Corm: swollen solid stem base; e.g. gladiolus (1)", 1), ("Tuber: swollen underground stem/ root with eyes; e.g. dahlia tuberous root, canna rhizome (1)", 1)],
     "A bulb (lily, tulip) is a short stem surrounded by fleshy leaf scales that store food. A corm (gladiolus) is a swollen, solid base of the stem covered with dry scale leaves. A tuber or tuberous root (dahlia, potato) is a swollen underground stem or root that has buds ('eyes') from which new shoots grow; canna grows from a rhizome."),
    ("Give two rules for planting bulbs and how to treat them after flowering.", 2,
     [("Plant at depth of about 2-3 times the bulb height in well-drained soil, pointed end up (1)", 1), ("After flowering leave the leaves till they yellow so the bulb stores food; then lift, dry and store if needed (1)", 1)],
     "Plant in well-drained soil at a depth of two to three times the height of the bulb with the pointed end up, spacing them according to size. After flowering remove the dead flower, but leave the leaves to turn yellow naturally because they feed the bulb for next year; then lift and store the bulbs of tender species in a dry, cool place.")]),
sq(11, "Cut flowers must reach the market in good condition.", [
    ("State four points for harvesting cut flowers.", 2.5,
     [("Harvest in cool hours (early morning or evening) (0.75)", 0.75), ("Correct stage of opening for each flower (0.75)", 0.75), ("Use sharp clean tools and cut stems at an angle (0.5)", 0.5), ("Put stems in clean water at once, keep in shade (0.5)", 0.5)],
     "Cut flowers in the cool of the early morning or evening, when the stems are full of water; pick each kind at the right stage (for example roses when the first petals begin to open, gladiolus when the lowest florets show colour); use sharp, clean knives or secateurs and cut at a slant; put the stems in clean water immediately and keep them in the shade."),
    ("Explain how post-harvest life can be extended.", 2.5,
     [("Pre-cooling and cold storage (about 2-4 C for many flowers) (1)", 1), ("Preservative solution (sugar, acidifier, biocide); remove lower leaves; recut stems (1)", 1), ("Careful grading, packing and transport; avoid ethylene (0.5)", 0.5)],
     "Cool the flowers quickly and store them in a cold room, because low temperature slows respiration and ageing; stand them in a solution of sugar, an acidifier and a biocide, remove leaves that would be under water and recut the stems; grade and pack them carefully to avoid damage and move them in a cool vehicle; keep them away from ripening fruit and smoke, which release ethylene.")]),
sq(12, "Flower arrangements are made for offices, hotels and events.", [
    ("State the basic principles of flower arrangement.", 3,
     [("Balance, proportion/ scale, rhythm (1)", 1), ("Harmony/ unity and contrast of colour, texture and form (1)", 1), ("Focal point/ emphasis, with the container and the setting matched (1)", 1)],
     "A good arrangement has balance (visual weight spread symmetrically or asymmetrically), proportion and scale (flowers about one and a half times the height of the container, and the arrangement suited to the place), rhythm that leads the eye through the design, harmony and unity of colours and forms with some contrast for interest, and a focal point, usually the largest or brightest flower near the centre."),
    ("Describe how a simple vase arrangement is made using a floral foam block or water vase.", 2,
     [("Condition flowers, soak foam, fix in container; place line flowers first (1)", 1), ("Add mass and filler flowers and foliage, check from all sides, top up water (1)", 1)],
     "Cut and condition the stems, soak the foam block in water and fit it in the container below the rim. Place the tallest line stems first to set the outline, then the main (mass) flowers around the focal area, and finally the fillers and foliage; turn the arrangement to check the shape from all sides and keep it topped up with clean water.")]),
sq(13, "A grower is planning a polyhouse (greenhouse) for cut flowers at an altitude where winters are cold.", [
    ("List the advantages of protected cultivation for flower production.", 2.5,
     [("Year-round production and protection from frost, rain and hail (1)", 1), ("Better quality and yield, control of temperature, humidity and pests (1)", 1), ("Efficient use of water and inputs; higher income per unit area (0.5)", 0.5)],
     "A polyhouse protects the crop from frost, heavy rain, wind and hail, allows production in the off season and all year round, gives better quality stems and higher yield, makes it easier to control temperature, humidity and pests, saves water with drip irrigation, and gives higher income from a small area."),
    ("State four design or management points for a polyhouse in a cold hilly area.", 2.5,
     [("Orientation and slope to capture winter sun; strong frame for wind/ snow (0.75)", 0.75), ("UV-stabilised polyethylene sheet, double layer for insulation (0.75)", 0.75), ("Ventilation (side/ roof vents) to avoid overheating and disease (0.5)", 0.5), ("Drip irrigation, beds, hygiene/ pest monitoring (0.5)", 0.5)],
     "Place the polyhouse on well-drained, sunny land with the ridge oriented to take the most winter sun, use a strong frame that can bear wind and snow load, cover it with UV-stabilised polythene (double layer or thermal screen in winter), provide roof and side vents for cooling and to reduce humidity and fungal disease, and install drip irrigation, raised beds, footbaths and regular monitoring of pests.")]),
sq(14, "Trees are to be planted along the streets of a town.", [
    ("State the qualities of a good street tree.", 3,
     [("Suitable to the local climate and altitude, preferably native or well-adapted (1)", 1), ("Strong wood, non-messy fruit, non-invasive roots, no thorns or poisonous parts (1)", 1), ("Attractive form, flowers or foliage, shade; tolerant of pollution and compact soil; moderate height under power lines (1)", 1)],
     "A street tree should be suited to the local climate and altitude (native or well adapted), be hardy against pollution, compacted soil and dry spells, have strong wood that does not break easily, roots that do not damage pavements and drains, no thorns, heavy messy fruit or poisonous parts, a pleasing shape with flowers or colourful foliage, and a height and spread that fit below overhead cables."),
    ("Calculate the number of trees needed for both sides of a 450 m road at 6 m spacing, and state the minimum care in the first year.", 2,
     [("Per side = 450/6 + 1 = 76; both sides = 152 trees (1)", 1), ("Staking/ tree guards, watering in dry spells, mulching, weeding, replacing dead plants (1)", 1)],
     "Trees per side = 450 / 6 + 1 = 76, so both sides need 152 trees (plus a few extra for replacement). In the first year protect each sapling with a stake and guard, water it in dry spells, mulch and weed around it, and replace those that die.")]),
sq(15, "The first step of any landscape project is the site analysis.", [
    ("List four site factors recorded in a site analysis.", 2.5,
     [("Topography/ slope, soil, drainage (0.75)", 0.75), ("Climate: sun, shade, wind, rainfall (0.75)", 0.75), ("Existing vegetation, buildings, utilities, access (0.5)", 0.5), ("Views, users' needs and legal restrictions (0.5)", 0.5)],
     "A survey records the size and shape of the site, its slope and drainage, the soil type and pH, the sun and shade pattern, wind direction and rainfall, existing trees and structures worth keeping, underground and overhead services, access points and views, and the needs of the users and any regulations."),
    ("Name the stages from site analysis to the finished landscape.", 2.5,
     [("Concept/ master plan and detailed design with plant schedule (1)", 1), ("Cost estimate and approval, tender/ work (0.75)", 0.75), ("Construction: levelling, hard landscape, soil, planting; then maintenance (0.75)", 0.75)],
     "After the site analysis the designer prepares a concept (bubble diagram) and master plan, and then the detailed drawings with the plant list and quantities; a cost estimate is prepared and approved; the work follows in order: setting out, earthwork and drainage, hard landscape (paths, walls, steps), soil preparation, planting and finishing, and then a maintenance schedule.")]),
sq(16, "Hard landscape elements in a hilly town park.", [
    ("Name four hard landscape elements and the purpose of each.", 2.5,
     [("Paths/ steps - movement and access (0.625)", 0.625), ("Retaining wall - hold soil on slopes, make terraces (0.625)", 0.625), ("Drains/ swales - carry rainwater safely (0.625)", 0.625), ("Seating, railings, lighting, signs - comfort, safety, information (0.625)", 0.625)],
     "Paths and steps provide safe movement and connect different parts of the park; retaining walls hold up the soil on slopes and create flat terraces; drains and swales collect and carry rainwater so that the soil is not eroded; seats, railings, lights and signs give comfort, safety and information."),
    ("Explain how a stone retaining wall of 1.2 m height should be built to stay stable.", 2.5,
     [("Firm foundation below the surface, batter (leaning back), larger stones at bottom, bonded joints (1.25)", 1.25), ("Drainage behind the wall: weep holes, gravel backfill, so water pressure is not built up (1.25)", 1.25)],
     "Dig a firm foundation trench below the surface level, lay the largest stones at the base and slope the wall slightly backwards (batter), bonding the stones so that the joints do not line up. Backfill behind the wall with gravel and provide weep holes or a drain pipe, so that water does not build up pressure behind the wall and push it over.")]),
sq(17, "A park uses irrigation to keep its plants healthy.", [
    ("Compare drip and sprinkler irrigation.", 3,
     [("Drip: water drop by drop to the root zone, saves 40-60 % water, suited to beds, shrubs, containers, clogging if water unfiltered (1.5)", 1.5), ("Sprinkler: spray like rain, suits lawns and large flat areas, loses water by wind/ evaporation (1.5)", 1.5)],
     "Drip irrigation delivers water slowly through emitters directly to the root zone of plants, so there is little loss by evaporation or runoff and it uses much less water; it suits flower beds, shrubs, trees and containers, but needs filtered water to avoid clogging. Sprinklers spray the water in the air like rain and are used for lawns and large open areas; they cover a wide area quickly, but water is lost to wind and evaporation and the leaves stay wet, which can encourage disease."),
    ("A drip system serves 100 plants, each with an emitter of 2 litres per hour, running 1.5 hours. How much water is used in one irrigation?", 2,
     [("Water per plant = 2 x 1.5 = 3 litres (1)", 1), ("Total = 100 x 3 = 300 litres (1)", 1)],
     "Each plant gets 2 L/h x 1.5 h = 3 litres, so the total is 100 x 3 = 300 litres per irrigation.")]),
sq(18, "Rainwater harvesting for the watering of a garden.", [
    ("A roof of 80 square metres receives 1200 mm of rain a year. With a runoff coefficient of 0.8, calculate the volume that can be collected in a year.", 3,
     [("Volume = area x rainfall x coefficient (1)", 1), ("= 80 x 1.2 x 0.8 = 76.8 m3 (1)", 1), ("= 76,800 litres (1)", 1)],
     "Volume = roof area x rainfall x runoff coefficient = 80 m2 x 1.2 m x 0.8 = 76.8 m3, which is 76,800 litres a year (before losses in the first flush and overflow)."),
    ("Name the main parts of a simple roof rainwater system and one use of the stored water in a park.", 2,
     [("Roof catchment, gutters, down pipe with filter/ first-flush diverter, storage tank with overflow (1.5)", 1.5), ("Use: irrigation of nursery, beds and lawn in the dry season (0.5)", 0.5)],
     "A roof catchment, gutters, a downpipe with a screen and first-flush diverter to take the dirty first water, a covered storage tank with an overflow and tap. The stored water can be used for watering the nursery, flower beds and lawns in the dry months.")]),
# ------------------------------------------------------------ short answers 19-36
sq(19, "Soil testing before planting a new garden.", [
    ("Describe how a soil sample is collected for testing.", 2,
     [("Take 8-10 small samples at 15-20 cm depth from different spots (zig-zag), remove surface litter (1)", 1), ("Mix, quarter to about half kg, label and send to the laboratory (1)", 1)],
     "Walk across the site in a zig-zag pattern and, after clearing surface litter, take eight to ten small samples from the depth of the roots (about 15 to 20 cm) with a spade or auger. Mix them well in a clean bucket, reduce the mixture by quartering to about half a kilogram, label it with the site and date and send it to a soil laboratory."),
    ("A soil has a pH of 5.0. State its effect on plants and one way to correct it, and one way to correct a soil with pH 8.5.", 3,
     [("pH 5.0 is acidic: nutrients like phosphorus, calcium unavailable, aluminium toxic (1)", 1), ("Correct acidity with lime/ dolomite/ wood ash and compost (1)", 1), ("Correct alkalinity with sulphur/ gypsum/ organic matter (1)", 1)],
     "A pH of 5.0 is acidic; phosphorus, calcium and magnesium become less available and aluminium or manganese may be toxic, so many flowers grow poorly. It is corrected by applying agricultural lime or dolomite (and organic matter) in the amount recommended by the laboratory. A pH of 8.5 is alkaline and is corrected by adding elemental sulphur, gypsum and plenty of organic matter.")]),
sq(20, "Fertilisers for ornamental plants.", [
    ("What do N, P and K in an NPK fertiliser do for a plant?", 2,
     [("N - leafy green growth (0.7)", 0.7), ("P - roots and flowering (0.6)", 0.6), ("K - flower and stem quality, disease and drought resistance (0.7)", 0.7)],
     "Nitrogen promotes leaf and stem growth and green colour, phosphorus encourages root development, flowering and seed setting, and potassium improves the quality of flowers and fruits, strengthens stems and increases resistance to disease and dry spells."),
    ("A flower bed of 50 square metres needs 10 g of nitrogen per square metre. How much urea (46 % N) is required?", 3,
     [("Total N = 50 x 10 = 500 g (1)", 1), ("Urea = 500/0.46 (2)", 1), ("= 1087 g, about 1.1 kg (1)", 1)],
     "Total nitrogen = 50 x 10 = 500 g. Urea contains 46 percent N, so urea needed = 500 / 0.46 = 1087 g, about 1.1 kg, applied in two or three split doses rather than all at once.")]),
sq(21, "A Dzongkhag nursery must choose flowers and shrubs for different altitudes.", [
    ("Why is altitude important when choosing ornamental plants for beautification?", 2.5,
     [("Temperature falls with altitude, frost and short growing season at high places (1.25)", 1.25), ("Plants have adapted ranges: subtropical plants fail in the cold, temperate ones struggle in the heat (1.25)", 1.25)],
     "Temperature falls as altitude rises, so higher places have more frost and a shorter growing season, while the lowlands are warm and humid. Each species is adapted to a range of conditions: subtropical ornamentals such as bougainvillea grow well in the warm south but are damaged by frost, whereas cool-climate plants such as primulas and many roses do better in the temperate zone."),
    ("Name three plants for the cool temperate zone and three for the warm subtropical zone.", 2.5,
     [("Cool: rhododendron, primula, magnolia, hydrangea, rose, cherry, pansy etc. (any three) (1.25)", 1.25), ("Warm: bougainvillea, hibiscus, canna, frangipani (Plumeria), orchids, poinsettia etc. (any three) (1.25)", 1.25)],
     "Cool temperate: rhododendron, primula, magnolia, hydrangea, roses, pansy and ornamental cherry. Warm subtropical: bougainvillea, hibiscus, canna, frangipani, poinsettia and many tropical orchids. The final list should be tested locally because microclimates differ.")]),
sq(22, "Bhutan's flora is an asset for beautification.", [
    ("Name the national flower and the national tree of Bhutan and one place where they grow naturally or are widely seen.", 2,
     [("National flower: Himalayan blue poppy (1)", 1), ("National tree: cypress (Himalayan cypress), often seen around dzongs/ lhakhangs and at mid altitudes; blue poppy grows in high alpine meadows (1)", 1)],
     "The Himalayan blue poppy is the national flower; it grows in rocky alpine meadows at high altitude. The cypress (Himalayan cypress) is the national tree; it is common at mid altitudes and is often planted around dzongs and lhakhangs."),
    ("Explain why native species should be used in public landscaping.", 3,
     [("Adapted to climate/ soil, need less water, fertiliser and care (1)", 1), ("Support local insects, birds and biodiversity, avoid invasive species (1)", 1), ("Express national identity and culture, lower cost (1)", 1)],
     "Native species are adapted to the local climate, soil and pests, so they survive with less water, fertiliser and care. They support local pollinators, birds and other wildlife and avoid the risk of introducing invasive plants, and they express the local identity and cultural character of the place while lowering the cost of maintenance.")], issues=[S_SYM]),
sq(23, "Rhododendrons are an important group of ornamental plants.", [
    ("Describe the habitat and soil needs of rhododendrons.", 2.5,
     [("Cool moist places, partial shade/ forest edge, high humidity (1.25)", 1.25), ("Acidic (pH 4.5-6), humus-rich, well-drained soil; shallow roots, mulch (1.25)", 1.25)],
     "Rhododendrons prefer cool, humid places with filtered light, such as forest edges and slopes at mid and high altitudes. They need acid soil (about pH 4.5 to 6), rich in humus and well drained but moist, with a shallow root system that must not dry out, so they are mulched with leaf mould."),
    ("Give two ways in which rhododendrons can be used in landscaping and two ways to propagate them.", 2.5,
     [("Uses: spring colour in woodland/ shrub borders, screen/ background, large pots, along roads at suitable altitudes (1.25)", 1.25), ("Propagation: seed (slow), semi-hardwood cuttings in summer, layering (1.25)", 1.25)],
     "They are used for spring flowering in shrub borders and woodland gardens, for informal screens and as background planting in parks at suitable altitudes. They are propagated from seed (slow, with variable plants), from semi-hardwood cuttings taken in summer, or by layering.")]),
sq(24, "Invasive alien weeds spoil parks and roadsides.", [
    ("Why are invasive plants a problem in landscaping?", 2,
     [("Spread fast, crowd out native plants and reduce biodiversity (1)", 1), ("Costly to control; some harm health/ livestock or block drains (1)", 1)],
     "Invasive plants grow and spread rapidly, crowd out the native and planted species, reduce biodiversity and change the habitat. They are costly to remove and some, such as Parthenium, cause allergies and others are poisonous to livestock."),
    ("Describe an integrated control programme for an invasive weed in a park.", 3,
     [("Identification and mapping; remove before seeding, whole plant with roots (1)", 1), ("Mulching, dense planting of desirable cover, mowing; careful disposal (burn/ bury not compost seeds) (1)", 1), ("Repeat monitoring; awareness; do not plant invasive ornamentals (1)", 1)],
     "Identify and map the infested areas, and remove the plants by hand with the roots before they set seed, using gloves where they cause allergy. Cover the cleared ground with mulch and plant a dense cover of desirable plants so that weeds cannot return; dispose of seed-bearing material by burning or deep burial rather than composting. Monitor and repeat the removal every season, inform the public, and never plant ornamental species known to be invasive.")]),
sq(25, "Roof and vertical gardens in towns.", [
    ("State the benefits of green roofs and green walls.", 2.5,
     [("Insulation: cooler buildings in summer/ lower energy use (0.75)", 0.75), ("Rainwater retention, reduced runoff, cleaner air, noise reduction (1)", 1), ("Beauty, space for food/ flowers, biodiversity, longer roof life (0.75)", 0.75)],
     "A planted roof insulates the building, keeping it cooler in summer and warmer in winter, and so saves energy; it holds rainwater and slows runoff, filters dust, reduces noise, creates a place for plants, birds and insects, makes the town greener and protects the roof membrane from sun, so it lasts longer."),
    ("State four technical points that must be considered before building a roof garden.", 2.5,
     [("Load-bearing capacity of the roof structure (0.75)", 0.75), ("Waterproofing and root barrier (0.75)", 0.75), ("Drainage layer, light growing medium (0.5)", 0.5), ("Irrigation, access and safety railing, wind exposure (0.5)", 0.5)],
     "An engineer must confirm that the roof can carry the added weight of wet soil, plants and people; a good waterproof membrane and a root barrier are required; a drainage layer and a light growing medium are placed above it; and irrigation, safe access, railings and wind protection for plants must be arranged.")]),
sq(26, "A thromde park is maintained by a small team of gardeners.", [
    ("Prepare a monthly maintenance schedule listing five regular operations.", 3,
     [("Mowing, edging of lawns (0.6)", 0.6), ("Watering and mulching as needed (0.6)", 0.6), ("Weeding, pruning and removal of dead flowers (0.6)", 0.6), ("Fertilising and pest/ disease checks (0.6)", 0.6), ("Cleaning of paths, drains, bins, benches and checking safety of equipment (0.6)", 0.6)],
     "Weekly or fortnightly: mow and edge the lawns; water the beds at the right times and mulch them; weed, deadhead flowers and prune lightly; check for pests and diseases; sweep the paths, clear the drains, empty the bins and check the benches, lights and play equipment for safety. Each month: feed the plants according to the plan and replace dead plants. A register records who did what."),
    ("How can volunteers and schools assist in the maintenance, and what safeguards are needed?", 2,
     [("Adopt-a-bed/ planting and clean-up days, school clubs, community groups, sponsorship (1)", 1), ("Training, supervision, tools and safety equipment, clear tasks, recognition (1)", 1)],
     "Schools, clubs, offices and businesses can adopt a flower bed or a section of the park, join planting days and clean-up campaigns, and sponsor plants. They need training and supervision by the staff, proper tools and gloves, simple instructions about what they may do, and recognition for their contribution.")]),
sq(27, "A neighbourhood wants a campaign to keep its streets clean and green.", [
    ("List five elements of a community beautification campaign.", 3,
     [("Awareness through meetings, schools, media (0.6)", 0.6), ("Clean-up drives and waste segregation (0.6)", 0.6), ("Planting of trees/ flowers by households (0.6)", 0.6), ("Competition and awards for the best street/ home (0.6)", 0.6), ("Partnership with local government, volunteers; monitoring (0.6)", 0.6)],
     "Raise awareness through community meetings, schools, religious institutions and the media; organise regular clean-up drives and teach waste segregation; encourage each household to plant and care for flowers or trees in front of its home; hold a competition with awards for the cleanest and greenest street; and work with the thromde or gewog, volunteers and businesses, with monitoring of progress."),
    ("State two difficulties such a campaign may face and how to overcome them.", 2,
     [("Loss of interest after the first events: regular follow-up, rewards, leaders (1)", 1), ("Lack of funds/ materials/ space: partnerships, sponsors, local materials, composting (1)", 1)],
     "Interest falls after the first event: keep a regular calendar of events, give small rewards and appoint local leaders. Funds and materials are limited: seek sponsors, use local materials and plants raised in the community nursery, and let the households contribute labour.")]),
sq(28, "Bhutan's Constitution requires forest cover to be kept for all time.", [
    ("State the constitutional provision on forest cover.", 2,
     [("Article 5: a minimum of 60 % of the total land of Bhutan shall be maintained under forest cover for all time (2)", 2)],
     "Article 5 of the Constitution of the Kingdom of Bhutan states that a minimum of sixty percent of Bhutan's total land shall be maintained under forest cover for all time."),
    ("Explain how urban greening by a Beautification Officer supports this national commitment.", 3,
     [("Increases green cover in towns: street trees, parks, green belts; native species (1)", 1), ("Environmental benefits: cooler microclimate, cleaner air, soil and water protection, habitat (1)", 1), ("Awareness and culture of care for nature, tree-planting campaigns (1)", 1)],
     "Town parks, street trees and green belts add green cover where people live, so the national commitment is also felt in daily life. Native trees give shade, cool the microclimate, filter dust, protect slopes and stream banks from erosion and provide habitat for birds. Tree-planting campaigns with schools and communities build a culture of caring for nature, which supports the protection of forests in the countryside.")], issues=[S_CON]),
sq(29, "Gardens can support pollinators and wildlife.", [
    ("What is a pollinator-friendly garden?", 2,
     [("A garden with continuous flowers through seasons, nectar/ pollen sources, shelter and water (1)", 1), ("Little or no pesticide, native flowers (1)", 1)],
     "It is a garden that provides flowers rich in nectar and pollen in every season, together with shelter (hedges, logs, undisturbed corners) and a source of water, and avoids harmful pesticides so that bees, butterflies and other pollinators can live and feed."),
    ("State three practices that help pollinators and the reason for each.", 3,
     [("Plant a variety of single-flowered native species with different bloom times - continuous food (1)", 1), ("Avoid or limit spraying, use spray in the evening - protect bees (1)", 1), ("Leave some bare soil, dead stems and water dish - nesting and drinking places (1)", 1)],
     "Plant a mix of simple, single-flowered native plants that bloom in different months, so there is always food; avoid spraying insecticides, or spray only in the evening when bees are not active; leave small patches of bare ground, dead stems and a shallow water dish with stones, which provide nesting sites and drinking water.")]),
sq(30, "Green waste from parks and pruning.", [
    ("List four ways of managing the green waste of a park.", 2.5,
     [("Composting leaves and grass (0.75)", 0.75), ("Mulching with chipped branches (0.75)", 0.75), ("Leaf mould, vermicompost (0.5)", 0.5), ("Firewood/ craft uses of large wood; not burning in the open (0.5)", 0.5)],
     "Compost soft waste such as leaves, grass and flowers; chip pruned branches for mulch; make leaf mould from fallen leaves; use the large wood for firewood or craft; and avoid open burning, which pollutes the air and wastes nutrients."),
    ("State the advantages of mulching.", 2.5,
     [("Conserves soil moisture, reduces watering (1)", 1), ("Suppresses weeds, keeps the soil cool and prevents erosion (1)", 1), ("Adds organic matter as it decays (0.5)", 0.5)],
     "A layer of mulch reduces evaporation, so less watering is needed; suppresses weeds; keeps the soil temperature even and protects it from the impact of heavy rain; and, as it decays, adds organic matter and nutrients to the soil.")]),
sq(31, "Lighting and furniture in a public garden.", [
    ("State four points to consider when choosing outdoor lighting for a park.", 2.5,
     [("Safety and visibility of paths, steps and entrances (0.75)", 0.75), ("Energy efficiency: LED, solar (0.75)", 0.75), ("Avoid glare and light pollution; protect wildlife and night sky (0.5)", 0.5), ("Weatherproof, vandal resistant, easy maintenance (0.5)", 0.5)],
     "Lighting should make paths, steps and entrances safe and visible; it should be energy efficient (LED or solar); it should be shielded and directed downwards to avoid glare and light pollution for nearby homes and wildlife; and the fittings must be weatherproof, strong against vandalism and simple to maintain."),
    ("Mention four items of street furniture and the design considerations for them.", 2.5,
     [("Benches, bins, signs, shelters, drinking water points (any four) (1.5)", 1.5), ("Durable local materials, comfortable and accessible for all including the elderly and disabled, harmonise with local architecture, good location (1)", 1)],
     "Benches, litter bins, information signs, shelters and drinking-water points are typical. They should be made of durable, weather-resistant materials (local wood or stone where suitable), be comfortable and reachable for all users including children, the elderly and persons with disabilities, fit with the local architectural style and be placed where they are used but do not block movement.")]),
sq(32, "Maintaining safety in a plant nursery.", [
    ("List four safety measures for nursery workers when using pesticides and tools.", 3,
     [("Wear PPE: gloves, mask, boots, long clothes (0.75)", 0.75), ("Read the label, correct dose, do not mix or eat/ drink while spraying (0.75)", 0.75), ("Store chemicals locked, away from children and food (0.75)", 0.75), ("Sharp tools handled with care; wash hands/ first-aid kit (0.75)", 0.75)],
     "Wear gloves, a mask, boots and long clothes when spraying; read and follow the label (dose, waiting period), never mix chemicals carelessly or eat or smoke during work; store pesticides in a locked, labelled place away from children, food and water; keep cutting tools sharp, carry and store them safely; wash hands and have a first-aid kit available."),
    ("Name two records that a nursery should keep.", 2,
     [("Stock/ sales register of plants, seeds and inputs (1)", 1), ("Work and spray record, production plan and costs (1)", 1)],
     "A stock and sales register for plants, seeds, fertilisers and chemicals, and a work record showing sowing and propagation dates, sprays applied, plants produced and costs, which helps planning and shows the income of the nursery.")]),
sq(33, "Colour in the garden.", [
    ("Explain the terms complementary, analogous and monochromatic colour schemes with one planting example each.", 3,
     [("Complementary: opposite on colour wheel, e.g. purple and yellow, high contrast (1)", 1), ("Analogous: neighbours on the wheel, e.g. yellow, orange, red, harmonious (1)", 1), ("Monochromatic: shades of one colour, e.g. all white garden, restful (1)", 1)],
     "A complementary scheme uses colours opposite each other on the colour wheel, such as purple and yellow (for example salvia with marigold), giving strong contrast. An analogous scheme uses neighbours on the wheel, such as yellow, orange and red (calendula, marigold and zinnia), giving harmony. A monochromatic scheme uses tints and shades of one colour, for example an all-white bed, which is calm and elegant."),
    ("Where would you use white or pale flowers and where warm colours?", 2,
     [("White/ pale: evening areas, shady places, to brighten and calm (1)", 1), ("Warm colours: near entrances/ focal points, make spaces look closer, lively (1)", 1)],
     "White and pale flowers show up at dusk and light up shady corners, so are suited to evening seating areas and calm spaces. Warm colours (red, orange, yellow) catch the eye and look closer, so they are used at entrances and focal points where liveliness is wanted.")]),
sq(34, "Healing and accessible gardens.", [
    ("What is a therapeutic (healing) garden and who benefits from it?", 2,
     [("Garden designed to improve physical and mental well-being through plants, sensory experience, quiet places (1)", 1), ("Users: patients, elderly, children, people with disabilities, stressed people (1)", 1)],
     "A therapeutic garden is a space designed to promote healing and well-being through contact with plants, fragrance, colour, sound of water, touch and quiet seating. Patients in hospitals, the elderly, children, persons with disabilities and anyone stressed benefit from it."),
    ("State four design features that make a garden accessible to wheelchair users.", 3,
     [("Wide, firm, non-slip paths (at least about 1.2 m) (0.75)", 0.75), ("Gentle ramps instead of steps, handrails (0.75)", 0.75), ("Raised beds at reachable height, seating/ resting points (0.75)", 0.75), ("Clear signs, no obstacles, accessible toilets/ parking (0.75)", 0.75)],
     "Paths should be wide (at least about 1.2 m), firm and non-slip; ramps with gentle slopes and handrails replace steps; raised beds at a reachable height and resting places along the route help; signs must be clear, the route free of obstacles, and parking and toilets accessible.")]),
sq(35, "Seasonal planning of flower beds for a town centre.", [
    ("Why should the planting in a public flower bed be planned by season?", 2,
     [("To have colour in every season; correct sowing/ planting time for each species (1)", 1), ("Avoid empty beds, plan labour and seedlings (1)", 1)],
     "Different plants flower in different seasons and must be sown at the right time. A seasonal plan gives continuous colour through the year, avoids bare beds between crops, and lets the nursery raise the right number of seedlings in time and organise labour."),
    ("Name three flowers for each of summer and winter for the mid hills (with one reason for each choice).", 3,
     [("Summer, e.g. marigold, zinnia, petunia, cosmos, salvia - heat and rain tolerance (1.5)", 1.5), ("Winter/ early spring, e.g. pansy, calendula, snapdragon, sweet pea, primula - cool-season tolerance (1.5)", 1.5)],
     "Summer: marigold, zinnia and cosmos tolerate warmth and rain and give abundant colour. Winter and early spring: pansy, calendula and snapdragon are cool-season flowers that keep blooming in light frost. Any suitable alternatives are accepted, as long as they fit the local altitude.")]),
sq(36, "The design of a small entrance garden for a government office.", [
    ("List the design considerations for such a garden.", 2.5,
     [("Welcoming approach, clear entrance and circulation, focal point (1)", 1), ("Simple layout, low maintenance, native/ hardy plants (0.75)", 0.75), ("Safety: no hiding places or obstructed views; parking and accessibility (0.75)", 0.75)],
     "The design should give a welcoming, clear approach with a focal point, such as a specimen tree or sculpture, at the entrance; keep the layout simple with hardy native plants so maintenance is low; and be safe, with clear views and unobstructed access for all, including persons with disabilities, and not interfere with parking or fire access."),
    ("Suggest a plant list of one tree, two shrubs, two seasonal flowers and one groundcover for a cool temperate location, with the role of each.", 2.5,
     [("Tree: e.g. magnolia/ ornamental cherry - shade/ spring bloom/ focal (0.5)", 0.5), ("Shrubs: e.g. hydrangea, camellia - structure, flowers (0.5)", 0.5), ("Seasonal flowers: e.g. pansy, calendula - colour (0.5)", 0.5), ("Groundcover: e.g. creeping thyme/ dwarf juniper - weed control (0.5)", 0.5), ("Roles properly explained and suit the climate (0.5)", 0.5)],
     "Tree: magnolia or ornamental cherry for spring blossom and shade. Shrubs: hydrangea and camellia for summer and winter-spring flowers and permanent structure. Seasonal flowers: pansy and calendula for colour that can be replaced twice a year. Groundcover: creeping thyme or dwarf juniper to cover soil, suppress weeds and reduce maintenance. Any suitable hardy species for the altitude are acceptable.")]),
# ------------------------------------------------------------ case studies (15 + 20 + 15 marks each)
C1 = """Case I: Beautifying the Entrance of a Town
The main entrance of a growing Dzongkhag town is a busy roundabout and a 400 m approach road. At present it has bare slopes, a few dying ornamental plants, scattered litter, uneven footpaths and large advertising boards. Visitors form their first impression of the town here. The Dzongkhag has a small budget and one Beautification Officer with a team of six gardeners."""
Q += case_new(GROUP_TAG, 1, T, C1, items=[
    ("1. What principles and elements of landscape design would you apply in redesigning the entrance of the town?", 15,
     [("Unity, harmony and a clear theme (local identity, simple palette)", 3), ("Focal point and balance at the roundabout, scale suited to fast-moving viewers (bold masses, large simple groups)", 3), ("Colour, texture, form and seasonal interest; rhythm by repetition along the road", 3), ("Safety and function: sight lines for drivers, no obstruction, pedestrians, drainage", 3), ("Low maintenance, native and hardy plants, cost control", 3)],
     """The design should have one clear theme that reflects the town and the Dzongkhag, for example local flowers, stone and traditional motifs, giving unity and harmony. Because the road is seen from a moving vehicle, plants and features must be bold and in large simple groups, in a proportion to the roundabout. At the centre of the roundabout a focal point such as a specimen tree, a bed in a bold pattern or a landmark feature gives emphasis; the beds are balanced around it. Rhythm is created by repeating the same tree or shrub at equal intervals along the approach road, and contrast in colour, form and leaf texture adds interest, with a plan of seasonal flowers so that colour continues all year.
Function and safety come first: low plants (below about 0.75 m) near the junction so drivers can see traffic and pedestrians, no thorny or breakable species in front of the footpath, proper drainage and safe crossings. With a small budget, hardy native or well-adapted plants, mulch and drip irrigation keep maintenance low."""),
    ("2. Prepare a plan for the work, covering the main stages, resources, a time schedule and the way you would involve the public and other agencies.", 20,
     [("Stages: survey and design, approval, clearing and litter removal, soil and drainage work, hard landscape (footpath, kerbs, edging), planting, irrigation, signboards control", 6), ("Resources: budget estimate, plants from the Dzongkhag nursery, labour, tools, water supply; phasing to match the budget", 5), ("Time schedule: planting at the right season (spring/ start of rains), phases of 3-6 months", 4), ("Involvement: thromde/ municipality, roads and electricity agencies, schools, shops, volunteers and sponsors, awareness campaign", 5)],
     """Stages. 1) Survey the site, draw the existing situation and prepare the design and cost estimate; show it to the Dzongkhag administration and other agencies for approval. 2) Clear the site of litter and dead plants and remove or relocate the most obtrusive advertising boards in agreement with the owners. 3) Repair the drains, level the slopes, prepare the soil with compost and set out the beds. 4) Do the hard work: footpath repair, kerbs, edging and retaining walls where the slope is steep. 5) Plant trees first, then shrubs and groundcover, then seasonal flowers; mulch each bed. 6) Install a drip or hose-point irrigation, and finally, finishing and signs.
Resources. Estimate the quantities of plants, soil, compost, stone and labour; use plants from the Dzongkhag's own nursery to save money, and divide the work into phases (the roundabout first, then the road in two sections) so the budget is spent in steps.
Schedule. Prepare the design and approvals in the dry season and plant at the start of the rains or in spring when plants establish easily; one phase is expected to take three to six months, with a plan for maintenance.
Participation. Work with the thromde or town authority, the roads, water and electricity agencies (to coordinate cables and drains), shopkeepers and the school. Invite schools, youth clubs and businesses to adopt beds, sponsor plants and join the planting day, and use local media for awareness."""),
    ("3. After the work is complete, how will you maintain the entrance and prevent it from deteriorating?", 15,
     [("Maintenance schedule: watering, weeding, pruning, replacing plants, fertilising, mowing, litter", 5), ("Responsibilities and budget: named staff, annual budget, tools and water", 4), ("Community: adopt-a-bed, penalties/ rules on dumping and advertising, awareness", 3), ("Monitoring and improvement: inspection checklist, photographs, replacing failures, seasonal changes", 3)],
     """Prepare a written maintenance calendar: regular watering in the dry months, weeding and mulching, pruning of shrubs and hedges, deadheading flowers, mowing, feeding twice a year, replacing dead plants from the nursery each season and cleaning litter and drains every week. Name the gardeners responsible for each section and keep an annual budget for plants, water, tools and transport.
Reduce damage by working with the community: businesses and schools adopt a bed, signs ask people not to dump waste or walk on beds, and the town rules on advertising and littering are enforced. Awareness through the media and the school clubs builds pride.
Monitor the area with a simple monthly inspection checklist and photographs, record failures, and use the lessons to change the plants and the schedule, introducing new seasonal displays to keep the area interesting."""),
])

C2 = """Case II: A Neglected Riverside Park
A thromde owns a 1.2-hectare riverside strip that was once a popular park. It now has overgrown weeds, a damaged footpath, broken benches, bare soil that erodes during the monsoon, and waste dumped by the river. Residents want it restored as a safe family space, but the thromde has limited funds and wishes the community to share responsibility."""
Q += case_new(GROUP_TAG, 2, T, C2, items=[
    ("1. Identify the main problems of the park and the principles you would follow in its restoration.", 15,
     [("Problems: erosion, drainage, weeds, litter, broken furniture, unsafe/ no lighting, no maintenance", 5), ("Principles: safety, accessibility for all, nature-based protection of the river bank, native species, low maintenance", 5), ("Participation and ownership: involve users in planning; clear management", 3), ("Cost-effectiveness and phasing", 2)],
     """The problems are soil erosion on the bank during the monsoon, poor drainage and a damaged footpath, overgrown weeds and dumped waste, broken seating, probably poor lighting, and no regular maintenance or ownership.
The restoration should follow these principles: (1) safety and accessibility - safe paths, railings near the water and ramps for the elderly, children and people with disabilities; (2) nature-based protection - stabilise the bank with deep-rooted native grasses, shrubs and trees (and stone walls or gabions only where needed), and leave a vegetated buffer along the river that filters runoff; (3) native, hardy and low-maintenance planting; (4) community participation, because people who help to plan a park look after it; and (5) cost-effectiveness, using phased work and local materials."""),
    ("2. Prepare a concept design for the park: zones, planting, structures and facilities, with reasons.", 20,
     [("Zoning: entrance, play area, seating/ picnic, quiet/ contemplation, walking loop, river buffer", 5), ("Planting: trees for shade, bank-stabilising grasses/ shrubs, flowers at the entrance, native species", 5), ("Structures: path of permeable material, retaining/ gabion, seating, bins, lights, toilets and signs", 5), ("Drainage and water: swales, rain gardens, safe viewing point, no pollution to the river", 5)],
     """Zones. An attractive entrance with flower beds and an information board; a children's play area close to the entrance where it can be watched; picnic and seating areas under shade trees; a quiet corner for older people and reflection; a walking loop of about 600 m along the river; and an undisturbed vegetated buffer next to the water.
Planting. Large shade trees (selected for the local altitude) near the seating, bank-stabilising grasses, bamboo or willows, and shrubs along the water edge for their roots; colourful seasonal and perennial flowers at the entrance; all species should be native or well adapted, and no invasive plants.
Structures. A path of compacted gravel or stone with edging (permeable to rainwater), stone or gabion walls on the steepest eroded parts, benches, waste bins with a collection system, solar LED lights, a small toilet block and clear signs, including those that discourage dumping.
Water management. Grassed swales and a rain garden collect and slow the rainwater before it reaches the river, preventing erosion and pollution; a safe viewing platform with railings gives access to the river without damaging the bank."""),
    ("3. Explain how the thromde can organise the management of the park together with the community after the restoration.", 15,
     [("Park committee/ friends of the park with residents, schools and businesses; roles", 4), ("Maintenance duties, volunteer days, user rules and enforcement", 4), ("Funds: small fees/ events, sponsorship, thromde budget", 4), ("Monitoring and communication", 3)],
     """Form a park committee with residents, school representatives, shopkeepers and the thromde staff, which draws up a simple management plan and rules (no dumping, no damage to plants, clean-up of pet waste). Gardeners of the thromde do the technical work such as pruning, irrigation and repair, while volunteers join monthly clean-up and planting days, and schools adopt sections of the park.
To raise money, the committee can organise small events and markets, collect a modest fee for events, find business sponsors in return for recognition on the signboards, and supplement the thromde's annual budget. Regular inspections, a complaint box or hotline, a notice board with the activities and yearly review meetings keep everyone informed and the park in good condition."""),
])

C3 = """Case III: Greening a School Campus
A higher secondary school with 900 students has a barren campus: bare earth in the front yard, a few neglected flower pots, a steep slope behind the hostel where soil washes down after the rains, and no garden activities. The principal wants the campus to be green and clean and also to give students practical learning about plants. The school has a small plot beside the kitchen, a tap with limited water and a Scouts/ Eco Club."""
Q += case_new(GROUP_TAG, 3, T, C3, items=[
    ("1. Propose a landscape plan for the campus that includes the front yard, the slope and the learning areas.", 15,
     [("Front yard: welcoming entrance planting, lawn/ assembly area, shade trees, flower beds with school colours", 4), ("Slope: stabilise with terraces/ retaining walls, grass, shrubs, trees; drainage channels", 4), ("Learning areas: nursery, vegetable/ herb garden, composting, labelled plants, outdoor classroom, sitting areas", 5), ("Selection of suitable, safe plants; pathway and safety for students", 2)],
     """Front yard: plant shade trees at the edges and a flower bed with seasonal flowers at the gate, keep a lawn or open space for assembly and sports, and add a few labelled specimen trees. Avoid thorny or poisonous plants where students play.
The slope behind the hostel: stop the erosion by shaping simple terraces with low stone or bamboo retaining walls, planting deep-rooted grasses, shrubs and trees on the slope, and cutting a stone-lined drain along the top and bottom to carry rainwater safely.
Learning areas: set up a small school nursery for raising seedlings, a kitchen garden or herb bed on the plot near the kitchen (vegetables for the school meal), a compost pit for kitchen and garden waste, an outdoor classroom with seats under trees and name tags with the common and scientific names of the plants. Paths connect all areas, and plants are chosen to be safe, hardy and suited to the climate."""),
    ("2. Describe how the school can run a nursery and garden as a learning programme, with the responsibilities of students and teachers, and how it can manage water for it.", 20,
     [("Organisation: Eco Club/ houses/ classes assigned to beds with a rota; teacher in charge; training by the Beautification/ Agriculture staff", 5), ("Activities: seed sowing, cuttings, potting, transplanting, composting, records; link to Science and Agriculture lessons", 5), ("Water management: rainwater harvesting from roofs, mulching, drip/ watering can at the right time, reuse of kitchen water", 5), ("Safety and sustainability: tool and chemical safety, holiday care, using products (seedlings, vegetables) for the school", 5)],
     """Organisation. The Eco Club coordinates the programme, a teacher is in charge, and each class or house is responsible for a bed or part of the nursery according to a weekly rota. The Dzongkhag's agriculture and beautification staff provide training and some seeds and seedlings.
Activities. Students sow seeds, take cuttings, pot seedlings, transplant, weed, compost and record dates, growth and costs in a notebook, which links to the science, agriculture and mathematics lessons. Seedlings are used in the school's own beds or exchanged with other institutions.
Water. Collect rainwater from roofs in tanks, and use it in the dry season; mulch beds, water in the early morning or evening with a can or a simple drip line, and re-use water from washing vegetables. Group plants with similar water needs.
Safety and sustainability. Teach the safe use of tools, keep chemicals out of the programme (use compost and neem-type natural controls), arrange the care of the plants in holidays through a duty roster, and use the produce for the school meals and the sale of seedlings to fund the next season's inputs."""),
    ("3. What benefits will the campus greening bring to students, the school and the community, and how will you measure the success of the project?", 15,
     [("Benefits to students: skills, health, learning, well-being, pride, responsibility", 4), ("School/ community: cleaner and cooler campus, erosion control, food, income, example for households", 4), ("Indicators: number of plants surviving, area greened, waste composted, student participation, produce, water saved", 4), ("Review and recognition: yearly review, competition, reporting", 3)],
     """Students learn practical skills in gardening, plant science and teamwork, spend time outdoors, eat fresh food and take responsibility and pride in their school. The campus becomes cooler, cleaner and more attractive, the slope is protected, kitchen and garden waste is converted to compost, and some food and a little income are produced. Families and neighbouring schools learn from the example and receive seedlings.
Success is measured by indicators: the number and survival percentage of trees and shrubs planted, the area greened, the amount of waste composted, kilograms of vegetables harvested, the number of students taking part, litres of rainwater stored, and the observed reduction in erosion. The Eco Club reviews the indicators every term, reports to the principal and parents' meeting, and the best-kept beds are given awards."""),
])
C4 = """Case IV: Landscaping around a Heritage Site
A dzong in a Dzongkhag centre attracts many local pilgrims and tourists. The area around it has a car park on bare gravel, ornamental plants of mixed quality, and an unplanned bazaar. The Dzongkhag wants a landscape plan for the approach and surroundings that respects the sacred and historic character of the dzong, handles the crowds during the annual tshechu, and is easy to maintain."""
Q += case_new(GROUP_TAG, 4, T, C4, items=[
    ("1. What special considerations should guide landscaping around a dzong or other heritage and religious site?", 15,
     [("Respect: do not obstruct views of the building, keep sacred character, avoid loud/ modern clutter, consult religious and heritage authorities", 5), ("Design: traditional materials (stone, wood), local plants, simple forms, harmonise with architecture", 4), ("Function: crowd flow, accessibility, seating, safe paths, lighting, signs", 3), ("Care for the setting: protect trees and foundations, drainage, avoid deep roots near walls", 3)],
     """The landscape must respect the sacred and historic character of the dzong. This means keeping the main view of the building open, not placing tall plants or structures that hide it, using calm and simple design instead of bright decorations, and consulting the monastic body, the heritage authorities and the community before work. Materials such as local stone, slate and timber and plants from the local flora blend with the architecture and traditional character.
Function also matters: wide, even and safe paths and steps for pilgrims and visitors, ramps for the elderly, benches in shade, adequate lighting and clear signs, and open space for the tshechu crowd. Technical care is needed around the structure: deep-rooting trees must be kept away from foundations and walls, rainwater has to be led away from the walls, and heavy machinery and parking should not damage the old structures."""),
    ("2. Prepare a plan for the approach, the car park and the bazaar edge, including planting, circulation and management of the festival crowd.", 20,
     [("Approach: avenue of native/ culturally suitable trees, stone-paved path, flower beds in restrained palette, signs", 5), ("Car park: permeable paving, trees for shade, edge planting, clear marking, separate bus/ car/ drop-off", 5), ("Bazaar edge: planned stalls, waste bins, screen planting, hygiene and water", 5), ("Festival crowds: temporary barriers, marked routes, first aid, toilets, lighting, fire access, plan with police/ dzong administration", 5)],
     """Approach. Create a clear ceremonial approach with a stone-paved path lined by trees that suit the setting (for example cypress or other native species used traditionally), underplanted with simple perennial and seasonal flowers in a calm colour scheme; clear signs explain the history and etiquette in local languages and English.
Car park. Replace bare gravel with permeable paving or grass-pave so that rainwater infiltrates, mark bays for cars and buses, provide a drop-off point for the elderly, and plant shade trees and hedges around the edge so that the cars are screened from the dzong's view.
Bazaar edge. Relocate the stalls into a planned row with simple traditional-style shelters, provide waste bins, water points and sanitation, and use shrubs or a low wall to screen the back of stalls.
Festival crowds. Prepare a crowd plan with the dzong administration, police and health staff: marked entry and exit routes, temporary barriers that can be stored, enough toilets, lights, first-aid and fire access lanes, and a clear way for the emergency vehicle. After the festival the beds and paths are checked and repaired."""),
    ("3. Explain how you would manage the environmental and cultural sustainability of the project, including waste and the behaviour of tourists.", 15,
     [("Waste management: segregation bins, regular collection, composting of garden waste, ban on plastic/ littering", 5), ("Visitor management: signs on conduct, guides, limits at peak times, dress and photography etiquette", 4), ("Environment: water use, native planting, no pesticides near the water sources, lighting design", 3), ("Local benefit and monitoring: local crafts/ plant sales, community role, feedback", 3)],
     """Provide waste bins at suitable places with separate containers for wet and dry waste, collect them every day in the tourist season, compost the garden and market organic waste and discourage plastic use by supporting reusable water bottles and cloth bags. Fines for littering and a regular cleaning team keep the area tidy.
Visitors are guided by clear signs on how to behave at a religious place (dress, no loud noise, photography rules, not climbing on walls), trained guides and volunteers explain the customs, and at the peak festival times the entry may be managed in groups.
Environmentally, use native plants and organic methods near the springs and streams, avoid over-lighting, conserve water with mulches and drip lines, and protect old trees. For local benefit, give local women and youth the opportunity to run nurseries, sell plants and crafts, and to take part in maintenance, and collect feedback from visitors and residents every year to improve the plan."""),
])

C5 = """Case V: A Flower Growers' Cooperative
Fifteen farm households in a Dzongkhag want to produce cut flowers and potted plants for hotels, offices, weddings and festivals in the nearest town. At present most flowers sold in the town are brought from outside. The group has about 0.5 acre of land with a stream, a small amount of savings and a loan offer, but little experience of marketing or protected cultivation."""
Q += case_new(GROUP_TAG, 5, T, C5, items=[
    ("1. Advise the group on the choice of crops and production system, with reasons.", 15,
     [("Crop choice: based on market demand and climate (e.g. gladiolus, chrysanthemum, carnation, gerbera, rose, lilies, orchids, potted plants), a mix of fast and slow crops", 5), ("Production system: polyhouse for high-value cut flowers, open beds for seasonal flowers/ bulbs; drip irrigation; good planting material", 5), ("Land and water: site preparation, soil test, compost, stream water management", 3), ("Start small and expand; risk spreading", 2)],
     """First survey the market: ask the hotels, offices, florists and event organisers which flowers and colours they buy and when (for example weddings and festival seasons). Select crops that suit the local altitude and climate and have steady demand, such as gladiolus, chrysanthemum, carnation, lilies and roses, with a few potted plants and foliage for decoration, and choose a mixture of fast crops (marigold, gladiolus) for early income and slower high-value crops (rose, gerbera, orchids) for later.
Use open beds for seasonal flowers and bulbs and a small polyhouse for high-value cut flowers, which gives better quality, protection from the weather and a longer harvesting period. Install drip irrigation using stream water with a tank and filter, test the soil, improve it with compost and obtain disease-free planting material from a reliable nursery.
Start with a small area, learn and expand gradually, and spread the risk across several crops and the production calendar."""),
    ("2. Prepare a plan for harvest, post-harvest handling, quality control and marketing.", 20,
     [("Harvest and grading: stage, time of day, sharp tools, bunching standard stems, quality grades", 5), ("Post-harvest: water immediately, cooling, preservative, cold storage or shade, packaging and transport care", 5), ("Marketing: market survey, contracts with hotels/ florists, price setting, branding, local events and online contact, supply schedule", 6), ("Quality and records: standards, records of sales, feedback, joint sales point", 4)],
     """Harvest flowers at the correct stage in the cool early morning with sharp clean tools and put the stems in clean water at once. In the grading shed sort stems by length, straightness and freshness, make uniform bunches (for example 10 or 20 stems) and label each bunch with the grade.
Post-harvest handling. Condition the stems in water with a preservative solution, hold them in a cool shaded room or a small cold room, then pack them in sleeves or boxes and move them to town in the cool of the morning in a covered vehicle so they do not wilt.
Marketing. Make written supply agreements with hotels, offices and florists with fixed days and quantities, set prices based on the costs plus a fair margin and compared with the imported flowers, and develop a name and logo for the group's products. Use festival and wedding seasons for special orders, social media and phone messaging for offers, and a common sales counter in the town.
Quality and records. Use common grading standards for all members, keep records of production, sales and costs, collect feedback from buyers and discuss it at the group's monthly meeting."""),
    ("3. Discuss how the cooperative can be organised and the risks it should plan for, with ways of reducing them.", 15,
     [("Organisation: elected committee, rules, roles (production, marketing, accounts), shared tools/ greenhouse, profit sharing", 5), ("Finance: budget, loan repayment plan, savings fund, record-keeping", 3), ("Risks: weather and pests, price fluctuation, transport delays, disputes, market loss; ways: protected cultivation, IPM, diversification, insurance/ reserve, contracts", 5), ("Support: training and technical help from agencies, linkage with research/ extension", 2)],
     """Organisation. The households form a registered group with an elected committee, written rules, and clear roles for production, marketing and accounts. Shared assets such as the polyhouse, cold room and transport are managed jointly, work is rostered, and profits are shared in a transparent way according to the labour or the quantity supplied.
Finance. Prepare a budget with the cost of the structure, planting material, inputs and labour, plan the loan repayment from expected sales, and keep a reserve fund from every sale for emergencies. Accounts are kept in a book and read at meetings.
Risks and responses. Bad weather and diseases are reduced with protected cultivation, correct spacing and IPM; price fluctuations by selling on contract and growing several crops; delays in transport by agreed delivery times and good packing; conflict inside the group by clear rules and open meetings; and the loss of a main buyer by having several outlets.
Support. Ask the Dzongkhag agriculture and beautification staff for training and technical help, and link the group with research centres and other growers to learn about new varieties and methods."""),
])

C6 = """Case VI: Green Infrastructure for a Valley Town
A rapidly growing valley town in the mid-hills faces hot summer afternoons in the dense centre, flash flooding in the main road after heavy monsoon rain, erosion on the slopes above the town and a stream choked with waste. Planners wish to use green infrastructure to deal with these problems while making the town more attractive."""
Q += case_new(GROUP_TAG, 6, T, C6, items=[
    ("1. Explain what green infrastructure is and how it can address the heat, flooding and erosion problems of the town.", 15,
     [("Definition: planned network of trees, parks, green roofs, swales, wetlands and corridors that delivers environmental and social benefits", 3), ("Heat: street trees, green roofs, parks, light-coloured surfaces; shade and evapotranspiration", 4), ("Flooding: rain gardens, swales, permeable paving, retention, restored stream buffer to slow and absorb runoff", 4), ("Erosion: vegetated terraces, deep-rooted species, afforestation, drains", 4)],
     """Green infrastructure is a planned network of natural and semi-natural elements - trees, parks, green roofs and walls, rain gardens, swales, wetlands, stream buffers and green corridors - that provides environmental, social and economic benefits, such as cooling, water management and recreation.
Heat: trees and parks give shade and cool the air by evaporation and transpiration; green roofs and walls reduce heat entering buildings; pale, permeable surfaces absorb less heat than dark asphalt.
Flooding: rain gardens, swales and permeable paving let rainwater soak into the ground instead of rushing over hard surfaces; small retention ponds and a vegetated stream buffer slow and store the water, reducing the peak flow in the road.
Erosion: terraces and slopes planted with deep-rooted grasses, shrubs and trees hold the soil, and drains with stone-lined channels carry the water safely. The elements also bring beauty, shade, habitat and places for people to meet."""),
    ("2. Prepare an action plan that specifies the measures for the town centre, the main road, the slopes and the stream, with the species and design details you would use.", 20,
     [("Town centre: street trees with wide pits, small parks/ pocket parks, green roofs, shaded seating", 5), ("Main road: permeable footpaths, bioswales/ rain gardens along the road, adequate drains and gully cleaning", 5), ("Slopes: terracing, vetiver/ native grasses, shrubs and trees, check drains, no cutting without protection", 5), ("Stream: clean-up, buffer of native riparian plants, no dumping, waste bins and community monitoring", 5)],
     """Town centre. Plant shade trees with wide planting pits and tree grates along the streets, make pocket parks on small vacant plots, encourage green roofs and balcony planting for new buildings, and provide shaded seating for pedestrians.
Main road. Replace part of the paved footpath with permeable paving; build planted bioswales and rain gardens along the edges to receive runoff from the road; clean and enlarge the drains and the gully inlets before each monsoon.
Slopes. Shape terraces with low retaining walls; plant vetiver or other deep-rooted native grasses along the contour lines, with shrubs and trees above; build stone-lined drains at the top of the slope to divert runoff, and forbid cutting vegetation or dumping soil on the slope.
Stream. Organise a clean-up, place waste bins and rules to prevent dumping, and restore a buffer strip of native riverbank plants (grasses, shrubs, willows and bamboo, as locally suitable) which stabilises the banks, filters the runoff and gives habitat."""),
    ("3. How would you finance, implement and monitor the plan, and ensure the public takes part?", 15,
     [("Funding: municipal budget, national/ international green funds, private sponsors, user contributions; phased by priority", 4), ("Implementation: roles of thromde, agencies, contractors; standards in building rules for green space; training of staff", 4), ("Public participation: awareness, volunteers, schools, adopt-a-tree, complaints/ feedback", 4), ("Monitoring: indicators (trees planted/ surviving, temperature, flood events, slope failures, stream quality), annual report", 3)],
     """Finance: combine the thromde's annual budget with project funds from national agencies and development partners that support green and climate programmes, and sponsorship from businesses; work in priority phases (the flood-prone road and the eroding slope first). Implementation: assign the thromde as coordinator with the roads, water, forest and agriculture agencies, include requirements for green space, permeable surfaces and roof planting in the building rules, and train the gardeners and engineers in the new techniques.
Participation: awareness campaigns, tree-planting days with schools and offices, adopt-a-tree and adopt-a-bed schemes, a system for citizens to report blocked drains and dumping, and recognition for neighbourhoods that take part.
Monitoring: track the number of trees planted and surviving, the area of green space, the flooding events and slope failures after each monsoon, temperature or air-quality readings in the centre and the water quality of the stream; publish an annual report and adjust the plan accordingly."""),
])
PATTERN = STANDARD
