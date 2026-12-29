# Hidden sums over finite fields with arbitrary cubic parts

Fix $K=\mathbf F_q$. Consider the [alternating-corner blocks](../DeterminantCharacterReductions/Wedge-v2.md)
$$
 T(L)=\Gamma_1+\Gamma_2+\Gamma_3+L
 \quad\text{on}\quad U\oplus(\Lambda^2 U)^*
$$
in each slot, where $\dim U=n\ge4$. Write $b=n(n-1)/2$ and $D=n+b$. Allow arbitrary $L\in U^{\otimes3}$.

**Theorem.** Suppose $q-1$ divides $n-2$. Given two raw arrays which over an algebraic closure are direct sums of these blocks of the same parameter $n$, prescribed determinant comparison reduces deterministically in polynomial time to a single ordinary three-tensor comparison over $K$. Both the number of blocks and $n$ may grow. The summands need not be defined individually over $K$ and the cubic parts are unrestricted.

We use two ingredients. Derivations of the centroid separate its semisimple and nilpotent parts by linear algebra. A matching argument sums norm contributions while retaining the permutation sign, even though the relevant classes of blocks need only be represented by ordinary isomorphism tests.

## 1. Intrinsic frames

Use the centroid $C$ defined by equality of the three individual slot actions on the tensor. By [the calculation for one block and direct sums](../DeterminantCharacterReductions/Wedge-v2.md), after extending scalars this is the product of algebras
$$
 \overline K\oplus J_i,\qquad J_i^2=0,\qquad \dim J_i=\binom n3 .
$$
Compute the space of $K$-derivations of $C$. Let $J$ be the sum of their images and $E$ the intersection of their kernels. These constructions commute with scalar extension, being given by linear equations, images and kernels. Derivations kill idempotents, by differentiating $e^2=e$ and using that $1-2e$ is a unit. On each displayed factor a derivation maps $J_i$ to itself. Indeed the scalar component $\alpha$ on $J_i$ would satisfy
$$
 \alpha(x)y+\alpha(y)x=0
$$
for independent $x,y$, forcing it to vanish. Every endomorphism of $J_i$ is allowed. Thus $J$ is precisely the square-zero part, $E$ is a finite étale algebra and $C=E\oplus J$. In each slot the sum of the images of $J$ is the sum of all the hidden $U$ spaces, by the description of the individual alternating shears. Everything here is natural under transport.

All modes are free over $E$ and the tensor can be read in the tensor product over $E$. Indeed after splitting, the quotient to this tensor product keeps exactly the components in which all three factors lie over the same primitive idempotent. The original tensor is supported on these components by the centroid equations. Hence comparison over $K$ is equivalent to semilinear comparison over an isomorphism of the two algebras $E,E'$.

Split $E$ into field factors by finding the kernel of $x\mapsto x^q-x$. This is a split algebra of tuples in $K$, so simultaneous eigenspaces of its multiplication operators isolate the factors, using just field enumeration in $K$ and linear algebra. Use one field model $H_r$ among the factors of each degree $r$ occurring on either side. To identify another field of the same degree with it, split the tensor product of the two fields by the same procedure and take any field component. Both embeddings into that component are isomorphisms, by the decomposition of the tensor product of two copies of $\mathbf F_{q^r}$ into $r$ copies. This needs no enumeration in the extension fields.

Over each field component, use the frame procedure of [Section 2 of the block calculation](../DeterminantCharacterReductions/Wedge-v2.md). The solution space identifying two subspaces so the alternating image has the stated form is one-dimensional and every nonzero solution is invertible. Both assertions hold after extension, hence over the given field. This justifies the procedure even with the geometric promise. We obtain one cubic $F_x$ per field component $x$, in $n$ variables over $H_r$. Use any one ordered $K$-basis of each model $H_r$ consistently and expand the frames in order of degree, component and then block coordinate. With the resulting change matrices $C_i,C'_i$ and requested determinants $t_i$ put $\tau_i=t_i\det C_i/\det C'_i$.

## 2. Labeled block comparisons

Use the abelian group $A=\{\pm1\}\times K^\times$ with a formal sign in the first position. For components $x,y$ of the same degree $r$ on either side allow a label
$$
 \left((-1)^{(r-1)u},N_{H_r/K}(p)\right)
 \tag{1}
$$
if for some $0\le u<r$, $p\in H_r^\times$ and $B\in GL_n(H_r)$ we have
$$
 p\,(\operatorname{Sym}^3 B) \operatorname{Fr}^u(F_x)=F_y,\qquad
 \operatorname{Fr}(z)=z^q .
 \tag{2}
$$
The first sign records the determinant of $\operatorname{Fr}^u$ on the field, since after splitting the field algebra Frobenius permutes $r$ coordinates cyclically. The permitted labels contain identity for self-comparisons and are closed under composition and inverse with multiplication in $A$. Indeed the norm is unchanged by Frobenius.

For a bijection $\sigma$ of the component lists respecting degree, with a chosen allowed label at each match, multiply the labels and include a further factor
$$
 \left(\prod_r \operatorname{sgn}(\sigma_r)^r,\ 1\right)
$$
from permuting the components in each degree. Call the result $(\epsilon,P)$. Its first coordinate is the determinant of the isomorphism of $E$ in the expanded bases, interpreted in $K$ when used in equations. Its second coordinate is the norm of the tuple of multipliers $p$.

The exact remaining requirement is the existence of nonzero $\Lambda_i\in K$ with
$$
 P=\prod_i\Lambda_i,\qquad
 \tau_i=\epsilon^D\Lambda_i^D P^{-b}\quad(i=1,2,3).
 \tag{3}
$$
Indeed on a component the diagonal maps have restrictions $\lambda_i B$ on the centers and $(\lambda_i/p)\Lambda^2(B^{-t})$ on the quotients, after the field map. They have combined determinant in that slot $\lambda_i^D p^{-b}(\det B)^{2-n}$ over the field component. Taking the norm kills the last factor by the hypothesis on $n$. The field and component actions contribute $\epsilon^D$ globally, and $\Lambda_i$ is the total norm of the tuple of $\lambda_i$. Conversely lift the first two $\Lambda_i$ arbitrarily by norm surjectivity of finite fields, then use $\lambda_3=p/(\lambda_1\lambda_2)$ componentwise. The norms agree by (3). The shears realizing the full tensor comparison exist by (2) and the alternating-corner calculation. This handles every nonempty list of components. Empty lists or unequal counts per degree can be handled directly.

Each individual permitted-label predicate can be given by ordinary comparisons over $K$. For each $u$ use the known Frobenius twist on the source and impose (2) with $H_r$-linear maps by recording scalar multiplication in the chosen model. The action on $H_r$ itself can be fixed by a marked basis. Symmetric powers use their ordinary product maps over the field. The multiplier $p$ acts on a copy of the free rank-one $H_r$-module. For its norm, link copies of this module by the fixed $K$-linear Frobenius map to force multipliers $p,p^q,\ldots,p^{q^{r-1}}$, then multiply them on successive free rank-one modules. A marked vector at the end prescribes the product. This uses $O(r)$ steps for the norm. We may keep the choices of $u$ as separate parallel edges, each with its own allowed-label predicate.

## 3. Matching without choosing representatives

Include the ordinary tensor comparison of the original inputs as one unconditional requirement. By the preceding sections this is equivalent to existence of a degree-respecting bijection with some permitted label at every match, ignoring (3). We now impose the additional requirements by formal sums, adapting the pointed comparison method of [Signed graph comparison by sums of pointed matches](SignedMatches.md).

Write $A$ additively in this paragraph and put $M=2(q-1)$. Give each possible labeled edge a coefficient in $\mathbf Z/M$, required to be zero unless the edge predicate holds. Require all row and column sums to be one. Sum its label times its coefficient over all edges. For the permutation sign in each degree use the following additional terms. For each ordered source pair $x<x'$ in that degree give every pair of edges from $x,x'$ to distinct targets a bit. Require the bits to sum to one for this source pair, and each bit to vanish unless both edge predicates hold. Add $(-1,1)^r$ in multiplicative notation for every bit equal to one with reversed target order. Use this total as $(\epsilon,P)$ in (3). These are all abelian group equations with positive support tests. A genuine matching gives a solution by using its own edges and edge pairs.

For sufficiency fix any permitted reference matching, which exists by the unconditional requirement. In the union of source and target lists the existence of a labeled comparison defines equivalence classes within each degree. For each class let $H\subseteq A$ be the subgroup of self-labels at any one object. It is independent of that object by composition and commutativity. Choosing one allowed comparison from a fixed object to each object gives potentials $a_x$ in the class. The allowed labels from $x$ to $y$ are precisely
$$
 a_y-a_x+H.
$$
The row and column equations imply that the formal sum of the edge labels agrees with that of the reference matching modulo the sum of the subgroups $H$ over the classes. This uses that $M$ kills $A$. Every correction in this sum can be realized by changing labels on matched edges, one per class.

For a degree with only singleton source classes the matching of components is unique, so the pair tests record its exact parity. If a class contains two source objects, precompose the reference matching by a transposition in that class using any comparison and its inverse. This changes the permutation parity and leaves the label total unchanged. Thus every formal parity contribution can be realized independently in every degree, after which the loop-label corrections give the desired total. This proves exactness without any division by class sizes.

## 4. One ordinary tensor

Use the elementary packing in [Section 5 of the local product construction](LocalProductsFI.md) for lists of named maps, vectors and bilinear operations. Its unital algebra before passage to the multiplication tensor has no nontrivial central idempotents. Indeed its vertices are connected by nonzero arrow spaces, including every private vertex. A central idempotent commutes with the vertex idempotents and has only diagonal components. The diagonal corners are local, so these components are zero or one, and a nonzero arrow forces equal choices at its two ends.

Represent each finite abelian group variable by translation on a private copy of its group, using the coordinate algebra of that finite set and all fixed translation maps. The algebra forces a permutation and commuting with translations forces that permutation to be a translation. Record each equation by its relation of tuples satisfying the corresponding homogeneous equation on the source, and the required translated equation on the target. Such a relation is represented by its own coordinate algebra and position pullbacks. It is carried across exactly when the translation amounts satisfy the specified equation. Use intermediate additions to keep the arity bounded. Constants and maps between the fixed groups are included in the same way. This covers (3) by using the homomorphism from formal signs to $K^\times$. Impossible equations can be rejected directly.

To make a variable zero unless an ordinary predicate is true, represent the predicate by a pair of unital algebras $B,B'$ with no nontrivial central idempotents as above. On both sides decorate the zero point of the variable's group with $B$ and every other point with $B'$. Use their direct product algebra and the map from the variable's coordinate algebra sending each point indicator to the unit of the corresponding factor. An isomorphism compatible with a translation must identify all corresponding factors. The identity translation always extends. A nonzero translation extends precisely when $B$ and $B'$ are isomorphic. Use separate decorations for each required predicate, including the two tests on an edge pair. Finally pack the full list with the unconditional original comparison by the same elementary packing. All sizes are polynomial for fixed $q$.

This proves the theorem. The divisibility assumption removes the determinant of $B$ after taking norms. The general single-block equivalence in [Section 5 of the cubic construction](../DeterminantCharacterReductions/Markers-v2.md) concerns different parameters and does not follow from this argument.
