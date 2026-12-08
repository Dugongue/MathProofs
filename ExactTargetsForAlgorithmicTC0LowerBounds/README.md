# Exact targets for algorithmic TC⁰ lower bounds, and their Diophantine form

Status: **written proof, not independently audited.** Informal mathematics only. NEXP vs TC⁰ and NQP vs TC⁰ remain OPEN, and nothing here claims them.

This package fixes precisely which circuit-analysis algorithm would give TC⁰ lower bounds through the algorithms-to-lower-bounds connection, compares it with the best known threshold-circuit algorithms, and translates the target into a lattice-point count of a parsimonious polynomial encoding. That translation sorts the parts of a Hardy–Littlewood (circle-method) estimate into those that can carry circuit information and those that provably cannot. It ends with the standard barriers and how an estimator of this kind stands with respect to each.

## Results

| # | Statement | Status |
|---|---|---|
| E1 | Non-trivial (2ⁿ/n^{ω(1)}) δ-CAPP for OR₂/⊕₂/AND₂∘𝒞, or Gap-UNSAT for AND₃∘𝒞, gives NEXP ⊄ 𝒞. Here δ is an unspecified absolute constant, not 1/10, and nondeterministic algorithms are allowed (Chen–Williams 2019, Thm 5) | KNOWN |
| E3 | Nondeterministic 2^{n−n^ε} Gap-UNSAT on 2^{n^ε}-size circuits gives NQP ⊄ 𝒞 for typical 𝒞 (Murray–Williams 2018, Thm 1.2) | KNOWN |
| E4 | Deterministic 2ⁿ/n^{ω(1)} Gap-UNSAT for AND∘OR∘𝒞 gives almost-everywhere E^NP lower bounds (Chen–Lyu–Williams 2020, Thm 1.1) | KNOWN |
| E5–E6 | THR∘THR reduces to CAPP for THR∘MAJ or MAJ∘MAJ. Quantified derandomization of depth-d TC⁰ with n^{1+c^{−d}} wires, for a fixed c < 1.61, gives NEXP ⊄ TC⁰ (Chen–Williams; Chen–Tell) | KNOWN |
| 1.2–1.3 | TC⁰ closure properties (conjunction costs one or two layers). Only non-uniform TC⁰ is open: NEXP and NQP ⊄ uniform TC⁰ already | PROVED (elementary) |
| §1.4 | Exact target specification T-NEXP / T-NQP / T-AE / T-BOOT | targets OPEN |
| §2 | Gap table: best known algorithms versus targets | KNOWN |
| 3.1 | Parsimonious degree-2 encoding Σ_C: N = n + G + ΣL_g Boolean variables, G + 1 equations, count = A(C) | PROVED |
| 3.2 | Additive δ2ⁿ is the right currency. A uniform relative error < 1 would decide SAT. Gap-UNSAT is the same as short emptiness certificates for the box | PROVED |
| 3.3 | Top-degree forms of Σ_C depend only on (number of gates, slack lengths). Wiring, weights and thresholds all sit in degree ≤ 1. Top strength is 1 for every circuit. Homogenised strength is ≤ 2 and changes by at most 1 under any change of weights, thresholds and wiring | PROVED |
| 3.3′, 3.4 | Threshold-shift pairs: circuits with A = 2ⁿ and A = 0 have identical leading forms. For depth 1 the full Birch-normalised main term 𝔖·𝔍 coincides (σ_p = 1 for all p). Only the finite-scale real density sees the difference | PROVED |
| 3.5 | Birch's range forces N > D. Booleanness by equations is never in range. A bounded count in Birch's range forces 𝔖𝔍 = 0 | PROVED (given Birch) |
| 3.6 | Known finite-field counting algorithms and infeasibility certificates cost more than 2ⁿ on Σ_C, because they are exponential in N, not n | PROVED (from cited bounds) |
| 4.1 | The white-box CAPP hypothesis fails relative to an oracle, which is why the method is non-relativising | PROVED (standard) |
| 4.2 | Does that hypothesis fail relative to algebraic oracles for AND₂ of oracle gates? | OPEN |
| 4.3 | No poly(2ⁿ)-time truth-table statistic can make TC⁰ functions "main-term accurate" where random functions are not | CONDITIONAL (TC⁰ pseudorandom functions) |

## Known versus new

- KNOWN: all engine theorems (E1–E6), the algorithm table, the oracle facts and the barrier theorems. They are restated with theorem numbers.
- Not found in the literature: the top-degree blindness theorem for the standard threshold encoding (3.3, 3.3′), the threshold-shift computation of the Birch-normalised main term (3.4), the parsimony/Birch-range incompatibility (3.5), and the observation that a uniform relative-error main term would be a SAT algorithm (3.2(b)). These are elementary. Their value is in fixing what any circle-method estimator would have to compute.

## Weakest steps

1. Engine constants are transcribed from the papers' statements, not re-derived. Tell's quantified-derandomization parameters are quoted in the two forms found (Tell's abstract and Chen–Tell's restatement).
2. Proposition 3.5 is proved for Birch's equal-degree theorem. The extension to mixed-degree and inhomogeneous versions is asserted from the shape of those theorems.
3. Proposition 3.4 is computed only for depth-1 circuits. The singular series of general circuits in the box-enforced encoding is not determined.

## Open questions

1. Is there a parsimonious polynomial-size encoding of TC⁰ circuits in which the circuit's semantics, and not just its gate count, is visible in the leading forms, while thresholds still enter only at lower degree?
2. Can the finite-scale real density of Σ_C, the only Hardy–Littlewood quantity that sees thresholds in the depth-1 example, be computed or approximated in 2ⁿ/n^{ω(1)} time, and does it approximate A(C) for any non-trivial class?
3. Short emptiness certificates: do unsatisfiable TC⁰ encodings admit polynomial-identity or exponential-sum certificates of size 2ⁿ/n^{ω(1)}, verifiable in that time? This is the nondeterministic Gap-UNSAT target in Diophantine form.
4. Does the white-box CAPP hypothesis algebrise for AND₂ of oracle gates?

## Credits

L. Chen, R. Williams, X. Lyu, C. Murray, R. Tell, E. Ben-Sasson, E. Viola, P. Hatami, W. Hoza, A. Tal, R. Chen, R. Santhanam, S. Srinivasan, R. Impagliazzo, R. Paturi, M. Saks, D. Kane, S. Tamaki, J. Alman, T. M. Chan, D. Lokshtanov, H. Yu, B. J. Birch, S. Aaronson, A. Wigderson, A. Razborov, S. Rudich, M. Naor, O. Reingold, S. Hirahara, I. C. Oliveira, J. Pich, N. Rajgopal.

See [Proof.md](Proof.md).
