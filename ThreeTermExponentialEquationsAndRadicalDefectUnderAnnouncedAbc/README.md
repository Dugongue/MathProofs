# Three-term exponential equations: what the announced abc inequality decides, and where it is blind

**Status: written proof, not independently audited; conditional results depend on statements announced without
proof.**

## Question

L. Alpöge and a coauthor announced in December 2026, as Lean statements without proof, the abc inequality over Q with
explicit constant tower(3, 12n+90) at ε = 1/(n+1) (`AbcInequalityRationals.lean`) and a degree-uniform abc inequality over
number fields (`AbcInequalityFields.lean`). Abc acts on an equation only through radicals. For exponential Diophantine
equations whose terms are constants times fixed-prime powers with variable exponents times variable powers x^q, exactly
which equations does it decide, which does it not see at all, and does it move the repository's thresholds for the
fixed-base Pell-exponential language (ν_exp, the least undecidable number of unknowns, known 3 ≤ ν_exp ≤ 9
conditionally)?

## Results

| # | Statement | Status |
|---|---|---|
| Thm A | Monomial three-term equations c₁u₁x₁^{q₁} + c₂u₂x₂^{q₂} + c₃u₃x₃^{q₃} = 0 (u_i S-units with unknown exponent vectors, x_i coprime to S and pairwise coprime, q_i unknown): if every active exponent is ≥ 2 and the radical defect σ = Σ_{active} 1/q_i is < 1, the reduced size is ≤ K₁⁴R_S⁶, (K₅R_S^{7/6})^36 or (K₄₁R_S^{43/42})^1764 for one, two, three active terms (K_n = tower(3, 12n+90)) | CONDITIONAL on `AbcInequalityRationals.lean` |
| Cor A.1 | The hyperbolic solution set is a computable Presburger-definable set (finitely many active data; common S-unit scaling; parity of free exponents of ±1) | CONDITIONAL |
| Examples | 2^a + 3^b = x^q: x^q ≤ K₁⁴·6⁶; 2^n + D = x^q: x^q ≤ K₁⁴(2 rad D)⁶; Pillai and Fermat–Catalan as in the companion package | CONDITIONAL |
| Thm B | Exact residue: every other solution lies in one of four patterns: (L) an active exponent 1, (C) two active squares, (Sph) spherical, (Euc) Euclidean signatures. A single equation with active exponents ≥ 2 is decidable relative to the Euclidean cells (genus-one twists of j = 0, 1728) | CONDITIONAL; (C) and (Sph) parts unconditional (sketch for (C)) |
| Prop D | Invisibility: in all four residue patterns the abc inequality gives no bound, and (L), (C), (Sph) contain equations with infinitely many solutions of unbounded size | PROVED |
| Thm C | Finite systems of hyperbolic-restricted monomial relations plus arbitrary Presburger constraints across all unknowns are decidable; hyperbolic relations are inert in any Presburger context | CONDITIONAL |
| Thm E | Number-field version, uniform in the degree with the root-discriminant term; finiteness for ratios | CONDITIONAL on `AbcInequalityFields.lean` |
| Cor E.1 | Pell coordinates equal to c·(S-unit)·x^q, q ≥ 2: finitely many indices, explicit bound | KNOWN unconditionally (Pethő; Shorey–Stewart); abc adds explicitness |
| Prop F | ν_exp: abc moves neither bound. The open cell above fibre dimension 2 (two-index divisibility with free quotient) is pattern (L) or four-term, so abc is blind there; power-value links Pell coordinate = c·u·x^q can be added to the Pell-exponential language in any fibre dimension without changing decidability | PROVED (given the repository descriptions) |

## Known versus new

Known: abc ⇒ finiteness for individual equations of these shapes (Pillai, Fermat–Catalan, Ramanujan–Nagell type),
Beukers (spherical), perfect powers in binary recurrences (Pethő, Shorey–Stewart), effective S-unit equations (Baker,
Győry). New: the uniform class with S-unit factors and variable exponents everywhere, the explicit bounds from the
announced constant, the exact four-pattern residue with the invisibility statement, the Presburger inertness of
hyperbolic relations in systems, and the negative answer for the repository's exponential threshold ν_exp with the
precise reason.

## Weakest step

Theorem B's decision of pattern (C) (S-integral points on conics with coprimality conditions) is a sketch.
Proposition F(ii) relies on the repository's description of the open fibre-dimension-3 cell.

## Open questions

- Pattern (L) in the Pell-exponential language: two-index divisibility between recurrence terms (decidability open).
- Four-term relations (additive shifts X_n + k = x^q, x^p + y^q + z^r = w^s) need an n-term abc, which was not announced.
- Systems sharing unknowns across spherical or Euclidean relations are ordinary Diophantine systems; where do they first
  become undecidable?

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. A. Baker; K. Győry;
F. Beukers; A. Pethő; T. N. Shorey and C. L. Stewart; S. S. Pillai; S. Ramanujan and T. Nagell; H. Darmon and
A. Granville; M. Davis, H. Putnam, J. Robinson, Y. Matiyasevich; M. Presburger. Builds on repository packages
VariableExponentFermatAndPillaiEquationsUnderAnnouncedAbc, PellExponentialLinksOverPolynomialRings,
PellToriFibreDimensionTwoDecidable, DivisibilityBetweenRecurrenceTermsUnderAnnouncedSubspace,
FixedBaseExponentialEquationsAndPellToriDecidability.

Proofs: [Proof.md](Proof.md).
