# Real Golomb rulers: rank-one, two-coset and rounding reductions

Status: written proof, audited once; not peer-reviewed.

## Summary

A real ruler is a set of real marks whose pairwise distances are at least $1$ and pairwise at least $1$ apart; integer real rulers are exactly Golomb rulers. It is open whether the shortest real ruler with $n$ marks is always as long as the shortest Golomb ruler. We prove elementary structural restrictions on a hypothetical shorter real ruler (a counterexample). A counterexample lying in a one-parameter family $a_i + c_i\theta$ can be moved to one with small denominators; a counterexample with marks in two cosets of $\mathbb{Z}$ yields a strictly shorter half-integral counterexample unless the offset is already $\frac12$; and every rounding of a counterexample that happens to be a Golomb ruler is an optimal Golomb ruler whose chamber contains a shorter real point. For half-integral rulers we characterise exactly when the two natural roundings are Golomb rulers.

## Results

| Result | Statement (one line) | Where proved |
|---|---|---|
| Lemma 1.1 (known, [N]) | Real ruler $\iff$ formal sums $x_i + x_j$ ($i \le j$) pairwise at least $1$ apart | [Reductions](Proof.md), Section 1 |
| Theorem 2.1 | A real ruler $\{a_i + c_i\theta\}$ can be replaced by one in $\frac1m\mathbb{Z}$, $m \le 2(\max c - \min c)$, of no greater length | [Reductions](Proof.md), Section 2 |
| Theorem 3.1 | For $A, B \subset \frac1q\mathbb{Z}$ and $A \cup (B+\theta)$ a real ruler, $0<\theta<\frac1q$: the midpoint shift is a real ruler, and the nearer endpoint shift is a real ruler | [Reductions](Proof.md), Section 3 |
| Corollary 3.2 | Two-coset counterexamples with offset $\ne \frac12$ give strictly shorter half-integral counterexamples; two-coset minimisers are half-integral if $G_R(n) < G_Z(n)$ | [Reductions](Proof.md), Section 3 |
| Lemma 4.1, Corollary 4.2 | A Golomb rounding of a counterexample is an optimal Golomb ruler whose chamber contains the counterexample; this happens when fractional parts lie in an arc of length $< \frac12$ | [Reductions](Proof.md), Section 4 |
| Lemma 5.1, Corollary 5.2 | Exact conditions (R1)–(R3) for half-integral real rulers; their two roundings are Golomb iff $A\hat+A$ misses $B\hat+B$, resp. $B\hat+B+2$ | [Reductions](Proof.md), Section 5 |

## What is new and what is known

* Known: the definition, the existence of shortest real rulers, equality $G_R(n) = G_Z(n)$ for $n \le 10$, and the sum formulation are due to Notik [N]. Rounding arguments of the type of Lemma 4.1 and Corollary 4.2 are natural and have been used for individual values of $n$; we include them because the later results depend on them.
* New as far as we know: Theorem 2.1, Theorem 3.1, Corollary 3.2, Lemma 5.1 and Corollary 5.2. They are elementary. They do not settle the question: they reduce two-coset counterexamples to half-integral ones but do not exclude half-integral counterexamples or counterexamples with three or more residues modulo $1$.

## Open questions

* Is $G_R(n) = G_Z(n)$ for every $n$?
* Can a half-integral counterexample exist, i.e. a real ruler $A \cup (B+\frac12)$ shorter than $G_Z(n)$? By Corollary 5.2, each of its two roundings would have to have a coincidence of formal sums or be an optimal Golomb ruler that is not the shortest point of its chamber.
* Is there an analogue of Theorem 3.1 for marks in three or more cosets, or for configurations of rank at least two over $\mathbb{Z}$?

## References

* [N] E. Notik, *Golomb rulers with real marks: the real and integer optima agree up to ten marks*, arXiv:2611.22656.
