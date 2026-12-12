# ℂ(t)-lines on hypersurfaces and Picard numbers of elliptic surfaces

**Status: written proof, not independently audited.** Status of each row below.

## Summary

Let K = ℂ(t). A smooth hypersurface X ⊂ ℙ^N_K with coefficients in ℚ̄(t) is the generic fibre of a pencil-type family 𝒳 → ℙ¹ of complex hypersurfaces. A K-line on X is the same thing as a ruled surface in 𝒳 that dominates ℙ¹ and is ruled by lines of the fibres, one line in each general fibre.

LINE_N(K) asks whether such a line exists for smooth X ⊂ ℙ^N. We combine two Top-20 items:
- #6: every projective scheme is a Fano scheme;
- #17: H10 over ℂ(t) on the curve layer is ≡_tt Picard numbers.

This places LINE_N(K) dimension by dimension.

| N | Status of LINE_N(ℂ(t)) | Status |
|---|---|---|
| ≤ 3 | decidable. Quadric surfaces: a line exists iff the discriminant is a square. Degree ≥ 3: F(X) is finite | PROVED |
| 4, d = 1, 2 | always yes (quadric threefold: u(ℂ(t)) = 2 gives Witt index 2) | PROVED |
| 4, d ≥ 4 | ≤_tt RHO, decided outright unless F(X) has a genus-one component whose Jacobian surface has χ ≥ 3 | PROVED (from #17) |
| 4, d = 3 | ℂ(t)-points on the Fano surface (general type, inside a 5-dimensional ppav). Yes if X is isotrivial. Otherwise OPEN | OPEN |
| 5 | {ρ ≥ m} ≤_T LINE_5: deciding ℂ(t)-lines on fourfolds in ℙ⁵ would compute geometric Picard numbers of all Weierstrass elliptic surfaces over ℚ̄, which is open for χ ≥ 3 | CONDITIONAL on SchemeOfLinesSharpBounds Thm C holding over ℚ̄(t) (its proof is field-generic; not re-checked here) |
| all N | LINE(ℂ(t)) ≡_m PROJ(ℂ(t)), the projective point problem (H10 over ℂ(t) for homogeneous systems), and this holds class by class | PROVED |
| N ≥ 6, d = 3 | every smooth cubic has a ℂ(t)-line (F(X) is smooth Fano, so Graber–Harris–Starr applies) | PROVED (probably folklore) |
| d(d+1)/2 < N | yes whenever F(X_s) is smooth for general s (e.g. a pencil through a general member); the hard instances live at d(d+1)/2 ≥ N or at singular Fano schemes | PROVED |

**Theorem 1 (transfer).** For every class 𝒞 of projective schemes, deciding ℂ(t)-lines on smooth X with F(X) ∈ 𝒞 is many-one equivalent to deciding ℂ(t)-points on members of 𝒞.

**Theorem 2 (curve layer).** Deciding ℂ(t)-lines on smooth hypersurfaces whose Fano scheme is a curve is ≡_tt RHO. For genus-one Fano curves it is ≡_T {(S, m) : ρ(S) ≥ m}. It is decidable unconditionally when every genus-one Jacobian surface involved has χ ≤ 2, and decidable for all inputs under the Tate conjecture for divisors.

**Corollary 3 (dimension ladder).** The table above. Unconditionally, the least N at which LINE_N(ℂ(t)) is not known to be decidable is 4 (cubic threefolds). If the Picard-number problem for elliptic surfaces with χ ≥ 3 is undecidable, then LINE_5(ℂ(t)) is undecidable. This uses the conditional row for N = 5.

## Which Top-20 items it combines
- #6, Ganz 2612.00619 Thm 2.1, run over the infinite computable field ℚ̄(t).
- #17, the packages HilbertTenthForCurvesOverCtAndPicardNumbers (4f70b1b) and UnconditionalGenusOneDecidabilityOverCt (19d8f53).
- The number-field ladder of package 1c1102b, here over ℂ(t).

## Honest assessment and score

The transfer is formal once #6 is effective over ℚ̄(t). The new content is threefold:
- the purely geometric reformulation: ruled surfaces in pencils of hypersurfaces, versus Picard numbers;
- the ladder;
- the observation that smooth cubics in ℙ^N with N ≥ 6 always carry ℂ(t)-lines, while N = 4 and 5 are the cubic threefold and the hyperkähler cubic fourfold.

Prior-art search: we found no decidability statement for lines over ℂ(t), with these queries:
- web: "lines on hypersurfaces over function field ℂ(t) Fano scheme section";
- "rational lines cubic hypersurface function field decidable".

The Graber–Harris–Starr consequence for cubics is very likely known to experts. We mark it as probably folklore and do not claim it.

**Self-score: 6.**

## Open questions
1. Cubic threefolds over ℂ(t): is the existence of a ℂ(t)-point on the Fano surface decidable? An effective Mordell–Lang over function fields for surfaces in abelian 5-folds would settle it.
2. Cubic fourfolds (N = 5, F hyperkähler): when does a family of cubic fourfolds over ℙ¹ carry a ruled threefold of lines? Is this governed by Hodge classes of the total space?
3. Is PROJ(ℂ(t)) equivalent to affine H10(ℂ(t))? The usual compactification uses anisotropic forms in many variables, and ℂ(t) is C₁, so it has none in more variables than the degree.

## Credits
- D. Ganz (Hexagon 2612.00619).
- T. Graber, J. Harris, J. Starr (math/0109220).
- F. Campana; J. Kollár, Y. Miyaoka, S. Mori.
- A. Altman, S. Kleiman; W. Barth, A. Van de Ven.
- B. Poonen, D. Testa, R. van Luijk (arXiv 1210.3720).
- S.-L. Tan; C. Tsen.
- H. Clemens, P. Griffiths.
