# Measuring the obstruction to gluing orbital maps

AI-assisted informal proofs. The question is whether maps on small unions of vertex orbits can be chosen to agree everywhere. The bound below applies to comparisons with exact nilpotent automorphism groups supplied. It does not give an unambiguous exclusion verifier for general graphs.

Fix constants $b\ge 2$ and $d\ge1$. Call each nonempty set of at most $b$ vertex orbits a bag. Use a bag also to denote its union of vertices. Let $K$ be the exact group of a colored graph. Suppose on each single orbit the induced permutation group has a pointwise base of size at most $d$. This implies a base of size at most $r=bd$ on every bag. There is no global base bound.

## A polynomial diagram

Adapt [the bounded-base construction](../IsomorphismOnOverlaps/Rigid.md). Include nodes for vertex orbits and bags with membership incidence. Include nodes for $K$-orbits of ordered tuples of lengths $1$ through $r+1$ supported within some bag. Use one shared node per tuple orbit across all bags. Record length, equality pattern, colors, adjacency on coordinates and the ordered list of vertex orbits. For each bag mark relative to it the orbits of length-$r$ base tuples inside it, allowing padding by repetitions. Use the projected group on that bag to check the base property.

For each such base $B$ in a bag $S$ and every tuple $x$ inside $S$ of an included length $a$, record the relation

$$
(S,[B],[B,x_1],\ldots,[B,x_a],[x]).
$$

Record also the pairs $(S,[B],[B,v])$ for $v\in S$, written as triples. Use set semantics. This is polynomial by tuple orbit traversal. Nodes for distinct relations and their coordinate incidences with separate role colors give a graph encoding with unique extensions. Three private paths of lengths $1,2,3+c$ per vertex of positive color $c$ remove colors if needed.

Any original isomorphism induces a diagram isomorphism by conjugation. Conversely a diagram map determines for each bag $S$ a bijection $f_S$ onto its assigned target bag. Choose a base representative $B$ and a representative $B'$ of the assigned base orbit. Extensions $[B,v]$ correspond bijectively to points of $S$ by triviality of the projected stabilizer. The extension records give the bijection. The longer relation forces the prescribed image of **every** tuple label on $S$ to equal $[f_S(x)]$. Move a realizing target base to $B'$ and all its extensions are forced simultaneously. In particular the local map preserves the graph data.

On an overlap $U=S\cap T$, the ratio $f_S^{-1}f_T$ restricted to $U$ belongs to the projection $K^U$. Indeed it preserves every tuple orbit there. A base of $U$ of length at most $r$ and that base extended by each point force one group element on the entire overlap. The same argument proves uniqueness of each local map modulo the projected group.

## Results

[The gluing argument](Gluing.md) bounds the order of the diagram automorphism group by a computable product of first cohomology orders. If this product is one, the construction gives a many-one reduction to rigid GI on pairs passing the tests. A fixed constant bound suffices for a polynomial smart oracle reduction to rigid GI. The proof also gives a phase-shift criterion when the bound is smaller than the prime.

[The parity example](Parity.md) shows why fixed bag size alone cannot guarantee a lift, even for elementary abelian groups acting regularly on each orbit.
