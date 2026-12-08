# Does the Hexagon VP ≠ VNP method survive on the Boolean cube?

Status: **written proof, not independently audited.** Informal mathematics; no Lean, no computation.

## Question

The Hexagon preprint 2611.00954v1 ("VP ≠ VNP over every field", AI-written, with a Lean release) proves a *formal* lower bound: circuits that compute HC_m as a polynomial need more than m^{c₀(log m)^{1/3}} gates. A *functional* lower bound would have Boolean consequences. That means circuits that only agree with HC_m on {0,1}ⁿ, or on a small grid Dⁿ, or that agree there and have polynomial formal degree. This package goes through the proof step by step and decides which steps survive each weakening.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Survival table. The common spectral/CAT(0) part, the field reduction and the substitution (P) steps survive. Only the two steps that read inside the circuit fail: the balanced decomposition (block multigrading) and the low-degree evaluator (degree filtration). The main theorem uses no homogenisation of HC anywhere. | PROVED |
| 2 | The formalised Hamiltonian-cycle P step uses entries 0, 1, y − 1. It maps the cube to the cube only in characteristic 2. In odd characteristic it needs correctness on {−1,0,1}, or a variable shift that keeps the cube. | PROVED (from the Lean statement) |
| 3 | Pipeline erasure, flat case. A fixed substitution x ↦ v(x) (v = x² in char 2; Hermite, degree ≤ 4, otherwise) turns any functional HC circuit into another of size +O(m²) and degree ×4. For the new circuit, the decomposition step returns the zero tensor. This holds on every finite grid. | PROVED |
| 4 | Pipeline erasure, contracting case. A fixed substitution v_D does the same for the low-degree evaluator, which then reads a constant. | PROVED |
| 5 | Dichotomy. No functional lower bound follows from either pipeline for any class closed under constant-size input substitution: general circuits, poly-degree circuits, formulas, ABPs, constant depth. For classes with output individual degree < |D|, functional = formal. | PROVED / KNOWN |
| 6 | Mechanism. Formal products split coefficient tensors into Kronecker products over disjoint blocks; functional products are Hadamard products. The truth-table tensor of the network polynomial is restriction-equivalent to its coefficient tensor, so the spectral side survives and only the circuit side fails. | PROVED |
| 7 | Any repair of the decomposition step that depends only on the circuit's values at one-hot points, or on its truth table through party-wise linear maps, is refuted in the flat case. An O(n log n) circuit has the network tensor as its one-hot table. | CONDITIONAL (flat hypothesis + the preprint's flat-case rate) |
| 8 | Network-polynomial side: circuits of degree ≤ k agreeing on the cube have the right block-multilinear part, so the flat bound applies, but this is formal in disguise. The contracting step's degree budget is not supplied, because the HC size is ≥ 40T. | PROVED |
| 9 | Circuits of degree ≤ m agreeing with HC_m on the cube. Erasure does not apply. Reduces to: "is HC_m the squarefree part of a small degree-m circuit?" | OPEN |

## Known versus new

- KNOWN: functional = formal under individual degree < |D| (Forbes–Kumar–Saptharishi 2016, Obs. 1.5). They also give a partial-derivative example of the same phenomenon as item 3. The preprint (Section 2.5) gives one cube-vanishing polynomial with a nonzero block-multilinear part.
- Not found in the literature: the pipeline-level erasure through the actual P step on every finite grid (items 3–5), the vertex-table refutation (item 7), and the Kronecker/Hadamard and restriction-equivalence statements in this setting (item 6). A planting lemma at the level of the network polynomial, the degree-k threshold, and the "P ⊄ SIZE(n^c)" strength of a functional flat rate appear in the companion package FunctionalHexagonSanityTests.

## Weakest step

Item 7 reads the preprint's flat-case rate as a lower bound on balanced decompositions alone, not on circuits. That reading follows the preprint's own description: its Figure 1 says the decomposition lemma is the only flat step that reads the circuit. We did not re-verify the preprint's Lemma E.7 line by line. Items 2–4 depend on the shape of the P-step matrix entries read from the Lean source.

## Open questions

1. Item 9: lower bounds for degree-≤ m functional circuits for HC_m, the analogue of the regime of the Forbes–Kumar–Saptharishi depth-3 bounds.
2. A contracting-case analogue of item 7. This needs a small circuit for the run polynomial at indicator points, which is not known.
3. Any functional repair must use values off the one-hot set. Is there a functional replacement of the decomposition lemma that is compatible with Hadamard products?

## Credits

The preprint (Hexagon 2611.00954v1) and its Lean release, for the architecture and the P-step construction. M. A. Forbes, M. Kumar, R. Saptharishi, "Functional lower bounds for arithmetic circuits and connections to Boolean circuit complexity", CCC 2016. V. Strassen, for the asymptotic spectrum. L. Valiant, for completeness of clause sums.
