# Quadratic systems in four unknowns reduce to three geometric cores

**Status: written proof, not independently audited.** Informal mathematics. Full proofs in [Proof.md](Proof.md).

QS(v) asks whether finitely many integer polynomials of degree ≤ 2 in v unknowns have a common integer zero. The package [QuadraticSystemsInThreeUnknownsAreDecidable](../QuadraticSystemsInThreeUnknownsAreDecidable/) proved QS(3) decidable and showed that QS(4) contains rational points on genus-one quartic curves. This package proves the reverse direction: every instance of QS(4) is decided outright except for components of three explicit geometric types.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Degree bounds: a nondegenerate surface component of a quadratic system in A^4 has projective degree ≤ 4, a curve component degree ≤ 8 and geometric genus ≤ 5 (general combinations + refined Bezout + Castelnuovo) | PROVED |
| 2 | Components lying in a rational hyperplane reduce to QS(3), hence are decidable | PROVED |
| 3 | Bounded denominators: for a finite linear projection of a cone, the gcd of the image of a primitive cone point divides a fixed computable integer (Nullstellensatz) | PROVED |
| 4 | Fibre-linear equations u·A(s,t) + v·B(s,t) = δ with congruence conditions (A, B binary forms) are decidable | PROVED (uses Thue–Baker and Pell as cited) |
| 5 | Every rational surface that can occur (cubic scrolls, cones over twisted cubics, non-normal projected quartic scrolls, cones over rational quartics) and every cylinder over a genus-one curve is decidable unconditionally | PROVED |
| 6 | **Decomposition.** QS(4) truth-table reduces to three problems: (Γ) rational points on a smooth genus-one quartic in P^3 in prescribed residue classes mod D (from cones with a finite non-integral vertex); (Σ) integer points on affine curves of genus 2 to 5; (Δ) integer points on affine quartic del Pezzo surfaces V(q_1, q_2) ⊂ A^4 (normal, non-conical closure). (Γ) and (Δ) reduce back to QS(4), (Σ) for curves that are the whole zero set | PROVED |
| 7 | Conditional decidability of QS(4): finite 2-primary Tate–Shafarevich groups of the genus-one Jacobians, an effective Siegel theorem in genus 2 to 5, and decidability of (Δ) together imply QS(4) decidable | CONDITIONAL (on exactly these three) |
| — | Many-one reduction of genus-one rational points (no congruence) into QS(4) | OPEN (disjunctive with four queries is known) |

Consequence: genus-one curves in four unknowns are decidable (Baker–Coates); the genus-one difficulty enters QS(4) only through cones with a finite rational vertex, that is, through rational points, not integral points.

## Open questions

1. Integer points on affine quartic del Pezzo surfaces V(q_1, q_2) ⊂ A^4: decidable? Even for singular (rational double point) ones with a rational singular point.
2. Effective Siegel for the specific curves of genus 2 to 5 cut by three quadrics in A^4.
3. A many-one reduction of genus-one rational points into QS(4).
4. The same decomposition in five unknowns (threefolds cut by two quadrics, curves up to genus 17).

## Literature

We searched the surveys of Gasarch (arXiv 2104.07220 and the fixed (d, n) notes) and the web (2026-12-07) and found no decomposition of QS(4); the novelty claim is limited to that search.

## Credits

C. L. Siegel; F. Grunewald and D. Segal; A. Baker and J. Coates; A. Baker (Thue equations); J.-H. Evertse and K. Győry; D. Poulakis; G. Castelnuovo; W. Fulton (refined Bezout); P. del Pezzo and E. Bertini (surfaces of minimal degree); F. Hidaka and K. Watanabe; M. Reid (non-normal del Pezzo surfaces); A. Grothendieck (splitting of bundles on P^1); J. W. S. Cassels and Yu. I. Manin (descent); N. Elkies (abc implies effective Mordell); W. Gasarch (survey).
