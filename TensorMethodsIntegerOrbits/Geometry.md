# Exact exponents for multiple crossings and a PP-complete threshold

Fix $k\ge 2$ and a field. For a weight array $W$, consider the tensor

$$W(x_1,\ldots,x_k)\prod_{j=1}^k[x_j=y_j].$$

Allow **all** $2^{k-1}$ unordered bipartitions with exactly one endpoint of each pair on each side. Let $C(W)$ count the fewest summands that factor over such cuts. Let $P_k(a_1,\ldots,a_k)$ be this count for independent unweighted labels of respective sizes $a_j$. We use the [weighted comparison](../TensorMethodsExtensions/Geometry.md).

## Compressing pairs of labels recursively

For two labels define $M(p,q)$ as the least $r$ permitting a decomposition of their paired equality tensor into two tensors, one per allowed orientation, each of matrix rank at most $r$ across its own cut. The following finite inequality does not assume the Euclidean preprint. Put $b_1=a_1$ and $b_j=M(b_{j-1},a_j)$. Then

$$P_k(a_1,\ldots,a_k)\le 2^{k-1}b_k.$$

**Proof.** At step $j-1$, maintain at most $2^{j-2}$ tensors, each of rank at most $b_{j-1}$ across one allowed cut of the first $j-1$ pairs. Initially there is one equality matrix of rank $a_1$. For one such tensor $T$, factor its flattening as

$$T=\sum_{s=1}^{b_{j-1}}u_s\otimes v_s.$$

Thus $T$ is obtained from a single equality matrix of size $b_{j-1}$ by sending its two basis vectors indexed by $s$ to $u_s$ and $v_s$. Tensor that matrix with the next equality matrix of size $a_j$, then use the defining two-term decomposition for $M$. In each orientation, the two endpoint maps act within opposite sides of the new cut, so they preserve the rank bound $b_j$. Expanding the endpoints retains a split of every original pair. Repeat on each term. Finally expand each terminal flattening into its rank-one terms. This proof does not multiply the ranks from all the earlier steps.

## The exact Euclidean exponent

Assume the [Euclidean tensor geometry preprint, especially Corollary 6.2](https://github.com/openai/math/blob/main/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/paper.pdf). Uniformly for $1\le a_j\le N$ and fixed $k$,

$$\boxed{\log_N P_k(a_1,\ldots,a_k)
=\sqrt{\sum_j(\log_N a_j)^2}+o(1).}$$

For the upper bound, take a subsequence along which each $\log_N a_j$ converges to $\alpha_j$. The two-wire theorem gives $\log_N M(p,q)\to\sqrt{u^2+v^2}$ whenever $\log_N p\to u$ and $\log_N q\to v$ for finite positive $u,v$. Indeed monotonicity sandwiches the dimensions between those from the theorem at scales $(1\pm\epsilon)\log_2 N$, rounded to integers. If one limiting width vanishes, use $P_2\le 2M$, $M\le pq$, and $P_2(p,1)=p$ by matrix rank, with the labels interchangeable. Iteration yields $\log_N b_j\to\sqrt{\sum_{i\le j}\alpha_i^2}$. The fixed count of orientations costs $o(1)$ in the exponent.

For the matching lower bound, the orthogonal direction argument of [Lemma A.1 on restricted partition rank](https://hexagonmath.org/pdf/2611.01470v1#page=5) assigns the signed vector $(\pm\alpha_1,\ldots,\pm\alpha_k)$ to every permitted cut. All have the same norm. The proof applies to the actual wires of widths $N^{\alpha_j+o(1)}$ as explained in the preceding weighted comparison. Compactness gives uniformity because any sequence of exceptional tuples would admit such a convergent subsequence.

For three equal-size pairs this gives $\sqrt3$, improving the earlier one-sided bound. Restricting which orientations may appear can invalidate the upper construction.

**Weighted consequence.** In the earlier recursion replace each terminal full-box cost by the norm of the vector of base-$N$ logarithms of its label sizes. Assign empty supports $-\infty$. Denote the output by $E$. Maxima and order statistics commute with logarithms and preserve uniform additive error. Hence for nonempty masks with product of conditional flattening ranks $R=N^{o(1)}$, the finite comparison gives $\log_N C(W)=E+o(1)$. In particular, support size $N^{k-o(1)}$ and this rank hypothesis force exponent $\sqrt k$. The recursion computes the limiting score from support without querying any tensor rank oracle.

## An exact threshold for succinct input

The input is a Boolean circuit $f$ on an even number $m\ge2$ of explicit input bits. Keep $k$ fixed. For repetition count $t$, use $N=2^{mt}$ labels in each pair. The weight is one precisely when **every** consecutive $m$-bit block of the first label satisfies $f$. The remaining labels are unrestricted. Define

$$\gamma(f)=\lim_{t\to\infty}\log_N\max(1,C(W_t)).$$

**Decision theorem, conditional on the same geometric result.** The language $\gamma(f)>\sqrt{k-3/4}$ is PP-complete under polynomial-time many-one reductions.

If $s$ assignments satisfy $f$ and $s>0$, the support is one box of sizes $(s^t,N,\ldots,N)$. Selecting the active labels and reversing by zero padding preserve the cost in both directions. Therefore

$$\gamma(f)=\sqrt{k-1+(\log_2 s/m)^2}.$$

For $s=0$ the exponent is zero. Thus the strict decision is exactly $s>2^{m/2}$. For membership in PP, toss one selector bit and $m$ uniform input bits. On one branch accept according to $f$, on the other accept the first $2^m-2^{m/2}$ strings in binary order. The acceptance probability exceeds half exactly at the desired threshold.

For hardness, start from [strict MAJSAT](https://www.tcs.hut.fi/Studies/T-79.5103/2007AUT/lectures/ch11.pdf#page=4) on $n\ge2$ bits. Append $n-2$ fresh bits forced to zero. Then $m=2n-2$, the satisfying count is unchanged, and $2^{m/2}=2^{n-1}$. The construction has polynomial size. Small arities can be padded with ignored variables before the reduction.

For $k=3$ the threshold is the rational number $3/2$. The input model matters. Difficulty here comes from counting the accepted labels in the circuit description. This does not prove hardness for an explicitly listed array, for a constant-gap approximation, or for computing one finite tensor rank.

**Prior work.** The [two-wire exposition](https://lowrank.github.io/latent-seminar/2026-Fall/on-Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors) and [restricted partition rank paper](https://hexagonmath.org/2611.01470v1) provide the ingredients above. Recursive fusion is a direct consequence of the common-rank formulation. A targeted search did not establish priority for the resulting multi-pair formula or decision language.
