# Deciding global interaction from local factors

Use the support comparison language of [the invariant](Invariant.md), with affine scalars and no active local reading. At each site group the indices of all incident factors into a single index. Each factor is a nonempty finite relation on its incident sites, using its own coordinate at each site. A grouped tuple is supported exactly when every factor accepts its local tuple. Each site has its own vector type. Arbitrary joint choices within a site are essential.

## A finite obstruction without building the product tensor

For each factor $f$ and each ordered pair of its supported tuples $p,q$, record two sets of sites:

* $A_f$ consists of the positions that change from $p$ to $q$.
* $B_f\subseteq A_f$ consists of the changes that, performed **alone** on $p$, give a tuple outside the factor.

Include the empty pair of sets by taking identical tuples. The following two tests are exact.

1. Some individual factor fails neighborhood refinement.
2. One record per factor can be chosen so that
   $$
   \varnothing\ne\bigcup_f A_f=\bigcup_f B_f.
   $$

**Theorem.** Either obstruction gives arithmetic activation. In their absence the grouped network admits the Presburger reduction.

For refinement, the neighborhood of a joint index is, after rearranging coordinates, a product of its local neighborhoods and the unrelated factors. Witnesses therefore combine independently. A local failure persists by fixing all other factors at allowed tuples. Any grouped witness would project to a local one since its neighborhood contains the specified context.

For connectivity, assemble the ordered pairs into two global tuples. Restrict each site to its two endpoint choices. Equality of unions makes the first endpoint isolated, with a distinct second endpoint. Conversely in a disconnected box take a closest pair in different components. Its spanned box contains just the endpoints by minimality. Every changed site must be blocked by at least one factor. This gives the required records.

The same proof gives a quantitative deletion rule. List every nonempty obstruction by the factors with nonempty records and add singleton obstructions for refinement failures. The minimum number of whole factors to discard is exactly the least size of a set meeting every listed obstruction. Indeed an unused factor can always be reinstated with a constant tuple, and deleting unused factors preserves every witness. This measure need not count all cycles of the incidence graph.

## When the cycle test is exact

Assume every individual factor passes both tests of the invariant. In any nonempty record $B_f$ is a proper subset of $A_f$, since connectivity of the endpoint box allows a first move. For a global obstruction direct each changed site to a factor blocking it, and each selected factor to a changed site it does not block. The resulting finite directed graph has a cycle, and no two-cycle is possible. Thus an incidence forest is always safe.

Conversely, suppose every pair of distinct sites of each factor can be exposed by restricting the factor to a product of index subsets and projecting onto that pair so that the projected support is nonrectangular. That projection is connected, since a supported path projects to a walk with possible repetitions. A connected nonrectangular binary relation contains three corners of a rectangle with the fourth absent. Indeed along a shortest path in the bipartite graph from a row to a missing column neighbor, the first three edges supply those corners.

On an incidence cycle orient the traversal. In each cycle factor label two values at the incoming and outgoing site so that the pair $10$ is forbidden and $00,01,11$ are allowed in the restricted projection. Restrict the grouped index of each cycle site to use the same bit on its two cycle incidences. Keep any additional coordinates there independently restricted to the chosen local boxes, and similarly at off-cycle sites. Freeze noncycle factors. The inequalities around the cycle force every bit equal. Both settings extend because all other local coordinates can be chosen independently across factors, even if some off-cycle sites coincide. A single-site move cannot connect the settings. This proves the converse.

In particular this holds for factors on at least two bits forbidding just the all-ones tuple. Inside any box lower a free bit whenever necessary to reach the coordinatewise minimum, so connectivity holds. Neighborhoods are nested. Fix all other bits to one to expose a triangle. For graph edges with nested rows, remove rectangular edges when testing for cycles, as these contribute only unary restrictions. The minimum number of interacting edges to remove is then the graph cycle rank.

### A cycle that does not activate arithmetic

Take a factor on $a,b,c$ which is the product of a triangle on $a,b$ and the full unary relation on $c$. Add a triangle on $a,c$. The incidence graph has a cycle through $a,c$, but separating the unary factor leaves a tree of interacting edges. The test correctly accepts the network. Merely counting cycles before checking which interactions can be exposed would give the wrong answer.

## A different mechanism from sharing vector types

Consider three unary tensor observations on a common two-index vector $(X,Y)$, with supports $\{1\},\{2\},\{1,2\}$. They read $X,Y,X\cup Y$. Any two pass both tests, because their two neighborhoods are nested or disjoint. Together the common context has no refinement. Thus all three jointly define multiplication in the invariant language while each proper subfamily is decidable. There is no cycle of product factors involved. This explains why both the refinement and connectivity tests are needed.