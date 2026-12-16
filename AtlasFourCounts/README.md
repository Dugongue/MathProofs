# Four counting arguments for planar sets, determinants, masks and packings

*Research proofs for independent review*

The numbers refer to [ProofAtlas, December 13 edition 36, status correction 5](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json). The results differ in scope. A finite evaluation formula, an algorithmic improvement and a sharper density bound do not establish four previously unknown extremal laws.

## What the proofs give

* [344 · Planar k-sets](Sweeps.md) gives an exact finite formula for every $n,k$ by recovering all joint sign patterns from fixed matrix signatures. An open semicircle calculation at size $O(k/\epsilon)$ gives relative error at most $\epsilon$ for all larger sizes. The estimate is uniform, and the finite calculation is expensive. The simpler asymptotic growth in $k$ remains unresolved.
* [379 · Hadamard maximal determinants](Determinants.md) gives a polynomial-space algorithm computing $D(n)$, counting the labelled maximizers and listing all of them in $\exp(O(n^2/\log n))$ time. A counting theorem permits variable Gram entries with total squared off-diagonal correlation at most $n^{2+\delta}$ for every fixed $\delta<1$. The algorithm does not classify the extremal designs or settle Hadamard existence.
* [399 · Kazhdan–Lusztig polynomials](Masks.md) gives a nonrecursive rule for every Coxeter system, using one trace projector on a word. A second statistic refines the coefficients with monotonicity on each layer. The finite-set question already has an answer in [Shunia's preprint](https://hexagonmath.org/pdf/2612.01387v1), whose endpoint results enter the proof. The rule uses a global linear test.
* [493 · Regular tetrahedron packing](Packing.md) gives a proposed upper density bound of $0.999999872$ by integrating variable radii along edges. It also gives an exact convergent series with explicit errors using compatible words. The bound improves on [Zhang and Yang](https://hexagonmath.org/pdf/2612.02294v1) using their disk estimates. The finite series has very large terms to compute. We do not identify the optimal arrangement or establish optimality of the best candidate.

## Checking the work

[Finite checks](Checks.md) compare sweep changes with direct scoring, test determinant traversal through order six, construct the projector for a three-letter word, and check the packing constants. The Universal Engine uses its arithmetic and finite constraint solvers to replay selected examples in each problem. [Disk inequalities](Disks.md) independently implements the numerical part of Zhang and Yang's Lemma 9. These calculations test specific steps. The general proofs are mathematical arguments and have not been formally verified.
