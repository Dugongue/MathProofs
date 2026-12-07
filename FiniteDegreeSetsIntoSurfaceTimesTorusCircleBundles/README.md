# Finite degree sets into circle bundles over Σ × T^{2k}

**Status: written proof, not independently audited.** Date 2026-12-07. Informal mathematics only, with no computation.

## Question

Let N_k be the principal circle bundle over Σ_g × T^{2k} (g ≥ 2) with Euler class [Σ] + ω, where ω is the standard symplectic class. The companion package CircleBundleTargetsOverSurfaceTimesTorus shows three things:
- N_k is aspherical, inflexible and chiral for k even: D(N_k, N_k) = {0, 1};
- every circle-bundle source has a finite degree set into N_k.

It leaves open whether D(M, N_k) is finite for **every** source M. That matters for the search for Z_{≤1} as a mapping degree set: over aspherical non-flat targets, Z_{≤1} needs an inflexible chiral target that receives infinite degree sets.

## Results

| | Statement | Status |
|---|---|---|
| **Theorem** | Let N be the circle bundle over Σ_g × T^{2k} (g ≥ 2, k ≥ 1) with Euler class m[Σ] + ω₀, where m ≠ 0, ω₀ is an integral constant 2-form on T^{2k} and ω₀^k ≠ 0. Then for every closed oriented (2k+3)-manifold M, D(M, N) is **finite** | PROVED, modulo the cited Brooks–Goldman rigidity |
| Lemma 1–2 | A representation volume vol(ρ₁, ρ₂) for ρ₁ : π₁M → PSL₂R and ρ₂ : π₁M → R^{2k}, satisfying deg f = vol(f_*)/vol(N) | PROVED |
| **Lemma 3** (torus rigidity) | vol is constant along every component of the quadric {ρ₂ : ρ₂^*ω₀ = −e(ρ₁)}. The surface factor kills the variation that makes Heisenberg targets flexible | PROVED |
| Lemma 4–5 | At integral ρ₂ = A_*, vol equals the Seifert (SL̃₂) volume of ρ₁ restricted to the 3-manifold A^{-1}(pt). Hence it is locally constant in ρ₁ | PROVED from the cited input |
| Proposition 6 | If a^*[Σ] = 0 rationally, the degree is 0 | PROVED |
| **Corollary** | Z_{≤1} (indeed every infinite set) is not D(M, N_k) for any M. The targets N_k are excluded from the Z_{≤1} search for all sources | PROVED, modulo the cited rigidity |

The case k = 0 is the classical Brooks–Goldman finiteness for SL̃₂-manifolds.

Mechanism: the degree is a Hopf-type invariant (1/(k+1)!)∫ α ∧ (dα)^{k+1}, where dα is the pull-back of the Euler form. Write the pulled-back form as U + W, with U from the surface and W from the torus. Variations of the torus data change the invariant by ∫ γ ∧ U ∧ W^k. Substituting U = dα − W, this integral vanishes by the pointwise identities U ∧ U = 0 and W^{k+1} = 0. Variations of the surface data reduce, by slicing along fibres of the torus map, to Brooks–Goldman rigidity in dimension 3.

## Open questions

- Euler classes with mixed terms in H¹(Σ) ⊗ H¹(T^{2k}).
- Bases (hyperbolic manifold) × torus of higher dimension, and other rigid × flat combinations.
- Whether some inflexible chiral aspherical target (e.g. a Dyer-type nilmanifold) receives a degree set that is bounded above and unbounded below. This is the remaining route to Z_{≤1} over aspherical targets.
- An explicit bound on |D(M, N)| in terms of M.

## Prior art and credits

- R. Brooks, W. Goldman, *Volumes in Seifert space*, Duke Math. J. 51 (1984): volume of representations into Iso(SL̃₂R), constant on components. We use this in the form stated by P. Derbez, Y. Liu, S. Wang, arXiv 2006.14770, §3.1.
- P. Derbez, Y. Liu, H. Sun, S. Wang, *Volume of representations and mapping degree*, arXiv 1703.07443: finiteness of volumes when the structure group has a cocompact semisimple subgroup. That hypothesis fails here because of the Heisenberg factor.
- C. Neofytidis, H. Sun, Y. Tian, S. Wang, Z. Wang, arXiv 2505.16285: degree sets between circle bundles. Their finiteness results restrict the source to circle bundles.
- The targets N_k and the circle-bundle-source finiteness come from the companion package CircleBundleTargetsOverSurfaceTimesTorus.

No statement of this finiteness for N_k with arbitrary sources was found in a light search (2026-12-07).

Files: [Proof.md](Proof.md).
