# Announced Vojta, abc, Szpiro and Roth statements: what implies what, and whether the constants match

Status: written proof, not independently audited; conditional results depend on statements announced without proof.

On 7 December 2026 L. Alpöge and a coauthor released Lean statements, without proofs, of Vojta's conjecture with explicit tower constants (VojtaConjecture.lean), of abc over Q and over number fields (AbcInequalityRationals.lean, AbcInequalityFields.lean, AbcInequalityRelative.lean), of Szpiro's conjecture (SzpiroConjecture.lean), and of effective Roth and Ridout (EffectiveRoth.lean, EffectiveRidout.lean). This package works in the reverse direction. It specialises the announced Vojta statement to the projective line and compares the result with the announced abc, Szpiro and Roth constants. It also lists the announced statements that follow from other announced statements.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | `AbcInequalityFields.Statement` follows from `AbcInequalityRelative.Statement`. `SharpInequalityFixedDegree` is `RelativeForm` at k = Q, with the identical constant 2^2^((d+3)!^160 (n+2)^2), because the k-term becomes C·(0 + 1^E) = C. `InequalityFixedDegree` follows from `SlopeOneExplicit`: the radical slope and the exponent E = 2^(2^13(t+2)) are the same, and the discriminant slope 2^(2^13(t+2)) is at most tower(2, 2^16(t+2)). `SharpInequalityAllDegrees` already follows from `SharpInequalityFixedDegree`, since tower(2, X) ≤ tower(3, Y) with X = (d+3)!^160(n+2)^2 ≤ Y = (d+3)!^(80(d+1))(n+2)^(d+1) for d ≥ 1. | PROVED (reading of the Lean statements) |
| 2 | `SzpiroConjecture.ConstantComputable` is true unconditionally: the constant is built from tower, products and sums, so it is primitive recursive. | PROVED |
| 3 | `SzpiroConjecture.OverField` follows from abc over F with slope 1 + 1/(36m+41) and constant sharpConstant(d, 36m+40). This follows from the classical "X^{5/6}" derivation, carried out with the projective point (c4³ : c6² : 1728Δ). The slope matches exactly: 6(1+ε)/(1−5ε) = 6 + 1/(m+1) for ε = 1/(36m+41). The factor 7 bounds 6/(1−5ε) ≤ 41/6. sharpConstant = tower(100(d+1), d+n) dominates the FixedDegree abc constant by an astronomical margin. So OverField is redundant given AbcInequalityFields (and hence given AbcInequalityRelative). | PROVED implication (sketch for the places above 2 and 3) |
| 4 | `SzpiroConjecture.OverRationals` is the same derivation over Q from `AbcInequalityRationals` at index n+5. The constant integerConstant(n+5) = tower(3, 12(n+5)+90) is exactly the abc constant at that index. The shift by 5 is precisely what makes 1 − 5ε > 0. So OverRationals is redundant given AbcInequalityRationals. | PROVED implication at primes ≥ 5; the 2- and 3-parts (the factors 6^12 and 36) are not checked line by line |
| 5 | `VojtaConjecture` (`vojtaExplicit`, first clause) on (P¹_Q, D = [0]+[1]+[∞], K = −2[∞], A = [∞]) gives abc over every number field F of degree d, with the root-discriminant term at coefficient 1: h(x) ≤ (1 + 1/(n+1))(rad(x) + log\|D_F\|/d) + C_V(d,n), where C_V(d,n) ≤ e² and e = max(fiveExponentials 3, threeFold(d+3, n+2)). The data has size g = 3. The modulus forces log N ≈ e log e, and the exceptional set is the finite set of algebraic numbers of height ≤ e·log 2. | CONDITIONAL on VojtaConjecture.lean |
| 6 | Constants are not reproduced. C_V is a tower of height about 5 in d (threeFold(d+3,·) = tower(3, (n+4)^(2^(2·10^15(d+4)^5)))), and never smaller than tower(5, 1.0·10^19). The announced FixedDegree abc constant is tower(2, (d+3)!^160 (n+2)^2). Vojta's second (all-degree) clause has a discriminant slope that grows like (log 2d)^B, whereas `InequalityFixedDegree` has a constant slope. So the announced abc statements are not redundant given the announced Vojta at the level of constants. They are redundant at the level of decidability: every "computable constant" consequence of abc used in this project already follows from Vojta alone. | CONDITIONAL (comparison) |
| 7 | Szpiro over fields **is** redundant given Vojta alone: sharpConstant(d, ·) has tower height 100(d+1) ≥ 200, which dominates C_V. OverRationals is not obtainable this way, because exp(C_V) is far above tower(3, 12n+150). | CONDITIONAL on VojtaConjecture.lean |
| 8 | Roth and Ridout from Vojta. The P¹ specialisation with D = (α) + (0) + (∞) gives Ridout's inequality. Its dependence on the primes is linear: the threshold is about (4/ε)·Σ_{l∈S} log l, which is better than the factor C(d,t) in `EffectiveRidout`. Its dependence on the height of α is a tower: data size g ≈ deg f + log₂ L(f), and the threshold is at least fiveExponentials(g). `EffectiveRoth` is linear in log L(f), so it is not implied by the announced Vojta through any specialisation whose data encodes α. Ridout (S = ∅) implies Roth only with Ridout's much larger constant. | CONDITIONAL (comparison); "no other route" is not proved |
| 9 | Consistency. Every Vojta-derived constant is weaker than the corresponding announced constant, so there is no tension. Discriminant coefficient 1 at bounded degree, with a degree-dependent constant, agrees with Vojta's 1998 formulation. The all-degree clauses carry a growing discriminant slope or additive term, as Masser's examples on abc with discriminants require. | PROVED (comparison) |

## Known versus new

The implications abc ⇒ modified Szpiro (Oesterlé, Nitaj), Vojta ⇒ abc with discriminant (Vojta 1998), and Vojta/subspace ⇒ Roth/Ridout are classical. New here:
- the exact internal redundancies among the announced files (results 1, 2, 4, and 3 with the slope identity);
- the explicit Vojta-derived abc constant, and the fact that the Vojta tower constants do not reproduce the announced abc or Roth constants;
- the fact that Szpiro over fields nevertheless follows from Vojta alone.

## Weakest step

Result 3: the bound on the local defect γ_v − (α_v + β_v + 1) at places above 2 and 3 over ramified fields, claimed to be O(e_v). At places v ∤ 6 the needed inequality γ_v ≤ α_v + β_v + 1 is proved from minimality. Result 5: the choice of Weil functions with explicit modulus N ≈ (e!)², and Mathlib's normalisation of finite places, are read but not formally checked.

## Open

- Is `EffectiveRoth` (threshold linear in log L(f)) implied by any combination of the other announced statements? Neither the Belyi route from abc nor the Vojta route gives linear dependence.
- Does `AbcInequalityRelative.SlopeTwoExplicit` follow from `SlopeOneExplicit`? It does not when the radical dominates (slope 2 + 1/(t+1) on log D is larger, and B(t) differs). Not settled.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (VojtaConjecture, AbcInequalityRationals, AbcInequalityFields, AbcInequalityRelative, SzpiroConjecture, EffectiveRoth, EffectiveRidout). P. Vojta (Diophantine approximation and value distribution; "A more general abc conjecture", 1998). J. Oesterlé, A. Nitaj (abc and modified Szpiro). L. Szpiro. K. F. Roth, D. Ridout. D. Masser (abc and discriminants). E. Bombieri (Roth's theorem and abc). A. Ogg, J. Tate (minimal models, conductor).
