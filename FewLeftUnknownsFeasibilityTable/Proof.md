# Few left unknowns and few products: decidability against feasibility

Written proof, not independently audited.

## 0. Definitions

- BLIN_r: given integer p × N matrices A_1, …, A_r and c ∈ Z^p (binary), is there x ∈ Z^r, y ∈ Z^N with (Σ x_i A_i) y = c? (ManinThresholdCompanions/FewLeftUnknowns.)
- H_n: a linear system over Z plus n constraints ℓ·ℓ' = ℓ'' with ℓ, ℓ', ℓ'' integer affine forms in the unknowns z ∈ Z^k (NPHardnessWithOneParameterOrOneProduct).
- Box versions: the same with all unknowns in [−N, N] (or [0, N]), N in unary; counting versions count box solutions.

## 1. Product systems embed in few left unknowns

**Theorem 1.1 (PROVED).** H_n ≤_p BLIN_{n+1} by a reduction under which integer solutions correspond 2-to-1 (via the global sign); box solutions in [0, N] correspond 1-to-1.

*Proof.* Left unknowns x_0, x_1, …, x_n; right unknowns w and z_1, …, z_k. For an affine form ℓ = ℓ^{lin}(z) + ℓ^0 write ℓ^♮ := ℓ^{lin}(z) + ℓ^0 w, a linear form in the right unknowns. Rows:
- (anchor) x_0 w = 1;
- (linear) x_0 · λ_q^♮ = 0 for each linear equation λ_q = 0 of the H_n instance;
- (definition) x_t w − x_0 ℓ_t^♮ = 0 for t = 1, …, n;
- (product) x_t ℓ'^♮_t − x_0 ℓ''^♮_t = 0.
The anchor gives x_0 = w = ε ∈ {±1}. The map (x, w, z) ↦ (−x, −w, −z) preserves every row (each term is a left unknown times a right unknown), so solutions with ε = −1 are the negatives of those with ε = 1. With ε = 1 the rows read λ_q(z) = 0, x_t = ℓ_t(z), ℓ_t(z)ℓ'_t(z) = ℓ''_t(z). Conversely a solution z of the H_n instance gives x_0 = w = 1, x_t = ℓ_t(z). In [0, N] only ε = 1 occurs, provided N bounds the values ℓ_t(z) (choose N accordingly, or bound z and add the x_t to the box condition of the source instance). ∎

*Remark 1.2 (the anchor costs one left unknown).* H_1 is exactly BLIN_2 with an anchored left unknown. Deterministic NP-hardness of H_1 is open, while BLIN_2 is NP-hard deterministically (FewLeftUnknownsThreeToFive, R6.2: a homogeneous pencil pins a Pell orbit Y² − 3U² = 1 with both left unknowns, and simultaneous incongruences are read off the orbit by strong divisibility). So the homogeneous pencil is strictly more useful than "one product plus a constant" for hardness, as far as is known: the Pell pin uses both left unknowns and no anchor.

## 2. Consequences for BLIN_2

**Corollary 2.1 (PROVED from KNOWN).** BLIN_2 is not in coNP unless NP = coNP; BLIN_2 ∈ P implies P = NP.

*Proof.* BLIN_2 is NP-hard under deterministic polynomial-time reductions (R6.2 of FewLeftUnknownsThreeToFive). If it were in coNP, SAT would be in coNP. ∎

So the question "are r ≤ 2 systems in NP ∩ coNP" has answer: r = 1 yes (in P, R6.1 of the same package), r = 2 no unless NP = coNP.

**Theorem 2.2 (membership in NP, branch by branch).** Run the decision procedure of Theorem A of FewLeftUnknowns. Its main case asks for a primitive (a, b) with D_1(a, b) = d (d a divisor of an explicit integer RE') in a residue class modulo Q, and splits by Lemma A.3 according to the factorisation D_1 = κ Π P_i^{e_i}. All the data (the forms, E, E', R, Q, the divisor d) have bit length polynomial in the input. If a solution exists in one of the following branches, one exists with (x, y) of polynomial bit length:
(i) exceptional points and the rank-condition points (rational roots of binary forms): PROVED;
(ii) deg D_1 = 0 (a residue class of primitive vectors): PROVED;
(iii) D_1 = κL^e with L linear (a progression on a line): PROVED;
(iv) two non-associate factors of degree ≤ 2 (finitely many intersection points, found by a resultant): PROVED;
(v) D_1 = κP^e with P a definite quadratic (points in an ellipse): PROVED;
(vi) a factor P_i irreducible of degree ≥ 4: PROVED from the announced EffectiveMordell (statement CurveHeights.Plane, over K = Q);
(vii) a factor of degree 3: OPEN (genus-one Thue curves);
(viii) D_1 = κP^e with P an indefinite irreducible quadratic (Pell branch): OPEN; solutions can be forced to have exponentially many bits, so a succinct (compact-representation) certificate would be needed.
Consequently, BLIN_2 restricted to instances whose main case avoids branches (vii) and (viii) is in NP, from the announced EffectiveMordell.

*Proof.* Once x = (a, b) is fixed, the linear system M(x)y = c has a solution of bit length polynomial in that of x (Hermite normal form), so it suffices to bound (a, b). (i): rational roots of an integer binary form have numerator and denominator bounded by the extreme coefficients. (ii): the class (a_0, b_0) mod Q with gcd(a_0, b_0, Q) = 1 contains a primitive vector with coordinates < Q(|a_0| + Q): take a = a_0 + Q (or a_0 if nonzero) and choose t in [0, a) with b_0 + Qt prime to a, which exists by the Chinese remainder theorem, since for each prime ℓ | a either ℓ ∤ Q (one residue of t to avoid, and ℓ ≥ 2 residues available) or ℓ | Q, in which case ℓ | a_0 and so ℓ ∤ b_0. (iii): points of L = d_1 form a line a = a_1 + βt', b = b_1 − αt' with (a_1, b_1) of polynomial size; the conditions are periodic in t' with period dividing Q·rad(d_1), so a solution with 0 ≤ t' < Q·|d_1| exists if any does. (iv): the intersection points are rational roots of a resultant of degree ≤ 4 with polynomial-size coefficients. (v): P(a, b) = d_1 with P positive definite of discriminant Δ < 0 forces |a|, |b| ≤ 2√(|d_1|·max|coefficients|)/√|Δ| · O(1), polynomial bit length. (vi): P_i is irreducible over Q and squarefree, so the projective curve P_i(x, y) = d_i z^n (n = deg P_i ≥ 4, d_i ≠ 0) is smooth (the partial derivatives of a squarefree binary form have no common zero on P_i = 0 except the origin, and z = 0 is forced), hence geometrically irreducible of genus (n − 1)(n − 2)/2 ≥ 3. The announced bound gives, for every rational point, log height ≤ (15n)^{2·10^9}(1 + H) + (15n)^{4·10^16}, H the log height of the coefficients; this is polynomial in n and H, and n is at most the rank of the pencil. (viii): the Pell-pinned instances of R6.2 have the solution set {±ε^k}, ε = 2 + √3, and the NP-hardness reduction there requires k modulo a product of polynomially many primes, so k itself can be exponentially large, hence x of exponential bit length. ∎

## 3. Box versions: the threshold drops to r = 1

**Theorem 3.1 (PROVED).** With all unknowns in a box given in unary:
(a) Box-BLIN_1 is NP-complete, already with the box [0, 1] or [−1, 1].
(b) Its counting version is #P-complete under parsimonious reductions on [0, 1], and with factor exactly 2 on [−1, 1].
(c) Box-H_0 (integer linear systems with a box) is NP-complete and #P-complete under parsimonious reductions on [0, 1].

*Proof.* (c) 3SAT to 0/1 linear systems: for a clause with literal values ℓ_1, ℓ_2, ℓ_3 ∈ {0, 1} (ℓ = 1 − z for a negated variable) impose ℓ_1 + ℓ_2 + ℓ_3 − s_1 − s_2 = 1 and s_1 − s_2 − s_3 = 0 with slacks in {0, 1}. Then (s_1, s_2) ∈ {(0,0), (1,0), (1,1)} is determined by the number of true literals (1, 2 or 3), and s_3 = s_1 − s_2; so solutions correspond to satisfying assignments bijectively. (a), (b) Embed into BLIN_1 with the anchor: left unknown x, right unknowns w, z, slacks and complements z'_t with rows x w = 1, x(z_t + z'_t − w) = 0 and x·(each linear row, constants times w) = 0. On [0, 1]: x = w = 1 and z_t + z'_t = 1 forces z_t ∈ {0, 1}. On [−1, 1]: x = w = ±1 and the negative branch is the mirror image. ∎

So in the box world every threshold is at its minimum (H_0, r = 1), and the interesting thresholds are those of the unbounded problems.

## 4. The table

Unbounded integer unknowns (decision):

| | in P | NP-hard (deterministic) | NP-hard (Las Vegas) | decidable | undecidable |
|---|---|---|---|---|---|
| BLIN_r | r = 1 | r ≥ 2 (R6.2) | r ≥ 2 | r ≤ 2 (Theorem A) | r ≥ 12 (Sun 2017), r ≥ 10 (preprint, unchecked) |
| H_n | n = 0 | n ≥ 4 | n ≥ 1 (Gallagher) | n ≤ 2 | n ≥ 99 (conditional on Sun's system) |

Membership in NP: H_1 ∈ NP (PROVED, NPHardnessWithOneParameterOrOneProduct); H_2 ∈ NP OPEN; BLIN_2 ∈ NP OPEN, reduced to branches (vii), (viii) of Theorem 2.2 given the announced EffectiveMordell. Neither BLIN_2 nor H_n (n ≥ 4) is in coNP unless NP = coNP.

Box versions (decision and counting): NP-complete and #P-complete (parsimonious on [0, N]) from BLIN_1 and H_0 on.

Transfer: H_n ≤ BLIN_{n+1} (Theorem 1.1), so every hardness for H_n transfers with one more left unknown; the anchor-free pencil gives BLIN_2 a deterministic hardness not known for H_1.

## 5. Self-check

- Theorem 1.1: the linear rows are homogeneous in x_0 and so survive the sign symmetry; affine constants are routed through w.
- Theorem 2.2(vi): the announced statement bounds rational points of curves with a plane model of geometric genus ≥ 2; integer points are rational points, and the log height of an integer point is log max(|a|, |b|).
- Theorem 2.2(ii): primitivity of the constructed vector: gcd(a, b_0 + Qt) = 1 by the choice of t.
- Theorem 3.1(c): the slack rows give exactly one slack vector for each number of true literals in {1, 2, 3} and none for 0.
- Weakest step: Theorem 2.2 relies on the exact case structure of Theorem A of FewLeftUnknowns (Lemma A.3) and on the polynomial bit length of the auxiliary constants E, E', R (resultants of the coprime forms), which is standard but was checked only at the level of resultant degrees and Hadamard bounds.

## References

A. Baker (Thue equations); K. Manders, L. Adleman (1978); L. Stockmeyer, A. Meyer (simultaneous incongruences); R. D. Carmichael (primitive divisors); Z.-W. Sun (Hilbert's tenth problem with 11 unknowns); P. X. Gallagher; R. Kannan, A. Bachem (Hermite normal form). Repository packages: ManinThresholdCompanions (FewLeftUnknowns), FewLeftUnknownsThreeToFive, NPHardnessWithOneParameterOrOneProduct, HilbertTenthFunctionRingsAndProductSystemsIndex. The announced EffectiveMordell is due to L. Alpöge (announced December 2026, full proof not yet public).
