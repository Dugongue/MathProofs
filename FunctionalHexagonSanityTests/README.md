# FunctionalHexagonSanityTests

Can the method of the Hexagon VP ≠ VNP preprint (hexagon:2611.00954v1, AI-written, Lean-formalised, not checked by a human) give *functional* lower bounds, meaning bounds for arithmetic circuits that only have to agree with HC_m on the Boolean cube? Over F_2 such bounds are Boolean circuit lower bounds. This package runs sanity tests and barrier checks.

Status: written proof, not independently audited.

**Verdict.** The functional route fails as a method. Both steps that look inside the circuit read formal data (the block-multilinear part, the low-degree part) that a functional circuit can set to anything cheap, at an additive cost of O(n) gates. What remains is not the method but a bare problem, functional hardness of the internal clause sums. In the flat branch that problem is at least as strong as P ⊄ SIZE(n^c) for every c.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Planting lemma: for any circuit g and any block-multilinear h, g(x₁²,…) + h(x) − h(x₁²,…) agrees with g on the cube, has block-multilinear part h, and costs s + 2s' + N₁ + 3 gates. Low-degree parts can be planted the same way. | PROVED |
| 1.3 | Sharp threshold: P ≡ f on the cube and deg P ≤ deg f ⇒ bm(P) = f; degree deg f + 1 already allows bm(P) ≠ f. The surviving regime is formal computation in disguise. | PROVED |
| 1.4 | A functional circuit for HC_S has formal degree ≥ S, so the low-degree regime cannot be reached from HC through the substitution step. | PROVED |
| 2 | False positive: an explicit multilinear F_m (dual-rail certificate polynomial) whose cube restriction is in AC⁰, so it is functionally poly-size over every field, but which is formally Hexagon-hard over every field (F_m(x,t,…,t) = (t(1−t))^L·HC_m). So affine-projection transfer (the "grid-complete" interface) cannot carry functional bounds; HC passes only because its substitutions are Boolean, and PERM (constant 1/2) fails. | PROVED, conditional on the Hexagon HC theorem for the formal half; KNOWN in substance (Hrubeš 2015) |
| 3 | If F_2 (or any characteristic-2 field) is in the flat case and the flat-case rate held functionally for the network polynomial f_{k,ℓ}, then P ⊄ SIZE(n^c) for every c. | PROVED (implication) |
| 4 | Lemma: g ↦ bm(M(g)) (multilinearise, then take the block-multilinear part) maps uniform functions to uniform tensors and takes time poly(2^n). So a multilinearisation repair with a constructive, large measure is a Razborov–Rudich natural proof. | PROVED |
| 4' | Whether the Hexagon price measure is constructive or large. | OPEN |
| 5 | ⊕P ⊄ P/poly fails relative to a PSPACE-complete oracle, holds relative to a random oracle, and is non-algebrising (Aaronson–Wigderson). | KNOWN |

## Known versus new

- The fact that the inside-the-circuit steps break functionally, and that HC's substitutions preserve {0,1}, is stated in the preprint's own Section 2.5. Theorem 1 is a quantitative strengthening (arbitrary planting, additive cost).
- The phenomenon in Theorem 2 (a polynomial-time Boolean function with a hard multilinear representative) is due to Hrubeš (ECCC TR15-067), from VP ≠ VNP. The dual-rail instance and its use as a test of the projection interface were not found in the literature.
- Proposition 1.3, Theorem 3 and Lemma 4 were not found in the literature; each is short and could be folklore.
- The relativisation and algebrisation facts are KNOWN.

## Weakest step

Section 1, after Proposition 1.4: the claim that in the paper's contracting-case construction the size S of the HC instance exceeds the running time T being accelerated was not checked against the exact literal count. The proved statement is weaker: functionality and polynomial degree bounds do not supply the degree bound the evaluator needs. Theorem 2 depends on the unaudited Hexagon theorem for its formal half.

## Open questions

1. Is the property "the wire network has large price length", applied to random block-multilinear tensors, large? Is it decidable in time polynomial in the tensor size?
2. A functional lower bound for f_{k,ℓ} against any natural restricted model (for example formulas, or circuits of formal degree k + 1) beyond what follows from the formal bound.
3. Is the dichotomy case (flat or contracting) of F_2 decidable? Theorem 3 matters only in the flat case.

## Credits

Forbes, Kumar and Saptharishi (functional lower bounds); Hrubeš (hardness of multilinearisation); Razborov and Rudich (natural proofs); Grochow, Kumar, Saks and Saraf, Forbes, Shpilka and Volk, and Chatterjee, Kumar, Ramya, Saptharishi and Tengse (algebraic natural proofs); Aaronson and Wigderson (algebrisation); Strassen, and Christandl, Vrana and Zuiddam (asymptotic spectrum). The VP ≠ VNP preprint is used only as a named hypothesis.
