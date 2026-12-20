# A smooth hypersurface preserving all nonconstant maps from special varieties

Work over $\mathbb C$. A smooth connected projective variety is **special** in the sense of Campana if for no $b>0$ does its sheaf of $b$-forms contain a line subsheaf of Iitaka dimension $b$. Equivalently one may test saturated line subsheaves by the Bogomolov–Sommese bound. Examples include rationally connected varieties and varieties of Kodaira dimension zero. See [Campana, Special varieties and classification theory](https://arxiv.org/abs/math/0110051).

**Theorem.** Let $S\subset\mathbb P^M$ be any projective scheme, possibly singular or nonreduced. Embed the ambient space linearly in $\mathbb P^N$ with $N>M$ and $N>M+\dim S$. Then for every sufficiently large $d$, a very general hypersurface $X$ of degree $d$ containing $S$ is smooth and has the following properties simultaneously.

* For **every** smooth connected projective special variety $Y$, in arbitrary dimension,
$$
\operatorname{Hom}_{\rm nc}(Y,S)\ \longrightarrow\ \operatorname{Hom}_{\rm nc}(Y,X)
$$
is an isomorphism of schemes, where the subscript denotes nonconstant maps. In particular this identifies all infinitesimal deformations, even when $S$ is nonreduced.
* Every positive-dimensional integral subvariety of $X$ not contained in $S$ is of general type. More precisely, if its dimension is $b$, then on any resolution $f:Y\to X$ of that subvariety the line bundle $K_Y\otimes f^*\mathcal O(-B_b)$ has a nonzero section, for the explicit integer $B_b$ below.
* For any fixed $g_0$, on increasing the lower bound on $d$ if needed, all stable-map stacks of positive degree, genus at most $g_0$, and arbitrary numbers of marks agree for $S$ and $X$ in all degrees at once.

Here is one degree choice. Take homogeneous generators $Q_1,\ldots,Q_h$ of the ideal of $S$ in $\mathbb P^N$, of positive degrees $a_i$. For the empty scheme one may instead use the ambient coordinates. Put
$$
B_b=d-2N+b-2\sum_i a_i+\min_i a_i.
$$
It suffices that $d>\max_i a_i$ and $B_1>0$, with the additional condition $B_1>2g_0-2$ for the stable-map conclusion.

The stable-map problem is treated over arbitrary characteristic-zero fields by David Ganz in [Stable maps of every degree and entire curves on a smooth hypersurface](https://hexagonmath.org/2612.01836v1). The argument here concerns very general complex equations. It applies the universal tangent bundle method of Ein, as explained in [Voisin, Chapter 3, Theorem 3.3](https://webusers.imj-prg.fr/~claire.voisin/Articlesweb/harvard.pdf#page=55), to a projective bundle parametrizing relations. The resulting differential forms control sources of all dimensions, including infinitesimal variations of maps into $S$.

## 1. The differential form forced by a relation

Take very general forms $R_i$ of degrees $d-a_i$ independently on $\mathbb P^N$. Let $f:Y\to\mathbb P^N$ be a morphism from a smooth connected projective variety with image dimension $1\le b\le N-1$. Put $L=f^*\mathcal O(1)$. Suppose that sections $s_i\in H^0(Y,L^{a_i})$, not all zero, satisfy

$$
\sum_i s_i f^*R_i=0.
$$

We claim that
$$
H^0(Y,\Omega_Y^b\otimes L^{-B_b})\ne0.
$$

Discard the zero sections and renumber. Each subtuple of the forms is still very general, and the new value of $B_b$ can only increase. A result with the larger value implies the one with the smaller by multiplication by a nonzero section of a nonnegative power of $L$. In the argument that follows use the indices and bound for the remaining tuple, ordered so $a_1$ is minimal.

Write $E=\bigoplus_i\mathcal O_{\mathbb P^N}(a_i)$, and let $P=\mathbb P(E)$ parametrize **lines**. Use additive notation $A$ for the pullback of the hyperplane class and $H$ for the dual of the tautological line. The projections of the tautological line to the summands give sections $w_i$ of $H+a_i A$. With
$$
T=\bigoplus_i H^0(\mathbb P^N,\mathcal O(d-a_i))
$$
viewed as an affine space, consider the universal hypersurface
$$
\mathcal U=\{(x,[w],R)\in P\times T \mid \sum_i w_i R_i(x)=0\}.
$$
Evaluation is onto at every point of $P$, so $\mathcal U$ is the total space of a vector bundle there. It is smooth, and adjunction gives
$$
K_{\mathcal U}=(d-N-1-\textstyle\sum_i a_i)A-(h-1)H.
$$

The sections $s_i$ give a rational lift to $\mathcal U_R$. Its image closure $Z$ has dimension exactly $b$. Indeed over each point of the image of $f$ the sections, in a trivialization of the line bundles from that point, are constant on each reduced connected component of the proper fiber. Thus the lift on its domain of definition has finite image in each such fiber. Equivalently the sections factor locally over the finite part of the Stein factorization. The generic point of $Z$ has $w_1\ne0$.

## 2. Generators for the tangent bundle

On a coordinate patch $X_0\ne0$ meeting the generic image point and with $w_1\ne0$, the tangent of $\mathcal U$ is spanned by the following twisted global vector fields. A field of cost $J$ means a section of $T_{\mathcal U}\otimes\mathcal O(J)$.

* Fields of cost zero surject onto the tangent of $P$. The linear group on ambient coordinates lifts to the split bundle $E$ and acts on the coefficient space compatibly with evaluation, giving the base directions. The bundle automorphisms adding to the $j$th coordinate a degree $a_j-a_1$ multiple of the first, $j>1$, act on the coefficient space by inverse precomposition. Their differentials supply all directions tangent to the projective fiber when $w_1\ne0$.
* In each summand of $T$, fields of cost $A$ span the kernel of evaluation of that summand at $x$. For $m=d-a_i$, the relations $X_u e_{X_v M}-X_v e_{X_u M}$ with $M$ a monomial of degree $m-1$ are such fields, where $e_B$ varies the coefficient of monomial $B$. They span at $X_0\ne0$ by reducing each monomial to $X_0^m$ modulo these relations.
* There is one more field for each $j>1$, of cost $H+a_j A$. With $e_i$ denoting the coefficient direction for $X_0^{d-a_i}$ in the $i$th summand, take
$$
w_j e_1-w_1 X_0^{a_j-a_1}e_j.
$$
These are tangent by substitution in the equation. Modulo the preceding kernels their values give all remaining coefficient directions satisfying the single scalar relation.

These formulas are global sections of the indicated twists even though spanning is needed only on the specified open. One can choose $X_0$ from the coordinate functions to be nonzero generically on the image.

## 3. Taking the determinant

Let $\nu \colon \widetilde Z\to\mathcal U_R$ be a smooth projective resolution of the image with its map to the fiber. Put $t=\dim T$, $c=N+h-2-b$. The differential in a family supplies a generically nonzero homomorphism
$$
\nu^*\bigwedge^c T_{\mathcal U}\ \longrightarrow\
K_{\widetilde Z}\otimes \nu^* K_{\mathcal U}^{-1}.
$$

Choose a countable algebraically closed field of definition for the original data, and take the coefficients algebraically independent over it. The map $\nu$ and its smooth projective source descend to a finitely generated field over the coefficient field inside $\mathbb C$. Spread them over a smooth parameter variety with this function field, shrinking so the family is smooth and the map to $T$ is smooth by characteristic zero and dominance. After scalar extension the chosen embedding of the function field gives a complex point above $R$ in this open. Take a smooth local slice through that point étale over $T$, by cutting in the relative tangent directions. The total family over the slice has dimension $b+t$ and maps to $\mathcal U$ of dimension $b+t+c$. Along $\widetilde Z$ the differential has full rank generically, since the differential along the fiber does and the slice is étale over $T$. Take its top exterior power and wedge with $c$ ambient tangent vectors. The canonical line of the total family restricts to $K_{\widetilde Z}$ up to a constant line. This gives the asserted homomorphism. No restriction on the field of definition of the tested map $f$ is needed.

Choose $c$ generators from Section 2 with nonzero image under this homomorphism at the generic point. Suppose $q$ are from the last list, indexed by $J\subseteq\{2,\ldots,h\}$, and $u$ are of cost $A$. We obtain a nonzero section on $\widetilde Z$ of
$$
K_{\widetilde Z}\otimes
\nu^*\mathcal O\left(
-\big(d-N-1-\sum_i a_i-u-\sum_{j\in J}a_j\big) A
+(h-1+q)H\right).
$$
Since $u\le c-q$ and $a_j\ge1$,
$$
u+\sum_{j\in J}a_j\le N-1-b+\sum_{j>1}a_j.
$$
The coefficient in the parentheses preceding $A$ is therefore at least $B_b$.

Resolve the rational lift from $Y$ to $\widetilde Z$ by a smooth modification $\mu:Y'\to Y$. Denote the resulting dominant morphism by $\eta:Y'\to\widetilde Z$. The pullback of $A$ along $\nu\eta$ gives $\mu^* L$. The pullback of $-H$ has a nonzero section, since the original tuple $\mu^*(s_i)$ is a section of the pulled-back tautological line. Indeed it lies in that line on a dense open and the quotient bundle is locally free, so the assertion extends everywhere. Pulling top forms back along $\eta$ gives nonzero $b$-forms generically by separability. Multiply the pulled-back twisted form by $h-1+q$ powers of the section of $-H$, and by a section of the excess nonnegative multiple of $A$. This gives a nonzero section of
$$
\Omega_{Y'}^b\otimes\mu^*L^{-B_b}.
$$
It descends to $Y$ by restriction to the isomorphism locus of the modification and extension over codimension at least two on the smooth variety $Y$. This proves the claim.

## 4. Applications to the hypersurface

Take $F=\sum_i Q_i R_i$ and $X=V(F)$. Very general choices of coefficients as above give very general equations through $S$, and conversely a very general such equation has such a lift. Indeed the linear map of coefficient spaces is surjective by generation of the homogeneous ideal. Split it over the countable field of definition and complete independent output coordinates by independent kernel coordinates over that field. Passing from affine equations to projective classes only requires choosing a further generic scalar.

The general equation is smooth. Off $S$ a nonzero $Q_i$ times forms of positive degree separates first jets, so singularity at a point imposes $N+1$ conditions. Along $S$ the forms vanishing on $\mathbb P^M$ allow $N-M$ independent normal derivatives. Both incidence images have closure of smaller dimension than the parameter space by the assumptions on $N$.

For any smooth source mapping to $X$ with image not contained in $S$, take $s_i=f^*Q_i$. On a resolution of a positive-dimensional integral image, the claim gives the asserted canonical section. The pullback of the hyperplane bundle is big on that resolution, so the image is of general type when $B_b>0$.

If $Y$ is special and $f:Y\to X$ is nonconstant with image dimension $b$, **no** nonzero tuple of sections as in Section 1 can satisfy the relation. Indeed it would give a line subsheaf $L^{B_b}\hookrightarrow\Omega_Y^b$ with Iitaka dimension $b$, since $L$ is pulled back from the image by a surjective map and $B_b>0$. Thus the sections $f^*Q_i$ all vanish. On a smooth curve of genus at most $g_0$, the same absence of relations follows from the negative degree of $K_Y\otimes L^{-B_1}$ when $B_1>2g_0-2$. For positive-degree stable maps use this on the normalizations of nonconstant components. On contracted components the sections in any relation are constant after trivializing at the image point. Vanishing propagates through nodes by connectedness.

Finally let such a map deform over a local Artin $\mathbb C$-algebra with maximal ideal $\mathfrak m$, allowing the source to deform flatly as well. If the pullbacks of $Q_i$ vanish modulo $\mathfrak m^v$, their classes modulo $\mathfrak m^{v+1}$ give sections on the special fiber with coefficients in $\mathfrak m^v/\mathfrak m^{v+1}$ by flatness. They satisfy exactly the relation of Section 1, coefficient by coefficient, since the family maps into $X$. Hence they vanish. Inducting from $v=1$ proves scheme-theoretic factorization to all orders.

Apply this to the universal families over the nonconstant Hom schemes and finite type atlases of the stable-map stacks, degree by degree. All Artin reductions at all closed points factor through $S$. Krull intersection in the local rings of the universal family then gives actual vanishing of the ideal there, since every closed point maps to a closed point and the spaces are locally of finite type over $\mathbb C$. Factorization is unique, compatible with base change, and does not change stability or automorphisms. This proves the isomorphisms. $\square$


