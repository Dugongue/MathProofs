# Wirtinger derivatives over smooth and real-analytic function rings

**Status: written proof, not independently audited.**

## Question

Hilbert's tenth problem with the constant z is decidable over the ring C(C, C) of continuous complex functions on the plane, over C^∞(C) and over C^ω(C) (real-analytic), by earlier packages in this repository (ContinuousComplexFunctionsOneVariable, SmoothSolutionsAllFibreDimensions, RealAnalyticSolutionsOneComplexVariableDecidable). Which differential operator destroys decidability?

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1.3 | Adding ∂ = ∂/∂z makes C^∞(C) and C^ω(C) undecidable: N = {n constant : ∃f, q, z∂f = nf, f = 1 + (z − 1)q} | PROVED |
| Lem 1.2 | If n ∉ N, the only smooth solution of z∂f = nf on C is 0 (Taylor series at 0 plus a Laurent estimate on C*) | PROVED |
| Lem 1.1 | Constants are Diophantine with ∂ (antiholomorphic and omitting 0, 1 implies constant, by Picard) | PROVED |
| Cor 1.4 | Symmetrically, ∂̄ together with the constant z̄ is undecidable | PROVED |
| Prop 2.1 | With ∂̄ and z (not z̄): O(C) is a Diophantine subring, so decidability would decide H10 over entire functions | PROVED (reduction); verdict OPEN |
| Rem 2.2 | The route "w with ∂̄w = 1 as a substitute for z̄" is dead: w = z̄ − z + 1 has no zeros and every eigenvalue occurs | KILLED |
| §3 | C(C, C): a "holomorphic" predicate makes O(C) Diophantine (same reduction) | PROVED (reduction) |

## What this means

On these decidable rings the missing ingredient is exactly an operator for which the named generator z is an eigenfunction-producing direction: with ∂, the eigenvalues of z∂ on nonzero smooth functions are exactly N, and nonvanishing is certified by the value at the point 1. The antiholomorphic derivative ∂̄ alone instead carves out the ring of entire functions, so its decidability question sits on top of the open problem for O(C).

## Known versus new

- Known: the decidability results above (earlier packages here); Picard's theorem; DPRM.
- Not found in the literature: the undecidability of C^∞(C) and C^ω(C) with ∂, and the ∂ / ∂̄ asymmetry relative to the constant z.

## Open questions

1. Is (C^∞(C), z, ∂̄) or (C^ω(C), z, ∂̄) undecidable? Is z̄ existentially definable there?
2. Real structure without derivatives: C^∞(C) with both z and z̄ named (smooth functions of two real variables with the coordinates) — not studied here.

## Credits

- Davis, Putnam, Robinson, Matiyasevich (DPRM theorem); É. Picard.
- Companion package in this repository: OperatorLadderOverEntireFunctions (the same eigenvalue mechanism for entire functions).

## Files

- [Proof.md](Proof.md): statements and proofs.
