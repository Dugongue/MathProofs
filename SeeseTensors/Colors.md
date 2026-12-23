# Recovering external colors by connected sets of bounded diameter

A host is nonuniversal if ordinary vertex-set MSO transductions with finitely many unary parameters and bounded copying cannot produce all finite simple graphs. Supplied relations are obtained by fixed such transductions with suitable choices of parameters. An external partition may have arbitrarily many parts and need not be given to the transduction. All bounds below are uniform over the selected instances.

## Recovery theorem

Let a nonuniversal host supply a finite simple graph $R$. Suppose there is an external partition $\mathcal P$ of its vertices with the following properties for fixed $d,t$.

* Each $R[P]$ is connected of diameter at most $d$.
* There is no $K_{t,t}$ in $R$ whose $2t$ vertices belong to pairwise distinct parts. The biclique need not be induced.

Then the contact graph on parts, joining distinct parts with an edge between them, has bounded treewidth. The **exact** equivalence relation of the partition is supplied by ordinary MSO with unary parameters. This holds for every admissible partition, with the same formulas.

**Proof.** For each fixed $k$, every vertex subset $X$ using at most $k$ points in each part induces a graph of uniformly bounded treewidth. Indeed $R[X]$ excludes $K_{2tk,2tk}$. From such a biclique one could choose $t$ vertices on the first shore and then $t$ on the other, each time discarding the at most $k$ vertices on the current shore for every part already used. The set $X$ can be marked by one unary parameter even though the partition is unknown. Apply the [sparse graph lemma](../SeeseOverlap/Foundations.md) to the biclique-free outputs.

If the contact graphs had unbounded treewidth, they would contain subcubic subgraphs $H$ of unbounded treewidth. Indeed the [excluded grid theorem](https://www.sciencedirect.com/science/article/pii/S0095895684710732) gives arbitrarily large grids as minors and hence the planar subcubic graphs obtained by splitting each grid vertex into two adjacent vertices carrying respectively the north and east edges and the south and west edges. These graphs have the grids as minors. A minor model of a subcubic graph yields a subdivision as a subgraph. For each branch set choose one contact per incident edge and in a spanning tree use the median of the at most three contacts as the branching point, allowing repeated contacts and paths of length zero.

For each edge of $H$ choose an edge of $R$ realizing it. In each involved part there are at most three terminals. Connect one of them to the others by at most two internal paths of length at most $d$. Use any one point for an isolated part. The union $X$ uses at most $2d+1$ points per part. Contracting the connected sets within the parts in $R[X]$ and deleting extra edges realizes $H$ as a minor. This contradicts the preceding bound with $k=2d+1$.

Consequently a fixed palette suffices to color the contact graph properly, since graphs of treewidth $w$ are $w$-degenerate. Transfer this color to every point of its part and store the point colors by unary predicates. The connected components induced by individual colors are exactly the parts. Connectivity is an ordinary MSO test by quantifying a separating cut. No tree decomposition, list of part names or bound on the external number of parts was assumed. $\square$

The theorem also applies to the restriction of the recovered equivalence to a distinguished subset. One may use auxiliary vertices in the connecting paths so long as the whole supplied graph has an admissible partition.

## Selecting an owner from an unbounded list

Let $L\subseteq X\times C$ be a supplied relation on tagged shores. Suppose an arbitrary external function $f:X\to C$ satisfies $L(x,f(x))$ for every $x$. Suppose there is no complete rectangle on $t$ rows with distinct owners $f(x)$ and $s$ distinct columns, for fixed positive $t,s$. Then the graph of $f$ is supplied on every nonuniversal host. The sizes of the lists $L(x,\cdot)$ and the fibers of $f$ may both be unbounded.

Apply the recovery theorem to the bipartite incidence graph with parts $\{c\}\cup f^{-1}(c)$. Their diameter is at most two. A biclique of side $\max(t,s)$ with all endpoints in distinct parts would violate the rectangle hypothesis. In the recovered equivalence each row has exactly one column in its part. This argument does not require a bound on the clique-width of $L$.

## Applying recovery to ladders

Let $M$ be a supplied zero-one matrix on shores $B,C$, with width measured by the clique-width of its bipartite encoding. On each shore take a supplied graph, called the guard, and an external partition satisfying the recovery theorem for that guard. Suppose each strip $M[P,C]$ or $M[B,Q]$ for a single part on its respective shore has uniformly bounded width. Suppose further that there is no ladder
$$
 M(x_i,y_j)=[i\le j],\qquad 1\le i,j\le h,
$$
whose rows are in pairwise distinct row parts and whose columns are in pairwise distinct column parts, for a fixed $h$. Then under nonuniversality $M$ has bounded width. Indeed both equivalences are supplied simultaneously, so the [simultaneous transversal theorem](../SeeseCovers/Both.md) applies. A shore may always use singleton parts and an edgeless guard.

### A test by inclusion and disjointness

On either shore write $N(u)$ for the neighborhood in the full opposite shore. Join distinct points when $N(u)\subseteq N(v)$ or $N(v)\subseteq N(u)$. This is a supplied guard. Allow external colors on each shore independently, with as many colors as needed. Require the following.

1. In each color the neighborhoods are laminar, meaning every two are disjoint or comparable by inclusion. Each nonempty color has a point whose neighborhood contains every neighborhood in the color.
2. Neither guard has a $K_{t,t}$ with all $2t$ colors distinct.
3. Every ladder of length $h$ has two rows of one color or two columns of one color.

Then unbounded width implies universality. Indeed the largest neighborhood gives diameter at most two in each color. For the width of a single strip, form the inclusion forest of its distinct nonempty neighborhoods, with maximal sets at the roots. Each opposite point in their union has a unique least containing set. Place that point at this node and place each original point with nonempty neighborhood at its corresponding node. Adjacency is exactly descent from the original point's node to the opposite point's node, allowing equality.

A constant-label clique-width expression builds each subtree separately. Keep completed original points under one label and opposite points under another. At a node take the disjoint union of the child expressions, add the opposite points placed there, and add the original points placed there under a fresh label. Join this label to the opposite label and merge it into the completed original label. Take the disjoint union at the roots and include all isolated points separately. This proves the strip bound. The ladder application proves the claim.

One may use the laminar test on just one shore and singletons with the edgeless guard on the other. For example, the descendant sets of all nodes of a rooted tree form one laminar color with a largest member. They can have unbounded branching and depth.

## Explicit reduction of this test to 3-SAT

For fixed $t,h$ the preceding laminar test has a polynomial-size 3-SAT formulation on each explicit input matrix. On a shore $V$ use a Boolean variable $a_{uv}$ for each ordered pair of its points. It means that $v$ is the chosen representative of the color of $u$. Impose the following clauses independently on both shores.

* For each $u$ require $\bigvee_{v\in V}a_{uv}$ and, for distinct $v,w$, require $\neg a_{uv}\lor\neg a_{uw}$.
* Require $a_{uv}\Rightarrow a_{vv}$. Forbid $a_{uv}$ when $N(u)\nsubseteq N(v)$.
* Define $E_{uw}$ by the Boolean equivalence $E_{uw}\leftrightarrow\bigvee_{v\in V}(a_{uv}\land a_{wv})$. Forbid $E_{uw}$ whenever $N(u),N(w)$ intersect and neither contains the other.
* For each biclique of the specified size in the inclusion guard, require the disjunction of $E_{uw}$ over all unordered pairs of distinct vertices in its union, including pairs on the same side.

For each length-$h$ ladder require the disjunction of all row equalities $E_{x_i x_j}$ and all column equalities $E_{y_i y_j}$ with $i<j$, using the variables of the appropriate shores. For the singleton option fix the representative map to the identity and omit the inclusion guard clauses on that shore.

A valid coloring gives a satisfying assignment by choosing one largest point per color. Conversely the fibers of the representative map give the required colors, and idempotence puts each representative inside its fiber. Each biclique clause forbids exactly the all-distinct case. The ladder clauses enforce the two-shore condition. Empty shores require no representative choices. An empty disjunction is false.

The enumerations have polynomial size for fixed bounds. Split long disjunctions into binary gates and introduce a variable for each gate, enforcing both directions of its truth table. For example $z\leftrightarrow(p\land q)$ uses $(\neg z\lor p),(\neg z\lor q),(z\lor\neg p\lor\neg q)$, with the dual rules for disjunction. Assert required outputs by units. This yields clauses of length at most three, with repetitions available for padding. The reduction concerns existence of a certificate on a given matrix. It neither proves a uniform certificate bound for decidable classes nor reduces deciding their theories to one finite instance.
