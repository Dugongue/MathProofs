# Kellner's equation $a(n-1)=\mathrm{rad}(n+1)$ has explicitly bounded solutions

Status: written proof, audited once; not peer-reviewed.

Conditional on Dusart's published explicit bound $|\theta(x)-x|<0.2x/\log^2x$ for $x\ge3\,594\,641$.

## Summary

Let $a(n)$ be the least common multiple of the denominators of the coefficients of $B_{n+1}(x)-B_{n+1}$ (OEIS A195441). Kellner conjectured that $a(n-1)=\mathrm{rad}(n+1)$ exactly for $n\in\{3,5,8,9,11,27,29,35,59\}$. Using the Kellner–Sondow digit-sum formula for these denominators, the equation becomes a condition on base-$p$ digit sums of $m=n+1$: $m$ is composite and $s_p(m)\le p$ for every prime $p\nmid m$.

We prove a new elementary counting lemma (the "lap lemma"): for primes $p$ just above $\sqrt m$, the primes satisfying $s_p(m)\le p$ are sparse, at most $(P-\sqrt m)^2/P+2$ of them in $(\sqrt m,P]$. Combined with an explicit form of the prime number theorem due to Dusart, this shows that every $m\ge3\,594\,641^2$ fails the condition. Hence the equation has only finitely many solutions, all with $n+1<3\,594\,641^2$, and we verify that the nine conjectured values are solutions. The same bound applies to the Bernoulli polynomials $B_n$ whose derivative has integral coefficients.

## Results

| Result | Statement | Where |
|---|---|---|
| Lemma 1.1 | $D_N=\prod_{s_p(N)\ge p}p$ (Kellner–Sondow) | [Proof](Proof.md), §1 |
| Lemma 2.1 | $a(n-1)=\mathrm{rad}(n+1)$ iff $n+1$ is composite and $s_p(n+1)\le p$ for all primes $p\nmid n+1$ | [Proof](Proof.md), §2 |
| Lemma 3.1 (new) | Lap lemma: fewer than $(P-\sqrt m)^2/P+2$ primes $p\in(\sqrt m,P]$ have $p\mid m$ or $s_p(m)\le p$ | [Proof](Proof.md), §3 |
| Theorem 4.2 (new) | Every solution has $n+1<3\,594\,641^2$ | [Proof](Proof.md), §4 |
| Proposition 5.1 | The nine conjectured $n$ are solutions | [Proof](Proof.md), §5 |
| Corollary 6.1 (new bound) | If $B_n'$ has integral coefficients then $n<3\,594\,641^2$; the ten values $1,2,4,6,10,12,28,30,36,60$ do occur | [Proof](Proof.md), §6 |

## What is new

The digit-sum formula is due to Kellner and Sondow [KS]. The lap lemma, the explicit bound of Theorem 4.2 and its consequence in Corollary 6.1 are, to our knowledge, new. We do not know of an earlier explicit bound for either problem.

## Open questions

- Kellner's conjecture itself: it remains to show that the set $\mathcal E$ of Proof §2, which is contained in $[1,3\,594\,641^2)$, has no elements besides the thirteen conjectured ones, namely $\{1,2,3,4,5,6,9,10,12,28,30,36,60\}$.
- Can the threshold be lowered substantially by sharpening the lap lemma, for instance by also exploiting primes below $\sqrt m$?

## References

- [Du1] P. Dusart, Inégalités explicites pour $\psi(X)$, $\theta(X)$, $\pi(X)$ et les nombres premiers, C. R. Math. Rep. Acad. Sci. Canada 21 (1999), 53–59.
- [Du2] P. Dusart, Estimates of some functions over primes without R. H., arXiv:1002.0442.
- [KS] B. C. Kellner and J. Sondow, Power-sum denominators, Amer. Math. Monthly 124 (2017), 695–709.
