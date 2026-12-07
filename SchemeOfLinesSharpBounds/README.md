# Degree and dimension bounds for schemes of lines on smooth hypersurfaces

**Status: informal written proofs, not independently audited, not refereed.** One half of the main frontier statement is prior art (a 2026 preprint); this is marked below.

Question: hexagon:2612.00619 shows every projective scheme W is the full scheme of lines F₁(X) of some smooth hypersurface X ⊂ P^N of degree d. How small can (N,d) be, and where does a non-reduced F₁ first appear?

Full text: [Proof.md](Proof.md).

## Results

| Statement | Status |
|---|---|
| Smallest (N,d) with non-reduced F₁ is (4,4) | classical (Fermat quartic threefold) |
| At any line, F₁ has embedding dimension ≤ 2N−6 and needs ≤ d−3 local equations; both attained at once (Theorem A) | proved here; the inequalities are probably folklore |
| Non-reduced F₁ exists for every d ≥ N ≥ 4 (Theorem B.2) | proved here; probably folklore |
| F₁ is reduced for N ≤ 3, d ≤ 3, and d = 4 with N ≥ 5 (Theorem B.1, B.3) | proved here |
| F₁ is reduced for 5 ≤ d ≤ N−1, over C | **prior art**: C. Yu, arXiv:2610.38812, Cor. 6.4 (preprint) |
| Hence, over C: F₁ can be non-reduced exactly when d ≥ N ≥ 4 | combination of the three rows above |
| Effective universality: N = (r+1)(r+2)−1 without padding coordinates, explicit degree; N = κ(W)+3 after projection, e.g. 2 dim W + 3 for smooth W (Theorem C) | proved here |
| Necessary conditions N ≥ 3+⌈e/2⌉, d ≥ r+3, d ≥ 2N−3+r−e (Theorem D) | proved here |
| Smooth curve of lines W of genus γ on a smooth degree-d threefold in P⁴ sweeping X∩G, deg G = g: 2(d−3)(γ−1) = dg(d²−4d+5), g > 3 + 2/(d−3), (d−3) divides 3g (Theorem E) | proved here; no prior statement located; agrees with the quartic (801) and the Dwork pencil (626) |
| F₁ of a smooth quintic threefold is never a smooth curve; a smooth F₁ keeps n₀ ≡ 25 (mod 50) isolated lines (Theorem E.6) | proved here |
| Minimal N for a smooth curve W: 3 iff W ≅ P¹ ⊔ P¹; 4 for Fano curves of quartic threefolds (genus 801) and possibly for curves from degree ≥ 6 with all component genera in an explicit sparse set (≥ 86); 5 otherwise, in particular for every connected curve of genus ≤ 85 (Corollary E with Theorem F) | proved here, using Debarre–Manivel connectedness |
| Degree ≥ 6: each line of such a family has a hyperplane tangent to X at d−2 of its points; for g < d the cutting hypersurface G is singular along the double curve and the swept surface has non-ordinary singularities; (d,g) = (6,4) and (7,4) are excluded (Theorem F) | proved here; whether F₁ can be a smooth curve in degree ≥ 6 remains open |
| Deforming the cone curves of A(x₀,x₁) + g(y): at leading order one needs lines with contact ≥ d−1 along a plane section of a surface (lines on a monoid). No such family exists if {g = 0} has no tangent line of contact ≥ d−1, nor, for d ≥ 6, if the tangent planes along the section are concurrent (all Dwork-type deformations). For d = 5 the criterion h₂³ ≡ c·Hess(g) mod g recovers the Dwork pencil (Theorem G) | contact-family statements proved here; the reduction to them is formal; the remaining case is Theorem H |
| Explicit smooth threefolds B(x₀,x₁) + f(y₂,y₃) = D_d(y₄, x₀·l(y₂,y₃)), D_d(α+β, αβ) = α^d + β^d, of every degree d ≥ 4 (e.g. x₀^d + x₁^d + y₂^d + y₃^d = D_d(y₄, λx₀y₂), λ^d ≠ 1) with a non-conical curve of lines of genus 1 + d²(d−2) sweeping a surface of degree 2d²; general normal bundle O ⊕ O(3−d); F₁ singular at exactly 2d²(d−1) pencil-type lines of the family, equal to the defect of the genus formula (Theorem H) | proved here; no prior-art search run for this family; other lines on these threefolds not analysed |

Consequences: on quartics every singularity of F₁ is a hypersurface singularity; no fixed N and no fixed d carries all singularity types; the minimal N is exactly 3 for reduced finite schemes and exactly 4 for curvilinear non-reduced finite schemes.

## Open

- Exact minimal N for a given W, between max(dim W, ⌈e/2⌉)+3 and κ(W)+3, for smooth W of dimension ≥ 2 and for fat points.
- Does any smooth threefold of degree ≥ 6 in P⁴ have F₁ equal to a smooth curve? This is the only gap left in the curve case. The threefolds of Theorem H carry non-conical curves of lines in every degree, but F₁ is singular at 2d²(d−1) of them; what is needed is a family with zero defect in the genus formula.
- Removing the additive term max(2, ⌈δ/2⌉) from the degree bound.
- Positive characteristic; an independent proof of reducedness for 5 ≤ d ≤ N−1.

## Credits

C. Yu (arXiv:2610.38812) for the dimension and reducedness theorems used in Theorem B.5 and D.3; Harris–Tschinkel (arXiv:math/9809015) for the quartic threefold; B. Segre for the bound on families of lines; Kleiman–Altman for the smoothness criterion; Debarre–Manivel (arXiv:alg-geom/9611033) for connectedness; Candelas–de la Ossa–van Geemen–van Straten (arXiv:1206.4961) and Mustaţă (arXiv:math/0311252) for the Dwork pencil; Kleiman for the multiple-point formulas; hexagon:2612.00619 for the existence theorem.
