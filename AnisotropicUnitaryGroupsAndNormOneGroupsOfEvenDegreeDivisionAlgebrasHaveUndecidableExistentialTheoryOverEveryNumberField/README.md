# Anisotropic unitary groups and norm-one groups of even-degree division algebras have undecidable existential theory over every number field

**Status: written proof, not independently audited.**

## Summary

The norm-one conjugacy test for quaternion groups is isolated as a **quaternion sandwich lemma** (Theorem 1.3). A group Γ with a homomorphism π into B^×, B = Q_0 ⊗_K M (Q_0 a quaternion division algebra over K, B possibly split), satisfying
- (S1) Γ contains a copy of SL_1(Q_0)(K) mapped isomorphically,
- (S2) π(Γ) normalises Q_0,
- (S3) π detects commuting,

has H10(K) ≤_m ∃Th(Γ). (S2) forces every noncentral element to have a K-rational axis (a nontrivial rotation of an anisotropic ternary space fixes exactly one line), so points of Γ are exactly the K-points of the plane of Q_0; trace and norm give soundness of the orthogonality test, and all completeness witnesses live in SL_1(Q_0)(K). With (★) the theory is Σ⁰₁-complete.

The lemma applies to:
- every group between SL_1(D)(K) and D^× for D of **even degree** (centralise a norm-one generator m_0 of a subfield M of half degree; C_D(M) is a quaternion division algebra over M, and H10(M) reduces);
- **anisotropic unitary groups** U(h), SU(h) of hermitian forms over a quadratic extension L/K, in every dimension ≥ 2 (in dimension 2, End_L(V) = Q_0 ⊗ L with SU(h) = SL_1(Q_0) by Knus–Merkurjev–Rost–Tignol Prop. 2.22; higher dimension by centralising −1 on a plane and constants of the complement, which leaves U(V_2) × (norm-one scalars));
- **quaternionic unitary groups** of anisotropic hermitian forms (type C).

## Main theorems

1. **Theorem 1.3 (sandwich lemma).** Under (S1)–(S3), H10(K) ≤_m ∃Th(Γ) with constants.
2. **Theorem 2.1.** For every central division algebra D of even degree over every number field K and every Γ with SL_1(D)(K) ≤ Γ ≤ D^× (in particular SL_1(D)(K) and D^×), ∃Th(Γ) is Σ⁰₁-complete.
3. **Theorem 3.2.** For every quadratic extension L/K of number fields and every anisotropic hermitian form h over L/K of dimension ≥ 2, ∃Th(U(h)(K)) and ∃Th(SU(h)(K)) are Σ⁰₁-complete. (Anisotropic hermitian forms of every dimension exist for CM extensions of totally real fields: totally definite forms.)
4. **Corollary 3.3.** Quaternionic unitary groups of anisotropic hermitian forms over a quaternion division algebra with its canonical involution: Σ⁰₁-complete.

| Anisotropic classical group over a number field K | ∃Th with constants |
|---|---|
| SL_1(D), D^×, deg D even | **Σ⁰₁-complete (new)** |
| SL_1(D), D^×, deg D odd ≥ 3 | OPEN |
| U(h), SU(h), hermitian over quadratic L/K, dim ≥ 2 | **Σ⁰₁-complete (new)** |
| quaternionic hermitian (type C) | **Σ⁰₁-complete (new)** |
| SU(D, τ), D of degree ≥ 3 with unitary involution | OPEN |
| SO(q), dim ≥ 3 | Σ⁰₁-complete (companion package) |

## What changed versus earlier packages

- NormOneQuaternionGroupsAndFourDimensionalRotationGroupsHaveUndecidableExistentialTheoryOverEveryNumberField, open item 3 ("SL_1(D) for deg D ≥ 3, and anisotropic unitary groups"): answered for even degree and for all unitary groups of hermitian forms over quadratic extensions; odd degree remains open.
- AnisotropicRotationGroupsHaveUndecidableExistentialTheoryOverEveryNumberField, open item 3 (anisotropic unitary groups, deg D ≥ 3): same.
- UnitDilationLawOverEveryNumberField ("anisotropic G(K): open"): settled for the groups listed above.

## Open questions

1. Odd-degree D (SL_1(D), D^×) and SU(D, τ) with D of odd prime degree: no reductive subgroup of semisimple rank one exists, so no quaternion sandwich; this is the group-theoretic face of the open upstairs row for second-type unitary division data in TrapFieldLawIsUnconditionalForEveryUniformization.
2. DP (equations only) for all groups above.
3. Skew-hermitian quaternionic unitary groups (type D).

## Credits

(★): Alpöge et al. (Dec 2026, confirmed) with Bhargava–Burungale (arXiv 2611.16130, 2612.08971). Unitary involutions on quaternion algebras: Knus, Merkurjev, Rost, Tignol. Cyclicity of division algebras over number fields: Albert, Brauer, Hasse, Noether. Châtelet surfaces: Colliot-Thélène, Sansuc, Swinnerton-Dyer. Segment arithmetic: Hilbert.
