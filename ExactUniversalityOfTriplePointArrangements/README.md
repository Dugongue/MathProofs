# Exact universality of triple-point arrangements

Status: informal, not independently audited.

## Question

The concurrence wall at three (DesarguesForcingAndTheConcurrenceWallAtThree) shows that *faithful* realisability of point-line schemes with every declared line of exactly 3 points is as hard as the existential theory of the field. Its hard realisations, however, always contain undeclared lines with many points. So it says nothing about the strict statement "no four points collinear", nor dually about line arrangements in which no four lines meet.

Is the strict version still universal? Concretely:
- given which triples of n points must be collinear (and that no others are), decide whether such points exist over K;
- dually, decide whether a given lattice is the intersection lattice of a line arrangement over K with **only double and triple points**.

## Answer

Yes, over every infinite field, with no forcing gadgets at all.

| | Statement | Status |
|---|---|---|
| §0 | Dictionary: exact realisations of partial Steiner triple systems (PSTS) = point sets with no four collinear and prescribed collinear triples = (dually) line arrangements with only double and triple points and prescribed triple points | proved (classical duality) |
| Lemmas 1.1–1.3 | Translation, addition and homothety lemmas for vertical "rungs", using only 3-point lines through three direction points V, H, D on the line at infinity and homothety centres | proved |
| FAN gadget | **Unbounded fan-out at line size 3:** two homotheties whose ratios are forced equal through a free-valued helper rung copy a value while spending only one slot of the source | proved |
| **Thm 1** | For every infinite field K: exact realisability of PSTS (simple rank-3 matroids with all lines of size ≤ 3) ≡ Th_∃⁰(K) ≡ recognising intersection lattices of arrangements with only double and triple points. The reductions are polynomial and independent of K. | proved |
| Cor 2 (ℚ) | Σ⁰₁-complete (Bhargava–Burungale). Same over totally real number fields. | proved |
| Cor 2 (ℝ) | ∃ℝ-complete. Answers the ∃ℝ-compendium question L9 in its strongest reading (no four collinear in any realisation) and sharpens rank-3 matroid realisability (CG3) to lines of size ≤ 3 | proved |
| Ex 7.1 | Desargues-minus-a-line is faithfully but not exactly realisable, so faithful ≠ exact on concrete instances | proved |
| Thm 3 / Cor 4 | **Murphy's law at line size 3:** the exact realisation space modulo PGL₃ is open in X_F × A^M and smooth and surjective over X_F = Spec ℤ[x]/(F). So every singularity type occurs on moduli of triple-point arrangements. | proved; scheme bookkeeping sketched |
| §9 | Zariski pairs and fundamental groups: **not** obtained. Real stable equivalence: **not** obtained. | open |

**How it works.**
- **Coordinates.** Three points V, H, D lie on one declared line, which becomes the line at infinity. Every ordinary point lies on at most one line through each of V, H, D, so each such line carries its centre plus two points: exactly 3. Point-degree is unrestricted, so V, H, D lie on unboundedly many lines.
- **Values.** A value is the length of a vertical pair of points (a *rung*), as a ratio to a unit rung.
- **Copying and addition.** Horizontal and diagonal parallelograms copy a value. Stacked rungs joined by horizontals add values.
- **Multiplication.** A homothety from a fresh centre scales two horizontally joined rungs by the same ratio.
- **Fan-out.** Each point has only one horizontal and one diagonal line, so copies alone form paths. Fan-out comes from the FAN gadget.
- **Soundness** needs only the declared collinearities plus a handful of non-collinearities, and exactness gives those for free. **Completeness** is a generic-placement argument: each step moves its new points by a fresh parameter, and a translation lemma and a homothety lemma show that no unwanted collinearity survives.

## Relation to the Desargues Δ = 3 theorem

- The source's Thm A is the *faithful* statement with bounded point-degree (≤ 8). Theorem 1 here is the *exact* statement (no four collinear, the full collinearity pattern prescribed), with three points of unbounded degree.
- Neither implies the other (§7). The Desargues gadget of the source is exactly the kind of configuration that is faithful-but-not-exact (Ex 7.1).
- Read dually, the source's Thm B allows "virtual points" where many lines meet. Theorem 1 gives the dual statement the source could not: arrangements with **only double and triple points** are universal.

## On the claim "dualizing Δ = 3 proves that configurations with no 4 collinear points are ∃K-complete"

As stated it does not follow: the dual of Thm B is Thm A, which is faithful and whose realisations have many collinear points. The strict statement is nevertheless **true**, by a different construction (Theorem 1). Two cautions:
- over ℝ, for *oriented* data (order types), hardness with no three collinear at all was known since Mnëv and Shor;
- a completeness theorem settles no extremal problem (no-four-in-line, orchard, Erdős–Szekeres).

## Prior art

- N. Mnëv and P. Shor: universality and ∃ℝ-hardness for oriented matroids and order types, including uniform ones.
- B. Sturmfels: matroid realisability over ℚ versus Diophantine problems.
- E. Kim, A. de Mesmay, T. Miltzow (arXiv 2301.03221, opened): rank-3 matroid realisability is ∃ℝ-complete; their lines are unbounded.
- M. Schaefer, J. Cardinal, T. Miltzow (compendium arXiv 2407.18006, opened): entries CG3, L9 (open question on fixed group size), CG34, CG-Open15.
- A. Dobler, S. Kobourov, D. Mondal, M. Nöllenburg (arXiv 2411.13985, opened): faithful ("line representation") rank-3 hardness and the Pappus gadget, but no exact version.
- S. H. Lee and R. Vakil; R. Vakil: Murphy's law.
- Source packages: DesarguesForcingAndTheConcurrenceWallAtThree, MinimalCollinearityForcingGadgets, MurphysLawAtPointDegreeThree.

We found no earlier statement of exact universality with all lines of size ≤ 3. The coordinate idea (parallel classes plus homotheties, as in classical affine von Staudt constructions) is classical. The point is that, with fan-out by paired homotheties, it can be run without ever putting four points on a line.

## Open questions

1. Bounded point-degree: universality of exact PSTS realisability with every point in ≤ d triples. The (n₃) case is CG-Open15.
2. Stable equivalence of real realisation spaces for unoriented no-four-collinear configurations.
3. Zariski pairs with only double and triple points.
4. Complexity over F_q as q varies.

## Credits

G. Desargues; Pappus of Alexandria; J. J. Sylvester and T. Gallai; N. Mnëv; P. Shor; B. Sturmfels; R. Vakil; S. H. Lee; E. Kim, A. de Mesmay, T. Miltzow; M. Schaefer, J. Cardinal; A. Dobler, S. Kobourov, D. Mondal, M. Nöllenburg; M. Bhargava and A. Burungale (ℤ Diophantine in ℚ); S. MacLane, A. F. Möbius, S. Kantor; R. Randell; G. Rybnikov.
