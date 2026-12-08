# Selmer's cubic over cyclic cubic fields

**Status: written proof, not independently audited.**

Selmer's curve C: 3x³ + 4y³ + 5z³ = 0 has points everywhere locally but none over Q; it represents a nonzero class in
Ш(E/Q)[3] for E: X³ + Y³ + 60Z³ = 0. Over Q^ab such a class can only die in a 3-power abelian field, the first candidates
being cyclic cubic fields. Whether C has a point over some cyclic cubic field was open. This package does not decide it,
but turns it into an explicit, fully equivalent question about two cube conditions in Q(√−3), and shows there is no local
obstruction.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Every point of C over a cubic field is cut out by a rational line (uses E(Q) = 0, as cited); every rational line cuts C in a cubic field | Proved |
| 2 | Discriminant of the line cut of αx³ + βy³ + γz³ by ux + vy + wz = 0: Δ = −27α²β²·D(A, B, Γ)/Γ², A = u³/α, B = v³/β, Γ = w³/γ, D = A² + B² + Γ² − 2AB − 2BΓ − 2ΓA | Proved |
| 3 | C has a point over a cyclic cubic field iff the K3 double plane s² = −3D(u³/3, v³/4, w³/5) has a rational point with s ≠ 0; it is the pull-back of a rational quadric under the cubing map | Proved |
| 4 | Equivalently: there is η ∈ Q(√−3) \ Q with 10·N(η) and 36·(N(η) − 1)·N(η − 1) both rational cubes; then the line (n²/(12N(η−1)))x + y + (m/2)z = 0 (10N(η) = m³, 36(N(η)−1)N(η−1) = n³) cuts C in a cyclic cubic point | Proved |
| 5 | If C has a point over a cyclic cubic field K then rank E(K) ≥ 2 | Proved |
| 6 | The K3 surface has points with s ≠ 0 over every completion of Q (no local obstruction) | Proved |
| 7 | Hand search of three one-parameter subfamilies (all with genus-2 fibres): no small point | Search, no claim |
| 8 | Does C have a point over some cyclic cubic field? | OPEN |

## Open questions

1. Find η as in Result 4, or show the two-cube surface has no rational point off the branch locus (Brauer–Manin on the
   K3 surface s² = −3D(u³/3, v³/4, w³/5) is the first thing to compute).
2. Elliptic fibrations with a section on this K3 surface (the subfamilies tried have genus-2 fibres).
3. If no cyclic cubic field works: degree-9 3-power abelian fields, where points need not be cut by lines.

## Credits

E. S. Selmer (the curve, its local solubility and the absence of rational points; rank of X³ + Y³ = 60Z³, used as cited);
J. W. S. Cassels (Jacobians of diagonal cubics); the use of Selmer's curve as a capitulation example follows the paper on
capitulation discriminants of genus one curves, arXiv:2212.00838, which treats capitulation in fields of bounded
discriminant (not cyclicity). Builds on the package GenusOneCurvesAndTheAbelianLocalGlobalPrinciple.
