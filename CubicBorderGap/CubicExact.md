# A single extra coordinate gives an exact border-rank formula

For a symmetric complex $m\times m$ matrix $Q$, $m\ge1$, let

$$
 b(Q)=\min_{S\subseteq[m],\ D\ {\rm diagonal}}
 \big(m-|S|+\operatorname{rank}(Q_{SS}-D)\big).
$$

The [free-diagonal proof](CubicDiagonal.md) gave two units of slack in relating this number to a symmetric tensor. They can both be removed by one specified monomial.

**Theorem.** Let $G_Q$ denote the symmetric tensor of the homogeneous cubic

$$
 \sum_{i=1}^m x_i^3+3z\,x^\top Qx+3z^2 w .
$$

Then ordinary border rank, symmetric border rank, ordinary border cactus rank and symmetric border cactus rank over $\mathbb C$ all equal

$$
 m+2+b(Q).
$$

In particular for the adjacency matrix of a simple graph the entire array is symmetric and binary. The result gives exact equality of the thresholds on all these inputs, including the negative cases of the hardness construction.

### Upper bound

Repeat the upper bound in [the complete cubic proof](CubicDiagonal.md). When a diagonal $D$ makes $Q-D$ have rank $b$, subtract $\sum_i(x_i+D_{ii}z)^3$. The only change in the remaining cubic is that the linear form multiplying $3z^2$ has gained the summand $w$. That linear form was arbitrary in the second-order degeneration, so $b+2$ limiting cubes still suffice for the remainder. The same Schur complement limit as there treats deleted indices. This gives symmetric border rank at most $m+2+b(Q)$.

### Lower bound

Use the common-subspace identities (2.5) and (2.6) of [Ganz, Theorem 2.3](https://hexagonmath.org/pdf/2612.02657v1#page=10). The contraction by $(y,t,s)$, keeping the rows indexed by the $x_i$ and by $z$ and all columns, is

$$
 \begin{pmatrix}
 \operatorname{diag}(y)+tQ & Qy & 0\\
 y^\top Q & s & t
 \end{pmatrix}.
$$

Keep the first $m$ columns as the leading block. Use $u=(\mathbf 1,0,0)$, $q=Q\mathbf1$. After subtracting $q^\top$ times the top rows from the bottom, write

$$
 M=\operatorname{diag}(y)+tQ,\quad
 N=(Qy,\ 0),\quad
 r=y^\top Q-q^\top M,\quad
 v=(s-q^\top Q y,\ t).
$$

If the border cactus rank is $m+k$, the common-subspace theorem gives a subspace $L$ of codimension at most $k$ in the entire $(m+2)$-dimensional contraction space, on which

$$
 r(a)M(b)=r(b)M(a),\qquad v(a)=r(a)N(u)\quad(a,b\in L).
$$

For ordinary border rank the extra identity follows directly from the proof in [the complete cubic note](CubicDiagonal.md). Write the extra columns as $P D(a) C'$ and $p D(a) C'$ after normalization. On the common kernel one has $pD(a)=pD(a)CP=r(a)P$, so $pD(a)C'=r(a)N(u)$. Both identities pass to limits. The unused row can be omitted, or the argument applied to the indicated rows of a simultaneous multiplication representation.

Since $N(u)=(q,0)$, the extra identity forces $t=0$ and then determines $s=q^\top Q y+r(a)q$ from $y$. Thus projection to $y$ is injective on $L$. There the first identity gives

$$
 (Qy)_i y'_i=(Qy')_i y_i
$$

for every coordinate. As in the free-diagonal proof, the support of the projected subspace gives $b(Q)\le m-\dim L$. Therefore $k\ge b(Q)+2$. Squeezing all four ranks between ordinary border cactus rank and symmetric border rank proves the theorem.

### Consequences

For real symmetric $Q$ the identical proof with real decompositions and signed weights gives real Euclidean symmetric and ordinary border ranks $m+2+b_{\mathbb R}(Q)$, where the minimum uses real diagonals. The ordinary border lower bound uses compact real Grassmannians.

The formula is additive with one shared pair of distinguished variables. Namely $G_{Q_1\oplus Q_2}$ has symmetric border rank $\underline R_{\rm sym}(G_{Q_1})+\underline R_{\rm sym}(G_{Q_2})-2$. This uses the exact matrix formula and makes no additivity assumption on disjoint tensor sums. In the subset sum reduction of [the free-diagonal proof](CubicDiagonal.md), one copy now suffices for the exact decision reduction. In [the binary gap](CubicGap.md), adding the single monomial preserves the same affirmative threshold. Projecting away $w$ preserves the negative lower bound, including the [relative robustness](CubicRobust.md) after shrinking the fixed radius by a constant to allow for the three extra entries.
