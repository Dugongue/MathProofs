# Unitary groups of even-degree division algebras with a stable Galois maximal subfield have undecidable existential theory over every number field

**Status: written proof, not independently audited. PARTIAL** for the SU(D, τ) row: settled for every (D, τ) of even degree with a τ-stable maximal subfield whose fixed field has a subfield of half degree (e.g. is Galois), including all cyclic unitary division algebras. The general even-degree case and odd degree remain open.

## Summary

Earlier packages settled SL_1(D) for even degree and unitary groups of hermitian forms over a quadratic extension. They left SU(D, τ) open for D a division algebra of degree ≥ 3 over L with unitary involution: the quaternion sandwich needs a τ-stable quaternion centraliser.

**Theorem 1.1.** Let D have even degree n = 2k over L with unitary involution τ, and suppose D contains a τ-stable subfield M ⊇ L of degree k. Then for every Γ with SU(D, τ)(K) ≤ Γ ≤ U(D, τ)(K), ∃Th(Γ) is Σ⁰₁-complete. Indeed H10(M^τ) ≤_m ∃Th(Γ).

The proof centralises a norm-one generator m₀ of M, found by Zariski density in a (k − 1)-dimensional unitary torus. This leaves Γ ∩ B^× with B = C_D(M) a τ-stable quaternion division algebra over M. By the Knus–Merkurjev–Rost–Tignol descent, B = Q₀ ⊗ M and τ|_B = γ ⊗ conj. Then SL_1(Q₀)(M^τ) sits inside the centraliser and normalises Q₀, and the sandwich lemma interprets H10(M^τ), which is Σ⁰₁-complete by (★).

**Proposition 2.1.** M exists whenever D has a τ-stable maximal subfield E with E^τ Galois over K (Cauchy gives an index-2 subfield).

**Proposition 2.2.** Every cyclic unitary algebra (E/L, σ, a) with E = E₀L, E₀/K cyclic and N_{L/K}(a) = 1 carries the involution τ(u) = u^{-1}, τ|_E = 1 ⊗ ι, and qualifies.

**Corollary 3.1.** Over every K and every quadratic L/K, in every even degree, SU(D, τ)(K), U(D, τ)(K) and all groups between them have Σ⁰₁-complete existential theory, for all (D, τ) as above.

## What changed versus earlier packages

- **AnisotropicUnitaryGroupsAndNormOneGroupsOfEvenDegreeDivisionAlgebrasHaveUndecidableExistentialTheoryOverEveryNumberField**: its table row "SU(D, τ), degree ≥ 3: OPEN (even degree: a τ-stable quaternion centraliser would give it)" is carried out. It is now Σ⁰₁-complete whenever a τ-stable half-degree subfield exists, which covers all cyclic unitary algebras. Degree 2 is recorded (Remark 2.3).
- **TrapFieldLawIsUnconditionalForEveryUniformization** (§6, SU(D, τ) upstairs degree): the even-degree group-theoretic obstruction is removed for these (D, τ). The odd-degree obstruction is unchanged.
- Atlas group row SU(D, τ): even degree with a stable Galois maximal subfield is Σ⁰₁-complete; general even degree and odd degree remain open.

## Open questions

1. Every (D, τ) of even degree: does it contain a τ-stable maximal subfield with Galois (or index-2-subfield) fixed field? The expected route is the local-global principle for embeddings of fields with involution (Prasad–Rapinchuk; Bayer-Fluckiger–Lee–Parimala), which was not checked.
2. Odd degree: SL_1(D) and SU(D, τ). A new incidence test is needed, since there is no rank-one subgroup.
3. Equations without inequations in all these groups.

## Credits

Alpöge et al. (Dec 2026, confirmed); Bhargava–Burungale (2612.08971). Knus–Merkurjev–Rost–Tignol; Borel; Pierce; Prasad–Rapinchuk; Bayer-Fluckiger–Lee–Parimala. Repository packages named above.
