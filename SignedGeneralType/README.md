# Signed generators of general type in arbitrary dimension

Use $R=\mathbb Z[\mathcal B]$, the monoid ring on non-uniruled birational classes over $\mathbb C$ with [the symmetric operations on maximal rationally connected bases](../MRCOperations/README.md).

**Theorem.** Suppose $a=\sum c_B e_B$ has greatest occurring dimension $d\ge2$ and at least one of its dimension-$d$ terms is of general type with nonzero coefficient. Then $a$ freely generates a normalized pre-lambda subring of $R$. The coefficients can have either sign. Any lift to the Grothendieck ring of varieties, before or after quotienting by the affine line, is also free.

We prove a simultaneous version admitting different dimensions. For example, any finite list of distinct general-type classes of dimension at least two with indecomposable canonical models and the same number of primitive central idempotents in the algebra below freely generates a normalized pre-lambda subring of the corresponding rank. The general criterion in §3 also allows decomposable canonical models and signed generators.

## 1. Intrinsic factors of a canonical product

We use the canonical model of each general-type class. It is normal and projective with canonical singularities and ample rational Cartier canonical divisor. It has no nonzero global vector fields by [the tangent stability argument, §3](../GeneralTypeOperations/README.md). We first record a product property, including the behavior of automorphisms that we will need.

Let $M=\prod_i A_i=\prod_j B_j$ be two presentations by positive-dimensional normal integral projective varieties without nonzero global vector fields. All tangent projectors of the second presentation preserve the individual tangent summands of the first. Indeed restrict to the product of smooth loci. An off-diagonal map from the $i$-th to the $k$-th tangent block has a factor $H^0((A_k)_{\rm reg},T_{A_k})=0$ in its space of sections by Künneth and reflexivity of the tangent sheaf. Thus the projectors are block diagonal, and the ranks of their restrictions to the blocks are constant on the common smooth open since they are idempotents.

Take a general point $p$ and the coordinate slices $A_i(p)$ and $B_j(p)$ through $p$. Denote the projection image of $A_i(p)$ in $B_j$ by $C_{ij}$ with its reduced structure. Its dimension is the generic differential rank in characteristic zero, which is exactly the rank of the $j$-th projector on the $i$-th summand. For fixed $i$ these ranks sum to $\dim A_i$, since the projectors are orthogonal and sum to the identity. Thus the closed slice $A_i(p)\subseteq\prod_j C_{ij}$ equals this irreducible product by dimension. Its reduced intersection with $B_j(p)$ is isomorphic to $C_{ij}$. Reversing the roles through the same point proves $B_j\simeq\prod_i C_{ij}$.

Repeated splitting terminates by dimension. Direct factors are projective by taking slices, are normal by restriction of integral functions from the product and inherit vanishing of vector fields by pullback. The preceding common refinement gives uniqueness of the indecomposable factors up to order and isomorphism after discarding points. Moreover, for two indecomposable presentations the matrix of ranks has exactly one positive entry in each row and column. Thus the tangent distributions themselves are matched by a unique permutation, preserving factor isomorphism types. This matching is functorial for isomorphisms because the distributions are the actual subspaces in the generic tangent space. An action on the product therefore gives an intrinsic action on its set of indecomposable factors, including repetitions.

## 2. Detecting the ordered cover by supports

For a canonical model $Y$, write $r(Y)$ for the number of primitive central idempotents in the direct limit of global tangent endomorphism algebras over connected pointed finite étale covers of $Y_{\rm reg}$. By [the construction and stabilization theorem](../GeneralTypeOperations/README.md), $1\le r(Y)\le\dim Y$. The étale fundamental group permutes these idempotents through a finite permutation group.

Take a finite list of canonical models $Y_1,\ldots,Y_N$ of dimensions at least two and a faithful permutation group $G$ on the letters preserving each label. Set
$$
 M=\prod_i Y_i,\qquad Z=M/G,\qquad r_i=r(Y_i).
$$
The canonical model of a smooth projective model of $Z$ is $Z$ itself. Indeed the action is étale in codimension one, so the rational Cartier canonical class descends and is ample. On replacing the factors equivariantly by resolutions the resulting permutation quotient is canonical by the age bound, since every cycle of length $j$ in dimension $d_i$ contributes $d_i(j-1)/2$. The product resolution's effective discrepancy descends to an effective discrepancy between the two quotients by the codimension-one canonical formulas. These are the same comparisons as in [the canonical quotient proof, §1](../GeneralTypeOperations/README.md), made separately in each label.

We recall why the intrinsic permutation representation $\rho$ of $\pi_1^{\rm et}(Z_{\rm reg})$ has $\sum r_i$ letters, partitioned in this presentation into $N$ blocks of sizes $r_i$. Remove singular loci and coincidences among equal factors upstairs. The ordered open is a connected Galois cover with group $G$ of its quotient, and the complements in the respective spaces have codimension at least two. By purity we may compute the representations on these opens. Product covers are cofinal over the ordered open, since finite-index subgroups of products contain the products of their intersections with the individual factors. As in [the product calculation, §4](../GeneralTypeOperations/README.md), absence of vector fields on all covers of the individual smooth loci makes the tangent endomorphism algebra a product. Use the same stabilizing Galois cover for each copy of any one label. The resulting action consists of the independent internal permutation images on the individual blocks and the literal permutations of blocks by $G$. The induced action on blocks is faithful as an action of $G$.

Suppose all $r_i$ lie in an interval $[l,u]$ with $1\le l\le u<2l$. In the observed image $\Gamma$ of $\rho$ form the subgroup
$$
 D=\langle\gamma\in\Gamma:
       \#\operatorname{supp}(\gamma)\le u\rangle .
$$
This is exactly the product of the internal images. Indeed every element supported inside a single block moves at most $u$ letters, and these elements generate that product. Moving any block moves at least two entire blocks and hence at least $2l$ letters. Thus $\rho^{-1}(D)$ is precisely the subgroup for the ordered open. This gives the ordered cover intrinsically for the fixed interval, without knowing a partition of the idempotents.

Normalize $Z$ in its ordered function field. This recovers $M$ with its deck group action since $M$ is normal and finite over $Z$. In particular an isomorphism of two such quotient presentations with the same interval identifies the ordered products and intertwines the deck actions up to a group isomorphism. By §1 the actions on their indecomposable factors agree, preserving the isomorphism types.

## 3. A simultaneous criterion

Take inputs $a_1,\ldots,a_s$ satisfying the hypothesis of the theorem individually, with greatest dimensions $d_i$. Combine identical basis terms within each input. Among the general-type terms of dimension $d_i$ first minimize the plurigenus $P_b$ at a fixed common even positive order $b$ with every candidate value at least two. Such an order exists by taking sufficiently divisible multiples for the finite list. Then minimize $r(Y)$ among these minimizing labels. Call its value $r_i^*$.

Take the finite list of all indecomposable isomorphism types occurring in the canonical products of the candidates. Fix a common ordering of this list. Each surviving label has an integral vector counting these factors. Minimize this vector lexicographically separately in each input. By §1 the vector determines the isomorphism class of the canonical model, hence the birational class. This selects a unique label $Y_i^*$ for each input. Let $v_i$ be its factor-count vector.

**Simultaneous criterion.** The inputs freely generate on $s$ letters if
$$
 \max_i r_i^*<2\min_i r_i^*
 \qquad\text{and}\qquad
 v_1,\ldots,v_s\text{ are linearly independent over }\mathbb Q.
$$
For one input both conditions are automatic, since the single vector is nonzero. The example of distinct indecomposable models with common idempotent count gives distinct unit vectors.

## 4. The unique extremal term

Use the [colored forest basis](../FreeSymmetricOperations/README.md) of the free normalized pre-lambda ring. Each leaf has an input color. Trees other than leaves apply $\sigma^m$, $m\ge2$, to a nonempty forest. Forests are multisets of trees with product as evaluation. Give a leaf of color $i$ weight $d_i$, add weights under products and multiply the weight by $m$ under $\sigma^m$.

In a proposed finite linear relation take the greatest weight. By [dimension filtration for signed inputs](../MRCSums/README.md) its contribution in that dimension only uses the greatest-dimensional terms at each leaf. Assume positive weight, since a constant alone gives no relation. Every term here is represented by a product of non-uniruled varieties of dimensions at least two modulo permutations of equal labels. Such quotients have non-uniruled smooth models by pseudo-effectivity and the canonical quotient age bound, so the base operation keeps their birational class.

Retain separate entries of a formal expansion until all comparisons are done. At a symmetric node one expands the product over the child entries $c e_B$ of
$$
 \left(1+\sum_{j\ge1}e_{\operatorname{Sym}^j B}t^j\right)^c .
$$
At order $m$ the term using just one positive order from that entry is $c e_{\operatorname{Sym}^m B}$, for either sign. Other contributions are products of positive orders summing to $m$, using at least two orders, possibly from the same entry. This follows by the binomial expansion and gives the correct value even with repeated entries. We call the latter contributions split.

On the terms of a fixed forest compare the following birational invariants successively.

* Retain the terms of general type. They are exactly those using only general-type leaves. The quotient of a product of such leaves is of general type by §2. Conversely a generically finite dominant map onto a general-type variety forces the source to be of general type by pulling back pluricanonical sections on smooth models. A product having a factor of smaller Kodaira dimension is not of general type by the product formula for plurigenera. Thus this comparison needs no nonvanishing hypothesis on the other factors.
* Minimize $P_b$. It multiplies on products. On a positive symmetric power of order $m$ of a smooth model $D$ in this range the value is $\binom{P_b(D)+m-1}{m}$ by [even pluricanonical descent](../IndependentSymmetricPowers/README.md). If the child minimum is $u\ge2$, a split into orders $n_1,\ldots,n_k$ gives a value at least $\prod_j\binom{u+n_j-1}{n_j}>\binom{u+m-1}{m}$. Multiplying monomials in $u$ variables of the indicated degrees is surjective onto the degree-$m$ monomials and not injective, since one occurrence of a second variable can be placed in two different positive blocks. Thus all nodes are unsplit and every leaf uses a minimizing label of its color.
* Minimize the number of primitive central idempotents of the canonical quotient. By §2 this number is additive over the expanded letters. The minimum forces every letter of color $i$ to have value $r_i^*$.
* Use the common interval with endpoints $\min_i r_i^*,\max_i r_i^*$. The ordered product is now intrinsic by §2. Minimize its factor-count vector lexicographically. This vector adds over expanded letters, so every leaf of color $i$ must use the unique label $Y_i^*$.

All these optima are simultaneously attainable by choosing the selected entry at every leaf and using the unsplit contribution at every node. The fact that a repeated child must use the same entry on its copies is compatible with these choices, since every occurrence of the same color has the same selected label. There is just one such term in the formal expansion. Its coefficient is the product over the leaves of the original expression of the selected nonzero coefficients, counting a repeated child once at a symmetric node. In particular it is nonzero. No nonextremal term of the same forest can represent that class since the comparisons were intrinsic at each stage.

## 5. Reading the colors from the deck action

In the selected term write $\Omega_i$ for the set of expanded letters of color $i$, with the action of the full forest group $G$. The ordered cover gives a finite $G$-set $D_j$ of indecomposable factors of each isomorphism type $j$ by §1. It satisfies
$$
 [D_j]=\sum_i (v_i)_j[\Omega_i]
$$
in the additive group of finite $G$-sets. Indeed use the identical indecomposable decomposition on every copy of a given label. The deck permutations preserve the internal factor position when they permute copies. The additive group here is free on transitive $G$-sets up to equivariant isomorphism, by the unique decomposition into orbits. Thus the full column rank in §3 determines every $[\Omega_i]$ over the rationals and hence each actual $G$-set, since it is known to arise from a finite set. We have recovered the permutation action together with its leaf colors.

For completeness the [forest recovery argument](../FreeSymmetricOperations/README.md) respects these colors. An invariant subset of letters splits independently if restricting any group element to it and extending by the identity stays in the group. Such subsets are a Boolean algebra under intersection and complement, and its atoms give the finest independent factors. Each non-leaf tree $H^m\rtimes\mathfrak S_m$ is one atom. Indeed on each orbit $O\times\{1,\ldots,m\}$ the partition into $m$ copies of the child orbit $O$ is the coarsest proper invariant equivalence relation. A pair joined across two copies forces those copies entirely joined by the independent transitive actions inside them, and then all copies by the outer symmetric action. The same outer action on every orbit precludes an independent splitting between orbits. A singleton atom records its color directly.

For a non-leaf atom this partition recovers $m$ and the common block kernel $H^m$. The restriction to that kernel with the colors retained is the independent product of $m$ copies of the colored child forest. Recover the smaller trees recursively and divide each colored multiplicity by $m$. Hence the intrinsic deck data recover the original colored forest.

Different forests cannot share a selected extremal basis element. Among the greatest-weight forests of a proposed nonzero relation choose one with the best successive comparison values. Occurrence of its extremal class in any other forest would make that occurrence extremal there as well, which we have excluded. Its coefficient therefore cannot cancel. This proves the criterion, the one-input theorem and the assertions for lifts by applying the base measure.
