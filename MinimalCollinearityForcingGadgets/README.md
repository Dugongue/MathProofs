# Minimal collinearity-forcing gadgets

Status: informal, not independently audited.

## Question

The concurrence wall at point-degree 3 (DesarguesForcingAndTheConcurrenceWallAtThree) rests on a *forcing gadget*: a configuration of declared 3-point lines that forces three declared points X, Y, Z to be collinear in every faithful realisation, although XYZ is not declared. That package uses a Desargues gadget with 7 new points and 9 lines. Is it the smallest forcing primitive? What is the least number of points and lines, and does the answer depend on the characteristic?

## Answer

| | Statement | Status |
|---|---|---|
| Thm 1.1 | **Pappus forcing.** Six new points and eight declared 3-point lines (ABC, abc, AbX, aBX, AcY, aCY, BcZ, bCZ) force X, Y, Z to be collinear in every faithful realisation over every field. In the chart l: y = 0, m: x = 0, the three targets satisfy x − y + z = 0. | proved |
| Thm 1.2 | Over any distinct collinear X, Y, Z the Pappus gadget completes with no unwanted incidence over every field with ≥ 3 elements. Over infinite fields it can be made generic with respect to any finite set of objects. | proved |
| Thm 2.4(a) | Every forcing gadget has ≥ 4 new points. With exactly 4 it is the complete quadrangle on the targets, which forces collinearity iff char K = 2. | proved |
| Thm 2.4(b) | With ≤ 5 new points, forcing happens only in characteristic 2, through the quadrangle. | proved (complete case analysis) |
| Thm 2.4(c) | In characteristic ≠ 2 every forcing gadget has ≥ 8 lines. | proved |
| Cor 2.5 | **Pappus is optimal.** In characteristic ≠ 2, and for gadgets that work over every field, the minimum is 6 new points and 8 lines, attained simultaneously by Pappus. In characteristic 2 the minimum is 4 points and 6 lines (Fano quadrangle). Desargues (7, 9) is not minimal. | proved |
| Thm 3.2 | In the concurrence-wall construction, a different triple schedule on the 5-point multiplication lines lowers the degree bound from 8 to 7. **Faithful realisability with every point on exactly 3 lines and lines of ≤ 7 points is equivalent to Th_∃⁰(K)** for every infinite K. | proved, using the same inherited degree-4 input as the source package |
| Rem 3.3 | 7 is the floor for 3-target gadgets on that input. Going lower needs a 4-target gadget with load 2 at each target, and such a gadget must contain a new point of degree ≤ 2. | proved (within the method) |

**How it works.** All lower bounds come from three moves on a realisation:
- deformation: an irreducible rational family containing a faithful realisation and a non-collinear member defeats forcing;
- release: a new point of degree ≤ 2 on a line through a target with only two lines lets that target slide along its other line;
- deletion of lines that carry two degree-1 points.

What survives these moves with ≤ 5 new points is finite. There is one Fano quadrangle with det = −2, and two cases where the determinant is ±(u² − uw + w²). That polynomial vanishes only on the Möbius–Kantor fibre, never identically.

## Correction to the source package

The doubling step in the size paragraph of its Theorem A meets the forbidden case T = −R of Add in characteristic 2, so completeness fails there as written. Flattening the input sentence first (coefficients in {0, ±1}) removes the need for doubling. The theorems stand. The genericity table of its Lemma 1.2 was re-derived and is correct.

## Corollaries

- Gadget size for geometric constraint systems with point-on-line constraints: a hidden collinearity costs 6 auxiliary points and 8 constraints of size 3, and no fewer outside characteristic 2.
- The concurrence wall holds with lines of at most 7 points (was 8). Over ℚ the problem is Σ⁰₁-complete (Bhargava–Burungale) and over ℝ it is ∃ℝ-complete, now at line size ≤ 7.

## Prior art

- Pappus' and Desargues' theorems and the Fano and Möbius–Kantor configurations are classical.
- The use of Desargues' theorem as a forcing gadget for faithful realisations is from DesarguesForcingAndTheConcurrenceWallAtThree. The input construction is BoundedDegreeConcurrenceUniversality.
- A web search found no statement of the minimality theorem (Cor 2.5) in this form. It is close in spirit to the classification of small rank-3 matroids, but faithfulness constrains only declared lines, so the notions differ.

## Open

1. Gadgets forcing 4 or 5 given points onto one line with every target on exactly two gadget lines. They would lower the line-size bound at point-degree 3 to 5.
2. Bidegree (3, 3): geometric 3-configurations (Pisanski's question). The Pappus gadget is itself balanced, with every new point of degree 3 and every line of size 3. The obstruction is the targets.
3. Minimal gadgets over a fixed field of characteristic 3, and over finite fields, where the deformation principle is unavailable. (Concurrency-forcing gadgets are the duals, with the same numbers.)
4. Universality of planar linkages with bounded joint degree. No transfer is proved here: forcing is projective, while linkages are metric.

## Credits

Pappus of Alexandria; G. Desargues; G. Fano; A. F. Möbius and S. Kantor; S. MacLane; the source packages DesarguesForcingAndTheConcurrenceWallAtThree and BoundedDegreeConcurrenceUniversality; M. Bhargava and A. Burungale (ℤ Diophantine in ℚ); T. Pisanski (3-configurations).
