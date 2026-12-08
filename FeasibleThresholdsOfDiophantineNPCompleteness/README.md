# FeasibleThresholdsOfDiophantineNPCompleteness

**Status: written proof, not independently audited.**

The undecidability theory of Diophantine problems found five partitions that survive the Myhill collapse: the ladder above Σ₁, the degrees below 0′, the source (arithmetic versus Galois), uniform versus fixed shape, and thresholds. Which of them have NP-level analogues with content, given NP = D (Yu, hexagon 2612.00279)?

## Results

| # | Statement | Status |
|---|---|---|
| 1 | One unknown, any degree, over Z or N: in P | KNOWN (LLL) |
| 2 | Shape (2 unknowns, degree 2) over N is NP-complete; so the unknown threshold over N is exactly 2 | KNOWN (Manders–Adleman + Lagarias) |
| 3 | Over Z: positive-definite quadratics in 4 unknowns are NP-complete; binary quadratics over Z are in NP | PROVED |
| 4 | Product systems: H₀(Z) ∈ P, H₀(N) NP-complete, H₄(Z) NP-hard | PROVED (4(c) new; 4(a), 4(b) KNOWN) |
| 5 | Degree threshold for NP-hardness is exactly 2 (H10: decidable at 2, undecidable at 4) | PROVED from cited results |
| 6 | Over C, R and fixed F_q every fixed shape is in P while the uniform problem is NP-hard; over Z a fixed shape of degree 2 is NP-complete | PROVED from cited results |
| 7 | The ladder: Σ^p_k = alternating bounded Diophantine definitions with one fixed polynomial | PROVED (direct from NP = D) |
| 8 | Every p-m degree in NP contains a Diophantine value set; NP-intermediate ones exist iff P ≠ NP | PROVED (from item 1 of PolynomialIsomorphismOfDiophantineEncodingsOfNP and Ladner) |
| 9 | Definite quadratics in 2 or 3 unknowns over Z; H₂, H₃ over Z (H₁: see update below) | OPEN |

## Reading

Thresholds and the uniform/fixed-shape axis have real content at the NP level, and they separate Z from fields: over fields hardness comes only from the number of unknowns, over Z a fixed shape of degree 2 is already complete. Nonnegativity is what costs unknowns over Z (2 unknowns over N, at most 4 over Z). The NP thresholds (2 unknowns over N, degree 2) sit far below the undecidability thresholds (9 unknowns over N, 11 over Z, degree 4). The ladder and the lower degrees carry no Diophantine content at this level: they are the polynomial hierarchy and Ladner's theorem.

## Known versus new

Known: Manders–Adleman; Lagarias's NP membership for binary quadratics; LLL; Hermite normal form (Kannan–Bachem); integer programming (Karp, Papadimitriou); Basu–Pollack–Roy; Siegel and Grunewald–Segal; Skolem; Sun; Matiyasevich; Ladner; Gauss. Not found in the literature: item 3 (definite, 4 unknowns over Z), item 4(c), and the reading of the uniform/fixed axis as a field-versus-Z phenomenon. Each is short given the cited inputs.

## Weakest step

Items 2–4 use the Manders–Adleman reduction and Lagarias's certificates as black boxes. Item 6 over C for systems uses the effective Nullstellensatz in a fixed number of unknowns in its standard form.

## Open questions

- NP-hardness of definite quadratic equations in 2 or 3 unknowns over Z (the binary definite case is a class-group question once the integers are factored).
- NP-hardness of H₂(Z), H₃(Z) under deterministic reductions; NP membership of H_n(Z) for n ≥ 2.

**Update.** The companion package NPHardnessWithOneParameterOrOneProduct proves that H₁(Z) is in NP and NP-hard under Las Vegas reductions. It is therefore NP-complete under Las Vegas reductions, and H₁ with bounded unknowns is NP-complete deterministically. That package states product constraints as l·l′ = l″ with affine forms. This is equivalent to the z_i z_j = z_k form used here, because new unknowns equal to the forms can be added by linear equations. So the product threshold for NP-hardness over Z is exactly 1 under Las Vegas reductions; under deterministic reductions it is between 1 and 4.
- The least number of unknowns of a fixed polynomial whose value set is NP-complete with polynomial-height witnesses (the reductions of unknown counts used for H10 blow witnesses up exponentially).

## Credits

K. Manders, L. Adleman; J. C. Lagarias; A. K. Lenstra, H. W. Lenstra, L. Lovász; R. Loos; R. Kannan, A. Bachem; R. Karp; C. Papadimitriou; S. Basu, R. Pollack, M.-F. Roy; C. L. Siegel; F. Grunewald, D. Segal; T. Skolem; Z.-W. Sun; Y. Matiyasevich; R. Ladner; C. F. Gauss; N. T. Sardari (related conditional results); Yu (NP = D).

Files: Proof.md.
