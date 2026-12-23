# Cycle packing and feedback vertices in plane quadrangulations

Write $\nu(G)$ for the greatest number of pairwise vertex-disjoint cycles and $\tau(G)$ for the minimum size of a set meeting every cycle. [Jones's conjecture](https://www.openproblemgarden.org/op/jones_conjecture) asks whether $\tau(G)\le 2\nu(G)$ in all planar graphs. Known cases include [subcubic graphs](https://arxiv.org/abs/1912.01570) and [based plane graphs](https://arxiv.org/abs/2401.07376).

**Theorem.** Let $G$ be a simple connected plane bipartite graph with parts $A,B$, every face bounded by a four-cycle. Let $H$ be the vertices of $B$ of degree at least four. If the graph induced by $A\cup H$ is a pseudoforest (at most one cycle in each component), then
$$
\tau(G)\le 2\nu(G).
$$

Both sides can have unbounded degrees. The condition holds in particular if distinct members of $H$ have disjoint neighbourhoods. Another case is the vertex-face incidence graph of any simple plane triangulation with at least four vertices, taking the faces as $B$. The unrestricted conjecture remains open here.

## Matching on one side

Call the vertices of $B-H$ small. On $A$ form the graph joining two vertices when they have at least two common small neighbours. Choose a maximal matching $M$. Each matched pair yields a four-cycle through two of its common small neighbours. These cycles are vertex-disjoint since a small vertex cannot see two disjoint pairs.

Put the $2|M|$ endpoints into the feedback set and denote the remaining part of $A$ by $U$. Every small vertex on a packed cycle has at most one neighbour in $U$. Moreover any two vertices of $U$ have at most one common small neighbour, by maximality.

Let $D=G[U\cup H]$. Make an auxiliary graph $J$ by keeping $D$ and joining every pair of vertices of $U$ with a common small neighbour. Each such added edge $xy$ has a unique small witness $b$. Since $b$ has degree at most three, the two original incidences are consecutive in its cyclic order on at least one side. The corresponding face is $x b y f x$ for some $f\ne b$. Necessarily $f\in H$. Assign $xy$ to one such $f$. At each $f$ the assigned edges are a subset of the edges of the polygon on its original neighbours in cyclic order. In particular they form a forest unless they include the entire polygon, and deleting any one vertex of the polygon always leaves a forest.

A feedback set of $J$ meets all cycles remaining in $G$ after the first deletions. Indeed replace each traversal through a small vertex by its added edge. A four-cycle using two small vertices is impossible by uniqueness, and all other cycles give simple cycles in $J$. In the reverse direction, a packing consisting of triangles $x f y x$ with $xy$ assigned to $f$, and cycles using only $D$, lifts to a packing in $G$. Replace the added edges by paths through their witnesses. Disjoint pairs have distinct witnesses, and none is used by the initial packing. It therefore suffices to bound the feedback number of $J$ by twice the size of a packing of these specified types.

## A pseudoforest with polygon edges

We prove the stated bound for any such $D$ and assigned edges by induction on $|V(D)|$, adding the results over components. We may discard any tree of vertices attached at only one point, since it lies on no cycle. A centre $f\in H$ is active if an edge is assigned to it. If there are no active centres, the bound follows directly by taking the unique cycle when present and deleting one of its vertices.

First suppose $D$ is a tree, rooted at a vertex in $U$, or has a unique cycle with some active centre off it. In the latter case root the attached trees at the cycle. Choose an active centre $f$ of greatest depth and let $x\in U$ be its parent. All its descendant centres are inactive. Choose any assigned edge $uv$ at $f$ and pack $ufvu$. Delete $f,x$ for the feedback set.

The descendants of $f$ now induce a forest. Indeed the remaining polygon edges at $f$ form a forest because $x$ was a vertex of the polygon, and the subtrees at the children were disjoint trees with no other added edges. They have no connection to the rest after deletion. Recurse on the part outside the subtree of $f$ with $x$ removed, keeping the surviving assignments there. No chosen triangle vertex occurs there, since both $u,v$ are children or the parent of $f$. This adds at most two deletions per packed cycle.

It remains that $D$ has a unique cycle and all active centres lie on it. Take an active $f$ with cycle neighbours $x,y\in U$. If some assigned edge $uv$ is different from $xy$, choose it and pack $ufvu$. Name the two neighbours so that $y$ is not used by $uv$. Delete $f,x$. As before, the child branches at $f$ together with the surviving polygon edges form a forest, now attached to the rest only at $y$. Thus recurse outside those branches, deleting $f,x$ from the recursive instance and retaining $y$. The recursive packing avoids the triangle, and the attached forest cannot create any cycle.

Finally, if every active centre has only the edge between its two cycle neighbours assigned to it, take one such centre $f$ and pack $xfyx$. Delete $x,y$ for the feedback set. The centre $f$ and its attached branches now form an isolated tree. Recurse on the remaining graph. In every recursive instance the underlying graph is still a pseudoforest and the assigned edges remain subsets of their original polygons. This completes the induction and proves the theorem.
