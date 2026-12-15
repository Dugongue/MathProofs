# Projective decay for strictly negative curvature data

Use normalized area $d\sigma$ on the unit round sphere and $\Delta=\operatorname{div}\nabla$. Write $V_N$ for the real spherical polynomials through degree $N$, $\Pi_N$ for the corresponding orthogonal projection and
$$
 F(a)=a^2+a\Delta a-|\nabla a|^2 .
$$
For any nonnegative integer sequence $b_N$, consider the real projective system from [Exact spherical curvature witnesses, Section 5](Bands.md)
$$
 \Pi_N F(a)=t^2\Pi_N K,\qquad \Pi_N(af)=t^2,\qquad
 [a:f:t]\in\mathbb P(V_{N+b_N}\oplus V_N\oplus\mathbb R).
$$
The second right side denotes a constant function. For $s=3,4$ put
$$
 T_N^{(s)}(K)=\max\frac{t^2}{t^2+\|a\|_{H^s}^2+\|f\|_2^2},
$$
over this system, with the spectral Sobolev norm. The original angle invariant is $T_N^{(3)}$. The projective limit theorem there applies also with $H^4$ in place of $H^3$ when $b_N\to\infty$, since the lifts converge in all smooth norms and the same compactness argument applies.

**Theorem.** For any smooth strictly negative $K$,
$$
 T_N^{(3)}(K)\ \lesssim_K\
 \left(\frac{\sqrt{\log(eN)}}{N}\right)^{2/3},\qquad
 T_N^{(4)}(K)\ \lesssim_K\ N^{-2/3}.
$$
For $K=-1$,
$$
 T_N^{(3)}(-1)\ \ge\ T_N^{(4)}(-1)\ \gtrsim\ N^{-2/3}.
$$
The constants are independent of the degree allowance $b_N$. Thus for the original invariant the power of $N$ is sharp up to a logarithmic factor. For the fourth-order norm the orders match exactly on the negative constant. The additional comparison argument in [Disk](Disk.md) removes the logarithmic factor for the original invariant as well.

Strict negativity prohibits a smooth positive realizing factor. In contrast, sign-changing factors can realize the quadratic curvature equation itself. The projected reciprocal equation forces a large norm along the zero set. The lower bound uses a shrinking zero circle.

## 1. Two localization estimates

Write $\rho=|x-y|$ for chordal distance, $X_i$ for infinitesimal rotations about the three coordinate axes and $Xa=(X_1a,X_2a,X_3a)$. Then $|Xa|=|\nabla a|$ and the rotations preserve harmonic degree. For $m\ge1$ and $\|a\|_{H^s}\le m$ set
$$
 \Lambda_3(\rho)=\sqrt{\log(4e/\rho)},\qquad \Lambda_4(\rho)=1.
$$
We have
$$
 \|\nabla a\|_\infty+\|\Delta a\|_{12}\le C m,\qquad
 |Xa(x)-Xa(y)|\le C m\rho\Lambda_s(\rho). \tag{1}
$$
The first estimate follows by the Sobolev embeddings on a surface. For the second, each $X_i a$ has $H^{s-1}$ norm at most $m$, by the Dirichlet identity on each degree. For an orthonormal basis $Y_{\ell,j}$ of harmonics of degree $\ell$ set $\lambda_\ell=\ell(\ell+1)$. The sum of squared values is $2\ell+1$ and the sum of squared gradients is $(2\ell+1)\lambda_\ell$ by rotation invariance and integration. Bounding differences directly or integrating gradients along a shortest geodesic gives
$$
 \sum_j|Y_{\ell,j}(x)-Y_{\ell,j}(y)|^2
 \le C(2\ell+1)\min(1,\lambda_\ell\rho^2).
$$
Divide by $(1+\lambda_\ell)^{s-1}$ and sum, splitting at $1/\rho$. The result is bounded by $C\rho^2\Lambda_s(\rho)^2$, which proves (1) by Cauchy–Schwarz. This also controls the variation of first derivatives in uniformly bounded smooth coordinate charts since the gradient is recovered from $Xa=x\times\nabla a$ by a further cross product.

For large $N$ let $n=\lfloor N/4\rfloor+1$. Define a positive averaging operator
$$
 Jg(x)=\int W_N(x\cdot y)g(y)\,d\sigma(y),\qquad
 W_N(\cos\theta)=c_n
 \left(\frac{\sin(n\theta/2)}{\sin(\theta/2)}\right)^8,
$$
with $J1=1$ and the continuous value at zero. This is a polynomial in $\cos\theta$ of degree $4(n-1)\le N$, since the squared quotient is $(1-\cos(n\theta))/(1-\cos\theta)$. Thus $Jg=J\Pi_N g$. Rotational invariance implies that $J$ commutes with each $X_i$ and with $\Delta$. Moreover
$$
 W_N(x\cdot y)\le C N^2(1+N\rho)^{-8}. \tag{2}
$$
Indeed the unnormalized quotient has absolute value at most $\min(n,2/\rho)$ and at least $c n$ for $\theta\le1/n$. The integral of its eighth power is at least $c' n^6$.

For estimates at a fixed $x$ use $J$ as expectation in $y$. From (2), with radial density $\rho/2$, we have
$$
 J(\rho^q\Lambda_s(\rho)^2)\le C_q N^{-q}\Lambda_s(1/N)^2
 \quad(0\le q<6),\qquad
 \|W_N(x\cdot y)\rho\|_{L^{12/11}_y}\le C N^{-5/6}. \tag{3}
$$
Both follow by substituting $v=N\rho$. For $s=4$ the first estimate also bounds pure moments without any logarithm.

## 2. A forced zero and a lower bound on its length

Normalize any projective solution with $t\ne0$ by $t=1$ and put
$$
 m=(1+\|a\|_{H^s}^2+\|f\|_2^2)^{1/2}.
$$
It suffices to consider $m\le N^{1/3}$ since otherwise the upper bounds follow immediately. Throughout this range the following errors tend uniformly to zero.

At any center $x$,
$$
 \begin{aligned}
 J(a\Delta a)&=(Ja)\Delta(Ja)+O(m^2N^{-5/6}),\\
 J|Xa|^2-|XJa|^2&=O(m^2N^{-2}\Lambda_s(1/N)^2).
 \end{aligned} \tag{4}
$$
For the first formula, (1) gives $|a(y)-Ja(x)|\le C m(\rho+N^{-1})$. Apply Hölder with $\|\Delta a\|_{12}$ and (3), using also $\|W_N\|_{12/11}\le C N^{1/6}$ by (2). For the second use that the variance is bounded by the mean squared deviation from $Xa(x)$ and apply (1) and (3).

Let $K\le-\kappa<0$. If $a\ge0$, evaluate at a minimum of $Ja$. There $Ja\ge0$, $\Delta(Ja)\ge0$ and $XJa=0$. By (4),
$$
 -\kappa\ge JK=JF(a)=J(a^2)+J(a\Delta a)-J|Xa|^2\ge-o(1),
$$
which is impossible for large $N$. Changing the sign excludes $a\le0$. Thus $a$ has a zero.

At every zero $x$ Taylor's formula and (1) yield
$$
 |a(y)|\le C\left(|\nabla a(x)|\rho+m\rho^2\Lambda_s(\rho)\right).
 \tag{5}
$$
This follows by integrating along a geodesic in a small chart, using the Lipschitz bound on $a$ for points farther away. Initially $|a(y)|\le C m\rho$ suffices. Equations (1)–(3) give
$$
 J(a^2)=O(m^2N^{-2}),\quad
 |J(a\Delta a)|=O(m^2 N^{-5/6}),\quad
 \left|J|Xa|^2-|Xa(x)|^2\right|
 \le C m^2 N^{-1}\Lambda_s(1/N).
$$
In the last estimate use $|Xa|\le C m$ and Cauchy–Schwarz. All three bounds are $o(1)$. Consequently $|\nabla a(x)|^2=-JK(x)+o(1)$, so at all zeros
$$
 0<c_K\le|\nabla a(x)|\le C_K .
$$
Returning to (5) and (3) improves the bound to
$$
 J(a^2)(x)\le C_K\left(N^{-2}+m^2N^{-4}\Lambda_s(1/N)^2\right)\le C'_K N^{-2}. \tag{6}
$$

Put
$$
 R=\frac{c}{m\Lambda_s(1/N)}
$$
for a sufficiently small constant $c>0$ depending only on the target and the sphere. Take tangent projection coordinates $(u,v)$ centered at a zero, with the $u$-axis in the direction of its gradient. The inverse chart is $(u,v)\mapsto(u,v,\sqrt{1-u^2-v^2})$ after rotation. On $|u|,|v|\le R$ formula (1) keeps $\partial_u a\ge c_K/2$ and $|\partial_v a|\le c_K/4$. Indeed $R\ge1/N$ for all sufficiently large $N$ in the range under consideration, so the derivative variation is at most $C m R\Lambda_s(1/N)$. Thus the zeros contain a smooth graph $x(v)$ for $|v|\le R/2$, by opposite signs at $u=\pm R$ and strict monotonicity.

At each point of this graph the other projected equation gives $J(af)=1$. Cauchy–Schwarz and (6) yield $J(f^2)\ge c'_K N^2$. For each $y$ the distance $|x(v)-y|$ is at least $|v-y_2|$ in the rotated ambient frame. By (2),
$$
 \int_{-R/2}^{R/2} W_N(x(v)\cdot y)\,dv\le C N.
$$
Integrating the lower bound for $J(f^2)$ along the graph therefore gives
$$
 c'_K N^2 R\le C N\|f\|_2^2\le C N m^2.
$$
This proves $m^3\gtrsim_K N/\Lambda_s(1/N)$ and the two upper bounds.

## 3. An affine factor for the constant target

Let $q=N^{-1/3}$ and use the height coordinate $h$ on the sphere. Its distribution is $dh/2$ on $[-1,1]$. For $z\in I=[1-2q^2,1-q^2]$ define
$$
 a=\frac{h-z}{\sqrt{1-z^2}} .
$$
The identities $\Delta h=-2h$ and $|\nabla h|^2=1-h^2$ give $F(a)=-1$. Also $\|a\|_{H^4}^2\lesssim q^{-2}$ for large $N$.

Write $P$ for the Legendre polynomial of degree $N+1$ normalized by $P(1)=1$, and let $h_i$ be its roots. Provided $z$ avoids those roots,
$$
 f(h)=\frac{1-P(h)/P(z)}{a(h)}
$$
is a polynomial of degree at most $N$, and $\Pi_N(af)=1$ since $P(h)$ is a pure spherical harmonic of degree $N+1$.

Use Gaussian quadrature on $[-1,1]$ with probability weights $\omega_i$ at $h_i$. For completeness, orthogonality forces $N+1$ distinct sign changes inside the interval since otherwise multiplication by the product of the corresponding linear factors would contradict orthogonality. Take weights equal to the integrals of the degree-$N$ Lagrange basis. Division by $P$ and orthogonality show exactness through degree $2N+1$. Applying exactness to the squares of the basis elements proves positivity. In particular
$$
 \|f\|_2^2=(1-z^2)\sum_i\frac{\omega_i}{(h_i-z)^2}. \tag{7}
$$

Set $I'=[1-3q^2,1-q^2/2]$. The number of roots in $I'$ is $O(Nq)$. Indeed for $h=\cos\theta$ there, $\sin\theta$ is comparable with $q$ and the interval in $\theta$ has length $O(q)$. The Legendre equation shows that $v(\theta)=\sqrt{\sin\theta}\,P(\cos\theta)$ satisfies
$$
 v''+\left((N+3/2)^2+\frac{1}{4\sin^2\theta}\right)v=0 .
$$
Between consecutive roots in that interval the coefficient is at most $C N^2$. Multiplying by $v$, integrating and using the Dirichlet Poincaré inequality shows their distance in $\theta$ is at least $c/N$.

The total weight of roots in $I'$ is $O(q^2)$. Apply quadrature to $((1+h)/2)^k$ with $k=\lfloor q^{-2}\rfloor$. This is bounded below by a positive absolute constant on $I'$ for large $N$, is nonnegative elsewhere and has normalized integral $1/(k+1)$.

Discard the points in $I$ within distance $\epsilon q/N$ of any root in $I'$. For a fixed sufficiently small $\epsilon>0$ the remaining set has length at least $q^2/2$ by the root count. Average the sum in (7) over that set. For each root in $I'$ the integral of $(h_i-z)^{-2}$ over the set is at most $2N/(\epsilon q)$. The total weight bound and the length lower bound give an average contribution $O(N/q)$. For the other roots the pointwise sum is $O(q^{-4})$, since their distance from $I$ is at least $q^2/2$. These orders coincide. Choose $z$ with the sum no larger than its average. Since $1-z^2\lesssim q^2$, (7) gives $\|f\|_2^2\lesssim q^{-2}=N^{2/3}$. The point $[a:f:1]$ proves the desired lower bound for large $N$.

For each remaining positive integer $N$ any $z\in(-1,1)$ avoiding the finitely many roots yields a finite witness. Adjusting the constants covers these indices. The affine factor changes sign, so this construction is consistent with nonrealizability of $-1$ by a smooth conformal metric.
