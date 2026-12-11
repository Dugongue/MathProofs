# Single-occurrence existential Presburger arithmetic with powers is decidable

**Summary.** Consider existential sentences about (Z, +, <) with predicates for the power sets γ^N, γ in a finite pairwise multiplicatively independent set L, where each power set is used for at most one unknown. An example is ∃a, b, c, d (0 < 2^a + 3^b − 5^c − 7^d < 100 ∧ …), with any further linear constraints and Presburger unknowns. We prove that this fragment is decidable whenever the numbers 1/log γ (γ ∈ L) are Q-linearly independent. The inputs are the effective unit theorem and the effective Evertse inequality, both from the effective Subspace Theorem announced by Alpöge et al., as used in Hexagon 2612.01090, 2612.01119 and 2612.01143. The independence holds unconditionally for every L generating a group of rank ≤ 2, such as {2, 3, 6} (by Gelfond–Schneider). For triples it follows from the four exponentials conjecture, and for all L from Schanuel's conjecture. The hypothesis cannot be dropped silently: with no input at all, every "box sentence" ∃y_i ∈ γ_i^N (α_i y_0 < y_i < β_i y_0) holds if and only if the 1/log γ are Q-linearly independent. For L = {2, 3, 5} this is the Q-linear independence of log 3·log 5, log 2·log 5 and log 2·log 3, an open instance of the four exponentials conjecture. So the existential theory of (Z, +, <, 2^N, 3^N, 5^N) encodes a transcendence problem as well as a Diophantine one. Previously only two power sets were handled (Karimov–Luca–Nieuwveld–Ouaknine–Worrell).

## Results

| # | Statement | Status |
|---|---|---|
| 2.1 | Linear equations in power unknowns of distinct bases: every unknown with non-zero coefficient takes finitely many, computable values | PROVED, using (EU) |
| 3.1 | Single-occurrence sentences reduce effectively to strict linear inequality systems in power unknowns of distinct bases | PROVED, using (EU) |
| A | These inequality systems, and hence the single-occurrence existential theory of (Z, +, <, (γ^N)_{γ∈L}), are decidable when R(L) = 0, uniformly in L | PROVED, using (EU), (EE) (announced effective Subspace) and the hypothesis R(L) = 0 |
| B(a) | R(L) = 0 when L generates a group of rank ≤ 2 | PROVED (Gelfond–Schneider) |
| B(b) | R(L) = 0 for every triple L | CONDITIONAL on the four exponentials conjecture |
| B(c) | R(L) = 0 for every L | CONDITIONAL on Schanuel's conjecture |
| C | R(L) = 0 iff every box sentence for L is true | PROVED, no input |
| C.1 | All box sentences for {2, 3, 5} are true iff log 3·log 5, log 2·log 5, log 2·log 3 are Q-linearly independent | PROVED, no input; the right side is OPEN |
| D | Full existential theory of (Z, +, <, (γ^N)_{γ∈L}) decidable when R(L) = 0 | OPEN (conjecture) |

Here R(L) = {m ∈ Z^L : Σ m_γ/log γ = 0}. Unconditional consequence of A + B(a): the single-occurrence fragment is decidable for every finite pairwise independent set of 3-smooth bases, e.g. {2, 3, 6, 12, 18}, given the announced input.

Status: written proof, not independently audited. (EU) and (EE) are named inputs derived from the announced effective Subspace Theorem.

## How the proof goes

Presburger quantifier elimination and residue splitting reduce a sentence to linear equations, strict inequalities and congruences in power unknowns. Equations between powers of distinct bases split into minimal vanishing subsums. Each subsum is a non-degenerate unit equation, so (EU) pins every unknown in it. For strict inequalities, (EE) shows that once all unknowns exceed an explicit B_0 no linear form in them can be small. Each inequality ℓ(y) > b is then equivalent to ℓ(y) > 0. Smaller unknowns are substituted and the procedure recurses. The large-unknown case is homogeneous, so only the ratios matter. By Kronecker and Dirichlet, the ratios of c_j·γ_j^{Pk_j} are dense in the ratio space with all k_j large exactly when R = 0. Solvability then becomes non-emptiness of an open polyhedral cone, which is a linear program.

## Open questions

1. Conjecture D: several unknowns over the same base. Here the homogeneous part becomes a linear program with coefficients exponential in the offsets. Karimov et al. solve the two-base case with Baker's theorem; does (EE) do the same for all L?
2. Are log 3·log 5, log 2·log 5, log 2·log 3 Q-linearly independent? By Theorem C this is the same as the truth of all box sentences in (Z, +, <, 2^N, 3^N, 5^N).
3. If R(L) ≠ 0, is the fragment still decidable? The closure of the ratio set is then a proper closed subgroup. Deciding whether it meets an open cone becomes a problem about the real exponential function.

## Credits

- T. Karimov, F. Luca, J. Nieuwveld, J. Ouaknine, J. Worrell, On the decidability of Presburger arithmetic expanded with powers, arXiv:2407.05191 (SODA 2025).
- P. Hieronymi, M. Reitmeir, X. Wang, Axiomatizations of Presburger arithmetic with predicates for powers, arXiv:2602.19602 (the Q-independence footnote in Section 3.3).
- P. Hieronymi, C. Schulz, A strong version of Cobham's theorem, arXiv:2110.11858.
- J.-H. Evertse, On sums of S-units and linear recurrences, Compositio Math. 53 (1984); J.-H. Evertse, K. Győry, Unit Equations in Diophantine Number Theory (CUP 2015); W. M. Schmidt, H. P. Schlickewei (Subspace Theorem).
- A. O. Gelfond, Th. Schneider; S. Lang, K. Ramachandra (four exponentials conjecture); S. Schanuel; M. Presburger, D. C. Cooper; L. Kronecker, P. G. L. Dirichlet.
- Hexagon 2612.01090, D. Goel, Norm Form and Decomposable Form Equations Are Effectively Solvable. Hexagon 2612.01119, D. Goel, Effective Growth, Pisot d-th Root, and Sparse Hadamard Quotient Theorems for Linear Recurrence Sequences. Hexagon 2612.01143, D. Goel, Effective Integral Points on Hyperplane Complements and Schmidt Algebraic Approximation. Effective Subspace Theorem announced by Alpöge et al., used as in these works.
- Companion package: IntegersWithAdditionAndFinitelyManyPowerSetsAreDecidable (full theory without order). Related: ComparisonLawForIndependentScales (Conjecture 2, whose test case this answers in part), FixedBaseExponentialEquationsAndPellToriDecidability.

Proofs: [Proof.md](Proof.md).
