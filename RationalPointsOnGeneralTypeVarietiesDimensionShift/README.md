# RationalPointsOnGeneralTypeVarietiesDimensionShift

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

On 7 December 2026 L. Alpöge and a coauthor released Lean statements, without proofs, of effective Bombieri–Lang and Vojta inequalities. This package uses one clause of `BombieriLangHeights.lean`, namely `Arithmetic.ProjectiveHeights.Special` (constant G(g) = ack(21, g+5)). In words: for every g ≥ M, every number field F and every point y ∈ A^M(F) (chart x_0 = 1), either

- log H(y) ≤ G(g + [F:Q])·(1 + log|disc F|), or
- y lies on the Zariski closure Z of a Q-irreducible variety of positive dimension that is **not of general type**, has "size" ≤ G(g), and is contained in every hypersurface of size ≤ g through y.

No general-type hypothesis on an ambient variety appears in the statement.

We ask what this says about the exact Turing degree of rational points on varieties of general type, and about computing Lang's exceptional locus and the Campana special locus.

## Notation

- RAT^(k)(F): given a projective variety over F of dimension ≤ k, decide whether it has an F-point.
- RAT_GT^(k)(F): the same problem restricted to geometrically integral varieties of general type of dimension k.
- FIN: the finiteness version of either problem.
- G1EX(F): existence of F-points on genus-one curves.
- POS(F): the set of elliptic curves E/F with rank E(F) > 0.
- Sp_D(V): the union of the positive-dimensional, non-general-type, Q-irreducible subvarieties of V of size ≤ D.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | For each D and M there are only finitely many varieties ("sites") of size ≤ D in A^M. They form an explicit list, computable from (D, M). Hence Sp_D(V) is a finite union of explicit subvarieties, and the coarse set (all proper size-≤D subvarieties) is computable without any decision about general type | PROVED (reading of the Lean `Site.Size` / `AlgOfSize`) |
| 2 | **Lift.** There is a computable map W ↦ V_W, from geometrically integral projective k-folds to projective (k+1)-folds of general type (double covers of W × P^1), such that V_W(F) → W(F) is surjective for every F ⊇ field of definition. Hence RAT^(k)(F) ≤_m RAT_GT^(k+1)(F) uniformly in F. Consequently RAT_GT(F) (all dimensions) ≡_m projective H10 over F, and for F = Q this is ≡ H10(Q) (Poonen) | PROVED, unconditional (elementary; folklore-type, no reference found) |
| 3 | **Dimension shift.** RAT_GT^(k+1)(F) ≤_dtt RAT^(≤k)(F), uniformly in F, using only the coarse list of Result 1 (no decision about general type is needed). With Result 2: **RAT_GT^(k+1)(F) ≡_tt RAT^(k)(F) for every k ≥ 0** | CONDITIONAL on BombieriLangHeights.lean / `ProjectiveHeights.Special` |
| 4 | Without RANK (existence): points on surfaces of general type ≡_tt G1EX(F). So they are decidable whenever Sha is finite. Unconditionally G1EX ≤_m RAT_GT^(2). Points on threefolds of general type ≡_tt points on all surfaces (K3, Enriques, rational and abelian surfaces included) | CONDITIONAL (≡); lower bound PROVED |
| 5 | With RANK (finiteness): FIN_GT^(2) ⊕ RAT_GT^(2) ≡_T G1EX ⊕ POS. Unconditionally POS ≤_m FIN_GT^(2). Under finiteness of Sha the full point set of every surface of general type is computable | CONDITIONAL (≡); POS lower bound PROVED |
| 6 | Lang's arithmetic locus, uniform in F: for every V and every F, V(F) ⊆ {height ≤ explicit bound} ∪ Sp_D(V) with D = G(g). Every potentially dense subvariety of V lies in Sp_D(V). In particular, on a variety of general type the rational curves, the curves of geometric genus ≤ 1 and the images of abelian varieties are not Zariski dense, and they lie in an explicit proper closed set | CONDITIONAL on `Special` |
| 7 | Geometric Lang locus: Exc_geo(V) = Sp_D(V) for every V of general type of dimension ≤ 3. In dimension ≤ 3 every non-general-type subvariety is covered by curves of geometric genus ≤ 1: rational, elliptic, Mori–Mukai elliptic curves on K3 surfaces, and elliptic fibrations. So a surface of general type has finitely many curves of geometric genus ≤ 1, of size ≤ G(g). This extends the hypersurface case in LangExceptionalSetOfGeneralTypeHypersurfaces to all surfaces | CONDITIONAL on `Special` + classical inputs |
| 8 | **The dimension-4 gap, narrowed.** For a fourfold V of general type, Sp_D(V) is explicitly computable: deciding general type for threefolds uses J. A. Chen–M. Chen, φ_m birational for m ≥ 57. Moreover Exc_geo(V) = Sp_D(V) unless V contains a strict Calabi–Yau threefold that is not covered by curves of geometric genus ≤ 1 and is not potentially dense. This replaces the earlier gap ("geometric converse of Lang for all non-general-type threefolds") by strict CY3 only | CONDITIONAL on `Special`; reduction PROVED from Miyaoka–Mori, Kawamata abundance in dimension 3 and Beauville–Bogomolov-type decomposition |
| 9 | Dimension ≥ 5: Sp_D(V) is computable, because general type is decidable in each fixed dimension (Hacon–McKernan–Takayama–Tsuji). The algorithm is non-uniform, since no explicit r_n is known for n ≥ 4. Exc_geo = Sp_D modulo (a) the non-vanishing conjecture in dimension ≤ dim V − 1 and (b) κ = 0 varieties (CY, hyperkähler) of dimension ≥ 3 that are not covered by curves of genus ≤ 1 | CONDITIONAL / OPEN |
| 10 | Campana core: geometrically, Exc_geo(V) is the closure of the union of the special subvarieties (Campana's core; KNOWN). Non-specialness is Σ1 (a Bogomolov sheaf is a finite certificate), so specialness is co-c.e.; it is decidable in dimension ≤ 2. Arithmetic refinement inside a non-special Z ∈ Sp_D(V) via its core Z ⇢ (C, Δ) works in these cases: Δ = 0 (apply `Special` to C), dim C = 1 (orbifold Mordell from announced abc; EffectiveOrbifoldMordellAndNonSpecialSurfaces), or all multiplicities above ≈ G(g)·deg. The announced truncated-Vojta clauses carry the multiplier G(g) on the truncated counting function, not 1+ε. Orbifold bases of dimension ≥ 2 with small multiplicities therefore stay OPEN | KNOWN / PROVED (Σ1) / CONDITIONAL / OPEN |
| 11 | Reverse direction: every announced Bombieri–Lang clause is an upper bound. None gives potential density of special varieties, the converse that would make Sp_D(V) equal to the arithmetic locus. Results 2–5 show that no Bombieri–Lang-type statement can make RAT_GT decidable unless rational points in one dimension lower are decidable. No tension with any project completeness result | PROVED (comparison) |

## Known versus new

KNOWN: Bombieri–Lang ⇒ reduction of points on GT varieties to their exceptional locus; Campana's core and the special locus; Mori–Mukai (K3 surfaces are covered by elliptic curves); effective birationality (Bombieri m = 5, Chen–Chen m = 57, Hacon–McKernan, Takayama, Tsuji); Poonen (projective H10(Q) ≡ H10(Q)).

New here, as far as we found: the lift (Result 2), which makes GT existence exactly as hard as all existence one dimension lower; the exact ≡_tt dimension shift under the announcement (Result 3), with the existence/finiteness split by Sha and RANK (Results 4–5); the extension of geometric-Lang consequences from hypersurfaces to all GT varieties via `Special`; and the narrowing of the dimension-4 gap to strict Calabi–Yau threefolds.

## Weakest step

The general-type certification in the lift. Bigness of K_W̃ + δμ*H for large δ, together with canonical singularities of the double cover branched along W×∞ + B' with B' general (Bertini on a resolution), is standard but written only in outline. The algorithm needs only termination of a Σ1 search, and that rests on this bigness. Second: reading the Lean `IsGeneralType` as κ = dim, as in the earlier hypersurface package.

## Open questions

1. Is G1EX(F) ≤_T RANK? If so, GT surfaces are decidable from RANK alone under `Special`.
2. Strict CY3 in GT fourfolds: is every CY3 covered by elliptic curves? A yes closes the dimension-4 gap.
3. Is general-type decidable uniformly in the dimension (is r_n computable)?
4. Orbifold Bombieri–Lang with small multiplicities over bases of dimension ≥ 2: not reachable from the announced multiplier-G(g) truncated forms.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (BombieriLangHeights.lean). S. Lang; E. Bombieri; P. Vojta; F. Campana; S. Mori, S. Mukai; Y. Miyaoka; Y. Kawamata; A. Beauville; F. Bogomolov; J. A. Chen, M. Chen; C. Hacon, J. McKernan; S. Takayama; H. Tsuji; B. Poonen; G. Frey, M. Jarden; Yu. Manin.
