"""ME Technical Paper II (General Subject Knowledge), ICT group: NEW questions, batch 2.
Written by Claude (not from a real paper): 3 five-mark short answers for Part II (database normalisation, a C program with
sample run, symmetric versus asymmetric encryption), each with a model answer and marking guide. They avoid the Part II
questions of 2019-2025. The C program was compiled and run with gcc. Standard textbook content in Claude's own words;
flagged for an ICT editor to check.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical2_common.py"))
RUBRIC, build_q = _c["RUBRIC"], _c["build_q"]

BATCH = "ME Paper II (Technical, ICT): new questions, batch 2"
GROUP_TAG = "ictnew2"
PAPER = "me-technical-2"
SUBJECT = "general-subject-knowledge"
SUBJECT_GROUP = "ict"
MIN_WORDS = 0
ADDS_TO_PAPER = True
GROUP_TIMING = {"duration": 90, "reading": 15, "max_marks": 100}
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "ICT: general subject knowledge"
PATTERN = [
    {"title": "Part I: Multiple choice questions", "type": "mcq", "count": 70, "marks_each": 1, "answer_any": None},
    {"title": "Part II: Short answer questions", "type": "short_answer", "count": 6, "marks_each": 5, "answer_any": None},
]
FLAG = "Reviewer note: written by Claude, flagged for an ICT editor to check; standard textbook content."

SAQ = [
 dict(marks=5, stem="""What is database normalisation? A table Orders(OrderID, CustomerName, CustomerPhone, ProductID, ProductName, Qty) stores every order line in one table.
a) State the purpose of normalisation. (1 mark)
b) Explain 1NF, 2NF and 3NF briefly. (2 marks)
c) Split the table into 3NF tables, showing the primary keys. (2 marks)""",
      kp=[("a) Reduces redundancy and update, insert and delete anomalies; keeps data consistent", 1), ("b) 1NF: atomic values, no repeating groups; 2NF: 1NF plus no partial dependence of non-key attributes on part of a composite key", 1), ("b) 3NF: 2NF plus no transitive dependence (non-key attribute depending on another non-key attribute)", 1), ("c) Customer(CustomerID PK, CustomerName, CustomerPhone); Product(ProductID PK, ProductName)", 1), ("c) Orders(OrderID PK, CustomerID FK) and OrderLine(OrderID, ProductID, Qty; PK = OrderID + ProductID, both FKs)", 1)],
      model="""a) Normalisation organises data into related tables to remove redundancy and avoid insertion, update and deletion anomalies, so the data stay consistent and use less space.
b) First normal form (1NF): every column holds a single (atomic) value and there are no repeating groups. Second normal form (2NF): the table is in 1NF and every non-key attribute depends on the whole of the primary key, not on only a part of a composite key. Third normal form (3NF): the table is in 2NF and no non-key attribute depends on another non-key attribute (no transitive dependency).
c) In the given table the customer details depend on the order and the product name depends only on ProductID, which causes repetition. Split into: Customer(CustomerID PK, CustomerName, CustomerPhone); Product(ProductID PK, ProductName); Orders(OrderID PK, CustomerID FK); OrderLine(OrderID FK, ProductID FK, Qty) with the primary key (OrderID, ProductID). Now a customer's phone or a product's name is stored once only.""",
      issues=[FLAG]),
 dict(marks=5, stem="""Write a C program that reads a positive integer and prints whether it is a prime number. Show the output for the input 29 and for the input 21. (5 marks)""",
      kp=[("Correct declarations, input with scanf and prompt/headers", 1), ("Handles numbers less than 2 as not prime", 1), ("Loop from 2 while i*i <= n (or up to n/2) testing n % i == 0, with a flag and break", 2), ("Correct output messages: 29 is prime; 21 is not prime (3 x 7)", 1)],
      model="""#include <stdio.h>
int main(void) {
    int n, i, isPrime = 1;
    printf("Enter a positive integer: ");
    scanf("%d", &n);
    if (n < 2)
        isPrime = 0;                 /* 0 and 1 are not prime */
    for (i = 2; i * i <= n; i++) {
        if (n % i == 0) {            /* a divisor was found */
            isPrime = 0;
            break;
        }
    }
    if (isPrime)
        printf("%d is a prime number\\n", n);
    else
        printf("%d is not a prime number\\n", n);
    return 0;
}
Output for input 29: 29 is a prime number (no divisor from 2 to 5). Output for input 21: 21 is not a prime number (21 % 3 == 0, so the loop stops at i = 3).""",
      issues=[FLAG, "Program compiled and run with gcc for the inputs 29 and 21."]),
 dict(marks=5, stem="""Differentiate between symmetric-key and asymmetric-key (public-key) encryption. Give one example algorithm of each and explain how HTTPS uses both. (5 marks)""",
      kp=[("Symmetric: one shared secret key for both encryption and decryption; fast; key distribution problem; e.g. AES, DES", 1.5), ("Asymmetric: key pair, public key encrypts (or verifies) and private key decrypts (or signs); slower; no need to share a secret; e.g. RSA, ECC", 1.5), ("HTTPS/TLS: server sends a certificate with its public key; asymmetric cryptography (certificate check and key exchange) sets up a session key", 1), ("The session key then encrypts the data with fast symmetric encryption (e.g. AES); gives confidentiality, integrity and server authentication", 1)],
      model="""In symmetric-key encryption the same secret key is used to encrypt and decrypt. It is fast and suited to large amounts of data, but the two parties must share the key safely; examples are AES and DES. In asymmetric-key encryption each user has a key pair: the public key, which can be shared openly, and the private key, which is kept secret. Data encrypted with the public key can be decrypted only with the private key (and digital signatures work the other way round). It removes the need to exchange a secret in advance but is much slower; examples are RSA and elliptic-curve cryptography.
HTTPS uses TLS, which combines both. When a browser connects, the server sends a digital certificate holding its public key, which the browser checks against a trusted certificate authority. Asymmetric cryptography is used in the handshake to authenticate the server and agree a shared session key. After that, the data of the session is encrypted with the fast symmetric key (for example AES), giving confidentiality, integrity and server authentication.""",
      issues=[FLAG]),
]

Q = build_q("[]", {}, TOPIC, (), SAQ)
