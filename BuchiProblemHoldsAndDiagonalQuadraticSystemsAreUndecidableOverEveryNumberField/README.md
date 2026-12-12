# Büchi's problem holds, and diagonal quadratic systems are undecidable over every number field

**Summary.** Büchi's problem appears on Wikipedia's list of unsolved problems in mathematics. It asks whether there is an M such that every integer sequence x_1, …, x_M with x_{n+2}² − 2x_{n+1}² + x_n² = 2 is trivial, meaning x_n² = (x + n)². The answer is yes, with M = ack(23, 9) + 8. The same holds uniformly over all number fields of degree ≤ 8, and over degree ≤ σ with M = ack(23, σ + 1) + 8. The proof is Vojta's reduction combined with the uniform Bombieri–Lang statement of Alpöge et al. (Dec 2026). It was carried out in our earlier package BuchiProblemUniformOverNumberFields, which is no longer conditional. Combined with the undecidability of Hilbert's tenth problem over every number field, Büchi's own corollary now extends to every number field K: solvability of systems of diagonal quadratic equations Σ_j a_{ij} y_j² = e_i in K is undecidable, and so is the positive-existential theory of (O_K; 0, 1, +, "is a square"). One translation works for all fields of bounded degree.

## Main theorems

- **Theorem 1 (Büchi's problem).** Every Büchi sequence of length ≥ ack(23, σ + 1) + 8 in a number field of degree ≤ σ (σ ≥ 8) is trivial. For ℤ this is the statement on the list.
- **Corollary 2.** In K and in O_K, y = x² iff y + 2ix + i² is a square for i = 1, …, M. The formula does not depend on K.
- **Theorem 3.** For every number field K, no algorithm decides solvability in K of pure diagonal quadratic systems. The positive-existential theory of (O_K; 0, 1, +, Sq) is undecidable. Both are Σ₁-complete, and a single reduction from Hilbert's tenth problem works for all K of degree ≤ σ. Over ℤ, pure diagonal systems are undecidable as well.

## Table

| Entry | Status before | Ours | Basis |
|---|---|---|---|
| Büchi's problem (list, number theory: general) | open; known to follow from Bombieri–Lang (Vojta 2000) | **SOLVED**, M = ack(23, 9) + 8; uniform over number fields of bounded degree | UniformBombieriLang (`Lang`), Vojta's curve classification |
| Diagonal quadratic systems over ℤ (Büchi's motivation) | undecidable if Büchi's problem holds | **undecidable** | Theorem 1 + Matiyasevich |
| Diagonal quadratic systems over a number field K | known for ℚ, quadratic and multiquadratic K, conditionally | **undecidable for every K** | Theorem 1 + H10(K) undecidable (Bhargava–Burungale, arXiv 2611.16130, 2612.08971) |
| Positive-existential (0, 1, +, Sq)-theory of O_K | open | **undecidable for every K** | Theorem 1 + H10(O_K) (arXiv 2412.01768, 2501.18774) |

**Status:** written proof, not independently audited; uses the 41 statements of Alpöge et al. (Dec 2026) as theorems.

## Open questions

1. Büchi's problem for k-th powers, k ≥ 3: the classification of low-genus curves on the corresponding surfaces is missing.
2. A Büchi length independent of the degree of the field.
3. Pure diagonal quadratic systems over O_K for general K. Our reduction covers the positive-existential theory and covers ℤ.

## Credits

J. R. Büchi (the problem and the reduction); P. Vojta, *Diagonal quadratic forms and Hilbert's tenth problem* (2000); H. Pasten, T. Pheidas, X. Vidaux (survey); L. Alpöge et al. (Dec 2026, UniformBombieriLang); M. Bhargava and A. Burungale (arXiv 2611.16130, 2612.08971); P. Koymans and C. Pagano (arXiv 2412.01768); L. Alpöge, M. Bhargava, W. Ho, A. Shnidman (arXiv 2501.18774); Y. Matiyasevich.

Proofs: [Proof.md](Proof.md).
