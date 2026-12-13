# Relative survival and incidence hypersurfaces

Fix nonisomorphic, isogenous simple complex abelian varieties $A_1,A_2$ of positive dimension, as in [Ganz, §§3 and 12](https://hexagonmath.org/pdf/2612.01162v1#page=125). The distinction between the relative and absolute Grothendieck rings matters here. Over an abelian base with at least one nonconstant structure map, the difference survives localization. Forgetting the structure maps need not preserve this conclusion.

**Status.** Written proof without formal verification. The absolute localization question remains open here.

## A relative nonvanishing theorem

Let $T$ be any complex abelian variety. Take morphisms $c_i:A_i\to T$, at least one nonconstant. Write
$$
 z=[A_1\xrightarrow{c_1}T]-[A_2\xrightarrow{c_2}T]\in K_0(\mathrm{Var}_{\mathbf C}/T).
$$
Then $uz\ne 0$ for every $u\in K_0(\mathrm{Var}_{\mathbf C})$ whose compactly supported Hodge–Deligne polynomial $E(u)$ is nonzero. Here absolute classes act by products over $\mathbf C$. In particular $z$ survives inversion of the relative affine line and even inversion of all nonzero integral polynomials in it.

**Proof.** Suppose $uz=0$. On each fiber over $t\in T$ the Hodge–Deligne polynomials of the two fibers must agree, by multiplicativity and cancellation of the nonzero polynomial $E(u)$ in the integral domain $\mathbf Z[v,w]$. After translation, a morphism of abelian varieties is a homomorphism. Simplicity makes each nonconstant map a finite étale cover of its image, a translate of an abelian subvariety. One map is nonconstant, so its fibers are nonempty on a positive-dimensional image. A constant map on the other side is impossible. Point fibers now give a common image $S$ and equal degrees $d$.

Pull back the purported relation to $A_1$ by $c_1$, then forget the base and apply $E$. This yields
$$
 E(A_1\times_S A_1)=E(A_1\times_S A_2).
$$
Both fiber products are smooth projective of pure dimension $g=\dim A_1$. The coefficient of $v^gw^g$ counts connected components, since it comes only from top cohomology. The first product is a disjoint union of $d$ copies of $A_1$, indexed by translations in the kernel. Hence the second also has $d$ components. Its finite étale projection to $A_1$ has degree $d$, so every component maps with degree one. The same holds for its projection to $A_2$. A single component identifies the two varieties, a contradiction. Finally $E(\mathbb L)=vw$, so no nonzero polynomial in $\mathbb L$ has zero realization. $\square$

**Variant.** Let $X_i\to S$ be dominant generically finite maps from irreducible complex varieties. Suppose the first extension of function fields is Galois. A relative equality after multiplication by any such $u$ forces the two function fields to be isomorphic over $\mathbf C(S)$. Restrict to a connected smooth dense open on which both maps are finite étale and the first is Galois. A point gives equal degrees. As above, the first self-product splits completely and the mixed product must do so as well. For these possibly nonproper products, the same top coefficient counts irreducible components of maximal dimension by smooth projective compactification and additivity, as the boundary has smaller dimension. This proves the variant.

**Consequence for cut and paste.** No piecewise isomorphism witnessing the equality of the two cylinders after adding the same auxiliary variety can preserve such maps to $T$ on all pieces and use the same map on both copies of the auxiliary variety. Indeed it would give $\mathbb L^n z=0$ relatively. Every morphism $A_i\times\mathbb A^n\to T$ factors through $A_i$, since its restriction to every affine line is constant by properness and absence of rational curves on $T$.

## Two obstructions to incidence constructions

Fix $r\ge2$. Let $B_i$ be connected smooth projective varieties, $E_i$ vector bundles of rank $r$ and $s_i$ regular sections with smooth zero schemes $C_i\simeq A_i$. Write $Y_i$ for the hypersurface of lines in $E_i^\vee$ annihilating $s_i$. Its projection to $B_i$ has fiber $\mathbb P^{r-2}$ off $C_i$ and $\mathbb P^{r-1}$ on $C_i$, with both restrictions projective bundles. Thus
$$
 [Y_i]=[\mathbb P^{r-2}][B_i]+\mathbb L^{r-1}[C_i].
$$
If $[B_1]=[B_2]$, an isomorphism $Y_1\simeq Y_2$ would give precisely the desired annihilation with exponent $r-1$.

**Proposition.** There is no such isomorphism under either of the following hypotheses.

1. For both $i$ the rational Hodge structure
   $\bigoplus_{j=0}^{r-2} H^{2r-1-2j}(B_i,\mathbb Q)(-j)$
   has no simple constituent isomorphic to $H^1(A_1,\mathbb Q)(1-r)$. This holds in particular when both bases have vanishing odd rational cohomology.
2. Each $B_i$ is a projective bundle over an abelian variety $T_i$, allowing $T_i$ to be a point.

The proposition is about isomorphic incidence hypersurfaces. Equality of their Grothendieck classes alone would not justify the argument.

### Proof of the first case

By the integral Cayley decomposition in [Jiang, Corollary 3.4](https://www.cambridge.org/core/journals/journal-of-the-institute-of-mathematics-of-jussieu/article/on-the-chow-theory-of-projectivizations/3DA5197C99935D82CCB4E359214AF439), taking cohomology modulo torsion gives an isomorphism of integral Hodge structures
$$
 H^{2r-1}(Y_i,\mathbb Z)_{\rm free}\simeq
 \bigoplus_{j=0}^{r-2}H^{2r-1-2j}(B_i,\mathbb Z)_{\rm free}(-j)
 \oplus H^1(C_i,\mathbb Z)(1-r).
$$
The center summand is rationally simple since the abelian variety is simple. In the semisimple category of polarizable rational Hodge structures the isotypic subspace for $H^1(A_1,\mathbb Q)(1-r)$ is intrinsic. Its intersection with the integral lattice is exactly the last summand, by the hypothesis and the integral direct sum. An isomorphism of hypersurfaces would identify these lattices and hence identify $A_1$ and $A_2$ via the integral weight-one Hodge correspondence.

### Proof of the second case

The hypersurfaces are smooth by regularity and smoothness of the zero schemes. They are birational to $B_i\times\mathbb P^{r-2}$ since their generic fibers are projective spaces and the exceptional locus has smaller dimension. By birational invariance and the universal property of the Albanese, their composites to $T_i$ are the Albanese maps up to translation. Thus a hypothetical isomorphism identifies the two $T_i$ and the maps to them. Write $T$ for the common variety. The projective fibers of $B_i\to T$ have the same dimension $s$ by dimension count. Write $c_i:C_i\to T$ for the restricted projections.

If $T$ is a point, the first case applies. Otherwise the common incidence variety gives, in the relative Grothendieck ring over $T$,
$$
 [Y_i\to T]=[\mathbb P^{r-2}][\mathbb P^s][T\to T]+\mathbb L^{r-1}[C_i\to T].
$$
Thus the relative nonvanishing theorem rules out even one nonconstant $c_i$. It remains to treat the case when both are constant, possibly at different points.

Let $b_i:B_i\to T$ be the bundle map. Let $p_i:Y_i\to B_i$, $j_i:C_i\hookrightarrow B_i$ and $a_i=b_i p_i$. In the analytic derived category of sheaves on $B_i$ there is a distinguished triangle
$$
 \bigoplus_{j=0}^{r-2}\mathbb Z_{B_i}[-2j]
 \longrightarrow Rp_{i*}\mathbb Z_{Y_i}
 \longrightarrow (j_i)_*\mathbb Z_{C_i}[-2r+2]\longrightarrow .
$$
The first arrow uses powers of the relative hyperplane class. The second is restriction over $C_i$ followed by integration over the projective fibers. The composite is zero by the projective bundle formula. Factoring through the cone gives an isomorphism onto the last term by proper base change and the cohomology of each projective-space fiber. Apply $Rb_{i*}$ to the triangle. The odd direct images of $b_i$ vanish and its even direct images are constant, independent of $i$.

Taking cohomology sheaves in degree $2r-1$ gives
$$
 0\longrightarrow R^{2r-1}a_{i*}\mathbb Z
 \longrightarrow R^1(c_i)_*\mathbb Z
 \longrightarrow \bigoplus_{j=0}^{r-2}R^{2r-2j}b_{i*}\mathbb Z .
$$
The right term is locally constant. The middle term is a skyscraper with nonzero stalk $H^1(C_i,\mathbb Z)$, so the last arrow vanishes since $\dim T>0$. Thus the support of the first term identifies the common image point $t$. On the stalk there, the map
$$
 H^{2r-1}(a_i^{-1}(t),\mathbb Z)\longrightarrow H^1(C_i,\mathbb Z)(1-r)
$$
is an isomorphism. It respects Hodge structures by its description as restriction and integration over a smooth projective bundle, also when the ambient fiber is singular by functoriality of mixed Hodge structures. The common fiber therefore identifies the integral weight-one Hodge structures of the centers, again impossible.
