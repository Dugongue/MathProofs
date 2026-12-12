# Hilbert's tenth problem over every number field, in Lean: from Alpöge's announced abc plus seven named inputs (round 5)

**Status: partial formalization, not fully formalized.** This supersedes HilbertTenthOverNumberFieldsLeanRoundFourFinerInputs.

The main theorem compiles in Lean 4 v4.36 against Mathlib, TauCeti and PaperLib, with no `sorry` and no new axioms. It has not been independently audited.

## Main theorem

```lean
theorem H10NumberFields.R5Full.undecidable (gSel : R4C.Gap_Lemma33_Selmer)
    (gRed : R5D.Gap_PointReduction) (gFE : R5D.Gap_FrobInEis)
    (gKM : R5C.Gap_KummerMoves) (g817 : R4D.Gap_KMM817) (gK : R2D.Gap_KMM20)
    (g314 : R3B.Gap_Prop314Z)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K
```

`#print axioms`: `[propext, Classical.choice, Quot.sound]`.

## Newly proved in this round

- **Lemma 3.3, the ℤ[ζ₃]-module structure.** ℤ[ζ₃] is a PID (Mathlib's `three_pid`), and an index count [A : πA+T] = 3 forces the free part to have rank 1.
- **Lemma A.3, the norm-polynomial set-up.**
  - The polynomial is a determinant of structure-constant matrices.
  - The normal closure is a splitting field.
  - A prime above v is unramified, so e = 1, and (det M)² = disc F.
- **Definition 3.11, the Diophantine coding.**
  - Each Galois conjugate of a row is one fixed rational expression in point values.
  - These rows are fed into Lemma 3.10 over M, and the result is brought down to K by Weil restriction.
  - The round also adds reusable tools for substituting rational functions and Weil-restricting with Galois maps.
- **Lemma 3.8, the totally positive unit adjustment.** Uses Mathlib's fundamental cone, adjusting by the square of a unit.
- **Lemma 3.8, the Galois and narrow-class-field placement.**
  - Proved: splitting in H and M, the totally positive generator (from TauCeti's narrow Hilbert class field), the non-cube property, and a common Galois closure containing the cube root β.
  - One Kummer step remains; it is listed below.
- **Lemma 3.6(2).** Reduced to two textbook facts, listed below.
  - Proved: the residue field is finite, the conjugate place lands in the same field, the cubic twist works, and c + d = 3 with c, d ≠ 0.
  - Supersingular primes need not be excluded.

Everything proved in earlier rounds is retained:
- Lemma 5.1 (explicit Belyi map), DPRM, Rumely, Siegel, Denef.
- The formal-group bounds and the Néron–Tate bound.
- The §3.1 coding and the every-number-field predicate of arXiv 2611.16130 v1.
- Dedekind–Kummer, the CRT step of Lemma 3.10, Lemma 3.6(1), and the analytic Chebotarev step.

## Remaining named inputs

**Textbook (provable with more Lean work)**

| Hypothesis | Content | Source |
|---|---|---|
| `Gap_PointReduction` | reduction of points modulo a good place is a homomorphism commuting with [ω] | Silverman, AEC VII.2.1 |
| `Gap_FrobInEis` | over 𝔽_q ∋ ζ₃, Frobenius on y² = x³ + a² acts as some π ∈ ℤ[ζ₃] | Deuring; AEC II.10, III.4.2, V.3.1 |
| `Gap_KummerMoves` | the cube root β is not in the compositum of H, M and the narrow Hilbert class field (inertia argument) | arXiv 2612.08971, l.1349–1352 |

**Deep external results**

| Hypothesis | Content | Source |
|---|---|---|
| `Gap_Lemma33_Selmer` | a twist with #E_a(M)/πE_a(M) = 9 | arXiv 2612.08971 §A.1; Prop. 3.1 of Alpöge–Bhargava–Ho–Shnidman (2026 preprint) |
| `Gap_KMM817` | Prop 8.17 | Kai–Matsuda–Matsumoto et al., arXiv 2012.15669 |
| `Gap_KMM20` | prime constellations in number fields | arXiv 2012.15669, Thm 1.4 |
| `Gap_Prop314Z` | every integer satisfies the predicate over ℚ | arXiv 2611.16130 v1, Prop 3.14; uses Tian–Yuan–Zhang and Gross–Zagier |

None of the seven is among Alpöge's announced statements. The four deep inputs form the honest boundary of an "Alpöge only" formalization. Removing them would mean formalizing three bodies of work:
- Gross–Zagier and Waldspurger-type results;
- higher-order Fourier analysis with a relative multidimensional Szemerédi theorem;
- the 2026 prime-triples theorem.

## Notes on statements

- **§3 setup.** The earlier hypothesis allowed unboundedly many contact primes. The paper only covers at most |Θ|, so the hypothesis was replaced by the bounded form.
- **Proposition 3.1(2) of arXiv 2612.08971.** It is stated with |δ|, but §4.2 needs |δ|^{1/2}, which requires κ ≤ 1/(4d).
- **Density in Lemma 3.8.** It is the relative upper density of prime elements in boxes, as in Kai–Matsuda–Matsumoto et al.
- **Real places.** The only use is an explicit narrow-class-field clause, which is vacuous when K has no real place.

## Files

`Lean/` holds 77 modules, about 17,400 lines. The entry point is `R5Full.lean`. Gap hypotheses are `def … : Prop`, never axioms. Non-vacuity checks are in `L3Sanity`, `Main`, `R2DProp313`, `R3ASec3Split`, `R3DFormalGroup`, `R4BSanity`, `R4AFinal` and `R4CLemma33`.

## Credits

- **Source papers.** M. Bhargava and A. Burungale (arXiv 2612.08971, 2611.16130); A. Burungale (arXiv 2611.16130 v1); the authors of arXiv 2611.24748.
- **Announced statement.** L. Alpöge (AbcInequalityFields).
- **Cited results.** L. Alpöge, M. Bhargava, W. Ho, A. Shnidman; Kai, Matsuda, Matsumoto et al.; N. Elkies, A. Granville, H. Pasten, X. Vidaux; J. Denef and L. Lipshitz; R. Rumely; C. L. Siegel; J. Silverman; M. Deuring; Tian–Yuan–Zhang; Gross–Zagier.
- **Formalizations reused.** D. Freer (DPRM); the formal-papers Shlapentokh library; the Mathlib, TauCeti and PaperLib contributors.
