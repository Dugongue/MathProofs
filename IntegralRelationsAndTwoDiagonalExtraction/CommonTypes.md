# Common distributions and a tight terminal cut

Consider a sum $T=\bigoplus_{j=1}^q T_j$ of nonzero integral tensors, with the label present on all legs. Write $S\preceq_M T$ for two-error comparison. All logs and entropies use base two.

## 1. Simultaneous inequalities

Suppose $S$ is irreducible at every singleton leg in the sense of [the interpolation theorem](Interpolation.md). This holds for any product of wires after deleting redundant dimensions. Use the product of the signed permutation groups on each wire with the same matrix at both ends. Its standard representation is absolutely irreducible by diagonal signs and permutations, and tensor products for independent groups preserve this property.

For any modular spectral point $f$ there is **one** distribution $\pi$ on the summands satisfying
$$
       \log g(S)\le \mathcal H(\pi)+\sum_j\pi_j\log g(T_j)
$$
simultaneously for $g=f$ and all singleton ranks. Indeed take any weighted geometric mean of those functions. Starting at $f$ and successively interpolating toward the ranks with the desired cumulative weights gives a modular point equal to that mean at $S$ and bounded above by it at the $T_j$. Zero starting weight can be handled by starting at the first rank. Apply modular comparison and additivity, then the identity $\log\sum_j2^{x_j}=\max_\pi(\mathcal H(\pi)+\sum_j\pi_jx_j)$. The set of vectors of right sides minus left sides, closed downward coordinatewise, is convex by concavity and closed by compactness of the simplex. Separation from zero would give a nonnegative normalized weight violating the just-proved inequality.

For a wire product $S$ one also has the simultaneous statement for any fixed noncrossing family of cuts in place of the above list. Two cuts are noncrossing if one of the four intersections of sides is empty. Use the noncrossing upper quantum functional with the chosen weights. Its value is the geometric mean of ranks on $S$, and bounded by that mean elsewhere by [Vrana and Zuiddam, Theorem 6.8 and Proposition 6.14](https://arxiv.org/pdf/2611.34664#page=49). Equivalently apply their repeated interpolation with grouping, noting that grouping a wire product gives a wire product up to local factors.

## 2. A supply criterion with arbitrary helpers

Now let the $T_j$ be graph products of independent wires on an arbitrary fixed set of vertices, and let $S$ consist of two wires on four distinct terminal vertices. Helpers are unrestricted. Write $c_j(C)$ for the sum of log wire dimensions crossing cut $C$ of $T_j$ and $r(C)$ for its target analogue. Set
$$
 F_C(\pi)=\mathcal H(\pi)+\sum_j\pi_j c_j(C)-r(C).
$$
The [network routing theorem](../TwoDiagonalRestrictionsAndNetworkSupplies/Networks.md) gives exact copy exponent at most $\max_C(-F_C(\pi))_+$ for every one distribution $\pi$. The obstacle is to find one distribution good for incompatible cuts.

**Corollary of the earlier network theorem.** Suppose $S\preceq_M T$. If some cut $A$ has exactly one terminal on its chosen side and
$$
                   \sum_j2^{c_j(A)}=2^{r(A)},
$$
then $S\lesssim T$. There is no comparability requirement on the two opposing balanced splits. More generally put
$$
     \eta=\log\sum_j2^{c_j(A)}-r(A),\qquad
     \pi_j^*=\frac{2^{c_j(A)}}{\sum_l 2^{c_l(A)}} .
$$
Then $\eta\ge0$, and with $K$ the maximum over all cuts $C$ of the range over $j$ of $c_j(C)-c_j(A)$,
$$
           \rho(S,T)\leK\sqrt{(\ln2)\eta/2}.
$$

**Proof.** The flattening test gives $\eta\ge0$. For any cut $C$ of positive demand, Theorem 2 of [the earlier network note](../TwoDiagonalRestrictionsAndNetworkSupplies/Networks.md) gives a distribution $\pi$ with $F_A(\pi),F_C(\pi)\ge0$. Indeed each of its two distributions satisfies all singleton inequalities on terminals, minimized over all helper assignments. For a balanced terminal split of positive demand choose the corresponding one of the two. Since $F_A(\pi)=\eta-D_2(\pi\|\pi^*)$ with relative entropy in bits, the total variation distance from $\pi^*$ is at most $s=\sqrt{(\ln2)\eta/2}$. Indeed grouping into the set where $\pi_j\ge\pi_j^*$ and its complement lowers relative entropy by convexity, and binary relative entropy in natural units has second derivative at least four in its first argument. Now $F_A$ is maximal at $\pi^*$ and the change in $F_C-F_A$ is at most $Ks$. Thus $F_C(\pi^*)\ge-Ks$.

Every zero-demand cut has nonnegative slack automatically. Use the routing bound. $\square$

In particular for a tight actual singleton, the first statement of Section 1 pins the same distribution even for every modular $f$ when the summands are arbitrary. The step converting that distribution into paths uses graph products. General tensors need not be characterized by cut capacities.
