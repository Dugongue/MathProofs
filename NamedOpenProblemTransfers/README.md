# Recent breakthroughs carried over to two named open problems

Status: informal written proofs, for review. Not independently audited.

Both notes follow the same pattern. A published question was explicitly blocked on some input. Recent work supplies that input, and we carry it over.

## Results

| Result | Status | Inputs | File |
|---|---|---|---|
| Rational nonnegative rank is $\Sigma^0_1$-complete, hence not computable. This answers the question asked by Cohen–Rothblum and Berman–Rothblum, which Chistikov et al. (2017) state as open. | Conditional | $\mathbb Z$ Diophantine in $\mathbb Q$ (Bhargava–Burungale, arXiv:2611.16130); Shitov's NMF universality (arXiv:1606.09068) | [RationalNonnegativeRank.md](RationalNonnegativeRank.md) |
| Rational *restricted* nonnegative rank is undecidable, by a second route through nested polytopes. | Conditional, sketch-level input | Bhargava–Burungale; Dobbins–Holmsen–Miltzow (arXiv:1908.02213) | [RationalNonnegativeRank.md](RationalNonnegativeRank.md) |
| For $S_3$-surjection of closed 3-manifold groups (an open case named by Samperton–Weiß): squared twists act on the Prym part as controlled transvections. | Proved | — | [ThreeManifoldS3Quotients.md](ThreeManifoldS3Quotients.md) §1 |
| If $S_3$-free closed 3-manifolds have bounded $b_1(\mathbb F_2)$, then $S_3$-surjection is in P. | Proved | — | §3 |
| If a constructible level-2 family of $S_3$-free manifolds with unbounded $b_1$ exists (hypothesis H), then $S_3$-surjection is NP-complete. The reduction is also parsimonious for counting. | Conditional on (H); McLaughlin quoted from memory | Barrington's theorem | §4–5 |

So the decision problem for $S_3$ is reduced to one question: **do $S_3$-free closed 3-manifolds have unbounded $b_1(\cdot;\mathbb F_2)$?** If they do, in constructible form, the problem is NP-complete. If they do not, it is in P. Counting is already #P-hard by Galindo (arXiv:2605.06984).

## Open questions

- Is Shitov's universality theorem for nonnegative matrix factorization available in refereed form? Can it be bypassed?
- Hypothesis (H): is there a polynomial-time family of level-2 Heegaard splittings with no $S_3$ quotient and with $b_1(\mathbb F_2)$ equal to the genus? Or is $b_1(\mathbb F_2)$ bounded on $S_3$-free closed 3-manifolds?

## Credits

The questions are due to Cohen–Rothblum, Berman–Rothblum and Chistikov–Kiefer–Marušić–Shirmohammadi–Worrell (rational nonnegative rank), and to Samperton–Weiß (3-manifold $S_3$ quotients). The decisive inputs are due to Bhargava–Burungale, Shitov, Dobbins–Holmsen–Miltzow, Barrington, McLaughlin and Galindo.
