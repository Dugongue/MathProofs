# Complexity reductions through geometric witnesses

Research notes, 14 December 2026

The main aim is to produce one target instance from one source instance without knowing a solution. Each proof must also return from any permitted target solution, including a limiting or approximate one where the problem allows it. All complexity conclusions here are proposed mathematical arguments. They have received internal cross-checks and finite tests. They have not received independent publication review or proof-assistant verification. Priority remains provisional.

## Which published questions do the proofs address?

The following table separates named questions from extensions. Items in the same row share a reduction or a substantial part of one. Here $\exists\mathbb R$ is the complexity class of deciding real polynomial feasibility, including Boolean combinations and inequalities. A proof of completeness gives NP-hardness as well. No strict separation between NP and this class is assumed.

| Published question | Proposed conclusion | Main proof |
|---|---|---|
| [Lee and Watrous, conclusion 3](https://arxiv.org/pdf/1902.03164#page=18), mixed-unitary detection | Strong NP-hardness by a single polynomial-time mapping, including the two-sided inverse-polynomial promise. | [Mixed-unitary channels](quantum/Mixed.md) |
| [Same item, separable-state analogue](https://arxiv.org/pdf/1902.03164#page=18) | Strong mapping NP-hardness for inverse-polynomial weak membership, including a whole ball of YES states and NO states separated from every separable state. | [Separable states](quantum/Proof.md) |
| [Lee and Watrous, conclusion 2](https://arxiv.org/pdf/1902.03164#page=18), mixed-unitary side | NP-hard even with an absolute constant NO separation simultaneously in diamond norm, normalized Choi trace norm and raw Choi operator norm. The YES channel is mixed-unitary with an inverse-polynomial interior guarantee. The promise problem has an NP verifier. | [Constant gap](quantum/Gap.md) |
| [Real constrained invertibility, A-Open7](https://arxiv.org/pdf/2407.18006#page=84) | $\exists\mathbb R$-complete even though only zero positions in a matrix and its inverse are prescribed. Includes an interleaving distance gap of one versus three. | [Completion and inversion](geometry/Proof.md) |
| [Entrywise low-rank approximation, A-Open8](https://arxiv.org/pdf/2407.18006#page=85), $p=1$ | $\exists\mathbb R$-complete for the strict unweighted threshold and input rank. This covers the mathematical decision task [Q015](https://codingthrust.github.io/problem-reductions/open-questions/entrywise-l1-low-rank-approximation.html). Other exponents require separate treatment. | [Absolute error](spectral/Absolute.md) and [strict sign, §5](spectral/Proof.md) |
| [Hadamard decomposition, A-Open9](https://arxiv.org/pdf/2407.18006#page=85) | $\exists\mathbb R$-complete for both exact ranks and upper bounds. One rank can be any fixed value at least two. There is also a binary equal-rank construction. | [Two affine charts](geometry/Two.md) and [projective incidence](subrank/Hadamard.md) |
| [A27, symmetric restriction](https://arxiv.org/pdf/2407.18006#page=47) | $\exists\mathbb R$-complete at zero eigenvalue for fully symmetric rational order-three arrays. Also complete at eigenvalue one with Euclidean unit normalization. | [Stationary points, §§2–4](spectral/Proof.md) |
| [A-Open11 and its spectral comparison](https://arxiv.org/pdf/2407.18006#page=85) | $\exists\mathbb R$-complete at value one for unit Euclidean singular triples and separately for the coordinate-square equations. The unnormalized linear-right-side version is trivial at positive values. Upper bounds on the spectral norm are complete for the complement class. | [Conventions and reductions](spectral/Proof.md) |

[A-Open10](https://arxiv.org/pdf/2407.18006#page=85) as written quantifies the approximation point itself. It reduces immediately to eigenvector existence. We include a prescribed-centre version in the same note and do not count it as a further solution of a search problem. None of these results implies that either equality of complexity classes or a hardness question for an entire range of exponents has been settled.

## What made the reductions work?

**A solution can be hidden in a prescribed average.** The quantum maps have a fixed output even though a coloring or a collection of orthogonal directions is unknown. For channels the solution can be randomized to a common second moment. For separability, fourth moments still depend on the unknown solution. Inactive product terms absorb exactly that dependence. In the reverse direction one active summand suffices. Repetition of local checks with shared variables, using the [Guruswami–Sinop gap](https://theoryofcomputing.org/articles/v009a011/v009a011.pdf#page=4), makes a constant fraction of column groups fail on far-from-colorable inputs. The constant in the channel result is $10^{-14}/706$. It is a complexity guarantee, not a practical numerical tolerance.

**Rank saturation fixes the allowed coordinates.** An identity block turns a low-rank completion into dot products. Simple images of a full basis under a tensor product map force a geometric coordinate system for Hadamard factorization. In the absolute-error problem a large repeated pivot makes any improvement by moving it cost more than the possible benefit. This last estimate preserves strict inequalities even without an inverse-polynomial numerical margin.

**The invariant must survive the permitted limit.** For [border subrank](subrank/Proof.md), a determinant identity makes the maximum three-dimensional matching number an upper bound even after taking a Zariski closure. Coordinate restrictions attain it in the labelled construction. This gives constant relative hardness gaps over every field in each fixed order at least four and for order three in characteristic two, even with maximal asymptotic subrank promised. The method leaves complex order-three border subrank open. The ordinary full-subrank problem was already covered by earlier work.

## Extensions and prior results

* Exact separability and exact mixed-unitary detection are both $\exists\mathbb R$-complete by separate continuous reductions. The [separability proof](quantum/Proof.md) includes the weak orthogonal-representation source argument and the transfer to entanglement-breaking channels and quantum states over time. The latter uses the embedding of [Hoogsteder-Riera](https://arxiv.org/abs/2610.34972). [Completely positive matrices and diagonal symmetric states](quantum/Positive.md) give another graph reduction. There is no claim here of a constant distance gap for separability.
* The [completion construction](geometry/Proof.md) uses rank two, binary observations and at most four observations per row and column. Its rank-two rigidity consequence strengthens the threshold in earlier work of [Shitov](https://www.rxiv.org/pdf/2107.0049v2.pdf) for $p=0$. We exclude the broader $p=0$ statement from the new-question count.
* [Prior candidate constructions](https://codingthrust.github.io/problem-reductions/open-questions/hadamard-decomposition.html) concern NP-hardness of Hadamard decomposition. The real completeness theorem here also covers the decision version of [the total-budget question](https://codingthrust.github.io/problem-reductions/open-questions/hadamard-total-budget.html). In the equal-width construction the output has matrix rank $k^2$. If the two ranks are $a,b$ with $a+b\le2k$, then $k^2\le ab\le(a+b)^2/4\le k^2$. Thus every feasible allocation has $a=b=k$. For membership cap the ranks by matrix dimensions and take the finite disjunction over feasible allocations. This is an extension of the same proof. We make no priority claim for the earlier NP-hardness targets.
* [The cubic spectral proof](spectral/Proof.md) treats strict and weak thresholds and characterizes exact equality without a promise. Compare [Majumdar](https://arxiv.org/abs/2605.00917) in order four. The cubic and quartic linear-space consequences are secondary results.

## Audit trail

The literature screen included the cited papers, targeted web and arXiv searches, the public challenge descriptions and a title and abstract scan of 3,972 Hexagon records. Such a screen can miss unpublished work, papers with different terminology and recent independent results. It cannot certify novelty.

The other workers checked reductions outside their own assignments. Important failure tests included unknown fourth moments, unitaries with off-block entries, incorrect tensor normalizations, simultaneous movement of both pivot copies, free allocation of a total rank budget, and extraneous orientations of the two tensor factors. The proof files give the mathematical checks. [Results.txt](Results.txt) records reproducible finite tests. Run each of the following with Python 3.10 or later, assertions enabled. No third-party libraries are required.

* [Channels and states](quantum/Check.py)
* [Completion, inversion, persistence and two-chart arithmetic](geometry/Check.py)
* [Subrank and projective links](subrank/Check.py)
* [Quartic-to-matrix construction and spectral checks](spectral/Check.py). The function `reduce_quartic(n, coefficients)` takes a dictionary of rational coefficients indexed by ordered four-tuples of zero-based variable indices and returns a rational target matrix, rank bound and strict error threshold. It implements the transformation from a homogeneous quartic. It is not a parser for arbitrary existential sentences.

These scripts stress finite parts of the constructions. They do not prove hardness by testing examples.
