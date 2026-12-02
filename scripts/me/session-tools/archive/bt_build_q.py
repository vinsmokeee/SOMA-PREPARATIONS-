import json,sys
S=sys.argv[1]
d=json.load(open(S+'/t3_2015a/json/Biotech.json'))
m={x['n']:x for x in d['mcq']}
m[30]['opts'][3]='Boyer and Cohen'
m[25]['opts'][3]='The Flavr Savr tomato'
m[29]['opts'][1]='Mendel'
mcq=[m[n] for n in range(1,30)]  # MCQ 30 repeats live 2023 MCQ 28 (restriction enzymes discovered by)
rest='''PART II - Short Answer Questions (20 marks)
This part has 4 Short Answer Questions. Answer ALL the questions. Each question carries 5 marks. Mark for each sub-question is indicated in the brackets.

1. How does Biology differ from Biotechnology? Describe briefly applications of modern biotechnology in (1 x 5 = 5 marks)
a) Microbes
b) Plant
c) Animal
d) Health

2. What are the basic steps of polymerase chain reaction (PCR)? Explain. Why are thermostable polymerases used in PCR? Write two applications of PCR. (3+1+1 = 5 marks)

3. Write short notes on the following: (1 x 5 = 5 marks)
a) Transgenic plants / GM plant
b) GM food
c) Genomic DNA library
d) Cloning
e) Somatic hybrid

4. What is the key function of mitosis? What are the two key functions of meiosis? Who defined the law of "Independent Assortment" and the law of "Segregation of Characteristics"? Explain each law. (1+1+3 = 5 marks)

SECTION B
Case Study
Choose either Case I OR Case II from this section. Each case study carries 50 marks. Mark for each sub-question is indicated in the brackets.
Case I
You are a researcher in one of the research centres of the Renewable Natural Resources Research and Development Centre (RNR-RDC) of the Ministry of Agriculture and Forests. In this context answer the following.

1. You made a monohybrid cross of red and white flowers and got only red flowers in the F1 generation. F2 plants were selfed, which produced progenies having red flowers and white flowers. Explain the basis of using RR and rr symbols to represent the genotype of plants of the parental generation. What does it tell us about the nature of the alleles involved? Justify your answer. (10 marks)

2. Is the use of genetic engineering different from classical breeding of plants and animals? Explain in brief how plant breeding developed from the past to current advancements with a view of GMO. Is GMO the answer to current agricultural problems? (2+4+4 = 10 marks)

3. In a certain population, the frequency of three genotypes is as follows: BB 22%, Bb 62%, bb 16%. What is the likely frequency of the B and b alleles? (5 marks)
(The printed RCSC paper left out the genotype table; the standard textbook data are used here.)

4. In animal husbandry, if two closely related animals are mated for a few generations, it results in loss of fertility and vigour. Why is it so? Given below are the events that are observed in an artificial hybridisation programme: (a) re-bagging; (b) selection of parents; (c) bagging; (d) dusting the pollen on stigma; (e) emasculation; (f) collection of pollen from male parent. Arrange them in the correct sequential order in which they are followed in the hybridisation programme. (2+3 = 5 marks)

5. You are given wheat cultivar A with a resistance gene for stripe rust disease of wheat and cultivar B, which is susceptible to the same disease but has other desirable traits liked by Bhutanese farmers. Explain the conventional breeding and selection methods, together with biotechnology tools, used to obtain a cultivar resistant to stripe rust that keeps all the desirable traits liked by our farmers. (10 marks)

6. Assume that there is an insect problem in rice-growing areas in Bhutan. One of the international research centres working on rice has genetically engineered a GMO rice which is resistant to that particular insect. This GMO can solve the problem of this insect infestation on rice; however, there is gene flow from this insect-resistant rice which can be transferred to another native plant in the community. Would you bring that GMO for Bhutanese farmers? Explain, keeping in mind the Seed Act of Bhutan. (10 marks)

Case II
You have been given all the resources used in the application of biotechnology in the Ministry of Agriculture and Forests. Answer the following, to be utilised in the breeding and pathological aspects.

1. What is plant tissue culture? List the various steps involved in it and the factors affecting propagation. How would you use this technique to produce virus-free potato plants? (3+3+4 = 10 marks)

2. What is MAS? Expand it. How will you use marker-assisted breeding in producing a cultivar resistant to diseases? Explain, keeping in mind new developments of biotechnology in plant breeding, why it is preferred over conventional breeding. (2+4+4 = 10 marks)

3. Expand GMO. Is biotechnology fundamentally different from other breeding techniques, and does it pose unacceptable risks? How is a GMO different from a hybrid? (10 marks)

4. In order to obtain the F1 generation, Mendel pollinated a true-breeding, say, tall plant with a true-breeding dwarf plant. But for getting the F2 generation, he simply self-pollinated the tall F1 plants. Why? (5 marks)

5. Describe the role of Agrobacterium tumefaciens in transforming a plant cell. What do you understand by the term bio-pesticide? Name and explain the mode of action of Bt toxin. (2+1+2 = 5 marks)

6. For producing a recombinant protein (for therapeutic purposes) on a large scale, which vector would you choose - a low-copy-number or a high-copy-number vector - and why? Give any two microbes that are useful in biotechnology. How are alleles of a particular gene different? Explain its significance. Based on genomic studies, why do people say that different species and organisms had a common ancestor? (2+1+3+4 = 10 marks)
'''
json.dump({'mcq':mcq,'repeats':[30],'rest':'\n'+rest},open(S+'/t3_2015a/biotech2015_questions.json','w'),ensure_ascii=False,indent=1)
