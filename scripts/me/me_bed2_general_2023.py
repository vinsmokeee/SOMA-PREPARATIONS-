"""ME B.Ed. Paper II (English Language) for GENERAL GRADUATES (B.Ed. General / Primary and B.Ed. Secondary), BCSE 2023 -
real paper (PDF sent by the founder, 29 Nov 2026). In 2023 RCSC numbered it "Paper I: English for B.Ed. General
Graduates"; from 2024 English is Paper II, so it is loaded under the latest (2025) numbering and layout and ADDED to the
paper's pattern: A essay any 1 of 2 (30, about 1000 words); B comprehension - Q I 5 MCQ (5) + Q II 6 x 5 (30) = 35;
C grammar and language 15; D precis 20 (150 words). Same marks and word limits as 2025.
Section C is asked as 4-option MCQs: Q I (choose the right word of a pair) keeps the paper's pair and adds two
distractors; Q III (verb forms) keeps the paper's three choices and adds one.
Replaced by a new question of the same kind (marked new): C Q III-1 ("A variety of beverages (has/have) flooded the
market" - both 'has' and 'have' are defended in usage guides) -> CN1.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_bed2_general_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]

BATCH = "ME B.Ed. Paper II (General Graduates, English): BCSE 2023, batch 1"
GROUP_TAG = "bedgen2023"
PAPER = "me-bed-2"
SUBJECT = "english-language"
SUBJECT_GROUP = "bed-general-graduates"
ADDS_TO_PAPER = True
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}

PASSAGE = "Read the passage below and answer the questions that follow.\n\n" + """The Rise of Artificial Intelligence in Social Media

Artificial Intelligence (AI) has become an indispensable component of the modern world, permeating various industries, including the realm of social media. With its ability to analyze vast amounts of data and understand human behavior, AI has revolutionized the way we interact, share information, and engage with social media platforms.

One of the significant contributions of AI in social media is personalized content curation. AI algorithms analyze user preferences, browsing habits, and social interactions to deliver tailored content to each individual. Social media platforms employ AI to suggest relevant posts, articles, videos, and advertisements that align with the user's interests, enhancing user experience and maximizing engagement.

Furthermore, AI plays a vital role in content moderation. Social media platforms are faced with the immense challenge of handling massive volumes of user-generated content. AI-powered systems employ natural language processing algorithms to detect and filter out harmful or inappropriate content, such as hate speech, harassment, and graphic imagery. By automating content moderation, AI helps maintain a safer and more inclusive social media environment.

Chatbots and virtual assistants are also becoming increasingly prevalent in social media. AI-powered chatbots can engage in real-time conversations with users, addressing their queries, providing customer support, and even offering personalized recommendations. This automation not only improves response times but also allows businesses to scale their customer service operations effectively.

AI algorithms are also employed in sentiment analysis, enabling social media platforms to gauge public opinion and trends. By analyzing text, emojis, and other indicators, AI can accurately determine the sentiment associated with specific topics, products, or brands. This information is valuable for businesses to understand customer preferences and adapt their strategies accordingly.

Moreover, AI has enhanced targeted advertising on social media. By leveraging user data and AI algorithms, social media platforms can deliver highly personalized advertisements to specific demographic groups or individuals. This level of precision targeting ensures that users are exposed to relevant ads, maximizing the effectiveness of marketing campaigns while providing businesses with a higher return on investment.

However, the rise of AI in social media also raises concerns and challenges. One significant concern is the potential for AI to perpetuate echo chambers and filter bubbles. AI-driven algorithms tend to prioritize content that aligns with a user's existing beliefs and preferences, creating a personalized bubble that limits exposure to diverse perspectives. This can reinforce biases and hinder critical thinking.

Another challenge is the ethical use of AI in social media. Issues such as data privacy, algorithmic bias, and the impact of AI on job displacement need to be carefully addressed. Striking a balance between personalization and privacy is essential to ensure that AI-powered social media platforms respect user privacy while delivering personalized experiences.

In conclusion, the rise of AI in social media has transformed the way we consume and interact with content. From personalized content curation to content moderation, chatbots, sentiment analysis, and targeted advertising, AI has revolutionized social media platforms, enhancing user experience and providing businesses with valuable insights. However, it is crucial to address concerns surrounding biases, filter bubbles, and ethical considerations to harness the full potential of AI while fostering a safe and inclusive social media environment."""
PRECIS = """Many people think that traditional cultures will vanish due to the rapid development of new technology. Therefore, it is useless to spend some time for preserving the traditional ways of life. To a certain point, I would agree that modern technology has brought some benefits to our life. But I disagree if we should abandon all the old-fashioned cultures, as I believe that some traditional ways are still beneficial for us.

It is a fact that many traditional ways have disappeared due to the existence of new technology. Many people have abandoned their traditional ways and equipment, as they become more productive with modern tools. For example, instead of using carts and manpower, many farmers in developed countries are using tractors and bulldozers to cultivate their plants these days. By using these machines, it saves a lot of time, money, and energy. Therefore, many people prefer to use modern technology than to maintain the traditional ways.

Despite the benefits of modern technology, some traditional ways of life are still important and valid for our lives nowadays. One of the examples is that people in the past were not concerned about honesty and integrity. In the olden days, people did business based on trust and respect, as they had no contracts signed as they lacked of paper resources and material. In this modern world, legalized agreements became an essential part of a business deal as some parties might do an illegal and inappropriate acts. These kinds of traditional cultures should be preserved and carried forward to the future generation.

In conclusion, to a certain extent, I would agree that some traditional cultures should be abandoned and replaced with technology and modern ways. But, some of the traditional ways are still valid and applicable to the modern world, and it is necessary to maintain and preserve them."""

G = "me-bed-2-bedgen2023-cp"
C, M = "passage", "mcq"

def cq(pos, stem, kp, model):
    return dict(key=f"B{pos}", real=True, type=C, marks=5, topic="Comprehension", group=G, pos=pos + 1, stem=stem + " (5 marks)", key_points=kp, model=model)

def mcq(key, stem, opts, ans, exp, real=True):
    return dict(key=key, real=real, new=not real, type=M, topic="Grammar and language", stem=stem, opts=opts, ans="ABCD".index(ans), exp=exp)

def pair(key, sent, opts, ans, exp):
    return mcq(key, "Choose the word that makes the sentence correct: " + sent, opts, ans, exp)

def syn(key, sent, word, opts, ans):
    return mcq(key, f"\"{sent}\" Choose the most suitable meaning of '{word}'.", opts, ans, f"'{word}' means '{opts['ABCD'.index(ans)]}'.")

def verb(key, sent, opts, ans, exp, real=True):
    return mcq(key, "Choose the correct form of the verb: " + sent, opts, ans, exp, real)

ESSAY = "Write an essay in about 1000 words on the following topic. (Assessed on thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5.) (30 marks)\n\n"

Q = [
dict(key="E1", real=True, type="essay", marks=30, topic="Essay writing", stem=ESSAY + "Parents choose to enroll their kids in day schools because the use of cell phones is restricted in boarding schools. Discuss how parents and teachers in Bhutan can collaborate to significantly impact students' wholesome development.",
     key_points=[("Introduction: the trend (preference for day schools, phone access) and what wholesome development means (academic, physical, social, emotional, moral/ spiritual - GNH education)", 4),
                 ("Why collaboration matters: children's time is split between home and school; consistent values and rules; phones as both tool and distraction", 5),
                 ("Ways to collaborate: regular communication (PTMs, apps/ groups), shared rules on phones and screen time, homework and study routines, joint monitoring of behaviour, wellbeing and substance/ online risks", 9),
                 ("Further ways: involving parents in school events, values education, sports, culture and community service; parenting/ digital-citizenship sessions; counselling referrals; teachers as role models", 6),
                 ("Conclusion", 3), ("Coherent essay of about 1000 words", 3)],
     model="""Outline (1000-word essay):
Introduction - Many Bhutanese parents now prefer day schools, partly because boarding schools restrict mobile phones. Whatever the school, a child's wholesome development - academic, physical, social, emotional and moral - depends on home and school working together, as GNH-inspired education intends.
Why collaboration matters - Children spend most of their waking hours split between home and school. If the two give different messages (for example about phone use, study time or values), children become confused and exploit the gaps. Phones can support learning but also bring distraction, gaming, cyberbullying and harmful content.
How parents and teachers can collaborate - Communicate regularly through parent-teacher meetings, class groups and calls, not only when problems occur; agree on shared rules for phones and screen time (no phones at meals or bedtime, use for study); set routines for homework and reading and check them together; watch jointly for changes in behaviour, wellbeing, substance use or online risks and act early, with counsellors where needed.
Beyond academics - Involve parents in school events, sports, cultural programmes and community service; hold sessions on parenting and digital citizenship; teach values such as respect, responsibility and compassion consistently at home and school; parents and teachers model the behaviour they expect, including their own phone habits.
Conclusion - Choosing a day or boarding school matters less than the partnership around the child. When parents and teachers share goals, rules and information, students grow into balanced, responsible and happy individuals."""),
dict(key="E2", real=True, type="essay", marks=30, topic="Essay writing", stem=ESSAY + "Promoting diversity and inclusivity in STEM education empowers our younger generation with a promising tomorrow. How can such an approach benefit young students and society as a whole?",
     key_points=[("Introduction: STEM and what diversity and inclusivity mean (gender, rural/ urban, economic background, disability, learning styles)", 4),
                 ("Benefits to students: equal opportunity and access, confidence and aspiration (especially girls and rural learners), diverse perspectives improve creativity and problem-solving, skills for future jobs", 9),
                 ("Benefits to society: larger talent pool, innovation that serves everyone, economic growth/ self-reliance (digital economy, GMC), reduced inequality, solving national problems (climate, health)", 9),
                 ("How to promote it: role models and mentoring, scholarships, labs and ICT in rural schools, inclusive teaching and assistive technology, challenging stereotypes, STEM clubs", 5),
                 ("Conclusion", 3)],
     model="""Outline (1000-word essay):
Introduction - STEM (science, technology, engineering and mathematics) drives the modern economy. Diversity and inclusivity mean that every learner - girls and boys, rural and urban, rich and poor, with or without disabilities - has a real chance to learn and succeed in STEM.
Benefits to students - Fair access to good teaching, laboratories and technology; confidence and higher aspirations, especially for girls and rural students who rarely see themselves as scientists or engineers; diverse classrooms where different perspectives improve creativity and problem-solving; skills for future careers in a digital economy.
Benefits to society - A larger pool of talent instead of a narrow few; innovations designed for all users; economic growth and self-reliance as Bhutan builds its digital economy and Gelephu Mindfulness City; reduced inequality and stronger social cohesion; more people able to tackle national challenges such as climate change, health and disaster risk.
How to promote it - Female and local role models and mentors; scholarships for disadvantaged learners; laboratories, ICT and connectivity for rural schools; inclusive teaching and assistive technology; challenging stereotypes about who is 'good at maths'; STEM clubs, fairs and competitions open to all.
Conclusion - Inclusive STEM education unlocks every young person's potential and builds a fairer, more innovative and prosperous Bhutan - truly a promising tomorrow."""),
cq(0, PASSAGE + """

Question I (5 x 1 = 5 marks). Write the letter of the correct answer, e.g. 6 (A).
1. What is one way in which AI has revolutionized social media?
(A) By increasing the number of social media platforms available to general users. (B) By enhancing user experience through personalized content curation. (C) By decreasing the amount of user-generated content. (D) By eliminating the need for human moderators.
2. AI contributes to content moderation on social media platforms by
(A) detecting and filtering out harmful or inappropriate content. (B) prioritizing content that aligns with a user's beliefs. (C) limiting exposure to diverse perspectives. (D) deleting all user-generated content.
3. What role do chatbots and virtual assistants play in social media?
(A) They create social media platforms with a real-time experience and offer personalized recommendations. (B) They analyze user preferences and user behaviors to recommend timely wide-ranging responses. (C) They engage in real-time conversations, provide support, and make recommendations. (D) They offer personalized advertisements to users.
4. How does AI contribute to targeted advertising on social media?
(A) By delivering highly personalized advertisements based on user data. (B) By deleting all advertisements from social media platforms. (C) By reducing the effectiveness of marketing campaigns. (D) By randomly displaying ads to users.
5. Which one of the following is one concern associated with the rise of AI in social media?
(A) The elimination of all human involvement in social media platforms. (B) The increase in social media platforms without proper regulation. (C) The decrease in user engagement on social media platforms. (D) The perpetuation of echo chambers and filter bubbles.""",
   [("1 (B)", 1), ("2 (A)", 1), ("3 (C)", 1), ("4 (A)", 1), ("5 (D)", 1)], "1 (B)  2 (A)  3 (C)  4 (A)  5 (D)"),
cq(1, "Question II. 1. Comment on how the social media landscape would be significantly different in the absence of artificial intelligence.",
   [("No personalisation: chronological/ generic feeds, harder to find relevant content, less engagement", 2),
    ("Moderation, support and advertising would be manual, slower and less precise; harmful content spreads more; businesses lose insights", 2),
    ("But fewer filter bubbles/ less data collection - a balanced comment", 1)],
   "Without AI, feeds would be chronological or generic, so users would have to search for what interests them and platforms would be less engaging. Moderation would depend entirely on human staff and user reports, so hate speech and graphic content would spread more widely and slowly be removed. There would be no chatbots for instant support, advertising would be broad rather than targeted, and businesses would lose insights from sentiment analysis. On the other hand, users would face fewer filter bubbles and less collection of their personal data, so social media might be less addictive and more varied, though less convenient."),
cq(2, "Question II. 2. What role can users play in shaping the future of artificial intelligence integration in social media?",
   [("Responsible use: report harmful content, think critically, seek diverse views (break filter bubbles)", 2),
    ("Protect privacy: manage settings and data sharing; give feedback, demand transparency and ethical AI, support regulation", 2),
    ("Their choices/ behaviour train the algorithms", 1)],
   "Users shape AI because algorithms learn from what they click, like and share. By engaging with reliable and varied content, following different viewpoints and reporting hate speech or false information, users push AI towards healthier feeds and break their own filter bubbles. They can protect their privacy by managing settings and limiting the data they share, give feedback to platforms, and demand transparency, fairness and ethical use of AI, including through support for sensible laws. Informed, responsible users make AI serve people rather than exploit them."),
cq(3, "Question II. 3. How does the rise of artificial intelligence impact user experience in social media?",
   [("Positive: personalised content, relevant ads, safer spaces through moderation, instant help from chatbots", 3),
    ("Negative: filter bubbles/ echo chambers, privacy concerns, addiction, bias", 2)],
   "AI improves user experience by showing posts, videos and ads that match each user's interests, by filtering out harmful content so platforms feel safer, and by offering instant answers and support through chatbots. However, it can also trap users in filter bubbles that show only views they already hold, reinforce bias, collect large amounts of personal data and keep users scrolling for longer than is good for them. So AI makes social media more convenient and engaging, but users must be aware of its limits."),
cq(4, "Question II. 4. Discuss the potential ethical challenges associated with artificial intelligence in social media.",
   [("Data privacy and consent; misuse of personal data", 1.5), ("Algorithmic bias and unfair treatment; filter bubbles, misinformation and manipulation of opinion", 2),
    ("Job displacement; lack of transparency and accountability; need to balance personalisation and privacy", 1.5)],
   "AI on social media relies on huge amounts of personal data, often collected without users fully understanding or consenting, which raises privacy concerns and risks of misuse. Algorithms can be biased, treating some groups unfairly in moderation or advertising, and they can trap users in echo chambers or spread misinformation that manipulates opinion. Automation may replace jobs such as moderators and customer-service staff. Because AI decisions are often a 'black box', it is hard to hold anyone accountable. Platforms must balance personalisation with privacy, fairness and transparency."),
cq(5, "Question II. 5. How does artificial intelligence contribute to sentiment analysis in social media, and what are its implications?",
   [("How: analyses text, emojis and other indicators to judge feelings about topics, products or brands; tracks public opinion and trends", 2.5),
    ("Implications: businesses understand customers and adapt strategies; governments/ organisations read public mood - but privacy, misreading sarcasm/ context, manipulation risks", 2.5)],
   "AI reads large volumes of posts, comments and emojis and classifies the feelings expressed - positive, negative or neutral - about particular topics, products or brands, so platforms can gauge public opinion and spot trends. This helps businesses understand customer preferences and adjust products and marketing, and can help organisations respond to public concerns. However, AI can misread sarcasm, slang or local languages, monitoring people's opinions raises privacy concerns, and such insights could be used to manipulate opinion, so it must be used carefully."),
cq(6, "Question II. 6. In what ways can artificial intelligence in social media contribute to a more inclusive and diverse online environment?",
   [("Moderation removes hate speech and harassment, protecting minorities and vulnerable users", 2),
    ("Accessibility tools: translation, captions, image descriptions, voice; recommending diverse perspectives to counter filter bubbles", 2),
    ("Design to reduce bias/ fair algorithms", 1)],
   "AI can filter out hate speech, harassment and graphic content, making social media safer for women, minorities and other vulnerable groups. It can make platforms accessible through automatic translation, captions for the deaf, image descriptions for the blind and voice tools. If designed well, recommendation algorithms can deliberately show users a range of perspectives and creators from different backgrounds instead of only similar views, breaking filter bubbles. Checking algorithms for bias ensures that all communities are treated fairly."),
pair("C1-1", "\"They must understand that we can only ______ by taking the offensive.\"", ["loose", "lose", "loss", "lost"], "B", "'Lose' is the verb (fail to win); 'loose' means not tight."),
pair("C1-2", "\"We went to the store, and ______ to a movie.\"", ["then", "than", "them", "thence"], "A", "'Then' shows order in time; 'than' is used in comparisons."),
pair("C1-3", "\"My father gave me one piece of ______ - 'Always be on time.'\"", ["advise", "advice", "advices", "adviser"], "B", "'Advice' is the (uncountable) noun; 'advise' is the verb."),
pair("C1-4", "\"The doctor listened to the patient's ______ using a stethoscope to check for any abnormal sounds.\"", ["breathe", "breath", "breathing in", "breathes"], "B", "'Breath' is the noun; 'breathe' is the verb."),
pair("C1-5", "\"My favourite ______ item is a colourful notepad for jotting down ideas.\"", ["stationary", "stationery", "station", "stationed"], "B", "'Stationery' means writing materials; 'stationary' means not moving."),
syn("C2-1", "The farmer set up scarecrows in the field to deter the group of crows from damaging the crops.", "group (of crows)", ["colony", "murder", "parliament", "convocation"], "B"),
syn("C2-2", "Although Zheden is much too inexperienced for the managerial position, he is a wilful young man and obdurately refuses to withdraw his application.", "obdurately", ["foolishly", "reluctantly", "stubbornly", "constantly"], "C"),
syn("C2-3", "You cannot become a certified teacher without completing the prerequisite student-teaching assignment.", "prerequisite", ["required", "optional", "preferred", "advisable"], "A"),
syn("C2-4", "Even though he'd read his manager's memo several times, he still found his rambling message ambiguous.", "ambiguous", ["ridiculous", "profound", "inspiring", "unclear"], "D"),
syn("C2-5", "The Chief Inspector got to the crux of the issue.", "crux", ["outline", "opposite", "unhealthy", "crucial point"], "D"),
verb("CN1", "\"Neither the principal nor the teachers ______ aware of the change in the timetable yesterday.\"", ["was", "were", "is", "be"], "B",
     "With 'neither ... nor' the verb agrees with the nearer subject ('teachers' - plural), and 'yesterday' needs the past: 'were'.", real=False),
verb("C3-2", "\"This evidence proved that her brothers-in-law (was/ were/ are) studying well.\"", ["was", "were", "are", "is"], "B", "'Brothers-in-law' is plural and the sentence is in the past: 'were'."),
verb("C3-3", "\"She dropped the package and eagerly (tear/ tore/ torn) back the brown paper wrapping.\"", ["tear", "tore", "torn", "tearing"], "B", "Past simple, parallel with 'dropped': 'tore'."),
verb("C3-4", "\"The teacher, as well as the students, (are/ were/ is) responsible for mass plantation in the school.\"", ["are", "were", "is", "be"], "C", "The subject is 'the teacher' (singular); 'as well as the students' does not change it: 'is'."),
verb("C3-5", "\"The university professor, who has published several research papers, (teaches/ taught/ teach) advanced physics to graduate students every day.\"", ["teaches", "taught", "teach", "teaching"], "A", "Singular subject and a habitual present action ('every day'): 'teaches'."),
dict(key="D1", real=True, type="descriptive", marks=20, topic="Precis writing",
     stem="Read the information given below carefully and write a précis in not more than 150 words: in one paragraph, including the main points, with a short title. (20 marks)\n\n" + PRECIS,
     key_points=[("Suitable short title", 2), ("Some argue traditional cultures will vanish with technology so preserving them is useless; the writer partly agrees technology brings benefits but disagrees with abandoning all tradition", 5),
                 ("Technology has replaced many traditional ways because it is more productive (e.g. tractors instead of carts), saving time, money and energy", 4),
                 ("Some traditions remain valuable (e.g. business based on trust, honesty and integrity, now replaced by legal contracts) and should be preserved for future generations; conclusion: replace some, keep the useful ones", 5),
                 ("One paragraph, own words, within 150 words, correct language", 4)],
     model="""Title: Keeping the Best of Tradition
Some people believe that, because technology is developing rapidly and traditional cultures will disappear anyway, there is no point in preserving them. The writer accepts that modern technology has brought benefits but argues that not all traditions should be abandoned. Many old ways have indeed vanished because modern tools are more productive; farmers in developed countries, for example, now use tractors instead of carts and manual labour, saving time, money and energy. However, some traditional values remain important. In the past, business was conducted on trust, honesty and respect without written contracts, whereas today legal agreements are needed because some people act dishonestly. Such values should be preserved and passed on. The writer concludes that while some traditional practices may give way to technology, those that remain useful in the modern world must be maintained. (139 words)"""),
]
