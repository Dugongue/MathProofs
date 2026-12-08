# Polynomial-time and bounded-description witness rungs for Hilbert's tenth problem over entire functions

**Status: written proof, not independently audited.**

Setting: entire functions of two complex variables, language {z₁, z₂, e^{2πiz₁}, e^{2πiz₂}}, systems with integer coefficients. Earlier packages showed that the same family of systems is Σ¹₁-complete with arbitrary witnesses, Σ⁰₃-complete with computable witnesses, Σ⁰₂-complete with witnesses of exponential type, and at the level of Hilbert's Nullstellensatz with exponential polynomials of bounded size. This package fills in the feasible rungs.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Witnesses = all exponential polynomials (two variables, this language; or one variable, language {z}): Σ⁰₁-complete | PROVED (undecidability KNOWN: Chompitaki, Garcia-Fritz, Pasten, Pheidas, Vidaux) |
| 2 | Witnesses with polynomial-time computable names: Σ⁰₂-complete; the same for every uniformly enumerable class of total algorithms containing polynomial time (exponential time, elementary, primitive recursive, provably total in PA) | PROVED |
| 3a | Polynomial-time witnesses whose programs have description length ≤ s and clock (k+s)^c, with s, c in the input: Π⁰₁-complete | PROVED |
| 3b | Computable witnesses whose programs have description length ≤ s, s in the input: Π⁰₂-complete | PROVED |

Combined ladder for one language:

| Witnesses | Complexity |
|---|---|
| exponential polynomials, size in unary | NP-hard; PSPACE; AM from announced ERH (earlier package) |
| all exponential polynomials | Σ⁰₁-complete |
| polynomial time, bounded description | Π⁰₁-complete |
| polynomial time (or any total class above it) | Σ⁰₂-complete |
| exponential type / finite order | Σ⁰₂-complete (earlier package) |
| computable, bounded description | Π⁰₂-complete |
| computable | Σ⁰₃-complete (earlier package) |
| all | Σ¹₁-complete (earlier package) |

Two lessons: (i) feasibility of the witnesses costs nothing beyond a growth bound — polynomial-time witnesses sit exactly where exponential-type witnesses do, at Σ⁰₂, and the jump to Σ⁰₃ happens exactly when the witness algorithms stop being uniformly enumerable as total algorithms; (ii) bounding the description length of the witness removes the leading existential number quantifier (Σ⁰₂ → Π⁰₁, Σ⁰₃ → Π⁰₂).

## Key idea

The Σ⁰₂-hard family codes a non-halting counter-machine run by integer constants on the lines z₂ = n. The earlier gluing used the factor (z₂/n)³, whose tails decay polynomially, so evaluating a witness to precision 2^{−k} needs exponentially many lines. Replacing it by the Gaussian factor e^{−(z₂−n)²} keeps the values on integer lines and makes the tail negligible after O(k) lines; all data on those lines (configurations, four-square paddings) are then computable in time polynomial in k, by brute force. Soundness of the systems is inherited unchanged.

## Known versus new

Known: the four earlier rungs (cited packages), undecidability over exponential polynomials, Σ⁰₃-completeness of non-empty computable Π⁰₁ classes (Cenzer–Remmel). Not found in the literature: rungs 2, 3a, 3b and the Gaussian-gluing completeness argument (light search only; no novelty claimed).

## Weakest step

The polynomial-time evaluation of the division and point-ideal quotients (Cauchy integrals and Gauss–Legendre quadrature with error bounds written briefly) and the evaluation-to-name lemma. Rung 3b relies on the uniformity of the witness functional in the computable-witness ladder package (cited).

## Open questions

1. One variable, language {z}: is the polynomial-time rung still Σ⁰₂-hard?
2. Bounded description in the exponential-type rung (type and constant given): Π⁰₁-complete? Upper bound holds; hardness likely by the same construction, not written out.
3. Counting versions of the bounded-size rung.

## Credits

Cited: J. Denef (Pell equations over polynomial rings); N. Chompitaki, N. Garcia-Fritz, H. Pasten, T. Pheidas, X. Vidaux (exponential polynomials); D. Cenzer, J. Remmel (index sets of Π⁰₁ classes); M. Minsky (counter machines); Y. Matiyasevich, J. Robinson, M. Davis, H. Putnam (DPRM). Repository packages: GrowthBoundsCutAnalyticHilbertTenthToSigmaTwo, WitnessEffectivityLadderForAnalyticHilbertTenth, HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete, BoundedSizeWitnessesForEntireFunctionHilbertTenth.
