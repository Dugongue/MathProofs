# Independent degrees for factor distance and first-order truth

Let $P$ be a computable height-two poset. Its finite downsets form a distributive lattice $L(P)$ under union and intersection. In the following construction principal downsets can be listed effectively. A product coordinate is an indecomposable factor of the weak direct product based at the empty downset, so each state occupies only finitely many coordinates. The distance counts factors on which two states differ.

**Theorem 4.** Given any two c.e. sets $A,B$, one can construct a computable incidence poset $P$ of maximum comparability degree 3 such that

* the factor distance function on $L(P)$ has Turing degree $\deg_T A$,
* the first-order theory of $P$ and its elementary diagram both have degree $\deg_T B$.

Every irreducible principal ideal of the lattice, meaning $[0,j]$ for a join-irreducible $j$, has size at most 5. Every connected component of the poset realizes the same finite neighborhood types. The two degrees can therefore vary independently even when there is no division into components reserved for different tasks. The logical assertion is about the base poset, not first-order truth in the lattice.

## Why distance is connectivity

The join-irreducibles of $L(P)$ are the principal downsets of points. Every finite downset has a unique irredundant expression as the union over its maximal points. In a product each irreducible lies on a single axis, since two nonzero coordinates allow a proper decomposition. Comparable irreducibles must share an axis. Conversely splitting finite downsets by connected components of the undirected comparability graph gives the weak product and no component can split further. Thus distance counts the components meeting the symmetric difference. In particular the distance between the principal downsets of two distinct points is 1 or 2 according as they are connected or disconnected. In an incidence poset vertices are minimal and edges are above their two endpoints, giving principal lattice ideal sizes 2 and 5 respectively.

## Constructing the graph

Take disjoint finite paths, with some spine vertices marked by attaching one pendant leaf each. Consecutive marks along the spine must have distances in

$$
S=\{2,4,6,\ldots\}\ \cup\ \{2x+3:x\in B\}.
$$

Start a new singleton spine with a marked vertex labelled $i$ at stage $i$. Keep track of these original vertices. At each stage process all as-yet unprocessed pairs of existing labels $2x,2x+1$ for which $x$ has appeared in $A$. Join the two corresponding paths end to end. Always leave the two outer ends unchanged during the join. If the distances from the chosen ends back to their nearest marks are $a,b$, choose the connecting segment of length 2 or 3 making $a+b+\text{length}$ even. Use fresh internal vertices. A singleton can supply either end. No label participates in another pairing.

After the joins extend both ends of every path. On each side place the next mark at a positive **even** distance from the previous outermost mark, strictly beyond the current endpoint. Then append all finite lists of currently known allowed gaps of length at most the stage with entries at most the stage, inserting an even gap of 2 between lists. Finish with a fresh unmarked end. The known gaps are the positive evens and those certified so far by the enumeration of $B$. Each stage is finite and effective. Empty initial lists cause no difficulty. Marks receive their leaves immediately and are never added retrospectively.

Every spine vertex eventually has both spine neighbors, and all neighbors of an introduced vertex are final after at most the next stage. Assign consecutive names at creation. This gives computable adjacency and computable finite balls. The limit consists of doubly infinite spines with leaves. Every finite allowed gap list occurs infinitely often in every component, since extensions continue forever on both ends after the possible single merger. No joining step introduces a forbidden gap.

For the poset take the incidence structure of this graph with an effective naming of vertices and edges. For connectivity, attach to every new object a label of the finite path to which it was added, choosing either original label after a merger. Two labels are connected exactly when equal or a designated pair certified by $A$. This gives the distance upper bound by finite grouping. The two original vertices for $2x,2x+1$ give the reverse reduction.

## Computing first-order truth

The graph is first-order interpretable on minimal points by common incident edges. Spine vertices have graph degree at least 2, and marked ones have degree 3. For fixed $x$ a formula can name a simple spine segment of length $2x+3$ with marked ends and no marked interior vertex. This detects $x\in B$.

For the converse, with a $B$ oracle one can list exactly the isomorphism types of all rooted radius-$r$ balls of the incidence poset. Take spine windows extending $r+2$ vertices on either side of a central vertex or central edge, decorate with all binary patterns whose successive marked positions have gaps in $S$, and include pendant leaves and incidence points. Allow all root kinds at the center, including the pendant vertex and pendant edge when present. Truncate to radius $r$. Each candidate window extends on both sides by placing exterior marks sufficiently far away at even gaps. An entirely blank window fits inside an arbitrarily long even gap. By the list construction every such window actually occurs infinitely often in every component. Conversely these windows cover every possible ball.

Here is the locality argument for parameters. Put $r_0=0$ and $r_{q+1}=3r_q+1$. Truth of a rank-$q$ formula on a tuple is determined, within this structure, by the induced union of its radius-$r_q$ balls with the tuple named. At rank zero this records atomic truth. For an existential quantifier with remaining rank $q$, a witness within $2r_q+1$ of the tuple has its entire $r_q$ ball inside the known larger union and transfers across a marked isomorphism. A farther witness has a disjoint ball with no crossing adjacency. Each listed type has a representative arbitrarily far from any finite tuple by infinite repetition and finite degrees. This proves the induction in both directions. To evaluate a quantifier enumerate the finitely many near candidates and search for one far representative per listed ball type. This also works starting with the empty tuple. Therefore the elementary diagram reduces to $B$. ∎

## Removing all decorations

Omit marks and leaves and use ordinary path extensions and joins. The ball argument now needs no oracle. The pairing construction still realizes every c.e. distance degree on computable copies of a single isomorphism type, a countably infinite union of alternating incidence double rays. There are infinitely many components because each contains at most two labels. Conversely connectivity in any computable copy is c.e. by finite paths, and the distance function and connectivity compute one another. Predecessors can be recovered by searching for the two neighbors and inspecting their order.

Even a single double ray has the same first-order theory as the infinite union by the same ball argument. With any fixed finite number of components, connectivity in each copy is computable by hardcoding one point per component and searching for paths. Thus the first-order theory alone cannot detect this difference in distance spectra.

**Context.** See [Csima and Khoussainov on intrinsic reachability](https://www.math.uwaterloo.ca/~csima/papers/Reachability13.pdf), [computable permutation orbits](https://arxiv.org/abs/1612.05136), [Gaifman locality](https://logic.rwth-aachen.de/files/AMT-WS19/chapter4.pdf) and [Bazhenov and Ng on effective universality of distributive lattices](https://arxiv.org/abs/2612.32161). The construction here uses the same decorated paths for the parameter-free logical lower bound and for the connectivity coding.
