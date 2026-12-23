# Recovering external chains with large directional differences

Use the price $\nu$ of [component compression](Compression.md). A ladder of length $h$ consists of rows $x_i$ and columns $y_j$ with entries $[i\le j]$.

**Theorem.** Suppose the rows of a supplied matrix admit an external partition such that

* for every pair in a part at least one of $N(x)\setminus N(y)$ and $N(y)\setminus N(x)$ has price at most a fixed $a$,
* no ladder of fixed length $h$ uses rows from distinct parts.

Then unbounded width implies ordinary MSO universality. Under nonuniversality no description of the partition, no ordering inside its parts and no choice of the cheaper direction is required. One can take the column partition to consist of singletons. More generally bounded-width column strips and locally orderable errors can both be used as in component compression.

**Proof.** Assume nonuniversality and take integral $a\ge0$, $h\ge2$, increasing bounds if necessary. Write
$$
 d(x,y)=\nu(N(x)\setminus N(y)),\quad
 A=(2h+5)a,\quad D=((h+1)^2+2)A.
$$
The directed distance satisfies the triangle inequality by containment. Compress the graph joining rows of symmetric difference price at most $D$ to one representative per component. It suffices to bound the remaining matrix. Keep all columns and restrict the external partition. Every pair of remaining distinct rows has symmetric difference price greater than $D$.

Draw the supplied arc $x\to y$ for distinct points with $d(x,y)\le a$. Within any part this is a tournament, since opposite arcs would violate separation. A directed triangle would likewise give symmetric difference price at most $3a$ for a pair. Thus each part is totally ordered by the arcs.

### Shortening paths

On any simple directed path meeting at most $h+1$ parts, occurrences of each part are in its internal order. Otherwise choose a shortest segment with its endpoints in reverse order in one part. Every pair of occurrences of the same part strictly inside this segment is forward. Shorten its interior using arcs from earlier to later occurrences of the same part until no two nonconsecutive interior vertices have the same part. At most $2(h+1)$ interior vertices remain. Restoring the endpoints gives directed distance at most $(2h+3)a$, while the reverse distance is at most $a$. This violates separation.

Consequently any interval of such a path shortcuts to at most $2(h+1)$ vertices. All ordered pairs on it have forward distance at most $A$. If a path reaches $h+1$ parts, take the first prefix doing so and select one point in each part in path order. Delete from the columns all forward differences on these $h+1$ points. Their union has price at most $(h+1)^2A$. The remaining supports are nested and all inclusions are strict by separation. Each successive increase supplies a column. The last $h$ rows and those $h$ columns, both in reverse order, give a forbidden transversal ladder.

Hence every simple directed path meets at most $h$ parts. The digraph is acyclic, since deleting the closing edge of a simple directed cycle leaves a path that shortcuts as above, contradicting separation for the ends of that edge.

### Recovering the pieces

For each vertex $x$ mark the maximum number $\ell(x)$ of different parts on a path ending there. These numbers are between one and $h$ and are nondecreasing along arcs. Split each old part by this level. For a nonempty piece take a path attaining the level at its first point. An arc from any point of the piece to a point of the same level can end only in one of the at most $h$ parts of that path. Indeed append the source within the piece if necessary and then the target. Acyclicity ensures no repetitions and a new part would increase the level.

Within each level form the external graph joining pieces with an arc between them. Direct each contact according to one such arc. The preceding argument gives outdegree at most $h-1$. Every induced subgraph therefore has average degree at most $2(h-1)$, giving a proper coloring with $2h-1$ colors. Store level and color by unary marks. Equality of both marks and either equality or adjacency by an arc in either direction recover exactly the pieces.

Each recovered piece is ordered by the arcs, so its strip has bounded width by the [one-direction operator theorem](../SeeseOneSided/Operators.md). Indeed each column parity on selected rows is tested by alternating along this order. A ladder on $h^2+1$ distinct pieces would meet at least $h$ old parts and restrict to a forbidden transversal. Apply the [one-shore theorem](../SeeseCovers/Transversals.md) and then component compression. $\square$

With $a=0$ the test uses just inclusion of neighborhoods. For general $a$ the price may count an entire unordered column strip as one unit, so even the direction of a comparison of cardinalities could be wrong. The proof uses only subadditivity and separation.
