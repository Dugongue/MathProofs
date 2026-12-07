# CircleBundleTargetsOverSurfaceTimesTorus

**Status: written proof, not independently audited.** One cited input: the fibre-preserving degree formula of Neofytidis–Sun–Tian–Wang–Wang (Theorem 1.3 of arXiv 2505.16285).

## Question

Is Z_{≤1} = {…, −2, −1, 0, 1} a mapping degree set D(M,N)? This is open in the literature. Over aspherical non-flat targets, the union lemma of `DegreeSetUnionsOverAsphericalTargets` reduces it to two conditions:
- the target is inflexible and chiral (D(N,N) = {0,1});
- finitely many sources with degrees ≤ 1 cover the negative integers.

Here we produce simple inflexible chiral targets and test them against their natural sources.

## Results

| Claim | Status |
|---|---|
| **Theorem A.** N_k is the circle bundle over Σ_g × T^{2k} (g ≥ 2) with Euler class [Σ] + Σ x_{2i−1}x_{2i}. Then D(N_k,N_k) = {0,1} for k even and {0,±1} for k odd. Aspherical, inflexible and chiral in dimensions 3, 7, 11, … | PROVED |
| **Theorem B.** For every principal circle bundle M → Y over a closed oriented (2k+2)-manifold Y, D(M, N_k) is finite. Nonzero degrees are d^{k+2}⟨e_M^{k+1}⟩/(k+1)!, with d fixed up to finitely many choices by a power identity. For k even they have one sign | PROVED |
| **Proposition C.** Nilmanifold sources into nilmanifolds whose automorphisms all have determinant 1 (Dyer type): D(M,N) ⊆ {0, c_M} | PROVED |
| Corollary D. These source classes cannot assemble Z_{≤1} over these targets | PROVED |
| Z_{≤1} itself | OPEN |

## Method

Lemma 1 is a centraliser computation (it needs ω nondegenerate): nonzero-degree maps from circle bundles are fibre-preserving, even though the base Σ × T^{2k} has a central Z^{2k}.

The key step is a **power identity**. Write the pulled-back Euler class as u + w, with u from the surface and w from the torus. Then u² = 0 and w^{k+1} = 0, so

(u+w)^{k+1} = (k+1)·u·w^k.

This forces d·⟨e_M^{k+1}⟩ = (k+1)·⟨u e_M^k⟩. Kneser's inequality bounds u on a surface representing e_M^k ∩ [Y].

## Open questions

1. Z_{≤1}.
2. Is D(M, N_k) finite for every source M? If so, N_k is useless for Z_{≤1}. The degree of a general map is a Hopf-type invariant ∫ α ∧ (dα)^{k+1}.
3. Sign-definite degree polynomials from free-nilpotent sources into Dyer-type nilmanifolds. Chirality is necessary for these, and homogeneity forces the polynomial to be ≤ 0 once it is bounded above.

## Credits

- Neofytidis, Sun, Tian, Wang, Wang, *Maps between circle bundles: fiber-preserving, finiteness and realization of mapping degree sets* (arXiv 2505.16285, Math. Z. 2026). They cover hyperbolic and SCF bases; Σ × T^{2k} is not SCF.
- Neofytidis–Wang–Wang (arXiv 2109.13790).
- Costoya–Muñoz–Viruel (arXiv 2301.13719).
- Costoya–Muñoz–Valverde-Morales–Viruel (arXiv 2607.27993).
- Dyer (1970).
- Kneser's degree inequality.
- Earlier folders: `DegreeSetUnionsOverAsphericalTargets`, `SignSelectingDegreeSets`.

No priority claimed for the k = 0 case (classical).

See [Proof.md](Proof.md).
