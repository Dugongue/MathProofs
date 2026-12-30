# Signed higher-dimensional inputs and vector fields on finite covers

Work over the complex numbers in the [monoid ring of maximal rationally connected bases](../MRCOperations/README.md), with basis $e_X$ for smooth projective connected non-uniruled birational classes. For such an $X$ put
$$
 U_X=X\setminus\bigcup_{\sigma_E(K_X)>0} E .
$$
Here $\sigma_E$ denotes asymptotic multiplicity after small ample perturbation, as in [cycle indices without nonvanishing, §§1–3](../NonUniruledOperations/README.md). When $K_X$ is nef this open is $X$.

**Theorem.** Let $a=\sum_X c_X e_X$ be a finite signed sum with distinct classes collected and greatest occurring dimension $d\ge3$. Suppose at least one dimension-$d$ term with nonzero coefficient satisfies
$$
 H^0(V,T_V)=0
 \quad\text{for every connected finite étale cover }V\to U_X.
 \tag{1}
$$
Then $a$ freely generates a normalized pre-lambda subring. The same assertion holds on replacing $T_V$ throughout (1) by $\Omega^1_V$. Either conclusion passes to lifts in the Grothendieck ring, including before reduction modulo the affine line.

For example one dimension-$d$ term with a smooth projective model having nef canonical class and finite fundamental group suffices. Every connected finite étale cover then has finite fundamental group and no holomorphic one-forms by Hodge theory. In particular the theorem applies to arbitrary nonzero signed sums of distinct simply connected smooth projective varieties of fixed dimension at least three and numerically trivial canonical class. Neither nonvanishing of a plurigenus nor distinctness of tensor characters is part of the hypothesis.

There is a simultaneous criterion in §4. The method combines the canonical open with the [support argument for general type](../SignedGeneralType/README.md). The new points are a birational refinement of products and a finite set of projectors that does not require a finite-dimensional limiting algebra.

## 1. The canonical open and its covers

We recall the precise uses of [asymptotic multiplicities](../NonUniruledOperations/README.md). The canonical divisor of a smooth non-uniruled variety is pseudo-effective. The displayed union of prime divisors is finite. On a resolution of a terminal model, every exceptional divisor has positive asymptotic canonical multiplicity and the remaining prime divisors have the same multiplicities as downstairs. In particular any two birational smooth projective models have isomorphic opens $U_X$ after removing subsets of codimension at least two on both sides. Indeed use a common resolution. All exceptional divisors on it have been removed and the remaining codimension-one points correspond. For products the open is the product of the opens.

Take a faithful permutation group $G$ on a list of varieties $X_i$ of dimensions at least three, permuting identical copies, and let $Z$ be a smooth projective model of $(\prod X_i)/G$. Nonidentity permutations have age at least $3/2$ at their fixed points, so the quotient is terminal and étale in codimension one under the ordered map. The canonical divisor pulls back to that of the product. The finite quotient and resolution rules for the asymptotic multiplicities show that $Z$ is non-uniruled and $U_Z$ agrees in codimension one with
$$
 (\prod U_{X_i}\setminus\Delta)/G ,
$$
where $\Delta$ is the union of the coincidence loci among repeated copies. In particular the open upstairs is an ordered connected finite étale cover there, with group $G$. This argument uses only the individual dimensions in the age calculation, so different dimensions are allowed.

Fix either vector fields or one-forms in (1), using that choice consistently. By purity and extension of sections of vector bundles on smooth varieties, removing subsets of codimension at least two changes neither the finite étale cover category nor the spaces of sections under consideration. Hence (1) is birationally invariant. It is also unchanged on passing to any connected finite étale cover of the open, by common refinement and injectivity of pullback. For products it holds precisely when it holds for each factor. In fact covers that are products of covers are cofinal, by the product formula for the topological fundamental group and finite étale comparison. A finite-index subgroup of a finite product contains the product of its intersections with the factors. On these covers the tangent and cotangent bundles split as pullback sums, and the assertion follows from Künneth for sections. This proves that $Z$ satisfies (1) exactly when all its ordered factors do.

## 2. Recovering an ordered field without a dimension bound on section algebras

Consider the algebra
$$
 \mathcal A(U)=\varinjlim_{V\to U}H^0(V,\operatorname{End}T_V)
$$
over pointed connected finite étale covers. The transitions are injective. The action of the étale fundamental group is given by deck actions on cofinal Galois covers, as in [the construction on the smooth locus, §2](../GeneralTypeOperations/README.md). Removing codimension at least two changes nothing. Passing to a connected finite étale cover restricts the group action on the same algebra.

For any positive-dimensional $U$ there is a finite nonempty set of primitive **central** idempotents of this limit algebra, of size $r(U)\le\dim U$. Indeed any finite decomposition of the identity by nonzero mutually orthogonal central idempotents is represented on one finite cover. The generic ranks sum to $\dim U$ and each is positive. Choose a decomposition of greatest possible length. Its summands cannot be split further centrally and any central idempotent is a sum of some of them, by multiplying through the decomposition. This also gives uniqueness. All these idempotents are represented on a single Galois cover, so the action on them factors through a finite group. We have not required that the whole algebra stabilize or that centrality at one stage imply centrality at a later one.

For factors satisfying (1), the limit algebra of the ordered product is the direct product of the individual limit algebras. In fact on a product cover there are no off-diagonal homomorphisms between different tangent blocks, since these require both a one-form on the source factor and a vector field on the target factor. On the diagonal we also use that global regular functions on each connected cover are constant. To justify this, on $U_X$ the assertion is [the bounded pole argument, §2](../NonUniruledOperations/README.md). For a finite étale cover take the characteristic polynomial of multiplication by a regular function on the finite locally free algebra. Its coefficients are global functions downstairs, so the function is algebraic over $\mathbb C$ and therefore constant. This proves the diagonal assertion by Künneth and the product statement by cofinality.

Thus for the quotient in §1 the intrinsic idempotent set has one block of size $r_i=r(U_{X_i})$ per ordered factor. The image of the fundamental group of the ordered open acts by the product of the independent internal actions. One can take identical finite Galois covers representing the idempotents on every copy of a label. The product of these covers, restricted off the coincidences, is Galois over the quotient open with the individual deck groups extended by the literal permutations in $G$. This shows that the action on blocks is the faithful action of $G$.

Suppose $l\le r_i\le u$ with $u<2l$. In the permutation image on the intrinsic set generate a subgroup by all elements moving at most $u$ points. These generate exactly the product of the internal images, since each single-block image moves at most $u$ points and moving a block forces at least two whole blocks to move. The preimage in the fundamental group therefore gives the ordered cover. For fixed bounds the ordered function field with its deck action is recovered under birational comparison, without a choice of compactification of that cover.

## 3. Birational refinement of products

Suppose smooth projective non-uniruled factors of positive dimension satisfy the fixed version of (1), and there is a birational comparison
$$
 \prod_i A_i\dashrightarrow\prod_j B_j .
$$
Use the product opens of §1. The tangent projections of the second product extend across the omitted codimension-two loci on the first open. They are block diagonal by the same vanishing as in §2. Let $r_{ij}$ be the rank of the $j$-th projector restricted to the $i$-th tangent summand. These ranks sum to $\dim A_i$ along each row. Along each column they sum to $\dim B_j$, since the two systems of projections commute and the joint summand is their common image.

Choose a general point $p$ in the isomorphism open with image $q$. Take the slice $A_i(p)$ varying only its $i$-th coordinate. Let $C_{ij}$ be the closure in $B_j$ of its image under the comparison followed by projection. Its dimension is $r_{ij}$ by the generic differential rank in characteristic zero. Hence the closure of the slice image in the second product is all of $\prod_j C_{ij}$ by dimension and irreducibility. On the isomorphism open the slice image is closed relative to that open, so it equals the intersection of this product with the open. In particular $A_i$ is birational to $\prod_j C_{ij}$.

Interchanging roles gives analogous closed varieties $D_{ji}\subset A_i$ from the slices $B_j(q)$. In the common open the intersection of the two slices through the chosen point is a nonempty open in $C_{ij}$ on the second side and in $D_{ji}$ on the first. Indeed on the second side one fixes all the other coordinates of $\prod_j C_{ij}$ to those of $q$, and similarly on the first. Thus $C_{ij}$ and $D_{ji}$ are birational. This proves a common refinement by birational factors.

Any factor after taking a smooth projective model is non-uniruled, since a uniruled factor would make the product uniruled. It satisfies (1) by §1. Repeated splitting terminates by dimension, and the refinement shows uniqueness of the multiset of birationally indecomposable positive-dimensional factors. In two indecomposable presentations there is exactly one positive rank in each row and column. The individual generic tangent distributions are thus matched exactly, so the matching respects composition of birational maps. In particular an equivariant birational comparison identifies the permutation actions on these factors, including their birational isomorphism types.

## 4. The signed and simultaneous assertions

More generally take inputs $a_1,\ldots,a_s$ with greatest dimensions $d_i\ge3$. For each input consider the terms of dimension $d_i$ satisfying (1), assumed to be nonempty after collecting coefficients. Use the same choice of vector fields or one-forms for every input. Minimize $r(U_X)$ among these candidates and denote the minimum by $r_i^*$. List all indecomposable birational factor types from §3 occurring among the minimizers of any input, in one common order. Within each input take the lexicographically least vector $v_i$ counting those factors. It selects a unique class by §3.

**Simultaneous criterion.** The inputs freely generate together provided
$$
 \max_i r_i^*<2\min_i r_i^*,
 \qquad v_1,\ldots,v_s \text{ are linearly independent over }\mathbb Q .
$$
Both conditions hold for a single input. In particular distinct birationally indecomposable classes satisfying (1) with equal $r$ and dimensions at least three freely generate jointly.

Use the [coloured forest basis](../FreeSymmetricOperations/README.md) with leaves of weight $d_i$, additive weights on products and multiplication of weight by $m$ at a symmetric node of order $m$. Consider a finite nonzero linear combination and look at greatest weight in the dimension grading. The [dimension filtration](../MRCSums/README.md) leaves only terms of greatest dimension at every leaf. Each expanded presentation is an ordered product modulo a permutation group as in §1. In fact on an entry of coefficient $c$ one raises its total series to the integer power $c$. In a coefficient of order $m$ one can take one part $m$ with coefficient $c$, or several positive parts totalling $m$. A part of size $j$ repeats the same child presentation in $j$ blocks, with independent internal actions and all permutations of the blocks. Different parts are independent products. All resulting quotients retain full dimension by §1, and identical intermediate entries may be kept separate throughout this expansion.

Make successive comparisons on the terms of a given forest.

1. Retain the presentations satisfying (1). By §1 these use exactly the permitted top labels throughout.
2. Minimize the size of the intrinsic idempotent set. By additivity over all expanded leaves this forces each label to attain $r_i^*$ for its colour.
3. Use the common interval in the criterion to recover the ordered field and its deck action by §2. Minimize the factor-count vector of the ordered product lexicographically. This forces every colour to use its unique selected class, since the vectors add on the expanded list.
4. Maximize the order of the recovered deck group. At a node of order $m$ with maximum child group order $M$, taking one part attains $m!M^m$. Splitting into parts $j_1,\ldots,j_k$ gives at most $M^m\prod_h j_h!$, strictly smaller when $k>1$. The wreath actions are faithful since every child is nonempty. Thus there is no splitting anywhere.

All extrema are simultaneously attainable by taking the selected label at every leaf and one part at every node. This gives one contribution with coefficient the product of the original nonzero coefficients, once per leaf before repetitions. A repeated child contributes its coefficient just once even for negative exponents.

To distinguish these contributions use the intrinsic action on indecomposable factors of the ordered field. For each type $j$ its set $D_j$ of occurrences as a finite $G$-set satisfies
$$
 [D_j]=\sum_i(v_i)_j[\Omega_i],
$$
where $\Omega_i$ is the expanded set of leaves of colour $i$. Indeed choose identical decompositions on repeated copies. The additive group of finite $G$-sets is free on the transitive ones. Independence of the vectors gives the individual $G$-sets $\Omega_i$ up to isomorphism, hence the whole coloured action. The [coloured recovery argument, §5](../SignedGeneralType/README.md) now gives the forest. In brief, minimal independently acting invariant subsets are the separate trees. In each non-leaf tree the outer blocks give the coarsest proper invariant partition on every orbit. The common block kernel acts as independent copies of the child forest. Recursing and dividing multiplicities by the block count recovers the children and their colours.

Across the greatest-weight forests in the relation take the globally best values of the comparisons in that order. Every term at those values is extremal for its own forest. Distinct forests cannot share such a basis element by the reconstruction, so cancellation is impossible. The empty forest alone gives the unit. This proves the criterion and the theorem.

The hypothesis about covers is important to this proof. Vanishing only on the original variety would not by itself justify eliminating the off-diagonal maps on product covers in §2.
