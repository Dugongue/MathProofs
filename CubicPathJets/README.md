# Two-parameter jets of cubic cones at the square threshold

Let $k$ be algebraically closed of characteristic zero, $f$ a homogeneous cubic in nine variables with smooth projective zero set, and $X=V(f)$ its affine cone. For every finite local $k$-algebra $A$ of embedding dimension at most two and residue field $k$, the scheme $J_A(X)$ is irreducible and reduced of dimension $8\dim_k A$.

This is the borderline cubic case of [Mustaţă, Question 5.10](https://arxiv.org/pdf/1404.7731#page=20) for two iterations. Together with the [larger-dimensional bound](../TwoParameterCones/README.md) it gives sufficiency for all $n\ge9$. The proof uses a degeneration to a chain of incident pairs and estimates over one discrete valuation ring. It makes no assertion for three or more iterations.

## 1. Conventions and dimension tools

Set $B_N=k[t]/(t^N)$. An equation of length $d$ means vanishing modulo $t^d$. Lengths are between $0$ and $N$ and negative prescribed lengths are replaced by zero. Cost means codimension. For homogeneous equations in the entries of vectors in $B_N$, all components contain zero. Thus adding homogeneous scalar equations increases the cost by at most their number. In particular a lower bound at equal lengths implies the corresponding bound with the same error at smaller, unequal lengths. Restriction to any linear subspace gives a lower bound on cost by the same intersection argument. A degeneration through homogeneous equations gives a lower bound on cost by projectivizing and using upper semicontinuity. For inhomogeneous equations, cost is bounded below by that of their highest homogeneous parts by taking the projective closure and intersecting with the hyperplane at infinity.

We use the following standard consequences of the log canonical threshold and inversion of adjunction.

* On a smooth variety, log canonicity of a boundary $\sum c_i D_i$ implies that prescribed contact orders at least $m_i$ with the divisors cost at least $\sum c_i m_i$. Conversely these inequalities for all orders imply log canonicity, by the arc description of discrepancies. One may use analytic local coordinates after reduction to the complex numbers, since finite jet dimensions are unchanged by extension of algebraically closed fields.
* A reduced local complete intersection with log canonical singularities has all ordinary jet schemes of the expected dimension, by [Mustaţă's jet criterion](https://arxiv.org/abs/math/0008002) and inversion of adjunction. In using adjunction on a normal locally complete intersection we use the form for a reduced Cartier divisor on a normal ambient space, as in [Kawakita](https://arxiv.org/abs/math/0511254). Equivalently in the local complete intersection setting one can apply [inversion of adjunction in a smooth ambient space](https://arxiv.org/abs/math/0209392).
* For hypersurfaces, threshold lower bounds can be proved by restriction to a smooth slice or by taking ordinary or positively weighted initial forms. These statements follow respectively from inversion of adjunction and semicontinuity, or directly by applying the corresponding dimension comparisons to jets centred at the point. For a divisor with multiplicity one on a smooth space we use log canonicity in the boundary sense. Where a hypersurface itself need not be normal, the boundary formulation or its jet inequalities suffice.

A frequently used elementary case is a homogeneous cubic admitting a three-variable linear section defining a smooth plane cubic. Its threshold at the origin is one by blowing up that section at zero. The same holds at every point by homogeneity and openness. A nonzero cubic that is not a cube up to scalar has threshold at least $1/2$ by a general two-variable section and blowing up the origin, since each linear factor of that binary cubic has multiplicity at most two.

For square roots in $B_N$, the equation $z^2=g$ costs at least $N-j/2$ for $j=\min(N,\operatorname{ord}g)$. For $j<N$ existence requires even order, and the unit root is determined up to sign modulo $t^{N-j}$ after dividing by $t^j$. For $j=N$ the order of $z$ is at least $\lceil N/2\rceil$. Thus if $G$ has threshold at least $1/2$, $z^2+G$ has threshold one, by counting according to $j$.

Write $T$ for the symmetric trilinear form with $f(p)=T(p,p,p)$. The projective gradient map is finite, since it is base-point-free and pulls back the hyperplane class to an ample class. Its affine counterpart is finite as well. We use the same observation for any smooth projective cubic.

## 2. Two estimates for a quadratic on a smooth cubic

Let $C$ be a cubic defining a smooth projective hypersurface in $n=5$ or $7$ variables and $Q$ a nonzero quadratic. We first treat nonzero common zeros $v$ where $dQ(v)$ is a **nonzero** multiple of $dC(v)$. On the smooth projective cubic the divisor of $Q$ has threshold at least $1/2$ for $n=5$ and one for $n=7$ at such a point.

Rescale $Q$ so that $F=C-Q$ has a critical point at $v$. Its Hessian has rank $r\ge2$, since the radial vector is isotropic for this Hessian and pairs nontrivially by Euler's identity. Locally the critical germ is a suspension by a nondegenerate quadratic pair of the germ of $Q$ on the projective cubic, up to units. Indeed in a projective chart with radial coordinate $\rho$ near one, divide by $\rho^2$ and write $u=C$ on the chart, so that
$$
 \rho C-Q=u\big(\rho-(Q(u,y)-Q(0,y))/u\big)-Q(0,y).
$$
The parenthesis is a coordinate vanishing at the critical point. Thus the quadratic rank on the projective cubic is $r-2$. The analytic splitting lemma leaves the same residual germ up to contact equivalence after splitting all quadratic directions, by uniqueness of the residual germ under addition of nondegenerate quadratic variables. One may also obtain this by eliminating the displayed pair first in the splitting lemma.

For clarity, the relevant initial terms of that residual germ can be read off from $F$. Let $V$ be its Hessian kernel and $D$ an invertible Hessian block on a complement. Its cubic on $V$ is $C|_V$. The degree-four correction on $V$ is
$$
 -\tfrac12\, \ell(w)^{\mathsf t}D^{-1}\ell(w),
 \qquad \ell(w)=dC(w)|_{\text{complement}}.
$$
This follows by solving for the complementary variables to second order and substituting. Multiplying the germ by a unit preserves the residual cubic up to scalar. On the singular subspace of a residual cubic that is a cube, the fourth-order restriction is also preserved up to scalar and linear coordinates. Indeed in the expansion of a unit times $F$, the added cubic terms are multiples of the quadratic block and have zero first derivatives along its kernel. The added pure fourth-order terms vanish on that singular subspace. The same formula is invariant under changing the complement there, since the differential of the residual cubic vanishes. Thus the computation applies equally to the displayed chart.

For $n=7,r=2$, the singular locus of $C|_V$ has affine dimension at most two by finiteness of the gradient and $\dim V=5$. A general three-dimensional subspace gives a smooth plane cubic by Bertini and avoidance of that locus. For $n=7,r\ge4$ or $n=5,r\ge3$, the quadratic rank on the projective cubic already suffices.

In the two remaining cases $(n,r)=(7,3),(5,2)$ one has $\dim V=r+1$. The residual cubic cannot be zero by finiteness of the gradient. If it is not a cube it has threshold at least $1/2$. If it is a cube, let $W$ be its zero hyperplane inside $V$. The map $\ell$ on $W$ is finite onto the entire $r$-space, since $dC$ there annihilates $V$ and $\dim W=r$. The quartic correction on $W$ is consequently nonzero. On a two-dimensional slice with one coordinate transverse to $W$ and one general direction in $W$, weights four and three give initial form $z^3+c w^4$ up to a scalar with $c\ne0$. This has threshold $1/3+1/4$ by the weighted blowup or the elementary plane-curve formula. The residual threshold is therefore at least $1/2$ in either case. Adding the remaining square when $n=7$ proves the assertion.

**Five variables.** The equations $C,Q$ of lengths $m,j$ cost at least $m+j/2$ for all $m,j$. Here is the verification. Transverse common zeros already have threshold one. After the proportional case above it remains to consider $dQ=0$. If $Q$ has rank at least three, its restriction to the tangent hyperplane has rank at least one, enough for threshold $1/2$. If it has rank at most two, write it as a product of two linear forms. Each hyperplane section is log canonical as a boundary, since the cubic on that hyperplane has singular locus of affine dimension at most one by the finite gradient, hence admits a smooth three-variable section. Apply inversion of adjunction to the two hypersurfaces and average the two resulting boundaries. This gives log canonicity of $C+\tfrac12 Q$ away from zero by adjunction. At zero blow up the origin. The strict transforms pull back the projective boundaries on the total space of the tautological line and the exceptional coefficient is $3+1-4=0$. This proves the cost estimate.

## 3. A rank-three quadric

For use in seven variables consider
$$
 Q=xz-y^2,\qquad C=C(x,y,z,w),\quad w\in k^4 .
$$
Assume $C$ is cubic and smooth at every nonzero point of $Q=C=0$ with $x=y=z=0$, and $C_0(w)=C(0,0,0,w)$ is nonzero. We show that on the quadric, the cubic boundary is log canonical near every such point.

Resolve the two-dimensional quadric cone by the total space of $\mathcal O_{\mathbf P^1}(-2)$ and take the product with $w$-space. This is crepant by adjunction on the blowup of the origin of the three-variable quadratic. On a chart write $(x,y,z)=s(1,u,u^2)$. The pullback equation has the form
$$
 C_0(w)+s\,G(u,w,s).
$$
On the exceptional locus at a point with $dC_0=0$, $G(u,w,0)$ is a nonzero binary quadratic in the direction of the conic by smoothness of $C$ there. If the direction is not a root, or if $dC_0\ne0$, the pullback divisor is smooth at that point. At a simple root use $G$ as a coordinate. The two-variable quadratic block $sG$ gives threshold one. At a double root translate the coordinate and apply the one-variable splitting lemma with parameters, obtaining
$$
 C_0(w)+s\big(u^2+\phi(w,s)\big).
$$
Write $P=C_0+s\phi$. We claim that the boundary
$$
 \tfrac12(s=0)+\tfrac12(P=0)
$$
in $(s,w)$ is log canonical. When $C_0$ is not a cube this follows by inversion of adjunction on $s=0$, even with coefficient one there.

If $C_0=l^3$ for a linear form $l$ after absorbing a scalar, restrict instead to $l=0$. On that hyperplane the proposed boundary becomes $(s=0)+\tfrac12(\phi|_{l=0}=0)$. It suffices by two applications of inversion of adjunction that $\phi|_{l=s=0}$ have threshold at least $1/2$ near the point. This function, up to a unit, is the discriminant of the binary quadratic $G(u,w,0)$ restricted to $l=0$, by completing the square in the chart containing the double root. Its three coefficients are quadratics on that three-dimensional vector space with no common projective zero, by smoothness of $C$ along the specified locus. They give a finite map of projective planes pulling a smooth conic back to a quartic.

This quartic has no line of multiplicity at least three. Indeed, such a line would map onto the conic with degree one by degrees of line bundles. In coordinates with line $z'=0$ the three forms can then be written
$$
 X^2+z'A,\quad XY+z'B,\quad Y^2+z'D
$$
with $A,B,D$ linear and conic equation given by the product of the outer coordinates minus the middle square. Vanishing to second order gives
$Y^2 A-2XYB+X^2D=0$ on the line. Comparing coefficients shows that changing $X,Y$ by constant multiples of $z'$ removes all mixed terms. The forms now differ from $X^2,XY,Y^2$ by scalar multiples of $z'^2$. Vanishing to third order forces all three scalars zero, contradicting base-point-freeness. Thus every component of the quartic has multiplicity at most two. Its restriction to a general two-dimensional linear subspace is binary of degree four with multiplicities at most two, which proves threshold at least $1/2$ by blowing up zero. This proves the claim.

Finally the claim implies threshold one for $P+s u^2$. At length $N$, stratify according to $a=\min(N,\operatorname{ord}s)$ and $j=\min(N,\operatorname{ord}P)$. A solution needs $j\ge a$. The base costs at least $(a+j)/2$. In the variable $u$ the square-root bound costs at least $N-a-(j-a)/2$. The sum is $N$. These are local jet estimates for the indicated analytic germs. Crepancy now gives the asserted log canonicity on the quadric.

## 4. Seven variables

Let $C,Q$ be forms of degrees three and two on a seven-space, with $Q$ of rank at least two. We need the equal-length cost $2N$ for $(Q,C)$ in either of the following two situations.

1. The projective cubic $C=0$ is smooth.
2. There is a nonzero $p$ on the original nine-variable cone and a complement $E$ of $kp$ in $\ker df_p$ such that $C=f|_E$ and $Q=T(p,-,-)|_E$, up to nonzero scalars.

In the second case on the tangent hyperplane the cubic is
$$
 f(zp+v)=3zQ(v)+C(v).
$$
The singular locus of the projective tangent section is finite by the finite gradient. In fact if $v\ne0$ and $Q(v)=C(v)=0$ and $dC(v)$ is proportional to $dQ(v)$, there is a singular point $zp+v$ for the unique choice of $z$ if $dQ(v)\ne0$, and for every $z$ if $dQ(v)=dC(v)=0$. A nonzero proportionality at $dQ(v)\ne0$ is treated below. When $v\in\ker Q$ and $dC(v)=0$, the entire line is singular, which is impossible. Thus $C$ is smooth along the relevant nonzero part of the kernel. Moreover for rank $r$ the singular locus of $C|_{\ker Q}$ has affine dimension at most $r$. Indeed its gradient under the original $f$ has projective image in the projectivized annihilator of $kp+\ker Q$, of dimension $r$. This image avoids $[df_p]$ by the same line argument. Finiteness and projectivity imply the bound. The same bound holds in the smooth-cubic case by finiteness of its own gradient.

For rank two, the five-dimensional kernel therefore contains a three-dimensional subspace with smooth restricted cubic. Keep this subspace and a nondegenerate complementary pair of quadratic variables. Scale that pair towards zero, dividing $Q$ by the square of the scaling parameter. The limit gives disjoint equations, each costing $N$, which suffices.

For rank at least three it suffices by inversion of adjunction to check log canonicity of the cubic boundary on the normal quadric. At a nonzero point with vanishing quadratic differential use §3 for rank three. Its nonvanishing hypothesis holds since a four-dimensional kernel cannot lie in the singular locus of the restricted cubic, by the dimension bound above. For rank at least four, on the smooth cubic the quadratic has quadratic rank at least two on its tangent hyperplane. This gives threshold one there, so adjunction gives the desired conclusion. At points with $dQ\ne0$ transversality suffices unless $dC$ is proportional to $dQ$. In the first situation this is handled by §2.

In the tangent-section situation at $dQ(v)\ne0$, choose the unique $z$ for which $zp+v$ is a singular point of the tangent section. At this projective point the germ $3zQ+C$ splits off a quadratic pair, with residual germ $C|_{Q=0}$ on a projective chart in $E$. Indeed use $Q$ as a local coordinate and absorb the terms of $C$ divisible by it into $z$. This works also when $dC(v)=0$. We explain why the residual germ has threshold one. At the new singular point the tangent hyperplane is the same, and the tangent section is again a sum of a quadratic and a cubic in seven affine coordinates. Its quadratic rank $r'$ is at least two from the split pair. The preceding kernel dimension bound applies at this new point. For $r'=2$ this gives a smooth three-variable cubic section on the kernel. For $r'\ge4$ two squares remain after splitting the pair. For $r'=3$ the residual cubic on the four-space cannot vanish identically. If it is a cube, the complementary three quadratic derivatives on its zero hyperplane have no common projective zero. Indeed such a zero would annihilate all derivatives of the chart cubic and lie in the quadratic kernel, giving a whole singular line in the tangent section. Consequently they give a finite map onto a three-space. The quartic correction and slice argument of §2 now apply without change. In both the cube and noncube cases the residual cubic with higher terms has threshold at least $1/2$, and one remaining square gives threshold one. This proves log canonicity away from the origin.

At the origin blow up the vertex of the quadric. Its strict transform is the line bundle over the projective quadric, which is normal. The cubic boundary there is pulled back from the projective base. The exceptional coefficient in the log pullback is $2+3-6=-1$, by adjunction in the blowup of the seven-space. This proves the required log canonicity everywhere. By inversion of adjunction, the ambient boundary given by the sum of the two equations is log canonical near their common zeros. Contact orders at least $N$ on both therefore cost at least $2N$.

## 5. A fixed preceding vertex

For a primitive vector $p\in B_N^9$ (meaning $p_0=p\bmod t\ne0$), let
$$
 H_p=\ker T(p,p,-),\qquad D_p=T(p,-,-)|_{H_p}.
$$
This is a free hyperplane and a symmetric form over $B_N$. Write $a\le h$ for the first two orders in a Smith diagonalization of $D_p$, assigning order $N$ to zero. We use the second order $h=h(p)$.

**Claim.** For fixed $p$ the three equations in $q\in B_N^9$
$$
 T(p,p,q),\quad T(p,q,q),\quad f(q)
$$
of respective lengths $l,u,v$ cost at least $l+u+v-h$. If the first $b$ coefficients of $q$ have already been fixed, the cost on its remaining coefficients is at least
$$
 l+u+v-h-6b .
$$

First take all lengths $N$. The first equation costs $N$ and leaves $H_p$. Restrict to a general free seven-dimensional summand $E$ of $H_p$. This preserves the first two orders, since a general restriction preserves the leading ranks of the first block and, if needed, of the next block on the first radical. More explicitly, after diagonalizing, a restriction retaining the first two coordinate directions realizes these orders, and no restriction can decrease the orders of entries or two-rowed minors over power-series lifts. When $h<N$, changing lifts by multiples of $t^N$ changes the two-rowed minors only by multiples of $t^{N+a}$, beyond the needed order $a+h$. The corresponding open conditions may be imposed together. When $p_0$ is on the cone choose $E_0$ complementary to $kp_0$. Otherwise the restriction of $f$ to $H_{p_0}$ has at most finitely many projective singular points by the finite gradient, so a general $E_0$ gives a smooth projective cubic by Bertini.

In these coordinates write $Q=T(p,-,-)|_E$ and $C=f|_E$. When $a=h<N$ divide $Q$ by $t^h$ and degenerate the coefficients to their constant terms by $t\mapsto\lambda t$, with the corresponding invertible scaling on vector coefficients for $\lambda\ne0$. The constant quadratic has rank at least two. For $p_0$ on the cone and $h=0$ we have the tangent situation of §4. If $p_0$ is on the cone and $h>0$, its original tangent quadratic is zero on $E_0$ and the constant cubic is smooth by the singular-line argument. Thus §4 at equal lengths, followed by dropping $h$ scalar equations, gives cost at least $2N-h$.

Suppose $a<h<N$. Diagonalize and write $Q=t^a x^2+t^h Q'(y)$ for six remaining variables $y$, with $Q'(0,y)$ nonzero, where the zero denotes $t=0$. Degenerate by replacing the coefficient parameter $t$ by $\lambda^2t$ and the first vector coordinate $x$ by $\lambda^{h-a}x$. Divide the quadratic by $\lambda^{2h}$. For nonzero $\lambda$ this is an invertible change on jets, using the parameter substitution on vector coefficients as well. The limiting equations are
$$
 t^a x^2+t^h Q'(0,y),\qquad C(0,0,y).
$$
The cubic on the six-space admits a smooth five-variable section. For an initially smooth cubic this follows because a hyperplane section has at most finitely many projective singularities. For an original tangent form of rank one this follows from the kernel bound of §4. For tangent rank zero the original cubic on $E_0$ is smooth. Choose a general such five-variable section keeping the quadratic nonzero. If $j=\min(N-h,\operatorname{ord}Q'(0,y))$, the cost in these variables is at least $N+j/2$ by §2. The cost in $x$ is at least $N-a-(h-a+j)/2$ by the square-root estimate. The combined cost is at least $2N-h$.

When $h=N$, discard the quadratic. The cubic alone on $H_p$ costs at least $N$ by degeneration to the constant cubic on this hyperplane, which admits a smooth three-variable section. This proves the equal-length assertion in all cases. For lesser lengths add equations as in §1. For a fixed prefix write $q=q_{<b}+t^b y$. Among the homogeneous highest parts in the variables $y$ we get the same three equations of lengths at least $l-b,u-2b,v-3b$ respectively, truncated below at zero. The extra coefficients of $y$ beyond length $N-b$ are unused. The inhomogeneous comparison of §1 gives the fixed-prefix assertion.

## 6. The cost of the second Smith order

We claim that the first $b$ coefficients of a primitive $p$ with $h(p)\ge b$ have cost at least $7b$ for every $0\le b\le N$. For $b>0$, stratify the matrix over $B_b$ by Smith type. It has at most one nonzero entry in diagonal form. Work locally with bases of $H_p$ varying regularly in $p$, for instance by solving the one equation for one coordinate with unit coefficient.

Fix a point of a stratum and a diagonalizing basis at that point. The last seven basis vectors span a free summand in the radical over $B_b$. The derivative along the stratum of the matrix on this seven-space vanishes. Indeed over the truncated ring the matrices of a fixed symmetric Smith type form a single congruence orbit, by diagonalization and square roots of units. In characteristic zero the tangent to this orbit is obtained by differentiating changes of basis, and on radical pairs it vanishes.

We check explicitly that at the constant vector $p_0$ these derivative conditions impose at least seven independent scalar restrictions on a variation $\delta$. Write $p_*=p_0$, $H=H_{p_*}$ and let $K$ denote the reduction of the seven-space. For $v\in K$ one has
$$
 T(p_*,v,-)=c(v)T(p_*,p_*,-)
$$
for a linear functional $c$. Differentiating while keeping $v,w$ in the moving hyperplane shows the derivative on $K$ is
$$
 T(\delta,v,w)-2c(w)T(p_*,\delta,v)-2c(v)T(p_*,\delta,w).
$$
If $f(p_*)\ne0$, testing the defining identity on $p_*$ gives $c=0$. The seven-dimensional space $K$ has finite gradient image of the same dimension, so the span of its gradient values has dimension at least seven. This gives the desired rank.

Suppose $f(p_*)=0$. On variations $\delta\in H$ the two correction terms vanish. Project $K$ along $kp_*$ onto a complement inside $H$. Its image $K'$ has dimension at least six, and the derivative on these variations factors through this projection in both arguments. The gradients of nonzero vectors of $K'$ never lie in the line of $df_{p_*}$, since such a vector belongs to the radical on $H$ and would give a whole singular line of the projective tangent section. Their projections to $H^*$ consequently span dimension at least $\dim K'$ by base-point-freeness of the resulting quadratic system. If this is seven we are done. Otherwise $K$ contains $p_*$, and the derivative on $(p_*,p_*)$ is $-3T(p_*,p_*,\delta)$, supplying the seventh independent restriction.

In a variation of the $b$ coefficients, the coefficient of order $i$ in these derivative equations has this same rank on the $i$-th variation once lower ones are fixed. This follows from multiplication of series and the chosen local frame, with the diagonalizing basis held fixed at the given point of the stratum. The triangular rank is therefore at least $7b$. Taking tangent bounds on each locally closed stratum proves the claim.

## 7. The chain and the strict inequality

Take a path of vertices $x_0,\ldots,x_d$ in $B_N^9$. Impose $f(x_i)=0$ at each vertex and both equations
$$
 T(x_i,x_i,x_{i+1})=T(x_i,x_{i+1},x_{i+1})=0
$$
at each edge, all of length $N$. Require $x_0$ to have zero constant coefficient. We show a strict cost greater than $(3d+1)N$.

Stratify by $r_i=\min(N,\operatorname{ord}x_i)$ and write $x_i=t^{r_i}p_i$ with free unused higher coefficients so that $p_i\in B_N^9$ is primitive. This convention includes $r_i=N$, where $p_i$ may be arbitrary primitive. These order conditions cost $9\sum r_i$, since the extra lift dimensions are subtracted. Further stratify by $h_i=h(p_i)$. The lengths at the vertices and along the edge from $i$ to $i+1$ become
$$
 F_i=(N-3r_i)_+,\quad
 L_i=(N-2r_i-r_{i+1})_+,\quad
 U_i=(N-r_i-2r_{i+1})_+ .
$$
Here $x_+=\max(0,x)$.

Count parameters successively along the path. For the initial vertex, prescribe the prefix of length $h_0$. It costs at least $7h_0$ by §6. The remaining coefficients subject to the cubic cost at least $F_0-h_0$ by smoothness at a nonzero zero, with the first scalar equation counted directly if the prefix is empty. This gives at least $F_0+6h_0$. For each succeeding vertex, after the preceding vector is fixed, its prefix costs at least $7h_{i+1}$. The remaining constraints cost at least
$$
 L_i+U_i+F_{i+1}-h_i-6h_{i+1}
$$
by §5. Dropping any other stratum restrictions on the remaining variables only increases the dimension bound. Thus the Smith-order errors telescope with a nonnegative balance. The total cost is at least
$$
 9\sum r_i+\sum F_i+\sum (L_i+U_i).
$$
Each vertex length loses at most $3r_i$ and each incident edge loses at most another $3r_i$ from this vertex. All losses are therefore paid, and the first vertex retains at least $3r_0>0$ because it has at most one incident edge. This proves strictness.

## 8. From the path to arbitrary tests

Take $A=k[s,t]/(s^M,t^N)$ and expand the tuple as $\sum_{i=0}^{M-1}s^i x_i(t)$. In the coefficient of $s^j$ in $f$, give $x_i$ weight $i^2$ and keep the least-weight terms. These are exactly the balanced triples of indices summing to $j$, since moving two indices differing by at least two towards one another strictly decreases the sum of squares. For $j=3i,3i+1,3i+2$ the resulting equations are the vertex cubic and the two consecutive polar equations, up to nonzero constants. This degeneration is effected by scaling the vectors by the corresponding powers of a parameter and dividing each row by its least power. The condition over the vertex is the unchanged linear condition $x_0(0)=0$.

The initial system is a path, possibly stopping partway along its final edge. Complete it through the next vertex cubic when necessary, adding at most two rows of length $N$. The necessary vertex already occurs within the available indices. The strict cost for the full path therefore gives strict cost greater than $MN$ for the initial system by the homogeneous comparison of §1. Variables beyond that path are free. By the same comparison the original system over the vertex has dimension strictly less than $8MN$.

The jets over the smooth part of $X$ form an irreducible smooth open set of dimension $8MN$, by local smooth coordinates. There are only $MN$ defining equations in $9MN$ variables. Hence the strict estimate excludes any other component. The resulting complete intersection is generically smooth and therefore reduced.

Every finite local test algebra as in the statement has associated graded a graded quotient of a sufficiently large such rectangle. Apply [Mustaţă, Proposition 4.14(iii)](https://arxiv.org/pdf/1404.7731#page=15) and the [filtration comparison](../GeneralizedJetDimensions/README.md) to conclude.
