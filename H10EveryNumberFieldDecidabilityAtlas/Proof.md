# Decidability atlas over every number field

Status: synthesis of written proofs, not independently audited. Every entry is proved in the package cited (repository sha in brackets); this file adds no new theorem except where it cites LinearlyManyIntegralityTestsSufficeInEveryNumberFieldSoUnknownCountsAreLinearInTheDegree and ConsistencyAuditOfTheNumberFieldHilbertTenthPackagesAndTheUnconditionalRationalCounts.

## 0. Conventions

- (★): ℤ is Diophantine in every number field K (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971). Rings of integers O_K were done earlier (Koymans–Pagano; Alpöge–Bhargava–Ho–Shnidman).
- "Every K" means every number field, uniformly in the statement but not necessarily with a reduction computable from K (see row L4).
- Status codes: **D** decidable; **C1** many-one Σ⁰₁-complete; **H1** Σ⁰₁-hard (upper bound not claimed or not c.e.); **Π1**, **Π2**, **Σ3** complete at that level unless marked "≤"; **OPEN**; **cond.** proved under named hypotheses.
- Counts over ℚ: 27 unconditional; 22 only under the 3k+8 selector premises. n_K is the unknown count of H10(K); dimensions quoted for ℚ use n_ℚ = 27.
- Short shas identify packages: the full names are in the README.

## 1. Fields and rings

| # | Problem | Status over every K | Settled by | What is left |
|---|---|---|---|---|
| F1 | H10(K) | C1, indeed 1-complete, parameter-free definition of ℕ | (★); 0450084 | — |
| F2 | H10(R), R any subring of K | H1 by one reduction for all R; HTP(R) ≡_m K_R (e-jump); HTP(O_{K,S}) ≡ K_{S°}; Turing spectrum = cone ≥ 0′ | 7fb66de, 9693d3e | — |
| F3 | Diophantine subsets of R | exactly the sets ≤_e R (MRDP over every subring) | 9693d3e | — |
| F4 | H10 of a finitely generated char-0 field (K(t), K(V), …) | C1; H1 for every char-0 field with a number-field residue place | 7ef10a8 | — |
| F5 | ℤ Diophantine in F(t), F a number field; in unirational function fields | cond. (two Garcia-Fritz–Pasten conjectures) | c912b5c | unconditional: OPEN |
| F6 | ℤ Diophantine in a char-0 field L | ⇔ a Diophantine D ⊇ ℕ inside a number field (core); large fields have no core | 93d54a5 | — |
| F7 | ℤ Diophantine in some infinite algebraic field (as a field) | OPEN; ⇔ one formula sound along its number subfields; impossible for large L | 01f125f, 93d54a5 | the field question itself |
| F8 | ℤ over O_L, L infinite totally real with rank stability | Diophantine (one system); HTP(O_L) ≡_m K_{Root(L)}; HTP degrees realised = exactly the cone ≥ 0′ | 5c05fa0, 216b1eb, 4c3e31b | — |
| F9 | CM rings O_F over stable towers | ℤ Diophantine; D ⊕ 0′ ≤ HTP(O_F) ≤ D′, = 0′ for low D | c800d2f (partial) | top degree for D not low |
| F10 | H10(K_S) for K_S = ℚ(√p : p ∈ S) | in [S, S′] | 2a8aa25 | H10(K_S) ≡ Root(K_S)′: OPEN |
| F11 | First-order theory of non-big Galois algebraic L | ℤ ∅-definable; Th(K_S) ≡_m Th(ℕ, +, ·, S); every Turing degree is a first-order top | 2a8aa25 | — |
| F12 | H10 over a class 𝒞 of number fields | ≡_e subfield closure of 𝒞; every e-degree realised; every bounded class H1; real, p-adic, totally real, extension-closed classes D | 119495f | classes without a maximal member |
| F13 | "f has an algebraic zero of degree ≤ d" (also exactly d; totally real of degree ≤ d) | C1 for every d | 559d32b | zeros of odd or of prime degree: OPEN |
| F14 | ℚ̄, ℚ^tr (existential) | D (classical: Rumely; Fried–Haran–Völklein) | cited in 119495f | ℚ^ab, ℚ^sol: OPEN |

## 2. Logic and effectivity

| # | Problem | Status | Settled by | What is left |
|---|---|---|---|---|
| L1 | n-block prenex fragment of Th(K) | Σ⁰_n-complete, parameter-free | 0450084 | — |
| L2 | Inf-projection; totality; decidability of a family | Π2; Π2; Σ3 | 0450084 | — |
| L3 | φ sound (φ(K) ⊆ ℤ); φ defines ℤ | Π1-complete; Π2-complete | 01f125f | — |
| L4 | choice K ↦ φ_K of a definition of ℤ | ≤ ∅″; ≤ ∅′ under computable witness bounds; computable ⇔ computable Pheidas predicates along one tower | 01f125f, 56ef67a (supersedes the title of ab87ca2) | computable choice: OPEN (parity-class P with ℤ ⊆ P(ℚ) is a genus-one rank question) |
| L5 | one equation independent of T over every subring of K | yes, one P_T per (K, T); ν(ℚ) ≤ 27 (22 selector) | 5e33728, 9134864 | ν(ℚ) < 27 unconditionally |
| L6 | independence over all rank-stable totally real rings at once | yes | 159ecaa | all number fields at once: OPEN |
| L7 | NP = D over K | ⇔ short-witness Diophantine ℤ; NP = D over K ⇒ over ℚ | 952653d | short-witness ℤ in ℚ: OPEN |

## 3. Counts

| # | Quantity | Value | Settled by | What is left |
|---|---|---|---|---|
| N1 | n_ℚ (HTP_n(ℚ) many-one complete) | ≤ 27 (22 under selector premises) | Sun; 149b3cf; 9134864 | below 27: OPEN |
| N2 | integrality tests τ(F), n = [F:ℚ] | 2 ≤ τ ≤ 2n − 1; τ = 2 for n = 2 | 5703f27, e14cbcc | bounded? exact for n ≥ 3 |
| N3 | unknowns for ℤ in K | c₀ + c₁(3n − 1)(u_ψ + 1) + c₂ω′(K); Cd under a uniform Pheidas formula + bounded semilocal rings | e14cbcc (was n², 88d1c33; binom(2n,n), 09e8c19) | absolute N: OPEN |
| N4 | largest Pheidas predicate Π_max | Diophantine in every K | 5703f27 | not computable from K by this route |
| N5 | quadratic fields, all subrings at once | 102 real / 115 imaginary (retained external inputs) | 7fb66de, 9134864 | any unconditional explicit count for K ≠ ℚ |

## 4. Varieties

| # | Problem over K | Status | Settled by | What is left |
|---|---|---|---|---|
| V1 | K-points on varieties; on smooth projective varieties (possibly disconnected) | C1; 1-complete | (★); 0450084 | — |
| V2 | K-points / Hasse principle / K-rational curve on one smooth projective geometrically integral variety, ELS instances, dim d | C1 for every d ≥ n_K + 2 (ℚ: 29; 24 under selector) | 4a24236, 0f7a24d | dim ≤ n_K + 1: OPEN |
| V3 | Hasse principle, projective geometrically integral | C1 | aa0b386 | — |
| V4 | Brauer–Manin sufficiency, nice varieties | C1 for d ≥ n_K + 3 (ℚ: 30); BM-insufficient Hasse failures Π1-complete; étale-Br / descent insufficiency Π1-hard | 22427d0 | dim n_K + 2: OPEN |
| V5 | ELS pointless SPGI | Π1-complete; every c.e. obstruction misses infinitely many per dimension | 4a24236, badbd85 | — |
| V6 | rational curve through a given K-point | C1 (projective geometrically integral) | badbd85 | smooth: OPEN |
| V7 | geometrically integral hypersurfaces in ℙ^{2n_K+5} | C1 (ℚ: ℙ^59) | 1ad1935 | smooth hypersurfaces, complete intersections (Poonen iii): OPEN; local confinement provably cannot reach them |
| V8 | index; zero-cycles of degree 1 | ≤ Σ1 | badbd85 | hardness OPEN |
| V9 | weak approximation | ≤ Π2 | badbd85 | hardness OPEN |
| V10 | period of torsors | D iff Ш finite (cond.) | badbd85 | — |
| V11 | curves: genus ≥ 2 rational points; S-integral points on affine curves | computable / D, uniformly in K | db1d49b | — |
| V12 | rational points on curves | ≡_T genus-one layer | db1d49b | genus one: OPEN |
| V13 | least undecidable dimension d(R) | 2 ≤ d(O_{K,S}) < ∞; d(K) < ∞, d(K) = 1 iff genus one undecidable; d(ℚ) ≤ 26 | db1d49b, 9134864 | d(ℚ) = 2? |
| V14 | Mazur's conjecture | false at every real, complex and finite place (dense smooth projective counterexamples); 2 ≤ d_M ≤ n_ℤ(K) + 1 | 805a496, aa0b386 | least dimension; a surface counterexample |
| V15 | surface counterexamples to Mazur | confined to (R), (E°), K3 / Enriques, (K1); excluded for bielliptic and smooth conic bundles over E | de6068c, c5cb91b | the four types |
| V16 | Bombieri–Lang, arithmetic one-map and finite-union forms | FALSE over every K | 9ebee44 | — |
| V17 | Hindry–Silverman union form | holds for every surface except K3 / Enriques without a genus-one pencil over K | c5cb91b | those surfaces; higher dimension |
| V18 | witness varieties of a Diophantine definition of an infinite subset of ℤ | never dominated by ℙ^m × A, A(K) dense; never unirational | de6068c | — |
| V19 | motivic point character μ_pt on K₀(Var_K) | not computable | 0450084 | — |

## 5. Groups

| # | Problem | Status over every K | Settled by | What is left |
|---|---|---|---|---|
| G1 | DP(G(K)) for G with scale dilation (SL₂, GL₂, Aff) | C1 | 511fcbe | — |
| G2 | O_K/K flip (Aff, B₂, G_a^m ⋊ G_m) | DP(G(O_K)) D and DP(G(K)) C1, K = ℚ or imaginary quadratic | 511fcbe | — |
| G3 | DP(U_n(R)), DP(B_n(R)) (n ≥ 3), Heisenberg, R any subring | ≡_m D(R); H1 | 9e1877b, f169b75 | — |
| G4 | rank ≥ 2 Chevalley groups over any subring | H1 | 30d7094 | — |
| G5 | congruence Bianchi Γ(m), m ≥ 5 | existential theory D | 9e1877b | — |
| G6 | full Bianchi SL₂(O_K) | reduces to twisted equations over Γ(m) | 2ceebe6 | OPEN |
| G7 | Sol lattices O ⋊ U | ≡_m exponential-module problem; pure-unit fragment D | 2ceebe6 | OPEN |
| G8 | D^× and SO(q), q anisotropic ternary | existential theory C1 | bcee79d | — |
| G9 | SO(q), dim q = 3 or ≥ 5; O(q), q anisotropic, dim ≥ 3 | existential theory C1 | 30d7094, dd75177 | — |
| G10 | SL₁(D), PSL₁(D), SO(q) dim 4 with square discriminant | existential theory C1 | dd75177 | dim 4 non-square discriminant; DP without inequations; deg D ≥ 3; unitary groups: OPEN |
| G11 | special-point theories (trap fields, CM exponentials) | downstairs rows D; CM-power exponentials 1-complete | 2b76b5c | SU(D, τ) upstairs degree: OPEN |

## 6. Algebras

| # | Problem | Status | Settled by | What is left |
|---|---|---|---|---|
| A1 | equations in a finite-dimensional K-algebra A (associative, Lie, Jordan, …) | D iff A·A = 0, otherwise C1 | 8f89de3 | — |
| A2 | K[G] (every G), U(g), Hopf, Weyl, quantum tori | H1 | 4b1166f | — |
| A3 | Witt ring W(K), K with a real place | existential theory C1 | 4b1166f | totally imaginary K: OPEN |
| A4 | Brauer group Br(K) | existential theory D | 4b1166f | — |

## 7. Manin bilinear programme and complexity

| # | Problem | Status | Settled by | What is left |
|---|---|---|---|---|
| M1 | Manin 7.2, field form, every B ≠ 0 | C1 over every K | 4f875ce | — |
| M2 | Manin 7.2 over O_{K,S}, any S | ≡_m H10(O_{K,S}); over ℤ[1/S], ≡ K_{S°} | 3f03d9f | — |
| M3 | rational-target extension REXT(Y), Y not a rational H-space | H1 for every such Y | 4f875ce | uniform-in-Y compiler needs computable K ↦ φ_K (L4) |
| M4 | HB / PB(B_K), LINE(K); incidence realisability; rank-3 completion MC₃ | C1 | 4f875ce, 0450084 | — |
| M5 | BLIN_r(K) | D for r ≤ 2; HTP_{r−1} ≤ BLIN_r ≤ HTP_r; C1 for r ≥ 11c_K + 12; ℚ: r ≥ 28 (23 selector) | 94924f1, 9134864 | exact threshold |
| M6 | BLIN_3(K) | ≤_T genus-one layer | 94924f1 | OPEN |
| M7 | BLIN₂(ℤ); THUE with form in input; Mordell integral points | NP-complete; NP; NP | db1d49b | — |
| M8 | BLIN₂(O_{K,S}) | D for principal O_{K,S}; D off the infinite unit-orbit branch; in NP off it for fixed (K, S) | 2794ef0, e4c5be3, 83fccbc | unit-orbit branch (two-variable Artin type): OPEN |
| M9 | restricted-multiplication ladder over O_{K,S} | both ends proved for every K, S | 149b3cf | — |

## 8. Consistency check

Checked: no row is both D and H1/C1. Every count that uses 22 is labelled. The corrections are in ConsistencyAuditOfTheNumberFieldHilbertTenthPackagesAndTheUnconditionalRationalCounts (9134864). There, items 1–4 relabel counts, item 6 records the conditional status of computable K ↦ φ_K, and item 7 repairs a citation. The scope differences that look like conflicts (rows V1/V2, G2/G7, M7/M8, F4/F5, F7/F8) are explained in its items 8–12.

## 9. Fifth round

The geometry, group and infinite-field items under study in the fifth round are listed above as OPEN: V2 below n_K + 2, V4 in dimension n_K + 2, V7–V9, G6, G7, G10, G11, A3, F7, F10, F13 (odd or prime degree), V15 and M8. Their resolution, if any, is recorded in the round-five index H10EveryNumberFieldConsequencesRoundFiveIndex, which takes precedence over this table for those rows.
