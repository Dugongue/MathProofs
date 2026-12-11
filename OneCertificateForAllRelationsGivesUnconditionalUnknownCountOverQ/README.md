# OneCertificateForAllRelationsGivesUnconditionalUnknownCountOverQ

**One Bhargava–Burungale certificate checks every polynomial relation among elliptic indices at once. Consequence: HTP_ν(ℚ) is undecidable for ν = 14521 using only Bhargava–Burungale and Sun's published 11-unknown theorem (3805 with Sun–Xie).**

## Summary

Bhargava–Burungale (arXiv:2611.16130) model ℤ by the indices of points of a rank-one elliptic curve over ℚ(√13). They certify one squaring n₂ = n₁² at a time, using local formal-logarithm comparisons at primes supplied by Green–Tao and a height bound from quaternionic abelian surfaces. They do not count variables: their Remark 6.1 leaves the count r unevaluated.

We observe that the local comparison actually gives B_j ≡ k_j (mod 𝔭^e) for every index at once. One certificate with (f+1)-tuples of auxiliary points therefore tests an arbitrary integer polynomial identity Φ(k) = 0 among f indices, provided the truncation precision e is raised in proportion to deg Φ. The auxiliary points may be taken in all of E(L), because [4]E(L) ⊆ ℤ[i]P₀. The height step needs 2f+3 shifts; two of them are constant and make the auxiliary multiplier m₀ independent of the input. The number of unknowns depends only on f: ν(f) = 4f + 2 + (2f+3)(48f+51).

## Main theorems

- **Theorem 1.** For every Φ ∈ ℤ[a, k₁..k_f] there is a computable family S_a of rational systems in ν(f) unknowns with S_a solvable ⇔ ∃k ∈ (ℤ∖0)^f Φ(a,k) = 0. The count is independent of deg Φ and of the number of multiplications.
- **Corollary 2.** HTP_ν(ℚ) is undecidable for ν = 14521 (Sun 2021, published 11 unknowns over ℤ), ν = 10181 (Sun arXiv:2609.01594, 9 unknowns), and ν = 3805 (Sun–Xie Hexagon 2612.00568, 5 unknowns).

## Relation to the literature

The explicit-count question for ℚ is already well developed, and these numbers are not records:

- Z.-W. Sun, arXiv:2610.20691v5: HTP₂₇(ℚ) is undecidable. It uses OpenAI's pointwise 2-converse preprint (Corollary 12.7 there).
- Z.-W. Sun, arXiv:2611.14605: ℤ is Diophantine over ℚ with 26 unknowns. It uses the predicate of 2610.20691 Prop. 2.3 and the Conant–Farhangi–Freitag–Glazer–Park–Terry manuscript, which gives 221 unknowns in degree 4.
- Bhargava–Burungale prove that ℤ is Diophantine in ℚ with r+19 unknowns, r not evaluated.

What is new here is the multi-relation certificate (Lemmas 4.2–4.5 and 5.1), and an explicit count whose only arithmetic input beyond a published representation over ℤ is Bhargava–Burungale's theorem. The natural next step is to graft Burungale's square-denominator predicate into Sun's 26/27 constructions; Sun says this is possible at a cost in parameters. That would give an unconditional count near 30.

## Results

| Statement | Status |
|---|---|
| [4]E(L) ⊆ Γ + [i]Γ for L = F(i) | PROVED |
| Local test: one (f+1)-tuple at 𝔭 certifies p^e \| Φ(a,k) for any Φ ∈ ℤ[a,k] (p > max(25, e+1)) | PROVED (re-runs the proof of BB Lemma 5.2) |
| Combining and completeness lemmas with (f+1)-tuples, precision e = 12·max(2, deg Φ) | PROVED (re-runs BB Lemmas 5.4, 5.6) |
| Height step with 2f+3 shifts; m₀ independent of a | PROVED (uses BB Prop. 3.1 and (5.9)) |
| Theorem 1: ν(f) = 4f + 2 + (2f+3)(48f+51) | PROVED |
| HTP₁₄₅₂₁(ℚ) undecidable | PROVED, given Bhargava–Burungale and Sun 2021 |
| HTP₁₀₁₈₁(ℚ), HTP₃₈₀₅(ℚ) undecidable | CONDITIONAL on Sun arXiv:2609.01594, resp. Sun–Xie Hexagon 2612.00568 |
| "First explicit unknown count for H10(ℚ)" | KILLED: Sun 2610.20691 (27), Sun 2611.14605 (26 for ℤ ⊂ ℚ), Conant et al. (221, degree 4) |
| Explicit degree of the polynomial | OPEN: the degree depends on the unevaluated constant H of BB Prop. 3.1 |

Status: written proof, not independently audited.

## Open questions

1. Replace the square-denominator predicate in Sun's 26/27-unknown constructions by Bhargava–Burungale's Lemma 2.2 (cost: one parameter per use, plus making sqf(c) ≡ 7 mod 8 compatible with Sun's prime patterns). This would give an unconditional count near 29.
2. Is one shift per index enough? That needs a lower bound h(Tr x(Q)) ≥ cĥ(Q) − C on Γ, which fails near the base point of the trace map only on sets controlled by elliptic approximation. With it, 2f+3 becomes f+2.
3. An explicit degree: evaluate H in Bhargava–Burungale Prop. 3.1 (von Känel–Kret is effective in principle).

## Credits

M. Bhargava and A. Burungale (arXiv:2611.16130); Z.-W. Sun (Sci. China Math. 2021; arXiv:2609.01594, 2610.20691, 2611.14605); Z.-W. Sun and J. Xie (Hexagon 2612.00568); G. Conant, S. Farhangi, J. Freitag, E. Glazer, J. Park, C. Terry; Y. Tian, X. Yuan, S.-W. Zhang; R. von Känel and A. Kret; B. Green and T. Tao.
