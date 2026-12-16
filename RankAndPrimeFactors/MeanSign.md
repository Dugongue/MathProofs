# Negative phases in every interval above the two-fifteenths exponent

For even $n$, let $A_j(n)$ count primes $p\le n-2$ with $\Omega(n-p)=j+1$, counting prime factors with multiplicity. Let $R(n)=A_0(n)$ and

$$
D_n=16\lceil\log_2(1+\lfloor\log_2 n\rfloor)\rceil,\quad
z_n=(D_n+i)/D_n^2,\quad
C_n=\operatorname{Im}\left((2D_n-i)\sum_{j\ge0} A_j(n)z_n^j\right).
$$

Put $C_2^*=\prod_{p>2}(1-(p-1)^{-2})$ over primes,
$\mathfrak S(n)=2C_2^*\prod_{p\mid n,\ p>2}(p-1)/(p-2)$ and
$B_n=n\mathfrak S(n)/(\log n)^2$.

**Theorem.** Fix $\varepsilon>0$. In every interval $I\subset[X,2X]$ of length $H\ge X^{2/15+\varepsilon}$, for sufficiently large $X$, at least $H/100$ even integers satisfy

$$
C_n<-0.1B_n,\qquad R(n)>0.09B_n.
$$

In fact, with $\lambda=(\log 2)/16$ and $\kappa=(1-2\lambda)e^\lambda$,

$$
\sum_{n\in I,\ 2\mid n} C_n
=(-\kappa+o_\varepsilon(1))\sum_{n\in I,\ 2\mid n} B_n. \tag{1}
$$

This gives a fixed positive proportion on a shorter scale than our estimate for almost all signs. It uses the ordinary zeta function estimate for primes in almost all intervals, avoiding Siegel's theorem for progressions. We do not compute a numerical threshold. The result still allows isolated failures.

## Mean over targets

It suffices to work on $(x,x+h]$ with integral endpoints, $x\asymp X$, and
$x^{2/15+\eta}\le h\le x^{1/2}$ for some fixed small $\eta>0$. Longer intervals can be partitioned into pieces of comparable length near $X^{1/2}$, taking $\eta<\min(\varepsilon/2,1/10)$ and absorbing rounding at the endpoints. Fix $D=D_x$ throughout one piece. If $D_n$ jumps, the following calculation can instead be used on each side, discarding a piece of length below $x^{2/15+\eta/2}$. There is at most one jump, since the bit length changes by at most one. The discarded part contributes $O(x^{1+2/15+\eta/2}\log x)$ even by the trivial coefficient bounds, negligible compared with $hx/(\log x)^2$. We justify the calculation with the smaller exponent margin $\eta/2$.

Write $L=\log\log x$, $u=v/L$, $f(m)=u^{\Omega(m)-1}$ for $m\ge2$ and $f(1)=0$. Uniformly for complex $|v|\le2$,

$$
\sum_{\substack{m\le x\\m\ \mathrm{odd}}} f(m)
=\frac{x}{\log x}(e^v+O(1/L)). \tag{2}
$$

Here are details. For the unrestricted sum use
$\sum_{m\le x}f(m)\log m=\sum_{d\le x}u^{\Omega(d)}\sum_{p^k\le x/d}u^{k-1}\log p$ by unique factorization. The inner sum at $y=x/d$ is $O(y)$ and is $y+O(y/\log y)$ for $y\ge3$ by the prime number theorem. The higher powers cost $O(\sqrt y\log y)$. By the prime harmonic sum estimate, $\prod_{p\le x}(1-u/p)^{-1}=e^v+O(1/L)$. Its absolute expansion has bounded mass. The portion $d>\sqrt x$ has mass $O(1/L)$, by multiplying terms by $2\log d/\log x$ and using
$\sum_{p\le x}|u|\log p/(p-|u|)\ll(\log x)/L$.
Thus the log-weighted sum is $x(e^v+O(1/L))$. Discard $m\le x/(\log x)^3$ and replace $\log m$ by $\log x$ on the rest at relative scale cost $O(L/\log x)$ by the same estimate at $|u|$. The even terms contribute $O(1+|u|x/\log x)$ since $f(2m)=uf(m)$ for $m\ge2$ and the absolute sum up to $x$ is $O(x/\log x)$. This proves (2).

Now interchange the target and the shifted argument $m=n-p$. The prime 2 costs $O(h)$, and for odd primes the admissible $m$ are odd. For $m\le x$ the available prime count is $\pi(x-m+h)-\pi(x-m)$ up to the removal of 2. Terms with $m>x$ cost $O(h^2)$. We claim

$$
\frac{(\log x)^2}{hx}\sum_{\substack{x<n\le x+h\\2\mid n}}\sum_j A_j(n)(v/L)^j
=e^v+O_\eta(1/L). \tag{3}
$$

To see this, ignore $t=x-m<x/(\log x)^6$ at cost $O(hx/(\log x)^6)$ before normalization. Cover the remaining $t$ by $O(\log\log x)$ dyadic ranges $[Y,2Y]$ with $Y\ge x/(2(\log x)^6)$. Use [Guth and Maynard, *New large value estimates for Dirichlet polynomials*, Corollary 1.4](https://arxiv.org/pdf/2405.20552#page=3) with interval length $h$ and exponent margin $\eta/4$. Indeed $Y^{2/15+\eta/4}\le h\le Y^{0.99}$ for large $x$. Except for $O_\eta(Y\exp(-(\log Y)^{1/4}))$ integer starts per range, their estimate gives
$h/\log t+O_\eta(h\exp(-(\log t)^{1/4}))$.
Each start occurs at most once. Bound exceptional counts trivially by $h$ and use $|f(m)|\le1$. Replacing $\log t$ by $\log x$ in the main term costs a relative $O(L/\log x)$ on the scale in (3), using (2) with $|v|$. This proves (3).

The analytic error in (3) is real on the real axis and has derivative $O_\eta(1/L)$ on $|v|\le1$ by Cauchy's estimate. At $v=Lz_x=a+ia/D$ with $a=L/D=\lambda+O(1/L)$ its imaginary part is therefore $O_\eta(1/(LD))$. Multiplying by $2D-i$ and taking imaginary parts gives

$$
\frac{(\log x)^2}{hx}\sum_{x<n\le x+h,\ 2\mid n}C_n
=e^a(2D\sin(a/D)-\cos(a/D))+O_\eta(1/L)
=-\kappa+O_\eta(1/L).
$$

The splitting rule at jumps of $D_n$ applies to this last formula.

## The first two local moments

In the same range of $x,h$,

$$
\frac1h\sum_{x<n\le x+h,\ 2\mid n}\mathfrak S(n)=1+o(1),\qquad
\frac1h\sum_{x<n\le x+h,\ 2\mid n}\mathfrak S(n)^2
=2\prod_{p>2}(1+(p-1)^{-3})+o(1)<2.5.
$$

Indeed expand the $k$th power, $k=1,2$, in squarefree odd divisors with multiplicative coefficients $b_k(p)=((p-1)/(p-2))^k-1=O(1/p)$ after factoring out $(2C_2^*)^k$. Count even multiples of $d$ by $h/(2d)+O(1)$. The accumulated error divided by $h$ is $O((\log x)^{O(1)}/h)$ from the Euler product through $2x$, and the main series converges absolutely. Its prime factors reduce to those displayed by multiplication. The product for the second moment is at most $\exp(\sum_{j\ge1}(2j)^{-3})\le e^{3/16}$. This also shows that the sum of $(\mathfrak S(n)-2)^2$ over the even targets is less than $0.5h$ for large $x$. The first moment and the phase mean give (1).

## A pointwise majorant without primes in progressions

We include an elementary bound

$$
R(n)\le (8+o(1)) B_n. \tag{4}
$$

Sieve $1\le m<n$ by the primes dividing $m(n-m)$. At a prime $p$ the number of forbidden residues is $\nu(p)=2-\mathbf 1_{p\mid n}$ and their density is $f_p=\nu(p)/p<1$. Write $\nu(d)$ and $f_d$ for their squarefree multiplicative extensions. Let $Z=\sqrt n/(\log n)^{20}$, $b(p)=f_p/(1-f_p)$, extended multiplicatively to squarefree numbers and zero otherwise, and $G=\sum_{d\le Z} b(d)$.

For squarefree $d\le Z$ choose real weights $\theta_d$ by
$\sum_{d\le Z,\ s\mid d}\theta_df_d=\mu(s)b(s)/G$ for squarefree $s\le Z$.
Möbius inversion gives $\theta_1=1$ and $|\theta_d|\le b(d)/f_d=\prod_{p\mid d}(1-f_p)^{-1}\ll(\log n)^2$ by Mertens' estimate. The square of $\sum_{d\mid m(n-m)}\theta_d$ majorizes survivors. By the Chinese remainder theorem the main term of its sum is

$$
n\sum_{d,e}\theta_d\theta_e f_{[d,e]}
=n\sum_s b(s)^{-1}\left(\sum_{s\mid d}\theta_df_d\right)^2=n/G,
$$

where the $s$ sum is over squarefree $s\le Z$ and $[d,e]$ is the least common multiple. The identity expands $1/f_{\gcd(d,e)}$ over common divisors. The counting error is
$O((\log n)^4(\sum_{d\le Z}\tau(d))^2)=O(Z^2(\log n)^6)$
because $\nu([d,e])\le\tau(d)\tau(e)$ for the divisor count $\tau$. Pairs using a prime at most $Z$ cost $O(Z)$ more.

To evaluate $G$ write $b$ as the Dirichlet convolution of $d\mapsto \tau(d)/d$ and $c$ with local polynomial $(1+b(p)T)(1-T/p)^2$. The nonconstant coefficients are $O(p^{-2})$ for $p\nmid n$, and $O(p^{-1})$ otherwise. Thus $\sum_d c(d)=1/\mathfrak S(n)$ by the Euler product, and $\sum_d |c(d)|(1+\log d)\ll(1+\log\log n)^{O(1)}$. For the latter expand the absolute product and its logarithmic moment, using $\sum_{p\mid n}1/p\ll 1+\log\log\log n$ and $\sum_{p\mid n}(\log p)/p\ll1+\log\log n$, obtained by splitting at $\log n$. Since $\sum_{m\le t}\tau(m)/m=\tfrac12(\log t)^2+O(1+\log t)$ by the harmonic sum estimate, we get

$$
G=\frac{(\log Z)^2}{2\mathfrak S(n)}
+O\left(\log n\,(1+\log\log n)^{O(1)}\right).
$$

Here $\log d\ge\log Z$ on the omitted tail controls its cost. Since $\mathfrak S(n)\ll 1+\log\log n$, the main term dominates uniformly. This proves (4).

## Counting negative signs

The weights $w_j=\operatorname{Im}((2D_n-i)z_n^j)$ have $w_0=-1$ and $w_j>0$ for $1\le j\le3D_n$, since the angle $j\arctan(1/D_n)-\arctan(1/(2D_n))$ then lies in $(0,\pi)$. The remaining terms have total magnitude at most $3D_n n(2/D_n)^{3D_n+1}=o(n/(\log n)^2)$. Hence $-C_n\le R(n)+o(B_n)$ uniformly.

Let $E$ consist of the even targets in $(x,x+h]$ with $-C_n>0.1B_n$ and put $t=|E|/h$. Equations (1) and (4) give

$$
\frac1h\sum_{n\in E}\mathfrak S(n)
\ge\frac{\kappa-0.1}{8-0.1}-o(1)>0.10,
$$

since $n/(\log n)^2$ is uniformly asymptotic to $x/(\log x)^2$ here. On the other hand, the centered second moment and Cauchy–Schwarz give an upper bound $2t+\sqrt{0.5t}$. For $t\le0.011$ this is less than $0.10$. Therefore $|E|>0.011h$, and every member has $R(n)>0.09 B_n$ for large $x$. Partitioning and rounding as above gives the asserted $H/100$ bound.
