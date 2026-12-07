# ReflectionCostOfProvabilityReductions

**Status: written proof, not independently audited.**

H10 ("F has an integer zero") and H10_T ("the theory T proves that F has an integer zero") are the same set of polynomials. Seeing this inside a theory S costs at least Con(T), and uniform Σ₁-reflection RFN_Σ₁(T) suffices (earlier package ProvableReductionsBetweenUndecidableProblems). Here we show that RFN_Σ₁(T) is exactly the cost for every *faithful* reduction, meaning one for which S knows that T sees the forward implication instance by instance. This covers every reduction met in practice. We isolate the exact obstruction for unfaithful ones. We also record the base theories of the main reductions and extend the consistency-rank theorem beyond ε₀ under an explicit Π₁-conservation hypothesis.

## Results

| # | Statement | Status |
|---|---|---|
| 1.2 | For sound S ⊇ EA: an S-correct, S-faithful elementary reduction H10 → H10_T exists iff the identity is one iff S ⊢ RFN_Σ₁(T) | PROVED |
| 1.3 | Every S-correct reduction makes S prove Con(T) and the consistency of T with a "shadow" family of true Π₁ sentences, one for each true Π₁ sentence. RFN_Σ₁(T) is the same statement for the sentences themselves, and faithfulness is exactly what converts one into the other | PROVED |
| 1.4 | Is there an unfaithful correct reduction provable in some S ⊬ RFN_Σ₁(T)? | OPEN |
| 2 | Base theories: the encoding layer (systems ↔ single equations, Z ↔ N one way, straight-line product fragments, the Horner chain putting input bits into a value) is IΔ₀-provable. N → Z needs Lagrange (IΔ₀ + weak pigeonhole, cited). The universal step (MRDP) is EA-provable, and IΔ₀ is open. Pell-torus reductions are exactly EA | PROVED / KNOWN as marked |
| 3.1 | Under the Π₁-conservation hypothesis T ≡_{Π₁} ⋃_{α≺λ} EA_α, the consistency rank on T-refutable instances of any EA-provably complete problem takes exactly the values 0 and the successors below λ. Its height is λ, not attained, and it is invariant under EA-provable reductions | PROVED under the hypothesis. The hypothesis is KNOWN for PA and ACA₀ (λ = ε₀) and IΣ_n (λ = ω_{n+1}). CONDITIONAL for ATR₀, Π¹₁-CA₀ and beyond |
| 3.2 | ZFC: no notation with the hypothesis is known, and without fixed notations the rank collapses (Turing–Feferman) | OPEN |

## Known versus new

Known and cited: Gaifman–Dimitracopoulos (MRDP in EA); Wilkie's remark (IΔ₀ ⊢ MRDP ⇒ NP = co-NP); Berarducci–Intrigila (Lagrange in weak arithmetic); Schmerl and Beklemishev (Π₁-conservation formulas); Turing and Feferman (completeness of progressions); Pakhomov–Walsh (reflection ranks). The equivalence RFN_Σ₁(T) ⟺ "T is consistent with every true Π₁ sentence" is standard. We did not find Theorem 1.2, Proposition 1.3 or the uniform form of Theorem 3.1 in the literature. Each is a short argument from standard ingredients.

## Weakest step

Theorem 1.2 uses the uniform formalised MRDP theorem: EA proves, uniformly in the Σ₁ sentence φ, that EA proves φ ↔ σ(F_φ). Theorem 3.1 for theories beyond PA and IΣ_n depends on an unchecked conservation hypothesis.

## Open questions

- 1.4 above: does an unfaithful correct reduction lower the cost?
- The Π₁-conservation formula for ATR₀, Π¹₁-CA₀ and KP along their standard notation systems, and any analogue for ZFC.
- IΔ₀ ⊢ MRDP (classical open problem; not claimed).

## Credits

H. Gaifman, C. Dimitracopoulos; A. Wilkie; A. Berarducci, B. Intrigila; U. Schmerl; L. Beklemishev; A. Turing; S. Feferman; F. Pakhomov, J. Walsh; K. Gödel.

Files: Proof.md.
