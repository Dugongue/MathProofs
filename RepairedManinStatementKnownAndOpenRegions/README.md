# Repaired Left to Solve Manin statement: what is known and what is open (December 2026)

Left to Solve states Manin's conjecture for smooth Fano hypersurfaces over ℚ (problem wp-manin-conjecture; statement by @whiteblueman).

The accepted Lean refutation exploits three defects in that statement; see ManinLeanDisproofIsDimensionZero. The repaired statement RM removes them:

- dimension n ≥ 2;
- a finite set of removed polynomials;
- ρ equal to the Picard rank (RM-strict) or existential (RM-weak).

This index maps exactly where RM is a theorem and where it is open.

**Status:** written proofs, not independently audited. Every asymptotic used is from the literature. What is new is the faithful statement of each region for this encoding, the box-count transfer, and the map itself.

| Region | Status | Package |
|---|---|---|
| d = 1, every n ≥ 2 | holds (Schanuel) | RepairedManinHoldsForLinearAndQuadricHypersurfaces |
| d = 2, every n ≥ 2: conics, split and non-split quadric surfaces, quadrics with n ≥ 4 | holds | RepairedManinHoldsForLinearAndQuadricHypersurfaces |
| d ≥ 3, n ≥ (d−1)·2^d | holds unconditionally (Birch) | RepairedManinHoldsInCircleMethodRange |
| d = 3, n = 9 to 15; d = 4, n = 29 to 47; and so on | holds if smooth-weight asymptotics transfer to sharp boxes (unverified) | RepairedManinHoldsInCircleMethodRange |
| diagonal cubics, n ≥ 7 | holds (Vaughan) | RepairedManinCubicGapDiagonalOnly |
| general cubics, n = 8 | equivalent to a single Hessian-layer bound | RepairedManinCubicGapDiagonalOnly |
| general cubics, 3 ≤ n ≤ 7; diagonal cubics, 3 ≤ n ≤ 6 | open | RepairedManinCubicGapDiagonalOnly |
| index one (d = n ≥ 3), including every smooth cubic surface | open; no case known | RepairedManinIndexOneHasNoKnownCase |

## Conclusions

- No conditional result becomes unconditional. Hooley's octonary cubic asymptotic needs RH for Hasse–Weil L-functions. Heath-Brown's conditional cubic-surface bound needs rank-growth hypotheses for elliptic curves.
- RM-weak is not easier than RM-strict. For cubic surfaces, RM is exactly Manin's conjecture with a free constant.
- Remaining fidelity gaps after the repair:
  - c > 0 is not pinned to Peyre's constant;
  - U is a principal open set;
  - the exceptional set is closed rather than thin.

## Packages

- [RepairedManinCubicGapDiagonalOnly](../RepairedManinCubicGapDiagonalOnly/) — Repaired Manin statement for cubics below nine variables: proved for diagonal cubics with n >= 7, reduced to a Hessian-layer bound for general nonary cubics, and no conditional case is discharged by known L-function inputs.
- [RepairedManinHoldsForLinearAndQuadricHypersurfaces](../RepairedManinHoldsForLinearAndQuadricHypersurfaces/) — The repaired Lean Manin statement (n ≥ 2, finite Gs, ρ = rank Pic) holds for every smooth hypersurface of degree ≤ 2 (B, B log B for split quadric surfaces), robustly in Gs, with a fidelity audit and a draft Lean statement with computable ρ.
- [RepairedManinHoldsInCircleMethodRange](../RepairedManinHoldsInCircleMethodRange/) — The repaired Lean Manin statement (n ≥ 2, finite Gs, ρ = rank Pic) holds for every smooth Fano hypersurface with n ≥ (d−1)2^d, with c = 𝔖J/(2ζ(n+1−d)), and down to n ≥ 9 (cubics) / 29 (quartics) via a weighted-to-box transfer lemma; explicit open-region table.
- [RepairedManinIndexOneHasNoKnownCase](../RepairedManinIndexOneHasNoKnownCase/) — Repaired Manin statement in index one: lines are removable, the cubic-surface exponent is independent of the open set, ρ-free is no easier, and no smooth index-one case is known.
- [ManinLeanDisproofIsDimensionZero](../ManinLeanDisproofIsDimensionZero/) — the original Lean refutation uses a single point; the encoding defects.

## Credits

Schanuel, Birch, Heath-Brown, Hooley, Vaughan, Marmon–Vishe, Browning–Prendiville, Diao–Wurzinger, Salberger, Slater–Swinnerton-Dyer, Peyre, Franke–Manin–Tschinkel, Batyrev–Tschinkel, Santens, Tanimoto. Left to Solve statement: @whiteblueman. Refutation: @fisherTURBOSACADO, PR #168860.
