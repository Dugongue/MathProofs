# Closed real quantifiers, geometric decision problems, random walks and quantum faces

These are proposed proofs. The guide groups problems that share an argument and distinguishes general theorems from special cases. The cited works supply the questions and prior results. The notes have undergone internal review. Priority and external verification remain open.

## Real quantifiers and computational geometry

* [Closed cubes at every fixed level](matrix/Proof.md) addresses Schaefer and Štefankovič's Conjecture 1.5. A nested family of compact semialgebraic sets covering a cube of dimension $d$ can be tested using neighborhoods at $d+1$ successively smaller scales. [Sharpness](matrix/Sharpness.md) shows that this many can be necessary for the test.
* [Hausdorff matching](matrix/Matching.md) applies the third level to translations (A43) and ambient Euclidean isometries (A-Open6). Both tests are proposed to be $\exists\forall\exists\mathbb R$-complete, already on compact inputs. The same note gives a separate mixed real–Boolean–real classification of VC dimension (A-Open5). It leaves the equivalence of the mixed and unrestricted prefixes undecided.
* [Existence of an isolated point](matrix/Isolated.md) gives $\exists\forall\mathbb R$-completeness for A-Open3, even on compact quartic zero sets. This argument needs only the previously known second level. It uses a perturbation with finitely many stationary candidates and attaches a circle for every counterexample.

## Random walks

[Recurrence and transience as the law varies](prob/Proof.md) classifies both homotopy types in the finite-step abelian setting. This answers the linked questions following Example 6.4 and numbered 6.7, 6.8, 6.11 and 6.13 of Li, Mossel and Weiss. For finite step sets on arbitrary groups there is at most one circle up to homotopy among all transient components, with all other components contractible. Every finite nonempty simplicial complex can occur as the recurrence locus. Extensions include fixed groups, undecidability, infinite supports and spatial variation. These address directions in Question 6.15.

## Quantum information

[Faces of separable states](quant/Proof.md) addresses Chen and Đoković's Conjecture 3 and Open problems 1, 3 and 5. It gives a five-qubit counterexample of dimension 967 against 960, maximal simplex faces in three qubits, a classification of facial exposure and a dimension formula for generic sections. The facet subquestion of Problem 4 is answered. The full extrema in Problem 4 remain open here.

## Graph spectra

[Mycielski constructions](graph/Proof.md) gives a counterexample to the inclusion asked about in Csonka and Simonyi's Question 5. One spectral point agrees on pairs of graphs and distinguishes their Mycielski constructions with an unbounded ratio of logarithmic gains. The general strict-increase question for Shannon OR-capacity remains outside this result.

## Checking the arguments

Run each script with standard Python 3.10 or later, with assertions enabled. The [quantum rank certificates](quant/Check.py) supply finite linear algebra used in the proof. The other scripts give additional checks of [scale and matching examples](matrix/Check.py), [first derivatives](matrix/JetCheck.py), [walks](prob/Check.py) and [the graph construction](graph/Check.py). Finite tests alone do not establish the general theorems. [Recorded outputs](Results.txt) and [file hashes](SHA256.txt) are included.
