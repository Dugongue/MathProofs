# Avoiding nonlinear images of finite grids in a single null sequence

We give a sufficient condition for the **analytic** Erdős similarity problem of [Burgin and Yip, Question 1.2](https://arxiv.org/pdf/2611.19824). It applies even to some rationally independent sequences for which the logarithmic spacing cost of every large finite subset grows faster than its cardinality. The condition uses two directions of variation inside individual finite pieces. The pieces need not agree from one scale to the next.

## 1. A uniform principle for changing scales

For a finite real set $P$ with at least two points write $\delta(P)$ for its minimum pairwise distance. Write $m$ for Lebesgue measure.

**Lemma.** Fix a sequence of pairs of finite real sets $(P_n,Q_n)$ with both cardinalities tending to infinity, and positive numbers $l_n,r_n$. Put
$$
 d_n=\min(l_n\delta(P_n),r_n\delta(Q_n)).
$$
For any $\eta>0$ there is a compact $E\subset[0,1]$ with $m(E)>1-\eta$ with the following property. For every sequence of arrays
$$
 z^{(n)}_{ij}=a_n+s_n l_n p_i+t_n r_n q_j+e^{(n)}_{ij},
 \qquad (p_i,q_j)\in P_n\times Q_n,
$$
with $|s_n|,|t_n|$ bounded above and bounded away from zero and
$\max_{ij}|e^{(n)}_{ij}|/d_n\to0$, infinitely many of the arrays have at least one entry outside $E$.

**Proof.** Fix an integer $M\ge2$ and any desired minimum index $L$. Cover $[1/M,M]$ by finitely many dyadic bands $[2^a,2^{a+1}]$. For each pair of bands apply [the finite deletion theorem](FiniteGrids.md) (Theorem 3) to
$$
 2^a l_n P_n,\qquad 2^b r_n Q_n .
$$
Choose a common index $n\ge L$ large enough for the desired arbitrarily small total deletion budget over these pairs. The remaining absolute coefficients lie between one and two. Each scaled separation is at least $d_n/(2M)$, so errors of size at most $d_n/(200M)$ are allowed. For each pair $(M,L)$ use a positive budget, the sum of all budgets being less than $\eta$. Take a compact subset of the common complement of measure greater than $1-\eta$ by inner regularity. For any given sequence, fix $M$ large enough to cover both coefficients eventually. Every sufficiently late $L$ now supplies a forbidden array at some $n\ge L$. $\square$

## 2. All finite orders of contact

Let $A\subset(0,\infty)$ accumulate at zero. Suppose there are sequences $b_n\downarrow0$, $P_n,Q_n$ as in the lemma and points
$$
 x_{ij}^{(n)}=b_n+p_i+q_j+h^{(n)}_{ij}\in A.
$$
Write $\delta_n=\min(\delta(P_n),\delta(Q_n))$, $H_n=\max_{ij}|h^{(n)}_{ij}|$ and $D_n=\max_{ij}|p_i+q_j|$. Assume
$$
 H_n=o(\delta_n),\qquad D_n^2=o(b_n\delta_n).
 \tag{1}
$$

**Theorem.** For each $\eta>0$ there is one compact $E\subset[0,1]$ with $m(E)>1-\eta$ which contains no image of any tail of $A$ under **any** nonconstant real analytic germ at zero. The same holds for every smooth germ having a nonzero derivative of some positive finite order there.

**Proof.** Since $\delta_n\le 2D_n$, we have $D_n=o(b_n)$ and $H_n=o(D_n)$. All entries therefore tend to zero uniformly. Suppose the first nonzero derivative of positive order is of order $k$. On $[b_n/2,2b_n]$ we have
$$
 f'(b_n)/b_n^{k-1}\to f^{(k)}(0)/(k-1)!\ne0,
 \qquad |f''|\le C_f b_n^{k-2}.
$$
For $k=1$ the latter bound is deliberately loose. Taylor expansion gives
$$
 f(x^{(n)}_{ij})=f(b_n)+f'(b_n)(p_i+q_j)
    +O_f(b_n^{k-1} H_n+b_n^{k-2}D_n^2).
$$
The error is $o(b_n^{k-1}\delta_n)$. Apply the lemma with $l_n=r_n=b_n^{k-1}$, taking the intersection for all $k\ge1$ with a summable budget of total less than $\eta$. This gives a point outside $E$ in arbitrarily late blocks for every germ. $\square$

There is a separate bivariate consequence. Let $P_n\subset X$ and $Q_n\subset Y$ have cardinalities tending to infinity, where $X,Y\subset\mathbb R$ both accumulate at zero. Suppose $R_n=\max_{p\in P_n,q\in Q_n}(|p|+|q|)\to0$ and for a fixed nondecreasing modulus $\omega$ tending to zero at zero,
$$
 R_n\omega(R_n)=o(\delta_n).
$$
Then one compact set of measure greater than $1-\eta$ in $[0,1]$ avoids every full image $F(X\times Y)$, even on tails, whenever $F$ is $C^1$ near $(0,0)$ with both partial derivatives nonzero there and
$$
 \|\nabla F(x,y)-\nabla F(0,0)\|\le C_F\omega(|x|+|y|).
$$
Indeed integrating the first derivatives along each radial segment gives error at most $C_FR_n\omega(R_n)$ from the affine approximation. Use the lemma with $l_n=r_n=1$. This covers mixed terms such as $xy$ for $\omega(r)=r$, with arbitrary coefficients.

In (1), instead take exact sums $X+Y$ containing the indicated grids with $H_n=0$. This gives simultaneous avoidance of nonconstant polynomial images of those **two** summands, of every degree. It asks for clustering at scales specified by (1). For example one can split the blocks below as $(b_n+P_n)+Q_n$ before perturbation and take unions in each factor. This argument makes no assertion for two completely arbitrary summands under nonlinear maps.

## 3. A sequence with exceptionally small relative gaps

For $n\ge2$ put
$$
 b_n=\exp(-n^{10}),\qquad \rho_n=\exp(-n^5),\qquad
 P_n=\{b_n^2\rho_n^i:1\le i\le n\},\qquad
 Q_n=\{b_n^2\rho_n^{n+j}:1\le j\le n\}.
$$
Choose the errors of absolute value less than $b_n^2\rho_n^{2n+2}$ so the entire sequence of entries is linearly independent over $\mathbb Q$. At each of countably many steps one need only avoid a countable rational span in an open interval. Each block is contained in $(b_n,2b_n)$ and these intervals are disjoint. Let $A$ be the union of the blocks enumerated in decreasing order. It has only zero as an accumulation point. We have $\delta_n\ge b_n^2\rho_n^{2n}$ and $D_n\le 2b_n^2\rho_n$, so (1) follows from $b_n\rho_n^{-2n}\to0$. The theorem applies. Linear independence excludes even a nontrivial exact two-by-two additive grid, since the two opposite-corner sums would be equal.

To compare with [Burgin and Yip, Theorem 1.4 and Remark 1.5](https://arxiv.org/pdf/2611.19824), take finite $B\subset A$ with $|B|\to\infty$. We claim
$$
 \frac{\log(\operatorname{diam}(B)/\delta(B))}{|B|}\to\infty.
$$
If $B$ lies in just block $n$, regard each point as specified by two nonzero digits among positions $1,\ldots,2n$. At the first digit where points of $B$ disagree, two points agree with one another, for $|B|\ge3$. Their distance is at most $4\rho_n$ times the diameter. Indeed, at a first disagreement in position $j$ a pair has distance between $\frac12 b_n^2\rho_n^j$ and $2b_n^2\rho_n^j$, by the geometric tail and the error bound. Use $|B|\le n^2$.

Otherwise let $n$ be the block index of the second smallest point. Then $|B|\le1+\sum_{k\le n}k^2$. If $B$ meets a block of index less than $n$, its diameter is at least $b_{n-1}/2$ and its minimum separation is at most $2b_n$. The logarithm of this ratio is bounded below by a positive constant times $n^9$ for large $n$. In the remaining case all but the smallest point lie in block $n$, and the smallest lies in a later block. The diameter is at least $b_n/2$ and the separation is at most $2b_n^2$. This proves the claim in every case. Thus the logarithmic gap hypothesis alone cannot account for this example.
