# Smooth schemes of actual extensions at every dimension

The same smooth rational cubic can carry arbitrary nested arithmetic tests on extensions of its marked linear spaces. **Every parameter space answering these tests can be smooth, geometrically integral and canonically polarized.** We use no conjectural height bound. The geometric fundamental group comes from a product of curves.

## 1. Statement

Fix a projective scheme $B$ over $\mathbb Q$, projective morphisms $Y_1,\ldots,Y_n\to B$, and an integer $b\ge1$. Call a field admissible if it is an extension of degree at most $b$ of a purely transcendental extension of $\mathbb Q$ in finitely many variables, including zero variables.

There are a smooth rational Fano cubic $C/\mathbb Q$, a closed immersion of $B$ into a scheme of linear spaces $t\mapsto L_t$ on $C$, and an open $U\subset B$ containing all admissible points and all real points, with the following properties. Denote by $I_k$ the full relative scheme of linear spaces in $C$ containing $L_t$ with dimension $\dim L_t+k$.

* For $1\le k\le n$, $I_k$ over $U$ is smooth projective with geometrically integral fibres of arbitrarily large dimension and ample canonical bundle. There are no larger extensions.
* For admissible $F$ and $t\in B(F)$,
$$
 I_k(t)(F)\ne\varnothing\quad\Longleftrightarrow\quad
 Y_i(t)(F)\ne\varnothing\ \text{for some }i\ge k.
$$
* For every number field $K$ and $t\in U(K)$, every $I_k(t)$ has index one and a nonempty étale Brauer–Manin set. These properties require no degree bound on $K$.
* On each such fibre the geometric fundamental group and the Brauer group are those of a fixed product of curves, via projection. The descended adelic points constructed below have constant projection to this product.

These are actual extensions inside $C$, with no change of polarization between steps. Compare the singular construction for arbitrary ordered fields in [Incidence](../IntegralExtensions/README.md). The field ranges are different.

## 2. A product with only finitely many accessible points

For the rational case one can take the elliptic curve $E$ given by $y^2=x^3-x$. Its rational points are the origin and the three points of order two by Fermat's right triangle theorem. Indeed a rational point with $y\ne0$ gives a rational right triangle of area one with legs of absolute values $(x^2-1)/y$ and $2x/y$. There is no nonconstant rational map from a projective space to $E$, by restriction to lines and Riemann–Hurwitz. Thus this choice works for $b=1$.

For arbitrary $b$ take a smooth plane curve $E$ with a rational point $o$ and geometric gonality greater than $2b$, for instance a Fermat curve of degree greater than $2b+1$ with equation $X^d+Y^d=Z^d$. To see the gonality bound, any $m\le d-2$ distinct points impose independent conditions on canonical forms of degree $d-3$ by products of separating lines. Riemann–Roch then forbids a moving divisor of this degree with distinct support, as a general fibre of a separable map would be.

Recall the bounded-degree finiteness argument of Frey, *Curves with infinitely many points of fixed degree*. For $1\le m\le b$ the Abel map from $\operatorname{Sym}^m E$ to the degree-$m$ Picard variety has at most one geometric point per fibre by gonality. Identify the target with the Jacobian using $mo$. If the image had infinitely many rational points, Mordell–Weil and Faltings' Mordell–Lang theorem would give a translate of a positive-dimensional abelian subvariety inside that image over the algebraic closure. Take the two divisors corresponding to opposite translates about its centre. Their sum varies in a fixed linear system of degree $2m$, since a fixed effective divisor admits only finitely many decompositions. This contradicts gonality. Hence all degree-at-most-$b$ points belong to a fixed finite reduced subscheme $T_0$ of $E$ containing $o$.

An admissible point gives a closed point of degree $m\le b$ over the underlying rational function field, hence a rational map from projective space to $\operatorname{Sym}^m E$. The composite with the Abel map is constant since abelian varieties contain no rational curves. The original map is constant by the fibre assertion. Thus every admissible point belongs to $T_0$. Take
$$
 A=E^R,\qquad T=T_0^R,\qquad a_0=(o,\ldots,o).
$$
For the elliptic choice use the reduced rational points for $T_0$. Only finiteness is needed, with no effective enumeration in the general case.

## 3. Prescribing the matrix over the finite set

Let $Z$ be the finite scheme of [Towers, §2](../LinesAndFieldsOnCubics/Towers.md) with its primes larger than $b$. It has no admissible points, has points everywhere locally and supplies zero-cycles of two coprime degrees. This part of that argument is elementary. Adjoin $B\times Z$ to $Y_n$ by disjoint union. Embed the resulting $Y_i$ in disjoint coordinate blocks in $B\times\mathbb P^N$, with $N\ge1$. Let $T_j'$ be the union of the blocks $Y_i$ for $i\ge j$. Write down equations for each $T_j'$ of common base degree $e$ and common projective degree $d\ge1$, by multiplying generators by all complementary monomials as in [Incidence, §1](../IntegralExtensions/README.md).

Arrange these equations into an $m$ by $n$ matrix $F(t,x)$ with each column $j$ supported on separate rows and containing the equations of $T_j'$. Pad by zero rows until $m>\max(n,N+1)$ and $m\ge n(N+1)$. Choose $R$ so large that
$$
 R-mn>N+n^2+5.
$$
Put $P=A\times\mathbb P^N$ and $M=L\boxtimes\mathcal O(d)$, with $L$ a sufficiently high power of a very ample bundle on $A$. Choose a section $\ell$ of $L$ nonzero at $a_0$ and zero at the other points of $T$. Choose an $m$ by $n$ matrix $G$ of sections of $M$ with the following restrictions.

* On $a_0\times\mathbb P^N$ it vanishes identically.
* At the remaining points of $T$, after trivializing $L$ there, each column in its own block contains all $x_i^d$, with zeros elsewhere. Hence the matrix has full column rank at every projective point of these slices.

These affine conditions are defined over $\mathbb Q$. Large powers of the very ample bundle give the required interpolation. More precisely one may prescribe first jets at the finite set $T$, by Serre vanishing for its doubled ideal. Sections vanishing on $T$ generate at every point off $T$, by global generation of the twisted ideal.

We can choose a single rational $G$ such that for every $1\le k\le n$ the incidence on $P\times\operatorname{Gr}(k,n)$ given by $G(p)W=0$ is smooth of codimension $mk$. Away from $T$ the allowed variations generate the bundle of equations
$$
 \mathcal V_k=(M\boxtimes\mathcal S_k^\vee)^{\oplus m},
$$
where $\mathcal S_k$ is the rank-$k$ tautological bundle. The universal zero set there is an affine bundle over the ambient open. Generic smoothness for its projection to the coefficient space yields the assertion on that open, allowing empty fibres. Above $a_0$, at fixed $x,W$, derivatives in the $R$ curve directions range over all maps to the $mk$-dimensional equation space by first-jet interpolation and restriction to $W$. Rank loss costs $R-mk+1>N+k(n-k)$ conditions. Incidence dimension excludes it everywhere over $a_0$. The remaining prescribed slices have no zeros. Intersect the finitely many dense opens and use rational density. Nonemptiness holds because the entire slice above $a_0$ is present.

## 4. Perturbation retaining all required parameters

In projective coordinates $t$ on the base choose a homogeneous form $h(t)$ of degree at least $e$ with no real zero and no zero over any extension of $\mathbb Q_p$ of degree at most $b$, for a fixed prime $p$. Here are details ensuring both properties. Take a prime $l$ greater than $b$ and the number of coordinates. Over $\mathbb F_p$ restrict the norm of the degree-$l$ field to the span of as many independent basis elements as there are coordinates. After extension of the residue field by any degree at most $b$, this norm still has no nontrivial zero since the fields are linearly disjoint. Lift its coefficients integrally to a form $h_0$. Use
$$
 h=\left(h_0^2+p\sum_i t_i^{2l}\right)^u
$$
for large enough $u$. On normalized integral coordinates over the local fields in question, $h$ is a unit. Raise the base degree of $F$ to $\deg h$ by complementary monomials **before** fixing $m,R,G$, retaining the notation $F$.

Consider the family of matrices
$$
 D(t,p')=h(t)G(p')+\epsilon\,\ell(a) F(t,x),
 \qquad p'=(a,x)\in P.
$$
The symbol $p$ above denotes only the chosen prime. Take $\epsilon$ rational, nonzero, sufficiently small both in the real and the $p$-adic absolute values. There is an open $U$ where $h$ is nonzero and all the incidence fibres
$$
 J_k(t)=\{(p',W):D(t,p')W=0\}
$$
are smooth of the expected codimension. Indeed rank loss on the zero locus is closed and projects properly to the coefficient space. The good locus of tuples contains $G$. It contains a principal open about $G$, so it suffices to keep a single polynomial in the coefficients nonzero. The coefficients of $\ell F/h$ are bounded on the compact real parameter space and uniformly bounded on normalized integral coordinates at the indicated local fields. The latter follows from the unit property. Polynomial continuity, or the ultrametric triangle inequality applied to the difference from the value at $G$, gives the claim with one $\epsilon$. Weak approximation supplies this choice.

This includes all real points and all points over number fields of degree at most $b$, by completion at $p$. It also includes every admissible point. Otherwise spread the map to the closed complement out over a nonempty open of a finite cover of affine space of degree at most $b$, using a primitive element and clearing denominators. Shrink the affine space until this cover is finite étale and the map is everywhere defined on it. A rational point of the affine open now gives a point of the complement over a number field of degree at most $b$, a contradiction.

Over $U$ the relative Jacobian criterion gives smoothness, including over nonreduced bases. Nonemptiness of all fibres also follows from the prescribed $Z$ at $a_0$. An admissible point must project to $T$ by §2, hence to $a_0$ by the rank condition. On that slice its matrix kernel is spanned by the coordinate vectors whose columns vanish. These indices form an initial segment, so a $k$-plane exists exactly when $x\in T_k'$. This proves the desired test for $J_k$. Conversely the inclusion of $Z$ and the fixed coordinate $k$-plane give a morphism $Z\to J_k(t)$ after any base change, supplying the stated index and local points.

## 5. Lefschetz comparison and descent

Fix a geometric fibre and write $X=P\times\operatorname{Gr}(k,n)$ and $J=J_k(t)$. Adjunction for the displayed equation bundle gives
$$
 K_J=\left((K_P\otimes M^{mk})\boxtimes
        \mathcal O_{\rm Pl}(m-n)\right)|_J .
$$
This is ample since $K_A$ is nef, $dmk>N+1$ and $m>n$. The fibre dimension is $R+N+k(n-k)-mk$.

We give the topological comparison because the equation bundle need not be ample on the Grassmannian. Over the complex numbers let $s$ denote the regular section cutting out $J$. Equip $M$ with a metric of positive curvature and the Grassmannian factor of the bundle with any Hermitian metric. On $X\setminus J$ use the exhaustion
$$
 \phi=-\log\|s\|^2 .
$$
Along the $P$ directions its Levi form has at least $h_*=R+N-mk+1$ positive eigenvalues. Indeed with the Grassmannian point fixed it is the curvature of $M$ minus the pullback of the Fubini–Study form by the projective tuple of $mk$ local coefficients. The latter has rank at most $mk-1$.

For detail, near $J$ the squared norm is Morse–Bott with nondegenerate positive normal Hessian by regularity. Thus there are no critical points there off $J$, and sufficiently small sublevel tubes retract to $J$. Perturb $\phi$ to a Morse function away from this tube by a sufficiently small smooth perturbation supported in a compact set. The Levi bound persists there by compactness. If $D_X=\dim X$, each real Morse index is at most $2D_X-h_*$. A negative real subspace of larger dimension would intersect its complex rotation in a complex subspace of dimension greater than $D_X-h_*$, contradicting positivity of the Levi form on some vector there. Reading the ordinary Morse handle attachments in reverse, $X$ is obtained up to homotopy from the tube by attaching cells of real dimension at least $h_*$. In particular $J$ is connected, its fundamental group maps isomorphically to that of $X$, and restriction gives isomorphisms on integral cohomology through degree two. The same proof works after finite étale pullback on $A$.

Smoothness and geometric connectedness give geometric integrality. Comparison over the complex numbers gives the same étale fundamental group and finite-coefficient cohomology comparisons in characteristic zero, using invariance under algebraically closed extension. For the Picard comparison, the integral cohomology isomorphisms in degrees one and two respect Hodge structures. Hence the induced maps on structure-sheaf cohomology in those degrees are isomorphisms. The exponential sequence and GAGA give the Picard isomorphism. Equivalently one may check it on the connected Picard varieties and Néron–Severi groups after extension to the complex numbers. The Kummer sequence now gives the geometric Brauer isomorphism.

For number fields these comparisons give an isomorphism on Brauer groups over the ground field as well. Explicitly, for every positive integer $a$ the geometric cohomology comparison with $\mu_a$ coefficients through degree two gives the absolute comparison through degree two by Hochschild–Serre. The exact sequence for descent of invariant geometric line bundles to the obstruction in the ground-field Brauer group gives the absolute Picard comparison. Apply Kummer once more and take torsion. Projection $X\to A$ induces an isomorphism on Brauer groups by the projective space and split Grassmannian factors. Indeed these factors have only hyperplane generators in geometric degree two, already accounted for by rational line bundles, and vanish in degree one. The same conclusion follows by smooth proper birational invariance from their rational charts.

The geometric fundamental group comparison, followed by the fundamental group exact sequence over the number field, shows that every finite étale torsor on $J$ is pulled back from $A$. Take the adele supplied by $Z$ at $a_0$. For any such torsor twist on $A$ by the fibre at $a_0$ to obtain a rational lift of $a_0$. This gives an adelic lift on the pulled-back torsor with constant projection to the chosen lift. The connected component of the twisted cover of $A$ containing this rational lift is geometrically connected, since it is smooth connected and has a rational point. Applying the comparison again over this finite étale cover shows that every Brauer class on the corresponding component upstairs comes from the cover of $A$. The lifted adele is orthogonal by reciprocity. This proves survival under étale Brauer–Manin descent. We make no claim that every adele survives.

## 6. Actual extensions on a rational cubic

Take the family $J_1$ over $B$ before restriction to $U$. Embed $P$ by a sufficiently high power of a very ample bundle, and use the Segre embedding with $\mathbb P^{n-1}$ in degree one on the second factor. We detail why a suitable embedding has exactly the required quadratic equations and no horizontal lines. Begin with any projective embedding of $P$ and write bihomogeneous ideal generators of $J_1$ in the ambient product with the base. The matrix equations are linear in the last factor. More explicitly, after twisting by a large power of the hyperplane bundle on $P$, the inverse of $M$ becomes globally generated with that twist. Multiply the matrix equations by a generating set of these sections. Their coefficients on $P$ lift to homogeneous ambient forms by Serre vanishing for large twists. Include equations of $P$ as well. Hence all equations have last degree at most one.

Use a Veronese of sufficiently large degree $a\ge2$ on the first embedding. Multiply the equations by complementary monomials to degrees $(2a,2)$ in the two projective factors and to common base degree. They become quadrics in the new Segre coordinates. The Segre minors and the Veronese quadrics on every column recover the ambient embedded product of projective spaces. These equations recover the ideal sheaf on charts, including nonreduced tests. The construction of [Incidence, §3](../IntegralExtensions/README.md) using [Simultaneous](../LinesAndFieldsOnCubics/Simultaneous.md) now applies with no additional relative Veronese. In particular the one-step scheme in its extension coordinates is precisely $J_1$. Every projective linear space on it projects constantly to $P$ since the first degree is multiplied by $a\ge2$. In families the projection descends along the associated projective bundle by the argument there. The remaining condition on a rank-$k$ subbundle is exactly $DW=0$. Thus $I_k=J_k$ as schemes over the base, proving the theorem.

## 7. Two decision consequences

Take $B$ to be the product of coefficient spaces of a fixed number of smooth projective cubic inputs of fixed dimensions at least two, with one extra parameter line. Use the full projective coefficient spaces in the construction, and test only smooth input equations. Let $\mathcal X$ be the product of the universal cubic families over $B$. Set $Y_1=\mathcal X$. For $i\ge2$ use $\mathcal X$ times the pullback of the labelled projective family for the $(i-1)$-st membership in [Profiles, §§2–4](../LinesAndFieldsOnCubics/Profiles.md), using only the rational integer definition there and the arithmetic label construction. No height comparison is needed. With nested computably enumerable memberships the theorem recovers each test at its prescribed level. The first extension is equivalent at every rational parameter to simultaneous rational solubility of the cubic inputs, decidable by projective charts using [the Astra cubic manuscript, Theorem III](https://github.com/elliotglazer/astra-6-3-math/blob/cubic-surfaces-v1.0.0/cubic-surfaces/manuscript/cubic-surfaces.pdf). The second can encode any computably enumerable set even for fixed soluble inputs. Every level is smooth at every rational parameter, including negative instances, with the index and descent properties just proved.

A different ambient geometry is possible for the first extension if the inputs are fixed soluble. Apply the theorem with $n=1$ to obtain a smooth family $S$ over the good open with the desired undecidable point test. Use the entire projective model over $B$ for the following embedding. Place $S\times\mathbb P^1$ in a relative projective space by a sufficiently high Veronese on the first factor and degree one on the second, giving a quadratic presentation by §6. Adjoin a disjoint rational section in its own coordinate block, adding the cross-block products. Apply [Confinement](../QuadraticConfinement/README.md) with degree bound one to this union. The resulting smooth complete intersection of quadrics $H$ contains the rational section. Its line scheme is exactly $S$ by confinement and the projection argument of §6. Apply [Simultaneous](../LinesAndFieldsOnCubics/Simultaneous.md) to $H$ without changing its quadratic embedding. On the common good open the first extension is now a smooth geometrically simply connected complete intersection of dimension at least four with a rational point and ample canonical bundle. The second is $S$ itself, with undecidable point existence and smooth geometrically integral fibres. This variant only asserts simple connectivity at the first level.
 
## 8. Simultaneous bounded curves and common fields

The simply connected first stage also works with the **entire** smooth hierarchy above it. In the first construction of §7 use soluble fixed inputs. Take the embedding of $J_1$ in §6 with $a>D$ for any prescribed $D\ge1$. Adjoin an isolated rational section in a disjoint block and apply quadratic confinement through degree $D$ to the union, then use the simultaneous cubic construction as before. The first extension scheme is the resulting smooth complete intersection $H$ with a rational point. Every extension scheme of size $k\ge2$ is still precisely $J_k$, since confinement preserves all positive-dimensional linear spaces in the given embedding. The conclusion on smoothness holds at all rational parameters. We only require real base points to be retained in this use of confinement.

At rational parameters, existence of an extension of size two is now equivalent to existence of a geometrically integral curve over $\mathbb Q$ in $H$ of degree at most $D$, with no genus bound. Indeed its normalization gives a stable map geometrically, so confinement places the curve inside $J_1$. The degree bound makes its projection to $P$ constant. The projected point descends to $\mathbb Q$ and the corresponding kernel has dimension at least two, so it contains a rational two-space. The converse uses a line.

There is also a common field refinement of the first construction of §7. For the rational decision tests take $b=1$. Adjoin to each positive membership family a constant copy of the smooth surface
$$
 x^3+2y^3+7(z^3+2w^3)=0
$$
before taking its product with the input cubics. This adds no rational witnesses by the valuation argument at seven in [the original extension theorem](../LinesAndFieldsOnCubics/README.md). For fixed input cubics of which $r$ have no rational point, [the joint field theorem](../LinesAndFieldsOnCubics/JointFields.md) applied to them and the additional surface supplies a single degree-$3^{r+1}$ field with full symmetric normal closure disjoint from any prescribed number field. At **every rational parameter on the extra line**, choose the point of the last block supplied by these fixed witnesses. At $a_0$ the entire matrix vanishes there by nesting, even over this larger field. The standard flag therefore gives nested extensions of every size simultaneously. This argument only needs the forward construction at $a_0$ over the larger field. In particular for soluble fixed inputs a single cubic field suffices even when all the higher tests encode undecidable sets.
