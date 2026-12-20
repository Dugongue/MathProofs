# Paying for turns without a protected-leaf term

In the [previous potential](../SplayCycles/Reductions.md) a step with Splay cost $s$ and offline cost $b$ was charged a residual $4p+6c$, where $p$ counted protected outer vertices and $c$ counted occupied hanging subtrees. A different score gives
$$
 s\le2(P_{\rm before}-P_{\rm after})+(2K+10)b+4c.
$$
The maximizing set used to define $c$ is now taken for the new score. We do not assert that the old and new maximizers agree.

For an ancestor-closed set $H$ in the offline tree $B$, let $D$ be its ancestor closure in Splay tree $S$. Define a turn in $D$ to be a downward two-edge path whose directions differ. Let $\nu$ be the maximum number of pairwise edge-disjoint turns. They may share vertices. Put
$$
 F(D)=2\,\#\{\text{nonleaves of }D\}+\nu(D),\qquad
 P(S,B)=\max_H(F(D)-K|H|).
$$
Here $K\ge0$, the empty set is allowed, and $0\le P\le3n$. Enlarging a rooted subtree cannot decrease either term of $F$.

For one service take a maximizing $H$ after the step. A hanging subtree is an off-path child subtree of the original search path, including either child subtree of the request $x$. Call it occupied if it meets $H$, and let $c$ count these subtrees. The old feasible set can be formed by adding the offline touched hull to $H$. It contains $x$ and is ancestor closed because the untouched fringe is unchanged. Its penalty increases by at most $Kb$. By monotonicity it is enough to compare the old closure of $H\cup\{x\}$ with the new closure of $H$.

## Local comparison

Write $z$ and $w$ for the counts of same-direction and opposite-direction double steps. Each pair consists of an old grandparent $g$ and parent $p$ above the current position of $x$. Let $A$ and $B'$ be the respective occupancy indicators of the original off-path children of $g$ and $p$. The internal rooted portions of all occupied hanging subtrees remain the same.

Call a same-direction pair empty if both indicators vanish. If there are $e$ empty pairs, the old nonleaf count minus the new count is at least $e-1$. Every old path vertex other than $x$ was a nonleaf. For each empty pair its outer vertex $g$ is a leaf or missing after the step. Only $x$ can newly become a nonleaf.

Fix an optimal set of new turns. Copy to the old tree all turns internal to hanging subtrees, and those centered at their roots when the attachment direction stays the same. A copied root turn uses the corresponding old attachment edge. These copies remain edge disjoint. Reserve as exceptions the root turns of the two subtrees initially hanging from $x$, charging at most one to each occupied subtree.

The new path vertices other than $x$ form two inward-running chains, with $g$ of each same-direction pair an outward leaf in the path tree. This follows by prepending heads to the two sides as in the [chain argument](Compression.md). In the comparisons below, assume the incoming edge to each chain vertex runs inward. Only the two chain heads immediately below $x$ can violate this convention, losing at most two turns in total. A missing vertex contributes no turn.

* **Opposite pair.** In the old tree select the turn using $g\to p$ and the next search edge. In the new tree $g$ and $p$ lie on different chains. A turn centered at either can only go into its own occupied hanging component under the inward convention. The two attachment directions are unchanged. The gain in turns is therefore at least $1-A-B'$.
* **Same pair.** The component of $g$ stays on its outward side. The component originally at $p$ moves to the inward side of $g$. If $B'=1$, select the old turn $g\to p$ followed by the edge into that component. In the new tree count together turns centered at $p$, at $g$, and at the moved component root. These use consecutive pairs of edges on the route entering $p$, continuing to $g$, then to that root, then to a child. At most two can be chosen. The net gain is at least $-1$. If $B'=0$, only the new turn at $p$ is possible, again losing at most one. Including the nonleaf credit of two for an empty pair, the combined gain is at least $1-2(A+B')$.
* **Final single rotation.** Under the inward convention its prepended vertex can turn only into its occupied hanging subtree. Its attachment direction is unchanged. Charge at most one to this component.

The old turns chosen for distinct pairs never share an edge. An opposite pair can end at the next pair's first vertex without using its first edge. The only selected old turn entering a hanging component uses an edge excluded from the copied root turns. Thus all the credits coexist in a single packing.

Combining the loss of two from the possible new nonleaf $x$ with the two exceptional chain heads gives
$$
 F_{\rm old}-F_{\rm new}\ge z+w-2c-4.
$$
Since $s\le2(z+w)+2$ and $b\ge1$, the asserted inequality follows.

## What remains to be bounded

For fixed $K$, summing leaves only $4\sum c$ in addition to the offline term and $6n$ initialization. A bound $\sum c\le L\sum b+Dn$ with absolute constants would settle dynamic optimality. Conversely $c\le s+1$ since a path with $s$ vertices has $s+1$ hanging positions. Thus a bound on the Splay cost also controls this residual. The [fixed-support result](Compression.md) gives $\sum c\le (R_k+1)\sum b+C_k n$. Removing the dependence on $k$ remains unresolved.
