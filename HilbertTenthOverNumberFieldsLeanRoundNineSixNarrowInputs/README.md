# Hilbert's tenth problem over every number field, in Lean: round 9 (stopped early), six narrow inputs

**Status: partial formalization, not fully formalized.** This round was stopped early at the owner's request. It supersedes HilbertTenthOverNumberFieldsLeanRoundEightThreeInputs. Everything in `Lean/` compiles in Lean 4 v4.36 against Mathlib, TauCeti and PaperLib, with no `sorry` and no new axioms. It has not been independently audited.

## Main theorems

```lean
-- three inputs (unchanged from round 8, rebuilt after the import change below)
theorem H10NumberFields.R8Full.undecidable (gU : R7C.Gap_A1_SelmerUpper)
    (gPR : R8B.Gap_KMM_MajorantPR) (gP : R8SD.Gap_TYZGenusPt5a)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K

-- the Selmer upper bound replaced by four narrower statements
theorem H10NumberFields.R9Full.undecidable (gB : R8C.Gap_SelBase) (gL : R8C.Gap_LocalCmp)
    (gRc : R8C.Gap_Recip) (gF : R8C.Gap_ResidueFinal) (gPR : R8B.Gap_KMM_MajorantPR)
    (gP : R8SD.Gap_TYZGenusPt5a)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K
```

Both: `#print axioms` = `[propext, Classical.choice, Quot.sound]`.

## What changed in this round

- **One import change.** `R4CLemma33.lean` now takes Mordell–Weil finite generation from TauCeti (`TauCeti.AlgebraicGeometry.EllipticCurve.MordellWeil.FinitelyGenerated`, same name and statement) instead of the Manin72Full Stoll port. The Stoll port's basic file re-declares names that TauCeti's Galois-cohomology library also declares, so the two could not be imported together. With the change, that library can be used alongside the main development.
- **Rebuild and connection.** All 33 dependent modules were rebuilt, and the Selmer reduction (`R8CSplit2`, `R8CFinal2`) is now connected to the main theorem (`R9Full`).

## The inputs of `R9Full`

| Hypothesis | Content | Source |
|---|---|---|
| `Gap_SelBase` | a starting twist r whose π-Selmer group is the line of its torsion class | arXiv 2612.08971 §A.1 |
| `Gap_LocalCmp` | E_a and E_r have the same local Kummer images where a/r is a local cube | arXiv 2612.08971 §A.1, Lemma A.1 |
| `Gap_Recip` | reciprocity for the kernel Weil pairing, matched with the Kummer images | arXiv 2612.08971 §A.1, Lemma A.2 |
| `Gap_ResidueFinal` | [2r] has nonzero cubic residue at one of the three final primes | arXiv 2612.08971 §A.1 |
| `Gap_KMM_MajorantPR` | the Kai–Matsuda–Matsumoto et al. majorant satisfies the linear forms condition on 𝓞_K/N | arXiv 2012.15669 Thm 6.2, through the finite-ring transfer of Green–Tao §9 / Conlon–Fox–Zhao §9 |
| `Gap_TYZGenusPt5a` | T_5a(l) = 1 ⇒ y² = x³ − l²x has a rational point of infinite order | Tian–Yuan–Zhang, Asian J. Math. 2017, Thm 3.5(2) |

Already proved in Lean for the Selmer bound:
- the kernel of π is 3-torsion, and deg π = 3;
- the good-prime local facts;
- Lemma A.2 as linear algebra over 𝔽₃;
- #E/πE ≤ #Sel_π.

`Gap_LocalCmp` has been checked on paper to be true as stated.

## Planned next steps (not done)

- **`Gap_KMM_MajorantPR`.**
  - (a) Prove Goldston–Yıldırım over 𝓞_K in atlas-lean's "for every ε" form, with W the primorial and κ the residue of ζ_K. The main cost is the Euler-product asymptotic, via TauCeti's `exists_differentiableOn_eq_LSeries_ofBadPrimes_sub`.
  - (b) The finite-ring transfer from that estimate to the linear forms condition, about 1–1.5k lines adapting atlas-lean's `main_bound` to 𝓞_K/N.
  - The two steps use an agreed common form, `Gap_GY_OKeps`: some box exponent, equal box sides. KMM's Theorem 6.2 implies it with exponent 4m + 1.
- **`Gap_ResidueFinal`.** Use the cubic Hilbert symbol from TauCeti's `kummerBrauerClass` with n = 3, plus the Brauer sum formula.
- **`Gap_Recip`.** Needs a base-change lemma for the kernel Weil pairing, the identification E[π] = E[π̂], and an orthogonality check at the three bad primes.

## Drafts

`drafts/R9AGenericGY.lean` (about 1,300 lines) has **never been compiled** and is not part of the verified development. It is atlas-lean's `LinearFormsEstimate` adapted to an abstract divisor index; its main result is `main_estimate`, the ε-form of Goldston–Yıldırım from a tail bound and an Euler-product asymptotic. Its attribution header is kept.

## Files and licences

`Lean/` holds 203 Lean files; the entry points are `R9Full.lean` and `R8Full.lean`. `Lean/Vendor/` contains third-party code, each folder with its LICENSE and NOTICE and an attribution header on each file:
- `Vendor/Atlas/`: facebookresearch/atlas-lean @ 21202fb, Apache-2.0. Its NOTICE, which includes the upstream statement that the code is not for training machine-learning models, is redistributed unchanged.
- `Vendor/Gdahia/`: gdahia/HypergraphRemovalLemma, Apache-2.0.
- `Vendor/Deicyde/`, plus the `R7DZ*.lean` files: Deicyde/diophantine-z-q, Apache-2.0.

## Credits

- **Source papers:** M. Bhargava and A. Burungale (arXiv 2612.08971, 2611.16130 v2); A. Burungale (arXiv 2611.16130 v1); the authors of arXiv 2611.24748.
- **Announced statement:** L. Alpöge (AbcInequalityFields).
- **Cited results:**
  - Kai, Matsuda, Matsumoto et al.; Green–Tao; Conlon–Fox–Zhao
  - Tian–Yuan–Zhang; A. Smith
  - L. Alpöge, M. Bhargava, W. Ho, A. Shnidman
  - N. Elkies, A. Granville, H. Pasten, X. Vidaux
  - J. Denef and L. Lipshitz; R. Rumely; C. L. Siegel; J. Silverman; M. Deuring
- **Formalizations reused:**
  - D. Freer (DPRM)
  - the formal-papers Shlapentokh library
  - facebookresearch/atlas-lean; gdahia/HypergraphRemovalLemma; Deicyde/diophantine-z-q
  - the Mathlib, TauCeti and PaperLib contributors
