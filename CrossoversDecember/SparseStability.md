# Linear stability for sparse tensors of large asymptotic subrank

Let $T$ be a nonzero order-$d$ tensor over any field, $d\ge3$. Fix bases and write $S$ for the support and $N=|S|$. Let $B$ be geometric border subrank, the largest diagonal size in the Zariski closure of linear images over the algebraic closure. Let $\widetilde Q$ be asymptotic subrank, the limit of the $k$-th root of the largest diagonal size obtainable by linear maps over the original field on the modewise $k$-th power.

Call a support entry **bad** if in at least two modes its index is used by another support entry. Define the logarithmic deficit

$$
\delta=\log(B N^{d-1}/\widetilde Q^d)
$$

using natural logarithms.

**Theorem.** The deficit is nonnegative, and at most $C_d\delta N$ entries are bad, where

$$
C_d=\frac{1}{d-1}
+\frac{d/(d-1)+d^2/((d-2)\log(4/3))}{1-e^{-1}}.
$$

Deleting those entries leaves vertex-disjoint stars and isolated entries. A star has a single shared index with every other index private. The linear dependence on the deficit is optimal for fixed $d$, even if the goal is merely to delete enough entries to leave a union of stars.

An entropy-maximizing law can give zero mass to some entries. We first bound its mass on bad entries, then use a second diagonal extraction to control the bad entries invisible to that estimate.

## Entropy and extraction

Choose a distribution $p$ on $S$ maximizing $\min_i H_i$, where $H_i$ is the entropy of marginal $p_i$. Then $\log\widetilde Q\le\min_i H_i$.

Indeed, split the $k$-th power into at most $(k+1)^N$ types by empirical distribution of the support points. In a type with law $q$ the least-entropy mode uses at most $\exp(k\min_i H(q_i))$ words by the product probability of each such word. Grouping by that word gives at most that many slices, each a vector times a tensor in the remaining modes. Linear maps preserve these decompositions. A diagonal of size $r$ needs at least $r$ slices by induction from matrix rank. Kill the $s$ first-mode slice vectors by a covector nonzero on at least $r-s$ coordinates, using dimension and an infinite scalar extension, then apply induction. Taking roots proves the bound. This type argument is related to support methods in [The complexity of tensor subrank and border subrank](https://hexagonmath.org/2612.02495), Chapter 12.

Distinguish a mode $j$ and give each used vertex $v$ of every other mode $i$ a positive integer cost $D_i(v)$. For each used $j$-index $z$ select one entry $e(z)$ minimizing

$$
L(x)=1+\sum_{i\ne j}(D_i(x_i)-1)
$$

in its fibre. Break ties by a generic additive perturbation. These entries alone form a degeneration. Clear denominators of rational perturbed costs and put the negative minimum total weight at each $z$. Scaling by the corresponding parameter powers leaves precisely the selected entries at exponent zero.

Suppose $D_i(v)$ bounds the number of **selected** entries using $v$. In a uniformly random order of selected entries retain each one preceding all others sharing one of its vertices. This gives a matching, and entry $e(z)$ has probability at least $1/L(e(z))$ of being retained. Deleting the other $j$-indices from the degeneration and normalizing gives a diagonal. Hence for $X$ distributed according to $p$ the logarithmic sum inequality gives

$$
\log B\ge\log\sum_z\frac1{L(e(z))}
\ge H_j-\mathbb E\log L(X).
$$

## Probability of bad entries

First use the original degrees $D_i(v)$ and put $u_i(v)=D_i(v)/N$. Define

$$
R_j(x)=\frac{\prod_{i\ne j}D_i(x_i)}{1+\sum_{i\ne j}(D_i(x_i)-1)}.
$$

This is at least one by expansion. If two displayed degrees exceed one the ratio is at least $4/3$, since it is nondecreasing in each degree and this value occurs at two twos with the rest ones. Substitution gives

$$
\delta\ge\sum_{i\ne j}D_{\rm KL}(p_i\Vert u_i)+\mathbb E\log R_j(X),
$$

where $D_{\rm KL}(a\Vert b)=\sum_v a(v)\log(a(v)/b(v))$. Indeed $\mathbb E\log D_i(X_i)=\log N-H_i-D_{\rm KL}(p_i\Vert u_i)$ and $\sum H_i\ge d\log\widetilde Q$.

Thus $\delta\ge0$. Each bad entry contributes the factor $4/3$ for at least $d-2$ choices of $j$. Summation gives

$$
\sum_i D_{\rm KL}(p_i\Vert u_i)\le\frac d{d-1}\delta,\qquad
p(\mathrm{bad})\le\frac{d\delta}{(d-2)\log(4/3)}.
$$

## Counting entries

Say a vertex is a centre if its degree exceeds one and it occurs in a good entry. In mode $i$ let $A_i$ consist of vertices occurring exclusively in bad entries. Then $p_i(A_i)\le p(\mathrm{bad})$. Comparing $p_i$ with the normalization of $u_i\exp(-\mathbf 1_{A_i})$ and using $-\log(1-s)\ge s$ gives

$$
(1-e^{-1})u_i(A_i)\le D_{\rm KL}(p_i\Vert u_i)+p_i(A_i).
$$

By summing, the fraction of entries meeting any $A_i$ is at most

$$
\frac{d/(d-1)+d^2/((d-2)\log(4/3))}{1-e^{-1}}\delta.
$$

Each remaining bad entry uses only centres, since every vertex of it belongs to a good entry as well. Write $b$ for the number of entries using only centres.

Repeat the extraction with costs given by degrees after omitting these $b$ entries. All used vertices still have positive degree. For any centre $z$ in distinguished mode $j$ there is a good incident entry whose other vertices have degree one, hence minimum cost $L=1$. Break ties first by minimizing the number of centres in the other modes, then generically, both by small additive perturbations. No entry consisting only of centres is selected. The revised degrees therefore still bound the selected degrees.

Since $L(x)\le\prod_{i\ne j}D_i(x_i)$ for the revised costs, the same entropy comparison, now with distributions $D_i/(N-b)$, yields

$$
\log B\ge\sum_i H_i-(d-1)\log(N-b).
$$

It follows that $\delta\ge(d-1)\log(N/(N-b))\ge(d-1)b/N$. Combining the two counts proves the theorem. After removing bad entries, any two intersecting entries share their only nonprivate vertex, so each connected component is a star or a singleton.

## Order of the estimate

Take a diagonal of size $k$ together with a disjoint component consisting of all four entries of a $2\times2$ array in the first two modes, fixing a fresh index in each other mode. Asymptotic subrank is at least $k$, geometric border subrank is at most $k+1$ by the dimension of the third mode, and $N=k+4$. Hence $\delta=O_d(1/k)$. At least one entry of the extra component must be removed to leave a union of stars. Thus a bound $o_d(\delta)N$ would fail. $\square$
