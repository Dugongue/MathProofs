# Definite quadric families on average: the real place matters only above b ≈ √A

Written proof, not independently audited.

## 0. Setting

The two rank-5 families

  Φ⁺(A, b):  x² + b(z₁² + z₂² + z₃² + z₄²) = A,
  Φ⁻(A, b):  x² − b(z₁² + z₂² + z₃² + z₄²) = A,

have parameters A, b ≥ 1 in binary and unknowns in Z. Φ⁺ is totally definite. It is NP-complete under deterministic reductions (companion package QuadricRepresentationOverNumberRingsRealPlacesDecide, Theorem D, from Manders–Adleman). Φ⁻ is indefinite and lies in NP ∩ coNP (same package, and QuadricFibresDefiniteVersusIndefinite).

**Distribution.** μ_{X,Y}: (A, b) uniform on [1, X] × [1, Y], with Y ≤ X. The n-bit encoding is X = Y = 2^n.

**Local condition.** Write LOC(A, b) for: the congruence x² ≡ A (mod b) has a solution.

## 1. Exact descriptions

**Lemma 1.1.**
(a) Φ⁺(A, b) is solvable iff there is x ∈ Z with x² ≤ A and x² ≡ A (mod b).
(b) Φ⁻(A, b) is solvable iff LOC(A, b).
(c) Φ⁺ and Φ⁻ are both solvable over R and over every Z_p iff LOC(A, b).

*Proof.* (a) If x² ≡ A (mod b) and x² ≤ A, then (A − x²)/b is a non-negative integer, hence a sum of four squares (Lagrange). The converse is clear. (b) If x₀² ≡ A (mod b), replace x₀ by x₀ + kb with k large, so that x² ≥ A; then (x² − A)/b is a non-negative integer and a sum of four squares. The converse is clear. (c) Over R, both are solvable since A > 0. Every element of Z_p is a sum of four squares in Z_p, for every p including 2: the image of Z_p⁴ is closed and contains the dense set N. So at p ∤ b the equation is solvable with x = 0. At p | b, local solvability is equivalent to x² ≡ A (mod p^{v_p(b)}) having a solution in Z_p. By CRT, the local conditions together are LOC(A, b). ∎

So Φ⁺ and Φ⁻ have identical local conditions. Φ⁻ is decided by them, the integral Hasse principle holding trivially here. Φ⁺ adds the archimedean size condition x² ≤ A. That size condition is where Manders–Adleman hardness lives: bounded square roots modulo b with bound c ≪ b.

## 2. Densities

**Theorem 1 (PROVED).** Under μ_{X,Y} with Y ≤ X:
(i) Pr[Φ⁻] = Pr[LOC] =: λ(X, Y), and 1/log Y ≪ λ ≪ (log log Y)^{−1/2}.
(ii) Pr[Φ⁺] ≤ 2√X·log(eY)/Y + 2X^{−1/2}.
(iii) Pr[LOC ∧ ¬Φ⁺] ≤ Y²/X.

*Proof.* (i) Upper bound: if an odd prime p ≤ y divides b and (A/p) = −1, then LOC fails. With y = (1/5) log Y, the CRT transfer (as in the companion package RandomPellTypeEquationsOnAverage, Lemma 1.3) and Mertens give Pr[no such p] ≍ (log y)^{−1/2}. Lower bound: with probability ≫ 1/log Y, b is a prime p ∈ (Y/2, Y]. Since X ≥ Y ≥ p, A mod p is uniform up to O(p/X), so A is a square mod p with probability ≥ 1/2 − o(1).
(ii) If Φ⁺ is solvable, there are x with 0 ≤ x ≤ √A and A ≡ x² (mod b). Count triples (A, b, x) with b ≤ Y, 0 ≤ x ≤ √X, x² ≤ A ≤ X and A ≡ x² (mod b). For fixed (b, x) there are at most X/b + 1 such A. Summing,

  #triples ≤ (√X + 1)·Σ_{b≤Y}(X/b + 1) ≤ 2√X (X log(eY) + Y).

Divide by XY.
(iii) If A ≥ b² and LOC holds, the least non-negative root x of x² ≡ A (mod b) has x < b, so x² < A and Φ⁺ is solvable. So LOC ∧ ¬Φ⁺ forces A < b² ≤ Y². ∎

**Corollary 2 (the average-case real-place dichotomy, PROVED).** Write F(X, Y) = Pr[¬Φ⁺ | LOC] for the relative density of integral Hasse failures of the definite family.
(a) If Y ≥ X^{1/2+δ}, then F ≥ 1 − O(X^{−δ}(log X)²) → 1: almost every locally solvable definite instance is unsolvable.
(b) If Y ≤ X^{1/2−δ}, then F ≤ O(X^{−2δ} log X) → 0.
(c) For the indefinite twin Φ⁻, F ≡ 0 in every regime.

*Proof.* Divide Theorem 1 (ii) and (iii) by the lower bound in (i). ∎

*Remark 2.1 (Brauer–Manin).* For a smooth affine quadric of dimension ≥ 3 (here dimension 4), Pic and Br of the geometric fibre vanish, so Br(X)/Br₀ = H¹(Q, Pic X̄) = 0. The integral Brauer–Manin set is therefore the full adelic set. The failures in Corollary 2(a), which have relative density → 1, are not Brauer–Manin. They come from the failure of strong approximation at the compact real place. Contrast the binary and ternary families (companion package IntegralHasseFailureDensitiesForPellAndProductFamilies), where every failure is Brauer–Manin.

*Remark 2.2 (the window Y ≍ √X).* For b ≍ c√A, the answer depends on whether one of the roughly 2^{ω(b)} roots of A modulo b falls in [0, √A]. The limiting failure proportion is a function of c given by an average over ω(b), not computed here.

## 3. Complexity on average

**Theorem 3 (PROVED).**
(i) *Generic decidability.* For both families there is a polynomial-time never-wrong algorithm that answers "no" when an odd prime p ≤ (log₂ b)² divides b with (A/p) = −1, and otherwise "don't know". Its "don't know" measure is ≪ (log log Y)^{−1/2}.
(ii) *Strongly coarse decidability of the NP-complete family.* Under the n-bit encoding (X = Y = 2^n), the constant answer "no" is wrong for Φ⁺ with probability ≤ O(n·2^{−n/2}). More generally the error is O(X^{−δ} log X) whenever Y ≥ X^{1/2+δ}.
(iii) *Expected polynomial time given the factorisation.* Suppose b is given with its prime factorisation; the uniform distribution on factored b is samplable in expected polynomial time (Kalai). Then Φ⁺ is decided by a never-wrong (Las Vegas) algorithm in expected time poly(n)·2^{ω(b)}, so in expected polynomial time under μ_{X,Y}. Φ⁻ is decided in time poly(n).
(iv) *Worst case with the factorisation.* Φ⁺ stays NP-complete when the factorisation of b is part of the input, because the Manders–Adleman reduction outputs b as a product of primes it chooses.

*Proof.* (i) Lemma 1.1(c) and the computation in Theorem 1(i).
(ii) Theorem 1(ii).
(iii) For p odd and p^k ‖ b with v = v_p(A): if v ≥ k, the roots of x² ≡ A (mod p^k) are the single class x ≡ 0 (mod p^{⌈k/2⌉}); if v < k is odd, there are none; if v < k is even, put x = p^{v/2}u with u² ≡ A/p^v (mod p^{k−v}), which has 0 or 2 solutions u, decided by Euler's criterion and found by Tonelli–Shanks with Hensel lifting. These give at most 2 classes of x modulo p^{k−v/2}. Existence is decided deterministically (Euler's criterion). Finding the roots by Tonelli–Shanks needs a quadratic non-residue, found by a Las Vegas step (see Remark 3.2 for a deterministic variant). For p = 2 there are at most 4 classes modulo a power of 2. By CRT, the solution set modulo b is a union of at most 4·2^{ω(b)} residue classes r + mZ, m | b. For each class, the least |x| is min(r̄, m − r̄), r̄ = r mod m, which is compared with √A. Finally Σ_{b≤Y} 2^{ω(b)} = (6/π²) Y log Y + O(Y), so E[2^{ω(b)}] = O(log Y). For Φ⁻ only the existence of roots is tested.
(iv) The reduction in the companion package (Lemma 2.1 there, a Manders–Adleman-type reduction from PARTITION) outputs b = ∏ p_i^{k_i} with explicitly chosen small primes p_i, so it can output the factorisation too. ∎

*Remark 3.1 (the paradox).* Φ⁺ is NP-complete and Φ⁻ is in NP ∩ coNP, yet under the n-bit encoding Φ⁺ has a trivial coarse algorithm with exponentially small error, while the same trivial algorithm errs on Φ⁻ with probability λ ≫ 1/n, and any better coarse algorithm for Φ⁻ has to evaluate LOC on part of the input. The worst-case dichotomy and the coarse average-case picture point in opposite directions, because definiteness makes solutions rare rather than hard to find.

*Remark 3.2 (deterministic square roots).* If a fully deterministic algorithm is wanted in (iii), the Tonelli–Shanks step can be replaced by the announced ExtendedRiemannHypothesis.Statement, which gives a non-residue below 2 log² p (Bach). Otherwise (iii) is a Las Vegas expected-polynomial-time statement. Deciding existence (Euler's criterion) is deterministic in all cases.

*Remark 3.3 (rings of integers).* Over O_K with a complex place (for example Z[i]), the family x² + b(z₁² + … + z₄²) = A is indefinite at that place, and the companion package shows that local solvability decides it. Its average-case picture is that of Φ⁻. Over a totally real K (for example Z[√2]), the same counting should give a threshold at N(b) ≈ N(A)^{1/2}. This is not written here (OPEN).

## 4. Self-check (adversarial)

- *Lemma 1.1(b)* uses only that x can be taken large in its residue class. The integral Hasse principle for indefinite rank ≥ 4 forms is not needed.
- *Theorem 1(ii)* counts x ≥ 0 only, which is enough since ±x give the same A. It is an upper bound, uniform in Y ≤ X. No equidistribution is used.
- *Corollary 2(a)* needs the lower bound λ ≫ 1/log Y, which comes from prime b. The factor (log X)² in the error is crude.
- *Theorem 3(iv)*: the companion package's reduction (its Lemma 2.1) takes b = ∏ p_i^{k_i} with the p_i the n smallest suitable primes, so the factorisation is explicit.
- *Weakest step.* Corollary 2(a) needs the lower bound for λ. It is proved here only in the crude form ≫ 1/log Y, which suffices against the X^{−δ} upper bound but leaves the true order of λ (presumably ≍ (log Y)^{−1/2}) unproved. The NP-completeness input is the companion package, not re-derived.

## 5. Open questions

1. The exact failure proportion in the window b ≍ c√A, as a function of c.
2. Totally real rings of integers: the threshold N(b) ≈ N(A)^{1/2} and its constants.
3. Without factorisations: is Φ⁻ (deciding LOC) easy on average? Its local condition is quadratic residuosity modulo a composite b of unknown factorisation, which is not known to be in P.
4. Definite ternary and binary families: there the local conditions no longer decide even for large A (spinor exceptions; class groups). What is the threshold picture?

## References

J.-L. Lagrange (four squares). K. Manders, L. Adleman, NP-complete decision problems for binary quadratics, JCSS 16 (1978). J.-L. Colliot-Thélène, F. Xu, Brauer–Manin obstruction for integral points of homogeneous spaces and representation by integral quadratic forms, Compositio Math. 145 (2009). M. Eichler, M. Kneser (integral Hasse principle, rank ≥ 4). E. Bach, Explicit bounds for primality testing and related problems, Math. Comp. 55 (1990). A. Kalai, Generating random factored numbers, easily (2003). C. Jockusch, P. Schupp (coarse and generic computability, 2012). Announced ExtendedRiemannHypothesis: L. Alpöge, announced December 2026, full proof not yet public.
