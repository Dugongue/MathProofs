# Restrictions, networks and slice decompositions

See the [guide](README.md) for $R$ and spectral points. Write $U\preceq T$ if linear maps on the three factors take $T$ to $U$. The three local dimensions $d_i$ are the flattening ranks. For a slice decomposition let $r_i$ count the summands singled out in direction $i$.

## 9. Rank-preserving restrictions resistant to every further power compression

**Theorem.** For each nonzero $T$ and each spectral point $F$ there exist $k_j\to\infty$ and nonzero $V_j\preceq T^{\boxtimes k_j}$ with $F(V_j)^{1/k_j}\to F(T)$ such that for some $\epsilon_j\to0$, for **every** $m\ge1$ and every slice decomposition of $V_j^{\boxtimes m}$,

$$
\max_i\frac{r_i}{d_i(V_j)^m}\ge\exp(-\epsilon_j k_jm).
$$

Choosing a maximizing point preserves the asymptotic rank exponent. Thus one sequence suffices for all subsequent powers, even with decompositions chosen after the restrictions.

**Proof.** Consider all limits along $k\to\infty$ of

$$
k^{-1}(\log d_1(V),\log d_2(V),\log d_3(V),\log F(V))
$$

for nonzero restrictions of $T^{\boxtimes k}$. This is a compact set by boundedness and the intersection of the closed tails. In the nonempty fiber at last coordinate $\log F(T)$ minimize the sum of the first three coordinates. Take a sequence realizing that minimum.

If the conclusion fails there are a fixed $\epsilon>0$, a subsequence and powers $m_j$ with all counts below the indicated thresholds. Compress to local supports and project the singled-out vectors there if needed. Choose projections $P_i$ onto their spans and write $Q_i=1-P_i$. The tensor is the sum of its three images under

$$
P_1\otimes I\otimes I,\quad Q_1\otimes P_2\otimes I,\quad
Q_1\otimes Q_2\otimes P_3
$$

because the all-complement image vanishes. Each is a restriction. By spectral subadditivity one has value at least $F(V_j)^{m_j}/3$. Its local dimensions do not increase and one drops by a factor at least $\exp(\epsilon k_jm_j)$. Normalize by $k_jm_j$ and pass to a convergent subsequence. The last coordinate is unchanged and the sum drops by at least $\epsilon$, a contradiction. The stated sequence of errors follows by taking the supremum of the required nonnegative losses at each $j$. $\square$

## 10. Exact weighted slice costs for arbitrary mixed powers

A support is **tight** here if integer labels on each of its three alphabets are injective within that alphabet and sum to zero on each supporting triple. Call a block balanced if a probability distribution on its support has uniform marginals in the three alphabets. All alphabets are finite.

**Theorem.** For a direct sum of tight balanced blocks indexed by $a$ with dimensions $d_{ai}$, the minimum of $\sum_i c_i r_i$ for any positive costs is exactly $\sum_a\min_i c_i d_{ai}$. For products of such sums, use all words of blocks, multiplying dimensions positionwise. In particular, for $T=\bigoplus_a T_a$,

$$
\mathrm{sr}(T^{\boxtimes k})
=\sum_{\sum m_a=k}\binom{k}{(m_a)_a}
\min_i\prod_a d_{ai}^{m_a}.
$$

**Proof.** For products choose widely separated positional scales for the labels to keep injectivity, and use the product distribution. For direct sums add block offsets proportional to $(1,1,-2)$ at a scale larger than all label differences. The whole support remains tight.

Take the annihilators of the spans of singled-out vectors in any decomposition. Their triple product annihilates the tensor. Choose echelon bases with first nonzero entries as pivots in increasing label order. A supporting triple of pivots would give a nonzero evaluation on the corresponding covectors, since any other contributing triple would have larger label sum. Thus the excluded coordinates cover the support. If $b_{ai}$ counts excluded coordinates of block $a$ in direction $i$, the union bound with its balanced law gives $\sum_i b_{ai}/d_{ai}\ge1$. Therefore its excluded coordinates cost at least $\min_i c_i d_{ai}$. Since $\sum_a b_{ai}\le r_i$, summing proves the lower bound. Expand each block in a cheapest direction to get equality. $\square$

**Mixed growth law.** Suppose sums $T_b$ occur $k_b$ times, $\sum k_b=k$ and $k_b/k\to\lambda_b$. With costs $c_i=\exp(k u_i)$ the limiting logarithmic cost per position equals

$$
\max_{(p_b)}\left[\sum_b\lambda_b H(p_b)
+\min_i\left(u_i+\sum_b\lambda_b\sum_a p_{ba}\log d_{bai}\right)\right].
$$

Here $p_b$ ranges over probability distributions on the blocks of $T_b$ and $H(p)=-\sum p_a\log p_a$. Indeed word counts at fixed types have logarithms $\sum_b k_b H(p_b)+O(\log(k+1))$ by factorial bounds for fixed alphabets. There are only polynomially many types. Approximate a maximizing tuple by types in each positive-frequency family. Zero-frequency families affect the normalized cost by $o(1)$.

## 11. Exact conversion between three-party equality networks

Let $E_{ij}(q)$ be the identity tensor of size $q$ between sites $i,j$, with a scalar at the third. A network is a grouped product of the three edge tensors. Write $x_i$ for the base-two logarithm of its local dimension. For nontrivial target $B$ define $\operatorname{rate}(A,B)$ as the supremum of $m/k$ for which $B^{\boxtimes m}\preceq A^{\boxtimes k}$, allowing zero copies.

**Theorem.** For networks with log dimensions $x,y$,

$$
\operatorname{rate}(A,B)=\min_{i:y_i>0} x_i/y_i.
$$



**Proof.** Flattenings give necessity. For a positive rate strictly below the bound and large source power $k$, round each source edge's total log size down to binary units and each target edge's total up, using the desired integer number of target copies. Restricting an identity to fewer coordinates is exact. The three vertex inequalities survive because every positive target degree has linear slack and the others cost zero.

At most one edge can be deficient, since two would share a vertex. If edge $12$ needs $b$ more binary units, the vertex inequalities at 1 and 2 give at least $b$ spare units on each of $13$ and $23$. Pair them and at vertex 3 contract the two indices by the equality functional. This makes the missing $12$ units. Discard the rest by restricting to single entries. $\square$

## 12. A polytope order for direct sums of networks without extra labels

A nonnegative triple satisfying the triangle inequalities specifies edge capacities $c_{ij}=(x_i+x_j-x_l)/2$. At scale $L$ put $\lfloor Lc_{ij}\rfloor$ binary units on each edge to form $N_L(x)$. For a nonempty finite set $X$ of such triples put

$$
B_L(X)=\bigoplus_{x\in X}N_L(x),\qquad
K_X=\{z\ge0:z\le x\text{ coordinatewise for some }x\in\operatorname{conv}(X)\}.
$$

**Theorem.** Suppose each site has positive capacity in some member of $X$, and $Y$ contains a nonzero triple. Then

$$
\lim_{L\to\infty}\operatorname{rate}(B_L(X),B_L(Y))
=\sup\{r:rK_Y\subseteq K_X\}.
$$

**Upper bound.** Every network is tight and balanced. Give each edge digit opposite weights at its endpoints with separate positional places and use independent uniform digits. For a conversion from $k$ copies to $m$ copies, restrict the target to the word consisting of $m$ copies of one $y\in Y$. The source expands into $|X|^k$ network words. Write $z$ for the mean source vector in a word and $r=m/k$. Its mode dimensions are at most $2^{kLz_i}$, while the target's are at least $2^{m(Ly_i-2)}$.

If every word had some coordinate with $ry_i-z_i>(2r+\log_2|X|+1)/L$, expand the word in that direction and apply the conversion maps. The resulting decomposition of the target would have $\sum_i r_i/d_i<1$, impossible by the covering argument of Theorem 10. Thus for each $y$ some $z\in\operatorname{conv}(X)$ dominates $ry$ up to this vanishing error. Rates are bounded uniformly for large $L$ by a positive target flattening. Taking limits and using convexity and downward closure proves the upper bound.

**Lower bound.** Fix $0<r<r'$ with $r'K_Y\subseteq K_X$. There is $x_0\in\operatorname{conv}(X)$ positive in all coordinates. Mixing the dominator of $r'y$ with $x_0$ in proportions $r/r'$ and $1-r/r'$ gives uniform positive slack above $ry$ for every $y\in\operatorname{conv}(Y)$.

Reserve a small fixed fraction of the $k$ source copies, small enough that this slack survives. These copies supply a diagonal tensor with at least $|Y|^m$ labels for $m=\lfloor rk\rfloor$. Indeed the union of available edges is connected on three sites. Choose two incident positive edges spanning the sites. A pair of source copies restricted to the corresponding blocks supplies at least $\lfloor cL\rfloor$ binary units on each edge for some fixed $c>0$. At the shared site map a pair of basis labels to their common label if equal and to zero otherwise, producing that many binary diagonal units. Thus for large $L,k$ the reserved fraction suffices.

Use one diagonal label per target word. For that word choose the dominating source mixture for its mean vector, and round its frequencies to integer counts among the unreserved copies. The errors in normalized dimensions are $O(1/k+1/L)$ and are absorbed by the uniform slack. The integer routing argument of Theorem 11 supplies that target word. The diagonal labels make the restrictions independent on each summand, so their direct sum gives the full target power. Let $r$ approach the supremum. $\square$

## 13. Uniform cancellation of arbitrary catalysts at the unit threshold

**Theorem.** Under the hypotheses of Theorem 12 let $C_L$ be any nonzero tensors with local dimensions bounded by $2^{O(L)}$. No network, symmetry or support condition is imposed on them. Then

$$
\liminf_L\operatorname{rate}(B_L(X)\boxtimes C_L,B_L(Y)\boxtimes C_L)\ge1
\quad\Longleftrightarrow\quad K_Y\subseteq K_X .
$$

More precisely, write $A=B_L(X)$ and $B=B_L(Y)$. There is a constant $b$ independent of large $L$ such that any catalytic rate witnessed by $m$ output copies from $k$ inputs yields

$$
\operatorname{rate}(A,B)\ge
\frac{m}{k+b\max(k-m,0)}.
$$

**Proof.** Two source copies supply a diagonal tensor with $2^{\lfloor cL\rfloor}$ labels for fixed $c>0$, by the connected-edge construction of Theorem 12. The ordinary rank of the catalyst is at most the product of its first two local dimensions by basis expansion. A diagonal of size equal to this rank supplies the catalyst by restriction. Consequently $b$ source copies suffice for one catalyst with $b$ uniform in $L$.

Run the given conversion $t$ times. Supply the first $k$ catalyst copies using $bk$ extra sources. Between rounds retain the catalyst output, replenishing at most $\max(k-m,0)$ missing copies and discarding any excess. This is a composition of restrictions, with total source cost at most $tk+bk+(t-1)b\max(k-m,0)$ for $tm$ targets. Let $t$ grow to get the estimate. Taking rates approaching the unit threshold from below, or truncating larger rates to one, gives necessity by Theorem 12. For sufficiency simply carry the catalyst along unchanged and discard excess copies. $\square$
