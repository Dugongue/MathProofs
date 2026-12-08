# Integer bilinear systems with two left unknowns are NP-complete; binary form equations are in NP

**Status: written proof, not independently audited; uses statements announced without public proof and conditional literature discharged by them.**

## Question

BLIN_r asks: given integer matrices A_1, …, A_r and a vector c, is there x ∈ Z^r and y ∈ Z^N with (Σ x_i A_i) y = c? BLIN_1 is in P, BLIN_2 is decidable and NP-hard under deterministic reductions, and BLIN_r is undecidable for r ≥ 12 (Sun). Membership of BLIN_2 in NP was reduced (package FewLeftUnknownsFeasibilityTable) to two open branches of its decision procedure: a cubic Thue branch P(a, b) = d with P an irreducible binary cubic, and a Pell branch P(a, b) = d with P an indefinite irreducible quadratic, both with (a, b) primitive and in a residue class modulo an exponentially large Q. Both branches are closed here.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Cubic Thue in NP.** For a binary cubic form F ∈ Z[x, y] with nonzero discriminant D and m ≠ 0, every integer solution of F(x, y) = m has log max(\|x\|, \|y\|) ≤ C(1 + log\|D\| + log\|m\| + h(F)), C absolute. Mechanism: the syzygy 4H³ = G² + 27DF² of the Hessian H and the cubic covariant G sends a solution to an integral point (4H, 4G) on the Mordell curve Y² = X³ − 432Dm² | PROVED using announced EffectiveMordell (through GenusOneFibresHaveShortIntegralPoints) |
| 2 | **Binary form equations are in NP.** BFE: given any F ∈ Z[x, y] homogeneous (degree and coefficients in the input) and m, is F(x, y) = m solvable in integers? BFE ∈ NP. It is NP-hard under Las Vegas reductions already in degree 2, so BFE is NP-complete under Las Vegas reductions | PROVED using announced EffectiveMordell (degree ≥ 3 parts); degree 2 is Lagarias (KNOWN); hardness from PellTypeConicFamiliesAreNPHard (announced ERH) |
| 3 | **Pell branch with congruences and primitivity is in NP (unconditional).** Given an indefinite irreducible integral binary quadratic form P, d, Q and (a_0, b_0): "is there a primitive (a, b) with P(a, b) = d and (a, b) ≡ (a_0, b_0) mod Q?" is in NP. Certificate: a power-product (compact) representation of the corresponding quadratic integer plus the factorisations of d, Q and of the norms in the power product; verification by local computations | PROVED (from the compact-representation theorem of Buchmann–Thiel–Williams; Lagarias for the unrestricted problem) |
| 4 | **BLIN_2 is NP-complete under deterministic polynomial-time reductions** | PROVED from 1, 3, the branch analysis of FewLeftUnknownsFeasibilityTable, the announced EffectiveMordell (degree ≥ 4 branch) and the deterministic hardness of R6.2 (FewLeftUnknownsThreeToFive) |
| 5 | **Barrier for derandomising the H_1, H_2, H_3 hardness by the announced ERH.** The Las Vegas reductions for H_1 (and the D_2(Z), BQDE reductions) need primes in prescribed classes modulo 2^k with k the bit length of the subset-sum weights. ERH gives a least such prime ≤ 2(2^k k)² but a deterministic search through the progression costs 2^{k + o(k)}, which is already the cost of solving the subset-sum instance by dynamic programming. So ERH alone does not derandomise these reductions; doing so needs deterministic construction of primes in progressions to exponentially large moduli, open even under RH | PROVED (the proposition is elementary; the "open" part is a statement about the literature) |

Updated threshold table (unbounded integer unknowns):

| | in P | NP-hard (det.) | in NP | decidable | undecidable |
|---|---|---|---|---|---|
| BLIN_r | r = 1 | r ≥ 2 | r ≤ 2 (this package) | r ≤ 2 | r ≥ 12 |
| H_n | n = 0 | n ≥ 4 | n ≤ 2 (earlier package; free H_3 instances too) | n ≤ 2 | n ≥ 99 (conditional on Sun's system) |

So BLIN_2 is the first rung where an integer bilinear problem is NP-complete in the ordinary (deterministic, Karp) sense, and the r = 2 rung is exactly NP: not in coNP unless NP = coNP, not in P unless P = NP.

## Known versus new

KNOWN: the syzygy 4H³ = G² + 27DF² and the passage from cubic Thue equations to Mordell curves (classical; Mordell's book); Lagarias (binary quadratic Diophantine equations are in NP, via compact representations); Buchmann–Thiel–Williams (short representations of quadratic integers); Baker (effectivity of Thue equations, with bounds exponential in the input length). The branch analysis and the deterministic hardness of BLIN_2 are earlier packages of this repository.

NEW, to our knowledge (prior-art search found no NP-membership statement for Thue equations with the form in the input): Results 1, 2, 4, the primitive-and-congruence form of 3, and the barrier 5 as stated.

## Weakest step

Result 4 inherits the exact case structure of the r = 2 decision procedure from earlier packages (bit-length bounds of its auxiliary constants were checked at the level of degrees and Hadamard bounds). Result 1 rests on the announced statement only through GenusOneFibresHaveShortIntegralPoints, whose own weakest step is the hypothesis matching of the announced plane-curve height bound. In Result 3 the local verification at primes dividing the conductor of a non-maximal order is described, not written out case by case.

## Open questions

1. Is BFE restricted to a fixed degree n ≥ 3 (form in the input) NP-hard? No known hardness mechanism works on curves of genus ≥ 1 with finitely many integral points.
2. Deterministic NP-hardness of H_1, H_2, H_3, of BQDE over Z, of D_2(Z).
3. Is BLIN_3 in NP, or even decidable?

## Credits

- L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz; full proof not yet public (EffectiveMordell: CurveHeights.Plane; ExtendedRiemannHypothesis).
- L. J. Mordell (cubic Thue equations and Mordell curves); A. Thue; A. Baker; J. C. Lagarias (succinct certificates for binary quadratic equations, arXiv math/0611209); J. Buchmann, C. Thiel, H. C. Williams (short representations of quadratic integers); K. Manders and L. Adleman; P. X. Gallagher; E. Bach and J. Sorenson (least primes in progressions under ERH); Z.-W. Sun; F. Manin (the bilinear problem).
- Related packages: FewLeftUnknownsFeasibilityTable, FewLeftUnknownsThreeToFive, GenusOneFibresHaveShortIntegralPoints, TwoProductSystemsAreInNP, PellTypeConicFamiliesAreNPHard, TwoUnknownDiophantineEquationsAreNPComplete.

Full proofs: [Proof.md](Proof.md).
