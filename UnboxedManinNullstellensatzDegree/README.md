# Unboxed Manin bilinear systems: Nullstellensatz degree is linear

**Status:** written proof, not independently audited.

This package continues BoundedManinProofComplexity. For a fixed nonzero integral bilinear map B, the Manin system S_φ is the feasible Manin compiler applied to a 3-CNF φ (package FeasibleManinBilinearSystems). It has no solution over C when φ is unsatisfiable. The earlier package proved the lower bound on the refutation degree without the box and left the upper bound open. This package proves the matching upper bound.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | The frame of S_φ has inverses that are linear in its variables. A left inverse comes from the frame rows in degree 2; the right inverse is derived in constant degree, since the dimension is constant. Every row is frame-equivariant modulo the frame rows. | PROVED |
| 2 | Lifted readouts p(λ(normalised Z_t)) are exact idempotents modulo the local ideals. The clause polynomials of φ in these readouts lie in the local ideals with constant-degree certificates. This removes the gap between an ideal and its radical. | PROVED |
| 3 | Main theorem. Over every field of characteristic 0, and of characteristic p outside a finite set depending on B, the NS and PC degrees of refuting the unboxed system Alg_∞(S_φ) are Θ(deg φ). Precisely, (deg φ − c)/3 ≤ deg ≤ c′·deg φ + c. | PROVED |
| 4 | Corollary. There are explicit B-systems with O(n) unknowns and no complex solution whose Hilbert Nullstellensatz certificates over Q need degree Θ(n). Kollár's bound is 2^{Θ(n)} for systems of this shape. | PROVED (lower bound uses cited 3-CNF bounds) |

## Known versus not found

- **Known:** the 3-CNF degree lower bounds (Alekhnovich–Razborov; Ben-Sasson–Impagliazzo), the effective Nullstellensatz, and the lower half of the transfer (earlier package).
- **Not found in the literature:** the frame-normalisation and idempotent-lifting argument that gives the upper bound without box axioms.

## Weakest step

The local semantics (Fact 1.2) is read off from the earlier package's proof that S_φ has no solution over characteristic-0 fields. That proof relies on the frame lemma and the centre compiler of the feasible Manin package, which were not re-derived. The constants are not explicit.

## Open questions

- Explicit constants, and whether the exceptional set of characteristics can be removed.
- Size, as opposed to degree, of PC refutations without box axioms. No size–degree tradeoff is available without Boolean axioms.

## Credits

N. Galesi, J. A. Grochow, T. Pitassi, A. She (algebraic proof complexity of tensor isomorphism); M. Alekhnovich, A. Razborov; E. Ben-Sasson, R. Impagliazzo; J. Kollár; F. Manin (Conjecture 7.2 and its source).
