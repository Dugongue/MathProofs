# Grassmannian walls for point–flat incidences

Status: informal, not independently audited.

## Question

The Desargues package (DesarguesForcingAndTheConcurrenceWallAtThree) shows the following for points and lines in P²(K), K any infinite field. Faithful realisability (declared incidences hold, undeclared ones do not, distinct objects stay distinct) is trivial or linear when lines have ≤ 2 points. It is as hard as Th_∃⁰(K) once every line has exactly 3 points. Is "3" a fact about fields, or about lines?

## Answer

It is a fact about the geometry. Over one and the same infinite field, points against k-flats in P^n have their wall at

  **d* = max(3, k + 1).**

| | Statement | Status |
|---|---|---|
| Prop 1.1 | Every scheme of points and k-flats whose blocks have ≤ k points is realisable in P^n(K). | proved |
| Thm 1(b) | Points and lines in P^n: realisability is the same as in P² (generic projection). So the wall stays at 3. | proved |
| Lemma 2.1 / 3.1 | **Two-plane virtual lines.** Two distinct declared planes through the same 3 declared points force them onto a line. The line is genuinely faithful: every declared point not in the triple lies off it. | proved |
| Thm 1(c) | For k ≥ 2: schemes with every k-flat containing exactly k + 1 declared points ≡ Th_∃⁰(K), uniformly and in polynomial time. | proved modulo Theorem A of the Desargues package (which rests on the unaudited degree-4 construction) |
| Thm 2 | Hyperplanes, point-degree form (self-duality): points on ≤ n − 1 hyperplanes are always realisable; points on exactly n hyperplanes give Th_∃⁰(K). The wall is max(3, n). | proved modulo Theorem A |
| Cor 1 | Over ℝ: points and planes in P³ with every plane containing exactly 3 points is ∃ℝ-complete. | proved modulo Theorem A |
| Cor 2 | Over ℚ: the same problem is Σ⁰₁-complete (Bhargava–Burungale). There are explicit Gödelian point–plane configurations. | proved modulo Theorem A |

For k ≥ 2 there is **no intermediate layer**. Realisability is always true below k + 1 and universal at k + 1. In P² there are three layers: trivial at size 1, linear at size 2, universal at size 3.

## How it works

Two distinct planes meet in at most a line. If both contain the same three declared points, those points are collinear. Faithfulness forbids every other declared point on either plane, so it is off the line too. Doubling every 3-point line of a Theorem A scheme therefore gives a point–plane scheme in P³ with all planes of size 3. Generic projection back to P² recovers a faithful planar realisation.

For general k:
- every block also contains a common apex of k − 2 points;
- separation blocks keep the points of T apart modulo the apex;
- independence blocks force the apex points to be independent.

The quotient by the apex is then the P³ argument.

## Relation to the Desargues Δ = 3 theorem

- The planar wall at 3 needs a closure theorem (Desargues), because two lines can never share two points.
- For k ≥ 2, two blocks can share k + 1 points only in special position. So a *pair* of blocks is already a forcing gadget at the first size where any constraint exists.
- The classical proof of Desargues lifts the plane to space and intersects two planes. Our Lemma 2.1 is that step, used directly.
- In this sense the planar wall at 3 is the shadow of the spatial one.

The companion package RankExcessWallLawForBlockGeometries turns this into a general law: the wall is r if two blocks can share r points, and r + 1 otherwise, where r is the number of points that span a block. It also checks the law on circles and conics.

## Prior art

- Universality of realisation spaces: Mnëv; Shor; Sturmfels (matroid realisability over ℚ ≡ Hilbert's tenth problem over ℚ); Richter-Gebert.
- Matroid realisability in every fixed rank ≥ 3 is ∃ℝ-complete over ℝ. That statement specifies all dependencies. The faithful-scheme problem here specifies only the declared blocks, and bounds their size.
- The ∃ℝ compendium (Schaefer–Cardinal–Miltzow, arXiv 2407.18006) lists bounded-rank versions of hypergraph realisability as open. We found no statement of bounded-block-size universality for points against planes or k-flats.
- Inputs: DesarguesForcingAndTheConcurrenceWallAtThree (Theorem A); BoundedDegreeConcurrenceUniversality; LineSchemeRecognitionDichotomy.

## Open questions

1. Point-degree versions for 2 ≤ k ≤ n − 2. Their duals are hyperplanes against (n−1−k)-flats, which are not covered here.
2. A bounded size for the other sort when n ≥ 4: remove the high-degree apex.
3. Oriented or segment versions over ℝ (sidedness data).
4. Finite fields: only the infinite case is treated.

## Credits

G. Desargues; K. G. C. von Staudt; N. Mnëv; P. Shor; B. Sturmfels; J. Richter-Gebert; M. Schaefer, J. Cardinal, T. Miltzow; M. Bhargava and A. Burungale.
