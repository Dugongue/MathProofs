# The rank–excess wall law for block geometries

Status: informal, not independently audited.

## Question

The Desargues package proves that over every infinite field, faithful realisability of point–line schemes becomes as hard as the existential theory of the field exactly at size 3. Does every "incidence geometry over a field" have such a wall, and can its position be predicted?

## Answer

Yes, in every case tested, and a two-parameter law predicts it. Let r be the number of points that determine a block. Say the geometry has *excess* if two distinct blocks can share r points. Then

  **d* = r with excess, and d* = r + 1 without.**

The lower bound is a general theorem. The upper bound is proved instance by instance. Over one fixed field the wall therefore takes the values 3, 4, 6, n, … depending only on the geometry.

| | Statement | Status |
|---|---|---|
| Thm L(1) | If blocks are free below r, every scheme with blocks of size ≤ r − 1 is realisable. | proved |
| Thm L(2) | Without excess, schemes with blocks of size ≤ r are realisable iff no two blocks share r points (polynomial time). So d* ≥ r + 1. | proved |
| §1 | Lines in P^n: r = 2, no excess, d* = 3. k-flats (k ≥ 2): r = k + 1, excess, d* = k + 1. | proved modulo Theorem A (companion package GrassmannianWallsForPointFlatIncidences) |
| Thm M | **Circles** of a Miquelian inversive plane M(K, L): r = 3, no excess. Size ≤ 2 is free, size ≤ 3 is a pair test, and size exactly 4 is equivalent to Th_∃⁰(K). So d* = 4. | proved modulo Theorem A. The upper bound uses the two coefficients of L, and is parameter-free for ℂ/ℝ and ℚ(i)/ℚ. |
| Thm C | **Smooth conics** in P²(K): r = 5, no excess. Size ≤ 4 is free, size ≤ 5 is a pair test, and size exactly 6 is equivalent to Th_∃⁰(K). So d* = 6. | proved modulo Theorem A |
| §4 | **Smooth cubics:** r = 9, with excess (Cayley–Bacharach). d* ≥ 9; the law predicts 9. | lower bound proved; upper bound open |
| Law | d* = r (excess) or r + 1 (no excess), for every algebraic block geometry whose realisability is universal. | conjecture; every instance above agrees |

Corollaries:
- Over ℝ, point–circle schemes on the sphere with every circle through exactly 4 declared points are ∃ℝ-complete.
- Point–conic schemes with every conic through exactly 6 declared points are ∃ℝ-complete over ℝ and Σ⁰₁-complete over ℚ (Bhargava–Burungale).

## How it works

The lower bound is genericity. Below r a block has room to dodge everything. At r without excess, the only obstruction is that two blocks cannot share r points.

The upper bound transports a hard planar family:

- **Circles.** The circles through one declared point ∞ form an affine plane (the derived plane). So adding ∞ to every 3-point line of a Theorem A scheme gives a hard family with 4-point circles.
- **Conics.** The quadratic Cremona map (x:y:z) ↦ (yz:xz:xy) sends the conics a·yz + b·xz + c·xy through the three coordinate points to the lines aX + bY + cZ. Adding three common points to every 3-point line gives a hard family with 6-point conics.

Faithfulness alone does the bookkeeping: a smooth conic through the three base points meets the coordinate triangle only there, so every other declared point lands in the torus where the Cremona map is a bijection.

- **Flats.** With excess, two blocks that share r points are themselves the gadget.

## Relation to the Desargues Δ = 3 theorem

The Desargues theorem is the case r = 2 without excess, which is why a genuine closure theorem was needed there. The law explains why 3 is not special to fields: over the same field,

- conics wall at 6;
- circles wall at 4;
- planes in P³ wall at 3, but for the opposite reason (excess).

The natural closure theorems for each geometry (Desargues for lines, Miquel for circles, Pascal for conics) are the candidate native gadgets. Here we only need Desargues, transported.

## Prior art

- Universality: Mnëv; Shor; Sturmfels; Richter-Gebert.
- Inversive and Benz planes: van der Waerden–Smid; Benz (Miquelian planes, derived affine planes).
- Classical: the quadratic Cremona transformation; Cayley–Bacharach; Miquel's theorem.
- The inscribed-polytope universality of Adiprasito–Padrol–Theran (arXiv 1406.7831, not opened) concerns realisations up to Möbius transformations. It is related in spirit but treats polytopes, not point–circle incidences.
- The ∃ℝ compendium (Schaefer–Cardinal–Miltzow, arXiv 2407.18006) lists no bounded-size point–circle or point–conic result.
- Inputs: DesarguesForcingAndTheConcurrenceWallAtThree (Theorem A), BoundedDegreeConcurrenceUniversality (unaudited).

## Open questions

1. Smooth cubics: is d* = 9? This means using a pair of cubics through 9 common declared points as a forcing gadget.
2. Remove the unbounded-degree point ∞ for circles (Miquel virtual circles), and the three base points for conics.
3. Laguerre and Minkowski planes: we expect r = 3, no excess, and d* = 4.
4. A general proof of the upper bound in the law, from a list of axioms on the family of blocks.

## Credits

G. Desargues; A. Miquel; B. Pascal; L. Cremona; A. Cayley and I. Bacharach; W. Benz; N. Mnëv; P. Shor; B. Sturmfels; J. Richter-Gebert; M. Bhargava and A. Burungale.
