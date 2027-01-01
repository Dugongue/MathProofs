# Counting, prediction and proofs for Boolean problems

These four mathematical proofs give quantitative results on SAT and CLIQUE. **P versus NP remains unresolved.** The proofs are informal and make no claim of priority.

## How much width does an asserted clique require?

Take $k\to\infty$ with $k=o(\log n)$. Start with any CNF on at most $n^{b+o(1)}$ variables that every $(k-1)$-colorable graph can satisfy by a choice of auxiliary variables. Assert the edges of a random $k$-clique, leaving the other edges free. For each fixed integer $b\ge2$, the optimal leading constant for resolution width is $1/b$.

[Resolution and cyclic rules](Resolution.md) proves the lower bound for almost every clique and constructs encodings attaining it to leading order for every clique. The key estimate counts all tests that ever enter a family during sunflower compression. This avoids charging for repeated rounds of inference.

[Negated edges and adaptive case analysis](Clique.md) bounds how many clique inputs can have accepting terms with few negative edges of two different kinds. It also proves an asymptotic $k/2$ lower bound on the number of splits along a proof path for certifying a circuit output on a clique interval. A matching construction uses auxiliary symbols. The proof restrictions matter even for a circuit that gives the correct output on every completion.

## What information suffices for SAT?

[Counting from the distinct values of a violation sum](Counting.md) gives deterministic exact counting in $2^{O(kr)}$ times a polynomial in input size for width $k$ and $r$ distinct positive violation costs. With supplied rational weights the algorithm discovers the costs. With hidden positive real weights it needs a promised bound on their number. The proof also classifies the smallest nonempty solution sets and gives a conditional lower bound under sparse ETH.

[Predicting disjunctions on Walsh blocks](Prediction.md) constructs a polynomial-size family of signed Walsh matrices. No single sign function of a row can attain absolute correlation at least $1/\sqrt{k}$ with every column on every block in the family, for $k$ a power of four at least $64$. A polynomial-time predictor reaching this threshold just on the true column for each tuple with one satisfiable position would suffice to decide SAT. The existence of such a predictor is equivalent to $\mathrm P=\mathrm{NP}$. The combinatorial theorem is unconditional.

The letters $k$ and $n$ are local to each proof. The counting bound needs control of the violation costs. Neither circuit argument supplies a simulation of unrestricted decision by narrow proofs.
