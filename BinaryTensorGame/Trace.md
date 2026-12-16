# Support bounds for binary cubes from multiplication in finite fields

The marker construction of Obozov et al., [*NP-hardness of T+CNOT circuit optimisation and the binary Tensor Game*, §6](https://hexagonmath.org/2612.02107v1), gives a lower bound of four cubes per independent marker. Here we exploit the ranks of **all binary combinations** of marker slices. The multiplication tensors underlying field splitting and catalyst constructions furnish an explicit test family. We use the multiplication over the ground field and retain the binary decomposition model throughout.

## A uniform bound

Let a binary symmetric three-tensor have $d\ge 3$ marker coordinates and $2r$ data coordinates, with $r\ge d$. Entries with at least two markers vanish. For each nonzero binary marker vector $u$, suppose its contracted data matrix $Q_u$ is alternating and invertible. The data-only entries are arbitrary.

**Theorem.** Every expression as a sum of $L$ binary symmetric cubes satisfies

$$
L\ge \left\lceil(4r+4d-4)(1-2^{-d})\right\rceil .
$$

In particular, with $r=d\ge 6$ this gives $8d-4$. The proof uses no hypothesis on linear combinations over larger fields.

**Proof.** Stack the cube vectors as columns. Let $W$ be the row code of the markers. Its dimension is $d$ since every nonzero marker combination contracts to a nonzero matrix. For a nonzero word $w$ in $W$, let $S$ be its support and $a_w=\dim W|_S$ the dimension after restriction. We claim

$$
|S|\ge 2r+2a_w.
$$

Indeed, in the ordinary binary dot product on $S$, the data rows restricted to $S$ have Gram matrix $Q_u$ where $u$ gives $w$. They span a nondegenerate space of dimension $2r$. The restricted marker rows lie in its orthogonal complement and pair to zero with one another, by the vanishing entries with two or three markers. The complement is nondegenerate, so a totally isotropic subspace uses at most half its dimension. This proves the claim.

If there are three pairwise disjoint nonzero words, take a maximal disjoint collection of size $h\ge3$. Restriction to the union is injective by maximality, so the sum of the $a_w$ in the collection is at least $d$. Consequently $L\ge 2rh+2d\ge 4r+4d$.

Otherwise put $t=\max_{w\ne0}(d-a_w)$. Every nonzero word has weight at least $m=2r+2d-2t$. If $t\le 1$, sum these weights over the $2^d-1$ nonzero words. Each coordinate is used at most $2^{d-1}$ times, proving the stated bound.

Suppose $t\ge2$ and choose $w$ realizing it. The words vanishing on its support form a $t$-dimensional code $D$. Any nonzero $v$ in $D$ meets every nonzero word of $D$, since otherwise there would be three disjoint words including $w$. Hence restriction of $D$ to the support of $v$ is injective, giving $a_v\ge t$. Thus each such $v$ weighs at least $2r+2\max(t,d-t)$. Counting these weights on the complement of the support of $w$ gives

$$
L\ge 2r+2d-2t+4(1-2^{-t})(r+\max(t,d-t)).
$$

For $2\le t\le d/2$ this is at least $5(r+d-t)$. For $t\ge d/2$ it is at least $5r+2d+t$. Both give $5r+5d/2$. If $d\le8$ or $r\ge 3d/2-4$, this already gives $4r+4d-4$.

For $d\ge9$, the case $t=2$ gives $5(r+d-2)\ge4r+4d-4$. For $t\ge3$, replace the factor $4(1-2^{-t})$ by $7/2$. On either side of $d/2$ the resulting expression is minimized at $d/2$, giving $11r/2+11d/4\ge4r+4d$. This finishes the proof.

## A trace construction

Take $K=\mathbb F_{2^r}$ and any $d$-dimensional binary subspace $U\subseteq K$. Use $U$ for markers and $K^2$ for data. Extend the following one-marker rule by symmetry, setting every other block to zero.

$$
Q_u((x,y),(x',y'))=\operatorname{Tr}_{K/\mathbb F_2}\bigl(u(xy'+x'y)\bigr).
$$

The form is alternating. For $u\ne0$ and $(x,y)\ne0$, varying the second argument makes the trace input range over $K$. The trace is nonzero since its defining polynomial has degree $2^{r-1}<2^r$ and is nonzero. This proves nonsingularity. The resulting tensor has all repeated-index entries zero and admits binary cube expressions. Indeed each individual unordered triple of distinct coordinates can be realized by summing the cubes of the seven nonzero vectors supported within it, as each proper nonempty subset occurs an even number of times.

More economically, if the trilinear form $\operatorname{Tr}(uxy)$ on $U\times K\times K$ has ordinary binary tensor rank $R$, extend the three factors of each rank-one term by zero to the other blocks. Summing the cubes of their seven nonempty subset sums leaves exactly the six permutations of that term. Thus for this family

$$
\left\lceil(4r+4d-4)(1-2^{-d})\right\rceil\le L_{\min}\le 7R.
$$

For example, the full multiplication form in degree eight gives a 24-coordinate signature requiring at least 60 cubes. The general marker bound gives 32 here after a marker basis change to private entries by row reduction. This comparison concerns binary cube length only. No conclusion about border rank or the approximation gap of the graph reduction follows.
