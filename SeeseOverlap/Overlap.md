# Naming large sets with bounded intersections

A host is nonuniversal if no fixed ordinary vertex-set MSO transduction with unary parameters and bounded copying produces all finite simple graphs from it. All bounds below can depend on the host class and the defining formulas. They need not be effective.

**Theorem.** Suppose a fixed MSO predicate defines a family of distinct sets of points in each of a collection of instances transduced from a nonuniversal host. Any two different sets in an instance meet in at most a fixed number $M$ of points. Then the abstract incidence graphs have bounded degeneracy. Moreover there is a constant $L$ such that all sets of size at least $L$ can simultaneously be represented by individual vertices in a fixed transduction with their incidence relation. Their incidence graphs have bounded treewidth.

The hypothesis concerns intersections of sets. A point may belong to arbitrarily many sets. A name is a vertex of a tagged copy of the point structure, with the represented set recoverable by the transduction. The unary parameters need only admit correct choices. We may restrict outputs by any indicated MSO tests. In using a bound for transduced graphs excluding a biclique we can always filter outputs by that exclusion.

## Two counts before naming

Increase $M$ to at least one. Fix $k$ as in the [exact trace lemma](Trace.md). On any subset of $n$ points the number of members with trace size exactly $k$ is at most $Cn$ by that lemma. Traces of this size determine their members uniquely.

Dually, take any external family of $m$ members. At most $C'm$ points belong to exactly two of them. To see this, partition the members in two parts so that at least half of these points lie across the partition, by independent fair coins. In each part delete members successively as long as one has fewer than $k$ points private to it within the remaining part. At each deletion fewer than $k$ points cease to be covered on that side. Thus fewer than or equal to $km$ crossing points in total are lost. In each part the survivors can now be simultaneously named by the last assertion of the exact trace lemma, independently for the two parts.

Mark just the surviving crossing points. Each belongs to exactly two named sets. On the at most $m$ names the graph joining pairs witnessed by a marked point has $O(m)$ edges by the [exact pair argument](Foundations.md). Indeed we can keep arbitrary edges by marking individual witnesses, so unbounded treewidth would give universality via grids. Each pair accounts for at most $M$ points. This proves the dual count. No parameter for an arbitrary collection of unnamed sets was used.

## From counts to an orientation

On either shore let $n$ be the number of vertices selected there, and count vertices on the other shore by their degrees into this selection. For a fixed $r$ equal to $k$ or $2$ respectively, the exact count at $r$ is linear in $n$ for every selection. If $a\ge 2r$, retain vertices of the selection independently with probability $1/a$. Each opposite vertex of degree between $a$ and $2a-1$ has probability at least
$$
 \binom{a}{r}a^{-r}(1-1/a)^{2a}\ge 2^{-r}/(16r!)
$$
of degree exactly $r$ afterwards. Hence there are $O(n/a)$ such vertices. Summing over $a=d,2d,4d,\ldots$ gives $O(n/d)$ vertices of degree at least $d$ for $d\ge 2k$. These are ordinary counting arguments even on the unnamed shore.

A nonempty induced incidence subgraph of minimum degree $d$ would therefore have each shore of size at most a constant divided by $d$ times the size of the other. This bounds $d$ uniformly. Write $D\ge 1$ for a degeneracy bound and orient the abstract incidence graph in a degeneracy order with outdegree at most $D$.

## Simultaneous names

Take $L=(k+1)D$. Every member of size at least $L$ receives at least $kD$ incoming incidences. For any $m$ such members their union thus has at least $km$ points. By Hall's theorem applied to $k$ copies of each member we may assign each member $k$ points in it, all assignments disjoint.

Join two large members when one contains a point assigned to the other. Among any $m$ of them there are at most $D(k+1)m$ such pairs, by counting incidences between these members and their $km$ assigned points. This graph has bounded degeneracy and hence a bounded proper coloring. Within each color the assigned points are private. Apply the exact trace lemma separately for each color, retaining just the intended names. This proves simultaneous naming. Two names share at most $M$ points, so the resulting incidence graph excludes a fixed biclique. Its treewidth is bounded by the [weakly sparse criterion](Foundations.md).

The orientation of the unnamed graph, the matching and the coloring served only to prove existence of the unary marks. The decoding formula does not quantify over any of these objects.
