# Filtered tensor canonization with correlated volume constraints

Fix an ordered finite field $F$ of order $q$. On each explicitly based space $V_i$ fix a flag
$$
 0=F_{i,0}<F_{i,1}<\cdots<F_{i,t_i}=V_i.
$$
The allowed group $G$ is the product of the flag stabilizers. Write $\delta$ for the homomorphism taking the determinant of the induced automorphism of **each** successive quotient. Its target $T$ is a product of copies of $F^\times$. For an arbitrary generator-given subgroup $D\le T$ set $G_D=\delta^{-1}(D)$. One may couple all the graded determinants at all sites, with no restriction on flag lengths, segment dimensions or the number of couplings.

Take an ordered family of mixed tensors on these spaces and their duals. Slots, sites and tensors have fixed labels. Vector slots transform naturally, dual slots by inverse transpose. Each tensor is given by explicit local arrays on a prescribed binary tree of its slots. An edge contracts paired copies of an internal bond space and its dual. Write $r$ for the maximum of one and all actual flattening ranks on the tree cuts, including leaf cuts. For dense inputs one may instead use the optimum tree separately for each tensor. All time bounds use explicit input length $N$, including the group data. Use fixed adapted bases for all flags.

We build on [canonical minimum realizations](../RecursiveTensorRealizations/README.md) and the full-coset method in [Curticapean, Section 3.2](https://hexagonmath.org/pdf/2612.07401v1). The point here is to retain the extension freedoms on filtered spaces. The apparent freedom measured by the entire kernel of a dual observation can be larger than the freedom left by the primal constraints.

## 1. A filtered extension theorem

Consider maps $P:E^+\to V$ and $Q:E^-\to V^*$ at a single site. Set $l=Q^{\mathsf T}:V\to (E^-)^*$. Use the flag $F_j$ of $V$ and define
$$
 U_j=P^{-1}F_j,\qquad Z_j=l(F_j),\qquad M=lP.
$$

**Theorem 1.** With fixed source coordinates the two chains and $M$ are complete invariants under the flag-preserving group acting by $P\mapsto gP$, $l\mapsto lg^{-1}$. They give a canonical realization and a movement to it by polynomial-time linear algebra.

Factor out $U_0=\ker P$ and write $U=E^+/U_0$, $A_j=U_j/U_0$, $p:U\to V$ for the injection and $m:U\to Z_t$ for the induced map of $M$. Put
$$
 B_j= Z_j/(Z_{j-1}+m A_j),\qquad
 e_j=\dim(F_j/F_{j-1})-\dim(A_j/A_{j-1})-\dim B_j.
$$
For the pointwise data stabilizer, its graded determinants vary independently over $F^\times$ at exactly those levels where $e_j>0$ (with the trivial factor understood when $q=2$).

*Proof.* Invariance is immediate. Choose deterministic bases of $U$ adapted to the $A_j$ and of the $B_j$ with deterministic representatives in $Z_j$. At stage $j$ append three groups of basis vectors to a basis already constructed for $F_{j-1}$.

1. Append the $p$-images of the new basis vectors at $A_j$. They are independent modulo $F_{j-1}$ since $p^{-1}F_{j-1}=A_{j-1}$.
2. Append lifts in $F_j$ under $l$ of the chosen representatives for $B_j$. Their independence modulo the earlier span follows by applying $l$.
3. The span now maps onto $Z_j$. Complete it to $F_j$ using $e_j$ elements of $K_j=F_j\cap\ker l$.

This constructs an adapted basis in which the matrices of $P,l$ are fixed by the displayed data. Mapping it onto the fixed ambient adapted basis proves reconstruction. Denote the three new lists at each level by $P_j,L_j,C_j$, respectively.

An element fixing $P,l$ fixes every $P_j$ vector. A vector in $L_j$ can change by an element of $K_j$. The latter has no $L_j$ component modulo $F_{j-1}$ by the definition of $B_j$. The images of $C_j$ must belong to $K_j$. Hence on the associated graded space, in order $P_j,C_j,L_j$, the matrix is block upper triangular with diagonal blocks identity, an arbitrary invertible $e_j$-matrix and identity. All middle blocks are realized by acting on $C_j$ alone. This proves the determinant assertion. $\square$

More generally let $h_+,h_-$ act on the two source spaces and stabilize the listed data in their natural action. Thus $h_+$ preserves the $U_j$, $k=h_-^{-\mathsf T}$ preserves the $Z_j$, and $Mh_+=kM$. For lifts satisfying
$$
 gP=Ph_+,\qquad lg=kl,
$$
the first diagonal block is the induced action on $A_j/A_{j-1}$ and the last is the induced action on $B_j$ by $k$. Indeed $k$ preserves $mA_j$, and taking images under $l$ modulo $Z_{j-1}+mA_j$ isolates precisely the last block. The middle block can still be chosen freely, for one can map the $C_j$ lists to themselves by any prescribed invertible matrices. Map the $P_j$ vectors as required and lift the prescribed images of the $L_j$ vectors arbitrarily through $l|_{F_j}$. The three invertible diagonal actions ensure invertibility.

The middle action is intrinsic for a stabilizer. Its space is
$$
 F_j/(F_{j-1}+p A_j+ \text{the span of }L_j)
$$
only as a coordinate model. For the induced group action one must instead use
$$
 K_j/\big(K_j\cap(F_{j-1}+p A_j)\big).
$$
The classes of $C_j$ form a basis of this latter quotient, since applying $l$ first eliminates any $L_j$ component of an element of $K_j$. This identifies the middle action without imposing preservation of a chosen section.

## 2. Canonization under the full product of flag stabilizers

**Theorem 2.** A canonical tensor representative under $G$, a movement to it and generators of the stabilizer are obtainable in deterministic time $q^{O(r^2)}N^{O(1)}$. The bound is independent of the sum of the ranks over a site.

*Proof.* We specify precisely the algebraic operations imported from [the compressed tensor argument](../RecursiveTensorRealizations/README.md), Theorems 1 and 2.

- A sweep on each tree edge replaces its bond by the exact cut rank using row spaces of the two half networks and a factorization of their pairing. No dense tensor is needed. The downward maps at the reduced bonds are injections with images the intrinsic cut supports. All ambiguities are independent changes of bond basis with the root line fixed.
- For a generator-given subgroup of a product of linear groups on blocks of dimensions at most $r$, ordered subspaces of sums of the blocks admit normalization with the full remaining group in the claimed bound. This follows by projecting to prefixes. One additional block requires a kernel and a map from the preceding projection into a quotient of the new block. Extend the map to the whole prefix and allow translations by every map vanishing on that projection. On each old block the restrictions have at most $q^{r^2}$ possibilities. Stabilizing the chosen extension and projecting away the translations retains exactly the desired group. Dual block actions can be appended by taking inverse transposes of generators on separate vector sets.

For each ambient space, combine its vector and covector leaf maps as $P,Q$ on direct sums of the respective leaf bonds. For a one-slot tensor use a distinguished fixed root line. Zero tensors are kept separately. Apply Theorem 1 at each site. Under a bond movement the leaf maps become $P h_+^{-1}$ and $Q h_-^{-1}$, so the chains transform by $h_+$ and $h_-^{-\mathsf T}$ and $M$ by $h_-^{-\mathsf T} M h_+^{-1}$.

Normalize the ordered internal tensor arrays, the ordered chains at every site, and then all the ordered leaf blocks of the $M$ matrices. The internal array and pairing operations are orbit searches involving at most three small groups at a time. For the chains use the preceding subspace operation. Retain the full acting group at each stage on the disjoint union of all node vector sets, including any components currently invisible. Carry the remaining data with every chosen movement. Any two winners differ by a target stabilizer, giving canonicity by induction.

Reconstruct the leaf maps by Theorem 1. The internal bond changes cancel on contraction. All other changes are realized by the ambient flag groups. Conversely equivalences carry the intrinsic supports and hence induce bond movements on these data. Thus reconstruction gives an actual canonical network with an ambient witness. For dense input the optimal cut tree can be chosen by subset recursion as in the cited argument, since the cut ranks are invariant.

Retain the node stabilizer $J$ in the original reduced coordinates by conjugating back. The lifting procedure after Theorem 1 realizes each generator at every site. The contracted tensor is fixed by every lift, and every ambient stabilizer induces a unique such bond movement via the supports. For the remaining kernel with identity node movement, generators come from general linear actions on $C_j$, additions from $K_j\cap(F_{j-1}+pA_j)$ to individual $C_j$ vectors, and additions from $K_j$ to individual $L_j$ vectors. For the additions take prime-field bases. To see generation, first correct the induced middle blocks. Then correct images in order of levels, $C_j$ before $L_j$, by precomposing with a shear whose added vector lies in the already processed span. The required preimage belongs to the indicated kernel subspace since that subspace is preserved. All $P_j$ are fixed and the list exhausts the basis. $\square$

## 3. Coupling the graded volumes

**Theorem 3.** Theorem 2 holds for every $G_D$ with the same running time, including full stabilizer generators. Prescribing any single coset of $D$ for the graded determinant vector in a comparison also gives an equivalence witness, or detects impossibility.

*Proof.* For the stabilizer of a concrete input let $J$ be its node group from Theorem 2. Define $\alpha:J\to T$ by taking at each level the product of the determinants on $A_j/A_{j-1}$ and $B_j$ in Theorem 1. This is a homomorphism computable on generators. Let $E\le T$ allow arbitrary coordinates where $e_j>0$ and identity elsewhere. The attainable determinant group is precisely $A=\alpha(J)E$.

For the restricted stabilizer use
$$
 S=\{(h,u,d)\in J\times E\times D: \ \alpha(h)u d^{-1}=1\}.
$$
Act faithfully on the disjoint union of the original small node domains and separate collections of copies of $F^\times$ recording $u,d$. Append the multiplication action of $\alpha(h)u d^{-1}$ on one more such collection. This is a homomorphism by commutativity, so pointwise stabilization of the last collection computes $S$. For each generator lift $h$ with middle determinants $u$ using first-axis scalings on the nonempty $C_j$ lists. Every restricted stabilizer element gives a triple in $S$ through its node, middle and total actions, and this map is onto by Theorem 1. Its kernel is generated by precisely the preceding shears and the special linear actions on the $C_j$ lists, by the same elimination. Elementary additions generate these special linear groups, with the one-dimensional case trivial. This proves generation without using a permutation action on all vectors of an ambient space.

For canonization let $gX=c$ be the unrestricted normalization and now take $A$ at $c$. Take the least vector $t$ of the coset $\delta(g)^{-1}AD$. It is independent of the winning $g$ and unchanged on replacing $X$ by any $G_D$-translate, by composing with the inverse movement. In each grade scale the first adapted coordinate to realize $t$, obtaining $s(t)$. The restricted canonical representative is $s(t)c$. Indeed $t\delta(g)\in AD$, so some stabilizer element $k$ of $c$ has $t\delta(g)\delta(k)\in D$ and $s(t)kg$ is a valid witness. When two inputs have the same unrestricted form, with movements $g_1,g_2$, the determinant vectors of all equivalences from the first to the second comprise $\delta(g_2)^{-1}\delta(g_1)A$.

All product decompositions, membership and least-element choices are implemented by orbit search and stabilizer chains on the copies of $F^\times$. In particular to find $h,u,d$ with a given product $\alpha(h)u d^{-1}$ use the same enlarged action and prescribe the images of its last collection. This supplies both the determinant factors and a node movement that lifts to the required ambient element. An intersection with a prescribed coset reduces to this same product test. The added domains have size polynomial in $N$ and $q$, proving the bound. $\square$

## 4. Recursive systems with external filtrations

**Corollary 4.** For a many-sorted multilinear tree realization with fixed external flags and any subgroup $D$ coupling their graded determinants, one can canonize the infinite scalar behavior under the allowed external movements and generate all its external symmetries in $q^{O(r^2)}N^{O(1)}$ time. Here $r$ uses the reduced operation tensors on the prescribed layouts. The output simultaneously minimizes all state dimensions and prescribed bond dimensions.

*Proof.* Use the reachable span modulo the annihilator of the context functionals at each sort, as in [canonical minimum realizations](../RecursiveTensorRealizations/README.md), Theorem 1. Every external movement carrying one behavior to another induces a unique isomorphism on these reduced state spaces by substitution in formal ground terms and contexts. The converse follows by composition. Use trivial one-step flags with unrestricted determinants on states and the prescribed flags with the correlated constraint on external spaces. Apply Theorem 3 and project the resulting witnesses and generators onto the external factors. The operations on reduced tensors are invertible in each slot, so the minimum bond ranks remain attained. $\square$

For example, one may require unit determinant on each of arbitrarily many successive quotients, or require the determinant of each quotient to equal that of a distant quotient in a different filtration. These constraints do not require treating the flag subspaces as additional tensor factors of large width. No canonical ordering of an unordered family of flags is assumed.
