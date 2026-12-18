# Tensor Rank Charts Are Exactly the Existentially Definable Sets: Every Field, Every Domain, Border and Waring Rank, and the Finite-Field Case

Status: Informal, for review.

## Summary

We test the definability part of the proposed "universality" of tensor charts: that for a family of tensors over a field or ring K whose entries are integer polynomials in parameters θ, the rank charts {θ : rank_K T(θ) ≤ r} are exactly the existentially definable subsets of K^p, while matrix-rank charts are exactly the quantifier-free definable ones. **Verdict: PARTLY PROVED, and the true part is largely classical.** (1) For 3-tensors (and every order ≥ 3), the statement holds over **every field**, with one explicit family per formula that works in all characteristics at once, and over **every integral domain**, Z and every O_K included. This needs no input from Hexagon 2612.03193. Over fields it is the parametric reading of the reductions of Schaefer–Štefankovič (arXiv 1612.04338) and Buss–Frandsen–Shallit together with Ja'Ja's slice lemma. Over domains it is a pinned form of Shitov's theorem (arXiv 1611.01559). We give a self-contained proof over fields, and an exact formula: rank_K T(θ) = n + minrank_K A(θ). (2) For matrices the statement is **false as stated**. Sublevel charts {rank ≤ s} are exactly the Zariski-closed sets defined over the prime ring. It is the *full* chart, the partition of θ-space by the value of the rank, that generates exactly the quantifier-free definable sets. Over a Dedekind domain with nontrivial class group even this fails: the 2×2 rank-one chart over O_K is not quantifier-free definable, even with parameters. (3) For 3-tensors the full chart generates exactly the **Boolean closure of the existential sets**. Over ℚ this is the Boolean hierarchy over Σ⁰₁, strictly inside Δ⁰₂. (4) **Finite fields.** The "Frobenius-stable" description in an earlier package is correct for integer families, and "every subset is definable" is correct with F_q-entries. Over a fixed F_q there is no gap between orders 2 and 3: every chart is quantifier-free. The order-2/order-3 separation over finite fields is a *uniform-in-q* phenomenon: no integer matrix family cuts out the squares of F_q for infinitely many q, and one integer 3-tensor family does so for all q. (5) **Border rank.** Algebraic border-rank charts are exactly the closed sets over the prime ring, again independent of order. The border chart of a family contains the closure of its rank chart and can be strictly larger, so border charts are not "constructible closures". Real and p-adic topological border-rank charts are closed definable sets and realise every set {f ≥ 0} (resp. {f is a square}); whether they realise every closed semialgebraic set is open. (6) **Waring rank.** Symmetric 3-tensor rank charts, equivalently Waring-rank charts of cubic forms with coefficients, are again exactly the existential sets over every field with at least 9 elements (char ≠ 2, 3 for the Waring reading), by Shitov's symmetrisation. Field by field, the existential sets are: constructible (algebraically closed), all definable sets (real closed, ℚ_p, finite), the Aut(K)-invariant c.e. sets (number fields and rings of integers, given that ℤ is Diophantine in every number field), and an unidentified class for ℂ(t), F_q(t) and F_q((t)).

## Results

| # | Result | Status |
|---|--------|--------|
| 1 | Slice lemma: rank T = ℓ + min over V of rank T′, with exact equality and a two-line proof (Ja'Ja') | ALREADY KNOWN (Ja'Ja' 1979; Shitov's Lemma 9); proof included |
| 2 | Every field: for every ∃-formula φ(θ) with no constants there is one family T_φ, entries in {0, ±1, θ₁, …, θ_p}, each θ_j exactly once, with rank_K T_φ(θ) = n + minrank_K A_φ(θ) ∈ [n+2m, n+3m] and = n+2m iff K ⊨ φ(θ), for **every** field K simultaneously | PROVED (parametric form of Schaefer–Štefankovič, Lemmas 3.2 and 3.4; pin added) |
| 3 | Sublevel 3-tensor charts of integer families = ∅-∃-definable sets, over every field; with K-constants allowed = ∃-definable sets with parameters; same for every order ≥ 3 | PROVED (classical in substance) |
| 4 | Every integral domain S (Z, O_K, F_q[t], …): sublevel rank charts over S = Diophantine subsets of S^p | PROVED MODULO Shitov 1611.01559, Thm 2 (pin check written out) |
| 5 | Matrices over a field or a PID: sublevel charts = closed sets over the prime ring; full charts = exactly the qf-definable sets | PROVED |
| 6 | "Matrix-rank charts are exactly the qf-definable sets" for sublevel charts | FALSE (they are all closed) |
| 7 | Over O_K with class number > 1, the chart {rank_{O_K} M ≤ 1} of the generic 2×2 family is ∃-definable but not qf-definable, even with parameters | PROVED (known in substance: Steinitz classes) |
| 8 | Full 3-tensor charts {θ : rank T(θ) ∈ S} = exactly the Boolean combinations of ∃-definable sets, over every field | PROVED |
| 9 | Over ℚ (and every number field): ℕ-traces of sublevel charts = Σ⁰₁; of full charts = ⋃_k (k-c.e. sets), strictly inside Δ⁰₂ | PROVED MODULO Bhargava–Burungale (ℚ) / ℤ Diophantine in every number field |
| 10 | Number fields K and rings O_K: integer-family charts = Aut(K)-invariant c.e. subsets; K-family charts = all c.e. subsets | PROVED MODULO ℤ Diophantine in K (resp. O_K) |
| 11 | Finite fields: over fixed F_q, sublevel matrix charts = sublevel tensor charts = Frobenius-stable subsets; with F_q-entries, every subset | PROVED |
| 12 | Uniform separation: no integer matrix family has full chart equal to the squares of F_q for infinitely many q; one integer 3-tensor family has sublevel chart = squares for every q | PROVED |
| 13 | Uniformly in large finite fields, full 3-tensor charts = all uniformly definable families | PROVED MODULO Ax's theorem (recall) |
| 14 | ℝ, ℚ_p: sublevel 3-tensor charts = all ∅-definable sets; ACF: = constructible over the prime field (= full matrix charts) | PROVED (Tarski, Macintyre, Chevalley) |
| 15 | Algebraic border rank: sublevel charts = closed sets over the prime ring, full charts = qf sets, in every order ≥ 2; border chart ⊇ closure of rank chart, strictly in general | PROVED |
| 16 | Real/p-adic topological border rank: charts are closed definable sets; {f ≥ 0} (ℝ) and {f ∈ K²} (ℚ_p) are charts | PROVED; equality with all closed definable sets CONJECTURE |
| 17 | Symmetric rank / Waring rank of cubics: sublevel charts = ∃-definable sets for |K| ≥ 9 (char ≠ 2, 3 for Waring) | PROVED MODULO Shitov 1611.01559, eq. (3) |
| 18 | ℂ(t), F_q(t), k((t)): the theorem holds; the ∃-class itself is unidentified (H10(ℂ(t)) open; parameter-free H10(F_q(t)) open) | OPEN, recorded |

## 0. Conventions

K is a field or a commutative ring. A **family** is a tensor T(θ) of fixed format whose entries are polynomials in θ = (θ₁, …, θ_p). It is an *integer family* if the coefficients lie in ℤ (read in K through ℤ → K), and a *K-family* if they lie in K. For an integer family, its **sublevel charts** over K are

  R_K(T, r) = {θ ∈ K^p : rank_K T(θ) ≤ r},

and its **full chart** is the map θ ↦ rank_K T(θ). The sets it generates are {θ : rank_K T(θ) ∈ S} for S ⊆ ℕ. Over a ring R, rank_R is the least number of terms u ⊗ v ⊗ w with u, v, w over R. For matrices this is the least number of rank-one integral matrices, which can exceed the determinantal rank.

Definability is in the ring language {0, 1, +, −, ·}. "∅-definable" means without parameters. An integer family gives ∅-definable charts, and a K-family gives charts definable with parameters. A **single-occurrence** family has each θ_j in exactly one entry and all other entries in {0, ±1}.

Over a field, the ∅-∃-definable sets are exactly the sets {θ : ∃y F(θ, y) = 0} for a finite system F over ℤ. Here x ≠ 0 becomes ∃z xz = 1, a conjunction is a concatenated system, and a disjunction is the system of pairwise products. The same holds over every integral domain in which "≠ 0" is Diophantine (ℤ: classical; O_K: Denef–Lipshitz (recall)).

## 1. Fields: rank charts are existential charts, without the Hexagon gadget

### 1.1 The slice lemma

**Lemma 1 (Ja'Ja').** Let T ∈ K^a ⊗ K^b ⊗ K^k have third-factor slices S₁, …, S_k, with S₁, …, S_ℓ linearly independent and of rank one. Then

  rank_K T = ℓ + min { rank_K T′ : T′ has slices S_{ℓ+j} − V_j, V_j ∈ span(S₁, …, S_ℓ) }.

*Proof.* (≤) If T′ = Σ_{t≤R} a_t ⊗ b_t ⊗ w′_t and V_j = Σ_i c_{ji} S_i, then T = Σ_{i≤ℓ} S_i ⊗ (e_i + Σ_j c_{ji} e_{ℓ+j}) + Σ_t a_t ⊗ b_t ⊗ (0, w′_t). This has ℓ + R terms. (≥) Let T = Σ_{t≤R} a_t ⊗ b_t ⊗ w_t, and let W be the R × k matrix with rows w_t, so S_i = Σ_t W_{ti} a_t b_tᵀ. The first ℓ columns of W are independent, because S₁, …, S_ℓ are. Choose a row set I of size ℓ with W_{I,[ℓ]} invertible, and for each j choose c_j ∈ K^ℓ with W_{I,ℓ+j} = W_{I,[ℓ]} c_j. Then S_{ℓ+j} − Σ_i c_{ji} S_i = Σ_{t∉I} (W_{t,ℓ+j} − Σ_i c_{ji} W_{ti}) a_t b_tᵀ. So the corresponding T′ has rank ≤ R − ℓ. ∎

With k = ℓ + 1, the right-hand side is ℓ plus the least matrix rank of S_{ℓ+1} − V over V in the span. Lemma 1 is Lemma 2 of Ja'Ja' (SIAM J. Comput. 1979, recall), restated by Shitov as Lemma 9 and by Schaefer–Štefankovič via Håstad's Lemma 2.2.

### 1.2 The minrank gadget (Schaefer–Štefankovič), with pins

A **quadratic system** is a finite set of equations, each of the form c = a + b, c = ab, c = a, or c = κ, with κ a *constant*. Every integer system F(x) = 0 is equivalent, over every field, to a quadratic system with constants 1. Name every sum and product. Obtain subtraction as c = a + b solved for a, zero from z = z + z, and integers from 1 by doubling and adding. We also impose the conditions of Schaefer–Štefankovič:

- A1: no variable occurs twice in one equation;
- A2: two equations share at most one variable;
- A3: if c = ab is an equation, then b occurs exactly twice, the other time as the left side of a copy equation b = z.

All three are reached by inserting copy equations v′ = v, and none of these steps depends on the field.

**Pins.** Let φ(θ) = ∃y ⋀ F_i(θ, y) = 0. Treat θ₁, …, θ_p as variables, take the quadratic system, and add one pin equation c_j = θ_j for each j, where c_j is a fresh copy of θ_j and the right-hand side θ_j is a *constant*. Call the result S_θ, with m equations. Then for every field K and θ ∈ K^p, S_θ is solvable over K iff K ⊨ φ(θ).

**The matrix.** Build a 3m × 3m matrix A whose ℓ-th diagonal 3 × 3 block is

- c = a + b: [[1, 0, a], [0, 1, b], [1, 1, c]], with determinant c − a − b;
- c = ab: [[1, 0, c], [0, 1, a], [−1, b, 0]], with determinant c − ab;
- c = a: the first block with b := 0; c = κ: the first block with b := 0 and a := κ, where κ ∈ {1, θ_j}, with determinant c − κ.

For each variable u, let R_u and C_u be the row and column lists of its occurrences inside the blocks. By A1 these have equal length. For j ≠ k put the entry u − u_j at (R_u[j], C_u[k]), with u_j a new variable. Then:

(O1) the coefficient matrix A_u of u is the all-ones matrix on R_u × C_u, of rank one; A_{u_j} is −1 on (R_u[j], C_u[k]), k ≠ j, also of rank one. Each A_u has a diagonal-block entry that no other coefficient matrix touches. So the coefficient matrices of the n variables are linearly independent.

(O2) Every variable has all its occurrences in third columns, except the b of a product block. That b sits in a third row, and by A3 its only other occurrence is as the left side of a copy block, also in a third row. So every off-block entry lies in a third row or a third column. Deleting all third rows and columns leaves I_{2m}.

(O3) The constant part A₁ has entries in {0, ±1, θ₁, …, θ_p}, and θ_j occurs exactly once, in the pin block.

**Lemma 2.** For every field K and θ ∈ K^p: minrank_K A(θ) := min_{ξ∈K^n} rank A(θ, ξ) lies in [2m, 3m], and equals 2m iff S_θ is solvable over K.

*Proof.* By (O2), minrank ≥ 2m. If σ solves S_θ, put ξ(u) = ξ(u_j) = σ(u). All off-block entries vanish, and every block has an I₂ minor and determinant 0, so it has rank 2. Conversely let rank A(θ, ξ) ≤ 2m. Fix ℓ and let Â be the principal submatrix on the non-third indices together with the index 3ℓ. Then Â = [[I_{2m}, β], [γᵀ, δ]] and det Â = δ − γᵀβ. The terms of γᵀβ from block ℓ give exactly det B^ℓ, the determinant of the ℓ-th block. The terms from a block i ≠ ℓ are A_{3ℓ,3i−2}A_{3i−2,3ℓ} + A_{3ℓ,3i−1}A_{3i−1,3ℓ}. The first product is 0 identically, because first block columns carry no variable. For the second product to be nonzero, block i must be a product block whose b occurs in row 3ℓ, and the variable in row 2 of block i (its a) must occur in column 3 of block ℓ. Then equations i and ℓ share the two distinct variables a and b, which A2 forbids. So det Â = det B^ℓ as polynomials. Since Â is (2m+1) × (2m+1) inside a matrix of rank ≤ 2m, we get det B^ℓ(θ, ξ) = 0. B^ℓ involves only the original variables, so ξ restricted to them satisfies equation ℓ, for every ℓ. ∎

**Theorem 3 (every field, one family).** Let T_φ(θ) be the 3m × 3m × (n+1) tensor whose slices are the n coefficient matrices A_x and the constant part A₁(θ). Then for **every** field K and every θ ∈ K^p,

  rank_K T_φ(θ) = n + minrank_K A(θ) ∈ [n + 2m, n + 3m], and rank_K T_φ(θ) = n + 2m ⟺ K ⊨ φ(θ).

T_φ is single-occurrence, with entries in {0, ±1, θ₁, …, θ_p}, and is computed in polynomial time from φ.

*Proof.* Apply Lemma 1 with ℓ = n (O1) and the single extra slice A₁(θ). The span of the A_x is {Σ ξ_x A_x}, so the minimum is minrank_K A(θ). Then apply Lemma 2. ∎

**Corollary 4 (sublevel charts, every field).** For every field K, the sublevel 3-tensor charts of integer families are exactly the ∅-∃-definable subsets of K^p. With K-entries allowed (κ ∈ K in pin blocks), they are exactly the ∃-definable sets with parameters. The same holds in every order d ≥ 3, by padding with ⊗ e₁, and with single-occurrence families.

*Proof.* (⊆) rank_K T(θ) ≤ r ⟺ ∃(u_t, v_t, w_t) Σ_{t≤r} u_t ⊗ v_t ⊗ w_t = T(θ), an integer system. (⊇) Theorem 3 with r = n + 2m. ∎

**What this replaces.** The earlier package RankChartsAreDiophantineChartsAndTheArrayRankOfPhaseDiagrams (Thm 1.3) proved the same correspondence modulo D. Ganz's four-entries-per-slice gadget (Hexagon 2612.03193). That gadget has two extra properties: at most four nonzero entries per slice, and constant border rank with a rank gap of at most one. Neither is needed for the definability statement, which therefore holds independently of Hexagon 2612.03193. Theorem 3 gives the rank exactly, but its gap can be as large as m.

## 2. Matrices: closed sets, and the full chart

**Theorem 5.** Let K be a field or a principal ideal domain. (a) The sublevel charts {θ : rank M(θ) ≤ s} of integer matrix families are exactly the sets Z(F)(K) = {θ : F₁(θ) = … = F_k(θ) = 0}, F_i ∈ ℤ[θ]. (b) The sets {θ : rank M(θ) ∈ S} are exactly the quantifier-free ∅-definable subsets of K^p.

*Proof.* Over a PID, the rank of a matrix in the tensor sense equals its determinantal rank, by the Smith normal form. So in both cases rank ≤ s iff all (s+1)-minors vanish, which gives (a, ⊆) and (b, ⊆). For (a, ⊇) we use the branching-program matrix of the earlier package (Thm 1.1). For F ∈ ℤ[θ] there is an affine-linear N_F(θ) of size n with det N_F = ±F, containing a unitriangular (n−1)-minor. Its rank is n − 1 if F(θ) = 0 and n otherwise. Over a PID the rank-(n−1) case factors through the unimodular minor, so the tensor rank is also n − 1. Take M = diag(N_{F₁}, …, N_{F_k}). (b, ⊇) A qf-∅-definable set is a Boolean combination β of sets Z(F_j), j = 1, …, k. Put M = ⊕_j N_{F_j} ⊗ I_{2^j}. Then rank M(θ) = Σ_j 2^j (n_j − 1) + Σ_j 2^j b_j(θ) with b_j = [F_j(θ) ≠ 0]. The bits b_j can be read off rank M(θ), so β = {θ : rank M(θ) ∈ S_β}. ∎

So "matrix charts are the quantifier-free sets" is correct for full charts and **false for sublevel charts**: over an infinite field, {θ : θ ≠ 0} is never {rank M(θ) ≤ s}. Over every field it is the sublevel chart of a 3-tensor family (Corollary 4; ∃z θz = 1).

**Theorem 6 (Dedekind domains with a class group).** Let O_K be a ring of integers with class number > 1, and M(θ) = [[θ₁, θ₂], [θ₃, θ₄]]. Then X = {θ ∈ O_K⁴ : rank_{O_K} M(θ) ≤ 1} is ∃-definable, but it is not a Boolean combination of Zariski-closed sets, even with parameters from K.

*Proof.* Let V = {θ₁θ₄ = θ₂θ₃}, an irreducible 3-fold, so X ⊆ V(O_K). X contains the image of O_K² × O_K² under (x, y) ↦ x yᵀ, which is Zariski dense in V. Choose a nonprincipal ideal 𝔞 = (α₁, α₂), and write 𝔞^{-1} = (γ₁, γ₂). For g, h ∈ SL₂(O_K), put w = (α₁, α₂)g and z = (γ₁, γ₂)h. Their entries still generate 𝔞 and 𝔞^{-1}, and M = w zᵀ has entries in 𝔞𝔞^{-1} = O_K. Suppose M = x yᵀ with x, y integral. Then x = λw and y = λ^{-1}z with λ ∈ K^×. Integrality of x gives λ ∈ 𝔞^{-1}, and integrality of y gives 𝔞^{-1} ⊆ λO_K. So 𝔞^{-1} = (λ), a contradiction. Hence Y = {w zᵀ} ⊆ V(O_K) \ X. SL₂(O_K) ⊇ SL₂(ℤ) is Zariski dense in SL₂, and the SL₂-orbit of a nonzero vector is A² \ 0, so Y is dense in V. If X = C(O_K) ∩ V for a constructible C, then C ∩ V either contains a dense open set U of V, which forces Y ⊆ V \ U, or is contained in a proper closed subset, which bounds X. Both contradict density. ∎

So over O_K, matrix tensor-rank charts already carry an existential quantifier: the Steinitz class of the column module. This is classical in substance. The point here is only that "order 2 = quantifier-free" depends on the base being a PID.

## 3. The full 3-tensor chart: the Boolean closure of ∃

**Theorem 7.** Over every field K, the sets {θ : rank_K T(θ) ∈ S}, for T an integer 3-tensor family and S ⊆ ℕ, are exactly the Boolean combinations of ∅-∃-definable sets. One family serves every field.

*Proof.* (⊆) {rank ∈ S} = ⋃_{s∈S} (R(T, s) \ R(T, s−1)). (⊇) Let D_1, …, D_k be ∃-sets with gadgets A_j (m_j blocks), and put g_j(θ) = minrank A_j(θ) − 2m_j ∈ [0, m_j], with g_j = 0 iff θ ∈ D_j. Choose weights with w_1 = 1 and w_{j+1} > Σ_{i≤j} w_i m_i. Let A be block-diagonal with w_j copies of A_j, each copy on its own variables, and θ entered in every copy. A is again a gadget in the sense of (O1), so Lemma 1 applies. The minimisation separates over disjoint variable sets, and the rank of a block-diagonal matrix is additive. Hence rank_K T_A(θ) = c + Σ_j w_j g_j(θ). The weights make (g_j) ↦ Σ w_j g_j injective on Π [0, m_j], so every Boolean combination β(D_1, …, D_k) equals {θ : rank T_A(θ) ∈ S_β}. ∎

This uses the exact formula of Theorem 3. For general tensors, direct sums do not add rank (Shitov's counterexample to Strassen's additivity conjecture, recall). Here additivity is forced because all the gadgets share a single constant slice.

**Corollary 8 (ℚ and number fields).** Given that ℤ is Diophantine in K (Bhargava–Burungale 2611.16130 for ℚ; Alpöge et al. and Bhargava–Burungale 2612.08971 for every number field), the traces on ℕ^p of sublevel charts are exactly the Σ⁰₁ sets, and those of full charts are exactly the finite Boolean combinations of Σ⁰₁ sets, i.e. the k-c.e. sets for some k. This class is strictly smaller than Δ⁰₂. So full first-order definability over ℚ (all arithmetical sets) is far out of reach of rank charts. The definability universality of tensors is existential, not first-order.

## 4. Field by field

By Corollary 4, the class 𝒞(K) of sublevel 3-tensor charts of integer families is the class of ∅-∃-definable sets. Identifying that class:

| K | 𝒞(K) (integer families) | Full 3-tensor charts | Full matrix charts | Membership |
|---|---|---|---|---|
| algebraically closed | constructible over the prime field (Chevalley) | same | same | decidable |
| real closed | all ∅-definable = semialgebraic over ℚ (Tarski; x ≥ 0 ⟺ ∃y x = y²) | same | Boolean combinations of zero sets (no {θ > 0}) | decidable |
| finite F_q | all Frobenius-stable subsets | same | same | finite |
| ℚ_p | all ∅-definable sets (Macintyre's QE; P_n(x) is ∃, and ¬P_n is ∃ via integer coset representatives) | same | Boolean combinations of zero sets | decidable (Ax–Kochen–Ershov) |
| finite K/ℚ_p | all definable sets, with parameters (Prestel–Roquette QE, recall) | same | — | decidable |
| ℚ, number fields | Aut(K)-invariant c.e. subsets of K^p (Thm 10) | Boolean combinations of c.e. sets | qf sets | Σ⁰₁-complete |
| ℂ((t)) | ∅-∃ sets | Boolean closure | qf | decidable (AKE) |
| F_q((t)) | ∅-∃ sets | Boolean closure | qf | decidable without t (Anscombe–Fehm, recall); with t open (decidable under resolution, Denef–Schoutens, recall) |
| ℚ((t)) with t | ∃ sets with t | — | — | Σ⁰₁-complete (valuation ring ∃-definable with t; ℤ Diophantine in ℚ) |
| ℂ(t) | ∅-∃ sets, class unidentified | — | qf | OPEN (H10(ℂ(t)) open) |
| F_q(t) | ∅-∃ sets, class unidentified | — | qf | parameter-free: OPEN; with t (F_q[t]-families): undecidable (Pheidas, Videla, recall) |

On ℚ_p: Macintyre's theorem gives quantifier elimination in L_ring ∪ {P_n}. P_n(x) ⟺ ∃y x = yⁿ. ¬P_n(x) ⟺ ⋁_λ ∃y (y ≠ 0 ∧ x = λyⁿ), where λ runs over integer representatives of the non-trivial cosets of (ℚ_p^×)ⁿ, which exist because those cosets are open. So every ∅-definable set is ∅-∃-definable.

**Theorem 10 (number fields and rings of integers).** Let K be a number field, R ∈ {K, O_K}, and assume ℤ is Diophantine in R (Alpöge et al. with Bhargava–Burungale 2612.08971 for K; Koymans–Pagano for O_K, recall). Then the sublevel rank charts over R of integer families are exactly the Aut(K)-invariant c.e. subsets of R^p, and those of R-families are exactly all c.e. subsets.

*Proof.* Charts are Diophantine (Corollary 4 for K; Theorem 11 for O_K). Diophantine sets are c.e., and ∅-Diophantine sets are Aut(K)-invariant. Conversely, write K = ℚ(ω) with ω ∈ O_K, minimal polynomial g ∈ ℤ[x] of degree d. Code x ∈ K by (a, b) ∈ ℤ^d × (ℤ \ 0) with bx = Σ a_i ω^i. A c.e. set A has a c.e. set Ã of codes, which is Diophantine over ℤ (MRDP), hence over R with the parameter ω. Call the resulting set D_ω. For σ ∈ Aut(K), D_{σω} = σ(D_ω) = σ(A). If A is invariant, A = ⋃_{g(ω′)=0, ω′∈K} D_{ω′} = {x : ∃ω′ (g(ω′) = 0 ∧ x ∈ D_{ω′})}, which is ∅-Diophantine, because the roots of g in K are exactly the σ(ω). The same trick makes the definition of ℤ parameter-free. Over O_K, b ≠ 0 is Diophantine through the norm. ∎

## 5. Finite fields: the reconciliation and where the separation lives

**Proposition 9 (one field).** Over F_q: (i) every Frobenius-stable subset of F_q^p is Z(F)(F_q) for some integer system F; (ii) hence sublevel matrix charts, sublevel tensor charts and all charts of integer families coincide with the Frobenius-stable sets; (iii) with F_q-entries, every subset of F_q^p is a sublevel matrix chart.

*Proof.* (i) The vanishing ideal I ⊆ F_q[θ] of a Frobenius-stable finite set is stable under the coefficientwise Frobenius, so it is generated by I ∩ F_p[θ]. Lift these generators to ℤ[θ]. (ii) Apply Theorem 5(a) and Corollary 4. A chart of an integer family is ∅-definable, and Aut(F_q) is generated by Frobenius. (iii) Take the vanishing ideal over F_q itself. ∎

So the earlier package was right in both readings: "Frobenius-stable" for integer families, "every subset" for F_q-families. The order-2/order-3 distinction is invisible in any single finite field.

**Theorem 12 (uniform separation).** (a) There is no integer matrix family M(θ) (one parameter) and S ⊆ ℕ with {θ ∈ F_q : rank M(θ) ∈ S} = (F_q)² for infinitely many odd q. (b) One integer 3-tensor family T(θ) has {θ ∈ F_q : rank T(θ) ≤ r} = (F_q)² for every q, and indeed for every field.

*Proof.* (b) Corollary 4 with φ(θ) = ∃y θ = y². (a) The set is a Boolean combination of the zero sets in F_q of the N minors of M, of degree ≤ D. For q > D, the zero set of a minor that is nonzero mod p has ≤ D points, so the set has ≤ ND or ≥ q − ND elements. (F_q)² has (q+1)/2 elements, which is impossible for large q. ∎

**Corollary 13.** Uniformly over all sufficiently large finite fields (equivalently, over pseudofinite fields), full 3-tensor charts give all uniformly definable families of sets. Every formula is equivalent there to a Boolean combination of formulas ∃y f(θ, y) = 0 (Ax 1968, recall), and these are ∃. Full matrix charts give only the uniformly quantifier-free families. *Status:* PROVED MODULO Ax.

So over finite fields the separation between orders 2 and 3 exists, but only as a statement about families of fields. That is the correct reading of the slogan "matrices = qf, tensors = ∃" over F_q.

## 6. Rings: Z, O_K and every integral domain

Theorem 3 does not transfer verbatim to a domain S. A solution in S gives an S-decomposition, since every block at a solution splits integrally: in the sum block the third row is r₁ + r₂, and in the product block it is −r₁ + b·r₂. But Lemma 1 solves for the coefficients ξ over Frac(S). So over S the gadget chart lies between D(S) and D(Frac S) ∩ S^p. For an exact statement we use Shitov.

**Theorem 11 (every integral domain).** Let S be an integral domain and R its prime ring (ℤ or F_p). For every system F(θ, y) over ℤ, there are an R-tensor family T(θ) (entries in R ∪ {θ_j}, each θ_j once) and r such that for every θ ∈ S^p: rank_S T(θ) ≤ r ⟺ ∃y ∈ S^q F(θ, y) = 0. Hence sublevel rank charts over S are exactly the Diophantine subsets of S^p. For S = ℤ these are all c.e. sets (MRDP); for S = O_K, see Theorem 10.

*Proof (pinned Shitov).* Shitov (1611.01559, §4) builds from F(x) an incomplete matrix B with rows and columns indexed by a set H ⊂ R[x]³ that contains e₃ = (0,0,1) and (1, 0, x_j) for each variable. Rank-3 completions of B over S correspond to solutions over S (Lemma 11 and Corollary 12). In particular, after normalising the identity E-block, every rank-3 completion PᵀL has entry y_j at position (e₃, (1, 0, x_j)), where y is the solution read off L. That entry is a ∗ of B, since x_j is not constant. Let B_θ be B with this ∗ replaced by θ_j, for each parameter coordinate x_j = θ_j. Completions of B_θ are the completions of B with y_j = θ_j. So B_θ has a rank-3 completion iff F(θ, y) = 0 is solvable. Shitov's tensor T(B_θ) has the ∗-free part of B_θ (now containing θ_j once) as zeroth slice and one matrix unit for each remaining ∗. The proof that rank_S T(B) = ℓ + 3 iff B has a rank-3 completion uses Derksen's field identity (Lemma 14), the explicit decomposition (Lemma 15), and Lemma 13 inside Lemma 16. Each of these uses only two facts: the E-block of B is the identity, and Lemma 11 holds for completions. Both survive the passage from B to B_θ. Completions of B_θ are completions of B, and "agreeing off the ∗'s of B_θ" implies "agreeing off the ∗'s of B". The format does not depend on θ. ∎

*Status:* PROVED MODULO Shitov's Theorem 2 (Lemmas 11, 13–16). The pin check above is the only new step. When R = F_p the construction depends only on p.

## 7. Border rank

Let brank denote border rank over K̄, i.e. membership in the secant variety σ_r. For infinite K this equals the Zariski closure of {rank_K ≤ r} in the K-points, because K^N is dense and the parametrisation is defined over the prime field.

**Theorem 14.** Over every field, in every order d ≥ 2: (a) the sublevel border-rank charts of integer families are exactly the closed sets Z(F)(K); (b) full border-rank charts are exactly the qf-∅-definable sets; (c) for every family, {brank T(θ) ≤ r} ⊇ the Zariski closure of {rank_K T(θ) ≤ r}, and the inclusion can be strict.

*Proof.* (a, ⊆) Pull back σ_r, which is defined over the prime field. (a, b, ⊇) brank(M ⊗ e₁ ⊗ … ⊗ e₁) = rank M, so Theorem 5 applies. (c) The border chart is closed and contains the rank chart. The constant family W = e₂e₁e₁ + e₁e₂e₁ + e₁e₁e₂ has rank 3 and border rank 2 over every field, so with r = 2 the rank chart is ∅ and the border chart is everything. A non-constant example: T(θ) = W + θ e₂e₂e₂ has slices [[0,1],[1,0]] and [[1,0],[0,θ]], with hyperdeterminant 4θ. Over ℝ its rank chart at r = 2 is {θ > 0}, while its border chart over ℂ is ℝ. ∎

So border charts are not "constructible closures" of rank charts. They are a separate, quantifier-free invariant, and the gap between rank and border rank is exactly where the existential quantifier lives. This sharpens the earlier observation that border-rank charts stay algebraic in every order.

**Topological border rank.** Over ℝ, let brank_ℝ T ≤ r mean that T is a Euclidean limit of real rank-≤ r tensors. Charts are then preimages of closed semialgebraic sets, hence closed semialgebraic over ℚ. For 2×2×2 tensors, brank_ℝ ≤ 2 ⟺ Δ ≥ 0. Indeed {Δ < 0} is open and consists of rank-3 tensors, while every tensor with Δ ≥ 0 has real rank ≤ 2 or lies in the orbit of W, which is a limit of rank-2 tensors (de Silva–Lim 2008, recall). The family with slices I and [[0, 1], [f(θ), 0]] has Δ = 4f(θ). So {f ≥ 0} is a real border chart for every f ∈ ℤ[θ]. Over ℚ_p, the same family gives {f(θ) is a square in ℚ_p}, which is closed. *Conjecture:* real border-rank charts are exactly the closed semialgebraic sets over ℚ. The obstacle is that border rank is not additive under direct sums, so intersections and unions of such sets are not automatic.

## 8. Symmetric and Waring rank

Shitov (1611.01559, §6) constructs from T ∈ K^{n×n×n} a symmetric tensor 𝒯(S(T)), linear in T with all other entries 0 or 1, such that srank_K 𝒯(S(T)) = rank_K T + 4.5(n² + n) whenever |K| ≥ 9 (his equation (3)). Composing with Theorem 3 (or 11):

**Theorem 15.** For every field with |K| ≥ 9, the sublevel symmetric-rank charts of integer families of symmetric 3-tensors are exactly the ∅-∃-definable sets. In characteristic ≠ 2, 3 these are the Waring-rank charts (with coefficients, f = Σ λ_t ℓ_t³) of integer families of cubic forms. For symmetric matrices in characteristic ≠ 2, symmetric rank equals rank. The block family [[0, N], [Nᵀ, 0]] has rank 2·rank N, so symmetric order-2 charts are again the closed sets (sublevel) and the qf sets (full). *Status:* PROVED MODULO Shitov eq. (3). Symmetric 3-tensor charts over F_q, q < 9: OPEN, though every chart there is Frobenius-stable.

## 9. What is already known and what is new

**Already known, in substance or exactly.**
- Tensor rank over a field F is polynomial-time equivalent to ETh(F): Schaefer–Štefankovič, arXiv 1612.04338, Thm 1.1. Over every integral domain: Shitov, arXiv 1611.01559, Thm 2. Over finite fields NP-completeness is Håstad's. Minrank universality goes back to Buss–Frandsen–Shallit (1999), and the completion-to-rank step to Derksen. Schaefer–Štefankovič also prove an algebraic universality (stable equivalence) statement, Cor. 3.6–3.7, in the line of Mnëv's universality theorem. Corollary 4 and Theorem 11 are the parametric readings of these reductions. The only things added are the pin (parameters as constants of the system, single occurrence in the constant slice) and the observation that the Schaefer–Štefankovič tensor is literally the same for every field.
- The slice lemma (Ja'Ja'), the Smith/Steinitz facts behind Theorems 5 and 6, and the field-by-field identification of the ∃-sets (Chevalley, Tarski, Macintyre, MRDP, Ax) are classical.
- The one-parameter, fixed-format form over ℚ, ℤ and O_K, and the Waring form, appear in the companion package FixedFormatRationalTensorRankIsUndecidable. The configuration analogue ("one K-independent reduction to Th_∃⁰(K) for every field") is in RelativeConcurrenceWallEveryField.

**New here, as far as we can tell (small, all PROVED).**
1. The exact identity rank_K T_φ(θ) = n + minrank_K A_φ(θ), uniform over all fields and all characteristics, and the resulting independence of the definability theorem from Hexagon 2612.03193.
2. Theorem 7: full 3-tensor charts are exactly the Boolean closure of ∃. Over ℚ this means the k-c.e. sets and nothing in Δ⁰₂ beyond them.
3. The precise matrix statement (Theorem 5): sublevel charts = closed, full charts = qf. With it, the refutation of "matrix charts = qf" for sublevel charts, and its failure over O_K with class number > 1 (Theorem 6).
4. The finite-field reconciliation, and the fact that the order-2/order-3 separation over finite fields is uniform-in-q only (Theorem 12, Corollary 13).
5. Theorem 10: integer-family charts over number fields and rings of integers are exactly the Aut(K)-invariant c.e. sets.
6. Border charts are not closures of rank charts (Theorem 14(c)), and real/p-adic topological border charts realise every {f ≥ 0} / {f ∈ K²}.

**Assessment of the definability part of the conjecture.** "Tensors are a complete language for existential definability over K" is true for every field and every integral domain, and it is essentially a known theorem in parametric dress. It does not single out tensors: rank-3 matrix completion (Shitov, Thm 7), minrank (Buss–Frandsen–Shallit), point–line configurations of degree ≤ 4 and Diophantine equations themselves have the same property. The part of the slogan that is specific to orders 2 versus 3, namely "matrices = qf, tensors = ∃", is correct only for full charts, only over fields and PIDs, and only uniformly in finite fields.

## 10. Open questions

1. Do real (resp. p-adic) topological border-rank charts realise every closed semialgebraic (resp. closed definable) set? Equivalently, is there a direct-sum gadget on which real border rank is additive?
2. Is every pair (D, Z) with D ∃-definable, Z closed and cl(D) ⊆ Z realised as (rank chart, border chart) of one family over ℂ?
3. Identify the ∅-∃-definable sets of ℂ(t) and F_q(t) (the parameter-free H10 problems). For F_q(t) with t: is every c.e. Aut-invariant set Diophantine? This is open while F_q[t] is not known to be Diophantine in F_q(t) (recall).
4. Symmetric 3-tensor charts over F_q for q ∈ {4, 5, 7, 8}. Shitov's identity needs |K| ≥ 9.
5. Can single occurrence be combined with Theorem 7 (each θ_j once while realising Boolean combinations)? Our weighted construction enters θ_j w_j times.

## Credits

- M. Schaefer and D. Štefankovič, *The Complexity of Tensor Rank*, arXiv 1612.04338 (Thm 1.1, Lemmas 2.3–2.4, 3.2, 3.4, Cor. 3.6–3.7): the minrank gadget used in Section 1.
- Y. Shitov, *How hard is the tensor rank?*, arXiv 1611.01559 (Thm 2, Lemmas 9, 11, 13–16, Thm 7, eq. (3)): domains, completion, symmetric rank.
- J. Ja'Ja' (slice lemma); J. Håstad (NP-hardness, the rank-one slice lemmas); J. F. Buss, G. S. Frandsen and J. O. Shallit (minrank); H. Derksen (completion to tensor rank); N. Mnëv (universality); M. Bläser (the open problem on rational tensor rank).
- C. Chevalley; A. Tarski and A. Seidenberg; A. Macintyre; A. Prestel and P. Roquette; J. Ax; J. Ax, S. Kochen and Yu. Ershov; S. Anscombe and A. Fehm; J. Denef and H. Schoutens; J. Denef and L. Lipshitz; T. Pheidas; C. Videla; V. de Silva and L.-H. Lim; E. Steinitz.
- Matiyasevich–Robinson–Davis–Putnam; B. Bhargava and A. Burungale, arXiv 2611.16130 and 2612.08971; L. Alpöge et al.; P. Koymans and C. Pagano.
- D. Ganz, *Changing the Domain of a Mathematical Problem*, Hexagon 2612.03193: the earlier, gadget-based proof of the correspondence, with bounded slice sparsity and constant border rank.
- Companion packages: RankChartsAreDiophantineChartsAndTheArrayRankOfPhaseDiagrams, RankFourCubicTensorsAndMordellWeilGroups, FixedFormatRationalTensorRankIsUndecidable, TensorRankOverFunctionFieldsOfPositiveCharacteristic, RelativeConcurrenceWallEveryField, BorderRankOverQIsARationalPointProblemOnAProperModel.
