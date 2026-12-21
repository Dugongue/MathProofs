# Recovering spectral evaluations from sparse channel experiments

Let $G,H,X$ denote nonempty finite simple graphs. Products are strong products, sums are disjoint unions, $E_n$ is the edgeless graph on $n$ vertices and $nG=E_nG$. Let

$$
P_X(G)=\frac{\alpha(GX)}{\alpha(X)},\qquad
R(G,H)=\sup_X \frac{P_X(G)}{P_X(H)}.
$$

A profile is the whole function $P_X$. We use the topology of simultaneous approximation on arbitrary finite lists of graphs. Write $\mathcal P$ for the closure of the profiles. A spectral point is a real-valued nonnegative graph invariant $\phi$ normalized at $E_1$, additive on sums, multiplicative on products and monotone under maps preserving distinct nonadjacent pairs. The notation $G[E_n]$ means replacing every vertex of $G$ by an independent set of size $n$, with all edges between classes corresponding to adjacent vertices.

Define $\mathcal B$ to consist of spectral points satisfying

$$
\phi(G[E_n])=n\phi(G)\quad\text{for every }G, n\ge1.
$$

**Theorem.**

1. Every member of $\mathcal P$ is simultaneously approximable on each finite list to each prescribed positive accuracy by connected regular graphs $X$ of arbitrarily large girth. The degree can be fixed before prescribing the girth.
2. The multiplicative members of $\mathcal P$ are precisely $\mathcal B$.
3. The regularized relative fractional independence number satisfies

$$
\lim_{k\to\infty} R(G^k,H^k)^{1/k}
=\max_{\phi\in\mathcal B}\frac{\phi(G)}{\phi(H)}.
$$

4. Every pointwise minimal ordinary spectral point belongs to $\mathcal B$.

These statements separate the additive information in a single family of code tests from the multiplicative information retained upon taking powers. The characterization does not require deciding whether every ordinary spectral point belongs to $\mathcal B$.

## Simultaneous sparse approximation

We use the elementary regular construction proved in the companion note *Relative fractional independence on regular graphs of large girth*. Its input is a fixed finite simple graph $W$ without isolated vertices and positive integer multiplicities $k_{ij}$ on its edges with constant incident sum $d$. Its output has $N$ sites in each group $i$, with $k_{ij}$ perfect matchings between groups $i,j$ and no other edges. Given $0<\epsilon<1/3$, multiply all multiplicities by a sufficiently large common integer. For arbitrarily large $N$ the output can have girth tending to infinity, with every two subsets of size at least $\epsilon N$ in linked groups meeting an edge. In brief, independent random matchings give the subset property at scale $\epsilon N/2$ by the union bound. The expected number of cycles of any bounded lengths is bounded. Switching a short-cycle edge with a distant edge of the same matching on no short cycle removes that cycle without creating new short cycles. The $o(N)$ altered endpoints per group preserve the property at scale $\epsilon N$.

Fix an auxiliary $X$. Replace each vertex by two adjacent twins, with every edge replaced by a complete bipartite graph on the two pairs. Call this graph $W$. For every $A$,

$$
\alpha(AW)=\alpha(AX).
$$

Indeed the projection of twins is injective on a code after retaining the $A$ coordinate and preserves its independence, and one can choose a representative in each pair. Put multiplicity one on every edge between different pairs. On the edge within the pair of $x$ put multiplicity $D-2\deg_X(x)$, where $D$ is even and larger than $2\max_x\deg_X(x)$. These multiplicities are positive with constant sum $D$. Apply the preceding construction and write $Y$ for the resulting regular graph.

For any graph $A$, let $B_A$ count its independent sets including the empty set. Repeating each fiber of an optimal code in $AW$ at every site of its group gives

$$
N\alpha(AX)\le\alpha(AY)
\le N\alpha(AX)+|V(W)|B_A\epsilon N\alpha(A).
$$

For the upper bound take the largest fiber occurring at least $\epsilon N$ times in each group, defaulting to the empty set. Across linked groups these choices must be disjoint and anticomplete, so they give a code in $AW$. The exceptional fibers in each group occupy at most $B_A\epsilon N$ sites.

We can ensure connectedness at negligible additional cost. In each component of $W$ the perfect matchings imply that every component of its lift occupies the same number of sites in each group. Some component of that lift occupies more than $(1-\epsilon)N$ sites per group. Otherwise, if a component occupies between $\epsilon N$ and $(1-\epsilon)N$, the subset property fails across an edge by using this component in one group and its complement in the other. If all components occupy fewer than $\epsilon N$, take the first union reaching $\epsilon N$ and apply the same argument. Keep the large component of each lift. The lost score is at most $|V(W)|\epsilon N\alpha(A)$.

The retained components have even degree and hence no bridges, by summing degrees on one side of a putative bridge. Join two components by deleting one edge in each and reconnecting the four endpoints crosswise. This preserves regularity and does not decrease girth, since any new cycle uses both cross edges and an alternative path for each deleted edge. Repeat until connected. Each switch changes the code optimum in either direction by at most $4\alpha(A)$, by discarding the affected fibers. The number of switches is bounded independently of $N$. Applying the estimates simultaneously to a finite list together with $E_1$, then dividing by the value for $E_1$, proves the first assertion for every $P_X$. Approximation by one such $P_X$ first gives the assertion for its closure.

## Exact linear tests for the closure

Use the preorder

$$
G\preceq H\quad\Longleftrightarrow\quad
\alpha(GX)\le\alpha(HX)\ \text{for all nonempty }X.
$$

Allow the empty graph as zero. Each profile extends by zero there, is additive and is normalized at $E_1$. Each is monotone for this preorder. Conversely every normalized additive function monotone for this preorder belongs to $\mathcal P$.

To see the converse, the closure is convex because $P_{aX+bY}$ is a convex combination of the two profiles with coefficients proportional to $a\alpha(X),b\alpha(Y)$, and these weights are dense as nonnegative integers $a,b$ vary. Each coordinate lies in $[1,|V(G)|]$ for nonempty $G$. If the function lies outside the closure, separate on a finite list by an affine inequality with strict gap. Approximate its coefficients by rationals using the coordinate bounds, include the constant by using $E_1$, and clear denominators. Separating positive and negative coefficients gives two disjoint sums $U,V$ with $P_X(U)\le P_X(V)$ for all $X$, yet the function is larger at $U$ than at $V$. This contradicts monotonicity.

## Which spectral points pass these tests?

Every map preserving distinct nonadjacent pairs preserves them after taking the product with an identity map, so its source precedes its target under $\preceq$. Also $G[E_n]$ and $nG$ are equivalent for this preorder. For each $X$, a code in $G[E_n]X$ splits by twin index into $n$ codes in $GX$. Conversely repeat any code in $GX$ for all twin indices. This proves that multiplicative members of the closure lie in $\mathcal B$.

For the reverse implication suppose $G\preceq H$ with both nonempty. An assignment consists of independent sets $A_v$ of $H$, possibly empty, disjoint and anticomplete for distinct nonneighbors $v,w$ of $G$. There exists a distribution over assignments with $\mathbb E|A_v|\ge1$ for every $v$. Otherwise separation of the downward convex hull of the size vectors from the all-ones vector gives nonnegative integer weights $m_v$ with

$$
\max_A\sum_v m_v|A_v|<\sum_v m_v.
$$

Use the complement of $G$ with $m_v$ independent twins per vertex as auxiliary. A diagonal code in the source has size $\sum_v m_v$. Taking a largest target fiber per class bounds every target code by the left side, a contradiction.

All distribution inequalities are rational, so a feasible distribution can be chosen rational by finite linear programming. Clear denominators to get $n$ assignments whose sets at each $v$ have total size at least $n$. This gives a distinction-preserving map

$$
G[E_n]\longrightarrow nH.
$$

Indeed send the $n$ twins of each vertex to distinct elements of its assigned sets tagged by the assignment index. Nonneighbors remain distinguished by the index or the assignment condition. For $\phi\in\mathcal B$ this yields $n\phi(G)\le n\phi(H)$. Thus $\phi$ belongs to the profile closure. The argument also proves that a single such map for some $n$ is equivalent to $G\preceq H$, since $G[E_n]$ is equivalent to $nG$ and the preorder cancels equal positive integer factors.

## Powers and duality

The preorder $\preceq$ satisfies the three Strassen conditions. On edgeless graphs it orders their cardinalities, it respects sums by additivity and products by absorbing a factor into the auxiliary, and $G\preceq |V(G)|H$ for every nonempty $H$. By [Strassen duality in Zuiddam's semiring formulation, Corollary 2.4](https://arxiv.org/abs/1807.00169), the inequalities $\phi(U)\le\phi(V)$ for all its monotone normalized semiring homomorphisms are equivalent to $U^k\preceq t_kV^k$ for positive integers $t_k$ with $t_k^{1/k}\to1$. We just identified the homomorphisms with $\mathcal B$.

The set $\mathcal B$ is compact by the coordinate bounds and closed defining conditions. It is nonempty by duality, since $E_2$ cannot precede $E_1$ asymptotically. For every $k$, approximating a point of $\mathcal B$ simultaneously on $G^k,H^k$ yields the lower bound $R(G^k,H^k)\ge (\phi(G)/\phi(H))^k$. For a positive rational $a/b$ larger than the maximum in the theorem, apply duality to $bG,aH$. It gives $R(G^k,H^k)\le t_k(a/b)^k$. Taking roots and decreasing the rational bound to the maximum proves the formula.

## Minimal points

Let $\Theta(G)=\lim_k\alpha(G^k)^{1/k}$. Under either the usual distinction-preserving preorder or $\preceq$, the greatest $n$ with $E_n$ preceding $G$ is $\alpha(G)$. For the second preorder this follows by testing $X=E_1$ for necessity and multiplying independent sets for sufficiency. Duality therefore gives

$$
\Theta(G)=\min_{\phi\in\mathcal B}\phi(G)
=\min_{\phi\in\Delta}\phi(G),
$$

where $\Delta$ is the usual spectrum. Explicitly, for any rational $a/b$ below the minimum, duality gives $E_{a^k}$ preceding $t_k b^k G^k$, hence $a^k\le t_k b^k\alpha(G^k)$. The reverse bound follows from monotonicity.

Fix a minimal $\psi\in\Delta$. If it lies outside $\mathcal B$, each $\phi\in\mathcal B$ exceeds $\psi$ on some graph. By compactness there are finitely many graphs $G_i$ and a common $\gamma>1$ such that for every $\phi\in\mathcal B$ some $i$ has $\phi(G_i)>\gamma\psi(G_i)$. Choose positive integers $k_i$ by rounding $M/\psi(G_i)$ down for sufficiently large common $M$ so that $\gamma k_i\psi(G_i)>M$. Take $J$ to be the complete join of the disjoint sums $k_iG_i$. By [Vrana's graph join identity, Proposition 4.3](https://arxiv.org/abs/1903.01857), every ordinary spectral point evaluates a complete join as the maximum of the values of its parts. Thus $\psi(J)\le M$ but every $\phi\in\mathcal B$ satisfies $\phi(J)>M$. This contradicts equality of the minima and proves the last assertion.

The starting relative parameter and its finite optimization originate in [Alipour, Gohari and Taziki](https://arxiv.org/abs/2307.06155). The arguments here address simultaneous auxiliary observations and their behavior under regularization.

**Prior work on the boundary.** The last assertion also follows from a stronger theorem announced in [Obinna Okechukwu, *Independent blow-ups and the asymptotic spectrum of graphs*, Hexagon 2612.03806v1](https://hexagonmath.org/2612.03806v1). That paper establishes lexicographic multiplicativity of every minimal spectral point and reports failure of multiplicativity for some ordinary spectral points even with an edgeless inner graph. In particular, $\mathcal B$ is a proper subset of the ordinary spectrum. The profile criterion identifies precisely which points survive simultaneous approximation by normalized independence experiments.
