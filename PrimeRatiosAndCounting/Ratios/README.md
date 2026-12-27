# Simultaneous approximation by ratios with a common prime denominator

For $0<\varepsilon<1$, let $u(\varepsilon)$ be the least denominator bound that supplies a ratio of primes in every closed interval of width $\varepsilon$ inside $(0,1)$. We answer [MathOverflow 211315](https://mathoverflow.net/questions/211315) and prove the four exact values in the [Left to Solve statement](https://lefttosolve.com/p/mo-211315). That formulation by strickvl records a reduction by green1052 and a checked step for the first two values. The statement itself points to Jia's theorem. We give a simultaneous version with a density conclusion and compute ranges of constant optimum.

## Almost every prime denominator works for any fixed list

Fix $r\ge1$ and $0<\theta<1$. Suppose for each $\delta>0$ almost all positive integers $n$ have a prime in $[n,n+n^{\theta+\delta}]$. For each $0<\gamma<1-\theta$, put $w=X^{\theta+\gamma-1}$. Given any $r$ intervals of width $w$ inside $(0,1)$, all but $o(X/\log X)$ primes $q$ in $[X,2X]$ simultaneously admit a prime numerator for each interval. The error is uniform over the list, which may vary with $X$. The numerators may coincide.

Write one interval as $[s-w/2,s+w/2]$. Divide $[X,2X]$ into blocks of length $H=Xw/10$, ignoring a final remainder of length less than $H$. Call a block bad if some real $t$ in it has no prime in $[st-tw/2,st+tw/2]$. For every $v$ in that block the interval

$$
 [sv,sv+H]\subset [st-tw/2,st+tw/2]
$$

is prime-free, since $s\le1$ and $2H<Xw/2$. Therefore $n=\lceil sv\rceil$ is exceptional with $\delta=\gamma/2$, as $1+(2X+1)^{\theta+\gamma/2}<H$ for large $X$. The measure of all such $v$ is bounded by the number of exceptions up to $2sX+1$ divided by $s$. This is $o(X)$ uniformly since $sX\ge Xw/2\to\infty$. For a backward short-interval theorem use $n=\lfloor sv+H\rfloor$ instead, counting exceptions up to $2sX+H\le3sX$.

By the Brun–Titchmarsh inequality in modulus one, each length $H$ block contains $O(H/\log H)$ primes. See Montgomery and Vaughan, *The large sieve*, Mathematika 20 (1973), 119–134. The bad blocks thus contain $o(X/\log X)$ primes in total and the remainder is negligible. A union bound over the list and the prime number theorem finish the proof.

[Chaohua Jia, Acta Arithmetica 76 (1996), 21–84](https://doi.org/10.4064/aa-76-1-21-84) supplies the short-interval input for $\theta=1/20$. For every $\eta>0$ choose $\gamma$ small enough that $1/(1-\theta-\gamma)<20/19+\eta$. Taking $X=\varepsilon^{-1/(1-\theta-\gamma)}$ proves

$$
 u(\varepsilon)\ll_\eta\varepsilon^{-20/19-\eta}.
$$

This extends from small widths to the full range by containment of a fixed smaller interval width. The same estimate holds for a common denominator for $r$ intervals with a constant depending also on $r$. Substituting the stronger short-interval result stated in [Runbo Li, arXiv:2407.05651v6](https://arxiv.org/abs/2407.05651v6) gives the exponent $43/41+\eta$. The preceding bound uses only Jia.

## Four plateaux

In each row the exact value is $u(\varepsilon)=Q$ for every $2/Q\le\varepsilon<2/P$, including $\varepsilon=1/D$.

| $D$ | $Q$ | $P$ | Chain length | Steps below $1/Q$ |
|---:|---:|---:|---:|---:|
| 10,000 | 20,023 | 19,993 | 13,570 | 2 |
| 100,000 | 200,383 | 199,933 | 135,461 | 3 |
| 1,000,000 | 2,000,083 | 1,999,891 | 1,352,555 | 2 |
| 10,000,000 | 20,000,161 | 19,999,549 | 13,549,254 | 3 |

Here $P$ is the largest upper member of a twin prime pair strictly below $Q$. For $p<q<Q$ prime, the gap $1-p/q$ is at least $2/P$. Indeed the gap for $p=2$ is at least $1/3$, a twin pair gives the assertion by definition, and otherwise $q-p\ge4$ and $Q<2P$. Hence an interval sufficiently close to one defeats every smaller denominator bound.

For the upper bound it suffices to chain ratios from zero to within $2/Q$ of one in increments at most $2/Q$. The first ratio reaching the left endpoint of a requested interval then belongs to it. The [finite verifier](cover.cpp) uses the sieve of Eratosthenes through $Q$ and tabulates the greatest prime at most each integer, with zero as sentinel. Starting at $a/b=0/1$, while the remaining gap exceeds $2/Q$, try prime denominators $q$ in descending order. Take the greatest prime at most

$$
 \left\lfloor\frac{(aQ+2b)q}{bQ}\right\rfloor.
$$

Keep the largest advancing fraction seen, stopping the scan once the advance reaches $1/Q$. If it never does, use the best positive advance found. The verifier rejects a missing advance or a step exceeding $2/Q$. It also computes $P$ by descending search and checks $P<2D<Q<2P$.

Compile with GCC using the following command and run the resulting program.

    g++ -std=c++17 -O3 cover.cpp -o cover

Each line reports $D,Q,P$, the two chain statistics above and the final fraction $(Q-2)/Q$. Products of three large factors use signed 128 bits and are bounded by $3Q^3$. The remaining arithmetic fits signed 64 bits.
