# Free-loop cancellation at every prime for twisted infinite loop targets

If two finite homotopy types have equivalent free loop spaces, are they equivalent? The written proof answers yes for finite disjoint unions of torsors over a finite classifying space under bundles of infinite loop spaces. This covers all 1-types, connected types with one higher homotopy group, and connected types whose universal cover lies in a stable range, with arbitrary fundamental group and action, at every prime including 2. The method replaces ℓ-adic extrapolation by a real growth argument: torus mapping counts are finite rational combinations of products of n^binom(j,r), and such a function is determined by its values for large j. On the same class this gives a closed formula and a positive answer to the expolynomiality question in [Yanovski](https://arxiv.org/abs/2303.02603). The unrestricted case is reduced to that question for p-spaces and remains open.

**Status:** written proof, not independently audited. No Lean formalization. Priority has not been systematically checked.

- [Proof.md](Proof.md)
- [ExpolynomialityAttack.md](ExpolynomialityAttack.md): partial results on the general question. A new unstable expolynomial example at the prime 2, exact data for the first open case, and the two-primary congruence method extended to every height below 136279841, with its limit expressed through binary digit sums of multiples of primes. The general question remains open.

Credit: the extrapolation of torus counts to homotopy cardinality is due to Lior Yanovski. Weighted reconstruction of finite homotopy types is related to work of Reutter and Schommer-Pries ([arXiv:2206.10031](https://arxiv.org/abs/2206.10031)).
