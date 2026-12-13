# Independent boundary coordinates for separated thetas

Let $G$ be a finite simple bipartite cubic graph of girth at least six. Its two sorts represent points and lines of the projective plane. For an induced subgraph $H$ write $\mathcal R(H)$ for its labelled flag space before quotienting by projectivities. Impose distinctness within each sort and incidence exactly on the edges of $H$. Extra collinearities of points on unlabelled lines and extra concurrences at unlabelled points are allowed. Work over $\mathbb Q$ and use geometric points for differential arguments.

An induced theta $T$ consists of three internally disjoint paths between the same two vertices. Write $B(T)$ for its exterior neighbours. Impose the following boundary conditions.

* The paths have length at least five.
* Every internal vertex has a different exterior neighbour, and these neighbours form an independent set.
* Removing $T$ and $B(T)$ leaves a connected nonempty graph.

**Theorem.** Suppose $G$ is three-edge-connected and $T,T'$ are vertex-disjoint induced thetas satisfying the boundary conditions, with no edge between them. Put $H=G-T$ and $B=B(T)$. The restriction
$$
 \mathcal R(H)\ \longrightarrow\ \prod_{b\in B}\mathbb P_b^2
$$
is dominant, with surjective differential on a dense open. A factor is a dual plane for a line label. In particular the full list of exterior neighbours used to project along the three paths can be treated as algebraically independent projective coordinates. The source is nonempty, smooth and rational.

The proof uses a distant cycle to exclude a dependence among the differentials. It applies to almost every cubic configuration by *Many induced thetas in almost every cubic configuration*.

## Proper induced subgraphs

Every proper induced subgraph $J$ has an ordering with at most two earlier neighbours at each step. Repeatedly delete a vertex of remaining degree at most two and reverse the deletion order. A nonempty remaining graph with all degrees three would be a union of components of $G$. Thus whenever nonempty its flag space is smooth, geometrically irreducible and rational. Each step is an open in the choice of a plane, a pencil, or the unique join or meet of distinct objects. This is the low-degree elimination used in [*Sparse Point-Line Incidence Systems*](https://arxiv.org/abs/2612.08355).

We give an extra argument for nonemptiness. With distinct labels the prescribed flag differentials are independent on a proper induced subgraph. At either endpoint variable the differential of a flag is nonzero, and two such differentials are independent for distinct opposite objects. In a dependence every vertex of the support must have at least three supported edges. This is impossible for a proper subgraph of a connected cubic graph.

Construct the realization in the indicated order. With at most one earlier neighbour the new object can avoid all unintended coincidences and flags. With two earlier neighbours its position $w$ is forced. It cannot coincide with a previous object of its sort, since that would give a four-cycle by exactness of the earlier flags. If no legal choice were possible anywhere on the preceding space, one additional incidence $wz$ would hold identically, by irreducibility and the finiteness of the exclusions. Its differential would lie in the span of the prescribed flag differentials on the smooth graph of the forced choice, by the independence just proved.

The vertex support of this relation, including $wz$, is a proper subset of the vertices of $G$. Every supported vertex except $w,z$ has all three original edges in the support, and $w,z$ have at least two original edges there. This gives a cut of size at most two in $G$, impossible. Thus every step succeeds on a nonempty open.

## A cycle inside the second theta

Let $C$ consist of two paths of $T'$. Each vertex of the induced cycle $C$ has one further neighbour. Their set $P$ is independent and has size $|C|$. Indeed the two endpoint neighbours are the first and last internal vertices of the omitted path, distinct and nonadjacent by its length. None of the other neighbours can be adjacent to these two, by distinctness of the exterior neighbours of $T'$. The remaining assertions follow from the boundary conditions. None of $C\cup P$ is in $T$.

The graph $G-(C\cup P)$ is connected. Begin with the connected graph left by removing $T'$ and all its exterior neighbours. Restore the exterior neighbours of the internal vertices on the omitted path. Each attaches by its two other edges. Restore the internal vertices of that path except the first and last. Each restored vertex attaches through its exterior neighbour. This gives exactly the claimed graph.

Put $J=G[C\cup P]$. At the generic realization of $H$ the restriction to $J$ is generic in $\mathcal R(J)$. Indeed, each component of $H-(C\cup P)$ has an edge in $G$ to $T$, by the connectivity just proved. Use a spanning tree in each component rooted at a vertex with such an edge. Put down $J$ first and then the remaining vertices with children before parents. Each vertex has at most two earlier neighbours, including the neighbours in $J$. At a root this uses its edge to $T$. The resulting tower of open parts of projective bundles dominates $\mathcal R(J)$ because the full legal open is nonempty.

In $J$ the objects of $P$ are leaves on the cycle, varying independently in their pencils subject only to open conditions. Thus, after choosing the cycle objects at a general position allowed by the cycle, one may vary any one of these leaves while keeping all others fixed.

## Independence after the boundary is fixed

Consider the incidence Jacobian on $H$ after deleting the columns of variables in $B$. We claim its rows are independent at the generic point. Every edge has an endpoint outside $B$, since $B$ is independent. At any such endpoint touched by a nonzero coefficient in a dependence, all three incident edges have nonzero coefficients by pairwise independence. Thus a nonzero relation propagates throughout the connected graph $H-B$. In particular it holds at every cycle vertex, since no vertex of $C$ has a neighbour in $T$.

Orient $C$ and fix local coordinates and representatives of its objects. At each cycle vertex the unique relation up to scale among the three incident cotangent vectors determines a nonzero ratio of the outgoing cycle coefficient to the incoming one. The product of these ratios around the cycle must be one, since each edge equation has a single coefficient in the original relation. The product is unchanged by rescaling the edge equations.

But this product is not identically one on $\mathcal R(J)$. At one cycle vertex vary just its exterior neighbour in $P$. The two cycle covectors stay fixed and form a basis. The projective direction of the third covector varies over an open subset of the projective cotangent line. Indeed the lines through a given point map projectively onto cotangent directions by their linear equations, and the dual statement is identical. Thus the ratio of its two coordinates in that basis varies. This is the required outgoing to incoming ratio, whereas every other ratio stays fixed. By dominance onto $\mathcal R(J)$ this rules out the relation generically on $\mathcal R(H)$.

With the restricted Jacobian of full row rank, every first-order variation on $B$ can be completed to a tangent vector of the flag space by solving the linearized equations in the remaining columns. This proves the asserted surjectivity and dominance.

## Rank four and the random case

Use now *A graph criterion for dense rational realizations of cubic configurations*, with its three endpoint matrices $m_i$, their parameter space $\mathcal M$, kernel points $A_i$ and line bundles $L_U,L_V$ of the two plane embeddings. The matrix map from $\mathcal R(H)$ is dominant onto $\mathcal M$. Indeed the boundary coordinates range densely in their product, where the fibre calculation in Lemma 3 of the criterion costs the full 21 parameters for specified matrices. Thus the image has dimension 21.

For general matrices the determinant cubic is smooth. By the dimension estimates of the criterion there are no rank-one triples of rows anywhere on the curve, and it is smooth at the kernels. Away from the kernels consider the universal determinant equation on the product of the matrix space and the point plane. At a solution with row rank two, fix two independent rows and vary the third, nonzero row in any projective direction by postcomposing its matrix with a target projectivity. Moving that row off the line of the other two gives a nonzero first derivative. Thus the universal hypersurface on this open is smooth. Characteristic-zero generic smoothness of its projection to $\mathcal M$ gives smooth fibres there over a dense open of $\mathcal M$.

With $O=A_1$ the four classes
$$
 A_2-O,\qquad A_3-O,\qquad L_U(-3O),\qquad L_V(-3O)
$$
on the generic elliptic curve are independent modulo torsion. Otherwise the abstract elliptic curve and these classes would have transcendence degree at most four over $\mathbb Q$. The $j$-invariant costs at most one parameter, and one class would be a division point of a combination of the other three, so algebraic over those data. The embeddings add at most 16 parameters from two projectivities. Lemma 4 of the criterion recovers the matrices from these data, contradicting their 21 parameters.

Consequently, for almost every cubic configuration the exact point and line realization space is geometrically irreducible with Zariski dense rational points, and admits a family of elliptic fibrations with at least four independent rational sections each. Here the sections are in the completed generic fibre. A particular section need not itself give a legal realization. In fact one gets $\lfloor n^\gamma\rfloor$ choices of vertex-disjoint thetas giving this conclusion, for every fixed $0<\gamma<1/7$. We make no assertion that the resulting fibrations are pairwise inequivalent.

Indeed *Many induced thetas in almost every cubic configuration* supplies these thetas, each of size $O(\log n)$, together with the cut condition for the exact triple conclusions in the criterion. Each theta can be adjacent to only $O(\log n)$ of the disjoint others, so for each one we can find a second theta as in the theorem. This works for uniform labelled configurations, uniform isomorphism types and types up to duality. The lower bound on rank holds also on normalizing an exterior frame, since the classes come from the projectively invariant kernel and embedding data. Such a frame exists generically for large $n$ by the triple exclusions and the size of the exterior.

*Status.* Written proof using the two named companion arguments.

