# The universal realization theorem for moving subspaces

Let $`k`$ be algebraically closed of arbitrary characteristic, $`Z=k^n`$ with $`n\ge3`$ and $`S=\mathbb A^b`$. Put $`G_j=\operatorname{Gr}(j,Z)`$, including $`G_0`$ and $`G_n`$. On $`S`$ times the flag of $`i`$-planes inside $`j`$-planes write $`p_i,p_j`$ for the projections to $`S\times G_i,S\times G_j`$. Declare $`X_j\subseteq S\times G_j`$ to be the closed scheme of passing tests. Subspaces are allowed to move with the input. On a commutative $`k`$-algebra $`R`$ they are locally direct summands $`H\subseteq R^n`$ of rank $`j`$ with projective quotient.

**Theorem 22.** The following conditions are necessary and sufficient for the realization below.
```math
 \boxed{\quad
 X_0,X_1,X_2\ \text{are the whole respective spaces},\qquad
 p_j^{-1}X_j\subseteq p_i^{-1}X_i\quad(0\le i\le j\le n).
 \quad}
```
Containment is scheme-theoretic. Equivalently it must hold on all commutative $`k`$-algebra tests, including nonreduced ones.

There is a **single split affine-linear family** $`T(x):Z\to\operatorname{Hom}(W,V)`$ and a **single reference** $`T_0`$ such that for every $`j,R,x,H`$ as above the following are equivalent.

1. $`(x,H)`$ belongs to $`X_j(R)`$.
2. $`T(x)|_H`$ and $`T_0|_H`$ are strictly equivalent over $`R`$, by invertible changes on the two matrix spaces alone.
3. They are fully equivalent over $`R`$, allowing in addition an arbitrary automorphism of the observed projective module $`H`$.

Every individual nonzero direction is onto over fields, every stack has maximal rank on **every** subspace at **every** input, and every independent pencil of either system is in the same open orbit. One can take $`\dim W : \dim V=5:3`$. All stack maps on moving direct summands have the corresponding locally split ranks. In addition, for each fixed field-valued $`H`$, the inverse image ideal of the reduced full reference orbit closure is exactly the ideal of the scheme fiber $`X_j|_H`$.

This classifies the **existence of relative isomorphisms** for closed passing schemes on all test rings. It does not prescribe the space of isomorphisms. The last assertion concerns orbit closures for fixed $`H`$. No identification of a closure in the total space with the family of its individual fiber closures is needed.

## Necessity

Strict changes restrict to every smaller subspace, over every ring. This gives the flag inclusion. The common pencil and line requirements force the low-dimensional conditions on geometric points, and the ambient parameter spaces there are reduced. The empty observation is unrestricted. Necessity uses that passing admits strict changes, even when the allowed equivalence test also permits full mixing.

## A space of relations indexed by one Grassmannian

For $`3\le d\le n`$ use the Plücker embedding of $`G_d`$ in the projective space of lines of $`L=\bigwedge^d Z`$. Choose homogeneous equations for $`X_d`$ in this embedding, with polynomial coefficients in $`x`$, all of one positive degree $`m`$. One can multiply generators of smaller degree by all complementary monomials. The equations still generate the same ideal sheaf, since on every chart one projective coordinate is a unit. Only their restrictions to the Grassmannian matter.

Use the natural injection
```math
 j_m : \Gamma^m L\hookrightarrow Z\otimes P,\qquad
 P=\bigwedge^{d-1}Z\otimes\Gamma^{m-1} L .
```
Here $`\Gamma^m L`$ is the dual of the symmetric power of the dual space, the permutation invariants in $`L^{\otimes m}`$. Separate the first slot and then separate each vector in its exterior factor with alternating signs. In a coordinate basis these operations are injective and require no division. Define
```math
 C_d(Z)=\operatorname{span}_k
 \big\{j_m((z_1\wedge\cdots\wedge z_d)^{\otimes m}): z_i\in Z\big\}.
```
Use the span of **decomposable powers**. Using the entire divided power space instead can impose extra equations on larger planes.

For every subspace $`H`$ we have
```math
 C_d(Z)\cap(H\otimes P)=C_d(H)
```
using the corresponding inclusions. Indeed a member of the intersection has its first exterior factor in $`\bigwedge^d H`$, as seen by separating any outside basis index. Symmetry then places every exterior factor there. Apply a retraction $`Z\to H`$ to all the slots: it fixes this tensor and sends each decomposable power to another such power. The converse is immediate. In particular the intersection is zero for $`\dim H<d`$.

This is a split subbundle statement in the universal Grassmannian charts and survives every base change. To check this detail, the coefficients of the vector polynomial in the $`z_i`$ defining the span belong to the span by interpolation over the infinite field. Conversely its values lie in the span of its coefficients. Hence the construction is preserved by arbitrary matrices after scalar extension. On a chart choose an invertible matrix carrying a standard coordinate subspace to the tautological subspace. All spaces and the preceding intersection are transported by this matrix from the fixed split calculation. This also treats the projection of $`H\otimes P`$ to $`(Z\otimes P)/C_d(Z)`$, whose image is a subbundle with locally free quotient.

## A relative rank test with the correct direction of implication

Use a linear map
```math
 Q_d(x): Z\otimes P\longrightarrow (Z\otimes P)/C_d(Z)\ \oplus\ k^{r_d}
```
whose first component is the quotient. The remaining components are the degree-$`m`$ equations on $`C_d(Z)`$ extended by a fixed linear splitting to $`Z\otimes P`$. Set those components to zero in the reference $`Q_{d,0}`$. These are coefficient systems viewed through their combined maps. On $`H\otimes P`$ the quotient has kernel $`C_d(H)`$. Eliminate its unit pivots. The remaining column matrix is the list of functionals restricted to $`C_d(H)`$.

Write $`J_{dj}`$ for the ideal sheaf of the entries of this remaining matrix on $`S\times G_j`$. It is zero for $`j<d`$. At $`j=d`$ it is precisely the ideal of $`X_d`$, since the kernel line is generated in each basis chart by the power of the wedge of that basis. For $`j>d`$ the flag hypothesis implies
```math
 J_{dj}\subseteq\mathcal I(X_j).
```
To see this over the scheme $`X_j`$ take a local frame of the observed $`j`$-space. Every constant $`d`$-plane in the frame gives a section of the flag bundle there, on which the equations vanish by the hypothesis. The decomposable powers of these constant planes span the entire relation module in that frame. This proves the inclusion even with nilpotents. Equivalently $`J_{dj}`$ tests whether every $`d`$-plane in $`H`$ passes.

Take the direct sum over $`d`$. At every $`j`$ the sum of the resulting ideals is exactly $`\mathcal I(X_j)`$ by its own $`d=j`$ term and the flag inclusions. The rank of the reference combined map is constant on $`G_j`$. Locally the first minors beyond this rank generate precisely the sum just described: the elementary reduction is an identity block and the remaining equation matrices. Thus over every ring, equivalence of the combined maps forces these equations, even with coefficient mixing. Conversely if they vanish, the appended rows annihilate the kernel of the quotient. They factor through its image and extend to the whole output of the quotient since this image is a direct summand over an affine test. A single target shear kills them. This is strict tensor equivalence, not just an arbitrary change on the combined domain.

## Linearizing in the parameters

For each label make copies of $`Z\otimes P`$ indexed by the needed parameter monomials and their predecessors down to zero. Use $`v_0`$ for the original input vector. Add to the output, for each nonzero index $`\beta`$, the full block
```math
 v_\beta-x_i v_{\beta-e_i}
```
for one chosen predecessor. Replace each terminal occurrence of $`x^\beta`$ acting on $`v_0`$ by the corresponding functional applied to $`v_\beta`$. Retain the quotient on $`v_0`$. These are affine-linear coefficient matrices. Use unused first-degree copies if needed for a split parameter embedding. In the fixed reference keep only $`v_\beta`$ in the added output blocks and zero the terminal equations.

The substitution $`v_\beta\mapsto v_\beta-x_i v_{\beta-e_i}`$ is unit triangular in predecessor order. It acts by the same matrix on the copy index for every coefficient direction, so is a strict change of the matrix source. After inversion, the terminal dependence on the extra output vectors can be subtracted by a target shear. This restores the polynomial system plus the fixed extra identity inclusions. On restriction to $`H`$ each extra block is the split inclusion $`H\otimes P\to Z\otimes P`$. It shifts the pivot count without changing the remaining ideal. Consequently the linearized pair $`Q(x),Q_0`$ has the same exact test. Include an identically zero equation for an empty list so that the inner target has positive dimension.

## Maximal ranks without altering the test

Apply [Theorem 3](Envelope.md) to $`Q(x)`$ and $`Q_0`$, then transpose. This preserves a split affine left inverse and all strict changes. We detail why the implication back from full equivalence works for **moving** $`H`$ over any affine test. On each Grassmannian the two stable auxiliary restrictions have zero cross Hom and scalar endomorphisms with constant ranks of the corresponding linear systems, and the off-diagonal map of [Lemma 2](Auxiliary.md) is injective with locally free cokernel after quotient by splitting changes. These are split chart assertions by minors since they hold at every geometric point of the reduced Grassmannian. They survive arbitrary pullback.

The first block of an isomorphism is preserved over the test ring: the component to the second quotient is an intertwiner of stable factors of unequal dimensions, with one coefficient change allowed, and the relevant Hom system has full column rank in each geometric fiber. For the first diagonal block the relative stabilizer over the Grassmannian equals the subgroup of compensated scalars and multiplicity changes. Indeed this subgroup is closed and flat over the base, and equality of the group schemes holds in every geometric fiber by Theorem 3. In the exact sequence of the ideal of the subgroup, flatness of the quotient sheaf gives injectivity of the ideal after tensoring with each residue field. Thus the ideal vanishes by Nakayama. It follows that the coefficient change is scalar locally. The strict Hom calculation of Theorem 3 now recovers a strict isomorphism of the inner systems locally, forcing all the equations. Conversely the inner strict equivalence already constructed over the affine test lifts globally. The low-dimensional observations also admit that global lift since all the inner kernels there are zero.

For a fixed $`H`$ the first minors beyond the reference rank vanish on the strict reference orbit closure of $`Q_0|_H`$. Their pullback generates the ideal of $`X_j|_H`$. The reverse ideal inclusion follows from the strict shear over the universal solution algebra. Theorem 3 carries this equality to the full output closure, and the cases of dimensions at most two are immediate. This proves the theorem.

### Consequences

* For a **single fixed pair** of matrix spaces the sets of directions on which they become equivalent may be prescribed as any closed incidence-decreasing diagram unrestricted through planes, with the specified scheme structures. Take $`b=0`$. Above the ground field this includes tests on infinitesimal motions of the observed subspace.
* For one prescribed dimension $`d\ge3`$ any closed subscheme of $`S\times G_d`$ can be the exact coincidence scheme. Take the entire lower layers and empty higher layers.
* With one common coefficient space, all restrictions on every independent pair look alike. All larger stacks are injective. Neither ranks of individual matrices nor ranks of any stacks distinguish the pair. The isomorphism condition still detects precisely the prescribed equations.
* The construction concerns closed passing functors. Equivalence tests in general may be only locally closed or constructible. Closedness is part of this classification's scope.
