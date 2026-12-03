# Expolynomiality for p-spaces: partial results and limits

**Status:** written arguments, not independently audited. No Lean formalization. The main question (expolynomiality for all π-finite p-spaces) is **not** resolved here.

Notation as in [Proof.md](Proof.md): F_X(n) = h(Map(Tⁿ,X)), and 𝒫 is the ℚ-span of the functions n ↦ ∏_r n_r^{binom(n,r)}. "Expolynomial" means F_X agrees with an element of 𝒫 for **all** n ≥ 0. The question is the remark labelled "Expolynomiality" in [Yanovski](https://arxiv.org/abs/2303.02603).

## 1. What the question reduces to

Let X → B → K(𝔽_p,k+1) be a principal stage with class κ. Then

  F_X(n) = p^{Σ_{i≥0} (−1)^i binom(n,k−i)} · ∫_{f ∈ Map(Tⁿ,B)} [f*κ = 0],

the integral being with respect to homotopy cardinality. The prefactor is in 𝒫, so everything is in the mass of the locus where the obstruction vanishes. Stable operations vanish on H*(Tⁿ;𝔽_p), so only cup products contribute. If κ is the loop of a stable operation the space lies in the class 𝒜 of Proof.md and the question is settled there. For example at p = 2 the cup square on K(𝔽₂,d) is Ω^∞Sq^d, so Yanovski's X_{d,2} is expolynomial at p = 2 with s_{d,2}(n) = 2^{binom(n,d)}.

Two points constrain any proof.

**Exactness at small n is essential.** For cancellation one needs the value at n = 0 from the values at n ≥ 1 (Lemma U of Proof.md). A formula valid only for n ≥ n₀ gives nothing: a finitely supported correction is invisible to the tail.

**Expolynomiality is not automatic for GL-invariant counts.** |GL_n(𝔽_q)| = q^{n²} ∏_{i=1}^{n} (1 − q^{−i}) is not in 𝒫. If it were, its leading monomial would be q^{n²} with a rational coefficient, but the ratio tends to ∏_{i≥1}(1 − q^{−i}), which is irrational by the pentagonal number theorem (its base-q expansion has unbounded gaps). The same holds for the number of nondegenerate alternating forms. So strata of unbounded rank are individually not expolynomial, and a proof must show that they recombine. The mechanism in the examples below is that above a bounded rank the obstruction count depends on n only.

## 2. A new unstable example at p = 2

Let X be the fibre of the cup product K(𝔽₂,2) × K(𝔽₂,2) → K(𝔽₂,4). This is not a stable operation. F_X(n) is a monomial of 𝒫 times

  c(n) = #{(ω,η) ∈ Λ²(𝔽₂ⁿ)* × Λ²(𝔽₂ⁿ)* : ω ∧ η = 0}.

**Proposition 1.** c(n) = 3·2^{binom(n,2)} − 2 + N₁(n)(2^{2n−3} − 2) + 30 N₂(n) for all n ≥ 0, where N₁ = [n;2]₂ and N₂ = 28·[n;4]₂ count forms of rank 2 and 4. Hence X is expolynomial.

Proof. Fix ω of rank 2r, so 𝔽₂ⁿ = W ⊕ R with ω nondegenerate on W (dimension 2r). Over 𝔽₂ one has ω² = 0, so t = ω∧ makes Λ(W*) a module over 𝔽₂[t]/t². For r = 1 it is free of rank one on {1, xy} plus two trivial summands x, y. For general r it is the tensor product, with t acting as a primitive element; free ⊗ anything is free, so Λ(W*) is free plus 2^r trivial summands, all in degree r. On a free module ker t = im t. Therefore on Λ²(W*): ker has dimension 1 for r ≥ 3 (spanned by ω), 5 for r = 2, 1 for r = 1. On Λ¹(W*): ker is 0 for r ≥ 2 and 2 for r = 1. Decomposing Λ²(W ⊕ R) gives dim Ann(ω) = binom(n,2), 2n−3, 5, 1 for r = 0, 1, 2, ≥ 3. Summing over ω gives the formula.

Checks: c(2) = 4 and c(3) = 64 (no constraint), and c(4) = 64 + 63·32 = 2080 from the nondegenerate pairing on Λ²(𝔽₂⁴); the formula gives 190 + 35·30 + 28·30 = 2080.

## 3. Data for the first open case

For odd p let s(n) = s_{4,2}(n) = #{ω ∈ Λ⁴(𝔽_pⁿ)* : ω ∧ ω = 0}. Then s(n) = p^{binom(n,4)} for n ≤ 7 and

  s(8) = p^{69} + p^{35} − p^{34},  s(9) = p^{117} + p^{91} − p^{82}.

For n = 8 the wedge pairing on Λ⁴ is a split quadratic form in 70 variables (pair e_I with e_{I^c}). For n = 9 every nonzero 8-vector z is the volume of a hyperplane U, and ⟨ω∧ω, z⟩ depends on ω|_U; summing the Gauss sums gives p^{−9}(p^{126} + (p⁹−1) p^{56} p^{35}). In general

  s(n) = p^{binom(n,4) − binom(n,8)} Σ_{u ≥ 0} [n;u]_p T_u,

where T_u is the sum over 8-vectors z of full support in 𝔽_p^u of the normalised Gauss sum of ω ↦ ⟨ω∧ω, z⟩. This holds for all n ≥ 0, with T₀ = 1, T₈ = (p−1)p^{−35}, T₉ = 0. Expolynomiality of s is equivalent to a collapse of this q-binomial series. Whether it collapses is open.

## 4. The congruence route at p = 2 is governed by digit sums

For an odd prime ℓ let w(ℓ) be the least binary digit sum of a positive multiple of ℓ.

**Proposition 2.** If w(ℓ) > n for some prime ℓ, then for 2-primary π-finite n-types the bare free loop space determines the type. The proof is the cyclic-action argument of [the Mersenne case](../LensFourFrontiers/LensFourFrontiers20261203.lean) with one change. For a ≥ 1 let C = C_{ℓ^a} act on the unramified 2-adic lattice Λ of rank m = ord_{ℓ^a}(2), and H its subgroup of order ℓ. The weights of H on Λ/2 are the powers of 2 modulo ℓ. A nonzero H-invariant in Λ^k(Λ/2) needs k of them summing to zero modulo ℓ, that is, a multiple of ℓ of digit sum at most k. So for k ≤ n < w(ℓ) there is none, (BΛ)_{hH} is 𝔽₂-acyclic through degree n, and h(L^m S) ≡ h(S) modulo ℓ^a for every a.

**Corollaries.**
- 2^r − 1 has w = r (fold exponents modulo r; carries only lower the digit sum). With the known Mersenne prime 2^{136279841} − 1 the result holds for all heights n < 136279841. The published statement used r = 127.
- If 2^r − 1 = m ℓ with ℓ prime, then w(ℓ) ≥ r / w(m), since digit sums are submultiplicative.
- Some prime factor ℓ of 2^r − 1 has w(ℓ) ≥ r^{1/Ω(2^r − 1)}.

**Limit of the method.** Assume ℓ² does not divide 2^{ord_ℓ(2)} − 1. Let an ℓ-group P act on a 2-adic lattice Λ with no invariants in Λ/2. Then Λ^k(Λ/2) has a nonzero P-invariant for some k ≤ w(ℓ). Indeed an irreducible constituent over the algebraic closure is induced from a nontrivial character χ of a subgroup Q, of order ℓ^b, and Λ/2 contains its Frobenius twists V_s = Ind χ^{2^s}, pairwise non-isomorphic for s distinct modulo ord_ℓ(2) (no nontrivial class of an ℓ-group is stable under squaring). A zero sum of w(ℓ) powers of 2 modulo ℓ has distinct exponents and lifts to a zero sum modulo ℓ^b by Hensel. The tensor product of the corresponding V_s lies in the exterior power and contains Ind_Q^P of the trivial character. So no choice of ℓ-group improves on the cyclic one, and apart from the excluded primes this route reaches every height exactly when primes with arbitrarily large w(ℓ) exist. [Elsholtz](https://arxiv.org/abs/1602.05974) shows almost all primes have w(ℓ) ≤ 7 and records the conjecture that primes with w(ℓ) > k exist for every k. That is open. Sturdy numbers are due to Stolarsky.

## 5. Where this leaves the problem

- Unrestricted free-loop cancellation follows from either (a) expolynomiality for connected p-spaces (Theorem C of Proof.md), or (b) at p = 2, primes of arbitrarily large w(ℓ) together with the odd-primary extrapolation. Neither is proved.
- The first test for (a) is s_{4,2}: decide whether the series in Section 3 collapses. A route is to classify solutions of ω∧ω = 0 by the ideals generated by small subspaces A (ω ∈ I_A^k with 2k > dim A) and to prove that above bounded rank the count depends on n only, as in Proposition 1.
