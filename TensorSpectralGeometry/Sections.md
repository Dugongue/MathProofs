# Compact sections, polynomial optimization and tensor walks

See the [guide](README.md) for spectral points, asymptotic rank $R$, and the separated binary blocks. Polynomial expressions in tensors use direct sum, grouped product and integer copy counts. Spectral points evaluate these operations as ordinary addition and multiplication.

## 16. Prescribing compact sections of joint spectra

**Theorem.** Every nonempty compact set $X\subset[0,1]^m$ is a limiting top section of normalized joint spectral evaluations. More precisely, there are symmetric binary concise tensors $U_n,T_{1,n},\ldots,T_{m,n}$ of common side, with scales $L_n\to\infty$, for which every limit of

$$
L_n^{-1}(F_n(U_n),F_n(T_{1,n}),\ldots,F_n(T_{m,n}))
$$

lies in $\{(t,tx):0\le t\le1,\ x\in X\}$, and each $(1,x)$ occurs as a limit. Here points may vary with $n$. No convexification of $X$ is needed.

**Proof.** Fix for one stage a finite net $x_1,\ldots,x_p$ of $X$. Use separated blocks $B_s$ of common side $\lceil b^\beta\rceil$, $\beta<1$, with ranks $r_s=b^{1+o(1)}$ as the base $b$ grows. Duplicate a sample if necessary. Take $L=\lceil(\log b)\max_s r_s\rceil$. Use multiplicities $\lfloor L/r_s\rfloor$ of block $s$ in $U$, and $\lfloor L x_{si}/r_s\rfloor$ in $T_i$. Equalize sides by direct sums with diagonal tensors on the unused coordinates. This changes normalized evaluations by $o(1)$ since the copy counts are $b^{o(1)}$ for this fixed stage. It also covers a zero column.

At any spectral point put $y_s=F(B_s)/r_s$. These numbers are at most one and their pairwise products are uniformly $o(1)$. Thus all but a largest are $o(1)$ and the displayed tuple differs uniformly by $o(1)$ from $y_h(1,x_h)$ for a largest index $h$. Conversely a maximizing point for $B_s$ gives $(1,x_s)$ up to $o(1)$. Take nets of mesh tending to zero, choosing the scale at each stage large enough that all errors tend to zero. Compactness gives the assertion. $\square$

## 17. Signed polynomial optimization by positive tensor expressions

**Theorem.** There is one sequence of tensor tuples for a compact $X\subset[0,1]^m$ such that for every polynomial $f$ with integer coefficients, of degree at most $d$ with $d\ge1$, some positive homogeneous tensor expression $P_f$ of degree $d$ and integer $C_f$ satisfy

$$
\lim_n R(P_f(T_n))/L_n^d-C_f=\max_{x\in X} f(x).
$$

Here $X$ is nonempty. The same tuple works for all degrees and signed coefficients. Rational coefficients are handled by clearing denominators.

**Proof.** Apply Theorem 16 to the compact graph $(x,1-x)$, keeping the leading coordinate $u$. Homogenize each monomial with $u$. A positive term is already usable. For a negative term $-c x_{i_1}\cdots x_{i_j}$, with $c>0$, use the identity

$$
1-\prod_{k=1}^j x_{i_k}
=\sum_{l=1}^j(1-x_{i_l})\prod_{k<l}x_{i_k}.
$$

Replace the term by $c$ times this positive expression, using the complementary variables and homogenizing to degree $d$. Count $c$ toward $C_f$, including for a negative constant where the empty sum is zero. Add $u^d$ and increase $C_f$ by one. The resulting polynomial equals $f+C_f$ on the top section, where it is positive. At a point of the limiting cone it is multiplied by $t^d$. The upper limit follows by taking convergent subsequences of maximizing evaluations, and the lower limit by realizing a top maximizer. $\square$

## 18. A finite uniform approximation for all degrees at once

**Theorem.** Given compact nonempty $X\subset[a,1]^m$, $a>0$, and $\epsilon>0$, a single finite tuple of symmetric binary concise tensors and scale $L$ satisfies

$$
e^{-\epsilon}\le
\frac{R(P(T))^{1/d}}{L(\max_X P)^{1/d}}
\le e^\epsilon
$$

for every nonzero homogeneous polynomial $P$ of arbitrary degree $d\ge1$ with nonnegative integer coefficients. Neither the number of monomials nor the coefficients enter the error.

**Proof.** The construction of Theorem 16 gives, with arbitrarily small additive error $\delta$, two uniform comparisons. Each spectral evaluation vector divided by $L$ is coordinatewise at most some $x\in X$ plus $\delta$. Each $x\in X$ is coordinatewise at most some evaluation vector divided by $L$ plus $\delta$. Choose $\delta<a(1-e^{-\epsilon})$. Then the first comparison is bounded by $e^\epsilon x$ and in the second the evaluation is at least $e^{-\epsilon}x$. Apply monotonicity and homogeneity before maximizing. $\square$

## 19. A switching law for tensor-valued transfer matrices

**Theorem.** Let $A_1,\ldots,A_b$ be square matrices of the same size with tensor entries, allowing zeros. For a length-$k$ word $w$ in the matrix labels let $W_w$ be the direct sum over all vertex paths of length $k$ of the grouped products of the corresponding entries in that label order. Then

$$
\lim_k\left(\max_{|w|=k} R(W_w)\right)^{1/k}
=\max_F \widehat\rho(F(A_1),\ldots,F(A_b)),
$$

where $\widehat\rho$ is the joint spectral radius. One spectral point evaluates every entry and every time step. For a single matrix this is its ordinary spectral radius maximized over points.

**Proof.** For a fixed evaluated tuple $M$ let $b_k(M)$ be the maximum entry-sum norm of a product of length $k$. This matrix norm is submultiplicative. Thus $b_k^{1/k}$ has limit $\inf_k b_k^{1/k}$, the joint spectral radius. It is upper semicontinuous as an infimum of continuous functions. The image of the spectrum on finitely many entries is compact, so the maximum exists. Spectral evaluation of a path sum is the entry sum of the evaluated product.

The lower limit follows by fixing a maximizing tuple. Let $r>0$ strictly exceed the maximum. For each tuple there is a length $j$ with $b_j<r^j$, valid on a neighborhood by continuity. A finite subcover bounds the possible lengths by some $J$. For a fixed tuple divide the word into blocks of its good length and one remainder. The remainder of length below $J$ costs at most a uniform constant times the corresponding power of $r$ by compactness. Hence $b_k\le C r^k$ uniformly. Decrease $r$ to the maximum. $\square$

**Uniform realization.** For any compact family of tuples with entries bounded above and bounded away from zero, Theorem 18 after rescaling approximates the family's largest joint spectral radius within a factor $e^{\pm\epsilon}$ after division by the common scale. Indeed each word's entry sum is one positive homogeneous polynomial of its length. Maximize over words and pass to roots and limits. The same finite tuple works for every horizon.

## 20. A constrained cycle law with prescribed transition frequencies

Let a finite directed graph have distinct labeled edges, allowing loops and parallel edges. Attach a nonzero tensor $T_e$ to each edge. A frequency vector $p$ on the edges is stationary if the incoming and outgoing masses at each vertex agree. Write $p_v$ for this common mass. Consider a nonempty compact set $C$ of stationary probability vectors on a strongly connected graph, all strictly positive on the edges. Take nonempty sets $C_k$ of stationary types with integral counts $kp_e$, converging to $C$ in Hausdorff distance along an unbounded sequence of lengths. Let $V_k$ be the direct sum over closed walks with distinguished starting position and frequency in $C_k$ of their grouped edge products.

**Theorem.** Along those lengths,

$$
\lim_k k^{-1}\log R(V_k)=
\max_{p\in C}\left[
-\sum_e p_e\log\frac{p_e}{p_{\mathrm{tail}(e)}}
+\max_F\sum_e p_e\log F(T_e)\right].
$$

**Proof.** For large $k$ all counts are positive by compactness. For each type put $n_e=kp_e,n_v=kp_v$. Order the multiset of outgoing edge labels at each vertex. With a specified starting vertex this determines the walk whenever it uses all edges. Thus the count is at most the number of vertices times $\prod_v n_v!/\prod_e n_e!$.

For a lower bound fix a root and a directed spanning tree pointing to it. At every nonroot vertex prescribe the tree edge as the last exit. This retains a fraction $\prod_{v\ne\mathrm{root}} n_{e(v)}/n_v$ of the lists, at least an inverse polynomial. Starting at the root and following successive list entries can stop only at the root by balance. If unused edges remained, the unused counts would still balance. A vertex with an unused exit would have its last tree exit unused, so its parent would also have an unused exit. This would reach the exhausted root, a contradiction. The edge sequence recovers all lists.

The logarithmic count equals $k$ times the displayed conditional entropy up to $O(\log k)$ uniformly by factorial bounds. At a spectral point every word of the type has the same value $\prod_e F(T_e)^{n_e}$. There are only polynomially many types, so taking the largest type loses $O(\log k)$ in the logarithm. Maximize over the common point and the type. The objective is continuous since evaluations lie in $[1,R(T_e)]$. Hausdorff convergence gives the limit. $\square$
