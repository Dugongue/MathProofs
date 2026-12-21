# Exact matching costs from unions of overlapping intervals

The four-port relation of [Kuo's graphical condensation](https://arxiv.org/abs/math/0304090) can be used even when the input gives only sets and there is no common multiplicity model. We give a support criterion, including a bit bound for recovering the exact answer despite the real coefficients used in the proof.

## The local criterion

A balanced bipartite cell has distinct ports $1,2,3,4$ in that cyclic order, alternating between the two sides. A state is the subset used by exterior edges. Only

$$
\varnothing,\quad 12,\quad 34,\quad 14,\quad 23,\quad *=1234
$$

can occur. Write $S_j$ for the attainable nonnegative integer internal costs in state $j$. We can equally start with an abstract table. All other states have empty support. Use $+$ between sets for Minkowski sum, with the empty set absorbing.

**Theorem.** Suppose every nonempty entry is an arithmetic progression without gaps, with a common positive step within each cell. Singletons impose no step restriction. Nonnegative real polynomials $Q_j$ with supports exactly $S_j$ satisfying

$$
 Q_\varnothing Q_* = Q_{12} Q_{34} + Q_{14} Q_{23}                    \tag{1}
$$

exist if and only if

$$
 S_\varnothing+S_* =
 (S_{12}+S_{34})\cup(S_{14}+S_{23}).                                \tag{2}
$$

In particular the two contributing intervals may overlap in just part of their lengths, or meet without overlapping. For instance with step one take $S_\varnothing=S_*=[0,3]$, $S_{12}=[0,1]$, $S_{34}=[0,3]$, $S_{14}=[1,3]$, $S_{23}=[2,3]$. The two intervals are $[0,4]$ and $[3,6]$. No choice of scalar multiples of the ordinary all-ones interval polynomials works here. Equality at costs zero and six fixes the two product scalars to the left product scalar, while the coefficients at cost two then disagree.

Necessity follows by taking supports. In the converse, a pair with empty sumset may use arbitrary representatives, say coefficients one on each support. This settles the case of empty left side. Otherwise write that side as $m+d[0,N]$ with integer interval notation and common step $d$. Each nonempty right interval then corresponds to an interval $[a,b]\subset[0,N]$ in these coordinates.

Assign mass $w_i=2^{-6i^2}$ at coordinate $i$ on the left. On the right divide that mass equally among all covering intervals. For each nonempty interval on either side the resulting coefficients satisfy $w_i/2\le c_i\le w_i$. We claim that

$$
 P(X)=\sum_{i=a}^b c_i X^{i-a}
$$

splits into linear factors with strictly negative roots. At $X=-2^{12i}$ the absolute ratio of the term at $j\ne i$ to the term at $i$ is at most $2\cdot 2^{-6(j-i)^2}$. The total is at most $4/63<1$. Thus there is one root between consecutive test points, accounting for the degree. This is a direct strong log-concavity argument related to [Kurtz's criterion, discussed by Handelman](https://arxiv.org/abs/1009.6022).

If the two support sizes are $u+1,v+1$, then $u+v=b-a$. Distribute the factors $X+\rho$ arbitrarily in groups of $u,v$, placing the leading coefficient $c_b$ on the first group. Substitute $X=z^d$ and multiply each group by the monomial of its own minimum cost. The product equals $z^{m+da} P(z^d)$ and each factor group has exactly its prescribed support by positivity. The allocation of mass gives (1).

## Planar assembly, including zero entries

Suppose the exterior is a plane bipartite graph with the cells occupying disjoint discs and ordinary vertices required to be matched. Exterior edges have nonnegative integer costs, and multiple edges at a port are allowed. The interiors need no embedding. Given tables satisfying the theorem, all attainable total costs can be recovered in deterministic time polynomial in the explicit graph and table sizes and in the sum $C$ of all exterior costs and one maximum per cell (the largest cost in any entry of that cell). A cell with no state immediately rules out solutions.

Use an exterior edge of weight $z^r$ for cost $r$. For a cell with $Q_*\ne0$ insert a boundary cycle with edge $ij$ of weight $Q_{\{1,2,3,4\}\setminus\{i,j\}}/Q_*$ and take a common factor $Q_*$ once per cell. Omit zero edges. The empty internal matching and the one-edge matchings give exactly the stated weights on their states. For two edges, (1) gives the sum after normalization.

If $Q_*=0$, (2) precludes every complementary pair of nonempty states. Pick any nonempty entry indexed by $K$. At each port outside $K$ retain the old exterior vertex and append a new vertex by a unit-weight edge inside the disc. Use that new vertex as the port of the internal drawing. This toggles the external-use bit seen by the drawing, since the appended edge is forced precisely when the old vertex is free. Thus state $K$ leaves no internal vertices to cover. Any other allowed state $L$ leaves exactly the two vertices in $K\triangle L$ to cover, since complements are excluded. Draw their edge with weight $Q_L/Q_K$ and use $Q_K$ as common factor. Its endpoints have opposite colors. Indeed on $K$ the original colors persist and outside $K$ they reverse, and both $K,L$ are balanced. No two drawn edges are disjoint, since their disjointness would make the corresponding states complementary. Hence they are simultaneously planar and cannot form a two-edge matching. This realizes exactly the table.

At a positive real $z$, use the absolute signed bipartite determinant times the common factors. For clarity, treat each connected component on its own, with value zero for unequal side sizes. Choose edge signs whose product along each bounded face walk of length $2l$ is $(-1)^{l-1}$, counting repeated occurrences. This is possible by solving from leaves in a dual spanning tree rooted at the outer face. For a cycle of length $2h$ enclosing $I$ vertices, multiplying the inner face equations and using Euler's formula gives $(-1)^{h-1+I}$. On alternating cycles of perfect matchings $I$ is even, as the interior is matched internally. This cancels the permutation sign change. The argument includes digons, with signed edge weights added in a common matrix entry. It proves the determinant rule by comparing every pair of perfect matchings.

The true value $Z(z)$ is therefore the sum over compatible exterior matchings of their weights times the local polynomials. Its support is exactly the answer by positivity, and its degree is at most $C$.

## An exact decision from rational data

The factorization above need not supply rational roots. Rounding the factors and simply taking the support after interpolation would be unjustified, since (1) might fail. The following gap argument resolves this issue.

Take $L=10+C+$ the number of cells plus the total number of edges after replacement, counting exterior edges. On the grid $1,\ldots,C+1$ we have

$$
 [z^r]Z>0\ \Longrightarrow\ [z^r]Z\ge 2^{-100L^4},
 \qquad 0\le Z(z)\le 2^{100L^4}.
$$

Indeed $N\le2C$ in each cell. A positive local coefficient is at least $2^{-24L^2-1}$ since $\rho\ge1$ and only the leading scalar can decrease a product. At a grid point each linear factor is at most $2^{24L}+(L+1)^L$, with at most $2L$ factors per entry, and the initial monomial contributes at most $(L+1)^L$. Steps can be chosen one if all entries are singletons, and otherwise are at most $C$. The all-ones choices obey the same upper bound with an extra factor $L+1$. These estimates bound each local value by $2^{60L^3}$. Exterior weights contribute together at most $(L+1)^L$, and there are at most $2^L$ exterior choices. This gives both bounds.

Bisect the displayed brackets for the absolute roots with rational sign tests to absolute error $\epsilon=2^{-512 L^4}$, recording a midpoint root exactly if encountered. All endpoints and sign tests have polynomial bit size by the degree bound and the explicit dyadic coefficients. Replace $\rho$ by these positive rational approximations. Each linear factor changes by a relative factor in $[1-\epsilon,1+\epsilon]$. Compute the new rational determinants exactly at the grid and multiply by the new common factors. The planar sign argument remains valid at each grid point. In the resulting positive matching sum each term contains at most $6L^2$ linear factors counted with multiplicity including inverses, because there are at most two chord weights and one common factor per cell, with the same denominator in both chord weights. Equivalently after cancellation there are at most two numerator groups and one inverse group per cell. Each relative change is bounded above by $(1-\epsilon)^{-6L^2}$ and below by its reciprocal. Thus each absolute grid error is at most $24L^2\epsilon\,2^{100L^4}$, also valid for an empty sum.

Interpolate to degree at most $C$. The coefficient error is at most the maximum grid error times $(C+1)(C+2)^C$ by the Lagrange formula, since nonzero integer denominators have magnitude at least one. This is less than $2^{-100L^4-2}$. Retaining coefficients above $2^{-100L^4-1}$ gives precisely the desired set. Rational determinants have polynomial bit complexity here, for example by clearing denominators and using fraction-free elimination with the usual minor bounds. No algebraic compositum is needed.

For a prescribed attainable cost, delete each exterior edge if the same cost remains attainable. At termination every retained exterior edge is forced, by monotonicity under deletion. The states are now fixed. Form successive Minkowski sums with predecessors to distribute the remaining cost among cells. This recovers a table witness, and an actual matching when local realizations are supplied or constructible. The bound is pseudopolynomial for binary costs and polynomial for ordinary red-edge counts. It assumes access to the stated local sets and their interval structure.
