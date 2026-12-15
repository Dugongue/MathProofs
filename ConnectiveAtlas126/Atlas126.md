# A formulation issue in the Fano counting problem

The [ProofAtlas ranking, edition 36 with status correction 5](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json), gives entry 126 a universal formulation. Its exact target asks for a Zariski open subset of a smooth Fano variety over a number field on which the anticanonical counting function satisfies
$$
 N(U,B)\sim c B(\log B)^{\rho(X)-1}.
$$
It specifies neither a thin exceptional set nor a base extension, and does not prescribe a particular leading constant. The symbol $\sim$ is understood as a ratio tending to one. The argument below applies to that formulation. Its substantive counterexample is the classical one of Batyrev and Tschinkel.

## A first obstruction

Over $\mathbb Q$ the conic $x^2+y^2+z^2=0$ is smooth, geometrically integral and Fano, since adjunction gives $-K=\mathcal O(1)$. Its Picard rank is one by passage to the projective line over the algebraic closure and the nonzero hyperplane class. It has no real point. Thus the count on every open is zero. A nonzero leading constant is impossible and a zero leading constant makes the stated ratio undefined.

## A counterexample with dense rational points

Take $K=\mathbb Q(\omega)$ for a primitive cube root of unity $\omega$. In $\mathbb P^3_x\times\mathbb P^3_y$ let
$$
 X=\left\{\sum_{i=0}^3 x_i y_i^3=0\right\}.
$$
Over $y$ this is the projectivization of the rank-three kernel of the surjection $\mathcal O^4\to\mathcal O(3)$ with entries $y_i^3$. Hence $X$ is smooth and rational, and the projective bundle formula gives $\rho(X)=2$. Adjunction gives $-K_X=\mathcal O_X(3,1)$, an ample bundle. Use the number-field height $H(x)^3H(y)$, with the local absolute values normalized for Haar measure. Equivalent choices differing by bounded factors give the same lower bound up to constants.

Fix any nonempty Zariski open $U\subset X$. The projection to $x$ is dominant. The image of $U$ contains a nonempty open by constructibility, so it meets the dense set of points
$$
 x=(b_0^3:b_1^3:b_2^3:b_3^3),\qquad b_i\in K^\times .
$$
Indeed the coordinatewise cube map is dominant and the rational points of the parameter torus are dense. Fix one such $x$ in the image. Scaling by the $b_i$ identifies its fiber with the Fermat cubic surface $Y$. The intersection with $U$ becomes a nonempty open of $Y$ and the restricted height is comparable to the ordinary projective height there. By adjunction this is anticanonical height on $Y$.

The lower bound of Batyrev and Tschinkel, [Rational points on some Fano cubic bundles](https://arxiv.org/pdf/alg-geom/9602013), Theorem 2.3 and the diagonal cubic case, gives
$$
 N(U,B)\gg_U B(\log B)^3.
$$
The prediction in the displayed target would be a constant times $B\log B$. Even the weaker assertion that the quotient by $B\log B$ stays bounded fails. One fixed fiber per open suffices. No summation over different fibers is required.

## A direct count on the split surface

Here is an alternative derivation of the needed lower bound, using the same blowup geometry and a lattice count in the Eisenstein integers.

On $Y$ take the following pairs of equations defining six lines, with $j$ running modulo three.
$$
 \begin{aligned}
 &y_0+\omega^j y_1=y_2+\omega^j y_3=0,\\
 &y_0+\omega^j y_2=y_1+\omega^{j+1} y_3=0.
 \end{aligned}
$$
Within each family different lines are disjoint. For lines from different families, substituting the equations into $y_0$ gives two different powers of $\omega$ times $y_3$, forcing all coordinates to vanish. By the classical description of a smooth cubic surface as the blowup of the plane at six points, contracting these six disjoint lines gives a plane over the algebraic closure. The contraction descends over $K$ since the lines are defined there. The resulting form of the plane has a rational point and hence is split. The centers are rational and no three are collinear, since the strict transform of a line through three would contradict ampleness of $-K_Y$.

Choose coordinates $z_1,z_2,z_3$ in this plane making three centers its coordinate vertices. The inverse birational map to $Y$ is given by four cubics through the six centers, since $-K_Y$ is three times the pullback of a line minus the exceptional curves. Clear common denominators. Every monomial occurring involves at least two different variables because the cubics vanish at the coordinate vertices. Restrict to a nonempty open on which the map is injective and lands in the prescribed open of $Y$.

Write $\mathcal O=\mathbb Z[\omega]$. It is Euclidean for the squared complex absolute value and has finitely many units. Use nonzero pairwise coprime elements $u_1,u_2,u_3,v_1,v_2,v_3$ of $\mathcal O$, and set
$$
 z_i=u_i v_j v_k,\qquad \{i,j,k\}=\{1,2,3\}.
$$
This is a primitive triple. The greatest common divisor of $z_j,z_k$ is $v_i$ up to a unit. Consequently a projective point determines the parameters up to bounded multiplicity, since two primitive representatives differ by a unit.

For a large real parameter $D$ choose each $V_i$ independently among powers of two in $[D^{1/100},D^{1/50}]$. Set
$$
 W=V_1V_2V_3,\qquad T=(D W^2)^{1/6},\qquad U_i=T V_i/W .
$$
Take $V_i\le |v_i|<2V_i$ and $U_i\le |u_i|<2U_i$. All radii tend uniformly to infinity, since $W\le D^{3/50}$ and $U_i=D^{1/6}V_i/W^{2/3}$. The product of the six squared radii is $T^6/W^2=D$. Each $z_i$ has modulus at most $8T$. Every cubic monomial used in the map is divisible by $v_1v_2v_3$, by the two-variable property. Dividing all four outputs by this common factor gives integral coordinates of modulus $O(T^3/W)$. With the single complex place counted by squared modulus their projective height is therefore $O(D)$.

For completeness, each box gives $\gg D$ eligible tuples, uniformly. Area comparison in the planar lattice gives $\asymp R^2$ elements in an annulus of radius $R$ and outer radius $2R$. For any fixed finite collection of prime ideals, the fraction of tuples avoiding simultaneous divisibility of any two entries at these primes tends by equidistribution in residue classes to
$$
 \prod_{\mathfrak p}\left((1-1/q)^6+6q^{-1}(1-1/q)^5\right),
 \qquad q=N\mathfrak p,
$$
where the product here runs over the collection. The products are bounded away from zero since every factor is positive and differs from one by $O(q^{-2})$. In fact the sum of $q^{-2}$ converges already by comparing with the sum of inverse fourth powers of the moduli of nonzero lattice points. In an annulus of radius $R$ the number divisible by a prime of norm $q$ is $O(R^2/q)$ uniformly, by scaling by its generator when $\sqrt q\le2R$, and is zero otherwise. Thus the fraction discarded by any pair sharing a prime of norm above $M$ is $O(\sum_{q>M}q^{-2})$, summing over prime ideals. Choosing $M$ large and then $D$ large gives positive density.

The excluded closed set in the parameter space is proper because the monomial parametrization is dominant, as seen by setting every $v_i=1$. Its lattice tuples have density tending uniformly to zero. Indeed a nonzero polynomial of degree $e$ vanishes on at most a fraction $e/\min_i s_i$ of a product of finite coordinate sets of sizes $s_i$, by induction using a leading coefficient and the univariate root bound. Apply this to one nonzero polynomial vanishing on the excluded set.

The boxes are disjoint in the $v_i$ and there are $\gg(\log D)^3$ choices. Bounded multiplicity therefore gives $\gg D(\log D)^3$ distinct points of height $O(D)$. Rescaling $D$ proves the lower bound.

## Scope and sources

On the torus of nonzero $x_i$, the cube map is finite of degree $27$. Its pullback along $X\to\mathbb P^3_x$ is geometrically integral over that torus, since scaling the fiber coordinates identifies the pullback with the product of the parameter torus and $Y$. Hence the union of the rational fibers used here lies in the image on rational points of a generically finite cover of degree greater than one. This is a thin set even though it is Zariski dense. The argument leaves formulations allowing removal of a thin exceptional set open. For that distinction see [On the geometry of thin exceptional sets in Manin’s conjecture](https://arxiv.org/abs/1607.03499).

The bibliographic reference for the original 1989 paper by Franke, Manin and Tschinkel is [Rational points of bounded height on Fano varieties](https://doi.org/10.1007/BF01393904). The DOI attached to entry 126 in the specified edition points instead to [Every K3 surface is Kähler](https://doi.org/10.1007/BF01393829). The counterexample here concerns the displayed ranking target. No claim is made that the authors of the 1989 paper imposed precisely those quantifiers.
