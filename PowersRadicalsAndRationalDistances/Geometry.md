# Rational distances on conics and a height bound for perfect cuboids

Written proofs, December 12, 2026. The finiteness result on conics uses classical theorems only. Explicit bounds use the indicated statements of Alpöge and collaborators as hypotheses. The cuboid result also assumes Theorem 2 of Shuma Sato's December 10 preprint. These arguments have no formal verification. Neither existence question on the [Wikipedia list](https://en.wikipedia.org/wiki/List_of_unsolved_problems_in_mathematics) is decided here.

## 1. The unit square

Write $A=(0,0), B=(1,0), C=(1,1), D=(0,1)$ and let $U$ consist of all points in the real plane whose distances to these four vertices are rational. Write $f_J(P)=|P-J|^2$. The identities $f_A-f_B=2x-1$ and $f_A-f_D=2y-1$ give $U\subset\mathbb Q^2$. No vertex belongs to $U$.

**Theorem 1.** Every nonzero polynomial of total degree at most two over $\mathbb R$ vanishes on only finitely many points of $U$. Assuming Alpöge et al., **UniformMordellCountSharp**, the number is at most

$$\frac{\operatorname{ack}(11,11)}4.$$

For a line the denominator improves to $8$. Assuming **BombieriLangHeights**, one can compute the complete intersection with any given such curve over $\mathbb Q$. In particular, any infinite family on an irreducible plane curve requires degree at least three.

The earlier line analysis is included for completeness. [Yang Ji](https://arxiv.org/abs/2105.05250) also treated the special lines. [Corvaja, Turchet and Zannier](https://arxiv.org/abs/2403.02030) study the associated surfaces. Here the key extra issue is an elliptic cover of a particular ellipse.

### 1.1. Small covers suffice

Let $T$ be a rational line or smooth plane conic defined over $\mathbb Q$ meeting $U$. Its projective completion is a projective line over $\mathbb Q$. For each $J$ let $S_J$ be the set of points on $T_{\mathbb C}$ where the order of the rational function $f_J$ is odd. Homogenizing the numerator as a quadric and the denominator as the square of the line at infinity shows $|S_J|\le 4$. No $S_J$ contains a real point. Indeed, each function is a sum of squares of real rational functions, so has even order at any real point. All sets are unions of conjugate pairs.

If their union contains at least six points, take an inclusion-minimal collection of $k$ sets whose union has size $b\ge6$. Each set contributes at least $b-4$ private points. Thus $k(b-4)\le b$ and the only possibilities are $(k,b)=(2,6),(2,8),(3,6)$. The selected functions are independent modulo squares over $\mathbb C(T)$ by the private points. Adjoining their square roots therefore gives a geometrically integral degree-$2^k$ cover over $\mathbb Q$. In its smooth projective model the ramification index at every branch point is two, since the local square-class group over $\mathbb C((t))$ has order two. Riemann–Hurwitz gives genus

$$1+2^{k-2}(b-4)\in\{3,5\}.$$

Each point of $U\cap T$ gives $2^k$ distinct rational points there, since all its distances are nonzero and the cover is étale there. Faltings' theorem proves finiteness. The assumed count for a genus-$g$ curve over $\mathbb Q$ is $\operatorname{ack}(11,g+6)$, so the advertised bound follows.

### 1.2. The elliptic calculations

We use the classical 2-isogeny descent formula (Silverman and Tate, *Rational Points on Elliptic Curves*, Chapter III). For $E:y^2=x(x^2+ax+b)$ and $E':y^2=x(x^2-2ax+a^2-4b)$ the two square-class images have product of orders $4\cdot 2^{\operatorname{rank}E(\mathbb Q)}$. The map sends a point to its $x$-class, the identity to $1$ and $(0,0)$ to $b$ on the first curve, with the corresponding coefficients on the second. For integral coefficients each class is represented by a squarefree signed divisor $d$ of the constant coefficient of the quadratic. A class other than those from the identity and $(0,0)$ requires coprime nonzero integers $M,e$ with

$$N^2=dM^4+aM^2e^2+(b/d)e^4.$$

We also use injectivity on rational torsion under good reduction at odd primes, from torsion-freeness of the formal group over $p\mathbb Z_p$ (Silverman, *The Arithmetic of Elliptic Curves*, Chapters IV and VII).

**Lines.** On a real line, every vertex off it contributes two conjugate simple roots, with real part the coordinate of its perpendicular projection and imaginary magnitude its distance to the line in a unit-speed parameter. Two such pairs coincide exactly for mirror vertices. Vertices on the line contribute none. With fewer than three pairs the line must be a side, a diagonal or one of the two midlines. Indeed, through two vertices the list is immediate. Through just one it would have to bisect a segment joining two of the others perpendicularly, which forces a diagonal. With none it must reflect the square to itself. In the remaining cases choose three distinct pairs, so $k=3$ in §1.1.

The diagonals are impossible by irrationality of $\sqrt2$. A side or midline requires both $1+t^2$ and $1+(t-h)^2$ to be rational squares for $h=1$ or $2$, respectively, after rescaling. Put $u=t+\sqrt{1+t^2}$ and $v=t-h+\sqrt{1+(t-h)^2}$. Both are positive and $2h=(u-v)(1+1/(uv))$. Thus $p=uv>0$ satisfies

$$((u+v)(p+1)/2)^2=p\big(p^2+(h^2+2)p+1\big).$$

The descent images for this curve have size at most two each. The first has classes $\pm1$ at most. The second has positive classes only by the descent equation, dividing $5$ or $32$ up to squares. Hence the rank is zero. For each $h$, the original curve has good reduction with four points modulo $3$. Its four rational points are the point at infinity, $(0,0)$ and $(-1,\pm h)$. None has positive first coordinate.

**Ellipse.** Put $X=x+y-1$ and $Y=x-y$. The ellipse

$$X^2+2Y^2=2$$

misses $U$. On it $f_B=(1-Y)(3+Y)/2$ and $f_D=(1+Y)(3-Y)/2$. Thus rational distances require a rational point on

$$W^2=(1-Y^2)(9-Y^2).$$

For $s=1/(Y-1)$, $p=-16s-8$, $q=16Ws^2$, this becomes $q^2=p(p+4)(p+16)$. The change is birational and identifies the smooth projective models. The first descent image has at most the four classes $\pm1,\pm2$. The isogenous curve after scaling the coordinates by $4,8$ has equation $v^2=u(u^2-10u+9)$. Its image has only the positive possibilities $1,3$. Class $3$ would require

$$N^2=3M^4-10M^2e^2+3e^4.$$

Reduction modulo $3$ forces $3\mid Me$, and then modulo $9$ the right side is $3$, impossible. Thus the rank is zero. Good reduction modulo $5$ has eight points. The quartic already has eight rational points, two at infinity, two over $Y=0$, and four at $Y=\pm1,\pm3$. On the ellipse $Y=0$ would give $X^2=2$, $Y=\pm3$ is impossible, and $Y=\pm1$ gives a vertex.

### 1.3. Circles

Write $z=x+iy$, $w=x-iy$ and $z_J,w_J$ for the coordinates of a vertex, so $f_J=(z-z_J)(w-w_J)$. A real circle with centre $o$ in complex notation has $(z-o)(w-\bar o)=R^2$. If it meets $U$ its radius is positive. The two points at infinity contribute a common branch pair, since every vertex except a possible centre gives simple poles there. A vertex on the circle contributes no finite odd point. One at its centre contributes none either. Every other vertex gives two simple finite zeros. For two different vertices these pairs can coincide only if

$$(z_J-o)(\overline{z_K-o})=R^2,$$

so the vertices are inverse points on the same ray. Each such class has at most two members.

Suppose the union has at most four points. If the centre is a vertex, at least one other vertex must lie on the circle. Radius $\sqrt2$ is excluded by the distance to the centre. For radius $1$ take the centre to be $A$. Parametrize by $x=(1-t^2)/(1+t^2)$, $y=2t/(1+t^2)$. The omitted point $(-1,0)$ has irrational distance to $D$. At all other nonvertex candidates $f_B/f_D=2t^2/(1-t)^2$, impossible.

If the centre is not a vertex, at least two vertices lie on the circle. With exactly two, the other two must be inverses. If the first pair is adjacent, the centre is the intersection of their perpendicular bisector with the line of the second pair, hence the midpoint of that second pair. The rays are opposite. If the first pair is diagonal, put the origin at the square centre and let $d$ be the signed coordinate of the circle centre along the other diagonal. The required signed product is $d^2-1/2$, whereas the squared radius is $d^2+1/2$. Both cases are impossible. Three vertices force the circumcircle through all four. On that circle the divisor of $f_A/f_B$ is $2[A]-2[B]$. The ratio is a rational constant times a square in $\mathbb Q(T)$, since $T\simeq\mathbb P^1$. At $D$ its value is $1/2$, so it cannot be a square at any nonvertex candidate.

### 1.4. All other smooth conics

A noncircular real conic misses both circular points at infinity, since containing one would imply containing both. Thus $z,w$ give degree-two maps, with the same pole divisor. Their poles give no odd points for the products $f_J$. Call a vertex *focal* if its $z$-fibre is double. By conjugation its $w$-fibre is then also double. There are at most two such vertices by Riemann–Hurwitz. A real vertex lying on the conic cannot be focal, since its unique tangent cannot be both isotropic lines.

Let $r$ be the number of focal vertices and $c$ the number on the conic. Each focal vertex contributes zero odd points. Each vertex on the conic gives two, since its two simple fibres coincide at that vertex only. Each remaining vertex gives four. Thus

$$\sum_J |S_J|=16-4r-2c.$$

At most two sets can contain the same point, because $z,w$ determine the two possible labels. We need only consider union size at most four.

If $r=0$, then $c=4$ and overlaps are required. The conic has equation $u x(x-1)+v y(y-1)=0$ with $uv\ne0$. An overlap has $z=z_J$, $w=w_K$ for distinct vertices. Up to square symmetry an adjacent pair gives $x=1/2$, $y=i/2$, impossible from the imaginary part. An opposite pair gives $x=(1+i)/2$, $y=(1-i)/2$, forcing $u=-v$ and a reducible curve.

Now take a focal vertex, say $A$, and suppose $T$ meets $U$. On $T$ the function $f_A$ is the square of a rational affine linear form $L$. Indeed the divisor of the homogeneous quadric on $T$ is twice a degree-two divisor, defined over $\mathbb Q$. Since $T\simeq\mathbb P^1$, that divisor is cut out by a rational line, as restriction identifies linear forms with the three-dimensional space of sections of $\mathcal O_T(1)$. The remaining scalar is a square by evaluation at a point of $U\cap T$.

Consequently no other two labels can overlap. At such an overlap $f_A=z_Jw_K$ would have to be a square in $\mathbb Q(i)$. For $J,K$ distinct in $\{B,C,D\}$ this is either of norm $2$, or is $\pm i$, neither a square in $\mathbb Q(i)$. Thus $16-4r-2c\le4$. Since $c\le4-r$, we must have $r=c=2$. A focal vertex's opposite cannot lie on the conic, since then $L^2$ would take value $2$ there. Hence the focal vertices are opposite, say $A,C$, and $B,D$ lie on the conic.

In the coordinates $X,Y$ of §1.2 put $f_A=L^2$ and $f_C=M^2$ on $T$. At $B,D$ both forms take values $\pm1$, so after changing signs each is of the form $aX+1$ or $aX+Y$. The two polynomials $f_A-L^2,f_C-M^2$ are nonzero scalar multiples of the conic equation. Comparing $Y^2$ coefficients, the multiple relating them is $1$ for equal types and $-1$ otherwise. For mixed types we would have the polynomial identity

$$X^2+Y^2+1=(aX+1)^2+(bX+Y)^2,$$

which fails by comparing $X,XY,X^2$. For equal types $L^2-M^2=2X$, giving $L=1+X/2$, $M=1-X/2$ after sign choices. Substitution yields exactly the excluded ellipse. This completes the analysis of smooth rational conics.

### 1.5. Uniformity and computation

A line containing two rational points is rational. A smooth conic containing five distinct rational points is rationally defined, by uniqueness through those five points and rational linear algebra. A singular conic is a pair of lines over $\mathbb C$ counting multiplicities, and a nonreal line meets the real plane in at most one point. Applying the bounds above componentwise proves the count in Theorem 1.

For effectivity, use the following consequence of Alpöge et al., **BombieriLangHeights**, clause $\mathrm{ProjectiveHeights.Special}$. If $y=(1,y_1,\ldots,y_m)$ over a number field $F$ of degree $d$ satisfies integer polynomial equations of total degree at most $g\ge m$ and coefficient absolute sum at most $2^g$ each, then

$$h(y)\le \operatorname{ack}(21,g+d+5)(1+\log|\operatorname{disc} F|)$$

unless a positive-dimensional subvariety through $y$ satisfying these equations is not of general type. Here $h$ is absolute logarithmic projective height. In the exceptional clause the field is generated by the abstract coordinates and every polynomial vanishing at those coordinates vanishes at $y$. Taking their locus gives the stated subvariety. For curves and surfaces, general type on a smooth projective model gives the required independent ratios of regular pluricanonical forms. Regularity at valuation rings follows by properness. For a locus irreducible over $\mathbb Q$ the geometric components are conjugate, so general type on one suffices by base change of the pluricanonical maps.

Use $y=(1,x,y_{\rm plane},d_A,d_B,d_C,d_D)$ over $\mathbb Q$ with $d_J^2=f_J$ and the given line or conic equation after clearing denominators. Take $g\ge6$ large enough for these equations. The projection is finite. Any positive-dimensional component through a candidate has genus at least two by §1.1, since it dominates the selected smaller cover. The exceptional curves in §§1.2–1.4 have no candidates. For a reducible input, rational lines can be handled separately and an intersection of conjugate nonrational lines checked directly. Thus enumerating primitive integer tuples up to the indicated height computes all points.

### 1.6. Excluding quartic parametrizations

**Theorem 1A.** Every nonconstant family of unit-square solutions over $\mathbb Q(s)$ has degree at least six as a map to the projective plane. Assuming Bombieri–Lang for the distance surface, the number of points in $U$ with $H(x:y:1)\le T$ is $O(T^{1/3})$, where $H$ is the maximum absolute coordinate in a primitive integer tuple.

**Proof.** Write a family as coprime binary forms $(a,b,t)$ of common degree $e$ over $\mathbb Q$, with affine coordinates $(a/t,b/t)$. The signed distances multiplied by $t$ are binary forms $d_J$ of degree $e$ by unique factorization. On $a=b$ the identities $d_A^2=2a^2$ and $d_C^2=2(a-t)^2$ imply that the residue field of every zero of $a-b$ contains $\sqrt2$. The forms have no common zero, so at least one right side is nonzero. Thus $e$ is even. An image in a line or conic would give infinitely many rational points there, contrary to Theorem 1. It remains to exclude $e=4$. In this case the plane image is a quartic and the parametrization birational, by the product formula for the degree of a map and its image.

Over $\mathbb C$ put $z=(a+ib)/t$ and $w=(a-ib)/t$. Their degrees $n$ agree by conjugation. A common zero of $a+ib$ and $t$ has $a-ib\ne0$, so the identities

$$d_J^2=(a+ib-z_Jt)(a-ib-w_Jt)$$

make the orders of all four first factors even there. The order of their common divisor is even as well, being the minimum of these orders. Thus $n$ equals $2$ or $4$. For each $J$, the odd-multiplicity points of the fibre $z=z_J$ coincide with those of $w=w_J$, since the common divisors removed from the pencils have only even multiplicities. Such points necessarily map to the vertex itself. Denote their number by $r_J$.

Each $r_J$ is even. A positive value makes $J$ singular on the plane quartic, since there are at least two preimages on the normalization. Four preimages would give multiplicity at least four, impossible on an irreducible quartic. Thus $r_J=0$ or $2$. Call the latter vertices marked. There are at most three, since a plane quartic has arithmetic genus three and each singularity costs at least one. At each vertex the ramification contribution to the degree-$n$ map $z$ is at least $(n-r_J)/2$. Summing and using Riemann–Hurwitz gives

$$2n-2\ \ge\ 2n-\tfrac12\sum_J r_J.$$

Hence at least two vertices are marked. If $n=2$, both circular points at infinity are also singular on the quartic. Indeed, the common divisor of the pencil $(a+ib,t)$ has degree two and measures the multiplicity at one circular point by intersection with a general line through it. The conjugate pencil does the same for the other point. This would give at least four singularities, so $n=4$.

The pair above a marked vertex $J$ is Galois invariant, since the odd sets for the conjugate pencils coincide. Each of its points has residue field containing $\sqrt2$, by taking the distance to the opposite vertex. Thus they are real quadratic conjugates. On the real parameter circle $\mathbb P^1(\mathbb R)$, $d_J$ changes sign precisely at this pair, or nowhere for an unmarked vertex. In fact a real zero of $d_J$ lies above $J$ and the two conjugate factors in its square have equal order there. Signs are well-defined on the circle because the degree is even.

Three marked vertices are impossible. After a symmetry let $A$ be the unmarked vertex. At the two points over $B$, $d_C/d_A$ equals $\pm1$ with the same sign by Galois conjugation. Therefore the pair over $C$ does not alternate with the pair over $B$ on the circle. At the two points over $C$, $d_B/d_A$ equals $\pm1/\sqrt2$ with opposite signs. Therefore the pair over $B$ does alternate with the pair over $C$, a contradiction.

There are now two unmarked vertices $J,K$. The ratio $(z-z_J)/(z-z_K)$ has even divisor and equals $u^2$ for a degree-two rational function $u$ over $\mathbb C$. Similarly $(w-w_J)/(w-w_K)=v^2$ with $\deg v=2$. For each marked vertex the two odd points above it must have the same $u$-value. Indeed, the corresponding ratio takes a finite nonzero value, and each of its two square roots has an even number of odd points in its $u$-fibre since $\deg u=2$. Thus the deck involution of $u$ swaps this pair. The deck involution of $v$ does the same, for both marked pairs. These Möbius transformations agree on four points, so they coincide. A common nontrivial involution fixing $z,w$ contradicts birationality.

For the count, the projective surface with coordinates $(a,b,t,d_A,d_B,d_C,d_D)$ given by the four quadrics above is geometrically integral. The four square classes are independent by the eight distinct affine branch lines and the projection to the plane is finite flat by the monic equations. For completeness, its smooth model is of general type. Adjunction gives canonical class equal to the hyperplane class. Its only affine singularities are ordinary nodes above the vertices, since the only other intersections of branch lines are crossings of two different labels. At each circular point the local equations, after absorbing units into square roots, are $s_j^2=\ell_j$ for four pairwise nonproportional linear forms in two local coordinates. Eliminating the two coordinates gives a cone over a smooth intersection of two quadrics in $\mathbb P^3$, hence an elliptic curve. Blowing up the vertex resolves it with discrepancy $3-2-2=-1$ by adjunction in the blowup of affine four-space. The equation $t=0$ has order two along each such exceptional curve because $t$ in a plane chart is a linear combination of the $\ell_j$. Nodes have discrepancy zero. Consequently the canonical class on the resolution is the pullback of the infinity section minus the two elliptic exceptional curves, hence at least half that big pullback.

Bombieri–Lang therefore puts all rational points into finitely many curves and points. Only curves defined over $\mathbb Q$ with infinitely many rational points need counting, since distinct conjugate curves meet in finite sets. By Faltings, their normalizations have genus zero or one. On genus-one curves the contribution is $O((1+\log T)^{r/2})$ for Mordell–Weil rank $r$, by comparison of the positive-degree height pulled back from the plane with the canonical height. A genus-zero normalization with infinitely many rational points is $\mathbb P^1$. If its image meets the affine chart, it gives a family as above of degree $e\ge6$. The plane height is comparable to the $e$-th power of the parameter height, so this contributes $O(T^{2/e})$. There are only finitely many contributions, giving the asserted bound. $\square$

## 2. An explicit four-variable bound for the cuboid surface

[Stoll and Testa](https://arxiv.org/abs/1009.0388) asked whether the known low-genus curves exhaust those on the cuboid surface. [Sato's Theorem 2 and Corollary 3](https://hexagonmath.org/pdf/2612.00964v1#page=2) recently announced an affirmative answer and the resulting conditional finiteness. We take the classification as an additional hypothesis. The argument below gives a smaller input to the height bound by projecting from two nodes.

**Theorem 2.** Assume Sato's Theorem 2 and $\mathrm{ProjectiveHeights.Special}$ as above. For every primitive perfect cuboid with body diagonal $c$,

$$\log c\le 3\operatorname{ack}(21,10)+\log 6.$$

More generally over a number field $F$ of degree $d$ containing neither $i$ nor $\sqrt2$, every projective cuboid point with all coordinates nonzero satisfies

$$h\le 3\operatorname{ack}(21,d+9)(1+\log|\operatorname{disc} F|)+\log6.$$

The bounds describe finite searches of infeasible size. No such search has been run.

**Proof.** Use edges $u,v,t$, opposite face diagonals $b_1,b_2,b_3$ and body diagonal $c$. Put

$$x=b_1-v,\qquad y=b_2-u,\qquad z=b_3-u-v,\qquad w=c-u-v.$$

Here $x,y$ are nonzero since $(b_1-v)(b_1+v)=(b_2-u)(b_2+u)=t^2\ne0$. On setting $t=1$ by scaling, the projected coordinates satisfy

$$
\begin{aligned}
0&=(1-x^2)(1-y^2)+2(x+y)(1-xy)z+2xyz^2,\\
0&=(x+y)(1-xy)(w-z)+xy(w^2-z^2-1).
\end{aligned}
$$

Indeed $2yu=1-y^2$, $2xv=1-x^2$. The two equations express $b_3^2=u^2+v^2$ and $c^2-b_3^2=1$. These identities also give the inverse map on $xy\ne0$. The two quartics have coefficient absolute sums at most $14$ and $11$. Hence $m=g=4$ suffices.

The affine open is isomorphic to an open part of the geometrically irreducible general-type cuboid surface. No curve of geometric genus at most one can pass through the specified point. Indeed, in Sato's list the conics or twelve curves in $b_j=0$ have a zero coordinate. The other curves force either an edge equal to $\pm i c$ or two edges equal up to sign, making the corresponding face diagonal divided by the edge a square root of $2$. Thus the height bound of §1.5 applies to $(1,x,y,z,w)$.

Finally, for homogeneous projected coordinates $(t,x,y,z,w)$ the inverse is given by cubics. Set $U=x(t^2-y^2)$ and $V=y(t^2-x^2)$. The seven cubics in order are

$$U,\ V,\ 2xyt,\ V+2x^2y,\ U+2xy^2,\ U+V+2xyz,\ U+V+2xyw.$$

Their coefficient sums are at most six. The triangle inequality at the archimedean places and the ultrametric inequality elsewhere give the claimed height bound. For a primitive positive integral cuboid the largest coordinate is $c$, giving the first assertion. $\square$
