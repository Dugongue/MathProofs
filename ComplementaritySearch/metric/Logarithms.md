# Even the logarithm of the handicap is hard to approximate

## 1. Question and approximation conventions

[Ma, Végh and Vladu, Theorem 1.4 and p. 5](https://arxiv.org/pdf/2611.07815#page=5) reduce Max-Cut approximation to ordinary handicap approximation on upper triangular matrices and ask whether even the logarithm is hard to approximate. Use the [companion note's notation](Proof.md). Write
$$
 L(M)=\log_2(2+\widehat\kappa(M))=\log_2((7+H(M))/4),
 \qquad L^*(M)=\log_2((7+H^*(M))/4).
$$
We give two hardness results for dimension $N$. We specify both conventions since a factor $f$ in both directions can lose a factor $f^2$ between two cases.

1. On the unweighted subcubic P-matrices of the companion construction, both quantities are NP-hard to estimate within a one-sided factor $cN/\log_2 N$, or a two-sided factor $\sqrt{cN/\log_2 N}$, for a sufficiently small constant $c>0$.
2. Even on rational **upper triangular** matrices with unit diagonal, ordinary $L$ is NP-hard to estimate within a one-sided factor $N^{1-\delta}$, or a two-sided factor $N^{(1-\delta)/2}$, for each fixed $0<\delta<1$. Entries have absolute value at most one and $O(\log N)$ bits. The strongly connected component formula in the companion note gives $L^*=1$ on triangular matrices, so the distinction matters.

One-sided means an estimate in $[L/f,L]$ or one in $[L,fL]$, with the direction specified. Two-sided means any estimate in $[L/f,fL]$. Use the identical definitions for the optimized quantity. The first result follows immediately from the polynomial versus exponential gap of [§4](Proof.md). The low logarithm is at most $C\log_2 N$ and the high one at least $c_0 N$ for fixed positive constants. These separated bounds suffice, for example by comparing a two-sided estimate with a threshold proportional to $\sqrt{N\log_2 N}$ between the resulting ranges. In this graph class $L=O(N)$ always, since integer principal determinants are positive and the row norms are bounded. Hadamard's inequality on cofactors and §4 give that upper bound.

## 2. A triangular product construction

For the second result take an unweighted simple graph with $v$ vertices and $e$ edges and ask whether its maximum cut is at least $k$, using $2\le k\le e$. This restriction discards only trivial cases of [Simple Max Cut](https://www.sciencedirect.com/science/article/pii/0304397576900591). Set $s=v+e+2$, $a=k-1$. Build a unit lower triangular system of homogeneous equations, then reverse the ordering for upper triangular form. Simultaneous permutations preserve all ratios.

Use one initial variable $t_0$. Each stage with input $t$ has new variables
$$
 y_i=t\quad(i\in V),\qquad
 u_{ij}=y_i-y_j\quad((i,j)\text{ either orientation of an edge}),\qquad
 t'=\frac1a\sum_{ij} u_{ij}.
$$
Here both orientations have separate variables. These are ordinary linear rows with the left side minus the right side. After $r$ stages append one row $b-t_r$. The first row is $t_0$. Thus $N=2+r(v+2e+1)$.

For any principal restriction, omitted variables contribute zero. With homogeneous internal rows, the stage gain from $t$ to $t'$ is the signed difference of the numbers of retained crossing arcs in the two directions divided by $a$, or zero if the output is omitted. The cut consists of the retained $y_i$ versus the omitted ones. Hence the absolute gain is at most the maximum cut divided by $a$. Equality with positive gain is attained by keeping just the forward crossing arcs of an optimal cut and its source side. This uses one copy of a cut vertex value shared across all its incidences.

On a NO instance every such gain has magnitude at most one. Even under arbitrary restrictions, a right-hand side bounded by one in absolute value contributes at most one of error per $y_i$ and three per $u_{ij}$ relative to the homogeneous response with the input held fixed. Thus the stage adds at most $1+6e/a$ to the absolute bound on its input. Starting at $\vert t_0\vert\le1$, all variables, including $b$, are polynomially bounded in $N$. All principal inverses consequently have polynomial maximum row sum. As the full matrix also has polynomial row norm, the interpolation bound of [§4](Proof.md) gives $H\le\operatorname{poly}(N)$.

On a YES instance take $t_0=1$ and realize the same optimal forward cut in each stage. Set omitted variables to zero in the **full** matrix and solve the retained homogeneous rows. Then $t_r\ge(1+1/a)^r$ and choose $b=t_r/2$. Only the source and last row have nonzero products, respectively $1$ and $-t_r^2/4$. Thus
$$
 H\ge(1+1/a)^{2r}/4,\qquad L\ge 2r/a-4,
$$
using $(1+1/a)^a\ge2$. Take $r=s^p$ for any fixed integer $p$ with $(p+1)\delta>2$. The low case has $L=O(\log s)$, while the high case has $L=\Omega(s^{p-1})$. Since $N=O(s^{p+1})$, their ratio exceeds $N^{1-\delta}$ by a polynomial factor for large $s$. Comparing estimates separates the two cases in polynomial time. One may shrink $\delta$ to a positive rational for explicit thresholds. This proves the second result.

The argument uses only ordinary Max-Cut decision hardness. Both matrix classes here admit efficient solution of the corresponding complementarity systems. The log hardness concerns the global estimate over vectors, including directions irrelevant to any particular input right-hand side.
