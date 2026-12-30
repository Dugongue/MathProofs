# Recovering permutation cycle indices on singular canonical models

Let $X$ be a smooth projective complex variety of general type of dimension $d\ge2$. Write $Y$ for its canonical model. For any $N\ge1$ and permutation subgroup $G\le\mathfrak S_N$, the stable birational class of $X^N/G$ determines $N$ and the cycle index of $G$, with $X$ fixed.

In particular [Cycle index forests](../CycleIndexForests/README.md) extends to surfaces of general type even when the smooth minimal surface has nonample canonical bundle. The singular points on the canonical surface need not be distinguished from the singularities introduced by permutations. We use an intrinsic permutation action on the primitive central idempotents of an algebra obtained on finite étale covers of the smooth locus.

## 1. The canonical quotient

We use the canonical model theorem for varieties of general type. The model $Y$ is normal projective with canonical singularities and ample rational Cartier canonical divisor. In the surface case it is obtained from the minimal surface by contracting the configurations of curves of canonical degree zero to Du Val points.

Set $Z=Y^N/G$. The quotient map is étale in codimension one since every nonidentity permutation fixes a locus of codimension at least $d$. Thus $K_Z$ is rational Cartier and pulls back to $K_{Y^N}$, which is ample. Here the rational Cartier assertion can be checked by descent. A sufficiently divisible reflexive canonical power on the product is invertible and naturally linearized. Taking a further power divisible by $|G|$ kills the stabilizer actions on its fibres, so it descends to a line bundle, identified in codimension one with the required canonical power.

To see that $Z$ is canonical, take a projective resolution $Y'\to Y$, and put $Z'=(Y')^N/G$. Its quotient singularities are canonical by the Reid–Tai criterion. At a fixed point, a cycle of length $l$ permutes $l$ equal $d$-dimensional tangent blocks and contributes $d(l-1)/2$ to the age. Every nonidentity stabilizer element has age at least one and none is a pseudoreflection. The discrepancy divisor for $(Y')^N\to Y^N$ is effective by taking the sum of the pulled-back discrepancies. Under the finite quotient map to $Z'$ it is the pullback of $K_{Z'}-\pi^*K_Z$, for $\pi: Z'\to Z$, since both permutation quotients are étale in codimension one. Thus that difference is effective and exceptional. Resolving $Z'$ now gives nonnegative discrepancies over $Z$. Consequently $Z$ is the canonical model of a smooth projective model of $X^N/G$.

Smooth projective models of these quotients are of general type and hence non-uniruled. Stable birationality therefore implies birationality. Indeed projections of a stable birational correspondence to the non-uniruled targets are constant on general projective-space fibres, since otherwise lines would give a covering family of rational curves. The two resulting rational maps of the bases are inverse. Birationality identifies the pluricanonical rings, hence the canonical models. We recover $Z$ up to isomorphism, and $N=\dim Z/d$.

## 2. An algebra over the smooth locus

For a connected smooth complex variety $U$ with geometric basepoint define the algebra
$$
 \mathcal A(U)=
 \varinjlim_{V\to U} H^0(V,\mathcal End(T_V))
$$
over connected pointed finite étale covers, with multiplication by composition. Pullback identifies the tangent bundle upstairs with the pullback from below. Each transition is injective by faithful flatness, and two covers have a common refinement by taking the pointed component of their fibre product. Connected pointed Galois covers are cofinal. Their deck actions give the usual action of the étale fundamental group on the limit, using inverse pullback for a left action. Changing the basepoint gives an isomorphic action up to a choice of path. We use its permutation image on primitive central idempotents, so such choices only relabel the finite set.

We record three functorial properties.

* Deleting a closed subset of codimension at least two does not change this algebra or its action. Indeed the cover categories agree by [purity of the branch locus](https://stacks.math.columbia.edu/tag/0BJE) applied to normalizations, and sections of the endomorphism bundles extend uniquely across the deleted loci on the smooth covers.
* Passing to a pointed connected finite étale cover $U_1\to U$ identifies the limit algebras, restricting the action to the associated open subgroup. Covers above $U_1$ are cofinal by common refinement.
* For a pointed connected finite Galois cover $V\to U$ the fixed algebra of $\pi_1^{\mathrm{et}}(V)$ inside $\mathcal A(U)$ is exactly $H^0(V,\mathcal End(T_V))$. Indeed represent a fixed element on a common finite Galois refinement $W$ over $U$ dominating $V$. Invariance in the colimit implies invariance on $W$ under $\operatorname{Gal}(W/V)$ by injectivity, and finite étale descent gives the section on $V$. Conversely pullback sections are invariant. The same argument with a finite list shows that any finite-dimensional subalgebra of the limit occurs injectively on a common finite Galois refinement. Choose representatives of a vector-space basis there. Every multiplication relation already holds on that refinement, as does linear independence, by injectivity.

These statements do not assume that the centre of a finite-stage algebra maps into the centre of the next. We take the centre only after passing to the limit.

## 3. Stabilization and vanishing of vector fields

Take $U=Y_{\rm reg}$. For a connected finite étale cover $V\to U$ let $\bar V$ be the normalization of $Y$ in its function field. It is normal projective. The finite morphism is étale in codimension one and the complement of $V$ has codimension at least two. Thus $K_{\bar V}$ is the pullback of $K_Y$, in particular ample and rational Cartier. The singularities are canonical. For a divisorial valuation upstairs of ramification index $e$ over a divisorial valuation downstairs, the log discrepancy upstairs is $e$ times that downstairs. This follows by taking a model extracting the downstairs divisor, normalizing in the finite extension and using the coefficient $e-1$ of the tame ramification divisor. The downstairs log discrepancy is at least one since $Y$ is canonical, including at divisors on $Y$ itself.

By [Guenancia, *Semi-stability of the tangent sheaf of singular varieties*, Theorem A](https://arxiv.org/pdf/1502.03711#page=3) with empty boundary, the reflexive tangent sheaf of $\bar V$ is polystable for $K_{\bar V}$. Its slope is $-K_{\bar V}^d/d<0$. The tangent sheaf and its endomorphism sheaf are reflexive, so their sections on $V$ agree with the sections on $\bar V$. In particular
$$
 H^0(V,T_V)=0,\qquad
 \dim_{\mathbb C}H^0(V,\mathcal End(T_V))\le d^2 .
$$
For the first assertion a nonzero section would give a rank-one subsheaf of slope zero. For the second, write the tangent sheaf as a direct sum of pairwise nonisomorphic slope-stable reflexive factors of the same slope with multiplicities $m_i$. Such factors have only scalar endomorphisms and no nonzero homomorphisms between distinct factors. Indeed stability applied to kernel and image forces a nonzero map to be generically an isomorphism. Equality of slopes makes its determinant nonvanishing in codimension one, and reflexivity gives an isomorphism everywhere. Endomorphism algebras of the stable factors are then finite-dimensional division algebras over $\mathbb C$, hence scalars. Thus the dimension is $\sum_i m_i^2\le d^2$.

Choose a connected Galois cover attaining the largest possible algebra dimension. Every pointed refinement gives an isomorphism of algebras by injectivity and the bound. Every other cover embeds at a common refinement. Equivalently, a finite-dimensional enlargement of this maximal algebra in the limit would inject into a finite-stage algebra by §2, contradicting maximality. Thus the whole limit equals the algebra on that cover. Its action factors through a finite group, and its primitive central idempotents form a nonempty set $D$ of size $r\le d$. Write $H\le\mathfrak S_D$ for the permutation image. In dimension two there is either one idempotent or a pair, and the pair can be fixed or exchanged.

## 4. What the quotient remembers

Write $U^{[N]}$ for the ordered open in $U^N$ of pairwise distinct points. Its complement in $Y^N$ has codimension at least two. The free quotient
$$
 W=U^{[N]}/G\ \subset\ Z_{\rm reg}
$$
also has complement of codimension at least two in the smooth locus. Hence the algebra with action on $Z_{\rm reg}$ can be computed on $W$, and restriction to the ordered cover gives the same algebra with the subgroup action.

Product covers are cofinal for $U^N$. Indeed by the comparison between finite étale covers and finite topological covers over $\mathbb C$, a finite cover of the product corresponds to a finite-index subgroup of the product of the fundamental groups. Such a subgroup contains the product of its intersections with the separate factors, each of finite index. By purity the resulting product covers restricted to $U^{[N]}$ are cofinal there as well.

For $V_1\times\cdots\times V_N$ a product of connected covers of $U$, the tangent bundle splits as the sum of the pulled-back tangent bundles. There are no global off-diagonal endomorphisms. For $i\ne j$ their space has the factor $H^0(V_j,T_{V_j})=0$ by the product formula for global sections of exterior products. The other factors have only constant global functions, by extension across codimension two to their normal projective compactifications. Thus the diagonal algebra is the product of the individual algebras. Passing to cofinal refinements gives
$$
 \mathcal A(Z_{\rm reg})\simeq \mathcal A(U)^N .
$$
In particular the intrinsic primitive central idempotents form $N$ copies of $D$. The fundamental group of the ordered cover acts on them by $H^N$ independently.

For precision about the action of the full group, take the same connected Galois cover $V\to U$ realizing stabilization in every factor. Its $N$-fold product restricted over $U^{[N]}$ is a nonempty open of an integral variety, hence connected. Over $W$ it is finite étale Galois with group
$$
 \operatorname{Gal}(V/U)^N\rtimes G .
$$
Indeed the independent deck transformations and literal permutations of the factors give that many distinct automorphisms, equal to the degree over $W$. This cover already realizes the entire limit algebra by the product calculation. The permutations act by reindexing the same algebra in each factor, so the intrinsic permutation image is precisely $H^N\rtimes G$ acting on $N$ blocks of size $r$. This also covers the case when the two idempotents of a surface are individually fixed. No independently chosen identification of the blocks on $Z$ is required.

## 5. Recovering the cycle index

For a finite permutation group $J$ let $C_J$ be the average of the monomials $\prod_i x_i^{c_i}$, with $c_i$ the number of $i$-cycles. For the intrinsic action just computed its cycle index is
$$
 C_G(y_1,y_2,\ldots),\qquad
 y_j=C_H(x_j,x_{2j},x_{3j},\ldots).
$$
In a cycle of $j$ blocks the product of the internal permutations is uniform in $H$, independently for different block cycles. Each internal cycle length is multiplied by $j$. This proves the formula.

The substitution is injective. Let $b$ be the largest cycle length attained in $H$, taking $b=1$ for the trivial action. Then $y_j$ has positive degree in $x_{bj}$ and no variable of larger index. All $y_i$ with $i<j$ omit $x_{bj}$. Induction gives algebraic independence by considering the highest power of the last variable in a proposed relation. For surfaces the three substitutions are simply $x_j$, $x_j^2$ and $(x_j^2+x_{2j})/2$.

Since $H$ is fixed by $Y$, equality of the intrinsic cycle indices implies equality of $C_G$ for the original actions. This proves the theorem.

## 6. Forests on a surface of general type

Let $U_0$ be any integral quasi-projective complex surface with a smooth projective model $X$ of general type. A forest of products and positive symmetric powers on $U_0$ has a birational model $X^N/G$ for its permutation action. The theorem and [Cycle index forests, §§1–4](../CycleIndexForests/README.md) distinguish the stable birational classes of smooth projective models of distinct forests. The empty forest is separated by non-uniruledness and positive dimension.

The dimension argument of [the same result, §§5–6](../CycleIndexForests/README.md) now applies unchanged. In particular the actual forest classes are linearly independent even modulo the affine line, the class of $U_0$ freely generates a normalized pre-lambda subring $R$, and for any finite list $a_i\in R$ the series $\sigma_t(a_i)$ are differentially algebraically independent over $\operatorname{Frac}(R)(t)$ exactly when the $a_i$ are additively independent modulo integers. For the linear independence step, lower-dimensional errors from replacing a forest by a smooth projective model cannot represent a stable birational class of a higher-dimensional non-uniruled variety. This avoids any requirement that the resolution of a singular permutation quotient have the same Grothendieck class as that quotient.
