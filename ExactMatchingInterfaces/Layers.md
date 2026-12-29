# Exact matching from assignment duals and local Hall obstructions

## 1. The result

Let a balanced bipartite multigraph have integer costs on edges and at least one perfect matching. Write $a,b$ for the minimum and maximum costs of perfect matchings and $s=b-a$. The red count is the special case with costs zero and one. A **layer** consists of some rows and some columns and is allowed to be unbalanced. We will obtain layers from optimal assignment duals. Only edges internal to a layer are used in its expansion hypothesis.

**Theorem.** Compute any integral lower and upper optimal assignment potentials,
$$
     l_i+r_j\le c_e\le L_i+R_j\qquad(e=ij),
     \quad \sum_i l_i+\sum_j r_j=a,\qquad
     \sum_i L_i+\sum_j R_j=b.
$$
Place row $i$ at the integer $l_i-L_i$ and column $j$ at the integer $R_j-r_j$. For each layer $v$ write $n_v$ for the smaller shore size. Suppose on each shore of the induced layer graph we have
$$
            |N_v(X)|\ge(1+\alpha)|X|-q_v\qquad (|X|\le n_v/2),   \tag{1}
$$
where $0<\alpha\le1$ and $q_v\ge0$ are supplied, with $\alpha$ rational and $q_v$ integral. Then one can deterministically find the entire cost support and a perfect matching for each supported cost, in bit time
$$
               2^{O((s+\sum_v q_v)/\alpha)}\,\operatorname{poly}(N), \tag{2}
$$
where $N$ is the input length including the parameters. The hypothesis is a promise on the chosen layers. In fact only layers with a possible external incidence need the promise.

In particular constant $\alpha$ and $s+\sum_v q_v=O(\log N)$ suffice for polynomial time. There is no expansion hypothesis on the full graph. Neither the number of layers nor their sizes nor the edge degrees are bounded. The graph may have large sets with no neighborhood surplus at all. The algorithm handles narrow spectra, including costs at both endpoints. This does not settle unrestricted Exact Matching, even for logarithmic distance from one endpoint when the overall spread is large.

The proof uses the permutation description of perfect matchings indirectly, by controlling the entropy of assignments of boundary labels. The ingredients are the two opposite assignment duals, a Hall obstruction argument that survives branching, and a bound on the number of possible choices that depends on the total distance traveled. The Hall argument builds on [the earlier designated-vertex compression](../ExactBipartiteMatchingExpansionAndNeutralSwitches/Compression.md) and [the insertion test](../ExactBipartiteMatchingExpansionAndNeutralSwitches/Endpoints.md). No quasipolynomial algorithm is used as a subroutine. For context see [Cong, Theorem 1](https://hexagonmath.org/pdf/2612.10078v1) on general bipartite instances and [Ryuzaki](https://hexagonmath.org/2612.04953v1) on expansion.

We use standard deterministic polynomial-time bipartite matching, minimum vertex cover and minimum-cost assignment. Initial feasibility is checked first, with empty input handled directly. Integral lower potentials can also be obtained by indexing columns by a minimum matching and taking shortest-path distances $z_i$ with arc lengths $c_{ij}-c_{ii}$. Here $c_{ii}$ uses the chosen matched edge, and a new root has zero arcs to all indices. There is no negative directed cycle by optimality. The potentials $l_i=c_{ii}-z_i$, $r_j=z_j$ have the required properties. Apply this to the negative costs for the upper potentials, restoring the original indexing.

## 2. The total length budget

An edge $e=ij$ from layer $v$ to layer $v+h$ has length and lower slack
$$
        h=L_i+R_j-l_i-r_j,\qquad u=c_e-l_i-r_j,\qquad 0\le u\le h .
$$
Internal edges have $h=u=0$ and are called ordinary. The other edges are external. Every perfect matching has total length precisely $s$ and actual cost $a$ plus its total lower slack. If $s=0$ it suffices to return one optimum.

The integer cut between levels $z$ and $z+1$ has exactly
$$
       m_z=\#\{\text{rows at levels }\le z\}
                -\#\{\text{columns at levels }\le z\}
$$
matching edges crossing it since all edges go forward weakly. Thus $m_z\ge0$ and $\sum_z m_z=s$. Discard every external edge crossing any cut with $m_z=0$, since it occurs in no perfect matching. Among the remaining edges, a layer sending external edges has $m_v>0$, and one receiving them has $m_{v-1}>0$. Only $O(s)$ occupied levels can be active. The values needed can be found by sorting the occupied levels without iterating through potentially large gaps.

A type $t$ of external edge specifies its source layer $v$, length $h\ge1$ and slack $u\in\{0,\ldots,h\}$. The destination layer is determined. Guess the multiplicity $k_t$ of each type in the answer. These guesses can be enumerated in $2^{O(s)}\operatorname{poly}(N)$ time. Visit the possible source layers in order and list the outgoing types there with repetition. Encode each length and slack in unary with delimiters, and use one end marker per visited layer. The lists have combined encoding length $O(s)$ since $\sum_t h_t k_t=s$. Enumerating such strings and retaining valid lists suffices. Check the actual availability of each type and the number of required endpoints on each shore. In particular if $a_v,b_v$ denote respectively the total outgoing and incoming multiplicities, require
$$
                 \#\{\text{rows at }v\}-a_v=\#\{\text{columns at }v\}-b_v .
$$
For this guess the cost is fixed. We need only detect feasibility and recover a witness. Let
$$
            A_v=a_v+b_v,\qquad B_v=A_v+q_v,\qquad
            K_v=\left\lceil100 B_v/\alpha\right\rceil
                   \quad\text{if } A_v>0 .
$$
Then $\sum A_v\le2s$. A layer with $A_v=0$ is solved separately by ordinary matching. An active layer is small if $n_v\le20 K_v$ and large otherwise.

## 3. Pinning one endpoint

A free task is a still unassigned copy of a type. Pinning a task chooses one specific available endpoint and specifies the allowed choices of partner by an edge list. If a source row is pinned, remove it from its layer and put a new row in the destination layer. This new row, called a terminal, is adjacent precisely to the allowed destination columns. If a destination column is pinned, remove it and put the analogous terminal column in the source layer. The choice of partner remains open until the end. The ordinary vertices are the original ones still present. Each terminal is adjacent only to ordinary vertices, and the ordinary edges among remaining vertices stay unchanged. Keep all edge lists, including the identity of an original edge for each allowed partner.

Each layer now has an augmented bipartite graph $H_v$ with at most $A_v$ original vertices removed and at most $A_v$ terminals added. A branch may also forbid an ordinary vertex for all tasks still free, including when such a task is pinned later. Forbidding a vertex does not change any already pinned list or any ordinary edge. Free edges have to use available, unforbidden ordinary vertices at both ends. If a task is pinned, its new terminal sees only partners that were available and unforbidden at that moment, subject to any additional restriction used in that branch. Later removal of an ordinary vertex eliminates it from all lists automatically.

A completion of a state chooses pairwise disjoint edges for the free tasks, and, after deleting their endpoints, perfect matchings of all $H_v$. Reading off terminal partners reconstructs the pinned edges. In particular, when no free tasks remain, matching in the augmented graphs is an exact test. Each layer is then balanced by the multiplicity check in Section 2. Indeed every external incidence removes one vertex on the required shore or adds one on the opposite shore.

## 4. Finding and accumulating small obstructions

Work in one large layer and omit the subscript $v$. We call a shore set of $H$ small if it has size at most $n/2$, with $n$ the original smaller shore size. A set is deficient if it has fewer neighbors in $H$ than its size, and tight if equality holds.

Every small tight or deficient set has size at most $K/2$. To see this, discard its at most $A$ terminals to get $R$ ordinary vertices. By (1) these have at least $(1+\alpha)|R|-q-A$ remaining ordinary neighbors, so $\alpha|R|\le 2A+q$. The same bound holds if the set itself has size more than $n/2$ but $|R|\le n/2$. If $|R|>n/2$, applying (1) to $\lfloor n/2\rfloor$ ordinary members gives more than $n/2+4B$ ordinary neighbors, using $n>20K$.

### Finding a small deficient set

One can find a small deficient set on either shore, or certify none exists, in $2^{O(K)}\operatorname{poly}(N)$ time under the promise. On that shore take any $2K$ present vertices. For each choice of $K$ of these as anchors, seek a deficient set avoiding them. This is ordinary matching saturating all nonanchors on that shore, followed by a Hall witness upon failure.

Any deficient set avoiding the anchors must be small. Otherwise it has more than $n/2+4B$ ordinary neighbors by the preceding estimates. Write $b$ for its size. Let $U$ consist of the surviving ordinary vertices of the opposite shore outside its neighborhood. Then $|U|\le n/2$ since the original opposite shore has size at most $n+A$. Also
$$
          |U|\ge n-A-b+1,\qquad |N_{\rm original}(U)|\le n+2A-b ,
$$
where original neighbors are taken in the original layer. The lower bound follows from deficiency, and the upper bound uses the at least $b-A$ ordinary members of the deficient set. As $b\le n+2A-K$, we get $|U|\ge K-3A+1$, contradicting (1), which gives $\alpha |U|\le3A+q$. Conversely any small deficient set has size at most $K/2$, so some anchor choice avoids it. An inclusion-minimal deficient subset is obtainable by repeatedly testing whether one vertex can be omitted while leaving a set containing some deficiency. At a balanced final graph, any failure of perfect matching has a small deficient witness on one of the two shores. In fact a minimal deficient set of size $b$ has $b-1$ neighbors, and the opposite complement is deficient of size $|H_{\rm shore}|-b+1$. The smaller choice has size at most $(n+2A+1)/2$ and so is small by the first paragraph of this section.

### A bound along a whole branch

On each shore the union of all inclusion-minimal small deficient sets used along any one branch has size at most $K/2$. This refers to named vertices, so a vertex removed later still counts. To prove it, use all original vertices of this shore and all terminals ever placed on it during the branch. For opposite vertices keep only original ones never removed during the branch. Use original ordinary edges and each terminal's original list at creation. Let $N_*(X)$ denote this fixed neighborhood and put
$$
                          f(X)=|X|-|N_*(X)|.
$$
This is supermodular. Every witnessed minimal deficient set $C$ at its time satisfies
$$
                          f(C)>f(U)\qquad (U\subsetneq C).          \tag{3}
$$
Indeed for any $x\in C\setminus U$, the set $C\setminus\{x\}$ can be matched onto all the then-current neighbors of $C$, by minimality and their number $|C|-1$. Every member of $N_*(C)\setminus N_*(U)$ was present then and had no neighbor in $U$ then. The original ordinary adjacency and the past terminal lists on the retained opposite vertices are unchanged. Thus the indicated difference has size at most $|C\setminus U|-1$.

Unions of sets satisfying (3) again satisfy (3). Starting from any proper subset of the union, add the sets one by one. Every nontrivial addition strictly increases $f$ by supermodularity and (3) at the intersection. A nonempty such union has positive $f$, and if its size is at most $n/2$ it has size at most $K/2$ by exactly the first expansion argument, with all removed opposite vertices omitted. Each individual witnessed set already has size at most $K/2$. The first union to exceed $K/2$ would have size at most $K$, a contradiction. This proves the bound.

In a single current graph with no small deficiency there is an analogous bound for the union of **all small tight sets** on a given shore. Two of them have small union. Submodularity of $|N(X)|-|X|$ and nonnegativity on their intersection and union make the union tight. It therefore has size at most $K/2$. Iteration gives a tight union of size at most $K/2$, and its entire neighborhood has that same size.

## 5. The search

Use fixed tie breaking. Declare a type with free copies between layers $v,w$ sparse if the bipartite graph of its currently available free edges has matching number at most
$$
                              30(K_v+K_w).
$$
Every free type incident to a small layer is sparse since its smaller endpoint ground set has size at most $20K_v+A_v$ if $v$ is small. Repeat the following rules, recomputing the tests after every branch.

**Sparse type.** If there is a sparse type, take a minimum vertex cover of its free edges, of size at most the displayed bound. Assign each edge to one endpoint in the cover, breaking ties once. If $j$ free copies remain, enumerate all subsets of exactly $j$ cover vertices. Pin those vertices to this type simultaneously. For each pinned vertex, its allowed partners are given by the available edges assigned to it. If too few cover vertices exist there are no children. Every genuine choice of $j$ disjoint edges has distinct assigned owners, so at least one branch retains it. Conversely any completion uses $j$ actual edges via the terminal lists, with no partner duplicated.

**Deficiency.** In a large layer search on both shores for a small deficient set. For an inclusion-minimal such set $C$, every completion must delete at least one of its ordinary members as a free endpoint. Otherwise all members would remain and deleting vertices on the other side could not correct the deficiency. If no unforbidden ordinary member exists reject this branch. Otherwise take one such vertex. Branch on forbidding it for all free tasks, or pinning it to one of the free types incident in the appropriate direction. In the latter case allow all currently available partners of the chosen type. This covers every completion, even when an ordinary member is used by a previously pinned task rather than a free task.

**When neither rule applies.** Test each small layer by ordinary matching, rejecting if any fails. They have no remaining free tasks. All free types now have large matching number and join distinct large layers. We can realize these types one edge at a time without further branching.

For each free type, save a matching of more than $30(K_v+K_w)$ available edges at the start of this last step. Maintain the absence of small deficient sets in the large layers. To use one copy, we must remove a row and a column in different layers. In either layer a deletion can introduce a small deficiency only by removing a neighbor of a small tight set on the opposite shore. There are at most $K_v/2$ such positions in layer $v$ at that moment, by Section 4. At most $A_v$ original positions in the layer have been consumed during the last step. The same bounds hold at $w$. Thus some edge in the saved matching is still present and safe at both ends. Find it by trying edges and using the anchored tests after the two deletions, then retain the successful deletion. Testing tentative deletions is permitted since the number of incidences remains within the original layer budget. No uniqueness or disjointness between different saved matchings is required.

After all free copies have been used the remaining layer graphs are balanced. Section 4 guarantees perfect matchings in the large layers, which can be found by ordinary matching. Together with the small layer solutions, the terminal assignments and the edges used directly, this gives the desired original perfect matching. If the search exhausts every branch without finding one then the guessed type counts are infeasible.

## 6. Why the number of branches is single exponential

The deficiency rule forbids only vertices in witnessed small sets. The union estimate in Section 4 bounds the number of such decisions on a branch by $\sum_v K_v$, counting both shores. At most $s$ tasks can be pinned. Each pinning by the deficiency rule can be described with $O(1+h)$ bits since the known endpoint fixes the layer and direction and only the length and slack remain. These lengths sum to at most $s$.

We bound the cost of all sparse-type guesses together. Write $j_t$ for the number of copies of type $t$ that are dealt with by the sparse rule, zero if it is never used for this type. The sparse rule occurs at most once per type and $j_t\le k_t$. For $j_t>0$ the number of bits to choose the subset of owners is at most
$$
          1+j_t\log_2\!\left(\frac{C(B_v+B_w)}{\alpha j_t}\right)
$$
for an absolute constant $C$, by the binomial bound. Since $j_t\le B_v,B_w$,
$$
         \frac{B_v+B_w}{j_t}\le
                       2\frac{B_v}{j_t}\frac{B_w}{j_t}.
$$
It suffices to bound, at each layer, the sum of $j_t\log_2(B_v/j_t)$ over incident types. Put $J_v=\sum_{t\ni v}j_t\le A_v$. When $J_v>0$, the part $J_v\log_2(B_v/J_v)$ is $O(B_v)$. The rest is $J_v$ times the entropy in bits of the type distribution $j_t/J_v$. At a fixed layer at most $2(h+1)$ incident types have length $h$. Consequently $\sum_{t\ni v}2^{-4h_t}\le1$. The nonnegativity of relative entropy against these weights after normalization gives
$$
          \sum_{t\ni v} j_t\log_2(J_v/j_t)
                         \le 4\sum_{t\ni v} j_t h_t.
$$
Zero terms are omitted. Summing over the layers gives at most $8s$ on the right. This is where using the actual dual distances instead of arbitrary names for boundary states saves a logarithmic factor in the exponent.

Hence each search path is describable in $O((s+\sum q_v)/\alpha)$ bits. One uses a decision bit at each deficiency and the specified unary fields for a pinning. At a sparse rule the size of the cover and the required cardinality are known from the current state, so an index of fixed length with one extra bit suffices. The rule order is deterministic. This encoding bounds the total number of visited nodes, since a path to a node can be decoded from its bits and each genuine step consumes a bit. The cost of the anchored tests and the initial enumeration in Section 2 fit (2) as well.

All remaining operations have polynomial bit cost. One may cap layer lengths considered in the enumeration at $s$, omit absent types and discard guesses exceeding the number of rows or columns. Arithmetic on the dual potentials, lengths, slacks, counts and the parameters uses polynomially many bits. The actual cover sizes used to index subsets are bounded by input size, and binomial indices need only polynomial bit length. Collecting one witness for each distinct cost from the successful guesses proves the theorem.

## 7. Scope of the expansion promise

For a useful sufficient condition, identify each column with the row matched to it by any one perfect matching. There are at most $s$ matched pairs with different levels, since each contributes at least one to the total length. Set these pairs aside. The remaining rows and columns at each level form balanced lists. If their ordinary graph has two-sided expansion $1+\alpha$ at that level, the original promise holds with total additive loss $O(s)$. Indeed let $g_v$ be the number of set-aside endpoints at that level. For any set of size at most $n_v/2$, remove its set-aside members and if necessary trim to half the balanced size, rounding down. At most $2g_v$ members are lost, so $q_v=4g_v$ suffices. Thus (2) becomes $2^{O(s/\alpha)}\operatorname{poly}(N)$.

This condition can coexist with a global cut of zero surplus. Take two disjoint complete bipartite graphs with blue edges, and add one parallel red alternative in each. One can take lower potentials zero and upper potentials one on the two corresponding rows and zero elsewhere. Shift both levels of the second component by a common integer greater than two, preserving all reduced costs. Setting aside the two matched pairs with shifted rows now leaves balanced complete blue graphs at distinct levels. The expansion condition holds on both components. The original graph has an entire half-shore with zero surplus when the component sizes agree.

Conversely a graph having only a zero-cost long even cycle as its ordinary support at one active level need not have the expansion in (1) for fixed $\alpha$ and bounded $q_v$. An interval of consecutive rows around that cycle has just one extra neighbor. The algorithm has no universal bound on $\sum q_v$ in terms of $s$ alone.


## 8. Use without an expansion certificate

The algorithm can also be run without knowing whether (1) holds. Allow an inconclusive result for a branch if the number of forbiddances would exceed $\sum K_v$, an anchored search produces a deficiency larger than the small-set bound $K_v/2$, or the final greedy stage fails to find an edge or a perfect matching. Always verify completed witnesses directly. The exclusions from the initial type and count checks, sparse branching, a genuine Hall obstruction and the small-layer matching checks are valid without (1). Each deficiency used for branching is an actual deficient set. Even if an anchor test overlooks some deficiency, this only affects whether the algorithm reaches the greedy stage. A failure there excludes nothing. The bound on forbiddances now enforces (2) without the promise.

Thus each cost is certified present by a witness or certified absent by exhausting its guesses with valid exclusions, or left undecided if there is an unresolved branch and no witness. Under (1) the proof gives a complete answer without any unresolved branches.