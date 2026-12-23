# 1. Which groups admit the subspace construction?

We use ordinary tensor isomorphism (TI) for the orbit problem of three independent general-linear groups on a rectangular three-tensor. Subscripts specify the allowed mode groups. Complexity statements use dense coordinates, fixed signatures, and exact field arithmetic with explicitly available constants. For fixed finite fields the constructions have polynomial bit cost. A comparison of two objects is by an invertible map in each named space, acting by inverse transpose on dual slots.

## 1.1 A sufficient condition and its applications

**Proposition 1.1.** Suppose each input mode $V_i$ is embedded by $j_i$ as a subspace of $W_i$ on which every element of $\mathrm{GL}(V_i)$ extends to an element of $H_i\le\mathrm{GL}(W_i)$. For independent mode groups the map $\bigotimes j_i$ preserves and reflects orbit equivalence. It works simultaneously on any finite list of pure tensors sharing named spaces, allowing repeated names, when embeddings agree at repeated names.

Indeed forward transport is immediate. In each slot take the column space of the flattening into that slot and sum these spaces for each name over all occurrences. An ambient transporter restricts to an isomorphism between the embedded sums for that name by covariance. Extend this isomorphism between the original sums to an invertible map on the original full space by completing bases. Since each tensor lies in the product of its slot supports, these extensions still take each source to its target. No full-rank hypothesis is needed.

This is a linear reduction for polynomial-size, efficiently supplied embeddings. For the upper reduction suppose the allowed group is exactly the simultaneous stabilizer of a fixed list of labelled bilinear forms, subspaces and operators. Include the forms as tensors in two dual slots and the operators as tensors with one primal and one dual slot. For each distinguished subspace include an injection from a fresh space of its dimension, with unrestricted change of basis there. A change of basis extends to these injections precisely when it preserves the subspaces. This is a fixed tensor system of order at most three. Apply the tensor-system theorem of Futorny, Grochow and Sergeichuk as formulated in [Chen, Grochow, Qiao, Tang and Zhang, Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4). Its fixed-system size bound is important. Arbitrarily growing numbers of labels do not follow from this citation alone.

**Consequences.**

* Take $W=V\oplus V^*$ with the alternating pairing $\beta(v)-\alpha(w)$ on $(v,\alpha),(w,\beta)$. Every $g$ lifts to $\operatorname{diag}(g,g^{-T})$. Thus $\mathsf{TI}=\mathsf{TI}_{\mathrm{Sp}}$ over every field, with literal doubling in the lower reduction. The upper direction is already in [Chen et al., Theorem 1.4](https://arxiv.org/html/2306.03135v2). This answers the symplectic part of their Question 1.8.
* The same lift works for the full isometry group of a bilinear form with matrix $\left(\begin{smallmatrix}0&I\\\lambda I&0\end{smallmatrix}\right)\oplus C$ with any further bilinear block, acting identically on that block. Neither invertibility nor symmetry of the form is needed. More generally take an orthogonal summand $D\otimes C$ where $D$ has $n$ explicit hyperbolic pairs and $C$ is an arbitrary form on a nonzero space. Lift on the hyperbolic pairs and tensor with the identity. Embed the primal half tensored with a fixed nonzero vector. These give families for Question 1.11 whenever the format and coefficients meet the size conventions.
* In a real signature $(p,q)$ the vectors $e_i+f_i,(e_i-f_i)/2$ give $\min(p,q)$ hyperbolic pairs. Thus any efficiently indexed family attaining width at least $n$ at polynomial cost suffices, for example $(n+c,n)$ with fixed $c\ge0$.
* For the standard dot product over a fixed odd finite field choose $a^2+b^2=-1$. The two sets of squares and of minus one minus squares each have size $(q+1)/2$ and intersect. The columns of $\left(\begin{smallmatrix}a&b\\b&-a\end{smallmatrix}\right)$ have Gram matrix $-I$. Its graph in dimension four is totally isotropic of dimension two, giving a hyperbolic block by choosing dual partners and subtracting half their Gram matrix in the first half. Repeat as needed. In characteristic two, the plane of coordinate sum zero in the standard dot product in dimension three is nonsingular alternating, with paired basis $(1,1,0),(0,1,1)$. Repeat these planes and fix their orthogonal complements. Thus standard bilinear orthogonal TI is TI-complete over every fixed finite field. In characteristic two this convention differs from preserving a quadratic form.
* For the stabilizer of the first $n$ coordinates in dimension $2n$, use $\operatorname{diag}(g,I)$. This gives the same equality for the balanced maximal parabolics. Additional invariant data are allowed when the extensions preserve them.
* For mixed slots the block lift and [Theorem 2.1](Transport.md) apply. Identifying a symplectic space with its dual by the form is equivariant. The five signatures $UVW,UUV,UU^*V,UUU^*,UUU$ (juxtaposition denotes tensor product) therefore give TI-complete symplectic problems. Here is a direct lower reduction. For each repeated name take the direct sum of the ordinary spaces assigned to its positions and then the hyperbolic double of that sum. Place the three slots in their separate primal summands, using the equivariant identification for a requested dual slot. Independent maps lift by their direct sum. Conversely, in each position the actual support must map to the target support in that same position. Restriction and independent extension on the three original spaces suffice as in Proposition 1.1. The upper reduction uses the fixed system of alternating forms and the specified tensor. For each fixed higher order, replace successive tensor products by fresh named spaces with their canonical multiplication isomorphisms recorded as three-tensors. These force precisely the tensor-product action. For hardness from order three with independent symplectic modes, append nonzero vectors in extra planes. Equality of decomposable products in the added slots introduces at most a nonzero scalar on the original tensor. Start with a primal padded tensor, where this scalar is absorbed by a hyperbolic lift in one mode. Zero is preserved separately.

The next result decides the scope of the subspace method itself, including simultaneous constraints.

## 1.2 A converse via the radical

Let $k$ have characteristic different from two. Let $H$ preserve labelled bilinear forms $B$ and subspaces on a finite-dimensional $W$ and commute with labelled endomorphisms. Define $A\subset\operatorname{End}(W)\times\operatorname{End}(W)^{\rm op}$ by the linear conditions that both coordinates preserve all subspaces, commute with all operators and satisfy, for every form,

$$
 B(Xu,v)=B(u,Yv),\qquad B(Yu,v)=B(u,Xv).
$$

This is a unital algebra with involution $*$ interchanging $X,Y$. Its unitary elements are precisely $(h,h^{-1})$ for $h\in H$. Denote its Jacobson radical by $J$. Let $D_n=M_n(k)\times M_n(k)^{\rm op}$ have the exchange involution.

**Theorem 1.2.** For $n\ge3$ the following are equivalent.

1. There is an $n$-plane on which every invertible map extends individually to $H$.
2. $D_n$ embeds as an algebra with involution in $A/J$, without a unital requirement.
3. On some $n$-plane the extensions can be chosen by one algebraic homomorphism $\mathrm{GL}_n\to H$ with an invariant complementary subspace.

The plane in the third assertion need not be the plane in the first. The criterion makes no algorithmic assumption on finding a radical decomposition.

**Lifting lemma.** A homomorphism with involution from $D_n$ through a quotient by a nilpotent involution-stable ideal lifts. First adjoin a direct scalar factor to the source and send its identity to the complementary idempotent, making the map unital. Lift modulo successive powers, each step having square-zero kernel $M$. Choose a unital linear lift $s$ and average it with $x\mapsto s(x^*)^*$. The defect $f(x,y)=s(x)s(y)-s(xy)$ is in $M$, a bimodule via $s$ since $M^2=0$. Associativity gives

$$
xf(y,z)-f(xy,z)+f(x,yz)-f(x,y)z=0.
$$

Use the separability element $\sum u\otimes v$, the sum of $\sum_i E_{i1}\otimes E_{1i}$ over matrix factors in ordinary matrix coordinates and the scalar idempotent tensored with itself. Use transpose to put the opposite factor in ordinary coordinates. Thus $\sum uv=1$ and $\sum xu\otimes v=\sum u\otimes vx$. Substitution gives, for $h(x)=\sum u f(v,x)$,

$$
xh(y)-h(xy)+h(x)y=f(x,y),\qquad h(1)=0.
$$

Average $h$ with $x\mapsto h(x^*)^*$, which solves the same identity by $f(x,y)^*=f(y^*,x^*)$. Now $s-h$ is the desired lift. Restrict back to $D_n$.

**Proof of the criterion.** Assume (1). Inside $A$ take the span $C$ of the unitary pairs from the stabilizer of the plane. It is closed under multiplication and involution. Restriction to both coordinates gives a subalgebra of $D_n$ projecting onto both factors. Indeed invertible matrices span the full matrix algebra by transvections and diagonal changes. By simplicity this subalgebra is either the product or the graph of an isomorphism between factors. In the graph case, composing with transpose gives an automorphism of the matrix algebra, hence conjugation by a fixed invertible matrix. This would intertwine every $g$ with $g^{-T}$. But an invariant bilinear form $b$ for all invertible matrices must vanish. Apply $e_j\mapsto e_j+e_i$ to $b(e_j,e_l)$ with $j$ different from both $i,l$ to see $b(e_i,e_l)=0$.

Thus restriction is onto $D_n$. The radical of $C$ maps to zero. In the semisimple quotient the surviving two factors form an involution-stable direct summand isomorphic to $D_n$, since the complementary ideal to the kernel is unique. Lift by the lemma to $C$. Its image remains injective in $A/J$ since its intersection with $J$ is a nilpotent ideal in a semisimple algebra. This proves (2).

Lift (2) to a map $\iota:D_n\to A$ by the lemma. Put $e=\iota(1)$. The elements $1-e+\iota(g,g^{-1})$ form a unitary representation. The first projection of $\iota$ sees at least one factor since the involution exchanges the coordinates. If needed precompose by $(X,Y)\mapsto(Y^T,X^T)$. For the visible first matrix factor take $0\ne w\in E_{11}W$ with matrix units acting by this projection. The vectors $E_{i1}w$ give the natural $n$-plane. Complete $w$ to a basis of $E_{11}W$ and use the other copies, the second idempotent and the complementary idempotent to get an invariant complement. This proves (3), which implies (1).

**Split quotient formula.** Suppose $A/J$ is a product of full matrix algebras over $k$. Assign to an exchanged pair of size $m$ the number $m$. Assign to a fixed factor the Witt index of its defining form. The maximum of these numbers is at least $n$ exactly when Theorem 1.2 applies. Indeed a nonzero projection into an involution orbit is injective by simplicity with involution. In an exchanged pair, matrix units require at least $n$ dimensions and matched corners suffice. In a fixed factor the involution is adjoint to a symmetric or alternating form, since composing it with transpose is inner and squaring forces the defining matrix to equal plus or minus its transpose. The image $e$ of the first central idempotent satisfies $e^*e=0$, so its image is a totally isotropic space of dimension at least $n$. Conversely take $n$ hyperbolic pairs, let $X,Y^T$ act on the opposite halves and use zero on the complement. This embeds $D_n$. Thus several small blocks cannot be counted by adding their dimensions.
