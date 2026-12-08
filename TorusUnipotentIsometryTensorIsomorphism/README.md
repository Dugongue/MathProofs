# Tensor isomorphism under isometry groups with a large torus

**Status:** written proof, not independently audited.

This package addresses the easy side of Question 7.5 of Chen–Grochow–Qiao–Tang–Zhang: tensor isomorphism under Isom(B) for a bilinear form B that is neither symmetric nor skew-symmetric.

## Main result

The asymmetry σ = B⁻¹Bᵀ determines the reductive part of Isom(B). If every Jordan size occurs at most once per eigenvalue, the reductive part is a torus, of dimension up to about n/2. In large characteristic this torus costs nothing.

## Results

| # | Statement | Status |
|---|---|---|
| A | Orbit problem for D ⋉ U over F_q: D a diagonalisable group with characters given, U = exp(𝔫) unipotent with associative nilpotency index ≤ p. It is in deterministic polynomial time. The method is a D-equivariant canonical form for U-orbits (row-echelon reduction along the U-filtration in an adapted weight basis), followed by Smith normal form and power-residue tests, with no discrete logarithms. | PROVED |
| A′ | The same holds when D splits only over F_{q^ℓ}, with time poly(…, ℓ). Rationality of orbits follows from Lang's theorem, since unipotent stabilisers are connected. | PROVED |
| B | Assume p ≥ 3n and that every Jordan size of σ occurs at most once per eigenvalue. Then TI_{Isom(B)}, for all the mode-wise actions on 3-tensors, is decidable in time poly(n, ℓ, log q), where ℓ is the splitting degree of σ. The algorithm is Las Vegas in general, and deterministic when σ splits with known eigenvalues. | PROVED (Taft's theorem quoted) |
| C | Enumerating only the nonabelian part of the Levi factor gives polynomial time whenever that part has dimension O(log n / log q), with a torus of any size. This strictly extends the earlier criterion, which bounded the whole Levi factor. | PROVED |
| — | Generic forms. Quasi-polynomial time follows for most forms under the uniform-Frobenius heuristic, via Erdős–Turán. | HEURISTIC |
| — | Non-split tori with large ℓ; characteristic p < 3n; nonabelian Levi factors of intermediate size, or GL_m over large-degree fields. | OPEN |

## Known versus not found

- **Known:** TI_{Isom(B)} ⊆ TI (CGQTZ Thm 1.10); the Riehm–Gabriel normal forms; Taft's theorem; Smith normal form; the Lazard correspondence; Luks's polynomial-time methods for solvable matrix groups, which give membership rather than orbit canonical forms.
- **Not found in the literature:** the equivariant canonical-form reduction for torus ⋉ unipotent orbit problems, and its application to Question 7.5.

## Weakest step

The *-stable Wedderburn complement (Taft) and its effective computation are quoted, not re-derived. The large-characteristic hypothesis p ≥ 3n is essential to the method.

## Credits

Z. Chen, J. A. Grochow, Y. Qiao, G. Tang, C. Zhang (Question 7.5); C. Riehm and P. Gabriel (normal forms); E. J. Taft; M. Lazard; R. Kannan and A. Bachem; E. M. Luks; P. Erdős and P. Turán.
