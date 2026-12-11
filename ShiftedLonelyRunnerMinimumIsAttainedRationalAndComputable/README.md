# The shifted lonely-runner minimum Γ(n) is attained, rational and computable

**Summary.** For n distinct positive integer speeds v and shifts s let γ(v;s) = max_t minᵢ ‖sᵢ + vᵢt‖ and Γ(n) = inf γ(v;s). Zhang (arXiv:2608.13599, Question 8.5 and Appendix A) defines Γ(n) as a minimum and asks whether Γ(n) < 1/(n+1) for every n ≥ 5; the collection entry *shifted-lonely-runner-counterexamples* settles 18 ≤ n ≤ 57 by exact certificates and leaves 58 ≤ n ≤ 94 open (63 and 79 settled elsewhere). We prove that the infimum is a minimum, that Γ(n) is rational and attained at rational shifts, and an unconditional approximate finite-checking theorem: every configuration can be replaced, at a loss of ε in γ^min, by one with all speeds at most B(n,ε) = n³(√n·⌈nε^{−n−1}⌉)ⁿ. Hence Γ(n) is a computable real, every comparison of Γ(n) with a rational other than equality is decidable, and any counterexample with slack η is found among speeds ≤ B(n,η/2). The proof works in the space of subtori of 𝕋ⁿ: a positive-coefficient Fourier kernel shows a circle is ε-dense in the subtorus cut out by its short integer relations, and the Combinatorial Nullstellensatz shows every subtorus avoiding the relations eᵢ, eᵢ ± eⱼ contains a small circle with distinct speeds.

## Main theorems

- **Theorem A.** Γ(n) = min over distinct positive integer speeds and shifts of γ(v;s); the minimum is attained.
- **Theorem B.** Γ(n) ∈ ℚ, attained at rational shifts; γ^min(v) ∈ ℚ for every v.
- **Theorem C.** For all 0 < ε < 1/2 and speeds v there are speeds w with max wᵢ ≤ B(n,ε) and γ^min(w) ≤ γ^min(v) + ε.
- **Corollary D.** Γ(n) is a computable real; Γ(n) < c and Γ(n) > c are decidable for rational c ≠ Γ(n).
- **Corollary E.** If Γ(n) < 1/(n+1) − η, a counterexample exists with speeds ≤ B(n,η/2).

## Relation to the collection and literature

- Collection entry: *shifted-lonely-runner-counterexamples*, github.com/1337isnot1337/solved-conjectures/tree/main/results/shifted-lonely-runner-counterexamples, credited there to contributors aadrianvv and tomdif (certificates for 18 ≤ n ≤ 57; earlier certificates for 18 ≤ n ≤ 38 and n = 63 by X. Callens, n = 79 by MV2). Verification label: ✅ Lean (exact maxima of the forty certificates). Its theorem: Γ(n) < 1/(n+1) for 18 ≤ n ≤ 57; 58 ≤ n ≤ 94 open there, and Zhang's question on minimisers not addressed. Our Theorems A–B give existence and rationality of those minimisers.
- Malikiosis, Santos, Schymura (arXiv:2411.06903) prove exact finite checking for the unshifted conjecture with speeds ≤ C(n+1,2)^{n−1}, and for the shifted conjecture only conditionally on their Lonely Vector Problem; Blanco, Criado, Santos (arXiv:2603.24784) give counterexamples to the Lonely Vector Property. Theorem C is an unconditional, ε-approximate replacement for the shifted case, with a much worse bound.
- Tao (2018) gave the first finite-checking reduction for the unshifted conjecture. Poliakova (arXiv:2609.23952): counterexamples for n ≥ 95.
- Prior-art check: the abstracts of the three papers above do not state attainment, rationality or an unconditional approximate bound for the shifted minimum; their full texts were not read, so overlap with internal lemmas there is possible.

## Results

| Statement | Status |
|---|---|
| Γ(n) is attained by distinct positive integer speeds (Thm A) | PROVED |
| Γ(n) ∈ ℚ, rational optimal shifts exist (Thm B) | PROVED |
| ε-approximate finite checking with B(n,ε) (Thm C) | PROVED |
| Γ(n) computable real; strict comparisons decidable (Cor D) | PROVED |
| Counterexamples with slack η have speeds ≤ B(n,η/2) (Cor E) | PROVED |
| Exact computability of Γ(n) / decidability of Γ(n) = 1/(n+1) for each n | OPEN |
| Zhang Question 8.5 for the remaining n in 58..94 | OPEN |

**Status: written proof, not independently audited.**

## Open questions

1. Is there a computable bound on the denominator of Γ(n) (equivalently, an exact finite-checking theorem for the shifted problem)? This would decide Zhang's Question 8.5 for each n.
2. Can the bound B(n,ε), doubly exponential in n through ε^{−n(n+1)}, be brought to the C(n+1,2)^{n−1} scale of the unshifted case when ε is of order 1/n²?
3. Do all minimisers of Γ(n) have the form Theorem A produces, i.e. is the minimum always attained at the smallest admissible circle inside a limiting subtorus?

## Credits

Question and definitions: Y. Zhang. Certificates: the collection entry above and its credited contributors. Background: Tao; Malikiosis, Santos, Schymura; Blanco, Criado, Santos; Poliakova. Proofs here: written for this package.
