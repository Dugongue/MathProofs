# Exact bipartite matching through sparse cuts and expanding pieces

Given a red–blue bipartite graph with $n$ rows and $n$ columns and an integer $k$, we seek a perfect matching with exactly $k$ red edges. All algorithms here are deterministic. We use two kinds of decomposition, one depending on the requested quota and one that works simultaneously for all quotas.

**Theorem A.** A binary tree of cuts admits exact matching with bit cost $\operatorname{poly}(|G|)\exp(O(W))$, where $W$ is the maximum sum of boundary status entropies under the fractional quota constraint, as defined in Section 1. The bound uses one cut at a time, independent of the depth. Section 2 gives an automatic version for any polynomial list of candidate parts, including bounded unions of intervals in the single-permutation model. The algorithm never needs to evaluate a logarithm.

**Theorem B.** Suppose a red perfect matching and a blue spanning union of cycles form a cubic graph. Fix a positive rational $\epsilon$, a nonnegative integer $q$ and a constant $C$. Suppose there exists a partition into pieces satisfying the following conditions.

1. Each piece is a singleton or induces a graph of combinatorial Laplacian gap at least $\epsilon$ with at most $q$ edges to the rest of the graph.
2. The graph obtained by contracting the pieces and suppressing loops and parallel edges has treewidth at most $C\log(2n)$.

Then every attainable quota and witnesses for all of them can be found in deterministic polynomial time. **Neither the partition nor the tree decomposition need be supplied.** The pieces need not be balanced and no monochromatic perfect matching inside them is assumed. The algorithm can also return a valid solution table outside this promise, or report that the structural tests did not suffice.

This includes the case where the blue edges form one Hamiltonian cycle. It allows large pieces of unbounded treewidth and sparse cuts destroying global expansion. The expander input is the earlier [two-sided expansion theorem, Section 3](../ExactBipartiteMatchingExpansionAndNeutralSwitches/Proximity.md), including its extension to logarithmic endpoint distances. The [unrestricted quasipolynomial algorithm of Cong](https://hexagonmath.org/2612.10078v1) is not used. The [withdrawn polynomial-time claim](https://arxiv.org/abs/2604.01571) is not a premise either.

## 1. The state at a cut

Reject an out-of-range target and handle the empty graph directly. Let $\mathcal P$ be the ordinary fractional perfect matching polytope with the additional equation that the sum of red variables is $k$. If it is empty, reject. Further rational linear constraints known to hold on all solutions may also be imposed if the resulting relaxation has polynomial-time rational feasibility with boundary conditions.

For a part $X$ of the vertex set record a status on each vertex of $X$.

* A row is matched inside, matched outside on red, or matched outside on blue.
* A column is matched inside or outside.

For $x\in\mathcal P$, the edge masses of the options give a probability vector $p_v(X,x)$, including zero options. A prescribed status means mass one on that option. Call a word of statuses admissible if $\mathcal P$ allows all these requirements simultaneously. Integral realizability of the word is not required. Define, using natural logarithms,
$$
        H_X=\max_{x\in\mathcal P}\sum_{v\in X} H(p_v(X,x)),
        \qquad H(p)=-\sum_a p_a\log p_a .
$$
Use $0\log0=0$. The tree in Theorem A has vertex singletons as leaves and disjoint union at each binary node. Take $W=\max_X H_X$ over its nodes.

At any fixed depth in the search for a word on $X$, at most $\exp(H_X)$ different prefixes can pass linear feasibility. Indeed choose a witness for each feasible prefix and average their witnesses uniformly. At every specified vertex the option masses of the average are exactly the marginals of the uniform prefix. By subadditivity of entropy the logarithm of the number of prefixes is at most the sum of those marginal entropies, bounded by $H_X$ since the average is feasible. This argument does not assume that any of the feasible prefixes can be completed integrally.

Thus ordinary branching, testing each extension by rational linear programming, generates all admissible words within $\operatorname{poly}(|G|)\exp(H_X)$ bit time. The same bound applies to all prefix nodes up to a polynomial factor for the depth. The basic tests use zero-one coefficients and integer right sides of polynomial encoding length.

At a node $X$, for each admissible word store attainable internal red counts. Only the vertices prescribed inside must be matched internally. Keep a witness per count. At a singleton the empty matching gives count zero precisely when its vertex goes outside. At an internal node $X=Y\sqcup Z$, try triples of admissible words and pairs of child counts.

1. Each vertex going outside $X$ must also go outside its child, with the same color if it is a row. Every vertex internal to its child must stay internal to $X$.
2. The remaining vertices are precisely the ones changing from outside their child to inside $X$. Match them across the children using only edges of the prescribed row colors. This is ordinary bipartite matching.
3. Upon success add the two child counts and the number of newly matched rows prescribing red. Keep the combined witness.

Every constructed partial witness has exactly the required internal vertices and red count. Conversely, a global quota solution induces admissible words everywhere, and its internal counts survive each test. Any stored witness with the same word and count can be used in its place, since the parent queries only the unmatched vertices and the requested crossing colors. This proves correctness for the all-internal root at $k$. Some partial witnesses may be globally useless. There is no requirement to determine their extendibility.

There are polynomially many nodes, at most $\exp(3W)$ triples per node and at most $(n+1)^2$ count pairs per triple. Ordinary matching and the stored bit strings cost polynomial time and space per test. There are no multiplicity claims.

## 2. Constructing trees for Theorem A

Suppose a polynomial-size list of candidate parts contains all singletons and the full vertex set. For a prescribed cap $B$ on the number of surviving prefixes per depth, use breadth-first search for each part, stopping as soon as the cap is exceeded. Discard that part, not the matching instance. In increasing order of size label the remaining singletons usable, then label a remaining part usable whenever it is the disjoint union of two usable parts. Pointers recover a tree whenever the full set is usable. If no such tree is found one may double $B$ and repeat up to the desired limit. The work is polynomial in the graph and list sizes and in the last cap. The result holds even under a bound on actual feasible prefix counts rather than on $H_X$.

For example, given a cyclic order on the vertices, list all unions of at most $p$ circular intervals for a fixed positive integer $p$. There are at most $(2n+1)^{O(p)}$ choices. This yields polynomial time provided **some** such tree has $W=O(\log(2n))$. One can also use nontrivial leaves whose full internal tables can be found efficiently.

For fixed $x$ there is a symmetric submodular upper comparison. At each row make one probability distribution per color by putting its edge masses at the opposite endpoints and all unused mass at the row itself. For a column use its ordinary distribution on neighbors. Denote these distributions by $\nu$. Then $\sum_\nu h(\nu(X))$ with $h(t)=-t\log t-(1-t)\log(1-t)$ is symmetric submodular by concavity and additivity of each measure. It bounds the sum of the two shores' status entropies for that $x$ and is at most twice that sum. For a row the two indicators of an external red or blue edge determine its status. Their individual entropies sum to between once and twice their joint entropy. Taking a maximum over varying $x$ does not formally preserve submodularity.

**Interior quotas on cubic inputs.** On the cubic graph of Theorem B suppose $\eta n\le k\le(1-\eta)n$ with fixed $\eta>0$. For the basic relaxation, the existence of a tree with $W=O(\log(2n))$ now suffices without a list of candidate parts. Use the graph on rows joining two rows whenever they share a column. Its maximum degree is at most six.

Indeed give each red edge mass $k/n$ and each blue edge $(1-k/n)/2$. This is feasible. For a pair of rows separated by a tree cut, consider a column they share. If it lies inside, it incurs positive entropy bounded below in terms of $\eta$. Otherwise the inside row incurs such entropy, even when all its neighbors are outside, since both colors occur. Each charged vertex accounts for only constantly many row pairs. Restricting the tree to row leaves therefore gives a binary decomposition with $O_\eta(W)$ row-graph edges across each cut.

We use two elementary tree conversions. If every tree edge separates at most $w$ graph edges, give each tree node a bag containing the endpoints of graph edges crossing its incident cuts, adding its own vertex at a leaf. This is a tree decomposition of width at most $6w+1$, since occurrences for each vertex are the union of its paths to neighbors. Conversely, given a tree decomposition of width $s$ of a graph of maximum degree $\Delta$, attach each graph vertex as one leaf at a bag containing it. Refine the tree to binary, copying bags as needed, and prune unused branches. Each new cut has at most $\Delta(s+1)$ crossing edges, or is a single leaf cut. Indeed every crossing graph edge has an endpoint in the separating bag, by connectedness of occurrences and existence of a bag covering that edge.

Apply [Korhonen's single-exponential treewidth approximation](https://arxiv.org/abs/2104.07463) to the row graph. For parameter $s$ it produces a decomposition of width at most $2s+1$ or certifies treewidth greater than $s$, in $2^{O(s)}$ times polynomial time. Increasing $s$ until success is polynomial in the logarithmic-width case. Use the second conversion and attach each column at an arbitrary neighboring row, refining the constant-size groups into binary trees. Across a cut respecting those groups, every crossing original edge determines a separated pair of rows with a common column, with bounded multiplicity. The resulting cuts have $O_\eta(W+1)$ crossing edges and the status method applies. The argument relies on the explicit uniform fractional point. It gives no constant-factor assertion for arbitrary near-endpoint quotas.

## 3. Solving a piece after bounded deletions

We prove the local assertion needed for Theorem B. Let $A$ be an induced piece of the promised spectral type. After deleting **any** bounded number $b$ of its vertices, we can compute all internal perfect matching counts of red edges and recover witnesses in polynomial time. Constants may depend on $b,q,\epsilon$.

For $U\subset A$ the spectral inequality applied to the centered indicator vector gives
$$
   |E(U,A\setminus U)|\ \ge\
     \epsilon |U|(|A|-|U|)/|A|
       \ \ge\ (\epsilon/2)\min(|U|,|A|-|U|).                 \tag{1}
$$
Let $H$ be the remaining induced graph. If it has no perfect matching the result is empty. Otherwise fix one and identify each matched pair to a vertex. Orient every edge from the index of its row to the index of its column. In this digraph every set of indices has outgoing and incoming cut sizes differing by at most $D=q+3b$. Indeed the corresponding rows and columns originally had equal degree sums in the entire cubic graph, and the total number of missing incidences in $H$ is at most $D$.

Order the strongly connected components topologically. At every component prefix the directed cut has only one direction, hence at most $D$ edges. Its union of matched pairs has at most $D+3b$ boundary edges inside $A$. Therefore each prefix or its complement in $A$ has at most $K=2(D+3b)/\epsilon$ vertices. If $H$ has more than $2K$ vertices take the first prefix larger than $K$. Its final component $J$ leaves at most $2K$ vertices of $H$ outside it. All other cases have bounded size and can be solved directly.

Every perfect matching gives a permutation of the indices. Each permutation cycle stays within one component, so these components can be solved separately and their attainable red counts added by ordinary table convolution. We need only deal with the possibly large component $J$, also denoting its original matched vertices by $J$. Write $s$ for its side size. Its boundary in the original cubic graph has size at most
$$
                         D'=q+3(b+2K).
$$

We check constant two-sided expansion of the induced graph on $J$. For a nonempty set $X$ on either shore with $x=|X|\le s/2$, let $Y$ be its neighborhood there. Strong connectivity and the reference edges give $|Y|\ge x+1$ by an outgoing or incoming arc outside the corresponding index set. Apply (1) to $X\cup Y$. The complement contains at least $s-x\ge x$ vertices on the chosen shore. The edges from $X$ to outside $J$, and from $Y$ to outside $J$, cost together at most $D'$. Inside $J$ all crossing edges run from $Y$ to the remainder of the first shore. There are at most $3|Y|-(3x-D')$ such edges by the degree sums on $X$. Thus
$$
               (\epsilon/2)x\le 3(|Y|-x)+2D' .
$$
For $x\ge8(D'+1)/\epsilon$ the surplus is at least $\epsilon x/12$. For smaller $x$ the strict surplus of one suffices for a fixed positive expansion constant.

Finally each color has a perfect matching in the entire cubic graph. Its restriction to $J$ is missing only $O(D')$ pairs. In a two-sided expander admitting a perfect matching, any nonperfect matching admits an augmenting path of length $O(\log(2s))$. Indeed start at all free rows and form the alternating forward search. Until it reaches a free column, every column reached has a partner. Passing to those partners and retaining the free starts expands the reached row set geometrically until it exceeds half. Reverse the search from free columns. The two searches must meet, since the forward row set then has more than half the columns as neighbors by Hall. This gives an augmenting path by deleting repetitions. Repair the restricted matching one augmentation at a time. Thus both the minimum red count and the minimum blue count on $J$ are $O(\log(2s))$.

The two colors have maximum degree at most two, so each has an order with no crossing disjoint edges, by listing its path and cycle components separately. The hypotheses of [the earlier expanding sparse-color algorithm](../ExactBipartiteMatchingExpansionAndNeutralSwitches/Proximity.md) now hold. In that result logarithmic proximity and periodicity handle the middle, and an exterior determinant handles the logarithmic strips at both ends. This supplies the required spectrum and witnesses, with polynomial bit cost under the fixed constants here.

## 4. Recovering an unknown large-piece partition

We next remove the need to supply the partition. Test every candidate obtained as a connected component after deleting at most $q$ edges of the original graph. Every promised nonsingleton is listed because its boundary can be removed and (1) forces connectivity. Keep distinct candidates with at most $q$ boundary edges that pass the spectral test. There are polynomially many for fixed $q$. To test the gap exactly check positive semidefiniteness of the combinatorial Laplacian minus $\epsilon(I-\mathbf1\mathbf1^T/|A|)$ by rational elimination. Bit sizes are polynomial by the minor bounds for rational elimination.

Set $B=\max(1,\lceil2q/\epsilon\rceil)$. Call a candidate large if it has more than $3B$ vertices. For two large candidates $A,A'$ with $|A\cap A'|>B$, both $|A\setminus A'|$ and $|A'\setminus A|$ are at most $B$. Indeed (1) inside either candidate bounds the smaller side of this separation since its cut uses only boundary edges of the other candidate. Having intersection larger than $B$ is therefore an equivalence relation on the large candidates. For transitivity the middle set has more than $3B$ vertices and loses at most $B$ at each comparison.

Select one representative per class. Distinct representatives intersect in at most $B$ vertices. Only a bounded number of representatives can contain any fixed vertex $v$. Each such representative contains a connected set of $B+1$ vertices through $v$, chosen by growing a tree within it. These sets must be distinct and all lie in the radius-$B$ ball around $v$, of bounded size in a cubic graph. Write $R$ for a constant bound on their number.

Every large candidate $A$ meets at most $1+qR$ representatives. Apart from its own class, any such representative has size greater than $3B$ but intersection of size at most $B$, so it contains an endpoint of a boundary edge of $A$ by connectivity. In particular each representative loses at most $qRB$ vertices if we assign each vertex in their union to an arbitrary one of the representatives containing it. Discard empty assigned parts and make vertices outside the union singletons. Each new part now has only a bounded number of boundary edges and is obtained from a known expander piece by bounded deletion, or is a singleton. The new parts need not be connected.

## 5. Controlling the new quotient

Fix the unknown original partition for this proof only. Give each new part a **support** consisting of its entire representative before assignment, or the singleton itself. Each support is connected. Each original piece meets only boundedly many supports. For a large piece the preceding bound handles representatives, and at most $B$ vertices lie outside its own representative. For any smaller piece use the bound $3B(R+1)$.

In an original quotient tree decomposition replace each occurrence of a piece by the list of new parts whose supports meet it. This increases the bag size by at most a constant factor. Each new part occurs on a connected set of bags, since the original pieces meeting its connected support induce a connected subgraph of the old quotient. Their occurrence subtrees intersect along every edge of that subgraph. Each edge between two new parts comes from an original edge, so its ends are together in a new bag whether the old parts were equal or adjacent. This proves the claimed logarithmic treewidth for the constructed quotient. Using just the vertices left after assignment in place of the full supports could lose connectedness.

Run Korhonen's algorithm on this new quotient up to the resulting logarithmic bound. The bound can be taken as $(C\log(2n)+1)$ times the maximum of $1+qR+B$ and $3B(R+1)$, rounded up using any larger integral estimate. If a decomposition is not found, report that this method did not apply. Otherwise the bounded quotient degrees and Section 2 give a binary tree on the new parts with only $O(\log(2n))$ original edges across each cut, since also the multiplicity of each quotient edge is bounded. At most logarithmically many vertices at each node can have noninternal status. List all statuses on these vertices without any quota filtering. At a leaf delete its external vertices, which again number only a constant, and use Section 3 or the singleton rule. The joins in Section 1 now compute all quotas at once. All searches and tables have polynomial bit cost. This proves Theorem B.

## Limits

The construction only relies on a hidden partition to guarantee a successful run. All reported tables use tested local hypotheses. The proof does not certify nonexistence of a promised partition when the algorithm succeeds. There is no claim that every cubic instance has such a partition. The [audit and example](StructuralAudit.md) give a family with exponentially many necessary words for literal status enumeration, even on an elementary feasible quota.
