# Mixed Euler classes over Σ × T^{2k}: the top Euler power decides finiteness of degree sets

Status: written proof, not independently audited. See [Proof.md](Proof.md).

Setting: N is the circle bundle over B = Σ_g × T^{2k} (g ≥ 2) with Euler class
e = m[Σ] + ω₀ + Σ b_l × x_l, where ω₀ = ½ΣC_{jl}x_jx_l is nondegenerate and the mixed part b ∈ H¹(Σ)⊗H¹(T) is arbitrary.
This extends the package FiniteDegreeSetsIntoSurfaceTimesTorusCircleBundles, which needs b = 0.

## Results

| Statement | Status |
|---|---|
| e^{k+1}[B] = (k+1)·m'·ω₀^k[T], with m' = m − ½⟨y^T C y,[Σ]⟩, y = C^{-T}b (real shear lemma) | proved |
| e^{k+1} ≠ 0 ⇒ D(M,N) finite for every closed oriented M | proved, modulo the Brooks–Goldman constancy of Seifert volume on path components |
| e^{k+1} = 0 ⇒ D(N,N) ⊇ {λ^{2k+2} : λ ≡ 1 mod det C}, infinite (explicit shear-and-scale self-maps) | proved |
| Shear-and-scale fibre maps F(s,x) = (s, λx + φ(s)) lift with fibre degree λ² iff e^{k+1} = 0 | proved |
| Corollary: no such N (any mixed term, ω₀ nondegenerate) has D(M,N) = Z_{≤1} for any M | proved (same caveat) |

## Method

A real shear x ↦ x + Y(s), with Y a primitive of the rational classes y = C^{-T}b, rewrites the curvature form as
σ'' + ω₀(dx + y), with σ'' a 2-form on Σ of total mass m'. The representation-volume argument for the unmixed
case then runs with the hyperbolic form scaled by m' and with rational torus data; a scaling identity
vol_{s²λ}(ρ₁, sρ₂) = s^{2(k+2)}vol_λ(ρ₁, ρ₂) clears denominators so the slicing lemma and Brooks–Goldman apply.

## Open questions

- Degenerate torus part (ω₀^k = 0).
- Bases Σ₁ × Σ₂ × T^{2k}, or hyperbolic manifolds of dimension ≥ 3 times tori (the identity U ∧ U = 0 fails).
- A source with degree set bounded above and unbounded below into an inflexible chiral target (Dyer-type nilmanifolds).
- Explicit bounds on D(M,N) in Part 1.

## Credits

- R. Brooks and W. Goldman, Volumes in Seifert space, Duke Math. J. 51 (1984): the rigidity input.
- Derbez, Liu, Sun and Wang (arXiv 1703.07443) and Derbez–Liu–Wang (arXiv 2006.14770) for the representation-volume framework.
- Neofytidis, Sun, Tian, Wang and Wang (arXiv 2505.16285): finiteness for fibre-preserving maps between circle bundles over hyperbolic bases; the base here is not hyperbolic and maps are arbitrary.
