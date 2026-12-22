# Simultaneous slice restrictions and the full power profile

Use the [common notation](README.md). A slice singles out one vector in one direction and is arbitrary in the other two. We allow all three directions in a slice decomposition. The size of a tensor here means its ambient dimensions, even if some coordinates are unused.

## 7. A sharp law for simultaneous slice decompositions

**Theorem.** Suppose the three dimensions are at most $n^{a_i+o(1)}$. Suppose there are $m=n^{o(1)}$ decompositions of the same tensor, with decomposition $j$ using at most $n^{b_{ji}+o(1)}$ slices in direction $i$, uniformly. Assume the budgets are nonnegative. Define

$$
P=\{x:0\le x_i\le a_i,\quad
\text{for every }j\text{ some }i\text{ satisfies }x_i\le b_{ji}\}.
$$

Then $\log_n R(T)\le\max_{x\in P}D(x)+o(1)$. For fixed finite budgets this is sharp, even for binary tensors. Here $D$ includes the expansion bound outside the triangle region.

**Proof.** In direction $i$ sort the spans of the singled-out vectors of the decompositions by increasing dimension. Choose a basis adapted to their cumulative sums. Each individual span of dimension $d$ now lies in a prefix of length at most $md$. This deals with subspaces that were initially in different bases.

A nonzero tensor entry must, for every decomposition, lie in one of its three prefixes. Cut each axis at all prefix endpoints. There are at most $(m+1)^3$ boxes. In an occupied box the logarithms to base $n$ of its side counts satisfy all the disjunctions and ambient bounds up to a common $o(1)$. Subtract this slack from each coordinate and truncate at zero to get a point of $P$. Uniform continuity of $D$ on bounded sets and the rectangular bound control every box. Summing over boxes costs only $n^{o(1)}$ by subadditivity.

Conversely choose a maximizing $x$. A tensor in that single box meets every decomposition budget by expanding along the indicated direction. The next theorem supplies binary examples, and zero extension fills the ambient format. $\square$

## 8. Extremizers on one orbit of words

**Theorem.** For any fixed nonnegative rectangular exponents $x$, the sharp exponent $D(x)$ is attained asymptotically by an indicator of a **single orbit** under simultaneous permutation of the positions of three words, allowing unused coordinates. The orbit may depend on the field. Its three marginal word sets can be restricted to single type classes.

**Proof.** Fix an integer base $d\ge2$ and choose a tensor $U$ of dimensions $\lfloor d^{x_i}\rfloor$ close to extremal. In its $q$th power the value at a triple of words depends only on its histogram of letter triples. Equal histograms are exactly simultaneous position-permutation orbits. There are at most $(q+1)^h$ histograms, with $h=\prod_i\lfloor d^{x_i}\rfloor$. Write the power as a weighted sum of orbit indicators. Scalar invariance and subadditivity imply that one indicator has asymptotic rank at least $R(U)^q/(q+1)^h$. Its three projections have fixed letter counts, so deleting all other words leaves its rank unchanged.

For a prescribed ambient scale $n$ take $q=\lfloor\log_d n\rfloor$. The powered dimensions fit, and for fixed $d$ the logarithmic loss divided by $\log n$ tends to zero. Let $d$ increase sufficiently slowly by diagonal selection, using rectangular sharpness. This proves attainment at all sufficiently large scales in the sense of a limiting exponent. $\square$

## 9. One symmetric tensor saturates the entire power profile

**Theorem.** Fix $0\le t\le1$. Over every field there are symmetric zero-one tensors $T_n$ of side $N=n^{1+o(1)}$ supported on triples of distinct coordinates, with every flattening full, such that

$$
\log_n R(T_n)=f(t)+o(1),\qquad
\frac1k\log_n\mathrm{sr}(T_n^{\boxtimes k})
=1-(1-t)\frac{\lceil k/3\rceil}{k}+o(1)
$$

**uniformly for all positive integers $k$**. Both upper bounds are optimal subject to $\mathrm{sr}(T_n)\le n^{t+o(1)}$. The lower and upper asymptotic slice rates thus both have logarithmic exponent $(2+t)/3$ as $n$ grows.

**Upper bounds.** For any tensor of side $N$ and slice rank $r$, group the slices by direction. These three tensors each have one local dimension at most $r$. The rectangular estimate gives $R(T)\le3N^{f(\log_N r)}$. Expand a power in the three groups. In every word some direction is thin in at least $c=\lceil k/3\rceil$ factors. Its dimension in that direction is at most $N^{k-c}r^c$. Thus

$$
\mathrm{sr}(T^{\boxtimes k})\le3^k N^{k-c}r^c.
$$

**Construction.** Put the three alphabets of a binary rectangular extremizer of dimensions at most $n,n,\lfloor n^t\rfloor$ on disjoint sets of coordinates, and include all six permutations. Each ordered block is a restriction and the distinct blocks have disjoint entries. This gives the required asymptotic rank lower bound at slice cost at most $6n^t$.

On fresh coordinates do the same with

$$
M=\sum_{u=1}^{q}\sum_{v=1}^{L}
e_{uv}\otimes e'_{uv}\otimes e''_u,
\qquad q=\lfloor n^t\rfloor,\quad L=\lfloor n^{1-t}\rfloor.
$$

The three displayed bases live on disjoint sets. This costs at most $6q$ slices. Make the number of old coordinates even by adding one unused coordinate if needed. Choose a perfect matching on them. Adjoin one apex and include all permutations of the apex with each matching pair, at cost at most three slices. Entries are still binary in every characteristic. The old flattening rows restricted to columns with the apex in the last position and an old index in the middle form a permutation matrix. The apex row vanishes there and is nonzero elsewhere. Symmetry gives full rank in every mode. The side is $\Theta(n)$.

**Lower bound for every power.** Restrict to a word in oriented copies of $M$, distributing the short leg as evenly as possible. This is a diagonal tensor on $q^k$ labels times equality tensors of size $L$ on the pairs of long legs in each position. Its smallest dimension is $q^kL^{k-c}$.

To prove slice rank equal to that dimension, assign integer weights to the basis vectors in each mode. Give each shared pair label opposite weights on its endpoints and each diagonal label coefficients $1,1,-2$ on the three modes. Use a separate positional place for each independent digit, with base larger than four times the largest alphabet size. The resulting weights are injective in each mode and sum to zero on every supporting triple. The weights only order indices, even in positive characteristic. Uniformly independent labels induce uniform marginal distributions on each mode.

In any slice decomposition, take the annihilators of the three spans of singled-out vectors. The tensor evaluates to zero on every triple of covectors from those annihilators. Choose echelon bases in increasing weight order, with pivots the first nonzero coordinates. If a supporting triple consisted of pivots, the corresponding evaluation would be nonzero. Indeed any other contributing triple would have strictly greater weight sum. Thus the nonpivot sets cover the support. Their cardinalities equal the three codimensions of the annihilators. By uniform marginals, the sum of these cardinalities divided by their respective mode dimensions is at least one. The total number of slices is therefore at least the smallest mode dimension.

Taking logarithms of the two estimates and dividing by $k\log n$ makes all fixed-base exponential factors negligible uniformly in $k$. $\square$

## 10. Independent tuning of the two asymptotic rates

**Theorem.** For fixed $0\le t\le1$ and every $t\le u\le(2+t)/3$, binary tensors of side $n^{1+o(1)}$ exist with rank exponent $f(t)$, ordinary slice exponent $t$, and both lower and upper asymptotic slice exponents $u$. These fill the whole possible interval at the sharp rank frontier.

**Proof.** Start with a single oriented rectangular extremizer of dimensions at most $n,n,n^t$, extended by zeros. Its long legs can mix with the short directions of auxiliary tensors in powers, so we optimize over the frequencies of all orientations.

For $0\le b\le1-t$ use two auxiliary orientations with vectors $(t,t+b,t+b)$ and $(t+b,t,t+b)$. They are realized by the displayed $M$ with $L=\lfloor n^b\rfloor$. Let $H(b)$ be the largest possible minimum coordinate of a convex combination of these two vectors and $(1,1,t)$. It is continuous by uniform continuity on the compact simplex, with $H(0)=t$ and $H(1-t)=(2+t)/3$ by averaging. Choose $b$ with $H(b)=u$.

Also include an oriented copy of $M$ with vector $(1,1,t)$. Take all four blocks in direct sum on disjoint coordinates, so all three vectors have equality-tensor witnesses. The rectangular extremizer and all three witnesses have slice cost $O(n^t)$. The rank exponent follows by restriction and the upper bound of Theorem 9. The ordinary slice exponent follows from the oriented witness. For powers, the word expansion gives at most $4^k n^{kH(b)}$ slices. Conversely choose integer word counts approximating an optimizing convex combination within $O(1/k)$. The weight argument of Theorem 9 applies with unequal edge sizes, so the minimum dimension is a lower bound. Floors cost at most a fixed factor per position. This gives both asymptotic slice exponents.

Finally the upper endpoint is universal by Theorem 9. For the lower endpoint, apply its first upper bound to each power of any proposed family and take a liminf in the power. Strict increase of $f$ forces the lower slice exponent to be at least $t$ in the limit. $\square$

## 11. Stability against simultaneous dense and sparse errors

**Theorem.** Suppose $T_n$ has side $n^{1+o(1)}$ and $R(T_n)=n^{\gamma+o(1)}$. One can change a sparse set of $n^{\gamma-\epsilon}$ arbitrary entries and add $n^{o(1)}$ dense tensors, each with simultaneous slice budgets as in Theorem 7 whose envelope is at most $\gamma-\epsilon$, with uniform slack. The resulting tensor has asymptotic rank $(1+o(1))R(T_n)$.

For the symmetric family of Theorem 9 with $t>0$, this includes arbitrary dense changes of slice rank at most $n^{t-\delta}$ for every fixed $0<\delta<t$, together with $n^{f(t)-\epsilon}$ sparse entry changes. The slice exponent threshold cannot be increased.

**Proof.** A sparse tensor has ordinary rank at most its number of entries in the support. Each dense perturbation has asymptotic rank at most $n^{\gamma-\epsilon+o(1)}$ by Theorem 7. Subadditivity applied in both directions bounds the absolute rank change by the sum of these costs, which is $o(R(T_n))$. For the special case use $f(t-\delta)<f(t)$ and the three-direction bound, reducing the common gap if needed. At cost $n^{t+o(1)}$ slices one may subtract the entire tensor. $\square$
