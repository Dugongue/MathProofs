# Dimension of joint polynomial observations by adding independent coordinates

In the model of [Distance intervals, Section 6](DistanceInteriors.md), let $F: \mathbb R^d\to\mathbb R^p$ be polynomial with generic Jacobian rank $p\le d$. Assume the original margin (4) there, with ordinary ranks $r(J)$. Put
$$
 l(J)=r(J)+p-\operatorname{rank}_{\rm gen}\begin{pmatrix}DF\\(v_i^\top)_{i\in J}\end{pmatrix},
$$
the dimension of the generic intersection of the two row spaces. With $S_b=\{i:n_i\ge b\}$ define
$$
 h_F(D)=\inf_{\mathbf n\ge0}
        \left(H_K(\mathbf n)+pD-\sum_{b=1}^D l(S_b)\right).
$$
**Theorem.** Almost surely, simultaneously for all these data and sufficiently small contractions,
$$
                    \dim_H F(Y(K))\ \ge\ \liminf_D h_F(D)/D.
$$
The bound is at most $p$ by taking zero cutoffs. For a linear map it recovers the lower dimension formula of [Different observation depths](../ErdosRankCompatibility/MixedDepths.md). If $L_{K_i}(n)/n\to\lambda_i$ and every nonempty sublist has strictly positive $s(J)=r(J)-\sum_{i\in J}\lambda_i$, the bound reduces to
$$
                 \min_{J\subseteq[k]} \big(p-l(J)+s(J)\big).
$$
Indeed cutoffs $D$ on $J$ and zero elsewhere give one inequality. Strict positivity bounds the maximal cutoff by $O(D)$ for vectors within one of the infimum, since $H_K$ grows at least linearly. Replacing the costs by the rates times the cutoffs thus incurs $o(D)$ error, and summing the minimum for each of the first $D$ levels gives the other inequality.

## Proof

Take $0<\alpha<\liminf h_F(D)/D$ rational, the conclusion being automatic if the liminf is zero. As in [Exact dimensions of polynomial images](ImageDimensions.md), add independent auxiliary coordinates $w_1,\ldots,w_p$, using independent copies of $W_{\alpha/p,M}$ and a common late start $M$. Impose
$$
                       F(y)+Bw=c
$$
for an invertible real matrix $B$ chosen in general position. More precisely, at a point of generic ranks for all sublists choose $B$ so that for each subset of $t$ auxiliary coordinate probes, the normal space intersects the span of these probes and the original sublist $J$ in dimension $(l(J)+t-p)_+$. Indeed normals are $(DF^\top u,B^\top u)$, and requiring the first component to lie in the original span restricts $u$ to a space of dimension $l(J)$. Any $p-t$ designated columns of $B$ impose the maximal possible number of independent orthogonality conditions simultaneously by avoiding finitely many proper algebraic sets. This is the smallest generic intersection by dimension counting. Hence the desired ranks hold at almost every point by the polynomial minor criterion.

Apply Section 6 of [Distance intervals](DistanceInteriors.md) in ambient dimension $d+p$, with the late activation rule of [Exact dimensions of polynomial images](ImageDimensions.md). For $p$ auxiliary streams prefix choices still number $\exp(O_p(n^2))$, and length, slab and variance bounds change by fixed factors. Each single observation has positive tangential rank by the intersection formula. Use the graph through a density point of the initial incidence at which all ranks hold, with $w$ centered at $(1/2,\ldots,1/2)$.

Write $a_j$ for auxiliary cutoffs, zero or at least $M$, and $t_b=\#\{j:a_j\ge b\}$. The rank loss at level $b$ is $(l(S_b)+t_b-p)_+\le t_b l(S_b)/p$. Thus the joint surplus before logarithmic and grid errors is at least the average over $j$ of
$$
    H_K(\mathbf n)+p a_j-\sum_{b=1}^{a_j} l(S_b)-\alpha a_j.       \tag{1}
$$
If all $a_j=0$ the base margin suffices independently of $\alpha$. Otherwise let $a=\max a_j$ and $n=\max n_i$. Each expression (1) is at least $H_K(\mathbf n)-\alpha a$ and also at least $c a_j-C$ for some $c>0$ by the liminf and boundedness below of $H_K$. The average therefore dominates a positive multiple of $H_K(\mathbf n)+a$ up to a bounded subtraction, by taking a sufficiently small positive weight on the first estimate. This absorbs all overheads as $M$ increases. If $n\ge a$ use the base margin at $n$ and otherwise use $\log M^*(a)=o(a)$.

Thus a fixed base start $N$ works for all sufficiently small contractions, choosing $M\ge N$ afterwards for each tuple and qualifying $\alpha$. As in the scalar case positive initial mass and summable changes give an open ball in
$$
                  F(Y(K))+B\prod_{j=1}^p W^{(j)}_{\alpha/p,M}.
$$
The second summand has upper box dimension at most $p-\alpha$ by product covers. Covering the first by balls and comparing volumes after adding the second gives Hausdorff dimension at least $\alpha$. Taking the supremum proves the theorem.
