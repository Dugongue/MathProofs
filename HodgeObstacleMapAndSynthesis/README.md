# HodgeObstacleMapAndSynthesis

**Summary.** This is a map of the ten largest obstacles to the Hodge conjecture as the programme stands, with a verdict on each after the companion packages HodgeNoGoBarrierCalculus, HodgeSandwichAndUniformWitnessReductions and WeilFrontierObstacleErasure.

It first fixes the frontier from the sources. Markman proved HC for Weil sixfolds of discriminant −1 and, as a corollary, for all abelian varieties of dimension ≤ 5. The open Weil cases are sixfolds of discriminant ≠ −1 and all eightfolds.

It proves that every Weil family contains a point isogenous to E^{2n}, with E having CM by O_K, and that the isogeny class of that point is analytically dense. HC is known on that class. Hence generic HC for Weil classes is equivalent to three things: the variational Hodge conjecture for the Weil local system; a uniform witness-degree bound on that dense CM set; and closedness S_B = S of a bounded-witness locus.

It then assembles a single criterion behind every live route:
- uniform degree and one semiregular object are two sufficient inputs for the same closed-set condition;
- special-point constructions without degree control prove nothing generic;
- the functorial closure of off-middle Hodge data is Weil-blind.

Status: written proof, not independently audited; the Hodge conjecture remains open.

## Results

| Statement | Status |
|---|---|
| Frontier: HC known for abelian varieties of dim ≤ 5 and Weil sixfolds of disc −1 (Markman 2502.03415, 2509.23403); "discriminant compensation" is Schoen's 1998 Prop. 10 mechanism | verified from sources |
| Lemma 2.2: every Weil family (n, K, δ) contains a point isogenous to E^{2n} | PROVED |
| Cor 2.5: an analytically dense countable set of CM points with all Hodge classes algebraic, in every Weil family | PROVED |
| Lemma 3.2: bounded-witness loci S_B are Zariski-closed | PROVED (full version with ℚ̄-definability in the companion package) |
| Thm B: generic HC_W ⟺ VHC for W ⟺ uniform witness bound on a dense subset of the CM set ⟺ bound on any Zariski-dense set | PROVED |
| Prop B.4: Markman's local-deformation route is an instance of S_B = S | PROVED |
| Thm S: single criterion behind every live route (uniform degree / one semiregular object / confinement of special-point constructions / Weil-blindness of functorial closure) | PROVED by assembly of cited results |
| Obstacle table: 10 largest obstacles typed GENUINE / RELATIVIZED / REDUCED with erasing result | §5 of Proof.md |
| Remark B.3: fixed-B instances are Π⁰₁ and finitely checkable given an explicit degree bound for S_B | sketch, not claimed |
| HC for non-split Weil sixfolds, Weil eightfolds | OPEN |

## Obstacles erased (summary)

- GENUINE, kill-sets stated exactly: integral failures (integral-target methods), Voisin (polarization-free methods), Shoenfield (independence routes), Satake weight-1 (weight-1 transfers).
- RELATIVIZED: absolute Hodge / motivated data; the charge family of ansatz no-gos (Product, Pontryagin weight, Leray-Spread, relative-square, divisor-derived complexes, ...); box-product Hodge-locus no-go.
- REDUCED: the witness-degree gap, the CM-point gap and VHC on Weil families all reduce to pure uniformity of witness degree on a dense CM isogeny class. Semiregularity beyond genus 3 reduces to criterion (M4) on abelian fourfolds. Non-split sixfolds reduce to split eightfolds. ℂ vs ℚ̄ is reduced for families with flat classes.
- ARTEFACT: smoothing no-gos, Schottky wall, EdGFS parity on the Weil locus, Fano-of-lines, Polarization-Twisting, uncomputable witness degrees.

## Open questions

1. A uniform witness-degree bound for Weil classes on the E^{2n}-isogeny class, for n = 4 (equivalent to generic HC for Weil eightfolds), or for n = 3 and non-split δ.
2. Criterion (M4): G-equivariant secant objects on a genus-4 Jacobian with κ^G: HT² → Ext²(F,F)^G surjective and τ¹ injective, together with the twisted Buchweitz–Flenner step in dimension 8.
3. An explicit degree bound for the closed set S_B, which would make each fixed-B instance a finite computation at CM points.
4. An invariant of objects at special points that is preserved along the Weil locus and detects the Weil component (a "charge" for the transport step).

## Credits

E. Markman (arXiv 2502.03415, 2509.23403, 2509.23079); C. Schoen (Compositio Math. 65 (1988), 114 (1998)); K. Koike; B. van Geemen (arXiv 2607.18341 and the Weil-type survey); A. Weil; P. Deligne (absolute Hodge classes); Y. André (CM Hodge cycles; motivated cycles); B. Moonen and Yu. Zarhin; S. Tankeev; S. Ramón Marí; R.-O. Buchweitz and H. Flenner; S. Bloch; J. Pridham; D. Orlov; E. Cattani, P. Deligne and A. Kaplan; C. Voisin (Kähler counterexample; Hodge loci); G. Baldi, B. Klingler and E. Ullmo; M. Atiyah and F. Hirzebruch; J. Kollár; O. Benoist and J. C. Ottem; S. Schreieder; C. Simpson (Theoret. Comput. Sci. 392 (2008)); J. Tate, H. Murasaki, H. Imai (Hodge rings of products of elliptic curves); W. Landherr; V. Platonov and A. Rapinchuk. arXiv 2603.20268 (McMullen curve and the Weil locus) is cited as unaudited. Earlier results: the repository's hodge/ programme, reports `MASTER_SYNTHESIS.md`, `agent2_weil_cycles.md`, `agent3_secant_realization.md`, `agent4_logic_obstructions.md`, `c1r3_markman_n3_to_n4_split_eightfolds.md`, `hodge-literature-crossover__w5_l4_weil_eightfolds_and_markman_n4_wall.md`, `hodge-literature-crossover__w_l1_motivated_cycles_delta01_census_zywina.md`, `r22_a4_gpc_kz_revmath_and_explicit_g32_mtc.md`, `r8_a2_schottky_and_linfty_obstruction.md`.
