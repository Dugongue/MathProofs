# Exact seven-dimensional classification

There are exactly three face-minimal bridge obstruction classes on seven coordinates. The smaller fibers are the set

\[
S=\{4,11,52,59,84,91,100,107,112,115,117,118,121,122,124,127\}
\]

and the two extensions $S\cup\{123\}$ and $S\cup\{116,123\}$. The support sizes distinguish the classes. Each example satisfies ordinary exchange through distance three in both fibers. Each has 12 bad distance-two pairs in the full cube and none on any proper face. The 16-point example also has a direct written proof. [Seven-dimensional example](BridgeSeven.md)

## Why the enumeration is complete

Write $g(x)$ for the xor of the output bit with the parity of $x$. Cut edges in the original coloring are exactly cube edges joining equal phases. Reachability between two same-color vertices at an even distance agrees with graph reachability within their phase.

Paired exchange through distance three says that a point which is the unique vertex of its phase on any square is isolated in that phase. To see this, translate the point to $x$ and write the square as $x,x+a,x+b,x+a+b$. A same-phase neighbor $x+c$ outside the square would give an ordinary distance-three failure from $x+c$ towards $x+a+b$, with prescribed flip $c$ and candidates $x,x+a,x+b$. Conversely every failed ordinary distance-three exchange has this form after translating the offending cube. The checker generates the five-literal clause for both phases and compares it with the direct exchange checker on all four-cube tables.

In a phase component, call a coordinate active if an edge in the component uses it. If $x$ is in the component and its translate $x+i$ in an active axis is outside the component, then $x+i$ is isolated in the opposite phase. For the proof, take a path from $x$ to an endpoint of an $i$-edge. At the first transition from absence of the $i$-neighbor to presence, the absent neighbor is the unique vertex of its phase in a square. If the path had any earlier step, the previous absent neighbor would be adjacent to this isolated point in its own phase. Thus the transition must be the first step and the claimed neighbor is isolated.

Choose a bad pair, translate it to $0,3$, and complement the output if needed to give those vertices phase one. Both difference axes are active along a connecting path. Its missing middle vertices $1,2$ must be isolated by the preceding argument. In particular their translates by each external coordinate have phase one. There is no external axis for which both endpoints' translates have phase one, since those isolated middle vertices give a short bridge using that axis. The path's first and last edge axes are external and distinct. Permute them to the axes represented by $4,8$, respectively. This gives the eight endpoint and helper assignments in the checker. The restrictions used by the enumeration are therefore necessary for every bad pair up to symmetry, and they also ensure absence of a short bridge for the normalized pair.

The search asks that every four-face have the bridge property. It encodes this by finite four-face clauses and cross-checks their equivalence against direct even-neighbor reachability on every four-cube satisfying both distance-three axioms. Given the exact results in dimensions at most six, this four-face premise suffices for every proper face of a seven-cube to have the bridge property. [Six-face check](SixFaceCheck.md)

The solver processes the remaining formulas as follows.

1. If the two distinguished vertices are disconnected, let $A$ be the graph component of either one in the model. Any connecting phase-one path in any other coloring must meet the full-cube outer vertex boundary of $A$, since $A$ includes exactly one distinguished vertex. The solver adds a clause requiring some vertex of this boundary to have phase one.
2. If they are connected, the model is an obstruction. Block it and its images under permutations of the three nondistinguished axes, reversal of the difference axes, and interchange of the endpoints with the helper axes. Each blocked coloring is equivalent to the representative.
3. Once the strengthened formula is unsatisfiable, every genuine obstruction is accounted for. Each added clause either is satisfied by every coloring with a connecting path or removes only a classified representative and its equivalent images.

The [standalone classification source](SevenClassificationSource.md) regenerates this search. It independently checks each explicit support by direct ordinary exchange and graph search on every proper face. The optional `--certificate seven` argument emits a DIMACS instance with the boundary and orbit clauses and a clausal unsatisfiability trace. The latter can be replayed with [DRAT-trim](https://github.com/marijnheule/drat-trim).
