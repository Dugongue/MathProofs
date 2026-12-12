# ExtremalGenusHilbertSchemesOfCurvesOnSmoothHypersurfacesAreIndependent

**On a smooth hypersurface, only the extremal level of each Hilbert scheme of curves can be prescribed. At that level, arbitrary strictly superadditive genus profiles can be, for example plane curves of every degree independently.**

Our package HilbertSchemesOfCurvesOnSmoothHypersurfacesAreUniversal realises Hilb^{et+1}(H) ≅ W_e independently for rational curves of degrees e ≤ D. This package explains why the levels χ = 1 − g are the right objects to prescribe, and extends the result to curves of positive genus.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | On any projective X of dimension ≥ 2, Hilb^{et+χ}(X) ≠ ∅ implies Hilb^{et+χ+1}(X) ≠ ∅ of dimension ≥ dim X (add a point). So in each degree only the minimal level χ_min(e) can be an arbitrary scheme | PROVED (elementary) |
| 2.2–2.3 | For a strictly superadditive profile of integral curves C_e (Σ r_i(1 − g_i) > 1 − g_e for every nontrivial decomposition e = Σ r_i·i) and arbitrary W_e, there is a smooth hypersurface H over Q with Hilb^{P_{C_e}}(H) ≅ W_e (universal family W_e × C_e) and Hilb^{et+χ}(H) = ∅ for χ < 1 − g_e, for all e simultaneously | PROVED (uses 2612.00619 Cor 8.2) |
| 3.1 | Plane profile: for arbitrary W_1, …, W_D, a smooth hypersurface whose degree-e curves of maximal genus (e−1)(e−2)/2 form W_e for every e ≤ D, all copies of a fixed smooth plane curve. Its stable-map stacks in degree ≤ D come only from W_1 and W_2 | PROVED |
| 3 | (SS) is needed by the method: line + elliptic plane cubic versus rational quartic gives an extra W_1 × W_3 inside Hilb^{4t+1} of the model | PROVED (example) |

Status: written proofs, not independently audited.

## Open questions

1. Is strict superadditivity necessary, or does its non-strict form (which holds on every H with disjoint representatives) suffice?
2. Describe the levels above χ_min(e) on these hypersurfaces.

## Credits

D. Ganz, Hexagon 2612.00619 (Theorem 7.1, Corollary 8.2). Our package HilbertSchemesOfCurvesOnSmoothHypersurfacesAreUniversal. G. Castelnuovo (genus bound).
