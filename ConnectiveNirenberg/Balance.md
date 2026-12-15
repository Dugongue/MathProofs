# A fixed number of real variables for positive prescribed curvature

Let $K$ be a smooth strictly positive function on the unit round two-sphere. Write $d\sigma=dA/(4\pi)$, $\Delta=\operatorname{div}\nabla$, $m=\min K$, $M=\max K$ and $L=\|\nabla\log K\|_\infty$. All sphere integrals below use $d\sigma$.

**Theorem.** There is an explicit integer $N=N(m,M,L)$ and a compact semialgebraic parameter space in $(N+1)^2+3$ real variables on which a continuous system describes all conformal realizations of $K$, up to an explicitly given change of coordinates. Its first $(N+1)^2$ variables are low harmonics. Its last three lie in the closed unit ball. Only zeros with these last variables in the **open** ball represent metrics.

* The high harmonics are determined uniquely by an explicit uniform contraction. For the base system, the squared residual is the uniform limit of polynomials in the same variables using only spherical moments of $K$ through successively higher degrees. A limit of maxima over compact semialgebraic sets is positive exactly when $K$ is realizable.
* A centered Kazdan–Warner identity extends to the boundary of the ball. A boundary zero of the augmented system must satisfy $\nabla K=\Delta K=0$ there. If no critical point has zero Laplacian, all genuine zeros stay in an explicitly smaller closed ball. In this case the finite polynomial feasibility tests on the smaller ball eventually give the correct answer, with no claimed bound on the stabilization index.

The number of variables is independent of the moment cutoff, although polynomial degrees grow. A bound derived here can be very large. The argument gives no finite decision rule for arbitrary smooth data and makes no assertion of priority. The restriction $m>0$ is used essentially in the estimates.

## 1. Balancing

For $|a|<1$ in $\mathbb R^3$ set
$$
 F_a(x)=\frac{(1-|a|^2)x+2(1+a\cdot x)a}{1+2a\cdot x+|a|^2}.
$$
For $a\ne0$ put $b=a/|a|$ and $t=(1-|a|)/(1+|a|)$. In stereographic coordinates with $b$ at zero and $-b$ at infinity, this is dilation by $t$. Indeed for $z\in b^\perp$ the coordinate point is
$$
 x=\frac{(1-|z|^2)b+2z}{1+|z|^2},
$$
and substituting gives the same expression with $tz$. Thus $F_a^{-1}=F_{-a}$, and $F_a$ is conformal with length factor
$$
 \frac{4t}{|x+b|^2+t^2|x-b|^2}.
$$
Take $t=1$ and any $b$ at $a=0$. All distances written with absolute values are chordal.

Pulling a realizing metric back by $F_a$ gives some $e^{2u}g_0$ with
$$
 1-\Delta u=Qp,\qquad p=e^{2u},\qquad Q=K\circ F_a. \tag{1}
$$
One can choose $a$ so that $\int xp=0$. In fact the barycenter of the pulled back area probability is the integral of $F_{-a}$ against the original area probability. It extends continuously to $|a|=1$ with value $-a$ by dominated convergence, since the area has no atoms. If it never vanished, normalizing its negative would retract the ball onto its boundary. Conversely a solution of (1) gives an actual realization by pulling back by $F_{-a}$.

We now derive explicit constants $T_0,P>0$ so every balanced solution satisfies
$$
 T_0\le p\le P. \tag{2}
$$
The estimate is uniform up to arbitrarily large dilations.

## 2. An annular estimate away from the exceptional point

Write $d\mu=Qp\,d\sigma$, a probability measure. Since $\int p\ge1/M$, the complement of every chordal ball of radius at most one has area in the metric at least $1/(3M)$. Indeed on such a ball centered at $v$ one has $x\cdot v\ge1/2$ and everywhere $x\cdot v\ge-1$, so the barycenter condition gives the assertion.

The normalized Green formula for (1) is
$$
 u(x)=\tau+\int D(x,y)\,d\mu(y),\qquad
 D(x,y)=\log\frac4{|x-y|^2}.
$$
This kernel satisfies $-\Delta_x D=\delta_y-1$ relative to normalized area, by the polar Laplacian and the logarithmic singularity. Since $D\ge0$, we have $T=e^{2\tau}\le1/m$. For every smooth tangent vector field $X$, integration by parts followed by symmetrization gives
$$
 \int(\operatorname{div}X+X\log Q)\,d\mu
 =2\iint \frac{(X(x)-X(y))\cdot(x-y)}{|x-y|^2}\,d\mu(x)d\mu(y). \tag{3}
$$
Indeed the left side is $-2\int X(u)\,d\mu$. Differentiating the potential along $X$ gives the identity, with the differentiated kernel locally integrable.

Set
$$
 \kappa=\frac{m}{4M},\quad L'=64L,\quad R=\frac{\kappa}{256(1+L')},
 \quad B=1+\frac{1024}{\kappa},\quad n=\left\lceil\frac{1024}{\kappa}\right\rceil,
 \quad r_0=RB^{-n}.
$$
We claim
$$
 \mu(B(v,r_0))<1/8\qquad (|v+b|\ge1/2), \tag{4}
$$
where $B(v,r)$ denotes a chordal ball. On $B(v,R)$ the length factor of $F_a$ is at most 64, so $|\nabla\log Q|\le L'$.

Of the $n$ annuli with radii $r=RB^{-i}$ and $Br$ for $1\le i\le n$, one has $\mu$-mass at most $1/n$. Take that annulus $A$ and write $\alpha=\mu(B(v,r))$. Use
$$
 X(x)=\psi(|x-v|/r)((x\cdot v)x-v)
$$
with a smooth cutoff equal to one on $[0,1]$, zero on $[2,\infty)$, taking values in $[0,1]$ and with derivative bounded by 2. Its chordal Lipschitz constant is at most 6. The uncut field has Lipschitz constant at most 2 and size at most $2r$ on the support, giving at most 4 more from the cutoff. Hence $|\operatorname{div}X|\le12$.

In the inner ball the divergence is $2x\cdot v$ and for two inner points the double-integral kernel before its factor 2 is $(x+y)\cdot v/2$. These differ from 2 and 1 respectively by at most $r^2$ and $r^2/2$. For one inner point and one point outside the outer ball, the absolute kernel is at most $1/(B-1)$ since the inner field has size at most $r$. Terms involving the annulus cost at most $12\mu(A)$ in the divergence and $24\mu(A)$ in the double integral. Equation (3) gives
$$
 2\alpha(1-\alpha)\le2r^2+36/n+4/(B-1)+2rL'<\kappa/4 .
$$
But $1-\alpha\ge m/(3M)>\kappa$ by the barycenter estimate. Thus $\alpha<1/8$, proving (4).

## 3. Global bounds via the logarithmic potential

The following estimate will be used twice. Suppose $\mu(B(v,r))=\beta$ with $0<r<1$, $q>1$ and $2q\beta<1$. Set $C_r=(16/r^2)^2$. For $x\in B(v,r/2)$ the contribution to the potential from outside $B(v,r)$ is at most $\log(16/r^2)$. Jensen's inequality on the remaining normalized measure gives
$$
 \int_{B(v,r/2)}p^q\le\frac{(TC_r)^q}{1-2q\beta}.
$$
Here $\int \exp(2q\beta D(x,y))\,d\sigma(x)=(1-2q\beta)^{-1}$ since $|x-y|^2/4$ is uniform on $[0,1]$. Hölder at $v$, splitting at radius $r/2$, gives with $q'=q/(q-1)$
$$
 p(v)\le T C_r\exp\left(2 M\|D(v,\cdot)\|_{q'}\, T C_r(1-2q\beta)^{-1/q}\right). \tag{5}
$$
The kernel has $L^2$ norm $\sqrt2$ and $L^{q'}$ norm at most $2q'$ by comparison with the next integer moment, which is a factorial.

On $|v+b|\ge1/2$ apply (4) and (5) with $q=2$, obtaining
$$
 p(v)\le T C,\quad C=C_{r_0}\exp(4 M C_{r_0}/m).
$$
The area of this region in the metric is at least $1/(3M)$ by the barycenter estimate around $-b$. Therefore
$$
 T\ge T_0=\frac1{3MC}.
$$

Now put $\delta=mT_0/32$ and $s=2^{-1/(4\delta)}$. For every $v$ one has $\mu(B(v,s))<1/2-\delta$. Otherwise at every $x$ with $s\le\rho=|x-v|\le1$, each $y$ in that ball satisfies $|x-y|\le2\rho$. The potential formula implies $p(x)\ge T_0\rho^{-2+4\delta}$. Integrating with radial density $\rho/2$ gives
$$
 \int p\ge T_0(1-s^{4\delta})/(8\delta)=2/m,
$$
a contradiction. Applying (5) with $r=s$ and $q=1+\delta$ gives (2) with
$$
 P=\frac{C_s}m\exp\left(\frac{4 M q' C_s}{m\delta}\right),
$$
since $1-2q\beta\ge\delta$.

## 4. The compact finite-dimensional system

Let $\Pi_N$ project through harmonic degree $N$ and let $G$ invert $-\Delta$ on mean-zero functions and kill constants. Write $R_N=(I-\Pi_N)G$. The addition formula and Cauchy–Schwarz give
$$
 \|R_N\|_{L^2\to C^0}\le
 \left(\sum_{l>N}\frac{2l+1}{l^2(l+1)^2}\right)^{1/2}
 =\frac1{N+1}.
$$
Indeed the squared pointwise values of an orthonormal harmonic basis of degree $l$ sum to $2l+1$ by rotation invariance and integration. The series telescopes, and the same tail estimate gives continuity by uniform convergence.

Put $A_0=(\log T_0)/2$, $A_1=(\log P)/2$, and choose
$$
 N=\max(1,\lceil 8M e^{2(A_1+2)}\rceil).
$$
Let $z$ range over degrees through $N$ with $A_0-1\le z\le A_1+1$ everywhere. This is a compact semialgebraic set in a rational harmonic basis, by boundedness and real quantifier elimination on the sphere. One may round the lower and upper bounds outwards by less than $1/2$ to rational numbers if $N$ is instead chosen using $A_1+3$ in the exponential, with the same estimates below.

Allow $|a|\le1$, using $Q=K(b)$ almost everywhere for $a=b$ on the boundary. The map $a\mapsto Q$ is continuous in $L^2$ by dominated convergence. For each $(a,z)$ define $h$ on the closed unit ball of $C^0$ by the fixed point equation
$$
 h=R_N(Q e^{2(z+h)}). \tag{6}
$$
Its right side has norm at most $1/8$ and Lipschitz constant at most $1/4$ there. The unique fixed point depends continuously on $(a,z)$ in supremum norm by uniform contraction. Write $u=z+h$ and $p=e^{2u}$. Our system is
$$
 \Pi_N(Qp-1+\Delta z)=0,\qquad \int xp=0 . \tag{7}
$$
The unknowns are just $(a,z)$, since (6) has the prescribed unique value.

Every balanced solution of (1) has $h=(I-\Pi_N)u=R_N(Qp)$ of size at most $MP/(N+1)\le1/8$. By (2), $z=\Pi_Nu$ is admissible and (6) selects the correct tail. Conversely (6) and (7) imply (1) distributionally at every interior parameter since the low and high parts agree. Elliptic regularity gives smoothness, and Section 1 gives a realization. On the boundary, (7) always has at least the constant solution $u=-\tfrac12\log K(b)$. Boundary solutions by themselves convey no existence claim.

## 5. Finite polynomial tests with a fixed number of variables

Define the nonnegative residual
$$
 E=\|\Pi_N(Qp-1+\Delta z)\|_2^2+\left|\int xp\right|^2
$$
on the compact domain of Section 4. We describe polynomials $E_j$ converging uniformly to $E$ at rate $O_K(j^{-1/2})$. The subscript allows the constants to depend also on the fixed bounds of Sections 2–4.

For $D_a=|x+a|^2$ and $A_a=(1-|a|^2)x+2(1+a\cdot x)a$ put
$$
 Y_j=\frac{A_a}{4}\sum_{i=0}^{j-1}(1-D_a/4)^i .
$$
Except for a possible single point, $Y_j=(1-\eta_j)F_a$ with $\eta_j=(1-D_a/4)^j$, defining $F_b=b$ almost everywhere for unit $b$. Uniformly on the closed parameter ball, $\|\eta_j\|_2=O(j^{-1/2})$. For $|a|\le1/2$ use $D_a\ge1/4$. Otherwise $D_a\ge|x+b|^2/2$, so $\eta_j^2\le \exp(-j |x+b|^2/4)$ and the bound follows by integration.

Let $K_l$ denote the harmonic component of $K$ extended to a homogeneous polynomial of degree $l$. Then
$$
 Q_j=\sum_{l=0}^j K_l(Y_j)
$$
is a polynomial in $x,a$ and the moments of $K$ through degree $j$. Smoothness implies $\sum_l(1+l)\|K_l\|_{L^\infty(S^2)}<\infty$ by the addition formula and spectral decay. Since $1-(1-\eta)^l\le l\eta$ for $0\le\eta\le1$, we get $\|Q_j-Q\|_2=O_K(j^{-1/2})$ uniformly. The omitted tail has supremum norm $O_K(1/j)$.

Take $j>N$ and let $S_j(v)=\sum_{i=0}^j(2v)^i/i!$. Starting at zero, apply the polynomial map
$$
 h\longmapsto (\Pi_j-\Pi_N)G\big(Q_j S_j(z+h)\big)
$$
exactly $j$ times, calling the result $h_j$. This is just a definition by composition. On the unit ball each application differs from the right side of (6) by $O_K(j^{-1/2})$ in supremum norm. Use the estimate for $Q_j$, the uniform Taylor remainder for bounded arguments, and $\|R_j\|_{L^2\to C^0}\le1/(j+1)$. Thus for large $j$ the iterates stay in the unit ball. Comparing at every step with the fixed point of (6), the bound $1/4$ on the contraction gives
$$
 \|h_j-h\|_\infty=O_K(j^{-1/2}).
$$
Use $Q_j$ and $S_j(z+h_j)$ in place of $Q$ and $p$ in the displayed formula for $E$. This defines $E_j$ and proves the stated uniform estimate, since $\Delta z$ stays bounded on the fixed parameter space.

These operations give polynomials in the original $(a,z)$ with no new free variables. Harmonic projections and normalized integration on polynomial restrictions have rational coefficients in rational bases. For example, coordinate monomials average to zero if any exponent is odd, and
$$
 \int x_1^{2i}x_2^{2k}x_3^{2l}
 =\frac{(2i-1)!!(2k-1)!!(2l-1)!!}{(2i+2k+2l+1)!!}
$$
by polar integration of a Gaussian, with $(-1)!!=1$. Input moments are real parameters.

Let $d_j$ be the maximum of $1-|a|^2$ on the compact set cut out by $E_j\le j^{-1/4}$ in the original domain, with value zero on the empty set. Then
$$
 \lim_{j\to\infty} d_j
 =\max_{E=0}(1-|a|^2),\qquad
 K\text{ is realizable}\quad\Longleftrightarrow\quad \lim_{j\to\infty}d_j>0 .
$$
Every exact zero belongs to the approximating set for all large $j$, and any accumulation point of approximate zeros is an exact zero by uniform convergence. These two observations give the equality. This criterion uses no unknown bound on the size of a realizing metric.

## 6. A centered boundary test

For $g(y)=\nabla K(y)$ regarded as a vector in $\mathbb R^3$, put
$$
 W=\int g(F_a(x))p(x)\,d\sigma(x).
$$
All interior solutions satisfy $W=0$ by the Kazdan–Warner identity. To see it directly, first use the original realization with exponent $v$. For a coordinate function $f$ one has $\Delta f=-2f$ and $\nabla^2 f=-fg_0$. With $X=\nabla f$,
$$
 \int X(K)e^{2v}=-\int(1-\Delta v)(\Delta f+2Xv)=0.
$$
Indeed the linear terms cancel by integration by parts, and $\int(\Delta v)Xv=0$ by the Hessian formula and another integration by parts. Changing variables by $F_a$ gives the asserted identity.

For $a\ne0$, write $\xi=P_b F_a(x)$ where $P_b=I-bb^{\mathsf T}$, and let $c=\int \xi p/\int p$. Besides $W$ use the scalar
$$
 Z=\frac{|a|(b+c)\cdot W}{t^2\log(e/t)} ,
$$
defined as zero at $a=0$. It is continuous there. On the full parameter space of Section 4 there are continuous extensions at $a=b$, $|b|=1$, given by
$$
 W=g(b)\int p,\qquad Z=-4p(-b)\Delta K(b). \tag{8}
$$

Here is a quantitative proof. For $y=F_a(x)$ set $\rho=|y-b|$ and $S_b=\nabla^2K(b)$. Choose $J\ge1$ bounding $\|S_b\|$ and both normalized differences in
$$
 |g(y)-g(b)|\le J\rho,\qquad
 |b\cdot g(y)+g(b)\cdot\xi+S_b(\xi,\xi)|\le J\rho^3
$$
for all $y,b$. Such a constant is finite by Taylor's theorem and compactness. Indeed near $b$, tangency gives $b\cdot g(y)=-\xi\cdot P_b g(y)/(y\cdot b)$ and $P_b g(y)=g(b)+S_b^\sharp \xi+O(\rho^2)$, identifying the Hessian with its tangent endomorphism.

Using $r=|z|$ in the stereographic formula of Section 1, we have $\rho=2tr/\sqrt{1+t^2r^2}$, $|x+b|=2/\sqrt{1+r^2}$ and radial probability $2r\,dr/(1+r^2)^2$. Thus
$$
 \int\rho\le\pi t,\qquad
 \int\rho^3\le24t^2,\qquad
 \int\rho^2|x+b|\le16t^2 .
$$
For the first and third use $\rho\le2tr$ and integrate directly. For the second use that bound up to $1/t$ and $\rho\le2$ thereafter. Isotropy in the tangent plane gives
$$
 \int \xi\xi^{\mathsf T}=4t^2 I_t P_b,\qquad
 I_t=\int_0^\infty \frac{r^3\,dr}{(1+r^2)^2(1+t^2r^2)^2},\qquad
 |I_t-\log(1/t)|\le3.
$$
Indeed the tails below one and above $1/t$ each contribute at most $1/4$. On $[1,1/t]$ the difference of the integrand from $1/r$ is at most $2(r^{-2}+t^2r^2)/r$ in magnitude.

For any $T_*\le p\le P_*$ with $T_*>0$ and chordal Lipschitz bound $L_*$ on $p$ this yields
$$
 \begin{aligned}
 |W-g(b)\int p|&\le \pi J P_*t,\\
 |(b+c)\cdot W+4p(-b)t^2\log(1/t)\Delta K(b)|
 &\le Jt^2(48P_*+16L_*+\pi^2 P_*^2/T_*).
 \end{aligned} \tag{9}
$$
Indeed $c\cdot g(b)\int p$ cancels the entire linear contribution to $b\cdot W$. The first inequality and $|c|\le\pi t P_*/T_*$ control the remaining centering error. The Taylor error costs $24JP_*t^2$, replacing $p$ by $p(-b)$ in the Hessian term costs $16JL_*t^2$, and the bound on $I_t$ costs at most $24JP_*t^2$, since $|\Delta K|\le2J$.

These Lipschitz bounds exist uniformly for the whole compact family. In (6), $h=G(Qp)-\Pi_N G(Qp)$, where $Qp$ is uniformly bounded and $N$ is fixed. The Green kernel has tangent gradient bounded by $2/|x-y|$, of integral at most two. Thus $G(Qp)$ is uniformly Lipschitz, as are the bounded low harmonics and hence $p$. The parameter dependence of $p$ is continuous in the uniform norm. This proves (8).

## 7. An explicit smaller ball in the absence of flat critical points

If
$$
 \gamma=\min_{S^2} (|\nabla K|+|\Delta K|)>0,
$$
then (8) excludes every boundary zero of the augmented system $(E,W,Z)=0$. More precisely, for genuine balanced solutions take $T_*=T_0$, $P_*=P$ and $L_*=2\pi MP^2$. The last bound follows from $|\nabla u|\le2MP$ by the potential formula and the ratio at most $\pi/2$ between geodesic and chordal distances. Applying (9) with $W=0$ and $t\log(1/t)\le1$ gives
$$
 \gamma\log(1/t)\le C_*=
 \frac{\pi J P}{T_0}+
 \frac{J(48P+32\pi MP^2+\pi^2P^2/T_0)}{4T_0}.
$$
Consequently $t\ge t_*=\exp(-C_*/\gamma)$ and $|a|\le (1-t_*)/(1+t_*)$. The original density before balancing is also bounded above by $P/t_*^2$ by the length factor of the inverse map.

Restrict the polynomial tests of Section 5 to this smaller closed ball, or to any slightly larger rational radius strictly below one. If realizable, a genuine zero satisfies $E_j\le j^{-1/4}$ for every sufficiently large $j$. If unrealizable, $E$ has a positive minimum on this compact domain, so those inequalities eventually have no solution. The positive minimum in the latter argument is qualitative. No bound on the cutoff needed to see it is supplied.
