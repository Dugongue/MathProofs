# Counting traces by sampling their descriptions

In the setting of [the edge-stable theorem](Stable.md) the linear bound on adjacency traces can be replaced by the following condition. The only ambient hypotheses retained are edge-stability and unbounded clique-width. The conclusion is transduction of every finite graph by ordinary vertex-set MSO.

## Hypothesis

For each nonempty column set $A$ of size $n$, take a representative vertex per distinct neighborhood on $A$. Up to $O(n)$ exceptions, split these representatives into a fixed finite number of groups. For each group use a fixed MSO formula with unary parameters assigning each representative $v$ a nonempty family $H_v$ of $k$-subsets of $A$, with $k\ge 1$ fixed for the group. Require constants $B,L\ge 1$ uniform over instances.

* Each $k$-set is assigned to at most $B$ representatives in the group.
* Writing $m=|H_v|$, each $i$-set for $1\le i<k$ lies in at most $L m^{1-i/k}$ members of $H_v$.

No coherent parameter choices across different column sets are needed. One may even use a new definable auxiliary set of at most $O(n)$ positions as the ground set for the descriptions, including positions in finitely many tagged copies. The descriptions need not be subsets of the neighborhoods themselves.

## Proof

Suppose the original class does not transduce all graphs. Fix a group. For any sample $S$ in the description ground set, give each representative having exactly one description contained in $S$ that description as its row, and use empty rows otherwise. This is a fixed MSO incidence relation because uniqueness of a $k$-set is expressible. By the second observation of [the branching proof](Stable.md), the graph on $S$ joining co-occurring positions has bounded degeneracy $d$. Its number of nonempty cliques is at most $2^d|S|$ by specifying the earliest vertex in a degeneracy order and a subset of its later neighbors. Thus at most $B2^d|S|$ representatives have a unique surviving description.

Group the counts $m$ into intervals $[2^{jk},2^{(j+1)k})$ for integers $j\ge 0$. For one interval sample positions independently with probability $p=a2^{-j}$ where $a>0$ is a sufficiently small constant. For a representative in this interval let $Z$ count surviving descriptions. Then $\mathbb E Z=mp^k\ge a^k$. Condition on survival of one particular description. The expected number of other survivors is bounded by
$$
 mp^k+\sum_{i=1}^{k-1}\binom{k}{i}L m^{1-i/k}p^{k-i}
 \le (2a)^k+L\sum_{i=1}^{k-1}\binom{k}{i}(2a)^{k-i}.
$$
Indeed classify by exact intersection size and overcount the candidates for each intersection. Choose $a$ making this at most $1/2$. Summing over the first description yields $\mathbb E[Z(Z-1)]\le \mathbb E Z/2$. Since $Z$ on outcomes with $Z\ge2$ is bounded by $Z(Z-1)$, the probability of exactly one survivor is at least $a^k/2$.

The expected upper bound on isolated representatives is $O(pn)$. Thus the interval has $O(2^{-j}n)$ representatives, and summation gives the required linear bound. The edge-stable theorem now gives a contradiction.

## Examples and scope

If a set is shared by at most $B$ rows whenever it has size $k$, take all $k$-subsets of each row of size at least $k$. The intersection bounds follow from $\binom{q-i}{k-i}=O_k(\binom qk^{1-i/k})$ for $q\ge k$. Smaller distinct rows number $O(n)$ by the same clique argument. In particular this handles classes excluding a fixed complete bipartite graph as a subgraph, which are edge-stable since long half-graphs contain large complete bipartite graphs.

The hypothesis also allows descriptions consisting of all transversals of $k$ definable disjoint blocks of comparable sizes for each representative, provided each transversal identifies at most constantly many representatives. If all sizes are between $q$ and $Cq$, the extension count is at most $(Cq)^{k-i}$ and $m\ge q^k$. Individual blocks may be shared by arbitrarily many representatives.

This argument does not establish balanced descriptions for every stable relation. Even for $k=2$ a description family consisting of a large star has unbounded ratio of maximum degree to the square root of its size. The conditioning estimate cannot be applied to that family with a fixed $L$.
