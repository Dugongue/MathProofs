# Tensor search by contraction images and low-rank slices

The ordinary oracle decides equivalence by independent general linear changes in three positions over the input field. The first two papers use this decision oracle to recover actual maps, generators of the full stabilizer and every attainable determinant triple, including the special linear test.

* [Finding tensor transporters by intersecting contraction images](Intersections.md) gives a deterministic polynomial-time Turing reduction over fixed finite fields for concise cubes of side $n$ and tensor rank at most $n+O(\log n)$. No decomposition is given. It also treats arbitrary errors supported on a small subspace of just one position, with a different bound.
* [Finding low-rank slices without a supplied basis](LowRankSlices.md) gives an independent algorithm using homogeneous equations and finite field interpolation. It includes criteria in terms of hidden triangular blocks and projections.
* [Derivations of symmetric powers](SymmetricDerivations.md) analyzes one proposed way to obtain extra operators on a tensor. Its generic statements are geometric. They imply no frequency bounds over a fixed finite field.
* [Finite checks](ImageChecks.md) contains reproducible tests.

These results leave unrestricted [Question 1.9 of Chen et al.](https://arxiv.org/pdf/2306.03135#page=10) open.
