# HasseBarrierAndUniformityForFewUnknownDefinitions

**Why four unknowns: lower bounds and barriers for Diophantine definitions of non-integrality.**

Sun (Hexagon 2612.00791) defines Q \ Z over Q with 4 unknowns, and K \ O_S over every global field with 4 unknowns. This package proves matching structural lower bounds. One unknown never suffices: a 1-unknown Diophantine set is thin or cofinite, so 2 ≤ δ(K \ O_S) ≤ 4 over every number field. The *Hasse barrier*: K \ O_S cannot be covered by a thin set together with finitely many families that satisfy the Hasse principle and close up under v-adic limits. Hence no definition of Q \ Z, or of K \ O_S, comes from a single equation that is quadratic in the unknowns (with any number of unknowns), from cyclic norm equations, or from fibres that are quadrics, Severi–Brauer varieties, del Pezzo surfaces of degree ≥ 5 or conic bundles with ≤ 3 degenerate fibres. A 2-unknown definition would need a genus ≥ 1 fibration covering a non-thin set. Sun's Châtelet surfaces, with 4 degenerate fibres, are therefore the first admissible conic-bundle shape. The *uniformity barrier*: no single polynomial, with any number of unknowns, defines Z or K \ O_K existentially in all number fields (by Chevalley over Q̄), or in all totally real fields (by Fried–Haran–Völklein and J. Robinson over Q^tr). So the totally real definitions of Bhargava–Burungale and the 4-quantifier universal definitions of Sun must depend on the field, even though Sun's count of 4 is uniform. Finally, the affine Nullstellensatz of Hexagon 2612.00844 makes inclusion of solution sets of τ-linear systems over C_∞[[T]] decidable in the regular case, and regular affine equations are always solvable.

## Results

| # | Statement | Status |
|---|---|---|
| A | A subset of a number field K that is Diophantine with one unknown is thin or cofinite. Hence O_S, K \ O_S, Z, N and Q \ N are not Diophantine with 1 unknown, and 2 ≤ δ_K(K \ O_S) = ρ_K(O_S) ≤ 4 for all K and S | PROVED (upper bound from 2612.00791) |
| B | Hasse barrier: K \ O_S ≠ T ∪ L_1 ∪ … ∪ L_m with T thin and each L_j the solvability set of a family obeying the Hasse principle and v-adic closure off a finite set | PROVED |
| B1 | K \ O_S is not Diophantine through any F that is quadratic in the unknowns (any number of unknowns), nor through products of such F, nor through cyclic norm equations; O_S has no universal definition that is quadratic in the bound variables | PROVED |
| B2 | Every 2-unknown definition of K \ O_S has a component with geometrically irreducible generic fibre of genus ≥ 1, and these components cover a non-thin set | PROVED |
| B3 | In a 3-unknown definition, fibres that are quadric surfaces, dP≥5, Severi–Brauer surfaces or conic bundles with ≤ 3 degenerate fibres contribute only "local" and thin sets | PROVED (uses cited Hasse principle and rationality for these classes) |
| B2′ | Under Bombieri–Lang, the genus ≥ 1 part in B2 must come from genus-one fibrations or from surfaces not of general type | CONDITIONAL on Bombieri–Lang |
| C1 | No F ∈ Z[x, y] defines Z, O_K or K \ O_K existentially in every number field of a cofinal family | PROVED (elementary; possibly folklore) |
| C2 | No F ∈ Z[x, y] defines Z existentially, or O_K universally, in every totally real field of a cofinal family | PROVED (uses Fried–Haran–Völklein and J. Robinson) |
| D1 | For left ideals of C_∞[T]{τ} with algebraic coefficients, inclusion V(J_1) ⊆ V(J_2) of solution sets in C_∞[[T]] is decidable when rad(J_1) is regular, and the rank is computable | PROVED (from 2612.00844) |
| D2 | A regular affine equation PX = F is solvable in C_∞[[T]] for every F | PROVED |

Status: written proof, not independently audited.

## Open questions

1. Is δ_Q(Q \ Z) equal to 2, 3 or 4?
2. Is Z Diophantine over Q through a single quadratic equation, or through finitely many conic families? The barrier does not apply to Z.
3. Is there, for each degree d, a single polynomial defining Z, or K \ O_K, in all number fields of degree ≤ d?
4. Is inclusion of solution sets of affine equations decidable without regularity? Is rationality of L-functions of affine equations decidable?
5. Recount the product-system threshold (3 ≤ m* ≤ 99) and the H10(Q) unknown count (27) using the four-natural-unknown representation of Sun–Xie.

## Credits

- Hexagon 2612.00791, Z.-W. Sun, "Q \ Z is diophantine over Q with 4 unknowns".
- Hexagon 2612.00844, "A Nullstellensatz for affine equations", and Hexagon 2612.00843, "L-functions of affine equations: rationality and a Lefschetz trace formula" (D. Niedbala Giraudin, sponsor; AI-generated, declared unchecked). Questions of A. Grishkov and D. Logachev.
- Hexagon 2612.00568, Z.-W. Sun and J. Xie, "On Hilbert's tenth problem with 4 or 5 unknowns"; Z.-W. Sun, arXiv:2610.20691.
- M. Bhargava and A. Burungale, arXiv:2611.16130 and arXiv:2612.08971 (Z Diophantine in Q and in totally real fields).
- Our decidability-frontier paper, Hexagon 2612.00860.
- Classical inputs: Hasse–Minkowski; the Hasse norm theorem; J.-P. Serre (thin sets, Hilbert irreducibility with approximation); S. D. Cohen; C. Chevalley; M. Fried, D. Haran and H. Völklein; J. Robinson; V. A. Iskovskikh; J.-L. Colliot-Thélène, J.-J. Sansuc and P. Swinnerton-Dyer; R. Rumely; N. Daans; J. Koenigsmann; B. Poonen.
