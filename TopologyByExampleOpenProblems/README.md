# Open Problems from Topology by Example: Proofs, Counterexamples, Independence, and Audits

This directory contains four independently audited investigations of open problems catalogued in [Topology by Example](https://topologybyexample.com/) (`DRMacIver/topology-by-example`), targeting pure ZFC and independence questions in general topology, topological algebra, and metric homotopy theory. All statements were audited against their exact Lean 4 formalizations in the catalogue (no statement bugs or vacuities were found).

## Summary Scorecard

| Problem ID | Lean Declaration | Verdict | File |
| :--- | :--- | :--- | :--- |
| **TBE-OP-4514** | `GutevCompactContZeroMultiSelectionOrdinal` | **TRUE in ZFC** (new proof) | [TBE_OP_4514_4515_VietorisZeroMultiSelection.md](TBE_OP_4514_4515_VietorisZeroMultiSelection.md) |
| **TBE-OP-4515** | `GutevCompactUscZeroMultiSelectionOrdinal` | **FALSE in ZFC** (counterexample) | [TBE_OP_4514_4515_VietorisZeroMultiSelection.md](TBE_OP_4514_4515_VietorisZeroMultiSelection.md) |
| **TBE-OP-4174** | `DivisionRingTopologyCoarserDivisionRingTopology` | **FALSE in ZFC** (counterexample) | [TBE_OP_4174_DivisionRingCoarserTopology.md](TBE_OP_4174_DivisionRingCoarserTopology.md) |
| **TBE-OP-4858** | `SharpnessSeparableBiconnectedCountableDispersionSet` | **Independent of ZFC** (`CH` $\Rightarrow$ True; `MA + (𝔠 = ℵ₂)` $\Rightarrow$ False) | [TBE_OP_4858_4853_MetrizableBiconnectedDispersion.md](TBE_OP_4858_4853_MetrizableBiconnectedDispersion.md) |
| **TBE-OP-4853** | `SharpnessCompletelyMetrizableBiconnectedCountableDispersionSet` | **Open / Obstruction Audit** | [TBE_OP_4858_4853_MetrizableBiconnectedDispersion.md](TBE_OP_4858_4853_MetrizableBiconnectedDispersion.md) |
| **TBE-OP-4673** / **TBE-OP-4674** | `KuperbergHomotopicallyUnstableHomotopyCharacterizationMetric` & `...Retraction...` | **Open / Obstruction Audit** (logically equivalent in Lean) | [TBE_OP_4673_4674_HomotopicallyUnstableAudit.md](TBE_OP_4673_4674_HomotopicallyUnstableAudit.md) |

## Highlights

1. **Vietoris continuous vs. u.s.c. zero multi-selections (`TBE-OP-4514`, `TBE-OP-4515`):**
   Every compact Hausdorff space admitting a Vietoris continuous (u.s.c. + l.s.c.) zero multi-selection on $\mathcal{F}(X)$ is homeomorphic to an ordinal space, proved in ZFC via $\Phi$-peeling, Cantor–Bendixson induction, a $[0, \kappa]^2$ No Splitting Lemma, and Fodor's Lemma. Dropping l.s.c. (`TBE-OP-4515`) fails in ZFC on $([0, \omega_1] \times \{0, 1\}) / ((\omega_1, 0) \sim (\omega_1, 1))$.
2. **Division ring topologies without coarser division ring topologies (`TBE-OP-4174`):**
   Resolves V. I. Arnautov's Problem 3.8 negatively in ZFC via a Malcev–Neumann division ring $D = \bigcup_n \mathbb{Q}((G_n))$ (and a countable sub-division-ring variant $D'$) equipped with a metrizable zero-dimensional ring topology $\tau_1$ whose neighborhoods of $0$ contain quadruples $(x_n, y_n, z_n, w_n)$ satisfying $x_n(1+y_n)^{-1} + w_n(1+z_n)^{-1} = 1$, constructed via the prefix-free code $\{QY, Y, Z, QZ\}$.
3. **Countable dispersion sets in metrizable biconnected spaces (`TBE-OP-4858`, `TBE-OP-4853`):**
   Shows `TBE-OP-4858` is independent of ZFC: true under $\mathrm{CH}$ (extending the Polish proof via Bernstein's transfinite recursion) and false under $\mathrm{MA} + (\mathfrak{c} = \aleph_2)$ (via an $\aleph_1$-dense independent seed in the Knaster bucket-handle continuum and $\sigma$-centered forcing for local separating curves). Also isolates the non-ccc obstruction for lifting this to completely metrizable spaces (`TBE-OP-4853`).
4. **Homotopically unstable points in metric spaces (`TBE-OP-4673`, `TBE-OP-4674`):**
   Proves the reverse direction `(B) → (A)` in every metric space via paracompactness, establishes exact logical equivalence of `TBE-OP-4673` and `TBE-OP-4674`, shows Kuperberg's intermediate condition `(A+)` is strictly stronger than `(B)` on a non-locally-compact $\ell^2$ space, and isolates the non-compact global homotopy obstruction.

*Status:* These are complete informal mathematical proofs and audits with Lean 4 formalization blueprints; Lean 4 kernel compilation against `DRMacIver/topology-by-example` is pending.
