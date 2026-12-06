# A positive remainder after Fourier sign changes

For $E/\mathbb Q$ of conductor $N$, write
$$
\Lambda(s)=\left(\frac{\sqrt N}{2\pi}\right)^s\Gamma(s)L(E,s),
\qquad
F(t)=\sum_{n\ge1}a_n e^{-2\pi nt/\sqrt N}.
$$
If the root number is $\epsilon$, the Fricke involution gives
$$
\Lambda(1+z)=\int_1^\infty F(t)(t^z+\epsilon t^{-z})\,dt.
$$
Thus $\Lambda(1+z)$ is the bilateral Laplace transform of $g(x)=e^xF(e^x)$ for $x\ge0$, reflected by $g(-x)=\epsilon g(x)$ for $x>0$. The first Fourier coefficient $a_1=1$ gives strict positivity in the right tail. The split Mellin normalization is the one used by Buhler, Gross and Zagier. [Buhler–Gross–Zagier, §4](https://people.mpim-bonn.mpg.de/zagier/files/doi/10.2307/2007967/fulltext.pdf#page=6)

## Interpolation theorem

Let $g$ be a real integrable function on $\mathbb R$ with $\int e^{c|x|}|g(x)|\,dx<\infty$ for every $c>0$. Suppose $g$ has $r\ge2$ changes of sign at $\xi_1<\cdots<\xi_r$, is positive on its right tail, and on each open interval cut out by the $\xi_i$ has the weak sign dictated by alternating from that positive tail. Let $\ell_i$ be the Lagrange polynomials on the $\xi_i$, and put $w_i=\int g(y)\ell_i(y)\,dy$. Then
$$
\int_{\mathbb R} e^{zy}g(y)\,dy
=\sum_{i=1}^r w_i e^{z\xi_i}+z^r H(z),
$$
where $H$ is the bilateral Laplace transform of a nonnegative continuous function which is positive for $x>\xi_r$. If $g(-x)=(-1)^r g(x)$, the positive density is even. There is no hypothesis on the values of the first $r$ moments.

Indeed, the signed measure $\nu(dy)=g(y)\,dy-\sum_i w_i\delta_{\xi_i}(dy)$ kills every polynomial of degree $<r$. Define
$$
K(x)=\frac{1}{(r-1)!}\int_{[x,\infty)}(y-x)^{r-1}\,\nu(dy).
$$
It also equals the negative integral of the same polynomial kernel over $(-\infty,x)$, because the kernel without the half-line restriction is a polynomial of degree $r-1$ in $y$. Both tails therefore decay faster than any fixed exponential. The formula makes $K$ continuous for $r\ge2$, and its $r$-th distributional derivative is $(-1)^r\nu$. Integration by parts gives the stated identity with $H(z)=\int e^{zx}K(x)\,dx$. This also follows by iterating the once-integrated tails, with the first integration understood for signed measures.

To see positivity, let $P_x$ be the degree-$<r$ interpolant of $s_x(y)=(y-x)_+^{r-1}/(r-1)!$ at the $\xi_i$. Then
$$
K(x)=\int g(y)\bigl(s_x(y)-P_x(y)\bigr)\,dy .
$$
Away from the interpolation nodes, the error is
$$
s_x(y)-P_x(y)=
\left(\prod_{i=1}^r(y-\xi_i)\right)[\xi_1,\ldots,\xi_r,y]s_x .
$$
The divided difference is nonnegative. To verify this for the truncated power, mollify it in $y$ with a smooth nonnegative mollifier. Its $r$-th distributional derivative is a unit point mass at $x$, so the smoothed $r$-th derivative is nonnegative. The Hermite–Genocchi simplex formula gives nonnegative divided differences for the smoothed function, and the limit at distinct nodes gives the assertion. At the interpolation nodes the error is zero. Since $g(y)\prod_i(y-\xi_i)\ge0$, this proves $K\ge0$. On $x>\xi_r$ the tail contains no correction atoms and has a positive contribution from the right tail of $g$. Symmetry gives $\nu(-dy)=(-1)^r\nu(dy)$; substituting in the two integral formulas gives $K(-x)=K(x)$. The integral defining $H$ converges locally uniformly on the entire complex plane. [de Boor, *Divided Differences*, Hermite–Genocchi formula](https://ftp.cs.wisc.edu/debooron/deboor2.pdf)

## Two half-line changes and an exact central zero

Assume $\epsilon=+1$, $\Lambda(1)=0$, and exactly two sign changes for $F$ at $1<t_1<t_2$. Put $a=(\log t_1)^2$, $b=(\log t_2)^2$, and
$$
A(z)=\frac{\cosh(z\sqrt b)-\cosh(z\sqrt a)}{b-a}.
$$
The four interpolation nodes of $g$ are $\pm\sqrt a,\pm\sqrt b$. Evenness makes the two weights at each pair equal. Their zeroth moment is zero and their second moment is $\Lambda''(1)$. Hence the weights at $+\sqrt b$ and $-\sqrt b$ are each $\Lambda''(1)/(2(b-a))$, with the opposite weights at $\pm\sqrt a$. The interpolation theorem therefore gives
$$
\boxed{\ \Lambda(1+z)=\Lambda''(1)A(z)+z^4H(z)\ },
$$
where $H$ is the Laplace transform of a nonnegative even density that is positive on a tail. In particular $H(0)>0$, every even derivative of $H$ at zero is positive, and
$$
\Lambda^{(4)}(1)-(a+b)\Lambda''(1)=24H(0)>0.
$$
This last assertion requires no sign hypothesis on $\Lambda''(1)$.

There is also a global real-axis criterion. For $j\ge0$ put
$$
M_j=\int_1^\infty F(t)(\log t)^{2j}\,dt .
$$
Let $h_n(a,b)=\sum_{i=0}^{n}a^i b^{n-i}$, and let $h_n(u,a,b)$ denote the complete homogeneous polynomial of degree $n$ in three variables. With $u=(\log t)^2$, interpolate $u^j$ at $a,b$. Its slope is $h_{j-1}(a,b)$ and for $j\ge2$ its second divided difference is $h_{j-2}(u,a,b)$. Since $M_0=0$,
$$
\frac{M_j}{h_{j-1}(a,b)}
=M_1+\int_1^\infty F(t)(u-a)(u-b)
    \frac{h_{j-2}(u,a,b)}{h_{j-1}(a,b)}\,dt
\quad(j\ge2).
$$
For $j=1$ the ratio is $M_1$. These ratios are strictly increasing and unbounded above. In fact $h_n(a,b)/h_{n-1}(a,b)=b(1-(a/b)^{n+1})/(1-(a/b)^n)$ decreases strictly for $n\ge1$. Expand $h_{j-2}(u,a,b)=\sum_{\ell=0}^{j-2}u^\ell h_{j-2-\ell}(a,b)$. Each pre-existing quotient $h_{j-2-\ell}(a,b)/h_{j-1}(a,b)$ increases as $j$ increases, because it is a product of reciprocals of $\ell+1$ consecutive decreasing ratios. The new term is nonnegative. The integral against $F(t)(u-a)(u-b)$ is strictly positive, and on a fixed interval with $u>b$, its growth is bounded below by a positive multiple of $(u_0/b)^{j-2}/j$ for $u\ge u_0>b$.

For $z>0$, the quotient $\Lambda(1+z)/A(z)$ is a weighted average of $2M_j/h_{j-1}(a,b)$ with positive weights $h_{j-1}(a,b)z^{2j}/(2j)!$. Its derivative with respect to $z^2$ is strictly positive, by expanding the derivative numerator as a sum over $i<j$ of the increasing ratio differences multiplied by positive terms. Its limit at zero is $\Lambda''(1)$, and its limit at $+\infty$ is $+\infty$ because every finite set of indices eventually carries vanishing weight. Hence the real zeros are classified as follows.

| First undecided derivative | Central order | Other real zeros of $\Lambda(1+z)$ |
|---|---:|---|
| $\Lambda''(1)>0$ | 2 | None |
| $\Lambda''(1)=0$ | 4 | None |
| $\Lambda''(1)<0$ | 2 | One simple pair $\pm z_0$, with $z_0>0$ |

In the last case one can also remove all four real zeros and obtain a positive Laplace transform. Whenever $L_g(c)=\int e^{cx}g(x)\,dx=0$ for real $c$, the quotient $L_g(z)/(z-c)$ is the transform of $e^{-cx}\int_x^\infty e^{cy}g(y)\,dy$, by integration by parts. Multiplication by positive exponentials preserves interval signs. An integral of a zero-mass density has one fewer possible sign change: the two outer intervals have fixed sign using initial and tail integrals, the integral is monotone on each interior interval, and at their joining points it has a local extremum. Iterating over $0,0,z_0,-z_0$ therefore gives a nonnegative density, positive on the right tail. The quotient is even, by symmetry or uniqueness of the bilateral transform.

## Certified sign count for the conductor-234446 curve

The curve $234446\mathrm{a}1$ has equation $y^2+xy=x^3-x^2-79x+289$, conductor $2\cdot117223$, and algebraic rank four. The rank-zero theorem gives its exact central zero. Its analytic rank four remains a numerical prediction in the source tables. [Curve and conductor data](https://www.lmfdb.org/EllipticCurve/Q/234446a1/), [Kezuka–Zagier, discussion of the exceptional conductor](https://people.mpim-bonn.mpg.de/zagier/files/preprints/BSD_Dichotomy.pdf#page=10)

The included fourier4_certificate.py computes $a_n$ by point counting and the Euler recursion through $n=4000$. The only bad prime in range is 2, with multiplicative reduction. For $G(q)=f(q)/q$, let $T$ be its truncation through $a_{4000}q^{3999}$. Outward-rounded integer Horner evaluation gives the following bounds. Decimal entries are the exact integers output by the certificate divided by $10^{12}$.

| $q$-interval | Function | Tested bound |
|---|---|---:|
| $[0,.420]$ | $T$ | $\ge .000420160000$ |
| $[.420,.430]$ | $T'$ | $\le-4.017314421710$ |
| $[.430,.940]$ | $T$ | $\le-.022464955004$ |
| $[.940,.945]$ | $T'$ | $\ge142.342913957645$ |
| $[.945,.988]$ | $T$ | $\ge.176129830820$ |

The elementary Euler bound $|a_n|\le d(n)\sqrt n\le n^2$ bounds both truncation errors on this domain by
$$
\sum_{n\ge4001}n^3(.988)^{n-2}
< 100\cdot 4001^3(.988)^{3999}<10^{-7}.
$$
The first inequality uses a ratio less than $99/100$, and the second is an integer inequality checked by the script. Since $484<\sqrt{234446}<485$ and $3<\pi<7/2$, the Fricke endpoint $q_1=e^{-2\pi/\sqrt N}$ lies in $(.945,.988)$. The first derivative test isolates a single falling zero in $(.420,.430)$, and the second a single rising zero in $(.940,.945)$. Thus $F(t)$ has exactly two sign changes for $t>1$. The nonzero value at $q_1$ also forces the positive root number by the Fricke relation at its fixed point. The positive remainder and global real-axis conclusions apply unconditionally.

## What the sign count determines

The exact Fourier signs and central value give the positive remainder, all its even moments, and the global real-axis classification above. They do not alone determine whether $\Lambda''(1)=0$. For an explicit abstract test with the same two sign intervals, take $p(u)=(u-1)(u-8)$ on $[0,\infty)$ and the signed density $p(u)e^{-\lambda u}\,du$. Its zeroth moment is $(2-9\lambda+8\lambda^2)/\lambda^3$. At its two positive roots the zeroth moment vanishes, and the first moment, the negative derivative of the zeroth with respect to $\lambda$, has opposite nonzero signs. A positive mixture of the two densities retains the same sign pattern and cancels the first moment exactly. Each gives an even entire transform by integrating $\cosh(z\sqrt u)$. This is a test of information from the sign count and exact zeroth moment. It does not impose the arithmetic Fourier coefficients of a modular elliptic curve.

For the rational elliptic curve in this note, the missing exact input is still the complex second derivative. The theorem gives no rank-four vanishing without it. Its additional conclusion is the explicit positive transform after the nodal interpolation correction, and the resulting classification of real zeros for every possible sign of that derivative.


[Replay the certificates](Verification.md).
