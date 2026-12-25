# Distinct prime factors of binomial coefficients for almost all $n$ (Erdős Problems #685 and #1184)

Status: written proof, audited once; not peer-reviewed.

## Summary

Erdős asked whether $\omega\binom nk$, the number of distinct prime factors of $\binom nk$, satisfies $\omega\binom nk = (1+o(1))\,k\sum_{k<p<n}1/p$ for $n^\varepsilon < k \le n^{1-\varepsilon}$ (Problem #685). A companion question (Problem #1184) asks for the number of $i \le k$ such that $n + i$ has a prime factor larger than $k$, when $n = k^{\alpha + o(1)}$.

We prove both statements for almost all $n$, with no unproved hypotheses. For a fixed window length $K$ with $X^\varepsilon \le K \le X^{1-\varepsilon}$, the asymptotic for $\omega\binom nK$ holds for all but $\delta X$ integers $n \in (X, 2X]$. For $k = \lfloor n^\theta\rfloor$ with any fixed $\theta \in (0,1)$, it holds for a density-one set of $n$. The proof combines an exact Kummer-type reduction, the large sieve for the primes up to $\sqrt{2X}$, and the Matomäki–Radziwiłł theorem for the larger primes. The same method gives the almost-all form of Problem #1184 for every $\alpha > 1$.

## Results

| Result | Statement | Where |
|---|---|---|
| Lemma 1 (known, elementary) | For $p > k$: $p \mid \binom nk$ iff $n \bmod p < k$; $\omega\binom nk$ differs from the count of primes $>k$ dividing $(n-k, n]$ by at most $\pi(k)$ | [Proofs](Proof.md), §1 |
| Theorem 2 (new as a statement) | For $X^\varepsilon \le K \le X^{1-\varepsilon}$: $\omega\binom nK = (1 + O(\delta))K\sum_{K<p<n}1/p$ for all but $\delta X$ integers $n \in (X,2X]$ | [Proofs](Proof.md), §2 |
| Corollary 3 (new as a statement) | For fixed $\theta \in (0,1)$, the asymptotic of #685 with $k = \lfloor n^\theta\rfloor$ holds on a set of $n$ of density $1$ | [Proofs](Proof.md), §3 |
| Theorem 4 (new as a statement) | For fixed $\alpha > 1$, $\#\{i \le k : P(n+i) > k\} = (1 - \rho(\alpha) + o(1))k$ with $k = \lfloor n^{1/\alpha}\rfloor$, for a density-one set of $n$ | [Proofs](Proof.md), §4 |

## What is new and what is known

- Lemma 1 is the classical Legendre–Kummer formula for $p$-adic valuations of binomial coefficients and is well known in this context.
- Theorems 2 and 4 and Corollary 3 are routine once the problem is split at $\sqrt{2X}$: the large sieve handles the primes in $(K, \sqrt{2X}]$, and the large primes reduce exactly to counting smooth numbers in a short interval, which the Matomäki–Radziwiłł theorem controls for almost all intervals. We have not found these statements recorded for these problems; their depth is low.
- For all $n$ (not only almost all), K. Younis's asymptotics for smooth numbers in short intervals $[x, x + x^\theta]$, $\theta > 17/30$ (arXiv:2409.05761), bear on #685 when $k \ge n^{17/30+\delta}$ and on #1184 when $\alpha < 30/17$. We do not use this.

## Open questions

- Problem #685 for every large $n$, uniformly in $n^\varepsilon < k \le n^{1-\varepsilon}$, in particular for $k < \sqrt n$, where it involves smooth numbers in intervals shorter than $\sqrt n$.
- A version of Theorem 2 that holds simultaneously for all $k \in [n^\varepsilon, n^{1-\varepsilon}]$ for almost all $n$.
- Problem #1184 for every $n$ when $\alpha \ge 30/17$.

## References

- K. Matomäki and M. Radziwiłł, Multiplicative functions in short intervals, Ann. of Math. 183 (2016), 1015–1056.
- H. L. Montgomery and R. C. Vaughan, The large sieve, Mathematika 20 (1973), 119–134.
- K. Dickman, On the frequency of numbers containing prime factors of a certain relative magnitude, Ark. Mat. Astr. Fys. 22A (1930), 1–14.
- N. G. de Bruijn, On the number of positive integers $\le x$ and free of prime factors $> y$, Indag. Math. 13 (1951), 50–60.
- K. Younis, Asymptotics for smooth numbers in short intervals, arXiv:2409.05761.
- Problems #685 and #1184 in T. F. Bloom's database of Erdős problems.
