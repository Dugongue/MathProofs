# Sparse graphs inside a nonuniversal class

All transductions below use ordinary vertex-set MSO with finitely many unary parameters and bounded copying. They compose by substitution, representing any set on copies by a tuple of sets. Work throughout in a host from which no such transduction produces every finite simple graph. We only need that intended instances are among the outputs. When a property such as exclusion of a fixed biclique matters, the transduction can filter for that property.

**Sparse graph lemma.** Any transduced family excluding a fixed biclique as a subgraph has bounded treewidth. Moreover a chosen orientation of bounded outdegree of such graphs can be encoded with unary advice so that the colors of the outneighbors of each point are distinct and absent from its inneighbors.

## Grid argument

If arbitrary subgraphs of a family can be produced, that family has bounded treewidth. Otherwise the [excluded grid theorem](https://www.sciencedirect.com/science/article/pii/S0095895684710732) gives every planar graph as a minor somewhere. Use a square grid with each vertex split into two adjacent ends receiving respectively north and east, south and west. The result is planar and subcubic. Its minor model gives a subdivision as a subgraph by taking in each branch tree the median of the at most three contacts, allowing repeated contacts. For two contacts choose one as center.

Mark the original ends, recovering edges by connectivity through unmarked interiors, expressible in MSO by absence of a separating cut. Mark end types and both coordinates modulo three. Edges with identical coordinate colors are exactly the split pairs. Represent each pair by its first end. Coordinate differences recover directed grid successors, and connectivity gives row and column equivalence. Mark the diagonal and use its vertices as output points. The intersection of the row of one and column of another reads a unary bit encoding any desired adjacency. This contradicts nonuniversality.

## Small traces

For any fixed definable incidence on named points and any subset $X$ of its column side, the graph joining the two points of each exact two-element row trace on $X$ has bounded treewidth. Indeed marking rows and restricting vertices gives arbitrary subgraphs. Thus it has $O(|X|)$ edges.

For fixed $r$, join all pairs co-occurring in any row of size at most $r$. Within any vertex subset $W$ this graph has $O_r(|W|)$ edges. Choose a witness per pair and independently keep each point of $W$ with probability one half. Each pair has probability at least $2^{-r}$ of surviving as an exact pair, so the assertion follows by expectation. In particular this graph has bounded degeneracy. The number of its nonempty cliques is linear by specifying the first vertex in a degeneracy order and a subset of its later neighbors.

## Degeneracy and orientation

Suppose a transduced graph excludes the biclique of side $r\ge2$. Take open neighborhoods on a separate copy, restricting to any $n$ chosen columns. Each trace of size exactly $r$ has fewer than $r$ witnesses since the graph has no loops. By the small trace argument applied after restriction, all such traces are cliques of a bounded degeneracy graph on the columns. Thus only $O(n)$ vertices have degree exactly $r$ into the selection. For $a\ge2r$, independently retaining columns with probability $1/a$ turns any degree in $[a,2a)$ into degree $r$ with probability at least $2^{-r}/(16r!)$, by the binomial formula. Hence only $O(n/a)$ vertices have degree in that range. Summing over dyadic ranges starting at $a$ bounds the number of vertices of degree at least $a$ by $O(n/a)$. Applying this to the vertex set of any induced subgraph bounds its minimum degree.

Orient in a degeneracy order, or use any orientation of fixed outdegree bound $D\ge1$. Add edges between distinct ends of directed two-step walks and between pairs of outneighbors of a common vertex. The first additions inside $W$ number at most $D^2|W|$. For the second let $m\ge |W|>0$ pairs occur in $W$, choosing a center for each. The centers have altogether at most $2D(m+|W|)$ incidences into $W$ by counting edges of the union. Each center is chosen at most $D^2$ times. Thus at least half the pairs have a chosen center with at most $8D^3$ contacts in $W$. The small trace argument on neighborhoods restricted to $W$ yields $m=O(|W|)$. The augmented graph consequently has bounded degeneracy. Properly color it with boundedly many colors and record at each vertex the colors of its outgoing neighbors by unary flags. The added edges make the decoding unambiguous. Extra flags at the tails now select arbitrary edges. By the grid argument the original graphs have bounded treewidth.

## Naming sets of bounded point multiplicity

For completeness suppose a predicate on nonempty sets gives a family where each point lies in at most $p$ members. We explain how to name these members by individual vertices in boundedly many copies with definable membership. The argument is by induction from $p=0$.

Mark an inclusion-minimal hitting set $X$. Each point of $X$ has a member meeting $X$ only there. Group members by equal trace on $X$. Singleton traces name their own groups. Larger traces have multiplicity at most $p-1$ at each point of $X$, so induction names the remaining groups. Each group has at most $p$ members.

For each group choose a witness from the symmetric difference for each pair of members, in at most $\binom p2$ positions. Draw an arc to any other group whose member contains such a witness. The outdegree is bounded by $p\binom p2$, so the underlying graph has bounded degeneracy. Store a proper bounded coloring on the group names. For each color and list position mark the union of its witnesses. A member of that color meets a mark exactly when it contains its own group's corresponding witness. These bits distinguish the members within a group, so tag each group name by the realized bit strings. This gives the required names and incidence by existentially testing the group trace and bits of a candidate member.

The intersection graph of these named sets has bounded degeneracy by the small trace argument, taking the points as rows and names as columns. Hence they may also be colored with a bounded palette so that same-colored sets are disjoint.
