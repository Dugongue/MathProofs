# Rank-two three-fold unbiased triples with a real Hadamard pair

Status: written proof, audited once; not peer-reviewed.

## Summary

A triple of four-outcome projective measurements is *three-fold unbiased* (Designolle and Farkas) if any two of its projections from different settings satisfy $XYX=\frac14X$ and any three from different settings satisfy $X(YZ+ZY)X=\frac18X$. By the preprint *Sharp universal incompatibility of three four-outcome quantum measurements* (Hexagon 2612.00398), these are exactly the reducing blocks of the most incompatible triples of four-outcome measurements, and that preprint asks for a classification, even in the smallest case where every projection has rank two (dimension $8$).

We give a complete classification of the rank-two triples in which some pair of settings is a *real Hadamard pair* (in a suitable gauge all the $2\times2$ blocks relating the two bases are $\pm I$): every such triple is equivalent to a member of an explicit three-parameter family $\mathcal F_3(r)$, $r$ a unit quaternion, built from the Sylvester matrix and the left-regular action of the quaternion units. Using trace invariants we show that this family contains uncountably many inequivalent triples, each class meeting the family in finitely many parameters. We also exhibit a second explicit two-parameter family $\mathcal F_2(\alpha,\beta)$ of rank-two triples with no real Hadamard pair, so the hypothesis of the classification is not automatic. Along the way we show that if no Bargmann-type product $J_{abd}$ is scalar, the triple can be written entirely with unit quaternions.

## Results

| Result | Statement | Where |
|---|---|---|
| Proposition 2.2 | Normal form: the 3-UM conditions reduce to (C1), (C3), (C4), and one pivot suffices | [Proofs](Proof.md), §2 |
| Proposition 3.1 | If no $J_{abd}$ is scalar, all blocks can be taken in $SU(2)$ (quaternionic triples) | [Proofs](Proof.md), §3 |
| Proposition 4.2 | Every $\mathcal F_3(r)$ is a rank-two 3-UM | [Proofs](Proof.md), §4 |
| Theorem 4.3 | A rank-two 3-UM with a real Hadamard pair is equivalent to some $\mathcal F_3(r)$ | [Proofs](Proof.md), §4 |
| Proposition 5.1, Corollary 5.2 | Trace invariants of $\mathcal F_3(r)$ are $2R_{ts}^2-1$; the family has a three-parameter set of classes | [Proofs](Proof.md), §5 |
| Propositions 6.1, 6.2 | $\mathcal F_2(\alpha,\beta)$ are rank-two 3-UMs, and for $\alpha,\beta\notin\pi\mathbb Z$ they have no real Hadamard pair | [Proofs](Proof.md), §6 |

## What is new and what is known

- The notion of $k$-fold unbiased measurements, the non-existence results for rank one and for three outcomes, and a Hadamard–Clifford construction giving one rank-two example are due to Designolle and Farkas. The connection to maximal incompatibility and a one-parameter family of rank-two examples are in Hexagon 2612.00398.
- New here: the classification of Theorem 4.3, the trace invariants of Proposition 5.1 showing that the classes form a three-parameter family, the family $\mathcal F_2$ (Propositions 6.1 and 6.2), and the quaternionic reduction of Proposition 3.1.

## Open questions

- Is every rank-two three-fold unbiased triple equivalent to a member of $\mathcal F_3\cup\mathcal F_2$?
- Is every rank-two triple quaternionic, i.e. can a scalar $J_{abd}=\omega^{\pm1}I$ occur?
- Determine the finite groups of identifications inside $\mathcal F_3$ and $\mathcal F_2$, and treat rank $m\ge3$.

## References

1. S. Designolle and M. Farkas, preprint arXiv:2609.20728 (introducing $k$-fold unbiased measurements).
2. *Sharp universal incompatibility of three four-outcome quantum measurements*, Hexagon 2612.00398.
