# Simultaneous tensor determinants from matrix sums and classical groups

**Status.** Informal mathematical proofs over each fixed finite field $k=\mathbb F_q$. These give sufficient cases of [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/pdf/2306.03135). The unrestricted reduction from special-linear tensor isomorphism to ordinary tensor isomorphism (TI) remains open.

For bilinear tensors $A,B$ of the same format we ask for the triples
$$
(\det f,\det g,\det h)\quad\text{with}\quad hA(x,y)=B(fx,gy)
$$
on one and the same comparison by invertible maps. In natural tensor coordinates invert the first two determinants. In either convention the special-linear test asks for $(1,1,1)$. Ordinary TI reduces to the special-linear test by adding an unused coordinate in each mode. Extend maps by reciprocal determinants on the extra lines. In reverse, quotient by the contraction kernels and split off kernels of matching dimensions to recover ordinary isomorphism. Over $\mathbb F_2$ the two tests already coincide.

## Main results

| Input structure | Conclusion |
|---|---|
| All comparisons with their inverses are described by a circuit of unions and independent matrix sums. | [Theorem 1](Sums.md) gives deterministic recovery with witnesses in polynomial time in the circuit size and matrix dimensions. The determinant itself need not decompose along the circuit. |
| Quadratic comparison and inverse equations have small interactions across the edges of a supplied tree. | [Compatible projections](Cuts.md) construct that circuit in time $\operatorname{poly}(N)2^{O_q(w)}$. The width $w$ measures the equations alone. Logarithmic width suffices. |
| Only a sound subfamily is available. | [A counting test](Coverage.md) certifies exact recovery from a partial family using an upper bound on the group order and a count of collisions. |
| A tree has small equation interactions and small row and column intersections. | [Weighted recovery](Weighted.md) finds a minimum-cost witness for each possible triple, without requiring affine inverse matrices. |
| On a matched flag of one mode, each successive large block action contains a natural special-linear, symplectic or odd-characteristic orthogonal commutator group. | [The flag argument](Flags.md) and [recognition proof](Recognition.md) recover all simultaneous determinants by a deterministic polynomial-time Turing reduction to TI. The group conditions can be tested by TI. Neither generators nor forms are required. |
| Each mode is covered by one translate of a matrix group given by generators with bounded orders of nonabelian composition factors. | [The matrix group construction](Groups.md) reduces the simultaneous test to a single ordinary TI comparison. A separate test from the tensor equations recovers a mode action and generators by TI queries. |

In the flag result the group on a block is computed conceptually after requiring identity on the earlier quotients. Arbitrary dependencies between blocks are permitted. The one-block flag needs no auxiliary data. The matched-flag hypothesis for a longer flag means that every comparison transports the specified flag. The bound on composition factors in the last row includes all solvable groups, without a restriction on the prime divisors of the group order.

## Why these approaches complement each other

The matrix-sum argument uses both directions of a comparison. Placing the map and inverse in opposite corners gives a matrix squaring to one. At each internal gate an algebra of dimension at most eight times the squared matrix size records how the surrounding choices affect determinant ratios. Simple modules let a short list stand in for the entire set when computing its determinant hull. At the output the hull is exact because the comparisons form a group coset. The weighted problem can lose that coset property, so the weighted algorithm uses minors and cost-ordered linear independence instead.

The group arguments address a different regime. A large classical block can have far too many matrices to list. Testing images of a few vectors recovers the form or detects that the larger group already contains the special-linear group. The proof then keeps the determinants on the other two modes coupled to the chosen block maps. In particular a reflection need not affect only the mode on which it was detected.

## Relation to recent work

* The [classical-group reductions](https://doi.org/10.1007/s00037-026-00294-x) supply the passage from bounded collections of tensor constraints to ordinary TI. Here the additional work is to recover a determinant character on actual comparisons.
* [Li, Li, Qiao, Tao and Wang](https://arxiv.org/abs/2604.00591) study average-case isomorphism algorithms. The conditions here are imposed on individual inputs, with no random-input hypothesis. [Sun's class-two group algorithm](https://arxiv.org/pdf/2611.05920) uses a restriction of the search by tensor data followed by additional orbit computations. Our flag argument needs control of the determinant image of every stabilizer along such a restriction.
* [Grochow, Qiao, Stange and Sun](https://arxiv.org/abs/2611.00735) develop reductions over commutative rings. Here field-specific norm surjectivity and fixed-field enumeration enter explicitly. These proofs do not transfer the complexity bound to arbitrary rings.
* [Cohen and Goldgraber](https://arxiv.org/abs/2602.10030) study polynomial pseudorandom generators with growing field size. The low-degree orbit condition in the flag argument uses the fixed-degree prime-field theorem of [Viola](https://www.cs.columbia.edu/~viola/papers/d.pdf). The equations defining a useful part of the orbit may be unknown.
* The circuit argument uses ideas from [compilation of finite constraints](https://arxiv.org/abs/2502.00434) and [factorised query answers](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ICDT.2026.11). Computing a determinant across independent matrix sums requires a separate argument even when counting the underlying choices is easy.

No polynomial bound on the circuit size or the equation width has been proved for arbitrary tensor pairs. Nor is every residual linear group known to meet one of the group criteria. An ordinary isomorphism decision alone supplies neither a representative nor the determinant image of its stabilizer.

