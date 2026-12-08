# BoundedDegreePointsAndDensityDegreeSetsOfHypersurfaces

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

The announced file `BombieriLangHypersurface.lean` (L. Alpöge and coauthor, December 2026, statement released without proof) has two height clauses in `FromEquations`:

- `GeneralOver`: the height of a point of a variety of general type, outside an explicit exceptional set E, is at most G(g+[F:Q])·(1 + log|disc F|).
- `OneHypersurfaceOver`: for every d and D, all points over fields of degree ≤ d and discriminant ≤ D lie on one hypersurface Ψ_{d,D} that does not contain V. Ψ_{d,D} has size at most 2^{(G(g)+3)^{g+2}} + 2^{20(d+1)²(G(g+d)(log₂D+2)+1)}.

This package checks how the two clauses relate. It then extracts what they say about points of bounded degree on hypersurfaces: density degrees, and discriminants of the number fields cut out by rational lines.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | `OneHypersurfaceOver` follows from `GeneralOver`, with the announced size. The first term 2^{(G+3)^{g+2}} is exactly enough for the product of all exceptional polynomials H ∈ 𝓗. The second term covers an interpolating form through the points of bounded height, after a generic projection to a hypersurface in P^{n+1}. So the clause is redundant, and the two clauses are consistent | PROVED (sketch: Siegel's lemma and point-counting constants checked to order of magnitude only) |
| 2 | `WithForms` together with `SizedDataExist` gives an algorithm that, for every V of general type, computes Ψ_{d,D} by searching for the pluriform data, which exist by `SizedDataExist`. On non-general-type input the search does not stop. General type is semi-decidable (also known unconditionally) | CONDITIONAL on BombieriLangHypersurface.lean (`WithForms`, `SizedDataExist`) |
| 3 | For V of general type: points of degree ≤ e over fields of bounded discriminant are never Zariski dense, and they lie on an explicit hypersurface. Any Zariski-dense set of degree-e points needs unbounded discriminants. Off E, log|disc Q(P)| ≥ h(P)/G(g+e) − 1 | CONDITIONAL (`GeneralOver`); the qualitative part also follows from Bombieri–Lang field by field |
| 4 | Line sections. Let X ⊂ P^n be smooth of degree d ≥ n+2 over Q. Outside an explicit divisor of the Grassmannian of lines (the lines meeting E), every rational line L with X ∩ L irreducible cuts out a degree-d field K_L with log|disc K_L| ≥ (h(L) − log 2)/(2G(g+d)) − 1. The divisor cannot be dropped: secant lines of special subvarieties have fields of bounded discriminant | CONDITIONAL (`GeneralOver`); the unconditional lower bound is OPEN |
| 5 | Density degree μ(X) (least e such that points of degree ≤ e are Zariski dense), for a geometrically irreducible hypersurface of degree d over Q: μ(X) ≤ d always; μ(X) ≤ d−1 if X has a smooth rational point; μ(X) ≤ d−2 if the rational points of X are dense in some positive-dimensional subvariety meeting the smooth locus. Points of degree exactly d are dense | PROVED (unconditional; folklore constructions) |
| 6 | For X of general type, the rational points lie in E plus a finite set. So the μ ≤ d−2 construction runs only along potentially dense subvarieties inside E. In particular, if dim X ≤ 3 and X contains no curve of geometric genus ≤ 1, then X(Q) is finite and computable and the construction is unavailable | CONDITIONAL (`GeneralOver`) |
| 7 | Conjecture (higher-dimensional Debarre–Klassen). For a smooth X_d ⊂ P^n of general type with finitely many rational points, points of degree ≤ d−2 are not Zariski dense. For n = 2 and d ≥ 7 this is the Debarre–Klassen theorem | OPEN; neither direction follows from the announcement |

## Known versus new

KNOWN: Northcott; Hermite–Minkowski; Siegel's lemma; Hilbert irreducibility; the uniform position principle; the Debarre–Klassen theorem on smooth plane curves; the constructions in Result 5.

New here:

- the check that the announced `OneHypersurfaceOver` is a consequence of `GeneralOver` with the announced constants (Result 1). This is a consistency check of the announcement;
- the discriminant growth of line sections under the announcement (Result 4);
- the formulation of Result 7.

## Weakest step

Result 1 is a sketch. The orders of magnitude of the Siegel-lemma coefficients and of the count of points of bounded degree and height were checked, but not every numerical constant. Result 4 uses the height inequality h(L) ≤ 2h(P) + log 2 for the line through two conjugate points.

## Open questions

1. An unconditional lower bound for disc K_L as L varies outside a proper closed subset of the Grassmannian. This is a squarefree-type statement for the discriminant form of degree 2d−2 in Plücker coordinates. It is known only on average or under abc.
2. Result 7 in any dimension n ≥ 3.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (file BombieriLangHypersurface.lean). O. Debarre, M. Klassen; D. Northcott; C. Siegel; D. Hilbert; J. Harris; E. Bombieri; S. Lang; P. Vojta.
