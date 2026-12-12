# Algebraic points of bounded degree are undecidable for every degree bound

**Status: written proof, not independently audited.**

## Summary

Now that ℤ is Diophantine in every number field (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale 2612.08971), Hilbert's tenth problem is undecidable over each fixed number field. This package treats the problem over a whole class of fields at once: does an integer polynomial have a zero in *some* field of the class? For classes of bounded degree it is still undecidable. The proof forces the field.

**Lemma 1.1 (combiner).** X^{d+1} − 2Y^{d+1} vanishes in a field of degree ≤ d only at (0, 0). So systems become single equations uniformly over all fields of degree ≤ d.

**Theorem 2.1 (degree forcing).** Let 𝒞 be a nonempty class of number fields of bounded degree, d its largest degree, and L ∈ 𝒞 of degree d with primitive element θ of minimal polynomial f. Then G ↦ X^{d+1} − 2Y^{d+1} evaluated at (G(x), f(t)) reduces H10(L) to H10(𝒞) with one extra unknown. A zero in a member of 𝒞 contains a copy of L, so it lies in L.

**Corollary 2.2.** For every d ≥ 1, "has an algebraic zero of degree ≤ d" and "has an algebraic zero of degree exactly d" are many-one Σ⁰₁-complete. In particular it is undecidable whether a polynomial has a quadratic point. The same holds for zeros in totally real fields of degree ≤ d, CM fields of degree ≤ 2d, fields of a given signature or Galois group (given one field of the top degree), and for every nonempty c.e. class of bounded degree.

**Corollary 3.1 (counts).** If HTP_N(L) is undecidable, then so is HTP_{N+1} for every bounded class with top degree [L:ℚ] that contains L. For d = 1 the count is 27 (Sun). For d ≥ 2 no unconditional explicit count is known, because none is known for any L ≠ ℚ. The quadratic counts 54, 101, 114 and 102/115 all rest on retained external premises; none of them uses the 3k + 8 selector.

**Theorem 4.1 (independence).** For every consistent c.e. T ⊇ Q and every d, some G has no algebraic zero of degree ≤ d, yet T does not prove this.

**Contrast.** Without a degree bound the problem collapses. Every nonconstant polynomial has an algebraic zero, and "a zero in some totally real field" is decidable (companion package). So the degree bound is exactly what carries the undecidability.

## What changed versus earlier packages

- HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField and OneEquationIndependentOverEverySubringOfANumberField work one field at a time. Here the question is posed over a union of fields, and both undecidability and independence hold uniformly over the union.
- UniformDiophantineIntegersAcrossNumberFields leaves open whether one formula defines ℤ in all fields of degree d. The present results do not need such a formula: they force the field instead. Remark 4.2 records what still needs it, namely independence for each field of degree ≤ d separately.

## Open questions

1. An explicit unconditional unknown count for quadratic points, which needs one for some quadratic field.
2. Does H10(ℚ) reduce to Pts_{≤d} with no new unknowns? Equivalently: can rationality of coordinates be forced uniformly in fields of degree ≤ d?
3. One G that is T-independent over every field of degree ≤ d separately (this needs bounded-shape uniform definitions).
4. Points of odd degree, points of prime degree, and other degree-unbounded classes with no maximal member: decidable or not?

## Credits

Alpöge et al. (Dec 2026, confirmed) and Bhargava–Burungale (2612.08971) for (★). Z.-W. Sun (27 unknowns over ℚ). Eisenstein; Dirichlet; M. Davis (diagonal independence). The ℤℚ Diophantine Project for the premise-dependent quadratic counts.
