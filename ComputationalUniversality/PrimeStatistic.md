# One positive prime statistic for two Riemann-hypothesis criteria

The [Rubinstein group’s account of the Alpöge–Anonymous–Claude development, Statement 1](https://math.uwaterloo.ca/~mrubinst/alpoge_41_statements/) describes a one-sided smoothed prime bound and Landau's argument. OpenAI, *The extended Riemann hypothesis for Dedekind zeta functions* (11 December 2026), Theorem 3.1 and Lemmas 3.3 and 3.5, use an excess on an interval of dilations, a Frobenius class and a Gaussian. We give one statistic that supports both kinds of test. Tensor powers of a compact window give the interval test directly, with no truncation, no selection of a conjugacy class and no Artin functions. The second half uses the random lifting idea of §3.4 of the OpenAI manuscript.

**Scope.** This is an equivalence theorem. It supplies neither the height inequality nor the tensor price inequality that excludes the excess in the respective manuscripts. In particular it does not establish RH.

## 1. One scalar observation

Fix a number field $K$ of degree $d$ and an irrational $0<c<1/d$, for example $1/(d\sqrt2)$. Let $b_K(p^j)$ be the coefficient of $(\log p)p^{-js}$ in $-\zeta_K'/\zeta_K$. It is the sum of the residue degrees over primes above $p$ whose degrees divide $j$, hence between zero and $d$. Set
$$
 a(p^j)=1-c b_K(p^j),\qquad
 D(s)=-\frac{\zeta'}{\zeta}(s)+c\frac{\zeta_K'}{\zeta_K}(s).
$$
Thus $0<a\le1$, the Dirichlet coefficients of $D$ are $a(p^j)\log p$, and the residue at one is $1-c$. At a strip zero of either zeta function the residue is
$$
                   R_\rho=c\,m_K(\rho)-m_{\mathbb Q}(\rho).
$$
It never vanishes, by irrationality. At any real strip zero it is positive because the alternating series for $(1-2^{1-s})\zeta(s)$ is positive there. This sign is the reason for subtracting the number-field prime count.

**One-sided criterion.** The two zeta functions have all strip zeros on the line if and only if for each $\epsilon>0$
$$
 \sum_{p,j\ge1}a(p^j)\log p\,e^{-p^j/X}
                 \le (1-c)X+O_{\epsilon,K}(X^{1/2+\epsilon})
                 \qquad (X\ge1).
$$
For Galois $K/\mathbb Q$ this is equivalent to the assertion for $\zeta_K$ alone by the Aramata–Brauer theorem. Taking all $K$ gives the extended hypothesis. In degree one the statistic is simply a positive multiple of the usual one.

**Proof.** On the hypothesis shift the Mellin integral of $\Gamma(s)D(s)X^s$ to $\Re s=1/2+\epsilon$ for $0<\epsilon<1/2$. The only pole crossed is at one. The standard logarithmic derivative estimates away from zeros and exponential gamma decay give even a two-sided error of the indicated order.

Conversely denote the displayed sum by $A(X)$. Take $\sigma_0=1/2+\epsilon<1$. The Mellin transform on $[1,\infty)$ against $X^{-s-1}dX$ of the nonnegative function
$$
                (1-c)X+C X^{\sigma_0}-A(X)
$$
is $(1-c)/(s-1)+C/(s-\sigma_0)-\Gamma(s)D(s)$ plus an entire function from $0<X<1$. At one the singularity cancels. If a real pole existed above $\sigma_0$, the rightmost such pole would have negative residue. This is impossible. Indeed by Landau's lemma the abscissa of convergence, if finite, is a real singularity, so the transform would converge to its right and be nonnegative there. For completeness, Taylor expansion about a real convergence point toward the left has nonnegative integrated coefficients by expansion of $X^h$. Analytic continuation through a finite real abscissa would then imply convergence beyond it by monotone convergence. With no real singularity above $\sigma_0$, convergence holds throughout that half-plane, excluding nonreal poles as well. Let $\epsilon$ decrease to zero and apply the functional equations. $\square$

## 2. One set working for many dilations

Fix $b>0$. Use the same statistic at primes only, writing
$$
 S(X,s,E)=\sum_{sp/X\in E}a(p)\frac{p-1}{p^2}\log p,\qquad
 |E|_{\log}=\int_E\frac{dy}{y}.
$$
The sum is over rational primes. The following is equivalent to failure of the two-zeta hypothesis. There are $0<\delta<10^{-3}$ and $\ell>0$ such that, writing
$$
        m\asymp X^{1/2-\delta},\qquad \xi=\delta/1000 ,
$$
at arbitrarily large scales there are a measurable set $E$ of logarithmic length at most $b$ and an interval $I$ of logarithmic length $\ell$, both in $[m^{-\xi},m^\xi]$, satisfying
$$
            \inf_{s\in I} S(X,s,E)\ge (1-c)b+m^{-1+\xi}.           \tag{1}
$$
In fact on failure this works at all sufficiently large scales for every prescribed such $m(X)$. A single $E$ works for order $\log m$ disjoint intervals with lengths and intervening gaps bounded above and below on the log scale. It can be the trimmed core of a fundamental domain for multiplication by $e^b$, with polynomial bounds on component counts and inverse lengths and gaps as in Definition 3.2 of the cited manuscript.

We spell out the analytic input. Put $T=\log X$, $\tau=T-\log s$ and $\widehat W(z)=\int W(v)e^{zv}dv$. For smooth compactly supported $W$ the explicit formula is
$$
 \sum_{p,j\ge1}\frac{a(p^j)\log p}{p^j}W(j\log p-\tau)
 =(1-c)\widehat W(0)+
 \sum_\rho R_\rho e^{(\rho-1)\tau}\widehat W(\rho-1)+
 O_K\left(e^{-\tau}|\widehat W(-1)|+
 e^{-3\tau/2}\int(1+|v|)^B|\widehat W(-3/2+iv)|\,dv\right).
$$
This follows by Mellin inversion of $D(1+z)$ and shifting from $\Re z=1$ to $-3/2$, as in the cited formula (3.8). The term at $-1$ accounts for the logarithmic derivative at zero. Polynomial growth on the new line follows from the functional equation and absolute convergence on its reflection. The standard finite-order product for the completed zeta functions permits horizontal contours at inverse-polynomial distance from zeros, with polynomial growth there. Rapid decay justifies the shift. We count distinct strip zeros of the two functions once with the residues already incorporating multiplicities.

On the hypothesis, average $S$ in $\log s$ against a smooth nonnegative density of mass one supported inside the interval, translated from one fixed bump. For each $y\in E$ use the reflected bump centered at $\log y$ minus the interval's log midpoint in the explicit formula with $\tau=T$. Its center lies within $2\xi\log m$ of zero. The zero sum is $O_{K,\ell}(X^{-1/2}m^\xi)$ by rapid decay. Prime powers and the adjustment from $1/p$ to $(p-1)/p^2$ can only decrease the result. Integration in $dy/y$ gives an upper bound $(1-c)|E|_{\log}+O_{K,\ell,b}(X^{-1/2}m^\xi)$, excluding (1).

## 3. Compact tensor powers isolate a zero

On failure choose a zero $\rho_*$ with real part greater than $1/2+10\delta$ by symmetry, shrinking $\delta$ as needed. Fix a smooth even probability density supported on $[-1,1]$ with positive variance. Dilate it to radius $h\in(0,1)$ and call the result $P$. Write $L(z)=\widehat P(z)$. Choose $h$ small enough that $L(\rho_*-1)\ne0$, avoiding also equal magnitudes for distinct nonconjugate zeros with the same real part. This excludes only countably many parameters. Indeed the coefficient of $h^2$ in the squared magnitude at $z$ is the variance times $\Re(z^2)$, different for these pairs.

Use the compact convolution power
$$
      W=\mathbf1_{[0,b]}*P^{*N},\qquad N=\lfloor\kappa T\rfloor .
$$
Its translates by $b$ sum to one, it is uniformly Lipschitz since convolution does not increase the first smooth factor's derivative bound, and its support lies in $[-\xi\log m/2,\xi\log m/2]$ for sufficiently small fixed $\kappa>0$ and large $X$. Its transform is $(e^{bz}-1)L(z)^N/z$. The first factor never vanishes at a strip zero shifted by $-1$.

For $w=\tau/T$ the exponential rates are
$$
       (\Re\rho-1)w+\kappa\log|L(\rho-1)|.
$$
Terms with $L=0$ disappear. Choose $\kappa$ small enough to give $\rho_*$ rate above $-1/2+9\delta$ at one, avoiding the countably many ties there except conjugacy. Rapid decay on vertical strips leaves just finitely many competitors near one. Thus a single zero or conjugate pair dominates with a fixed gap on an interval about one and rate above $-1/2+8\delta$. The integer part of $\kappa T$ only changes constants on this finite list. For the infinite tail reserve one factor $L$ for absolute summability against the polynomial zero count and bound all remaining factors by an arbitrarily small constant to the power $N-1$. The contour error is $O(e^{-0.9T})$ after shrinking $\kappa$ and the interval, using $|L(z)|\le e^{h|\Re z|}$ and retaining one factor for decay.

A real leading term is positive, since both the residue and the real transform are positive. For a pair its sign and relative size are governed by $\cos(\theta_T-\Im(\rho)\log s)$. In a window $|\log s|\le c_0 T$ small enough to lie in the permitted range retain complete intervals where this cosine is at least $1/2$, or alternating unit intervals in the real case. There are order $\log m$ such intervals. Prime powers of exponent at least two and the weight adjustment cost $O(X^{-1/2}m^{2\xi}\log^3 X)$ by counting powers in $[Xm^{-2\xi},Xm^{2\xi}]$ and using $W\le1$. Hence the prime-only weighted sum with $W(\log(sp/X))$ exceeds $(1-c)b+X^{-1/2+7\delta}$ throughout these intervals.

## 4. From a weight to one observation set

Divide the circle of circumference $b$ into equal arcs of length $\lambda\asymp m^{-8}$. Independently move each cut uniformly within $\lambda/4$ of its initial position. Use periodic lifts of the ordered cuts to the real line. For each resulting arc with midpoint $v$, independently given the cuts choose the lift with midpoint $v+jb$ with probability $W(v+jb)$. The full lifted cells give a fundamental domain up to endpoints. Trim $m^{-12}$ at both ends of each lifted cell and exponentiate to obtain $E$. Its lost logarithmic length is $O_b(m^{-4})$. Any positive gap in the untrimmed domain contains a full cell of the periodic mesh. After trimming, lengths, gaps and distance from the exterior of the untrimmed domain have polynomial lower bounds even after exponentiation.

At fixed $s$ first use twice the trim. Each sample location $z=\log(sp/X)$ lands in the selected cells with probability $W(z)+O_b(m^{-4})$. Indeed its chance of being near a cut is $O(m^{-12}/\lambda)$, and away from cuts the midpoint error is $O(\lambda)$. Total weight over the relevant primes is $O(\log^2 X)$ by summing over integers, so expectation loses $o(m^{-1+\xi})$.

Here is a bounded-differences argument avoiding a partition into independent prime classes. Use one independent seed per cut and one per cell for its lift. Changing one seed affects only primes projecting within $O(\lambda)$ of its original cell. In any such arc there are $O_b(\log X)$ relevant primes, because on each period the log spacing is at least a constant times $(Xm^{2\xi})^{-1}\gg\lambda$. Each prime is counted in only constantly many of these neighborhoods. Consequently the sum of squared bounded differences is at most
$$
      O_b(\log X)\sum_p \left(a(p)(p-1)p^{-2}\log p\right)^2
       =O_b(m^{2\xi}\log^4 X/X)
$$
with sums restricted to the relevant range. By the bounded-differences inequality the probability of a downward fluctuation of $m^{-1+\xi}$ is at most $\exp(-\Omega_b(X/(m^2\log^4 X)))$. This beats a polynomial-size $m^{-13}$ net in the chosen log intervals. The excess from §3 dominates all losses. Returning to the single trim preserves every counted point from a nearest net point. This proves (1) with the asserted geometry. $\square$

**Connection to the Frobenius-class version.** For a Galois field one can instead use the individual explicit formulas (3.6)–(3.8) of the OpenAI manuscript. Choose the dominant zero by the same compact power applied to the zeros of $\zeta_K$. For a nonreal pair the identity class sees it with nonzero residue. For a real zero some class sees it with positive residue by (3.7). The rest of §§3–4 applies unchanged with the corresponding nonnegative weights and main term $b/d$. This recovers the regular prime excess used there, including the period $b=\log q$. The one-statistic version alone would not justify replacing an individual class by a mixture inside a geometric construction requiring a specified Frobenius.

The first criterion uses positivity to force the first singularity onto the real axis. The second uses multiplication of transforms to isolate one frequency uniformly across an interval. Both work with the same fixed prime statistic, but neither substitutes for proving the arithmetic bound.

