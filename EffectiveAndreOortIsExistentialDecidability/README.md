# Effective André–Oort is existential decidability

**Status: written proof, not independently audited.**

## Summary

For every structure with an André–Oort-type theorem (torsion in tori, finitely generated groups, Shimura varieties, Hecke orbits), deciding systems of polynomial equations in special points is *equivalent* to computing the Zariski closure of the special points on a variety. Given a listing property, it is also equivalent to a computable bound on the complexity of the maximal special subvarieties. One direction is the usual algorithm. The other is new: any decision procedure, together with the ineffective André–Oort theorem, yields effective André–Oort. For Y(1)ⁿ the listing property holds unconditionally through the effective class number problem, so effective André–Oort there is exactly a computable degree bound. We instantiate the law with the new effective unlikely-intersection works for A_g, K3/hyperkähler/cubic fourfold moduli and Hecke orbits. We derive computable atypical Picard-jump loci and Mordell–Weil rank-jump loci for genus-one equations over ℂ(t). The frontier is rational points, where the closure map is not computable.

## The law

**Theorem A (effectivity–decidability transfer).** For a special structure (S, Σ, P) satisfying André–Oort, the following are equivalent:
1. ∃⁺Th(ℂ, +, ·, P) is decidable;
2. V ↦ cl(V ∩ Pᵏ) is computable;
3. (under the listing property) there is a computable complexity bound on the components of that closure.

## Instance table (recovered results)

| # | Structure | Result recovered | Source |
|---|---|---|---|
| 1 | G_m^n, μ_∞ | effective torsion closure ⇔ ∃-decidability | Laurent; Aliev–Smyth; Zilber; van den Dries–Günaydın |
| 2 | Y(1)ⁿ, singular moduli | Th(ℂ, CM) decidable; singular moduli on lines/curves | Scanlon arXiv 2508.17485; Binyamini; Kühne; Bilu–Masser–Zannier; Allombert–Bilu–Pizarro-Madariaga |
| 3 | f.g. Γ ⊂ ℚ̄^×, rank ≤ 2 | fixed-base exponential equations decidable | Bombieri–Gubler 5.4.5; FixedBaseExponentialEquationsAndPellToriDecidability |
| 4 | f.g. Γ, all ranks; abelian varieties | effective Laurent / Mordell–Lang | EffectiveMordellLangForFinitelyGeneratedGroups (announced effective Subspace) |
| 5 | A_g, orthogonal, Hecke orbits | enumeration algorithms | Hexagon 2612.01220, 2612.01229, 2612.01192, 2612.01194 |

## New predicted cases

- Proposition B (PROVED): for Y(1)ⁿ, effective André–Oort ⇔ a computable Galois-degree bound ⇔ ∃⁺-decidability of (ℂ, CM).
- Corollary C(d–f) (CONDITIONAL on the announced inputs): ∃⁺-decidability for CM points of A_g, for CM K3 moduli and for Hecke orbits. Decidable for a K3 family: is there a CM member, are there infinitely many, is there a ρ = 20 member.
- Corollary D (CONDITIONAL on 2612.01229): the atypical Picard-jump locus (jump ≥ k + 1 on a k-dimensional family) and the corresponding ℂ(t)-Mordell–Weil rank-jump locus for elliptic K3 families are computable.

## Results

| Statement | Status |
|---|---|
| Theorem A (1 ⇔ 2 ⇔ 3) | PROVED |
| Remark A.1: decision procedure + ineffective AO ⇒ effective AO | PROVED |
| Proposition B (listing property for Y(1)ⁿ via the effective class number problem) | PROVED |
| Cor C(a) μ_∞, C(b) Y(1)ⁿ, C(c) rank ≤ 2 | PROVED (from cited effective theorems) |
| Cor C(c) all ranks | CONDITIONAL on the effective Subspace Theorem announced by Alpöge et al. |
| Cor C(d) A_g, C(e) orthogonal, C(f) Hecke orbits | CONDITIONAL on effective Zilber–Pink announced by Alpöge et al., as used in Hexagon 2612.01220 / 01229 / 01192 |
| Cor D Picard and Mordell–Weil jump loci | CONDITIONAL on Hexagon 2612.01229 |
| Prop E: rational-point closure not computable | PROVED (Bhargava–Burungale) |
| Full existential theory with negated atoms (Remark A.2) | sketch only |

Score: 5.5/10. It is a uniform equivalence across all André–Oort settings, but for Y(1)ⁿ the decidability side is already in Scanlon's work, and the new content is the converse direction and the conditional instances. People in effective unlikely intersections and the model theory of special points would find it useful.

## Prior art (checked)

Scanlon (arXiv 2508.17485, to appear in JSL) proves that Th(ℂ, CM) is stable and decidable using Binyamini's effective André–Oort. That is the strongest Y(1) instance, and it is not re-derived here. The converse direction (decidability ⇒ effectivity), the listing-property equivalence and the A_g, orthogonal and Hecke instances were not found there.

## Open questions

1. Full first-order decidability for (ℂ, CM_{A_g}) and (ℂ, CM_K3).
2. Mixed structures (ℂ, CM, μ_∞).
3. An unconditional listing property for A_g.

## Credits

Hexagon works (D. Goel): 2612.01194 "Effective Singular Moduli Equations and Modular Zilber–Pink Hold in Every Dimension", 2612.01220 "Effective Quantitative Oort–Torelli, Hyperelliptic, and Prym Unlikely Intersections", 2612.01229 "Effective Unlikely Intersections for K3 Surfaces, Hyperkähler Manifolds, and Cubic Fourfolds", 2612.01192 "Effective and Uniform Generalized André–Pink–Zannier in All Pure Shimura Varieties", all resting on statements announced by Alpöge et al. Cited: T. Scanlon; G. Binyamini; J. Pila; J. Tsimerman; A. Shankar; H. Esnault, M. Groechenig; L. Kühne; Yu. Bilu, D. Masser, U. Zannier; K. Allombert, Yu. Bilu, A. Pizarro-Madariaga; M. Laurent; I. Aliev, C. Smyth; B. Zilber; L. van den Dries, A. Günaydın; D. Goldfeld; B. Gross, D. Zagier; J. Oesterlé; E. Bombieri, W. Gubler; M. Raynaud; T. Shioda; M. Bhargava, A. Burungale. Related packages: UniformizationFlipsDecidabilityOfSpecialPoints, HilbertTenthForCurvesOverCtAndPicardNumbers, EffectiveMordellLangForFinitelyGeneratedGroups, FixedBaseExponentialEquationsAndPellToriDecidability.
