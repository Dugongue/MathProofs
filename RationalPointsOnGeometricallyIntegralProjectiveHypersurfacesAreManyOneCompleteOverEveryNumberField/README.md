# Rational points on geometrically integral projective hypersurfaces are many-one complete over every number field

**Status: written proof, not independently audited.** This is a partial result. The smooth case, Poonen's question (iii), remains **open**, and a no-go proposition here explains why the method cannot reach it.

## Summary

ℤ is Diophantine in every number field K (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971). Combined with the single-output smooth projective encoding of dimension n_K + 2, a 𝔭-adic confinement lemma gives undecidability for **geometrically integral** projective hypersurfaces in a fixed projective space. Earlier norm-form encodings of systems by one form gave only geometrically reducible hypersurfaces.

## Main theorems

**Theorem 1 (confinement with integral output).** Let X ⊆ ℙ^N (N ≥ 3) have codimension ≥ 2, and fix a finite prime 𝔭. There is a computable geometrically integral hypersurface H ⊃ X with H(K_𝔭) = X(K_𝔭), and hence H(K) = X(K).

The form is Φ = N_r(F)·H_0 + Σ c_α F^α, where:
- N_r and H_0 are norm forms of unramified-at-𝔭 extensions;
- the c_α have coefficients in 𝔭;
- geometric integrality comes from Bertini's irreducibility theorem, applied to a Zariski-dense 𝔭-adic lattice of members.

**Theorem 2 (complexity).** For every number field K, the following are many-one Σ⁰₁-complete:
- the existence of a K-point on geometrically integral projective hypersurfaces in ℙ^{2n_K+5};
- the Hasse principle for such hypersurfaces.

The everywhere locally soluble pointless ones form a Π⁰₁-complete set. For ℚ the ambient space is ℙ^{59} unconditionally, or ℙ^{49} under the premises of the external 3k+8 selector.

**Proposition 3 (no-go).** Suppose a hypersurface H agrees with a smaller-dimensional X on K_w-points at some place w. Then every point of X(K_w), and hence every K-point of H, is a singular point of H. So local confinement can never produce smooth hypersurfaces, or hypersurfaces whose rational points are smooth.

**Proposition 4 (decidable side).** For each fixed degree d, K-points on smooth hypersurfaces of degree d in more than (d − 1)2^d variables are decidable (Birch, Skinner).

## What changed

- **HypersurfaceHassePrinciple** listed "sum-of-squares and norm encodings put the encoded points at singular points" as a killed route. This package turns that kill into a statement (Proposition 3), and it provides the geometrically integral singular version (Theorems 1–2).
- **SmoothProjectiveRationalPointsAndTheHassePrincipleAreManyOneCompleteInBoundedDimensionOverEveryNumberField (4a24236)**, open question 1 (hypersurfaces): the singular geometrically integral case is answered here. The smooth case remains open.

## Open questions

1. Poonen (iii): smooth hypersurfaces of unbounded degree.
2. A fixed degree for which (possibly singular) geometrically integral hypersurfaces are undecidable.
3. Hypersurfaces with only isolated singularities.

## Credits

L. Alpöge et al.; M. Bhargava and A. Burungale; B. Poonen; J.-P. Jouanolou (Bertini); B. J. Birch; C. M. Skinner. Files: [Proof.md](Proof.md).
