# The signed deficit in short intervals

Here we combine the [divisor identity](Sieve.md), the short exponential sum estimate used for [fixed pools](Pool.md), and the [three-scale argument](Intervals.md). The first result is unconditional. The second assumes RH. Both locate the remaining difficulty in the signed sum over composites.

## 1. An unconditional local mean square

Use the notation $C_D,U_D,R_{\log},\mathcal M$ of the divisor identity. Fix $0<\eta,\delta<1/2$, $C>0$, $1/3<\theta<1$, $L=\log X$ and $H=\lfloor X^\theta\rfloor$. For each even $n\in[X-H,X+H]$ take the supremum over
$$
I\subset[\eta X,(1-\eta)X],\quad
q\le L^C,\quad b\bmod q,\quad(b(n-b),q)=1,\qquad
\sqrt n(\log n)^B\le D\le n^{1-\delta}.
$$
For any $A>0$, taking $B$ sufficiently large gives
$$
\sum_{n\ {\rm even},\ |n-X|\le H}
\sup_{I,q,b,D}|C_D(n;I,q,b)|^2
\ll_A H X^2L^{-A}. \tag{1}
$$
Changing the implicit constant to depend on the fixed parameters is understood. This form allows a different interval, progression and cutoff at every target. The exponent $1/3$ here comes from a convenient short Fourier estimate. For context, the classical short-interval literature includes stronger length ranges for other formulations of averaged Goldbach, as discussed in [Bazzanella and Languasco](https://iris.polito.it/retrieve/e384c42d-e027-d4b2-e053-9f05fe0a1d67/B-L.pdf#page=2).

**Proof.** Replace $X$ by an integer center in the shift parameter only, enlarging its range by two if necessary. We retain the symbol $X$ for this integer in the argument. First fix $I,q,b$. Split the first primes into a bounded number of pieces according to $m=X-p\in[Y,2Y)$ for dyadic $Y\asymp_\eta X$. The logarithmic weights in $R_{\log}$ concern the second prime. Replacing them with $\Lambda(n-p)$ introduces an error $O(\sqrt X L^2)$ at each $n$ from higher prime powers. On each piece use the model $\Lambda^\sharp$ with $R=\exp((\log Y)^{1/10})$.

The block argument preceding the model second moment in the fixed-pool proof applies to the indicator of these $m$ without any coprimality condition. Discard the $O(H)$ labels at the left edge of $[Y,2Y)$ to keep the expanded left endpoints inside $[Y,2Y]$, at a cost $O(HL)$ per target. Use blocks of length $H+2$. The short Fourier theorem applies since $\theta$ lies strictly between $1/3$ and $1$. The $\ell^2$ norm in $n$ of the error in replacing $\Lambda$ by $\Lambda^\sharp$ is therefore
$$
\ll_F \sqrt H X L^{-F}
$$
for every fixed $F$. Here we retain all shifts. Neither $W$ nor any thinning of the targets is required.

We evaluate the model on each prime interval $J$ of the partition at each admissible $n$. Sieve the primes $p\in J$ in the class $b\bmod q$ against $\ell\mid n-p$ for primes $\ell<R$ not dividing $nq$. Primes dividing $q$ are excluded from $n-p$ by admissibility, and a prime $\ell<R$ dividing $n$ could divide $n-p$ only if it were $p$, impossible in this range. The main density at each remaining prime is $1/(\ell-1)$ by the Chinese remainder theorem. Use the [fundamental lemma of the sieve](https://terrytao.wordpress.com/2015/01/21/254a-notes-4-some-sieve-theory/) at level $X^{1/3}$ with the prime discrepancies bounded by (6) of the divisor note at moduli $qd$. The sieve has dimension at most one by Mertens' theorem and the parameter is $\asymp L^{9/10}$. Normalizing by the factor in $\Lambda^\sharp$ loses only $O(\log R)$. Thus the model contributes
$$
\frac1{\varphi(q)}\int_J\frac{dt}{\log t}
\prod_{\ell<R}\frac{\ell}{\ell-1}
\prod_{\substack{\ell<R\\\ell\nmid nq}}\left(1-\frac1{\ell-1}\right)
+O_F(XL^{-F}).
$$
The product equals $\mathfrak S(nq)$ up to relative error $O(L/R)$, by bounding the tail at primes dividing $nq$ separately. This proves the local mean square for $R_{\log}-\mathcal M$ for fixed $I,q,b$ on admissible targets.

For uniformity take endpoints on a mesh of spacing at most $X/L^P$ with $O(L^P)$ points, including the two boundary points. Moving to the mesh changes $R_{\log}$ and $\mathcal M$ by $O((1+X/L^P)L^2)$ by trivial counting and the Euler product. Choose $P$ sufficiently large in terms of $A$ and sum the fixed-choice squared bounds over $O(L^{2P+2C})$ choices, choosing $F$ last. Finally (1) of the divisor note approximates $C_D$ by that same difference for every $D$ simultaneously, with any prescribed saving on increasing $B$. Its interval and modulus hypotheses hold with $\eta/2$ and $C+1$. This gives (1).

## 2. A conditional result on a much smaller scale

Assume RH and put $h=(99999/100000)\log^2 X$, $\varepsilon=10^{-8}$. There is an absolute $\xi>0$ such that for $\gg h$ even $n\in(X,X+h]$, with $q=1$ and $I=[\varepsilon n/2,(1-\varepsilon/2)n]$, one has
$$
C_D(n;I,1,0)\ge -(1-\xi)\mathcal M \tag{2}
$$
simultaneously at all the cutoffs above, for fixed $\delta$ and sufficiently large $B$.

Indeed by the three-scale result there are $\gg h$ targets with $\gg X/\log^2 X$ representations with both primes above $\varepsilon X$. All those first primes lie in $I$ for large $X$. By the singular series second moment proved there, after discarding at most half these targets we may impose $\mathfrak S(n)\ll1$ with an absolute constant. Thus $R_{\log}\gg X/\log X$ and $\mathcal M\ll X/\log X$ on the retained targets. The divisor identity proves (2).

## 3. What is still required

A failure at one integer would force $C_D=-\mathcal M+O_A(n/\log^A n)$ throughout the range of admissible data for that integer, with $B$ chosen accordingly. Even one such term is smaller than the allowance in (1) for any fixed $A$ and large $X$. Equation (2) also leaves the possibility of an isolated failure. A proof that at least one of the admissible tests at **each** even integer has a deficit strictly smaller than the main term by more than the error is missing.
