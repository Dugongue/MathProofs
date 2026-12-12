# Büchi's problem is solved, and addition with squares is undecidable over every subring of every number field

**Status: written proof, not independently audited; uses the 41 statements of Alpöge et al. (Dec 2026) as theorems.**

## Summary

Büchi's problem asks whether there is a length M such that every sequence of M integer squares with constant second
difference 2 is trivial, i.e. consists of the squares of consecutive integers (c + i)². It appears on Wikipedia's list of
unsolved problems in number theory. Vojta (2000) showed that the Bombieri–Lang conjecture implies a yes answer. With the
uniform Bombieri–Lang statement of Alpöge et al. (Dec 2026) now a theorem, the answer is **yes**, with an explicit M that
works uniformly over all number fields of bounded degree. Our earlier package BuchiProblemUniformOverNumberFields (`a2ae318`)
proved this conditionally. Here we make it unconditional and push the logical consequence to every subring of every number
field. The positive-existential theory of (R; 0, 1, +, "is a square") is undecidable for all of them at once, by one
reduction per field.

## Main theorems

1. **Theorem 1 (Büchi's problem).** Let σ ≥ 8 and M(σ) = ack(23, σ + 1) + 8. Every Büchi sequence of length ≥ M(σ) in a
   subring of a number field of degree ≤ σ is trivial. Over ℤ: every integer sequence x_1, …, x_M with
   x_{i+2}² − 2x_{i+1}² + x_i² = 2 and M ≥ ack(23, 9) + 8 has the form x_i = ±(c + i).
2. **Corollary 4.1.** One formula defines squaring from addition and squares in every such ring:
   y = x² ⇔ y + 2ix + i² is a square for i = 1, …, M(σ).
3. **Theorem 2.** For every number field K, one computable reduction sends the halting set to the positive-existential
   theory of (R; 0, 1, +, Sq) simultaneously for **every** subring R ⊆ K: ℤ, O_K, every ring of S-integers (any S), and K.
   So that theory is undecidable for all of them. It is Σ⁰₁-complete for computably presented R, and many-one equivalent
   to H10(R).

## Table

| Entry | Status before | Ours | Basis |
|---|---|---|---|
| Büchi's problem (list: number theory, general) | open; yes under Bombieri–Lang (Vojta 2000) | **SOLVED as worded: yes**, explicit M = ack(23, 9) + 8 over ℤ and ℚ; uniform over number fields of degree ≤ σ | UniformBombieriLang (Alpöge et al.), Vojta's geometry of X_8 |
| pe theory of (R; 0, 1, +, Sq) | undecidable for ℤ (Büchi + Matiyasevich) once Büchi holds; earlier package: ℚ, quadratic, multiquadratic, all conditional | **undecidable for every subring of every number field**, one reduction per field | Theorem 1 + subring-uniform definition of ℤ (`7fb66de`; Bhargava–Burungale arXiv 2612.08971) |

## Open questions

1. A feasible M. The bound is a tower-type Ackermann value. Integer sequences of length 4 are known in infinite families,
   and to our knowledge none of length 5 is known. Is M = 5 the truth over ℤ?
2. A single M for all number fields, independent of the degree.
3. Büchi's problem for k-th powers (k ≥ 3). The analogous surfaces need their own classification of low-genus curves.

## Credits

L. Alpöge et al., 41 statements (Dec 2026), here UniformBombieriLang and AbcInequalityFields. J. R. Büchi; P. Vojta,
Diagonal quadratic forms and Hilbert's tenth problem (Contemp. Math. 270, 2000); K. Yamagishi; H. Pasten, T. Pheidas and X.
Vidaux (survey of Büchi's problem); M. Bhargava and A. Burungale (arXiv 2611.16130, arXiv 2612.08971); Y. Matiyasevich.
Earlier packages: BuchiProblemUniformOverNumberFields (`a2ae318`),
HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField (`7fb66de`).

Proofs: [Proof.md](Proof.md).
