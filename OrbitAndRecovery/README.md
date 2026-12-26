# Canonical forms, recovery and the cost of shared choices

These informal arguments extend the [earlier canonization and recovery results](../RankWidthCanonization/README.md). The recurring question is which choices can safely be made independently. A coordinate choice inside a tensor may be private while the ambient basis must work across a whole list. A vertex in a recursive presentation may use a private movement while every vertex of the same occurrence must agree on it.

## Mixed tensors

[Local flattening ranks](Multilinear27.md) gives a deterministic $q^{O(r^2)}N^{O(1)}$ canonization bound for **ordered dense families** over a field of order $q$. Here $r$ is the largest of the individual optimal tree flattening widths, rounded up to one. The total span across the family can have arbitrary dimension. The proof includes correlated block actions, simultaneous vector and covector occurrences, determinant restrictions and marked subspaces. A further result handles coupled permutations with bounded orbit size.

For example, take a family of endomorphisms of rank at most two on one arbitrarily large space. The same change of basis acts on every one. Even if their images span the space, the bound for the ordered family uses $r\le 2$. The result does not give the same guarantee for unrestricted reordering.

## Gain graphs

[Switching with large groups](Gains.md) separates three sources of complexity. Closed walks determine an effective covering group. Colored walk counts isolate smaller sets of possible local coordinates. A reduced Laplacian normalizes a nilpotent quotient when its order is coprime to the spanning-tree count. The final theorem combines the last two restrictions by intersecting subgroups.

The cover rank bound uses the proposed hierarchy result of [Graph isomorphism parameterized by rank-width, treewidth and leafage](https://hexagonmath.org/pdf/2612.07401v1), Theorem 4.3, through the earlier transfer. The treewidth arguments instead use established treewidth canonization. The excluded-subdivision corollary uses [Ganz, Theorem A](https://hexagonmath.org/pdf/2612.06960v1).

## Cyclic presentations

[Minimum presentations](OrbitCycles27.md) treats rational subspaces on words of successors. Cancellation can make a syntactically reachable orbit irrelevant. The proofs first identify the surviving core, then bound its distinguishing depth and choose canonical representatives without listing all translates. The general graph time bound assumes the hierarchy theorem. The minimization and depth arguments are independent of it.

The tensor results likewise need no rank-width hierarchy theorem. None of these notes establishes priority by itself.

## Sparse errors and changes of basis

[Rank-sensitive recovery](Recovery27.md) treats a symmetric matrix that agrees off the diagonal with a rank-$r$ matrix except on a $d$-degenerate graph. Given one of the bounds, the same equivariant output works for every hidden representation after deleting $O(r(d+1))$ indices that can depend on that representation. The matching lower bound concerns this simultaneous guarantee. The separate graph canonization application assumes Ganz's excluded-subdivision result.

[Recovery of bilinear diagrams](Blocks.md) allows each site its own vector space and independent basis change. The number of exceptional sites has the same order, independent of field size and site dimension. Bounded treewidth of the unknown error support then gives a fixed-parameter canonization algorithm with parameters field size, maximum local dimension, rank bound and error treewidth. Neither recovery proof needs the rank-width hierarchy theorem.
