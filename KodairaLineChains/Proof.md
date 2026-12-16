# Line chains with abelian or simply connected parameter space of Kodaira dimension zero

An addendum to *Undecidable chains with a smooth irreducible scheme of lines and at most three lines through a point*.

## Theorem

All the conclusions about the hypersurface, curves, incidences and computation in the companion theorem hold with either of the following replacements for the isomorphism type of the scheme of lines.

1. It is a product of elliptic curves. In particular there is no nonconstant rational family parametrized by a projective line, by Riemann–Hurwitz on each factor.
2. It is smooth, geometrically connected, simply connected over the complex numbers and of Kodaira dimension zero.

Thus even with these restrictions, on one smooth projective hypersurface over the rationals, connectivity from a fixed rational point to a computable sequence of rational points by chains of lines is c.e.-complete. There are at most three lines through any geometric point. Given any prescribed positive degree bound one may arrange that every geometrically integral curve up to that degree is a line. In each construction the hypersurface has ample canonical bundle and geometric Picard rank one, and the answers persist over every field extension.

## An integral orbit test

Use the group construction of the companion proof, choosing $h$ even. In detail, the free product $\Gamma=C_3*C_3$ maps onto $B=C_3^2$ with free kernel of rank four. Its index-$h$ subgroup $J$ in that kernel surjects onto the Mikhailova subgroup. All the companion matrices act on the integral lattice $\mathbb Z\oplus\mathrm{Mat}_2(\mathbb Z)^2$, preserving the scalar. Induction gives an integral action on $\mathbb Z^n$ with $n=81h$, a direct sum of copies indexed by the $9h$ left cosets. The vectors $b,b_w$ in the identity summand, zero elsewhere, satisfy
$$
\gamma b=\pm b_w\quad\Longrightarrow\quad \gamma\in J,\quad\gamma b=b_w
$$
by support and the first coordinate. Existence of such an element is therefore the same c.e.-complete word test as in the companion theorem.

Take $E:y^2=x^3-2$ and $P=(3,5)$. This point has infinite order by Nagell–Lutz since $25$ does not divide the discriminant. Integer matrices act on $T=E^n$ by the group law, and $v\mapsto vP$ is injective and equivariant. The marks $bP,b_wP$ avoid $T[2]$.

For the first assertion replace the projective space in the companion construction by $T$ with these marks. Keep the two auxiliary elliptic curves and their translations, marking their origins. This gives the same orbit test since $J$ acts trivially on the auxiliary factors.

## A simply connected replacement

Set
$$
K=(\operatorname{Bl}_{T[2]}T)/\{\pm 1\}.
$$
All the matrix actions lift and descend since they preserve the center and commute with inversion. This quotient is smooth. Indeed at each point of the center use analytic coordinates in which inversion is scalar negation. After blowing up, a radial parameter $r$ changes sign and the direction coordinates are fixed, so the quotient has radial coordinate $r^2$. Since $n$ is even the translation-invariant volume form on $T$ descends away from the exceptional divisors and extends with order $(n-2)/2$ along each, since blowing up contributes $r^{n-1}$ and $d(r^2)=2r\,dr$. Conversely every pluricanonical section pulls back on $T\setminus T[2]$ and extends on $T$ by codimension. Hence every positive plurigenus equals one.

Write $T(\mathbb C)=\mathbb C^n/\Lambda$. Off the exceptional divisors of $K$ the universal cover is $\mathbb C^n\setminus\tfrac12\Lambda$, simply connected by general position. Its deck group consists of translations by $\Lambda$ and reflections $z\mapsto\lambda-z$ for $\lambda\in\Lambda$. Each reflection is represented up to conjugacy by a loop in a punctured neighborhood of the corresponding singularity of $T/\{\pm1\}$, obtained from a small path between antipodes about $\lambda/2$. Such a loop contracts in the resolved neighborhood, which retracts onto $\mathbb P^{n-1}$. These reflections generate the deck group and loops in $K$ can be displaced off the divisors. Thus $K$ is simply connected.

## A free action on the auxiliary factors

In $\mathbb P^8$ take the linear action cycling three triples of coordinates. It admits a smooth invariant complete intersection $Z$ of three invariant cubics over $\mathbb Q$ through the first coordinate point, on which the action is free.

Indeed over an algebraic closure each of the three eigenspaces has dimension three as a vector space. The first coordinate point has nonzero projection to each. Choose eigenbasis coordinates so that all nine coordinates there are one. In these coordinates $z_0,\dots,z_8$ use the three cubics
$$
\sum_{i=0}^8(-1)^i\binom8i i^j z_i^3=0,\qquad j=0,1,2,
$$
where zeroth powers equal one. They are invariant and vanish at the point by finite differences. Any three coefficient columns are independent by Vandermonde. Every common zero therefore has at least four nonzero coordinates, so it avoids all projective eigenspaces and the Jacobian has rank three. This proves nonemptiness of the open set of smooth triples missing the fixed locus in the rational vector space of invariant cubic triples through the specified point. Rational density supplies the asserted rational triple. The resulting $Z$ is simply connected by Lefschetz and has trivial canonical bundle by adjunction.

Use $X=K\times Z^2$, with the two independent cyclic actions on the auxiliary factors through $B$. Mark the images of $bP,b_wP$ in the free quotient locus and use the specified rational point in each auxiliary factor. The orbit test is unchanged by the sign argument and triviality of the $J$-action on the auxiliary factors. The product is simply connected of Kodaira dimension zero by the product formula for pluricanonical sections.

## Assembly

In both cases each cyclic factor acts freely on $X$, and the two orbits through any geometric point intersect only at that point by inspection of the auxiliary coordinates. Thus both endpoint maps are finite étale of degree three and jointly a closed immersion. The sections *The two endpoints*, *Infinitesimal rigidity of the endpoint description* and *A single smooth equation* of the companion proof apply verbatim. They require precisely these quotient properties and smooth projectivity of $X$. They give the entire line scheme $X$, including its infinitesimal structure, and convert the orbit test into the stated line-chain test.
