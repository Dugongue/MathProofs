# When do s+1 positive Gaussian components suffice? Real third-moment Gaussian mixtures

**Status:** written proofs, informal, for review. Not independently audited.

Answers the question left by Peter Graham, "Gaussian mixture length at order three equals one plus slice rank for complex covariances" (Hexagon 2612.00466), Theorem 3: matching a mean, a positive-definite covariance C and a centred third moment T with positive weights and positive-definite covariances needs s+1 or s+2 components (s = real slice rank of T) — which one? He gave a single s+2 example (C = I, T = 12xyz) and showed three components suffice in two variables.

| # | Result | Status |
|---|---|---|
| 1 | Two components realize (C, T) iff T = vQ and there are X, Y > 0 with XC + Q − XY(2X+Y)v²/27 ≻ 0 and YC − Q − XY(X+2Y)v²/27 ≻ 0; explicit weights, means, covariances | PROVED |
| 2 | For every s: {λ > 0 : (C, λT) needs only s+1} = (0, λ\*) with 0 < λ\* ≤ ∞; above it s+2 is needed | PROVED |
| 3 | Slice rank one: λ\* = ∞ iff the real zero set of T is a single hyperplane (independent of C) | PROVED |
| 4 | Exact thresholds: λ\*(I, xyz) = 6 (Graham's 12xyz is twice the threshold), λ\*(I, xy²) = 3√3; closed form for T = x·q(y) | PROVED |
| 5 | In every dimension n ≥ 2 some slice-rank-one T needs three components (e.g. C = I, T = 6xy²), so Graham's bivariate bound 3 is sharp; in one variable two always suffice | PROVED |

Files: [GaussianMixtureThreshold.md](GaussianMixtureThreshold.md) (full proofs); `gmix_check.cpp` (numerical check of the Theorem 1 identity and grid searches for the thresholds; sanity check only).

Open: a zero-set criterion for s ≥ 2; whether s+2 occurs in every slice rank; closed-form λ\* for arbitrary binary cubics.

Credits: problem and the s+1 / s+2 theorem are Peter Graham's (Hexagon 2612.00466).
