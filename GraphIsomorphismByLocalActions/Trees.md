# String isomorphism on rooted trees with local permutation groups

A local symmetry can be expensive to select even after earlier constraints leave few children in play. We charge the selection to the original number of leaves below the node. This gives a polynomial bound for trees of arbitrary depth.

## Theorem

Fix integers $k\ge 0$ and $D\ge 1$. Write $\mathcal C_D$ for the finite groups whose nonabelian composition factors have order at most $D$. This class contains all solvable groups and is closed under subgroups, quotients and extensions. For subgroups, intersect a composition series with the subgroup. Each resulting factor embeds in the corresponding old factor, so the bound survives refinement.

Let $G$ be a permutation group of the nodes acting by automorphisms on an explicit finite rooted tree with $N$ leaves. Give generators on the nodes. For each internal node $v$ and each orbit $O$ of its stabilizer $G_v$ on the children, let $L$ be the group induced on $O$ and $r=|O|$. Supply generators of a subgroup
$$
U\le L,\qquad [L:U]\le r^k,\qquad U\in\mathcal C_D .
$$
Two leaf colorings can be compared under $G$ in deterministic polynomial time. The answer is empty or a representative and generators of the source stabilizer describing all solutions. The same algorithm works under any input subgroup of $G$ using the original data.

One way to obtain $U$ is to fix at most $k$ children of $O$ whose pointwise stabilizer in $L$ is solvable. Such a tuple, when it exists, can be found by enumeration and solvability testing. Different orbits may use different tuples.

## Proof

Use the polynomial permutation-group algorithms of [Furst, Hopcroft and Luks](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0) and the orbit and block recursion of [Luks](https://ix.cs.uoregon.edu/~luks/iso.pdf). By [Babai, Cameron and Pálfy](https://doi.org/10.1016/0021-8693(82)90323-4), fix an integer $a\ge1$ such that every primitive group in $\mathcal C_D$ of degree $q$ has order at most $q^a$.

A call restricts a coset $fH$ to maps respecting the colors on an $H$-invariant set of active source leaves. Retain permutations on the whole original tree. Process invariant pieces sequentially, giving the next piece the entire surviving coset. When branching over subgroup cosets, combine all nonempty answers $f_iH_i$ by choosing one representative $f_0$ and adjoining all $H_i$ and all $f_0^{-1}f_i$ to generate the answer subgroup. Indeed the full solution set is a coset, and these elements both belong to its source subgroup and generate enough to include every branch. Thus each subsequent constraint runs once.

At a node $v$ with $M$ original leaves below it, the current group fixes $v$. Let $m>0$ be the number of active leaves. We bound the number of terminal leaf comparisons by
$$
\Phi(m,M)=m^{a+1}M^k .
$$
At a leaf this is immediate. Split an intransitive active set into its orbits. The costs sum within the bound since $\sum_i m_i^{a+1}\le m^{a+1}$. Each original orbit remains invariant under subsequent subgroup restrictions. With only one active child descend directly.

Otherwise the transitive action on active leaves permutes $b\ge2$ active children transitively. Each has $m/b$ active leaves. They lie in one original orbit $O$ of size $r$. Every child in $O$ has the same original number $h$ of leaves, hence $rh\le M$.

Restrict $H$ to the inverse image of $U$ under its action on the whole of $O$. The index is at most $r^k$. To obtain cosets and generators, traverse the orbit of the coset $U$ under the image of $H$ acting by left multiplication on $L/U$. Equality uses membership in $U$. Keep lifts of the representatives and apply Schreier's lemma in $H$. This works even when a defining tuple for $U$ lies outside the active children.

In each branch the induced group on active children belongs to $\mathcal C_D$. We now process the leaf constraints beneath those children. For $t$ remaining children in an invariant piece, at most $t^{a+1}$ calls on single children suffice. For $t=1$ descend. Intransitive child orbits cost at most the sum of their powers. In the transitive case choose a maximal proper block containing one child, allowing a singleton. Its translates give a primitive action on $q\ge2$ blocks. Such a block is found by repeatedly adjoining a point and taking the least invariant equivalence relation containing the proposed identifications whenever its classes remain proper. Enumerate the at most $q^a$ cosets of the kernel on blocks. Within each coset the blocks are invariant source pieces of size $t/q$, so the bound follows from
$$
q^a q(t/q)^{a+1}=t^{a+1}.
$$
Throughout, lift restrictions to the current group and retain the kernels. Every child action used in this inner recursion is an image of a subgroup of the preceding child action.

The total charge at $v$ is at most
$$
r^k b^{a+1}\Phi(m/b,h)
=m^{a+1}(rh)^k\le\Phi(m,M).
$$
This proves the induction. The recursion has polynomial depth since the tree is explicit and the inner splits strictly decrease the number of children after each coset step. All branches reach a leaf test, generators can be reduced after each operation, and all work per call is polynomial. The initial charge is $N^{a+1+k}$. $\square$

## Graph isomorphism

Suppose a polynomial-time isomorphism-invariant construction organizes the vertices as leaves of a rooted tree, with an auxiliary structure on each sibling set. Every graph isomorphism must induce an isomorphism of these decorated trees. Assume the local structures admit polynomial-time computation of their full isomorphism cosets with arbitrary vertex colors. The examples below make this step explicit. The trees may also be constructed jointly for a pair of inputs provided every cross-isomorphism and each input automorphism respects the resulting structures.

Compare subtrees from the leaves upward, giving children common colors for equal decorated subtree types across both trees. A local color-preserving isomorphism lifts by choosing stored subtree maps for its matched children. Lift local automorphism generators likewise and include the independent child automorphism generators, which generate the kernel. Comparing all pairs by height takes polynomially many local comparisons. If the roots match, use one tree map to pull back the target adjacency matrix.

Apply the theorem to the source tree group, assuming its local orbit data satisfy the theorem. Replace every leaf by a copy of the vertex tree and act diagonally. The new leaves are ordered vertex pairs. In the first part the old data apply unchanged. Inside a copy the group also fixes the first vertex. For an original orbit of size $r$ use the original subgroup and charge $r^k$ as in the proof, even if the new orbit is smaller. The original $r$ equal subtrees are still present in that copy. Equivalently, carry out the proof with the ambient product of independent tree actions on the two coordinates, restricted to the diagonal subgroup. Testing adjacency now gives exactly graph isomorphism. The empty graph is immediate.

* **Connected graphs of bounded degree on sibling sets.** Use the bounded-valence algorithm of Luks with colors. Fixing one child leaves a group in $\mathcal C_{d!}$ for maximum degree $d$. Indeed successive pointwise stabilizers of distance balls have quotients embedding into products of neighbor permutations, and the final stabilizer is trivial. Projection to any child orbit preserves this bound. The original graph may have arbitrary additional edges.

* **Small local order.** If each induced group has order at most $r^k$, use $U=1$. For example let each sibling set consist of the ordered affine bases of a finite affine space, with allowed maps induced by affine bijections. In matching coordinate models a prescribed image of one basis determines the map uniquely. Enumerate these images and check colors. The action is regular, so every subgroup acts freely and every nonempty orbit has size equal to the subgroup order. The dimension can grow without bound.

The hypothesis concerns the available tree actions. No construction satisfying it for arbitrary graphs is asserted.
