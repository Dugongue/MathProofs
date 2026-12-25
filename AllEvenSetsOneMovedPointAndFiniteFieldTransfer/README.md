# All-even sets: symmetric sets with one point moved, and transfer to finite fields

Status: written proof, audited once; not peer-reviewed.

## Summary

A finite set $S \subset \mathbb{R}^3$ is all-even if, in every direction, the orthogonal projection of $S$ to the line in that direction consists of an even number of points. Whether such a set exists is an open question (Seoane-Sepúlveda, recorded by Kalmanovich and Nivasch). We prove two partial results. First, a centrally symmetric set with one point moved to a new position is never all-even, in any dimension at least $3$. Second, the existence of an all-even set with $n$ points in $\mathbb{R}^3$ would give all-even $n$-point sets in $\mathbb{F}_p^3$ for infinitely many primes $p$, so a finite-field nonexistence result for large primes would answer the question negatively. A few elementary exclusions (centrally symmetric sets, products with a two-point set) are included.

## Results

| Result | Statement (one line) | Where proved |
|---|---|---|
| Proposition 1.1 (known, [KN1]) | Linear images onto $\mathbb{R}^3$ of all-even sets are all-even | [Proofs](Proof.md), Section 1 |
| Proposition 1.2 | Centrally symmetric sets and sets $A \times \{0,1\}$ are never all-even ($k \ge 2$) | [Proofs](Proof.md), Section 1 |
| Theorem 2.1 | $T = -T$, $0 \notin T$, $q \in T$, $p \notin T$: $(T \setminus \{q\}) \cup \{p\}$ is not all-even in $\mathbb{R}^k$, $k \ge 3$ | [Proofs](Proof.md), Section 2 |
| Lemma 3.1 | Over an infinite field, all-evenness is a property of the difference matroid: every flat of rank $\le 2$ has an even number of components | [Proofs](Proof.md), Section 3 |
| Theorem 3.2 | An all-even $n$-set in $\mathbb{R}^3$ (or $\mathbb{C}^3$) yields all-even $n$-sets in $\mathbb{F}_p^3$ for infinitely many primes $p$ | [Proofs](Proof.md), Section 3 |

## What is new and what is known

* Known: the notion, the question, the existence of all-even sets in $\mathbb{R}^2$, and Proposition 1.1 are in [KN1]; [KN2] constructs line-all-even sets in all dimensions and again states that the existence of all-even sets in $\mathbb{R}^3$ is open.
* New as far as we know: Theorem 2.1, Lemma 3.1 and Theorem 3.2 (and the easy Proposition 1.2). These are short partial results; the main question is not touched.

## Open questions

* Does a finite nonempty all-even set exist in $\mathbb{R}^3$?
* For which odd primes $p$ does $\mathbb{F}_p^3$ contain an all-even set, and of which sizes? In characteristic $2$ the question degenerates ($\{0, e_1, e_2, e_3\} \subset \mathbb{F}_2^3$ is all-even).

## References

* [KN1] D. Kalmanovich, G. Nivasch, *All-even sets in $\mathbb{R}^2$ and $\mathbb{R}^3$*, arXiv:2610.38864.
* [KN2] D. Kalmanovich, G. Nivasch, *Line-all-even sets in all dimensions*, arXiv:2612.11566.
* [Ne] J. Neukirch, *Algebraic Number Theory*, Springer, 1999.
