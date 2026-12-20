# Galois groups, infinite families and tensor products

Six informal proofs. Several results strengthen earlier arguments on residue fields, binary rank-two completion, translation orbits and Gaussian prime sums. We include the proofs needed here, including the arithmetic routines and the coordinate construction. The manuscripts have not been independently formalized or peer reviewed.

## Closed points and their conjugates

* [Splitting fields of closed points](Galois.md) gives a finite description in each degree of the maximal possible joint permutation groups on conjugates. It gives an exact maximum for mixed splitting-field composita and an eventual geometric growth law. These statements are unconditional. The algorithms use the finiteness and effective non-density inputs below. Under these hypotheses they also decide exact groups for points with a unique effective divisor in their linear system.
* [First-order decisions and infinite families](Families.md) uses those two hypotheses to handle alternating quantifiers, rational lifts through quasi-finite maps and joint Galois conditions. One finite test decides whether a given relation can hold throughout an infinite family. In particular one can prescribe a common group quotient and require its fibre products as the joint groups in every arity.
* [Binary rank-two matrices](Matrices.md) realizes a smooth open of a projective curve while preserving maximal joint Galois groups in all degrees, even in the presence of a fixed auxiliary Galois extension. This construction is unconditional. Transferring the decision procedures retains their hypotheses.

## Elliptic curves

* [Local conditions on whole orbits](Orbits.md) proves that a nonthin union of entire translation orbits can avoid a prescribed thin set and meet prescribed conditions at finitely many primes. The resulting elliptic curves are pairwise geometrically nonisogenous and have rational rank at least 18. These statements are unconditional. Effective enumeration uses effective Mordell, and the analytic rank assertion uses rank equality.
* [A single statistic for symmetric powers](Powers.md) identifies exactly the coincidences among finite mixtures of Frobenius traces, including a collision from cubic twists. One computable Gaussian width suffices for positive algebraic weights when the limiting lower values are finite. A local limiting profile handles arbitrary positive real weights. The universal finiteness assertion uses the proposed symmetric-power Riemann hypothesis.

## Tensor products

* [The square-root exponent for invertible operators](Operators.md) studies ordinary rank error when approximating a tensor product by a sum of product operators across two registers. For $n$ nonproduct factors of fixed local dimensions and sufficiently small fixed relative error, the logarithm of the required number of terms is at most $O(\sqrt n\log n)$ over every field. The matching exponent lower bound $\Omega(\sqrt n)$ uses the Euclidean prices theorem. The proof includes a bounded generation argument with auxiliary spaces and an error-dependent bound.

## External inputs

OpenAI preprints are cited by edition. Each use of a proposed theorem is conditional. The use of the rectangle construction from the Tate manuscript in the operator proof is methodological. Its lower bound requires only the Euclidean prices statement from the following list.

- [Finiteness of Tate–Shafarevich groups](https://raw.githubusercontent.com/openai/math/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/paper.pdf), Theorem 1.1.
- [Vojta’s conjecture and strong Bombieri–Lang](https://raw.githubusercontent.com/openai/math/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf), Theorem A.
- [Rank equality for elliptic curves over the rationals](https://raw.githubusercontent.com/openai/math/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/paper.pdf), Theorem 1.1.
- [Riemann hypothesis for elliptic curves and symmetric powers](https://raw.githubusercontent.com/openai/math/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Riemann-hypothesis-for-elliptic-curves-over-Q-and-their-symmetric-powers-December-19-2026/paper.pdf), Theorems 1.1 and 1.2.
- [Euclidean geometry in the asymptotic spectrum of tensors](https://raw.githubusercontent.com/openai/math/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/paper.pdf), Euclidean prices.
- [The Tate conjecture for divisors in positive characteristic](https://raw.githubusercontent.com/openai/math/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Tate-conjecture-for-divisors-in-positive-characteristic-December-19-2026/paper.pdf), §2.
