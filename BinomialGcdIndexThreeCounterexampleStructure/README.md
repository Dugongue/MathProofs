# Structure of counterexamples to the Erdős–Szekeres binomial gcd question for $i = 3$

Status: written proof, audited once; not peer-reviewed.

## Summary

Erdős and Szekeres asked whether, for all $1 \le i < j \le n/2$, some prime $p \ge i$ divides both $\binom ni$ and $\binom nj$ (Erdős Problem #699). The question is open, and $i = 3$ is a case that the size arguments used for larger $i$ do not reach, because $n(n-1)(n-2)$ can have a very large power of $2$.

We show that a counterexample with $i = 3$ must be very special: $4 \mid n$, $n \ne 2j$, $\gcd(n,j) < n^{1/3}$, the odd part of $n$ is below $3n^{1/3}$, and $n/\gcd(n,j)$ equals $2^c$ or $3 \cdot 2^c$. We also give an explicit parametrisation of $n$ by $n/\gcd(n,j)$ and one residue class. The proofs use only the lowest base-$p$ digits of $n$, $n-1$, $n-2$ (Kummer's theorem) and elementary size estimates.

Proof file: [Proof of the structure theorem](Proof.md).

## Results

| Result | Statement | Where |
|---|---|---|
| Lemma 3 | Every counterexample for $i=3$ satisfies the last-digit conditions $j \bmod p^e \le r$ for $p^e \,\|\, n-r$, $r \le 2$ | [Proof](Proof.md), §2 |
| Theorem 1 (1) | $4 \mid n$ and $2j < n$ | [Proof](Proof.md), §3, Steps 4–6 |
| Theorem 1 (2) | $\gcd(n,j) < n^{1/3}$, odd part of $n$ $< 3n^{1/3}$; precisely $(n/g)^3 \ge \sqrt3 (n-1)(n-2)$ | [Proof](Proof.md), §3, Step 7 |
| Theorem 1 (3) | $n/\gcd(n,j) \in \{2^c, 3\cdot 2^c\}$, $c \ge 1$ | [Proof](Proof.md), §3, Step 8 |
| Theorem 1 (4) | Divisibilities $Q_1 \mid xy$, $Q_1Q_2 \mid xy(y-x)$; $j(j-1)(j-2) \ge (n-1)(n-2)/6$ | [Proof](Proof.md), §3, Steps 1–3 |
| Corollary 2 | $n - 1 = 3^{\delta_1}x(N-x)/k$ with $k = 3^{\delta_1}x^2 \bmod N$, $N = n/\gcd(n,j)$ | [Proof](Proof.md), §4 |

## What is new

Known before: the question has a positive answer when $j \le 3i/2$ or $n = 2j$ (partial results recorded for Problem #699), and a counterexample needs $n$ at most of order $j^{i/(i-\pi(i-1))}$, which for $i = 3$ is $j^{3/2}$; item 4 is a version of this bound. To our knowledge, items 1–3 of Theorem 1 and Corollary 2 are new. They do not settle the case $i = 3$.

## Open questions

- Prove that no counterexample with $i = 3$ exists. By Theorem 1 it suffices to treat $n = 2^a h$ with $h < 3n^{1/3}$ and $n/\gcd(n,j) \in \{2^c, 3\cdot 2^c\}$.
- Corollary 2, combined with the divisibility $Q_2 \mid xy(y-x)$, turns each case with bounded auxiliary parameters into an exponential Diophantine equation in $c$. Can these be bounded effectively, and uniformly?

## References

- P. Erdős and G. Szekeres, Some number theoretic problems on binomial coefficients, *Austral. Math. Soc. Gaz.* 5 (1978), 97–99.
- R. K. Guy, *Unsolved Problems in Number Theory*, 3rd ed., Springer, 2004, Problem B31.
- E. E. Kummer, Über die Ergänzungssätze zu den allgemeinen Reciprocitätsgesetzen, *J. Reine Angew. Math.* 44 (1852), 93–146.
