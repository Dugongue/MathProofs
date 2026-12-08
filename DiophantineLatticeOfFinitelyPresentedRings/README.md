# The Diophantine lattice: Hilbert's tenth problem and Manin's bilinear problem as ideals of a distributive lattice

**Status: informal, not independently audited.** All results are unconditional. The
ingredients (preservation of positive-primitive sentences under products and homomorphisms,
disjunction through idempotents, the Pierce representation) are classical; the lattice
packaging and the degree theorems built on it are, as far as we could find, not stated in this
form in the literature.

> **Correction (2026-12-08).** Theorem 1.2(4), and the words "tensor products give only ⊇ the join ... strictly" in result 1, are wrong. The inclusion is an equality: I_{R ⊗ S} = I_R ∨ I_S for all commutative rings R, S (DiophantineLatticeTransferLaws, `930e733`, Law II). Proof in one line: a map from a finitely presented B to R ⊗ S = colim R₀ ⊗ S₀ factors through some A₁ ⊗ A₂ with A₁, A₂ finitely presented and mapping to R and S. The example Q ⊗ F₂ = 0 is not strict: Z[1/2] ∈ I_Q, F₂ ∈ I_{F₂} and Z[1/2] ⊗ F₂ = 0, so the join already contains the top element 0. The strictness of the fibre-product inclusion, Theorem 1.2(5), is not affected. All corrections are collected in ManinLawsAndAbcCorrectionsLedger.

Throughout, *ring* means commutative ring with `1`, and `H10(R)` is Hilbert's tenth problem
over `R` with **integer coefficients**: the set of finite systems of polynomial equations with
coefficients in `ℤ` that have a solution in `R`. A system `f = (f_1,…,f_s)` in variables `x`
is identified with the finitely presented ring `A_f = ℤ[x]/(f)`; `f` is solvable in `R` iff
`Hom(A_f, R) ≠ ∅`.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **The Diophantine lattice.** Finitely presented `ℤ`-algebras modulo hom-equivalence form a bounded distributive lattice `𝔇` (order `A ≼ A′` iff `Hom(A, A′) ≠ ∅`; join `⊗`, meet `×`; bottom `ℤ`, top `0`). For every ring `R`, `I_R = {A : A ≼ R}` is an ideal of `𝔇` and `H10(R) = I_R` (on presentations). Every ideal of `𝔇` is `I_R` for a countable ring `R`. Products go to intersections, directed colimits to unions, homomorphisms to inclusions; tensor products give only `⊇` the join and fibre products only `⊆` the meet, both strictly (explicit examples). | proved |
| 2 | **Pierce = prime decomposition.** `I_T` is a prime ideal for every connected ring `T ≠ 0`. For every ring `R`, `I_R = ⋂_x I_{R_x}` over the Pierce stalks (all connected). `I_R` is prime iff some Pierce stalk has exactly the theory `I_R`. Hence `Spec 𝔇` = the set of `H10`-theories of connected rings. | proved |
| 3 | **Degree formula.** In any distributive lattice, if `I = P_1 ∩ ⋯ ∩ P_n` with the `P_i` prime and pairwise incomparable, then `I ≡ P_1 ⊕ ⋯ ⊕ P_n` (each `P_i ≤_m I`; `I ≤_ctt ⊕P_i`). Consequently, for every Noetherian ring `R = T_1 × ⋯ × T_n` (connected factors), `H10(R) ≡_T ⊕ H10(T_i)` over the `⊆`-minimal factor theories; the same holds for every ring whose Pierce stalks have finitely many `H10`-theories. | proved |
| 4 | **Exact failure of the join law.** For connected `T_1, T_2`: `H10(T_1 × T_2) ≡_T H10(T_1) ⊕ H10(T_2)` when the two sets are `⊆`-incomparable, and `H10(T_1 × T_2)` equals the smaller set when they are comparable. The decidability profile is therefore **not** a join-semilattice map from `(rings, ×)` to `(Turing degrees, ∨)`: `H10(ℤ × K_X) = H10(ℤ) ≡_T 0′` while `H10(K_X) ≥_T X` for arbitrary `X`. Comparability is the only obstruction. | proved |
| 5 | **Manin's problem for the multiplication map is the whole lattice.** For `B = ` multiplication `R × R → R`, Manin raw systems with integer data compile every system `f` into a raw system `Σ_f` with `A_{Σ_f} ≡ A_f` in `𝔇`, naturally in the base ring. So Theorems 1–4 hold verbatim for Manin's bilinear problem for `B = ·` over every base ring. For any fixed integral `B`, `Raw_B(R) = I_R ∩ 𝔖_B` for a fixed `⊗`-subsemilattice `𝔖_B ⊆ 𝔇`. | proved |
| 6 | **Directed colimits are not degree-continuous.** `ℤ̄ = ⋃ 𝒪_K` (`K` Galois) is a chain of rings with undecidable `H10` whose union has decidable `H10` (Rumely). `H10(ℚ^{ab})` is the union of the chain of primes `I_{ℚ(ζ_n)}`. | proved (uses Koymans–Pagano and Rumely) |
| 7 | **Concurrence remark.** Point-line configurations embed in `𝔇` through their realisation rings; the triple-point slice theorem becomes a finite-sublattice filtration. | reformulation only, no new theorem |

## 1. The lattice `𝔇`

Let `FP` be the class of finitely presented `ℤ`-algebras. For `A, A′ ∈ FP` write `A ≼ A′`
iff there is a ring homomorphism `A → A′`; this is a preorder, and `𝔇 = FP/≡` with
`A ≡ A′` iff `A ≼ A′ ≼ A`.

**Lemma 1.1.** `𝔇` is a bounded distributive lattice with `A ∨ A′ = A ⊗_ℤ A′` and
`A ∧ A′ = A × A′`, bottom `ℤ`, top the zero ring.

*Proof.* `⊗` is the coproduct of commutative rings and `×` the product, so they are the join
and the meet of the preorder; both are again finitely presented (for the product:
`ℤ[x]/(f) × ℤ[y]/(g)` is presented by `ℤ[x,y,e]/(e² − e, e f, (1 − e) g, (1 − e) x, e y)`).
They respect `≡`. `ℤ` is initial, `0` is terminal. Distributivity:
`A ⊗ (A′ × A″) ≅ (A ⊗ A′) × (A ⊗ A″)` because `⊗` commutes with finite products; one
distributive law implies the other. ∎

On presentations, `∧` and `∨` are computable.

For a ring `R` put `I_R = {A ∈ FP : Hom(A, R) ≠ ∅}`. It contains `ℤ`, is closed downwards and
under `⊗` (a pair of maps `A → R`, `A′ → R` is a map `A ⊗ A′ → R`), so it is an ideal; it is
proper iff `R ≠ 0`. On presentations, `I_R = H10(R)`.

**Theorem 1.2 (operations).**
1. `I_{∏ R_j} = ⋂ I_{R_j}` for every family (maps into a product are families of maps).
2. `I_{colim R_j} = ⋃ I_{R_j}` for every directed colimit (a finitely presented ring maps into a
   directed colimit iff it maps into some stage).
3. `R → S` implies `I_R ⊆ I_S`.
4. `I_{R ⊗ S} ⊇ I_R ∨ I_S` (ideal join), strictly in general: `ℚ ⊗ 𝔽_2 = 0`.
5. `I_{R ×_T S} ⊆ I_R ∩ I_S`, strictly in general.

*Proof of the strict example in 5.* `ℤ[√2] → 𝔽_23` by `√2 ↦ 5` and `ℤ[√3] → 𝔽_23` by
`√3 ↦ 7` (`5² ≡ 2`, `7² ≡ 3`). Let `F` be the fibre product and
`σ = ∃x (x² − 2)(x² − 3) = 0`. Both factors satisfy `σ`. A solution in `F` is a pair
`(x_1, x_2)` with `x_1 ∈ ℤ[√2]`, `x_2 ∈ ℤ[√3]` solving the equation in each domain; since
`√3 ∉ ℚ(√2)` and `√2 ∉ ℚ(√3)`, `x_1 = ±√2 ↦ ±5` and `x_2 = ±√3 ↦ ±7`, and
`{5, 18} ∩ {7, 16} = ∅` in `𝔽_23`. So `F ⊭ σ`. ∎

**Theorem 1.3 (every ideal is realised).** For every ideal `J` of `𝔇` the countable ring
`R_J = ⨂_{A ∈ J} A` (directed colimit of finite tensor products over presentations in `J`)
satisfies `I_{R_J} = J`.

*Proof.* `B ∈ I_{R_J}` iff `B` maps into a finite tensor product `A_1 ⊗ ⋯ ⊗ A_k` with
`A_i ∈ J` (finite presentation), iff `B ≼ A_1 ∨ ⋯ ∨ A_k ∈ J`, iff `B ∈ J`. ∎

So the `H10`-profiles of all rings are exactly the ideals of `𝔇`. In particular every Turing
degree occurs (the ideal generated by `{ℤ[x]/(x² − p) : p ∈ Y}` meets
`{ℤ[x]/(x² − q)}` exactly in `Y`, by Kummer theory in multiquadratic fields), recovering the
degree-realisation phenomenon of `AlgebraicFieldsHilbertTenthSpectrum` (`dbed916`).

## 2. Connected rings, primes, Pierce stalks

**Lemma 2.1.** If `T ≠ 0` is connected (only idempotents `0, 1`), `I_T` is a prime ideal.

*Proof.* A map `A × A′ → T` sends the idempotent `(1, 0)` to `0` or `1`, hence factors
through `A′` or `A`. ∎

For a ring `R` let `X(R)` be its Pierce spectrum (the Stone space of the Boolean algebra of
idempotents) and `R_x = R/xR` the stalk at `x`. Pierce (Mem. AMS 70, 1967) showed `R` is the
ring of global sections of a sheaf with these stalks and that every stalk is connected.

**Theorem 2.2 (Pierce law).** `I_R = ⋂_{x ∈ X(R)} I_{R_x}`.

*Proof.* `⊆`: `R → R_x`. `⊇`: let `A = ℤ[t]/(f)` map into every stalk. `R_x` is the directed
colimit of `Re` over idempotents `e` with `x ∈ U_e` (the clopen set of `e`), so the finite
system `f` is solved in some `Re_x`. The clopens `U_{e_x}` cover the compact space `X(R)`;
refine a finite subcover to a partition by orthogonal idempotents `g_1 + ⋯ + g_m = 1`, each
`g_j ≤` some `e_x`. Map the solution in `Re_x` to `Rg_j` and use `R ≅ ∏ Rg_j`. ∎

This is the classical fact that positive-primitive sentences pass to Boolean products and back
(Comer 1975; Burris–Werner, Trans. AMS 248, 1979).

**Theorem 2.3.** `I_R` is prime iff `I_R = I_{R_x}` for some `x ∈ X(R)`. Hence
`Spec 𝔇 = {I_T : T connected, T ≠ 0}`.

*Proof.* If no stalk theory equals `I_R`, choose `a_x ∈ I_{R_x} \ I_R`. The set
`V_a = {y : a ∈ I_{R_y}}` is open (a solution in a stalk lives on a clopen neighbourhood), so
finitely many `V_{a_{x_1}}, …, V_{a_{x_k}}` cover `X(R)`. Then `a = a_{x_1} ∧ ⋯ ∧ a_{x_k}`
lies in every `I_{R_y}` (it lies below some `a_{x_i} ∈ I_{R_y}`), so `a ∈ I_R` by Theorem
2.2, and primality gives some `a_{x_i} ∈ I_R`, a contradiction. Conversely stalks are
connected, so Lemma 2.1 applies. For the last sentence apply this to `R_P` of Theorem 1.3. ∎

Thus the Pierce sheaf of a ring is a **canonical prime decomposition** of its `H10`-ideal.

## 3. The degree formula

**Lemma 3.1 (lattice lemma).** Let `L` be a distributive lattice with computable operations on
codes, `I = P_1 ∩ ⋯ ∩ P_n` with every `P_i` a prime ideal and `P_j ⊄ P_i` for `j ≠ i`. Fix
`c_{ij} ∈ P_j \ P_i` and `b_i = ⋀_{j ≠ i} c_{ij}`. Then for every `a`:
`a ∈ P_i ⟺ a ∧ b_i ∈ I`. Hence `P_1 ⊕ ⋯ ⊕ P_n ≤_m I ≤_ctt P_1 ⊕ ⋯ ⊕ P_n`.

*Proof.* `a ∧ b_i ≤ c_{ij} ∈ P_j` for `j ≠ i`. In `P_i`: `a ∧ b_i ∈ P_i` iff `a ∈ P_i` or
`b_i ∈ P_i`, and `b_i ∉ P_i` since `P_i` is prime and no `c_{ij}` lies in it. ∎

Only primality of `P_i` is used for the reduction to `P_i`.

In ring language, `a ∧ b_i` is the system "there are orthogonal idempotents
`e_0 + e_1 + ⋯ = 1` with `e_0 · f(x) = 0` and `e_j · g_j(y_j) = 0`", where `g_j` presents
`c_{ij}`: in each connected factor exactly one `e` equals `1`, so the system says "`f` holds
or one of the escape sentences holds", factor by factor.

**Theorem 3.2.** Let `R` be a ring whose Pierce stalks have finitely many `H10`-theories
(for example any Noetherian ring, which is a finite product of connected rings). Let
`Q_1, …, Q_m` be the distinct `⊆`-minimal ones. Then
`H10(R) = Q_1 ∩ ⋯ ∩ Q_m ≡_T Q_1 ⊕ ⋯ ⊕ Q_m`, with each `Q_i ≤_m H10(R)`.

*Proof.* Theorem 2.2 and finiteness give `I_R = ⋂ Q_i`; the `Q_i` are primes (Lemma 2.1),
pairwise incomparable by minimality. Apply Lemma 3.1. ∎

**Corollary 3.3.** For such `R`, `H10(R)` is decidable iff every minimal stalk theory is
decidable. A non-minimal stalk can be undecidable while `H10(R)` is decidable (e.g.
`𝔽_p × 𝔽_{p^N}`, see the companion package `PierceStalkTransferForManinBilinearSystems`).

## 4. The join law and where it fails

**Theorem 4.1.** For connected `T_1, T_2 ≠ 0`:
- if `H10(T_1)` and `H10(T_2)` are `⊆`-incomparable, `H10(T_1 × T_2) ≡_T H10(T_1) ⊕ H10(T_2)`
  (indeed `≡_tt`, with `m`-reductions from each side);
- if `H10(T_1) ⊆ H10(T_2)`, then `H10(T_1 × T_2) = H10(T_1)` as sets.

*Proof.* Theorem 3.2 with two stalks, or Theorem 1.2(1) in the comparable case. ∎

**Corollary 4.2 (the profile is not a join-semilattice map).** Let `K_X = ℚ(√p : p ∈ X)`.
Since `ℤ → K_X`, `H10(ℤ × K_X) = H10(ℤ) ≡_T 0′`, while `H10(K_X) ≥_T X`. Choosing `X` with
`X ≰_T 0′` gives `deg H10(ℤ × K_X) < deg H10(ℤ) ∨ deg H10(K_X)`. On the other hand the map
**is** a meet-semilattice homomorphism into `(ideals of 𝔇, ∩)`, and on incomparable connected
pairs it is a join map into degrees. Comparability (in practice: a homomorphism one way) is the
only failure.

## 5. Manin's bilinear problem

For a fixed bilinear `B : ℤ^m × ℤ^n → ℤ^p` and a ring `R`, let `Raw_B(R)` be the set of raw
systems `Σ_{i,k} a^{(q)}_{ik} B(u_i, v_k) = c_q` (integer coefficients, integer target
vectors) solvable with `u_i ∈ R^m`, `v_k ∈ R^n`. A raw system is itself a finite system of
polynomial equations, so it is a presentation `A_Σ ∈ FP`, and `Raw_B(R) = I_R ∩ 𝔖_B` with
`𝔖_B = {A_Σ}`. Conjunction of raw systems with disjoint unknowns is raw, so `𝔖_B` is closed
under `⊗`. In particular `Raw_B(∏ R_j) = ⋂ Raw_B(R_j)` and `Raw_B(colim R_j) = ⋃ Raw_B(R_j)`.

**Theorem 5.1 (multiplication map).** Let `B` be multiplication `ℤ × ℤ → ℤ`. There is a
computable map `f ↦ Σ_f` with `A_{Σ_f} ≡ A_f` in `𝔇`. Hence for **every** ring `R`,
`Raw_·(R) ≡_m H10(R)`, and Theorems 1–4 apply verbatim to Manin's problem for `B = ·`.

*Proof.* This is the frame normalisation of `BilinearDiophantineUndecidability` (`97cab48`,
§1) for `m = n = p = 1`, which works over any ring because the frame is a pair of mutually
inverse units. Write `f` as a gate circuit. Unknowns: a left frame `u_0`, a right frame `v_0`,
and for each gate variable `X` a left unknown `ℓ_X` and a right unknown `r_X`. Equations:

| Constraint | Raw equation |
|---|---|
| frame | `u_0 v_0 = 1` |
| identification | `ℓ_X v_0 − u_0 r_X = 0` |
| `X + Y = Z` | `ℓ_X v_0 + ℓ_Y v_0 − ℓ_Z v_0 = 0` |
| `X · Y = Z` | `ℓ_Y r_X − ℓ_Z v_0 = 0` |
| `X = K` (`K ∈ ℤ`) | `ℓ_X v_0 = K` |

Encoding: `u_0 = v_0 = 1`, `ℓ_X = r_X = X`. Decoding: `X := ℓ_X v_0`. Identification gives
`u_0 r_X = X`, so `r_X = v_0 X`; then `ℓ_Y r_X = (ℓ_Y v_0) X = YX` and the multiplication row
says `YX = Z`. Addition and constants are immediate. Both translations are given by integer
polynomials, uniformly in `R`, so by Yoneda they are ring maps `A_{Σ_f} → A_f` and
`A_f → A_{Σ_f}`. ∎

**Consequences for Manin's problem (`B = ·`, integer data).**
- Over every Noetherian base ring, `Raw_·(R)` is the join of `Raw_·` over the minimal
  connected components (Theorem 3.2); it is decidable iff each minimal component is.
- Over products of connected rings, Manin's problem is a join of the factors exactly when the
  factors are incomparable, and otherwise collapses to the smaller factor (Theorem 4.1).
- Every Turing degree is the degree of `Raw_·(R)` for a countable ring `R` (Theorem 1.3).

For general nonzero integral `B` we only know `Raw_B(R) ≤_m H10(R)` (inclusion `𝔖_B ⊆ 𝔇`)
and, over `ℤ`, the full undecidability of the master theorem. Whether `𝔖_B` is coinitial in
`𝔇` for every nonzero `B` (equivalently, whether the master compiler is natural in the base
ring) is open; see Question 2.

## 6. Directed colimits

**Proposition 6.1.** Directed colimits preserve `H10` as a set (Theorem 1.2(2)) but not its
degree. Let `K` range over Galois number fields. Each `H10(𝒪_K)` is undecidable: Koymans–Pagano
(arXiv 2412.01768, Theorem 1.2) give a Diophantine definition of `ℤ` in `𝒪_K` with
parameters from `𝒪_K`; replacing the parameter tuple `a` by a variable tuple constrained by the
minimal polynomials of its coordinates over `ℚ` and by the polynomial relations among them
produces images `σ(a)` with `σ ∈ Gal(K/ℚ)`, and the formula with `σ(a)` defines `σ(ℤ) = ℤ`,
so the definition becomes parameter-free. (This is the Galois case of the parameter-removal
lemma of `HilbertTenthResidueCores`, `6b99cfd`.) Yet `ℤ̄ = ⋃ 𝒪_K` has decidable `H10`
(Rumely, J. reine angew. Math. 368, 1986; van den Dries, 1988). ∎

Similarly `H10(ℚ^{ab}) = ⋃_n I_{ℚ(ζ_n)}` is the union of an increasing chain of **prime**
ideals; its decidability is exactly the question whether this chain has a computable union.
The lattice formalism does not decide it.

## 7. Remark on the concurrence wall

A point-line configuration `M` has a realisation presentation `A_M` (coordinates of points
and lines, incidence equations, and inverses of the minors that must not vanish), and over a
field `K` it is realisable iff `A_M ∈ I_K`. The triple-point slice theorem of
`TriplePointSlicewiseRealisability` (`15fb9dd`) says, in this language, that for every `k`
the realisation classes with `τ ≤ k`, read modulo infinite fields, depend on finitely many
lattice elements; by Mnëv–Sturmfels universality the union over `k` is coinitial in the
part of `𝔇` seen by fields of characteristic 0. This is a reformulation and gives no new
theorem; we record it to answer the question whether the wall is "a statement about the flat
lattice alone": it is (a simple matroid is determined by its lattice of flats and `τ` counts
the atoms covered by at least three coatoms), but the decidability content sits in the ideal
`I_K`, not in the flat lattice.

## Open questions

1. Is there a ring `R` all of whose Pierce stalks have undecidable `H10` while `H10(R)` is
   decidable? (Theorem 3.2 forces infinitely many stalk theories.)
2. For every nonzero integral `B`, is `𝔖_B` coinitial in `𝔇`, i.e. is every system
   hom-equivalent to a raw `B`-system, naturally in the base ring? True for `B = ·`.
3. Describe the sublattice of `𝔇` generated by `H10`-theories of number fields; is
   `I_{ℚ^{ab}}` computable?
4. Is `Spec 𝔇` with its Stone topology (a spectral space) homeomorphic to a known space of
   existential types, and which of its points are computable?

## Credits

Pierce (1967) for the sheaf representation; Comer (1975) and Burris–Werner (1979) for
positive-primitive sentences in Boolean products; Koymans–Pagano (arXiv 2412.01768) and
Alpöge–Bhargava–Ho–Shnidman for undecidability over rings of integers; Rumely (1986) and
van den Dries (1988) for `ℤ̄`; Manin (arXiv 2007.10632, Conjecture 7.2) for the bilinear
problem; Mnëv and Sturmfels (1987) for universality. Prior packages:
`BilinearDiophantineUndecidability` (`97cab48`), `PortfolioTop30/ManinExtensions.md`
(finite-image dichotomy), `AlgebraicFieldsHilbertTenthSpectrum` (`dbed916`),
`HilbertTenthResidueCores` (`6b99cfd`), `TriplePointSlicewiseRealisability` (`15fb9dd`).
