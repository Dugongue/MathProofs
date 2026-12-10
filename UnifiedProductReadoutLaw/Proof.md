# The unified product-readout law: connecting arguments and adversarial tests

Status: informal, not independently audited. Each cell is proved in the package named; this file records (1) the three corrections that the statement of the law needs, with their short proofs, (2) the test matrix of the candidate laws of the second round against the cells, and (3) the reconciliation of overlapping results.

## 1. Three clauses the law needs, and why

### 1.1 Cancellativity
*Claim.* Without the clause "valued in a cancellative group" every formulation of the law by linear readouts is false.
*Proof.* PositivityKillsTheProductReadout Thm 1.1: over ℕ with nonnegative structure constants and positive coefficients every system is decidable (relevant coordinates are bounded by the right sides), although the rank-3 readout (0, 1, s)·(y, w, 1) = w + s is linear. With one sign (Thm 2.1) a fixed universal pattern returns. ∎

### 1.2 Named constants
*Claim.* "Universal" is not a property of (Λ, f) alone; the law must be stated as "pp-interprets Λ with the named constants, hence ≡ POLY_C(Λ)".
*Proof.* RetractionsSettleThePolynomialRingCells Thm 1.1: with a retraction ρ : Λ → k fixing the constants, every system with data in k is solvable over Λ iff over k. For Λ = F_q[t], k = F_q, C = ℤ: rank ≥ 3 and two-term systems have π = 3 (M1, M2 present), are ≡ POLY_ℤ(F_q[t]) = POLY(F_q), and are NP-complete. With t ∈ C they are ≡ POLY_t(F_q[t]), undecidable (Pheidas–Videla, cited by name). So the correct consequence of a mechanism is "≡ POLY_C(Λ)", and (U) means undecidability only when POLY_C(Λ) is undecidable. The same remark covers ℤ_p (UnitCosets Cor 3.4: rank 2 ≡ POLY(ℤ_p), decidable) and finite fields (NP-complete). ∎

### 1.3 Ring of scalars
*Claim.* Ranks and units must be computed over Λ = R(f), not over ℤ.
*Proof.* H_3(O_K), K imaginary quadratic, viewed as a ℤ-group: G/Z ≅ ℤ⁴, γ_2 ≅ ℤ², and every nonzero scalar functional of the commutator form has ℤ-rank 4, like the universal H_5(ℤ); yet CV-systems are decidable (ExponentEquationsInVirtuallySpecialGroupsAndBianchiCompletion, 3.1–3.3), because over Λ = O_K the form is det of rank 2 and O_K^× is finite. ∎

## 2. Test: do units act on the fragments uniformly?

### Proposition 2.1
Let SU(R) be the positive-existential theory of (R, 0, 1, +, |) with integer constants (the single-use Heisenberg fragment, HeisenbergFragmentLaw Thm B). Then SU(ℤ_(p)) and SU(ℚ) are decidable, while rank-2 completion over ℤ_(p) and over ℚ is undecidable.

*Proof.* ℚ: a | b iff a ≠ 0 or b = 0, so each atom is a disjunction of a linear equation and a linear inequation; after guessing which divisors vanish, the problem is linear algebra over ℚ. ℤ_(p): a | b iff a = b = 0 or (a ≠ 0 and v_p(a) ≤ v_p(b)). Guess which divisor terms L vanish; add L = 0 and the corresponding dividend = 0 as linear equations; the remaining atoms say L(x) ≠ 0 and v_p(L(x)) ≤ v_p(L′(x)). If such a system has a solution x ∈ ℤ_p^n, then, since its linear equations have integer coefficients, the solution set of the equations is the set of ℤ_p-points of a ℚ-affine subspace, in which ℤ_(p)-points are dense, and the remaining conditions are open near x (v_p(L) is locally constant where L ≠ 0, and {v_p(L′) ≥ k} is open); so there is a solution in ℤ_(p)^n. The converse is trivial. Hence SU(ℤ_(p)) equals the corresponding positive-existential theory of ℤ_p, which is decidable since it is expressible in the existential theory of ℚ_p (Ax–Kochen–Ershov, cited by name). Completion: UnitCosets Cor 3.2 (ℤ_(p)), public rational package with Bhargava–Burungale (ℚ). ∎

Combined with Martínez-Ranero (SU undecidable over every O_{K,S} with infinite units) and the open status of completion there: **completion is flipped by unit cosets (never finitely generated, UnitCosets Rem 3.5), divisibility by infinite finitely generated S-units.** No single property of Λ^× governs both fragments (HeisenbergFragmentLaw Thm D, which adopted Proposition 2.1 as its Thm B(b′)).

## 3. Test matrix (candidate laws of round 2 vs cells)

Legend: D decidable, U universal / ≡ POLY_C, ? open. "pred." = prediction of the law. ✓ agrees with the proved status, ✗ refuted, — not applicable.

| cell | proved status | Borel criterion | unit-gate law | LU law | port law | Heisenberg fragment law |
|---|---|---|---|---|---|---|
| ℤ, rank 2 | D | D ✓ | D ✓ | D ✓ | π=1 D ✓ | CV D ✓ |
| ℤ, rank 3 (every form) | U | U ✓ | — | U ✓ | π=3 ✓ | ✓ |
| ℤ_(p), p ≥ 11, rank 2 | U | U ✓ | U ✓ | U ✓ | unit links ✓ | ✓ |
| **ℤ_(2), rank 2** | **U** (UnitCosets) | U ✓ | **D ✗** | U ✓ | unit-coset links ✓ | ✓ |
| imaginary quadratic O_K, any h, rank 2 | D | D ✓ | D ✓ | D ✓ | ✓ | ✓ |
| **ℤ[t], integer data, rank 2** | **D (NP-c)** | D ✓ | D ✓ | D ✓ | ✓ | ✓ |
| **F_q[t], integer data, rank 3** | **NP** | stated only for H10-undecidable R — | — | — | π=3, needs the constants clause | needs the constants clause |
| **ℕ, any rank** | **D** | — | — | — | needs cancellativity (adopted) | — |
| ℤ_p, rank 2 | D (≡ POLY(ℤ_p)) | — (stated only for f.g. rings; an unrestricted Borel law would predict U ✗) | — | ≡ POLY ✓ | ✓ (hardness only) | ✓ |
| H_3(O_K) imag. quadratic, CV | D | — | — | D ✓ (over Λ) | ports over Λ ✓ | ✓ |
| triangle of rank-two forms | U | — | — | — | π=3 ✓ | M2 distributed |
| **SU over ℚ, ℤ_(p)** | **D** | U ✗ as a presentation-free law | — | — | — | "units flip both" ✗ (corrected to opposite regimes) |
| ℤ[1/p], real quadratic, rank 2 | ? | U | D | D (weak) | D | ? |
| 2-edge path | ? | — | — | — | π=2: D | ? |

Every surviving law agrees on every settled cell once the three clauses of §1 are added. They disagree only on ℤ[1/p] / real quadratic O_K (Borel: U; LU and port: D) and on the 2-edge path (port: D; coupled dimension: U).

## 4. Reconciliation of overlapping round-2 results

1. *Unit-gate tameness over f.g. domains* was found independently in ProductReadoutLawAndTheDecidableSide (Lang finiteness) and in UnitCosets (Prop 4.1, for the larger LU fragment, with effective S-unit theorem). Credit the LU form to UnitCosets; ProductReadoutLaw adopts it. A planned separate package on unit gates was not written; references to it in ExponentEquations… README (Open) and ProductReadoutLaw README should be read as pointing to UnitCosets Prop 4.1.
2. *The S-integer reduction* COMPL_2(O) ≤ Exp(SL_2(O)) is ProductReadoutLaw Thm 4.1; SIntegerBorelCell Thm 1 is its PID special case with the Borel identification, and Thm 2 (torus normal form for ℤ[1/p]) is new on top.
3. *The barrier for f.g. unit groups* (UnitCosets Prop 4.1) bars gadget proofs only; the divisibility theorem of Martínez-Ranero shows that f.g. infinite unit groups can produce undecidability by other means. Both UnitCosets and ProductReadoutLaw mark the LU-law prediction for ℤ[1/p] as weak.
4. *Lohrey–Zetzsche transfer with repeated variables*: the gap flagged in round 1 is real and is repaired in the Bianchi package (Lemma 1.1); the imaginary quadratic cell is now proved for every class number.

## 5. Why the verdict is "one mechanism, three irreducible sources"

All universality proofs compile DPRM into products and copies (addition then comes from J. Robinson's identity), so all of them must exhibit the gate (x, 1)·(y, w) = xy + w with three linked ports (PortNumber §1). M1 and M2 are decided by finite linear algebra on the interface over Λ (port number, rank over Λ, signs). M3 is decided by an arithmetic property of Λ that depends on the fragment (Proposition 2.1), and for the pinned fragment the only proved sufficient conditions (field, unit coset 1 + qΛ) never hold for finitely generated rings (UnitCosets Rem 3.5), while the necessary side over number rings is the open sandwich LU ≤ COMPL_2 ≤ Exp(SL_2). Until ℤ[1/p] is decided, M3 cannot be stated as a ring invariant, and the law is a uniform statement with a uniform mechanism but not a single checkable invariant.
