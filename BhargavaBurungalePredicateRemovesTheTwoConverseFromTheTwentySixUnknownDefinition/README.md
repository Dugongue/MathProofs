# BhargavaBurungalePredicateRemovesTheTwoConverseFromTheTwentySixUnknownDefinition

**Sun's 26-unknown Diophantine definition of ℤ in ℚ (arXiv:2611.14605) uses OpenAI's pointwise 2-converse through exactly one predicate. Replacing it by Bhargava–Burungale's square-denominator test, with an 8-element multiplier list, keeps the count at 26. The direct substitution fails for a mod-8 reason.**

## Summary

We read the dependency chain of Sun's 26-unknown definition at source. The announced OpenAI inputs (pointwise 2-converse, 2-adic Fontaine–Mazur) enter only through the converse of the pole predicate Π₀ (arXiv:2610.20691v3, Prop. 2.5). Bhargava–Burungale's Lemma 2.2 is an unconditional square-denominator test. Substituting it naively fails: Sun's detector primes all have Gaussian generators ≡ 9 (mod 16), so they are ≡ 1 (mod 16), and the squarefree class of each detector input is a fixed class mod 8, while BB's converse needs 7 mod 8. A finite multiplier list Λ = {2^ε 3^α ℓ^β}, with ℓ ≡ 7 (mod 8) added to the fixed exceptional set, reaches every class. Since multipliers are branch labels and BB's predicate has two structural parameters like Π₀, the count stays 26. Composed with Sun's published 11 unknowns over ℤ, this gives HTP₂₉₇(ℚ).

The result is not unconditional in the strict sense. It still rests on Sun's preprints and on the unrefereed Conant et al. manuscript (aggregate trace-height theorem), and on one bookkeeping hypothesis (H_S0) about enlarging Sun's exceptional set by one prime.

## Main statements

- **Lemmas 1.2–1.3 (PROVED from BB Lemma 2.2).** Π_BB(b) := b = 0 or ∃λ ∈ Λ, s, t: (1−λb)(s⁴−λ²b²)(t⁴−λ²b²) ∈ Sq(ℚ). It forbids negative odd valuations outside {2, 3, ℓ}. It holds whenever b has a square denominator, 0 < b < 1/(6ℓ), v₂(b) ≥ 3 and v₃(b), v_ℓ(b) ≥ 0.
- **Remark 1.4 (PROVED).** Without multipliers the graft fails: the selected primes of Sun's construction are ≡ 1 (mod 16), so the class of sqf(B_j) mod 8 is forced to a fixed constant.
- **Theorem 2.1 (CONDITIONAL).** Assume (H_S0), Sun's 2610.20691 (Thm 4.1, Lemmas 3.1, 8.1, §10), Sun's 2611.14605 reduction, and Conant et al. (Prop. 3.1, J.7, §A38). Then ℤ is Diophantine over ℚ with 26 unknowns, free of OpenAI's 2-converse and 2-adic Fontaine–Mazur.
- **Corollary 2.2 (CONDITIONAL, same inputs).** HTP₂₉₇(ℚ) is undecidable.

## Relation to the literature

Sun writes (2611.14605, §2.3) that Burungale's predicate "shows that the square-denominator mechanism itself need not use the pointwise 2-converse", but keeps Π₀ for parameter bookkeeping. This package carries out the replacement and identifies the mod-8 obstruction and its fix. Sun's 27-unknown HTP bound (2610.20691v5) uses the 2-converse in a different place: rational points on a genus-one covering of y² = x(x−d)(x+3d), which is not a congruent-number twist. Nothing here removes that.

## Results

| Statement | Status |
|---|---|
| OpenAI inputs enter Sun's 26 only through the converse of Π₀ | PROVED (read at source; Sun 2611.14605 §§1–2, 2610.20691v3 §2.5 and App. B, C) |
| Direct substitution of BB Lemma 2.2 fails (selected primes ≡ 1 mod 16) | PROVED |
| Π_BB with Λ: forward and converse lemmas | PROVED (from BB Lemma 2.2) |
| ℤ Diophantine in ℚ with 26 unknowns, no OpenAI inputs | CONDITIONAL on (H_S0), Sun's preprints, Conant et al. |
| HTP₂₉₇(ℚ) undecidable, no OpenAI inputs | CONDITIONAL, same |
| Removing the 2-converse from Sun's 27-unknown HTP bound via BB | KILLED: the 2-converse is used for covering points on a non-congruent-number family |
| Count from BB plus published results only | still 14521 (companion package OneCertificateForAllRelationsGivesUnconditionalUnknownCountOverQ) |

Status: written proof, not independently audited.

## Open questions

1. Verify (H_S0) line by line in Sun 2611.14605, or find a prime ≡ 5, 7 (mod 8) already in Sun's Supp(M).
2. Give an independent proof of the aggregate trace-height theorem (Conant et al. §A38): a lower bound for the height of a sum of x-coordinates of independent multiples on a rank-one curve over ℚ(√2). This is the remaining non-published input with real content.
3. A Tian–Yuan–Zhang-type genus-point criterion for twists of y² = x(x−1)(x+3) would remove the 2-converse from Sun's 27.

## Credits

M. Bhargava and A. Burungale (arXiv:2611.16130); Z.-W. Sun (arXiv:2610.20691, 2611.14605; Sci. China Math. 2021); G.-R. Zhang and Z.-W. Sun (Bull. Pol. Acad. Sci. Math. 2022); G. Conant, S. Farhangi, J. Freitag, E. Glazer, J. Park, C. Terry; Y. Tian, X. Yuan, S.-W. Zhang.
