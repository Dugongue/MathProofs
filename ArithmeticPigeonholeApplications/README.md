# Arithmetic pigeonhole arguments for tensors and parallel queries

The central technique is to identify several demands that **every** candidate realization must meet at once. Each prime can admit a basis and yet impose a different indispensable direction. Each graph can have an answer and yet require a common oracle transcript labeling with too few available chains. The proofs identify what is forced to coexist and bound its cost.

## Results and dependencies

| Literature question | Result in this collection |
|---|---|
| [One-entry paper, Section 12.3, Powers](https://hexagonmath.org/pdf/2612.02756v1#page=30) | **Negative.** A rank-five direct summand with four simple basis members and a rank-two fifth member has local simple bases everywhere, but its grouped square requires at least 27 terms. The proposed bound is 26, even allowing external terms. [Small construction](Format.md) and [proof](Powers.md). |
| [Section 12.3, Format](https://hexagonmath.org/pdf/2612.02756v1#page=30) | The smallest local failure has four slices. The two concise deficits can be 1 and 2, and cannot have smaller sum or maximum. [Twisted cubic proof](Cubic.md). The size of the smallest universal undecidable pencil remains unresolved here. |
| [Section 12.3, Offsets](https://hexagonmath.org/pdf/2612.02756v1#page=30) | [Unconditional reduction](Offsets.md) from rational polynomial solvability, using binary data and disjoint ordinary supports of size at most two. Computably enumerable completeness follows using the [Burungale–Bhargava field preprint](https://arxiv.org/abs/2612.08971). |
| [Beigel–Gasarch, question after Theorem 26](https://www.cs.umd.edu/~gasarch/papers/findchromnumber1.pdf#page=14) | [Exact schedule criterion](Parallel.md), with a closed formula for recursive graphs and a sharp one-round cap for highly recursive graphs. |
| [Chen–Ye, Section 8](https://arxiv.org/pdf/2506.16132#page=19) | [Family result](Subrank.md) for scalar observations of products in central simple algebras over number fields. The asymptotic subrank equals the endpoint flattening rank. The general conjectures are not resolved. |

## Two mechanisms for the power obstruction

The [four-slice example](Cubic.md) uses a determinant square class at 17. The [six-star example](Stars.md) instead has six simple directions and rank five. Six primes impose six incompatible counting demands. These demands persist in all grouped powers.

The [sector bound](Sectors.md) handles the separate difficulty that once extra terms are allowed they may lie outside the original slice space. It gives exponential lower bounds after padding by independent scalar sectors. [The transfer argument](Engine.md) combines this with the representation theorem of the one-entry paper to obtain an undecidable choice between zero excess and exponentially growing excess, with minimum rank over every prime localization in both cases.

## Scope

These are informal mathematical arguments for independent review. The named problems are identified by the questions in the linked texts. No claim is made to have excluded all later independent solutions. The arithmetic counterexamples do not assert failure of a tensor rank bound over fields. The transfer method supplies proofs when the requisite demands can be established, without an automatic classifier for arbitrary problems.
