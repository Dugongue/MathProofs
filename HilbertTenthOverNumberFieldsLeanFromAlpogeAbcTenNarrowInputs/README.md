# Hilbert's tenth problem over every number field, in Lean: from Alpöge's announced abc plus ten narrow inputs

**Status: partial formalization, not fully formalized.** Supersedes HilbertTenthOverNumberFieldsLeanFromAlpogeAbcNineClassicalGaps and the earlier five-gap version.

The main theorem compiles in Lean 4 v4.36 against Mathlib, TauCeti and PaperLib, with no `sorry` and no new axioms. It is written proof, not independently audited.

Rumely, Siegel's four squares, Denef and the formal-group bounds are now proved outright. The unpublished input that earlier versions cited is gone: the every-number-field predicate is formalized from Definition 3.1 of arXiv 2611.16130 v1. Ten narrower named inputs remain, listed below.

## Main theorem

```lean
theorem H10NumberFields.R3Full.undecidable
    (g33 : Gap_Lemma33) (g36a : Gap_Lemma36_one) (g36b : Gap_Lemma36_two)
    (gFr : Gap_FrobSplit) (gCh : Gap_Lemma38Cheb) (gDef : Gap_Def311)
    (gK : R2D.Gap_KMM20)
    (g314 : R3B.Gap_Prop314Z) (gN : R3B.Gap_NormPolyCore) (gC : R3B.Gap_Lemma310_CRT)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K
```

`#print axioms`: `[propext, Classical.choice, Quot.sound]`.

`AbcInequalityFields.Statement` is Alpöge's announced Lean statement, copied verbatim.

## Proved outright, with no hypotheses

**Height side**
- Lemma 5.1 of arXiv 2612.08971: abc over K gives the height hypothesis with κ = 1/(4[K:ℚ]), via the explicit Belyi map f(T) = (T−1)(T−4)²/(2(T−2)³).
- The DPRM transfer: ℤ Diophantine in K implies H10(K) is undecidable.
- The Néron–Tate lower bound, via the CM automorphism of y² = x³ + a² and TauCeti's canonical height.

**Diophantine bookkeeping**
- Heights in a fixed basis.
- Multiplication by a fixed integer is Diophantine on point coordinates.
- The §3.1 point coding: the addition law as polynomial cases matches Mathlib's point addition, and Λ = e·E(M) is Diophantine.
- Proposition 4.1.
- The exponential/DPRM step inside Proposition 4.2.

**Classical inputs**
- Rumely: valuation rings of number fields are Diophantine, by a quaternion/Pfister route.
- Siegel's four squares over number fields.
- Denef: ℤ is Diophantine in ℤ[ζ₃]. This is the Denef–Lipshitz argument carried over from the formal-papers Shlapentokh library.
- The formal-group bounds for E_a at a good place.

**The predicate and §3 pieces**
- Over any number field, the predicate of 2611.16130 v1 is Diophantine and excludes negative odd valuations, with the finitely many exceptional places closed off via Rumely.
- The Diophantine assembly of Lemmas 3.10 and A.3.
- Lemma 3.9.
- The witness half of Proposition 3.13.
- The Rumely/Siegel part of Definition 3.11.

## Remaining named inputs

| Hypothesis | Content | Source |
|---|---|---|
| `Gap_Lemma33` | rank-one module on y² = x³ + a² by twisting at prime triples | arXiv 2612.08971, Lemma 3.3 / §A.1 |
| `Gap_Lemma36_one`, `Gap_Lemma36_two` | formal-group statements with CM by ℤ[ζ₃] | arXiv 2612.08971, Lemma 3.6 |
| `Gap_FrobSplit` | prime splitting via Frobenius | Dedekind–Kummer (Mathlib has KummerDedekind) |
| `Gap_Lemma38Cheb` | positive-density set of totally positive primes with prescribed splitting | Chebotarev; Kai–Matsuda–Matsumoto et al. 8.17 |
| `Gap_Def311` | bookkeeping in Definition 3.11 | arXiv 2612.08971 |
| `Gap_KMM20` | prime constellations in number fields (statement checked against the paper) | Kai–Matsuda–Matsumoto et al., arXiv 2012.15669, Thm 1.4 |
| `Gap_Prop314Z` | every integer satisfies the predicate over ℚ | arXiv 2611.16130 v1, Prop 3.14 |
| `Gap_NormPolyCore` | valuation core of the norm polynomial | arXiv 2612.08971, Lemma A.3 |
| `Gap_Lemma310_CRT` | class-group / CRT existence step | arXiv 2612.08971, Lemma 3.10 |

None of these is one of Alpöge's announced statements.

`Gap_Prop314Z` is the deepest input. Its proof in 2611.16130 v1 uses the analytic rank-one criterion of Tian–Yuan–Zhang (Waldspurger, Yuan–Zhang–Zhang) together with Gross–Zagier. It does not use parity or finiteness of Sha. Elementary witness constructions for integers all reduce to genus-one conditions.

`Gap_KMM20` needs higher-order uniformity and a relative multidimensional Szemerédi theorem. Three-term prime progressions do not suffice.

## Corrections to the statements of earlier versions

- The §3 setup hypothesis of the nine-gap version allowed unboundedly many contact primes. The paper's Definition 3.11 and Proposition 3.13 only cover at most |Θ| of them. It was replaced by a bounded version, and the old one is shown to imply the new.
- Proposition 3.1(2) of 2612.08971 is stated as h(b) ≪ |δ|, but the proof gives |δ|^{1/2}, and §4.2 needs the square root. This requires κ ≤ 1/(4d), which Lemma 5.1 supplies.
- No step uses a real place or total positivity.

## Files

`Lean/` holds 47 modules, about 10,800 lines. The entry points are `R3Full.lean` (the main theorem) and `Interfaces.lean` (the statements). Gap hypotheses are `def … : Prop`, never axioms. Non-vacuity checks are in `L3Sanity.lean`, `Main.lean`, `R2DProp313.lean`, `R3ASec3Split.lean` and `R3DFormalGroup.lean`.

## Credits

- M. Bhargava and A. Burungale (arXiv 2612.08971, arXiv 2611.16130); A. Burungale (arXiv 2611.16130 v1); the authors of arXiv 2611.24748.
- L. Alpöge (the announced statement AbcInequalityFields).
- N. Elkies, A. Granville, H. Pasten, X. Vidaux; J. Denef and L. Lipshitz; R. Rumely; C. L. Siegel; Kai, Matsuda, Matsumoto et al.; J. Silverman; Tian–Yuan–Zhang; Gross–Zagier.
- D. Freer (DPRM formalization); the formal-papers authors (Shlapentokh library: Pell–Chebyshev, imaginary quadratic integers, valuation descent, Hasse–Minkowski).
- The Mathlib, TauCeti and PaperLib contributors.
