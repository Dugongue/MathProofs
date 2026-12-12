# Hilbert's tenth problem over every number field, in Lean: from Alpöge's announced abc plus three named inputs (round 8)

**Status: partial formalization, not fully formalized.** This supersedes HilbertTenthOverNumberFieldsLeanRoundSevenDeepInputsSplit.

The main theorem compiles in Lean 4 v4.36 against Mathlib, TauCeti and PaperLib, with no `sorry` and no new axioms. It has not been independently audited. The three remaining inputs are explicit hypotheses (`def … : Prop`), never Lean axioms.

## Main theorem

```lean
theorem H10NumberFields.R8Full.undecidable (gU : R7C.Gap_A1_SelmerUpper)
    (gPR : R8B.Gap_KMM_MajorantPR) (gP : R8SD.Gap_TYZGenusPt5a)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K
```

`#print axioms`: `[propext, Classical.choice, Quot.sound]`.

## The three remaining inputs

| Hypothesis | Content | Source |
|---|---|---|
| `Gap_A1_SelmerUpper` | #E_a(M)/πE_a(M) ≤ 9 for y² = x³ + a², π = 1 − [ω] | arXiv 2612.08971 §A.1, Lemmas A.1–A.2 (preprint) |
| `Gap_KMM_MajorantPR` | the majorant λ̃ of Kai–Matsuda–Matsumoto et al. satisfies the linear forms condition on 𝓞_K/N | arXiv 2012.15669 Thm 6.2, through the finite-ring transfer of Green–Tao §9 / Conlon–Fox–Zhao §9 |
| `Gap_TYZGenusPt5a` | if T_5a(l) = 1 then y² = x³ − l²x has a rational point of infinite order | Tian–Yuan–Zhang, Asian J. Math. 2017, Thm 3.5(2) (refereed) |

Caveats:
- **`Gap_KMM_MajorantPR`** is a finite-ring restatement of KMM's §6–7 with 𝓞_K-valued variables; it is not printed verbatim in any paper. Its hypotheses are shown satisfiable (`majorantPR_hyps`), and the Lean comments map each clause to the literature.
- **`Gap_TYZGenusPt5a`** is shown non-vacuous at l = 21. TYZ's printed proof sketches its Prop 3.4; a complete recomputation is in Deicyde/diophantine-z-q (unrefereed). The input uses only the first genus sum, so it avoids the known counterexamples to the second sum (n = 26565, 33117).

## Newly proved in this round

**Prop 3.14 of arXiv 2611.16130 v1 no longer needs Gross–Zagier, Birch–Stephens or analytic rank.** Prop 3.14 only needs a rational point of infinite order on each curve, and Tian–Yuan–Zhang's own argument supplies that directly. The round also proved:
- **Smith's determinant identity, row 5(a).** Proved via an 𝔽₂ bordered rank-one lemma and forest expansions on top of Deicyde's row-5(b) machinery.
- **v1's Selmer bound.** Proved from Deicyde's proved Sel₂ system.
- **v1's Prop 3.11.** Replaced by the simpler star-graph construction of arXiv 2611.16130 v2, Thm 2.3.
- **Weak approximation.** Proved with an explicit finite set and parameter.

**Kai–Matsuda–Matsumoto et al.**
- **Theorem 5.4, relative multidimensional Szemerédi, over any finite ring whose shape differences are units.** Proved using atlas-lean's dense model theorem and relative simplex counting, plus the partite hypergraph removal lemma of gdahia/HypergraphRemovalLemma.
- **O_K dilations suffice.** Constellations β + k·B with k ∈ 𝓞_K totally positive are enough for Lemma 3.8, so the theorem runs on 𝓞_K/N.
- **Theorem 1.4 in that form.** Follows via Theorem 2.8, Theorem 2.11 and a sign fix.
- **The majorant construction except the analytic estimate.** That covers the W-trick, the small-norm exceptional set (Lemma 7.9), the pigeonhole over unit classes (Prop 7.10), and the mean and smallness bounds.

**§A.1 of arXiv 2612.08971 (towards `Gap_A1_SelmerUpper`)**
- **Lemma A.2.** Proved as linear algebra over 𝔽₃.
- **The bridge to TauCeti's isogeny Selmer groups.** #E/πE ≤ #Sel_π.
- **The kernel of π is 3-torsion, and deg π = 3.**
- **The good-prime local facts.**

These pieces reduce `Gap_A1_SelmerUpper` to four smaller statements, stated in `R8CSplit2.lean`. That reduction is not yet wired into the main theorem: it needs one import change in `R4CLemma33.lean` and a rebuild of its dependents (`R8CFinal2.lean`).

Everything from earlier rounds is retained.

## Files

`Lean/` holds 202 files, about 57,600 lines, of which `Lean/Vendor/` is vendored third-party code. The entry point is `R8Full.lean`.

**Vendored code, each with its LICENSE and NOTICE in its folder and an attribution header on each file:**
- `Vendor/Atlas/`: from facebookresearch/atlas-lean @ 21202fb, Apache-2.0. Its NOTICE includes the upstream statement that the code is not for training machine-learning models; that statement is redistributed unchanged.
- `Vendor/Gdahia/`: from gdahia/HypergraphRemovalLemma, Apache-2.0.
- `Vendor/Deicyde/`: from Deicyde/diophantine-z-q @ 2fc98f0 / f81ade8, Apache-2.0.
- `R7DZ*.lean`: earlier ports from Deicyde/diophantine-z-q, Apache-2.0, with headers.

Files named `R8S*.lean` are small interface checks from the planning stage; they compile and are kept for reference.

## Credits

- **Source papers:** M. Bhargava and A. Burungale (arXiv 2612.08971, 2611.16130 v2); A. Burungale (arXiv 2611.16130 v1); the authors of arXiv 2611.24748.
- **Announced statement:** L. Alpöge (AbcInequalityFields).
- **Cited results:**
  - Kai, Matsuda, Matsumoto et al.; Green–Tao; Conlon–Fox–Zhao.
  - Tian–Yuan–Zhang; A. Smith.
  - L. Alpöge, M. Bhargava, W. Ho, A. Shnidman.
  - N. Elkies, A. Granville, H. Pasten, X. Vidaux.
  - J. Denef and L. Lipshitz; R. Rumely; C. L. Siegel; J. Silverman; M. Deuring.
- **Formalizations reused:**
  - D. Freer (DPRM); the formal-papers Shlapentokh library.
  - facebookresearch/atlas-lean; gdahia/HypergraphRemovalLemma; Deicyde/diophantine-z-q.
  - The Mathlib, TauCeti and PaperLib contributors.
