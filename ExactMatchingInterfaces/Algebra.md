# Exact matching by protecting small cuts

Consider a bipartite graph with $n$ rows, $n$ columns and red and blue edges. The target is a perfect matching containing exactly $k$ red edges.

A matching can be tested by selecting red edges and routing a blue completion. We give an exact certificate in which each individual blue route can be replaced by a set meeting its small vertex cuts. The sets must be disjoint, but need not contain paths. After the sets are selected, **the pairing of the ends can change**. This is what makes a vertex-cut argument sufficient.

The resulting deterministic algorithm has two parameters, the largest and total number of extra vertices needed in these sets. They can be much smaller than the lengths of the routes. The algorithm includes a sufficient test for its negative answers to decide the original instance. There are instances with long compulsory routes where the parameters are large even after the region compression developed below.

## 1. Passing to marked arcs

Reject $k$ outside $[0,n]$. Find a maximum blue matching of size $n-d$. Reject $d>k$, since removing the reds of any solution would give a larger blue matching. For $k=0$ this already decides the problem.

Identify the two ends of each matched pair as one node, keeping the unmatched rows and columns separate. Direct each original edge from its row node to its column node. Thus matched pairs have blue loops. Add $d$ artificial arcs from the unmatched columns to the unmatched rows by an arbitrary bijection. The **marked arcs** are all red arcs and these artificial arcs. Put $K=k+d$. The blue digraph $D$ has $N=n+d$ nodes and retains all blue arcs. Arc identities are kept even when ends coincide.

A solution is equivalent to a union of vertex-disjoint directed cycles containing precisely $k$ red arcs and all the artificial arcs. Indeed, adding the artificial arcs to a perfect matching makes every indegree and outdegree one. Conversely, omitted nodes must be matched pairs and may be filled with their blue loops. Deleting the artificial arcs then gives a perfect matching.

Select $K$ marked arcs with distinct heads and distinct tails, including the $d$ artificial ones. Write $H$ for their heads and $T$ for their tails. A completion exists precisely when $D$ has $K$ vertex-disjoint paths from $H$ to $T$ in any pairing, with zero-length paths allowed. To see this, cut the cycles at the marked arcs, discarding entirely blue cycles. In the reverse direction concatenate the paths and marked arcs. Every vertex of $H\cap T$ necessarily contributes a zero-length path since every end is used.

## 2. Compressing a linkage

For $x,y$ in $D$, call $C$ a **protecting set** at threshold $K$ if it contains $x,y$ and
$$
  |S|<K,\quad S\cap C=\varnothing
  \quad\Longrightarrow\quad x\leadsto y\text{ in }D-S.
$$
Its excess is $|C\setminus\{x,y\}|$. A set containing a path always works. To test protection use the usual split-node network with capacity $K$ at vertices in $C$ and one elsewhere, and capacity $K$ on all blue arcs. Use $x_{\rm in}$ and $y_{\rm out}$ as source and sink. A cut of value below $K$ gives a separator $S$ as displayed but with reachability failing. Conversely every such separator breaks all routes at cost below $K$. This also handles $x=y$.

**Lemma 1.** A selected set of marked arcs as above admits a completion if and only if there is a bijection $H\to T$ with pairwise disjoint protecting sets for its pairs.

For necessity take the paths themselves. For sufficiency any $S$ with $|S|<K$ misses at least one of the $K$ disjoint sets. Thus some $H$ to $T$ path remains. Now give *every* node capacity one, connect a common source to all head inputs and all tail outputs to a common sink, and give these connections and blue arcs capacity $K$. Every cut costs at least $K$, by the preceding observation. Integral max flow gives the desired linkage. $\square$

## 3. Listing sets and certifying completeness

Fix nonnegative integers $q\le r\le N$. For every possible pair $x,y$ from a marked head to a marked tail, start with $C=\{x,y\}$. If protected, output $C$ and stop this branch. Otherwise obtain a separator $S$ as above. If the excess is below $q$, branch by adjoining one vertex of $S$ in each child. If $S$ is empty there are no children. Stop on reaching excess $q$ after testing protection.

Every inclusion-minimal protecting set $C_*$ of excess at most $q$ is listed. Indeed, while $C\subsetneq C_*$ the failed test must return a separator meeting $C_*$, and every such intersection is outside $C$. Thus at least one branch stays inside $C_*$ and reaches it. The number of nodes per pair is at most
$$
     (q+1)\max(1,K-1)^q.
$$
Duplicate sets are harmless.

The following optional check can be performed on the same trees. At every failed node at depth $q$ ask whether some $x$ to $y$ **walk** visits all vertices of $C$. This holds exactly when each is reachable from $x$ and can reach $y$, and the strong components meeting $C$ are pairwise comparable by reachability. Indeed the components of a walk form a chain, and conversely one can concatenate connecting paths in chain order and visit the required vertices within each component.

If the answer is negative at all such failures, every simple $x$ to $y$ path contains a listed set. Starting with that path, at every failed node choose a separator vertex lying on the path. The check precludes a failure at depth $q$ along this branch. In particular an empty separator can never arise on it.

For a total budget check, let $b_x$ be the maximum excess of any output over all tails $y$ for the given head $x$, or zero if none. Define $b'_y$ symmetrically. When the walk checks pass and the lesser of the two sums of the $K$ largest entries of $b$ and $b'$ is at most $r$ (padding by zeros), every linkage provides disjoint listed sets of total excess at most $r$. This follows by choosing the sets inside its disjoint paths and using distinctness on each side. In particular one can always use $r=\min(N,Kq)$ when the walk checks pass, by disjointness.

## 4. A positive coefficient test

**Theorem 2.** In deterministic time
$$
  2^{O(K+r)}\max(1,K-1)^q\operatorname{poly}(|G|)
$$
one can decide whether there is a selection as in Section 1 with disjoint protecting sets of individual excess at most $q$ and total excess at most $r$. A positive answer always produces an actual matching. A negative answer excludes all such certificates and decides nonexistence of the matching if the completeness checks of Section 3 pass. More generally the test decides the matching problem on the promise that every yes-instance has at least one such certificate.

Make a transition graph on marked arc identities. A transition $e\to f$ is available for every listed $C$ from the head of $e$ to the tail of $f$. Seek a list of nonempty closed walks with $K$ transitions in total, $k$ red sources and pairwise disjoint transition sets $C$ of total excess at most $r$.

Each occurrence of a marked arc uses its head at departure and tail at arrival. Thus disjointness of the sets forces distinct heads, distinct tails, and no repeated marked arc. The $K-k=d$ artificial occurrences must exhaust all artificial arcs. The transitions specify a pairing as in Lemma 1. Conversely any certificate in the theorem can be shrunk pair by pair to inclusion-minimal sets. The resulting permutation on selected marked arcs decomposes into cycles of the transition graph. Thus the closed-walk condition suffices and is necessary.

For each $s$ from $K$ to $\min(N,2K+r)$ use the exterior algebra over the integers on a direct sum of two copies of a free module of rank $s$. Number the nodes of $D$ from $1$ to $N$. Let $v(i)=(1,i,\ldots,i^{s-1})^\top$, and write $v_1(i),v_2(i)$ for its copies. Give a transition $e\to f$ with set $C$ of excess $a$ the weight
$$
    u z^{[e\ \mathrm{red}]} t^a
    \prod_{i\in C}\big(v_1(i)\wedge v_2(i)\big).
$$
All factors commute by even grade. Form the matrix $A$ summing these weights at each ordered pair of marked arcs. Extract the top exterior coordinate of
$$
    \sum_{j=1}^K \left(\sum_{\ell=1}^K\operatorname{tr}(A^\ell)\right)^j
$$
using the interleaved basis order, first coordinate of copy one, first coordinate of copy two, second coordinate of copy one, and so on. Accept if the coefficient of $u^K z^k t^a$ is positive for any $a\le r$ and any of the indicated $s$.

Every summand is a list of rooted closed walks. Reusing any node annihilates its wedge. The top coordinate requires a total of $s$ distinct nodes. Interleaving the two copies in both rows and columns of the determinant gives exactly the square of the Vandermonde determinant on these nodes. Thus all survivors have strictly positive coefficients. Any desired certificate has union size in the range used, since each set includes a distinct head and costs at most two nodes beyond its excess. This proves the test. It counts with multiplicities and positive weights, so no exact enumeration of unweighted matchings is implied.

To find a witness, retain a successful $s,a$ and try deleting **marked arc identities** one at a time from the transition graph, keeping a deletion whenever the coefficient stays positive. Leave $D$, the lists and the threshold unchanged. At termination the retained identities equal the support of any survivor, since any identity absent from a survivor could have been deleted. Run the final integral flow of Lemma 1 and undo the contraction. This takes only polynomially many extra calls.

For the time bound truncate the three scalar degrees at $K,k,r$ throughout. A naive exterior multiplication uses at most $3^{2s}$ ordered pairs of disjoint basis subsets. Listing costs enter only linearly since the matrix entries are added before taking powers. Each node factor has coordinates of bit length $O(s\log(N+1))$. To bound intermediate bit lengths use the sum of absolute coefficients over all basis and scalar monomials, which is submultiplicative. The logarithm of this norm, with one added inside the logarithm, for a single transition is $O(N^2\log(N+1))$. Summing lists increases this by at most the logarithm of the list length. In a product of length at most $K^2$ even before truncation, matrix index choices, traces and the outer sums cost only polynomially many additional bits. Since $K,q,r\le N$, integer arithmetic has polynomial bit length throughout. $\square$

## 5. Range and examples

For fixed $q$ and $r=\min(N,qK)$ the time is $2^{O(K)}\operatorname{poly}(|G|)$, polynomial for $k=O(\log n)$. More generally polynomial time holds for $K+r+q\log(K+1)=O(\log n)$. The completeness checks are included in these times. At the opposite extreme $q=r=N$ always suffices for a matching, but gives no efficient general bound.

For an example set $d=0$ and take blue loops at every node. Use disjoint components, each a cyclic sequence of layers with all arcs forward between consecutive layers, including from the last layer to the first. Each component has one singleton layer and all other layers have width at least $K$. Allow arbitrary additional red arcs. For any reachable pair of distinct nodes, take a shortest forward layer route, traversing a full turn for distinct nodes in the same layer. If the singleton is internal to this route, every such path needs it and every separator disjoint from the endpoints of size below $K$ contains it. Indeed deletion of fewer than $K$ nodes otherwise leaves this route available by choosing one survivor in each internal layer. If there is no internal singleton the endpoints already protect. Equal ends are immediate.

The branching test as stated may choose nonminimal cuts. Taking a minimum cut in the split network makes the only possible failure for a reachable pair with $K>1$ return just the internal singleton. The checks therefore pass at $q=1$. Unreachable pairs have no walk. These graphs allow unbounded blue distances and small cuts. A positive example has $K$ components with one red arc apiece whose head must route to its tail across the singleton. With $K>1$, placing all such demands in a single component instead makes simultaneous routing impossible when all heads are in the same layer just before the singleton and all tails are in the same layer just after it.

There is a genuine limitation. In a blue directed path with loops, a demanded route from first to last at threshold $K\ge2$ requires every internal node, since each is a singleton separator. This can be forced by using disjoint copies with one red return arc apiece and asking for all the reds. Thus small excess is not automatic even for two marks.

## 6. Distance from an extremal assignment

There is no need to assume that a nearly all-blue matching exists. Take any integral cost function on a bipartite graph. Find a minimum cost perfect matching, rejecting if none exists. By integral assignment duality take integral row and column potentials $\alpha_i,\beta_j$ with
$$
   w_{ij}=c_{ij}-\alpha_i-\beta_j\ge0
$$
and $w=0$ on the chosen matching. Their sum over the two sides equals the optimum. Potentials of polynomial bit length follow also by taking shortest-path distances in the difference constraints after imposing equality on the optimum edges.

For target surplus $t$ above the optimum reject $t<0$ and return the optimum for $t=0$. Contract this optimum, use all zero-slack edges as blue and mark only edges with slack in $[1,t]$. For each $1\le K\le\min(n,t)$ decide the transition problem with $K$ marks, now using $z^{w_e}$ at departure from $e$ and targeting $z^t$. There are no artificial arcs. Every desired matching appears at one value of $K$, and all arguments of Sections 1–4 apply. The polynomial factor now includes $t$ for dense scalar coefficients. Only the completeness checks for possible values of $K$ are needed to certify a negative answer.

For red and blue costs, one may count either color. This makes $t$ the smaller distance from the requested count to the two extreme feasible counts, provided the target is between them. In particular $t=O(\log n)$ and a fixed individual excess bound with certified completeness suffice for polynomial time even when every matching contains linearly many edges of both colors.

## 7. Compressing entire regions into one factor

There is a further option before branching. Let $X$ be the set of possible marked heads and $Y$ the set of possible marked tails. Partition the nodes of $D$ into regions. Suppose for each region $B$ there is a gateway $g_B$ such that every directed path from $X$ to $Y$ visiting $B$ contains $g_B$. The gateway need not be in $B$. A sufficient test is that no vertex of $B$ is reachable from $X\setminus\{g_B\}$ and can also reach $Y\setminus\{g_B\}$ in $D-g_B$. Trying all possible gateways takes polynomial time. A gateway can be compulsory on the approach to a region or on departure from it.

Replace nodes in a protecting set by region labels. For a pair $x,y$, require the labels of both ends and define excess as the number of further labels. Require protection by the **union** of the regions in the label set. For the cut oracle give capacity $K$ to every member of that union, keeping all arcs and directions unchanged. On failure branch on the labels of separator vertices. Disjointness of label sets still implies disjointness of the protected unions. Conversely disjoint paths cannot visit the same region, since both would have to contain its gateway. Their full label sets are therefore disjoint and each protects its own pair. This proves the exact analogue of Lemma 1. No contraction that permits teleporting inside a region is being used.

Theorem 2 follows unchanged using a Vandermonde vector per label, with no loss in the running time bound. The distinct-head and distinct-tail arguments remain valid. For the optional completeness check one may simply stop with an inconclusive answer at any failed depth-$q$ node for a reachable pair. A sharper sufficient check is given next.

At a failed node test whether an $x$ to $y$ walk visits every chosen region. Use states consisting of the current vertex and the subset of the at most $q+2$ chosen labels seen so far, starting with the label of $x$ recorded. Every transition traverses a blue arc and records its destination's label if chosen. Reachability of $y$ with the complete subset gives exactly the desired walk in $2^{O(q)}\operatorname{poly}(|G|)$ time. As before, absence of such walks at all depth-$q$ failures proves that every relevant path contains a listed certificate in its label set. The total excess check applies verbatim. The extra time fits Theorem 2 since $q\le r$.

One automatic choice is to group together all vertices reachable from $X$ for which the same earliest vertex is unavoidable on every approach from $X$. For precision, adjoin a common source with arcs to $X$ and exclude it from the candidates. For each reachable vertex $v$, list the nodes whose deletion cuts all source-to-$v$ paths, including $v$. On any simple source-to-$v$ path take the first listed node. Its identity is independent of the path. If two listed nodes $a,b$ occurred in opposite orders on two paths, the prefix to $a$ avoiding $b$ and the suffix from $a$ avoiding $b$ would concatenate to a walk to $v$ avoiding $b$. Thus the first listed node is well defined and is compulsory on approach. Leave unreachable nodes as singletons. The reverse graph gives another automatic choice using $Y$.

For example an entire blue chain with only one marked entry location or only one marked exit location can have one label. More generally any collection of disjoint regions whose access from $X$ is each through a single vertex may be used together with singleton labels for remaining nodes. Their internal structure can be arbitrary. In the directed path example of Section 5 this gives zero excess.

The region condition alone cannot ensure small excess. Take two disjoint chains on $m$ nodes each with blue loops, blue arcs $i\to i+1$, red arcs $i\to i+2$ whenever defined and a red return arc $m\to 1$ in each chain. Ask for $K=2$, realized by both return arcs with all the forward blue steps. Every solution uses a return arc since all other nonloop arcs go forward. In that chain a cycle using the return visits every node except at most one, since it has at most one red skip. Any linking of the selected marks by disjoint blue paths therefore has a route of length at least $(m-3)/2$. More precisely, for *any* proposed protected pairing, existence of a blue path for each pair forces it forward within a chain. A lone return in a chain pairs $1$ to $m$. With a return and one skip $i\to i+2$, the only possible pairing links $1$ to $i$ and $i+2$ to $m$. At threshold two every internal vertex on one of these unique blue routes must belong to the protecting union for that pair.

Meanwhile every node $3,\ldots,m-2$ lies in both $X$ and $Y$. Its zero-length path forces any region containing it to have this very node as gateway. Hence a region cannot contain two such nodes. The large route forces linearly many labels even after the compression of this section. This example concerns the specified certificate parameters, with their full candidate sets $X,Y$, and gives no general algorithmic lower bound.

## Background

The positive top coefficient uses the doubled exterior construction of Brand, Dell and Husfeldt in [Extensor-Coding](https://arxiv.org/abs/1804.09448). The closed-walk sum has the same form as in [the block circulation argument](../AtlasMatchingSpectra/Circulation.md). Here the walks run on marked arc identities, and the exterior factors certify disjoint *cut protections*. The remaining blue completion follows from a fresh flow, with no requirement to match the proposed individual pairings. For unrestricted instances see the quasipolynomial algorithm proposed in [A deterministic quasipolynomial algorithm for bipartite Exact Matching](https://hexagonmath.org/pdf/2612.10078v1).
