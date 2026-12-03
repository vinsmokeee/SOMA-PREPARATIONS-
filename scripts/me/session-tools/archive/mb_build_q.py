"""Build the load_questions_only.py input for BCSE 2013 Technical Paper III Microbiology (exam 14 Oct 2013)."""
import json,sys
S=sys.argv[1]
d=json.load(open(S+'/t3_2013b/json/Microbiology.json'))
m={x['n']:x for x in d['mcq']}
assert sorted(m)==list(range(1,31)) and all(len(x['opts'])==4 for x in m.values())
# Text fixes (typos/extraction)
m[8]['opts'][1]='Melts only at 100 °C'
m[12]['stem']='What is the color of Gram-positive bacteria on a Gram staining?'
m[28]['opts'][1]='Antony van Leeuwenhoek'
# Repairs of flawed options (noted in the answers file 'flaw' field):
m[4]['opts'][1]='Contains three phosphate groups'          # printed 'three high energy phosphate bonds' (ATP has two) made d wrong
m[8]['opts'][2]='Is a polysaccharide obtained from red algae (seaweeds)'  # printed 'Toxic to many microbes' was a second NOT-characteristic
m[8]['opts'][3]='Solidifies at about 42 °C on cooling'     # printed 'E. Solidifies at 45oC' (stray 'E.'; agar gels at about 32-42 °C)
m[9]['opts'][3]='Microorganisms have a metabolism that is generally similar to that of higher plants and animals'  # printed 'always' made d a second NOT-reason
REPEATS=[27]  # MCQ 27 (germ theory of disease) repeats live Microbiology 'Who postulates the "Germ theory of diseases"?'
mcq=[m[n] for n in range(1,31) if n not in REPEATS]
rest='''PART II - Short Answer Questions (20 marks)
Answer ALL the questions. Each question carries 5 marks.

1. What are the main ecological roles of bacteria?

2. What are the uses of fungi for some industries?

3. A person has antibodies against the measles virus. Identify three ways in which these antibodies could be acquired.

4. Skin has some characteristics that make it a good nonspecific defense mechanism. Name them and tell how each works.

SECTION B
Case Study
Choose either Case I or Case II from this section. Each case carries 50 marks. Mark for each sub-question is indicated in the brackets.
CASE I
Food safety inspectors from Punakha Dzongkhag report to their central food safety laboratory at Yusipang concerning several individuals with severe gastroenteritis after dining out in a restaurant at Khuruthang. Stool samples of the affected individuals tested positive for E. coli O157:H7. The food safety laboratory at Yusipang launches an investigation into the cause of the illnesses.
As a microbiologist with the food safety testing laboratory, it is your job to determine how widespread the outbreak has become, the source of infection, and the means to halt the outbreak. This involves interviewing food-borne illness victims, determining common exposures, determining what potential vehicles (food, individuals, environmental samples, other) should be tested, interpreting laboratory results, helping to determine necessary actions to stop the outbreak, and helping to determine actions necessary to prevent future outbreaks.
Meanwhile, additional cases of severe gastroenteritis have been reported in the region. More people may become sick if you cannot identify the source quickly and recommend actions necessary to stop the outbreak. The public is counting on you to solve this case.
Question 1 (20 marks)
Aside from talking with individuals who contracted E. coli O157:H7 infection, who else should you interview and what further steps would you take to help determine what could have been the source of the illness versus what did not cause illness?
Question 2 (10 marks)
One of the individuals whose stool sample tested positive for E. coli O157:H7 is a food handler in a restaurant. What additional measures should be taken to protect the public? In brief, state some microbiological methods you would employ to reconfirm that the cause of illness is indeed E. coli O157:H7.
Question 3 (10 marks x 2 = 20 marks)
After this outbreak, various groups with a stake in this issue met to discuss appropriate actions for consumer protection with this type of product. Two alternatives were discussed as shown below. Which of these do you favour? State the reason(s) for your opinion.
(i) Label the product with a warning that it might contain microorganisms that can cause illness.
(ii) Require treatment to kill pathogenic bacteria prior to distribution to the consumer.
CASE II
Doctors in India aren't surprised that the Super Bug probably originated there. Drug control there is poor and common antibiotics have become ineffective in India. Some reasons may be because people can buy powerful antibiotics over the counter, leading to overuse. They also take small doses and discontinue treatment in order to save money. There are no current antibiotics, nor any in development, that can kill the New Delhi Super Bug on their own.
Question 1 (20 marks)
What do you think could allow some of the bacteria to live even in the presence of antibiotics? (Hint: Are all the bacteria in a population the same? How might they differ?)
Question 2 (20 marks)
What are the biological, social, or cultural factors that may have influenced the increased resistance of this strain of bacteria to antibiotics?
Question 3 (10 marks)
What measures could you think of to prevent overuse of antibiotics?
'''
json.dump({'mcq':mcq,'repeats':REPEATS,'rest':'\n'+rest},open(S+'/t3_2013b/microbio2013_questions.json','w'),ensure_ascii=False,indent=1)
print(len(mcq),'MCQs; repeats',REPEATS)
