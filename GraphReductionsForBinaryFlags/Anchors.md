# Removing shared triangular symmetries by fixing frames

A large residual group at a block may reflect genuine symmetries shared with other blocks. For example, along a network of perfect pairings, fixing a basis once can determine the comparison on the rest of the network. Enumerating all possible bases at the first block would be expensive. We show how to count only the possibilities that remain after using the joint stabilizer.

We use [local refinement and its graph construction](Graph.md), Sections 1–4, for unordered complete flags over $\mathbb F_2$. Work in the current frames after refinement. Each block $v$ has a type with an explicitly generated group $P_v$ of upper unitriangular matrices. A piece $S_e$ uses at most three blocks. For an allowed permutation $\pi$ of the coloured incidence structure the simultaneous requirements are

$$
 (x_v)_{v\in e}\cdot S_e=S'_{\pi e},
 \qquad x_v\in P_v .
 \tag{1}
$$

The action on forms uses inverse substitution. All candidate groups and frames are computed before the unknown permutation is chosen.

## 1. A test on the joint stabilizer

For this argument call a block available if it can use the polynomial-index construction of Section 4.2 of [Graph](Graph.md) with the fixed index and class bounds and the specified rule. One can simply use $P_v$ itself when its class is bounded. Keep the other blocks as vertices of a graph, joining two whenever they occur together in a piece. For a connected component $I$ of this graph take all pieces meeting $I$. The other blocks touched by those pieces form its boundary $\partial I$. They are available, and different components can share them.

Let $K$ be the subgroup of $\prod_{v\in I}P_v$ stabilizing all these pieces simultaneously, with identity at the boundary and no block permutation. It is computed by the bit procedure of Section 1 of [Graph](Graph.md) on the concatenation of the pieces. The order used to compute the stabilizer does not change the subgroup. For an ordered tuple $R$ of distinct internal vertices write

$$
 P_R=\prod_{v\in R}P_v,\qquad K_R=\operatorname{pr}_R K.
$$

Use the projection of the **one** joint stabilizer. Taking the product of the separate projections can undercount the choices.

Fix constants $a,b$. Try every nonempty ordered $R$ of length at most $a$ for which $[P_R:K_R]\le (N+2)^b$, with $N$ the original total dimension. Enumerate the right cosets

$$
 K_R p,\qquad p=(p_v)_{v\in R}\in P_R .
$$

One can do this by right multiplication by generators and subgroup membership, stopping at the limit plus one. In each such choice use $S_e^{(p)}=p_e^{-1}\cdot S_e$ with identities outside $R$, thus substituting the matrices $p_v$ into the indicated arguments. Then give each chosen vertex its position in $R$ as an additional colour, and replace its allowed group by the identity. Do not keep $p$ as a colour.

Repeat the refinement of [Graph](Graph.md) on this component with the indicated restricted initial groups. Keep the boundary frames, colours and groups unchanged. That is, use the boundary groups when canonizing an incident piece, and perform the multiset updates only on internal vertices. Keep all the internal colour dictionaries of this run local to its copy. Call the choice successful if all internal vertices are now available. The trivial group is always considered available.

**Theorem 1.** Suppose each component has at least one successful choice. Then there is a deterministic polynomial-time many-one reduction to GI. It preserves exactly the admissible block permutations. For each fixed permutation, the possible maps of the original available blocks are preserved as well. The number of components and of shared boundary variables is unrestricted.

**Proof.** First check independence of the coset representative. If $q=k_Rp$ with $k_R\in K_R$, lift it to $k\in K$. The map between the two changed copies is given on $R$ by $q^{-1}k_Rp=1$ and off $R$ by the remaining coordinates of $k$ with identity boundary. Thus it obeys the restrictions, and the refinement invariant gives the same success decision. The ordered interior positions matter only for the copied incidence structure.

Suppose a true solution $x$ of (1) with permutation $\pi$ is given. Identify target factors with their corresponding source factors using this permutation. Conjugation by $x$ identifies the two joint stabilizers with identity on the boundary. It therefore gives $K'_{\pi R}=x_R K_R x_R^{-1}$ in these coordinates. The bijection on choices is

$$
 (R,K_Rp)\longmapsto(\pi R,K'_{\pi R} x_Rp).
 \tag{2}
$$

If the target representative is $p'$, choose $k'\in K'$ with $p'=k'_{\pi R} x_R p$. The adjustment by $k'$ gives a map between the changed copies, since $(p')^{-1}k'_{\pi R}x_Rp=1$. It leaves **every boundary map** equal to its original value in $x$. Consequently the bijection carries successful choices to successful choices. The argument permits a different adjustment inside each copy.

Make one outer vertex per original block and per original piece, with the base incidence structure and the original colours. Keep one set of cells and the right multiplication tests from Section 4.2 of [Graph](Graph.md) per available outer block. Use the ordinary piece constraints there for pieces involving only available blocks. At each remaining component attach a separate copy for every successful choice. Link each copied internal vertex and piece to its outer vertex and piece, and record the ordered selected vertices. Use the graph construction in the copy for its available internal vertices and incident pieces, with the **same outer cells** for each boundary vertex across all copies and components. Use local roles so that internal cells, tests and dictionaries are transported only together with their copy. Apply [the coset construction](Cubes.md) to the resulting joint structure.

Equation (2) and the adjusted maps give a graph isomorphism on all copies. Conversely a graph isomorphism supplies one common outer block permutation and one map in $P_v$ per available outer vertex by the right multiplication constraints. At each component choose any one matched pair of successful copies. By the graph theorem and undoing the internal frame changes this supplies maps for every block in that component, agreeing with the prescribed exterior maps. Since the interiors are disjoint and every piece is covered, these maps give (1). There are at most $a N^a(N+2)^b$ choices per component, with polynomial work and size per choice. This proves the theorem. $\square$

A useful variation is to take a polynomial-size, isomorphism-invariant family of ordered tuples, even of unbounded length. For instance order vertices of distinct singleton colours by those colours. With the same index limit the proof is unchanged. The length bound in the theorem is only a way to bound the number of trials.

## 2. Pairings with noncommutative maps

Take two modes with equal block length $d$ and a third mode consisting of one line. On a connected bipartite graph use pieces with matrix $J_d$ on edges and zero elsewhere, where $J_d$ is the reversal permutation matrix. Also allow arbitrary independent triangular changes of basis at all vertices. Every single projection at a nonzero edge is $U=\mathrm{UT}_d(2)$, since $h=J_d g^{-\mathsf T} J_d$ is upper unitriangular for $g\in U$ and $g^{\mathsf T} J_d h=J_d$. Even the simultaneous multiset refinement leaves all these groups unchanged. Their bounded-class subgroups can have exponential index as in Section 6 of [Graph](Graph.md).

In the displayed bases the global stabilizer contains the action by one common $g$ on the left and its indicated partner on the right. Thus $K_R=U$ at a single root. After fixing that root the adjacent vertices have trivial groups after one more round. Indeed all edges to the root give the same pair of frames in the displayed form and each has trivial projection at the other vertex once the root is fixed. Here take the paired blocks as unavailable and the line as available. The line group is trivial, so fixing the boundary imposes no further restriction. This case occurs for sufficiently large $d$ at fixed index and class bounds, for example when the number of blocks is polynomial in $d$.

More explicitly, the orbit of a reversal matrix under the full two groups has it as its least element, by the upper-left ranks argument of Section 6 of [Graph](Graph.md). Restricting one or both groups preserves this fact. Use the identity-coset preference in Section 2 of that note. On the displayed data all piece and multiset transporters can then be taken to be the identity throughout. Each piece against a trivial neighbour has singleton incident coset at the other paired vertex. The multiset stabilizer there is trivial, since every coset of this type is the same singleton. Induction on distance from the root finishes the propagation. Other transporter choices give the same colours and groups by the refinement invariant.

For a changed input and any selected root frame the same conclusion follows from the refinement invariant and $K_R=U$. The graph of blocks can have arbitrary cycles and no order on its neighbours. All triangular groups have been removed after propagation. This illustrates why an index test against the joint stabilizer can be much less demanding than the index of a bounded-class subgroup.
