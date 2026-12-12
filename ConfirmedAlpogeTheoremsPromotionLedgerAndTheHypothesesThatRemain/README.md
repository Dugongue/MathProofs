# Confirmed Alpöge theorems: promotion ledger, and the hypotheses that remain

Status: written proof, not independently audited.

## Summary

Alpöge et al.'s 41 statements (Dec 2026) are now confirmed. Many repository packages were stated "using Alpöge et al.'s announced theorems" or under some form of abc. This package checks them one hypothesis at a time.

- About sixty packages from five earlier runs are listed with the statements they used and their status now.
- Two lists separate the hypotheses that are **discharged** (a confirmed statement implies them) from those that are **not**. The second list is the point of the ledger. Baker's explicit abc, finiteness of Ш, BSD, the coregularity conjecture, rank stability, and the external premises of the ℤℚ Diophantine Project constructions all remain hypotheses.
- Combining the promotions with "ℤ is Diophantine in every number field" (Bhargava–Burungale 2612.08971 with abc over K) gives three statements: HTP_22(ℚ) is Σ⁰₁-complete; the restricted-multiplication ladder over O_{K,S} has both ends proved for every K and S; and uniform Galois data coexist with undecidability.

## Main theorems

1. **(Theorem 2.1)** HTP_22(ℚ) is Σ⁰₁-complete and BLIN_r(ℚ) is Σ⁰₁-complete for r ≥ 23. Both keep the retained premises of the external 3k + 8 selector. In the external tables this is the undecidability row "ordinary abc: 36" and the Alpöge-conditional column that inherits it. That column is the one now promoted: 36 → 22.
2. **(Theorem 2.2)** For every number field K and finite S, the positive-existential theory of O_{K,S} with addition and multiplication restricted to units is decidable. Unit-equation systems are NP-complete at bounded length. Full H10(O_{K,S}) is Σ⁰₁-complete, by one reduction for every S, finite or infinite.
3. **(Theorem 2.3)** For each d the adelic index of non-CM elliptic curves over fields of degree ≤ d is bounded by a computable B(d), while H10(K) is Σ⁰₁-complete for every such K.
4. **(§1)** Ledger tables: the first 41-statement run (11 packages), the jointly-assumed rounds 1–2 (23 packages), the record comparisons, and the two runs under abc (24 packages).

## Hypotheses that do NOT become theorems

| Hypothesis | Packages that stay conditional on it |
|---|---|
| Baker's explicit abc | ExplicitABCCertificateBounds (numerics, Brocard = {4, 5, 7}); the exp(1.4·10⁹) bound in RadicalDeficiencyAndPowerfulTriplesUnderABC |
| Ш finite / BSD / ranks | GenusOneLayerTuringEquivalencesAndHypothesisLadder; A′ and the rational half of E in UniformABCCurvesNumberFieldsAndTowers; BSD parts of SzpiroFreyAndTheAnnouncedArithmeticStatementsUnderABC |
| coregularity conjecture | CoregularityOfLogCalabiYauDiophantineCores |
| rank stability in an extension | the number-field rows 54, 15d + 39, 101 / 114 for general K |
| external retained premises and pending reviews | the ℤℚ rows 11, 43–44, 33 and the 22-unknown family |

## What changed versus earlier packages

All packages named in the ledger. The headline changes: BLIN_2 is now NP-complete (via TwoLeftUnknownBilinearSystemsAreNPCompleteAndTheCurveLayerIsDecidableOverEveryNumberField); Mazur finiteness on general-type varieties reduces down a dimension (MazurFinitenessOnVarietiesOfGeneralType, Theorems B–C); the uniform adelic index over bounded-degree fields is a theorem; and S-unit and Thue–Mahler equations over input fields are in NP ∩ coNP.

## Open questions

1. Baker's explicit abc.
2. The genus-one layer over any number field.
3. Rank stability over a general number field, which is the obstruction to K-independent unknown counts.

## Credits

L. Alpöge et al. (Dec 2026, confirmed). M. Bhargava and A. Burungale (arXiv 2612.08971). A. Baker (explicit abc). J. Brox, E. Glazer and the ℤℚ Diophantine Project (external tables). P. Koymans and C. Pagano; L. Alpöge, M. Bhargava, W. Ho and A. Shnidman.
