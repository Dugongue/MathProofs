# Consequences for transductions and elimination

## First-order logic

Call a class inherently linear for a logic if each fixed transduction in that logic has linear neighborhood complexity, with its own constant. Taking two copies with marked shores makes this equivalent to the incidence formulation of [the linear theorem](Linear.md).

**Corollary.** A graph class is inherently linear for FO if and only if every weakly sparse FO-transduced class has bounded expansion. Weak sparsity here means exclusion of some fixed biclique as a subgraph.

Assume inherent linearity. On any such transduced class the [pair lemmas](Pairs.md) give bounded degeneracy and a fixed first-order description of arbitrary subgraphs by unary parameters. Thus for every fixed radius $r$, distance at most $r$ in an arbitrary subgraph is a supplied incidence. Its trace count is linear uniformly over the subgraphs. Apply [Reidl, Sánchez Villaamil and Stavropoulos, Theorem 1](https://arxiv.org/pdf/1603.09532) to obtain bounded expansion.

Conversely keep one row witness per realized pair on a marked column set and restrict to these two shores. The resulting incidence graphs are weakly sparse, with degree two on the witness side. This is a fixed transduction, using a mark and checking degree two even on arbitrary guesses. The graph of realized pairs is a depth-one minor. Contract each witness to one of its endpoints, grouping by endpoint into disjoint stars. Bounded expansion gives the pair bound. Apply the linear theorem.

The implication from this criterion to inherent linearity uses no stability hypothesis. Under the additional assumption of monadic stability the characterization by [the reversal theorem, Theorem 1 and its corollary](https://arxiv.org/pdf/2601.14906) then gives structurally bounded expansion.

## Ordinary vertex-set MSO

**Corollary.** A class is inherently linear for ordinary MSO if and only if it does not MSO-transduce all finite graphs. In particular the linear and partition estimates apply to every class with decidable common MSO theory.

Indeed the same incidence construction supplies every subgraph of the graph of realized pairs by marking witnesses. If these pair graphs had unbounded treewidth, the excluded grid theorem gives subdivisions of arbitrarily large subcubic split grids as subgraphs. To see this, use a planar square grid with each vertex split into two adjacent ends for the north and east, and south and west edges respectively. A minor model of a subcubic graph yields a subdivision by taking the median of at most three attachment points in each branch tree. Mark the ends and suppress subdivision vertices by MSO connectivity. Mark end types and both coordinates modulo three. The split pairs and oriented horizontal and vertical successors are now identifiable. Row and column connectivity and a marked diagonal let arbitrary cell marks describe any finite graph. See also [the sparse graph argument](../SeeseOverlap/Foundations.md).

Nonuniversality therefore bounds the treewidth of pair graphs, hence their number of edges linearly. Apply [the linear theorem](Linear.md). In the reverse direction all graphs include the incidence graphs of arbitrary complete graphs, violating even the pair bound. A decidable common theory precludes universality by backward translation and undecidability of finite graph satisfiability.

In particular, on any supplied binary matrix of rank $r$ there are at most $O(1+r)$ distinct rows and likewise columns. Take a column basis, on which all row distinctions survive. This applies also on arbitrary marked rectangles.

## Where simultaneous choice enters

Under nonuniversality every induced graph with at least two vertices has two vertices whose open neighborhoods differ on at most a fixed number of points. More generally for any nonnegative vertex weights on an $n$-vertex induced graph there is a pair with difference of weight at most $C/n$ times the total. This is [Dreier et al., Lemma 13](https://arxiv.org/pdf/2607.10941) with exponent one, applicable because the same trace bound holds on every restriction. Real weights also follow by approximation. Repeating deletion of one endpoint to a singleton gives an external sequence of bounded-error row differences.

Here is a precise sufficient selection statement. Suppose in graphs of a decidable class such a deletion to a bounded-width residual can be carried out so that at each step the other endpoint is a later vertex and **all** the ordered endpoint pairs of the sequence are given by one fixed MSO predicate with common unary advice. Then the class has bounded clique-width. Indeed take the two-element source sets in the [simultaneous elimination theorem](../SeeseSelection/Elimination.md), with the constant empty response and the difference bound as the exception budget. The hypotheses now hold. The order itself needs no description.

We obtain the same conclusion if there is a single supplied connected graph excluding a fixed biclique on the original instance and the following holds. In each nonsingleton subset inducing a connected subgraph of that graph some usable pair is an edge of the subgraph and one endpoint can be removed leaving it connected. Choose such edges and delete such endpoints successively. The [pair lemmas](Pairs.md) allow the selected edges to be marked. They form a forest since each deleted vertex has one edge going forward to a later vertex, and a cycle would give two such edges at its earliest vertex. Mark the last vertex as root. Orient this tree towards the root by MSO connectivity, thereby supplying the ordered pairs.

The trace argument gives close pairs on each restriction separately. It does not provide either simultaneous description above. Taking the union of all pairs close on some restriction would already include all pairs for difference bound two.
