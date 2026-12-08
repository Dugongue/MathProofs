# EtaleDescentBarrierForGenusOneAndLogCalabiYauStrata

**Status: written proof, not independently audited.** The barrier theorems are unconditional, given the cited theorems of Iitaka, Campana and Zariski. The positive halves use the effective Mordell and Bombieri–Lang theorems announced in December 2026 by L. Alpöge and a collaborator, whose full proof is not yet public. Following this series' convention, results that use them are labelled PROVED (using the announced theorems).

## Question

Chevalley–Weil descent turns integral points into rational points on covers. The announced effective Mordell theorem decides those rational points when the cover has genus ≥ 2. Which genus-one and log Calabi–Yau strata of the three-product systems H_3 and of the bilinear systems BLIN_3 become decidable this way, and where does descent provably fail?

## Results

| # | Statement | Status |
|---|---|---|
| A | Curves: descent reaches genus ≥ 2 iff 2g − 2 + n > 0 (Riemann–Hurwitz). Positive side via AllDegrees.Mordell. The four non-hyperbolic types are decided classically except genus-one rational points (≡_T RANK; descent = n-descent, genus one again). Congruence, sign and nonvanishing side conditions never force ramification. Exact power conditions do, and are decided when the orbifold is hyperbolic | (i) UNCONDITIONAL; (ii) PROVED using AllDegrees.Mordell |
| B | Finite étale covers preserve κ̄ (Iitaka) and Campana-specialness. Descent never reaches a general-type or non-special target from a special or κ̄ < dim base | UNCONDITIONAL (cited theorems) |
| C | P² minus a smooth curve of degree d (F(x, y, z) ∈ O_S^*): log general type iff d ≥ 4, but some étale cover has a general-type compactification iff d ≥ 5. At d = 4 the covers are P², a degree-2 del Pezzo surface and a K3 surface. For d ≥ 5, Kummer descent over K gives smooth general-type surfaces u w^d = F; integral points off rational curves meeting C at most twice are bounded via BombieriLangHeights General + AllDegrees.Mordell | gap UNCONDITIONAL; d ≥ 5 reduction PROVED, decidability NOT claimed (the exceptional set's computability is not checked) |
| D | H_3: every surface stratum (κ̄ = 0, special), every 3- and 4-dimensional stratum (κ̄ = −∞) and every genus-one curve stratum is descent-proof. The μ_2-torsors of product × Pell are again product × Pell. BLIN_3's special residue is closed under covers. **The set of strata newly decided by descent plus the Mordell family is empty** | PROVED modulo cited invariance theorems |

## Known versus new

**Known:**
- Chevalley–Weil; Riemann–Hurwitz;
- Iitaka's invariance of κ̄; Campana's specialness;
- Zariski's π_1 of plane-curve complements;
- n-descent for genus one (Cassels, Stoll);
- Levin–Yasufuku's log general type criterion for P² minus a smooth curve.

**New, as far as we found:**
- the d = 4 versus d = 5 descent gap stated as a barrier for the announced statements;
- the application to the H_3 and BLIN_3 strata, with the consistency check against the product × Pell descent torsors.

## Weakest step

- Theorem C(iv) uses a reading of the Lean `Exceptional` predicate that was not traced against the geometric exceptional set.
- Campana's invariance theorem is cited, not re-proved.

## Open questions

1. Integral points on P² minus a smooth quartic: does the announced logarithmic clause decide them? This is the minimal log general type case that descent cannot reach.
2. Do non-cover methods (Vieta or automorphism descent, as for Markoff surfaces) decide the product × Pell stratum?
3. Is the H_3 genus-one curve stratum RANK-hard?

## Credits

- L. Alpöge and collaborator, announced December 2026 (x.com/__alpoge__/status/2130080183470411888; full proof not yet public; statements at alpo.ge/statements_only.tar.gz).
- S. Iitaka; F. Campana; O. Zariski; J. W. S. Cassels; M. Stoll; A. Levin and Y. Yasufuku; D. Kim; A. Baker and J. Coates.
- Related packages: ChevalleyWeilDescentAndAnnouncedMordellHeights, SpecialStrataOfThreeProductAndBilinearSystems, OrbifoldFibrationsOfThreeProductSurfaces, ProductPellOrderFourDescentObstruction, ThreeProductGenusOneCurves, TwoUnknownEquationsAndMordellWeilRanks.

See [Proof.md](Proof.md).
