# Projective pencils, contraction ranks and local tests

## Deterministic recovery

[Intersections over a projective pencil](PencilImages.md) give a deterministic Turing reduction to ordinary decision for a tensor with a hidden independent diagonal sum and additive errors in all three positions. This includes errors of slice rank at most $a$, with dimension deficits at most $a$. Over any fixed finite field the algorithm recovers generators of the stabilizer, a transporter and every attainable determinant triple in $q^{O_q((a+1)^2)}\operatorname{poly}_q(n)$ work and queries. No decomposition is supplied. The [randomized algorithm](../TensorRankStatistics/RankTail.md) has linear dependence on $a$ in the exponent.

[Transporter recovery from a rank condition](MatchedTransport.md) allows a hypothesis in just one position. It gives a deterministic algorithm for one ordinary transporter and a randomized algorithm for prescribed determinants. The proof uses a list of projected vectors on each side. [Finite checks](PencilChecks.md) cover polynomial recovery and matching lifts.

## What a local test can see

[Intrinsic points on random tensors](LocalAnchors.md) gives a rule selecting a single point with probability tending to one. The condition at a specified point can be checked efficiently. The proof gives no polynomial-time global search for the selected point.

[Large rank classes on rigid tensors](RigidLocal.md) shows a limitation of using bounded local averages at finite precision. In infinitely many dimensions, even when the only automorphisms are scalar, robust distinctions within a rank class can fail simultaneously for a prescribed family of tests. The quantifiers and accuracy are specified in the paper.

The unrestricted [Question 1.9 of Chen et al.](https://arxiv.org/pdf/2306.03135#page=10) remains open.
