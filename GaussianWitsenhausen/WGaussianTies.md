# Rigidity of competing optimal policies for a Gaussian source

Let $X=\sigma U$ where $U,V$ are independent standard normal variables. Let $\sigma,k>0$ and minimize over measurable policies
$$
 J(f,g)=\mathbb E[k(f(X)-X)^2+(f(X)-g(f(X)+V))^2].
$$
We call $f$ the first state and $g$ the decoder. We identify policies up to null changes. The source throughout is a **single centered Gaussian**.

We prove three restrictions on nonuniqueness.

* The intermediate state laws of any finite collection of distinct optimal pairs are linearly independent as measures. Even a finite mixture of them uniquely determines its component laws and weights among all such finite mixtures. The same holds after adding the observation noise.
* Distinct optimal first states agree at only finitely many inputs in each bounded interval in canonical versions. There is a quantitative bound. If their $L^2$ distance is $d$, the number of agreements on $[-R,R]$ is $O_{k,\sigma}(1+R^2+\log_+(1/d))$. No exact optimum can be obtained by switching between different optima on sets of positive probability.
* Near the boundary of linear optimality, **every normalized difference of competing optima escapes to the tails**. This includes differences much smaller than the distance to the linear policy. On each fixed compact interval the first states and decoders differ by $o(d)$ in every fixed derivative norm. Thus a symmetry breaking or other tie that carries any fixed fraction of its energy on a fixed central interval is impossible sufficiently near the boundary.

We also prove a positive quadratic cost bound around the stationary affine policy in a weighted uniform neighborhood. This bound persists on the nonlinear side of the boundary. We do not establish uniqueness of arbitrary nonlinear optima. In particular the tail statement leaves open ties whose normalized differences concentrate on increasingly rare events.

The distributional viewpoint and regularity of optimizer laws are developed in [Wu and Verdú (2011)](https://doi.org/10.1109/CDC.2011.6160829). The exact location and uniqueness at the linear boundary used in Sections 4 and 5 are from [Lu and Li, version 2, Theorem 1](https://arxiv.org/pdf/2610.25853v2), with their effort parameter squared here. The first three sections need no classification of the linear region.

## 1. The inverse relation

Write $\phi$ for the standard normal density. At an optimum let $F=f(X)$, $p(y)=\mathbb E\phi(y-F)$. The decoder is the continuous posterior version
$$
 g(y)=\mathbb E[F\phi(y-F)]/p(y).
$$
The denominator is everywhere positive. Comparison with the zero pair gives $\|F\|_2\le2\sigma$. The posterior squared residual about $y$ is bounded by the prior squared residual since the weight decreases with the squared residual. Thus $|g(y)|\le2|y|+2\sigma$. Define
$$
 R(t)=\int_{\mathbb R}(t-g(y))^2\phi(y-t)\,dy,\quad
 P(t)=kt^2+R(t),\qquad T(t)=P'(t)/(2k).
$$
These extend to entire functions by the Gaussian integral. Uniformly over all optima,
$$
 |P(z)|\le C(1+|z|^2)e^{(\operatorname{Im} z)^2/2}.
 \tag{1}
$$
Indeed take the modulus inside and center the real Gaussian at $\operatorname{Re}z$. Cauchy's estimates give polynomial bounds for $T,T'$ on the real line and order at most two in the plane.

The canonical $f(x)$ is the largest minimizer of $P(t)-2kxt$. This minimum exists by coercivity. Adding the comparisons at two distinct inputs orders their minimizing sets. Disjoint interiors of their spans show there are at most countably many ties. The derivative equation
$$
 T(f(x))=x
 \tag{2}
$$
forces strict increase. Local boundedness and comparison with zero give right continuity and $|f(x)|\le 2|x|+C$. The left limit at each jump is the smallest minimizer by continuity and ordering. These are valid versions since both players are optimal against the other almost everywhere.

There are only finitely many jumps in a bounded input interval. Every jump spans two state points with the same $T$, so its open gap contains a zero of $T'$. Those zeros are locally finite since $P$ is coercive and $T'$ cannot vanish identically. Also $f$ tends to the respective infinities by (2). On any open interval of continuity of $f$ its image is an interval, and on that image the state distribution function is $\Phi(T(t)/\sigma)$, where $\Phi$ is the standard normal distribution function. Hence the state law there has density
$$
 \rho(t)=\frac{T'(t)}{\sigma\sqrt{2\pi}}
           \exp\!\left(-\frac{T(t)^2}{2\sigma^2}\right).
 \tag{3}
$$
The complementary open gaps have zero density, and their endpoints carry no mass by strict increase. This description is locally finite in the state coordinate too, by (2) at gap endpoints and boundedness of $T$ on compact sets.

## 2. Finite mixtures are identifiable

We give the complex analysis argument explicitly. Call an entire function of finite order here if its logarithmic positive part is bounded by $C(1+|z|)^m$ for some $C,m$. If $e^H=A/B$ with $H$ entire and $A,B$ nonzero entire functions of finite order, then $H$ is a polynomial. Center at a point where $B$ is nonzero. Jensen's formula bounds the circular mean of $\log^-|B|$ by the mean of $\log^+|B|$ plus a constant, so the circular mean of $(\operatorname{Re}H)^+$ grows at most polynomially. The mean of $\operatorname{Re}H$ is fixed. The Fourier coefficients of $\operatorname{Re}H$ on a circle of radius $r$ therefore bound the Taylor coefficients of positive index $n$ of $H$ by $O((1+r)^m/r^n)$ for a common $m$. This proves the assertion on sending $r$ to infinity.

Suppose $B_i$ are entire of finite order and all pairwise differences are nonpolynomial. Then $e^{B_i}$ are linearly independent over quotients of entire functions of finite order. Otherwise take a relation of shortest length, divide by its last term and differentiate. The coefficients after factoring out the exponentials are still such quotients by Cauchy's estimates. Minimality forces each differentiated term to vanish separately. Each original ratio of terms is then a nonzero constant, contradicting the preceding paragraph.

Now consider two distinct optima. Their $T_1,T_2$ cannot be identical since that would make their potentials equal up to constants, giving the same canonical first state and then the same decoder. Nor can $T_1=-T_2$, by coercivity of both potentials. If $T_1^2-T_2^2$ is a polynomial, it is therefore a nonzero polynomial. Both factors $T_1\pm T_2$ have finitely many zeros with multiplicities. After dividing out their monic zero polynomials the two zero-free entire functions have constant product. Each is a constant times an exponential of a polynomial, by taking an entire logarithm and applying the preceding argument. The logarithms can be chosen real on the real line after adjusting signs since the factors are real there. As both factors grow at most polynomially on the real line and their exponential parts are reciprocal up to constants, those polynomials must be constant. Hence both $T_i$ are polynomial.

Polynomial $T$ forces $P$ to be quadratic by (1) on the real axis and coercivity. Thus $f$ is affine by (2). Among affine optima the intercept is zero because translating the state and adjusting the decoder preserves the second cost and removes the squared mean displacement. Their distinct $T$ are therefore $t\mapsto t/a$ for distinct $a>0$.

Take a putative finite linear relation among distinct optimal state laws and any component with nonzero coefficient. Choose a nonempty open subinterval inside its active image avoiding all gap endpoints of the other laws, possible by local finiteness. There the density relation is a sum of terms (3) over the active components. It extends to an entire identity. Group any active affine terms into one coefficient multiplying $e^0$. This coefficient is of finite order. It is nonzero if any contributing affine weight is nonzero, since Gaussians of distinct scales are independent by successive comparison of their decay on the positive real axis. The nonlinear exponential arguments differ from each other and from zero by nonpolynomials, as just proved. Their coefficients are nonzero entire functions of finite order after omitting terms with zero weight. The independence proved above contradicts the identity.

This proves the first assertion. For noisy laws the same result follows by characteristic functions because $e^{-s^2/2}$ never vanishes. In particular a nontrivial finite mixture of distinct optimal state laws cannot itself be an optimal state law. A fair mixture of the law of a nonsymmetric optimum and its reflection cannot be optimal either.

## 3. Agreement of two policies

Let $d=\|f_1(X)-f_2(X)\|_2>0$ and $H=T_1-T_2$. Every agreement input yields a distinct zero of $H$ by (2). To obtain a uniform count we locate a point at which $H$ is large enough for Jensen's bound.

Set $L=1+\log_+(1/d)$. By the common linear envelope and Gaussian tails we can choose $r\ge1$ of size $O_{k,\sigma}(\sqrt L)$ with
$$
 \mathbb E[|f_1(X)-f_2(X)|^2\mathbf1_{\{|X|>r\}}]\le d^2/2.
$$
Take $S=C(1+r)$ bounding both policies on $[-r-1,r+1]$, with $C$ sufficiently large. Write $m=\sup_{[-S,S]}|H|$. If $0<m<1/2$ put $h=2m$. On $[-r,r]$,
$$
 f_1(x-h)\le f_2(x)\le f_1(x+h).
$$
For example if $t=f_2(x)>s=f_1(x+h)$ then $P_2(t)-P_2(s)\le 2kx(t-s)$ and $P_1(t)-P_1(s)\ge 2k(x+h)(t-s)$, contradicting the derivative bound for $P_1-P_2$. The lower inequality follows by reversing the comparison. The integral of $f_1(x+h)-f_1(x-h)$ over this interval is at most $4Sh$ by translation. Since the gap is bounded by $2S$ and the source has bounded density, $d^2\le C'S^2m$. Including $m\ge1/2$ gives $\log^+(1/m)=O_{k,\sigma}(L)$.

Center a disk at a maximizer of $|H|$ on $[-S,S]$ with radius $D=S+2R+C+1$ large enough to contain all states at inputs in $[-R,R]$. By (1) and Cauchy's estimate the logarithmic maximum on the disk of radius $2D$ is at most $O_{k,\sigma}(1+D^2)$. Jensen's bound on the smaller disk gives $O_{k,\sigma}(1+R^2+L)$ zeros with multiplicity.

In particular two distinct optimal encoders coincide only on a null set, even allowing arbitrary versions. If an optimum agrees almost everywhere with a measurable choice from a countable set of optimal encoders, it equals one of them almost everywhere. This follows by taking a positive-probability agreement set. In the special case of reflection, a first state satisfying $f(-x)=-f(x)$ on a positive-measure set is odd almost everywhere. Otherwise the canonical symmetry points satisfy the same local count bound.

## 4. A uniform neighborhood around the linear solution

Fix $\sigma>1/2$. Write $s\in(0,1)$ for the solution of $\sigma^2s(2-s)(1+s)^2=1$ and
$$
 K=(2-s)^2(1-s^2).
$$
By Lu and Li's Theorem 1 the unique optimum at $k=K$ is linear. The stationary affine branch is given near $K$ by
$$
 f_0(x)=ax,\quad c=a\sigma,\quad \tau^2=1+c^2,\quad r=c/\tau,\quad
 b=1-r^2,\quad q=r^2,\quad g_0(y)=qy,\quad
 k(1-a)=ab^2.
$$
Write $A=k+b^2$. At the boundary substitution gives $a=1-s^2$, $r=1-s$, $A=(1+r)^2>1$. The derivative of $a(k+b^2)-k$ with respect to $a$ is $A-4b^2r^2>0$ there since $2br\le1$. Thus the branch exists by the implicit function theorem and $A>1$ persists on a neighborhood. We always mean this local branch when comparing with affine policies.

**Quadratic growth.** There exist $\eta,\lambda>0$ such that whenever $|k-K|<\eta$ and $|f(\sigma u)-cu|\le\eta(1+|u|)$ almost everywhere,
$$
 J(f,g)-J(f_0,g_0)\ge\lambda\|f(X)-aX\|_2^2
 \tag{4}
$$
for every decoder. In particular a better nonlinear pair must leave this neighborhood in relative pointwise size, however small the improvement.

Use $\nu$ for standard normal measure on $u$. Write $h(u)=f(\sigma u)-cu$, $t_v=cu+vh(u)$, and $p_h$ for the observation density. Define an operator $B_h:L^2(\nu)\to L^2(dy)$ with kernel relative to $\nu$ given by
$$
 B_h(y,u)=\frac{1}{\sqrt{p_h(y)}}\int_0^1
 [1+(t_v-qy)(y-t_v)]\phi(y-t_v)\,dv.
 \tag{5}
$$
Completing the square at fixed $g_0$ costs $A\|h\|^2$ above the affine value. Replacing $g_0$ by the posterior $g_h$ saves $\|(g_h-g_0)\sqrt{p_h}\|^2=\|B_hh\|^2$. This last equality follows by integrating the state derivative of $(t-qy)\phi(y-t)$ and using that the numerator vanishes at $h=0$.

We compute the singular values of $B_0$. With $H_n$ the probabilists' Hermite polynomials normalized in $L^2(\nu)$,
$$
 B_0 H_n(y)= b(n+1)r^n H_n(y/\tau)\sqrt{p_0(y)} .
 \tag{6}
$$
Indeed a perturbation by $H_n$ differentiates the observation density to $-\partial_y[p_0(y) r^n H_n(y/\tau)]$. The conditional expectation identity here follows by conditioning the generating function $\exp(tU-t^2/2)$ on $(cU+V)/\tau$. Differentiate $g(y)=y+\partial_y\log p(y)$ in that direction, using $(\phi H_n)'=-\sqrt{n+1}\phi H_{n+1}$ and $H_{n+1}'=\sqrt{n+1}H_n$. Differentiation of the Gaussian kernels at zero perturbation is justified by integrable polynomial factors. By completeness and the arithmetic-geometric mean inequality,
$$
 \|B_0\|_{\rm op}\le1,\qquad
 (1-r^2)(n+1)r^n\le (1-r^2)\sum_{i=0}^n r^{2i}=1-r^{2n+2}.
 \tag{7}
$$

For clarity, (5) converges in Hilbert–Schmidt norm to the boundary kernel as $\eta\downarrow0$ under the stated bounds on $k,h$. Let $c_*$ be the boundary value of $c$. The pair $u^2+(y-t_v)^2$ is bounded above and below by $(1\pm\epsilon)(u^2+(y-c_*u)^2)\pm\epsilon$ for any fixed $\epsilon>0$ when $\eta$ is sufficiently small, by the linear envelope of $h$. Integrating the upper quadratic bound at $v=1$ yields
$$
 p_h(y)\ge C_\epsilon e^{-(1+\epsilon)y^2/(2(1+c_*^2))}.
$$
The squared numerator times the input density is bounded by a polynomial times $\exp(-(1-\epsilon)(u^2/2+(y-c_*u)^2))$ up to a constant, using the same argument with the second square doubled. This dominates after division by the density floor by an integrable Gaussian times a polynomial, since
$$
 \min_u \{u^2/2+(y-c_*u)^2\}=\frac{y^2}{1+2c_*^2},
 \qquad
 \frac{1}{1+2c_*^2}>\frac{1}{2(1+c_*^2)}.
$$
Choose $\epsilon$ small enough to retain strict inequality. Dominated convergence proves the assertion and also justifies boundedness at $h=0$. Equations (5)–(7) and $A>1$ now prove (4).

### A sharp distinction between the two affine solutions at the benchmark

The operator argument at a fixed stationary affine pair required only $A>\sup_n b^2(n+1)^2r^{2n}$ for (4). If some squared singular value exceeds $A$, there are strictly improving perturbations of arbitrarily small weighted uniform size. Indeed approximate the corresponding Hermite polynomial in $L^2$ by a bounded compactly supported function $H$ retaining $\|B_0H\|^2>A\|H\|^2$. Then use $h=\epsilon H$ and the operator convergence just proved. One can preserve parity in the cutoff.

At $\sigma=5$, $k=1/25$, put $w=1/25$. The posterior-optimized cost for affine first states with slope $a$ and zero intercept satisfies
$$
 (1-a)^2+\frac{a^2}{w+a^2}-(1-w)
 =\frac{(a(1-a)-w)^2}{w+a^2}.
$$
Thus exactly two slopes minimize the affine cost, $a_\pm=(5\pm\sqrt{21})/10$. Both have $q=a$, $b=1-a$, $A=b$. At the smaller slope $r=\sqrt a<1/2$, so $(n+1)r^n$ decreases and the largest squared singular value is $b^2<b$. This gives strict quadratic growth even against arbitrary measurable changes in the weighted neighborhood.

At the larger slope the squared singular values divided by $A$ are $(1-a)(n+1)^2a^n$. They are less than one for $0\le n\le4$ and greater than one at $n=5$. Indeed $0.958<a<0.959$, giving upper bounds $0.042(n+1)^2(0.959)^n$ for the first five and a lower bound $0.041\cdot36(0.958)^5$ for the sixth. Thus an arbitrarily small odd perturbation supported on a bounded input interval strictly improves the larger-slope policy after posterior replacement. The smaller-slope policy has the same affine cost and is consequently a strict suboptimal local minimum in the weighted sense. This distinction does not assert local minimality in the weaker $L^2$ topology.

## 5. The normalized difference of two optima

Suppose $k_j\to K$. At each $k_j$ take two distinct pairs from the union of all optima and the stationary affine pair of Section 4. Denote the two pairs by $(f_{ij},g_{ij})$, $i=1,2$, using the canonical versions, and put
$$
 d_j=\|f_{1j}(X)-f_{2j}(X)\|_2,\qquad
 h_j(u)=(f_{1j}(\sigma u)-f_{2j}(\sigma u))/d_j .
$$
Then $d_j\to0$, $h_j\rightharpoonup0$ in $L^2(\nu)$, and for every fixed compact interval $I$ and nonnegative integer $m$ the functions are eventually smooth there with
$$
 \frac{\|f_{1j}-f_{2j}\|_{C^m(I)}+\|g_{1j}-g_{2j}\|_{C^m(I)}}{d_j}\longrightarrow0.
 \tag{8}
$$
In particular, for each fixed $R$ the fraction of the first-state difference energy on $|X|\le R$ tends to zero. The comparison includes the case where the two optima are reflected versions of one another.

**Convergence before normalization.** The optimal values converge to the boundary value by comparison in both directions since the effort of each optimum is bounded by $\sigma^2$. The increasing first states have a common bound $C(1+|x|)$ from Section 1. From any subsequence a further subsequence converges almost everywhere by monotone function compactness, or by extraction on rational inputs and bracketing away from discontinuities. The posterior formulas converge locally uniformly with each derivative by Gaussian smoothing and positivity. The decoder envelope and dominated convergence give convergence of the costs, so the limiting pair is optimal at $K$. Its uniqueness identifies both limits with the affine pair there. The same conclusions hold trivially on affine subsequences. Hence $d_j\to0$. Monotonicity and continuity of the limit upgrade the first-state convergence to uniform on compact sets.

With $R_{ij}$ defined as in Section 1, the functions
$$
 t\mapsto k_j t+R_{ij}'(t)/2
$$
converge smoothly on compact sets to $A_*t$, where a star indicates the boundary parameter. This follows by differentiating the Gaussian convolution and using the linear envelope. Since $A_*>0$, (2) gives smooth convergence of the first states on every fixed compact interval by local inversion, taking the enclosing state interval large enough to contain all selected values in its interior.

**The normalized posterior difference.** Extract a subsequence along which $h_j\rightharpoonup h$ in $L^2(\nu)$. We suppress $j$ in some expressions. Write $t_v(u)=f_2(\sigma u)+v(f_1(\sigma u)-f_2(\sigma u))$ and $p_i$ for the two observation densities. Gaussian differentiation gives the exact identity
$$
 w_j(y):=\frac{g_1(y)-g_2(y)}{d_j}
 =\frac{\int h_j(u)\int_0^1[1+(t_v-g_2(y))(y-t_v)]\phi(y-t_v)\,dv\,d\nu(u)}{p_1(y)} .
 \tag{9}
$$
This follows by subtracting the zero posterior numerator for $g_2$ with $f_2$ from the numerator for $g_1-g_2$ with $f_1$. On compact $y$ intervals the kernels and each fixed derivative converge in $L^2(\nu)$ uniformly in $y$ by dominated convergence and the bounds on the next derivative. Pairing with the weakly convergent sequence is uniform there by compactness of each limiting kernel family in $L^2(\nu)$. Consequently
$$
 w_j\longrightarrow w=(B_* h)/\sqrt{p_*}
$$
smoothly on compact sets, where $B_*$ is (5) at the boundary with zero perturbation.

For use in the first-order condition there are constants $C,N,\beta>0$ independent of the subsequence such that
$$
 |w_j(y)|\le C(1+|y|)^N \exp((1/2-\beta)y^2+C|y|).
 \tag{10}
$$
Indeed the numerator of (9) is bounded by the $L^2(\nu)$ norm of its kernel. Since $|t_v(u)|\le C(1+|u|)$, on $|u|\le |y|/(4C)$ and large $|y|$ the Gaussian factor decays at least as $e^{-y^2/8}$. On the complement the Gaussian input tail absorbs the polynomial factors with exponential decay in $y^2$. A fixed positive input mass lies at uniformly bounded states, giving $p_1(y)\ge c_0 e^{-y^2/2-C|y|}$. This proves (10).

**The normalized first response.** Define $L_{ij}(t)=k_j t+R_{ij}'(t)/2$. Subtract the equations $L_{ij}(f_{ij}(x))=k_j x$. With $\bar g_j=(g_{1j}+g_{2j})/2$ one obtains
$$
 h_j(u)\int_0^1 L_{1j}'(t_v(u))\,dv
 =\int w_j(y)[1+(t-\bar g_j(y))(y-t)]\phi(y-t)\,dy,\qquad t=f_{2j}(\sigma u).
 \tag{11}
$$
The kernel on the right comes from the derivative of the difference of the two squared losses. Bound (10) justifies convergence under this integral with every fixed derivative in $t$ on compact sets. Thus $h_j$ converges smoothly there, and its local limit agrees almost everywhere with its weak limit. The left multiplier tends to $A_*$ and the right limit is $B_*^*B_*h$ by (5) and (9), with the adjoint using $d\nu$ and $dy$. We obtain
$$
 A_*h=B_*^* B_*h.
$$
By (7) and $A_*>1$ this forces $h=0$. Every weakly converging subsequence gives the same result, proving (8). This argument involves the difference of the two policies directly. It requires no lower bound on $d_j$ relative to either policy's distance to the affine branch.

**Corollary.** Fix any finite-dimensional subspace of $L^2(\nu)$. Uniformly over these competing pairs, the fraction of first-state difference energy in its orthogonal projection tends to zero as $k\to K$. More generally the normalized differences eventually avoid each prescribed norm-compact subset of the unit sphere. Indeed weak convergence to zero of unit vectors implies both assertions. This rules out a bifurcation in a fixed finite collection of Hermite modes even though nonlinear optima exist arbitrarily close to the boundary on its lower side.

## Replay code

Run with Python 3.11 or later with assertions enabled.

~~~python
"""Rational checks of the benchmark and the Hermite kernel identities."""
from fractions import Fraction as Q
from math import comb, factorial


def hermite(n, x):
    old, cur = 0, 1
    for i in range(n):
        old, cur = cur, x * cur - i * old
    return cur


def normal_moment(n):
    if n % 2:
        return Q(0)
    return Q(factorial(n), 2 ** (n // 2) * factorial(n // 2))


def conditional_hermite(n, r, t, z, extra):
    # U = r*z + t*W, given standardized observation z.
    # E[W**extra He_n(U)] by the Hermite generating function.
    total = Q(0)
    for j in range(n // 2 + 1):
        m = n - 2 * j
        coef = Q((-1)**j * factorial(n), 2**j * factorial(j) * factorial(m))
        total += coef * sum(comb(m, i) * (r*z)**(m-i) * t**i *
                            normal_moment(i + extra) for i in range(m+1))
    return total


def checks():
    w = Q(1, 25)
    for a in map(Q, range(5)):
        assert ((1-a)**2 - (1-w))*(w+a*a) + a*a == (a*(1-a)-w)**2
    lo, hi = Q(958, 1000), Q(959, 1000)
    assert lo*(1-lo) > w > hi*(1-hi)
    assert 1-lo < Q(1, 4)
    assert all((1-lo)*(n+1)**2*hi**n < 1 for n in range(5))
    assert (1-hi)*36*lo**5 > 1
    for s in (Q(1, 4), Q(1, 2), Q(3, 4)):
        var = 1/(s*(2-s)*(1+s)**2)
        k = (2-s)**2*(1-s*s)
        a = 1-s*s
        b = 1/(1+a*a*var)
        assert 1-b == (1-s)**2
        assert k*(1-a) == a*b*b
        assert k+b*b == (2-s)**2
    for r, t in ((Q(3, 5), Q(4, 5)), (Q(12, 13), Q(5, 13))):
        assert r*r + t*t == 1
        for n in range(9):
            for z in map(Q, range(n+3)):
                # Given z, V = t*z-r*W and F-qY = r*W.
                p, q, v = (conditional_hermite(n, r, t, z, j) for j in range(3))
                assert p + r*t*z*q - r*r*v == t*t*(n+1)*r**n*hermite(n, z)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    checks()
    print("Affine benchmark and conditional Hermite checks passed.")
~~~
