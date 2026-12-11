# Upstairs special sets are H10 of the trap field

**Status: written proof, not independently audited.**

## Summary

This is the general form of the Uniformization Flip Law (package UniformizationFlipsDecidabilityOfSpecialPoints). Upstairs on the uniformizing space, in algebraic coordinates, the special set has positive-existential theory many-one equivalent to Hilbert's tenth problem over a *trap field* k. Downstairs on the quotient, the special set is decidable exactly when André–Oort (or Manin–Mumford) is effective.

The earlier version needed a modular slice, so it missed every compact Shimura variety. Here a second mechanism, the **descent trap**, handles the anisotropic case. Let C be a conic over a totally real field F with no F-point, and let L₀ be a CM field splitting it. Then the descent cocycle ψ of C over L₀ cannot be a translation. Requiring y and y + 1 both to be CM points cuts out L₀ up to two explicit exceptions, and two such fields intersect in F.

A third mechanism, the **ratio trap**, covers exponentials of semiabelian varieties. A line in Lie G that meets ℚΛ in rank 2 is the tangent line of an elliptic curve. So ratios of upstairs torsion vectors are rational unless an elliptic curve intervenes. This gives a complete classification: the upstairs torsion theory is ≡ H10(ℚ)-hard, and it is exactly H10(K) when G is isogenous to a power of a CM elliptic curve with CM field K.

## The law

**Uniformization Flip Law, general form.** Let π: D → Γ∖D be:
- (I) the uniformization of any Shimura datum containing a quaternionic subdatum: Hilbert–Siegel, orthogonal over totally real fields, unitary over CM fields, quaternionic (compact or not), products, and anything containing one of these;
- (II) exp: Lie G → G for a semiabelian G over ℚ̄;
- (III) the universal elliptic curve.

Then:
- **Upstairs**, ∃⁺Th(ℂ, D^sp) ≡_m H10(k) for a trap field k. For (I), k is the totally real base F of a quaternionic subdatum, and the theory is Σ⁰₁-complete. For (II), k = ℚ, except k = K for G ~ Eⁿ with CM by K. For (III), k = ℚ.
- **Downstairs**, ∃⁺Th(ℂ, Sp) is decidable iff the special closure is computable, iff André–Oort or Manin–Mumford is effective.
- **Three trap mechanisms**: rational translations (split), the descent cocycle (anisotropic), and lattice ratios (commutative groups).

## Instance table (recovered results)

| # | Instance | Mechanism or side | Source |
|---|---|---|---|
| 1 | ℚ is ∃⁺-definable from the imaginary quadratic numbers | translation trap, F = ℚ | round-1 package, Thm 1 (Thm 1 here with F = ℚ) |
| 2 | Upstairs CM sets of Siegel space and K3 period domains are Σ⁰₁-complete | inheritance from a modular curve | round-1 package, Thm 2 |
| 3 | exp⁻¹(μ_∞) = 2πiℚ encodes H10(ℚ) | ratio trap on G_m | Bhargava–Burungale 2611.16130; Lindemann |
| 4 | Th(ℂ, μ_∞) decidable; torsion in abelian varieties effectively computable | downstairs, commutative | Laurent, Aliev–Smyth; Hrushovski; Rémond |
| 5 | Th(ℂ, singular moduli) decidable | downstairs, Y(1)ⁿ | Scanlon arXiv 2508.17485; Binyamini |
| 6 | Effective André–Oort in A_g, orthogonal and all pure Shimura varieties | downstairs, conditional | Hexagon 2612.01220, 2612.01229, 2612.01192 (announced inputs) |
| 7 | H10 undecidable over every totally real field | the trap fields F | Bhargava–Burungale 2612.08971 |

## New cases predicted and proved

1. **Compact Shimura curves.** For every quaternion algebra B over a totally real F, split at some real place, the upstairs CM set (in conic coordinates) ∃⁺-defines F and is Σ⁰₁-complete. This includes all compact Shimura curves over ℚ and over any F (descent trap, Theorems 2 and 7).
2. Anisotropic orthogonal data of signature (2, m), unitary data GU(V) for Hermitian spaces over CM fields, and Hilbert–Siegel data. The upstairs special sets are Σ⁰₁-complete, with trap field F (Theorem 9).
3. **Abelian and semiabelian exponentials.** ℚ is ∃⁺-definable from ℚΛ for every semiabelian G not isogenous to a CM power. For simple abelian varieties of dimension ≥ 2 a single ratio already does it (R(ℚΛ) = ℚ). For non-CM elliptic curves, ℚ = {x ∈ R : x² ∈ R} by Schneider (Theorems 10 and 11).
4. For G ~ Eⁿ with CM by K, the upstairs torsion theory is exactly ≡_m H10(K). The same field arises in the mixed Shimura chart (fibre ℚ + ℚτ₀ = K) and in the Lie chart (ω₁K): the trap field is chart-independent.

## Results

| Statement | Status |
|---|---|
| Thm 1: translation trap; F = {x : x+θ₁, x+2θ₁, x+θ₂ CM points} for split conics | PROVED |
| Thm 2: descent trap; L₀ ∃⁺-definable from CM points of an anisotropic conic | PROVED |
| Cor 4: F ∃⁺-definable from Q(C) for every conic over totally real F; Σ⁰₁-complete | PROVED (uses Bhargava–Burungale 2612.08971) |
| Thm 7: quaternionic upstairs (any F, any Σ_B ≠ ∅, compact or not) Σ⁰₁-complete | PROVED |
| Thm 8–9: inheritance; Hilbert–Siegel, orthogonal (incl. anisotropic), unitary | PROVED |
| Thm 10: ratio trap R(ℚΛ) = ℚ ∪ ⋃_E R_E | PROVED |
| Thm 11a: ℚ ∃⁺-definable unless G ~ Eⁿ CM | PROVED |
| Thm 11b: G ~ Eⁿ CM by K ⇒ ≡_m H10(K) | PROVED (Schneider) |
| Thm 11c: G_mⁿ ⇒ ≡_m H10(ℚ), Σ⁰₁-complete | PROVED |
| Rem 12: general semiabelian upstairs Σ⁰₁-complete | CONDITIONAL on the Grothendieck period conjecture (hard side PROVED) |
| Thm 14a/b: downstairs tori, abelian varieties, Y(1)ⁿ decidable | PROVED in cited work |
| Thm 14c: downstairs quaternionic (incl. compact curves), Hilbert–Siegel, orthogonal, unitary decidable | CONDITIONAL on effective André–Oort announced by Alpöge et al., as used in Hexagon 2612.01192/01220/01229 |
| Mixed downstairs | OPEN |

Score: 7/10. This is a single statement covering every classical Shimura variety, compact ones included, and every semiabelian exponential. Each case has an explicit trap field and an exact H10 degree, and the descent trap is a new arithmetic mechanism. Logicians studying (ℂ, special points) and people working on André–Oort and unlikely intersections would cite the classification.

## Open questions

1. Does every positive-dimensional Shimura datum (E₆, E₇, Hermitian forms over quaternion algebras) contain a quaternionic subdatum?
2. Is H10(K) undecidable for imaginary quadratic K? This would settle CM elliptic exponentials.
3. Can the Σ⁰₁ upper bound for non-CM abelian exponentials be proved without the period conjecture?
4. Effective mixed André–Oort, for the downstairs side of the universal elliptic curve.

## Credits

Hexagon works:
- 2612.01192 "Effective and Uniform Generalized André–Pink–Zannier in All Pure Shimura Varieties" (D. Goel);
- 2612.01194 "Effective Singular Moduli Equations and Modular Zilber–Pink Hold in Every Dimension" (D. Goel);
- 2612.01220 "Effective Quantitative Oort–Torelli, Hyperelliptic, and Prym Unlikely Intersections" (D. Goel);
- 2612.01229 "Effective Unlikely Intersections for K3 Surfaces, Hyperkähler Manifolds, and Cubic Fourfolds" (D. Goel).

All four rest on statements announced by Alpöge and a collaborator.

Also cited: M. Bhargava, A. Burungale (arXiv 2611.16130, 2612.08971); T. Scanlon (arXiv 2508.17485); G. Binyamini; Y. Matiyasevich; Th. Schneider; F. Lindemann; M. Laurent; I. Aliev, C. Smyth; E. Hrushovski; G. Rémond; W. Chow; P. Deligne (Shimura data).

Related packages: UniformizationFlipsDecidabilityOfSpecialPoints, EffectiveAndreOortIsExistentialDecidability, DiscreteTrapLaw.
