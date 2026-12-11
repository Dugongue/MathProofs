# The Steinitz closing equation and Grünbaum's rationality conjecture

Status: informal, not independently audited.

## The classical problems

- **Steinitz (1894).** Every combinatorial (n₃) configuration (n points, n lines, three points on each line, three lines through each point) can be drawn with all but at most one incidence straight (Dukes–Iwasaki, arXiv 1801.10326, Thm 2.3, opened). Whether the last incidence can also be made straight is the realisability question for (n₃) configurations. Its complexity is open: it is entry CG-Open15 (Pisanski) of the ∃ℝ compendium (Schaefer–Cardinal–Miltzow, arXiv 2407.18006, opened).
- **Grünbaum's conjecture (GC).** Every (n₃) configuration with a real realisation has a rational one (Grünbaum, *Configurations of Points and Lines*, 2009; Conjecture 1 in Solymosi, arXiv 2408.09370, opened). It is open in general. It is known for n ≤ 12 (Sturmfels–White) and n = 13 (Kocay), both as quoted by Solymosi. For all ten 10₃ configurations, rational realisations are Zariski-dense in the real ones (Sink, arXiv 2312.07542, Thm 1.1, opened). Solymosi proves the analogue for arrangements of at most 8 points.

## The fit and its kill test

We tested whether the concurrence wall at three (DesarguesForcingAndTheConcurrenceWallAtThree: point-degree 3 with lines of ≤ 7–8 points is equivalent to Th_∃⁰(K)) can be balanced to bidegree (3, 3). If so, (n₃) realisability would be Th_∃⁰(K)-complete, and undecidable over ℚ.

**Kill test: fails, for a structural reason that does not depend on the gadget.** By our earlier BidegreeThreeConfigurationsHaveOneClosingEquation (re-read for this package, found correct), an incidence structure with every point on ≤ 3 lines and every line of ≤ 3 points is a free ruler construction plus **at most one equation per (n₃) component**. Forcing gadgets, chaining and virtual lines cannot add equations at bidegree (3, 3). Any hardness must be packed into the single closing determinant. **The surviving form of the fit refutes a named conjecture**: Th_∃⁰(ℚ)-hardness of (n₃) realisability would disprove Grünbaum's conjecture.

## Results

| | Statement | Status |
|---|---|---|
| Prop 1.1 | Bidegree (≤ 3, ≤ 3): realisation space = open subscheme of a smooth rational tower cut by one equation per (n₃) component; gadgets cannot add equations | proved (from our BidegreeThree… package, rechecked) |
| Prop 1.2 | "The last Steinitz incidence can be straightened" ⟺ an admissible zero of the closing determinant f = det(a, b, c) on the tower | proved |
| **Thm 2.1** | **Dichotomy.** GC ⇒ (n₃) realisability over ℚ equals realisability over ℝ, hence decidable (in ∃ℝ ⊆ PSPACE). So undecidability over ℚ, in particular the fit's Th_∃⁰(ℚ)-hardness, refutes GC. A uniform reduction (as in our Theorems A and B) would make C_{x²−2} an explicit counterexample. Closing-polynomial universality ⇒ ¬GC | proved |
| **Thm 3.1** | **Rationality outside (n₃).** Every bidegree-(≤ 3, ≤ 3) structure without (n₃) components (theorem configurations allowed), faithful or exact: rational realisations are Euclidean-dense in the real ones | proved |
| Prop 3.2 | At bidegree (4, 3) rationality fails: Elkies' 10-point configuration with 11 three-point lines (three points on 4 lines) is real but not rational | cited (Elkies, via Solymosi's appendix; not re-verified) |
| Cor 3.3 | **Boundary**: rationality holds at (≤ 3, ≤ 3) off (n₃), fails at (4, 3) and (3, 4), is open exactly for connected (n₃), where it is GC | proved, given Prop 3.2 |
| Lemma 4.1 | Every connected (n₃) has a Steinitz construction order whose last undetermined object is semi-free (a point on a known line or a line through a known point) | proved |
| **Lemma 4.2** | **The Steinitz closing equation is quadratic** in the position of that last object (cubic if it is a free point or line) | proved |
| **Thm 4.3** | R(C) splits into vertical components (P¹-bundles over hypersurfaces of the smaller tower T′) and horizontal components of total degree ≤ 2 over T′, of type (R) rational, (P) Galois-conjugate pair over ℚ(√c), or (D) a geometrically irreducible double cover s² = Δ | proved |
| Cor 4.4 | GC holds for every real realisation on a rational (R) component | proved |
| Cor 4.5 | Anatomy of a counterexample: all real realisations on type-(D) double covers (Elkies mechanism), type-(P) components (Perles mechanism) or vertical components, with no admissible rational point | proved |
| Rem 4.6 | Elkies' configuration cannot be regularised to (n₃) by virtual points: lack of fan-out | proved (obstruction for that method) |

**How it works.** In a construction order of the Levi graph minus one line, an object placed from two earlier ones has exactly one later use. Order the peeling by minimum residual degree. The last object with a free parameter then has one earlier and two later neighbours. Every later object passes the parameter on along a unique path. So at most two paths reach the three points of the deleted line, and det(a, b, c) has degree ≤ 2 in the parameter. The realisation space is therefore generically a double cover of a rational variety: much like the fixed-point quadratic of a projectivity, which a ruler alone cannot solve. Its rational points are exactly the content of Grünbaum's conjecture.

## Verdict on the fit

**Fails as stated, with an exact boundary.** The Δ=3 universality does not transfer to (n₃): at bidegree (3, 3) the only equation is the Steinitz closing quadratic. The open part (CG-Open15) is tied to Grünbaum's conjecture. Universality over ℚ would refute GC, and GC would make the problem decidable over ℚ. The fit is real in one respect: it locates the first bidegree, (n₃), where rationality is unknown, between a proved rational regime and Elkies' failure at (4, 3).

## Prior art

- Steinitz' theorem, via Dukes–Iwasaki (1801.10326, Thm 2.3). Unwanted incidences: Grünbaum's book §2.6, by name.
- Grünbaum's conjecture, Sturmfels–White (n ≤ 12), Kocay (13₃), Solymosi (≤ 8 points, Elkies' appendix): arXiv 2408.09370.
- Sink, *Line configurations and K3 surfaces* (2312.07542): 10₃ realisation spaces are open subsets of elliptic K3 surfaces fibred by plane cubics. This is the shape of our cubic case.
- ∃ℝ compendium (2407.18006): CG-Open15.
- Own: BidegreeThreeConfigurationsHaveOneClosingEquation (tower, one closing equation, coRP for non-regular), DesarguesForcingAndTheConcurrenceWallAtThree (Theorems A, B; uniform reductions).
- We did not find the dichotomy of Thm 2.1, the boundary of Cor 3.3 or the double-cover structure of Thm 4.3 stated in the sources we opened. The quadratic nature of the last construction step is implicit in the construction-sequence computations of Sturmfels and Kocay (by name).

## Open questions

1. Grünbaum's conjecture: rational points on the double covers s² = Δ (type D), on type-P pairs and on vertical components.
2. A type-(P) (n₃) configuration with real conjugate field and no admissible rational point. It would refute GC.
3. CG-Open15 over ℝ: is (n₃) realisability ∃ℝ-hard? Over ℚ such hardness by a uniform reduction is impossible unless GC fails.
4. Over algebraically closed fields: is (n₃) realisability NP-hard?

## Credits

E. Steinitz; B. Grünbaum; T. Pisanski; B. Sturmfels and N. White; W. Kocay; J. Solymosi; N. Elkies; M. Perles; E. Sink; P. J. Dukes and K. Iwasaki; M. Schaefer, J. Cardinal, T. Miltzow; M. Bhargava and A. Burungale; G. Desargues.
