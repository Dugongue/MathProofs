# Symmetric powers of Enriques and bielliptic surfaces

Let $S$ be an Enriques surface and $T$ a bielliptic surface over $\mathbb C$. Then all the classes
$$
 [\operatorname{Sym}^m S],\quad [\operatorname{Sym}^m T]
 \qquad(m\ge1)
$$
are jointly algebraically independent over $\mathbb Z$ in the Grothendieck ring of varieties modulo the class $\mathbb L$ of the affine line. Either family may be used alone. The assertion also holds for smooth projective surfaces birational to the indicated ones. It applies in particular to the two types of minimal smooth projective surfaces of Kodaira dimension zero with no nonzero holomorphic two-form.

The idea is to measure holomorphic forms simultaneously on all finite étale covers. The covers needed to attain the maximum will come from one cyclic cover of each original surface.

## 1. Forms on finite covers

For a connected smooth projective complex variety $Y$ put
$$
 P_Y(t)=\sum_p h^0(Y,\Omega_Y^p)t^p.
$$
Consider the collection of polynomials $P_V$ for all connected finite étale covers $V\to Y$, ordered coefficient by coefficient. When one member dominates all the others write it as $M_Y(t)$. We only use this notation when such a member exists.

This collection is invariant under stable birational equivalence. Indeed a birational map between smooth projective varieties is regular outside codimension at least two by properness. Pull back a connected finite étale cover there, then normalize in the resulting function field. The extension is finite étale by [purity of the branch locus](https://stacks.math.columbia.edu/tag/0BJE). It is connected because the map identifies the function fields. The resulting covers are birational, so their holomorphic forms agree by pullback and extension across codimension two on smooth varieties. Apply the argument also to the inverse. Multiplication by a projective space preserves the collection since projective space is simply connected and has no positive-degree holomorphic forms. Here we use the correspondence of finite étale covers with finite topological covers over the complex numbers.

If $M_Y$ and $M_Z$ exist then
$$
 M_{Y\times Z}=M_Y M_Z.
$$
Indeed a connected finite cover of the product is dominated by a product of connected finite covers. A finite-index subgroup of the direct product of the two fundamental groups contains the product of its intersections with the two factors, each of finite index in its factor. Pullback of forms is injective and the polynomial for a product is the product of the polynomials by the decomposition of exterior powers and Künneth. The product of the two maximizing covers attains the bound.

## 2. Two facts about forms and finite quotients

Let $U$ be connected smooth projective and let a finite group $J$ act faithfully on it. For any smooth projective model $W$ of $U/J$ there are natural identifications
$$
 H^0(W,\Omega_W^p)=H^0(U,\Omega_U^p)^J.
$$
Pullback along the rational map gives the inclusion into the invariant forms. Conversely an invariant form descends over the function fields by separability and Galois descent. To check regularity, normalize $W$ in $\mathbb C(U)$. This normalization is birational to $U$, so the upstairs form is regular at its codimension-one points by properness of $U$. A pole downstairs cannot disappear under a finite pullback in characteristic zero. For detail, at a prime divisor complete a uniformizer $x$ to differential coordinates using lifts of a separating transcendence basis of the residue field. Above it write $x=a y^e$ with $a$ a unit. The same residue coordinates work upstairs by separability. If a coefficient involving $dx$ has a pole of order $q>0$, its corresponding coefficient involving $dy$ has valuation $e-1-eq<0$, since the $dy$ coefficient of $dx$ has valuation $e-1$. Once the $dx$ coefficients are regular their contributions are regular and any remaining pole in the residue directions persists. Thus the descended form is regular in codimension one and hence everywhere.

We will also use the following fixed point observation. Let $f:U\dashrightarrow V$ be a rational map, with $V\to Y$ finite étale between projective varieties. If a finite-order automorphism $g$ of $U$ has a fixed point and the composite to $Y$ is $g$-invariant, then $f\circ g=f$.

Here is a proof allowing indeterminacy at the fixed point. Take regular parameters $z_1,\ldots,z_d$ at that point on which $g^*$ acts diagonally, obtained by lifting an eigenbasis of the cotangent space and averaging with the characters of the cyclic group. For a primitive root $\zeta$ of order equal to that of $g$, write the eigenvalues as $\zeta^{a_j}$ with $a_j>0$. Use the formal arc
$$
 z_j\longmapsto c_j u^{a_j}
 \quad\text{in }\mathbb C(c_1,\ldots,c_d)[[u]]
$$
with algebraically independent $c_j$. Its generic point maps to the generic point of $U$, since substitution is injective on the completed regular local ring by considering the terms of smallest weighted degree. The action of $g$ on the arc amounts to replacing $u$ by $\zeta u$. By properness the two maps to $V$ extend over the arc and agree at the closed point. They lie over the same map to $Y$, so they agree on the entire arc since the diagonal of a finite étale map is open and closed. The generic point gives the desired equality.

## 3. The maximizing cover

Write $D$ for either minimal surface. Its cyclic canonical cover $A\to D$ has group $C$, with $A$ a K3 surface for an Enriques surface and an abelian surface for a bielliptic surface. See [Sosna, §§2–4](https://arxiv.org/pdf/1101.1044). Put
$$
 J=C^m\rtimes\mathfrak S_m,\qquad
 K=\ker\left(J\longrightarrow C,\quad
        (c_1,\ldots,c_m,\sigma)\longmapsto\prod_i c_i\right).
$$
The product is a homomorphism since $C$ is abelian. We have $A^m/J=\operatorname{Sym}^m D$. Take a smooth projective resolution $Y$ of this symmetric power which is an isomorphism over cycles of distinct points.

The map $A^m/K\to A^m/J$ is a connected finite étale cover with group $C$. Indeed if an element of $J$ fixes a tuple, multiplying around each permutation cycle gives the identity in $C$ since $C$ acts freely on $A$. Thus every stabilizer lies in $K$, so the residual action is free. Pullback to $Y$ gives a connected finite étale cover $V_0$, connected because its generic algebra is a field. By §2 its polynomial records the dimensions of the $K$-invariant forms on $A^m$.

We show that this cover attains the maximum. Let $V\to Y$ be any connected finite étale cover. Pull it back to the open of $A^m$ lying above distinct points of $D$, and choose a connected component. The complement has codimension at least two since it is a finite union of pairwise coincidence loci up to deck transformations. By purity the component extends to a connected finite étale cover
$$
 \pi:U\to A^m
$$
with a dominant rational map $f:U\dashrightarrow V$ over the symmetric power. Dominance follows since the component is finite surjective over the open of $A^m$ and $V$ is irreducible of the same dimension.

For a K3 surface $A$, simple connectivity makes $\pi$ an isomorphism. For an abelian surface $A$, the map $\pi$ is an isogeny after choosing origins, by the description of a connected finite cover of a complex torus by a finite-index sublattice. In either case pullback identifies all holomorphic forms on $A^m$ with those on $U$. In the abelian case this follows because they are exterior products of translation-invariant one-forms.

Take any $g\in J$ fixing a point of $A^m$. In the abelian case the chosen isogeny need not permit a lift of $g$. Replace $U$ for this argument by a further dominating cover $A^m\to U$ for which the composite to $A^m$ is multiplication by a positive integer $N$. Such a cover exists since the finite-index sublattice contains $N$ times the original lattice. This replacement still identifies all spaces of forms by pullback. The automorphism $g$ is affine on the torus. Its linear part acts on the lattice and preserves the sublattice obtained by multiplication by $N$. Thus $g$ lifts to the new cover fixing a chosen point above its fixed point, by using those two points as origins. Its lift has finite order since its power over the identity fixing a point is trivial. In the K3 case take $g$ itself.

The composite to $Y$ is invariant under this lift as a rational map. By the fixed point observation in §2 the map to $V$ is also invariant. Pullback of forms from $V$ is injective by dominance and separability. Under the identification with forms on $A^m$, its image is therefore fixed by $g$.

Finally $K$ is generated by elements with fixed points. Pure permutations fix the diagonal. A transposition with entries $c,c^{-1}$ on its two letters and identity elsewhere has fixed points as well. Multiplying by the pure transposition gives a paired deck transformation, and these generate the kernel of the product on $C^m$. The assertion includes $m=1$ with trivial $K$. We obtain
$$
 M_Y(t)=P_{V_0}(t)=\sum_p\dim H^0(A^m,\Omega_{A^m}^p)^K\,t^p .
$$

## 4. The two polynomials

For the Enriques case a basis on the K3 product is given by products of the nowhere vanishing two-forms on subsets of the factors. The involution acts by minus one on each selected form since the quotient has no holomorphic two-form. Paired involutions force a surviving subset to be empty or full. Both products are permutation invariant because the degrees are even. Thus
$$
 M_{Y_{S,m}}(t)=1+t^{2m}.
$$

For the bielliptic case the one-forms on $A$ have a basis $u,v$ with $u$ invariant and $v$ of nontrivial character. Indeed the irregularity of $T$ is one and the canonical cover is abelian of dimension two. On the product use the exterior algebra on $u_i,v_i$. Invariance under paired deck transformations forces either none or all of the $v_i$ to occur. Without the $v_i$ the invariant exterior powers of the permutation representation on the $u_i$ are one-dimensional in degrees zero and one and vanish otherwise. A transposition of two selected letters rules out each monomial with at least two selected letters. With all the $v_i$ the permutation of those letters contributes the sign character. The exterior power of the $u_i$ must therefore contribute sign, which occurs once each in degrees $m-1$ and $m$ by exterior duality against the top exterior power. Hence
$$
 M_{Y_{T,m}}(t)=(1+t)(1+t^{2m-1}).
$$
For $m=1$ this gives $(1+t)^2$ with two independent one-forms, as required.

## 5. Independence

The polynomials $1+t^j$ for $j\ge1$ are multiplicatively independent. In a finite relation with integer exponents, cancel common factors and compare the first degree where an exponent differs. Therefore the even exponents recover all Enriques multiplicities in any product. The odd exponents greater than one recover the bielliptic multiplicities for $m\ge2$. Subtract their contributions from the exponent at one and divide by two to obtain the remaining multiplicity for $m=1$. By §1 all distinct monomials in the smooth models are thus stably birationally distinct.

By [Shein, Theorem 1.4](https://arxiv.org/pdf/2508.15065), each symmetric power of a smooth surface has the same class as its smooth projective resolution modulo $\mathbb L$. Birational replacement of the original surface preserves the birational class of every symmetric power by restricting to a shared dense open. Applying the [stable birational measure of Larsen and Lunts](https://arxiv.org/abs/math/0110255) separates the monomials as distinct basis elements and proves algebraic independence. The conclusion descends to any subfield of $\mathbb C$ over which the surfaces are defined, since a polynomial relation would persist after extension of scalars.
