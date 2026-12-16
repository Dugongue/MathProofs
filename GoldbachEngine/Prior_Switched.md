# Replacing a signed sum by a count of composite pairs

The second correlation in [Two Liouville sums](Prior_Signed.md) can be removed at the cost of a lower bound on an unsigned count. Both summands in that count are composite. Less than half of its typical main term suffices.

Use the interval and notation of [the signed argument](Prior_Signed.md), so $X/2<n\le X$ is even, $L=\log X$, $I=[X/8,5X/8]$, $H=|I\cap(n-I)|$, $M=\mathfrak S(n)H/L^2$, and $R$ counts ordered prime pairs in $I$ summing to $n$. Use its second row $a=0.095$, $b=0.35$, $\theta=0.499$, the same $A(n)$ with a sufficiently fine fixed mesh, and its integral $J$. Thus $W(m)$ selects
$$
m=uvw,\qquad X^a\le u\le X^b<v<w,\qquad u,v,w\text{ prime}.
$$
Put $t=0.15$. Let $N(n)$ count $j+m=n$ with $j,m\in I$, $W(m)=1$ and $j$ a product of **two, three or four** primes, each at least $X^t$, counted with multiplicity.

**Pointwise inequality.** At every sufficiently large even target,
$$
R\ge 0.0004 M-\tfrac12 A(n)+\tfrac12\big(N(n)-1.35 JM\big). \tag{1}
$$
**Typical size.** For each fixed $D>0$, apart from $O_D(X/L^D)$ even targets,
$$
N(n)=(C+o(1))JM,\qquad C>2.71. \tag{2}
$$
In particular $A(n)\le0$ and $N(n)\ge 1.35 JM$ suffice. More generally the tests trade off linearly. The proof gives neither a pointwise lower bound of the required size on $N(n)$ nor cancellation of the original $B(n)$.

## The pointwise step

Keep the first side of the signed proof through its equation (4). Thus with $U$ counting the same pairs as $N$ except that $j$ is prime, and $V$ as there,
$$
R\ge (V-o(1)-o_{\rm mesh}(1))M-\tfrac12 A(n)-\tfrac12 U .
$$
In switching, sieve all $j=n-m$ with $W(m)=1$ by primes below $X^t$ not dividing $n$. Every pair counted in $U$ or $N$ survives and the two sets are disjoint. Apply the [linear sieve, Matomäki, Lemma 2](https://users.utu.fi/ksmato/wp-content/uploads/sites/1432/2025/04/Goldbach_k2pl2p1.pdf#page=3) with level $X^\theta$. The ordinary distribution estimate of [Section 3](Prior_Signed.md) applies at this level too. Its convolution estimate needs a fixed gap below $1/2$, and the exponent for removing ties is $\theta+(1-a)/2=0.9515<1$. The base mass is $(J+o(1))H/L$, with the full weight one. The same survival product and $3<\theta/t<5$ give
$$
U+N\le (G+o(1))JM,\qquad
G=\frac2\theta\left(1+\int_2^{\theta/t-1}\frac{\log(v-1)}v\,dv\right).
$$
The [rational bounds](Prior_Tests.md) give $V-(G-1.35)J/2>0.000649$. This allows the mesh to be fixed before taking $X$ large, proving (1).

## The composite mass

Write $C=C_2+C_3+C_4$, where
$$
C_k=\frac1{k!}\int_{\substack{x_i\ge t\ (1\le i<k)\\ x_k=1-\sum_{i<k}x_i\ge t}}
\frac{dx_1\cdots dx_{k-1}}{x_1\cdots x_k}.
$$
In particular $C_2=\log((1-t)/t)$ and
$$
C_3=\frac13\int_t^{1-2t}\frac{\log((1-t-s)/t)}{s(1-s)}\,ds,\qquad
C_4\ge \frac{256(1-4t)^3}{24\cdot6}
$$
by the arithmetic-geometric mean inequality. The code encloses the logarithms using the series for twice the inverse hyperbolic tangent with a geometric tail. It uses upper sums as in the signed calculation for $J$ and the subtracted integral in $V$, and upper numerator and lower denominator bounds for the integral in $G$. For $C_3$ on $[s,s+\Delta]$ it uses the right endpoint in the logarithm and the upper bound $(s+\Delta)(1-s)$ on the denominator factor $s(1-s)$. This gives $C>2.715$.

## Almost all targets by bilinear sums

Use ordered lists of primes with weights $1/k!$ for each $k$ in the composite mass. For $W$ keep $u$ in the indicated range and allow $v,w>X^b$ in either order with weight $1/2$. The repeated factors on either side affect the convolution by $O(X^{1-a})$ uniformly, by summing $X/p^2$ over $p\ge X^a$ and using bounded multiplicities.

Denote the two resulting sequences on $I$ by $P_1,P_2$, in the order $j,m$. For $e(x)=\exp(2\pi i x)$ write $S_i(\alpha)=\sum_l P_i(l)e(\alpha l)$. Each sequence has a continuous-variable approximation $g_i$ supported on $I$. For each list, keep all primes except the last fixed, write $d$ for their product, and on $x\in I$ include its list weight times
$$
\frac{\mathbf1_{x/d\ {\rm in\ the\ last\ factor\ range}}}{d\log(x/d)},
$$
understood as zero outside the range. Sum over the fixed primes and list types. The supremum and total variation of each $g_i$ are $O(1/L)$ by the bounded reciprocal mass of primes in $[X^a,X]$. Uniformly on $I$,
$$
g_1(x)=(C+o(1))/L,\qquad g_2(x)=(J+o(1))/L.
$$
Indeed the reciprocal prime sums in logarithmic coordinates converge to $ds/s$ by Mertens' theorem. The denominator after scaling by $L$ is bounded away from zero on the allowed region, and its argument $\log x/L$ differs from one by $O(1/L)$. The boundary hyperplanes have zero volume, so upper and lower step approximations yield the stated integrals.

Let $Z=L^B$ for a sufficiently large fixed $B$ depending on $D$. Use the disjoint arcs $|\alpha-h/q|\le 2Z/X$ modulo one with $q\le Z$ and $(h,q)=1$. On each such arc, for any fixed $T$,
$$
S_i(h/q+\beta)=\frac{\mu(q)}{\varphi(q)}\widehat g_i(\beta)+O_{T,B}(X/L^T),
\qquad \widehat g_i(\beta)=\int_{\mathbb R}g_i(x)e(\beta x)\,dx .
$$
Indeed all fixed factors are units modulo $q$. Apply [Siegel–Walfisz](https://terrytao.wordpress.com/2014/12/09/254a-notes-2-complex-analytic-multiplicative-number-theory/) to the last prime, whose scale $X/d$ is at least $X^a$. Partial summation costs $O(1+X|\beta|)$ and summing over classes costs at most $Z$, both absorbed by increasing the initial saving. Summing over the fixed factors costs bounded reciprocal mass. The reduced additive phases sum to $\mu(q)$.

For completeness, both $S_i$ are $O(XL^3/\sqrt Z)$ off these arcs. Approximate $\alpha$ by reduced $h/q$ with $q\le X/Z$ and error at most $2Z/(qX)$ and at most $1/q^2$ by Dirichlet's theorem. Then $q>Z$. Split $d$ and the last prime $p$ into dyadic intervals of scales $U,V$ with $UV\asymp X$ and both $\gg X^a$. Each sum has bounded coefficients separately in $d,p$, with the additional condition $dp\in I$. Cauchy–Schwarz in $d$, expansion and summation over its resulting interval give a squared bound
$$
\ll UV\left(U+\sum_{1\le l\le 2V}\min(U,\|\alpha l\|^{-1})\right)
\ll UV\big(U+(1+V/q)(U+q\log q)\big).
$$
Here $\|\cdot\|$ denotes distance to the nearest integer. In each block of $\lfloor q/2\rfloor$ consecutive differences the residues are separated by at least $1/(2q)$, giving the second inequality. Summing over the boxes proves the claim. Parseval, using $\sum_l P_2(l)^2\ll X$, bounds the sum of squares of the minor arc contributions by $O(X^3L^6/Z)$. These contributions are $O(X/L^3)$ outside $O_D(X/L^D)$ targets by taking $B>D+13$.

On the arcs the replacement errors cost $o(X/L^3)$ for $T>3B+5$ since their total measure is $O(Z^3/X)$. Fourier inversion replaces the integral of $\widehat g_1(\beta)\widehat g_2(\beta)e(-n\beta)$ by $(g_1*g_2)(n)$ at cost $O(X/(ZL^2))$ per integral, using $|\widehat g_i(\beta)|\ll \min(X,1/|\beta|)/L$. The total multiplier is
$$
\sum_{q\le Z}\frac{\mu^2(q)c_q(n)}{\varphi(q)^2},
\qquad c_q(n)=\sum_{h\bmod q}^{*}e(-nh/q).
$$
For squarefree $q$, $|c_q(n)|\le(q,n)$ by the prime factors of the Ramanujan sum. Since $\sum_{n\le X}(q,n)\le X\tau(q)$, the mean absolute tail beyond $Z$ is $O(Z^{-1/2})$ by the divisor bound. Increasing $B$ again, the tail is $O(1/L)$ off $O_D(X/L^D)$ targets. Below $Z$ the absolute multiplier sum is at most $\sum_{q\le Z}1/\varphi(q)\ll\log(2Z)$, harmless for the Fourier truncation error. Multiplication of the full Euler factors gives $\mathfrak S(n)$ for even $n$. Finally $(g_1*g_2)(n)=(CJ+o(1))H/L^2$, proving (2).

## Scope of the switch

The signed upper sieve and (1) use different information. A pair counted by $N$ with three factors in $j$ contributes even though $\lambda(j)=-1$, the same sign as a prime. The new test credits that pair directly. One cannot apply a fixed-shift result to supply the missing uniform estimate. For example [Hughes, Theorem 12](https://arxiv.org/pdf/2612.15815#page=5) considers a fixed shift and a multiplier drawn from prescribed prime bands. Here the shift is the target itself and all factors of both summands exceed a fixed power of $X$ up to endpoint conventions. The bilinear argument above permits isolated exceptional targets.
