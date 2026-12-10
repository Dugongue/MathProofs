# Schanuel proved-instances ledger

**Status: PARTIAL (ledger of known cases with derivations, plus a concatenation criterion). Schanuel's Conjecture remains open.** No new transcendence theorem is claimed. Each entry derives "Schanuel's Conjecture holds at this tuple" from a published theorem with the translation written out; Proposition 2 explains why the known instances cannot be combined into new ones (the e, π problem is exactly the failure of combination).

## Results

| Entry | Tuples z where SC is known | Source | Status |
|---|---|---|---|
| Prop. 1 | SC-set is GL_n(Q)-stable | elementary | PROVED |
| Prop. 2 | δ(z, z'') = δ(z) + δ(z'') + κ, κ = 0 iff the two exponential fields are free | elementary | PROVED |
| I1 | n = 1, all z ≠ 0 | Hermite–Lindemann | PROVED (derivation) |
| I2 | Q-linearly independent algebraic tuples, td = n exactly | Lindemann–Weierstrass | PROVED (derivation) |
| I3 | (iπ, π√D), D ≥ 1 integer, and GL_2(Q)-images; td = 2 exactly | Nesterenko 1996 | PROVED (derivation) |
| I4 | (log a, b log a, ..., b^{d−1} log a): defect ≤ ⌊d/2⌋ (SC needs 0) | Gelfond, Diaz 1989 | PARTIAL |
| I5 | (log n, γ_1 log n, ..., γ_{r−1} log n) for density-one n; no single n settled | arXiv 2612.00773 | cited (recent preprint) |
| I6 | very general tuples, td = 2n | GenericSchanuelPropertyAndCountableFibres (d66abe2) | PROVED |
| I7 | algebraic prefix + very general tail, surplus m | LW + fibre theorem (d66abe2) | PROVED |
| Non-closure | (1) and (iπ) are instances; (1, iπ) is an instance iff e, π are algebraically independent (open). Same for (log 2, log 3) | Prop. 2 | PROVED (equivalences) |

## Transcendence test

e + π, eπ, e^e, π^e, log 2 · log 3: each needs an SC instance that is a concatenation of named blocks, which by Proposition 2 is a freeness statement not covered by any entry; all remain open here. e^π (Gelfond–Schneider) and π, e^π, Γ(1/4) (Nesterenko) are the proved rows, matching I3.

## Open questions

1. SC at (iπ, iπ√2), i.e. algebraic independence of π and (−1)^{√2}: the real-quadratic counterpart of Nesterenko's imaginary-quadratic pairs.
2. Close the Gelfond–Diaz gap ⌊d/2⌋ for d = 2 (log a and a^b algebraically independent for quadratic b).
3. A single integer n ≥ 2 with log n and n^{√2} algebraically independent (I5 gives density one but no example).
4. A characteristic-zero substitute for the Frobenius difference structure behind the Carlitz results (arXiv 2612.00927), which would transfer function-field instances.

## Credits

Hermite; Lindemann; Weierstrass; A. Baker (formulation of Lindemann–Weierstrass, linear forms in logarithms); A. O. Gelfond; G. Diaz, J. Number Theory 31 (1989); Yu. V. Nesterenko, Sbornik Math. 187 (1996); M. Waldschmidt; J. Ax, Ann. of Math. 93 (1971); M. Papanikolas, Invent. Math. 171 (2008); G. Anderson, W. D. Brownawell, M. Papanikolas, Ann. of Math. 160 (2004); H. Zhang, arXiv 2612.00773; A. Todorov, arXiv 2612.00927; Ax–Schanuel for Shimura varieties and VHS: arXiv 1711.02189, 1712.05088, 2101.10938.
