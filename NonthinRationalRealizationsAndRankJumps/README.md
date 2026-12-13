# Nonthin rational realizations and rank jumps in every real neighbourhood

Use the configuration $\mathcal L_X$ and the double-cover coordinates of *Analytic density of rational realizations of the final ten-point configuration*. We work on the normalized realization surface $S$ over $\mathbb Q$. Thin sets here are contained in a finite union of proper closed subsets and images of rational points under generically finite dominant covers of degree at least two from integral varieties.

**Theorem.** In every nonempty real open of $S(\mathbb R)$, the rational realizations whose smooth $t$-fibre has Mordell–Weil rank at least two form a nonthin subset of $S(\mathbb Q)$. In particular their $t$-parameters form a nonthin subset of $\mathbb P^1(\mathbb Q)$.

The first pencil has generic rank one by [E. Sink, *Line configurations and K3 surfaces*, Table 1 and Computation A.4](https://arxiv.org/pdf/2312.07542v2). Thus the inequality describes a rank jump. The proof of rank at least two below does not use the generic rank computation. For context on nonthin rank jumps over the base see [H. Pasten and C. Salgado, *Non-thin rank jumps for double elliptic K3 surfaces*](https://doi.org/10.1007/s00229-024-01554-2). We impose avoidance of covers on the surface itself and a prescribed real neighbourhood. We use the method of switching elliptic fibrations, as in [J. L. Demeio, *Elliptic Fibrations and Hilbert Property*](https://arxiv.org/abs/1808.09808).

## The two maps

Recall the equations
$$
z^2=x(x+t)Q(x,t),\qquad Q(x,t)=a x^2+b x+c,
$$
where here $a=(t-2)^2$, $b=t^3-4t^2-4t+8$, $c=4(1-t^2)$. In this note $c$ denotes this coefficient. The transverse pencil $k=-x/t$, $w=z/t$ gives
$$
w^2=k(k-1)H_k(t),\qquad
H_k(t)=k(k-1)t^4+4k(1-k)t^3+4(k^2+k-1)t^2-8kt+4 .
\tag{1}
$$

Denote the smooth complete fibres by $E_t$ and $C_k$. Both have genus one generically. Take $(x,z)=(0,0)$ as origin of $E_t$, with $T=(-t,0)$ its other marked branch point, of order two. On $C_k$ the sections $S_\pm=(1,\pm k(1-k))$ differ by a point of infinite order, as verified in the companion proof. Consequently for all but finitely many rational $k$, the rational points are dense in every real connected component of $C_k$ containing either section. We will use the following two ranges.

1. For $0<k<1$ and $0<t<1$ with $H_k(t)<0$, the derivative calculation in the companion proof shows that the point on $C_k$ belongs to a component containing $S_+$ or $S_-$.
2. For $k>1$ we have $H_k(t)>0$ for every finite real $t$, so the two signs can each be continued to $t=1$. To see positivity, expand
$$
H_k(t)=4(t-1)^2+(k-1)t(t^3-4t^2+12t-8)+(k-1)^2t^2(t-2)^2 .
$$
For $t<0$ or $t\ge9/10$ the middle coefficient is positive, since $t^3-4t^2+12t-8$ is strictly increasing and positive at $9/10$. For $0<t<9/10$ the discriminant of $Q$ is $t^3g(t)$ with $g(t)=t^3-8t^2+24t-16$ increasing and negative at $9/10$. Hence $Q$ is positive there. At $t=0$ the value is four.

## A cover cannot be connected and étale along both pencils

We prove the geometric assertion over $\mathbb C$. A cover means the normalization in a finite function-field extension. Suppose a cover of degree $d>1$ induces connected étale covers on the general complete fibres of both maps.

Use the projective double cover $Z$ of $\mathbb P^1_k\times\mathbb P^1_t$ obtained by bihomogenizing the right side of (1) to bidegree $(4,4)$, with the ordinate transforming as a section of $\mathcal O(2,2)$. The branch divisor is reduced. Indeed the generic polynomial in $k$ is separable and there is no vertical factor over $t$. At every finite $t$ the polynomial $H_k(t)$ in $k$ is nonzero, since its constant coefficient $4(1-t^2)$ and quadratic coefficient $t^2(t-2)^2$ never vanish together. At $t=\infty$ its homogenized value is $k(k-1)$. Thus $Z$ has at most isolated singularities and is normal by the hypersurface criterion. Every curve on $Z$ dominates at least one parameter line, since the map to their product is finite. Ramification over a curve would therefore ramify a general fibre of at least one pencil. By [purity of the branch locus](https://stacks.math.columbia.edu/tag/0BJE) our cover is étale over the smooth locus $U$ of $Z$.

The fundamental group of $U$ is an abelian quotient of that of a smooth $t$-fibre. Here are the details in the complex topology. Delete finitely many $t$-values to obtain a smooth proper family over a punctured sphere. Its fundamental group maps onto $\pi_1(U)$, since loops can avoid the deleted curves and points. By the homotopy exact sequence of the fibre bundle, modulo the image of the fibre group the remaining generators are meridians from the punctured base. Each omitted $t$ has a smooth point of $Z$ above it with the map to $t$ submersive. Indeed choose $k$ away from the zeros of the homogenized branch polynomial on this fibre. A local section over a disk there lifts the meridian to a loop contractible in $U$. Connecting paths can be chosen over the punctured base. Thus the quotient is trivial, proving the assertion. The fibre group is $\mathbb Z^2$.

The connected cover is consequently Galois with abelian group $G$ of order $d$. Since its restriction to a general $k$-fibre is connected, the homomorphism from the first integral homology of that fibre onto $G$ is surjective. It is invariant under monodromy around $k=0$, since that monodromy acts by conjugation in the total fundamental group and $G$ is abelian.

This monodromy $M$ has both eigenvalues $-1$. In the untwisted family $y^2=H_k(t)$ the limiting binary quartic at $k=0$ has simple roots $-1,1$ and a double root at infinity. For small $k$, take an arc joining the two roots near $-1,1$, passing through zero and disjoint from the other two roots. Its lift is a simple closed curve with nonzero homology class, since the surface cut along it stays connected via the other two branch points. The arc can be chosen continuously over the disk by small deformations near its ends. Its lifted orientation can also be chosen continuously by starting along the arc at $t=0$ on the sheet $y=2$, since $H_k(0)=4$. Thus untwisted monodromy fixes this class. For (1), making a loop around zero changes the sign of $\sqrt{k(k-1)}$. The deck involution reverses the lifted circle, so $M$ has an eigenvalue $-1$. Its determinant is one by preservation of the intersection form. Therefore $|\det(M-I)|=4$. The quotient $G$ factors through the cokernel of $M-I$, whence $d$ divides four.

There must now be a quadratic subcover, still connected on both general fibres. Write it as adjoining $\sqrt f$ to $\mathbb C(Z)$. On the generic $t$-fibre its divisor is even by étaleness, so half the divisor gives a rational two-torsion class on the elliptic curve over $\mathbb C(t)$. It is nonzero, since a principal half-divisor would make the extension constant on the geometric generic fibre. There is only one nonzero rational two-torsion class. The other two branch points are conjugate roots of $Q$, whose discriminant $t^3g(t)$ is not a square. The class $T-O$ is represented by half the divisor of
$$
\lambda=(k-1)/k=(x+t)/x .
$$
Consequently $f=\lambda h(t)$ modulo squares for some $h\in\mathbb C(t)^\times$. This uses the usual identification of an elliptic curve with its degree-zero Picard group via the rational origin, so equality of the two classes gives a principal difference over $\mathbb C(t)$ itself.

For each $t$, take a component of the fibre through a general unbranched point as above. Along it a uniformizer at that base value has order one, and $\lambda$ is a unit at the generic point. Étaleness implies $h$ has even valuation there, including at infinity. Hence $h$ is a square in $\mathbb C(t)$. The quadratic subcover thus splits on the geometric generic $k$-fibre, a contradiction.

## Avoidance on a transverse fibre

Fix finitely many covers of the surface to avoid. Work on the smooth locus of the double model and impose any birational chart exclusions as proper closed sets. Make the covers finite by normalization, enlarging the closed exclusions to account for discarded loci. A cover without geometrically integral source contributes at most a proper closed set of rational images, since rational points must lie on the intersections of geometric conjugates. For each cover also include its pullback under translation by $T$ in the first pencil, using normalization again. Translation by $T$ is a rational involution defined over $\mathbb Q$ and preserves the first-pencil types below. We can thus avoid both the original images and their translates at an initial point.

For either pencil, if the geometric generic fibre of a cover is disconnected, the cover factors through a nontrivial finite cover of the parameter line by taking the relative algebraic closure of the parameter field. Its rational images can be avoided by excluding a thin set of base values. Otherwise at general parameters the specialized cover of smooth complete curves is geometrically connected and either ramified or étale according to its generic type. These statements follow by normalizing a proper model and restricting to the open of smooth fibres, using geometric connectedness and constancy of genus there. Riemann–Hurwitz gives genus at least two for the ramified type. We discard all exceptional base values, a finite set for each pencil.

Choose a rational $k$ in any desired open interval of one of the two ranges above. Avoid the following conditions.

* Exclude bad parameters, the exceptional set for the infinite-order section difference and the thin $k$-sets coming from covers disconnected along $k$.
* Require $\lambda=1-1/k$ to be a nonsquare.
* Require the branch points of $C_k\to\mathbb P^1_t$ to avoid any prescribed finite set of geometric $t$-values. Each fixed value excludes only finitely many $k$, by the nonvanishing of the polynomial $H_k(t)$ in $k$ checked above, including at infinity.

Such choices exist by Hilbert irreducibility on the line. To impose the interval one can substitute $k=k_0+1/m$ with rational $k_0$ in its interior and use the integral specialization form of Hilbert irreducibility for arbitrarily large $|m|$.

Every cover geometrically connected and étale along the first pencil either was removed by the choice of $k$ or is geometrically connected and ramified on $C_k$, by the geometric assertion. In the latter case [Faltings' theorem](https://doi.org/10.1007/BF01388572) gives only finitely many rational lifts. Thus, after discarding finitely many rational points of $C_k$, an initial point avoids all covers of this first-pencil étale type, including the translations.

We can also avoid any prescribed thin set of $t$-values by removing finitely many points of $C_k$, provided the branch loci of its defining covers of the $t$-line were included in the finite set above. Indeed take smooth complete geometric integral curve covers of the $t$-line. Each ramifies somewhere by Riemann–Hurwitz. Disjoint branch loci ensure each base change to the quadratic cover $C_k$ is geometrically integral, since otherwise its function field would contain the quadratic extension and ramify at its branch points. It remains ramified over $C_k$, so has genus at least two. Apply Faltings again. This handles in particular the disconnected first-pencil types, arbitrary additional thin restrictions on $t$, and all finite exceptional parameters. Proper closed exclusions meet general $C_k$ in only finitely many points.

## Rank from three square classes

Let $Q_k$ be the initial rational point on $E_t$ obtained on $C_k$. We show that a further exclusion of finitely many points of this same $C_k$ suffices for rank at least two. Use
$$
X=tc/x,\qquad Y=tc z/x^2,\qquad
Y^2=(X+c)(X^2+tbX+t^2ac).
$$
The rational two-torsion has dimension one over $\mathbb F_2$ if $t^3g(t)$ is nonsquare. For the descent homomorphism to $\mathbb Q^\times/\mathbb Q^{\times2}$ at $T$ use $X+c$, with value one at the origin and $c Q(-t,t)$ at $T$. To verify the homomorphism, translate the abscissa to $W=X+c$, so the equation reads $Y^2=W(W^2+\ell W+m)$. The three $W$-values of an intersecting nonvertical line avoiding $T$ have square product given by the square of the intercept. Through $T$ the other two have product $m$, and opposite points have the same class. This includes tangent lines by multiplicity.

For the section $P=(-1,t(t-1))$, the point $T$, and $Q_k$, respectively, the values modulo squares are
$$
1+t,\qquad 1-t^2,\qquad \lambda(1-t^2).
$$
Any nonempty product is a nonsquare in $\mathbb Q(t)$, by valuations at $1,-1$ and the nonsquare constant $\lambda$. Exclude rational $t$ making any product a square, and exclude square values of $t^3g(t)$. Constant nonsquare cases need no exclusion. Each remaining quadratic cover has branch locus contained in the fixed set of $0,1,-1,\infty$ and roots of $g$, **independent of $k$**. Include these in the branch avoidance when choosing $k$. Thus the preceding argument discards only finitely many points from $C_k$. The three independent classes give dimension at least three for $E_t(\mathbb Q)/2E_t(\mathbb Q)$. The Mordell–Weil theorem and the two-torsion dimension now give rank at least two.

## Reaching the specified real open

Shrink the target inside the smooth double chart with nonzero ordinate, away from the exceptional parameters and proper closed sets. As in the density proof, the rational branch points $0,-t$ meet all real components of the target $t$-fibre except possibly when $0<t<1$ and both roots of $Q$ are in $(-t,0)$. These root and component conditions persist locally.

If the target is on the exceptional middle oval, choose $k$ in the first range close to the target $-x/t$. At the target $t$ the same sign of $w$ gives a nearby point of $C_k$ in the desired open. Its component contains a rational section. Rational points there are dense, so choose $Q_k$ arbitrarily close after all the finite exclusions just described.

Otherwise choose $k>1$ in the second range. The rational points on $C_k$ can approach the desired $t$-value, since $H_k(t)>0$ and either sign lies on a component with a rational section. Choose $Q_k$ after the finite exclusions with $t$ close enough that the required real open meets its $E_t$. If $0,-t$ meet both components, one of $Q_k,Q_k+T$ lies on the desired component. If the exceptional middle oval exists but the desired component is the exterior one, $x=-kt<-t$ already puts $Q_k$ on the exterior component.

Call the selected point $B$. It avoids the images of all first-pencil étale covers by construction. For a connected étale cover of $E_t$ of degree $d$, its rational image is either empty or a coset of a subgroup containing $dE_t(\mathbb Q)$. Indeed choosing a rational point on the source makes the map an isogeny up to translation, and its dual gives the inclusion. Take an even common multiple $N$ of these degrees. For any infinite-order $R\in E_t(\mathbb Q)$, the points
$$
 B+jNR,\qquad j\in\mathbb Z
$$
still avoid all these images and are dense in the chosen real component. The disconnected first-pencil types have been avoided by the choice of $t$. All ramified first-pencil covers have only finitely many rational points over this fibre by Faltings, and closed exclusions remove only finitely many further points. A remaining point is therefore in the required real open, outside the entire specified thin set, and on a fibre of rank at least two.

This proves the assertion on the surface. It also proves the assertion on the parameter line, either by the extra thin restrictions allowed on $t$ or by pulling back covers of the line using geometric integrality of the generic fibre.
