# The concurrence wall for matroids and line arrangements

Status: informal, not independently audited. Completeness inherits the degree-4 construction of BoundedDegreeConcurrenceUniversality (unaudited) and, for the scheme-theoretic part, Theorem M of MurphysLawAtPointDegreeThree.

## Question

DesarguesForcingAndTheConcurrenceWallAtThree proved that faithful realisability of line-schemes with every point on exactly 3 lines is equivalent to Th_∃⁰(K). "Faithful" polices only *declared* lines: three points may be collinear on an undeclared line, and the proof lives on that freedom (virtual lines). The classical problem is stricter. A rank-3 matroid prescribes *every* collinear triple, and its realisation space is a thin Schubert cell of a Grassmannian, or dually the moduli space of line arrangements with a prescribed intersection lattice. A later report listed the strict version as open and said Desargues forcing is unavailable there.

## Answer

It is available, through duality. Dualise the faithful construction: its virtual lines become **virtual points**, places where several declared lines meet at a point that is not an element. A matroid sees only collinearity of elements, so virtual points cost nothing. What must be checked is that no *unintended* triple point appears. That reduces to a triangle condition, and the Desargues gadget passes it with no conditions at all.

| | Statement | Status |
|---|---|---|
| Lemma 2 | **Triangle lemma.** In a faithful realisation, three declared lines can meet in an undeclared point only if no two of them share a declared point. | proved |
| Lemma 3 | The 12 non-meeting line pairs of the Desargues gadget contain **no triangle**, so the gadget creates no stray triple point. The Pappus gadget has two triangles, with conditions ββ′ − β′γ + γγ′ ≠ 0 and ββ′ − βγ′ + γγ′ ≠ 0. | proved |
| Thm S | For every infinite field K, realisability of simple rank-3 matroids in which **every element lies on exactly 3 lines**, each line having at most 7 points, is polynomial-time equivalent to Th_∃⁰(K), uniformly in K. Dually: realisability of a prescribed intersection lattice of a line arrangement in which **every line passes through exactly 3 points of multiplicity ≥ 3** (multiplicities ≤ 7) is equivalent to Th_∃⁰(K). | proved (completeness via the inherited degree-4 construction) |
| Thm S′ | **Murphy's law** for the realisation spaces of those matroids, for the corresponding **thin Schubert cells of Gr(3, n)**, and for the **moduli spaces of such line arrangements**: every singularity type of a finite-type ℤ-scheme occurs. Characteristic-free. | proved modulo Theorem M of MurphysLawAtPointDegreeThree |
| Cor S.1 | Over ℚ: Σ⁰₁-complete (Bhargava–Burungale). Over ℝ: ∃ℝ-complete. | proved |
| Cor S.2 | For each m there is such an arrangement lattice whose complex moduli space has exactly φ(m) connected components, permuted simply transitively by Gal(ℚ(ζ_m)/ℚ). | proved modulo Thm S′ |
| Prop S.3 | Below the wall (every element on ≤ 2 lines) every such matroid is realisable over every infinite field, and its realisation space is smooth, irreducible and rational. So the strict wall is also exactly at 3. | proved (in RealisationSpacesBelowTheConcurrenceWall) |

**How it works.**
1. Let T_F be the faithful scheme of the source (every declared line has 3 points, every point is on 3 to 7 lines). Let M_F be the matroid whose elements are the declared lines of T_F and whose lines are the stars of the declared points.
2. A realisation of M_F is the same thing as a faithful realisation of T_F with no *stray triple point*, meaning no three declared lines concurrent outside a declared point (Lemma 1).
3. By the triangle lemma, a stray triple point needs three pairwise non-meeting lines.
4. Inside a Desargues gadget there is no such triple (Lemma 3). Between new and old objects, each undeclared intersection of two new lines slides along a fixed line as one gadget parameter moves, so it misses every old line. The same sliding argument works for relays: rotate the relay line about its base point.

## Known results recovered and new corollaries

| Prior result | Here |
|---|---|
| Sturmfels (1987), matroid realisability over ℚ ≡ H10(ℚ); with Bhargava–Burungale, undecidable | holds already with every element on exactly 3 lines and lines of ≤ 7 points |
| Mnëv; Shor; Kim–de Mesmay–Miltzow (arXiv 2301.03221, abstract read): rank-3 matroid realisability over ℝ is ∃ℝ-complete | ∃ℝ-complete with element degree 3 and line size ≤ 7 |
| Lee–Vakil (arXiv 1202.3934): Murphy's law for incidence schemes and Grassmannian strata, unbounded degree | Murphy's law for strict matroids, thin Schubert cells and arrangement moduli at element degree 3 |
| MurphysLawAtPointDegreeThree: faithful model only | strict model (one more open condition, nonempty on every fibre) |
| desargues-wall R-4, open cell "strict model at degree ≤ 3; Desargues forcing unavailable" | **settled**: universal, and Desargues forcing is exactly what makes it work, after dualising |
| MacLane 8₃ (a lattice whose moduli needs a cube root of unity) | every cyclotomic field, and every finite-type scheme, at the same degree |

**New corollary.** The strict concurrence wall sits at 3: matroids with every element on ≤ 2 lines are always realisable with smooth rational realisation spaces, and those with every element on exactly 3 lines are universal for decision, for arithmetic and for singularities.

## Prior art

- Von Staudt; Mnëv; Sturmfels; Shor; Richter-Gebert. All use unbounded degree.
- Lee–Vakil, arXiv 1202.3934 (opened earlier in this project, §1.1–1.4).
- Kim–de Mesmay–Miltzow, arXiv 2301.03221 (abstract only): ∃ℝ-completeness for rank 3, with no degree bound stated in the abstract.
- Amram et al., arXiv 1306.6105 (title and summary only): moduli of ten-line arrangements with double and triple points, each line through ≥ 3 triple points, classified case by case. Our class allows multiplicities up to 7. With multiplicities ≤ 3 (all lines of the matroid of size 3) the question stays open.
- Our packages: DesarguesForcingAndTheConcurrenceWallAtThree, MurphysLawAtPointDegreeThree, MinimalCollinearityForcingGadgets (line size 7), BoundedDegreeConcurrenceUniversality, FixedMatroidUniversality (strict but unbounded degree).

## Open questions

1. Multiplicity ≤ 3 as well: arrangements with only double and triple points, every line through exactly 3 triple points, i.e. (n₃) configurations. The relay architecture needs multiplicity ≥ 4 at centres.
2. Do the Galois-conjugate components of Cor S.2 have non-homeomorphic complements (Rybnikov-type pairs at bounded degree)?
3. Isomorphism rather than smooth equivalence: is the moduli space PGL₃ × X_F × A^N?
4. Higher rank: hyperplane arrangements in P^{r−1} in which every hyperplane contains a bounded number of non-generic codimension-2 flats.

## Credits

G. Desargues; K. G. C. von Staudt; N. Mnëv; B. Sturmfels; P. Shor; J. Richter-Gebert; S. H. Lee and R. Vakil; L. Lafforgue; S. MacLane; M. Bhargava and A. Burungale; S. Kim, A. de Mesmay and T. Miltzow; M. Amram and coauthors. Inputs from our packages listed above.
