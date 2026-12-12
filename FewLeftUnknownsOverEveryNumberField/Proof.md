# Proof: bilinear systems with few left unknowns over every number field

Status: written proof, not independently audited.

## 0. Definitions and inputs

For a commutative ring R and r ≥ 1, **BLIN_r(R)**: given p × N matrices A_1, …, A_r and c ∈ R^p, are there x ∈ R^r and y ∈ R^N with

  M(x) y = c,  M(x) = Σ_i x_i A_i ?

This is Manin's bilinear problem for multiplication with r left unknowns (ManinThresholdCompanions/FewLeftUnknowns.md over ℤ; HexagonManinCrossovers, Part I §3 over fields). **BLIN^ℤ_r(R)** restricts the data to integer matrices and integer c. HTP_n(R) is the set of finite systems of integer-coefficient polynomials in n unknowns with a common zero in R. (Allowing coefficients in a number field K costs at most one unknown, for a primitive element; we use integer coefficients and integer data throughout, so that counts compare exactly.)

For a number field K let

- n*(K) = least n with HTP_n(K) undecidable, and n_c(K) = least n with HTP_n(K) Σ⁰₁-complete under many-one reductions;
- r*(K) = least r with BLIN^ℤ_r(K) undecidable, and r_c(K) the analogue for Σ⁰₁-completeness;
- c_K = least number of witnesses in a Diophantine definition of ℤ in K (finite by (★)).

**Input (★).** ℤ is Diophantine in every number field (Bhargava–Burungale 2612.08971, Theorem B and Corollary 1.4, with abc over the field from Alpöge et al., Dec 2026, confirmed).

**Lemma 0.1 (collapsing equations over a number field).** Let K be a number field and ℓ > [K : ℚ] a prime. For a, b ∈ K, a^ℓ − 2b^ℓ = 0 iff a = b = 0. Hence a finite system F_1 = ⋯ = F_s = 0 over K is equivalent to one equation in the same unknowns: put S_1 = F_1 and S_{j+1} = S_j^ℓ − 2F_{j+1}^ℓ. If K has a real place one may use Σ F_j² instead.

*Proof.* If b ≠ 0 then (a/b)^ℓ = 2, but X^ℓ − 2 is irreducible over ℚ (Eisenstein) of degree ℓ > [K : ℚ], so it has no root in K. ∎

## 1. The sandwich over every number field

**Theorem 1.1.** Let K be a number field and r ≥ 1.
1. BLIN_1(K) and BLIN_2(K) are decidable, uniformly in the data.
2. HTP_{r−1}(K) ≤_m BLIN^ℤ_r(K) ≤_m HTP_r(K). With data in K, BLIN_r(K) ≤_m HTP_r(K) with K-coefficients.
3. More generally HTP_{r−1}(R) ≤_m BLIN^ℤ_r(R) for every commutative ring R.

*Proof.* (3), hence the first reduction in (2). Let f ∈ ℤ[t_1, …, t_n] have degree D, n = r − 1. Use left unknowns x_0, x_1, …, x_n and one right unknown y_m for each monomial t^m with |m| ≤ D. The rows are

- x_0 · y_0 = 1 (y_0 is the unknown of the empty monomial);
- x_0 · y_{m+e_k} − x_k · y_m = 0 for each k and each m with |m| < D;
- Σ_m f_m · x_0 · y_m = 0, where f = Σ_m f_m t^m.

Each row is linear in y with coefficients linear in x, with integer data, so this is a BLIN^ℤ_{n+1} instance. If f(t) = 0 with t ∈ R^n, take x_0 = 1, x_k = t_k, y_m = t^m. Conversely, the first row makes x_0 a unit; put t_k = x_k x_0^{-1}. By induction on |m| the second rows give y_m = t^m x_0^{-1}, so the last row reads x_0 · x_0^{-1} Σ f_m t^m = f(t) = 0.

(1) and the upper reduction (HexagonManinCrossovers, Part I, Theorem 6, recalled). If c = 0 the answer is yes. Otherwise x ≠ 0 and (x, y) ↦ (λx, λ^{-1}y) preserves solutions, so only [x] ∈ P^{r−1}(K) matters, and for fixed x a solution y exists iff rank M(x) = rank [M(x) | c]. For r = 1 test x = 1. For r = 2 test x = (0, 1), then x = (1, t): let ρ be the generic rank of M(1, t) over K(t); the finitely many t with smaller rank are the roots of the gcd of the ρ-minors, tested directly; otherwise the condition is the vanishing of all (ρ+1)-minors of [M(1, t) | c], univariate polynomials, so either every non-exceptional t works or only their finitely many common roots, which are found by factoring over K. For the upper reduction: a solution exists iff for some chart x_k = 1, some rank ρ′, some ρ′-minor m of M(x) and all (ρ′+1)-minors h of [M(x) | c] we have m(x) ≠ 0 and h(x) = 0. Encode m ≠ 0 by s · m = 1. Each branch uses the r − 1 chart coordinates and s, so r unknowns. Over a field a finite disjunction of equations in the same unknowns is their product, and a finite system is one equation by Lemma 0.1. ∎

**Corollary 1.2.** For every number field K:

  max(3, n*(K)) ≤ r*(K) ≤ n*(K) + 1  and  n_c(K) ≤ r_c(K) ≤ n_c(K) + 1,

and all four numbers are finite. *Proof.* If r < n*(K), BLIN^ℤ_r(K) ≤ HTP_r(K) is decidable; r ≤ 2 is decidable by Theorem 1.1(1). HTP_{n*}(K) ≤ BLIN^ℤ_{n*+1}(K). The same for completeness, since BLIN^ℤ_r(K) is c.e. Finiteness: §2. ∎

So r*(K) takes one of two values determined by the unknown-count threshold of H10 over K, for every number field K. Over ℤ the analogous statement fails: there BLIN_r(ℤ) ≤ HTP_r(ℤ) is not available (divisibility conditions), and the window is 3 ≤ r* ≤ 12.

## 2. Explicit thresholds

**Theorem 2.1.** For every number field K:
1. n_c(K) ≤ 11(c_K + 1), so BLIN_r(K) is Σ⁰₁-complete for r ≥ 11 c_K + 12.
2. Granting the Sun–Xie representation (every c.e. A ⊆ ℕ has a ∈ A ⟺ ∃(w, x, y) ∈ ℤ³, z ∈ ℕ, P_A(a, w, x, y, z) = 0, and a five-integer form; Hexagon 2612.00568, Prop. 9.3, a named input): n_c(K) ≤ 5(c_K + 1), and n_c(K) ≤ 4(c_K + 1) + 2 if K has a real place. Hence r_c(K) ≤ 5c_K + 6 in general and ≤ 4c_K + 7 when K is formally real.

*Proof.* (1) Z.-W. Sun (Sci. China Math. 64 (2021)) represents every c.e. set as a ∈ A ⟺ ∃ z ∈ ℤ^{11}, P(a, z) = 0. Over K impose z_k ∈ ℤ by a definition of width c_K + 1 for each k, add P(a, z) = 0 and collapse by Lemma 0.1: 11(c_K + 1) unknowns, computable in a. Conversely a K-solution has z ∈ ℤ^{11}. Then Corollary 1.2.

(2) Five integers: 5(c_K + 1) in the same way. With a real place, write z = (s_1² + s_2² + s_3² − 1)/4 (Legendre: every natural number has this form with s ∈ ℤ³; conversely an integer of this form is ≥ −1/4 at the real place, hence natural) and guard the integrality of this expression with c_K witnesses; w, x, y take 3(c_K + 1), and s_1, s_2, s_3 replace z's slot: 3(c_K + 1) + 3 + c_K = 4(c_K + 1) + 2. This is the transfer of HilbertTenthOverQUnderAbcWithTwentyTwoUnknowns, Theorem 3.1, with the width w_4 ≤ 4(c_K + 1). ∎

**Specific fields.** Substituting the counts recorded in HilbertTenthOverQUnderAbcWithTwentyTwoUnknowns (Corollary 7.1) and HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField (Corollary 4.2), whose abc premises are now theorems in our convention and which keep their other named inputs, Corollary 1.2 gives BLIN_r(K) Σ⁰₁-complete for

| K | HTP count | BLIN threshold |
|---|---|---|
| ℚ | 22 | r ≥ 23 |
| real cyclic cubic fields of conductor 7, 9 | 22 | r ≥ 23 |
| ℚ(i) | 54 | r ≥ 55 |
| formally real K with a rank-stable E/ℚ (every real quadratic field) | 101 | r ≥ 102 |
| other K with a rank-stable E/ℚ (every imaginary quadratic field) | 114 | r ≥ 115 |

and, in each case, r*(K) ≥ 3.

## 3. Few left unknowns over subrings

**Theorem 3.1.** For every number field K there is N_K such that BLIN^ℤ_{N_K + 1}(R) is Σ⁰₁-hard for every unital subring R ⊆ K, by one reduction for all R (in particular for every O_{K,S}, S arbitrary). For quadratic K one may take N_K + 1 = 103 if K is real and 116 if K is imaginary.

*Proof.* HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField, Theorem 3.1 and Corollary 4.1, gives one computable a ↦ H_a ∈ ℤ[u_1, …, u_N] reducing the halting set to HTP_N(R) for all subrings R simultaneously, with N = 102 (real quadratic) and 115 (imaginary quadratic) under the inputs stated there. Compose with Theorem 1.1(3), which uses only integer data and is valid in every commutative ring. ∎

Over subrings the upper reduction of Theorem 1.1(2) is not available, so no sandwich is claimed; whether BLIN_2(O_K) is decidable for K ≠ ℚ is open (over ℤ it is, via Thue equations and Pell orbits).

## 4. Three left unknowns over a number field

**Theorem 4.1.** For every number field K:
1. HTP_2(K) ≤_m BLIN_3(K): affine plane curves reduce to three left unknowns.
2. BLIN_3(K) ≤_T GO(K), where GO(K) asks, for a smooth projective genus-one curve C over K and a finite set Z of closed points, whether C(K) ⊄ Z.
3. Consequently BLIN_3(K) is decidable if Ш(E/K) is finite for every elliptic curve E/K.

*Proof.* (1) is Theorem 1.1(2) with r = 3.

(2) By the cone reduction in the proof of Theorem 1.1, an instance asks for a K-point of a constructible set S ⊆ P²_K, given by minor conditions. Decompose S effectively into locally closed pieces. A nonempty open subset of P² has K-points. Zero-dimensional pieces are checked directly. The rest are curves minus finite sets. Decompose such a curve into irreducible components over K. A component that is not geometrically irreducible has its K-points inside the intersection with a conjugate component, a finite computable set. For a geometrically irreducible component Γ, compute its normalization C and the finite set of closed points of C over the singular points of Γ, the removed points and the points at infinity of the chart; call it Z. The K-points of Γ outside the removed set correspond to points of C(K) ⊄ Z plus finitely many directly checked points. By genus of C:
- genus 0: C is a conic over K; C(K) ≠ ∅ is decidable by the Hasse principle with computable local conditions, and then C ≅ P¹ has infinitely many points, so C(K) ⊄ Z;
- genus ≥ 2: C(K) is computable from a plane model by Alpöge et al.'s effective Mordell for plane curves over number fields (statements 14–16 of the announced list, confirmed), with height bound depending on log |D_K|;
- genus 1: query GO(K).

(3) If Ш is finite, GO(K) is decidable by the standard descent argument: the Brauer–Manin obstruction is the only one for torsors under E (Manin), so search for a point and for an obstruction in parallel; if C(K) ≠ ∅, then C ≅ E, and E(K) ⊄ Z iff rank E(K) > 0 or a torsion point lies outside Z, where the rank is computable by descent and the torsion is computable. ∎

Over ℚ, BilinearThreeLeftUnknownsUnderAnnouncedHeights replaces the Ш hypothesis by rank computability for the integral version. Whether the same holds for GO(K) over every K is open.

## 5. Where real and complex places still matter

Over every number field and every ring of S-integers the decision status of bilinear systems no longer depends on the places of K (companion packages ManinConjectureHoldsOverEveryNumberField and ManinConjectureHoldsOverEveryRingOfSIntegers): everything nonzero is undecidable. The split survives only in counts: the nonnegativity gadget of Theorem 2.1(2) needs an ordering, which is why the formally real bound 4c_K + 7 beats the general 5c_K + 6. Over ℝ, by contrast, the split is a decision-theoretic one: bilinear systems are ∃ℝ-complete exactly when the centre has a real place (HexagonManinCrossovers, Part IV X3).

## References

- F. Manin, arXiv:2007.10632.
- M. Bhargava, A. Burungale, arXiv:2612.08971; L. Alpöge et al., the 41 statements (Dec 2026, confirmed).
- Z.-W. Sun, *Further results on Hilbert's tenth problem*, Sci. China Math. 64 (2021).
- Z.-W. Sun, J. Xie, Hexagon 2612.00568 (named input in Theorem 2.1(2) only).
- Yu. I. Manin (Brauer–Manin obstruction for genus one under finite Ш).
- Repository packages: ManinThresholdCompanions (FewLeftUnknowns.md), HexagonManinCrossovers, HilbertTenthOverQUnderAbcWithTwentyTwoUnknowns, HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField, BilinearThreeLeftUnknownsUnderAnnouncedHeights.
