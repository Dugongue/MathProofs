# Proof: BLIN_2 is NP-complete, and over every number field undecidability needs dimension two or the genus-one layer

Status: written proof, not independently audited. The proofs combine published repository packages with inputs that are now theorems. Each step names its source.

## 0. Inputs

- **[AL]** The theorems of Alpöge et al. (Dec 2026, confirmed), numbered as in the 41-statement list:
  - 4: explicit abc over ℚ, c ≤ 2^{2^{2^{12n+90}}} rad(abc)^{1+1/(n+1)};
  - 5–6: abc over number fields in Vojta's form, h ≤ (1 + ε)(lrad + log|D_F|/[F:ℚ]) + C(d, n), with C(d, n) explicit;
  - 14–15: effective Mordell for plane curves, max h ≤ (15δd)^{2·10⁹ d}(1 + η + log|D_K|) + (15δd)^{4·10¹⁶ d}. Here δ is the degree of the curve, η the height of its equation and d = [K:ℚ].
- **(★)** ℤ is Diophantine in every number field K (Bhargava–Burungale 2612.08971, Theorem B and Corollary 1.4, with abc over K from [AL] 5).
- **[KP]** ℤ is Diophantine in O_K for every K (Koymans–Pagano; Alpöge–Bhargava–Ho–Shnidman).
- **[SUB]** HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField. For every K there are N_K and one reduction making HTP_{N_K}(R) Σ⁰₁-hard for every subring R ⊆ K. One can take N_K = 102 (real quadratic) and 115 (imaginary quadratic).
- Repository packages, cited with their hypotheses:
  - **[CT]** CubicThueAndTwoLeftUnknownSystemsUnderMinimalHypotheses: Theorem 1 (Hall_eff ⇒ THUE₃ ∈ NP), Theorem 3 (PolyThue ⇒ BLIN_2 NP-complete under deterministic reductions), Proposition 4 (Pell branch in NP, unconditional).
  - **[EA]** EffectiveABCPutsHyperbolicThreeTermFamiliesInNP, Theorem 4: effective abc over ℚ ⇒ Hall_eff with any exponent A > 2.
  - **[UA]** UniformABCCurvesNumberFieldsAndTowers, Theorem A: under uniform effective abc over number fields, uniformly in K and the curve, (1) X(K) is computable for genus ≥ 2, (2) S-integral points on affine curves over O_{K,S} (S finite) are decidable and computable when finite, (3) Rat_curves(K) ≡_T Rat_genus1(K).
  - **[G1]** GenusOneLayerTuringEquivalencesAndHypothesisLadder: over ℚ, G1 ≡_T RANK ≡_T MW.

## 1. BLIN_2

BLIN_2: given integer matrices A_1, A_2 and a vector c, is there (x_1, x_2) ∈ ℤ² and y ∈ ℤ^N with (x_1 A_1 + x_2 A_2) y = c?

**Lemma 1.1 (PolyThue holds).** There is a polynomial p such that for every binary form F ∈ ℤ[x, y] of degree n ≥ 3 with non-zero discriminant and every m ≠ 0, every integer solution of F(x, y) = m has log max(|x|, |y|) ≤ p(n, h(F), log|m|).

*Proof.* Case n ≥ 4. The projective curve C: F(x, y) = m z^n is a smooth plane curve. Its partial derivatives vanish simultaneously only where F has a repeated linear factor, which disc F ≠ 0 excludes, or at z = 0 with F(x, y) = 0. There ∂_x F and ∂_y F cannot both vanish, by Euler's relation and squarefreeness. So C is geometrically irreducible of genus (n − 1)(n − 2)/2 ≥ 3. [AL] 14–15 with K = ℚ (d = 1, D_K = 1) gives h(x : y : 1) ≤ (15n)^{2·10⁹}(1 + η) + (15n)^{4·10¹⁶}, where η ≤ h(F) + log|m| + O(1). For integers, log max(|x|, |y|) ≤ h(x : y : 1). The bound is a polynomial of fixed degree in n, plus a linear term in η.

Case n = 3. [AL] 4 is an effective abc over ℚ with exponent 1 + 1/(n+1) for every n. [EA] Theorem 4 turns it into Hall_eff, and [CT] Theorem 1 gives the polynomial bound for cubic Thue equations. ∎

**Theorem 1.2.** BLIN_2 is NP-complete under deterministic polynomial-time reductions. It is not in coNP unless NP = coNP. THUE (form, degree and right-hand side all in the input) is in NP, and integral points on Mordell curves Y² = X³ + k are in NP.

*Proof.* [CT] Theorem 3 proves BLIN_2 NP-complete under PolyThue. Lemma 1.1 supplies PolyThue. Its membership part uses branches (i)–(v), which are unconditional, (vi)–(vii) via PolyThue, and (viii) via [CT] Proposition 4, which is unconditional. Its hardness is the deterministic reduction cited there. THUE ∈ NP is Lemma 1.1 with the solution as the certificate. Mordell curves are Hall_eff from [AL] 4 via [EA]. ∎

## 2. The curve layer over every number field

**Theorem 2.1.** Uniformly in a number field K (given by a minimal polynomial), a finite set S of places and a curve:

1. X(K) is finite and computable for every curve X/K whose normalisation has genus ≥ 2;
2. for every affine curve U over O_{K,S}, the existence of an S-integral point is decidable, and the set is computable when finite;
3. deciding X(K) ≠ ∅ for arbitrary curves over K is Turing-equivalent, uniformly in K, to deciding it for smooth projective genus-one curves.

*Proof.* [UA] Theorem A proves exactly this under "uniform effective abc over number fields in Vojta's form": for each d and ε there is a computable C(ε, d) with h(a : b : c) ≤ (1 + ε)(N_K(a, b, c) + log|D_K|/[K:ℚ]) + C(ε, d) for all K of degree ≤ d. [AL] 5–6 is this statement with ε = 1/(n + 1) and an explicit tower for C(d, n), and an explicit C is computable. ∎

## 3. The dimension of undecidability

For R = K or R = O_{K,S} (S finite), let Sol_{≤D}(R) be the problem: given a finite system of polynomial equations with coefficients in K whose zero locus in affine space over K̄ has dimension ≤ D, decide whether it has a point with coordinates in R. Dimension is computable by Gröbner bases, so the promise is decidable. Put

  d(R) = min{D : Sol_{≤D}(R) is undecidable}.

**Theorem 3.1.** For every number field K and every finite set S of places:

(a) 2 ≤ d(O_{K,S}) < ∞.
(b) d(K) < ∞, and d(K) = 1 ⟺ rational points on genus-one curves over K are undecidable. Otherwise d(K) ≥ 2.
(c) d(R) ≤ N − 1 whenever HTP_N(R) is undecidable. Hence:

| R | upper bound for d(R) |
|---|---|
| ℚ, real cyclotomic cubics of conductor 7 and 9 | 21 |
| ℚ(i) | 53 |
| real quadratic K | 100 (field), 101 (every subring, including O_{K,S}) |
| imaginary quadratic K | 113 (field), 114 (every subring) |

*Proof.* (c) An instance of HTP_N is a single polynomial H ∈ ℤ[u_1, …, u_N]. If H = 0 it is trivially solvable. Otherwise its zero locus is a hypersurface of dimension N − 1. So HTP_N(R) is a subproblem of Sol_{≤N−1}(R), and undecidability transfers. The table uses Corollaries 4.1–4.2 of [SUB].

Finiteness in (a) and (b): HTP_N(R) is undecidable for some N, by [SUB] (from (★)) for every subring of K, and also by [KP] for O_K. Apply (c).

Lower bounds. Let a system with zero locus V of dimension ≤ 1 be given. Compute the decomposition of V into K-irreducible components; this is effective over a number field. A zero-dimensional component has finitely many K̄-points, which can be computed and tested for membership in R. A one-dimensional K-irreducible component that is geometrically reducible has its R-points among the finitely many points where its geometric components meet their Galois conjugates: a K-point is fixed by Galois, so it lies on all the conjugate components. These points are computable. A geometrically irreducible curve component C is handled as follows.

- R = O_{K,S}: C is an affine curve over K. Its R-points are its S-integral points after clearing denominators of the equations, which only enlarges S by a computable finite set and adds a computable membership test. Theorem 2.1(2) decides this. So Sol_{≤1}(O_{K,S}) is decidable and d(O_{K,S}) ≥ 2.
- R = K: K-points of the affine curve C are K-points of its smooth projective model minus finitely many computable points at infinity and singular points. Those finitely many points are tested directly, and the remaining question is X(K) ≠ ∅ together with a finite exclusion. For genus ≥ 2, X(K) is computable (Theorem 2.1(1)), so finite exclusions are harmless. For genus 0, X(K) is either empty or infinite, decided by Hasse–Minkowski for conics. For genus 1, X(K) is a torsor. If it has a point, it is either finite (rank 0), and then computable relative to the genus-one oracle by search, or infinite. Theorem 2.1(3) says the genus-one oracle decides all of these. So if genus-one rational points over K are decidable, then Sol_{≤1}(K) is decidable and d(K) ≥ 2. Conversely, a smooth plane cubic or an intersection of two quadrics in ℙ³ is a one-dimensional instance (take its affine charts), so undecidability of the genus-one layer gives d(K) = 1. ∎

*Remark on the finite exclusions.* In the rank-0 genus-one case, "is there a K-point outside a finite set" requires the finite set E(K). This is computable once one knows that the rank is 0, which is what the genus-one oracle in [UA] provides through the Turing equivalence with RANK ([G1] over ℚ, and [UA] Theorem A(3) over K).

**Corollary 3.2 (where every undecidable family over K lives).** For every number field K and finite S, every Σ⁰₁-complete family of integral-point problems over O_{K,S} contains infinitely many instances of dimension ≥ 2. The same holds for rational-point problems over K, unless the genus-one layer over K is itself undecidable.

*Proof.* A family with only finitely many instances of dimension ≥ 2 is decidable up to finite information, by Theorem 3.1. ∎

Over ℚ this was stated in UniformABCCurvesNumberFieldsAndTowers (Theorem E) under uniform effective abc. It is now a theorem for every number field. The other half, undecidability at some finite dimension over every K and every O_{K,S}, is (★) together with [SUB].

## 4. The complexity profile over a fixed number field

For a fixed K, combining these results:

| Layer over K or O_{K,S} | Status | Source |
|---|---|---|
| plane curves, every geometric component of genus ≥ 2 | heights polynomial in degree and coefficient size: NP (dense encoding, promise) | [AL] 14–15 (TwoUnknownEquationsWitnessSizeByGenus, item 2, now unconditional) |
| S-unit equations, Thue–Mahler with the form in the input, fixed degree | NP ∩ coNP; deterministic for fixed K with primes in the input | UnitEquationsOverNumberFieldsInTheInputAreInNPAndCoNP; FixedFieldSUnitAndThueMahlerEquationsWithPrimesInTheInputAreDeterministic (given [AL] 1 and 13, now theorems) |
| Thue over ℤ, all degrees, form in the input | NP | Lemma 1.1 |
| two left unknowns (BLIN_2) | NP-complete | Theorem 1.2 |
| genus one | Turing-equivalent to RANK | [UA], [G1] |
| all curves, integral points | decidable, uniformly in K | Theorem 2.1 |
| H10 (dimension ≤ N_K − 1) | Σ⁰₁-complete | (★), [SUB] |

So for every number field, the jump from NP to Σ⁰₁-complete happens between dimension 1 (away from genus one) and a finite dimension at most N_K − 1.

## 5. Interfaces checked with no change

- ETH false, VP ≠ VNP, NL = UL. None of the earlier complexity × Manin results was blocked by the base field being a number field other than ℚ. Their objects are integer or finite-field problems. (★) changes no entry.
- Average-case bilinear packages work over ℤ and finite fields. No number-field base occurs.
- The witness-size question for Diophantine definitions of ℤ, left open alongside TwoUnknownEquationsWitnessSizeByGenus, is unchanged. The definitions from (★) still pass through multiples [n]P on elliptic curves, and their witnesses are exponentially long.

## References

L. Alpöge et al. (Dec 2026, confirmed). M. Bhargava, A. Burungale, arXiv 2611.16130, 2612.08971. P. Koymans, C. Pagano; L. Alpöge, M. Bhargava, W. Ho, A. Shnidman. N. Elkies, *ABC implies Mordell* (1991). J. Lagarias (binary quadratic equations in NP). Repository packages as listed in §0 and §4.
