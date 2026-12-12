# The Skolem problem is decidable for algebraic linear recurrences of every order, with an explicit first-zero bound

**Status: written proof, not independently audited; uses the 41 statements of Alpöge et al. (Dec 2026) as theorems.**

## Summary

Wikipedia's list asks: "can an algorithm determine if a constant-recursive sequence contains a zero?" Alpöge et al. (Dec 2026), statement `SkolemProblem` (number 40), proves this for integer recurrences of every order. It gives an explicit first-zero bound skolemExplicit(N, M) and a computable description of the zero set (finitely many zeros plus finitely many arithmetic progressions). We do not repackage that statement. This package writes out the derivations that extend it to the other readings of the entry and sets the exact boundary for the companion positivity problem.

- **Theorem A (rational coefficients).** Clearing denominators with the substitution v_k = E·D^k·u_k turns a rational recurrence into an integer recurrence. The zeros and signs are unchanged, and so are simplicity and the nonvanishing of the constant term. The explicit first-zero bound becomes skolemExplicit(N, H·D^{N−1}).
- **Theorem B (algebraic coefficients, every order).** Let u be a recurrence of order N over a number field K of degree d. The sum of squares of its ℚ-coordinates is a rational recurrence S of order at most (dN)², and S_k = 0 exactly when u_k = 0. As a result, Skolem's problem and the computation of the zero set are decidable for recurrences over ℚ̄ ⊂ ℂ, uniformly in the input. The first-zero bound is explicit.
- **Corollary C (variants).** The following are decidable for algebraic recurrences: hitting a target value, hitting a finite set, simultaneous zeros of several recurrences, the equality u_k = v_k at the same index, whether there are infinitely many zeros, and the exact number of zeros.
- **Theorem D (positivity, exact scope).** Positivity and ultimate positivity are decidable for simple rational recurrences, and also for simple real-algebraic recurrences (earlier package). For non-simple recurrences they are decidable on the "tame" classes of statement 41. The remaining case is non-tame non-simple classes, whose base example is the critical order-6 shape. Deciding positivity there would compute Lagrange constants of transcendental numbers arg λ / 2π, and none of the 41 statements addresses approximation to such numbers.

## Table

| Entry / reading | Status before (Dec 2026) | Ours | Basis |
|---|---|---|---|
| Skolem, integer recurrences, all orders | statement 40 (Alpöge et al.) | not repackaged | statement 40 |
| Skolem, rational recurrences | follows routinely | SOLVED, explicit bound skolemExplicit(N, H·D^{N−1}) | Thm A |
| Skolem, recurrences over a number field or ℚ̄ | open unconditionally beyond order 4 | SOLVED, all orders, explicit order (dN)² of the integer surrogate | Thm B |
| Target value, finite set, simultaneous zeros, zero count | open unconditionally | SOLVED | Cor C |
| Positivity / ultimate positivity, simple, rational or real-algebraic | statement 40 for integers | SOLVED | Thm A, Thm D, earlier package LinearDynamicalSystemsModelCheckingUnderAnnouncedPositivity |
| Positivity, non-simple, tame classes | statement 41 | SOLVED (statement 41) | statement 41 |
| Positivity, non-simple, non-tame (critical order-6 shape and beyond) | open | OPEN; boundary identified | Thm D(iii) |
| u_k = v_l at two independent indices | open | not covered | Remark |

## Open questions
1. Positivity of non-simple integer recurrences in the critical order-6 shape. This needs Lagrange constants of numbers θ with e^{2πiθ} algebraic, which are transcendental by Gelfond–Schneider.
2. The two-index problem u_k = v_l. It is an exponential-polynomial equation in two exponents, and the 41 statements do not give an effective solution.
3. Could a first-zero bound polynomial in the input size be proved? The present bound is a tower of height 7 (earlier package SkolemAndSimplePositivityTowerHeightsAndHardness).

## Credits
Alpöge et al. (Dec 2026), statements `SkolemProblem` and `SkolemPositivity`. Ouaknine and Worrell (positivity of low-order and simple recurrences, and order-6 hardness), cited by name. Gelfond and Schneider. Earlier packages: AnnouncedSkolemAndPositivityStatementsConsistency, LinearDynamicalSystemsModelCheckingUnderAnnouncedPositivity, SkolemAndSimplePositivityTowerHeightsAndHardness.

Proofs: [Proof.md](Proof.md).
