# Free normalized pre-lambda rings inside rings of varieties

Use the symmetric convention for a normalized pre-lambda ring. This is a commutative unital ring $R$ with a map
$$
 \sigma_t:R\longrightarrow 1+tR[[t]],\qquad
 \sigma_t(x)=1+xt+\sum_{m\ge2}\sigma^m(x)t^m
$$
taking addition to multiplication and satisfying $\sigma_t(1)=(1-t)^{-1}$. No identities for the operations on products or compositions are imposed.

**Theorem.** For any smooth projective geometrically integral $X$ of dimension at least two with ample canonical bundle over a subfield of $\mathbb C$, its class freely generates a normalized pre-lambda subring of the Grothendieck ring of varieties, even modulo the affine line. This also holds for any integral quasi-projective model birational to such an $X$.

For each degree bound $B\ge1$ and finite rank $r\ge2$, one can choose $r$ smooth projective generators over $\mathbb Q$ from full extension schemes on a single smooth rational cubic. They generate a free normalized pre-lambda subring of rank $r$ over every number field $E$ of degree at most $B$, again even modulo the affine line. Base change to any one completion or to an algebraic closure identifies the generators and gives exactly the free ring of rank one on the common image. The integral Chow motivic measure on the original ring of varieties also identifies all expressions differing only by the labels of their inputs.

## 1. Forest expressions

A tree is either a leaf with a chosen label or a pair $(m,F)$ with $m\ge2$ and $F$ a nonempty finite multiset of trees. A forest is a finite multiset of trees, possibly empty. Define the variety of a leaf of label $i$ to be $X_i$, the variety of a forest to be the product of its tree varieties and the variety of $(m,F)$ to be the $m$-th symmetric power of the variety of $F$. Use a point for the empty product.

The abstract polynomial ring over $\mathbb Z$ on all trees is the free normalized pre-lambda ring on the leaves. Indeed its additive basis consists of forests. Set
$$
 \sigma_t(F)=1+Ft+\sum_{m\ge2}(m,F)t^m
$$
for a nonempty forest and use normalization on the empty one. Extend to sums and integer multiples by multiplying series and taking integer powers. This defines the required operation since all constant terms are one. For any chosen images of the leaves in another such ring, the images of the trees are forced recursively. The resulting polynomial ring homomorphism respects the operations on every basis element and hence everywhere.

On $K_0(\operatorname{Var}_k)$ we use $\sigma_t([V])=\sum_m[\operatorname{Sym}^m V]t^m$ for quasi-projective $V$. Splitting cycles according to multiplicity in a closed subset proves additivity in this convention. Stratification by quasi-projective pieces extends it to the ring. It descends modulo $\mathbb L=[\mathbb A^1]$. Indeed
$$
 [\operatorname{Sym}^m(\mathbb A^1\times V)]
    =\mathbb L^m[\operatorname{Sym}^m V].
$$
Stratify the base by the multiplicities of the distinct support points. On ordering these points the fibre is the product of the symmetric powers of the affine line of those multiplicities. The coefficients of monic polynomials identify each with an affine space, and permutations of equally sized blocks act linearly. Thus the family descends as a vector bundle of rank $m$ on each stratum. Additivity now gives $\sigma_t(x)\equiv1\bmod\mathbb L$ for $x\in(\mathbb L)$. To prove the theorem it suffices to distinguish all forest monomials additively modulo $\mathbb L$.

## 2. The permutation action of a forest

Expand every expression into a quotient of a product of leaf varieties. For a leaf use the trivial group on one letter. For a forest take the independent product of actions on disjoint letter sets. For $(m,F)$ take the action
$$
 H^m\rtimes\mathfrak S_m
 \quad\text{on}\quad \Omega\times\{1,\ldots,m\},
$$
where $H$ acts on the expanded letters $\Omega$ of $F$. Each copy of $H$ acts inside one block and $\mathfrak S_m$ permutes the blocks. This action is faithful and preserves labels. Taking the successive finite quotients gives exactly the forest variety. In particular all letters in one orbit have the same label.

We first recover the forest with labels forgotten from its permutation action. In any permutation group $G$ call an invariant subset $A$ independent if every element of $G$ restricted to $A$ and extended by the identity outside $A$ belongs to $G$. These subsets form a Boolean algebra by taking complements and successive restrictions. Its atoms give the unique finest decomposition as a direct product of actions on disjoint supports, as in [Permutation quotients, §4](../PermutationQuotients/README.md). A singleton leaf is one such indecomposable action.

Each non-leaf tree also gives an indecomposable action. Its orbits are the sets $O\times\{1,\ldots,m\}$ for $H$-orbits $O$. On each such orbit the partition into $m$ copies of $O$ is the unique coarsest proper invariant equivalence relation, allowing equality as proper. Indeed any equivalence joining points in different blocks joins those entire blocks by the independent transitive actions within them. The full symmetric action on blocks then makes the relation universal. This also works for singleton $O$. The induced action on the blocks of every orbit is the same nontrivial $\mathfrak S_m$ action. A restriction moving the blocks on one orbit and fixing another pointwise is impossible. Hence no nonempty proper union of orbits is independent.

It follows that the atoms are exactly the trees of a forest. For a non-leaf atom any orbit recovers $m$ and the common kernel of the action on its block partition, namely $H^m$. On restricting to this kernel the finest independent decomposition consists of $m$ copies of the list of atoms of $F$. Recursively recover those smaller trees and divide each multiplicity by $m$. This recovers the unlabelled forest, including bare leaves and all repetitions.

## 3. Recovering the action geometrically

For the moment use smooth projective leaf varieties of dimension at least two with ample canonical bundle, all isomorphic after complex base change. This includes the one-generator case. For a forest let $M$ be the expanded smooth product of leaves, $G$ its permutation group and $Z=M/G$. It has canonical singularities and ample rational canonical divisor by [Permutation quotients, §1](../PermutationQuotients/README.md). Indeed the action is by permutations within each label, with age at least one at a nontrivial stabilizer and no fixed divisor. Hence stable birationality of smooth projective resolutions yields an isomorphism of the forest varieties over the ground field by non-uniruled cancellation and passage to canonical models. The empty forest gives a point.

We specify the information carried by such an isomorphism $Z\simeq Z'$ between nonempty forests. The argument of [Permutation quotients, §§1–3](../PermutationQuotients/README.md) gives an isomorphism $\theta:G\to G'$ and an equivariant bijection of the expanded letter sets with labels forgotten. Furthermore for **each** subgroup $J\le G$ the isomorphism of varieties carries the image of $M^J$ onto the image of $(M')^{\theta(J)}$. We recall the details needed for this simultaneous assertion.

Over $\mathbb C$ normalize the common quotient in the product of function fields of the fibre product of the two covers over their common free locus. By purity the two projections to the smooth products are finite étale, and they are torsors under the opposite groups since this holds on the free locus. At a point of this common cover the stabilizer in $G\times G'$ projects isomorphically to the stabilizers on both sides. Each permutation action has points fixed by the entire group. Comparing maximum stabilizer sizes gives equal group orders. Above a point fixed by all of $G$ one therefore gets the graph of $\theta$ as stabilizer.

The negative Kähler–Einstein product metrics pull back to the same metric on the connected component through this point by uniqueness. On the pointed Riemannian universal cover the irreducible de Rham factors form a single finite set with this stabilizer action. On either side this set is a disjoint union of $b$ copies of the expanded letter set, where $b$ counts the irreducible factors on the universal cover of the common complex leaf variety. There is no Euclidean factor. This description holds for fixed letters too, since the pointed lifts just permute copies within each orbit. Dividing all orbit multiplicities by $b$ gives the asserted equivariant bijection.

The two étale projections identify the pointed analytic germs equivariantly for the graph stabilizer. For every $J$ this identifies the fixed locus germs. Each fixed locus is a geometrically integral product of diagonals, so the images of the germs are Zariski dense in the respective fixed images. Thus the given isomorphism matches the closed images. These images and the original isomorphism are defined over the ground field, giving the assertion there.

For a single generator this already recovers the whole forest by §2. No rational points on the generator are needed.

## 4. Bare leaves with several labels

Take the generators from [Exact companions, §6](../ExactCompanions/README.md) with point counts distinct primes $p_i$ over every number field $E$ of degree at most $B$. They have the required geometric isomorphism, dimension and positivity. Work over such an $E$.

The matching of atoms in §2 identifies the subgroups acting independently on each non-leaf tree. For such a subgroup $J$ its fixed image $T_J$ is the product of the diagonal variety $D_J$ for that tree with all other tree quotients. Here $D_J$ has one leaf variety $X_{i(a)}$ for each orbit $a$ of the tree on its letters. The map from this diagonal to the quotient is a closed immersion by exactness of finite group invariants. Write $l_a$ for the orbit sizes, all at least two since the tree has a nontrivial outer symmetric operation. The divisor class
$$
 K_Z|_{T_J}-K_{T_J}
 \ \sim_{\mathbb Q}\ 
 \sum_a(l_a-1)\operatorname{pr}_a^*K_{X_{i(a)}}
$$
is pulled back from $D_J$. Indeed the quotient canonical class pulls back to the canonical class on the smooth product since the quotient is étale in codimension one. On repeating a coordinate $l_a$ times it contributes $l_a$ copies of that canonical class. Other trees cancel. Thus a sufficiently divisible multiple defines the projection onto $D_J$ followed by an embedding, since its divisor there is ample and the other factors are proper geometrically integral.

On the reduced intersection of all the $T_J$ take the joint map given by these projections. It is the projection onto $\prod_J D_J$ with fibre the product of the bare leaf varieties. The map is intrinsic under the given isomorphism, up to isomorphism of targets. Since all counts are positive, the target has an $E$-point. Its fibre recovers the bare leaf product over $E$. When there are no non-leaf trees take the map to a point. Unique factorization of the fibre point count into powers of the $p_i$ recovers every bare leaf multiplicity by label.

## 5. A swap recovers the entire child forest

Fix a non-leaf tree $(m,F)$ matched under the given isomorphism. Let $W$ be the variety of $F$ and $R$ the product of the other tree varieties. Thus $Z=\operatorname{Sym}^m W\times R$. In the subgroup for this tree take the element $s$ interchanging the first two blocks with identity internal permutations. Its image under $\theta$ is conjugate in the matched tree group to a pure block transposition.

To verify this, the equivariant letter bijection matches the coarsest proper partitions of each orbit. On these partitions $s$ acts by a transposition, so the matched element acts by a transposition on the outer blocks as well. It moves exactly twice the size of a block on the whole tree. All letters in the two interchanged blocks must move, leaving the other blocks fixed pointwise. The two internal maps on the interchanged blocks are inverses since the element has order two. Conjugating by a change of internal coordinates in one of the two blocks gives the pure swap. Conjugates have the same fixed image downstairs.

The reduced fixed image for $\langle s\rangle$ has normalization
$$
 \nu: W\times\operatorname{Sym}^{m-2} W\times R
       \longrightarrow Z,\qquad
 (x,D,y)\longmapsto(2x+D,y).
$$
Use a point for the zeroth symmetric power. The image is exactly the fixed image since equal blocks in $W$ admit equal lifts in the expanded product. The source is normal as a product of finite quotients of smooth varieties. The morphism is proper with finite fibres and generically one-to-one over cycles with exactly one repeated pair, hence birational to its image in characteristic zero.

Write $\widetilde T$ for this normalization. The intrinsic divisor comparison now gives
$$
 \nu^*K_Z-K_{\widetilde T}\sim_{\mathbb Q}\operatorname{pr}_W^*K_W.
$$
Indeed pull back to $W\times W^{m-2}\times R$ and compare with the repetition map to $W^m\times R$. All ordering maps are étale in codimension one since $\dim W\ge2$. The repeated coordinate contributes twice to the first canonical class and once to the second, and the rest cancel. The comparison descends for rational divisor classes by the norm of rational functions along the finite map after clearing denominators. All canonical divisors here are rational Cartier by the quotient descriptions.

The projective image for a sufficiently divisible multiple is $W$ since $K_W$ is ample. Thus the original isomorphism gives an isomorphism over $E$ between the child forest varieties of the matched trees. Repeating §§3–5 for these smaller forests recovers every label in its correct position. This proves that different labelled forests cannot have stably birational smooth projective models.

## 6. Actual classes and comparison kernels

Apply the dimension argument of [Permutation quotients, §6](../PermutationQuotients/README.md). In any nonzero finite integer linear combination of distinct forests take the terms of greatest dimension. Replace those varieties by smooth projective resolutions. The errors have smaller dimension by cutting out common dense opens. The additive stable birational measure modulo $\mathbb L$ takes lower-dimensional classes to combinations of classes represented in smaller dimension by resolution and induction. A non-uniruled smooth projective model of greatest dimension cannot have a smaller representative in its stable birational class, since a dominant rational map from a smaller variety times a projective space would factor through that smaller variety. The greatest-dimensional terms therefore contribute distinct basis elements with nonzero coefficients and cannot cancel. The same proof allows birational replacements of the inputs by integral quasi-projective models, since the forest constructions preserve birationality. This proves the free subring assertions by §1.

For the companion generators, the kernel of base change on this polynomial subring to any one completion or to an algebraic closure is exactly the ideal generated by differences of tree variables with the same underlying unlabelled tree. Indeed the leaf varieties become isomorphic there and the one-generator result gives independence after identifying the labels. The same description holds modulo $\mathbb L$. For fields where an embedding into $\mathbb C$ has not been chosen, the geometric comparison in §3 can be made after descending any proposed isomorphism to a finitely generated characteristic zero field and embedding that field into $\mathbb C$.

Finally the integral Chow motivic measure on the original ring kills this ideal. Fix an unlabelled tree and use the common untwisted leaf variety with its finite twisting group $P$. In the expanded product use one independent copy of $P$ for each orbit of letters, acting diagonally on that orbit. These actions commute with the permutation group and act on the quotient. Each labelling chooses one twisting homomorphism for each orbit. Between two labellings the tensor product of the original intertwining units is an intertwining unit in the integral group ring of the product of these copies of $P$. Thus the graph-cycle argument applies to all smooth projective equivariant resolutions, and [equivariant resolution and induction](../KapranovSeries/README.md) give equality of the measures for the actual singular tree varieties. This comparison uses no assumption that the integral Chow measure preserves symmetric operations.
