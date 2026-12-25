# Shifted prime-factor maxima (Erdős Problem #1203): a bound off a thin set, and the bounded-shift barrier

Status: written proof, audited once; not peer-reviewed.

## Summary

Let $\omega(m)$ be the number of distinct prime factors of $m$ and $\lambda(k) = \log\log k/\log k$. Erdős Problem #1203 asks whether $F(n) = \sup_{k \ge 3}\omega(n+k)\lambda(k)$ tends to infinity. The problem remains open. We prove two partial results.

First, an elementary residue argument modulo $2310$ shows $F(n) \ge 6\lambda(2314) = 1.58565\ldots$ for every $n$ outside an explicit exceptional set with only $O((\log x)^5)$ elements up to $x$. This constant is slightly larger than the best known bound valid for all large $n$.

Second, for every fixed $K$ there are infinitely many $n$ such that all of $n+3, \ldots, n+K$ have a bounded number of prime factors. Hence no argument confined to a bounded window of shifts can prove $F(n) \to \infty$.

## Results

| Result | Statement | Where |
|---|---|---|
| Theorem 1 (new) | If $n \notin \mathcal E$ then $F(n) \ge 6\lambda(i(n)) \ge 6\lambda(2314)$, where $i(n) \in [5,2314]$, $i(n) \equiv -n \pmod{2310}$, and $\mathcal E = \{n : (n+i(n))/2310 \text{ is } 11\text{-smooth}\}$ has $O((\log x)^5)$ elements up to $x$ | [Proof](Proof.md), Theorem 1 |
| Corollary 1 (new) | $\liminf_{n \notin \mathcal E} F(n) \ge 6\lambda(2314) = 1.58565\ldots$ | [Proof](Proof.md), Corollary 1 |
| Theorem 2 (new as a statement; standard sieve input) | For each fixed $K$, $\omega(n+k) \le C_K$ for all $3 \le k \le K$ for infinitely many $n$; so $\liminf_n \max_{3\le k\le K}\omega(n+k)\lambda(k) < \infty$ | [Proof](Proof.md), Theorem 2 |

## What is new and what is known

- Erdős observed that $F(n) \ge 1 - o(1)$ is easy.
- The preprint *Small Values and Large Deviations of Shifted Prime-Factor Maxima* (Hexagon 2612.05318) determines the minimum of $F$ and proves $F(n) \ge 7\lambda(30033) = 1.58406\ldots$ for all large $n$, using $S$-unit equations. A companion preprint, *How Large Must the Primes Be in Erdős Problem 1203?* (Hexagon 2612.05317), studies the version with bounded prime factors.
- Theorem 1 is elementary and improves the constant to $6\lambda(2314)$ for all $n$ outside a set of $O((\log x)^5)$ elements up to $x$. It is a modest sharpening; its novelty is the observation that the exceptional set is this thin.
- Theorem 2 is a direct consequence of the fundamental lemma of sieve theory applied to an explicit admissible family of linear forms. Its point is methodological: any proof of $F(n)\to\infty$ must use shifts that grow with $n$.

## Open questions

- The main problem: does $F(n) \to \infty$?
- Can the constant $6\lambda(2314)$ be obtained for all large $n$, including the exceptional set $\mathcal E$?
- What is the largest constant $c$ such that $\liminf_n F_K(n) \ge c$ for all large fixed $K$, where $F_K(n) = \max_{3 \le k \le K}\omega(n+k)\lambda(k)$? Theorem 1 gives $c \ge 6\lambda(2314)$ off $\mathcal E$; Theorem 2 shows this liminf is finite for each $K$.

## References

- P. Erdős, problem statement as listed in T. F. Bloom's database of Erdős problems, Problem #1203.
- *Small Values and Large Deviations of Shifted Prime-Factor Maxima*, Hexagon 2612.05318.
- *How Large Must the Primes Be in Erdős Problem 1203?*, Hexagon 2612.05317.
- H. Iwaniec and E. Kowalski, *Analytic Number Theory*, AMS Colloquium Publications 53, 2004, Chapter 6 (Fundamental Lemma 6.3).
- H. Halberstam and H.-E. Richert, *Sieve Methods*, Academic Press, 1974.
