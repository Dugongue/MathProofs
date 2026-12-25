# Disjoint blocks with equal least common multiple: separation, alignment and smoothness

Status: written proof, audited once; not peer-reviewed.

## Summary

Let $M(n,k) = \operatorname{lcm}(n+1,\dots,n+k)$. Erdős asked whether $M(n,k) \ne M(m,k)$ whenever $m \ge n+k$ (Erdős Problem #677). The question is open for every $k \ge 3$. We prove explicit structural constraints on a hypothetical counterexample $(n,m,k)$:

* the blocks are far apart: $m - n \gtrsim 0.35\sqrt{km}$, and even $\gtrsim 0.35\sqrt{k(k-1)}\,\ln^{3/2} m$ via primes in short intervals;
* all large common factors of cross pairs are aligned along a single ratio, so all but $\lceil k/2\rceil$ elements of each block are $2\sqrt{(k-1)(m+1)}$-powersmooth (when $n \ge k-2$);
* the interval of possible ratios contains no fraction of height below $(\ln(m+1) - 2\ln(k-1))/2.078$, which forces $n$ to be at least of order $k \ln m$;
* for $m > (k-1)^2\exp(4.16\,((k-1)!)^2)$, every element of both blocks is $(k-1)!\sqrt{2(m+k)}$-powersmooth.

All proofs are elementary; the only external inputs are the explicit prime estimates of Rosser–Schoenfeld and Dusart.

Proof file: [Separation, alignment and smoothness for equal-lcm blocks](Proof.md).

## Results

| Result | Statement | Where |
|---|---|---|
| Lemma 2.1 (standard) | $k!/\Lambda_k \mid P(x)/M(x,k) \mid (k-1)!$ | [Proof](Proof.md), §2 |
| Lemma 2.2 (standard) | The far block $I_m$ contains no prime; $m+1 \le (k-1)(n+k)$ | [Proof](Proof.md), §2 |
| Theorem 3.1 | $m - n \ge 0.35386\sqrt{k(m+1)} - (k-1)$; for $m+1 \ge 89693$ also $m+1 > (k-1)\ln^3(m+1)$ | [Proof](Proof.md), §3 |
| Theorem 4.1 | Cross pairs with gcd $> Q_0 \approx 2\sqrt{km}$ share one ratio; all but $\lceil k/2\rceil$ elements of each block are $Q_0$-powersmooth | [Proof](Proof.md), §4 |
| Theorem 4.2 | Every reduced $s/t \in J$ has $m+1 \le (k-1)^2 e^{2.07766(s+t)}$ | [Proof](Proof.md), §4 |
| Corollary 4.3 (new extension) | $\frac{n+k}{k-1} + \frac{k(n+k)}{n+1} \ge \frac{\ln(m+1) - 2\ln(k-1)}{2.07766}$ | [Proof](Proof.md), §4 |
| Theorem 5.1 | Cofactor congruence; for $m+1 > (k-1)^2e^{4.1554((k-1)!)^2}$ both blocks are $(k-1)!\sqrt{2(m+k)}$-powersmooth | [Proof](Proof.md), §5 |

## What is new

Lemmas 2.1 and 2.2 are standard. The finiteness of counterexamples for each fixed $k$ (via Thue–Siegel) is known and ineffective; it is not used. The divisibility of $L$ by the lcm of the window of differences and the cofactor congruence are simple observations that have appeared in informal discussion of the problem. To our knowledge the explicit separation constants (Theorem 3.1), the single-ratio alignment (Theorem 4.1), the height lemma (Theorem 4.2) and Corollary 4.3, and the smoothness conclusion of Theorem 5.1 are new. Kapre's preprint below studies the same question; among other things it shows $n \ge 89k+5$ and excludes ratios of height $s+t \le 18$, by different arguments.

## Open questions

- Prove that no counterexample exists for $k = 3$; this amounts to finding all integral points on a family of curves, which the methods here do not reach.
- Theorem 4.1 shows that about half of each block is $O(\sqrt{km})$-powersmooth and the far block is prime-free. Can a sieve bound turn this into "finitely many counterexamples in total", or into an explicit bound for each $k$?

## References

- P. Dusart, Explicit estimates of some functions over primes, *Ramanujan J.* 45 (2018), 227–251.
- R. K. Guy, *Unsolved Problems in Number Theory*, 3rd ed., Springer, 2004, Problem B35.
- S. Kapre, *Separation and prime powers in disjoint blocks with equal least common multiples*, Hexagon 2612.05245.
- J. B. Rosser and L. Schoenfeld, Approximate formulas for some functions of prime numbers, *Illinois J. Math.* 6 (1962), 64–94.
