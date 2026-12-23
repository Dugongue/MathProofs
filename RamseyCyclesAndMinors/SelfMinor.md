# Proper self-minors from an open set of thin ends

An end is an equivalence class of rays, where two rays are equivalent when no finite vertex set separates their tails. Fixing the component containing a tail after deleting a finite vertex set gives a basic open set of ends. The degree of an end is the supremum of the sizes of families of pairwise vertex-disjoint rays belonging to it.

**Theorem.** Let $G$ be a connected, infinite, locally finite simple graph. Either of the following hypotheses suffices for $G$ to have a proper minor isomorphic to itself.

1. Some nonempty open set of ends has constant degree $k$ with $1\le k\le 3$.
2. There is an isolated end of any finite degree.

More precisely, give $G$ any finite vertex colouring and prescribe a finite set $F$ of vertices. There are disjoint nonempty finite connected branch sets $B_v$ in $G$, indexed by $v\in V(G)$, such that every edge $uv$ has an edge between $B_u$ and $B_v$, each $B_v$ contains a vertex of the colour of $v$, and $B_v=\{v\}$ for $v\in F$. At least one branch set has more than one vertex.

This also proves the proper self-minor assertion after adding finitely many vertices with arbitrary incident edges. Refine the colours of the original vertices by their neighbourhoods in the added set, then give each added vertex its own singleton branch set.

The unrestricted question has an [uncountable counterexample due to Oporowski](https://doi.org/10.1002/jgt.3190140502). This proof addresses a class of countable graphs. The degrees of ends outside the specified open set and the tree-widths of finite subgraphs are unrestricted.

## Cutting the graph into finite pieces

Use the linked, tight, componental rooted tree-decomposition $(T,(V_t))$ into finite bags from [Albrechtsen, Jacobs, Knappe and Pitz, Theorem 1 and Section 3](https://arxiv.org/pdf/2405.06753). The hypothesis of finite tree-width there allows unbounded finite bag sizes. It holds here since a connected locally finite graph is countable and admits a decomposition along a ray by increasing finite sets exhausting the vertices.

Direct the tree away from its root. For an edge $e=pt$ from parent to child, put

$$
S_e=V_p\cap V_t,\qquad
U_e=\bigcup_{x\text{ descended from }t}V_x,\qquad
A_e=U_e\setminus S_e,
$$

including $t$ among its descendants. The strict side $A_e$ induces a nonempty connected graph and $N(A_e)=S_e$. The two sides of a tree edge overlap exactly in its adhesion $S_e$, by connectedness of each vertex's bag occurrences.

The end display results of the cited paper identify the ends homeomorphically with the rooted rays of $T$. Along a ray corresponding to an end of degree $k$,

$$
\liminf_e |S_e|=k,\qquad \liminf_e S_e=\varnothing.
$$

Indeed a locally finite graph has no dominating vertex, as deleting its neighbours isolates any vertex. Work below a nonempty bag on a ray in the given open set, far enough out that all continuations are in the set. In case 2 take the open singleton. Such a bag exists arbitrarily far along the ray by the first display about adhesions.

This part of $T$ is locally finite. Below a nonempty bag every child adhesion is nonempty by connectedness of $G$, and the pairwise disjoint strict child sides each receive an edge from the bag. The bag has only finitely many incident edges. Also each vertex occurs in only finitely many bags in this part of $T$. Otherwise its connected occurrence subtree would contain a ray by König's lemma, contradicting the empty set limit inferior. We can therefore narrow the cone further to avoid all occurrences of $F$.

Call a tree edge live if some rooted ray traverses it. In a smaller cone containing a ray, every live edge has order $|S_e|\ge k$. Indeed, if every such cone contained a live edge of smaller order, successively choosing these edges strictly farther down nested cones would produce a ray of limit inferior less than $k$. Every ray still sees order $k$ infinitely often.

Choose a live edge $e_0$ of order $k$ there. Form a new rooted tree $R$ of live order-$k$ edges starting at $e_0$, taking as children of $e$ the first subsequent such edges on all continuing rays. Write $C(e)$ for its children. The portion of $T$ below $e$ stopped just before crossing these children is finite by König's lemma, since no ray avoids the next cut. Hence $C(e)$ is finite, and the union of the bags in this portion is the finite set

$$
X_e=U_e\setminus\bigcup_{f\in C(e)} A_f.
$$

It contains $S_e$ and every $S_f$ for $f\in C(e)$. The pieces $G[X_e]$ cover the region, with each child region $U_f$ attached along $S_f$. This follows directly by cutting the decomposition tree, and allows overlaps among the adhesions. In case 2 the tree $R$ is a ray.

## Ordering the adhesions

For each parent and child $e,f$ of $R$ there are $k$ disjoint paths between $S_e$ and $S_f$ in

$$
U_e\setminus A_f.
$$

Indeed apply linkedness between the parent endpoint of $e$ and the child endpoint of $f$ in $T$. The minimum adhesion size along that path is $k$. Each of the resulting disjoint paths meets both separating sets in order, so trimming gives the claim. All vertices of each set are used, and a common vertex gives a trivial path. The paths may enter other child sides.

Order $S_{e_0}$ arbitrarily and propagate the order along these chosen path systems. For any descendant $g$ of $e$ we can now join corresponding positions in $S_e$ and $S_g$ by disjoint paths in $U_e\setminus A_g$. Concatenate the successive systems. At each join the two regions meet only in the intermediate adhesion, which is saturated by the paths with matching positions. For $g=e$ use trivial paths.

## Comparing pieces

Encode each $X_e$ by a finite hypergraph with the following distinct edge labels.

* Include each ordinary graph edge of $G[X_e]$.
* Include one input edge on the ordered $S_e$ and one output edge on each ordered $S_f$ for $f\in C(e)$.
* Include a singleton edge at each vertex labelled by its colour, using a separate label for each colour.

Keep parallel edges distinct. Order the ends of ordinary edges arbitrarily. Use the ordered collapse comparison of [Robertson and Seymour, Graph Minors XXIII, Theorem 1.6](https://web.math.princeton.edu/~pds/papers/GM23/GM23.pdf), marking all hyperedges and taking equality of labels. Their sizes are bounded by $\max(k,2)$.

Explicitly, $P\preceq Q$ assigns to each vertex of $P$ a nonempty set of vertices of $Q$, pairwise disjoint and connected by steps between distinct ends of a common hyperedge of $Q$. It maps the edges of $P$ injectively to edges of $Q$ of the same label and size, with the $i$th target end in the set of the $i$th source end. This relation is transitive by replacing the vertices of each assigned set by their sets in the next comparison, as each connecting step lifts via the corresponding hyperedge. The cited theorem makes it a well-quasi-order.

Suppose the piece at $e$ compares into the piece at $g$. Its outputs select distinct children of $g$. We claim there is an ordinary coloured minor model of $G[X_e]$ in $U_g$ avoiding the strict sides of all selected children and respecting every matched adhesion position.

The assigned sets already have the required colours and graph adjacencies. For connectivity, every matched hyperedge has its ends in distinct sets, so none supplies an internal step. The unique input is matched. Unmatched ordinary edges supply actual graph steps and singleton edges supply none. For an unmatched output on $S_h$, at most one assigned set can use it for internal steps when $k\le 3$, since two such sets would need four distinct ends. Join its required ends through $A_h$ by adding finitely many vertices there to that set. This is possible because $G[A_h]$ is connected with neighbourhood $S_h$. Different unused outputs have disjoint strict sides, all disjoint from $X_g$. In case 2 there is only one output per piece and it is always matched. This proves the claim also for arbitrary finite $k$ in that case.

## Recurrence and assembly

Let $D_e$ be the downward closure under $\preceq$ of the encodings in the subtree of $R$ rooted at $e$, including $e$. These sets decrease under descent. A well-quasi-order admits no infinite strictly decreasing sequence of downward closed sets, since choosing an element of each successive difference would give a sequence with no increasing pair. Choose $b$ with $D_b$ minimal among the $D_e$. Thus every descendant cone of $b$ contains a piece dominating any specified piece from the cone of $b$.

Start with the identity model on $V(G)\setminus A_b$. Choose a descendant $g$ of $b$ whose piece dominates that of $b$ and with $S_g\cap S_b=\varnothing$. First pass beyond the finitely many occurrences of $S_b$ on a continuing ray, then apply recurrence in that cone. Join $S_b$ to $S_g$ in order and use the piece model at $g$ just proved, attaching each joining path to the branch set of the corresponding input vertex.

Recursively, suppose a source child $e$ has been matched to a target child $f$. The vertices of $S_f$ already belong in order to the branch sets of $S_e$, and $A_f$ is still unused. Pick a descendant $g'$ of $f$ whose piece dominates the one at $e$. Join $S_f$ in order to $S_{g'}$ and insert the piece model there. Reserve the selected child sides of $g'$ for the next recursive step.

To check disjointness, the joining paths meet the new piece model only on its input, since they avoid $A_{g'}$. They meet the old model only on $S_f$, with the prescribed assignments at both ends. Different pending target regions have disjoint strict sides. Any shared boundary vertex already belongs to a unique branch set by the comparison in the parent piece. On the source side exactly the vertices of the input adhesion have previously been assigned when a piece is added. Thus the extension enlarges existing sets consistently and creates disjoint connected sets for the new vertices.

Taking the union over successive levels covers every required source edge, since every bag below $b$ belongs to a piece and all edges incident with $A_b$ occur below $b$. Each source vertex appears in only finitely many pieces, so each branch set receives only finitely many finite additions. The first joining paths have distinct initial and final vertices, forcing a nontrivial contraction. The entire construction inside $U_b$ avoids $F$. This proves the theorem.