# Phase restrictions at irrational poles of exponential cylinders

This note treats the poles of a plane curve where the two dominant additive coordinates have irrational ratio. At a nonreal ratio the new restriction is geometric. Failure of density forces the Newton polygon of the torus equation to have very special directions in the complex plane determined by the pole.

## 1. Statements

Write $T=\mathbf C^\times$. Let $X\subset\mathbf C^2$ be an irreducible additively free curve, $B\subset X\times T^2$ an irreducible surface dominating $X$, multiplicatively free in $u_1,u_2$, and $Z\subset B\times\mathbf C^s$ irreducible of dimension $s+1$, dominating $B$, with $s\ge1$. Assume $(x,y)$ is additively free on $Z$. Thus nonzero integral linear forms in the additive coordinates and nontrivial monomials in the stated torus coordinates are nonconstant. We consider the transverse exponential points
$$
         u=\exp x,\qquad v=\exp y
         \qquad\text{on } V=Z\times T^s.
$$
We require smoothness and transversality to the graph of coordinatewise exponentiation. These are varieties of codimension three in the [exponential-algebraic closedness problem](https://arxiv.org/abs/2203.13767). Let $\Delta$ be the Newton polygon of the irreducible Laurent equation for the generic torus fibre of $B$ over $\mathbf C(X)$. It is defined up to translation and may be a segment.

Fix a point on the smooth compact model of $X$ with a pole and write the expansion using a parameter $t$ tending to infinity as
$$
                  x=v_D t^D+\cdots+v_1t+O(1).
$$
Assume the entries of $v_D\in\mathbf C^2$ are linearly independent over $\mathbf Q$. Denote their ratio $(v_D)_2/(v_D)_1$ by $\alpha$. Say that there is a second direction if some $v_j$, $0<j<D$, is not complex proportional to $v_D$. In that case let $d$ be the largest such $j$. Equivalently $d$ is the pole order after applying a nonzero complex row killing $v_D$.

**Theorem.** The transverse exponential points are Zariski dense in $V$ in each of the following cases.

1. $\alpha$ is real and there is a second direction.
2. $\alpha$ is nonreal and some edge of $\Delta$ has, under the map
   $$
                       L(a)=a\cdot v_D\in\mathbf C,
   $$
   no nonzero perpendicular vector in the lattice $L(\mathbf Z^2)$.
3. $\alpha$ is nonreal and there is a second direction, except possibly when $d=D/2$ and $L(\Delta)$ is an equilateral triangle.

For the second assertion, a segment counts as an edge. In particular if $\alpha$ is nonreal and not imaginary quadratic and $\Delta$ has dimension two, density holds unless $L(\Delta)$ is a rectangle. In case 3 even the triangle exception requires $\alpha$ imaginary quadratic.

The bounded-remainder case for a real ratio is covered separately by the [algebraic extension theorem over a curve](../AlgebraicExponentialLifts/Lifts.md). Indeed then $x_2=\alpha x_1+O(1)$ and no two distinct monomials have the same slope by irrationality. For rational leading directions see [Exponential points on cylinders over plane curves with unequal pole orders](../ExponentialCylinderDensity/PoleOrders.md), denoted by **PO** below. We use its differential obstruction and ramified coordinate construction. The growth needed here can be a full exponential in the period index, beyond the sector integer-value estimate there.

## 2. Choosing a branch by a polygon edge

As in PO §5 it suffices to work with a scalar lift $s=1$. To recall why, the integral rows $r$ with $ry$ algebraic over the function field of $B$ have rank at most one, by the relative dimension $s-1$. In rank one a monomial change paired with an integral linear change makes the first row a primitive generator. The remaining additive coordinates are free variables by dimension, so take a product with the exponential graph there. In rank zero, density on $B$ suffices by applying exponential independence to a curve in the fibre through a smooth lift, with all finitely many required exponent differences nonconstant. For density on $B$ itself take the scalar lift equal to the second torus coordinate in the adapted coordinates below. It is algebraically independent over $\mathbf C(X)$ by dominance.

Fix an edge with a primitive integral direction $a$. Choose a second row $b$ so $(a,b)$ is unimodular and write
$$
        x'=a x,\qquad x''=b x,\qquad u'=u^a,\qquad u''=u^b.
$$
Choose signs so the edge gives the highest power of $u''$ in the transformed Laurent equation. Such a choice is possible since the second exponent of a row $m$ in this basis is $\det(a,m)/\det(a,b)$. It is automatic for the segment. The leading coefficient as a polynomial in $u''$ is a Laurent polynomial in $u'$ with at least two terms. In particular $B\to X\times T$ with coordinates $(x,u'')$ is dominant and generically finite. Put
$$
                     \beta=L(b)/L(a).
$$
When $\alpha$ is nonreal choose the sign of $a$ so that $\Im\beta<0$. Changing that sign leaves the highest edge unchanged.

Set $\xi=x'/(2\pi i)$ and choose a sheet near the positive $\xi$-ray. Then
$$
          x''=2\pi i\beta\xi+P(\xi)+H(\xi^{-1/D}),
       \qquad P(\xi)=\sum_{j=1}^{D-1} c_j\xi^{j/D}
                \tag{1}
$$
with $H$ holomorphic at zero. With a second direction the largest index with $c_j\ne0$ is $d$. If $\alpha$ is real, $\beta$ is real irrational. In that case we can choose the sign of $a$ and the sheet to have $\Re c_d>0$. Indeed as the sign and the $D$ sheets vary, the nonzero leading term of $x''-\beta x'$ acquires all rotations by multiples of $\pi d/D$. This follows by inverting $x'\sim L(a)t^D$. The rotation has order at least three, so some choice has positive real part. For nonreal $\alpha$ all sheets can be used.

Fix a nonempty principal open of $Z\times T$ to be met. Over a finite cover of a dense open of $Z$ write its complement as $v=\psi_j$ for a finite list of nonvanishing algebraic functions. Use a splitting field over $\mathbf C(Z)$ of its defining Laurent polynomial in $v$, as in PO §4. Shrink to finite étale maps over an open in $(x,u'')$ with all coordinates in use smooth and the factorization valid. We take $x''$ as a local parameter on the curve, possible after shrinking. Require also that the fibre in $u'$ consists of all the torus roots of the specialized Laurent polynomial. This holds over an open by the generic equation and by removing the vanishing of its extreme coefficients.

Use $\tau=\xi^{-1/D}$ as the vanishing local coordinate and introduce $r=(u'')^{-1}\tau^{-A}$ for a large integer $A$. On the product of two sufficiently small punctured discs in $\tau,r$ the chosen conditions hold. Indeed the nonzero denominators are Laurent polynomials in $u''$ over meromorphic germs in $\tau$. Factoring out the highest power of $u''$ and substituting $(u'')^{-1}=r\tau^A$ gives a power of $\tau$ times a holomorphic unit for $A$ large. The simultaneous construction of PO §4 then gives, for $f=u',y,\psi_j$,
$$
         f=\xi^{\lambda_f}\exp(\mu_f x'')\,
                 U_f(\xi^{-1/M},\xi^{A/M}\exp(-x''/m)),
          \qquad M=mD ,
              \tag{2}
$$
on $u''=\exp x''$. Here $m$ is a positive integer, $\lambda_f\in\frac1M\mathbf Z$, $\mu_f\in\frac1m\mathbf Z$, and $U_f$ is holomorphic and nonvanishing at the origin. More precisely, prior to setting $u''=\exp x''$, on a sheet after taking $m$-th roots of $\tau,r$, each function is a monomial times a holomorphic unit. This follows by killing the finite monodromy and bounding both $f$ and $1/f$ by powers of the inverse coordinates via monic equations. The substitution is valid on the positive ray by (1). For real $\beta$ we do not need a fixed complex sector around this ray.

**A sheet can be chosen with $\mu_{u'}=0$.** For fixed sufficiently small nonzero $\tau$, let $r$ approach zero. The polynomial in $u'$ after removal of the highest power of $u''$ tends to its edge polynomial, with at least two terms and thus a nonzero finite root. A nearby root exists for all small $r$ by Rouché's theorem. Every such point has a lift to the finite cover. A function on a sheet with nonzero $r$-exponent tends to zero or infinity. Since there are finitely many sheets, at least one has zero exponent. This gives the stated choice, independently for every original $\xi$-sheet. All needed information about the edge is retained in that choice.

## 3. Inverting at the positive integers

Now put
$$
              T_0=\frac{x'-\log u'}{2\pi i}.
$$
Write $\lambda=\lambda_{u'}$ and $\kappa=\lambda/(2\pi i)$. For large positive integers $n$ a solution of $T_0=n$ on the chosen sheet has
$$
       \xi=n+\kappa\log n+G(w,b_0,E),\quad
       w=n^{-1/M},\qquad b_0=w\log n,
                         \tag{3}
$$
where
$$
       E=n^{A/M-\beta\lambda/m}
                    \exp(-(2\pi i\beta n+P(n))/m)
$$
and $G$ is holomorphic at zero. In both cases of (1), $|E|$ tends to zero faster than every power of $n^{-1}$.

To check this solve for $g=\xi-n-\kappa\log n$. Then
$$
        \xi/n=1+\kappa w^{M-1}b_0+w^M g,
$$
and $P(\xi)-P(n)$ is holomorphic in $(w,b_0,g)$ and zero at $w=b_0=0$, since $mj\le M-1$ for each term of $P$. In (2) the second small argument is therefore $E$ times a holomorphic unit, including the factor $\exp(-2\pi i\beta g/m)$. Use a fixed logarithm of the unit $U_{u'}$. The equation for $g$ becomes
$$
       g=\kappa\log(\xi/n)
           +\frac1{2\pi i}\log U_{u'}(\xi^{-1/M},\xi^{A/M}\exp(-x''/m)).
$$
Its right side is holomorphic in the independent variables $(w,b_0,E,g)$ and independent of $g$ at $w=b_0=E=0$. The implicit function theorem proves (3). This construction works also for continuous positive real arguments and gives analytic germs at each sufficiently large such argument.

Each solution gives an exponential point after setting $v=e^y$. It is transverse by the étale coordinates $(x,u'')$ and the free variation of $v$. In detail, $x''-\log u''$ is a submersion and the derivative of $T_0$ with respect to $\xi$ on this curve is $1+o(1)$ at our points. Differentiating the second small argument in (2) multiplies it by a bounded factor from (1), while the first has derivative tending to zero. These observations prove the rank assertion on the splitting cover, hence on $Z$.

Substituting (3) gives
$$
 \begin{split}
      f(n)&=n^{\gamma_f}
           \exp\big(\mu_f(2\pi i\beta n+P(n))\big)\,V_f(w,b_0,E),\\
      \gamma_f&=\lambda_f+\mu_f\beta\lambda
 \end{split}
                     \tag{4}
$$
with $V_f$ a holomorphic unit. Fix logarithms of the $\psi_j$ from this formula. Their magnitudes as logarithms are $O(n)$, including the possibly large imaginary parts. If all transverse points fail the prescribed open condition, then at every sufficiently large integer $n$ at least one of
$$
                h_j(n)=\frac{y(n)-\log\psi_j(n)}{2\pi i}
                   \tag{5}
$$
is an integer. A constant Laurent polynomial with no roots gives the desired point immediately.

## 4. Small lifts and the phase obstruction

Suppose first $\mu_y\le0$. Each $h_j$ has the form
$$
                      n^{a/M}U(w,b_0,E),\qquad a\in\mathbf Z
                 \tag{6}
$$
with $U$ holomorphic at zero. Indeed, for $\mu_y<0$ extract the positive integral power $E^{-m\mu_y}$ in (4). The remaining power of $n$ has exponent $\lambda_y+A\mu_y/D$ since the terms in $\beta\lambda$ cancel. In the logarithms in (5), complex coefficients of $\log n$ are harmless.

Set $E=0$ in (6) and denote the result by $H_j(n)$. The error decreases faster than any inverse power of $n$. If $H_j$ is not a polynomial, choose a fixed derivative order $k$ larger than $\max(a/M,0)+1$. That derivative is nonzero and has a leading term $c n^\rho(\log n)^b$ with $c\ne0$, tending to zero. This is the power-log calculation of PO Lemma 3 without the exponential variable. Thus every divided difference of order $k$ at distinct integer nodes in $[n,n+L]$, for fixed $L$, is asymptotic to that leading term divided by $k!$, uniformly as $n\to\infty$. The errors from restoring $E$ do not change the asymptotic, since the node spacings are at least one. If all the values there were integral the divided difference would be in $\frac1{L!}\mathbf Z$ for integral $L$. This follows from the Lagrange formula, since for any one node the product of its distances from the others divides $L!$. Consequently there are at most $k$ integral values in each such interval for large $n$, proving density zero.

If $H_j$ is a polynomial with some coefficient outside $\mathbf Q$, take the highest such degree $k$. Subtract the higher rational terms and multiply by a common denominator for them. At nodes where $h_j$ is integral the resulting values are integral. Their divided differences of order $k$ in a fixed length interval would tend to a number outside $\mathbf Q$ while belonging to the same fixed discrete rational group. Again this gives density zero, including $k=0$.

Finally if $H_j\in\mathbf Q[n]$, the error either vanishes identically as a germ or is eventually nonzero. Indeed the smallest positive power of $E$ with a nonzero coefficient gives a power-log leading term times that power of $E$, with all remaining terms negligible relative to it. In the nonzero case the bounded denominators of $H_j(n)$ preclude integral values for large $n$. The identically vanishing case would give
$$
                  \frac{y-\log\psi_j}{2\pi i}=H_j(T_0)
$$
on a varying branch with $u''=e^{x''}$. More explicitly, if there is no nonzero coefficient germ then the convergent expansion gives the identity on a whole tail of continuous real arguments in (3). Hence it holds locally by analytic continuation. This contradicts PO Lemma 4 applied in the coordinates $(x',x'')$. We have shown that the finite union in (5) cannot cover a tail when $\mu_y\le0$.

It remains to consider $\mu_y>0$. Then $|y(n)|$ exceeds every fixed power of $n$. If (5) holds for some $j$ at every large $n$, then $|\Re y(n)|=O(n)$ there. Since $V_y$ in (4) tends to a nonzero constant, we obtain
$$
        \operatorname{dist}\left(
          2\pi\mu_y(\Re\beta)n+\mu_y\Im P(n)+(\Im\gamma_y)\log n+C,
                          \pi\mathbf Z\right)\longrightarrow0
                         \tag{7}
$$
for some real $C$. Taking consecutive differences gives the necessary condition
$$
                             2\mu_y\Re\beta\in\mathbf Z .
                         \tag{8}
$$
For real irrational $\beta$ this is impossible, proving assertion 1.

For nonreal $\beta$, subtract the linear term of (7). The remaining function has consecutive increments tending to zero, so its nearest multiple of $\pi$ must eventually be fixed. It therefore converges. Distinct positive powers dominate one another and $\log n$, so
$$
                 \Im c_j=0\ \text{for every }j,\qquad
                 \Im\gamma_y=0 .
                       \tag{9}
$$
In particular $\lambda=0$ since $\mu_y\Im\beta\ne0$. By (8) the number $\Re\beta$ is rational. Geometrically this says that $\Re(L(b)/L(a))$ is rational, equivalently some nonzero integral combination of $L(b),L(a)$ is perpendicular to $L(a)$. The edge was arbitrary, proving assertion 2.

## 5. Geometry of the remaining directions

For nonreal $\alpha$, the real map $L$ is invertible. If a second direction is present, put
$$
            K=\det(v_D,v_d)\ne0 .
$$
For each sign choice fixed by $\Im\beta<0$, the leading coefficient of $P$ in (1) is
$$
      c_d=\frac{\det(a,b)K}{L(a)}
                       \left(\frac{2\pi i}{L(a)}\right)^{d/D}.
                   \tag{10}
$$
Here determinants of the two coordinate vectors and of the rows use their displayed order. This follows by expanding $x''-\beta x'$ and using $t^D\sim 2\pi i\xi/L(a)$. All choices of the $D$-th root occur on the different sheets. Under failure of density, every such $c_d$ is real by (9). Since replacing the chosen root by its adjacent root multiplies $c_d$ by $e^{2\pi i d/D}$ and $0<d<D$, this forces $d=D/2$. Squaring (10) now gives
$$
                           2\pi i K^2/L(a)^3>0
                         \tag{11}
$$
as a positive real number.

For a segment, keep $a$ and let $b$ be as above. The opposite choices $-a,-b$ also satisfy the same sign and highest-edge conditions. Then (11) changes sign, a contradiction. For a two-dimensional polygon the choices of $a$ orient its edges consistently around the boundary. Indeed
$$
           \Im(L(b)/L(a))
             =\det(a,b)\Im(\overline{(v_D)_1}(v_D)_2)/|L(a)|^2 ,
$$
so $\det(a,b)$ has constant sign. For each edge all other points $m$ of the polygon obey $\det(a,m-m_0)/\det(a,b)\le0$ with $m_0$ on that edge, by the highest-power convention. Thus the polygon is on the same side of each oriented edge. By (11) all the directed edges of its image have directions among three rays separated by $120$ degrees. A convex polygon can have only one edge on each directed ray, counting full edges. Closing a nondegenerate polygon requires all three rays, and its three lengths must be equal by linear dependence of the three unit vectors. This proves assertion 3.

Finally perpendicularity in the plane induces a projective involution on directions in the row space of $L$. If three distinct rational directions have rational images, the projective map is defined over $\mathbf Q$, since an ordered triple determines a projectivity. Equivalently the Gram matrix
$$
              \begin{pmatrix}1&\Re\alpha\\ \Re\alpha&|\alpha|^2\end{pmatrix}
$$
is rational up to scalar. Indeed the perpendicular map is represented by this matrix followed by a quarter turn, and the normalization divides by $|(v_D)_1|^2$. The upper left entry then implies $\Re\alpha,|\alpha|^2\in\mathbf Q$, making $\alpha$ imaginary quadratic. Two distinct rational directions with rational images also give a third unless the two are perpendicular, since no direction is perpendicular to itself. If $\alpha$ is not imaginary quadratic, (8) therefore allows only a single perpendicular pair of edge directions in the two-dimensional case. This gives a rectangle after applying $L$, as claimed. $\square$

No converse is asserted for the resonance conditions (8)–(11). For instance on a complex line of imaginary quadratic slope, full exponential growth together with a stationary phase can occur, and the argument only supplies necessary conditions there.
