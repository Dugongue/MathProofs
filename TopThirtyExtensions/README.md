# Extensions of four results from the Top-30 portfolio

**Status.** Written proofs, **not independently audited**. Items marked SKETCH or OPEN are not claimed as results. Novelty checks were limited to a few searches and the citing papers of each source, so a result here may already exist elsewhere.

Each base result is already in this repository and is linked rather than repeated. The new content consists of the extensions listed below, together with audit notes on two existing proofs.

## Files

| File | Source question | Contents | Status |
|---|---|---|---|
| [Manin.md](Manin.md) | Manin, Conjecture 7.2 ([arXiv:2007.10632](https://arxiv.org/html/2007.10632#S7)) | A Noetherian-chain proof of the frame lemma. A self-contained re-derivation of Conjecture 7.2 on top of it, crediting Koymans–Pagano Thm 1.1 and Garreta–Miasnikov–Ovchinnikov Thm 3.10. A correction to the use of Manin's Theorem 8.1, where the right sides must lie in the image lattice, giving the sharp extension threshold. An audit note on the existing [finite-image dichotomy](../PortfolioTop30/ManinExtensions.md) over finitely generated rings. | Written proof, not independently audited |
| [Hanner.md](Hanner.md) | Jenkins–Tkocz §3.2 ([arXiv:2207.09122](https://arxiv.org/html/2207.09122v2)) | The Steinhaus inequality for 0 < p < 1. Exact equality cases for every p ≠ 2. Extension to independent rotation-invariant complex variables. Minimality of Steinhaus sequences among C-1-unconditional sequences, the reverse of JT Cor. 8(iii). An audit note on the existing [three-function Rademacher proof](../HeadlineResearchProofs/AnalysisRademacherThreeFunctions.md), with its write-up gaps G1–G3. | Written proof, not independently audited; general-n Rademacher OPEN |
| [CanonicalForms.md](CanonicalForms.md) | Fortnow–Grochow OQ 5.10 ([arXiv:0907.4775](https://arxiv.org/html/0907.4775v2#S5)) | Theorem B: Ker(FP) ⊆ CF(NPSVt) ⟺ NP = coNP, relative to every oracle. Theorem C: a balance threshold. | B: written proof, not independently audited. C: SKETCH |
| [SelectedSums.md](SelectedSums.md) | Designolle–Farkas §VI ([arXiv:2609.20728](https://arxiv.org/html/2609.20728v1#S6)) | For equal-rank tuples whose proper subtuples are all unbiased, max‖S_σ‖ ≥ λ_{k,n}, with equality iff the tuple is a k-UM. An unconditional trace inequality is recorded as a lead. | Corollary: written proof, not independently audited. Trace inequality: OPEN |

## Base results in this repository

- [BilinearDiophantineUndecidability/PROOF.md](../BilinearDiophantineUndecidability/PROOF.md): Manin's Conjecture 7.2.
- [CrossBranchResolutions/HANNER.md](../CrossBranchResolutions/HANNER.md): the Steinhaus–Hanner inequality for 1 ≤ p ≤ 2.
- [CanonicalFormsAndPNP/PROOF.md](../CanonicalFormsAndPNP/PROOF.md): CF = Ker ⟺ P = NP.
- [DesignolleExtensions/SpectralHeredity.md](../DesignolleExtensions/SpectralHeredity.md): spectral unbiasedness ⟺ algebraic unbiasedness, with the squared-defect identity.
