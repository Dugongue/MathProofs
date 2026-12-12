# Hilbert's tenth problem over every number field, in Lean: from Alpöge's announced abc, with the deep inputs split into their literature sources (round 7)

**Status: partial formalization, not fully formalized.** This supersedes HilbertTenthOverNumberFieldsLeanRoundSixFourDeepInputs.

The main theorem compiles in Lean 4 v4.36 against Mathlib, TauCeti and PaperLib, with no `sorry` and no new axioms. It has not been independently audited. Every remaining input is an explicit hypothesis of the theorem (a `def … : Prop`), never a Lean axiom.

## Main theorem

```lean
theorem H10NumberFields.R7Full.undecidable (gU : R7C.Gap_A1_SelmerUpper)
    (gR : R7B.Gap_KMM_RMST) (gGY : R7B.Gap_KMM_GY) (g7 : R7B.Gap_KMM_Sec7)
    (gT5 : R7D.Gap_TYZ5a) (gSm : R7D.Gap_Smith5a) (gRN : R7D.Gap_RootNumber) (gGZ : R7D.Gap_GZ)
    (gSB : R7D.Gap_SelmerBound) (g311 : R7D.Gap_Prop311) (gWA : R7D.Gap_WeakApprox)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K
```

`#print axioms`: `[propext, Classical.choice, Quot.sound]`.

## Newly proved in this round

**Prime constellations in number fields (Kai–Matsuda–Matsumoto et al., arXiv 2012.15669)**
- **Prop 8.17**, the count of prime elements in boxes. Each prime element is tagged by its ideal and its rounded logarithms; a finite set bounds how many elements share a tag. TauCeti's prime ideal theorem gives the Chebyshev bound, and Abel summation finishes.
- **Theorem 2.11** (= Cor 8.29) and **Proposition 7.8.** Prop 7.8 uses PaperLib's prime ideal theorem for the principal class.
- **An admissible fundamental domain exists.**
- **Glue:** Theorem 1.4 follows from Theorems 2.11 and 2.8, and Theorem 2.8 from Theorem 5.4 plus the majorant (§7.5).

**Lemma 3.3 of arXiv 2612.08971 (§A.1)**
- **The prime-triple input, unconditionally.** This specialises the number-field circle method in our Manin72Full development, so Prop. 3.1 of Alpöge–Bhargava–Ho–Shnidman is no longer assumed.
- **The Kummer map of π = 1 − [ω] on y² = x³ + a².** It is additive and kills πE.
- **The lower bound #E_a(M)/πE_a(M) ≥ 9** for every admissible triple.

**Prop 3.14 of arXiv 2611.16130 v1**
- **Supporting results:** Lemmas 3.5, 3.8 and 3.9, and Corollary 3.10.
- **Theorem 3.7,** from analytic rank ≤ 1 plus the root number. Kolyvagin is not needed.
- **The final step of Prop 3.14.**
- **Mordell–Weil and the 2-descent count for y² = x³ − l²x,** ported from Deicyde/diophantine-z-q (Apache-2.0).
- **Non-vacuity** on the paper's Example 3.13.

Everything from earlier rounds is retained. That includes every textbook input: point reduction, Deuring, Dedekind–Kummer and the Kummer inertia step.

## Remaining named inputs

**Refereed literature**

| Hypothesis | Content | Source |
|---|---|---|
| `Gap_GZ` | Gross–Zagier formula, in the form used for analytic rank one | Gross–Zagier 1986; auxiliary field by Bump–Friedberg–Hoffstein / Murty–Murty |
| `Gap_TYZ5a` | T_5a odd ⇒ analytic rank ≤ 1 | Tian–Yuan–Zhang, Asian J. Math. 2017, Thm 1.4, first sum |
| `Gap_RootNumber` | root numbers of the twists | Birch–Stephens 1966 |
| `Gap_KMM_RMST` | relative multidimensional Szemerédi theorem | arXiv 2012.15669, Thm 5.4 |
| `Gap_KMM_GY` | Goldston–Yıldırım-type correlation formula over ideals of O_K | arXiv 2012.15669, Thm 6.2 / 7.4 |
| `Gap_KMM_Sec7` | the §7.2–7.4 construction of the pseudorandom majorant | arXiv 2012.15669, §7.2–7.4 |

**Preprint statements (in papers whose main results the house treats as proved)**

| Hypothesis | Content | Source |
|---|---|---|
| `Gap_A1_SelmerUpper` | #E_a(M)/πE_a(M) ≤ 9 | arXiv 2612.08971 §A.1, Lemmas A.1–A.2, ll. 1688–1823 |
| `Gap_Smith5a` | the bordered determinant equals T_5a | Smith, arXiv 1603.08479; arXiv 2611.16130 v1, App. A |
| `Gap_SelmerBound` | upper half of the Selmer count | arXiv 2611.16130 v1, Lemma 3.3 + Prop 3.6 |
| `Gap_Prop311` | prime selection | arXiv 2611.16130 v1, Prop 3.11 |
| `Gap_WeakApprox` | weak approximation step | arXiv 2611.16130 v1, §3 |

None of these is among Alpöge's announced statements.

## Notes on statements

- **Tian–Yuan–Zhang.** The Deicyde/diophantine-z-q audit shows TYZ Thm 1.2 is false as printed: n = 26565 is a counterexample to the second sum. `Gap_TYZ5a` uses only the first sum of Thm 1.4, which that example does not affect. TYZ's printed proof uses a Prop 3.4 that is only sketched; Deicyde gives a complete but unrefereed proof.
- **Relative Szemerédi hypothesis.** Its condition (`Cond63`) is shown inhabited only for a single linear form. A two-form example, the case actually used, is not yet checked.
- **Density in Lemma 3.8.** It is the relative upper density of prime elements in boxes. Nothing weaker suffices: the consumer needs constellations of every dimension, and for K ≠ ℚ there is no reduction to Green–Tao over ℤ.
- **§3 setup.** Earlier versions of the hypothesis allowed unboundedly many contact primes; the paper covers at most |Θ| of them, so the bounded form is used here.
- **Proposition 3.1(2) of arXiv 2612.08971.** It is stated with |δ|, but §4.2 needs |δ|^{1/2}, which requires κ ≤ 1/(4d).
- **Real places.** They enter only through an explicit narrow-class-field clause, which is vacuous when K has no real place.

## Files

`Lean/` holds 113 modules, about 24,700 lines. The entry point is `R7Full.lean`.

The `R7DZ*.lean` files are ported from Deicyde/diophantine-z-q at commit f81ade8, under the Apache License 2.0. Each carries an attribution header, and the license text is in `LICENSE-Apache-2.0-diophantine-z-q`.

## Credits

- **Source papers:**
  - M. Bhargava and A. Burungale (arXiv 2612.08971, 2611.16130);
  - A. Burungale (arXiv 2611.16130 v1);
  - the authors of arXiv 2611.24748.
- **Announced statement:** L. Alpöge (AbcInequalityFields).
- **Cited results:**
  - L. Alpöge, M. Bhargava, W. Ho, A. Shnidman;
  - Kai, Matsuda, Matsumoto et al.;
  - N. Elkies, A. Granville, H. Pasten, X. Vidaux;
  - J. Denef and L. Lipshitz; R. Rumely; C. L. Siegel;
  - J. Silverman; M. Deuring;
  - Tian–Yuan–Zhang; Gross–Zagier; Birch–Stephens;
  - A. Smith.
- **Formalizations reused:**
  - D. Freer (DPRM);
  - the formal-papers Shlapentokh library;
  - Deicyde/diophantine-z-q (Apache-2.0);
  - the Mathlib, TauCeti and PaperLib contributors.
