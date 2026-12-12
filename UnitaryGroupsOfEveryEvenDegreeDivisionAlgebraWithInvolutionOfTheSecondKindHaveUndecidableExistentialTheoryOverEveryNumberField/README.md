# Unitary groups of every even-degree division algebra with involution of the second kind have undecidable existential theory over every number field

**Status: written proof, not independently audited.**

## Summary

Let K be a number field, L/K quadratic, and (A, τ) a central simple L-algebra of degree N with an involution of the second kind. If ind(A) is even and N/ind(A) is odd (in particular for every central division algebra D of even degree), then every group Γ with SU(A, τ)(K) ≤ Γ ≤ U(A, τ)(K) has Σ⁰₁-complete existential theory with constants. It interprets Hilbert's tenth problem over a number field M₀ of degree N/2 over K.

## Main theorem

**Theorem.** For every number field K, every quadratic L/K, every central division L-algebra D of even degree and every involution τ of the second kind on D, ∃Th(Γ) is Σ⁰₁-complete for all SU(D, τ)(K) ≤ Γ ≤ U(D, τ)(K). The same holds for U(h), SU(h) of every hermitian form h of odd rank over (D, τ).

**Key new step (Proposition 2.1).** (D, τ) always contains a τ-stable maximal subfield E = F ⊗_K L whose fixed field F has a subfield of index 2. We build F = F₁(√β) by weak approximation and Krasner's lemma with prescribed completions at finitely many places. Totally split at the bad nonsplit places, a field at the ramified split places, ℂ^{N/2} at real places where D is quaternionic. The Prasad–Rapinchuk local-global principle for embedding fields with involution of the second kind (Comment. Math. Helv. 2010, Thm 4.1) then embeds (E, 1 ⊗ ι) into (D, τ). The centraliser of the half-degree subfield F₁ ⊗ L is a quaternion division algebra (an index computation via Albert–Brauer–Hasse–Noether), and the quaternion sandwich lemma applies.

## What changed

- Supersedes the hypothesis of UnitaryGroupsOfEvenDegreeDivisionAlgebrasWithAStableGaloisMaximalSubfieldHaveUndecidableExistentialTheoryOverEveryNumberField, which needed a τ-stable maximal subfield with Galois fixed field and left the general even-degree case open.
- Closes item 2 of H10EveryNumberFieldOpenProblemsAfterSevenRounds. Atlas row "SU(D, τ), even degree": now Σ⁰₁-complete for every (D, τ).

## Open questions

1. Odd degree: SU(D, τ), SL_1(D), D^× with deg D odd (no index-2 subfield; the quaternion sandwich is unavailable).
2. Algebras with v₂(ind A) < v₂(deg A), where half-degree centralisers split.

## Credits

Alpöge et al. (Dec 2026, confirmed); Bhargava–Burungale (2612.08971); G. Prasad and A. S. Rapinchuk (local-global principle for embeddings); Bayer-Fluckiger–Lee–Parimala (obstruction groups, not needed for fields); Knus–Merkurjev–Rost–Tignol; Jacobowitz; Koymans–Pagano. Companion packages: UnitaryGroupsOfEvenDegreeDivisionAlgebrasWithAStableGaloisMaximalSubfieldHaveUndecidableExistentialTheoryOverEveryNumberField, AnisotropicUnitaryGroupsAndNormOneGroupsOfEvenDegreeDivisionAlgebrasHaveUndecidableExistentialTheoryOverEveryNumberField.
