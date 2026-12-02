# Tensor ranks, isomorphism, and algebraic proof complexity

This collection gives two answers about order-independent tensor-rank comparisons, exact rank formulas for a four-block family, and new algorithmic and proof-size results in the Grochow program. The results below use different input and output models. Each proof states its model and hypotheses.

## Rank comparison questions

- **Chen–Zhao §7.3.** The two-sided comparison of analytic and geometric rank fails with order-independent constants. Binary diagonal tensors have rounded analytic rank one and geometric rank \(2^{d-2}\). The diagonal family and the determinant together also rule out any multiplicative normalization depending on the order and field, even with rounding. [Proof](AnalyticGeometricRank.md) · [Question](https://arxiv.org/html/2607.21015v1#S7.SS3)
- **Lampert–Moshkovitz Problem 2, finite-field clause.** The same diagonal family gives \(A(d)\ge 2^{d-2}\) for the partition-rank ratio with rounded analytic rank. The geometric clause already follows from the later Chen–Zhao determinant bound. [Proof](AnalyticGeometricRank.md) · [Problem 2](https://drops.dagstuhl.de/storage/00lipics/lipics-vol362-itcs2026/html/LIPIcs.ITCS.2026.90/LIPIcs.ITCS.2026.90.html)
- **Four-block border ranks.** An explicit family over every field has ordinary homogeneous strength and partition rank \(4m\), with geometric border versions both \(3m\). The proof also gives a general formula for the strength of a quartic with sufficiently high-rank quadratic coefficients in disjoint variables. The initial deformation is due to Baily and Danelon. [Proof](FourBlockBorderGap.md) · [Baily–Danelon, §4.2](https://arxiv.org/html/2610.28792v1#S4.SS2)

## Form-preserving isomorphism and closure intersection

- **Fixed-slice real isomorphism.** A trace rank and signature test gives deterministic polynomial bit time for arbitrary nonsingular bilinear forms at the growing vertices, including indefinite orthogonal forms and nonsymmetric forms. The algorithm computes the accepted parameter sign conditions in fixed real parameter dimension. This settles the fixed-slice regime of Chen–Grochow–Qiao–Tang–Zhang Question 1.11. [Proof](RealFormedSliceIsomorphism.md) · [Question 1.11](https://arxiv.org/html/2306.03135v2#S1.SS5)
- **Complex geometric closure intersection.** Reductive form-preserving quivers with semisimple cosquares reduce to ordinary cyclic-quiver comparison over the original Gaussian-rational coefficient field, with fixed shared special-linear slice changes. [Proof](SemisimpleCosquareClosure.md)
- **Real Euclidean closure intersection.** A rational self-dual grading constructs a closed real orbit representative in polynomial bit time for semisimple cosquares. The decision theorem allows fixed-dimensional compact real slice changes. [Proof](RealFormedOrbitClosures.md)

## Polynomial Calculus and sparse refutations

- **Regular pencils.** Nonisomorphic regular square pencils have polynomial sparse PC+INV refutations if either pencil is semisimple, over any field. For characteristic zero or characteristic greater than the matrix side, this holds with arbitrary Jordan blocks in both pencils. The size measure charges all displayed annotations and premise references. [Semisimple member](PencilInversion.md) · [Arbitrary Jordan blocks](AllRegularPencils.md)
- **Encoding-sensitive bounds.** On one explicit family of concise two-slice tensors, dropping the reverse inverse products changes ordinary sparse size from polynomial to \(n^{\Theta(n)}\) in the unit-gap case over every field. Prime-power gaps give quantitative sparse bounds for the two-sided system. [Proof](PencilSizeSeparation.md)
- **Bounded finite-field mode.** With field equations only on a forward mode of dimension \(k\), sparse PC+INV refutations have size \(q^{O(k^2)}\operatorname{poly}(n)\) over \(\mathbb F_q\). [Proof](FiniteSmallMode.md)

## Separating modules and graph reconstruction

- **Grochow–Urisman Question 1.10.** Bounded degree and supplied bounded-width rank decompositions each give a fixed-parameter algorithm for exact low-degree separator decision and Specht multiplicities. A positive instance produces a compact anchored orbit-sum generator. The original explicit monomial-list output is a distinct requirement. [Proof](AnchoredSeparators.md) · [Published question](https://arxiv.org/html/2606.26244v2#S1.SS3)
- **Fault-tolerant quadratic graph recognition.** In dimension \(d\ge16\), the norm-class graph determines the complete polarity despite unknown vertex deletions and adversarial adjacency flips whenever \(r+4e\le q^{d-4}/64\). The algorithm recognizes from raw adjacency and restores the missing vertices and the true survivor edges. [Proof](RobustQuadraticGraphs.md)

The main arguments are written proofs. Lean independently checked the Plücker identity, the commutative-ring deformation identity, and the numerical coefficient-span inequality. Exact finite graph controls compare moment compression with direct rational orbit evaluation. [Lean source](RankIdentities.lean) · [Graph controls](check_anchored.py)
