# Zeta zeros survive adaptive changes at the primes

Let $\lambda$ be the completely multiplicative function equal to $-1$ on primes. For each large integer $X$ we may change its values at any $\lfloor(\log X)^2\rfloor$ primes to arbitrary complex numbers of modulus at most one, extending completely multiplicatively with $f(1)=1$. Write $\mathcal F_X$ for the resulting functions. The primes and values can be selected after seeing $X$, independently at every scale.

Write $\Theta$ for the supremum of the real parts of the nontrivial zeta zeros. Put
$$
 B_X(f)=\max_{X/(1000\log X)\le u\le X}
             \left|\sum_{u<n\le X} f(n)\right|.
$$

**Theorem.** The following two limits exist and coincide.
$$
 \lim_{X\to\infty}\frac{\log\max(\sqrt X,\min_{f\in\mathcal F_X}B_X(f))}{\log X}
 =
 \lim_{X\to\infty}\frac{\log\max(\sqrt X,\max_{f\in\mathcal F_X}B_X(f))}{\log X}
 =\Theta .
$$
Only primes up to $X$ affect the extrema, so compactness suffices. In particular, to prove RH it suffices to find **one** allowed assignment with $B_X(f)\le X^{1/2+o(1)}$ along **any** sequence tending to infinity. One can insist on signs alone. The proof below does not supply the assignment.

The key arithmetic estimate is local. For any fixed zero $\rho$ with $\beta=\Re\rho>1/2$ and any fixed $A>0$ with $A(1-\beta)<1$, even $(\log X)^A$ changes leave
$$
                         B_X(f)\ge X^{\beta-o(1)}
$$
uniformly in the assignment. The use of a zero to force local oscillation has classical precedents in work of Pintz on Mertens sums and in [*A round of Pintz to celebrate oscillations in sums*](https://pure.mpg.de/rest/items/item_3720316_2/component/file_3745025/content). We give the argument for the changing family from scratch.

## 1. A short filter from finite differences

Put $T=\log X$, $k=\lceil T\rceil$. Let $\psi(v)$ be the probability that $v$ is less than $1/2$ plus a sum of $2k$ independent uniform variables on $[0,1/(4k)]$. This is simply a compact transition from one to zero on $[1/2,1]$. Up to order $k$ its derivative of order $r$ has supremum at most $(8k)^r$. Differentiating one averaging factor takes the difference between its endpoints divided by its length. Sufficient factors remain to ensure continuity. Put
$$
 \phi(v)=\psi(v)-2^{\rho-1}\psi(2v),\quad
 K(y)=\sum_{n\ge1} n^{-\rho}\phi(n/y).
$$
The integral of $v^{-\rho}\phi(v)$ over the positive axis vanishes by substitution. Also $\phi=1-2^{\rho-1}\ne0$ on $[0,1/4]$.

We claim for all sufficiently large $X$
$$
                  |K(y)|\le X^{-3}\qquad(1000T\le y\le X).
$$
To see this let $S(y)=\sum n^{-\rho}\psi(n/y)$. Apply Euler summation of order $k$ to $g(x)=x^{-\rho}(1-\psi(x/y))$, initially replacing $\rho$ by $s$ with $\Re s>1$. The function vanishes near zero. The sum of $g$ differs from its integral by at most $4(2\pi)^{-k}\int|g^{(k)}|$, from the Fourier series of the periodic Bernoulli polynomial divided by $k!$. More precisely the remainder is an integral against this bounded kernel. Subtract from $\zeta(s)$ and continue to $s=\rho$. The integral of $g$ continues to the negative of the integral of $x^{-\rho}\psi(x/y)$ there, by splitting at $y$ and integrating the pure power explicitly. The remainder converges locally uniformly for $\Re s>1-k$. Thus $S(y)$ equals its integral main term plus $\zeta(\rho)=0$ up to the remainder.

For large $k$ the $r$-th derivative of $x^{-\rho}$ for $r\le k$ is bounded by $(2k)^r x^{-\beta-r}$. On $[y/2,y]$ the product rule therefore bounds the derivative of order $k$ by $2y^{-\beta}(12k/y)^k$. On $[y,\infty)$ integrate the pure power derivative. The error is at most $16 y^{1-\beta}(12k/(2\pi y))^k$. Now $K(y)=S(y)-2^{\rho-1}S(y/2)$ cancels the integrals and gives the claim. This is the only use of the zero in the local estimate.

## 2. The convolution that retains the arithmetic signal

Let $g=1*f$ denote Dirichlet convolution with the constant function one. Away from the edited set $P$ one has $g(p^r)=\mathbf1_{2\mid r}$. At edited primes $|g(p^r)|\le r+1$. For any fixed $1/2<\sigma<1$ with $A(1-\sigma)<1$ this gives
$$
 \sum_n |g(n)|n^{-\sigma}
 \le \zeta(2\sigma)\prod_{p\in P}(1-p^{-\sigma})^{-2}
 \le \exp(O_\sigma(1+T^{A(1-\sigma)}))=X^{o(1)}.
$$
Indeed the $i$-th smallest selected prime is at least $i+1$. At $\rho$ the series has value
$$
 \zeta(2\rho)\prod_{p\in P}\frac{1+p^{-\rho}}{1-f(p)p^{-\rho}},
$$
of modulus at least $X^{-o(1)}$ by the same sum estimate and absolute convergence of the Euler product at $2\rho$. Fix $\sigma<\beta$ satisfying the conditions above. The tail beyond $X/4$ at $\rho$ costs at most $(X/4)^{\sigma-\beta}X^{o(1)}$. Hence
$$
 X^{-o(1)}\le\left|\sum_n g(n)n^{-\rho}\phi(n/X)\right|
 =\left|\sum_{d\le X} f(d)d^{-\rho}K(X/d)\right|.
$$
The inequality denotes a uniform lower bound of that order. The equality is just finite rearrangement. Terms with $d\le X/(1000T)$ cost $O(X^{-2})$. For the others the supremum plus total variation of $d^{-\rho}K(X/d)$ is $O_\rho(X^{-\beta}(1+T)^4)$. Indeed at most $1000T$ terms occur in $K$, each cutoff has bounded variation as a difference of two monotone functions with bounded coefficients, and the power contributes at most $O_\rho((1000T/X)^\beta)$ including its integrated derivative. Summation by parts against the suffix sums gives the local estimate.

This argument separates two effects. The zero suppresses every small divisor in the convolution. The surviving square terms give a nonzero Euler product whose loss under arbitrary edits is subpolynomial. No zero separation or multiplicity estimate is involved.

## 3. Uniform upper bound

If $\Theta=1$ the trivial estimate suffices. Otherwise fix $\Theta<b<1$. For completeness we justify the classical estimate
$$
             \sum_{n\le x}\lambda(n)=O_b(x^b).
$$
Take $\Theta<c<a<b$. For $|t|$ large the disk centered at $2+it$ of radius $2-c$ supports a branch of $\log\zeta$ from the Euler product at its center. Its real part is $O_c(\log |t|)$ from Euler summation truncated at $\lceil |t|\rceil$, since the first-order remainder is $O_c(|t|^{1-c})$. Borel–Carathéodory gives the same order for the modulus on any strictly smaller concentric disk. On radius $1/2$ the modulus is bounded by absolute convergence. Three circles with an outer radius strictly between $2-a$ and $2-c$ therefore gives $O_a((\log |t|)^\theta)$ for some $\theta<1$ on radius $2-a$. Thus $\zeta(2s)/\zeta(s)$ grows more slowly than every positive power of $|t|$ uniformly on $a\le\Re s\le2$. It is regular there, including at one.

Take a half-integer $x\ge3$ and apply truncated Perron inversion at $1+1/\log x$ to this quotient, whose coefficients are $\lambda(n)$, with height $x^2$. The truncation error is $O(x^{-1}\log x)$ by summing
$$
 (x/n)^{1+1/\log x}\min(1,1/(x^2|\log(x/n)|))
$$
separately inside and outside $[x/2,2x]$. Move the line to $a$. The vertical integral costs $x^{a+o(1)}$ and the horizontal segments $x^{-1+o(1)}$. This proves the estimate, extending by rounding.

Finally write $f=\lambda*h$. The local factor for $h$ at an edited prime is $(1+p^{-s})/(1-f(p)p^{-s})$, and all others equal one. Its nonconstant coefficients have modulus at most two. With $A=2$ we obtain $\sum |h(n)|n^{-b}\le X^{o(1)}$ by the argument of §2. Convolution bounds every partial sum up to $X$ by $O_b(X^{b+o(1)})$ uniformly. Let $b\downarrow\Theta$. The lower estimate for each $\beta>1/2$, together with the square-root floor and the functional equation, proves the theorem. $\square$

## 4. A single finite inequality on integer data

There is also a formulation requiring no maximum over cutoffs. For each assignment of signs on at most $\lfloor T^2\rfloor$ primes put $L=\lfloor X/(1000T)\rfloor$ and
$$
 Q_X(f)=\sum_{L<d,e\le X}(\min(d,e)-L) f(d)f(e).
$$
Then
$$
 \lim_{X\to\infty}\frac{\log\max(X^2,\min_f Q_X(f))}{\log X}=1+2\Theta .
$$
Indeed $Q_X$ is the sum of the squared suffix sums starting at each integer from $L+1$ to $X$. For the lower bound use the same summation by parts as in §2. With $w(d)=d^{-\rho}K(X/d)$, the coefficient of the first suffix is $w(L+1)$, which needs care. Move the lower endpoint of the summation back to $L$, where $w(L)=O(X^{-3})$ by §1. Subtracting $w(L)$ from the first coefficient costs $O(X^{-2})$. Throughout $[L,X]$ the derivative of $w$ is $O_\rho(X^{-1-\beta}(1+T)^6)$ by differentiating the $O(T)$ terms, using $|\phi'|\ll k$ and $n/X\ll T/X$ for the argument $nd/X$. Cauchy–Schwarz now gives
$$
 X^{-o(1)}\ll X^{-1/2-\beta}(1+T)^6 Q_X(f)^{1/2}.
$$
The upper bound follows from §3. In particular a single near-diagonal-size energy $Q_X(f)\le X^{2+o(1)}$ along a diverging sequence would suffice. The proof establishes the reduction and the uniform lower estimate, leaving that upper estimate open here.


## 5. How much editing buys cancellation?

The lower estimate also constrains *which* primes must be edited. Fix $1/2<b<\beta$ and $1/2<\sigma<\beta$. For any number of sign changes that achieve $Q_X(f)\le X^{1+2b}$ one necessarily has
$$
                   \sum_{p\in P}p^{-\sigma}\gg_{\rho,b,\sigma}\log X .
$$
Indeed if this sum is at most $\nu T$, the Euler product in §2 has modulus at least $X^{-C_\sigma\nu}$ and the discarded tail is $O(X^{\sigma-\beta+C_\sigma\nu})$. The bound in §4 would make the retained sum $O_\rho(X^{b-\beta}(1+T)^6+X^{-2})$. Choosing a sufficiently small fixed $\nu>0$ contradicts these estimates. This proves in particular that at least a constant times $(\log X)^{1/(1-\sigma)}$ changes would be needed. The weighted statement continues to obstruct arbitrarily many changes at very large primes if their total weight is small.

There is an unconditional construction with a larger allowance. With at most $\lfloor\pi(X)/2\rfloor$ changes one can attain
$$
                         Q_X(f)\le 2X^2(1+\log X).
$$
Assign independent uniform signs at primes up to $X$. The expected value of $f(d)f(e)$ is one for $de$ square and zero otherwise. Such pairs have the same squarefree part $r$, so their number is at most $\sum_{r\le X} X/r$. Each pair costs at most $X$. By symmetry at least half the assignments obey the change budget, and nonnegativity bounds the conditional expectation by twice the unconditional one. This argument has no control at the logarithmic budget of the theorem.

## Related arithmetic tests

[Distinct prime pairs](DistinctPrimePairs.md) gives a sign test and [least common multiples](LcmDistribution.md) gives a frequency of violations. The three limiting descriptions measure the same supremum by different finite observations. [Two-site entropy](TwoSiteEntropy.md) treats an auxiliary multiplication rule in arithmetic tensor geometry. None of the three arithmetic characterizations uses that rule or presupposes an arithmetic tensor comparison theorem.
