# Unrestricted dominance for integral projective varieties with one common smooth normalization

## 1. The result

Let $R\subseteq\mathbb N^2$ be any computably enumerable relation.

**Theorem.** There are two flat projective families over the affine line over $\mathbb Q$, of the same relative dimension, with geometrically integral fibres. Write $U_i,V_j$ for their respective fibres at nonnegative integer parameters. Over every characteristic-zero field the following hold.

1. There exists a dominant morphism $U_i\to V_j$ exactly when $(i,j)\in R$.
2. The only dominant morphisms between members of these two lists apart from these arrows are identities.
3. Every dominant morphism is finite birational and an isomorphism outside subsets of codimension at least two. All varieties have the same smooth projective normalization $X$, and every dominant morphism lifts to an automorphism of $X$.
4. The source $U_i$ has just one singular point. The reduced singular locus of $V_j$ is a smooth geometrically integral quartic hypersurface in a projective space and has codimension two in $V_j$. All the singular loci on each side are mutually isomorphic.

**Arbitrary codimension.** For any prescribed $b\ge2$, the codimension two in assertion 4 can instead be taken at least $b$. The varieties are then smooth in codimension less than $b$, and every dominant map is an isomorphism off subsets of codimension at least $b$.

There are two versions of the theorem.

* In the **one-branch version**, every normalization map and every dominant morphism in the theorem is a universal homeomorphism. All the complex varieties in the two lists are homeomorphic to the same compact smooth manifold. Even the maps witnessing dominant incidence are homeomorphisms on complex points.
* In the **two-branch version**, the varieties are seminormal. Along the singular locus the two smooth formal branches are glued on the reduced smooth locus of intersection.

In particular the existence of a dominant morphism, a finite surjective morphism or a birational morphism is computably enumerable complete on suitable sequences of projective inputs, even with either the source or the target fixed. This concerns everywhere-defined maps between abstract varieties. No normalization, prescribed map or condition on a graph is part of the decision problem. There always exist birational **rational** maps in both directions. Over $\mathbb C$ the projective statements also apply to holomorphic maps by GAGA.

The examples are singular and nonnormal. Passing to the normalization in both arguments makes the answer to dominance constantly positive. We make no deduction to the unrestricted smooth projective problem from this theorem.

## 2. Arithmetic on exceptional divisors

We use the projective model of [*Arbitrary incidence under dominant morphisms on one punctured projective model*, §§2–3](https://github.com/Dugongue/MathProofs/blob/08e2e078b73bbf49aa8031c24e472a9dbd68fe8c/ManinGanzMorphismDiagrams/Dominant.md), called the open model below. Apply it to the **transposed** relation. We recall precisely the data used.

The smooth projective variety $X$ is the blowup of a power of an elliptic curve at disjoint smooth centres. Among these are two distinct rational point centres, the origin and another fixed point. Their exceptional divisors $D,D'$ are disjoint projective spaces of the same dimension, identified using translation between tangent spaces. Every dominant endomorphism of $X$ is an automorphism, the lift of one of the integral shears
$$
 M(x)(a,b,c)=(a+L(x)b,b,c),\qquad x\in\mathbb Z^r ,
$$
where $L(x)$ is diagonal with one entry for each variable and zeros in the unused places. The induced actions on $D,D'$ agree under the identification. In fact all these maps of the ambient abelian variety fix the two point centres individually and have the same derivative at both. We write $M$ also for the lifted automorphism and its projective actions.

There are points $p_i\in D$ on a fixed projective line and smooth quartic hypersurfaces $Z_j\subset D$ given by translates of one smooth quartic by a one-parameter unipotent action. They have the following properties.

* Some $M$ satisfies $Mp_i\in Z_j$ if and only if $(i,j)\in R$.
* If $Mp_i=p_k$ or $MZ_i=Z_k$, then $i=k$ and $M$ is the identity.

Indeed the open model tests $M^{-1}p_i\in Z_j$, which is equivalent for existence since the shears form a group. Briefly, on the affine chart of a projective subspace containing these orbits the quartic equation is a sum of squares of quadratic polynomials representing the relation by the Davis–Putnam–Robinson–Matiyasevich theorem. The shears supply the integer witnesses. Extra normal coordinates make the ambient quartic smooth. The absence of translation symmetries uses the redundant rows $h^2$ and $h y$ for every other variable $y$, including both parameters, with $h$ forced to zero.

In what follows the pinched locus $S\subset D$ is either one of the points or one of the quartics. We construct projective varieties $X[S]$ with normalization $X$ such that a dominant morphism $X[S]\to X[T]$ exists exactly when
$$
 M(S)\subseteq T \quad\text{for some shear }M.
 \tag{1}
$$
This inclusion goes in the opposite direction from the one for restrictions to open complements.

## 3. A projective pinching lemma

We specify the construction because a pinching of a projective scheme need not automatically be projective. We work over a field or over the affine line. Let $X$ be projective over this base, let $J\hookrightarrow X$ be closed and let $q:J\to S$ be finite faithfully flat with $S$ projective. Suppose there are ample line bundles $L$ on $X$ and $L_S$ on $S$ with $L|_J\simeq q^*L_S$. In our applications $q$ is either the union of two copies of $S$ or a split square-zero thickening by an invertible sheaf.

The pushout $X[S]=X\amalg_J S$ exists as a projective scheme. There is a finite surjection $\nu_S:X\to X[S]$, an isomorphism off $J$, with $\nu_S^{-1}(S)=J$ scheme-theoretically. Its functions are exactly those functions upstairs whose restrictions to $J$ come from $S$. A map from $X$ into a scheme factors through $\nu_S$ if and only if its restriction to $J$ factors through $q$. See [Ferrand pushouts in the Stacks Project](https://stacks.math.columbia.edu/tag/0ECH) for the general construction.

Here is the section ring argument. Replace the two ample lines by common high powers so that restriction from $X$ onto $J$ is surjective on sections of every positive power, by Serre vanishing. Let $A,C,B$ be the section rings for $X,J,S$ respectively, using the indicated lines. The ring $B$ embeds in $C$, and $C$ is a finite $B$-module by coherence of $q_*\mathcal O_J$ and the projective section module theorem. Form the graded ring
$$
 H=A\times_C B\subseteq A .
$$
The quotient module $A/H$ maps into $C/B$ by restriction. Every homogeneous element of $B$ of positive degree lifts to $H$. Let $B'$ consist of the base scalars and the positive-degree part of $B$. Then $B$ is finite over $B'$ since its degree-zero part is finite over the base. So $B'$ is Noetherian by Artin–Tate. The image of $A/H$ in $C/B$ is a $B'$-submodule, hence finite. Thus $A$ is finite over $H$, and $H$ is finitely generated over the base by Artin–Tate again.

Now $\operatorname{Proj}H$ is projective by passing to a Veronese. The resulting finite map from $\operatorname{Proj}A$ is surjective by integrality. On every homogeneous chart of positive degree, localization and taking degree zero give exactly the affine fibre product of the three rings, with restriction onto the ring of $J$ surjective. The latter follows from surjectivity in positive degrees before localization. These are the affine pushout charts, proving the assertions.

In our families $X,J,S$ are flat over the parameter line. On each affine chart the structure ring of the pushout is the kernel of the surjective difference map from the direct sum of the rings of $X$ and $S$ to that of $J$. Flatness gives flatness of the kernel and preserves the description under arbitrary base change. In particular the individual fibres are the stated pinchings. They are geometrically integral because the function rings inject into those upstairs and the finite maps from the geometrically integral normalization are surjective. Normality of $X$ and the isomorphism away from $J$ prove the normalization assertion on each fibre.

## 4. Two branches

Take $J$ to be the disjoint union of $S\subset D$ and its matching copy in $D'$, with $q$ identifying the two copies. For $L$ take the negative of the sum of all exceptional divisors, tensored as a line bundle with the pullback of a sufficiently high power of an ample line bundle on the abelian variety. This is ample by relative ampleness for the blowup. On both point exceptional divisors it restricts to $\mathcal O(1)$, so §3 applies with $L_S=\mathcal O_S(1)$, also over the parameter line.

Outside $S$ the resulting variety is smooth. At a geometric point of $S$ its completed local ring is
$$
 k[[y,u]]\times_{k[[y]]} k[[y,v]],
$$
where $y$ denotes parameters on $S$ and $u,v$ are the normal parameters in each smooth branch. Indeed completion of the finite pushout sequence in §3 gives the product of the completions upstairs with the two restrictions required to coincide. This ring is singular, since both sets of normal parameters survive in the cotangent space. Seminormality also follows directly. If a rational function has square and cube in the pinched ring, it is integral and regular upstairs. Its two restrictions have equal squares and equal cubes, so they agree on the reduced scheme $S$. Thus the function belongs to the pinched ring, as required by the square and cube criterion for seminormality.

A dominant morphism $X[S]\to X[T]$ lifts uniquely to a dominant endomorphism $M$ of $X$ by the universal property of normalization applied after composing with $\nu_S$. This is one of the shears by §2. Conversely $\nu_T M$ descends precisely if the two matching copies of $S$ have equal images as maps to $X[T]$. Since $M$ is an automorphism and acts identically in the two sets of projective coordinates, the matching images must be in the two copies of $T$, and this condition suffices. We obtain exactly (1).

## 5. One branch

Use only the exceptional divisor $D$ at the origin. Write $2D$ for its first infinitesimal neighborhood. There is a retraction
$$
 \lambda:2D\longrightarrow D
$$
equivariant for all shears, identifying the neighborhood with the first neighborhood of the zero section in the total space of $\mathcal O_D(-1)$.

Indeed on the elliptic curve of the open model use the uniformizer $-x/y$ at the origin in Weierstrass coordinates. Inversion negates it. Use this uniformizer in each factor to obtain coordinates étale at zero on the elliptic power. Blowing up in these coordinates gives the indicated neighborhood since blowup commutes with étale base change and the coordinates identify the formal neighborhoods of the origins. Every shear commutes with inversion, so its expansions are its linear terms plus terms of order at least three. In a blowup chart a tuple of coordinates is $t v$ with one coordinate of $v$ equal to one. The image has the form $t Mv+O(t^3)$. Ratios in any valid target chart are the ratios of $Mv$ modulo $t^2$. Thus the projection to the direction is equivariant even on $2D$, proving the assertion.

Take $J=\lambda^{-1}(S)$ and $q=\lambda|_J$. It has function sheaf $\mathcal O_S\oplus\mathcal O_S(1)$ with square-zero second summand. The ample line of §4 restricts on $2D$ to $\lambda^*\mathcal O_D(1)$. The pullback from the abelian variety is trivial there by trivialization near the origin, and the ideal of the zero section of the tautological line is the pullback of its dual. Again §3 applies, also in families.

At a geometric point of $S$, use parameters $y$ on $S$, normal parameters $u$ to $S$ inside $D$, and the radial coordinate $t$. The completed local ring is
$$
 \{F\in k[[y,u,t]]\mid \partial_t F(y,0,0)=0\}.
$$
Indeed this is the condition that the restriction modulo $(u,t^2)$ come from $S$. It is singular since the cotangent space includes the independent classes of $y,u,t^2,t^3$. Elsewhere the variety is smooth. The finite normalization is bijective on geometric points after every field extension, hence is a universal homeomorphism.

As before every dominant morphism lifts to a shear $M$. If $M(S)\subseteq T$, equivariance of $\lambda$ shows that $M$ carries the corresponding square-zero neighborhood over $S$ into that over $T$, respecting their projections. Thus $\nu_T M$ descends. Conversely if a point of $S$ maps outside $T$, then $\nu_T M$ is a local isomorphism there, so its restriction to the nonzero infinitesimal radial direction cannot factor through $q$. This proves (1) again.

## 6. Conclusions and limits

In either construction take $U_i=X[p_i]$ and $V_j=X[Z_j]$. Equation (1) and §2 give the required arrows. Inclusion between two quartics forces equality by irreducibility and dimension. A quartic cannot map into a point under an automorphism, so there are no arrows in the reverse direction.

Each dominant map is birational by the lifted description. It is proper and has finite fibres since its composite with the surjective normalization is finite. Thus it is finite. It is an isomorphism away from the images of the pinched loci and their transforms under the lifted automorphism, all of codimension at least two. In the one-branch case every dominant map is bijective on geometric points by the normalization diagram. It is a universal homeomorphism and gives a homeomorphism of complex points by compactness and Hausdorffness.

The point and quartic loci are flat families over the affine line since both are obtained by translating fixed loci by automorphisms of the exceptional projective space. Their copies and square-zero neighborhoods are flat as well. Hence §3 gives the claimed fixed flat projective families. For the decision lower bound their equations can be fixed once and then specialized at the input integer. Use a relation with a computably enumerable complete row for the fixed-source assertion, or a complete column for the fixed-target assertion.

To obtain arbitrary codimension, first fix the points and quartics in the projective space of §2. Repeat the construction of the open model's shear group with extra zero labels in its diagonal matrix. Each new label adds two elliptic coordinates, one in $a$ and one in $b$, on which the shears act trivially. The additional centres in that construction ensure that the full group of dominant endomorphisms is still precisely the prescribed shear group. The new exceptional projective spaces contain copies of the old projective spaces by setting the extra tangent coordinates to zero. These copies are invariant, with exactly the old action. Keep the same loci inside those copies and pinch as before. Each extra label raises the ambient dimension by two and leaves the dimensions of the singular loci unchanged. In §5 the additional normal parameters simply join $u$. Thus (1) and all the conclusions persist with the stated codimension improvement.

The failure of normality has a precise role. A finite birational morphism to a normal variety is an isomorphism by integral closedness. In the present models every dominant map is finite birational, and the missing branch identifications or missing first-order functions are exactly what permits strict incidence.
