"""ME B.Ed. Paper II (English Language) for GENERAL GRADUATES (B.Ed. General / Primary and B.Ed. Secondary), BCSE 2018 -
real paper (PDF from the RCSC past-papers page, all 7 pages present). In 2018 RCSC numbered it "Paper I: English for B.Ed.
General Graduates"; it is loaded under the latest (2025) numbering and layout and ADDED to the paper's pattern: A essay
(30, about 1000 words); B comprehension - Q I 5 MCQ (5) + Q II 6 x 5 (30) = 35; C grammar and language 15; D precis 20
(150 words). Exam held 5 October 2018 (3 hours + 15 minutes reading). Passage: adapted from Emily Esfahani Smith,
"Social Connection Makes a Better Brain" (on Matthew Lieberman's book Social). Precis: extract from C. Northcote
Parkinson, Mrs Parkinson's Law (about 470 words).
Layout change to follow 2025: the 2018 Section B Q II had seven questions (3, 3, 4, 5, 5, 2+3, 5 marks). Q II 1 and 2
(3 + 3) are joined as one 5-mark question and Q II 3 (4 marks) is marked out of 5, giving 6 x 5 = 30 as in 2025 (same
method as the 2021 module). Section A offered three topics (2025: two) - all three loaded. Section C is asked as 4-option
MCQs, as in the 2021/2023 modules: Q I keeps the paper's pair and adds two wrong forms; Q III keeps the paper's two
choices and adds two wrong ones; Q II is loaded as printed.
Replaced by new questions of the same kind (marked new):
- B Q I-2 ("the most suitable homonym for the word array") - 'array' also means fine clothing (Merriam-Webster "array"
  https://www.merriam-webster.com/dictionary/array ; Dictionary.com "array" https://www.dictionary.com/browse/array), so
  both "range" and "attire" can be defended -> new vocabulary-in-context item.
- B Q I-5 (main idea of the extract) - (b) "why nurturing relationships is essential for happiness" and (c) "how the human
  brain is attuned to social relationships" are both defensible -> new item on the brain's default network.
- C Q III-1 "The staff (are, is) meeting ..." - collective noun: both verbs are accepted (plural common in British
  English, singular in American) (Wikipedia "American and British English grammatical differences"
  https://en.wikipedia.org/wiki/American_and_British_English_grammatical_differences ; Canada.ca Writing Tips "verb
  agreement with collective nouns" https://our-languages.canada.ca/en/writing-tips-plus/verb-agreement-with-collective-nouns)
  -> new verb item CN1 ("The number of students ... has").
Kept with a note: C Q II-1 key (b) "rigorous ... infringement" - the only pair where both words fit ("exploit" is a daring
deed, not an offence).
No repeats: no stem or essay/passage theme matches a live B.Ed. English item or the 2019 paper.
Text repairs (printing slips) in the precis: "What cannot we be honest" -> "Why cannot we be honest"; closing quotation
mark added after the Quakers' questions.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_bed2_general_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]
_h = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_bed2_general_2023.py"))

BATCH = "ME B.Ed. Paper II (General Graduates, English): BCSE 2018, batch 1"
GROUP_TAG = "bedgen2018"
PAPER = "me-bed-2"
SUBJECT = "english-language"
SUBJECT_GROUP = "bed-general-graduates"
ADDS_TO_PAPER = True
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}

PASSAGE = "Read the extract adapted from Emily Esfahani Smith's \"Social Connection Makes a Better Brain\" and answer the questions that follow.\n\n" + """Lieberman's new book Social: Why Our Brains Are Wired to Connect hits the shelves this month. It's a book about relationships and why relationships are a central - though increasingly absent - part of a flourishing life. Lieberman draws on psychology and neuroscience research to confirm what Aristotle asserted long ago in his Politics: "Man is by nature a social animal ... Anyone who either cannot lead the common life or is so self-sufficient as not to need to, and therefore does not partake of society, is either a beast or a god."

Just as human beings have a basic need for food and shelter, we also have a basic need to belong to a group and form relationships. The desire to be in a loving relationship, to fit in at school, to join a fraternity or sorority, to avoid rejection and loss, to see your friends do well and be cared for, to share good news with your family, to cheer on your sports team, and to check in on Facebook - these things motivate an incredibly impressive array of our thoughts, actions, and feelings.

One of the most exciting findings to emerge from neuroscience in recent years underlines the brain's inherently social nature. When neuroscientists monitor what's going on in someone's brain, they are typically interested in what happens in it when people are involved in an active task, like doing a math problem or reaching for a ball. But neuroscientists have looked more closely at what the brain does during non-active moments, when we're chilling out and the brain is at rest. Every time we are not engaged in an active task - like when we take a break between two math problems - the brain falls into a neural configuration called the "default network." When you have down time, even if it's just for a second, this brain system comes on automatically.

What's remarkable about the default network, according to Lieberman's research, is that it looks almost identical to another brain configuration - the one used for social thinking or "making sense of other people and ourselves," as he writes: "The default network directs us to think about other people's minds - their thoughts, feelings, and goals." Whenever it has a free moment, the human brain has an automatic reflex to go social. Why would the brain, which forms only 2 percent of our body weight but consumes 20 percent of its energy, use its limited resources on social thinking, rather than conserving its energy by relaxing?

"Evolution has made a bet," Lieberman tells me, "that the best thing for our brain to do in any spare moment is to get ready for what comes next in social terms."

Evolution only makes bets if there are payoffs - and when it comes to being social, there are many benefits. Having strong social bonds is as good for you as quitting smoking. Connecting with other people, even in the most basic ways, also makes you happier - especially, when you know they need your help.

The psychologist Robert Seyfarth has extensively studied female baboons in the field and he finds that they respond to social loss, like the death of a loved one, by making new friends, often through grooming. In humans, too, social pain can be relieved through forming attachments. A baby's distress cry, for example, calls the mother to reunite with the child and tend to its needs. In studies of rats and their pups, when mothers do not respond to the distress call, the pups often die within two days of birth.

Social connections are as important to our survival and flourishing as the need for food, safety, and shelter. But over the last fifty years, while society has been growing more and more prosperous and individualistic, our social connections have been dissolving. We volunteer less. We entertain guests at our homes less. We are getting married less. We are having fewer children. And we have fewer and fewer close friends with whom we'd share the intimate details of our lives. We are increasingly denying our social nature, and paying a price for it. Over the same period of time that social isolation has increased, our levels of happiness have gone down, while rates of suicide and depression have multiplied.

"To be kept in solitude is to be kept in pain," writes the socio-biologist E. O. Wilson, "and put on the road to madness. A person's membership in his group - his tribe - is a large part of his identity."

Across the board, people are increasingly sacrificing their personal relationships for the pursuit of wealth. The American Freshman survey has been tracking the values of college students since the mid-1960s. The survey is a good barometer of social and cultural change and it shows how far we've come in prioritizing material values over social ones. In 1965, college freshmen said that "starting a family" and "helping others" were more important life goals than being "very well off financially." By the eighties, it was the reverse: "helping others" and "starting a family" were less important to college freshmen than making a lot of money. In 2012, freshmen prioritizing being "very well-off financially" peaked at 81 percent, the highest that number has been in the survey's history.

"My gut says making more money will make me happier," Lieberman writes in the book, "but my gut is wrong ... The more individuals endorse materialism as a positive life value, the less happy they are with their lives." """

PRECIS = """Our self-expression takes two forms: the sort we are born with and the sort we have learnt. From childhood we have the urge to express our emotions. The baby's wail may have no particular object, being merely the expression of a general annoyance. The child's story of what happened at nursery school is released in a flood of incoherence, not to inform but merely to relieve the mind of its contents. The man's oath when he drops the hammer has no purpose save to express his irritation. The woman's chatter over the telephone has no effect merely of mitigating her present loneliness. The mind is often bursting with disappointment, with gossip, with envy or joy. Some outlet must be found and people will often talk to a dog rather than remain silent. The first and primitive aim of conversation is thus to express some emotion we can no longer contain.

From the age of about five some of us learn a different form of communication. We begin to speak with the object of conveying a message. We have some actual purpose in mind. Having defined this purpose, we have to make a great effort of imagination. Putting ourselves in the shoes of the person addressed, we have to decide what words are likely to gain the end in view. What does the other person already believe or know? How is he to be informed, impressed or influenced? Starting with the recipient of the message, we work back to the object in view. The form, detail, emphasis and tone of the communication is a reflection of our purpose, not of our current mood. All that we say is deliberate, measured and calm. Or is it? In practice we end with a mixture, most of our talk being purposeful but some of it still spontaneous. Opinions differ, moreover, on the question of which should prevail. Before uttering a sentence the early Quakers are said to have asked themselves, "Is it true? Is it kind? Is it necessary?" If at all dubious, they changed their minds and said nothing. This, within limits, is what we all do but some people rebel against the conventions, arguing that childlike spontaneity is preferable to an eternal hypocrisy. Why cannot we be honest and say whatever comes to our mind?

The answer is that we are not good enough. If all our thoughts were charitable, kindly, intelligent and pure, there would be no objection to our expressing them. There are people, no doubt, of saintly character and childlike innocence whose thoughts are always fit to share. But few of us answer to that description. Our unguarded remarks, if we uttered them, would be selfish, unsympathetic, irreverent, indecent or harsh. We have learnt, therefore, to suppress our first reactions, and substitute others which we know to be acceptable."""

G = "me-bed-2-bedgen2018-cp"
C, M = "passage", "mcq"
mcq, pair, verb = _h["mcq"], _h["pair"], _h["verb"]

def cq(pos, stem, kp, model):
    return dict(key=f"B{pos}", real=True, type=C, marks=5, topic="Comprehension", group=G, pos=pos + 1, stem=stem + " (5 marks)", key_points=kp, model=model)

def fill(key, stem, opts, ans, exp):
    return mcq(key, "Choose the most suitable answer to complete the sentence: " + stem, opts, ans, exp)

ESSAY = _h["ESSAY"]

Q = [
dict(key="E1", real=True, type="essay", marks=30, topic="Essay writing", stem=ESSAY + "In many of the developed and highly literate nations, some parents prefer to home-school their children. While there are benefits to the child, many believe the disadvantages outweigh the advantages in this practice. Discuss.",
     key_points=[("Introduction: what home-schooling is and why some parents choose it", 4),
                 ("Advantages: individual attention and pace, flexible curriculum, close family bonds, safety from bullying and negative peer influence, values taught at home", 8),
                 ("Disadvantages: limited social interaction and teamwork, parents may lack subject and teaching expertise, cost and time burden on parents, few facilities (labs, sports), narrower exposure, recognition of qualifications", 9),
                 ("Balanced judgement (own stand) with reference to Bhutan's context", 5), ("Conclusion", 4)],
     model="""Outline (1000-word essay):
Introduction - Home-schooling means parents educate their children at home instead of sending them to school. In some developed, highly literate countries it is growing, because parents are educated, have resources and want more control over their children's learning.
Advantages - One-to-one attention and learning at the child's own pace; a curriculum shaped to the child's interests and needs; flexible timing; close family bonds; protection from bullying, drugs and negative peer pressure; values and beliefs taught by the family.
Disadvantages - Children miss daily interaction with peers, teamwork, competition and learning to live with diversity, which school provides; few parents have expertise in every subject or in teaching methods; one parent often has to give up a job, so it is costly in time and money; limited access to laboratories, libraries, sports and co-curricular activities; the child may see only the parents' views; qualifications and admission to higher studies can be harder.
Judgement - For most children, especially in Bhutan where schooling also builds national identity, driglam namzha and social skills, the disadvantages outweigh the advantages; home-schooling may suit special cases (illness, special needs, remote locations) if supported by the state.
Conclusion - School offers a social and academic richness that a home can rarely match; parents serve children best by working closely with schools rather than replacing them."""),
dict(key="E2", real=True, type="essay", marks=30, topic="Essay writing", stem=ESSAY + "A large class-size, common in most Bhutanese schools, generally consists of students with varying levels of abilities. As a teacher in such a context, what strategies will you use to ensure every student's learning needs are met as far as possible?",
     key_points=[("Introduction: large, mixed-ability classes in Bhutan and the challenge for the teacher", 4),
                 ("Knowing learners: diagnostic and formative assessment, learner profiles", 5),
                 ("Differentiated instruction: tiered tasks, varied materials and methods, flexible grouping, peer tutoring and cooperative learning", 9),
                 ("Classroom management and support: routines, seating, remedial and enrichment sessions, use of ICT and resources, parental involvement", 7),
                 ("Teacher attitude (inclusion, patience, reflection) and conclusion", 5)],
     model="""Outline (1000-word essay):
Introduction - Many Bhutanese classrooms hold 35-45 students whose abilities, backgrounds and learning styles differ widely; a single lecture pitched at the middle leaves the weak behind and the able bored.
Knowing the learners - Begin with diagnostic tests and observation; keep simple learner profiles; use continuous formative assessment (exit slips, questioning, quizzes) to see who needs what.
Differentiated instruction - Tiered tasks on the same topic at different levels; varied methods (visuals, hands-on activities, discussion) for different learning styles; flexible grouping by ability or mixed ability; peer tutoring and cooperative learning so able students help others and learn more themselves.
Classroom management - Clear routines and rules, purposeful seating, group leaders and roles, and time-saving procedures so more time goes to learning.
Extra support - Remedial classes for slow learners, enrichment and challenge for fast learners, use of ICT and library resources, and regular contact with parents.
Teacher attitude - Inclusive mindset, patience, encouragement and reflection on what works; collaborate with colleagues and the school's SEN focal teacher.
Conclusion - A large class need not mean neglected learners; careful planning, differentiation and cooperation can meet most students' needs."""),
dict(key="E3", real=True, type="essay", marks=30, topic="Essay writing", stem=ESSAY + "Climate change is possibly the greatest threat to mankind's survival. The lack of cooperation among countries has compounded the problem further. In the face of this global challenge, what can Bhutan as a country, and the Bhutanese people as individual citizens, do to set an example for the rest of the world?",
     key_points=[("Introduction: climate change as a threat (warming, glacial melt and GLOFs, extreme weather) and weak global cooperation", 4),
                 ("Bhutan as a country: constitutional forest cover (at least 60%), carbon neutrality/ negativity pledge, clean hydropower, protected areas, GNH policies, voice in international forums", 9),
                 ("Bhutanese as citizens: reduce waste and plastic, save energy and water, use public transport/ electric vehicles, plant trees, protect forests, sustainable farming, responsible consumption", 9),
                 ("Education and leadership by example (schools, green schools, awareness) and conclusion", 8)],
     model="""Outline (1000-word essay):
Introduction - Rising temperatures, melting glaciers, floods, droughts and extreme weather threaten food, water and lives everywhere; Bhutan, with glacial lakes that can burst (GLOFs) and a farming population, is highly vulnerable. Yet countries have struggled to agree and act together.
Bhutan as a country - The Constitution requires at least 60% of land under forest for all time; Bhutan has pledged to remain carbon neutral and is in fact carbon negative; it exports clean hydropower that replaces fossil-fuel electricity in the region; over half the country is in protected areas and biological corridors; GNH puts environmental conservation at the heart of policy. Bhutan can keep these commitments, promote electric vehicles and renewable energy (solar, wind), plan green cities and speak for small, vulnerable nations in international forums.
Bhutanese citizens - Reduce, reuse and recycle; avoid plastic and littering; save electricity and water; walk, share rides or use public and electric transport; plant and care for trees and protect forests from fire; practise sustainable, organic farming; buy local; and respect nature as our tradition teaches.
Education - Schools can teach climate literacy and run green-school activities; teachers model sustainable habits.
Conclusion - Bhutan is small, but by keeping its promises and living sustainably it shows the world that development and conservation can go together."""),
cq(0, PASSAGE + """

Question I (5 x 1 = 5 marks). Write the letter of the correct answer, e.g. 6 (A).
1. "The new book hits the shelves" means
(A) will be stored away (B) will be available for sale in the stores (C) will be stacked in the shelves (D) will be a best seller
2. (New question) In paragraph 2, "these things motivate an incredibly impressive array of our thoughts, actions, and feelings". Here 'array' is closest in meaning to
(A) a wide range (B) fine clothing (C) a small number (D) a single idea
3. If a rule is applicable "across the board" it is
(A) to be followed by the board members only. (B) to be followed only in certain situations. (C) to be followed by every member of the institution. (D) to be followed on a case by case basis.
4. Lieberman is of the view that:
(A) Earning more money is a positive life value. (B) Making more money definitely makes people happier. (C) Being materialistic is a value that leads to a person's happiness. (D) Attaching less importance to materialism will make people happier.
5. (New question) According to the passage, what does the brain do whenever it is not busy with an active task?
(A) It switches off to save energy. (B) It falls into the 'default network', which directs us to think about other people. (C) It keeps working on the last math problem. (D) It uses only 2 percent of the body's energy.""",
   [("1 (B)", 1), ("2 (A)", 1), ("3 (C)", 1), ("4 (D)", 1), ("5 (B)", 1)],
   "1 (B)  2 (A)  3 (C)  4 (D)  5 (B)\n3: 'across the board' means applying to everyone or everything without exception. 4: 'The more individuals endorse materialism ... the less happy they are'. 5: the default network comes on automatically in down time and directs us to think about other people's minds."),
cq(1, "Question II. 1. According to Aristotle, what conditions would apply for a human to acquire the status of a \"beast or a god\"? Beyond normal social interaction, why is it necessary for people to have a reliable, loving relationship? (Two questions of 3 marks each in 2018, joined here.)",
   [("Aristotle: one who cannot lead the common life, or is so self-sufficient as not to need it, and so takes no part in society, is a beast or a god", 2.5),
    ("Loving relationships meet a basic need to belong, like food and shelter; they relieve social pain, bring happiness and health, and support survival (e.g. mother answering a baby's cry)", 2.5)],
   "According to Aristotle, a human who either cannot live the common life with others or is so self-sufficient that he does not need it, and therefore takes no part in society, is either a beast or a god - in other words, no longer fully human. People need reliable, loving relationships because belonging is a basic human need, as important as food and shelter. Such relationships comfort us in loss and relieve social pain, make us happier and healthier (strong bonds are as good for us as quitting smoking), and, as the baby's cry for its mother shows, they are even linked to survival."),
cq(2, "Question II. 2. Explain in your own words how the brain's \"default network\" works. (4 marks in 2018, marked out of 5 here.)",
   [("Comes on automatically whenever we are not doing an active task, even for a second (rest, breaks)", 2),
    ("Almost identical to the brain system for social thinking: it makes us think about other people's thoughts, feelings and goals", 2),
    ("Purpose: evolution's 'bet' - it prepares us for the next social situation, though the brain uses much energy", 1)],
   "Whenever we stop doing an active task - even for a second, such as a pause between two maths problems - the brain switches automatically into a pattern called the default network. This pattern is almost the same as the one the brain uses for social thinking, so in our free moments the brain turns to thinking about other people's minds: what they think, feel and want, and how we relate to them. Lieberman explains that evolution has 'bet' that the best use of spare moments is to prepare for what comes next socially, even though the brain uses a lot of energy to do it."),
cq(3, "Question II. 3. Consider the ways in which a person's identity can be associated with his group \"membership\".",
   [("Groups (family, tribe/ community, school, religion, nation, team) give a sense of who we are and where we belong", 2),
    ("They shape values, language, customs, behaviour and pride; being accepted gives self-worth, rejection gives pain (E. O. Wilson)", 2),
    ("Relevant example (e.g. a Bhutanese identity through gho/kira, Dzongkha, village and family)", 1)],
   "A person's identity is shaped largely by the groups he belongs to - family, village or community, school, religion, profession, sports team and nation. These groups give him a sense of who he is and where he belongs, and they pass on values, language, customs and ways of behaving. Being accepted by the group gives self-worth and security; being cut off from it causes pain, which is why Wilson says solitude puts a person 'on the road to madness'. For example, a Bhutanese is identified by family and village, by speaking Dzongkha, wearing the gho or kira and following driglam namzha."),
cq(4, "Question II. 4. What does the author mean when she comments that in recent decades, societies have become more individualistic? Explain in your own words citing an example.",
   [("Meaning: people focus on themselves, their own goals and wealth, rather than on family and community; social connections dissolve", 2),
    ("Signs from the passage: volunteer less, entertain guests less, marry less, fewer children, fewer close friends", 2),
    ("An example (passage or Bhutan)", 1)],
   "She means that as societies became richer, people began to live more for themselves - their own careers, comfort and money - and less for family, friends and community, so social ties have weakened. She shows this through people volunteering less, inviting guests home less, marrying less, having fewer children and having fewer close friends. For example, in Thimphu today many neighbours in apartment blocks hardly know each other, whereas in a village people help one another in farm work, rituals and difficult times."),
cq(5, "Question II. 5. Which attitude among the young Americans today is seen as detrimental to personal and social relationships, according to the passage above? Do you think the same applies to the Bhutanese youth? (2 + 3 marks)",
   [("The attitude: materialism - valuing being very well-off financially over starting a family and helping others (81% in 2012)", 2),
    ("Own opinion on Bhutanese youth with reasons", 2), ("An example", 1)],
   "The passage says young Americans increasingly put material values first: in 2012, 81% of college freshmen ranked being 'very well-off financially' as most important, above starting a family and helping others, and this sacrifices personal relationships. To some extent the same applies to Bhutanese youth. Many now chase well-paid jobs, migrate to cities or abroad (for example to Australia) and spend more time online than with family, so traditional ties weaken. However, family bonds, community festivals and Buddhist values of compassion are still strong in Bhutan, so the trend is not yet as deep as in America."),
cq(6, "Question II. 6. \"The more individuals endorse materialism as a positive life value, the less happy they are with their lives.\" To what extent do you agree with this statement? Justify your position in not more than 100 words.",
   [("Clear position (agree, disagree or partly)", 1), ("Reasons with explanation (e.g. endless wanting, comparison, neglect of relationships; money meets basic needs)", 3),
    ("Example and within about 100 words", 1)],
   "I largely agree. Money is needed for food, shelter and education, so it brings some happiness up to a point. But people who make wealth their main goal are never satisfied: there is always a bigger house or newer phone, and constant comparison breeds envy and stress. Chasing money also takes time from family and friends, the real sources of happiness, as the passage shows. Bhutan's Gross National Happiness reflects this: well-being comes from balance, relationships and values, not possessions alone. (about 90 words)"),
pair("C1-1", "\"Everyone in that gewog was (affected, effected) by the flash floods.\"", ["affected", "effected", "affecting", "effective"], "A", "'Affect' (verb) means to influence or harm; 'effect' as a verb means to bring about."),
pair("C1-2", "\"The two brothers divided the property equally (among, between) themselves.\"", ["among", "between", "amid", "beside"], "B", "'Between' is used for two people or things; 'among' for more than two."),
pair("C1-3", "\"Keep the papers in a secure place so that you will not (lose, loose) them.\"", ["lose", "loose", "loss", "lost"], "A", "'Lose' (verb) means to misplace; 'loose' means not tight."),
pair("C1-4", "\"The dog is trying to bite (it's, its) own tail.\"", ["it's", "its", "its'", "it is"], "B", "'Its' is the possessive; 'it's' means 'it is'."),
pair("C1-5", "\"She works at her shop (beside, besides) attending NFE classes.\"", ["beside", "besides", "besides of", "aside"], "B", "'Besides' means in addition to; 'beside' means next to."),
fill("C2-1", "The defendant felt the sentence was too ______ for the minor ______.", ["harsh ... exploit", "rigorous ... infringement", "lenient ... indulgence", "frivolous ... offensive"], "B", "'Too rigorous (severe) for a minor infringement (breach of a rule)' - the only pair where both words fit; an 'exploit' is a daring deed, not an offence."),
fill("C2-2", "The ______ in the response to his query left him ______ of the company's efficiency and sincerity.", ["ambiguity ... sceptical", "clarity ... cynical", "promptness ... indecisive", "hesitation ... intimidated"], "A", "An unclear (ambiguous) reply would make him doubtful (sceptical) of the company."),
fill("C2-3", "After the intervention of the mediator, the two disputing parties were in a more ______ mood to sit down and resolve their differences.", ["aggressive", "conciliatory", "revengeful", "calm"], "B", "'Conciliatory' means willing to make peace; 'more calm' is also unidiomatic (calmer)."),
fill("C2-4", "His casual clothes looked ______ in the formal atmosphere of the official meeting.", ["elegant", "incongruous", "uproarious", "sombre"], "B", "'Incongruous' means out of place."),
fill("C2-5", "Orthodox societies are usually ______ about their beliefs in tradition and culture.", ["cynical", "lackadaisical", "dogmatic", "erroneous"], "C", "'Dogmatic' means firmly and unquestioningly holding beliefs."),
verb("CN1", "\"The number of students in our class (has/ have) increased this year.\"", ["has", "have", "are", "were"], "A", "'The number of' + plural noun takes a singular verb, because the subject is 'the number': 'has increased'. ('A number of students have ...' would be plural.)", real=False),
verb("C3-2", "\"Neither he nor his sister (has/ have) any idea about the surprise party.\"", ["has", "have", "having", "are"], "A", "With 'neither ... nor' the verb agrees with the nearer subject, 'his sister' (singular): 'has'."),
verb("C3-3", "\"The policemen (has/ have) nabbed the suspect.\"", ["has", "have", "is", "was"], "B", "'Policemen' is plural: 'have nabbed'."),
verb("C3-4", "\"Pasang, who knows the villagers, (visit/ visits) them during weekends.\"", ["visit", "visits", "visiting", "have visited"], "B", "The subject is 'Pasang' (singular); the clause 'who knows the villagers' does not change it: 'visits'."),
verb("C3-5", "\"They (lived/ have been living) in that house till last year.\"", ["lived", "have been living", "have lived", "are living"], "A", "'Till last year' marks a finished past period, so the simple past is needed: 'lived'."),
dict(key="D1", real=True, type="descriptive", marks=20, topic="Precis writing",
     stem="Given below is an extract from C. Northcote Parkinson's Mrs Parkinson's Law (about 470 words). Read it carefully and write a précis in not more than 150 words: in one paragraph, including the main points, with a short title. (20 marks)\n\n" + PRECIS,
     key_points=[("Suitable short title", 2), ("Two forms of self-expression: inborn emotional outlet (baby's wail, oath, chatter) - first aim of talk is to release emotion", 4),
                 ("Learnt purposeful communication from about five: imagine the listener, choose words for the purpose; in practice a mixture of purposeful and spontaneous", 5),
                 ("Debate (Quakers' tests: true, kind, necessary vs. honest spontaneity) and the answer: we are not good enough, so we suppress first reactions for acceptable ones", 5),
                 ("One paragraph, own words, within 150 words, correct language", 4)],
     model="""Title: Why We Guard Our Tongues
We express ourselves in two ways, one natural and one learnt. From infancy we feel the urge to release emotion: a baby's cry, a child's jumbled story, an angry oath or idle chatter has no aim except to relieve feelings we cannot hold in, and people will even talk to a dog rather than stay silent. From about the age of five we also learn purposeful speech: we imagine the listener's knowledge and beliefs and choose words, tone and emphasis to inform or influence him. In practice our talk mixes purpose with spontaneity. Some, like the early Quakers, speak only what is true, kind and necessary; others prefer honest spontaneity to hypocrisy. Yet few of us are pure enough for that, since our unguarded thoughts are often selfish or harsh, so we have learnt to suppress first reactions and offer acceptable ones instead. (about 143 words)"""),
]
