# Isomorphism, stabilizer orders and orbit characters

These are mathematical proofs. The amplification results are implications. They do not settle unrestricted graph or finite-field tensor isomorphism in UP. The promised order information in the entropy results is part of their hypotheses.

## Results and scope

* [Tensor decomposition and amplification](Tensor.md) proves unambiguous recovery of the indecomposable subspaces of a concise tensor of fixed order at least three. The computational problem is polynomial-time equivalent to squarefree finite-field polynomial factorization. A single comparison bit on sufficiently separated same-format orders suffices for ordinary isomorphism. Two equal-format estimates on concise indecomposables suffice for ordinary isomorphism under a sublinear logarithmic error bound in total dimension, allowing a field-size factor and arbitrary common normalization. Even estimates of special-linear orders suffice for that ordinary comparison. Exact orders and determinant-corrected transporters follow under an additional bound on the prime-to-characteristic parts modulo scalars of the individual block stabilizers.
* [Common extensions and graph orders](Local.md) gives the boundary intersection reduction, separates local and coupling errors, and constructs coupling of logarithmic size asymptotic to $n\log n$ with exact local actions. Even a single unambiguous comparison on sufficiently separated graph orders on dense regular graphs of diameter two suffices for exact orders, strong generators and search on all graphs. An analogous equivalence for general boundary intersection uses only orders of intersections with matching stabilizers.
* [Scores, tournaments and counting](Classes.md) separates polynomial bit length from polynomial value. The former one-sided score class is all of NP. The latter gives EP and SPP, and its total version admits a parallel query characterization. A single positive power-of-two total-path count can encode an optimum and a chosen output bit with any prescribed polynomial spacing between logarithms.
* [Orbit characters](Orbits.md) gives a graph encoding whose only extra automorphisms are the scalar kernel. It realizes nonisomorphic but Gassmann-equivalent **actual tensor stabilizers** over every finite field, for both GL and SL. The graph cycle-index comparison is related to [Grochow and Urisman](https://arxiv.org/abs/2606.26244).
* [Two directions of entropy comparison](Entropy.md) proves both NISZK directions from an interval of ratio below two with inverse-polynomial logarithmic slack for the order allowing exchange of the two inputs. On that promise graphs also have unambiguous certificates for both answers, as do specified matrix stabilizers. This yields doubly efficient statistical zero-knowledge batching in both directions on those strata.

## Qualifications on the underlying statements

| Statement | Precise scope |
| --- | --- |
| 1.1 | The decomposition is unique as a set of embedded summands. Ordering and bases need conventions. The coarse estimator is a hypothesis. |
| 1.2 | Preserving each intersection only in the later window does not define the earlier restriction action. Use two-sided boundary preservation, or intersection on the full domain. |
| 1.3 | The defect identity uses restrictions of actual node stabilizers. A power rule on connected inputs forces exactness there. Mixtures need a further rule. |
| 1.4 | The exponent in the time substitution depends on the size parameter. Dense tensor bit length, total dimension and field size must be distinguished. |
| 2.1 | The published winner problems ask for existence. A conversion handles the output bit. A universal co-unambiguous second-level bound for the entire tournament class does not follow from the always-winner argument. The counting placements need separate proofs. |
| 2.2 | Arbitrary total-path differences give GapP. Splitting selected leaves gives precisely #P. The language statements concern characteristic functions. |
| 2.3 | Use actual conjugacy classes. Joint rational canonical forms suffice for GL and can miss splitting in SL. A pair of abstract subgroups by itself need not be a pair of tensor stabilizers. |
| 2.4 | Known individual orders give the nonisomorphism direction. Rigid SL is unambiguous even without a deterministic enumeration of roots of unity. |
| 2.5 | The three-way UP equivalence quantifies over presentations. Recognizing the positive winner of a specified presentation is a separate requirement. |

Throughout, FUP for a total function means exactly one accepting path on every input. For a promise the requirement is on its domain. No priority assertion is intended.
