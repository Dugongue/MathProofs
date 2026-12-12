# Undecidable finite-time disentanglement during uniform convergence

Fix any computably enumerable $K\subseteq\mathbb N$, number of parties $k\ge2$ and integer $d\ge2$. There are two fixed quantum channels on a fixed finite-dimensional multipartite space, with rational superoperator entries, a common pure product fixed point $\omega$, and rational pure initial states $\rho_n$ such that

* every channel word of length $t$ takes every input within trace distance $16^{-t}$ of $\omega$,
* for $n\in K$ some finite word sends $\rho_n$ to a fully separable state,
* for $n\notin K$ every finite word leaves $\rho_n$ with negative partial transpose and Schmidt number exactly $d+1$ across every nontrivial cut.

The word consists only of deterministic channel applications. No conditioning on a measurement outcome is allowed or needed. Thus even a known uniform convergence rate leaves finite-time disentanglement undecidable for an appropriate fixed pair.

## Input from the tensor construction

Use the [two finite-order automorphisms](../TensorMethodsR8/Geometry.md) $G_1,G_2$ and $x_n=T_0+nT_1$. They act on the tensor space $H$. At a hit some word reaches a coordinate tensor. On a miss every word gives a tensor with $d+1$ nonzero singular values across each cut. The construction gives an additional property. In a single active port the tensor has the form

$$\sum_{j=0}^{d}\iota_j(v_j)\otimes e_j^{\otimes(k-1)},\qquad
v_1=\cdots=v_d\ne0,$$

where first-mode blocks are disjoint and all entries are integral. At a coordinate hit only the $j=0$ term survives.

## A rational channel with an absorbing flag

Add one orthogonal flag to each local space and let $P$ project onto the original unflagged product space. Take $\omega$ to be the density operator of the all-flag vector. Extend $G_i$ by zero off $H$ and let $B_i=cG_iP$ for a positive rational $c$ small enough that $\|B_i\|_{\rm op}\le1/4$ for both $i$. The Frobenius norms give an effective choice. Define

$$\mathcal E_i(X)= B_iXB_i^*+\operatorname{tr}((I-B_i^*B_i)X)\,\omega.$$

The second term is completely positive by decomposing its positive effect into rank-one summands and preparing the flag. The two traces add to $\operatorname{tr}X$. Both maps fix $\omega$. For a nonempty word $w$ of length $t$, the result on any density operator $X$ is

$$Y+(1-\operatorname{tr}Y)\omega,\qquad
Y=c^{2t}G_wPXP G_w^*.$$

Indeed the flag never returns to the active space. The trace distance to $\omega$ equals $\operatorname{tr}Y\le16^{-t}$ by orthogonality. Even the distance between any two inputs contracts by at most $1/8$ per step, by bounding both output differences separately in trace norm. Since $G_1^3=G_2^2=I$ after assigning the permutation to index one, the corresponding channel powers on $H$ are simple erasures retaining fractions $c^6$ and $c^4$.

## Exact detection

Use $\rho_n=x_nx_n^*/\|x_n\|^2$. Its entries are ratios of integer polynomials of degree at most two. The active block after the word is the positive multiple $c^{2t}(G_wx_n)(G_wx_n)^*/\|x_n\|^2$. This also holds for the empty word with zero flag weight. A coordinate hit gives a convex combination of product states.

Across a cut, a pure vector with Schmidt coefficients $\sigma_i$ gives negative eigenvalues $-\sigma_i\sigma_j$ for $i<j$ in the partial transpose of its outer product. This follows by restricting to the two swapped basis vectors in Schmidt coordinates. The all-flag block is orthogonal to these subspaces. On a miss the magnitude of some negative eigenvalue is at least $c^{2t}/\|x_n\|^2$, since two of the singular values equal the norm of a nonzero integral vector. The output Schmidt number is at most $d+1$ by the displayed mixture. It is at least $d+1$ because projecting locally onto the active subspaces recovers a nonzero pure block of that Schmidt rank, while projections cannot raise the rank in any pure-state decomposition.

There is also a single fixed linear test on these particular reachable states. Measure the probability that party two has a label in $\{1,\ldots,d\}$. It is zero precisely at coordinate hits and otherwise equals $d c^{2t}\|v_1\|^2/\|x_n\|^2$. This test does not furnish a uniform measurement gap. Indeed, on a miss the outputs approach a product state exponentially fast, so no fixed positive trace-distance separation is possible.

**Context.** Earlier work studies [quantum Markov decision reachability](https://doi.org/10.1016/j.ic.2018.09.001) and [reachability for quantum systems](https://arxiv.org/abs/1401.6249). The construction here addresses an exact finite-word property of a pair of globally acting channels that converge to the same product state under all switching sequences. It does not resolve the complexity of testing one arbitrary supplied density operator for separability. Priority remains unverified.
