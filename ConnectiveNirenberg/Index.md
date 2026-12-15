# A nonlocal index test at critical points with zero Laplacian

Let $K>0$ be smooth on the unit round sphere, with $\Delta=\operatorname{div}\nabla$. We give a sufficient condition for exact realization as Gaussian curvature in the round conformal class. The calculation uses the finite-dimensional system of [Balance](Balance.md) and the three first harmonic equations of [Density](Density.md). The usual index sum for nonvanishing critical Laplacians goes back in the positive case to Chang, Gursky and Yang. See also M. T. Anderson, [The Nirenberg problem of prescribed Gauss curvature on the 2-sphere](https://www.math.stonybrook.edu/~anderson/nirenbfinal.pdf), Theorem 1.2. We include the degree argument to specify what happens when the leading Laplacian coefficient vanishes. No priority claim is made.

Related finite-part terms occur in the mean field literature. See D. Bartolucci, A. Jevnikar, Y. Lee and W. Yang, [*Uniqueness of bubbling solutions of mean field equations*](https://arxiv.org/abs/1704.02354), especially the definition of $D(q)$, Theorem 1.3 and the earlier work of Chang, Chen and Lin and of Chen, Lin and Wang cited there. We use a circular mean on the round sphere and do not claim priority for this type of obstruction.

## 1. The criterion

Assume all critical points are isolated, hence finite in number. Write $i(p)$ for the local index of $\nabla K$ at $p$, so $i(p)$ is the sign of the Hessian determinant at a nondegenerate point. At each critical point with $\Delta K(p)=0$ assume

* $|\nabla K(x)|\ge c_p\,\operatorname{dist}(x,p)^{m_p}$ near $p$ for some $c_p,m_p>0$,
* the following absolutely convergent integral is nonzero,
$$
 J(p)=\int_0^\infty\frac{\bar K_p(r)-K(p)}{r^3}\,dr.
$$

Here $\bar K_p(r)$ is the circular mean at radius $r$ in stereographic coordinates with $p$ at zero. The first condition holds for a nonsingular Hessian by the inverse function theorem. The second integral converges because the quadratic coefficient of the circular mean is $\Delta K(p)$.

Define
$$
 \mathcal A=\{p\mid \nabla K(p)=0,\quad
     \Delta K(p)<0\ \text{or}\ (\Delta K(p)=0,\ J(p)<0)\}.
$$

**Theorem.** If
$$
 \sum_{p\in\mathcal A} i(p)\ne1,
$$
there is a smooth $u$ with $1-\Delta u=K e^{2u}$. Independently of the index sum, under the stated hypotheses the set of solutions for this fixed $K$ is compact in the smooth topology.

The sign of $J$ is nonlocal. For a spherical polynomial it is obtainable by finite algebraic operations from $K$ and $p$. Indeed put $t=(1-r^2)/(1+r^2)$ and let $P_p(t)$ denote the mean of $K$ at height $t$ along $p$. This is a polynomial in $t$ with coefficients polynomial in $p$ and the input coefficients. To see this, average monomials of $tp+\sqrt{1-t^2}\,\omega$ over the unit circle in $p^\perp$. Odd moments of $\omega$ vanish and even moments are sums of pairings with $I-pp^{\mathsf T}$ divided in order $2j$ by $2\cdot4\cdots(2j)$, by polar integration of a Gaussian in that plane. At a point with zero Laplacian, $P'_p(1)=0$. Hence
$$
 J(p)=\int_{-1}^1 \frac{P_p(t)-P_p(1)}{(1-t)^2}\,dt
$$
is the integral of a polynomial. For positive Morse polynomials satisfying the hypotheses, the test therefore uses real algebraic critical points relative to the coefficient field, Hessian signs and polynomial moments.

## 2. Uniform exclusion of escape along the homotopy

Put $K_s=1+s(K-1)$ for $0\le s\le1$. Throughout this homotopy we may use common positive lower and upper bounds for $K_s$ and an upper bound for $|\nabla\log K_s|$. In [Balance](Balance.md), use these bounds for the constants and the finite cutoff. If necessary decrease the lower bound and increase the upper one to put 1 strictly between them.

We claim that every zero of the balanced system representing a metric for $0<s\le1$ has its Möbius parameter $a$ bounded away from the unit sphere, uniformly in $s$. Suppose instead $a_j\to p$ on that sphere, write $b_j=a_j/|a_j|$ and $d_j=(1-|a_j|)/(1+|a_j|)$. Pass to a subsequence with $s_j$ converging. In the coordinates of [Density, Section 2](Density.md), the pulled-back curvatures are $c_j+s_j q_j$ with
$$
 c_j=K_{s_j}(b_j),\qquad
 q_j(z)=K(d_j z)-K(b_j)
$$
using stereographic frames centered at $b_j$. The balanced bounds, elliptic compactness and the constant-curvature argument in [Density, Section 3](Density.md) imply that these solutions enter its small chart. Hence their defect equations, divided by $s_j$, give
$$
 0=\int Y q_j\,d\sigma+O(s_j\|q_j\|_{3/2}^2). \tag{1}
$$
Here $Y$ consists of the three ambient coordinate functions in those frames and $\sigma$ is normalized round area. The constants are uniform as $s_j\to0$ as well.

Write $d=d_j$, $b=b_j$, $q=q_j$ and $L=\log(1/d)$. By (2) of [Density](Density.md),
$$
 \|q\|_{3/2}=O(d|\nabla K(b)|+d^{4/3}),\qquad
 \int Y_{\rm tan} q\,d\sigma=d\,\nabla K(b)+o(d^2).
$$
The factor of two relative to the stereographic coordinate gradient comes from the round metric at zero. Initially (1) gives $|\nabla K(b)|=O(d)$, then reinsertion gives $|\nabla K(b)|=o(d)$. The radial expansion and (1) force $\Delta K(p)=0$. By the assumed power lower bound at $p$ we have $\operatorname{dist}(b,p)=O(d^{1/m_p})$. It follows that $\Delta K(b)L\to0$.

The radial calculation (3) in [Density](Density.md) now gives
$$
 d^{-2}\int Y_0 q\,d\sigma\longrightarrow-2J(p).
$$
Indeed subtract $\Delta K(b)r^2$ up to radius one. This costs $O(|\Delta K(b)|(1+L))$ after normalization. The remaining mean differences are uniformly $O(r^3)$ near zero and bounded at infinity. The normalized kernel is bounded by $2r^{-3}$, so dominated convergence applies. Since $\|q\|_{3/2}^2=o(d^2)$, (1) contradicts $J(p)\ne0$.

This proves the uniform exclusion. In particular, when $s=1$ the balancing maps and their inverses vary in a compact smooth family. The balanced bounds give a uniform bound on the original exponents as well. Elliptic estimates, bootstrapping and closedness of the equation prove the asserted compactness.

## 3. Reduction of the degree to the boundary

Write $F_a$ for the ball-parametrized conformal map of [Balance](Balance.md), and define on the open unit ball
$$
 B(a)=\int x K(F_a(x))\,d\sigma(x).
$$
Take a radius $R<1$ sufficiently close to one to enclose all the parameters in Section 2. Below we also show $B$ is nonzero on every such sphere with $R$ sufficiently close to one.

We explain why a nonzero Brouwer degree of $B$ on $|a|<R$ implies existence. In [Balance, Section 4](Balance.md) use unknowns $(a,z)$ with $|a|<R$ and $z$ in the interior of the prescribed bounds on the space $V_N$ of harmonics through degree $N$. Denote the reconstructed exponent by $u=z+h$, with $h$ the unique fixed point of the high harmonic contraction. Let $P$ be projection onto the harmonics of degree one and put
$$
 \begin{aligned}
 D_s(a,z)&=-\int x\,\mathcal R_s\,d\sigma,\\
 C_s(a,z)&=\left((I-P)\Pi_N\mathcal R_s,\ \int x e^{2u}\,d\sigma\right),\\
 \mathcal R_s&=1-\Delta u-K_s(F_a)e^{2u}.
 \end{aligned}
$$
Only the low projections of $\mathcal R_s$ are needed. The output of $C_s$ is identified linearly with a space of the same dimension as $V_N$. The maps are continuous on the compact closure and smooth near $s=0,z=0$, by the contraction and implicit function theorem in $C^0$. The system $(D_s,C_s)=0$ is precisely the finite system of [Balance](Balance.md). It has no boundary zeros for $s>0$ by Section 2 and the strict slack in the low harmonic bounds at solutions.

At $s=0$ all zeros have $z=0$ by the balanced constant-curvature classification. The derivative in $z$ of $C_0$ there is the fixed isomorphism
$$
 A\zeta=\left(-(I-P)(\Delta+2)\zeta,\ 2\int x\zeta\,d\sigma\right).
$$
The high part contributes nothing to these derivatives by orthogonality. Uniformly for $|a|\le R$ and small $s$, there is a unique small branch $z_s(a)$ solving $C_s=0$, by the implicit function theorem. All zeros lie in any prescribed small neighborhood of $z=0$ for sufficiently small $s$ by compactness. Since the linearized exponent term pairs to zero against $x$,
$$
 s^{-1}D_s(a,z_s(a))=B(a)+O(s)
$$
uniformly on this compact ball.

For clarity, restrict to a small ball in $z$ containing this branch in its interior. The straight homotopy from $C_s(a,z)$ to $A(z-z_s(a))$ has zeros precisely at $z_s(a)$, since the derivative in $z$ stays uniformly close to $A$ there. With that second component fixed we may replace $D_s(a,z)$ by $D_s(a,z_s(a))$. After this replacement move $z_s(a)$ to zero in the second component. These homotopies have no boundary zeros. The product property of Brouwer degree and the uniform expansion now show that the absolute degree of the full system for small positive $s$ equals the absolute degree of $B$ on $|a|<R$. By homotopy invariance on the original domain for $s$ from this small value to one, nonzero degree gives a zero at $s=1$.

## 4. Evaluation and an example

On $a=Rb$ with $|b|=1$ set $d=(1-R)/(1+R)$. The tangential part of $B(Rb)$ is $d\nabla K(b)+o(d^2)$ uniformly. Its radial part is the circular integral of Section 2. Homotope the tangential part by straight interpolation to $d\nabla K(b)$, leaving the radial part unchanged. If a zero occurred along such homotopies for radii tending to one, we would have $|\nabla K(b)|=o(d)$ along a sequence tending to a critical point $p$. For $\Delta K(p)\ne0$ the leading radial coefficient is $-2\Delta K(p)$ after division by $d^2\log(1/d)$. For $\Delta K(p)=0$ the radial part divided by $d^2$ tends to $-2J(p)$ by Section 2. Both exclude a zero. This proves the required boundary nonvanishing, including throughout this homotopy.

At each critical point the radial coefficient thus has positive sign exactly on $\mathcal A$ for $R$ close to one. We can interpolate it to a smooth function $f$ equal to $+1$ near $\mathcal A$ and $-1$ near the other critical points, and rescale the tangential coefficient to one, without passing through zero. The boundary degree is therefore the degree of the normalization of
$$
 b\longmapsto \nabla K(b)+f(b)b .
$$
For $f$ replaced by $1$ the degree is one by shrinking the gradient to zero. On the cylinder $[0,1]\times S^2$ use the homotopy with radial coefficient $1-t+t f$. The only zeros are at $t=1/2$ over critical points outside $\mathcal A$. With increasing $t$ first in the product orientation, the local degree is $-i(p)$ since the radial derivative is $-2$ and the tangential field has index $i(p)$. This local product formula uses an oriented tangent frame on a disk about $p$, so it also holds at degenerate isolated zeros. The degree difference across the cylinder is the sum of these local degrees. Since all indices sum to two by Poincaré–Hopf, the desired degree is
$$
 1-\sum_{p\notin\mathcal A,\ \nabla K(p)=0}i(p)
 =\sum_{p\in\mathcal A}i(p)-1.
$$
This proves the theorem.

**Example.** On $x^2+y^2+z^2=1$ put
$$
 K=3+x^2-y^2+\frac1{20}(1-z)^2(1+z)+\varepsilon(x^3+2y^3).
$$
For all sufficiently small $|\varepsilon|$ this is positive and realizable. At $\varepsilon=0$ both poles are saddles. At the north pole the Laplacian vanishes and $J=\int_{-1}^1(1+t)\,dt/20=1/10>0$. At the south pole the Laplacian is positive because the added term has positive quadratic part there. Away from the poles, in longitude $\theta$ the angular term is $(1-z^2)\cos(2\theta)$, so stationarity requires $\cos(2\theta)=\pm1$. Along the two positive meridians the height function
$$
 3+(1-z^2)+(1-z)^2(1+z)/20
$$
is strictly concave with its maximum interior. Along the other two meridians changing the plus sign of $1-z^2$ to minus gives a strictly convex function with its minimum interior. These assertions follow by differentiation, since the added term has second derivative of absolute value at most $8/20$ and first derivative of absolute value at most $4/20$. The mixed derivative vanishes there. Thus there are two nondegenerate maxima and two nondegenerate minima besides the saddles.

The cubic perturbation has zero two-jet at both poles and zero circular mean about that axis. It preserves the two saddles and the radial signs. The other simple critical points persist with the same types and no others arise by compactness away from their neighborhoods. Only the two maxima count in $\mathcal A$, so the sum is two. This example uses the nonlocal term at a point where the ordinary critical Laplacian test is silent. The theorem is sufficient and does not decide the degree-zero case.
