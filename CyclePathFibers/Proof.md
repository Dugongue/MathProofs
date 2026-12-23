# One gap for induced cycles, arbitrary paths and dimensions of smooth fibers

Partition a finite simple undirected graph into pairs of equal-sized cells (sizes may vary between pairs). Each choice induces a graph by keeping one cell per pair. Length counts edges, with zero for missing paths or cycles.

**Theorem.** For fixed $c>1$ and $0<\alpha<1$ the following promise is $\Pi_2^p$-hard under polynomial many-one reductions, with integer bounds $L>cU>0$.

* Every choice admits an induced cycle of length at least $L+2$.
* Some choice has every simple path of length at most $U-1$.

The first case is positive. The host on $N$ vertices is bipartite, has maximum degree three and girth at least $N^\alpha$. Only one binary choice beyond the original universal variables is used.

Deleting a vertex of a cycle gives a path, induced if the cycle was induced. Thus the minimum over choices of each longest length (path or cycle, induced or unrestricted) has gap $L$ versus $U$. Each threshold has a universal choice followed by a polynomially verifiable existential list of vertices. This gives promise completeness in the sense of hardness with a $\Pi_2^p$ separator. For two-sided factor estimates take $c$ larger than the square of the factor.

## A terminal path with linear loss

Use the [bounded occurrence theorem of Haviv, Regev and Ta-Shma](https://cims.nyu.edu/~regev/toc/articles/v003a003/index.html). For absolute $B$ and rational $0<\epsilon<1$ it is $\Pi_2^p$-hard to distinguish whether every universal setting extends to satisfy the formula or some setting leaves at least $\epsilon m$ of its $m>0$ clauses false under every extension. Drop unused variables and repeat literals in short clauses to get three positions, increasing the occurrence bound $B$ if needed. There are $n\le3m$ variables.

Form a graph $F$ with a pair of adjacent signs per variable and a triangle of positions per clause. Link each position to its literal's sign. A satisfying assignment gives a cover of size $K=n+2m$ by taking true signs and omitting one true position per triangle. Call pairs and triangles groups with one and two slots respectively.

For each edge use the twelve-vertex gadget from the vertex-cover to Hamiltonian-cycle reduction of Cormen, Leiserson, Rivest and Stein, *Introduction to Algorithms*. Take paths $a_1,\ldots,a_6$ and $b_1,\ldots,b_6$, one per endpoint, with extra edges

$$
a_1 b_3,\quad b_1 a_3,\quad a_4 b_6,\quad b_4 a_6.
$$

For each vertex of $F$ string its incident rows in any order by joining column six to column one of the next row. The chain has an entry and exit. Only row ends have outside links, at most one each.

In a simple path with terminals outside, full visitation forces the horizontal edges through columns two and five. Each middle vertex needs one more edge. Using both central horizontal edges gives separate rows. Using just one gives a spanning path between the ends of the opposite row. Using neither closes two components, impossible. Thus precisely the three nonempty subsets of rows are available as through connections.

### Subcubic connections

Give each group separate entry and exit assemblies. For a pair each assembly is a hub linked to the corresponding ends of both chains. Guard the links of universal signs by their truth so only the true chain can connect. All other edges are unconditional.

For a triangle use identical assemblies on both sides. Take a hexagon $X,p,Y,q,Z,r,X$ with ports $p,q,r$ linked to the respective chain ends. Add hubs $A,D$ with edges $AX,DY,DZ$. These hubs represent the two slots. Disjoint spanning routes are as follows.

| Omitted chain | First slot | Second slot |
|---|---|---|
| $r$ | $A X r Z q$ | $D Y p$ |
| $q$ | $A X p$ | $D Y q Z r$ |
| $p$ | $A X p Y q$ | $D Z r$ |

Order the slots linearly. Join each exit hub to the next entry hub by a path with two fresh interior vertices. Add terminal leaves at the first entry and last exit. This network has maximum degree three before guards are evaluated. A satisfying cover uses matching routes on the two sides of each group. The slot traversals concatenate into a spanning terminal path by the full patterns above.

Write $P$ for the vertex count minus one. There are $n+6m$ gadgets, $2n+16m$ assembly vertices and $2K$ other vertices, so $P\le150m$. Suppose a terminal path misses $d_w,d_a,d_b$ vertices in these respective classes, totaling $d$. Mark both endpoints in $F$ of each incomplete gadget dirty, at most $2d_w$ vertices.

On a clean chain any through connection propagates to both assemblies because each used row end needs its unique outside link. Call these clean chains active. A fully visited triangle assembly has exactly four external incidences by subtracting degree sums on its bipartition of sizes five and three (all external edges leave the larger side). An incomplete one has at most five. A pair assembly has at most two. Hence at most $4K+d_a$ incidences leave assemblies. Terminal and interslot links consume at least $2K-2d_b$ since two visited interior vertices force both end links. Thus at most $K+d_a+d_b$ clean chains are active.

Active and dirty vertices cover $F$ by the full patterns. The cover exceeds $K$ by at most $2d$, so at most $2d$ groups exceed their minimum. Set singly covered variables by their covered signs, set doubled variables arbitrarily and impose the universal setting. A singly covered universal can disagree only at a dirty sign. Each false clause either has its whole triangle covered or an omitted position whose covered sign belongs to a doubled variable or a dirty universal. At most $(2+4B)d$ clauses are false.

In the negative setting every terminal path therefore has length at most $R=\lfloor(1-\delta)P\rfloor$ with $\delta=\epsilon/(150(2+4B))$ and $R\ge1$.

## Synchronized substitution

Replace every edge by a fresh copy of the network identifying its terminals with the ends in either order. Conjoin the edge guard with all guards inside its copy. All copies read the same variables. At each setting a terminal path projects to a simple outer terminal path, since it cannot return through the same end or revisit an outer vertex. Conversely all traversals lift independently. Thus maximum terminal lengths multiply, with zero for no path. Leaf terminals preserve the degree bound.

Choose a constant integer $t$ with $(1-\delta)^{-t}>10c$. The power with $t$ factors has positive terminal length $P^t$ and negative upper bound $R^t$. Each guard has at most $t$ literals. Let $M$ be its vertex count. Put $s=M$ copies in series by terminal identification and close by one edge. The positive cycle length is at least $sP^t+1$. In the negative setting any simple path uses at most

$$
sR^t+2M+1
$$

edges. A copy containing neither endpoint internally contributes only a full traversal or nothing, since its only boundaries are its terminals. Each of at most two exceptional copies contributes fewer than $M$ edges in total by simplicity.

### Realizing the choices

Replace every edge by a path of length $h=(t+1)H+t$ with $t$ successive pairs of adjacent test vertices separated by runs of $H$ edges, including initial and final runs. Each pair tests one literal or is unconditional padding. For even $t$ take $H$ even. For odd $t$ extend the last run by one and take $H$ even, increasing $h$ by one. Thus $h$ is even.

Duplicate all ordinary vertices (including run interiors and padding) in two layers selected by one common extra bit. Keep ordinary edges within layers. Each actual test pair occurs once in the cell satisfying its literal, with two isolated substitutes in the opposite cell. Its internal edge is single and its two outward links go to both layers at their respective ends. Each test vertex has degree three, and ordinary degrees remain at most three. Color by distance parity along replacements, giving every old vertex the same color. Any host cycle must use an entire run since test edges alone form a matching and run interiors have degree two. If $S$ is the sum of vertices and edges before subdivision, then $N\le C_t S H$ for an absolute constant depending only on $t$. Taking $H$ an even polynomial in $S$ of degree greater than $\alpha/(1-\alpha)$ with sufficiently large coefficient ensures $H\ge N^\alpha$.

In a choice the intact replacements are precisely the enabled edges. Broken ones leave tails or isolated segments. Every lifted cycle is induced since intact edges are subdivided and their interiors have no other selected neighbors. A path gains at most $2h$ beyond the full edges of its projected simple path, allowing also paths confined to a single segment. Take

$$
L=hsP^t,\qquad U=h(sR^t+2M+3)+1.
$$

Then $U\le 7hsR^t$ and $L>cU$. All sizes are polynomial because $t$ and the degree of the subdivision polynomial are fixed. This proves the theorem.

## Geometry of the same choices

For a graph $G$ write $C_G(z)$ for the sum of $z^{|E(C)|}$ over unoriented simple cycles and $T_G(z)$ for the corresponding sum over simple paths between specified distinct terminals. Under edge replacement by networks $B_e$ with distinct terminals and otherwise disjoint interiors,

$$
C_{G[B]}(z)=\sum_e C_{B_e}(z)+\sum_{C\subset G}\prod_{e\in C} T_{B_e}(z),
$$

where the second sum runs over simple cycles. Indeed a cycle lies inside one copy or projects to a simple cycle with independent terminal traversals. The terminal formula has only the product sum over outer terminal paths. These identities apply pointwise after choices, deleting disabled copies up to isolated vertices. In particular for identical copies the terminal operation is polynomial composition.

**Integral realization.** A polynomial-size system of equations of degree at most two with coefficients in $\{0,1,-1\}$, each involving at most three variables, realizes the following affine scheme for each choice and integer $d\ge1$ (size polynomial also in $d$). Choices enter only through linear pins. For selected graph $G$ the scheme is

$$
\operatorname{Spec}\mathbb Z\ \sqcup\ \coprod_{C\subset G}\mathbb A^{d|E(C)|}_{\mathbb Z}.
$$

Use idempotent bits for host edges. Accept the empty set or a single cycle of available edges. Availability checks both endpoint choices. Require degree zero or two everywhere and mutual reachability of all incident vertices. These are polynomial Boolean tests by listing possible local pairs and iterating reachability for as many rounds as vertices, starting at equality and extending by one selected edge per round. Use fresh gate variables with equations $w=uv$ and $w=1-u$, and pin acceptance to one. For each edge bit $b$ add $d$ variables $y$ with $(1-b)y=0$ separately. Repeated gate inputs can use distinct copies linked by equality. Binary copy trees likewise bound variable occurrences by a constant.

Splitting successively along complementary idempotents $b,1-b$ gives the product of the rings for all bit strings. Gate values are uniquely determined, rejected factors vanish, and each accepted factor is polynomial on exactly the stated free coordinates. This proves the scheme assertion including absence of nilpotents after passage to any field. The nonempty cycle part satisfies the displayed substitution law with sums replaced by disjoint unions and products by fiber products over the integers, by grouping the free coordinates by copy. For terminal paths use degree one at the terminals and zero or two elsewhere with the same connectivity test, excluding the empty set.

Every field fiber is smooth, possibly disconnected. Its dimension for $d=1$ is exactly circumference, and over a finite field of order $q$ its count is $1+C_G(q^d)$. Thus the same minimum dimension gap holds over every field. Even at any one fixed finite field the minimum **logarithmic** count has arbitrary constant hardness. With $m_0$ host edges take $d=m_0+1$. The base-$q$ logarithm divided by $d$ lies between circumference and circumference plus $m_0/d$, since there are at most $2^{m_0}$ edge sets including the empty set. Apply the graph theorem with factor $2c$ to absorb the additive term. This concerns explicitly constructed systems and makes no membership claim for general quadratic systems.

## Attribution

The starting point is the circulating outline *c-Approximating MINMAX CIRCUIT Is Π₂ᵖ-Complete for Every c > 1* (open-math-results, phcom-gt3-minmax-circuit), concerning Ko and Lin's problem listed as GT3 by Schaefer and Umans. The widget deficit and edge substitution ideas come from that outline. The argument here derives the base loss directly and uses shared choices, subcubic slot assemblies, a free-endpoint estimate and a geometric realization. No priority claim is made.
