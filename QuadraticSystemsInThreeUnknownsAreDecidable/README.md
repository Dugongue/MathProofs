# Quadratic systems in three unknowns are decidable; four unknowns carry genus-one rational points

**Status: written proof, not independently audited.** Informal mathematics. Full proofs in [Proof.md](Proof.md).

The fragment dichotomy asks whether every fixed-shape fragment of Hilbert's tenth problem over Z is decidable or 1-complete. Single quadratic equations are decidable in any number of unknowns (Siegel; Grunewald–Segal), but systems of quadratic equations are 1-complete once there are enough unknowns. This package locates the first unknown case for quadratic systems: three unknowns are decidable, and four unknowns already contain the problem of deciding rational points on genus-one curves.

## Results

| # | Statement | Status |
|---|---|---|
| A | Systems of any number of equations of degree ≤ 2 in three unknowns: existence of an integer solution is decidable (uniform algorithm) | PROVED (uses Siegel / Grunewald–Segal, Baker–Coates, Poulakis as cited) |
| A.1 | Every curve component of such a system has geometric genus ≤ 1 (Bezout + Castelnuovo) | PROVED |
| A.2 | Genus 0 curves with ≤ 2 places at infinity: an elementary decision procedure (bounded denominators, periodicity, generalised Pell orbits), in any ambient dimension | PROVED |
| B(a) | Rational points on smooth intersections of two quadrics in P³ over Q (genus-one curves, including every 2-covering y² = quartic) reduce disjunctively, with four queries, to systems of two quadratic equations in four unknowns | PROVED |
| B(b) | The same problem reduces many-one to systems of three quadratic equations in five unknowns, via the one-unknown nonvanishing gadget X₀ = (2t − 1)(3t − 1) and homogeneity | PROVED |
| B(b'') | Rational points on 2-coverings y² = quartic reduce many-one to single equations of degree 8 in three unknowns | PROVED |
| C | Hence: an algorithm for quadratic systems in four unknowns would decide rational points on genus-one quartic curves, a problem with no known algorithm (one follows from finiteness of the 2-primary Tate–Shafarevich group). The boundary 3 / 4 is sharp in this sense | PROVED (reduction); decidability at 4 OPEN |

## Known versus new

- Known: decidability of single quadratic equations (Siegel 1972; Grunewald–Segal 1981); effective bounds for integral points in genus 1 (Baker–Coates 1970) and in genus 0 with at least three places at infinity (Poulakis 1993); decidability of two-unknown equations of degree ≤ 3, which the survey of Gasarch (arXiv 2104.07220, Sec. 4.3) lists as open but which follows from Theorems 2.3–2.4 of Grechuk (arXiv 2108.08705). The genus-0 procedures of Poulakis–Voskresenskaya and Alvanos–Bilu–Poulakis cover the plane case of A.2.
- New as far as our search shows: Theorem A for systems in three unknowns (we found no statement of it in the surveys or the literature we checked), the genus bound A.1 as the reason, and the reductions B placing genus-one rational points in the four-unknown quadratic fragment.

## Open questions

1. Are quadratic systems in four or five unknowns decidable? Besides genus-one rational points they contain integral points on affine quartic del Pezzo surfaces and on curves of genus up to 5.
2. The least number of unknowns at which quadratic systems become 1-complete.
3. Single cubic equations in three unknowns (they contain the sums of three cubes problem).
4. Two unknowns of degree 4: decidability needs an effective Siegel theorem in genus ≤ 3.

## Credits

C. L. Siegel; F. Grunewald and D. Segal; A. Baker and J. Coates; D. Poulakis; D. Poulakis and E. Voskresenskaya; P. Alvanos, Yu. Bilu and D. Poulakis; G. Castelnuovo; B. Grechuk; W. Gasarch (survey); Y. Matiyasevich (the nonzero gadget (2t − 1)(3s − 1)); J. W. S. Cassels (descent and the Cassels–Tate pairing).
