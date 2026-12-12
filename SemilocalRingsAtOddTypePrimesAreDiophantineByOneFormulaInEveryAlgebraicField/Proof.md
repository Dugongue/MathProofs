# Semilocal rings at odd-type primes are Diophantine by one formula in every algebraic field: proofs

Status: written proof, not independently audited. PARTIAL with respect to the open problem "ℤ Diophantine in an infinite algebraic field", which is not settled here.

## 0. Setting

All fields are subfields of a fixed algebraic closure ℚ̄. For an algebraic extension L/ℚ and a prime 𝔓 of L (a compatible system of primes 𝔓_F of the number fields F ⊆ L) above a rational prime p, say 𝔓 is of **odd type** if [F_{𝔓_F} : ℚ_p] is odd for every number field F ⊆ L. For a number field this means the local degree is odd.

Fix distinct odd primes p, q ≥ 23 and a, b ∈ ℚ^× with a > 0 such that the quaternion algebra H = (a, b)_ℚ is ramified exactly at {p, q}. Such a, b exist and are computable from p, q (Hilbert reciprocity and the existence theorem for quaternion algebras with prescribed even ramification set). Put

  Nrd(x) = x_1² − a x_2² − b x_3² + ab x_4²,

  ψ_{p,q}(t) :  ∃ x, y ∈ (·)^4  [ Nrd(x) = 1 ∧ Nrd(y) = 1 ∧ t = 2x_1 + 2y_1 ].

ψ_{p,q} is a positive existential formula with 8 bound variables and rational constants. For a field M ⊇ ℚ put S(M) = {2x_1 : x ∈ M^4, Nrd(x) = 1}, the reduced traces of norm-one elements of H(M) = H ⊗ M, and T(M) = S(M) + S(M) = ψ_{p,q}(M). This is the construction of Poonen (2009) for ℚ, which Koenigsmann and Park used for ℚ and for number fields.

## 1. Number fields

Let M be a number field and let Δ(M) be the set of finite places of M where H_M = H ⊗ M is ramified.

**Lemma 1.1.** Δ(M) is the set of primes 𝔓 of M above p or q with [M_𝔓 : ℚ_p] (resp. ℚ_q) odd. H_M is split at every archimedean place of M.

*Proof.* The local invariant of H ⊗ M_𝔓 is [M_𝔓 : ℚ_p]·inv_p(H) = [M_𝔓:ℚ_p]/2 mod 1, and inv_v(H) = 0 at all other places of ℚ. At real places H_ℝ = (a, b)_ℝ is split since a > 0. ∎

**Lemma 1.2 (local description of S).** Let 𝔓 be a place of M and t ∈ M_𝔓.
1. If H is split at 𝔓, then t is the reduced trace of a norm-one element of H(M_𝔓).
2. If 𝔓 ∈ Δ(M), then t is such a trace iff t = ±2, or t ∈ O_𝔓 and t² − 4 is not a square in M_𝔓.

*Proof.* (1) H(M_𝔓) ≅ M_2(M_𝔓), and [[t, −1], [1, 0]] has determinant 1 and trace t.

(2) Let D = H(M_𝔓), a division algebra. If x ∈ D has Nrd(x) = 1, then x lies in the unique maximal order {y : v(Nrd y) ≥ 0}, so Trd(x) ∈ O_𝔓. If x ∉ M_𝔓, then M_𝔓(x) is a quadratic field in which x has norm 1 and trace t, so x is a root of X² − tX + 1, whose discriminant t² − 4 is a non-square. If x ∈ M_𝔓, then x² = 1 and t = ±2.

Conversely, if t ∈ O_𝔓 and t² − 4 is a non-square, then E = M_𝔓(√(t² − 4)) is a quadratic field. It embeds in D, since every quadratic extension of a local field embeds in the quaternion division algebra. The element (t + √(t² − 4))/2 ∈ E has norm 1 and trace t. Finally ±1 have trace ±2. ∎

**Lemma 1.3 (local–global).** t ∈ S(M) iff for every place 𝔓 of M, t is the reduced trace of a norm-one element of H(M_𝔓).

*Proof.* t ∈ S(M) iff the ternary form a x_2² + b x_3² − ab x_4² represents t²/4 − 1 over M. If t = ±2, take x = (±1, 0, 0, 0). Otherwise t²/4 − 1 ≠ 0, and by the Hasse–Minkowski theorem over the number field M, the form represents it over M iff it does so over every completion. The local condition is exactly the local trace condition. ∎

**Lemma 1.4 (sums at ramified places).** Let 𝔓 ∈ Δ(M) and S_𝔓 = {t ∈ M_𝔓 : t a local trace as in Lemma 1.2(2)}. Then S_𝔓 + S_𝔓 = O_𝔓.

*Proof.* We have ⊆ by Lemma 1.2. For ⊇, let c ∈ O_𝔓 with residue c̄ in the residue field k, |k| = Q ≥ p ≥ 23, Q odd, and let χ be the quadratic character of k^×. We look for τ ∈ k with τ² − 4 and (c̄ − τ)² − 4 both non-zero non-squares. Any lift t_1 ∈ O_𝔓 of such a τ then has t_1² − 4 and (c − t_1)² − 4 units with non-square residue, hence non-squares in M_𝔓. So t_1 and c − t_1 lie in S_𝔓.

If c̄ = 0, we need one τ with χ(τ² − 4) = −1. Since Σ_τ χ(τ² − 4) = −1 (a quadratic with non-zero discriminant), there are (Q − 1)/2 > 0 such τ.

If c̄ ≠ 0, let A(τ) = τ² − 4 and B(τ) = (c̄ − τ)² − 4. The roots of AB are ±2 and c̄ ± 2. AB is a constant times a square only if these four roots pair up into two double roots, which forces c̄ = 0 (since 8 ≠ 0 in k). So by Weil's bound, |Σ_τ χ(AB)| ≤ 3√Q. Hence

  #{τ : A(τ), B(τ) ≠ 0, χ(A) = χ(B) = −1} ≥ (1/4)(Q + 2 − 3√Q) − 2,

because Σ_τ (1 − χ(A))(1 − χ(B))/4 = (Q + 2 + Σχ(AB))/4, and the at most four τ with AB(τ) = 0 contribute at most 1/2 each. The right side is positive for Q ≥ 23. ∎

**Theorem 1.5.** For every number field M,

  T(M) = ψ_{p,q}(M) = { t ∈ M : t ∈ O_𝔓 for every 𝔓 ∈ Δ(M) }.

*Proof.* (⊆) By Lemmas 1.3 and 1.2(2), every element of S(M) is integral at each 𝔓 ∈ Δ(M), and so is a sum of two.

(⊇) Let c ∈ M be integral at Δ(M). By Lemma 1.4, for each 𝔓 ∈ Δ(M) choose t_𝔓 with t_𝔓, c − t_𝔓 ∈ S_𝔓. By Lemma 1.2(2) the set of such t_𝔓 is open in M_𝔓: it is the set of t ∈ O_𝔓 with t² − 4 and (c − t)² − 4 in the open set of non-squares. By weak approximation choose s ∈ M lying in these open sets for all 𝔓 ∈ Δ(M), a finite set. At every other place H is split, so by Lemma 1.2(1) there is no condition there. By Lemma 1.3, s ∈ S(M) and c − s ∈ S(M). So c ∈ T(M). If Δ(M) = ∅, then S(M) = M. ∎

## 2. Algebraic fields

**Theorem 2.1.** For every algebraic extension L/ℚ,

  ψ_{p,q}(L) = { t ∈ L : v_𝔓(t) ≥ 0 for every prime 𝔓 of L of odd type above p or q }.

*Proof.* Write L as the union of its number subfields F. An existential formula holds in L iff it holds in some F containing t and the witnesses, and ψ_{p,q}(F) ⊆ ψ_{p,q}(F′) for F ⊆ F′. So ψ_{p,q}(L) = ∪_F T(F).

(⊆) Let t ∈ T(F) and let 𝔓 be a prime of L of odd type above p or q. Then 𝔓_F has odd local degree, so 𝔓_F ∈ Δ(F) by Lemma 1.1. By Theorem 1.5, t is integral at 𝔓_F, hence at 𝔓.

(⊇) Let t ∈ L be integral at every odd-type prime above p, q. Fix a number field F_0 ∋ t and an increasing chain F_0 ⊆ F_1 ⊆ ⋯ of number fields with union L (L is countable). Suppose, for contradiction, that t ∉ T(F_n) for every n. By Theorem 1.5, for every n the set B_n of primes 𝔓 ∈ Δ(F_n) with v_𝔓(t) < 0 is non-empty. B_n is finite, since t has finitely many poles. If 𝔓′ ∈ B_{n+1}, its restriction 𝔓 to F_n lies in B_n: the local degree of 𝔓 divides that of 𝔓′, so it is odd, and v_𝔓(t) < 0 iff v_{𝔓′}(t) < 0 because t ∈ F_n. So the B_n form an inverse system of non-empty finite sets. By König's lemma there is a compatible sequence (𝔓_n ∈ B_n). It defines a prime 𝔓 of L above p or q such that every 𝔓_n has odd local degree. Every number field F ⊆ L lies in some F_n, and the local degree of 𝔓_F divides that of 𝔓_n, so 𝔓 is of odd type. But v_𝔓(t) < 0, a contradiction. ∎

**Corollary 2.2.** For every finite set Q of rational primes ≥ 23 with |Q| ≥ 2, the ring

  R_Q(L) = { t ∈ L : v_𝔓(t) ≥ 0 at every odd-type prime 𝔓 of L above Q }

is Diophantine in every algebraic L, by one parameter-free formula (a conjunction of ψ_{p,q} over a set of pairs covering Q) that does not depend on L.

**Corollary 2.3 (fields where the ring is the full semilocal ring).** If every prime of L above p and q is of odd type, then ψ_{p,q} defines the semilocal ring O_{L,{p,q}} = ∩_{𝔓 | pq} O_𝔓 in L. This holds for example when L is a union of number fields of odd degree that are totally split, or of odd local degree, above p and q. If L is a union of odd-degree number fields, then every rational prime has at least one odd-type prime above it (in each layer an odd sum Σe_if_i has an odd term; apply König's lemma). So R_Q(L) ≠ L for every Q in that case.

**Corollary 2.4 (relation to the tower question).** In the notation of the repository package H10EveryNumberFieldOpenProblemsAfterSevenRounds (Remark 1.3), a tower-uniform existential definition of O_F in F would give ℤ Diophantine in L for the stable towers. Theorem 2.1 gives tower-uniform definitions of the semilocal rings R_Q, for every finite Q. So the missing input is exactly the passage from "integral at the odd-type primes above a fixed finite set" to "integral at all primes", for a set of primes not fixed by the formula.

## 3. Why this does not yet give ℤ

- **Finitely many primes per formula.** An existential formula involves finitely many constants, so the quaternion algebras it uses are ramified above finitely many rational primes. In number fields, O_F is obtained as the intersection of T_{a,b} over all (a, b) (Koenigsmann, Park). That is a universal quantifier over (a, b), and it is not existential.
- **Even-type primes are invisible.** At a prime whose local degrees eventually become even, every quaternion algebra over ℚ splits, so no formula of this shape sees it. In towers whose local degrees above p grow 2-adically, no Hilbert-symbol method over ℚ controls p.
- **Rank-one curves do not add multiplication.** If an elliptic curve E/ℚ of rank one is Diophantine-stable in L, then E(L) = E(ℚ) ≅ ℤ ⊕ T. With semilocal integrality at p, one can express "p-adic valuations of x-coordinates of multiples nP compare", which encodes v_p on ℤ. This yields (ℤ, +) with p-adic valuation comparison, whose existential theory is decidable (it is contained in the existential theory of ℤ with addition and divisibility, decidable by Lipshitz). So that combination alone cannot define ℤ with multiplication. This is a remark, not a theorem about all routes.

## 4. Status of the prior-art check

Existential definitions of valuation rings by norms and quaternion algebras go back to J. Robinson and are central in Shlapentokh's work on infinite algebraic extensions ("q-bounded" fields), Koenigsmann (ℚ ∖ ℤ Diophantine in ℚ), Park and Eisenträger–Morrison (number fields and global fields). We did not find Theorem 2.1, a single parameter-free formula valid in every algebraic field with the odd-type description and the König compactness step, stated in this form. Overlap with Shlapentokh's methods is likely, and credit for the method is hers and Poonen's.

## References

B. Poonen, Characterizing integers among rational numbers with a universal-existential formula, Amer. J. Math. 131 (2009). J. Koenigsmann, Defining ℤ in ℚ, Ann. of Math. 183 (2016). J. Park, A universal first-order formula defining the ring of integers in a number field, Math. Res. Lett. 20 (2013). K. Eisenträger, T. Morrison, Universally and existentially definable subsets of global fields, Math. Res. Lett. 25 (2018). A. Shlapentokh, First-order decidability and definability of integers in infinite algebraic extensions of the rational numbers, Israel J. Math. 226 (2018). L. Lipshitz, The Diophantine problem for addition and divisibility, Trans. AMS 235 (1978). A. Weil (character sum bound). Alpöge et al. (Dec 2026, confirmed); Bhargava–Burungale (2612.08971).
