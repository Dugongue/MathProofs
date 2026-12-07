# C^k functions on real algebraic space curves

Status: written proof, not independently audited.

This package decides Hilbert's tenth problem for the rings C^k(X), 1 ≤ k < ∞, of restrictions of C^k functions to a real algebraic curve X ⊂ R^N in any dimension N. It removes the planarity assumption of `DifferentiableFunctionsOnPlaneCurveSingularities`. Planar projection does not preserve C², and multivariate interpolation nodes need not be poised. Both obstacles are bypassed by a criterion in which the transverse jets are unknowns.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Fibre-jet criterion.** At a ∈ X, take coordinates (x, y) ∈ R × R^{N−1} with {x = 0} transverse to the tangent cone, and half-branches y = ψ_m(x). A function g that is Puiseux on half-branches is C^k near a iff there are: a polynomial T of degree ≤ k with T(a) = g(a); and Puiseux transverse jets Φ_m = Σ_{\|β\|≤k} c_{m,β}(x)(y − ψ_m)^β with c_{m,0} = g_m, such that ∂_y^β(Φ_m − T) = o(\|x\|^{k−\|β\|}) on branch m and ∂_y^β(Φ_m − Φ_l) = o(\|ψ_m − ψ_l\|^{k−\|β\|}) on branch l. Necessity holds for every g. | PROVED (written) |
| 2 | H10 for C^k germs at any point of any real algebraic curve in R^N over Q^rc is decidable; solvable systems have half-branch-semialgebraic solutions. | PROVED (written) |
| 3 | H10(C^k(X)) is decidable for every real algebraic curve X ⊂ R^N over Q^rc, 1 ≤ k < ∞. | PROVED (written), inherits the status of the curve framework of `RealFunctionRingsDimensionDichotomy` §3 and `RealFunctionRingsOneVariable` Lemmas 5.1, 5.4 |
| 4 | The criterion re-proves the planar theorem without node sets or the ultrametric lemma. | remark |

With this, the dimension dichotomy for real function rings on real algebraic sets is decidable on the dim ≤ 1 side for C⁰, C^k (all k), C^∞, C^ω_loc and N_loc, with no restriction on the singularities or the embedding dimension.

## Idea

Conditions are imposed only fibrewise (at a fixed x). The unknown transverse jets are chosen semialgebraically, hence they are Puiseux in |x|. Puiseux o-bounds then upgrade to bounds on all x-derivatives, so smoothness along the curve comes for free. The Whitney field is the family of Taylor polynomials of Φ_m at the branch points. In the key estimate, the difference Φ_m − Φ_l is expanded about branch l and evaluated on branch l, so every surviving term differentiates each factor (y − ψ_l). The gain over the distance scale d ≳ |x|^{λ_{ml}} is then (λ − 1)(|α| − |β′|) ≥ 0, plus the strict gain from the o-bound.

## Open questions

- An explicit, value-only criterion on space curves (analogue of the planar divided-difference criterion). This would need a poised multivariate interpolation scheme adapted to the cluster tree of half-branches.
- The C^∞ case at singular points with uniformity in k is covered by the jet-and-conductor argument of `RealFunctionRingsDimensionDichotomy`. A direct derivation from Theorem 1 (uniform in k) is not given.
- Nash neighbourhood rings N_nb on singular curves remain open, as in the earlier folders.
- Plane germs with positive-dimensional fibres (C⁰/C^k germs at 0 ∈ R²) are untouched here.

## Credits

The proof uses:
- Whitney's extension theorem (H. Whitney, 1934);
- Puiseux expansions, semialgebraic choice and Tarski–Seidenberg (Bochnak–Coste–Roy, *Real Algebraic Geometry*).

Related general theory includes:
- Bierstone–Milman–Pawłucki and Fefferman (Ann. of Math. 2006);
- Bierstone–Campesato–Milman (arXiv:2010.13815);
- Bierstone–Campesato (arXiv:2610.07210);
- Kocel-Cynk–Pawłucki–Valette (Arch. Math. 2019).

None of these is used, and none states the nonlinear decidability result here; this was checked by a web search only.

See `Proof.md`.
