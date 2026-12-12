# Hilbert's tenth problem over every number field, in Lean: from Alpöge's announced abc, with finer named inputs (round 4)

**Status: partial formalization, not fully formalized.** This supersedes HilbertTenthOverNumberFieldsLeanFromAlpogeAbcTenNarrowInputs.

The main theorem compiles in Lean 4 v4.36 against Mathlib, TauCeti and PaperLib, with no `sorry` and no new axioms. It is a written proof that has not been independently audited.

## Main theorem

```lean
theorem H10NumberFields.R4Full.undecidable
    (gE : R4C.Gap_EisRankOne) (gSel : R4C.Gap_Lemma33_Selmer)
    (gF36 : R4D.Gap_Lemma36_two_Frob)
    (gCC : R4D.Gap_Lemma38_ChebClass) (gU : R4D.Gap_UnitAdjust) (g817 : R4D.Gap_KMM817)
    (gDD : R4A.Gap_Def311Dioph) (gK : R2D.Gap_KMM20)
    (g314 : R3B.Gap_Prop314Z) (gNS : R4B.Gap_NormPolySplit)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K
```

`#print axioms`: `[propext, Classical.choice, Quot.sound]`.

## Newly proved in this round

- **Dedekind–Kummer splitting.** Uses Mathlib's Kummer–Dedekind isomorphism, the conductor·different identity, and the different-ideal test for unramifiedness.
- **The class-group / CRT existence step of Lemma 3.10.**
- **The local valuation argument of Lemma A.3,** over any field with a ℤ-valued valuation.
- **Lemma 3.6(1).** Uses the formal group with the explicit CM automorphism [ω].
- **The analytic Chebotarev step in Lemma 3.8.** Uses TauCeti's natural-density Chebotarev directly.
- **Definition 3.11.** The relation is now an explicit Lean definition, and its three logical clauses are proved.
- **Pieces of Lemma 3.3 / §A.1:**
  - E_a(M) is finitely generated, via the Stoll Mordell–Weil port.
  - #E_a[π](M) = 3.
  - The explicit §A.1 point is checked.

Everything proved in earlier rounds is retained. That includes Lemma 5.1 via an explicit Belyi map, DPRM, Rumely, Siegel, Denef, the formal-group bounds, the Néron–Tate bound, the §3.1 coding, and the every-number-field predicate of arXiv 2611.16130 v1.

## Remaining named inputs

| Hypothesis | Content | Source | Kind |
|---|---|---|---|
| `Gap_EisRankOne` | structure of an O-module of the right size over ℤ[ζ₃] | arXiv 2612.08971 §A.1, l.1823–1827 | pure algebra |
| `Gap_NormPolySplit` | normal closure, embedding matrix and norm-polynomial coefficients for Lemma A.3 | arXiv 2612.08971 l.1840–1850 | Mathlib plumbing |
| `Gap_Def311Dioph` | the explicit Definition 3.11 relation is Diophantine in the point coding | arXiv 2612.08971 §3.1, Prop 3.13 | coding |
| `Gap_Lemma38_ChebClass` | Galois, Kummer and narrow class field placement | arXiv 2612.08971 l.1349–1356 | class field theory |
| `Gap_UnitAdjust` | totally positive unit adjustment | arXiv 2612.08971 l.1356–1362 | units |
| `Gap_Lemma36_two_Frob` | Frobenius of the reduction lies in ℤ[ζ₃] | arXiv 2612.08971 (3.4); CM theory | CM theory |
| `Gap_Lemma33_Selmer` | a field M and twist a with #E_a(M)/πE_a(M) = 9 | arXiv 2612.08971 §A.1, Lemmas A.1–A.2; Prop. 3.1 of Alpöge–Bhargava–Ho–Shnidman (2026 preprint) | Selmer / prime triples |
| `Gap_KMM817` | Prop 8.17 of Kai–Matsuda–Matsumoto et al. | arXiv 2012.15669 | analytic |
| `Gap_KMM20` | prime constellations in number fields | arXiv 2012.15669, Thm 1.4 | analytic, deep |
| `Gap_Prop314Z` | every integer satisfies the predicate over ℚ | arXiv 2611.16130 v1, Prop 3.14; uses Tian–Yuan–Zhang and Gross–Zagier | deep |

None of these is among Alpöge's announced statements. Three rest on deep external work:
- `Gap_Prop314Z` needs Gross–Zagier and Tian–Yuan–Zhang.
- `Gap_KMM20` and `Gap_KMM817` need higher-order uniformity and a relative multidimensional Szemerédi theorem.
- `Gap_Lemma33_Selmer` uses a 2026 prime-triples preprint.

## Notes on the statements

- **Definition 3.11.** In the nine-gap version, the §3 setup hypothesis allowed unboundedly many contact primes. The paper covers at most |Θ| of them, so the hypothesis was replaced by the bounded form.
- **Proposition 3.1(2).** The paper states h(b) ≪ |δ|, but its proof gives |δ|^{1/2}, and §4.2 needs the square root. This requires κ ≤ 1/(4d).
- **Density in Lemma 3.8.** It needs the relative upper density of prime elements in boxes, as in Kai–Matsuda–Matsumoto et al. Dirichlet density does not suffice.
- **No real place.** No step uses a real place or total positivity.

## Files

`Lean/` holds 62 modules, about 14,200 lines. The entry points are `R4Full.lean` (the main theorem) and `Interfaces.lean` (the statements).

Gap hypotheses are `def … : Prop`, never axioms. Non-vacuity checks are in the following files:
- `L3Sanity.lean`
- `Main.lean`
- `R2DProp313.lean`
- `R3ASec3Split.lean`
- `R3DFormalGroup.lean`
- `R4BSanity.lean`
- `R4AFinal.lean`
- `R4CLemma33.lean`

## Credits

- **Source papers:** M. Bhargava and A. Burungale (arXiv 2612.08971, 2611.16130); A. Burungale (arXiv 2611.16130 v1); the authors of arXiv 2611.24748.
- **Announced statement:** L. Alpöge (AbcInequalityFields).
- **Cited results:** L. Alpöge, M. Bhargava, W. Ho, A. Shnidman; Kai, Matsuda, Matsumoto et al.; N. Elkies, A. Granville, H. Pasten, X. Vidaux; J. Denef and L. Lipshitz; R. Rumely; C. L. Siegel; J. Silverman; Tian–Yuan–Zhang; Gross–Zagier.
- **Formalizations reused:** D. Freer (DPRM); the formal-papers Shlapentokh library; the Mathlib, TauCeti and PaperLib contributors.
