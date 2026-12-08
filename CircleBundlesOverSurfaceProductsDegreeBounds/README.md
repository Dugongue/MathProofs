# CircleBundlesOverSurfaceProductsDegreeBounds

**Status: written proof, not independently audited.** Informal mathematics; no computation used.

Degree sets D(M, N) for circle bundles N over Σ₁ × Σ₂ (products of closed hyperbolic surfaces), including Euler
classes with a mixed part in H¹(Σ₁) ⊗ H¹(Σ₂), where the Seifert-volume slicing argument used over Σ × T^{2k} breaks.

## Results

| # | Statement | Status |
|---|---|---|
| Known | Non-torsion e over Σ₁ × Σ₂: D(N, N) ⊆ {0, ±1}; nonzero-degree maps between circle bundles over such bases are fibre-preserving | QUOTED (Neofytidis–Sun–Tian–Wang–Wang) |
| **Thm 1** | Base B aspherical with SCF fundamental group and ‖B‖ > 0, e not torsion: for every circle bundle N′ over a closed aspherical B′, \|deg\| ≤ div(e)·(‖B′‖/‖B‖)². The fibre degree is bounded by a transfer identity (deg h)·e = κ·h_!(e′), with no finiteness of pulled-back classes needed | PROVED (fibre preservation quoted) |
| Cor 2 | D(N′, N) finite for all circle-bundle sources over Σ₁ × Σ₂, mixed Euler class allowed; also over products of hyperbolic manifolds | PROVED |
| Lemma 3 | For non-torsion e, all lifts M → N of a base map g : M → B have the same degree; D(M, N) is a function of liftable base maps | PROVED |
| §3 | Bundles over Σ₁ × Σ₂ pass the self-map test for Z_{≤1} when chiral; a source realising Z_{≤1} cannot be a circle bundle over an aspherical 4-manifold. Unmixed e = aσ₁ + bσ₂ is never chiral | PROVED |
| — | D(M, N) finite for arbitrary sources M; bases Σ₁ × Σ₂ × T^{2k}, k ≥ 1 | OPEN |

## Open questions

1. Bound the base-map degree function of Lemma 3 for B = Σ₁ × Σ₂ (a product analogue of the Seifert volume).
2. Chiral circle bundles over Σ₁ × Σ₂ with mixed Euler class: existence, and whether any realises Z_{≤1}.
3. Bases Σ₁ × Σ₂ × T^{2k}: fibre preservation fails (centre Z^{2k}); finiteness outside the shear-and-scale cases.

## Credits

C. Neofytidis, H. Sun, Y. Tian, S. Wang and Z. Wang (arXiv:2505.16285: fibre preservation, the self-degree bound,
finiteness over hyperbolic bases); C. Neofytidis (AGT 2023); M. Gromov (simplicial volume); R. Brooks and W. Goldman
(Seifert volume). Earlier repository packages: CircleBundlesOverSurfaceTimesTorusDegreeClassification,
MixedEulerClassCircleBundlesDegreeDichotomy. The transfer bound is elementary and may be known; no priority claimed.

Proofs: [Proof.md](Proof.md).
