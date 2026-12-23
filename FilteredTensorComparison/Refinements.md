# Large local subspaces and dense relation quotients

We give two improvements using the [explicit transport corollary of Ye, Chu and Lin](https://github.com/xuda-ye-math/Graph-Isomorphism/blob/29e29d675f7b545c8bfe30723417e73c52a8c200/Paper/chapters/24-degree.tex). Both compute all joint determinant counts and witnesses over a fixed finite field $k=\mathbb F_q$. The running times below use that preprint result. The two transformations use different parts of the corollary.

## 1. Removing the local subspace dimension

In the notation of [the primitive summand theorem](Collapsed.md), one may omit $w$ entirely. The bound is
$$
 2^{O_q((1+r+\log(\Delta+2))^2)}(n+2)^{O(1)}.
$$

**Proof.** Keep the colored incidence graph on types, with no vector or relation vertices. First work on a connected component. Fix one root on the source and try all possible root images. For each choice obtain a rooted isomorphism and rooted automorphism generators, or reject that choice, by the [bounded-degree graph theorem](https://github.com/xuda-ye-math/Graph-Isomorphism/blob/29e29d675f7b545c8bfe30723417e73c52a8c200/Paper/chapters/01-introduction.tex), marking colors by pendant paths if necessary.

The rooted group has all composition factors embeddable in $S_{\max(5,\Delta)}$. Indeed filter by pointwise stabilizers of the successive balls. Each step acts on the next ball through a subgroup of the product of the neighbor actions of vertices already fixed, with kernel the next stabilizer. Use closure of this class of groups under subgroups and extensions.

Identify corresponding representative spaces by arbitrary bases using the rooted match, and allow all local invertible maps. The resulting group acts faithfully by permutations on the disjoint union of the local vector sets. The bound for its factors is $D=\max(5,\Delta,q^r)$. On every edge $(i,j)$ take the entire vector set of $U_i\otimes V_j$, with membership in $S_{ij}$ as a binary color. This is an explicit action on at most $q^{r^2}$ points per edge. Apply string transport. The size of the strings enters polynomially. It does not replace $D$ in the exponent. Precisely the permutations with the required subspace matches survive.

For self-comparison, take the rooted stabilizer and one successful match for every feasible root image. These generate the whole component group by the orbit decomposition. For distinct components, use the same procedure to recognize their comparison classes and identify all members of each class with a representative. The self-group on a class of $l$ copies is a product of the component groups extended by $S_l$, with swaps given by the chosen identifications. The order is the component order to power $l$ times $l!$. Equal class counts on the two sides give a global comparison, and unequal counts reject. Thus no unbounded symmetric group on components need enter the string algorithm. These steps give the representative group and match used in the [order formula](Collapsed.md#3-an-order-formula-and-generators), with all its unit corrections unchanged.

## 2. Removing the number of short words through a block

Use $b,h,t,C,C_0,E$ as in [the short-relation theorem](DenseRelations.md). Make a simple graph on the blocks by joining distinct blocks occurring together in a relation of support at most $t$. Include dimensions as colors. Let $\delta$ be the maximum degree. For a connected graph the bound improves to
$$
 2^{O_{q,t}((1+b+h+\log(\delta+2))^2)}(N+2)^{O_t(1)} .
$$
There is no separate factor depending on the number of different short words at a block. More generally one may use any supplied covering coset on the blocks with composition factors of its group embeddable in $S_d$, replacing $\delta$ by $d$ in the bound. Such a coset need only cover every possible match, and must respect block dimensions. Taking all dimension-preserving permutations always works with $d$ at most the number of blocks. The quotient dimension $h$ may be large even with bounded $b$.

**Proof.** In the connected case use rooted graph matches as in Section 1, now for the short-support graph. For a covering coset use it directly. Identify the two block sets using its representative, allowing all local linear maps. Take as permutation points the disjoint union of all block vector sets. Use two strings on explicit domains under this group.

* On all ordered bases of individual blocks use the strict summand colors of [DenseRelations.md](DenseRelations.md#encoding-the-block-actions). There are at most $q^{b^2}$ bases per block. These colors can be assigned by the strict module tests there.
* On all vectors of $E$ supported in at most $t$ blocks use membership in $C$ as a binary color. There are at most $q^{bt}(N+2)^{O(t)}$ such points.

String transport gives all local matches carrying the short relations and hence $C_0$ to their counterparts, with no restriction from the remaining relations yet. Choose a representative and pull back the target so that $C_0$ now agrees. Let $P$ be the remaining source group on block vectors. It acts on $V=E/C_0$, a subquotient of its permutation module. Compute bases for $C/C_0$ and the pulled-back target quotient, rejecting unequal dimensions. Write their inclusion matrices as $F,F':k^h\to V$. The missing condition is exactly
$$
 g F u^{-1}=F',\qquad (g,u)\in P\times\mathrm{GL}_h(k).
$$
Here $g$ denotes the induced action on $V$. The new group has a faithful permutation action on the existing vector sets together with all $q^h$ points of the new space. Its composition parameter is at most $\max(5,\delta,q^b,q^h)$ in the rooted case, with $d$ in place of $\delta$ otherwise. The displayed Hom space is an explicit subquotient of a permutation module on pairs of points, by [the permutation calculation](Filtered.md#2-affine-transport-by-permutation-intersection). Apply that calculation with zero original translations. This step compares entire subspaces without enumerating lists of bases of $E$, choosing sparse coset representatives or pinning coefficient translations.

Projecting the answer onto $P$ gives exactly the desired block matches. Undo the initial identification. In the rooted version obtain the full self-group using one feasible witness per root image and the root stabilizer, as before. All induced label maps, strict lifts and determinant counts follow from [DenseRelations.md](DenseRelations.md#graph-bound-and-determinant-recovery). The permutation domain sizes, local coefficient tables and the composition parameter give the claimed time.

For example, the second proof allows disconnected short-support graphs when a small covering group is available from multiplicities. If every dimension and strict summand multiplicity profile singles out a block, the block permutation is fixed. One may then take $d=5$ regardless of the number or incidence of short words. Here the profile can simply be the multiset of the two endpoint dimensions of the summands on the block. It is preserved even under label changes.
