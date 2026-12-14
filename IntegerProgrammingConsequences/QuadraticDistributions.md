# Quadratic distributions on polytopes, from spin glasses to oscillatory integrals

Let $P\subset\mathbb R^n$ be a bounded full-dimensional polytope given by $m$ rational inequalities. Let $Q$ be **any rational quadratic polynomial**, possibly indefinite or singular. Write $L$ for the binary input length, $f$ for the number of nonempty faces including $P$, and $N=\binom{n+s}{s}$ for the number of monomials through degree $s\ge0$.

**Theorem.** In deterministic $\operatorname{poly}(L,f,N,b)$ bit operations, one can construct piecewise rational-coefficient polynomials approximating all the functions

$$
V_\beta(t)=\int_{P\cap\{Q\le t\}}x^\beta\,dx,\qquad |\beta|\le s,
$$

uniformly on the whole real line to absolute error $2^{-b}$. Breakpoints are rational. In the same time bound one can do the following.

1. For a given rational threshold, detect zero clipped volume exactly and otherwise compute the clipped volume to relative error $2^{-b}$.
2. Compute the logarithm of the partition function $\int_P e^{-Q(x)}\,dx$ to additive error $2^{-b}$. For both the clipped uniform law and the Gibbs law one can compute one table of normalized moments giving relative error $2^{-b}$ simultaneously for **every polynomial of degree at most $s$ nonnegative on the respective support**.
3. Compute $\int_P x^\beta e^{iQ(x)}\,dx$ for all $|\beta|\le s$ to absolute error $2^{-b}$, also after normalization by $\operatorname{vol}(P)$.

Additional rational data are included in $L$. Since $f\le 2^m$, the running time for fixed-degree moments on boxes, simplices and polytopes with $O(n)$ facets is $2^{O(n)}\operatorname{poly}(L,b)$. In particular this covers continuous spins $x_j\in[-1,1]$ with arbitrary pairwise interactions and external fields, at any rational inverse temperature. It also covers arbitrarily high rational frequencies in the oscillatory integrals. Temperature and frequency parameters enter through their bit lengths.

The question arose in studying Gaussian integration in the algorithms of [Letwin, Reis and Rothvoss](https://hexagonmath.org/2612.01564v1). Polynomial integration on simplices has its own complexity theory, including hardness for general high-degree input polynomials in compact representations [Baldoni et al.](https://www.math.ucdavis.edu/~deloera/RECENT_WORK/integrationsimplex.pdf). Our $N$ counts the full table. The method below treats $Q$ directly, with no expansion into monomials of degree depending on the desired precision. It needs neither convexity of $Q$ nor a general position assumption.

## 1. A triangular differential system

Enumerate all faces of $P$ by recording the set of inequalities everywhere tight on each. From a known face add one more tightness equation in every possible way. Use linear programming to test emptiness and identify the new set of implied equalities, and keep each record once. This enumerates all faces in polynomial time in $L,f$ because each face is determined by some subset of tight rows. Their affine hulls and incidences follow directly.

On each $d$-face $F$ take rational affine coordinates with tangent basis matrix $B_F$, for instance from vertex differences. Use coordinate Lebesgue measure $dx_F$, with the identity basis at the top and unit mass at vertices. Set

$$
V_{F,\beta}(t)=\int_F x^\beta {\bf 1}_{Q(x)\le t}\,dx_F.
$$

Ordinary full-face moments $M_{F,\beta}$ can be computed exactly. For a point $a$ of $\operatorname{aff}F$ and each facet $G$ of $F$, let $h_{FG}(a)$ be the signed flux factor of $x-a$ through $G$. Its magnitude is

$$
\left|\det[\,B_G,\ z_G-a\,]_{B_F}\right|
$$

for any vertex $z_G$ of $G$, with columns expressed in the indicated basis. Its sign is positive when $a$ is on the interior side of the facet, negative on the other side, and zero on the facet hyperplane. This is the outward normal component times the area conversion from $dx_G$. For a constant tangent field $v$, write $h_{FG}[v]=h_{FG}(a-v)-h_{FG}(a)$. The divergence theorem for $(x-a)x^\beta$ gives, for $d>0$,

$$
(d+|\beta|)M_{F,\beta}
=\sum_j \beta_j a_j M_{F,\beta-e_j}+
\sum_{G} h_{FG}(a) M_{G,\beta}.
\tag{1}
$$

Here and below facet sums run over the facets of the current face and zero coefficients are omitted. Vertices use evaluation. The recurrence has depth at most $n+s$, so exact rational arithmetic has polynomial bit cost. Indeed, the product of all denominators of coefficients and initial data raised to $n+s+1$ clears the denominators, and the logarithm of the number of expanded terms is polynomial.

When $Q$ is constant on $F$, its distribution is an exact step of height $M_{F,\beta}$. For every other face distinguish two cases, by rational linear algebra in its affine coordinates.

**Stationary case.** Suppose $Q$ restricted to $\operatorname{aff}F$ has a stationary point $a$, possibly outside the face. Put $c=Q(a)$ and $A=d+|\beta|$. The radial derivative along $x-a$ is $2(Q(x)-c)$. Write $V=V_{F,\beta}$. The divergence theorem with the indicator inserted in (1) gives

$$
2(t-c)V'(t)=A V(t)-S(t),\qquad
S=\sum_j \beta_j a_j V_{F,\beta-e_j}+\sum_G h_{FG}(a)V_{G,\beta}.
\tag{2}
$$

**No stationary point.** The linear term of the restricted quadratic has a nonzero component on the kernel of its Hessian. Thus there is a rational tangent vector $v$ with $D_v Q=1$ identically on the affine hull. The constant field $v$ instead gives

$$
V'(t)=S(t),\qquad
S=\sum_j \beta_j v_j V_{F,\beta-e_j}-\sum_G h_{FG}[v]V_{G,\beta}.
\tag{3}
$$

For rigor these identities hold in distributions in $t$. Pair with a smooth compactly supported test function $\varphi$ and apply the ordinary divergence theorem using the smooth factor $\int_{Q(x)}^\infty\varphi(t)\,dt$. Its derivative in the field direction is $-\varphi(Q(x))$ times the corresponding derivative of $Q$. This yields exactly (2) and (3). For a nonconstant restricted polynomial, its level sets have measure zero in the face, so $V$ is continuous. Away from $c$ in (2), and everywhere in (3), the right sides after division are locally bounded, giving local absolute continuity. The system is triangular in $d+|\beta|$.

## 2. Quantitative control near the singularities

Choose a power of two $B\ge 4$ with polynomially many bits large enough for the following bounds.

- All $|Q|$ on $P$ and all stationary values $|c|$ are less than $B/2$.
- Each $|V|$ is at most $B$, and the sum of absolute coefficients in any source $S$ is at most $B$.
- For nonconstant restrictions and $0<u\le1$,

$$
|V(t+u)-V(t)|\le B\sqrt u .
\tag{4}
$$

Here $B$ is computable in polynomial time in $L,f,N$. For the first two bounds use vertex boxes, polynomial coefficients and rational linear systems. For (4), if the homogeneous quadratic part is nonzero choose a coordinate direction or sum of two coordinate directions with nonzero quadratic coefficient $\gamma$. Complete to a unimodular basis and enclose the face in a coordinate box. On every line in that direction the preimage of an interval of length $u$ has total length at most $2\sqrt{u/|\gamma|}$, by completing the square. In the affine-linear case a nonzero slope $\gamma$ gives length at most $u/|\gamma|$. Multiply by the transverse box volume and a bound on $|x^\beta|$. These operations give the claimed bit bound even for very thin faces.

In (2) integrate from $B$ **down** toward $c$ on the right and from $-B$ **up** toward $c$ on the left. Initial data are $M_{F,\beta}$ and zero respectively. This choice works also at saddle values. If $r=|t-c|$ decreases from $r_0$ to $r$, the homogeneous multiplier is $(r/r_0)^{A/2}\le1$, and a uniform source error $E$ introduces at most

$$
E\int_r^{r_0}(r/u)^{A/2}\frac{du}{2u}\le E/A
\tag{5}
$$

error. In (3) integrate from $-B$ with zero initial value, with amplification for source errors at most $2B$.

## 3. Constructing the polynomial table

Fix target absolute accuracy $\varepsilon=2^{-b}$ and put

$$
H_0=8B^2,\qquad
\rho=\varepsilon H_0^{-(n+s+2)},\qquad
\delta=(\rho/(4B))^2 .
$$

Make a common mesh of $[-B,B]$. Include all constant-face values. Around each stationary value $c$ include $c\pm\delta$ and $c$ itself. On either side starting at distance $\delta$, double the distance repeatedly, clipping at the endpoints. Split each doubling range into $8(n+s+1)$ equal intervals, and take the union of all these mesh points. The number $J$ of cells and all endpoint bit lengths are polynomial in the stated parameters. For each stationary face, every cell outside its own band $[c-\delta,c+\delta]$ has length at most its distance from $c$ divided by $8(n+s+1)$.

Process in triangular order. Treat steps exactly, assigning their correct value at the jump. On other faces solve the equations using already computed piecewise polynomial sources. In (3) this takes exact polynomial integration. In (2) solve separately on each side up to distance $\delta$ from $c$. In the central band extend the computed value at $c+\delta$ as a constant on its interior. By (4) this costs at most $B\sqrt{2\delta}<\rho$ in addition to the endpoint error. Values at mesh points may use either adjacent approximation where both are valid. Isolated endpoint choices in a source have no effect on integration.

We give details of a rational cell solver with local error at most $\tau=\rho/(J+1)$ for (2). In the chosen direction let $z\in[0,1]$ traverse the cell, and write $|t-c|=r_0(1-\lambda z)$ with $0<\lambda\le 1/(8(n+s+1))$. The local integral equation with computed starting value $y_0$ is

$$
y(z)=y_0+\int_0^z \frac{\lambda}{2(1-\lambda w)}
\left(\widetilde S(w)-A y(w)\right)\,dw ,
\tag{6}
$$

where $\widetilde S$ is the polynomial source on this cell. The map is a contraction in supremum norm with constant at most $1/4$. Replacing $(1-\lambda w)^{-1}$ by the first $p$ terms of its geometric series preserves that bound. Iterate this polynomial map $p$ times from the constant $y_0$.

To see the precision cost, once preceding error bounds are at most one we have $|y_0|\le B+1$ and $\|\widetilde S\|_\infty\le B(B+1)$. The exact fixed point of (6) has norm at most $8B^2$ by the contraction bound. On this fixed point, truncation changes the map by at most $16B^2\,8^{-p}$, using $A\lambda\le1/8$. Summing the geometric iteration errors gives a total below $64B^2\,4^{-p}$ for $p\ge1$. Choose $p$ so this is at most $\tau$.

Endpoint errors propagate with multiplier at most one by (5). Hence the total numerical contribution on a side is at most $J\tau$, in addition to the propagated source errors. If the maximum predecessor error is $E$, the source error is at most $BE$. Equations (3) and (5) give a new error at most $2B^2 E+2\rho$ including the band. From exact steps, induction through depth $n+s$ keeps all errors below one and the final error below $\varepsilon$. The same estimate at every cell justifies the starting-value bound used above.

The degree increases by at most $p(p+1)$ per level in (6), since only an endpoint scalar is passed between consecutive cells. The mesh, degree, iteration count and all operation counts are polynomial. For bit complexity observe that every operation on a previously computed coefficient is linear over the rationals, including integration, reversal of cell coordinates and endpoint evaluation. All scalar multipliers have polynomial bit lengths since they use only the input geometry, mesh data and polynomially bounded powers and indices. In the resulting polynomial-size arithmetic circuit the product of all scalar denominators to the power of the circuit depth plus one clears all denominators. Numerator bit lengths are polynomial by bounding the number and size of paths. Outside $[-B,B]$ use the exact constant values. This proves the uniform assertion.

## 4. From absolute error to relative error

The minimum $q_*$ of $Q$ on $P$ and a rational minimizer are computable exactly in time polynomial in $L,f$. At a minimizer the derivative vanishes along the minimal face containing it. Intersect each face with its affine stationary equations by rational linear programming, testing vertices as well. On each nonempty stationary set the value is constant, since the segment between any two stationary points has derivative zero throughout. Take the smallest candidate.

For a nonconstant $Q$, the volume at threshold $t$ is positive exactly when $t>q_*$. Constant $Q$ is immediate. In the positive case construct a rational axis-parallel cube $C$ of positive side length inside the clipped region. First find an interior cube in $P$ by linear programming. Contract it toward a rational minimizer by a positive dyadic factor small enough that $Q<t$ throughout, using a bound on the gradient on a bounding box of $P$. The cube has polynomial bit length since the positive rational gap $t-q_*$ has polynomial bit length.

For the Gibbs law put $g=Q-q_*$ and use the same construction at threshold $q_*+1$, so $e^{-g}\ge e^{-1}$ on the cube. In either case write $\nu$ for the unnormalized measure, clipped Lebesgue or $e^{-g}dx$ on $P$. There is a computable positive rational $\kappa$ of polynomial bit length such that

$$
\int p\,d\nu\ge\kappa \sum_{|\beta|\le s}|p_\beta|
\tag{7}
$$

for every polynomial $p=\sum p_\beta x^\beta$ nonnegative on the support. Indeed the rational Gram matrix $G=(\int_C x^{\beta+\gamma}\,dx)_{\beta,\gamma}$ is positive definite, since a nonzero polynomial cannot vanish on the interior. Its least eigenvalue is bounded below by $\det G/(\operatorname{tr}G)^{N-1}$. If $M\ge1$ bounds all monomials on the cube, then $\sup_C p\le M\sum |p_\beta|$. Use $\int_C p^2\le(\sup_C p)\int_C p$, together with the eigenvalue bound and $\nu\ge dx/3$ on $C$, to take

$$
\kappa=\frac{\det G}{3MN(\operatorname{tr}G)^{N-1}} .
$$

All cube moments are products of elementary rational integrals. Thus absolute accuracy $2^{-b-5}\kappa$ for each unnormalized moment gives relative accuracy $2^{-b-5}$ simultaneously on the cone in (7), leaving room for division by the estimated mass. This gives the clipping assertions.

For the Gibbs moments apply the uniform algorithm to $g$ and use Fubini in the form

$$
\int_P x^\beta e^{-g(x)}\,dx=
\int_0^\infty e^{-t}\int_{P\cap\{g\le t\}}x^\beta\,dx\,dt .
$$

The tail beyond $T$ has magnitude at most $B e^{-T}$, with $B$ as above for the shifted problem. Given target absolute accuracy $\zeta=\min(1,2^{-b-5}\kappa)$ take an integer $T$ of order $1+\log(B/\zeta)$ making this at most $\zeta/4$. Approximate the inner integral uniformly to $\zeta/4$. On $[0,T]$ replace $e^{-t}$ by its Taylor polynomial of degree $O(T+\log((B+1)(T+1)/\zeta))$ with uniform error at most $\zeta/(4(B+1)(T+1))$, by the factorial remainder. Multiply and integrate the rational polynomials exactly cell by cell. This gives the required absolute accuracy. For the log partition function take the logarithm of the estimated shifted mass and subtract $q_*$. Binary range reduction followed by the series for $\operatorname{atanh}$ on $[-1/3,1/3]$ gives the required extra precision in polynomial time.

In particular, optimizing the expected square $(u^{\mathsf T}x-c)^2$ over $c\in\mathbb R$ transfers the simultaneous relative guarantee at $s=2$ to relative Loewner bounds on the covariance.

## 5. Oscillatory integrals

Integrating the distribution by parts gives

$$
\int_P x^\beta e^{iQ(x)}\,dx
=e^{iB}M_{P,\beta}-i\int_{-B}^B e^{it} V_\beta(t)\,dt .
$$

Uniform error $\zeta$ in the distribution costs at most $2B\zeta$ here. Choose $\zeta$ accordingly, allowing additional precision for division by the exact positive volume if desired. The extra bits are polynomial since $\log B$ and the bit length of (1) are polynomial. Each polynomial times $e^{it}$ has an elementary antiderivative of the form $e^{it}$ times a complex polynomial, obtained by repeated integration by parts. Its rational real and imaginary coefficients and endpoint evaluations before multiplication by exponentials have polynomial bit length by the degree bound. Approximate the endpoint exponentials to the accuracy given by the sum of the absolute coefficient bounds. For example, halve the rational argument until its magnitude is at most one, use the Taylor series and square back with rounding. Each squaring amplifies errors below one by at most three, so $O(1+\log B)$ guard bits in addition to the target precision suffice. This proves the oscillatory assertion even when the phase crosses exponentially many periods.
