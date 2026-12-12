# Witt rings of totally imaginary number fields have decidable existential theory with inequations

**Status: written proof, not independently audited.**

## Summary

WittRingsOfTotallyImaginaryNumberFieldsHaveDecidableDiophantineProblem decided systems of equations over W(K) for totally imaginary K. It left the existential theory with inequations open (its §6.2). This package closes that gap.

An inequation P ≠ 0 splits, in the coordinates (dimension parity, discriminant, Clifford invariant), into three alternatives. The parity alternative is immediate. A Clifford-invariant inequation whose free I²-part is not forced by the equations is always satisfiable, by Neumann's covering lemma, because Br_2(K) is infinite. Every remaining inequation becomes a local condition on the finite configurations of the earlier package:
- a discriminant inequation is witnessed by an auxiliary prime with odd exponent, or by the S-unit part;
- a symbol inequation is witnessed at a place of S or at an auxiliary prime.

The pumping lemma survives if each symbol inequation keeps one reserved witness vertex. So label multiplicities are bounded by R′ + 2, where R′ is the number of inequations.

## Main theorems

1. **Theorem 2.1.** A Hilbert-symbol system with G-inequations and symbol inequations is solvable iff some finite admissible configuration meets the inequations.
2. **Theorem 2.3.** ∃Th(W(K)) with constants is decidable for every totally imaginary number field K, uniformly in K.
3. **Corollary 2.4 (flip).** ∃Th(W(K)) is decidable iff K is totally imaginary; with a real place even D(W(K)) is Σ⁰₁-complete.

## What changed versus earlier packages

- WittRingsOfTotallyImaginaryNumberFieldsHaveDecidableDiophantineProblem, §6 item 2 (existential theory with inequations): settled, decidable.
- Atlas row W(K), totally imaginary: decidable now covers the full existential theory, not only D(W(K)).

## Open questions

1. The full first-order theory Th(W(K)) for totally imaginary K (decidable? interprets arithmetic?).
2. ∀∃-fragments of W(K).

## Credits

B. H. Neumann (covering lemma); Hilbert reciprocity, Chebotarev density and class field theory as in the companion package. (★) (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971) is not used on the decidable side.
