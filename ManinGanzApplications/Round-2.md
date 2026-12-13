# The rolling 1,000 · second four-worker pass

[Offline proof reader](Reader.html) | [Browse the active questions](Current-1000.html) · [Active CSV](Current-1000.csv) · [Archive](Archive.csv) · [Reserve](Reserve.csv) · [First pass](README.md)

Download the HTML files and open them locally to read the formulas and search the catalogue.

On 12 December 2026 we moved 11 more questions to the archive. Three have complete proposed arguments in this pass and eight have matching external answers. Including the [first pass](README.md), the archive holds six proposed proofs and nine external answers. We added 15 replacements with IDs 1001–1015 and kept 16 sourced candidates in reserve.

A draft awaits independent mathematical review. External answers include recent preprints whose statements match the catalogue question. We have not audited all their proofs. No priority, publication or new Lean verification is claimed. Open status in the active list and reserve remains provisional. Four workers targeted selected questions in analysis and probability, geometry and groups, arithmetic, and combinatorics and computation. This pass did not independently reassess every active problem.

## Three proposed answers

| ID | Result | Key step to check |
|---|---|---|
| [459](R2-Analysis-BV.md) | **No.** A continuous compactly supported BV function has singular variation 2 and rescaled fractional Laplacian norm tending to 0. | Prescribe zero at square binary positions. Deleting tiny neighborhoods makes contributions from different digit blocks disjoint with vanishing normalized error. |
| [696](R2-Analysis-Signatures.md) | **Yes.** The expected stopped Brownian signature determines its law among integrable geometric rough-path signatures. | Shuffle products give an isometry of the spans of coordinates in square-integrable random variables. It transports analytic continuation from the Brownian side to the competitor. |
| [744](R2-Geometry-Steiner.md) | **Yes.** A sequence of rotations works for all compact starting sets, even those of zero volume. | Moments of positive-radius neighborhoods follow products of orthogonal projections up to summable errors. A common sequence of rotations aligns all products. |

## What the decision questions revealed

The strongest direct use of undecidability is in the additional results on [459](R2-Analysis-BV.md) and [744](R2-Geometry-Steiner.md). On the explicit program-indexed family in the first note, existence of the limit is equivalent to finiteness of an enumerated set. For the second, even computable directions can produce a noncomputable limiting diameter. For rational directions in another family, collapse to a point is equivalent to infinitude of an enumerated set. These are distinct from the main analytic and geometric arguments.

* [592 · Six-regular graphs](R2-Critical-graphs.md). [Chan's example](https://doi.org/10.7910/DVN/PULBFB) settled existence. Our extension gives a family at every order 60 + 40j for j ≥ 0 and excludes abelian Cayley graphs. Run [the verifier](Check-Dirac.py) with Python without optimization to check the full Boolean matrix identity.
* [807 · Flat tori](R2-Geometry-Tori.md). [Colbrook's counterexample](https://clopen.solutions/submissions/aim-1019-flat-torus-log-sobolev-aim1019/v1/) settles the listed equality. Our draft gives two-sided estimates for the optimal coefficient to arbitrary precision. This does not decide exact equality.
* [1003 · Symmetric rendezvous](R2-Rendezvous.md). Successive finite minima give a geometric error bound. Every optimal law needs exponentially many distinct visit patterns. The formula for the optimum remains open here.
* [883, 979, 987 · Shared primes](R2-Number-Shared-Primes.md). The three arguments depend on Theorem A of the [December 11 Vojta manuscript](https://raw.githubusercontent.com/openai/math/main/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex). They stay active pending verification of the input. The same note gives partial bounds for 945 and 996.

## External results located this pass

| ID | Match to the question |
|---|---|
| 5 | [Alekseev, Liu and Thom, Corollary C](https://arxiv.org/pdf/2609.37761#page=3) give a non-hyperlinear group. |
| 445 | [Hu and Zhou, Theorem 1.7](https://arxiv.org/pdf/2612.09239#page=6) characterize the Bloch-norm closure by a boundary statistic. |
| 460 | [Ma, Lu and Zu, Theorem 1.2](https://arxiv.org/pdf/2611.20559#page=3) give a basis at p = 1 under the Bohr identification. |
| 539 | The [logarithmic lower bound](https://arxiv.org/pdf/2609.26401#page=2) is credited to Gyárfás, Komlós and Szemerédi. A stronger extremal problem remains separate. |
| 592 | [Chan](https://doi.org/10.7910/DVN/PULBFB) gives an order-60 graph. |
| 731 | [Li and Wu](https://arxiv.org/abs/2612.11276) exclude three such disjoint planar domains. |
| 767 | [Howe, Huffman, Kohlmeyer and Kruer](https://hexagonmath.org/pdf/2611.00766v1#page=1) report the subexponential bound in a draft pending expert verification. |
| 807 | [Colbrook](https://clopen.solutions/submissions/aim-1019-flat-torus-log-sobolev-aim1019/v1/) disproves the spectral-gap equality. |

## Keeping 1,000 active

The [catalogue](Catalogue.json) stores each original statement, evidence, stable ID, archive event and the ordered reserve. The [maintenance script](maintain.py) runs locally when a reviewed batch is ready. No background service is required.

1. Before each closure, find and review fresh problems. Compare mathematical meaning across all three lists. Exact title, question and source URL checks alone miss rephrasings. Top up the reserve by at least the number of closures. Recheck the candidates at the front of the queue.
2. Prepare a UTF-8 JSON object with an ISO calendar date in `date`, an `add` array of candidates using the same keys as the reserve, and a `retire` array of four-element arrays. Each event lists the active integer ID, either Draft or External, the result summary and an HTTPS evidence URL or local proof filename. Each replacement gets the next unused ID. The archive stores both IDs. Conditional and partial work remains active.
3. Run `python maintain.py batch.json` in the extracted directory. Validation precedes the canonical file replacement. Insufficient replacements or duplicate records abort the batch. Running `python maintain.py` alone validates the catalogue and rebuilds the browser and three CSV files. The [original edition](Open-problems.html) remains fixed.

