# Recovering the full scalar subgroup by successive restrictions

Let $k=\mathbf F_q$ be fixed, put $p=\operatorname{char}k$, $m=q-1$, and use a fixed generator of $k^\times$. We give a deterministic polynomial-time algorithm for simultaneous linear comparison with correlated scalar twists. It finds the whole scalar subgroup, even when individual indecomposables have exponentially many twists. The method uses isomorphism of ordinary linear diagrams on fixed scalar fibers.

This removes the source integer and the orbit conditions from the front-list reductions of [Affine witnesses](../JointTensorDescent/AffineWitnesses.md) under their other hypotheses. In particular we obtain a single ordinary tensor comparison for the corresponding special-linear and orthogonal determinant questions. Neither an invariant flag nor a multiplicity restriction on the residual spaces is required.

## 1. The linear comparison

Take a subgroup $\Gamma\le(\mathbf Z/m)^R$ by generators. Characters $\chi\colon \Gamma\to k^\times$ are specified by their values on generators or by exponent rows. Use a based space $W$ and a variable $S\in{\rm GL}(W)$. On each of several lists of copies of $W$ use the action
$$
       \rho(s,S)=\bigoplus_{j=1}^{t}\chi_j(s) S,\qquad s\in\Gamma .               \tag{1}
$$
The list and characters can be different at each use. One condition asks for a specified subspace $K\le W^t$ to be sent to a specified subspace $K'\le W^t$. Impose any explicit collection of these conditions simultaneously. We use common coordinate models on the two sides.

**Theorem 1.** One can find deterministically in polynomial time

* generators of the projected subgroup of scalars $s$ allowed in the source self-comparison, with one lifting $S$ for each generator,
* whether a comparison exists and, if so, one pair $(s,S)$ realizing it.

The full scalar set in the second assertion is the coset obtained from the first. Complexity is in the explicit input, including copy lists. There is no restriction on $\dim W$, $R$, the initial subgroup or the number of conditions.

For example, to require
$$
                         S M_a S^{-1}=\lambda_a(s) M'_a
$$
use the graphs of $M_a,M'_a$ in two copies with weights $1,\lambda_a^{-1}$. Indeed the second coordinate of the image of $(w,M_aw)$ must be $M'_aSw$. An arbitrary quiver uses the vertex sum as $W$, including the vertex projections with trivial character, and each arrow extended by zero. Affine constraints on the initial scalar vector can be translated to homogeneous ones by absorbing constants into the target.

We first bound how much a scalar subgroup can shrink in a single step. This estimate is the reason that a large arrow graph can be processed without enumerating all its twists.

## 2. A bound on two simple sections

During the argument $G$ is the group of source automorphisms satisfying an already imposed list of conditions of form (1). Write $\Delta$ for its current projection to $\Gamma$, $N$ for the projection kernel. The linear maps $a\in\operatorname{End}(W)$ for which each $a^{\oplus t}$ preserves the corresponding source subspace form a unital algebra $A$. Preservation here means inclusion. Thus $N=\{(0,a):a\in A^\times\}$. All groups are finite.

Consider the current $G$-action of form (1), on a possibly different copy list $B=W^t$, and a subquotient $U$ of it stable also under $A$. Assume $U$ has a filtration with at most two nonzero simple $G$-module factors. Write $G_U,N_U$ for the respective images.

**Lemma 2.** If $n=\max(1,\dim B)$, then
$$
                        [G_U:N_U]\le m n^4 .                                 \tag{2}
$$
In particular the index on $\Delta$ of the projection of the stabilizer of **any** subspace of $U$ has this bound.

**Proof.** We may take $q>2$, since otherwise $\Delta$ is trivial. We use that $A$ is spanned over $k$ by its units. Indeed for a product of matrix algebras over extension fields this follows by taking differences from the identity, changing just one component by an elementary off-diagonal addition or by scaling one basis vector by a fixed element of $k\setminus\{0,1\}$.
 Arbitrary extension-field diagonal coefficients are obtained too, since a nonzero multiple of a diagonal matrix unit can be added to the identity unless that multiple is $-1$, in which case use its negative or another nonzero scalar multiple. Lift through the nilpotent radical and use the units $1+j$ for radical elements $j$. Here and below units lift through any quotient of a finite-dimensional algebra. Modulo the radical an ideal removes whole matrix factors, on which one may choose the identity, and invertibility lifts modulo nilpotent ideals. In particular all $G$-subquotients in (1) are $A$-subquotients, with the action given by repeating the same $a$ on the copies.

Use the group algebra $kG$ **only for the proof**. The group
$$
                       X=\operatorname{Hom}(\Delta,k^\times)
$$
acts on it by scaling each group element by its character value at the projection. These characters separate points because $\Delta$ has exponent dividing $m$. The fixed algebra is exactly $kN$.

For a simple $kG$-module $D$ let $X_D$ be the stabilizer of its isomorphism type under twisting by these characters. Then
$$
                               |X_D|\le(\dim_k D)^2 .                          \tag{3}
$$
In fact each stabilizing character supplies an invertible intertwiner in $\operatorname{End}_k(D)$ which is a simultaneous eigenvector for conjugation by the action of $G$, with eigencharacter the given character or its inverse according to convention. Distinct characters give linearly independent vectors. For instance a shortest nontrivial dependence could be shortened by applying a group element separating two of the characters and subtracting a scalar multiple of the dependence.

Let $D_1,D_2$ be the simple factors under consideration, omitting absent ones. Take $s\in\Delta$ annihilating all $X_{D_i}$. If both types are in the same twist orbit, impose also $\chi_0(s)=1$ for one character relating them. These conditions have combined index at most $m n^4$ by (3) and finite abelian duality. In particular **every** character relating two listed factors, or preserving a listed factor, is one on $s$.

Take $g\in G$ above $s$. We show there is one element of $kN$ whose actions on all the listed simple factors equal those of $g$. For every twist type $D_i\otimes\chi$ prescribe on that simple factor the element
$$
                       \chi(s)^{-1}\,g
$$
in its matrix algebra, using the convention that $g$ acts on the twist as $\chi(s)$ times its old action. If a type has two descriptions the two characters have the same value on $s$, by the preceding conditions. Intertwiners between isomorphic representatives respect this prescription. By the finite-dimensional semisimple quotient theorem for $kG$, the maps to its different simple matrix factors are jointly onto. Indeed modulo its radical the algebra is their product, one per simple type, with finite extension fields allowed. Thus one element $u\in kG$ realizes all the prescriptions at once.

Average the character translates of $u$ over $X$, possible since $p\nmid |X|$. On each $D_i$ the translate by $\chi$ acts as the prescribed element on $D_i\otimes\chi$, which is just the original action of $g$ on $D_i$. Hence the average is the desired element of $kN$. This argument handles possible correlations of the two types on restriction to $N$.

Take its image in $A$ by the original action of $N$ on $W$. On the simple factors of $U$ it still acts by the indicated matrices, since on the copy list the $N$-action is the repeated original action. The image in the joint representation of $A$ on the factors is invertible, also as an algebra element by Cayley–Hamilton. Lifting that unit in $A$ gives one member of $N$ with exactly the same actions as $g$ on the factors. Thus on the associated graded space the quotient of the two group images has order at most $m n^4$.

Passing back from the graded space leaves this quotient order unchanged. The kernel of the action on the filtration factors is unipotent on $U$, so a $p$-group. Its image in $G_U/N_U$ is trivial since that group is a quotient of $\Delta$. Finally any scalar whose action on $U$ can be matched by $N$ has a lift fixing $U$ pointwise, by taking the ratio. This proves the lemma. $\square$

## 3. Refining a subspace condition

We describe the source self-comparison first. Suppose all preceding conditions have been imposed and the new one asks that $K\le B=W^t$ be preserved under (1). Maintain a flag
$$
                 0=F_0<F_1<\cdots < F_l=B
$$
stable under the current $G$. Start with the two endpoints. For any two distinct flag positions $i<j$ put
$$
                   K_{ij}=F_i+(K\cap F_j) .
$$
We can require $K_{ij}$ to be preserved by another ordinary subspace condition on the same copy list. The final condition $K_{0l}=K$ is included. The intermediate conditions do not lose a genuine solution. At their insertion all previously required conditions and all current flag spaces hold for every such solution. The new condition then follows from preservation of $K$.

Maintain the set of processed intervals by their actual endpoint spaces, independent of later changes of indices. Until the whole interval has been processed choose an unprocessed one of smallest length in the current flag. Inspect the two boundary sections
$$
                    F_{i+1}/F_i,\qquad F_j/F_{j-1}
$$
for the current $G$, counting the same section just once. If either is reducible, refine the corresponding flag step by a nonzero proper invariant subspace in the section. Restart the interval choice, retaining processed conditions. Otherwise impose the indicated condition for $K_{ij}$ and mark this interval processed. Processing an interval may make earlier simple sections reducible, which is why we inspect the boundary sections anew.

For length one we are stabilizing a subspace of a single simple section. In larger length both $K_{i,j-1}$ and $K_{i+1,j}$ are already preserved, and
$$
             K_{i,j-1}\ \le\ K_{ij}\ \le\ K_{i+1,j}.
$$
The section $U=K_{i+1,j}/K_{i,j-1}$ has at most two simple factors. Indeed the image of $F_{i+1}$ in $U$ is a quotient of $F_{i+1}/F_i$. The further quotient embeds in $F_j/F_{j-1}$ by projection since
$$
   K_{i+1,j}\cap F_{j-1}=F_{i+1}+(K\cap F_{j-1})=F_{i+1}+K_{i,j-1}.
$$
Consequently each step imposing a condition loses index at most $m n^4$ in the **scalar projection**, by Lemma 2 applied to the subspace in that section. The index loss in the full matrix group may be much larger. There are at most $\dim B$ refinements and at most $\binom{\dim B+1}{2}$ processed intervals for this one condition. Zero-dimensional copy lists are vacuous. Do this for each original condition, starting a fresh flag on its own copy list.

## 4. Effective implementation and relative comparisons

For $q=2$ simply use ordinary diagram isomorphism. Assume $q>2$. We detail the operations used at every step.

**Fixed scalar fibers.** Given $s$, finding a lift or deciding that none exists is ordinary linear diagram isomorphism. In each target subspace absorb the inverse of the listed character scalars, leaving the action $S^{\oplus t}$. Add a vertex for this direct sum with the individual projections to $W$ and a vertex for the subspace with its inclusion. The projection equations force the same $S$ on all copies and the inclusion forces the required image. This works for self-comparisons as well as cross comparisons. For the deterministic polynomial algorithm with a witness see [Variable targets in quiver isomorphism, Sections 1–3](../ClassicalTensorDeterminants/VariableQuiver.md), specialized to numerical entries. Unequal dimensions at corresponding vertices preclude a match.

**Invariant subspaces.** Keep generators for the current projected subgroup $\Delta$ and one lift of each. The kernel algebra $A$ is given by linear equations. For a boundary section of the current flag generate the matrix algebra there by the lifted actions of these generators under (1) and the repeated actions of an algebra basis of $A$. This is exactly the linear span of the $G$-action, by the unit span in Section 2 and because the chosen lifts together with $N$ generate $G$. A basis is obtained by linear closure under multiplication within the square of the section dimension.

To test simplicity and obtain a proper invariant subspace otherwise, decompose this matrix algebra modulo its radical. This is deterministic polynomial time for fixed characteristic by [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18). If the radical has nonzero image on the module, the span of that image is proper by nilpotence. Otherwise use the image of a central primitive idempotent if multiple simple factors occur. With one matrix factor over an extension field, take a nonzero vector in the image of its first diagonal matrix unit and act by the algebra. This gives a simple submodule, since the left ideal generated by that unit is simple. Test whether it fills the section.

**Updating the subgroup.** For one new interval let $\Delta'\le\Delta$ be the subgroup with a lift satisfying all source conditions now imposed. Test membership in $\Delta'$ by the fixed scalar procedure. Enumerate the cosets of $\Delta'$ in $\Delta$ from zero by following generator edges, recognizing equal cosets by membership of their difference. There are at most $m n^4$ by Section 3. If $t$ is the representative of a reached coset and $s$ a generator, the differences
$$
                         t+s-t_{\rm next}
$$
generate $\Delta'$ by telescoping paths from zero back to its coset, using representative zero for that coset. Include negative generators if desired. Compress the generator list by ordinary linear congruences, for example keeping a vector only when it increases the generated subgroup. This retains at most $R\log_2 m$ vectors. Recover one lift per retained generator. Initially $\Delta=\Gamma$ and identity matrices lift the generators. Flag refinements do not change the group. All subgroup updates and all interval lists therefore have polynomial cost.

**Targets.** Keep a witness to the imposed cross conditions or report failure as soon as none exists. Initially use the identity. Whenever starting or refining a flag, take the target flag spaces to be the images of the source flag spaces under this witness on the current copy list. These images are forced for every remaining comparison, since the source flag spaces are invariant under the current source group. Use $K'$ and the target flag to define the corresponding target interval subspaces. Thus a true comparison necessarily passes every test, and the final interval enforces the desired comparison.

If the current witness has scalar $s_0$, the set of possible scalars before the next interval is $s_0+\Delta$. After imposing it the set is either empty or a coset of $\Delta'$ by taking ratios. Hence test exactly the scalars $s_0+t$ for the representatives above, using all the partial relative conditions. Retain a successful lift as the next witness. On failure one may continue the source calculation alone. This proves Theorem 1. $\square$

## 5. The full scalar subgroup for projective lists

We state the determinant consequence with the quantifiers on the label action explicit.

**Theorem 3.** Consider fixed-field, bounded-order tensor comparison with front roles and residual roles. Each front role has a spanning list of labeled lines. Comparisons carry these lines with the label bijection and preserve the given label relations. Allow any polynomial list of determinant products with prescribed values. Suppose one of the following holds.

* The field has odd characteristic and every tensor uses at most two residual occurrences, including duals and repeats.
* Over any fixed field the residual coefficients are ordinary quiver arrows with independent changes of basis on their vertices.

Then the full scalar subgroup $H$ of label-fixing source automorphisms is computable deterministically in polynomial time. If some tuple of bounded length of source labels has pointwise stabilizer fixing every label, the simultaneous determinant problem reduces in deterministic polynomial time to **one** ordinary three-tensor isomorphism over the same field. The tuple need not be supplied. In particular the latter conclusion applies to all three determinants of a bilinear map with a spanning projective list on one input role under the stated tuple hypothesis. In the odd-field case any measured residual role may carry a nonsingular symmetric form as part of the original data.

**Proof.** For $q=2$ there is no scalar or determinant condition. Otherwise choose a basis of representatives among the front labels on each role. The exponents of a label-fixing comparison on these bases lie in $(\mathbf Z/m)^R$ where $R$ is their total length. Each remaining label requires equal scalings on the support of its representative. Each nonzero coordinate of a front-only tensor requires the product of its scalings, inverted on dual indices, to be one. This defines $\Gamma$ by linear congruences. Expand the other tensors in the front bases, with dual bases in dual positions. Every residual coefficient must be carried to its multiple by a known character, the inverse of the front factor.

In the quiver case apply the graph version of Theorem 1 directly. It gives $H$. In the odd-field case use the doubled diagram of [Orthogonal descent, Sections 1–2](../JointTensorDescent/OrthogonalDescent.md). In brief, take separate spaces for a role and its dual, add their evaluation pairing as a hyperbolic form on the sum, and express each two-index coefficient as an arrow from a dual space. Include the adjoint of every arrow, and vertex projections. For a one-index coefficient use an arrow from an extra scalar vertex, also paired with its own dual. Give each arrow and its adjoint **the same** scalar character. The vertex projections receive trivial characters.

Apply Theorem 1 before requiring preservation of the hyperbolic pairing and before pinning the scalar vertex. This gives generators for the entire group $K$ of ordinary diagram exponents and a simultaneous intertwiner $S_s$ for each generator. The remaining calculation is [Affine witnesses, Section 7](../JointTensorDescent/AffineWitnesses.md), now with no restriction on the types or orbits. We detail why its corrections remain effective.

Let $A$ be the endomorphism algebra of the doubled diagram with adjoint $*$. Equal characters on an arrow and its adjoint imply $S_s^*S_s\in A^\times$ by taking adjoints. Each $S_s$ normalizes $A$. On congruence classes of self-adjoint units use the action
$$
                       [b]\longmapsto [S_s^* b S_s].
$$
It is independent of the lift, since other lifts differ on the right by units of $A$. Products implement addition. By the cited congruence calculation a class is a string of determinant square classes on the fixed symmetric simple factors of $A/\operatorname{rad} A$. The other factors have one class and, in odd characteristic, correction in one plus the radical is always possible. Explicitly if $a_0^* b a_0$ agrees with $c$ modulo the radical, then $c^{-1}a_0^* b a_0$ has odd order and is self-adjoint for $v\mapsto c^{-1}v^*c$, so a power gives an inverse square root correcting the lift.

Each generator permutes the string positions and adds a fixed binary string, by factoring $S_s^* b S_s=(S_s^*S_s)(S_s^{-1}bS_s)$. Conjugation permutes the factors preserving their involution types up to replacing the form by its product with a self-adjoint unit. Matrix algebra isomorphisms preserve determinant square classes, including under field automorphisms. Thus on the doubled set of positions and bits this is a permutation. To find the stabilizer of the zero string, color the doubled positions by membership in its graph. On each orbit the abelian permutation group has at most as many effective elements as points, because a point stabilizer fixes its entire orbit. Enumerate the effective actions, taking generator paths as representatives and their edge differences as kernel generators. Adjoin the representatives preserving this coloring, and intersect the resulting subgroups across orbits by linear congruences.

This stabilizer gives the isometrically possible exponents. For each of its generators find a scalar-vertex value of a lift, and at exponent zero find all scalar-vertex directions by Orthogonal descent, Theorem 1, before that vertex is pinned. Indeed the generator specifies just a fixed signed or scaled target for that test. The lifted pairs together with the homogeneous directions generate the full joint image by composition and division by products of these lifts. Intersect with value one on the scalar vertex, if present, and project onto exponents. This gives exactly $H$.

No anchor information has been used to compute $H$. In particular the integer
$$
                       a(H)=\sum_{\ell\mid m,\ \ell\ {\rm prime}}v_\ell(|H|)
$$
is available by subgroup arithmetic. Now [Affine witnesses, Theorem 3](../JointTensorDescent/AffineWitnesses.md) gives the single-instance reduction with the bounded-tuple hypothesis. Equivalently, one can use the computed pivot positions directly in its successive prime-power normalization. One takes the conjunction over bounded tuples and disjunction over their images. On an actual base every successful image fixes the entire matching, so normalization and the fixed-source variable-target tests give exactly the determinant profile for that matching. At any other tuple a genuine solution still has an extension. This proves Theorem 3. $\square$

Theorem 1 has no dependence on the existence of a small orbit of a summand or of a subdiagram. In particular its interval steps need not be restrictions to subsets of arrows. Theorem 3 still uses the projective and residual hypotheses, and for the single-instance conclusion uses the condition on the action on labels. It does not assert an unrestricted reduction for tensor isomorphism with special-linear or special-orthogonal constraints.
