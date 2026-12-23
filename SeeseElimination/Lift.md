# Simultaneous lifting through an unbounded elimination sequence

All graphs are finite. We use ordinary vertex-set MSO transductions with bounded copying and unary parameters. Call the host universal if it transduces all finite simple graphs. Matrices and dot products are binary.

## Elimination in one lift

Suppose a host transduces simple graphs of unbounded clique-width with adjacency $A$. On each selected instance suppose there are two matrices $U,W$ on the vertex set, MSO-definable and with their linear map graphs given by the [span theorem](../SeeseOrders/Span.md). Suppose $U$ is invertible and every row support of $U$ can be individually linearly ordered by an MSO formula with local unary parameters. The latter condition alone supplies the required map description for $U$, using the span of the pairs consisting of a singleton and the corresponding row, then transposing.

Assume there exists a total order of the vertices such that
$$
 (UAU^\top)_{ij}=(WU^\top)_{ij}\qquad(i<j).
$$
Then the host is universal. No description of the order is needed. Put $D=WU^\top$ and $H=D+D^\top$.

**Proof.** Suppose otherwise. Entries of $D$ and $B=UAU^\top$ are MSO-definable by parity on row supports of $U$, twice for $B$, testing each intermediate bit as needed. On the disagreement graph $D+D^\top$ direct $i$ toward $j$ if $B_{ij}=D_{ij}$. Symmetry makes this an orientation, and it follows the witnessing order. The graph of the linear map with matrix $H$ has a fixed span description by composition, transposition and addition. Thus under nonuniversality its underlying simple graph has bounded clique-width by the span theorem. Apply the [acyclic orientation theorem](Orientation.md) to this graph and the indicated orientation. Its orientation matrix $O$ satisfies
$$
 B=D+O^\top+\operatorname{diag}(D)
$$
because on an agreeing pair either ordering gives the common value, on a disagreement the later row must flip its bit, and the diagonal of $B$ vanishes by alternation.

The graph of the linear operator $O$ admits the required span description. Indeed the bipartite graph on row and column copies representing $O$ has bounded clique-width by the orientation theorem, and is MSO-transduced from the host. Apply the [equation construction](../SeeseOrders/Equivalence.md) to its adjacency, restricting inputs to the column copy and outputs to the row copy, then matching back to the original coordinates. The diagonal term is a definable mask. All terms are thus available simultaneously by fixed span expressions. Compose, add and transpose as in the span theorem. Invert $U$ by exchanging slots in its graph. This gives the graph of $A=U^{-1} B (U^{-1})^\top$, a contradiction.

## A deletion rule

Suppose at step $i$ of an arbitrary length sequence one adds to row $i$ any subset of later rows and records the resulting bits on vertices still present after deleting $i$. Let $U_i$ be the indicator of the chosen rows including $i$, and let $W_i$ agree with the recorded bits on those later vertices, with arbitrary earlier and diagonal entries. Each step here uses the original matrix restricted to the remaining vertices. The matrix $U$ is unit triangular, and the displayed hypothesis holds since $U_j$ is supported entirely on later vertices whenever $i<j$. This proves the rule provided $U,W$ meet the stated uniform requirements. For example, supports of $U$ may have bounded size and rows of $W$ may form a stable family, allowing both lengths of sequences and recorded row weights to be unbounded.

The rule does not require individually naming the stages in their temporal order. It does require simultaneous descriptions of the chosen checks and responses, even when only their restrictions to later positions enter the identity.
