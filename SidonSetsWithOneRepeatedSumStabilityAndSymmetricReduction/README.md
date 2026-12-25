# Sets with at most one repeated sum (Erdős Problem #864): stability near $\sqrt2$ and reduction to symmetric sets

Status: written proof, audited once; not peer-reviewed.

## Summary

Let $F(N)$ be the largest size of a set $A \subseteq [1,N]$ in which at most one integer has two or more representations $a + b$ ($a \le b$ in $A$). Erdős and Freud asked whether $F(N) \le (1 + o(1))\frac{2}{\sqrt 3}\sqrt N$; they showed that $\frac{2}{\sqrt3}\sqrt N$ is attained asymptotically, and a simple splitting argument gives $F(N) \le (\sqrt 2 + o(1))\sqrt N$.

We prove a stability theorem: any admissible set of size close to $\sqrt{2N}$ contains a symmetric admissible set $P \cup (n - P)$ of almost the same size. Symmetric admissible sets correspond exactly to Sidon sets with no solution of $b_1 + b_2 + b_3 = b_4$ (or of the shifted equation $b_1 + b_2 + b_3 = b_4 + 1$). As a result, improving the trivial constant $\sqrt2$ is equivalent to showing that such Sidon sets have size at most $(1 - c)\sqrt M$. We also give a transfer from cyclic groups to integers, a modular form of the Erdős–Freud construction, and a link to cyclic lattice packings of radius-$2$ Lee spheres.

## Results

| Result | Statement | Where |
|---|---|---|
| Lemma 1 (known, elementary) | Structure of admissible sets; gives $F(N) \le \sqrt{2N} + O(N^{1/4})$ | [Proofs](Proof.md), §1 |
| Theorem 3 (new) | If $\vert A\vert  \ge (\sqrt2 - \delta)\sqrt N$, then $A \supseteq P \cup (n-P)$ with $2\vert P\vert  \ge (\sqrt2 - 9\delta^{1/4})\sqrt N$ | [Proofs](Proof.md), §3 |
| Corollary 4 (new) | $\limsup F/\sqrt N = \sqrt2$ iff the same holds for symmetric admissible sets, with explicit dependence of the constants | [Proofs](Proof.md), §4 |
| Proposition 5 (new reformulation) | Symmetric $A = n - A$ is admissible iff $C^+ = \{2a - n > 0\}$ is Sidon with no solution of $b_1 + b_2 + b_3 = b_4$ (plus a sum-free condition if $n/2 \in A$) | [Proofs](Proof.md), §4 |
| Theorem 6 (new) | $\limsup S(N)/\sqrt N = \sqrt 2\max(\beta_0,\beta_1)$, where $\beta_0, \beta_1$ are the limsup densities of Sidon sets avoiding $b_1+b_2+b_3=b_4$, respectively $=b_4+1$; hence $\limsup F/\sqrt N < \sqrt2$ iff $\max(\beta_0,\beta_1) < 1$, and Erdős's conjecture implies $\beta_0,\beta_1 \le \sqrt{2/3}$ | [Proofs](Proof.md), §4 |
| Lemma 7 (new) | A set in $\mathbb Z/m$ whose pair sums are distinct except those $\equiv 0$ gives $F(m) \ge \vert C\vert $ | [Proofs](Proof.md), §5 |
| Proposition 8 | Singer set $\times\ \mathbb Z/3$: $F(3(q^2+q+1)) \ge 2q + 2$ for prime powers $q \not\equiv 1 \pmod 3$ | [Proofs](Proof.md), §5 |
| Corollary 9 (new link) | A cyclic lattice packing of $\mathbb Z^k$ by radius-$2$ Lee spheres with quotient of order $m$ gives $F(m) \ge 2k$; so the conjecture forces such packings to have density $\le 2/3 + o(1)$ | [Proofs](Proof.md), §5 |

## What is new and what is known

- The lower bound $F(N) \ge (\frac{2}{\sqrt 3} - o(1))\sqrt N$ is due to Erdős and Freud (a Sidon set $B \subseteq [1, N/3]$ together with $N - B$). The upper bound $(\sqrt2 + o(1))\sqrt N$ follows from Lemma 1(2) and Lindström's inequality; it has been noted in public discussion of the problem.
- Theorem 3, Corollary 4, Proposition 5, Theorem 6, Lemma 7 and Corollary 9 are, as far as we know, new. Proposition 8 is the Erdős–Freud idea transplanted to a cyclic group; its only role is to show that Lemma 7 reaches the conjectured constant.
- The stability theorem only operates near $\sqrt2$; it says nothing about whether symmetric sets are extremal at the conjectured constant $2/\sqrt3$.

## Open questions

- Erdős's question itself: is $\limsup F(N)/\sqrt N = 2/\sqrt 3$?
- Is $\max(\beta_0,\beta_1) < 1$? Equivalently (Theorem 6), can the splitting bound $\sqrt 2$ be improved at all? A positive answer needs a way to show that a Sidon set of size $(1 - o(1))\sqrt M$ in $[1,M]$ must contain a solution of $b_1 + b_2 + b_3 = b_4$, and likewise for $b_1 + b_2 + b_3 = b_4 + 1$.
- Is $\beta_0 = \beta_1 = \sqrt{2/3}$ (the symmetric case of the conjecture)?
- Are there cyclic radius-$2$ Lee lattice packings of density exceeding $2/3 + \varepsilon$ for infinitely many dimensions? By Corollary 9 they would disprove the conjecture.

## References

- P. Erdős and R. Freud, On sums of a Sidon-sequence, J. Number Theory 38 (1991), 196–205.
- P. Erdős and P. Turán, On a problem of Sidon in additive number theory, and on some related problems, J. London Math. Soc. 16 (1941), 212–215.
- B. Lindström, An inequality for $B_2$-sequences, J. Combin. Theory 6 (1969), 211–212.
- J. Singer, A theorem in finite projective geometry and some applications to number theory, Trans. Amer. Math. Soc. 43 (1938), 377–385.
- S. W. Golomb and L. R. Welch, Perfect codes in the Lee metric and the packing of polyominoes, SIAM J. Appl. Math. 18 (1970), 302–317.
- Problem #864 in T. F. Bloom's database of Erdős problems.
