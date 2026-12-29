# Exponential points on cylinders over plane curves with unequal pole orders

Write $T=\mathbf C^\times$. An exponential point of a variety in $\mathbf C^n\times T^n$ is a point $(z,w)$ with $w=\exp z$ coordinatewise. Call it transverse if the variety is smooth there and
$$
                 (\dot z,\dot w)\longmapsto
                 \dot z-(\dot w_j/w_j)_j
$$
is surjective on its tangent space. Additive freedom means that no nonzero integral linear combination of the additive coordinates is constant. Multiplicative freedom makes the corresponding requirement on monomials.

## 1. Statement

Let $X\subset\mathbf C^2$ be an irreducible additively free curve with coordinates $x_1,x_2$. Let $B\subset X\times T^2$ be an irreducible surface dominating $X$ and multiplicatively free in $u_1,u_2$. Suppose, after a simultaneous unimodular coordinate change on $x$ and monomial change on $u$, that

* the projection $B\to X\times T$, $(x,u)\mapsto(x,u_2)$, is dominant,
* on the smooth compact model of $X$ there is a point at which the pole orders of $x_1,x_2$ satisfy $D>d\ge0$, respectively. A regular function contributes order zero.

**Theorem 1.** For $s\ge1$ let $Z\subset B\times\mathbf C^s$ dominate $B$, be irreducible of dimension $s+1$, and be additively free in $(x,y)$. Then the transverse exponential points
$$
          u=\exp x,\qquad v=\exp y
          \quad\text{on}\quad V=Z\times T^s
$$
are Zariski dense in $V$.

In particular this handles a cylindrical case of codimension three, in the terminology of the [exponential-algebraic closedness problem](https://arxiv.org/abs/2203.13767). The hypothesis on $B$ just says that the generic torus equation depends on $u_1$ after removing a monomial. It holds for any such change of coordinates if the differences of exponents in that equation span the plane. The pole hypothesis applies whenever the leading direction at one point at infinity is rational. The integral change puts this direction along the first axis. Neither assumption requires the second coordinate to stay bounded at that point.

For example take $x=(t^3,t^2)$, $u_1+u_2=1$ and $s=1$ with $y=u_2+u_2^{-1}$. All the freedom and dominance assumptions hold, and $y$ is algebraic over the base. Some natural sequences of base solutions have $|y|$ growing exponentially in a fractional power of the period index. This is the growth regime of the argument below.

We prove Theorem 1 without a hypothesis on the real or imaginary part of the lift. The analytic input controlling rapidly growing lifts is the following integer-value estimate. Its complex functions need not be real on the ray or definable there. For comparison with results requiring integer values at every sufficiently large integer, see [Bhardwaj, McCulloch, Ramachandran and Woo](https://arxiv.org/abs/2404.10737).

## 2. Integer values in a sector

**Theorem 2.** Let $h$ be holomorphic near infinity in a sector $|\arg z|<\eta$ about the positive real ray. Suppose on a possibly smaller sector that
$$
                 h(z)=Cz^b\exp(P(z))(1+o(1)),
       \qquad P(z)=\sum_{j=1}^q c_j z^{\alpha_j},
$$
where $C\ne0$, $b\in\mathbf R$, $0<\alpha_1<\cdots<\alpha_q=\alpha<1$, and $\Re c_q>0$. All powers use the branch real on the positive ray. Then for every $\epsilon>0$,
$$
  \#\{n\in\mathbf Z\cap[N,2N]:h(n)\in\mathbf Z\}
                         \ll_{h,\epsilon} N^{\alpha+\epsilon}.
$$

**Proof.** Choose $\alpha<\delta<1$ with $1-\delta<\epsilon$. We bound the count on any interval $[M,M+M^\delta]$ for large $M$. Put
$$
        k=\lfloor M^\alpha/\sqrt{\log M}\rfloor ,
        \qquad l=(m+1)k
$$
with fixed integer $m$ so large that $(m+1)(1-\delta)>1$. We may take $M$ integral. For $l$ points counted in this interval, evaluate the $l$ functions
$$
                 (z-M)^i h(z)^j,\qquad 0\le i<k,\quad 0\le j\le m.
$$
The determinant is integral. For fixed small $c>0$ these functions have suprema at most $(cM)^i\exp(C_m M^\alpha)$ on $|z-M|\le cM$.

Here is the analytic divisibility estimate. In the variable $(z-M)/(cM)$ all Taylor coefficients are bounded by the respective suprema. Expand the determinant in the columns. Only distinct Taylor degrees contribute, so the sum of absolute values is at most the product of the suprema times
$$
             (l!)^2 r^{l(l-1)/2}(1-r)^{-l},
               \qquad r=M^\delta/(cM).
$$
In fact order the distinct degrees, subtract $0,1,\ldots,l-1$ and then sum independently over nonnegative remainders. The two factorials allow the ordering and the determinant expansion. The logarithm of the bound is at most
$$
 \frac{l(k-1)}2\log M-\frac{l(l-1)}2(1-\delta)\log M
                         +O_m(l^2+lM^\alpha).
$$
This is negative for large $M$ since $M^\alpha=o(k\log M)$. Thus all minors vanish and a nonzero polynomial combination of the indicated functions vanishes at all counted points. This holds also if there are fewer than $l$ points.

We need a zero bound uniform in this combination. Set
$$
           R=A k M^{1-\alpha},\qquad
           H(u)=h(M+Ru)/h(M)
$$
with $A>0$ fixed but sufficiently large. On $|u|\le1$ Taylor expansion of the powers gives
$$
            \log|H(u)|=A k\Re(\alpha c_q u)+o(k)
            \tag{1}
$$
uniformly. Indeed $R/M=o(1)$, the leading quadratic error is $O(M^\alpha(R/M)^2)=o(k)$, and each lower power contributes $o(k)$ to the change. Thus the combination in question becomes
$$
                F(u)=\sum_{j=0}^m p_j(u)H(u)^j,
                              \qquad \deg p_j<k,
$$
where we normalize $\max_j \|p_j\|=1$ for the unit-disc supremum norm. In particular $\sup_{|u|\le1}|F|\le\exp(O_{A,m}(k))$.

For real $0\le u\le1/8$ consider the lines
$$
           k^{-1}\log\|p_j\| + j A\alpha(\Re c_q)u
$$
for the nonzero polynomials. There is an interval of fixed length $\gamma>0$, independent of the coefficients, on which the top line exceeds all the others by at least $\gamma A\alpha\Re c_q$. Indeed remove intervals of radius $\gamma$ about all pairwise crossings and choose $\gamma$ small in terms of $m$. Let $j_0$ give this line. On that interval there exists $u_0$ with
$$
             |p_{j_0}(u_0)|\ge \exp(-C_\gamma k)\|p_{j_0}\|.
$$
To see this interpolate at $k$ equally spaced points. Each Lagrange numerator on the unit disc is bounded by $2^{k-1}$. The denominators have absolute values at least $(\gamma/(k-1))^{k-1} i!(k-1-i)!$ for $0\le i<k$. Their reciprocal sum times the numerator bound is at most $\exp(C_\gamma k)$.

Choose $A$ so large that $\gamma A\alpha\Re c_q>C_\gamma+2$. By (1) the $j_0$ term at $u_0$ exceeds the sum of the other moduli by a factor tending to infinity, if there are any other terms. The top line is at least zero because some norm is one. Therefore $|F(u_0)|\ge\exp(-O(k))$. Jensen's formula about $u_0$ with outer radius $1/2$ bounds the number of zeros within radius $1/4$ by $O(k)$. This includes the image of $[M,M+M^\delta]$, since $M^\delta/R\to0$. We obtain $O(k)$ points on each interval. Covering $[N,2N]$ by $O(N^{1-\delta})$ such intervals proves the assertion. $\square$

The use of several powers of $h$ matters when $\alpha$ is near one. The radius $R$ in the zero estimate is smaller than the original Taylor radius. It gives exponential variation on the scale $k$ of the polynomial degrees, with room for the uniform polynomial interpolation cost.

## 3. Small functions and rational polynomial identities

We will also use an elementary fact for slowly growing functions. Throughout, a sector can be shrunk about the positive ray, and all germ equalities are at infinity there.

**Lemma 3.** Let $M$ be a positive integer, $w=z^{-1/M}$, $b=w\log z$. If a further variable $e$ occurs, let
$$
                 e=z^\nu \exp(-P(z)),
$$
with $\nu\in\mathbf Q$ and $P$ as in Theorem 2 with exponents in $\frac1M\mathbf Z$. Consider a holomorphic germ
$$
                   h(z)=z^a U(w,b,e)
$$
where $a\in\frac1M\mathbf Z$ and $U$ is holomorphic at the origin. The same assertion applies with $e$ omitted. If $h$ is not a polynomial in $z$ with rational coefficients then the set of positive integers $n$ with $h(n)\in\mathbf Z$ has density zero.

**Proof.** This class is stable under any fixed number of differentiations, allowing a change in $a$. Indeed $w'=-w/(Mz)$, $b'=(-b/M+w)/z$, and $e'=(\nu/z-P')e$, and the powers can be absorbed by an overall factor. Every nonzero such germ has a leading term
$$
                c z^\rho(\log z)^j e^i,\qquad c\ne0,\quad i,j\ge0
                \tag{2}
$$
in the sense of a quotient tending to one, with $i=0$ if $e$ is absent. Take the smallest power of $e$ with a nonzero coefficient germ in $w,b$. For that coefficient the least total degree in $w,b$ gives a nonzero polynomial in $\log z$ times a power of $w$. Take its highest log power. Convergence bounds the higher Taylor degrees, and the next powers of $e$ are exponentially small relative to every power of $w$. This proves (2).

Take a fixed integer $k>\max(a,0)+1$. By Cauchy on discs of radius proportional to the positive real center, $h^{(k)}(t)=o(1)$ on the positive ray. If it vanishes identically, interpolation at sufficiently many distinct integral arguments having integral values would give a polynomial over $\mathbf Q$. Otherwise by (2) the ratio $h^{(k)}(t+\theta)/h^{(k)}(t)$ tends to one uniformly for $0\le\theta\le L$ for each fixed $L$, since $P'(t)=o(1)$. A divided difference of order $k$ at distinct nodes in $[t,t+L]$ is therefore nonzero and tends to zero. Indeed it is the integral of the derivative evaluated at convex combinations over the standard simplex of volume $1/k!$, by repeated application of the fundamental theorem of calculus. At integral nodes and with integral values it belongs to a fixed discrete subgroup of $\mathbf Q$ by the Lagrange formula, as all nonzero differences of nodes have magnitude at most $L$. Hence for large $t$ every such interval contains at most $k$ counted points. Let $L$ tend to infinity. $\square$

The rational polynomials excluded here have a useful geometric interpretation. We give the precise obstruction.

**Lemma 4.** Suppose $S$ is an irreducible surface finite over an open of $B$ and carrying algebraic functions $y,\psi$ with $\psi\ne0$. Suppose $(x_1,x_2,y)$ are additively free. Along an analytic branch over $X$ on which $u_2=\exp x_2$, logarithms taken locally, there is no identity
$$
       \frac{y-\log\psi}{2\pi i}
                 =Q\left(\frac{x_1-\log u_1}{2\pi i}\right),
                      \qquad Q\in\mathbf Q[T].
              \tag{3}
$$
Here the branch has varying $x$ and $x_1-\log u_1$ is nonconstant.

**Proof.** The branch is dense in $S$. Indeed $e^{x_2}$ is transcendental over $\mathbf C(X)$, since it has an essential singularity at a pole of the nonconstant $x_2$, whereas algebraic functions are meromorphic after finite local ramification. The pair $(x,u_2)$ thus has transcendence degree two. Write $K=\mathbf C(S)$ inside the field of germs. The derivative $\partial$ with respect to $x_2$ preserves $K$ by algebraicity over $\mathbf C(x_2,u_2)$, and its constants are just $\mathbf C$.

We recall the closed-form argument underlying [Ax's differential theorem](https://annals.math.princeton.edu/1971/93-2/p03). The space of absolute-over-$\mathbf C$ differentials of $K$ has dimension two. The kernel of evaluation on $\partial$ is the line generated by the nonzero closed form
$$
                 \omega=d\log u_2-dx_2,\qquad d\log f=df/f .
$$
If $a\omega$ is closed then $da\wedge\omega=0$, hence $\partial a=0$. Thus every closed form annihilating $\partial$ is a constant multiple of $\omega$. This argument works in any finite algebraic extension embedded in the germs.

In particular $\log u_1$ cannot be algebraic over $K$. Otherwise put $g=\log u_1$ and apply the argument in $K(g)$ to $d\log u_1-dg$. It must equal $a\omega$ with constant $a$. Taking residues at prime divisors on a smooth projective model yields
$$
                     \operatorname{ord} u_1=a\operatorname{ord} u_2 .
$$
Exact differentials have zero residue, and the residue of a logarithmic differential is the order. A nonconstant rational function has a nonzero order somewhere on this model. Thus $a$ is rational, and clearing denominators gives a nontrivial monomial in $u_1,u_2$ with zero divisor, hence constant. This contradicts multiplicative freedom.

If $\deg Q\ge2$, differentiation of (3) gives
$$
 Q'\left((x_1-\log u_1)/(2\pi i)\right)
       =\frac{\partial y-\partial\psi/\psi}
              {\partial x_1-\partial u_1/u_1}\in K,
$$
contradicting the transcendence just proved. If $Q$ has slope $q\in\mathbf Q$, including zero for a constant, then
$$
             d(y-qx_1)-d\log\psi+q\,d\log u_1=a\omega
$$
by the closed-form argument. Residues again give $a\in\mathbf Q$, using a divisor of $u_2$ with nonzero order. After clearing denominators the logarithmic terms together are the logarithmic differential of a rational function with zero divisor, so vanish. We have $d(y-qx_1+a x_2)=0$, contrary to additive freedom. $\square$

## 4. Constructing one family of lifts

First suppose $s=1$, so $Z$ is a surface generically finite over $B$. Take any nonempty principal open condition on $Z\times T$, written $Q(x,u,y,v)\ne0$. Regard $Q$ as a Laurent polynomial in $v$ over $\mathbf C(Z)$ and remove a power of $v$. Its roots $\psi_1,\ldots,\psi_a$ are functions on an irreducible finite cover of a nonempty open of $Z$, obtained by taking the splitting field. The list can be empty. In all cases denote the covering surface by $S$.

Shrink the open in $X\times T$ with coordinates $(x,u_2)$ so that our covers there are finite étale, with $B,Z$ smooth, $X$ smooth and $x_2$ a local parameter. Require $y,u_1$ and all $\psi_j$ to be regular and nonzero, and the factorization of $Q$ to specialize with nonzero leading and constant coefficients after removing the monomial. All these requirements hold on an open after shrinking, by generic finiteness, characteristic zero, and freedom. We can equally construct the covers by normalizing the open in the finite function fields and restricting to the loci where the original maps agree with these models.

At the selected place take a local coordinate $\tau$ vanishing there so that $x_1=\tau^{-D}$. In the case $d>0$, select signs of $x_1,x_2$, changing also the corresponding torus coordinates by inversion if necessary, and choose a sheet at $x_1\sim 2\pi i z$ on which the leading term of $x_2$ has positive real part for real $z>0$. Indeed as the sign of $x_1$ and the $D$ sheets vary, two available directions for the leading coefficient of $x_2$ differ by the angle $\pi d/D$, strictly between zero and $\pi$. Then the sign of $x_2$ suffices. These choices preserve the hypotheses. In this sector $u_2^{-1}=\exp(-x_2)$ tends to zero faster than any inverse power.

### Simultaneous coordinates for the algebraic functions

If $d>0$, put $r=u_2^{-1}\tau^{-A}$ for a sufficiently large positive integer $A$. Near the place the product of punctured discs
$$
                   0<|\tau|<\epsilon,\qquad 0<|r|<\epsilon
$$
maps into the chosen open. Indeed it suffices to avoid the zero set of a nonzero polynomial in $u_2^{-1}$ with meromorphic coefficients in $\tau$, and finitely many points on the base curve. Extracting the least power with nonzero coefficient, and putting $u_2^{-1}=r\tau^A$, makes the remaining factor a power of $\tau$ times a holomorphic unit. This also works simultaneously for any fixed finite list of such polynomials.

Kill the monodromy of the finite cover over these punctured discs by replacing $\tau,r$ by $\sigma^m,\rho^m$ for a common $m\ge1$. This suffices because the fundamental group is $\mathbf Z^2$ and the monodromy image is finite. Choose one sheet. Every function $f$ in the list $u_1,y,\psi_j$ has the form
$$
                   f=\sigma^{a_f}\rho^{b_f} U_f(\sigma,\rho),
                           \qquad a_f,b_f\in\mathbf Z ,
                  \tag{4}
$$
where $U_f$ is holomorphic and nonzero at the origin. In fact use monic equations for $f$ and $1/f$ over the base field, inserting the denominators in the preceding finite list. The polynomial root bound gives an upper bound by inverse powers of $|\sigma\rho|$ for both functions. After multiplying by suitable powers both extend across the axes by Laurent expansion. Since their product after clearing poles is a monomial, each factor is a monomial times a unit, as asserted.

On setting $u_2=e^{x_2}$ we can take $\sigma=\tau^{1/m}$,
$\rho=\tau^{-A/m}\exp(-x_2/m)$ with consistent logarithms. We thereby obtain
$$
                     f=\tau^{\lambda_f} e^{\mu_f x_2}
                                U_f(\sigma,\rho)
                  \tag{5}
$$
for $\lambda_f,\mu_f\in \frac1m\mathbf Z$. Choice of constant roots of unity is absorbed into the units.

If $d=0$, $e^{x_2}$ is a holomorphic unit in $\tau$. The path $(x,e^{x_2})$ misses the excluded algebraic set on a small punctured disc. This uses transcendence as in Lemma 4 to see that each nonzero denominator restricts to a nonzero meromorphic germ. The identical one-variable monodromy and root-bound argument gives (5) with $\mu_f=0$ and no $\rho$. All later formulas using $\rho$ or a small exponential are then read without that variable.

### Inverting the period coordinate

Write $\mu=\mu_{u_1}$ and set
$$
              \xi=(x_1-\mu x_2)/(2\pi i).
$$
This function has pole order $D$ with the original leading term divided by $2\pi i$. On the selected sheet $\tau=\xi^{-1/D}H(\xi^{-1/D})$ with $H$ a holomorphic unit. This follows by taking a root of the unit at the pole and using the inverse function theorem. For $d>0$ write
$$
      x_2=P(\xi)+H_0(\xi^{-1/D}),\qquad
      P(\xi)=\sum_{j=1}^d c_j\xi^{j/D},\qquad \Re c_d>0 .
$$
For $d=0$ take $P=0$. The period function
$$
                T_0(\xi)=\frac{x_1-\log u_1}{2\pi i}
$$
is $\xi+O(\log|\xi|)$ with derivative $1+O(1/|\xi|)$ in a smaller sector, by (5). In particular it is nonconstant. We need the dependence of its inverse on the small variables.

Set $M=mD$, $w=z^{-1/M}$, $b=w\log z$, and, if $d>0$,
$$
                  e=z^{A/M}\exp(-P(z)/m).
$$
There is a holomorphic solution of $T_0(\xi)=z$ of the form
$$
                    \xi=z+\kappa\log z+G(w,b,e)
                   \tag{6}
$$
for a constant $\kappa$ and $G$ holomorphic at zero. To verify this write the equation using (5) as
$$
       \xi=z+\kappa\log\xi+G_0(\xi^{-1/M},\xi^{A/M}\exp(-P(\xi)/m))
$$
for a holomorphic $G_0$. This uses a local logarithm of the unit, and incorporates $H$ and $H_0$. Substitute $\xi=z+\kappa\log z+g$. Then
$$
             \xi/z=1+\kappa w^{M-1}b+w^M g .
$$
For $M=1$ this is still a holomorphic unit at the small-variable origin. Moreover for each $j\le d$,
$$
     \xi^{j/D}-z^{j/D}
          =w^{-mj}\left((\xi/z)^{j/D}-1\right)
$$
is holomorphic in $(w,b,g)$ and vanishes at $w=b=0$ since $mj\le M-1$. Consequently the second argument of $G_0$ is $e$ times a holomorphic unit. After canceling $\kappa\log z$ the right side of the resulting equation for $g$ is holomorphic and independent of $g$ when $(w,b,e)=0$. The implicit function theorem proves (6).

After this substitution the functions in (5) have the form
$$
              f(z)=z^{\beta_f}\exp(\mu_f P(z))\,V_f(w,b,e),
                        \qquad \beta_f\in\tfrac1M\mathbf Z,
                      \tag{7}
$$
where $V_f$ is a holomorphic unit. Formula (6) and the preceding difference calculation justify this also for negative $\mu_f$. In particular a holomorphic logarithm of each $\psi_j$ is a sum of a rational multiple of $\log z$, a multiple of $P(z)$ and a holomorphic germ in the small variables.

At every sufficiently large integer $n$ we now have $u_i=e^{x_i}$ on $S$, and setting $v=e^y$ gives an exponential point. It is transverse on $Z\times T$. Indeed $x_2-\log u_2$ is a submersion on the surface by étaleness over $(x,u_2)$, and on its vanishing curve the other function $x_1-\log u_1$ has nonzero derivative in $\xi$. Finally $\dot v$ is free. The rank calculation descends from $S$ to $Z$ by étaleness. Within the selected sheet these choices give distinct points for large $n$, since $\tau$ is a coordinate on a single branch and $T_0(\xi)$ recovers $n$.

## 5. Avoidance and higher-dimensional cylinders

If the prescribed open condition fails at $n$, some
$$
             h_j(n)=\frac{y(n)-\log\psi_j(n)}{2\pi i}
$$
is an integer. If $d>0$ and $\mu_y>0$, (7) and the logarithm formula put each $h_j$ under Theorem 2 with $\alpha=d/D$. Thus for every $\epsilon>0$ at most $O_\epsilon(N^{d/D+\epsilon})$ integers in $[N,2N]$ fail. For $\mu_y\le0$ or $d=0$, the functions $h_j$ belong to Lemma 3. In fact in the decaying case $\exp(\mu_y P)$ is a nonnegative integral power of $e$ times a power of $w$, by (4). Powers and logarithms outside analytic units are absorbed by one overall power of $z$. Lemma 4 rules out every rational polynomial identity in the variable $z=T_0(\xi)$. Therefore only $o(N)$ indices fail here as well. This proves the assertion when $s=1$.

For general $s$, the generic fibre of $Z\to B$ has dimension $s-1$. The integral rows $a$ for which $ay$ is algebraic over $\mathbf C(B)$ form a saturated lattice of rank at most one. Two independent such rows would force the generic fibre to have dimension at most $s-2$. If the rank is one, change coordinates on $y,v$ so that the primitive generator is the first row. The closure $Z_1$ of the image on $(x,u,y_1)$ is a surface satisfying the scalar assumptions above. Since the other coordinates are unconstrained by dimension,
$$
                     Z= Z_1\times\mathbf C^{s-1}.
$$
The exponential graph is dense in $\mathbf C^{s-1}\times T^{s-1}$ by independence of distinct exponentials over rational functions. For example restrict a purported Laurent polynomial relation to a general affine line, and take a ray along which the real slopes are distinct. The term of maximal slope precludes a relation. Taking products and using direct sums of the tangent maps proves density and transversality.

If the rank is zero, the base $B$ itself has dense transverse exponential points. Indeed apply the scalar assertion with $y=u_2$, which preserves additive freedom by dominance over $(x,u_2)$. Projection from this graph in $(x,u,y)$ is an isomorphism and the first two tangent equations involve only $B$.

To impose any nonempty principal open on $Z\times T^s$, write its defining function as a nonzero Laurent sum in $v$ with coefficients regular on $Z$. Choose a smooth open of $Z$ where all nonzero coefficients remain nonzero, the map to the smooth locus of $B$ is smooth, and the differences of exponent forms in $y$ have nonzero differential on the fibres. The last conditions hold generically by rank zero and characteristic zero. Choose a base exponential point in the image of this open, which contains a nonempty open. In the fibre through a lift take a smooth algebraic curve germ in a direction where all the indicated differentials are nonzero, obtained by transverse linear cuts. If the fibre has dimension zero the rank-zero case cannot occur. On the curve the exponential Laurent sum cannot vanish identically. Indeed exponentials of algebraic functions with pairwise nonconstant differences are independent over the curve field. In a shortest relation divide by one term and differentiate to eliminate the constant. Minimality forces each other logarithmic derivative to vanish, which would make an exponential of a nonconstant algebraic function algebraic, impossible at a pole. Hence a lift exists in the required open with $v=\exp y$. Smoothness over $B$ and the free variation of $v$ give transversality. This proves Theorem 1. $\square$

The theorem concerns a surface base and a rational leading direction. For two independent coordinates having poles of equal order with irrational ratio of leading coefficients, the sector argument need not produce subexponential growth in the period index. No unrestricted conclusion for that case follows from Theorem 2.
