# UniformityAndItsFailureModesForWeilWitnesses

Generic HC for Weil classes on a family of Weil 2n-folds is equivalent to a uniform bound (U) on witness complexity over the dense set of points isogenous to E^{2n} (HodgeSandwichAndUniformWitnessReductions, Theorem C). This package attacks (U) from the opposite side and from effectivity. It (1) shows that witness complexity is, up to a fixed constant, the least degree of a single subvariety with nonzero Weil component (a fixed Weil projector built from the K-action); (2) shows which lower-bound methods cannot refute generic HC for Weil classes: arithmetic-size invariants (Northcott barrier), calibration and mass bounds (constant on the family), and anything that fails to propagate to every larger family over K (a generalized Schoen ladder); (3) proves, using Markman's split-sixfold theorem and a polarization switch, that Weil classes are algebraic on new 6-dimensional special subvarieties of every non-split sixfold family, and shows the switch is confined to proper special subvarieties; (4) makes Theorem B effective, so that (U) at each fixed level B becomes a decidable finite check at finitely many CM points; (5) proves a quantitative dichotomy: either (U) holds, or the loci {D ≤ B} have degree growing at least like a fixed power of B.

Status: written proof, not independently audited; partial results. The Weil frontier remains open: no new case of the Hodge conjecture is proved and generic HC for Weil classes is not refuted for any family.

## Results

| Statement | Status |
|---|---|
| 1.1–1.3 Weil projector; δ_W ≤ D ≤ C₀·δ_W; (U) needs no cancellation | PROVED |
| 1.4 Abelian n-subvariety has nonzero Weil component ⟺ η-totally real; degree = n!·Pfaffian | PROVED |
| 1.5 Split ⟺ a Serre-tensor form exists; Weil witnesses of constant degree on the Serre-tensor locus | PROVED |
| 2.1 Generic HC_W on Sh(n+1, d) for any one d ⇒ HC_W on all Weil 2n-folds over K | PROVED |
| 2.2 A refutation on one sixfold family refutes generic HC_W on all families of dimension ≥ 8 over K | PROVED |
| 2.4 Polarization switch: HC_W on the U(1,0)×U(2,3), U(0,1)×U(3,2) (dim 6) and U(1,2)×U(2,1) (dim 4) loci of every Sh(3, δ) | PROVED, given Markman 2502.03415 |
| 2.5 Cheap switches are confined to finitely many proper special subvarieties; the switch route to (U) | KILLED (modulo Borel–Harish-Chandra) |
| 2.6 Northcott barrier: no lower bound of the form D ≥ F(height, isogeny degree, Galois orbit, conductor) | PROVED |
| 2.7 Mass/calibration barrier: the best class-only lower bound is constant | PROVED |
| 3.1 S'_B closed, defined over the field of the family | PROVED |
| 3.2 Explicit degree and height bounds Δ(B), H(B) for S'_B | PROVED modulo cited explicit bounds; numbers not computed |
| 3.4 (U) at level B is a decidable finite check at finitely many CM points | PROVED |
| 4.1 Hecke transport D(gx) ≤ [Λ:Λ∩gΛ]·D(x) | PROVED |
| 4.2 Either (U), or deg{D ≤ B} ≥ c·B^{γ*} for all B | PROVED, given Clozel–Oh–Ullmo rates and Wongkew tube bounds |
| Refutation of generic HC_W for some (n ≥ 3, K, δ) | OPEN (barriers 2.1–2.7) |
| (U) for (3, δ ≠ −1) or (4, d) | OPEN |

## Open questions

1. Is deg S'_B = O(B^γ) with γ < γ* on Sh(3, δ)? (Equivalent to (U).)
2. Explicit γ* (spectral-gap constants for SU(3,3), SU(4,4)).
3. Can the non-existence of Serre-tensor forms in non-split families give a lower bound along sequences leaving all special subvarieties?
4. Is the minimal Pfaffian of η-totally-real sub-Hodge lattices bounded on a Zariski-dense subset of the CM set?

## Credits

Markman (arXiv 2502.03415, 2509.23079, 2509.23403); Schoen (1998); Weil (1977); van Geemen (1994); Landherr (1936); Clozel–Oh–Ullmo (2001); Eskin–Oh; Borel–Harish-Chandra (1962); Catanese (1992); Guerra (1999); Fulton; Bost–Gillet–Soulé; Philippon; Krick–Pardo–Sombra; Wongkew (1993); Federer. Builds on HodgeSandwichAndUniformWitnessReductions, WeilFrontierObstacleErasure, HodgeObstacleMapAndSynthesis.
