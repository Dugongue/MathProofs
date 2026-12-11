# Bounded-degree universality for line-schemes: the concurrence wall is at point-degree 3 or 4, over every infinite field

> **Correction 2026-12-10:** see [CORRECTIONS.md](CORRECTIONS.md). The main theorem stands; one step is repaired.

**Status: informal, not independently audited.** Written proof; no computer verification, no formalisation.

## The question

A *line-scheme* is the incidence datum of a simple rank-3 matroid: points, lines, and an
incidence relation. A *faithful realisation* over a field `K` puts the points and lines in
the projective plane `P²(K)` so that the declared incidences hold, distinct points and
distinct lines stay distinct, and no undeclared incidence occurs. The *point-degree* of a
scheme is the largest number of declared lines through one point.

Two facts were already known:

- **Point-degree at most 2 is trivial.** Over every infinite field, a scheme of point-degree
  at most 2 is realisable if and only if no two points lie on the same two lines. This is a
  linear-time test, and when it passes the scheme has rational coordinates (LineSchemeRecognitionDichotomy `3efa3e5`).
- **Unbounded point-degree is universal.** Realisability is equivalent to Hilbert's tenth
  problem over the field (von Staudt; Mnëv; Sturmfels; Shor).

The point-degree at which hardness begins was **open**. The standard von Staudt construction
puts every coordinate on one "number line", and the frame points on that line have
unbounded degree. Our earlier packages `f85aaa9` and `aa09927` said that degree 3 is already
hard but gave no bounded-degree construction, and their own source `3efa3e5` (§3–4) lists
the threshold as open. This package closes most of that gap.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Degree-four universality.** An explicit algorithm sends each finite system `F` of integer polynomials to a line-scheme `S_F`. Every point of `S_F` lies on at most 4 lines and every line has at most 5 points. For **every infinite field `K`**, `S_F` has a faithful `K`-realisation exactly when `F` has a solution in `K`. The reduction is the same for all `K`. | proved (informal) |
| 2 | **Relativised wall.** For every infinite field `K`, faithful realisability of point-degree-at-most-4 schemes is many-one equivalent to `Th_∃⁰(K)`. Here `Th_∃⁰(K)` is the existential theory of `K` with integer coefficients, also called Hilbert's tenth problem over `K` with coefficients in the prime ring. It is also equivalent to realisability with no degree bound. | proved |
| 3 | **Threshold.** Let `d*` be the least point-degree at which realisability becomes as hard as `Th_∃⁰(K)`. For every infinite `K` whose problem `Th_∃⁰(K)` is not decidable in linear time, `d* ∈ {3, 4}`. In particular, since ℤ is Diophantine in ℚ (Bhargava–Burungale, arXiv:2611.16130), realisability of point-degree-at-most-4 schemes over ℚ is undecidable, and in fact Σ⁰₁-complete. | proved; the ℚ case is unconditional by Bhargava–Burungale |
| 4 | **Duality.** Projective duality swaps the two bounds. So "every line has at most 4 points, every point lies on at most 5 lines" is also universal. | proved |
| 5 | **Degree 3 has arithmetic content but is not settled.** Some degree-3 schemes are realisable only in characteristic 2 (Fano), some only when `K` has a root of `z² − z + 1` (MacLane's 8₃), and some over no field at all (non-Pappus). We record why our cross-ratio calculus cannot reach degree 3: every perspectivity link loads all four points of a port, and any multiplicative cross-ratio identity on one line needs two points common to three ports. | proved (no-go for this method); universality at degree 3 is OPEN |
| 6 | **Corrections to the base packages.** (a) "Concurrence degree" must be read combinatorially, as the point-degree. If it is read as polynomial degree, the island collapses: every Diophantine system is equivalent to a system of quadrics, so polynomial degree at most 2 is already as hard as Hilbert's tenth problem. (b) The degree-3 hardness claimed in `f85aaa9` / `aa09927` is not established. What is proved here is hardness at degree 4. Over ℚ the Hilbert's-tenth-problem side is unconditional by Bhargava–Burungale, so the only remaining gap is bounded point-degree universality at exactly 3. | proved |

## Method in one paragraph

A field element is carried by four distinct collinear points, read through their *frame
value*: the coordinate of the fourth point once the first three are sent to `0, ∞, 1`. The
six reorderings of a port give the six anharmonic transforms `t, 1/t, 1−t, …` at no cost.
Multiplication is an identity on any line with five points `A, B, U, P, Q`:
`fv(A,B,U;Q) = fv(A,B,U;P) · fv(A,B,P;Q)`. Negation comes from one multiplication,
`−u = (u/(u−1))·(1−u)`, which needs no constant and works in every characteristic. Addition
is then `x + y = x·(1 − (−(y/x)))`. A masked straight-line program keeps every intermediate
value away from `0` and `1`. Values are copied between lines by *relays*. A relay is an
auxiliary line together with two perspectivities, each having a 4-ray centre. A relay is
always constructible once its two end lines are in place, so all wire lines and
multiplication lines are placed first, in general position. The construction therefore
imposes no conditions beyond the arithmetic ones. Counting degrees gives at most 4 lines
through every point: wire points have 1 + 3 relays, the two common points of a
multiplication line have 1 + 3, and centres have 4 rays.

## Open questions

1. **Is point-degree 3 universal?** Equivalently, by duality, is realisability of rank-3
   matroids all of whose lines have at most 3 points universal? Either answer would fix the
   wall exactly.
2. Does the dual problem, line arrangements with only double and triple points, have
   universal realisation spaces? This is the same question in arrangement language.
3. Over finite fields everything is decidable. Is the least `q` with `S_F` realisable over
   `F_q` bounded in terms of the height of the smallest solution of `F`?

## Credits and prior art

Von Staudt (coordinatisation); Mnëv (universality, 1988); Shor (stretchability, 1991);
Sturmfels (matroid realisability over ℚ ≡ Hilbert's tenth problem over ℚ, 1987);
Richter-Gebert (universality revisited); MacLane (1936, the 8₃ configuration); Kahn
(characteristic sets). The degree-at-most-2 island is LineSchemeRecognitionDichotomy `3efa3e5`.
The packages corrected here are RealisabilityRecognitionDichotomy `f85aaa9` and
ConcurrenceDegreeMasterTheorem `aa09927`. "ℤ Diophantine in ℚ" is Bhargava–Burungale
(arXiv:2611.16130); with it, Hilbert's tenth problem over ℚ is undecidable (Σ⁰₁-complete). Literature search found no
bounded-point-degree universality theorem for linear realisability. The closest results
concern unbounded degree, or oriented matroids and order types over ℝ.

See `Proof.md`.
