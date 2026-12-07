# WindingNumbersOfEntirePellSolutions

**Status: written proof, not independently audited.**

## Question

Let d ∈ C[z] be square-free of degree m ≥ 2. The entire solutions of a² − d(z)b² = 1 form a group

  G_d ≅ {±1} × exp(w·O(C)) × Z^{m−1},  where w² = d,

and the integers are winding numbers (folder `PellEquationsOverEntireFunctions`). Over C[z], Denef extracts integers from Pell solutions. Over the ring O(C) of entire functions, evaluation and divisibility only see the winding numbers mod 2.

This folder asks:
- Is the identity component ±exp(wO) Diophantine in O(C)?
- Is any multiplicative relation on winding numbers Diophantine?

Either would be a route to undecidability of Hilbert's tenth problem over O(C).

## Results

| Statement | Status |
|---|---|
| **Fibre-dimension-one barrier.** Let a Diophantine definition of a subset of G_d use auxiliary unknowns whose solution has generic fibre dimension ≤ 1 over C(z). If the set contains a transcendental solution f, then it contains f·u^N for every u ∈ G_d that is ≡ 1 to high order on a finite set and has positive signs at the roots of d. So its winding numbers contain a full coset c(f) + 2N·Z^{m−1}. | Proved (relies on the classification of entire solutions of transcendence degree one) |
| Consequently ±exp(wO) has no such definition. No relation c(g) = Q(c(f)) with Q non-affine, and no product relation on winding numbers, is cut out on transcendental solutions by such definitions: the class relation always contains a full lattice line. | Proved (same) |
| **Constant exponents suffice.** For d = z² − 1, if {(c, e^{cw}) : c ∈ C} (written as Pell pairs) is Diophantine, then Z is Diophantine in O(C) and H10 over O(C) with coefficients in Z[z] is undecidable. The reason: (e^w − 1) divides (e^{cw} − 1) on the curve w² = z² − 1 iff c ∈ Z. | Proved |
| Whether ±exp(wO) is Diophantine (by definitions of fibre dimension ≥ 2); whether {e^{cw}} is; whether any non-semilinear relation on winding numbers is | Open |

## Method

- An entire solution of transcendence degree one lies on a surface whose generic fibre is a line, a split torus, a twisted torus or a hyperbolic curve.
- Only a twisted torus with the same quadratic extension K(√d) maps non-constantly to the Pell torus. Such a map is a translate of g ↦ g^N.
- Jet freedom on the Pell group (any class in 2Z^{m−1}, any admissible jets) then moves the winding number of the parameter, and the solution stays in the set.
- For the constant-exponent statement: divisibility in O(X) = O ⊕ wO is Diophantine, constants are Diophantine (Picard), and e^w − 1 vanishes at a point with w = 2πi.

## Open questions

- Is ±exp(wO) Diophantine in O(C) for some d of degree ≥ 2?
- Is {e^{cw} : c ∈ C}, with its parameter, Diophantine?
- Is any non-semilinear relation on winding numbers Diophantine? Any such definition must use witnesses of transcendence degree ≥ 2 that are not of torus type, in parallel with the exponential set {(c, e^{cz})} (folder `ExponentialsAndTorusFibresOverEntireFunctions`).

## Credits

- J. Denef (Trans. AMS 1978): Pell equations over polynomial rings.
- Y. Matiyasevich: undecidability over Z.
- H. Pasten (arXiv:2406.12791, holomorphic functions of bounded order) and J. Chompitaki, N. Garcia-Fritz, H. Pasten, T. Pheidas, X. Vidaux (arXiv:2004.00612, exponential polynomials): Pell methods under growth restrictions. The barrier here shows why growth control is essential in the full ring O(C).
- T. Pheidas and X. Vidaux (arXiv:1711.09412): context.
- Classification of transcendence-degree-one solutions: it cites Imayoshi (1983) and Noguchi (1985) for the big Picard theorem in families.
- A light search found no earlier statement of the results above.
- Extends `PellEquationsOverEntireFunctions`, `EntireSolutionsOfTranscendenceDegreeOne` and `ExponentialsAndTorusFibresOverEntireFunctions`.

Files: [Proof.md](Proof.md).
