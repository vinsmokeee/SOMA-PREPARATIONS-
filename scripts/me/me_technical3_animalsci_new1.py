"""ME Technical Paper III (Subject Specialisation Paper), Animal Science: NEW questions, batch 1 (MCQ only).
Written by Claude (not from a real paper): 46 MCQs on topics the existing bank covers least (animal genetics and
breeding calculations, ruminant and poultry physiology, feed calculations, meat and dairy science, apiculture,
fisheries, pasture and fodder, management). Every item is marked new, flagged for editors, and records no past-paper
appearance. Calculations were worked out and checked with python3. Facts checked on the web: honey bee development
times (SARE / Penn State Extension), heritability as VA/VP (Missouri Extension G2910), Livestock Act of Bhutan 2001
(FAOLEX). No drug doses are used. Answer keys: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, new_mcq = _c["RUBRIC"], _c["STANDARD"], _c["new_mcq"]

BATCH = "ME Paper III (Technical, Animal Science): new questions, batch 1"
GROUP_TAG = "animnew1"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "animal-science"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Animal Science"
T = TOPIC

S_BEE = "Source: SARE, The life cycle of honey bees https://projects.sare.org/media/pdf/T/h/e/The-life-cycle-of-honey-bees.pdf ; Penn State Extension, An introduction to queen honey bee development https://extension.psu.edu/an-introduction-to-queen-honey-bee-development"
S_H2 = "Source: University of Missouri Extension, G2910 (heritability, additive genetic variance / phenotypic variance) https://extension.missouri.edu/publications/g2910"
S_ACT = "Source: Livestock Act of Bhutan 2001 (FAOLEX) https://faolex.fao.org/docs/pdf/bhu36260.pdf"

# correct option listed first; build rotates it
_M = [
 ("In a cattle population, 4% of calves show a recessive genetic defect (q squared = 0.04) and the population is in Hardy-Weinberg equilibrium. What percentage of animals are unaffected carriers?", ["32%", "20%", "64%", "8%"], "a",
  "q = 0.2, p = 0.8; carriers = 2pq = 2 x 0.8 x 0.2 = 0.32, i.e. 32%.", []),
 ("Heritability in the narrow sense is the proportion of phenotypic variance that is due to:", ["additive genetic variance", "environmental variance", "dominance variance only", "maternal effects only"], "a",
  "h squared = VA / VP; only additive effects are reliably passed from parents to offspring.", [S_H2]),
 ("A herd has an average milk yield of 2000 kg. The selected parents average 2500 kg and heritability is 0.4. What is the expected average of the offspring generation (selection response added to the herd mean)?", ["2200 kg", "2400 kg", "2100 kg", "2500 kg"], "a",
  "Selection differential S = 500 kg; response R = h2 x S = 0.4 x 500 = 200 kg; offspring mean = 2000 + 200 = 2200 kg.", []),
 ("The coefficient of inbreeding of an offspring from a full-brother x full-sister mating (no earlier inbreeding) is:", ["25%", "12.5%", "50%", "6.25%"], "a",
  "Full-sib mating gives F = 0.25; half-sib mating gives 0.125.", []),
 ("Hybrid vigour (heterosis) is greatest in the cross of:", ["unrelated, genetically distant lines or breeds", "full brother and sister", "parent and offspring", "two animals of the same inbred line"], "a",
  "Heterosis arises from increased heterozygosity at many loci, so it is largest when the parents are distantly related and each is homozygous for different alleles.", []),
 ("Progeny testing of a dairy bull is mainly used to estimate the bull's:", ["breeding value for traits expressed only in females", "own body weight", "semen colour", "temperament only"], "a",
  "Milk yield cannot be measured in a bull, so his genetic merit is judged from the performance of his daughters.", []),
 ("A Jersey bull is mated to a local cow and the F1 heifer is mated back to a Jersey bull. The Jersey blood level in the resulting calf is:", ["75%", "50%", "62.5%", "87.5%"], "a",
  "F1 = 50%; the calf receives half of its blood from the F1 dam (25%) and half from the pure Jersey sire (50%) = 75%.", []),
 ("Using a Pearson square to mix maize (8% crude protein) and soybean meal (44% crude protein) into a 20% crude protein ration, the ratio of maize to soybean meal is:", ["2 : 1", "1 : 2", "3 : 1", "1 : 1"], "a",
  "Maize parts = 44 - 20 = 24; soybean parts = 20 - 8 = 12; ratio 24 : 12 = 2 : 1.", []),
 ("A forage crop contains 25% dry matter. How much dry matter is in 120 kg of the fresh forage?", ["30 kg", "25 kg", "48 kg", "90 kg"], "a",
  "120 x 25/100 = 30 kg dry matter.", []),
 ("A flock of 500 laying hens produced 400 eggs in one day. The hen-day egg production is:", ["80%", "125%", "40%", "20%"], "a",
  "Hen-day production = eggs / hens x 100 = 400/500 x 100 = 80%.", []),
 ("A pig weighing 100 kg live gives a carcass of 76 kg after slaughter and dressing. The dressing percentage is:", ["76%", "24%", "100%", "62%"], "a",
  "Dressing % = carcass weight / live weight x 100 = 76%.", []),
 ("A broiler eats 4.5 kg of feed while gaining 2.5 kg live weight. Its feed conversion ratio (FCR) is:", ["1.8", "0.56", "2.5", "11.25"], "a",
  "FCR = feed eaten / weight gained = 4.5 / 2.5 = 1.8; lower is better.", []),
 ("Which volatile fatty acid is produced in the largest amount in the rumen of cattle fed mainly roughage?", ["Acetic acid", "Propionic acid", "Butyric acid", "Valeric acid"], "a",
  "Fibre-rich diets give an acetate:propionate ratio of roughly 3-4:1; acetate is the main precursor of milk fat.", []),
 ("Feeding urea to ruminants is possible because rumen microbes can:", ["convert non-protein nitrogen into microbial protein", "convert urea into starch", "absorb urea directly as fat", "break down urea into vitamins"], "a",
  "Rumen bacteria use ammonia released from urea, with energy from carbohydrate, to build amino acids and microbial protein.", []),
 ("Cobalt is essential for ruminants mainly because rumen microbes need it to make:", ["vitamin B12", "vitamin C", "vitamin K only", "vitamin D"], "a",
  "Cobalt is a component of vitamin B12; deficiency gives 'wasting' disease (pining) in sheep and cattle.", []),
 ("White muscle disease in lambs and calves is caused by deficiency of:", ["selenium and vitamin E", "iodine", "copper only", "vitamin D"], "a",
  "Selenium and vitamin E protect muscle membranes against oxidative damage; lack causes degeneration of skeletal and heart muscle.", []),
 ("Aflatoxin contamination of groundnut cake and maize is caused by:", ["Aspergillus flavus", "Rhizobium", "Lactobacillus", "Saccharomyces"], "a",
  "Aspergillus flavus and A. parasiticus grow on stored grain in warm, humid conditions and produce aflatoxins, which damage the liver.", []),
 ("Newborn calves absorb intact colostral antibodies best during the first:", ["24 hours of life (the sooner the better)", "7 days", "3 weeks", "3 months"], "a",
  "Gut absorption of whole immunoglobulins closes within about 24 hours, so colostrum should be fed within the first hours.", []),
 ("Total digestible nutrients (TDN) expresses the feed's:", ["energy value", "protein only", "mineral content", "water content"], "a",
  "TDN is the sum of digestible protein, fibre, nitrogen-free extract and 2.25 x digestible fat, used as a measure of energy.", []),
 ("Crude fibre in a feed mainly consists of:", ["cellulose, hemicellulose and lignin", "sugars and starch", "amino acids", "fat-soluble vitamins"], "a",
  "The crude fibre fraction left after acid and alkali digestion is mostly structural carbohydrate and lignin.", []),
 ("The enzyme rennet (chymosin) is used in cheese making to:", ["coagulate milk casein into curd", "digest lactose", "kill bacteria", "increase butterfat"], "a",
  "Chymosin cleaves kappa-casein, so casein micelles aggregate and form the curd.", []),
 ("The isoelectric pH at which milk casein precipitates (as in curd formation by acid) is about:", ["4.6", "6.6", "8.0", "2.0"], "a",
  "Casein is least soluble at pH 4.6, the basis of yoghurt and acid-set curd; fresh milk is about pH 6.6-6.8.", []),
 ("The main sugar of cow's milk is:", ["lactose", "sucrose", "maltose", "fructose"], "a",
  "Lactose (glucose + galactose) makes up about 4.7% of milk and is made in the mammary gland.", []),
 ("Which liquid is left behind when butter grains are separated by churning cream?", ["Buttermilk", "Ghee", "Paneer", "Khoa"], "a",
  "Churning separates butter grains from buttermilk, the thin liquid left.", []),
 ("After slaughter, the pH of muscle falls mainly because:", ["glycogen is converted to lactic acid", "the muscle absorbs water", "proteins form fat", "the muscle takes in oxygen"], "a",
  "Anaerobic glycolysis produces lactic acid, lowering pH from about 7.2 to about 5.5, which helps meat keeping quality.", []),
 ("Dark, firm and dry (DFD) meat is the result of:", ["low muscle glycogen at slaughter because of pre-slaughter stress", "overheating of the carcass", "excess feed before slaughter", "freezing damage"], "a",
  "Stressed or exhausted animals use up glycogen, so little lactic acid forms and the final pH stays high.", []),
 ("The part of a hen's reproductive tract in which the egg white (albumen) is mainly added is the:", ["magnum", "infundibulum", "isthmus", "vagina"], "a",
  "The magnum secretes most of the albumen; the isthmus adds shell membranes and the uterus (shell gland) adds the shell.", []),
 ("The incubation period of a duck egg is about:", ["28 days", "18 days", "21 days", "35 days"], "a",
  "Ducks hatch at about 28 days (muscovy about 35); chickens take 21 days.", []),
 ("A hen's normal laying pattern is influenced mainly by:", ["length of daily light", "colour of the feather", "size of the comb alone", "number of chicks hatched"], "a",
  "Increasing day length stimulates the pituitary to release gonadotrophins; layers are given about 16 hours of light.", []),
 ("The change of poultry feed from starter to grower to layer mash is to:", ["match nutrient needs to the bird's age and production stage", "increase feed price", "reduce egg size", "kill internal parasites"], "a",
  "Needs for protein and calcium differ: young chicks need high protein, layers need extra calcium for shells.", []),
 ("A queen honey bee takes about how long to develop from egg to emerging adult?", ["16 days", "21 days", "24 days", "30 days"], "a",
  "The queen emerges after about 16 days, the worker after about 21 days and the drone after about 24 days.", [S_BEE]),
 ("Drone honey bees are:", ["male bees developed from unfertilised eggs", "female workers", "sterile queens", "bees that make royal jelly"], "a",
  "Drones come from unfertilised eggs (haploid) and their function is to mate with a queen.", [S_BEE]),
 ("In composite carp culture, which species is mainly a bottom feeder?", ["Mrigal", "Catla", "Silver carp", "Rohu"], "a",
  "Catla feeds at the surface, rohu in the column and mrigal at the bottom, so the three use different layers of the pond.", []),
 ("The most important water-quality factor that must be checked daily in a fish pond to avoid sudden mortality is:", ["dissolved oxygen", "water colour only", "depth of mud", "number of birds"], "a",
  "Low dissolved oxygen (especially before dawn) causes fish to gasp at the surface and die.", []),
 ("Legumes such as clover and lucerne improve soil fertility mainly because root nodule bacteria:", ["fix atmospheric nitrogen", "make potassium", "kill weeds", "increase soil salinity"], "a",
  "Rhizobium bacteria in the nodules convert nitrogen from the air into forms the plant can use.", []),
 ("Hay stored safely should have a moisture content of about:", ["15-20%", "40-50%", "60-70%", "5%"], "a",
  "Above about 20% moisture, hay moulds and heats; below about 15% leaves shatter and nutrients are lost.", []),
 ("Which of the following is a sheep breed famous for fine wool?", ["Merino", "Jamunapari", "Sahiwal", "Murrah"], "a",
  "Merino gives the finest wool; Jamunapari is a goat, and Sahiwal and Murrah are cattle and buffalo breeds.", []),
 ("The Murrah is a well-known breed of:", ["buffalo", "goat", "pig", "sheep"], "a",
  "Murrah is the leading dairy buffalo breed of north India, with tightly curled horns.", []),
 ("For how many days is a ewe normally pregnant before lambing, approximately?", ["150 days", "114 days", "283 days", "340 days"], "a",
  "Sheep and goats carry for about five months (145-152 days); sow 114 days, cow 283 days, mare 340 days.", []),
 ("Feeding extra concentrate to ewes for 2-3 weeks before mating, to raise the ovulation rate, is called:", ["flushing", "creep feeding", "drenching", "culling"], "a",
  "Flushing improves body condition and increases the number of eggs shed, giving more twins.", []),
 ("Providing a separate feeder that only young animals can enter, so that they eat extra feed before weaning, is called:", ["creep feeding", "flushing", "steaming up", "tethering"], "a",
  "Creep feeders have openings through which only the young can pass.", []),
 ("Debeaking (beak trimming) of chickens is done mainly to:", ["reduce feather pecking and cannibalism and feed wastage", "improve egg colour", "increase body weight", "prevent Newcastle disease"], "a",
  "Removing the tip of the beak reduces injuries from pecking and spillage of feed.", []),
 ("In dairy cattle, the rectal palpation method of pregnancy diagnosis is first reliable at about:", ["6-8 weeks after service", "1 week after service", "3 days after service", "after calving"], "a",
  "A trained person can detect amniotic vesicle and membrane slip at about 35-60 days after insemination.", []),
 ("Which of the following rations is called a total mixed ration (TMR)?", ["All roughage and concentrate ingredients mixed so that every mouthful has the same composition", "Only dry hay", "Mineral mixture alone", "Green fodder only, fed in the field"], "a",
  "A TMR gives balanced nutrition at every bite and reduces selective eating and rumen upset.", []),
 ("Under the Livestock Act of Bhutan 2001, the chapter containing the rules for quarantine and for notifiable diseases deals with:", ["prevention of introduction and spread of livestock diseases", "price control of milk", "export of timber", "registration of motor vehicles"], "a",
  "The Act has a chapter on quarantine, notifiable and controlled diseases aimed at preventing the introduction and spread of diseases, especially notifiable and zoonotic ones.", [S_ACT]),
 ("Night blindness and xerophthalmia in young animals are signs of deficiency of:", ["vitamin A", "vitamin C", "vitamin B12", "vitamin K"], "a",
  "Vitamin A is needed for rhodopsin in the retina and for healthy epithelium; carotene-rich green fodder prevents the deficiency.", []),
]
assert len(_M) == 46, len(_M)

def _rot(i, o):
    k = (i * 3 + i // 4) % 4
    ok = o[0]; rest = o[1:]
    return rest[:k] + [ok] + rest[k:], "abcd"[k]

Q = []
for i, (s, o, l, e, iss) in enumerate(_M):
    o2, l2 = _rot(i, list(o))
    Q.append(new_mcq(i + 1, T, s, o2, l2, e, issues=iss))
PATTERN = STANDARD
