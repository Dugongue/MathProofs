# CircleBundlesOverSurfaceTimesTorusDegreeClassification

**Status: written proof, not independently audited.** The finiteness half is quoted from earlier packages and rests on Brooks–Goldman rigidity of Seifert volume. No priority claimed.

## Question

Which circle bundles N over Σ × T^{2k} (Σ a closed hyperbolic surface) have finite mapping degree sets D(M, N) from every source, and can any of them realise Z_{≤1} = {n ≤ 1} as a degree set? Earlier packages settled Euler classes whose torus part ω₀ is nondegenerate.

## Results

| Claim | Status |
|---|---|
| **Theorem 1.** Over any base S × T^{2k} (H²(S;Z) torsion-free), shear-and-scale maps give N self-maps of unbounded degree when the torus part is degenerate and either the kernel-direction mixed classes b″ vanish or e_S − W ∈ Q·I(b″); or when the torus part is nondegenerate and e_S = W | PROVED |
| **Theorem 2 (classification over Σ × T^{2k}).** D(M, N) is finite for every M iff ω₀^k ≠ 0 and e^{k+1} ≠ 0; in every other case N has self-maps of arbitrarily large degree | PROVED (finite half cited, mod Brooks–Goldman) |
| **Remark.** With degenerate torus part, e^{k+1} ≠ 0 does not imply finiteness (k = 1, e = b₁×x₁ + b₂×x₂, b₁∪b₂ ≠ 0: self-degrees μ³) | PROVED |
| **Lemma 4.** D(M, N) = Z_{≤1} forces D(N, N) ⊆ {0, 1} | PROVED |
| **Corollary 3.** No circle bundle over Σ × T^{2k}, with any Euler class, realises Z_{≤1} | PROVED (mod Brooks–Goldman) |
| **Corollary 4.** Over Σ₁ × Σ₂ × T^{2k}: the same exclusion whenever Theorem 1 applies | PROVED |
| Finiteness of D(M, N) over Σ₁ × Σ₂ × T^{2k} outside Theorem 1; Z_{≤1} as a degree set | OPEN |

## Method

Put the integral alternating form of the torus part in Frobenius normal form, split the torus into a symplectic part and the kernel part, shear the symplectic coordinates by y′ = C′^{-T} b′ and the kernel coordinates by classes z″ chosen with the unimodular cup-product pairing on the surface, and scale both so that the Euler class is multiplied by a square; the bundle then maps to itself through a fibrewise cyclic quotient.

## Open questions

1. Finite degree sets over Σ₁ × Σ₂ × T^{2k} (the slicing lemma fails because the surface 2-form no longer squares to zero), and over Σ₁ × Σ₂ with mixed Euler class.
2. Does every circle bundle over S × T^{2k} with bounded self-degrees of S and no shear-and-scale self-map have finite degree sets?
3. Z_{≤1} as a mapping degree set (by Lemma 4 the target must have self-degrees in {0, 1} only).

## Credits

- R. Brooks and W. Goldman (Seifert volume); C. Neofytidis, H. Sun, Y. Tian, S. Wang, Z. Wang (degrees of maps between circle bundles, arXiv:2505.16285, and related work), which treat circle bundles over hyperbolic-type bases; Frobenius normal form of alternating forms.
- Earlier packages of this repository: `FiniteDegreeSetsIntoSurfaceTimesTorusCircleBundles`, `MixedEulerClassCircleBundlesDegreeDichotomy`, `DegreeSetUnionsOverAsphericalTargets`.

See [Proof.md](Proof.md).
