# Hilbert's tenth problem over every number field, in Lean: from Alpöge's announced abc plus four deep external inputs (round 6)

**Status: partial formalization, not fully formalized.** This supersedes HilbertTenthOverNumberFieldsLeanRoundFiveSevenInputs. Every textbook input is now proved. The theorem rests on Alpöge's announced abc statement plus four results from the research literature.

The main theorem compiles in Lean 4 v4.36 against Mathlib, TauCeti and PaperLib, with no `sorry` and no new axioms. It has not been independently audited.

## Main theorem

```lean
theorem H10NumberFields.R6Full.undecidable (gSel : R4C.Gap_Lemma33_Selmer) (g817 : R4D.Gap_KMM817)
    (gK : R2D.Gap_KMM20) (g314 : R3B.Gap_Prop314Z)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K
```

`#print axioms`: `[propext, Classical.choice, Quot.sound]`.

## Newly proved in this round

- **Reduction of points at a good place** (Silverman, AEC VII.2.1).
  - This is a group homomorphism E(M) → E(k) that commutes with [ω].
  - Built on TauCeti's `Point.reductionHom`.
  - Good reduction follows from the reduced curve being elliptic alone.
- **Deuring's theorem in the form needed.** Over 𝔽_q ∋ ζ₃, the q-Frobenius of y² = x³ + a² acts on points as some m + nω, uniformly over all extensions. This covers ordinary and supersingular primes alike.
  - In TauCeti's endomorphism ring, any endomorphism commuting with [ω] equals m + n[ω]. The proof is pure algebra on dual and trace.
  - Frobenius commutes with [ω] by rigidity.
- **The Kummer step of Lemma 3.8.** An element of Gal(L/K) fixes H, M and the narrow Hilbert class field and moves the cube root β.
  - Take the inertia group at w. By the tower law for ramification indices, if inertia fixed β, then w(a²σ(a)) would be divisible by 3.
  - H is unramified at w, and so is the narrow Hilbert class field (TauCeti).
- **A weaker form of the Deuring input,** proved along the way: Frobenius only needs to act as an element of ℤ[ω] on torsion points.

## What is proved overall

The following are proved here:
- the reduction of H10(K) to the height criterion;
- Lemma 5.1, via an explicit Belyi map;
- DPRM, together with the Rumely, Siegel and Denef inputs;
- the formal-group bounds and the Néron–Tate bound;
- the §3.1 coding and the every-number-field predicate of arXiv 2611.16130 v1 (Definition 3.1, read over any number field as in arXiv 2611.24748, Thm 3.1);
- Dedekind–Kummer splitting;
- Lemma 3.10;
- Lemma A.3;
- Lemma 3.6;
- the Chebotarev step and the class-field placement in Lemma 3.8;
- the totally positive unit adjustment;
- the Diophantine coding of Definition 3.11;
- the ℤ[ζ₃]-module structure in Lemma 3.3.

## Remaining named inputs (all deep external results)

| Hypothesis | Content | Source | Would need |
|---|---|---|---|
| `Gap_Prop314Z` | every integer satisfies the rank-one predicate over ℚ | arXiv 2611.16130 v1, Prop 3.14 | Gross–Zagier, Tian–Yuan–Zhang |
| `Gap_KMM20` | prime constellations in number fields | Kai–Matsuda–Matsumoto et al., arXiv 2012.15669, Thm 1.4 | higher-order Fourier uniformity, relative multidimensional Szemerédi |
| `Gap_KMM817` | Prop 8.17 (box transfer) | arXiv 2012.15669 | same machinery |
| `Gap_Lemma33_Selmer` | a field M and a twist a with #E_a(M)/πE_a(M) = 9 | arXiv 2612.08971 §A.1, Lemmas A.1–A.2 | Prop. 3.1 of Alpöge–Bhargava–Ho–Shnidman (2026 preprint, prime triples) |

None of these four is among Alpöge's announced statements. They mark the boundary of a formalization that assumes only Alpöge's results.

## Notes on statements

- **§3 setup.** Earlier versions allowed unboundedly many contact primes. The paper covers at most |Θ| of them, so the hypothesis was replaced by the bounded form.
- **Proposition 3.1(2) of arXiv 2612.08971.** It is stated with |δ|, but §4.2 needs |δ|^{1/2}, which requires κ ≤ 1/(4d).
- **Density in Lemma 3.8.** It is the relative upper density of prime elements in boxes, as in Kai–Matsuda–Matsumoto et al.
- **Real places.** They enter only through an explicit narrow-class-field clause, which is vacuous when K has no real place.
- **Point counts are not enough for Lemma 3.6(2).** They determine only the norm of Frobenius, which cannot tell 𝔭 from its conjugate 𝔭̄. The structural input, Frobenius ∈ ℤ[ω], is what the proof uses.

## Files

`Lean/` holds 86 modules, about 18,700 lines. The entry point is `R6Full.lean`.

Gap hypotheses are `def … : Prop`, never axioms. Non-vacuity checks are in:
- `L3Sanity`, `Main`, `R2DProp313`, `R3ASec3Split`
- `R3DFormalGroup`, `R4BSanity`, `R4AFinal`, `R4CLemma33`

## Credits

- **Source papers.** M. Bhargava and A. Burungale (arXiv 2612.08971, 2611.16130); A. Burungale (arXiv 2611.16130 v1); the authors of arXiv 2611.24748.
- **Announced statement.** L. Alpöge (AbcInequalityFields).
- **Cited results.**
  - L. Alpöge, M. Bhargava, W. Ho, A. Shnidman
  - Kai, Matsuda, Matsumoto et al.
  - N. Elkies, A. Granville, H. Pasten, X. Vidaux
  - J. Denef and L. Lipshitz; R. Rumely; C. L. Siegel
  - J. Silverman; M. Deuring
  - Tian–Yuan–Zhang; Gross–Zagier
- **Formalizations reused.** D. Freer (DPRM); the formal-papers Shlapentokh library; the Mathlib, TauCeti and PaperLib contributors.
