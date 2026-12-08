# "Infinitely many solutions" over number fields reduces to the integers

**Status: written proof, not independently audited.** Informal mathematics. Full text: [Proof.md](Proof.md).

How hard is it to decide whether a polynomial system has infinitely many solutions in O_K, in ℚ or in a number field K? Earlier work places these problems in Π₂, shows they are Σ₁-hard, and shows they are Π₂-complete under the finite-fold hypothesis when ℤ has a finite-fold Diophantine definition in the ring. This note adds the upper direction, which is unconditional: all of them many-one reduce to the same problem over ℤ. Over O_K the reduction preserves exact solution counts.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | Over O_K, solution counts transfer exactly to ℤ: Inf, Fin and "exactly k" over O_K reduce many-one to the same problems over ℤ | Proved (elementary) |
| 2.1 | Inf_ℚ ≤_m Inf_ℤ and Fin_ℚ ≤_m Fin_ℤ, using a finite-fold encoding of reduced fractions (Lagrange plus a bounded Bézout witness) | Proved (elementary) |
| 2.2 | Inf_K ≤_m Inf_ℤ for every number field K | Proved |
| 3.1 | Hence Π₂-completeness of Inf over ℚ, K or O_K would imply Π₂-completeness over ℤ, which is classically open without Matiyasevich's finite-fold hypothesis. With that hypothesis and a finite-fold definition of ℤ in the ring, all these problems are equivalent to {e : W_e infinite} | Proved (reduction) |
| 3.2 | The projection version ("infinitely many distinct first coordinates") is Π₂-complete over O_K, unconditionally | Proved, from Koymans–Pagano |
| — | Exact level of Inf over O_K, ℚ (assuming Bhargava–Burungale) and 𝔽_q[t] | **OPEN**; at least as hard as the ℤ question without the finite-fold hypothesis |

## Known versus new

Known: Π₂ membership and Σ₁-hardness; the conditional Π₂-completeness from finite-fold models; Davis's theorem that "finitely many solutions" is not c.e. We found the upper reductions 1.1–2.2 stated nowhere. They are elementary and may be folklore. Exact counts over ℚ do not transfer by this encoding, because four-square representation numbers vary.

## Open questions

1. Is Inf_ℤ Π₂-complete, or even not c.e., without the finite-fold hypothesis?
2. Is there a single-fold encoding of ℚ in ℤ (equivalently, a single-fold definition of ℕ in ℤ) that would transfer exact counts?
3. A finite-fold Diophantine definition of ℤ in O_K or in ℚ.

## Credits

M. Davis; Yu. Matiyasevich (finite-fold and single-fold problems); P. Koymans and C. Pagano; L. Alpöge, M. Bhargava, W. Ho and A. Shnidman; M. Bhargava and A. Burungale; J. L. Lagrange.
