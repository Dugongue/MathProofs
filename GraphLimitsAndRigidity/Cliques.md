# A strict CAT(0) gap for two disjoint cliques

Justin Bronder's [Open Problem 6.3](https://hexagonmath.org/pdf/2612.13359v1#page=16) asks whether the unrestricted CAT(0) constant of $K_4\sqcup K_3$ is strictly below $25/4$ and whether the cone construction gives its exact value. We answer the first question affirmatively. The exact value remains undetermined here.

## Theorem

Let $A$ and $B$ be disjoint sets of sizes four and three. For a pseudometric $d$ on their union write $D$ for its matrix and set

$$
Z(D)=2\max_{p\in\Delta}p^\top Dp,\qquad
F(D)=\sum_{\{i,j\}\subset A}d_{ij}+\sum_{\{y,z\}\subset B}d_{yz},
$$

where $\Delta$ is the probability simplex on the seven labels and each sum runs over unordered pairs of distinct labels. Assume $Z(D)\le 1$.

Among Ptolemaic pseudometrics the unique maximizer of $F$ has distances $2/3$ within $A$, $3/4$ within $B$ and $1/2$ between the two sets. Its value is $25/4$. Among configurations in arbitrary CAT(0) spaces, even the supremum is strictly smaller.

The Ptolemaic value and the symmetric example appear in [Bronder, Theorem 3.1](https://hexagonmath.org/pdf/2612.13359v1). The point here is to force symmetry at equality without averaging the metric.

## Equality forces the cross distances

Testing the uniform probabilities on $A$ and $B$ separately gives upper bounds $4$ and $9/4$ for the two sums. Suppose both hold with equality. At either maximizing probability $p$, moving toward a point mass at any label $v$ gives

$$
(Dp)_v\le p^\top Dp=1/2.
$$

Equality holds on the support of $p$ because the $p$-weighted average is $1/2$. Thus each row sum within $A$ equals $2$, and each within $B$ equals $3/2$. The three distances within $B$ must all equal $3/4$. Write $m_{iy}=d_{iy}$ for $i\in A$ and $y\in B$. The same first variation gives

$$
\sum_{y\in B}m_{iy}\le 3/2,\qquad
\sum_{i\in A}m_{iy}\le 2.
$$

Every distance is at most one by the test with equal mass on its two endpoints.

Fix $i\in A$ and distinct $y,z\in B$. Sum Ptolemy's inequality over $j\in A$ different from $i$. We obtain

$$
\begin{aligned}
3/2
&=\tfrac34\sum_{j\ne i}d_{ij}\\
&\le \sum_{j\ne i}(m_{iy}m_{jz}+m_{iz}m_{jy})\\
&\le 2(m_{iy}+m_{iz}-m_{iy}m_{iz}).
\end{aligned}
$$

For the three numbers $q_y=1-m_{iy}$ this says $q_yq_z\le 1/4$ for distinct indices. Their sum is at least $3/2$. Their maximum $M$ therefore belongs to $[1/2,1]$, and the other two numbers are each at most $1/(4M)$. Consequently

$$
3/2\le\sum_y q_y\le M+\frac1{2M}\le 3/2,
$$

where the last inequality follows from $(2M-1)(M-1)\le 0$. Equality throughout leaves only two possible rows of $m$, up to permutation,

$$
(1/2,1/2,1/2)\qquad\text{and}\qquad(0,3/4,3/4).
$$

All row sums equal $3/2$, so all column sums equal $2$. If $k$ rows are of the second kind and $n_y$ of these have their zero in column $y$, then

$$
2=(4-k)/2+3(k-n_y)/4,
$$

hence $k=3n_y$ for every $y$. If $k>0$, necessarily $k=3$, with one zero per column. Each of these three labels in $A$ is at zero distance from a label in $B$ and has the same distances as that label by the triangle inequality. The fourth label in $A$ is then at distance $1/2$ from each of the other three. This contradicts its row sum of $2$ within $A$.

Thus every cross distance equals $1/2$. Ptolemy now gives $(3/4)d_{ij}\le 1/2$ for every pair in $A$. The row sums force $d_{ij}=2/3$ for all such pairs.

## Attainment and strict separation

The displayed distances define a metric. For Ptolemy on four distinct labels, the only case with unequal opposite products is a split of two labels on each side. The products are $1/2,1/4,1/4$, as required. For any probability with masses $s$ on $A$ and $1-s$ on $B$, the within-set contributions are maximal when each mass is spread uniformly, by the sum-of-squares inequality. Hence

$$
2p^\top Dp\le s^2+(1-s)^2+2s(1-s)=1.
$$

This proves attainment.

Every CAT(0) configuration satisfies both Ptolemy and the squared quadrilateral inequality used in [Bronder, Section 2 and Theorem 3.4](https://hexagonmath.org/pdf/2612.13359v1). For the latter, apply the CAT(0) midpoint bound to the distances from $y,z$ to the midpoint of $i,j$, then use the triangle inequality and $(u+v)^2\le 2(u^2+v^2)$. This gives

$$
d_{ij}^2+d_{yz}^2\le m_{iy}^2+m_{iz}^2+m_{jy}^2+m_{jz}^2.
$$

At the unique Ptolemaic maximizer the left side is $145/144$ and the right side is $1$.

The pseudometrics with $Z(D)\le 1$ satisfying both four-point inequalities form a closed subset of $[0,1]^{21}$. On this compact set $F$ attains a maximum, which must be strictly below $25/4$ by the uniqueness just proved. This bounds all CAT(0) configurations uniformly and proves

$$
\kappa_{\mathrm{CAT}(0)}(K_4\sqcup K_3)<25/4.
$$
