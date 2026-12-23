# Seese's conjecture for edge-stable classes

**Theorem.** If a fixed ordinary vertex-set MSO transduction of a class of finite graphs supplies binary matrices of unbounded clique-width as bipartite graphs and uniformly bounded row Littlestone dimension, then the host MSO-transduces all finite simple graphs.

In particular every class of finite simple graphs of unbounded clique-width excluding some fixed half-graph as a semi-induced subgraph has undecidable ordinary MSO theory. No hereditary closure or effectiveness assumption on the class is needed. We allow fixed finite copying and fixed lists of unary parameters.

## Decreasing dimension

Regard a row as a bit function on the column set. A nonempty family has dimension at least zero. It has dimension at least $l+1$ if some column splits it into two families of dimension at least $l$. The empty family has dimension $-1$. Equivalently there must exist a complete binary decision tree of the specified depth in which every path is realized, where internal nodes query columns and the two edges carry the two answers.

Let $d\ge0$ bound the dimension, put $h=2^{d+1}$ and $e=2h$, and choose a fixed $q>\max(2e,de+1,4h)$. Begin with the distinct row words $F_0$. Form $F_{s+1}$ by taking all lists of $q$ distinct words of $F_s$ in which every column has at most $e$ dissenters from its majority. Include the majority word of each such list, counting duplicates once. These families at any fixed depth have first-order descriptions by tuples with extensional equality.

If $F_s$ has dimension $l$ between zero and $d$, then $F_{s+1}$ has dimension strictly below $l$. Otherwise take a decision tree of depth $l$ realized by the upper family. At each leaf choose an upper witness and a defining list. At least $q-le\ge2$ different words from the list follow the path. Split them by one further column at that leaf. This gives a tree of depth $l+1$ for $F_s$, a contradiction. In particular $F_{d+1}$ is empty.

## Uniform control of tests

For every fixed $b$ there is a uniform bound on the number of words of $F_s$ passing any Boolean test on at most $b$ columns which vanishes on $F_{s+1}$. This allows separate choices of tests and columns per output position with arbitrary advice.

Suppose many distinct words pass. Retain a large subfamily agreeing on every tested column by pigeonhole, and order it arbitrarily. Color each increasing $2h$-tuple by the set of all binary strings occurring on it as columns. Finite Ramsey gives a homogeneous list of length $q$. No column has more than $e$ occurrences of each bit on this list. Indeed if it did, take the shortest prefix containing $h$ occurrences of either bit. It contains fewer than $h$ occurrences of the opposite bit, leaving at least $h$ of that bit later. Thus either $0^h1^h$ or $1^h0^h$ occurs on some tuple and consequently on every tuple.

Fix $h$ central positions with at least $h$ unused positions on either side. By padding the central list on the left by $h-i$ positions and on the right by $i$, we would realize a cut after each $i$ central positions, up to simultaneous reversal of the bits. Median splits give a decision tree of depth $\log_2 h=d+1$ on the central words, impossible. Thus the homogeneous list qualifies for the next family and its majority agrees on all tested columns. This contradicts vanishing and proves the bound.

## Decomposition

Assume nonuniversality. Apply the [elimination with bounded corrections](Controls.md) using height $d+1$ instead of $k$, with the families just defined. Here are the precise inputs to that argument.

* The last family contains no nonzero word. All levels are represented by fixed tuples.
* At any step the current transformation $U$ kills higher levels and queries only boundedly many original coordinates per output bit, with the queries independent of the word. Thus at level $s$ only boundedly many distinct source words can give a one in a particular position, by the test bound. This permits the bounded overlap naming and unit tests of [the elimination construction](Parity.md).
* When pruning the unit tests on earlier levels, a conjunction of any fixed number of current tests is still a bounded-coordinate test. Hence the same bound applies to it whenever it vanishes one level above. The [suppression argument](Controls.md) therefore applies without any factorization.

These are all uses of local factorization in that proof. The iteration is finite, and a new test bound can be taken after each operation. The length $q$ never needs to depend on the later test bounds.

On distinct rows we get a residual of bounded column degree and, at each of $d$ levels, a family of named sets of columns with bounded point multiplicity. Each row selects boundedly many names per level. Its original word is its residual plus the selected indicators over the binary field. All relations are simultaneously available by MSO.

Form one graph with vertices for representative rows, columns and names tagged by level. Include the residual edges, selection edges and membership edges. Orient residual edges from columns, selections from rows and memberships from columns. The outdegree is bounded by a constant $D$, so a biclique of side greater than $2D$ is impossible by counting its edges. By the [sparse graph lemma](Foundations.md) this graph has bounded treewidth. With its unary tags the three kinds of edges are distinguished. Recovery is first-order since the common names being counted are bounded in number. First-order interpretations of colored graphs of bounded treewidth have bounded clique-width by the MSO characterization of clique-width, as in [Courcelle and Engelfriet](https://www.cambridge.org/core/books/graph-structure-and-monadic-secondorder-logic/64B5637C839631A748DA06DD5BFBE52F). Restoring duplicate rows preserves boundedness by copying leaves of a clique-width expression. This contradiction proves the matrix theorem.

## Graphs and decidability

For a graph take the matrix on two copies of its vertices, with entries given by adjacency. Exclusion of a fixed semi-induced half-graph gives bounded row dimension by the classical tree bound, see [Terry, A polynomial bound on Shelah 2-rank](https://arxiv.org/abs/2612.17912). In using the bound, a long ladder between the copies can be thinned to disjoint lists in the original graph. In the convention with ones on the diagonal there are no equalities at the same index by irreflexivity. The graph of conflicts on indices where a row vertex equals a column vertex at another index has degree at most two. A strict ladder converts to this convention by a one-position shift.

Under nonuniversality use the decomposition just proved. Before invoking the sparse graph lemma add an edge from every column to the representative row of its original vertex. This is definable by copy correspondence and equality of row words. To distinguish these edges from residual edges, subdivide them once with a freshly tagged copy of each column. Direct the resulting paths from columns to representatives. Outdegree is still bounded. The original graph is now first-order recoverable on the columns by following the path to the representative before evaluating adjacency. This proves bounded clique-width of the original graphs, giving the desired contradiction at unbounded width.

Finally universality implies undecidability. A common-theory decider would decide whether some input admits parameters giving an output satisfying a specified first-order graph sentence, by translating back and testing the negation. This decides finite satisfiability on simple graphs, contrary to Trakhtenbrot's theorem. See the [logical reduction](../SeeseBoundaries/Logic.md).
