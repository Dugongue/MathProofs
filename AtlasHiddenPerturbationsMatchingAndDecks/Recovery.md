# Canonical recovery of hidden binary perturbations up to exceptional vertices

This note addresses ProofAtlas rank 61 in a restricted regime. Write $A$ for the adjacency matrix of a simple graph. Suppose
$$
A=R+S \quad\text{over }\mathbf F_2,
$$
where $R$ is symmetric with at most $p$ distinct rows. The off-diagonal support of $S$ is a graph $G$. Allow arbitrary diagonal bits in $S$. No summands or partition are supplied. Rank at most $k$ for $R$ implies $p\le2^k$.

**Theorem.** Assume every subgraph of $G$ has at most $d$ times as many edges as vertices, and the same bound holds after contracting disjoint stars of a subgraph and simplifying. Take integer $d\ge1$. From $A,p,d$ alone one can deterministically construct in polynomial time with absolute exponent a symmetric binary matrix $R_*$ equivariant under relabeling, such that for every promised presentation

* $R_*$ and $R$ agree after deleting a common set of at most $O_d(p^6)$ vertices from their rows and columns,
* $\operatorname{rank}R_*\le \operatorname{rank} R$, and $R_*$ has at most $p+1$ row types.

The exceptional vertices may depend on the presentation. The algorithm need not find them. The sparse graph may have unbounded degrees. This extends the hidden-row approach of *Graph isomorphism under a hidden low-rank perturbation of a bounded-degree graph*.

## High common-neighbor counts

Orient $G$ with outdegree at most $2d$ by successively peeling a vertex of degree at most $2d$. Join two distinct vertices in an auxiliary graph $J$ when their rows of $S$ share more than $b=4d+2$ one positions. For any set $X$,
$$
|E(J[X])|\le a|X|,\qquad a=(1+d)\binom{2d}2 .
$$
Each such pair has a common neighbor pointing to both endpoints, since at most two positions are endpoints and at most $4d$ are outneighbors of one of them. Choose one witness per pair. Witnesses in $X$ pay at most $\binom{2d}2$ pairs each. For each used outside witness retain one pair it witnesses. The represented pairs are distinct. Keep just the two incidence edges per retained witness and contract each outside witness to one endpoint. These are disjoint star contractions grouped by that endpoint. The resulting graph on $X$ contains the retained pairs, hence at most $d|X|$ outside witnesses were used. Each paid at most $\binom{2d}2$ pairs. Neither this orientation nor $J$ is required by the algorithm.

## Approximate rows

For every unordered triple of distinct vertices form the coordinatewise majority of its three observed rows. A triple from one true row type independent in $J$ gives a vector within Hamming distance $c=3b$ of that true row, since any error needs a common one in at least one pair of error rows. Use
$$
u=6a+2,\quad L=up^3,\quad M=9L+3(2a+1),\quad B=4c+9b.
$$
For each distinct observed triple majority $P$ consider the hypergraph of triples whose majority is within $2c$ of $P$. Keep $P$ if the fractional matching number is at least $3L$. This test is invariant and polynomial by rational linear programming on the listed triples. Only the optimum value matters. A maximal matching covers every edge by its used vertices, so each retained hypergraph contains $L$ disjoint triples by summing fractional capacities at those vertices.

Every true row occurring at least $M$ times is within $c$ of a retained $P$. Indeed any set of at least $3(2a+1)$ vertices contains an independent triple in $J$, by greedy coloring using the induced density bound. Repeated removal inside the type gives $3L$ disjoint independent triples, all their majorities within $c$ of the same row. One of those majorities passes the test.

Conversely every retained $P$ is within $B$ of the majority $Q$ of three true rows, with repetitions allowed. Among $L$ disjoint triples at least $u$ share a true type multiset since there are at most $p^3$ such multisets. Two of these triples have no crossing edge of $J$, since $\binom u2>3au$. Their observed majorities differ from $P$ on at most $2c$ positions each. The union of the two exceptional sets costs at most $4c$. At any position outside that union where $P$ differs from $Q$, each triple must have at least one error. The nine crossing pairs account for at most $9b$ such positions.

## An invariant partition

On the retained vectors join pairs at distance at most $2B$. There are at most $p^3$ components since vectors assigned to the same $Q$ form a clique. A shortest path contains at most two vertices of each such clique, so the Hamming diameter of a component is at most $4Bp^3$. For each component take its coordinatewise majority, resolving ties by zero. This center has distance at most $8Bp^3$ from every member, by summing distances to that member. No ordering of vertices or components is needed.

Partition vertices by the values of all these centers at their coordinates. For each true row type of size at least $M$ use a center associated to a retained vector within $c$ of that row. Discard all coordinates where any of these selected centers is inaccurate, and all vertices in smaller true types. The discarded set has size at most
$$
E=p(M+c+8Bp^3).
$$
Among the remaining vertices, equal signatures imply equal true columns on all remaining rows, since each remaining row type was tested. By symmetry the true binary matrix is constant on each ordered pair of the remaining signature cells.

For a size bound on the number of cells, assign each component center to one $Q$ associated to any member. Outside at most
$$
E'=p^3(B+8Bp^3)
$$
additional coordinates, every center equals its assigned $Q$. Since each $Q$ is a Boolean function of true rows, two vertices of the same true row type outside this second exceptional set have the same signature. Thus at most $p$ cells contain vertices outside the second set.

## Reading the correction

Keep cells of size at least $T=16(E+d+1)$. On each ordered pair of kept cells use the majority of the full rectangular block of $A$, including the diagonal in a square block. Use zero on other pairs. This is $R_*$. For sizes $x,y\ge T$ at most a fraction $E/x+E/y$ of positions touch the first discarded set. The fraction occupied by $S$ is at most $(2d+1)(x+y)/(xy)$ by the subgraph edge bound and the possible diagonal. Their sum is strictly less than one half. Therefore every majority bit agrees with the common true bit on nondiscarded vertices of those cells.

The deleted set needed for equality consists of the first discard and all unkept cells. Its size is bounded by
$$
D=E+E'+pT=O_d(p^6).
$$
Indeed at most $p$ small cells meet the complement of the second exceptional set. Pick one nondiscarded vertex from each kept cell. The recovered table is a principal submatrix of $R$ on those vertices. Repeating its rows and columns and adjoining zero rows and columns proves both the rank and row-type assertions.

All test families are invariant and use only polynomially many observed vectors and triples. The thresholds have polynomial bit length in the parameters. The construction uses no canonical tie breaking on hidden vertices.
