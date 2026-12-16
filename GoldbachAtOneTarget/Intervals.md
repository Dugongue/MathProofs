# Goldbach sums on three short-interval scales under RH

**Theorem.** Assume the Riemann hypothesis for the Riemann zeta function. Put
$$
c=\frac{99999}{100000},\qquad H=c\log^2 X .
$$
For all sufficiently large real $X$, $\gg H$ even integers in $(X,X+H]$ have $\gg X/\log^2 X$ ordered representations as a sum of two odd primes. The implied constants are positive and absolute. Both summands may be required to exceed $10^{-8}X$.

The theorem is asymptotic. It gives no bound for the first admissible $X$ and uses no finite verification of Goldbach. It does not give a representation at a prescribed even target.

[Chirre and Hagen](https://doi.org/10.1007/s40993-026-00767-6) obtained an explicit all-range result for existence in intervals of length $123\log^2 X$ under RH. The preprint by [Vynohradov, version 2](https://hexagonmath.org/2611.00885v2) gives a relative-interval reflection argument with a logarithmic weight and reports an existence result with coefficient one above a small explicit starting point. We use the reflection and logarithmic weighting ideas. We do not invoke either existence result or their finite calculations. The additional step is a compatibility test for the counts on a short interval, its two halves in logarithmic coordinates, and a concatenation of eight such intervals.

## 1. An asymptotic variance bound

Let $\theta(y)=\sum_{p\le y}\log p$ and $\psi(y)=\sum_{m\le y}\Lambda(m)$, where $\Lambda$ is the von Mangoldt function. For $s>0$ write $\delta_s=e^s-1$ and
$$
F_s(t)=\frac{\theta(e^sXt)-\theta(Xt)}{\delta_s Xt}.
$$
Fix $0<\alpha<\beta<\infty$. Whenever $s\sim b\log^2 X/X$ for a fixed $b>0$, we claim
$$
\int_\alpha^\beta F_s(t)\,dt=\beta-\alpha+o(1),\qquad
\int_\alpha^\beta(F_s(t)-1)^2\,dt\le\frac1b+o(1). \tag{1}
$$
The first statement also holds for $\psi$ in place of $\theta$. Indeed an interior summand of weight $w$ contributes $ws/(\delta_s X)$ by integration over $[e^{-s}m/X,m/X)$. The endpoint strips contain $O(1+sX)$ integers of weight $O(\log X)$, negligible after division by $X$. Apply the prime number theorem. For the second statement it suffices to use $\psi$, since its normalized increments are at least those for $\theta$, both nonnegative, and their integrated first moments agree up to $o(1)$.

We give the constant in the variance estimate in detail. Write $\rho=1/2+i\gamma$ for the nontrivial zeros under RH, counting both signs and multiplicities. We use the classical explicit formula for $\psi$ as in [Chirre and Hagen, equation (3.2)](https://link.springer.com/article/10.1007/s40993-026-00767-6#Sec3), and the Riemann–von Mangoldt formula with Littlewood's RH estimate $S(T)=o(\log T)$, as recorded by [Carneiro, Chandee and Milinovich, §1](https://arxiv.org/pdf/1309.1526#page=1). In particular for any fixed $u<v$,
$$
\#\{\gamma:T+u<\gamma\le T+v\}
=\frac{v-u}{2\pi}\log |T|+o(\log |T|)\qquad(|T|\to\infty).
$$
Endpoint conventions make no difference to this asymptotic, by bracketing with slightly larger and smaller intervals. Unit intervals have counts $O(\log(3+|T|))$.

For $y=Xt$, the centered $\psi$ increment equals, almost everywhere,
$$
-\sqrt y\sum_\gamma a_s(\gamma)y^{i\gamma}+O(1),\qquad
a_s(v)=\int_0^s e^{(1/2+iv)u}\,du ,
$$
with the symmetric limit of the zero sum. The $O(1)$ term from the trivial zeros is negligible in normalized $L^2$ because $\delta_s X\to\infty$. With $v=\log t$, the squared integral of the normalized zero term is
$$
\frac1{X\delta_s^2}\int_{\log\alpha}^{\log\beta}
\left|\sum_\gamma a_s(\gamma) X^{i\gamma}e^{i\gamma v}\right|^2\,dv . \tag{2}
$$

Fix $R>0$ and put $B=\max(|\log\alpha|,|\log\beta|)$. Majorize the interval indicator by $e^{B^2/R^2}e^{-v^2/R^2}$. The Fourier transform of the Gaussian with phase $e^{-iuv}$ is $K_R(u)=\sqrt\pi R e^{-R^2u^2/4}$, nonnegative and of integral $2\pi$. Expanding a finite symmetric sum and using $2|zw|\le |z|^2+|w|^2$, the integral in (2) before the prefactor is bounded by
$$
e^{B^2/R^2}\sum_\gamma |a_s(\gamma)|^2
             \sum_{\gamma'}K_R(\gamma-\gamma').
$$
This passes to the limit by Fatou's lemma. For fixed $R$ the inner sum is $(1+o(1))\log|\gamma|$ as $|\gamma|\to\infty$. Indeed, on bounded differences use the fixed-interval zero counts and upper and lower step functions. The remaining unit intervals are dominated after division by $\log(3+|\gamma|)$ by a Gaussian tail times $O_R(1+\log(3+|j|))$ at integer distance $j$, by the unit-interval bound.

For clarity the coefficient asymptotic is
$$
\sum_\gamma |a_s(\gamma)|^2\log(3+|\gamma|)
\sim s\log^2(1/s). \tag{3}
$$
On writing $u=s\gamma$, the measures
$$
\frac{s}{\log^2(1/s)}\sum_\gamma\log(3+|\gamma|)\,\delta_{s\gamma}^{\rm Dirac}
$$
converge on compact intervals to $du/(2\pi)$. Away from zero this follows from the zero-counting formula, and the mass in $|u|\le\eta$ for fixed $0<\eta<1$ is $O(\eta)+o(1)$ by the unit-interval bound. Also $a_s(u/s)/s$ converges locally uniformly to $\int_0^1 e^{iut}\,dt$ and is $O(\min(1,1/|u|))$. On $A\le |u|\le 2A$, $A\ge1$, its squared integral against these measures is $O((1+\log(2A))^2/A)$ uniformly for small $s$. This follows by counting ordinates through $2A/s$. The dyadic tails therefore vanish uniformly. Plancherel gives limiting squared integral one, proving (3).

Bounded ordinates cost $O_R(s^2)$ in the Gaussian estimate. Since $s\sim\delta_s$ and $\log(1/s)\sim\log X$, (2) has limsup at most $e^{B^2/R^2}/b$. Take $R\to\infty$ **after** taking the limsup in $X$. This proves (1).

## 2. Near equality would force incompatible counts

Set
$$
\varepsilon=10^{-8},\qquad I=[\varepsilon,1-\varepsilon],\qquad
m=|I|,\qquad h=\log(1+H/X).
$$
All integrals and norms in this section are on $I$ with ordinary Lebesgue measure. We prove
$$
\int_I F_h(t)F_h(1-t)\,dt>10^{-7} \tag{4}
$$
for all sufficiently large $X$. Suppose instead that along a sequence tending to infinity the left side is at most $10^{-7}$. Write $F=F_h$ and $d(u)=\operatorname{dist}(u,\{0,2\})$. For $u,v\ge0$,
$$
d(u)^2+d(v)^2\le (u+v-2)^2+2uv.
$$
If $u,v\le1$, the difference of right and left sides is $4(1-u)(1-v)$. If $u\ge1$, bound the left side by $(u-2)^2+v^2$, leaving $4v(u-1)\ge0$. The other case follows by symmetry. Apply this to $F(t),F(1-t)$, use reflection invariance, and expand the square. By both parts of (1),
$$
\int_I d(F)^2
\le \int_I(F-1)^2-m+2\int_I F(t)F(1-t)\,dt+o(1)
\le 1/c-m+2\cdot10^{-7}+o(1).
$$
Since $1/c-m+2\cdot10^{-7}<1/300^2$, it follows that $\|d(F)\|_2<1/300$ eventually.

For $0\le k\le15$ define
$$
a_k(t)=F_{h/2}(e^{kh/2}t),
$$
with the real exponential. For $0\le k\le14$ let
$$
u_k=(a_k+a_{k+1})/2,\qquad d_k=d(u_k).
$$
The adjacent intervals concatenate exactly. In particular
$$
F_h(e^{kh/2}t)=\frac{a_k+e^{h/2}a_{k+1}}{1+e^{h/2}}.
$$
The difference from $u_k$ is $o(1)$ in $L^2$ by (1) on a slightly larger fixed interval. A change of variable in the translated norm of $d(F)$ only adds $o(1)$ to the squared bound. Indeed the endpoint strips have length $O(h)$ and $F_s\ll\log X$ on the enlarged interval for all three scales by counting integers. Hence
$$
\|d_k\|_2\le1/300+o(1).
$$
Similarly $\bar u=(u_0+u_2+\cdots+u_{14})/8$ differs from $F_{8h}$ by $o(1)$ in $L^2$. The exact coefficients of the sixteen half increments are proportional to $e^{kh/2}$ and differ from $1/16$ by $O(h)$. Thus $\|\bar u-1\|_2\le1/\sqrt{8c}+o(1)$.

Let $E$ be the set where every $u_k>1$. There $|2-\bar u|\le\sum_{j=0}^7 d_{2j}/8$. Hence
$$
|E|^{1/2}\le\|\bar u-1\|_2+\tfrac18\sum_{j=0}^7\|d_{2j}\|_2
\le 1/\sqrt{8c}+1/300+o(1)<9/25
$$
eventually. On all of $I$ define
$$
b_k=\min(1,\operatorname{dist}(a_k,\{0,4\})).
$$
If $u_k\le1$, nonnegativity gives $b_k\le a_k\le2d_k$. If $u_k>1$, invariance under reflection about 2 and the Lipschitz bound for distance give
$$
b_k\le b_{k+1}+|a_k-(4-a_{k+1})|=b_{k+1}+2d_k.
$$
Starting at index zero, stop at the first $u_k\le1$ or use $b_0\le1$ on $E$. Thus
$$
\int_I b_0\le |E|+2\sum_{k=0}^{14}\int_I d_k
\le (9/25)^2+30/300+o(1)< 6/25
$$
eventually. But $4a-a^2\le4\min(1,\operatorname{dist}(a,\{0,4\}))$ for $a\ge0$, by the quadratic's maximum and its linear bounds at 0 and 4. Applying (1) to $a_0=F_{h/2}$ gives
$$
4\int_I b_0\ge 4\int_I a_0-\int_I a_0^2
\ge 3m-2/c+o(1)>24/25.
$$
This contradiction proves (4). The overlapping windows at odd indices are essential in the propagation step, even though only the even indices enter $\bar u$.

## 3. Converting overlap into many different sums

A pair $p,q$ contributing at $t$ in (4) satisfies
$$
Xt<p\le(X+H)t,\qquad X(1-t)<q\le(X+H)(1-t).
$$
Thus $X<p+q\le X+H$, with both primes exceeding $\varepsilon X$. Each ordered pair occurs on a set of measure at most $H/X$, using just the first interval, and its integrand is $O_\varepsilon(\log^2 X/H^2)$. Consequently
$$
\sum_{X<n\le X+H} R(n)\gg XH/\log^2 X, \tag{5}
$$
where $R$ counts ordered representations with both primes exceeding $\varepsilon X$. All these sums are even for large $X$.

Here are details that preclude concentration on a small set of targets. Put $g(n)=\prod_{p\mid n,\ p>2}(p-1)/(p-2)$. The elementary upper sieve gives
$$
R(n)\ll \frac{X}{\log^2 X}g(n).
$$
For odd $n$ the count is zero. For even $n$ sieve $1\le j\le 2X$ against the forbidden residues $0,n$ at primes $p<X^{1/200}$. Their proportion is $f_p=1/p$ when $p\mid n$ and $2/p$ otherwise. For squarefree products of these primes extend $f_p$ and $g_p'=f_p/(1-f_p)$ multiplicatively. Write $D=X^{1/10}$ and $J=\sum_{d\le D}g_d'$ on these products. Choose weights by inversion over multiples,
$$
\sum_{k\mid d,\ d\le D}\lambda_d f_d=\mu(k)g_k'/J.
$$
Then $\lambda_1=1$, $|\lambda_d|\le1/f_d\le d$. Majorize survival by the square of the sum of $\lambda_d$ over indices whose prime factors all hit forbidden residues. Counting by the Chinese remainder theorem gives $2X/J+O(D^6)$, since the quadratic form $\sum_{d,e}\lambda_d\lambda_e f_{[d,e]}=1/J$ follows from $1/f_{(d,e)}=\sum_{k\mid(d,e)}1/g_k'$ and the rounding cost before weighting is at most $de$ per pair. Under the unrestricted normalized $g_d'$ weights the mean log product is $\sum f_p\log p\le(\log X)/100+O(1)$ by Mertens' estimates. Markov retains at least half the mass in $J$. Hence $1/J\le2\prod(1-f_p)\ll g(n)/\log^2 X$ by Mertens and the local factors, proving the bound.

Also $\sum_{X<n\le X+H}g(n)^2\ll H$. The primes above $H$ dividing one $n$ have reciprocal sum $O(\log X/(H\log H))$, by counting them. For those up to $H$, expand over squarefree odd divisors with coefficients multiplicative from $b_p=((p-1)/(p-2))^2-1=O(1/p)$. Counting multiples gives the upper bound
$$
H\prod_{2<p\le H}(1+b_p/p)+\prod_{2<p\le H}(1+b_p)\ll H,
$$
since the latter product is a fixed power of $\log H$ at most. By (5), targets with $R(n)$ above a sufficiently small fixed multiple of $X/\log^2 X$ carry $\gg XH/\log^2 X$ representations. The second moment bound and Cauchy–Schwarz show there are $\gg H$ such targets, proving the theorem.

The result still allows isolated exceptions and even a positive fraction of exceptions in an interval. The variance input depends on RH. The argument neither establishes RH nor settles binary Goldbach.
