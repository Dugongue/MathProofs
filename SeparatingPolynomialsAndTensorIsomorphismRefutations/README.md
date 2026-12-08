# Nullstellensatz degree of tensor non-isomorphism: separating polynomials and arcs

**Status:** written proof, not independently audited.

This package concerns Open Question 7.1 of Galesi–Grochow–Pitassi–She, over algebraically closed fields: the right dependence on the rank r of the Nullstellensatz degree for refuting isomorphism of rank-r tensors. The known upper bound is 2^{O(r²)}. Whether poly(r) holds remains OPEN. The package brackets the degree between two geometric invariants and proves polynomial bounds on natural classes.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | NS(T, T′) ≤ 3D + 3, where D is the least degree of a polynomial vanishing on one orbit closure and not at the other tensor. D is finite for every non-isomorphic pair, because orbits are open in their irreducible closures. | PROVED |
| 2 | A format reduction to 2r × 2r × 2r, together with degree bounds for orbit closures (Heintz), gives NS ≤ 3^{6r²+1} + 3. This is a second proof of GGPS Theorem 4.1, independent of n, and it explains where the 2^{O(r²)} comes from. | PROVED (degree facts quoted) |
| 3 | Degree O(r) for pairs separated by a flattening rank, by a Koszul–Young flattening, or by a ratio of semi-invariants of degree O(r). In particular NS ≤ 3r + 6 for the unit tensor against every rank-≤ r tensor, and for any pair with different multilinear ranks. | PROVED |
| 4 | NS(T, T′) ≥ 3 + α(T, T′), where α is the supremum of e/k over arcs in GL(K((t)))³ with exact inverses, poles of order ≤ k, and approximation order e. One-parameter subgroups give e/k ≤ 3. | PROVED |
| 5 | Over F_q without field axioms, the NS degree equals the closed-field degree for every pair that is not isomorphic over the algebraic closure. This covers all non-isomorphic pairs when the stabiliser is connected. So items 1–4 transfer. | PROVED |
| 6 | poly(r) bound in general (closed-field part of OQ 7.1). | OPEN |

## Known versus not found

- **Known:** GGPS Theorems 1.1 and 4.1 and Proposition 3.1 (2-tensors need constant degree); the effective Nullstellensatz; Heintz's degree bounds; the Derksen–Makam exponential lower bounds for invariants of tensor tuples, cited as a heuristic barrier for the separating-polynomial route.
- **Not found in the literature:** items 1, 3, 4 and 5 as statements about the proof complexity of tensor isomorphism. Item 1 is elementary and may be folklore.

## Weakest step

The quoted degree bounds used in item 2. Item 4 shows that a superpolynomial lower bound needs pairs approximable along arcs that are not one-parameter subgroups; we did not construct any.

## Open questions

- Is the separating degree D, or the approximation exponent α, polynomially bounded for rank-r tensors?
- Do pairs exist with α superpolynomial in r?

## Credits

N. Galesi, J. A. Grochow, T. Pitassi, A. She; J. Heintz; H. Derksen, V. Makam; J. M. Landsberg; M. Sombra.
