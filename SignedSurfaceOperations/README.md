# Signed surface sums with a general-type term

Let $R=\mathbb Z[\mathcal B]$ be the monoid ring of non-uniruled birational classes over the complex numbers with the [symmetric operations on maximal rationally connected bases](../MRCOperations/README.md).

**Theorem.** Let $a=\sum_B c_B e_B$ have integral coefficients of either sign. Suppose all classes occurring have dimension at most two and at least one general-type surface has nonzero coefficient. Then $a$ freely generates a normalized pre-lambda subring of $R$. In particular every lift of $a$ to the Grothendieck ring of varieties, before or after quotienting by the affine line, is a free generator.

The issue with signed inputs is that different extremal terms of a single forest can cancel. We use the action on the tangent endomorphism algebra to identify the ordered cover of an extremal quotient. Unique product decomposition of that cover then singles out a unique surface label. We give a direct product argument allowing singular canonical models.

## 1. Product refinement from tangent projections

Consider two presentations of the same normal projective complex variety as products of positive-dimensional normal integral projective varieties,
$$
 M=\prod_{i=1}^s A_i=\prod_{j=1}^t B_j.
$$
Assume the factors have no nonzero global vector fields. Then the decompositions admit a common product refinement.

Indeed the tangent sheaf of a product is the direct sum of the pulled-back tangent sheaves. Every global endomorphism of this sum is block diagonal in the first presentation. To see this it suffices to restrict to the product of smooth loci. For an off-diagonal map between the summands for $A_i$ and $A_k$ with $i\ne k$, Künneth for sections gives a factor $H^0((A_k)_{\rm reg},T_{A_k})=0$ for the target. Here the tangent sheaf is reflexive, so sections extend from the smooth locus. Thus each tangent projector for the second presentation preserves each summand for the first presentation.

Take a general point $p$ smooth in both presentations. Denote the coordinate slices through it by $A_i(p),B_j(p)$. Write $C_{ij}$ for the reduced image of $A_i(p)$ under projection to $B_j$. It is closed by projectivity. The differential of this restriction has generic rank equal to the rank of the $j$-th tangent projector on the $i$-th summand. Indeed the rank of the restricted idempotent is locally constant on the common smooth locus, and there it gives the differential followed by identification with the corresponding tangent block. The generic rank equals $\dim C_{ij}$ by characteristic zero. These projectors are orthogonal and sum to the identity on that summand, so
$$
 \sum_j\dim C_{ij}=\dim A_i.
$$
The slice $A_i(p)$ is a closed subvariety of the product of its projection images. The dimension equality and irreducibility give $A_i(p)=\prod_j C_{ij}$ inside the second presentation. In particular its reduced intersection with $B_j(p)$ is isomorphic to $C_{ij}$. Reversing the roles of the two presentations at the same point now gives $B_j\simeq\prod_i C_{ij}$. This proves the refinement.

This applies to the canonical models of general-type surfaces, whose tangent sheaves have no nonzero global sections by [the tangent stability argument, §3](../GeneralTypeOperations/README.md). Any direct factor in a decomposition inherits the same vanishing by pullback of vector fields. It is projective by taking a slice, and normal since a normal product of integral complex varieties has normal factors. For instance on affine opens an integral element in the function field of one factor pulls back to a regular function on the product, and restricting to a constant point of the other factor gives regularity. Repeatedly decompose until all factors are indecomposable, which terminates by dimension. The refinement shows uniqueness of the multiset of indecomposable factors after omitting points. In particular two different birational classes of general-type surfaces have distinct such multisets, since their canonical models would otherwise be isomorphic.

## 2. Signed expansions and the first comparisons

Use the [forest basis](../FreeSymmetricOperations/README.md). A forest is a product of trees. A tree is a leaf or a symmetric operation of order $m\ge2$ on a nonempty child forest. Its expanded size counts letters after making $m$ copies at each symmetric operation. In a finite relation take the greatest size $N$. By [the dimension filtration for signed inputs](../MRCSums/README.md) only surface terms at that size can contribute to dimension $2N$. Assume $N>0$, the case of a constant relation being immediate.

Expand the expression formally before collecting equal basis elements. At an intermediate step keep a finite list of terms $c\,e_D$ with $c\ne0$, permitting equal $D$ in different entries. The symmetric series of this entry is
$$
 \left(1+\sum_{j\ge1}e_{\operatorname{Sym}^j D}t^j\right)^c .
$$
Here the notation uses a smooth projective model of each symmetric power. All the positive-dimensional terms involved after passage to the surface part have dimension at least two and are non-uniruled, as in [the surface expansion argument, §1](../EffectiveSurfaceSums/README.md). At order $m$ the unsplit contribution from this entry is $c\,e_{\operatorname{Sym}^m D}$ for every integer $c$. All other contributions use a product of at least two positive orders adding to $m$, including splits using the same entry repeatedly. This follows by the binomial expansion, finite at each order even for negative exponents. The series of the entire list is the product of these entry series. Keeping separate presentations throughout is valid because the symmetric series takes sums to products.

Each term is represented by a product of surfaces modulo a label-preserving permutation group. A split into positive orders $n_i$ uses the product of the respective wreath actions for those orders. Consider the following successive comparisons on the terms of a fixed forest, before cancellation.

1. Maximize Kodaira dimension. Its maximum is $2N$ and forces every letter to have general type. Indeed the dimension adds on products and is multiplied by $m$ on the order-$m$ symmetric power of the terms here, by the even plurigenus formula and growth on divisible multiples.
2. Choose one common even order $r$ such that every general-type label has $P_r\ge2$ and minimize the plurigenus $P_r$. The minimum forces unsplit allocation at every node and every leaf to have the smallest available $P_r$. At a symmetric node whose child minimum is $u\ge2$, the unsplit minimum is $\binom{u+m-1}{m}$. A product over a split is strictly larger, since multiplying monomials of the given positive degrees in $u$ variables surjects onto degree-$m$ monomials and has a fibre of size at least two. The formula applies to smooth models by [even pluricanonical descent](../IndependentSymmetricPowers/README.md).
3. Minimize the number of primitive central idempotents in the limit tangent endomorphism algebra of the canonical model, and then maximize the order of the permutation image on these idempotents.

We recall the last comparison precisely. For each surviving label let $Y_i$ be its canonical model. The action $G$ on $N$ letters is now the ordinary full forest action since no node splits. By [the mixed general-type argument, §3](../EffectiveSurfaceSums/README.md) and [the intrinsic action on covers, §§2–4](../GeneralTypeOperations/README.md), the canonical model of the term is
$$
 Z=(\prod_i Y_i)/G .
$$
On its smooth locus take the direct limit of global tangent endomorphism algebras over connected pointed finite étale covers. The action of the étale fundamental group on its primitive central idempotents consists of blocks of sizes $r_i\in\{1,2\}$ from the individual labels, with independent internal permutation images $H_i$ and the outer block action $G$. Thus the number is $\sum_i r_i$ and the image order is $|G|\prod_i|H_i|$.

Every comparison is attainable by assigning one permitted label uniformly to all leaves without any split. In particular the third comparison forces all $r_i$ to equal a single smallest size $r_0$, and then all $H_i$ to have a single largest order for that size. At most two letters occur inside each block, so these data give a common internal permutation action $H_0$, trivial or $\mathfrak S_2$. The permitted labels after these comparisons depend only on the original input and chosen plurigenus order. They are the same across all forests being tested.

## 3. Recovering the ordered product

Denote the observed finite permutation image by $\Gamma$ and the intrinsic action on the smooth locus by
$$
 \rho: \pi_1^{\rm et}(Z_{\rm reg})\to\Gamma .
$$
The preceding description of this action gives an intrinsic subgroup corresponding to the ordered cover.

If $H_0$ is trivial use $\ker\rho$. If $H_0=\mathfrak S_2$ use the preimage under $\rho$ of the subgroup generated by all transpositions in $\Gamma$. In the latter case this subgroup of $\Gamma$ is precisely the internal group $(\mathfrak S_2)^N$. Indeed its individual swaps occur independently, whereas a nonidentity block permutation moves at least four idempotents. In the trivial case the action of $G$ on the blocks is faithful even if some blocks are fixed by the whole group.

To verify the covering assertion, remove the singular points of each ordered surface factor and the coincidences between copies of equal labels, then take the quotient open in $Z$. Both deletions have codimension at least two and the ordered map on this open is a connected finite étale $G$-cover. By purity the target open has the same finite étale covers as $Z_{\rm reg}$. In the common Galois refinement used to compute $\rho$, the independent internal deck groups act on their own blocks and the literal permutations act on the set of blocks. The kernel of the latter action is exactly the subgroup for the ordered cover. This verifies both descriptions above.

Normalizing $Z$ in the recovered ordered function field gives precisely $\prod_i Y_i$ since that product is normal and finite over $Z$. Thus a birational identification of terms satisfying the comparisons, hence an isomorphism of their canonical models, identifies their ordered products up to isomorphism. The argument requires no choice of a decomposition of the singular locus into old and new singularities.

## 4. Eliminating signed cancellation

Take the finite list of indecomposable positive-dimensional factors in §1 for the permitted canonical surface labels. Fix an order on their isomorphism types. A label $B$ has a vector $v_B$ of nonnegative multiplicities in this list, and distinct labels give distinct vectors. By §3 the sum of these vectors over the $N$ expanded letters is a birational invariant among the surviving terms. Minimize this sum lexicographically as a final comparison.

The least vector is $Nv_{B_*}$ for the unique permitted label $B_*$ with least vector. It is attained by the uniform assignment, and strict translation invariance of lexicographic order forces every letter to have that label. Combine equal inputs before starting the expansion. For any fixed forest there is now just one surviving unsplit uniform term in the formal expansion. Indeed a leaf supplies the unique input entry of coefficient $c_{B_*}$. Products multiply these coefficients. At a symmetric node the unsplit contribution copies the coefficient of the child term once, for either sign. Thus the final coefficient is a positive integral power of $c_{B_*}$ and is nonzero. No worse term can represent the same basis element, since each successive comparison was intrinsic on the remaining terms.

Finally extremal terms of two different forests cannot give the same basis element. Their intrinsic action has cycle index obtained from the forest cycle index by
$$
 x_j\longmapsto C_{H_0}(x_j,x_{2j},\ldots).
$$
The common substitution is injective by considering the greatest variable in each image, absent from all earlier images. Hence [the cycle-index theorem for forests](../CycleIndexForests/README.md) distinguishes the forests.

Among the forests of greatest size in a nonzero proposed relation take the best successive list of invariant values. Its distinguished basis term cannot occur in any other forest of the relation, since such an occurrence would also be extremal there. Its nonzero coefficient therefore cannot cancel. This proves freeness and the assertion about lifts follows by applying the base measure.

The proof permits arbitrary lower-dimensional terms and arbitrary other surface terms of either sign. It leaves open signed inputs supported in dimension at most two whose top terms have only Kodaira dimensions zero and one.
