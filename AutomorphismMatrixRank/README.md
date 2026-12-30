# Automorphism matrix rank and the dimension of permutation polytopes

AI-assisted informal proofs. Let $X$ be a graph on $N\ge1$ vertices and put

$$
\rho_F(X)=\dim_F\operatorname{span}\{P_g:g\in\operatorname{Aut}(X)\},
$$

where $P_g$ is the permutation matrix of $g$. This dimension differs in general from the number of orbits on ordered pairs. In characteristic zero it is one more than the affine dimension of the convex hull of these matrices over the reals. Indeed the unit row sum constraint separates the affine span from zero, and rational and real ranks coincide. For background see [Guralnick and Perkinson](https://arxiv.org/abs/math/0503015).

## Results

* **Exact threshold.** Deciding $\rho_{\mathbb Q}(X)\ge k$ is GI-complete under polynomial-time many-one reductions, even for connected simple graphs. Every characteristic greater than $N$ gives this same rank. The [upper bound](Threshold.md) uses the algebra of matrices constant on ordered-pair orbits and a projection test on a linear system. It also handles a further test of distinct ordered-pair orbits on the rank boundary.
* **Large promise gap.** Fix any rational $0<\epsilon<1$. Even distinguishing $\rho_F(X)\le N^\epsilon$ from $\rho_F(X)\ge N^2/2$ for sufficiently large connected simple graphs is GI-equivalent, with the large side positive. One [reduction](Gap.md) works simultaneously for every field. Its large instances have rank $(1-o(1))N^2$. The promise upper bound works in small characteristic as well.
* **Local relaxations.** For each fixed level, there are small-rank instances where the linear span of first moments of locally consistent fractional automorphisms has dimension $(1-o(1))N^2$. The [construction](Relaxation.md) works even when the true group is trivial.

## What an unambiguous approximation would prove

A polynomial-time proof test with exactly one proof on the small side and none on the large side, unrestricted between them, exists if and only if GI is in UP and coUP jointly. A test with those requirements reversed exists if and only if GI is in UP. These statements follow by the promise reductions and the [least-isomorphism certificate](../GraphIsomorphismAndOrderBits/Order.md). The fixed field in either statement can be arbitrary.

In particular the small side needs an upper certificate accurate enough only to reject near-quadratic dimensions. The reductions do not construct this certificate. The [linear span construction](../GraphActivatedSpans/README.md) gives a positive rank test using GI. It does not certify absence of additional matrices.
