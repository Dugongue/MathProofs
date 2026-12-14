# Thin spectra, exact recovery and geometric distance

Research notes. The general transfers below are proposed proofs independent of the two Vaught preprints. The examples with exactly $\aleph_1$ classes and no perfect antichain assume both preprints. The arguments have had internal cross-checks and finite tests. No external review, formal verification or claim of priority is implied.

**Start with [Which distinctions survive approximation?](Joint.md)** Two encodings have exactly the same isometry classification and agree on the existence of elementary embeddings. In the first, the infimum of the distortion vanishes in logarithmic units for every pair. In the second, any two nonisomorphic source models stay uniformly separated. One can make this happen inside an arbitrarily small multiplicative neighborhood of Hilbert space and retain just the distance on the closed unit ball. The second encoding can also distinguish any prescribed finite sequence of increasingly fine classifications at separated scales. For a thin input all the resulting types already occur as ranges of commuting norm-one projections on a single separable space for each theory (Joint, §4).

The extra Hilbert dimension is visible to exact isometry and invisible to both pseudodistances. The balls are noncompact. The conclusions do not involve the ordinary Gromov–Hausdorff metric on compact spaces.

## What is preserved?

Let $I$ denote the countable isomorphism types of a complete first-order theory in a countable language with infinite models, and put $D=\{0,1,2,\ldots,\aleph_0\}$.

| Target | Classification obtained | Scope |
|---|---|---|
| [Simple graphs](Graphs.md) | $I$ | All countable models of one complete theory. Arbitrarily high prescribed girth, bounded diameter, three colors, all homomorphisms elementary. |
| [Rank-three matroids](Graphs.md) | $I$ | All countable models. Lines have at most three points. Representable over every infinite field. |
| [Class-two groups, local rings, Lie algebras, bilinear maps](Algebra/Proof.md) | $I\times D^2$ | All countable models after graph transfer. The two dimensions account for the entire residual freedom. |
| [Pure Banach spaces](Metric/Proof.md) and [pure metric balls](Metric/Balls.md) | $I\times D$ | All separable models. Two-sided linear distance estimates in terms of the first unmatched relation level. |
| [Unmarked affine surfaces and their rings](Surface/Proof.md) | $I$ with every isomorphism | A Borel class closed under isomorphism. Taking the whole elementary theory of one of these rings produces a perfect antichain. |
| [Countable integral bilinear systems and finite tensor charts](Algebra/Proof.md) | The space of isomorphisms of two inputs | Requires normalization, or the stated order of limits for tensor charts. Every finite and simultaneous profinite test can succeed with no integral solution. |

The [linear chord estimate](Metric/Midpoints.md) is independent of model theory. Given a small-distortion correspondence of unit balls, every selection preserves convex combinations of two points with an error at most a constant times the distortion. A common modulus of uniform convexity and one of uniform smoothness on the target side suffice. The order of the error is sharp even on a real interval.

## Where the infinitary proof enters

The external inputs are [Ackerman, Freer and Knight, *A counterexample to Vaught's Conjecture for infinitary logic*](https://arxiv.org/abs/2610.15217) and [Conant, Freitag, Harrison-Trainor and Terry, *Vaught's conjecture is false*, Hexagon 2612.01919v1](https://hexagonmath.org/2612.01919v1). The second document credits ChatGPT for the construction and writeup. The source used here is [the v1 PDF](https://hexagonmath.org/pdf/2612.01919v1), SHA-256 6fe26834ee25a0c6b3c249b0d41d75bc1d2129705dfef70b1845064118bae34a.

* Sections 1–2 use thinness to make the relevant full finite diagrams countable in number. Finite ideals of labels encode the input. The forward construction in [Graphs, §6](Graphs.md) fixes those countable tables. Uniform computability of the tables is unnecessary.
* Sections 3–4 control finite closure by a support count minus the number of points. Partial identifications and deadlines make extension possible at finite levels. The Borel construction specifies how to schedule the extensions and align the supports. The independent graph and algebra transfers use their own finite control arguments, respectively clique witnesses and a lower bound on ranks of sums of relations.
* Sections 5–6 recover eventual survivors along a cofinal path and bound the exceptional classes. The classwise correspondence in Graphs explains the padding, reverse map and countable exceptions. It gives no assertion about lifting all automorphisms through that step.
* Section 7 matches countable models on every finite vocabulary. This is what makes the first geometric encoding collapse all distances. Compressing to one graph relation before applying the norm construction reverses that effect. First-order completeness alone would be insufficient.

## Connections and checks

The surface construction develops the fixed-surface realization of structures. Its comparison with stable bundles is conditional and applies to each finite diagram separately. The integral construction uses bilinear arithmetic and the one-unit tensor-rank test. Its finite stages remember the choice schemes, with compatibility needed to recover actual infinite witnesses. The metric estimates connect the questions of distortion, choice of coordinates and complete invariants. In particular a rational projective drawing exists, yet under the thinness hypotheses no Borel drawing rule can respect all relabelings up to projectivity.

Run [Check.py](Check.py) and [Algebra/Check.py](Algebra/Check.py) with Python 3 and assertions enabled. [Recorded results](Results.txt) cover edge-deletion colorings, exact projective drawings, polynomial coefficients, sharp interval examples, small relation spaces and arithmetic recurrences. These checks probe specific finite steps. The assertions about complete theories, infinite limits and Borel complexity stand on the proofs.
