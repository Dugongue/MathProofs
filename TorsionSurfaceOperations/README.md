# Free symmetric operations for surfaces of Kodaira dimension zero

Let $U$ be an integral quasi-projective complex surface whose smooth projective model has Kodaira dimension zero. Then $[U]$ freely generates a normalized pre-lambda subring of the Grothendieck ring of varieties, even modulo the affine line. In this subring the symmetric power series of any finite list of elements are differentially algebraically independent over the fraction field of the subring with $t$ adjoined precisely when the elements are additively independent modulo the integers.

We use the [forest description and cycle-index theorem](../CycleIndexForests/README.md). A forest represents a product. Its trees are either leaves representing $U$ or symmetric powers of order $m\ge2$ applied to nonempty child forests. The expanded permutation action is given by independent direct products on disjoint supports for forests and wreath products on $m$ blocks for symmetric powers. By the combinatorial theorem, it suffices to recover the cycle index of this action from the stable birational class of a smooth projective model of the forest. The dimension argument and the series criterion of that theorem will then apply.

Work with the smooth minimal model $S$ of $U$. By the classification of surfaces it is a K3, Enriques, abelian or bielliptic surface. In every case its canonical bundle is torsion. A common dense open of the two birational models gives birational forest varieties.

## 1. Resolving the transpositions

Collapse every subtree consisting of a symmetric power of a single leaf to a letter of type $a$, its symmetric degree. Give each remaining original leaf type one. This is done once on the original forest. Expand all remaining operations to obtain a group $G$ acting on a set $I$ of letters with types $a_i$, preserving the types. Put
$$
 H_a=\operatorname{Hilb}^a(S),\qquad H_1=S,\qquad
 Y=\prod_{i\in I}H_{a_i},\qquad Z=Y/G.
$$
The original forest variety is birational to $Z$. Indeed the [Hilbert–Chow morphism](https://arxiv.org/pdf/1311.5535#page=43) is a smooth-source crepant resolution of the symmetric power. Each $H_a$ has torsion canonical bundle since $\operatorname{Sym}^a S$ has rationally trivial canonical divisor by the ordering map, which is étale in codimension one. Here and below rational triviality means rational linear equivalence to zero.

The action on collapsed letters contains no element moving precisely two letters of type one and fixing everything else. To see this, an element moving a block at any surviving node moves at least two entire child blocks. If such a block consists of one letter of type one, the node would have been collapsed. If the outer block action is trivial, apply the same argument inside the blocks, starting with the disjoint factors of the forest. This proves the assertion by induction.

At a fixed tuple a cycle of length $l$ on type $a$ contributes $a(l-1)$ to the age. Thus every nonidentity stabilizer element has age at least two, and there are no pseudoreflections. By Reid–Tai, $Z$ has terminal singularities. Its canonical divisor is rationally trivial because $Y\to Z$ is étale in codimension one and $K_Y$ is torsion, using the norm after taking multiples. These assertions include the case of a trivial group.

A smooth projective resolution of $Z$ has a nonzero pluricanonical section by terminality, so it is non-uniruled. Stable birationality between two such resolutions implies birationality by cancellation of projective spaces. Moreover a birational map between the corresponding $Z$ and $Z'$ is an isomorphism in codimension one. Indeed on a common resolution the pullback of a generating section of a common trivial multiple of the canonical classes vanishes precisely on the exceptional divisors for the respective map, by terminality. These two sections are proportional because at that order both pluricanonical spaces identify with the one-dimensional space upstairs by normality and extension across codimension two. Thus the exceptional divisors agree, which gives the asserted common open with complements of codimension at least two.

## 2. Splitting covers of the Hilbert schemes

Write $P_V(t)=\sum_p h^0(V,\Omega_V^p)t^p$. We need the coefficientwise maximum $M_a$ of $P_V$ on connected finite étale covers of $H_a$. It is attained in the following table. The last two columns describe a connected finite étale cover splitting into a torus and simply connected irreducible nonflat factors. A dash means that there is no nonflat factor.

| Surface | $M_a(t)$ | Torus dimension | Dimensions of nonflat factors |
|---|---|---:|---|
| K3 | $\sum_{j=0}^a t^{2j}$ | $0$ | $2a$ |
| Enriques | $1+t^{2a}$ | $0$ | $2a$ |
| Abelian | $(1+t)^2\sum_{j=0}^{a-1}t^{2j}$ | $2$ | $2a-2$ for $a>1$, otherwise – |
| Bielliptic | $(1+t)(1+t^{2a-1})$ | $1$ for $a>1$, otherwise $2$ | $2a-1$ for $a>1$, otherwise – |

The Enriques and bielliptic polynomials follow from [forms on finite covers of surface symmetric powers, §§1–4](../IndependentSymmetricPowers/SurfacePowers.md). We explain the other two cases. Use the same argument with the original surface as its own cover. Pull a connected finite étale cover of $H_a$ back along the ordered configuration open in $S^a$ and choose a component. By purity this extends to a connected finite étale cover of $S^a$ since the diagonals have codimension two. It is trivial for K3 and an isogeny for an abelian surface after choosing origins. In the latter case dominate it by multiplication by an integer on $S^a$. This further pullback preserves the dimensions of all spaces of forms and identifies them by pullback.

Every permutation then acts on the covering product fixing a diagonal point, using the origin in the abelian case. The dominant rational lift to the given cover of $H_a$ is permutation invariant by the fixed point observation of the cited §2. Hence forms on the given cover inject into the permutation-invariant forms on $S^a$. The latter are attained on $H_a$ itself by descent of invariant forms to a smooth quotient model, also proved there. For K3 each choice of $j$ distinct copies of the two-form contributes one invariant orbit sum in degree $2j$. For the abelian surface there are two odd basis forms of degree one usable at most once each, one even basis form of degree two usable with repetitions and the unit for padding. The graded sum is
$$
 \sum_{j=0}^a t^{2j}
 +2t\sum_{j=0}^{a-1}t^{2j}
 +t^2\sum_{j=0}^{a-2}t^{2j}
 =(1+t)^2\sum_{j=0}^{a-1}t^{2j},
$$
where an empty sum is zero.

For the geometric columns use the smooth [Beauville–Bogomolov decomposition theorem](https://arxiv.org/pdf/1110.5250#page=1). There is a connected finite étale cover which is a product of a torus with simply connected irreducible Calabi–Yau or holomorphic symplectic manifolds. Every further connected finite étale cover has the same form with only the torus replaced by an isogenous one, since the other factors are simply connected. This follows directly from the product universal cover and finite-index sublattices of the torus lattice. Therefore the splitting cover attains the maximum, by taking a common connected refinement with a maximizing cover. We may take the splitting cover Galois by passing to its Galois closure.

The coefficient of $t$ gives the torus dimension. After dividing by its exterior algebra polynomial, a polynomial $1+t^b$ with $b\ge2$ forces a single nonflat factor because each such factor contributes a top form. For $\sum_{j=0}^b t^{2j}$ with $b>0$ we must also exclude additional factors whose top forms occur in higher degrees.

For a K3 or abelian surface the two-form on $H_a$ induced by the sum of the symplectic forms on the ordered product is everywhere nondegenerate. It is regular by the quotient-form argument above, and its top exterior power is a nonzero section of a torsion canonical bundle, hence nowhere vanishing. Its pullback to the splitting cover is still symplectic. Since the simply connected factors have no one-forms, there are no mixed two-form terms involving them. Each nonflat factor must therefore carry a symplectic form. The coefficient of degree two after removing the torus forces exactly one such factor when the remaining dimension is positive. This proves all entries of the table.

## 3. Equivariant comparison on a common cover

Choose a connected Galois splitting cover $B_a\to H_a$ for each type, using the same cover for all its occurrences. In the bielliptic case take the canonical abelian cover for $a=1$. Let $D_a$ denote the deck group. The product $\widetilde Y=\prod_i B_{a_i}$ maps to $Z$ with Galois group
$$
 L=\left(\prod_i D_{a_i}\right)\rtimes G.
$$
It is finite and étale away from a subset of codimension at least two downstairs. The action on the factors uses the identical choices for letters of each type.

Given a birational identification of $Z,Z'$ as in §1, form the compositum of the two Galois function fields of $\widetilde Y,\widetilde Y'$ over the common base function field. Its Galois group $J$ projects onto $L$ and $L'$ by normality. Normalize $Z$ and $Z'$ in the compositum to get $P,P'$. The maps $P\to\widetilde Y$ and $P'\to\widetilde Y'$ are finite étale. Indeed over the common open where both covers are étale they come from components of a fibre product of étale covers. The omitted sets still have codimension at least two under finite maps. Apply [purity of the branch locus](https://stacks.math.columbia.edu/tag/0BJE) on the smooth targets. The varieties $P,P'$ are smooth projective with $J$-actions and are equivariantly isomorphic in codimension one.

Consequently their spaces of global one-forms, vector fields and tangent endomorphisms are identified as $J$-representations by restriction and extension across codimension two. The identification preserves composition of endomorphisms, action on vector fields and generic ranks. Each $P$ is a torus times the same simply connected factors as $\widetilde Y$ by §2. Pullback from $\widetilde Y$ identifies these spaces with those on $P$, since the only change is a torus isogeny. These identifications intertwine the action through $J\to L$.

More explicitly, on such a split product the algebra of global tangent endomorphisms is
$$
 \operatorname{Mat}_q(\mathbb C)\ \times\ \prod_\nu\mathbb C
$$
where $q$ is the total torus dimension, the matrix factor is omitted for $q=0$ and $\nu$ ranges over the nonflat factors. The tangent bundles of the irreducible nonflat factors are simple by the slope stability statement of the smooth decomposition theorem, or by irreducible holonomy and the [Bochner principle](https://arxiv.org/pdf/2008.13008#page=2). They have no one-forms or vector fields. Thus the off-diagonal homomorphisms vanish by Künneth even between isomorphic factors. This also proves the pullback assertion for endomorphisms directly.

Among the primitive central idempotents of this algebra the torus summand, when present, is singled out by acting nontrivially on global vector fields. The other idempotents give a $J$-set with each element labelled by the generic rank of the projector, the dimension of the corresponding nonflat factor. By the table there is at most one such factor per letter. The deck groups fix these projectors individually on each $B_a$, so the $J$-action on them is precisely the permutation of the corresponding letters via $J\to L\to G$. Relative to the fixed surface type the nonflat rank determines $a$. Thus the action on all letters is recovered for K3 and Enriques, and the action on all letters of types $a>1$ is recovered in the other two cases.

## 4. Detecting letters without a nonflat factor

Write $V=H^0(P,\Omega_P^1)$. All representations below are for the common group $J$. For abelian $S$ the two-dimensional space of one-forms on every $B_a$ comes entirely from $H_a$, by §2. Hence $V$ consists of two copies of the permutation representation on all letters. Half its character minus the permutation character of the already recovered letters gives the permutation character on letters of type one.

For bielliptic $S$ the space on each $H_a$ has dimension one, by taking permutation invariants of one-forms on $S^a$. For $a>1$ this already accounts for all one-forms on $B_a$. For $a=1$ the canonical cover has a second line carrying a nontrivial character of its cyclic deck group, as in [the surface cover calculation](../IndependentSymmetricPowers/SurfacePowers.md). Thus in the chosen product presentation
$$
 V=V_0\oplus V_1
$$
where $V_0$ is the permutation representation on all letters and $V_1$ has one line for each type-one letter, permuted with the deck character scalars.

We can recover $V_0$ intrinsically. Take the common fixed subspace of all elements $g\in J$ fixing the nonflat projectors individually and satisfying $\operatorname{rank}((g-1)|_V)=1$. Any such element fixes the letters of type greater than one. If it permuted the remaining letters nontrivially, its difference from the identity would have positive rank on both $V_0$ and $V_1$, even with the scalar twists on $V_1$. Thus it fixes all letters and acts trivially on $V_0$. Conversely, for each type-one letter an independent deck element acting nontrivially on its extra line and trivially elsewhere lifts to $J$ by surjectivity onto $L$. These rank-one differences eliminate every extra line from the common fixed subspace. Therefore that subspace is exactly $V_0$, also when $V_1=0$. Subtract the recovered higher-type permutation character to obtain the type-one character.

## 5. Recovering the original forest

For every $g\in J$ and each type $a$ we now know the number of fixed letters of type $a$ for every positive power of $g$. This suffices for all the cycle counts, since the fixed count for $g^k$ is $\sum_{j\mid k} j c_{a,j}(g)$ with $c_{a,j}$ the number of $j$-cycles of type $a$. Successive subtraction recovers each $c_{a,j}$. Taking the uniform average over $J$ therefore recovers the polynomial
$$
 \frac1{|G|}\sum_{g\in G}\prod_{a,j} x_{a,j}^{c_{a,j}(g)}
$$
because $J$ surjects onto $G$. In particular we have the joint distributions across all types.

Expand back each letter of type $a$ into its $a$ original letters with independent internal group $\mathfrak S_a$. The original cycle index is obtained by substituting
$$
 x_{a,j}\longmapsto C_{\mathfrak S_a}(x_j,x_{2j},\ldots,x_{aj}).
$$
Indeed around a cycle of like blocks the composite internal permutation is uniform, and distinct block cycles use disjoint independent internal choices. By [cycle-index recovery for forests, §§2–4](../CycleIndexForests/README.md), the resulting polynomial determines the original forest. The empty forest is separated by dimension after non-uniruled cancellation.

Thus distinct forests have stably birationally distinct smooth models. Lower-dimensional errors on replacing the forest varieties by these models cannot cancel any greatest-dimensional terms under the stable birational measure, by non-uniruledness. The [free ring and differential independence arguments, §§5–6](../CycleIndexForests/README.md) now apply verbatim, including for singular or nonproper $U$. The conclusion holds as well over any subfield of $\mathbb C$ under the same hypotheses after complex base change.
