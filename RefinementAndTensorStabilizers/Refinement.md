# Individualization towers, local parity and exact graph powers

Write $a(G)=|\operatorname{Aut}(G)|$ for a finite simple graph, respecting all given vertex colors. Use the diagonal vertex colors of stable $k$-dimensional Weisfeiler–Leman refinement, with ordinary color refinement at $k=1$. Equivalently two vertices have equal colors if Duplicator wins the bijective $(k+1)$-pebble game with one pair initially on them. In each round a pair is lifted or taken from the reserve, a bijection is announced, and Spoiler selects a point for that pair using the announced correspondence. Pebbled correspondences must preserve colors, equality and adjacency. We use the same convention between graphs and call the empty-position equivalence $k$-WL equivalence. See [Cai, Fürer and Immerman](https://vlsicad.eecs.umich.edu/BK/SAUCY/papers/opt.pdf) and the [bijective game formulation](https://drops.dagstuhl.de/storage/00lipics/lipics-vol326-csl2025/html/LIPIcs.CSL.2025.13/LIPIcs.CSL.2025.13.html).

Let $U_k(G)$ be the product of factorials of stable vertex-class sizes. In a tower, repeatedly mark a vertex with a fresh individual color, retaining the input colors and previous marks. Charge the size of its current stable class immediately before the mark. A complete tower ends at a discrete stable partition. Write $T_k(G)$ for the minimum product of charges over complete towers. Then
$$
a(G)\le T_k(G)\le U_k(G).
$$
Indeed the orbit sizes under successive point stabilizers multiply to $a(G)$ and are bounded by the charges. Refinement never merges earlier classes, so even the product on any one tower without repeated marks is bounded by $U_k$. Repeated marks can be omitted. Evaluating a specified tower takes $n^{O(k)}$ time, for example by computing winning game positions by iterative elimination using bipartite matching. This gives no such bound for minimizing over towers.

## 1. Rigid cubic graphs at linear dimension

**Theorem 1.** There are absolute constants $c,b>0$ and arbitrarily large uncolored, rigid, 3-connected, cubic, modularly prime graphs $G$ on $N$ vertices with
$$
T_k(G)/a(G)\ge 2^{bN}\qquad(1\le k\le cN).
$$
Indeed every complete tower must make linearly many marks in nonsingleton classes.

This is an existence result. Its ingredients include the parity construction of Cai, Fürer and Immerman, the multipedes of [Gurevich and Shelah](https://www.microsoft.com/en-us/research/publication/113-finite-rigid-structures/) and the individualization-refinement approach of [Neuen and Schweitzer](https://arxiv.org/abs/1705.03283). The estimate concerns products along individual paths including the optimum. It makes no runtime assertion about algorithms that can prune paths by other tests.

### Incidence graphs

Take a simple cubic bipartite graph $B$ between $n$ rows and $n$ variables. Use $A$ for its incidence matrix over $\mathbb F_2$, one row per row vertex. For all sufficiently large $n$ there exists such a $B$ which is 3-connected and has trivial part-preserving automorphism group, with
$$
\dim\ker A=O(\log n),\qquad
|N_B(J)|\ge (2-\delta)|J|\quad( |J|\le w=\lfloor\alpha n\rfloor),
\qquad \delta=1/16,
$$
for row sets $J$ and an absolute $\alpha>0$.

To see this, match the $3n$ row sockets uniformly to the $3n$ variable sockets. Simplicity has probability bounded away from zero, and conditioned on simplicity the labeled graph is uniform. The connectivity and asymmetry properties then hold with probability tending to one by the regular bipartite graph results of Ellingham and McKay–Wormald. See [Wormald, *Models of random regular graphs*, §3.2, including the references to Theorems 2.10 and 2.17](https://web.williams.edu/Mathematics/sjmiller/public_html/ntprob12/handouts/graphs/Womald_ModelsRandomGraphs.pdf#page=28). Only automorphisms preserving the two sides matter.

For $j$ given rows to have all their sockets matched into $t=\lfloor(2-\delta)j\rfloor$ given variables costs at most $(t/n)^{3j}$ in probability. Including the two choices of subsets bounds the failure probability at size $j$ by
$$
\binom nj\binom nt(t/n)^{3j}\le [C(j/n)^\delta]^j
$$
with absolute $C$, by $\binom ns\le(en/s)^s$ and $j\le t\le(2-\delta)j$. Choose $\alpha$ so $C\alpha^\delta<1/2$. The sum tends to zero by the summable geometric majorant and convergence at each fixed $j$.

For a kernel vector of weight $s$, the $3s$ selected sockets must meet exactly $3s/2$ rows in two sockets each. Thus the expected number of such vectors before conditioning is
$$
\binom ns\binom n{3s/2}3^{3s/2}\big/\binom{3n}{3s},
$$
zero for inadmissible indices. Put $x=s/n$ and write $h$ for binary entropy. An even bit triple, zero with probability $1-3x/2$ and uniform among weight-two triples otherwise, has each marginal of mean $x$. Its first two bits determine it, so
$$
h(3x/2)+(3x/2)\log_2 3\le 2h(x).
$$
By $2^{mh(j/m)}/(m+1)\le\binom mj\le 2^{mh(j/m)}$, the expectation is at most $3n+1$ at each weight. Markov's inequality bounds the total kernel size by $n^4$ with probability tending to one. The desired properties therefore coexist.

### Small systems of consequences

Let $\beta=1-2\delta=7/8$. Every sum of $j\le w$ rows has support of size at least $\beta j$, since at least $2|N_B(J)|-3j$ variables occur exactly once. Put $h_0=\lfloor\beta w/2\rfloor$. For each variable set $S$ of size at most $h_0$ put
$$
L(S)=\{y\in\mathbb F_2^n: |\operatorname{supp}y|\le w,\quad
\operatorname{supp}(A^\top y)\subseteq S\},\qquad
V(S)=\big((A^\top L(S))|_S\big)^\perp,\qquad d(S)=\dim V(S).
$$
Here $y$ has row coordinates. Its weight for $y\in L(S)$ is at most $|S|/\beta\le w/2$. Consequently $L(S)$ is a subspace, since sums still meet the cutoff. For $S\subseteq T$ of allowed sizes, restriction maps $V(T)$ **onto** $V(S)$. Indeed the annihilator of the projected space consists of equations on $S$ whose zero extensions belong to $(A^\top L(T))|_T$, exactly $(A^\top L(S))|_S$.

We have the uniform estimate
$$
d(S)\ge |S|/4.
$$
Let $J$ be the union of supports of vectors in $L(S)$. A uniform such vector has expected weight $|J|/2$, and its image under $A^\top$ has expected weight at most $|S|/2$. Hence $|J|\le |S|/\beta\le w$. On the row coordinates $J$ the conditions of vanishing outside $S$ have rank at least $(|N_B(J)|-|S|)/3$. Indeed a basis of rows of $A_{J,\overline S}$ must cover every nonzero column and each basis row covers at most three. Thus
$$
\dim L(S)\le |J|-\frac{(2-\delta)|J|-|S|}{3}
\le \left(\frac{1+\delta}{3\beta}+\frac13\right)|S|<\frac34|S|
$$
for nonempty $S$, proving the estimate also with the empty case included.

### Realizing the checks without vertex colors

Choose variable coordinates $P$ on which restriction is injective on $\ker A$, with $|P|=\dim\ker A$ by linear algebra. For each row $r$ use four middle vertices indexed by even bit triples on $N_B(r)$, and six outer vertices $(r,x,i)$ indexed by an incident variable $x$ and a bit $i$. Each middle vertex meets its three selected outer vertices. The resulting row graph is a once-subdivided $K_4$. For each variable $x$ create two vertices $(x,0),(x,1)$ and join each $(r,x,i)$ to $(x,i)$.

This cubic graph is 3-connected. If at most two vertices are deleted with at most one in each row graph, every row graph remains connected. Discard temporarily each variable for which a variable vertex or one of its adjacent outer vertices was deleted. At most two variables are discarded, so the other variables connect all rows by 3-connectivity of $B$. Every surviving discarded variable vertex still has a neighbor in a row. If two deletions hit one row, all other rows and all variable vertices stay connected by connectivity of $B-r$. Each surviving outer vertex in that row reaches its variable and each surviving middle vertex has a surviving outer neighbor.

Replace every variable vertex by a triangle, except that $(x,0)$ for $x\in P$ is replaced by a cube graph with one vertex removed. Attach its three former neighbors bijectively to the three degree-two vertices. For $x\notin P$ use matching incidence labels on both triangles. These are 3-sums at cubic vertices with $K_4$ or the cube, each 3-connected. For clarity, deleting a vertex from each of two 3-connected graphs and matching their three neighbors preserves 3-connectivity. After one further deletion on each side both sides remain connected and one link survives. With two further deletions on one side, the intact opposite side acts as a connected substitute for the removed vertex. This proves the claim, and the resulting $G$ has $N=16n+4|P|$ vertices.

The variable pieces are precisely the connected components of the edges on triangles or squares, ignoring isolated vertices. Indeed the rows have girth six. A cycle crossing a piece uses two distinct attachment edges, a positive-length path inside and a path between distinct outer vertices outside of length at least two. Every edge of a cube minus a vertex lies on a remaining square. Removing the pieces leaves the separate row graphs. Their incidence with the pieces recovers $B$, since the two pieces for each variable are grouped by identical row neighborhoods, and different variables with identical neighborhoods would violate asymmetry. Thus an automorphism fixes each row and variable. Its only choices are swaps of variable pieces with the same shape. These fix the outer images by incidence, hence the middle images by the bit triples. Each triangle or punctured cube map is determined by its three attachment images, as one also sees by labeling the deleted cube vertex $000$ and its neighbors by the unit vectors. The swap vector belongs to $\ker A$ by even parity at every row and vanishes on $P$. Thus $G$ is rigid.

A proper nonsingleton module in a connected cubic graph has size at most three, since an outside neighbor meets every member. Two members alone would be interchangeable. At size three, all outside neighbors use up their degrees in the module, so connectivity forces every outside vertex to be such a neighbor. This gives at most six vertices in total. Rigidity and size therefore give modular primeness.

### A tower must spend linear dimension

Associate to any vertex $v$ its coordinate set $I(v)$, consisting of the three variables of its row for a middle vertex and just $x$ for an outer vertex $(r,x,i)$ or a vertex in either piece for $x$. A flip assignment acts on a middle vertex by adding an even triple, on an outer vertex by adding the bit of $x$, and on the two triangles of an unpinned variable by exchanging corresponding vertices if its bit is one. On pinned variables use bit zero.

At a tower prefix let $S$ consist of $P$ and all coordinate sets of marked vertices. Suppose $|S|+3(k+1)\le h_0$. For each vertex $v$ its stable class has size at least
$$
2^{d(S\cup I(v))-d(S)}.
$$
In fact take any assignment from $V(S\cup I(v))$ vanishing on $S$. Its image of $v$ is indistinguishable from $v$. To prove this, maintain an assignment in $V(T)$ vanishing on $S$, where $T$ consists of $S$ and all pebbled coordinate sets. It realizes the pebbled correspondences. After lifting a pair restrict the assignment. To announce a bijection, separately extend it for each possible coordinate set of a new vertex, using surjectivity. Use the extension on the whole corresponding collection of vertices, preserving their roles and incidence labels. These collections are invariant under the indicated translations, which preserve even parity whenever a triple is involved because the single row equation belongs to the local consequences. Hence the pieces of the announcement form a bijection. After selection keep just the extension for the chosen collection. Adjacencies and nonadjacencies among pebbled vertices are preserved since all common coordinates agree, and all marks are fixed. This proves the game claim. Distinct assignments in the indicated fiber give distinct images of $v$, proving the bound.

Put $s_0=\lfloor h_0/2\rfloor$ and take $3(k+1)\le h_0-s_0$. Append marks of all remaining vertices after termination, all at cost one, and take the **first** prefix reaching $s_0$. Up to and including the crossing mark the displayed bounds telescope, yielding
$$
\text{tower product}\ \ge 2^{s_0/4-d(P)}\ge 2^{s_0/4-|P|}.
$$
Each dimension increment is at most three, so linearly many increments are positive. The constants in the theorem now follow from $h_0=\Theta(n)$ and $|P|=O(\log n)$. $\square$

**Corollary 2.** For infinitely many $N$, a single $k$-WL equivalence class contains $2^{\Omega(N)}$ pairwise nonisomorphic graphs satisfying Theorem 1 simultaneously for all $k\le cN$, after decreasing absolute constants if needed.

**Proof.** Enlarge $P$ to size $\lfloor s_0/8\rfloor$. For each $f\in V(P)$ use the punctured cube at bit $f(x)$ of each $x\in P$ and a triangle at the other bit. Use consistent port identifications for each shape across the family. Rigidity still holds, and the tower estimate retains exponent at least $s_0/8$. Between graphs for $f,g$, start the empty game with assignment $f+g\in V(P)$ and maintain this restriction in place of zero on $P$. A flip there identifies equal shapes in the two graphs. All other game arguments are unchanged. A genuine isomorphism, by recovery of the incidence graph, must realize $f+g$ as the restriction of an element of $\ker A$. Thus there are at least $2^{d(P)-\dim\ker A}$ isomorphism types, as required. $\square$

**Canonical recovery of the parity data.** The graphs in Corollary 2 have polynomial-time canonical forms, as do all bounded-degree graphs by [Babai and Luks](https://ix.cs.uoregon.edu/~luks/CanLabel.pdf). There is also an explicit description of the data that distinguish these examples. Recover the incidence graph with its two sides and pin set, and canonically label this bounded-degree structure. The sides and pins can, for example, be encoded by pendant paths of three different fixed lengths at the old cubic vertices. The realizing identification of the old vertices is unique by asymmetry. Arbitrarily number the two pieces at each variable by bits. The neighbor triples of the four middle vertices at row $r$ have a common parity $b_r$ in these coordinates. Record also the bits $g$ carrying the punctured cubes at the pinned variables. The complete remaining invariant is the coset
$$
(b,g)+\{(At,t|_P):t\in\mathbb F_2^n\}.
$$
Indeed renumbering the pieces adds exactly the indicated vector, and equality of the adjusted data identifies every row and all attachments by the shape and incidence rules. A fixed least representative is obtained by testing successive coordinate choices by linear elimination. Rebuilding from that representative gives a canonical copy. This describes how to recover the distinctions between exponentially many types within the single refinement class.

## 2. Canonization from the mean tower defect

**Theorem 3.** Fix any isomorphism-equivariant rule selecting a nonsingleton stable class at every nondiscrete prefix, evaluable in $n^{O(k)}$ time. Choose each next vertex uniformly in that class. Write $D$ for the resulting product of charges divided by $a(G)$. There is a deterministic algorithm producing a canonical form with a realizing labeling, generators of the full automorphism group and its exact order in time
$$
n^{O(k)}\,\mathbb E D .
$$
In particular polynomial mean defect suffices for polynomial-time canonization at fixed $k$, without supplying the group or a defect bound.

**Proof.** Consider the full tree branching on every vertex in the selected class. Its automorphism group action inherited from $G$ is free on leaves, since a fixed leaf gives a discrete marked graph. The probability of a leaf is the reciprocal of its charge product. Hence
$$
\mathbb E D=\#\{\text{leaves}\}/a(G)
=\#\{\text{orbits of leaves under }\operatorname{Aut}(G)\}=:L(G).
$$
This holds with any given prefix and its stabilizer, writing $L(X)$ for the count at a node $X$ including the prefix in the structure. If $v$ runs over orbit representatives in the selected class at $X$, then
$$
L(X)=\sum_v L(X[v]).
$$
There are at most $(n+1)L(X)$ orbits of descendant nodes including $X$, since each extends to a leaf and the depth is at most $n$.

First suppose generators of the group at $X$ are known. To test isomorphism to a proposed target $Y$ with the same prefix length, choose any one vertex of the target selected class. Try as its preimages just the orbit representatives in the source selected class. Recurse on the marked pair using the appropriate point stabilizer on the source. Equivariance makes this complete, since an isomorphism can be precomposed by any source automorphism. Reject inconsistent prefix colors, mismatched discreteness or other incompatible data, and at discrete nodes match the ordered stable colors and verify the map. Stable colors can be given invariant names by ordering the refinement signatures at every round. Each visited source node belongs to a distinct orbit in the source subtree. Thus the test, returning an isomorphism on success, costs $n^{O(k)}L(X)$ using standard polynomial-time permutation group operations of [Furst, Hopcroft and Luks](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0).

Now proceed without generators. At a discrete node use its stable ordering and the trivial group. Otherwise choose any remaining child $X[v]$, recursively solve it and apply the preceding test with this solved child as source to every remaining child. The positive targets form exactly its orbit at $X$. Remove this orbit and continue. For the first such child the stabilizer generators and the obtained transporters to its orbit generate the entire group at $X$ by orbit-stabilizer, also giving the order. Take the least canonical encoding among representative children, dropping the last mark from each returned labeled graph before comparison. This retains a realizing labeling and is invariant because all child orbits were represented. At each node the work outside recursive calls costs at most $n^{O(k)}\sum_v L(X[v])$ over the representatives. The sum of these counts at each recursion depth is at most $L(G)$, which proves the time bound. $\square$

A different guarantee needs only **one supplied source tower**. If its product is $B$, a trial for isomorphism to a target follows the source tower, choosing at each target step uniformly in the matching stable class, rejecting incompatible class sizes, then checking the final map. On isomorphic inputs the success probability is exactly $a(G)/B$. Each isomorphism determines a successful path of probability $1/B$, distinct isomorphisms give distinct paths by discreteness, and every successful path realizes an isomorphism. On negative inputs success is impossible. This separates a sufficient randomized search condition from the deterministic mean bound above.


## 3. Exact formulas for mixed graph powers

Take graphs $H_1,\ldots,H_m$ of the same order $n\ge2$. We use either their disjoint union $F$ with all $H_i$ connected, or the following graph $F=P(H_1,\ldots,H_m)$ allowing disconnected $H_i$ and requiring $m\ge3$. Put a copy of $H_i$ on vertices $v_{i,u}$ and use two additional vertices $a_{i,u},b_{i,u}$ for each $u\in V(H_i)$. Give block $i$ two hubs $x_i,y_i$. Use three global anchors $g_1,g_2,g_3$ forming a triangle. Omitting repeated indices within a block, the other edges are exactly
$$
vx,\ va,\ vb,\ ay,\ ag_1,\ bx,\ bg_2,\ xy,\ xg_1,\ xg_3,\ yg_2,\ yg_3,
$$
where edges between indexed vertices use the same $u$. This graph has $3mn+2m+3$ vertices.

**Structural properties.** The graph $P$ is 3-connected and modularly prime. Every nonanchor has three internally disjoint paths to the three distinct anchors. Use the three arms from $v$ through $a,b,x$, from $a$ use its direct anchor, $y g_3$ and $v b g_2$, and from $b$ use its direct anchor, $x g_3$ and $v a g_1$. Each hub uses both direct anchors and the other hub. The surviving anchors form a nonempty clique after at most two deletions.

A module is a set seen uniformly by every outside vertex. Any module avoiding the anchors lies in one of the five types $v,a,b,x,y$, since their anchor neighborhoods are distinct. Different vertices of any one type have different neighborhoods outside the type, so such a module is trivial. A module containing two anchors contains a nonanchor distinguishing them. Now suppose it contains an anchor and a nonanchor in block $i$. In each other block it contains every neighbor there of that anchor, since these distinguish the pair. In particular it contains all vertices of one type among $a,b,x$ in at least two other blocks. Every $v$ in either of those blocks distinguishes two of these vertices across blocks, and the corresponding $a,b$ then distinguish the $v$ vertices across blocks. Both $g_1,g_2$ distinguish appropriate satellites from $v$, and $g_3$ distinguishes an anchor from $v$. Finally each remaining satellite or hub distinguishes some anchor from a $v$ in a different block, forcing all satellites and hubs, then all $v$. This proves primeness.

Ordinary color refinement recognizes the anchors and types. The maximum-degree pair $g_1,g_2$ has degree $mn+m+2$, exceeding $2m+2$ for $g_3$, $2n+3,n+3$ for $x,y$ and at most $n+2$ otherwise. Only $g_3$ sees both maxima. The two maxima are distinguished by the degrees of their respective hub neighbors, which are also adjacent to $g_3$. The five types now follow by anchor neighborhoods. The matched hubs identify the blocks and each $v$ has a unique neighbor of type $a$ and one of type $b$. Thus all isomorphisms between blocks extend, and their satellite extensions are forced.

**Theorem 4.** Let $r_D$ count the blocks in each isomorphism type $D$, and let $m_E$ count the blocks in each $k$-WL equivalence type $E$. In either construction
$$
a(F)=\prod_D r_D!\prod_i a(H_i),\qquad
T_k(F)=\prod_E m_E!\prod_i T_k(H_i).
$$
For each $E$ write $c_{E,j}$ for the stable vertex-class sizes in a representative. Then
$$
U_k\left(\bigsqcup_i H_i\right)=\prod_{E,j}(m_E c_{E,j})!,
\qquad
U_k(P)=\prod_E(m_E!)^2\prod_{E,j}\big((m_E c_{E,j})!\big)^3.
$$
In particular a homogeneous power has **exactly** $m!T_k(H)^m$ as its optimum, including for the prime construction on disconnected $H$. For mixed powers the defect is the product of local defects multiplied by the multinomial factors $\prod_E(m_E!/\prod_{D\subseteq E}r_D!)$.

**Proof.** The group formula follows from the structural properties or connected-component recognition. We detail the color comparisons.

* A winning local game in one block lifts while fixing the exterior and hubs. Project a pebble on any $v,a,b$ to its index $u$ in that block, applying each local bijection simultaneously to all three types. Treat as individually marked each $u$ for which at least one of its three representatives was marked. Repeated projections are allowed. Equality of indices and the type labels govern every added edge. In the disjoint case there is just one representative per index. Local winning games between untouched equivalent blocks also lift by exchanging them, playing independently in the two directions. In particular the first announced local bijection matches vertices of equal pointed colors. Conversely a winning pointed position always gives unpointed equivalence by forgetting the pair.
* Within a block whose $v$ vertices form a union of stable classes, global equivalence of two $v$ vertices implies local equivalence on the $v$ subgraph with its actual marks. Simply restrict the winning bijections to this set. Every winning announcement matches equal stable vertex colors, since each possible new pair alone must be winning.
* Before marking, a global match of $v$ vertices also forces a local pointed match between their respective blocks. For $k\ge2$, with one pair retained on $v$ vertices, each winning announcement must map the entire corresponding $v$ sets onto each other. In the prime graph membership in the same block is tested by a common neighbor of type $x$, using a third pebble. In the disjoint union it is tested by reachability, walking a path while keeping its endpoint pebbled and alternating the two other pebbles. Such tests may discard all other pairs. This restricts global play to local play as long as some pair remains. If all pairs are lifted, restart with the original winning pointed position as a virtual pair, use an additional pair to obtain a restricted announcement, and forget the virtual pair before continuing. A match of $x$ hubs forces an unpointed local match by restricting the next announcement to their $v$ neighbors and continuing in the same fashion. Matches of $y$ or satellites force the corresponding $x$ or $v$ matches by their unique neighbors of the required type.
* For $k=1$, the global stable classes on the $v$ vertices already form an equitable partition under edges between $v$ vertices. A shared $x$ color forces equal counts of every such class in the two blocks, and a shared $v$ color in the prime graph forces a shared $x$ color. In the connected disjoint case a shared vertex color forces the same set of colors throughout the two components by following edges. The class counts in each are determined up to a common factor by edge balance between adjacent colors, and the orders are equal. In both settings equal counts and equitability give the local two-pebble strategy. With one pair retained, match the neighbors and nonneighbors in each class separately, respecting equality. With none retained, just match the classes. Unique neighbors again handle satellites and the other hub.

These comparisons prove the factorial formulas. For a lower bound on tower cost, project each block's tower to its local indices, discarding hubs and repeated marks. Each projection must discretize by the within-block lifting argument, and each projected step costs at least the local charge. At the first mark anywhere in an untouched block of type $E$, the charge includes an extra factor equal to the number of untouched blocks of that type. Indeed an exchange with each of them transports the whole local class to equally many indistinguishable vertices there, or just transports the chosen hub. At most one block of each type can remain untouched at termination by the same exchange. This proves the lower bound.

In $P$, individualize the $x$ hubs within each type until all are distinguished, at cost at most $\prod_E m_E!$. This separates the $v$ sets and the $y$ hubs. Performing optimal local towers on the $v$ vertices now costs at most the product of their local costs and also separates all satellites. For the disjoint union, process components successively with their optimal local towers, using one arbitrary mark of local cost one if a tower is empty. The first mark costs at most its local charge times the remaining multiplicity of its type, by the initial color comparisons and monotonicity. Each marked component separates from every other by distances to its unique mark, already by ordinary color refinement. Later marks in that component therefore cost at most their local charges. This proves the upper bound. $\square$

For example, choosing one block from each of $m$ distinct types in Corollary 2 incurs the full extra $m!$ in tower defect while leaving the resulting prime graph rigid. Given the blocks and their canonical forms, sorting them, realizing the sort by the supplied labelings, and attaching the fixed extra vertices if needed canonizes either construction. The product formula for $a(F)$ then needs only the local orders.


## 4. An explicit family from independent port pairs

The following construction gives a smaller exponent in exchange for an explicit graph for each pair of parameters. Fix $k\ge1$, $m\ge7$, $r=2k+6$. Make a cubic bipartite base on $s=2r^2$ vertices with two vertices $L,R$ per cell of $\mathbb Z_r^2$. Each $L$ meets the $R$ in the same cell and in the preceding cell along each of the two axes. Each row and column is a cycle, with perpendicular cycles meeting in a cell. The base is 2-connected since after one deletion every row and column remains connected and each intersection remains nonempty. After any at most $k+2$ deletions the intact rows and columns together form a connected set of at least $s-2(k+2)^2>s/2$ vertices. Thus there is a unique component of more than half the base, nested by inclusion as the deleted set grows.

Use the parity row graph of Section 1 at each base vertex, with its three incident edges as coordinates. Across each base edge join the two corresponding outer pairs by a matching. In $X_0$ the bits agree across every matching, in $X_1$ they disagree across one chosen edge only. At a distinguished base site $z$ remove the zero middle vertex, obtaining $Y_0,Y_1$. Their three ports are its former neighbors, ordered consistently. The following facts give the required control.

1. Both $X_b$ are 3-connected. Two deletions in one site leave the rest joined by connectivity of the base minus that site, and each surviving middle there reaches an outer and thence the rest. With at most one deletion per site each site stays connected. At most one entire intersite matching can be lost, and the base has no bridge.
2. The two $Y_b$ are nonisomorphic even without port labels. Any isomorphism would extend to the $X_b$ by restoring the missing vertex at the three degree-two ports. In $X_b$ the **edges** on 6-cycles recover the sites. A cycle using at least three matching edges has length at least nine since each internal passage takes at least two edges. With two matching edges it crosses and recrosses one base edge, requiring internal paths of length at least four between opposite outer vertices on both sides. Each site is a subdivided $K_4$ with all its edges on 6-cycles. Hence an isomorphism permutes sites and incident coordinates, with a possible flip at each **incidence**. The number of such flips at each site is even by the middle triples. Over all base edges the sum of the two endpoint flips equals the change of twist parity, which is odd, a contradiction.
3. With the ports given distinct matching colors the two $Y_b$ are $k$-WL equivalent. Choose the original twist away from $z$. Maintain even translations at each site, zero at $z$, which respect all intersite matchings except one edge in the large component remaining after deleting $z$ and all pebbled sites. Initially the base minus $z$ is connected. Lifting a pair enlarges the free component. For **each possible next site** move the exceptional edge within that component to an edge in the new large component after additionally deleting that possible site. This is possible by nesting. Moving between consecutive incident edges toggles their two coordinates at the common free site, leaving previously pebbled images unchanged. For the announcement take just the map on each possible site from its own proposed translation system. These separate bijections together are a bijection. When a site is chosen retain its whole proposed system. All pebbled relations are respected and the ports stay fixed.

Make three disjoint $m$-cycles with aligned indices. At each index add three connector vertices, each joined to the corresponding cycle vertex. Place a copy of each $Y_b$ there, joining each port to the connector in its position. The resulting graph $Q$ is cubic of order $(20s+4)m$. It is 3-connected. Indeed replace each $Y_b$ temporarily by a single vertex meeting the three connectors. This spine survives two deletions connected. When each cycle loses at most one vertex, the surviving cycles are joined through an index untouched anywhere. Each surviving added vertex reaches a surviving cycle vertex at its own index. A center has three disjoint arms, and a connector whose own cycle neighbor was deleted has two alternative paths through different centers to the other two cycles. With both deletions in one cycle, its remaining vertices reach the intact two through their indices. The 3-sum argument from Section 1 now applies.

To recognize the pieces in $Q$, take the subgraph of **edges** on 6-cycles. The preceding cycle estimates still apply, and paths between distinct ports inside a piece take at least four edges, since their single internal middle neighbors are distinct and going outside the site and back also requires at least four edges. A cycle leaving a piece must additionally traverse two attachment edges and a positive-length path between distinct connectors. The remaining spine alone has no cycles of length at most six. Thus the 6-cycle edges give intact sites and the single subdivided triangle remaining at each puncture. The ports are exactly vertices off these cycles adjacent both to a subdivided triangle and an intact site. The induced graph on all cycle vertices plus the ports now has components precisely the pieces $Y_b$. In particular the automorphism group preserves the two kinds separately. The graph has girth six, hence is modularly prime. Indeed size-three modules are excluded as in Section 1 and a two-vertex module in a cubic graph would yield a triangle or a square.

**Proposition 5.** Every complete tower on $Q$ has defect at least $2^m$.

**Proof.** At every untouched pair, even with arbitrary marks outside it, the port games exchange the two pieces while the remainder stays fixed. The two directions can be played independently. Thus all $m$ pairs must be touched. At a first touch the orbit of the chosen vertex under the current point stabilizer lies in pieces of the same kind. Each image lies in an untouched pair, since the pairing is recognizable by common connector sets. On every such pair the first announcement of the exchange game injects its orbit vertices into equal-colored vertices of the opposite kind. These are outside the orbit. The charge divided by the orbit size is therefore at least two. All other ratios are at least one, proving the claim by orbit-stabilizer. $\square$

## 5. Spectral and decomposition products

For the adjacency matrix $A_G$ split the rational vector space into $\ker f(A_G)$ for distinct irreducible factors $f$ of its characteristic polynomial. This is a direct sum by diagonalizability. Write $D_i$ for the dimensions and define
$$
M(d)=\prod_{p\ \mathrm{prime}}p^{\sum_{j\ge0}\lfloor d/(p^j(p-1))\rfloor}.
$$
Automorphisms act faithfully on the sum and each image is a finite rational linear group. By [Minkowski's theorem as presented by Serre](https://www.college-de-france.fr/media/jean-pierre-serre/UPL3821667391778701726_6___Bounds_for_the_orders.pdf) and Lagrange's theorem,
$$
a(G)\mid\prod_i M(D_i)\mid\prod_i (2D_i)!.
$$
For the second divisibility compare each valuation term with $\lfloor2D_i/p^{j+1}\rfloor$. Real eigenspace dimension factorials alone fail already on $K_2$.

Under $m$ disjoint repetitions every $D_i$ scales by $m$. For each $d\ge1$,
$$
m!\, M(d)^m\mid M(md).
$$
Indeed every valuation term at $md$ dominates $m$ times the old term. Starting at the first denominator $p^j(p-1)>d$ the old terms vanish, and the successive denominators are at most $pd,p^2d,\ldots$, supplying the valuation of $m!$. Likewise $(mc)!/(c!)^m$ is divisible by $m!$ for $c\ge1$ by permuting the equal-sized parts of ordered partitions freely. Thus either spectral product and the stable factorial bound grow by at least the wreath product factor on homogeneous disjoint powers. The two spectral bounds already exceed $a(K_2)$.

Finally suppose a covering family of bags indexed by a nonempty forest is equivariant under graph automorphisms and respects disjoint repetitions. The forest automorphism order times the product of all bag factorials bounds $a(G)$ because the kernel on the forest embeds into the product of the bag symmetric groups. If the forest has $q_j$ trees of each tree type, the bound on $m$ copies equals its original $m$th power times
$$
\prod_j (m q_j)!/(q_j!)^m.
$$
This gives the exact factor $m!$ for a single tree, and at least $m!$ in general. No efficiency assumption on obtaining such decompositions is implicit. For any of these bounds, a strict defect $d>1$ at a connected graph gives defect at least $d^m$ on its disjoint powers, since the true group grows by exactly the wreath product factor.

