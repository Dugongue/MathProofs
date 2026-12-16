# A power saving for sign exceptions away from one progression

Let $C_n$ be the shifted prime sum of [the pointwise estimate](Pointwise.md). For even $n$ put

$$
\mathfrak S(n)=2\prod_{p>2}(1-(p-1)^{-2})\prod_{\substack{p>2\\p\mid n}}\frac{p-1}{p-2},
\qquad B_n=\frac{n\mathfrak S(n)}{(\log n)^2}.
$$

In products $p$ denotes a prime. Write $R(n)$ for the number of ordered prime pairs of sum $n$. The input from that estimate is the uniform inequality
$C_n+R(n)\le(0.18483+o(1))B_n$.

**Theorem.** There are absolute $a,\delta>0$ with the following property. For large $X$, apart from $O(X^{1-\delta})$ even integers $X/2<n\le X$,

$$
C_n\le-0.01B_n
$$

unless there is a primitive real Dirichlet character $\chi$ of conductor $r\le X^a$ with a real zero $\beta$ satisfying

$$
(1-\beta)\log X<0.12,\qquad \frac{r}{\gcd(r,6)}\mid n. \tag{1}
$$

There is at most one such character on this scale. A further restriction on the residue appears below. For every fixed $A$, any such $r$ exceeds $(\log X)^A$ for sufficiently large $X$, by Siegel's theorem. The threshold here need not be effective.

**Corollary.** For infinitely many dyadic $X$ there are at most $O(X^{1-\delta})$ even $4\le n\le X$ with $C_n>-0.01B_n$, with no progression removed. We can decrease $\delta$ as needed.

We give a version of the Montgomery–Vaughan major arc argument retaining the local factors of the possible exceptional zero. For context see [the survey *The exceptional set of the Goldbach problem*, Section 5](https://arxiv.org/pdf/2607.27282). A count only of numbers with no representation would not suffice for this application.

## Analytic inputs and choice of scales

Set $Q=X^\theta$ for a sufficiently small **fixed** positive $\theta$. We will take $a=\theta/2$. Use the following classical results.

* [Landau–Page and Siegel, as recorded in Tao's Notes 2](https://terrytao.wordpress.com/2014/12/09/254a-notes-2-complex-analytic-multiplicative-number-theory/). Among primitive characters of conductor at most $Q$, all nontrivial zeros $\rho$ of height at most $Q^4$ have $1-\operatorname{Re}\rho\ge c/\log Q$ for an absolute $c>0$, except possibly one simple real zero $\beta$ of one real character $\chi$. This holds on decreasing $c$ and includes the zeta function. We call this possible pair exceptional. In particular the conductor $r$ of such a pair tends to infinity.
* The aggregate log-free density estimate of [Thorner and Zaman, Theorem 1.2](https://arxiv.org/pdf/1906.07717#page=3), with degree one over the rationals. Counting multiplicities, the total number of the above zeros with $1-\operatorname{Re}\rho\le t$ is $\ll Q^{Ct}$ for $0\le t\le1$, for some absolute $C$. In degree one the analytic conductor of a primitive Dirichlet character is comparable to its modulus. Enlarging the constant covers the zeta function as well.
* The minor arc estimate in [Tao's Notes 8, Proposition 18](https://terrytao.wordpress.com/2015/03/30/254a-notes-8-the-hardy-littlewood-circle-method-and-vinogradovs-theorem/). We use only its power saving outside arcs of power width and denominator.

Take a fixed smooth function $0\le W\le1$ supported in $(1/200,1)$ and equal to one on $[1/100,99/100]$. Put $e(t)=\exp(2\pi i t)$ and let $\Lambda$ denote the von Mangoldt function. Form

$$
P(\alpha)=\sum_m \Lambda(m)W(m/X)e(\alpha m),\qquad
J_s(b)=\int_0^\infty W(t/X)t^{s-1} e(bt)\,dt.
$$

Use disjoint arcs $\alpha=h/q+b$ on the circle, $(h,q)=1$, $q\le Q$, $|b|\le Q/X$. Off them $|P|\ll X^{1-\nu}$ for some $\nu>0$. Indeed take the large-sum parameter $X^{-\nu}$ in the cited proposition with $\nu$ small compared to $\theta$, and use partial summation. By Parseval the sum of squares of Fourier coefficients of $P^2$ restricted to the complement is $\ll X^{3-2\nu}(\log X)^2$. Outside $O(X^{1-\nu})$ targets those coefficients are $o(X)$, by taking a cutoff $X^{1-\nu/4}$.

## Primitive character errors

For each primitive character $\psi$ of conductor $s\le Q$ (including the trivial character of conductor 1) write

$$
F_\psi(b)=\sum_m\Lambda(m)\psi(m)W(m/X)e(bm)
=\mathbf 1_{s=1}J_1(b)-\mathbf 1_{\psi=\chi}J_\beta(b)+E_\psi(b).
$$

The exceptional term is omitted when absent. Norms in the next estimate are on $|b|\le Q/X$. For any fixed $\epsilon>0$, taking $\theta$ small enough gives

$$
\sum_\psi\|E_\psi\|_2\le\epsilon\sqrt X . \tag{2}
$$

For detail, the smoothed explicit formula expresses $F_\psi$ as the pole term minus the sum of $J_\rho$ over nontrivial zeros, up to $O_W(1)$ uniformly on the arcs. Here is a derivation of the error bound. Integrate $-(L'/L)(w,\psi)J_w(b)$ on the vertical line 2 with measure $dw/(2\pi i)$ and shift to $-1/2$. The possible trivial zero at zero costs $O_W(1)$. On the new line the functional equation and absolute convergence on the reflected line give $O(\log(2Q(2+|\operatorname{Im}w|)))$ for the logarithmic derivative. Repeated integration by parts gives for $-1/2\le\sigma\le2$

$$
|J_{\sigma+it}(b)|\ll_{k,W} X^\sigma
\min(1,((1+Q)/(1+|t|))^k).
$$

Thus the new line costs $O_W(X^{-1/2}(1+Q)\log(2Q))$. The horizontal integrals vanish along heights avoiding the zeros. In the usual local partial fraction expansion of the logarithmic derivative there are $O(\log(2Q(2+|t|)))$ zeros within unit height, so heights at inverse-logarithmic distance with logarithmic derivative $O(\log^2(2Q(2+|t|)))$ suffice. These are the standard explicit-formula contour estimates, as in [Tao's Notes 2](https://terrytao.wordpress.com/2014/12/09/254a-notes-2-complex-analytic-multiplicative-number-theory/). The same zero count and the displayed bound with $k=10$ give $O_W(XQ^{-25})$ per character from $|t|>Q^4$. Summing these errors in arc norm over $O(Q^2)$ characters costs $o(\sqrt X)$.

For the remaining zeros Plancherel gives $\|J_\rho\|_2\ll_W \sqrt X X^{\operatorname{Re}\rho-1}$. After removing the possible exceptional zero, split $1-\operatorname{Re}\rho$ into intervals $[jc/\log Q,(j+1)c/\log Q)$ for $j\ge1$. The total of $X^{\operatorname{Re}\rho-1}$ is at most

$$
O\left(\sum_{j\ge1}\exp(C(j+1)c-jc/\theta)\right),
$$

arbitrarily small for small fixed $\theta$. This proves (2).

## The arithmetic of the arcs

For a character $\psi$ of conductor dividing $q$ put

$$
G_q(\psi,h)=\sum_{u\bmod q,\,(u,q)=1}\overline{\psi(u)}e(hu/q),
\qquad
K_q(\psi,\xi;n)=\frac{1}{\phi(q)^2}
\sum_{h\bmod q,\,(h,q)=1}G_q(\psi,h)G_q(\xi,h)e(-hn/q).
$$

Here $\phi$ is Euler's totient, and $K_q=0$ unless both conductors divide $q$. Character orthogonality gives on an arc

$$
P(h/q+b)=\frac1{\phi(q)}\sum_{\psi:\,\operatorname{cond}(\psi)\mid q}
G_q(\psi,h)F_\psi(b)+O((\log X)^2),
$$

summing over primitive characters. The omitted prime powers have base dividing $q$. Replacing $P$ in $P^2$ by this character expansion costs $O(Q^3(\log X)^3)=o(X)$ after integration by the trivial bound on $P$. Thus each ordered pair contributes

$$
\left(\sum_{q\le Q}K_q(\psi,\xi;n)\right)
\int_{|b|\le Q/X} F_\psi(b)F_\xi(b)e(-nb)\,db.
$$

We use the uniform bound

$$
\sum_{q\ge1}|K_q(\psi,\xi;n)|\ll \mathfrak S(n). \tag{3}
$$

Here are the local details. The Chinese remainder theorem factors $K_q$ over prime powers, using the local components of both primitive characters. Indeed when $q=uv$ with $(u,v)=1$, reindex the frequencies by $h/q=h_1/u+h_2/v\bmod1$. At $p^k$ the Gauss sum at a unit frequency is the character value there times the Gauss sum at one. It vanishes for an imprimitive character, except the trivial local character at $k=1$ where it is $-1$. This follows by summing over lifts. For a primitive character its magnitude is $p^{k/2}$ by finite Parseval, since nonunit frequencies vanish.

If neither character is ramified at $p$, the absolute local sum including the empty factor is $1+|c_p(n)|/(p-1)^2$, where $c_m(n)$ is the Ramanujan sum over unit frequencies. The product of these factors is $\ll\mathfrak S(n)$ even with any subset omitted, since at $p\mid n$ the factor is $p/(p-1)$ and elsewhere the excess above one is summable. If just one character is ramified, only conductor exponent one can contribute, with absolute factor at most $p/(p-1)^2$, from two primitive Gauss sums. If both are ramified they must have equal exponent $k$. For $p\mid n$ the absolute factor is at most $p^k/\phi(p^k)=p/(p-1)$ by trivial estimation of the frequency sum. For $p\nmid n$ it is at most $p^{3k/2}/\phi(p^k)^2$ by the Gauss sum bound for the product character. This is at most one for $p\ge5$. The finitely many smaller primes cost an absolute constant. These bounds, taking the $p/(p-1)$ factors at primes dividing $n$ only once, prove (3).

By (2), (3), Cauchy–Schwarz and $\|J_1\|_2+\|J_\beta\|_2\ll_W\sqrt X$, the total of terms involving errors costs $O_W((\epsilon+\epsilon^2)X\mathfrak S(n))$. Choose $\epsilon$ so small that this is at most $0.002 n\mathfrak S(n)$. For the remaining terms we can extend the integrals to the whole line at cost $o(X\mathfrak S(n))$, by rapid decay of $J_1$ and $J_\beta$ beyond $Q/X$. By Fourier inversion their integrals are the ordinary convolutions of $W(t/X)t^{s-1}$ at $n$, for $s=1,\beta$. In particular the principal pair gives the integral

$$
I_n=\int W(t/X)W((n-t)/X)\,dt\ge n-0.02X\ge0.96n.
$$

The exceptional pair gives $(1+o(1))X^{2\beta-2}I_n$ since $\beta\to1$ and both scaled arguments on the support are bounded away from zero. A mixed integral is $O(X)$.

## Size and sign of the secondary term

For the principal pair the full arithmetic product is $\mathfrak S(n)$ since the local factors are $1+c_p(n)/(p-1)^2$. Its tail above $Q$ is $o(\mathfrak S(n))$ uniformly. Indeed for any subset of unramified primes, the absolute tail over products greater than $Y$ is at most

$$
Y^{-1/4}\prod_p\left(1+\frac{p^{1/4}|c_p(n)|}{(p-1)^2}\right)
\ll_\eta Y^{-1/4} n^\eta
$$

for every $\eta>0$. At primes not dividing $n$ the product converges, and at sufficiently large $p\mid n$ each factor is at most $p^\eta$. Take $\eta$ sufficiently small compared to $\theta$. The mixed pairs cost $o(\mathfrak S(n))$ in arithmetic weight, since at primes dividing $r$ either they vanish or the factors $p/(p-1)^2$ give $O(r^{-1/2})$ in product, and $r\to\infty$.

For the exceptional pair the normalized full product, divided by $\mathfrak S(n)$, is

$$
H_r(n)=\chi(-1)\prod_{p^k\parallel r}
\frac{p^k c_{p^k}(n)}{\phi(p^k)^2(1+c_p(n)/(p-1)^2)}. \tag{4}
$$

Indeed the local primitive Gauss sum squared is $\chi_p(-1)p^k$ for a real local character, by conjugation. At each odd $p\mid r$ the exponent is one, since the reduction kernel has odd order. The fraction in (4) is one if $p\mid n$ and $-1/(p-2)$ otherwise. At 2 the exponent, if present, is at least two. For even $n$ the fraction is one for $2^k\mid n$, minus one for $2^{k-1}\parallel n$, and zero otherwise, by subtracting the even frequencies from the full sum. Therefore $|H_r(n)|\le1$. Unless $H_r(n)=-1$ we have $H_r(n)\ge-1/3$. Equality $H_r(n)=-1$ requires the divisibility in (1).

When $r\le\sqrt Q$ we may extend the exceptional sum to infinity by the preceding tail bound at $Y=Q/r\ge\sqrt Q$, since the ramified factors in absolute value have product $\ll\mathfrak S(n)$. When $r>\sqrt Q$, discard targets with $(n,r)>Q^{1/4}$. They number $O(X\tau(r)Q^{-1/4})=O(XQ^{-1/8})$ by summing over divisors of $r$, where $\tau$ counts divisors. At the remaining targets the exceptional sum, even truncated, is $o(\mathfrak S(n))$. Indeed its absolute sum divided by $\mathfrak S(n)$ is $O(|H_r(n)|)$ by convergence of the unramified absolute products relative to the signed ones. If the local factor at 2 does not vanish, the odd primes of $r$ missing from $n$ have product at least $r/(2(n,r))>Q^{1/4}/2$, and $1/(p-2)\le p^{-1/2}$ for $p\ge5$.

## Conclusion

Outside the power-saving errors, the smoothed convolution is therefore at least

$$
\mathfrak S(n)\left[I_n(1+H X^{2\beta-2})-0.002n-o(n)\right],
$$

with the secondary term omitted unless $r\le\sqrt Q$, in which case $H=H_r(n)$. Unless both $H=-1$ and $(1-\beta)\log X<0.12$, the bracket is at least

$$
n\big(0.96(1-e^{-0.24})-0.002-o(1)\big)>0.20n
$$

for large $X$. The contribution involving a prime power of exponent at least two is $O(\sqrt X(\log X)^3)$. The remaining sum is at most $R(n)(\log n)^2$. Consequently $R(n)\ge0.20 B_n$ for all sufficiently large targets retained here, which proves the stated sign bound with room to spare. We may take $\delta$ smaller than $\nu,\theta/8$.

To prove the corollary, call a dyadic $X$ obstructed if **some** dyadic scale $Y$ between $\sqrt X$ and $X$ admits a pair satisfying the zero condition in (1) with $r\le Y^a$. For consecutive obstructed $X,2X$ the qualifying pairs have conductors at most $(2X)^a$ and zeros within $0.24/\log X$ of one. By Landau–Page they must be the same pair, choosing $a$ sufficiently small at the outset. This also guarantees uniqueness within each window. If every sufficiently large dyadic $X$ were obstructed, a single fixed zero strictly below one would have to approach one, a contradiction. For infinitely many unobstructed $X$, sum the dyadic exceptional bounds from $\sqrt X$ through $X$ and charge at most $\sqrt X$ smaller targets. This proves the corollary.

The progression condition is a restriction on possible sign failures. The argument neither produces such a failure nor excludes the isolated exceptions in the power-saving term.
