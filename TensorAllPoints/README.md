# Simultaneous pointed recovery and polynomial-space comparison

These research drafts concern ordinary balanced three-tensors over a fixed finite field $k=\mathbb F_q$, where $q=p^e$. The source is uniform, and the target and changes of presentation may be adversarial.

**Local result.** With probability at least $1-q^{-n+O_q(\sqrt n)}$, every projective point in every mode has a complete record. The statements hold simultaneously in all presentations. A matching record recovers the transporters taking one specified point to the other. The per-point cost is $q^{O_q(\sqrt n)}$ with polynomial workspace.

The argument has three steps.

1. [Multiple projections and restarts](Operators.md) use several matrix projections at an invertible point. If a path of singular slices returns to the span of its earlier labels, a linear combination supplies a fresh start.
2. [Triangle recovery](Triangles.md) handles the earliest possible returns. At a triangle of corank-one slices the residual tensor determines a vector in a quotient independently of the chosen sections.
3. [A canonical section](ScalarHull.md) removes the remaining scalar trace-radical case and sharpens the probability estimate.

**Comparison result.** [Descent of witnesses](Descent.md) proves a positive density of sources for which an intrinsic matrix test supplies a small transported subspace, with no lower cutoff on the field size. For a fixed integer $r\ge2$, the deterministic test and exact listing on accepted sources cost
$$
            p^n\operatorname{poly}_{q,r}(n)+q^{n/r+O_{q,r}(\sqrt n)}
$$
with polynomial working space. [A smaller polynomial test for $r=3$](ThirdTest.md) improves the explicit density guarantee. Over the field of eight elements the leading exponent is $n/3$ on this class. Its proved density lower bound is very small. In prime fields the first term still dominates.

[Two irreducible operators](TwoFields.md) give a separate decision and counting procedure using a lattice of exponents. It needs neither a discrete-logarithm oracle nor a small automorphism group for counting.

The simultaneous local theorem concerns points that have already been paired. It does not by itself find a matched pair or certify that none exists. The polynomial-space comparison bound allows declines, and therefore gives no all-source mean-time improvement on its own.
