# Exponential monotone permanent projections for counting simple directed paths

This combines the counting question in [Grochow, §5](https://arxiv.org/pdf/1510.08417#page=9) with the path target in [Jukna, Problem 2](https://arxiv.org/pdf/1502.01865#page=19). For ordinary circuits a [direct argument](CountingPaths.md) also covers undirected paths. Here the source is a permanent.

**Theorem.** Let $s,t$ and $n$ internal vertices carry the complete directed graph. Suppose a permanent of order $m$, with entries nonnegative real affine forms in the arc variables, agrees on every bit input with the simple directed $s$–$t$ path polynomial. Then $m\ge 2^{\Omega(n)}$. Any strictly positive weights on the paths are allowed.

The proof even permits omission of any collection of non-Hamiltonian paths. Repeated variables in a term are allowed. Thus the issue is to detect presence of an arc, with no bound on how often a term uses it. In contrast with the case of tours, an internal vertex may be absent altogether.

## 1. Matchings carrying sets of arcs

Let $G$ be a bipartite multigraph with a perfect matching and delete every edge in no perfect matching. Each edge has a nonempty finite list of possible labels. A label is a **set** of target arcs, possibly empty. Choose any perfect matching and then one label independently on each selected edge. Assume that

1. the union of the chosen labels is always a simple directed $s$–$t$ path, and
2. every directed Hamiltonian $s$–$t$ path occurs among these choices.

Give each edge a fixed probability distribution on its list, with zeros allowed. For each matching $M$ let $h(M)$ be the expectation of the arc incidence vector under independent label choices.

**Lemma.** For $n\ge3$, $h(M)$ is affine in the incidence vector of $M$.

We will preserve both conditions throughout the proof, including at steps where the distributions themselves give probability zero to some labels. Every internal vertex has at least three different possible successors and predecessors by condition 2.

## 2. A rectangle identity for directed paths

Suppose the four sets $P_{ij}=U_i\cup V_j$ for $i,j\in\{0,1\}$ are simple directed $s$–$t$ paths. Then

$$
\mathbf 1_{P_{00}}+\mathbf 1_{P_{11}}
=\mathbf 1_{P_{01}}+\mathbf 1_{P_{10}}.
\tag{1}
$$

For each arc its positions of presence are a union of entire rows and columns. Only presence in exactly three positions can contribute a nonzero entry to the difference of the two sides. Any two such arcs occur together in at least one path, so these arcs together have indegree and outdegree at most one at each vertex. The signed difference has divergence zero, since every path has the same endpoints. A nonempty support must therefore be a disjoint union of directed cycles, with constant sign along each cycle. All arcs with positive sign occur in $P_{00}$ and all with negative sign in $P_{01}$. Neither can contain a cycle. This proves (1).

## 3. Reduction to a graph where disjoint edges extend

The following decomposition follows the [matching coloring argument](../AlgebraicComplexityFrontiers/CountingProjections.md). We induct on the number of vertices. In the disconnected case each component has a perfect matching. Split the components into two nonempty groups. Conditions 1 and 2 pass to either group by allowing one selected edge to supply all the labels from the opposite group in addition to its own. More precisely, fix a vertex in the retained group and augment the list on every edge at that vertex by taking unions with all possible opposite outputs. Exactly one augmented edge occurs per matching. Give these edges the distributions induced by their old choices and by independent labeling of a **fixed reference matching** on the opposite side. Every output of the augmented system is possible originally and conversely. Applying induction gives an affine expression for the expectation with the opposite matching fixed. Using (1) with a reference matching in each group and averaging, the full expectation is the sum of the two expressions minus their common reference value.

Suppose $G$ is connected with part size $r$, and there are two disjoint edges that cannot occur together. Delete their endpoints. Hall's theorem gives a nonempty left set $U$ with fewer than $|U|$ remaining neighbors. Its original neighborhood $V$ has size at most $|U|+1$. Equality with $|U|$ is impossible, because edges from outside $U$ into $V$ could never be used, contrary to connectedness and the pruning. Thus $|V|=|U|+1$ and $1\le |U|\le r-2$.

Every matching has exactly one crossing edge $e$ from outside $U$ into $V$. On the first side keep $U,V$ and merge the outside left vertices to a single vertex, retaining the crossing edges. On the second side keep both complements and merge $V$ to a single right vertex, again retaining the crossing edges. Only internal edges of the respective side and the crossing edges are kept. Preserve the identities of parallel edges. Both graphs are balanced and smaller. Original matchings correspond exactly to pairs of side matchings using the same crossing edge. For each $e$ fix reference matchings $P_e,Q_e$ on the two sides through $e$.

For a pair $P,Q$ through $e$ write $h_e(P,Q)$ for the expected vector on the original graph. Including the crossing label on just one side, (1) gives

$$
h_e(P,Q)=h_e(P,Q_e)+h_e(P_e,Q)-h_e(P_e,Q_e).
\tag{2}
$$

Indeed one can sample labels on the internal matchings and one common label at $e$ before applying (1) and averaging.

On the first side augment the list at each crossing edge $e$ by taking unions of its labels with all possible opposite internal outputs through $e$. Use the distribution coming from its old law and the opposite reference $Q_e$ with $e$ removed. Again the set of all possible output paths is unchanged. Induction gives one affine expression for $h_e(P,Q_e)$ valid simultaneously for all $e$. Do the same on the opposite side. The side incidence vectors are restrictions of the original one, and the last term in (2) is linear in the crossing indicators. This finishes the reduction.

## 4. The remaining graph

Now every two disjoint edges extend together. Group parallel edges into positions. A position can supply arc $a$ if some copy has some allowed label containing $a$. Distinct arcs with a common tail, or with a common head, are incompatible. Their supplying positions must meet, since choices on disjoint edges can be combined freely.

Fix one label for each individual edge. It suffices to prove affineness for every such fixing, since averaging the affine maps over independent choices for all edges gives the required map. The full lists are still used for compatibility arguments.

For $r=1$ the claim is immediate. For $r=2$ condition on which of the two underlying permutations occurs. Each such branch consists of independent choices of two parallel copies. By (1) its output incidence vector is a sum of a function of the first copy and a function of the second, adjusting by a reference constant. Each position belongs to just one branch, so the functions and branch constants are linear combinations of edge indicators.

Suppose $r\ge3$. Every vertex has at least three distinct neighbors. One neighbor contradicts connectedness and allowedness, since it would be reserved for this vertex. For a row with exactly two neighbors, call the two columns $V$. Every matching must use just one edge from the other rows into $V$. Such edges meet pairwise and hence share an endpoint by bipartiteness. A common column could never be matched to the given row. A common outside row would always be matched into $V$, isolating two rows and two columns. Both are impossible. The column argument is identical.

Call an arc exceptional if its presence indicator for the fixed labels is not affine on matching vectors. For such an arc $e$ there must be two disjoint positions $P,Q$ supplying $e$ even with the labels fixed. Otherwise it occurs at most once per matching and the sum of the corresponding edge indicators works.

Let $e=i\to j$. All other arcs leaving $i$ must be supplied at positions meeting both $P$ and $Q$. These are just the two opposite cross positions in their two-by-two square. At least two different alternative arcs leave $i$, by availability of all Hamiltonian paths, including when $i=s$. Hence **all** outgoing alternatives occur at a single cross position $p_e$. Indeed different alternatives cannot occur at disjoint positions, and even one alternative occurring at both would exclude the other. The same reasoning puts all other incoming arcs at $j$ at one position $q_e$. These conclusions refer to the full lists. In particular $p_e$ and $q_e$ either coincide or are disjoint.

This implies that no two exceptional arcs can have a common tail or a common head. Any alternative confined to one position has an affine presence indicator for the fixed labeling. Furthermore at each target vertex the sum of outgoing indicators minus the sum of incoming indicators is constant. If just one exceptional arc were incident there, its indicator would be affine too. Thus the exceptional arcs, if any, form disjoint directed cycles on internal vertices.

## 5. Excluding the cycles

Suppose a cycle has length at least three. The positions $p_e$ of its arcs meet pairwise, because for two different tails the respective alternative arcs to $t$ are incompatible. For each $e=i\to j$ choose a third cycle vertex $u$. If $f$ is the cycle arc leaving $u$, the chord $u\to j$ is an alternative both at the tail of $f$ and at the head of $e$. It occurs in some Hamiltonian path, so $p_f=q_e$. Hence $q_e$ meets $p_e$, forcing $p_e=q_e$. Following the chords shows all these positions are equal. Explicitly, for each $e$ the position $p_e$ equals $p_f$ at every tail other than $i,j$. For two consecutive tails one can use this relation starting at the second tail and taking the first as the third vertex.

Call the common position $p$. Use a matching with the fixed copy at $P$ supplying $e$. It cannot use $p$, since $P$ and $p$ meet and are distinct. But the path using $e$ must enter the cycle vertex set from outside at some first vertex. That entering arc is an incoming alternative and requires $p$, a contradiction.

It remains to exclude a two-cycle with arcs $e=i\to j$ and $f=j\to i$. Whenever $e$ occurs, the next arc out of $j$ must be an alternative to $f$, since the path is simple. Thus the matching must use $p_f$. Choose one of the two disjoint supplying positions $P,Q$ for $e$ that differs from $p_f$, and fix a copy there supplying $e$. This single edge cannot force use of $p_f$. If the positions meet, use of $p_f$ is impossible. If they are disjoint, choose another edge in the row of $p_f$ avoiding both its column and the column of the fixed edge. This is possible by the three-neighbor bound. It extends together with the fixed edge, again avoiding $p_f$. This proves the lemma.

## 6. Projection lower bound

Expand each positive summand in each affine entry of the permanent as a separate edge of a bipartite multigraph on the row and column vertices, collecting equal labels within an entry. Give constant terms the empty label and variable terms the corresponding singleton arc. The vector of variable presences in a product is the incidence vector of the union. On bits, all positive powers reduce to first powers. Uniqueness of the multilinear representative by triangular evaluation and positivity of every matching weight therefore give conditions 1 and 2.

The lemma with deterministic labels projects the matching polytope onto the convex hull of the supported paths. This matching polytope uses at most $O(m^2 n^2)$ inequalities, namely nonnegativity of each edge, together with the equations giving degree one at every vertex. Hall's theorem applied to positive entries and repeated subtraction of a minimum weight on a supported matching give the convex decomposition, also for parallel edges.

Maximizing the sum of path coordinates takes the face of Hamiltonian paths, as precisely those use $n+1$ arcs. Identifying $s,t$ and summing opposite directions projects this face onto the undirected tour polytope on $n+1$ vertices. The supporting equation and these projections cost no further inequalities. The [exponential extension lower bound for tours](https://arxiv.org/abs/1311.2369) gives $m^2 n^2\ge 2^{\Omega(n)}$, as required.
