# Polynomial points on twisted tori over C(z)

Status: **written proof, not independently audited.**

Question. For a polynomial system over Q̄[z] whose generic fibre over Q̄(z) is (an affine model of) a non-split norm-one torus a² − d(z) b² = 1, decide whether it has a polynomial solution. The polynomial points are norm-one S-units (powers of Pell units) subject to jet conditions at finitely many bad points, and it was unclear whether these conditions lead to Skolem-type problems (vanishing of exponential polynomials in the exponents).

Answer. They do not: the jet conditions coming from any affine model of a one-dimensional torus are semilinear in the exponents.

## Results

| # | Statement | Status |
|---|---|---|
| Lemma 1 | Polynomial points lie in Γ = norm-one S-units = {±1} × Z^r, with a computable basis | proved (cites Masser's effective relation bounds) |
| Prop. 2 | At each bad point the allowed local set is a finite union of t-adic balls, computably | proved |
| Thm A | The polynomial points form a finite union of cosets of subgroups of Γ, computably | proved |
| Thm B | Existence of a Q̄[z]- (equivalently C[z]-) point on a twisted-torus component is decidable | proved |
| Cor. C | H10 over C[z] (coefficients Q̄[z]) is decidable for systems with generic fibre of dimension ≤ 1 | conditional on the cited inputs for hyperbolic components (effective Mordell over function fields) |
| Remark | Undecidability over C[z] (Denef) therefore needs generic fibre dimension ≥ 2 | consequence of Cor. C |

Mechanism: a ball condition φ ≡ c mod t^j on f = ±∏ u_i^{n_i} at a split point says only "valuation = μ" (linear in n), "leading coefficient = c₀" (a multiplicative equation ∏ γ_i^{n_i} = c₀) and "first j − 1 log-coefficients prescribed" (linear equations over Q̄ in integer unknowns). The finite-union-of-balls structure of {ψ : v(Q(ψ)) ≥ M} in a one-variable valued field is what rules out general exponential-polynomial conditions.

## Open questions

- Fibre dimension 2 over C[z]: which two-dimensional generic fibres carry the Denef encoding, and is there a decidable class (e.g. products of two tori, where the analogue of Proposition 2 fails because two-variable valuation conditions need not be finite unions of polydiscs)?
- Unconditional Corollary C: remove effective Mordell from the hyperbolic case (degree bounds for polynomial sections of hyperbolic curve families).
- Rings between C[z] and O(C) (e.g. exponential polynomials, finite-order entire functions): does Theorem A survive when the unit group Γ is replaced by a larger group?

## Credits

Tsen's theorem; Newton–Puiseux; D. Masser, "Linear relations on algebraic groups" (1988), and G. Ge (1993) for effective multiplicative relations; J. Denef (1978) for undecidability of H10 over polynomial rings in characteristic zero. Companion packages in this repository: PolynomialSectionsOfHyperbolicCurveFamilies, PellEquationsOverEntireFunctions, EntireSolutionsOfTranscendenceDegreeOne.

Proofs: [Proof.md](Proof.md).
