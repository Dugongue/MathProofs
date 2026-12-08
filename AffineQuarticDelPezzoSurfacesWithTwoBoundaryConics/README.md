# Integer points on affine quartic del Pezzo surfaces: two decidable classes

**Status: written proof, not independently audited.** Informal mathematics. Full proofs in [Proof.md](Proof.md).

The package [QuadraticSystemsInFourUnknownsThreeHardCores](../QuadraticSystemsInFourUnknownsThreeHardCores/) reduced quadratic systems in four unknowns to three geometric cores. One of them, (Δ), asks for integer points on U = V(q_1, q_2) ⊂ A^4 whose projective closure X ⊂ P^4 is a normal, non-conical intersection of two quadrics (a quartic del Pezzo surface with at worst rational double points). The boundary D = X ∩ {x_0 = 0} is an anticanonical curve, so U is a log Calabi–Yau surface and (Δ) is open in general. This package isolates two classes where (Δ) is decidable, by Runge-type size arguments, and records what remains.

## Results

| # | Statement | Status |
|---|---|---|
| A | **Two boundary conics meeting at non-real points.** Suppose some rational combination of q_1, q_2 is ℓ_1 ℓ_2 − ℓ_4 with ℓ_1, ℓ_2, ℓ_4 affine-linear with independent linear parts (then the boundary splits as D = C_1 ∪ C_2, two conics; conversely a rational conic in D always yields such a combination, of rank ≤ 4). If the two points C_1 ∩ C_2 are complex conjugate (not real), then every real point of U satisfies min(\|ℓ_1\|, \|ℓ_2\|) ≤ V_0 for an explicit V_0, so U(Z) is a finite union of integer-point sets of affine conics with congruence conditions, and U(Z) ≠ ∅ is decidable | PROVED |
| B | **Rational singular point on the boundary, no line into U.** If X has a rational singular point P ∈ D and every line of X through P lies in D (over Q̄), then U(Z) lies in finitely many plane sections, each an affine conic with a congruence condition: decidable | PROVED |
| C | Rational singular point in U: if integral, U(Z) ≠ ∅ trivially; in general the pencil contains a rational quadric cone with vertex P, and U(Z) corresponds to primitive zeros v of a quaternary form with a divisibility Q(v) \| ℓ(v) plus congruences | PROVED (reduction only; no finiteness: the expected count is infinite) |
| D | Case A with real crossing points, one of them rational: (Δ) becomes an affine cubic surface linear in one unknown, w · (c uv + a u + b v + e) = −P(u, v), i.e. a divisibility (u + b')(v + a') + e' \| P(u, v) of Markoff/Vieta type | PROVED (reduction); decidability OPEN |

Mechanism of A: ℓ_1 has its poles only along C_2 and ℓ_2 only along C_1; a real point far out must approach C_1(R) or C_2(R), and cannot approach both at once since C_1 ∩ C_2 has no real point. This is the tubular form of Runge's method; the decidability statement for this class of affine surfaces is what we prove.

## Open questions

1. Case A with real crossing points (both fibrations have Pell-type fibres at infinity): decidable? The rational-crossing subcase is the divisibility problem D, of the same shape as Vieta-jumping problems.
2. Case B when lines of X through P meet U (the generic situation for an A_1 point at infinity: such lines exist).
3. Smooth X with no rational conic in D: no size argument is available; Brauer–Manin obstructions for integral points (Jahnel–Schindler) show the integral Hasse principle fails in this class.

## Literature

Related: C. Runge (1887) and E. Bombieri (curve version of Runge's method); A. Levin, *Variations on a theme of Runge* (higher-dimensional Runge, ample components); S. Le Fourn, tubular Runge method (2019); J. Jahnel and D. Schindler, *On integral points on degree four del Pezzo surfaces*, Israel J. Math. 2017 (arXiv 1602.03118: Brauer–Manin obstructions on complements of hyperplane sections). All used as cited, not reproved. A web search (2026-12-07) found no decidability result for the classes A or B; the novelty claim is limited to that search.

## Credits

C. Runge; E. Bombieri; A. Levin; S. Le Fourn; J. Jahnel and D. Schindler; F. Grunewald and D. Segal (decidability of quadratic equations); J.-L. Lagrange and C. F. Gauss (binary quadratic equations); D. Hilbert (Nullstellensatz); F. Hidaka and K. Watanabe (normal quartic del Pezzo surfaces).
