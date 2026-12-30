# Classical tensor actions and the remaining determinant question

Let $k$ be a fixed finite field. All comparisons below use deterministic polynomial-time many-one reductions and explicit three-tensors over $k$. Unitary types require $k=\mathbf F_{s^2}$ with $\bar x=x^s$. Use the natural matrix group, not its projective quotient. Let $O$ denote the full isometry group of a nondegenerate symmetric bilinear form or a nonsingular quadratic form, with the choice specified. For this note $SO$ means precisely determinant one in that group. This convention matters in characteristic two, where a Dickson invariant would give a different problem.

## 1. A comparison theorem

Use one group for each named vector space, choosing independently from
$$
 \mathrm{GL},\quad\mathrm{Sp},\quad O,\quad U,\quad
 \mathrm{GSp},\quad\mathrm{GO},\quad\mathrm{GU}.
$$
Here the last three allow a nonzero multiplier on the indicated form. Multipliers are independent between names. The forms may be part of the input. A fixed family is also allowed provided it gives a constructible hyperbolic part of dimension at least $2r$ in dimension polynomial in $r$ for every required $r$, or, for standard bilinear orthogonal groups, the isotropic embeddings below. Use any partition of three slots into names, with each occurrence natural or dual. Repeated names use the same matrix, with the indicated variance. Include all formats satisfying this convention.

**Theorem.** Every such family is TI-complete. If the list is enlarged by $\mathrm{SL},SO,\mathrm{SU}$, then for every such problem $\mathcal P$ one has
$$
 \mathrm{TI}\ \le_m^p\ \mathcal P\ \le_m^p\ \mathrm{TI}_{\mathrm{SL}}.
$$
The upper endpoint uses three **independent** determinant-one changes. Thus completeness of the entire enlarged list, including all the mixed cases, is equivalent to the single inclusion $\mathrm{TI}_{\mathrm{SL}}\le_m^p\mathrm{TI}$. This joint statement leaves open which individual special cases could have easier proofs.

### Upper reductions

Use a named system of tensors with the input and the forms. Mark pairings with scalar values for isometry groups and values in a separate free line for each similitude group. The matrix on that line is the multiplier. Quadratic forms, including in characteristic two, are recorded as elements of the symmetric square of the dual, with that line as a factor if needed. This uses the polynomial itself, including its square coefficients. The symmetric square is forced by the quotient map from the tensor square. No division by two occurs.

For the Hermitian condition use the symmetric power of degree $s$ of the underlying space. Record successive symmetric multiplications, which are surjective, so the induced matrices are forced. In degree $s$ name the subspace with basis $e_i^s$ via an inclusion map. Its matrix is entrywise $s$-th power by additivity of Frobenius. The Hermitian form is now an ordinary bilinear pairing between the new role and the original one. The construction has polynomial size because the field is fixed.

The resulting system has bounded tensor order. Ordinary system isomorphism reduces to ordinary three-tensor isomorphism. For determinant constraints use the stronger *One three-tensor carrying three arbitrary determinant characters*. Take the determinant of each special role once and fill unused outputs with the trivial character. There are at most three such roles. By that theorem the output transporter triples are exactly the desired image, including the case of an empty set. Thus determinant one on the three output modes is the required joint test. Taking all three characters trivial also gives the ordinary upper reduction when no determinant conditions occur.

### Lower reductions

Start with an ordinary comparison with three independent spaces. Allocate disjoint blocks for the three occurrences, taking a direct sum for each repeated name. In an ordinary block on a primal occurrence lift $g$ by $g$ itself, and for a dual occurrence use $g^{-t}$ on the underlying block, so the action on the dual coordinates is $g$. In special linear type add one spare coordinate per name to correct the determinant.

In a formed block, on two paired isotropic halves take
$$
 M\oplus M^{-t}\quad\text{or}\quad M\oplus\overline M^{-t}
$$
in the bilinear or quadratic case and the Hermitian case, respectively. Choose $M=g$ or $g^{-t}$ as above and place the tensor on the first half or the corresponding dual coordinates. Orthogonal and symplectic lifts have determinant one. In the unitary case the determinant is $\det M/\overline{\det M}$, of norm one. For special unitary groups correct the product on an unused nonsingular line per name by its inverse. The required line is available by taking a slightly larger hyperbolic part and splitting off a nonsingular line there. The same lifts satisfy all the corresponding similitude conditions.

For the standard unitary form a hyperbolic plane is available in each coordinate pair by surjectivity of the norm. For the standard dot product use the construction in [D. Ganz, *Hyperbolic Embeddings for Tensor Isomorphism*, Section 2.4](https://hexagonmath.org/pdf/2612.06535v1#page=11). In odd characteristic choose $a^2+b^2=-1$, possible since the two translates of the square set have sizes summing to more than the field size. The graph of the matrix with rows $(a,b),(-b,a)$ is a totally isotropic plane in dimension four. Pair it with a complementary plane and remove the latter Gram matrix by subtracting half that matrix in the first plane. In characteristic two the vectors $(1,1,0),(0,1,1)$ span a perfect alternating plane in the dot product. These constructions take constant work per block. If the groups have standard matrices, use the corresponding coordinate identification also on dual spaces.

Conversely the support in a slot is the span of all contractions in the other slots. Each ambient comparison carries that support to the target support in the same slot. Both lie in the designated copy of the original space. A restriction between the supports extends to an invertible map between the two original spaces by completing bases. Perform these extensions independently, even for occurrences of the same name. They carry the original tensor correctly because it lies in the tensor product of its supports. This proves hardness, including for zero tensors and tensors of deficient support.

The same argument with an unconstrained general linear block gives completeness for block diagonal groups and stabilizers of flags with a constructible sufficiently large successive quotient. Record the subspaces by inclusions. In a symplectic space, marking a Lagrangian gives the Siegel parabolic, with the same lower reduction on the marked half. For affine groups in homogeneous coordinates mark the distinguished quotient covector, and use the action on its kernel for hardness. No such argument from a single large quotient applies to a complete flag with one-dimensional quotients.

## 2. The determinant left by a unitary double

Write $D_s$ for the ordinary three-mode comparison over $k=\mathbf F_{s^2}$ with all three determinants required to lie in $\mathbf F_s^\times$.

**Proposition.** For independent groups,
$$
 D_s\le_m^p\mathrm{TI}_{\mathrm{SU}}\le_m^p\mathrm{TI}_{\mathrm{SL}}.
$$
If $s$ is even the first reduction is an equivalence. In particular over $\mathbf F_4$ special unitary and special linear TI are equivalent.

**Proof.** Embed each mode as the first half of a Hermitian double, this time with no spare line. An allowed $g$ extends by $g\oplus\bar g^{-t}$, which has determinant one. For the converse take a mode with full support. A unitary comparison preserves the entire first half between endpoints. In the paired basis it is block upper triangular with first diagonal block $g$ and second block $\bar g^{-t}$ by the pairing equation. Its determinant being one means $\det g\in\mathbf F_s^\times$. For a deficient mode extend the support isomorphism to the original space and adjust its determinant to one on an unused coordinate. This exhausts all cases. To pass to standard Hermitian coordinates choose the same change of basis at both ends, preserving determinants by conjugation.

Conversely use the character construction in Section 1 for a unitary comparison with the three original determinants as outputs. Each value lies in the group of order $s+1$ of elements of norm one. Its intersection with $\mathbf F_s^\times$ consists of solutions of $x^2=1$. For even $s$ only one survives, giving a reduction to $D_s$. For odd $s$ this test also allows minus one, so the argument stops short of the converse. Finally $\mathbf F_2^\times$ is trivial, proving the assertion for $\mathbf F_4$.

## 3. Why increasing dimension does not decide the remaining inclusion

There are two separate group conditions. One prescribes the maps **allowed** in comparing two tensors. The other requires a group to lie in the projection of the ordinary **automorphisms of the source**. The projected automorphisms preserve the support in their mode. If a nonzero tensor is padded into one half of a larger space, that support is a nonzero proper invariant subspace. This prevents containment of any irreducible natural group on the enlarged space. In particular it prevents the promised large symplectic action, regardless of the enlarged dimension.

Passing back to support removes the unused coordinates. It also removes the proposed enlargement of the active dimension. The upper bounds for hidden classical projections in the companion notes and the hyperbolic hardness arguments here therefore answer different questions.

For the original comparison of group families see [Chen, Grochow, Qiao, Tang and Zhang, Questions 1.8–1.11](https://arxiv.org/pdf/2306.03135#page=10). Their real orthogonal and complex unitary groups in Question 1.8 are compact. The finite-field conclusions do not supply the hardness direction for either of those compact groups. Over $\mathbf F_2$ the determinant-one condition on invertible matrices is vacuous. In every characteristic two field it is vacuous for the isometry groups with perfect bilinear pairing, by taking determinants of the pairing equation.
