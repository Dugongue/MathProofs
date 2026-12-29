# Exact bounded-degree points on varieties of general type

Let $k$ be a number field, $d,N\ge1$, and $X\subsetneq\mathbb P^N_k$ any proper closed subscheme, possibly empty, singular or nonreduced.

**Theorem.** There is a smooth projective geometrically integral $k$-variety $Y$ of general type of dimension **exactly $N$**, with a dominant generically finite morphism $\pi:Y\to\mathbb P^N_k$, such that
$$
 \pi:Y(E)\ \xrightarrow{\;\sim\;}\ X(E)
$$
as sets for every finite extension $E/k(t_1,\ldots,t_s)$ of degree at most $d$, simultaneously for every $s\ge0$. The bijections are induced by the same morphism and hence are natural on these fields over $k$. Moreover we can make the canonical volume of $Y$ arbitrarily large while keeping the generic degree of $\pi$ fixed.

In particular this gives a residue-field preserving bijection of the closed points of degree at most $d$ over $k$. It also preserves, for example, points over function fields of curves admitting maps of degree at most $d$ to the projective line over $k$. The morphism near all the indicated points is étale. Its image as a morphism of projective varieties is the whole ambient projective space. There is no assertion identifying the schemes $Y$ and $X$.

The construction builds on [exact projective rational-point sets over global fields](../ResolutionCrossovers/ExactProjectiveRationalPoints.md). The changes are to control all fields of bounded degree over all rational bases at once, and to increase the canonical volume after resolving by varying a curve cover of fixed degree. For resolution compare the anonymous project *gln*, [characteristic-zero statement](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AlgebraicGeometry/Resolution/Statement.lean) and [main theorem](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AlgebraicGeometry/Resolution/MainTheorem.lean). We need only classical projective resolution in characteristic zero preserving the smooth locus. The existence argument is not effective.

## 1. A curve with a finite list of possible images

Take a smooth projective geometrically integral curve $B/k$ with a point $P\in B(k)$ and geometric gonality greater than $2d$. For example take a prime $l>2d$ and the smooth model of $y^l=f(x)$ with $f$ a split square-free polynomial of sufficiently large degree prime to $l$. Simple zeros give rational totally ramified points, and Riemann–Hurwitz gives genus greater than $(l-1)(2d-1)$ for sufficiently large degree. A geometric map of degree $e\le2d$ to the line together with the degree-$l$ map would be birational onto its image in the product of two lines, since the degree onto the image divides both $l$ and $e$. The arithmetic genus of that image is $(l-1)(e-1)$, a contradiction.


By Frey's bounded-degree point theorem, $B$ has only finitely many closed points of degree at most $d$ (G. Frey, *Curves with infinitely many points of fixed degree*, Israel J. Math. 85 (1994), 79–83). Recall the argument. If infinitely many effective rational divisors of degree $e\le d$ existed, their images in $\operatorname{Pic}^e$ would be distinct by gonality. By Faltings's theorem on subvarieties of abelian varieties their closure contains a positive-dimensional translate of an abelian subvariety. All its points are effective by properness. Add two classes symmetric about one fixed point of the translate. Their sum is fixed but the effective divisors of degree $2e$ so obtained vary, since a fixed divisor has only finitely many subdivisors. This contradicts gonality again.

For a field $E$ in the theorem, the constants algebraic over $k$ inside $E$ have degree at most $d$ over $k$, by linear disjointness from the purely transcendental field. Every $B(E)$ point is constant. Indeed its conjugates over $k(t_1,\ldots,t_s)$ give a rational map from $\mathbb P^s$ into $\operatorname{Sym}^e B$, $e=[E:k(t_1,\ldots,t_s)]\le d$. The map to $\operatorname{Pic}^e B$ is constant, since over an algebraic closure the map on a line joining any two ordinary points extends and abelian varieties contain no rational curves. Each geometric fibre on the symmetric power has at most one point by gonality. Thus all conjugates lie in the support of a constant divisor. In particular the original point lies over the finite list above.

## 2. An auxiliary hypersurface family

Choose homogeneous generators for the equations of $X$. Multiply by all monomials of complementary degrees to give a finite list of forms of one positive degree $a$ with the same vanishing locus. As $X$ is proper in projective space we have at least one nonzero form. Pick a prime $l$ larger than the length of the list, $N+1$ and $d$. Let $L/k$ be a degree-$l$ number field extension, for example by Eisenstein. For every allowed $E$ it remains a field after tensoring with $E$. Indeed the degree $l$ extension over the rational function field and the degree at most $d$ extension have coprime degrees.

Take the norm of a linear combination of the listed forms using linearly independent coefficients in $L$. This gives a nonzero form $F$ whose zeros over every $E$ are exactly $X(E)$. The same norm construction with the projective coordinates gives a form with no projective zero over any such $E$. Raise this latter form to the power $a$ to get $Q$ of degree $m=al=\deg F>N+1$.


On $\mathbb P^N\times B$ take a hypersurface $W$ in the external product of $\mathcal O(m)$ and a sufficiently positive line bundle on $B$. At $P$ prescribe the local equation to first order as
$$
 F+uQ+O(u^2)=0
$$
for a uniformizer $u$ and a local trivialization. Thus $W\to\mathbb P^N$ is étale along the part of the fibre at $P$ where $Q\ne0$.

For $N\ge2$ prescribe at a second closed point of $B$ a smooth degree-$m$ hypersurface, for instance a Fermat hypersurface. For $N=1$ instead prescribe a binary form with a single root of multiplicity $m$ and with derivative in the base direction nonzero at the root, for example $x_0^m+u' x_1^m$ to first order. Take the remaining coefficients general. The conditions are possible by Riemann–Roch. No fibre has identically zero equation since at any unrestricted geometric point this failure imposes at least two independent linear conditions while the point moves in dimension one. The line bundle may be taken positive enough that evaluation at any one further point is surjective subject to the prescribed jets. The open conditions can be met over the infinite field $k$.

In dimension at least two the geometric generic fibre is smooth and integral. Indeed smoothness holds at the specified second fibre, and a smooth positive-degree hypersurface of positive dimension is geometrically connected. In dimension one the generic polynomial stays irreducible over $\bar k(B)$ by Eisenstein at a point over the second mark. There are no vertical components and the hypersurface is geometrically integral by generic reducedness and absence of embedded components. Resolve $W$ projectively to $Y_0$ preserving the smooth locus, and write $f:Y_0\to B$. Its general fibre has ample canonical bundle for $N\ge2$ by adjunction. For $N=1$ the map is finite. The projection to $\mathbb P^N$ is dominant and generically finite. Indeed the equation over each point of $\mathbb P^N$ is a section of a positive-degree line bundle on $B$ and therefore has a zero or is identically zero.

## 3. Filtering the fibres while increasing volume

Fix an integer $e>d+1$. We construct smooth projective geometrically integral curves $\nu:B'\to B$ of degree $e$ with arbitrarily large genus and these properties.

* Above $P$ there is a rational point $P'$ and the rest is a single closed point of relative degree $e-1$.
* Above each other point of the finite list of Section 1 there is a single closed point of relative degree $e$.
* The map is étale above the list and all points where $f$ is not smooth, and also above the second mark.

Indeed take a general divisor on $B\times\mathbb P^1$ of bidegree $(a',e)$, using a line bundle of sufficiently large degree $a'$ on $B$, imposing the indicated separable fibres by binary forms. Over every residue number field irreducible polynomials of the required degrees exist by Eisenstein. At the other required unbranched fibres use any square-free forms. As before interpolation prevents vertical fibres. The divisor is smooth at the prescribed fibres by separability and smooth elsewhere by Bertini, since the system has no base points elsewhere. It is geometrically connected by ampleness, hence geometrically integral. Projection gives a finite map and adjunction gives
$$
 2g(B')-2=e(2g(B)-2)+2(e-1)a'.
$$


Set $Y=Y_0\times_B B'$ and write $\rho:Y\to Y_0$ and $f':Y\to B'$ for the projections. It is smooth since at every point either $f$ is smooth or $\nu$ is étale. The morphism $f$ is flat by dominance and integrality over a smooth curve. Thus there are no vertical components after base change. For $N\ge2$ the generic fibre remains geometrically integral. For $N=1$ the Eisenstein argument still works over $\bar k(B')$ because the cover is unramified at the second mark. So $Y$ is geometrically integral in both cases. Projection to the ambient projective space gives $\pi$ of fixed generic degree, since $\rho$ is finite flat of degree $e$.

For every field $E$ as above, the image of any $B'(E)$ point on $B$ belongs to the finite list of Section 1. Since the constants of $E$ have degree at most $d$, the prescribed fibres force $B'(E)=\{P'\}$. Hence every $Y(E)$ point lies in the fibre identified with $f^{-1}(P)$ and maps into $F=0$. Conversely, each $E$ point of $F=0$ satisfies $Q\ne0$, so it lifts uniquely through the resolution, then uniquely over $P'$. Both the map to projective space there and the subsequent base change along the curve cover are étale at those points. This proves the claim about fields. In particular for a closed point on either side of degree at most $d$, lifting over the residue field of its image and using uniqueness after extension shows equality of residue fields.

## 4. Volume

Fix a very ample divisor $H$ on $Y_0$. For some positive integer $b$, the restriction of $bK_{Y_0}-H$ to the generic fibre has a nonzero section by ampleness of its canonical bundle, or trivially for a zero-dimensional fibre. Extend the section by clearing vertical poles with a fixed divisor $M_0$ on $B$. Thus $bK_{Y_0}-H+f^*M_0$ is linearly equivalent to an effective divisor. Writing $R_\nu$ for the ramification divisor, the canonical divisor formula yields
$$
 bK_Y\ \sim\ \rho^*H+f'^*(bR_\nu-\nu^*M_0)+D
$$
with $D$ effective. Indeed over the branch locus the family is smooth, so the ramification term pulls back from the curve, and elsewhere $\rho$ is étale. Write $T=bR_\nu-\nu^*M_0$. Its degree goes to infinity by Riemann–Hurwitz and Section 3. For positive degree, the first two summands together are ample, being the sum of a finite pullback of an ample divisor and a nef divisor. Consequently
$$
 \operatorname{vol}(K_Y)\ \ge\
 \frac{e H^N+N\deg(T)\,(H^{N-1}\cdot [\text{fibre of }f])}{b^N}.
$$
Here the fibre is taken over a general geometric point, counting the full fibre also when $N=1$. The inequality follows by inclusion of sections after adding an effective divisor and the volume formula for ample divisors. The coefficient of $\deg T$ is positive, proving unboundedness and general type.

The exclusion of the whole ambient space is essential for this formulation. Lifting its generic point over a purely transcendental field would give a dominant rational map from projective space to $Y$, incompatible in characteristic zero with general type.

