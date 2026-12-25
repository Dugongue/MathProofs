# Two disjoint intervals with integral harmonic sum (Erdős Problem #288): a prime-spacing lower bound for the far interval

Status: written proof, audited once; not peer-reviewed.

## Summary

Erdős and Graham asked whether only finitely many pairs of intervals $I_1, I_2$ of positive integers have $\sum_{n\in I_1}1/n + \sum_{n\in I_2}1/n \in \mathbb N$. We consider the disjoint case $I_1 = [x+1, b]$, $I_2 = [c,d]$, $b < c$. Standard $p$-adic arguments show that $I_2$ is short and that every prime $p \in (b/2, b]$ divides exactly one element of $I_2$, of the form $k_pp^2 - p$, with $k_p$ strictly decreasing in $p$.

We turn this monotonicity into a lower bound for $d$ in terms of the spacing of primes in $(b/2, b]$. Two primes $p < q$ in this range force $d > (\pi(q) - \pi(p) - 1/p)\,p^2q^2/(q^2 - p^2)$. In particular $d > b^3/(17g)$ whenever $(b/2,b]$ contains consecutive primes at distance $g$, and $d > (\frac16 + o(1))\,b^3/\log b$ in general. As consequences, $|I_2| \le (\frac12 + o(1))\,b/\log b$, and the harmonic sum of $I_1$ lies within $(3 + o(1))/b^2$ below an integer. Finiteness is not proved.

## Results

| Result | Statement | Where |
|---|---|---|
| Lemmas 1–4 (known) | $I_2$ has no prime; $\vert I_2\vert  \le b-1$; $\vert I_2\vert \binom{d}{\vert I_2\vert } \mid \operatorname{lcm}(1,\ldots,b)$; for $b \ge 30$, $\delta<1/5$, $x < 0.45b$, $\vert I_2\vert  < b/2$, and $y_p = k_pp^2 - p$ with $k_p$ strictly decreasing | [Proofs](Proof.md), §1 |
| Theorem 5 (new) | For primes $b/2 < p < q \le b$: $d > (\pi(q) - \pi(p) - 1/p)\,p^2q^2/(q^2-p^2)$ | [Proofs](Proof.md), §2 |
| Corollary 6 (new) | $d > b^3/(17g)$ for consecutive primes in $(b/2,b]$ at gap $g$; $d > \frac{b^2}{3}(\pi(b) - \pi(b/2) - 1 - 1/p_0) = (\frac16 + o(1))b^3/\log b$ | [Proofs](Proof.md), §2 |
| Corollary 7 (new) | $\vert I_2\vert  \le (\frac12+o(1))b/\log b$ and $0 < m - H(I_1) < (3+o(1))/b^2$ | [Proofs](Proof.md), §2 |

## What is new and what is known

- Lemmas 1–4 are standard; versions appear in the public discussion of the problem and in preprints of A. Yuan and Q. Gao (Zenodo records 25368936 and 25552148), which also derive a bound of the shape $d \ge N_b(\lfloor b/2\rfloor + 1)^2 - b$, with $N_b$ the number of primes in $(b/2, b]$, from Lemma 4. That bound is already of order $b^3/\log b$.
- Theorem 5 is new as far as we know. It uses pairs of primes rather than single primes. Its general form improves the constant ($\frac16$ instead of $\frac18$), and it gains a factor of order $\log b/g$ whenever $(b/2,b]$ contains two primes at distance $g$. Corollary 7 records the consequences for $|I_2|$ and for the approximation of an integer by $H(I_1)$.
- The case of intersecting or nested intervals is not treated here.

## Open questions

- Finiteness in the disjoint case. Lemma 4 says that $d$ satisfies, simultaneously for every prime $p \in (b/2, b]$, the condition that $d$ lies just above a number of the form $k_pp^2 - p$ within distance $h < b/2$. Showing that these conditions force $d \ge e^{\varepsilon b}$ would, via Lemma 2, bound $|I_2|$ and reduce the problem to short far intervals.
- The case $|I_2| = 1$ has been reported to be finite; the case of bounded $|I_2| \ge 2$ is open.

## References

- P. Erdős and R. L. Graham, *Old and new problems and results in combinatorial number theory*, Monographies de L'Enseignement Mathématique 28, 1980.
- J. Nagura, On the interval containing at least one prime number, Proc. Japan Acad. 28 (1952), 177–181.
- S. Ramanujan, A proof of Bertrand's postulate, J. Indian Math. Soc. 11 (1919), 181–182.
- J. B. Rosser and L. Schoenfeld, Approximate formulas for some functions of prime numbers, Illinois J. Math. 6 (1962), 64–94.
- J. J. Sylvester, On arithmetical series, Messenger of Math. 21 (1892), 1–19 and 87–120.
- A. Yuan and Q. Gao, preprints, Zenodo records 25368936 and 25552148.
- Problem #288 in T. F. Bloom's database of Erdős problems.
