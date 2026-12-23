# Recursive decomposition with one sample per child

Let $G$ be supplied by a nonuniversal host. Partition its vertices externally into bags $B_x$ on a rooted tree. Write $D_x$ for all vertices strictly below $x$. Suppose for a fixed $b$ that
$$
 \operatorname{rk} A_G[D_x,V(G)\setminus(D_x\cup B_x)]\le b .
$$
There is no rank bound on edges from a bag into its own descendants.

For each of three depth residues modulo three, delete the bags at that residue and call the remaining graph $H$. Make a tree of the deleted nodes, attaching each to its nearest deleted ancestor or to an extra root. Put $U_x=D_x\cap V(H)$ for deleted nodes and $U_*=V(H)$ for the extra root. At a node $u$ of this new tree write
$$
 K_u=U_u\setminus\bigcup_{z\text{ child of }u}U_z .
$$
This core has at most two successive levels of surviving bags. Empty regions may be ignored.

**Theorem.** Suppose at each such node at least one of the following holds, with uniform bounds and formulas.

* There are boundedly many nonempty child regions.
* Each child region has cut-rank at most one in $H$.
* On the union of the child regions one can supply the equivalence relation of belonging to the same child region. Unary advice may be chosen afresh for this node and residue.

Then $G$ has uniformly bounded rank-width if and only if all the graphs induced by a core together with **at most one arbitrary vertex from each child region** have uniformly bounded rank-width. This is a family statement. The height, branching in the last two cases and sizes of bags can be unbounded.

The third condition holds, for example, if the regions or disjoint enlargements of them are connected in a supplied auxiliary graph with no fixed-size biclique transversal to the parts, by [recovery of connected classes](../SeeseTensors/Connected.md). For enlargements the parts must meet the marked union in precisely the intended regions.

## Proof

Necessity follows by restricting rank trees. For sufficiency fix a residue. Each $U_z$ has exterior rank at most $b$ in $H$ because its own bag was removed. At a fixed node choose in each child region at most $b$ vertices whose rows on the entire exterior in $H$ form a basis. A region of rank zero may be ignored locally and attached through an isolated placeholder.

We first construct a local graph of bounded rank-width. Keep the core and the chosen representatives, retaining the edges of $H$ except those within a single child region. For each represented child add a private center adjacent precisely to its representatives.

With bounded branching this adds only boundedly many vertices to the core. In the rank-one case the core and representatives already form a sample. Adding one pendant leaf at each chosen point costs at most one extra unit of width, by replacing leaves with pairs.

In the remaining case assign the representatives in each region to distinct roles from $1$ through $b$. This uses finitely many unary predicates. Name each represented region by one of its representatives, marked separately. For each pair of roles $a,c$ define $M_{ac}[i,j]$ on names of distinct children by adjacency of role $a$ at $i$ to role $c$ at $j$, setting missing entries and diagonal to zero. This is supplied by the given equivalence. For disjoint sets of names $A,B$, the rectangle of $M_{ac}$ is a bipartite restriction of a one-point sample. Removing edges within each shore keeps width bounded, since each new cut matrix is a sum of two submatrices padded by zeros. Missing vertices are isolated.

By the [rectangle theorem](Colors.md) the full graph representation for each role pair has bounded width. Use the same center labels for all these representations and private copies for their slots. Together with the graphs on the core and one role at a time, and the incidence stars tying each actual representative to its center, this is a fixed list of supplied bounded-width graphs on a common padded domain. The [joint width theorem](../SeeseOneSided/Covers.md) bounds the local graph. Indeed all its edges are definable from that list by following a bounded number of incidences, using role marks. This argument needs only the local equivalence at the chosen node.

Let $q\ge1$ bound local width. Restrict a rank tree of the local graph to the core and centers. Each cut of this restriction is realized by an original cut. On either side at most $q$ centers have a representative on the opposite side by an identity submatrix. Align representatives with their centers, raising the rank by at most $2bq$. Discard the centers and replace each set of representatives by its whole child region. The rank cannot increase. First expand the rows on one side using exterior bases, then the columns on the other side using their bases. No deleted intra-region edge crosses such a cut. Zero regions contribute zero.

Root each local tree by subdividing an edge and graft the tree for each child in place of its center. Empty trees may be omitted and single-leaf trees used directly. Every local cut inside $U_u$ has rank at most $(1+2b)q$ there. The entire exterior of $U_u$ adds at most $b$, regardless of the number of ancestors. Attachment cuts have rank at most $b$. This proves
$$
 \operatorname{rw}(H)\le (1+2b)q+b .
$$
Finally mark the three depth residues by unary sets. The three graphs $H$, padded by isolates, are supplied and every edge survives in at least one. Joint width bounds their union. $\square$

## Application to decidability

For a class with decidable common ordinary MSO theory the host is nonuniversal. Consequently the stated decomposition and sample bounds are sufficient for Seese's conclusion. The assumption on the samples may itself be proved by the same argument for a fixed number of further applications with uniform parameters. The theorem already allows arbitrary depth within a single application. Iterating the bound on a succession of new sample classes an unbounded number of times would require a separate uniform estimate.
