# An elementary proof of the A372394 Jacobi determinant theorem

For odd m, form the Jacobi matrix with numerator i^2+5ij+5j^2 and remove the coordinates 0, 1, and -1. Its determinant is zero when m is a sum of two squares and m is 13 or 17 modulo 20. Its determinant has a common divisor greater than one with m when m is 11 or 19 modulo 20. [OEIS A372394](https://oeis.org/A372394)

The elementary proof uses the Dickson identity for x^5+5x^3+5x under the substitution x=z-z^{-1}. A coefficient extraction against the formal derivative of the substitution isolates the quarter and three-quarter coefficients. After substitution the relevant exponents are excluded by congruences. Those vanishings yield prime-field kernel vectors, which extend to the composite cases by the Chinese remainder theorem. The exact theorem was previously proved by Li and Yan using complex multiplication. [Li and Yan, Theorem 1.1(f)](https://arxiv.org/abs/2608.08509)

Compile A372394.lean and then AuditA372394.lean in a Lean 4.33.1 project with Mathlib revision 0df444a360eaa60ab8c11dca51a86af692955474. The proof uses only propext, Classical.choice, and Quot.sound.
