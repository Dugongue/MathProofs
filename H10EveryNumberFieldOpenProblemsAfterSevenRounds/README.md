# Hilbert's tenth problem over every number field: the open problems after seven rounds

**Status: survey and synthesis of written, not independently audited, packages. No new theorem is claimed beyond the small equivalences in Proof.md §1.**

All results rest on (★): ℤ is Diophantine in every number field K (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, 2612.08971). The status table is the [H10EveryNumberFieldDecidabilityAtlas](../H10EveryNumberFieldDecidabilityAtlas/) together with the row updates in the round-five, round-six and later indices. Counting rule: over ℚ the unconditional count is 27; 22 holds only under the premises of the external 3k+8 selector.

## How to read the ranking

Each open item gets two scores from 1 to 5.
- **I (importance):** how much of the atlas it would move, and how far it reaches outside the programme.
- **T (tractability):** how close the known methods come. 5 means one missing lemma; 1 means a known hard conjecture stands in the way.

For each item we give the precise barrier found so far, and the input that would remove it. The items are sorted by I + T, with I breaking ties.

## The ranked list

| # | Problem (over every K unless stated) | I | T | Barrier found | Input that would remove it |
|---|---|---|---|---|---|
| 1 | BLIN_2(O_{K,S}), torsion-entangled multi-prime sub-branch of the unit-orbit branch | 2 | 5 | Level reduction changes torsion Kummer symbols (a41a3e3 §4); everything else is decided (cd60607, a41a3e3) | A joint bound that moves the torsion coordinate ζ ∈ μ_Γ together with the ℓ-adic level |
| 2 | SU(D,τ) for every even-degree (D,τ) | 2 | 4 | Need a τ-stable maximal subfield with fixed field having an index-2 subfield (1ca328a) | Local-global principle for τ-stable embeddings of (E₀⊗L, 1⊗ι), E₀ cyclic (Prasad–Rapinchuk; Bayer-Fluckiger–Lee–Parimala), with vanishing obstruction for one E₀ |
| 3 | Whether τ is bounded; an absolute N (unknowns for ℤ independent of [K:ℚ]) | 3 | 3 | 2 ≤ τ ≤ 2n − 1 (5703f27, e14cbcc); generic families of ≤ n − 1 tests are unsound at split places, degenerate families not handled (R6 adversary analysis) | A degenerate test family, or a lower-bound argument covering non-transversal factor intersections |
| 4 | Unconditional computability of K ↦ φ_K | 3 | 3 | Equivalent to Pheidas predicates along one tower (56ef67a); the predicate in 2612.08971 is not public in uniform form | A parity-class formula P with ℤ ⊆ P(ℚ) sound over every valued field, or the published uniform predicate |
| 5 | ℤ Diophantine in an infinite algebraic field L | 4 | 2 | Large L excluded (Fehm); one formula must be sound along a tower exhausting L (01f125f); rings done on stable towers (216b1eb, 4c3e31b, c800d2f), but the field needs O_L Diophantine in L or a ℚ-map g on a Diophantine-stable variety with ℤ ⊆ g(V(ℚ)) ⊆ ℚ; abelian varieties are the only stable witnesses found | A tower-uniform existential definition of O_F in F along a stable totally real tower (then Proof.md Prop. 1.1 applies), or a Diophantine-stable V with an integer-surjective map |
| 6 | Absolute X(K) problems: Zariski density, weak approximation, weak weak approximation, Hilbert property, "X(K) infinite" (Π⁰₂), Manin's asymptotic | 4 | 2 | Witnesses sit in a proper closed set (5ed1a4f); hypothesis (FD) unproved; Inf_K ≤_m Inf_ℤ, so Π⁰₂-hardness over any K would settle the classical ℤ question (5ed1a4f, 199bc92) | (FD) via soluble-fibre fibrations with rational fibres (9709a42); a finite-fold definition of ℕ in K. Round-7 results on this row were not yet available when this list was written |
| 7 | Smooth hypersurfaces and complete intersections (Poonen iii) | 3 | 2 | Only Fano or Calabi–Yau in the critical dimension can be hard (5e76ce8); local confinement forces singular points (1ad1935) | A global (non-local) confinement mechanism, or circle-method regions as the "always soluble" part |
| 8 | Groups: Sol lattices (ELM), full Bianchi SL₂(O_K), SL₁(D) and SU(D,τ) of odd degree, DP without inequations in anisotropic groups, Th(W(K)) | 2 | 2 | Sol: module elements never multiplied. Bianchi: twisted Dahmani for torsion, and a trace-equality test for infinite units. Odd degree: no rank-one subgroup. DP without inequations: the Cayley image is integral at a positive-density set of places (local obstruction) | Respectively: interpret multiplication in ELM; twisted equations in relatively hyperbolic groups with torsion; a new incidence test on ℙ(D); a positively definable subring with bounded generation |
| 9 | Mazur surface types (R), (E°), K3, (K1); Hindry–Silverman union form for K3 without genus-one pencil | 2 | 2 | Union form reduced to these types (c5cb91b, de6068c) | Density results for K3 surfaces without elliptic fibrations |
| 10 | Odd-degree points on curves of even genus; degree windows ≥ gon/2 | 2 | 2 | 2-primary Brauer obstruction for even g, p = 2 (9a62de8) | Control of the 2-primary Brauer class of Pic¹ |
| 11 | H10(ℚ_(p)), odd-degree points, the index, zero-cycles of degree 1 | 4 | 1 | Fehm: no ℤ-definition in a large field. No Σ⁰₁-hard Springer class: tori torsors, norm varieties, Châtelet, Severi–Brauer and quadric pairs are decidable, and ≥ 3 quadrics fail Springer (57e2c3a). Lower bound g_K, RANK_AV(K) ≤_T H10(ℚ_(p)) (aa242a6), so decidability would compute all Mordell–Weil groups | A hard Springer class, which must refute Brauer–Manin sufficiency for zero-cycles on rationally connected varieties or use infinite Ш[p^∞]; or Ш-finiteness for decidability |
| 12 | The genus-one hub g_K (= RANK ≡ GO ≡ CUR ≡ D₂ ≡ HTP₂ ≡ BLIN₃ ≡ GT₂) | 5 | 1 | Decidable off B_K = {Ш[p^∞] infinite for every p}; hardness needs B_L infinite modulo isogeny for every L ⊇ K (efcec50, 13e1429); none of the 41 statements touches Ш, L(E,s), parity or regulators (0fceb19) | Finiteness of one p-part of Ш for almost all isogeny classes (decidable), or a construction of infinite Ш at every prime (undecidable) |
| 13 | Dimension n_K + 1 (least undecidable dimension) | 5 | 1 | Conic bundles impossible (566f0f2); general-type fibres reduce down (5e76ce8); genus-one fibres land in g_K, so hardness needs infinite Ш (13e1429) | Item 12 in the undecidable direction, or a new fibre type of genus ≥ 2 with point control |
| 14 | The many-one structure inside the hub; g_L ≤_T g_K for L ⊇ K; RANK_AV(ℚ) ≤_T g_ℚ | 2 | 3 | Conjunctions of genus-one conditions are not curves; reverse monotonicity needs ranks of Res_{L/K}E | Twists for non-multiquadratic L/K |
| 15 | Unconditional count below 27 over ℚ | 3 | 2 | The 22 bound needs the 3k+8 selector premises | An unconditional selector |

## Dependencies between the items

- Item 12 controls items 13, 14 and the lower half of item 11 (g_K ≤_T H10(ℚ_(p))). Undecidability of item 12 would make items 11 and 13 undecidable as well. Decidability of item 12 would leave item 11 open.
- Item 6 is the only row whose hardness would settle a classical question over ℤ (infinitude of solutions).
- Items 1, 2, 8 are internal: they need only algebra and Kummer theory, no new arithmetic conjecture.
- Item 5 is independent of all others. Its cleanest route is a tower-uniform definition of rings of integers, combined with the ring results already proved.

## What changed in round seven (as far as available when this list was written)

- BLIN_2 is reduced to the torsion-entangled multi-prime sub-branch (a41a3e3).
- SU(D,τ) is settled in even degree whenever a stable Galois maximal subfield exists (1ca328a).
- The genus-one hub is one Turing degree per field, monotone in the field (efcec50). It is decidable unless infinite Ш occurs at every prime (13e1429).
- H10(ℚ_(p)) lies above every g_K and RANK_AV(K) (aa242a6), and Springer fails for ≥ 3 quadrics (57e2c3a).
- Results on rational-point properties of X(K) (density, weak approximation, Hilbert property, infinitude) for this round were not available when this list was written. Item 6 records the round-six state.

## Credits

Alpöge et al. (Dec 2026, confirmed); Bhargava–Burungale (2611.16130, 2612.08971); Koymans–Pagano; Poonen; Denef; Shlapentokh; Mazur–Rubin–Shlapentokh; Fehm; Lenstra; Colliot-Thélène; Prasad–Rapinchuk; Bayer-Fluckiger–Lee–Parimala; Dahmani; D. Ganz, Hexagon papers. Repository packages cited by short hash in the table; their full names are listed in the round indices.
