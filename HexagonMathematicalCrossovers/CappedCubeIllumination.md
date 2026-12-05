# Illumination of capped cubes

For an integer $n\ge1$ and real $0<t\le n$, let
$$
K_{n,t}=\{x\in[-1,1]^n :\ \sum_i|x_i|\le t\}.
$$
Write $I(K)$ for the least number of directions that illuminate its boundary. A direction $d\ne0$ illuminates $x$ if $x+\epsilon d$ belongs to the interior for some $\epsilon>0$. Write $I^*(K)$ for the fractional version, where a finite nonnegative measure on directions must give mass at least one to the directions illuminating each boundary point.

## Exact fractional formula

For an integer $1\le k\le n$,
$$
I^*(K_{n,k})=
\begin{cases}
(n/k)2^k & 2k\le n,\\
2^k & 2k>n .
\end{cases}
$$
For $k<t<k+1$ with $0\le k<n$,
$$
I^*(K_{n,t})=
\begin{cases}
n\,2^{k+1}/(2k+1) & 2(k+1)\le n,\\
2^{k+1} & n=2k+1,\\
2^{k+2}/3 & n=2k,\\
2^k & 2k>n.
\end{cases}
$$
The infima are attained by finite measures. In particular, for fixed $k\ge1$ and $n\ge2k+2$, increasing the cap immediately above $k$ decreases fractional illumination by the factor $2k/(2k+1)$. On the other hand, moving from immediately below $k+1$ to $k+1$ increases it by the factor $(2k+1)/(k+1)$.

### Proof

The vertices at an integer cap $k$ have $k$ coordinates in $\{-1,1\}$ and all other coordinates zero. At a noninteger cap $k+\rho$, $0<\rho<1$, the vertices have $k$ such saturated coordinates, one coordinate $\pm\rho$, and all other coordinates zero. To see completeness, intersect with each coordinate orthant, where the positive magnitudes lie in a cube cut by $\sum x_i\le t$. A vertex of that intersection has at most one coordinate strictly between zero and one, because two such coordinates could be perturbed in opposite directions. A single fractional coordinate requires a tight sum constraint. A cube vertex with fewer than $t$ ones has a zero coordinate, and can be perturbed in that coordinate in both signs inside the original body, so it cannot be a vertex of the original body. Conversely, averaging two points to produce a listed vertex fixes every saturated coordinate of both points. The remaining budget forces both points to equal the listed vertex on the remaining coordinates as well.

A measure illuminating the vertices with mass at least one illuminates the full boundary with that mass. Indeed write a boundary point as a convex combination of vertices and select a vertex with positive coefficient. Each active inequality at the boundary point is active at that vertex, so a direction strictly decreasing all inequalities active at the vertex strictly decreases all the ones active at the boundary point. For a finite system of linear inequalities with nonzero normals, strictly decreasing the active inequalities is equivalent to illumination by convexity and a small positive step.

Fix a direction $d$, let $w_i=|d_i|$, and write $W=\sum_iw_i$. For an integer-cap vertex with support $S$, the signs on $S$ must oppose $d_i$ strictly; the first-order change of the sum of magnitudes is then $W-2w(S)$. Thus for generic $d$ the fraction of integer-cap vertices it illuminates is $2^{-k}a_k(w)$, where
$$
a_r(w)=\frac{\#\{S\subseteq[n]: |S|=r,\ w(S)>W/2\}}{\binom nr}.
$$
Here generic means all coordinates are nonzero and no subset has weight $W/2$. For a noninteger vertex with saturated set $S$ and partial coordinate $j$, the same condition uses $w(S\cup\{j\})$ when the partial sign opposes $d_j$, and $w(S)$ when it agrees. Thus the fraction is $2^{-k-1}(a_k(w)+a_{k+1}(w))$. Both $S$ and $S\cup\{j\}$ are uniform in their respective layers. These changes are exact for a sufficiently small step since none of the initially nonzero coordinates changes sign. A finite intersection of open sets keeps every vertex previously illuminated under a sufficiently small perturbation of a direction. Generic directions therefore suffice for maximizing the number of illuminated vertices.

The signed permutation group preserves the body and acts transitively on its vertices. If $p$ is the largest fraction illuminated by one direction, integrating the mass constraints against the uniform measure on vertices gives $I^*\ge 1/p$. Averaging a maximizing direction over the signed permutation group and scaling its total mass to $1/p$ gives equality.

The strict-majority $r$-sets are intersecting. For $1\le r\le n/2$, the [Erdős–Ko–Rado theorem](https://www.renyi.hu/~p_erdos/1961-07.pdf) bounds $a_r$ by $r/n$. A single coordinate of weight greater than half the total attains the bound for all these ranks simultaneously. Also $a_0=0$. For $r>n/2$, weights sufficiently close to equal give $a_r=1$. When $n=2k+1$, complementation gives $a_k+a_{k+1}=1$ for generic weights. When $n=2k$, sufficiently close equal generic weights give $a_k=1/2$ and $a_{k+1}=1$. These maxima give all the stated formulas.

## Binary covering arrays and ordinary illumination

Let $\mathrm{CAN}(k,n,2)$ denote the smallest number of binary rows on $n$ columns that realize every binary pattern on every $k$-subset. At every cap $k\le t<k+1$ with $k>n/2$, $I(K_{n,t})=\mathrm{CAN}(k,n,2)$. This also holds at $t=k=n$.

For the lower bound, the saturated set at a vertex requires an opposing sign in each of its coordinates. Replace any zero signs in the directions arbitrarily to obtain rows of a covering array. For the upper bound, take directions of equal coordinate magnitudes whose signs come from a covering array. On a vertex with saturated set $S$, choosing the opposing row makes $2w(S)>W$. This is sufficient regardless of any partial coordinate's sign. The same argument at every vertex proves the assertion.

For example, if $n\ge3$ and $n-1\le t<n$, exactly $2^{n-1}$ directions are needed. The even parity words cover all patterns on any $n-1$ coordinates, and one such set of coordinates already demands $2^{n-1}$ words. For $k\ge2$ in the range of the theorem, one also has
$$
I(K_{n,t})\ge 2^{k-2}\log_2(n-k+2).
$$
Fix a particular set of $k-2$ columns. For each of its patterns, the rows with that pattern still cover all pairs of the other $n-k+2$ columns. Those columns must have distinct restricted binary words.

## A linear-to-superlinear transition at four saturated coordinates

For every fixed positive integer $k$, uniformly over $k\le t<k+1$ and as $n\to\infty$,
$$
I(K_{n,t})=
\begin{cases}
\Theta_k(n) & k\le3,\\
\Omega_k(n\log\log n)\ \text{and}\ O_k(n\log n) & k\ge4 .
\end{cases}
$$

For the upper bound when $k\le3$, at each center coordinate $i$ consider directions with a dominant absolute value there, and independent signs on $i$, all coordinates smaller than $i$, and all coordinates larger than $i$. There are at most eight directions per center. For any prescribed signs on a saturated set of size at most three, choose its median or a rank that leaves at most one coordinate on each side. This gives the required signs and a dominant coordinate in the saturated set, which is sufficient regardless of the partial sign. The exact fractional values supply the linear lower bound. For all fixed $k$, to get the logarithmic upper bound, use independently chosen uniform sign patterns for $C_k\log n$ directions at each center $i$, each having dominant weight at $i$. For each signed $k$-subset containing $i$, the probability of missing its particular pattern in $m$ trials is $(1-2^{-k})^m$. The union bound over at most $n^k2^k$ obligations permits $m=O_k(\log n)$.

For the superlinear lower bound, fix an illuminating family of $M$ directions. Assign each direction to its $k+1$ heaviest coordinates, using fixed tie-breaking. Any set of at most $k+1$ coordinates with strictly more than half the total weight meets these heaviest coordinates. Otherwise the disjoint chosen coordinates have at least as much weight. For an integer vertex, its saturated set must be a strict majority. For a noninteger vertex, the union of its saturated set and its partial coordinate must be a strict majority. Thus a direction illuminating one of these vertices is assigned to at least one coordinate of the vertex's support.

At least $n/2$ coordinates have at most $R=\lfloor 2(k+1)M/n\rfloor$ directions assigned to them. Order each of these lists and pad it into a vector of length $R$. Color an edge $i<j$ in this set by the vector of signs at $j$ of the directions assigned to $i$ and the vector of signs at $i$ of the directions assigned to $j$. Using signs $-,0,+$, this gives at most $q=3^{2R}$ colors. If there is a monochromatic clique on $k+1$ coordinates, use its first $k$ coordinates as a saturated set with alternating signs. In the noninteger case use the last clique coordinate as partial. An assigned direction at any one of the saturated coordinates has constant sign on all earlier clique coordinates and constant sign on all later ones. Since $k\ge4$, at least two consecutive saturated coordinates lie on one side and have opposite signs. Such a direction cannot illuminate the vertex. A direction assigned to the partial coordinate has constant sign on the entire saturated set and also fails. This contradicts the fact that some illuminating direction must be assigned to a support coordinate.

For $q\ge2$, selecting one vertex at a time and keeping a largest same-color neighbor set finds a monochromatic clique of order $k+1$ whenever the starting set has at least $2q^{qk+1}$ vertices. After $qk+1$ selections, some outgoing color occurs at least $k+1$ times, and all the edges among those selections have that color. For $q=1$ the bound on $n$ is constant. Consequently $\log\log n=O_k(R+1)$, proving the lower bound.

## Comparison

The real signed-vertex family at cap $n-1$ appears in Proposition 8 of [Improved and sharp bounds for illumination](https://hexagonmath.org/2611.00011v1), with the exact ordinary count. The formulas here give every real cap, including the fractional discontinuities, and identify an entire ordinary range with binary covering arrays. The same Hexagon manuscript uses connected domination for arbitrary real 1-symmetric noncubes. The present claims are for the clipped boxes specified above. Naszódi introduced [fractional illumination](https://doi.org/10.55016/ojs/cdm.v4i2.62022), and Rotem, Schejter and Slomka's [complex illumination paper](https://arxiv.org/abs/2410.12021) studies exact orthant-based coverings for the complex polydisc. The proof here uses strict-majority families and the uniform distribution on the signed vertex orbit.
