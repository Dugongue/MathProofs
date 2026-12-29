# Lifting comparisons from tuple orbits by subdirect products

Suppose the full automorphism group of each input graph is given. The graphs can have many vertex orbits. We show when polynomial-size structures built from tuple orbits are **rigid** and compare the original graphs exactly. The vertex orbits may carry unrelated actions with nonabelian quotients. The main condition concerns the centers of quotients shared by two actions. It permits nondistributive families of kernels.

For background, [Hirasaka, Kim and Ponomarenko](https://arxiv.org/abs/1801.01328) prove separability results for quasiregular coherent configurations using distributivity. Here the data include higher tuple relations, we assume actual groups on both sides, and the local actions need not be regular. We give a separate polynomial test allowing individual central obstructions. The last section explains an application when the groups are initially unknown.

## 1. Local groups and the statement

Use vertex colors and labels on ordered pairs, including a nonedge label. Write $H=\operatorname{Aut}(X)$, given by permutation generators. Let $\Omega_i$ be its orbits on the vertices and $G_i$ the permutation group induced on $\Omega_i$. Write $G_{ij}\le G_i\times G_j$ for the simultaneous projection. It is subdirect, meaning that both projections are onto. Put
$$
 D_{ij}=\{u\in G_i:(u,1)\in G_{ij}\},\qquad
 Q_{ij}=G_i/D_{ij}.
$$
The kernel $D_{ij}$ is normal and $Q_{ij}\simeq Q_{ji}$, since the second component of a lift determines a unique class modulo $D_{ji}$ and conversely.

Fix $b\ge1$. Require that each $G_i$ have a base of size at most $b$, meaning an ordered tuple whose pointwise stabilizer is trivial on that orbit. In particular all $G_i$ have order at most $n^b$ on an $n$-vertex graph. There is no bound on the size of a global base.

Join $i,j$ by an edge when **some quotient** of $Q_{ij}$ has nontrivial center, allowing the quotient by the trivial subgroup.

**Theorem.** If this graph of edges is a forest, one can construct a polynomial-size rigid colored graph from $X,H$ in polynomial time. On inputs satisfying these conditions, isomorphism of the rigid graphs is equivalent to isomorphism of the originals. Given the isomorphism between the rigid graphs, an isomorphism of the originals can be recovered in polynomial time. All lifts differ by the source automorphism group. In particular neither the sizes of the groups $Q_{ij}$ nor the number of pairs with a nontrivial common quotient are bounded by constants.

A more general, order-dependent test is given below. No recognition of whether the supplied group is full is assumed available.

## 2. A subgroup observation

Let $W\le V\le\prod_{i=1}^m P_i$ with $W$ projecting onto each factor. Write $V_j$ for the projection of $V$ to the first $j$ coordinates and
$$
               M_j=\{x\in P_j:(1,\ldots,1,x)\in V_j\}.
$$
Then $M_j\trianglelefteq P_j$ by surjectivity. Suppose $Z(P_j/M_j)=1$ for every $j$. The first such condition holds automatically. We claim
$$
        aWa^{-1}\le V \quad\Longrightarrow\quad a\in V
        \qquad(a\in\prod_i P_i).
$$

Indeed maintain the same inclusion while making successive coordinates of $a$ equal to one by left multiplication by elements of $V$. Once the first $j-1$ are one, $awa^{-1}w^{-1}\in V$ shows $[a_j,w_j]\in M_j$ for every $w\in W$. Hence $a_j\in M_j$. A lift of its inverse in $V$ kills that coordinate and keeps the preceding ones unchanged. This proves the assertion. In particular it suffices that all quotients of all factors except the first have trivial center.

## 3. The tuple structure

Take one node for each $H$-orbit of nonempty ordered tuples of length at most $2b+1$ supported on at most two vertex orbits. Include repetitions. Record arity, orbit size, equality pattern, vertex colors and all pair labels in the tuple. Record the projection to the individual vertex orbit of each entry and all subtuple projections. The unary nodes represent the vertex orbits, with no individual names.

For every length up to $4b+1$ add the following relation. An ordered list of nodes, one for each nonempty increasing subsequence of positions of length at most $2b+1$ in a fixed order, is related when it occurs as the orbit labels of the subtuples of a **single** tuple of this length supported on at most two vertex orbits. Record the equality pattern of that whole tuple as part of the relation type. The relations are sets, with one occurrence per distinct record, irrespective of how many tuples give that record. All arities and lengths are bounded in terms of $b$. Direct enumeration of tuples and orbit traversal on them is polynomial in $n$. A deterministic encoding as a colored graph uses a node of the appropriate type for each distinct relation record and position-colored incidence vertices. Different records of the same type have different ordered arguments, hence an isomorphism on the original nodes has at most one extension to the encoding. Labels of nodes can be represented as colors.

An actual graph isomorphism conjugates the full groups and therefore induces an isomorphism of these structures. Let $\theta$ be any isomorphism of the structures. Identify the indices of the target by the bijection on unary nodes. For one orbit or a pair of orbits, write $U$ for the corresponding union in $X$, $U'$ for the union in the target and $P,P'$ for the two induced groups.

**Local lifting.** On $U$ the prescribed node correspondence is realized by a bijection $f:U\to U'$. All realizations are one coset $fP$, and $fPf^{-1}=P'$.

Indeed take a tuple $t$ consisting of a base in each of the one or two orbits, using one point even for trivial actions. It is a base for $P$ of length at most $2b$. The maximum size of a tuple orbit of length at most $2b$ supported in $U$ is therefore $|P|$. The corresponding statement holds for $U'$, so $\theta$ preserves these group orders and takes the orbit of $t$ to an orbit of bases. Fix any representative $t'$ there.

For each $x\in U$, the orbit prescribed for $(t,x)$ has a representative $(t',x')$ by projection and transitivity on the prefix orbit. Its last entry is unique since $t'$ is a base. This defines $f(x)=x'$. The inverse construction gives bijectivity. For any tuple $s$ of length at most $2b+1$ in $U$, the relation for the concatenation $(t,s)$ supplies simultaneous images. Adjust its target prefix to $t'$ by an element of $P'$. Each remaining entry is now forced by the one-entry rule. Thus $f$ realizes $\theta$ on every node supported in $U$. A permutation of $U$ fixing all these nodes belongs to $P$, since after aligning the base with an element of $P$ it fixes each point by the same rule. The target argument is identical. This proves the local claim, including conjugation.

## 4. Making all local choices agree

Choose a realization on each individual vertex orbit. Use their disjoint union to identify target vertices with source vertices. In these coordinates both groups project onto the same $G_i$, and all individual realizations are precisely $G_i$. On a pair the possible realizations form a coset
$$
                  C_{ij}=c_{ij}G_{ij}\ \subseteq G_i\times G_j,
$$
and the target pair group is $c_{ij}G_{ij}c_{ij}^{-1}$. A global realization is equivalent to choosing $g_i\in G_i$ with $(g_i,g_j)\in C_{ij}$ for every pair. The inclusion of pair labels ensures that each such realization is an actual graph isomorphism.

Order the indices so that each new index has at most one earlier neighbor in the forest, for instance by increasing distance from a root in each tree. Suppose we have aligned all pairs on an initial set $I$. Change the target identifications there by this partial realization, so $C_{ik}=G_{ik}$ for $i,k\in I$ and the target pair groups on $I$ are also $G_{ik}$. Let $j$ be the new index. For every $i\in I$ write
$$
                        C_{ij}=(a_i,1)G_{ij},
$$
which is possible by surjectivity onto $G_j$. Put
$$
 L_I=\{v\in\prod_{i\in I}G_i:(v_i,v_k)\in G_{ik}\ \text{for every distinct }i,k\in I\}.
$$
Let $\pi$ reduce each coordinate $i$ modulo $D_{ij}$, let $V=\pi(L_I)$ and let $W$ be the image by $\pi$ of the restriction of the full source group to $I$. Then $W\le V$ is subdirect onto the factors $Q_{ij}$.

For every $h\in H$ choose a target automorphism $h'$ with $h'_j=h_j$, possible by the common individual projection. In the target pair group we have
$$
          (a_i^{-1}h'_i a_i,h_j)\in G_{ij}.
$$
Comparing with $(h_i,h_j)$ shows that $\pi(a)W\pi(a)^{-1}\le V$, since $h'|_I\in L_I$. Apply Section 2 with the possible exceptional neighbor first. This yields $\pi(a)\in V$. Choose $v\in L_I$ with this image. Then $(v_i,1)\in C_{ij}$ for every $i\in I$. These changes preserve all previous alignments and add the new index with identity map. Induction yields a global lift.

In a self-comparison the lift is in $H$ and therefore fixes every tuple orbit. Hence the tuple structure is rigid. For distinct graphs any two lifts differ by $H$, which acts trivially on the tuple structure. This proves both directions and uniqueness on the quotient.

## 5. Checks and a sharper local condition

All tests and lifts use polynomial time. Bases can be tried directly. The factors and the two-factor projections can be listed by generator traversal, since their orders are at most $n^{2b}$. In a listed group $P$, all quotients have trivial center if and only if each $x\in P$ belongs to the normal closure of $\{[x,y] : y\in P\}$. Indeed a failure gives a quotient in which $x$ is central and nontrivial, and conversely. This tests the edge condition without listing all normal subgroups.

At each step $L_I$ can be computed from the direct product by imposing the pair conditions successively. For one pair, list the current image on that pair with lifts and compute the kernel by point stabilizers on the two orbits. Retain lifts for the allowed image elements and the kernel generators. Recompress by the standard [permutation group algorithms](https://eccc.weizmann.ac.il/report/2002/037/). To lift a given $\pi(a)$ impose the prescribed quotient images successively, maintaining a coset of the subgroup fixing the earlier images. Each new image group is explicitly enumerable. Its kernel is available by the action on its elements by translations and ordinary point stabilizers.

In fact one can use any fixed polynomial-time choice of the index order and of the coordinate orders at its steps. Check the centers $Z(P_k/M_k)$ of Section 2 directly, for the actual group $V$ at each step of Section 4, with $P_k$ the relevant $Q_{ij}$. To compute $M_k$ take the kernel on the preceding quotient coordinates and then its image on this one. These are again polynomial operations. Triviality of all tested centers suffices. The orders in the proof are auxiliary choices only. They need not be invariant under isomorphism, since the tuple structure itself never records them. Only the source needs a successful order for the lifting argument if both sides have the local base bound.

## 6. An application to unambiguous verification

Here is an unconditional total UP criterion, with a further conditional version. For simplicity use the forest condition and the local base bound. Fix an isomorphism-invariant polynomial test of distinction on colored graphs, for example different color histograms at a fixed round of color refinement. Say a group $H$ on $X$ passes the following checks.

* Require $H\le\operatorname{Aut}(X)$. Pin vertices in sequence, each time choosing a point $x$ in a largest remaining orbit of the current pointwise stabilizer of $H$, breaking ties by input order.
* For every other orbit of that size and every $y$ in it, compare the two versions with the preceding pins and then respectively $x,y$ pinned. On both use the corresponding stabilizers in $H$. Require the local base and forest tests for both supplied groups. Construct both tuple structures and require the fixed distinction test to separate them.

A passing group is always full. Indeed if $H$ is too small, take the last step where its current stabilizer $H_0$ is proper in the true stabilizer $G_0$. After pinning $x$ the groups agree. Some $y\in G_0 x$ lies outside $H_0x$, and
$$
       |(H_0)_y|\le |(G_0)_y|=|(G_0)_x|=|(H_0)_x|.
$$
Maximality of the orbit makes this equality. Thus the corresponding two supplied groups are full and the rooted graphs are isomorphic. The tuple structures must agree up to isomorphism, contradicting distinction. This is the [maximum-orbit argument](MaximumOrbits.md).

Consequently the predicate that the full group passes, alone or conjoined with isomorphism to a second graph, is in UP. Guess the canonical stabilizer-chain code of the group, using the least permutation for each successive image in the fixed point order, and recompute it from its entries. The entries generate by successive stripping and lexicographic minimization in a coset uses successive point orbits. The group is forced by the preceding proof. For comparison also require the least isomorphism in its right coset under that group.

If nonisomorphism of two rigid graphs has an unambiguous verifier under the rigidity promise, the distinction requirement can be removed from the source criterion. Use the rigid verifier on each pair instead. For the correct group all queries satisfy the rigidity promise by the theorem, and the rooted graphs are nonisomorphic, so each contributes one word. For an incorrect group that passes the structural checks the decisive pair is rigid and isomorphic, so the entire certificate fails. This use of the assumption requires rigidity of the constructed objects. It does not assume that a supplied subgroup is always full.

## 7. Nondistributive kernels

Let $S=A_5$ act on the sum-zero space $U$ of its natural five-point permutation module over $\mathbb F_7$. Put $M=U\oplus U$ and $P=M\rtimes S$. Every quotient of $P$ has trivial center. Indeed averaging over $S$ is defined and kills $U$, since an invariant vector has all coordinates equal and five is nonzero in the field. Hence $[M,S]=M$, and averaging also kills all quotients of $M$ by invariant subspaces. A normal subgroup projecting onto $S$ contains $M$ by commutation and is the whole group. Otherwise it lies in $M$ by simplicity. Central elements of the quotient then project into the trivial center of $S$ and are fixed in the residual module, hence trivial.

Take four named vertex sets carrying the regular actions of $P$ and of $P/D$ for each of the three subgroups
$$
             D=U\oplus0,\qquad 0\oplus U,\qquad
             \{(u,u) : u\in U\}.
$$
On each set label ordered pairs $(x,y)$ by $x^{-1}y$. Link the first set to each other by the corresponding quotient map as a relation. The full group is the common left action of $P$, since the labels force left translations and the links determine all three quotient translations. Each local base has size one. Every pair quotient is a quotient of $P$, so the exceptional graph has no edges. Yet at the first set the three pair kernels have pairwise trivial intersections and any two generate $M$. They violate the distributive identity on these very kernels. Taking independent copies with distinct set colors gives unbounded global base size.

The construction does not address arbitrary large local bases or all central quotients. It does not establish unrestricted membership of GI in UP.
