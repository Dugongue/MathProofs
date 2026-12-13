# Nontangential limits of bounded minimal graphs over the hyperbolic disk

**Catalogue 745.** Pascal Collin and Harold Rosenberg ask in [*Asymptotic values of minimal graphs in a disc*, Ann. Inst. Fourier 60 (2010), p. 2358](https://aif.centre-mersenne.org/item/10.5802/aif.2610.pdf#page=3) whether a bounded minimal graph over the hyperbolic disk has radial limits almost everywhere. We prove the stronger assertion with nontangential limits.

**Theorem.** Let $u$ be a bounded $C^2$ solution of the minimal graph equation in $\mathbb H^2\times\mathbb R$ on the entire Poincaré disk $D$. There exists $f\in L^\infty(\partial D)$ such that for almost every $\xi\in\partial D$ and every $B>1$,
$$
       u(x)\longrightarrow f(\xi)
       \quad\text{as }x\to\xi,\qquad |x-\xi|\le B(1-|x|).
$$
Here almost everywhere refers to ordinary angular measure. Radial approach is included.

The main point is that the nonlinear equation is the Euclidean Laplace equation with an integrable divergence term. Integrability alone gives control of local averages. A second use of the same energy estimate controls the oscillation on a suitable circle, after which the maximum principle gives the pointwise limit.

## 1. A finite measure from the equation

Set $w(x)=(1-|x|^2)/2$. The base metric is $w^{-2}dx^2$. All derivatives and measures below are Euclidean. In two base dimensions the conformal factors cancel in the flux, giving
$$
       \operatorname{div}(A\nabla u)=0,\qquad
       A=(1+w^2|\nabla u|^2)^{-1/2}.
$$
Indeed, the area integrand is $w^{-2}\sqrt{1+w^2|\nabla u|^2}$ and its derivative in the gradient variable is $A\nabla u$. Put
$$
       F=(1-A)\nabla u,\qquad e=wA|\nabla u|^2.
$$
We have
$$
          \Delta u=\operatorname{div}F,\qquad
          |F|\le e,\qquad wA|\nabla u|\le1 .
          \tag{1}
$$
For the middle inequality use $1-A=A(\sqrt{1+s^2}-1)\le As$ with $s=w|\nabla u|$.

Write $M=\|u\|_\infty$. On the disk $D_R$ of radius $R<1$, integrate the divergence of $w e^{2u} A\nabla u$. Substituting $A\nabla u=\nabla u-F$ in the term involving $\nabla w$ gives
$$
\begin{aligned}
 2\int_{D_R} e^{2u}e
 &=\int_{\partial D_R}w e^{2u} A\partial_\nu u
    -\tfrac12\int_{D_R}\nabla w\cdot\nabla(e^{2u})
    +\int_{D_R}e^{2u}\nabla w\cdot F .
\end{aligned}
$$
The first term is at most $2\pi e^{2M}$ by (1). The second is at most $\pi e^{2M}$ by integration by parts, since $\Delta w=-2$ and $|\nabla w|\le1$. The last is at most $\int_{D_R}e^{2u}e$. Absorbing it and letting $R\uparrow1$ yields
$$
       \mu(D)\le 3\pi e^{4M},\qquad d\mu=e\,dx .
       \tag{2}
$$
In particular $F\in L^1(D)$. We will use the following elementary consequence at almost every boundary point,
$$
                     \mu(B(\xi,t)\cap D)=o(t)\qquad(t\downarrow0).
                     \tag{3}
$$
For a proof let $g_m(\theta)=\int_{1-1/m}^1 e(re^{i\theta})r\,dr$. The functions are integrable and decrease to zero almost everywhere. At any common Lebesgue point $\theta_0$ with this convergence, put $\xi=e^{i\theta_0}$. For $t<1/m$ the part of the disk within $t$ of $\xi$ has radius greater than $1-1/m$ and circular angular distance at most $\pi t$ from $\theta_0$ by the chord bound. The limsup of the ratio in (3) is thus at most $2\pi g_m(\theta_0)$ for every $m$.

## 2. A bounded harmonic part

Identify the plane with $\mathbb C$. For $x,y\in D_R$ the Dirichlet Green function for $-\Delta$ is
$$
      G_R(x,y)=\frac{1}{2\pi}\log
          \frac{|R^2-\bar x y|}{R|x-y|}.
$$
It vanishes on the boundary and has the logarithmic fundamental singularity at $x$. Let $h_R$ be the harmonic extension of the boundary values of $u$ on $\partial D_R$. Green's formula and (1) give
$$
              u(x)=h_R(x)+\int_{D_R}\nabla_y G_R(x,y)\cdot F(y)\,dy.
$$
Integration by parts at the singularity is justified by deleting a small circle, whose boundary term is $O(\varepsilon|\log\varepsilon|)$ since $F$ is locally bounded. Differentiating gives
$$
     |\nabla_yG_R(x,y)|
       =\frac{R^2-|x|^2}{2\pi |R^2-\bar x y|\,|x-y|}
       \le\frac{1}{\pi|x-y|}.
$$
Here $|R^2-\bar x y|\ge R(R-|x|)$. For fixed $x$ this majorant times $|F|$ is integrable by local boundedness and (2). Hence the integral converges by dominated convergence as $R\uparrow1$.

Take a sequence $R\uparrow1$ along which $u(Re^{i\theta})$ converges weak-* in $L^\infty$ to some $f$, possible by the uniform bound and separability of $L^1$ on the circle. For fixed $x$ the Poisson kernels for $x/R$ converge uniformly to the one for $x$. We obtain
$$
          u(x)=h(x)+v(x),\qquad h=P[f],\qquad
          v(x)=\int_D\nabla_yG_1(x,y)\cdot F(y)\,dy.
          \tag{4}
$$
At every Lebesgue point $\xi$ of $f$, $h$ tends to $f(\xi)$ in each fixed nontangential region by the Poisson integral theorem. Equivalently the Poisson kernel there is bounded by a constant depending on the aperture times $\delta/(\delta^2+|\zeta-\xi|^2)$ for $\zeta\in\partial D$ and $\delta=1-|x|$. Summing the errors $|f(\zeta)-f(\xi)|$ on dyadic arcs gives this limit directly.

## 3. Averaging near a boundary point

Fix a point $\xi$ satisfying (3) and the Lebesgue point property for $f$. Fix $B>1$ and suppose $|x-\xi|\le B\delta$ where $\delta=1-|x|\downarrow0$. Write $U=B(x,\delta/2)$. We claim
$$
              \int_U |u-f(\xi)|=o(\delta^2),
              \qquad \int_U|\nabla u|=o(\delta).
              \tag{5}
$$
All points $z$ of $U$ remain in a fixed wider nontangential region, so the first estimate holds for $h$ in place of $u$. To handle $v$ use
$$
     |\nabla_yG_1(z,y)|
       \le C\min\left\{\frac1{|z-y|},\,\frac{\delta}{|z-y|^2}\right\}.
$$
The second bound follows from $1-|z|^2\le3\delta$ and
$|1-\bar z y|^2=|z-y|^2+(1-|z|^2)(1-|y|^2)$.

Let $b=2(B+1)$. For $|y-\xi|<b\delta$ the integral over $U$ of $|z-y|^{-1}$ is $O_B(\delta)$ by polar integration about $y$. For $|y-\xi|\ge b\delta$ one has $|z-y|\ge |y-\xi|/2$. Thus by (1), (4) and Tonelli's theorem,
$$
  \frac{1}{|U|}\int_U |v(z)|\,dz
   \le C_B\frac{\mu(B(\xi,b\delta)\cap D)}{\delta}
       +C\delta\int_{D\setminus B(\xi,b\delta)}
                         \frac{d\mu(y)}{|y-\xi|^2}.
$$
The first term tends to zero by (3). For the second, the shell of inner radius $r_j=2^j b\delta$ and outer radius $2r_j$ contributes at most
$C\delta\,\mu(B(\xi,2r_j)\cap D)/r_j^2$. The function $\mu(B(\xi,t)\cap D)/t$ is bounded over $t>0$ by (2) and (3), and tends to zero at zero. Thus the shell estimates are dominated by a summable multiple of $2^{-j}$ and tend to zero for each $j$. This proves the first half of (5).

For the second, $\mu(U)=o(\delta)$ by (3). Since $w\ge\delta/4$ on $U$, Cauchy–Schwarz and (1) give
$$
       \int_U|\nabla u|\le \mu(U)
           +\mu(U)^{1/2}\left(\int_U A/w\right)^{1/2}
           =o(\delta).
$$

## 4. From averages to the pointwise limit

Integrate $|\nabla u|+\delta^{-1}|u-f(\xi)|$ over the concentric circles about $x$ with radii in $[\delta/4,\delta/2]$. By (5) the integral in the radius variable is $o(\delta)$. Hence on at least one such circle the arclength integral is $o(1)$. The oscillation of $u$ there is bounded by the integral of $|\nabla u|$, and the average of $|u-f(\xi)|$ there is $o(1)$ since the circumference is at least $\pi\delta/2$. Consequently the maximum of $|u-f(\xi)|$ on the circle is $o(1)$.

On the enclosed disk $A$ is continuous and has a strictly positive lower bound. The maximum principle for $\operatorname{div}(A\nabla u)=0$ bounds $|u(x)-f(\xi)|$ by that same maximum. This proves the nontangential limit. The full-measure set of good points was chosen independently of $B$, completing the proof.
