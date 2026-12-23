# Circuit lower bounds for canonization and algebraic orbits

These informal proofs apply three quantitative results of Claude, [P Does Not Have Circuits of Linear Size](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/p-needs-superlinear-circuits.pdf), December 2026. The results below are conditional on the stated inputs from that manuscript. We make no claim of an independent verification of the source or of priority. All lower bounds allow nonuniform Boolean circuits and, where discussing ordinary gates, quantum circuits with advice in the source model.

## Main result

[Canonization](Canonization.md) gives a total equivalence relation with a linear-size complete invariant whose individual bits depend on only constantly many input bits. There is a polynomial-time canonical form. Yet at every sufficiently large length, choosing any fixed representative consistently needs superlinear circuit size, already on a distribution supported on classes of size two. Parallel copies give an almost optimal guessing bound for lists of representatives.

The distinction is between naming a class and selecting a member. In one description of the class the first linear system has already been solved, and in the other the second has. Each description exposes both right sides locally. Agreeing on one description forces some inputs to supply a solution they were never given.

## Other consequences

* [Orbits](Orbits.md) gives a common two-type distribution for seven problems. Alternating three-forms have slice rank at most three. Every negative instance of the square-zero conjugacy test has Polynomial Calculus refutation degree exactly three.
* [Quadratics](Quadratics.md) realizes the predictor bit as the type of a nonsingular quadratic space and as the abstract isomorphism type of a special 2-group. The sign can be read from the number of elements squaring to the identity.
* [Witnesses](Witnesses.md) separates the constant isomorphism type from the difficulty of returning specified witness coordinates on rigid trees and associative algebras.
* [Translations](Translations.md) unifies the two signed-sum tasks in a partial orbit question for elementary abelian permutation groups.

## How the source enters

The [source statements](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/statements.tex) distinguish three stages. First, the diagonal argument forbids halving universal invariant sums. Rewriting crossings and equalizing loads saves wires, and cheap translations and look-ups would respectively restore bounded degree and convert the network back into gates. The resulting simultaneous obstruction drives the partial orbit theorem.

Next, the oracle simulation, one-level predictor construction, oracle removal and quantum-to-signed-sum argument yield the [permutation estimate](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/quantum.tex). We use the one-level case for quadratic forms, and the same sorting identity in both directions for witnesses. Predictions with exponentially small correlation matter here because a fresh random parity converts exact recovery probability into correlation.

Finally the [linear systems argument](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/systems.tex) uses the multilevel estimate, a high-rank Fourier coefficient and a change of basis to control a mean square. Conditioning this bound on invertibility and randomizing the right side gives the inversion estimate behind canonization. A bordered matrix instead preserves its hidden parity and transfers it to orbit problems. These uses need more than the headline existence of a hard language in P.

The input conventions differ across the proofs. In particular, a fixed sparse template, an indexed list and a full structure table have different lengths. No exponent or starting length is given numerically.
