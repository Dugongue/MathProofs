# A distribution law for finite products of least common multiples

Let $L_n=\operatorname{lcm}(1,\ldots,n)$ and let $N\ge3$ be an integer. Write $T=\log N$, $C=1/8$. For $0<c<C$ form the positive integer
$$
P_N(c)=\prod_{n=2}^{N^2}\left(\frac{L_n}{L_{n-1}}\right)^{
\left\lfloor\frac{N^2}{\sqrt{2\pi cT}}\exp\left(-\frac{\log^2(n/N)}{2cT}\right)\right\rfloor},
\qquad
E_N(c)=N^{-2}\log P_N(c)-N^{1+c/2}.
$$

**Theorem.** For $0<\theta<1$ put
$$
c_\theta=\sup_{\rho=\beta+i\gamma}
\frac{2(\beta-\theta)_+}{\gamma^2-\beta^2},
$$
where $\rho$ runs over nontrivial zeta zeros. For either sign and every interval $I\subset(0,C)$,
$$
\lim_{N\to\infty}\big|\{c\in I: \ \pm E_N(c)>N^\theta\}\big|
=\tfrac12\,|I\cap(0,c_\theta)|.
\tag{1}
$$
Bars denote length. The limit holds along **every** sequence of integers tending to infinity. It still holds with length on the left replaced by $C$ times the fraction of a list of only $\lceil(\log\log N)^2\rceil$ rational parameters. Such lists can be fixed independently of primes, zeros, $\theta$, $I$ and the sign.

In particular the Riemann hypothesis is equivalent to the following one-sided assertion. Along some unbounded sequence of integers $N$, all but a vanishing fraction of the prescribed parameters satisfy
$$
\log P_N(c)\le N^{3+c/2}+N^{5/2}.
\tag{2}
$$
If any zero is off the line, then in every sufficiently small fixed interval $(0,b)$ exactly half the parameters there violate (2) asymptotically. More generally the supremum of the real parts of the zeros is the infimum of the exponents $\theta$ for which the positive-sign limit over $(0,C)$ vanishes.

The argument uses the classical Gaussian Mellin kernel from the method of Lagarias, Montgomery and Odlyzko, [A bound for the least prime ideal in the Chebotarev density theorem](https://doi.org/10.1007/BF01390234), Inventiones Mathematicae 54 (1979), 271–296. The parameter varied here is the variance at a single arithmetic scale. The theorem supplies a criterion and a distribution law. It does not establish (2) on the required fraction of parameters.

## A finite arithmetic formula

All nontrivial zeros have $|\gamma|>1$. For completeness use symmetry to take $\beta\ge1/2$. Euler–Maclaurin with the periodic second Bernoulli polynomial gives
$$
\left|\zeta(s)-\frac1{s-1}-\frac12\right|
\le \frac{|s|}{12}\left(1+\frac{|s+1|}{\beta+1}\right).
$$
For $|\gamma|\le1$, the right side is below $1/3$, while $|s+1|/(2|s-1|)>1/2$. In particular the denominators defining $c_\theta$ are positive.

On any fixed closed subinterval of $(0,C]$, uniformly as $N$ grows,
$$
E_N(c)=-\sum_\rho N^{\rho+c\rho^2/2}+O(\log N)
\tag{3}
$$
with zeros counted with multiplicity. Indeed $\log(L_n/L_{n-1})=\Lambda(n)$, and removing the floors costs at most $N^{-2}\sum_{n\le N^2}\log n\le2\log N$. For $n>N^2$, put $v=\log(n/N)\ge T$. Then $v^2/(2cT)\ge4v$, so extending the sum costs $O(N^4\sum_{n>N^2}n^{-4}\log n)=o(1)$.

Gaussian inversion writes the resulting full sum as
$$
\frac1{2\pi i}\int_{2-i\infty}^{2+i\infty}
-\frac{\zeta'}{\zeta}(s)\,N^{s+cs^2/2}\,ds .
$$
Move to $\Re s=-1$. The pole at one gives $N^{1+c/2}$ and the zeros give the negative sum. The functional equation bounds the logarithmic derivative on the new line by $O(\log(2+|\Im s|))$, so that integral is $O(N^{-1+c/2})$. To justify the move one may take heights in each $[j,j+1]$ at distance $\gg1/\log j$ from all zero ordinates, by the classical local zero count. On these horizontals the standard partial fraction expansion over nearby zeros bounds the logarithmic derivative by $O(\log^2 j)$, absorbed by the Gaussian. These are the usual unconditional explicit-formula estimates, as in H. Davenport, *Multiplicative Number Theory*, third edition, Chapters 15–17.

## The winning pair and its phase

For each distinct zero in the upper half-plane put
$$
b_\rho(c)=\beta-\tfrac c2(\gamma^2-\beta^2),
\qquad \omega_\rho(c)=\gamma(1+c\beta).
$$
Its contribution together with its conjugate is
$-2m_\rho N^{b_\rho(c)}\cos(T\omega_\rho(c))$, where $m_\rho$ is its multiplicity. The maximum of $b_\rho(c)$ exceeds $\theta$ exactly when $0<c<c_\theta$.

Restrict first to a compact interval bounded away from zero. Only finitely many lines $b_\rho$ can maximize there, since they tend uniformly to minus infinity with $\gamma$. Distinct upper-half-plane zeros give distinct lines. Remove arbitrarily short neighborhoods of their crossings and of the threshold $c_\theta$. On each remaining closed piece a single pair wins by a uniform positive gap, and its rate stays a positive distance from $\theta$. The omitted tail in (3) is uniformly negligible compared with the winning power, by summability of $\sum_\rho \exp(-d\gamma^2)$ for every $d>0$ and the uniform gap. This comparison concerns the zero sum alone, with the $O(\log N)$ separately negligible at the threshold $N^\theta$.

Where the winning rate is below $\theta$ neither sign can exceed the threshold for large $N$. Where it is above, only the sign of the cosine matters outside an arbitrarily small fixed neighborhood of its zeros in phase. Since the slope of $T\omega_\rho(c)$ is $T\beta\gamma\to\infty$, the phase modulo $2\pi$ is asymptotically uniform on each piece. Each sign therefore wins half the length. Shrinking the removed neighborhoods, including one at the origin, proves (1).

## Short deterministic lists

Here is a selection rule using only $N$. Let $M=\lceil(\log T)^2\rceil$. On the grid of $K=\lceil T^5\rceil$ midpoints of equal cells in $(0,C)$ choose a list of $M$ points, allowing repetitions. Use the lexicographically first list minimizing the largest discrepancy
$$
\left|\frac1M\sum_{c\ {\rm in\ list}}{\bf1}_{c\le b} e^{i\lambda c}
-\frac1C\int_0^b e^{i\lambda c}\,dc\right|
$$
over $b=jC/K$ for $0\le j\le K$ and $\lambda=k/T$ for integers $|k|\le\lceil T^3\rceil$. The list exists by finiteness. This specifies the points mathematically and makes no efficiency assertion about finding them.

This maximum is $o(1)$. Indeed for independent uniform grid draws the expectation of the empirical mean differs from the integral average by $O((1+T^2)/K)$ by the midpoint estimate. Hoeffding's inequality for real and imaginary parts and a union bound over $O(T^8)$ tests give a list with additional error $O(\sqrt{\log T/M})$. The minimizing list does at least as well. Moving a cutoff to the nearest grid boundary having the same included midpoints and rounding a frequency to the nearest mesh point costs $O(1/K+1/T)$ for $|\lambda|\le T^2$. Consequently the lists have asymptotically uniform counts on every fixed interval and reproduce its normalized exponential integrals uniformly in that frequency range.

For each fixed winning pair and every fixed nonzero integer $h$, the frequency $hT\beta\gamma$ eventually lies in this range. The integral of the exponential over any fixed interval tends to zero. The constant phase $hT\gamma$ has modulus-one multiplier, so the same conclusion holds for the empirical Fourier coefficients of the phase on that interval. Weyl's criterion now gives precisely the phase uniformity used above. The deleted intervals have asymptotically their true relative lengths by the zero-frequency test. This proves the finite-list version, counting repetitions.

Finally $c_{1/2}=0$ exactly under the Riemann hypothesis by the functional equation. Applying (1) to the whole interval proves the criterion.

## Recovering zeros from the limiting fractions

Let $p(\theta)$ be the asymptotic fraction of positive violations among the listed parameters at threshold $N^\theta$. By (1),
$$
f(\theta)=2C p(\theta)=\min(C,c_\theta).
$$
Every open linear segment with $0<f<C$ and slope $s<0$ gives an actual conjugate pair, with coordinates
$$
\beta=\theta-f(\theta)/s,\qquad
|\gamma|=\sqrt{\beta^2-2/s}.
$$
Indeed on compact intervals where $f$ is positive and unsaturated only finitely many ordinates can realize the maximum. The graph is locally the upper envelope of the lines $2(\beta-\theta)/(\gamma^2-\beta^2)$. Equality with a single line on an open segment forces one of these lines to agree identically there. Solving for its two coefficients gives the formula.

Put $\Theta=\sup_\rho\beta$. As $\theta$ increases to $\Theta$, the function $f$ tends to zero since the positive denominators are bounded away from zero. If a rightmost zero exists, the line of the one with smallest positive ordinate is active throughout a left neighborhood of $\Theta$. Its denominator beats every sufficiently high ordinate, and the finitely many remaining zeros strictly to its left eventually cease to contribute. Conversely a final linear segment would recover a zero at $\Theta$. Hence if the supremum is unattained the limiting fractions recover infinitely many distinct pairs approaching it. Only the pairs exposed by this envelope are determined by the argument.
