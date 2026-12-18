# Rank Charts Are Diophantine Charts: the Universal-Section Form of the Phase-Chart/Tensor Identity, the Array Rank of Phase Diagrams, and the First Arithmetic Cell of Tensor Rank

Status: Informal, for review.

## Summary

We test, in its "universal section" form, the proposal that the phase chart of a problem family (an array of complexity or decidability classes indexed by parameters) and the tensor that carries the problem are one object. **(1) An order law.** Over every field K, the charts θ ↦ [rank T(θ) ≤ r] cut out by affine-linear families of *matrices* are exactly the algebraic subsets of K^p defined over ℤ. For *3-tensors* they are exactly the ℤ-Diophantine subsets, even when every entry is 0, 1 or a single parameter, each parameter occurs once, every slice has at most four nonzero entries, and the border rank is constant. Going from order 2 to order 3 adds exactly one existential quantifier block, carried entirely by the one-bit gap between rank and border rank. Orders ≥ 4 add nothing, and border-rank charts stay algebraic in every order. With single occurrence, order 2 cannot even cut out {0, 1}, while order 3 cuts out every Diophantine set. **(2) Universality, and why it is weak.** One fixed-format tensor with two parameter entries has, over ℚ and over every number field, a rank chart whose lines are all the c.e. sets. So every Σ⁰₁ phase chart is literally a pulled-back section of a tensor rank stratification. But the same holds for any Diophantine-universal family, and every coarse tensor invariant (format class, slice sparsity, border rank, gap) is constant on the image of the compiler. The thesis in this form is true but it does not single out tensors, and boundaries of source charts cannot be read off tensor-native strata. **(3) The converse: what the geometry forces.** A rank chart over K carries exactly the geometry of ∃-definable sets of K: constructible over algebraically closed fields, semialgebraic over real closed fields, Frobenius-stable sets over finite fields, and arbitrary c.e. sets over ℚ. Tameness of phase charts is a property of the field, not of tensors. **(4) The array rank of a phase chart.** For a monotone two-valued chart on a product of chains, the Boolean CP rank equals the number of minimal hard cores. For chain-valued charts it is the Dilworth width of a "core poset", which can exceed every level count. The rank is additive under direct sums of families (unlike tensor rank) and multiplicative under meets. Over a field it agrees with the Boolean rank for two parameters and can be smaller for three. Charts realise every rank independently of the carrier tensor. **(5) Concrete charts.** The incidence-geometry chart of point-degree and line size has exactly 1, 2 or 3 mechanisms, with an exact criterion for each in terms of the open cells (3,3), (3,4) and (4,4). The H10 chart by degree and unknowns has one mechanism if and only if there is no degree/unknowns trade-off. **(6) The rank axis over ℚ.** "Rank ≤ 3" is decidable over ℚ and every field with a root-finding algorithm. This settles a cell recorded as open in FixedFormatRationalTensorRankIsUndecidable. At rank 4 arithmetic enters: a 3×3×3 tensor of rank ≤ 4 over K forces a K-point on its determinantal cubic and a K-rational 2-torsion point on the Jacobian. Strassen's hypersurface σ₄ is the locus of 2-torsion determinantal representations. Over ℚ₅ there is a tensor of border rank ≤ 4 and rank ≥ 5, forced by a pointless genus-one curve.

## Results

| # | Result | Status |
|---|--------|--------|
| 1.1 | Order 2: matrix-rank charts of affine-linear ℤ-families over any field K = all ℤ-algebraic subsets of K^p | PROVED |
| 1.2 | With single-occurrence parameters, order-2 charts are cut out by multi-affine polynomials; in one parameter they are ∅, a rational point or K. So {0,1} is never one | PROVED |
| 1.3 | Order 3: single-occurrence {0,1,θ}-tensors, ≤ 4 nonzero entries per slice, constant border rank r: rank_K T(θ) = r iff θ ∈ A, else r+1, for every field K and every ℤ-Diophantine A. Conversely every 3-tensor rank chart is ℤ-Diophantine | PROVED MODULO Ganz, Hexagon 2612.03193, Thm "Four entries per slice" (one new row checked here) |
| 1.4 | Saturation: rank charts of order ≥ 3 are ℤ-Diophantine; border-rank charts of every order are exactly the algebraic sets over the prime field | PROVED |
| 1.5 | Ring version: same as 1.3 over every nonzero commutative ring | PROVED MODULO Ganz, op. cit., retraction theorem rerun with the extra row |
| 2.1 | One fixed-format tensor T_U(e,x) with two parameter entries: over ℚ, every number field, ℤ and every O_K, {x ∈ ℕ : rank T_U(e,x) = r_U} = W_e for all e | PROVED MODULO MRDP, Bhargava–Burungale 2611.16130, Koymans–Pagano / Alpöge–Bhargava–Ho–Shnidman, 1.3 |
| 2.2 | Vacuity: the universal-section property holds for every Diophantine-universal family (rank-3 matrix completion, point-degree-3 configurations, ...). It does not distinguish tensors | PROVED |
| 2.3 | Invisibility: the compiler's image lies in one cell of every tensor-native stratification (sparsity ≤ 4, gap ≤ 1, fixed border-rank formula). A non-constant source chart is never a pullback of such a stratification | PROVED |
| 3.1 | Converse by field type: rank charts are constructible (algebraically closed), semialgebraic (real closed), Frobenius-stable subsets (finite), all c.e. sets on ℤ^p (ℚ, number fields); each class is attained exactly | PROVED (with Chevalley, Tarski–Seidenberg, MRDP, Bhargava–Burungale) |
| 4.1 | Two-valued monotone chart on a product of chains: Boolean CP rank = number of minimal hard cells | PROVED |
| 4.2 | Chain-valued chart: max–min CP rank = Dilworth width of the core poset; can exceed every level count | PROVED |
| 4.3 | Non-chain degree lattices: width is only an upper bound; the lower bound is through chain quotients | PROVED |
| 4.4 | Rank is additive under direct sums of families and multiplicative under meet-products (two-valued case) | PROVED |
| 4.5 | Over any field, the rank of the 0/1 array equals the Boolean rank for 2 parameters; it can be smaller for 3 | PROVED |
| 4.6 | Separable monotone pullbacks do not increase the array rank | PROVED |
| 4.7 | The chart rank and the carrier tensor's rank are independent invariants | PROVED |
| 5.1 | H10 over ℤ by (degree, unknowns): rank ≤ (d₀−3)+(ν₀−1) for each known undecidable cell (d₀,ν₀); rank 1 iff no degree/unknowns trade-off | PROVED (bound); exact value OPEN |
| 5.3 | Incidence chart (point-degree d, line size e) over ℚ: rank 1 iff (3,3) is universal; 3 iff (4,4) is universal and (3,4) is not; 2 otherwise | PROVED MODULO Ganz 2612.00860 Thm 8.1–8.3 and Roy's preprint pairs (3,5), (5,3) |
| 6.1 | rank_K ≤ 3 is decidable for every computable field with a root-finding algorithm (ℚ, number fields, 𝔽_q) | PROVED |
| 6.2 | Point obstruction: T ∈ K^n⊗K^n⊗K^m, rank_K T ≤ n+m−2 ⇒ det T(ξ) has a nontrivial K-zero (classical lower bound for nonsingular bilinear maps, re-read as a chart statement) | PROVED (known in substance) |
| 6.3 | 3×3×3 with smooth determinantal cubic: rank ≤ 4 over K̄ ⇒ the determinantal class is 2-torsion in the Jacobian; σ₄ ∩ {smooth} = {2-torsion class} | ⇒ PROVED; equality PROVED MODULO irreducibility facts (recalled) |
| 6.4 | Over ℚ₅: a 3×3×3 tensor with border rank ≤ 4 and rank ≥ 5 whose determinantal cubic is 5x³+6y³+25z³ | PROVED MODULO 6.3 equality and Ishitsuka 1512.05167 Thm 5.2 |
| 6.5 | For smooth C_T, rank_K T ≤ 4 ⟺ T ∈ σ₄ and C_T(K) ≠ ∅ | CONJECTURE |

---

## 0. Setting

A **chart** of a problem family is a map χ from a parameter set Θ to a set of classes. When Θ is a product of chains and larger parameters mean more instances ("honest" restrictions), χ is monotone. A **rank chart** over a field K is a set

  R_K(T, r) = {θ ∈ K^p : rank_K T(θ) ≤ r},

where T(θ) is a tensor whose entries are polynomials in θ with integer coefficients (a "ℤ-family") and the format is fixed. Order 2 means matrices. A set A ⊆ K^p is **ℤ-Diophantine over K** if there are F₁, …, F_k ∈ ℤ[θ, y] with θ ∈ A ⟺ ∃ y ∈ K^q ∧ᵢ Fᵢ(θ, y) = 0, and **ℤ-algebraic** if this holds with q = 0. A family is **single-occurrence** if every entry is an integer or one parameter θ_j, and each θ_j occupies one entry.

## 1. The order law

**Theorem 1.1 (order 2).** For every field K and every p, the sets R_K(M, s), with M an affine-linear ℤ-family of matrices, are exactly the ℤ-algebraic subsets of K^p.

*Proof.* (⊆) rank M(θ) ≤ s iff all (s+1)-minors vanish, and these are integer polynomials in θ. Matrix rank does not depend on the field.

(⊇) Let F₁, …, F_k ∈ ℤ[θ]. Each F_i is computed by an algebraic branching program: an acyclic graph on vertices v₀ < v₁ < … < v_n, in topological order, with edge weights in ℤ ∪ {θ₁, …, θ_p}. The weighted sum over v₀→v_n paths is F_i; for example, put one path per monomial with the coefficient on its first edge. Let W be the weighted adjacency matrix, which is strictly upper triangular. Then I − W has determinant 1 and (I − W)^{-1} = Σ_k W^k, whose (0, n) entry is F_i. By Cramer's rule, F_i = ±det N_i, where N_i is I − W with row n and column 0 deleted. N_i is affine-linear in θ. Deleting further its row v₀ and its column v_n leaves the unitriangular block of I − W on v₁, …, v_{n−1}, so rank N_i(θ) ≥ n − 1 for every θ. Over a field, rank N_i(θ) = n − 1 if F_i(θ) = 0 and n otherwise. Put M = diag(N₁, …, N_k) and s = Σ(n_i − 1). Then rank M(θ) ≤ s iff every F_i(θ) = 0. ∎

**Proposition 1.2 (single occurrence separates orders 2 and 3).** If M is a single-occurrence matrix family, every minor of M(θ) has degree ≤ 1 in each θ_j, so R_K(M, s) is an intersection of zero sets of multi-affine integer polynomials. For p = 1 it is ∅, a single point of the prime field, or K. In particular {0, 1} ⊆ K is not a single-occurrence matrix-rank chart over any field. By Theorem 1.3 it is a single-occurrence 3-tensor rank chart over every field (θ² = θ).

*Proof.* A minor is an alternating sum of products of entries from distinct rows and columns. θ_j sits in one entry, so it appears at most once in each product. In one variable, a multi-affine integer polynomial is aθ + b. Its zero set is ∅ (a = 0 ≠ b), {−b/a} (a ≠ 0), or K. Intersections of such sets have the same three forms. ∎

The moral: copying a parameter, which every nonlinear condition needs, requires a third tensor factor (or missing entries, as in completion problems).

**Theorem 1.3 (order 3: rank charts are Diophantine charts).** Let A be ℤ-Diophantine, defined by a system F(θ, y) = 0. There are a format a × b × c, an integer r and a tensor T(θ), computable in polynomial time from F, with these properties:
- every entry of T(θ) is 0, 1 or one parameter θ_j;
- each θ_j occurs exactly once;
- every slice in the third direction has at most four nonzero entries;
- for **every** field K and every θ ∈ K^p, rank_K T(θ) = r if θ ∈ A(K) and r + 1 otherwise, while the border rank over K̄ is r for all θ.

Conversely, for every ℤ-family T of 3-tensors (indeed of any order) and every r, R_K(T, r) is ℤ-Diophantine over K, uniformly in K.

*Proof.* Converse: rank_K T(θ) ≤ r iff ∃ u_i, v_i, w_i ∈ K with Σ_{i≤r} u_i⊗v_i⊗w_i = T(θ). These are polynomial equations with integer coefficients in (θ, u, v, w).

Forward direction. Treat θ₁, …, θ_p as ordinary circuit wires and apply Ganz's construction (Hexagon 2612.03193, Theorem "Four entries per slice") to the circuit of F(θ, y) = 0 over these wires. This gives a binary tensor of the diagonal form T₀ = Σ_i (g_i⊗f_i + h_i⊗z)⊗c_i, with first-space anchors A_t, value vectors U_t for each wire t, and a unit anchor A₀. Ganz's diagonal formula gives rank_K = m + n − a, where m is the number of rows, n = dim of the first space and a is the largest dimension of an affine feasible quotient. For each j add one row ("pin")

  g = A₀ + A_{θ_j},  h = θ_j·A₀ + U_{θ_j},

with fresh f, c. The resulting T(θ) has θ_j in exactly one entry, at position (A₀, z, c_pin). Its pin slice has support {A₀, A_{θ_j}} ⊗ f and {A₀, U_{θ_j}} ⊗ z, so four nonzero entries. We check the three facts Ganz's proof uses, with the pins present.
1. *Full affine dimension b forces the pinned value.* At dimension b the anchor images form a basis, normalised so that π(A₀) = e₀, π(A_t) = e_t and π(U_t) = t·e_t, where t is the wire value. Feasibility of the pin row asks that θ_j e₀ + θ_j' e_{θ_j} be a multiple λ(e₀ + e_{θ_j}), where θ_j' is the wire value. This holds iff λ = θ_j and the wire value equals θ_j. The other rows are Ganz's gate table, so a = b iff F(θ, y) = 0 has a solution y ∈ K^q.
2. *The fallback quotient survives.* Ganz's quotient keeping only the anchors other than A₀ kills A₀ and every U_t, so it kills the pin output h. It is therefore still affine feasible, of dimension b − 1, and a ≥ b − 1 for every θ.
3. *The border rank is unchanged.* The projective optimum b is attained by the quotient keeping only the spares. There every g, including A₀ + A_{θ_j}, dies, and Ganz's Lemma on lines (each group spans ≤ 1 dimension in any projectively feasible quotient) involves only group pairs, which the pins do not change. In the explicit degeneration the pin output h contains no spare, so it is collected in the common correction exactly as Ganz collects the other non-spare outputs. Border rank m + n − b = r is independent of θ, and it is attained over the prime field.

With r = m + n − b, rank_K T(θ) = r iff a = b iff θ ∈ A(K), and = r + 1 otherwise. Integer constants of F are built by doubling from the unit wire, as in Ganz, so all other entries are 0 or 1. ∎

**Corollary 1.4 (saturation).** For every order d ≥ 3, rank charts of ℤ-families are exactly the ℤ-Diophantine sets: ⊇ by Theorem 1.3, padding with a unit vector in the extra factors (rank is unchanged by ⊗ e₁); ⊆ as in the converse. Border-rank charts {θ : brank_{K̄} T(θ) ≤ s} are the K-points of the pullback of a secant variety. The secant variety is defined over the prime field, so these are algebraic sets over the prime field. Every such set occurs, from Theorem 1.1 with M(θ) ⊗ e₁, whose border rank is the matrix rank. So in every order border-rank charts carry no quantifier, and rank charts carry exactly one ∃-block from order 3 on. ∎

**Theorem 1.5 (rings).** Theorem 1.3 holds verbatim over every nonzero commutative ring R: rank_R T(θ) = r iff F(θ, y) = 0 has a solution y ∈ R^q, and r + 1 otherwise. *Status:* PROVED MODULO Ganz's retraction theorem (op. cit., the theorem following "Four entries per slice"). Its proof builds polynomial maps X → 𝒟 → X with ρs = id from the rows' polynomial multipliers and from patching. The pin row contributes the multiplier λ = θ_j, which is a polynomial, and the affine-linear condition "wire = θ_j", which is of exactly the kind the patching step handles after copied coordinates are frozen. We have checked these two points and no others, so this is a modulo statement.

## 2. Universality, its weakness, and invisibility

**Theorem 2.1 (one universal chart tensor).** Let K be ℚ, a number field, ℤ, or a ring of integers O_K. There are a fixed format, an integer r_U and a tensor T_U(e, x) with entries in {0, 1, e, x} (each of e and x once) such that for all e, x ∈ ℕ:

  rank_K T_U(e, x) = r_U ⟺ x ∈ W_e (the e-th c.e. set),

and otherwise the rank is r_U + 1, while the border rank over K̄ is r_U throughout. Hence every Σ⁰₁ chart (a uniformly c.e. family (P_θ)_{θ∈ℕ^p}) is a union of lines {e} × ℕ of one rank chart, and every c.e. Turing degree appears as a section.

*Proof.* By MRDP there is U ∈ ℤ[e, x, y₁..y_ν] with x ∈ W_e ⟺ ∃ y ∈ ℕ^ν U(e, x, y) = 0. Replace each y_k by a sum of four squares of integer unknowns (Lagrange). Over K = ℚ, constrain those unknowns to ℤ by the Diophantine definition of ℤ in ℚ (Bhargava–Burungale, arXiv 2611.16130). Over a number field K, use the Diophantine definition of ℤ in K (Koymans–Pagano; independently Alpöge–Bhargava–Ho–Shnidman). Its parameters from K are removed by the substitution α ↦ α′ with f(α′) = 0, as in ExplicitCeilingsCompilersAndThePhaseDiagram, Remark (coefficients), so the coefficients are integers. Over ℤ and O_K use MRDP directly, and Koymans–Pagano for ℤ inside O_K, with Theorem 1.5. The resulting system F(e, x, ·) is ℤ-Diophantine in (e, x). Apply Theorem 1.3 (or 1.5). For a uniformly c.e. family, take e(θ) computable with P_θ = W_{e(θ)}. ∎

This extends FixedFormatRationalTensorRankIsUndecidable, which has a one-parameter polynomial family with fixed r, in three ways: entries are restricted to {0, 1, parameter}; one tensor serves every c.e. set at once; and the border rank is constant.

**Proposition 2.2 (vacuity of the bare universal-section form).** Let 𝒫 be any family of problems whose solvability over K is equivalent, by a parameter-preserving polynomial-time map, to ℤ-Diophantine solvability over K. Examples: rank-3 partial matrix completion (Ganz, Hexagon 2612.00860, Cor. 12.9), faithful realisability of configurations with point-degree 3 (op. cit., Thm 8.3), and Hilbert's tenth problem itself. Then Theorem 2.1 holds with 𝒫 in place of tensor rank. So "every chart of logical type Σ⁰₁ is a pulled-back section of the rank stratification" is a consequence of Σ⁰₁-universality, not a property of tensors. *Proof.* Compose the MRDP step of 2.1 with the universality map of 𝒫. ∎

What *is* specific to 3-tensors, by Section 1, is (i) one ∃-block appears with no missing entries and no extra variables beyond the format; (ii) single-occurrence parameters suffice, which order 2 cannot do; (iii) the decidable geometric skeleton (border rank) and the arithmetic content (a one-bit gap) separate canonically.

**Proposition 2.3 (invisibility of tensor-native parameters).** Call an invariant of pairs (T, r) *coarse* if it is a function of finitely many of the following: the format up to scaling class, the maximum number of nonzero entries per slice, the value of brank − r, an upper bound on rank − brank, and the ground field. On the image of the compiler of Theorem 1.3, every coarse invariant except the field takes one value: sparsity ≤ 4, brank = r, rank − brank ∈ {0, 1}. Consequently, if a source chart χ on Θ is not constant at a fixed field, χ is not the pullback of any chart defined on a coarse stratification along the compiler. The source boundaries, such as the (k, s)-SAT boundary, the degree/unknowns boundary of H10 and the incidence wall, sit in the instance-level bit [rank = r], not in any stratum. *Proof.* The values are read off Theorem 1.3. A pullback of a function of coarse invariants along a map with constant coarse invariants is constant. ∎

The tensor-native chart that the source charts *are* pullbacks of is the **section chart**. It is indexed by affine-linear sections L ⊆ (tensor space) defined over ℤ, ordered by inclusion after padding, with value the class of "rank ≤ r on L". For a degree-d, ν-unknown equation, the coefficients θ ∈ ℤ^{C(d+ν,ν)} are parameters, so cell (d, ν) of the H10 chart is the section L_{d,ν} = {T_{d,ν}(θ)} of a format of size O(C(d+ν, ν)). The H10 chart is the pullback of the section chart along the monotone map (d, ν) ↦ L_{d,ν}. This is the only exact form of "the phase chart is a slice of the rank stratification" that we can prove. Already one-dimensional sections are Σ⁰₁-complete over ℚ (FixedFormatRationalTensorRankIsUndecidable), so the section chart has no boundary in the "number of free parameters" direction at all.

*Remark (costed-reduction view).* The pinned gadget is a reduction of the kind collected in UniversalEngineReductions. Its cost is linear in circuit size plus one row per parameter, and witnesses are recovered by linear algebra: a length-r decomposition yields a solution (Ganz, op. cit., item 3).

## 3. The converse: what the rank stratification forces on every chart

**Theorem 3.1.** Let 𝒞(K) be the class of rank charts R_K(T, r) of ℤ-families of 3-tensors over K (any format, any r). Then:
1. K algebraically closed: 𝒞(K) = constructible subsets of K^p defined over the prime field. So every chart has finitely many phases with algebraic boundaries, and is Aut(K)-invariant.
2. K real closed: 𝒞(K) = semialgebraic sets defined over ℚ (finitely many cells, decidable).
3. K = 𝔽_q: 𝒞(K) = subsets of 𝔽_q^p stable under Frobenius.
4. K = ℚ or a number field: the traces 𝒞(K) ∩ ℕ^p (restricting θ to ℕ^p) are exactly the c.e. subsets of ℕ^p.

*Proof.* By Theorem 1.3, 𝒞(K) is the class of ℤ-Diophantine sets over K, so in each case we identify that class.
(1) Chevalley: projections of constructible sets are constructible. Conversely, a closed set is Diophantine; "not all F_i vanish" is ∃y Σ F_i y_i = 1; ∧ is concatenation; ∨ is the system of pairwise products.
(2) Tarski–Seidenberg gives ⊆. Conversely θ > 0 ⟺ ∃y θy² = 1 and θ ≥ 0 ⟺ ∃y θ = y², and Boolean combinations are as in (1).
(3) A set defined by integer equations is Frobenius-stable. A Frobenius orbit is the 𝔽_q-points of a 0-dimensional variety over 𝔽_p, and finite unions are handled as in (1).
(4) MRDP plus the definition of ℤ in K (as in 2.1) gives ⊇. A set Diophantine over K, restricted to ℕ^p, is c.e. because K-solutions can be enumerated. ∎

**Corollary 3.2 (the only universal laws of rank charts).** Every rank chart over every field is (a) Aut(K)-invariant; (b) monotone along field extensions and ring homomorphisms: rank_L T ≤ rank_K T for K ⊆ L, so R_K(T, r) ⊆ R_L(T, r) ∩ K^p; and (c) it splits as a Zariski-closed border-rank skeleton over the prime field plus a gap part. Nothing else holds over ℚ (by 3.1(4)). So "reading an unknown boundary off tensor geometry" is possible exactly over fields whose existential theory is tame, and there the chart was already decidable. The thesis, in the form "tensor geometry locates arithmetic phase boundaries", is false.

## 4. The chart as a lattice-valued array

Let Θ = C₁ × … × C_n be a product of chains, L a lattice and χ : Θ → L monotone. A **rank-one array** is θ ↦ x₁(θ₁) ∧ … ∧ x_n(θ_n), and the **array rank** rk(χ) is the least number of rank-one arrays whose pointwise join is χ. For L = {0,1} this is Boolean CP rank. For a level ℓ put H_ℓ = {θ : χ(θ) ≥ ℓ}, an up-set. For up-sets in ℕ^n, min H_ℓ is finite (Dickson).

**Theorem 4.1 (two-valued).** If χ = 1_H with H an up-set, then rk(χ) = |min H|.

*Proof.* (≤) H = ⋃_{m ∈ min H} ↑m, and ↑m = ∏_j ↑m_j is rank one. (≥) A rank-one Boolean array is the indicator of a box B = ∏ A_j ⊆ H. If m, m′ ∈ min H both lie in B, then m ∧ m′ (coordinatewise minimum) has each coordinate in {m_j, m′_j} ⊆ A_j, so m ∧ m′ ∈ B ⊆ H. Since m ∧ m′ ≤ m and m is minimal, m ∧ m′ = m, and likewise = m′. Each box contains at most one minimal element. ∎

**Theorem 4.2 (chain-valued: Dilworth width).** Let L be a finite chain ℓ₁ < … < ℓ_k (above the bottom). The **core poset** P(χ) is the disjoint union of the sets min H_{ℓ_t}, with (t, m) ⊑ (t′, m′) iff t ≤ t′ and m ≤ m′. Then rk(χ) = width P(χ), the size of the largest antichain.

*Proof.* (≥) Let χ = ⋁_{i ≤ R} ρ_i with ρ_i rank one. Each level set {ρ_i ≥ ℓ} = ∏_j {x_{ij} ≥ ℓ} is a box, and ρ_i ≤ χ. Let Q be an antichain of P. For (t, m) ∈ Q choose i with ρ_i(m) ≥ ℓ_t. Suppose (t, m) and (t′, m′) with t ≤ t′ get the same i. The box {ρ_i ≥ ℓ_t} contains m and m′, hence m ∧ m′, so χ(m ∧ m′) ≥ ℓ_t, m ∧ m′ ∈ H_{ℓ_t} and m ∧ m′ = m by minimality. So m ≤ m′ and (t, m) ⊑ (t′, m′), contradicting the antichain property. So R ≥ |Q|.
(≤) By Dilworth, P is covered by w = width P chains. For a chain (t₁, m¹) ⊑ (t₂, m²) ⊑ … (t₁ < t₂ < …; equal levels are impossible in a chain since min H_ℓ is an antichain), define for each level s the point p^{(s)} = m^i with i least such that t_i ≥ s (undefined above t_last). These points increase with s, and p^{(s)} ∈ H_{ℓ_{t_i}} ⊆ H_{ℓ_s}. Put x_j(θ_j) = max{ℓ_s : θ_j ≥ p^{(s)}_j} (bottom if none). Then min_j x_j(θ_j) ≥ ℓ_s iff θ ≥ p^{(s)}, by monotonicity of p^{(s)} in s. So this rank-one array has level sets ↑p^{(s)} ⊆ H_{ℓ_s}. Each (s, m) ∈ min H_{ℓ_s} lies on a chain, and on that chain p^{(s)} = m. So the join of the w arrays has level sets exactly H_{ℓ_s}, which means it equals χ. ∎

*Example (width exceeds every level count).* On ℕ², let H_{ℓ₁} = ↑(0,2) ∪ ↑(2,0) and H_{ℓ₂} = ↑(0,3) ∪ ↑(1,2) ⊆ H_{ℓ₁}. The elements (2,0)@1, (0,3)@2, (1,2)@2 form an antichain of P, so rk = 3, while each level has 2 minimal elements and the total count is 4. So "array rank = number of minimal hard cores" is correct for two-valued charts and false for multi-level charts.

**Proposition 4.3 (non-chain lattices).** For a general distributive L, the bounds are max over lattice maps φ : L → (chain) of rk(φ∘χ) ≤ rk(χ) ≤ width P(χ), where P is built on the join-irreducibles of L. The upper bound can be strict. Take L = {0, a, b, 1} with a, b incomparable, and Θ a point with χ = 1. Then rk = 1 but P = {(a,·), (b,·)} has width 2. *Proof.* Lattice maps preserve ∧ and ∨, so they send rank-one decompositions to rank-one decompositions. The chain-cover construction of 4.2 works over any linear extension of the join-irreducibles. ∎

**Proposition 4.4 (products).** (a) *Direct sum of families* (instances are pairs, both must be decided): χ ⊕ χ′(θ, θ′) = χ(θ) ∨ χ′(θ′) on Θ × Θ′. If no level set of χ or χ′ is the whole space, rk(χ ⊕ χ′) = rk χ + rk χ′. (b) *Meet product* (two-valued): rk(1_H ⊗ 1_{H′}) = |min H|·|min H′|.
*Proof.* (a) H^{⊕}_ℓ = H_ℓ × Θ′ ∪ Θ × H′_ℓ has minimal elements (m, ⊥′) and (⊥, m′), where ⊥ is the least element. These are distinct, and (t, (m, ⊥′)) ⊑ (t′, (⊥, m′)) would force m = ⊥, i.e. H_ℓ = Θ. So P(χ ⊕ χ′) = P(χ) ⊔ P(χ′), and widths add. (b) min(H × H′) = min H × min H′; apply Theorem 4.1. ∎

Contrast: for tensor rank, additivity under direct sum fails in general (Shitov's counterexample to Strassen's additivity conjecture (recall)). On this functional, the array of a chart and the carrier tensor behave differently.

**Proposition 4.5 (field rank of the 0/1 array).** Truncate Θ to a finite box containing min H. (a) n = 2: over every field, the matrix rank of 1_H equals |min H|. (b) n = 3: the tensor rank over a field can be smaller than the Boolean rank.
*Proof.* (a) Row d of 1_H is the indicator of a ray [f(d), ∞) with f nonincreasing. The distinct nonzero rows are nested indicators, which are linearly independent (triangular), and their number is the number of distinct finite values of f, which is |min H|. (b) On {0,1}³ take H = everything except the origin, so min H = {e₁, e₂, e₃} and the Boolean rank is 3. But 1_H = 𝟙⊗𝟙⊗𝟙 − δ₀⊗δ₀⊗δ₀ has rank 2 over every field. It is not rank one, because it has exactly one zero entry. ∎

**Proposition 4.6 (separable pullbacks).** If φ = φ₁ × … × φ_n : Θ → Θ′ has each φ_j monotone between chains, then rk(1_{H′} ∘ φ) ≤ rk(1_{H′}). *Proof.* φ^{-1}(↑m′) = ∏_j φ_j^{-1}(↑m′_j) is a box. So H = φ^{-1}(H′) is a union of ≤ |min H′| boxes, and |min H| ≤ that number by the box argument of 4.1. ∎ The compiler of Theorem 1.3 is not separable in any natural coordinates: format and number of pins both depend on all source parameters. So no bound transfers along it. This is the array-level form of Proposition 2.3.

**Proposition 4.7 (chart rank and carrier rank are independent).** For every up-set H ⊆ ℕ² with |min H| = k, there is a fixed-format single-occurrence 3-tensor family T(θ) whose real rank chart on ℕ² is H. Its border rank is constant and its rank takes the two values r, r+1. Conversely, there are rank-one charts (H = ↑m) whose carriers have arbitrarily large rank. *Proof.* Over ℝ, θ ≥ m iff ∃y: θ₁ − m₁ = y₁², θ₂ − m₂ = y₂². A union of k cones is the zero set of the product of the k corresponding sums of squares. Apply Theorem 1.3 with K = ℝ. For the converse, pad any gadget. ∎

## 5. Concrete charts

**5.1 H10 over ℤ by (degree d, unknowns ν), single equations.** Hardness here means undecidability. The hard set H is an up-set. Known facts:
- ν = 1 is decidable (rational root bound; Sun, arXiv 1704.03504, §1);
- d ≤ 2 is decidable (Siegel 1972 (recall));
- ν = 11 is undecidable at some degree D₁₁ (Sun, op. cit., Cor. 1.2);
- d = 4 is undecidable at some ν₄ (Skolem's reduction: name every intermediate product by a new unknown and take a sum of squares of quadratic equations; over ℕ, Jones gives (4, 58) (recall)).

**Proposition.** For every known undecidable cell (d₀, ν₀), rk(H) ≤ (d₀ − 3) + (ν₀ − 1). In particular rk(H) ≤ ν₄ and rk(H) ≤ D₁₁ + 7. Moreover rk(H) = 1 iff H10 is undecidable at (δ*, ν*), where δ* ∈ {3, 4} is the least undecidable degree and ν* ∈ [2, 11] the least undecidable number of unknowns. In words: there is a single mechanism iff there is no trade-off between degree and unknowns.
*Proof.* min H is an antichain in {d ≥ 3} × {ν ≥ 2}, hence strictly decreasing in ν as d increases. Minimal elements with d < d₀ number at most d₀ − 3. Those with d ≥ d₀ have ν ≤ ν₀, with equality only for (d₀, ν₀) itself (any (d, ν₀) with d > d₀ lies above (d₀, ν₀) ∈ H). Their ν-values are pairwise distinct and lie in [2, ν₀], so they number at most ν₀ − 1. For the second claim: rk = 1 iff H = ↑m, and then m = (δ*, ν*) by the definitions. ∎ Proving rk ≥ 2 needs a *decidability* theorem in the trade-off region, for example degree-4 equations in 11 unknowns. No such theorem is known, so the exact rank is OPEN.

**5.2 H10 over ℚ.** The same statements hold with ν = 1 decidable (rational roots), d ≤ 2 decidable (Hasse–Minkowski for one quadratic polynomial (recall)), and some undecidable cell from Bhargava–Burungale. A system reduces to one equation over ℚ by a sum of squares. The relation between the ℤ and ℚ hard sets is not an inclusion in either direction that we can prove, so the 3-parameter chart (ring, d, ν) is not monotone in the ring coordinate. As in the earlier phase-diagram laws, the ring is a *dial*, not a restriction axis, and Theorems 4.1–4.2 apply to each sheet separately.

**5.3 The incidence chart (exact mechanism count).** Let Real_{d,e}(ℚ) be faithful realisability of configurations with point-degree ≤ d and at most e points per line. Larger (d, e) means more instances, so the chart is monotone. "Hard" means c.e.-complete. By Ganz (Hexagon 2612.00860, Thm 8.1), d ≤ 2 is decidable, and by duality so is e ≤ 2. Universal pairs: (4,5), (5,4) (op. cit. Thm 8.2), (3,7) (Thm 8.3), and (5,3), (3,5) (Roy, preprint, as cited op. cit.). Point-line duality makes H symmetric. The open cells are (3,3), (3,4), (4,3), (4,4).

**Proposition.** rk(H) ∈ {1, 2, 3}, exactly as follows:
- rk = 1 iff (3,3) is universal (Ganz's Question 8.5 has a positive answer);
- rk = 3 iff (4,4) is universal and (3,4) is not;
- rk = 2 otherwise: min H = {(3,4), (4,3)} or {(3,5), (5,3)}.

*Proof.* (3,5), (5,3) ∈ H and duality leave only these configurations of minimal elements inside [3,5]²: {(3,3)}; {(3,4),(4,3)}; {(3,5),(4,4),(5,3)}; {(3,5),(5,3)}. ∎ Without Roy's pairs, using only (3,7), (7,3), (4,5), (5,4), the same argument gives rk ≤ 4. A symmetric antichain has odd size iff it contains a diagonal cell, so the parity of the rank records whether a "self-dual" mechanism exists.

**5.4 One-parameter rows** (QS(v), H_n, BLIN_r, rank completion, immersion threshold): a monotone chart on one chain has rk ≤ 1. The array view says nothing about them; their open intervals (3 ≤ m* ≤ 109, 3 ≤ β* ≤ 12) are location problems for a single mechanism.

## 6. The rank axis of the tensor-rank chart over ℚ

Let r*(K) be the least r such that "rank_K T ≤ r" (T integer, any format) is undecidable. FixedFormatRationalTensorRankIsUndecidable shows r*(ℚ) < ∞ and lists "decidability of rank_ℚ ≤ 3" as open.

**Theorem 6.1.** For every computable field K with an algorithm deciding whether a polynomial has a root in K (ℚ, number fields, 𝔽_q), "rank_K T ≤ r" is decidable for r ≤ 3. Hence r*(ℚ) ≥ 4.

*Proof.* Replace T by its concise version: project each factor onto the image of the corresponding flattening, which preserves K-rank (a decomposition projects to a decomposition, and the inclusion maps back). If a concise dimension exceeds 3, the rank is > 3, since flattening rank ≤ rank. Up to permuting factors, the remaining concise formats (a, b, c) with a ≤ b ≤ c ≤ 3, a ≤ bc, c ≤ ab are (1,1,1), (1,2,2), (1,3,3), (2,2,2), (2,2,3), (2,3,3), (3,3,3). The rank ≤ 2 tests are the same with smaller targets, and they are decidable by the same eigenvalue argument.
- (1,b,b): T is a b×b matrix of rank b ≤ 3. Yes.
- (2,2,2): rank ≤ 3 always. If the pencil {S₁, S₂} has an invertible K-member (always when the pencil is regular and K is infinite; for 𝔽_q test all members), change basis so S₁ = I and S₂ = X. In the standard basis choose a = x₁₁ − 1 and b = x₂₂ − x₁₂x₂₁, so that X − diag(a,b) has determinant 0. Then T = E₁₁⊗(e₁+ae₂) + E₂₂⊗(e₁+be₂) + (X − diag(a,b))⊗e₂ has ≤ 3 terms. If every member is singular, the 2-dimensional space of singular 2×2 matrices has a common kernel or a common image vector, so T is not concise. Over a finite field with a regular pencil having no invertible member, enumerate decompositions.
- (2,2,3): rank ≤ 3 always. The slices span a hyperplane W = N^⊥ = {X : tr(XN) = 0} of 2×2 matrices. The rank-one K-matrices x yᵀ in W are those with yᵀNx = 0. If N is invertible, x = e₁, e₂, e₁+e₂ give y's orthogonal to Ne₁, Ne₂, N(e₁+e₂), and the three matrices are independent because Ne₁ ∦ Ne₂. If N has rank 1, ker N ⊗ K² gives two of them and any x ∉ ker N a third. So W is spanned by 3 rank-one K-matrices.
- (2,3,3): view T as a pencil of two 3×3 slices. Concision in the last two factors forces any 3-term decomposition to be S_k = B D_k Cᵀ with B, C invertible and D_k diagonal. So rank ≤ 3 iff the pencil is K-equivalent to a diagonal pencil. A singular pencil (det ≡ 0) is never equivalent: det of a diagonal pencil is ∏(α_iλ + β_iμ), which is ≡ 0 only if some term is zero, contradicting concision. For a regular pencil pick an invertible K-member M (a nonzero binary cubic has a non-root among 4 points of P¹(K) if |K| ≥ 3; for 𝔽₂ enumerate) and a complement M′. Then rank ≤ 3 iff M^{-1}M′ is diagonalisable over K, i.e. its minimal polynomial splits over K with distinct roots, which is decidable. (If M^{-1}M′ = PDP^{-1} then M = (MP)·I·P^{-1} and M′ = (MP)·D·P^{-1}.)
- (3,3,3): rank ≤ 3 iff the slice space W = B·Diag·Cᵀ with B, C invertible. Then W contains an invertible K-point (det on W is then a product of three independent linear forms, not identically zero). Find one, M, by evaluating det on a 4×4×4 grid, where a nonzero cubic cannot vanish identically. If det ≡ 0 on W, answer no. Then rank ≤ 3 iff M^{-1}W is a commutative space of matrices that are simultaneously diagonalisable over K, i.e. the basis elements commute pairwise and each has a minimal polynomial splitting over K with distinct roots. (If M = BD₀Cᵀ then M^{-1}W = C^{-T}·Diag·Cᵀ. Conversely, commuting K-diagonalisable matrices are simultaneously diagonalisable, and dimension 3 forces M^{-1}W = P·Diag·P^{-1}, so W = (MP)·Diag·P^{-1}.) ∎

**Proposition 6.2 (point obstruction).** Let T ∈ K^n⊗K^n⊗K^m and det T(ξ) its determinantal form of degree n in ξ ∈ K^m. If rank_K T ≤ n + m − 2, then det T(ξ) = 0 for some ξ ∈ K^m \ {0}. *Proof.* Write T(ξ) = Σ_{i≤R} c_i(ξ) a_i b_iᵀ. The m − 1 linear forms c₁, …, c_{m−1} have a common zero ξ ≠ 0 in K^m. There T(ξ) has rank ≤ R − m + 1 ≤ n − 1. ∎ For a division algebra (an anisotropic norm form) this is the classical 2n − 1 lower bound for nonsingular bilinear maps. It is not new as a bound. What it adds is the reading: the cell "rank ≤ n + m − 2" of the rank chart over K lies inside the K-isotropic locus of a hypersurface. For n = m = 2 the binary quadratic det T(ξ) has discriminant equal to Cayley's hyperdeterminant, and the obstruction is the classical square-class criterion for rank 2. For n = m = 3 the hypersurface is a plane cubic, a genus-one curve when smooth. So **3×3×3 is the first format whose rank chart over ℚ meets the arithmetic of curves of genus one.**

**Theorem 6.3 (Strassen's hypersurface is the 2-torsion locus).** Let T ∈ K³⊗K³⊗K³ have smooth determinantal cubic C_T = {det T(ξ) = 0} ⊂ P². By Ishitsuka (arXiv 1512.05167, Thm 5.2), the representation ξ ↦ T(ξ) corresponds to a nontrivial class L_T ∈ Jac(C_T)(K) of degree 0. (a) If rank_{K̄} T ≤ 4, then 2L_T = 0. (b) Hence σ₄ ∩ {C_T smooth} ⊆ Z₂ := {T : C_T smooth, 2L_T = 0}, and the closures agree.

*Proof.* (a) Rank ≤ 3 would make C_T a union of three lines, so the rank is 4. Write T(ξ) = Σ_{i≤4} c_i(ξ)E_i with E_i = a_ib_iᵀ. The E_i are independent, since otherwise the slice space W (of dimension 3) would be spanned by ≤ 3 rank-one matrices. In P(U) = P³, U = span E_i, the plane P(W) meets each edge line P(span{E_k, E_l}) in exactly one point p_{kl}:
- it cannot contain the line, because that line contains the rank-one point E_k, and a rank-one point of W is a singular point of C_T;
- the intersection p_{kl} = t E_k + t′E_l has tt′ ≠ 0 for the same reason, so T(p_{kl}) has rank 2, with right kernel b_k × b_l and left kernel a_k × a_l;
- the six p_{kl} are distinct, since span{E₁,E₂} ∩ span{E₁,E₃} = K E₁.

Let κ, λ : C_T → P² be the right- and left-kernel maps. Since rank T(p) = 2 on smooth C_T, adj T(ξ) restricted to C_T factors as u ⊗ v with nowhere-vanishing u, v. So with A = κ*O(1) and B = λ*O(1) we have A ⊗ B ≅ O_{C_T}(2), and deg A = deg B = 3. The points p₁₂, p₁₃, p₁₄ have right kernels b₁×b_j, all lying on the line {x : b₁·x = 0}. So the degree-3 divisor κ*(that line) is p₁₂ + p₁₃ + p₁₄ and A ≅ O(p₁₂+p₁₃+p₁₄). In the same way the left kernels a₁×a_j lie on {y : a₁·y = 0}, so B ≅ O(p₁₂+p₁₃+p₁₄) ≅ A. Hence 2A ≅ O(2) and L_T := A(−1) satisfies 2L_T = 0. That L_T ≠ 0 is part of the cited bijection.
(b) The inclusion is (a) applied at the points of σ₄ of rank 4 with smooth C_T, which are dense in σ₄ ∩ {smooth}. Dimension count: T ↦ (cubic form up to scalar, L_T) has GL₃×GL₃-orbits of dimension 17 as fibres (stabiliser {(λ, λ^{-1})}), so 27 = 17 + 9 + 1 overall and dim Z₂ = 17 + 9 + 0 = 26. σ₄ is irreducible, being a secant variety of an irreducible variety, and has dimension 26 (Strassen's hypersurface (recall)). So σ₄ is a component of Z̄₂. Z₂ is irreducible because monodromy over the space of smooth cubics acts transitively on the three nonzero 2-torsion points (recall). So the closures are equal. ∎

**Corollary 6.4 (two arithmetic conditions at rank 4).** If T is K-rational with C_T smooth and rank_K T ≤ 4, then C_T(K) ≠ ∅ (Prop. 6.2) and L_T ∈ Jac(C_T)[2](K) \ {0} (Thm 6.3). The second condition is decidable. The first is the rational-point problem for genus-one curves, which Ganz (Hexagon 2612.00860, Thm 3.3) shows is Turing-equivalent to computing Mordell–Weil ranks.

**Example 6.5 (a field gap forced by a pointless genus-one curve).** Let C : 5x³ + 6y³ + 25z³ = 0 over K = ℚ₅.
- *C(ℚ₅) = ∅.* For a primitive 5-adic solution, reducing mod 5 gives 5 | y. Then 5x³ + 25z³ ≡ 0 mod 125, so 5 | x, and then 5 | z, a contradiction.
- *A nonzero rational 2-torsion class.* Jac(C) ≅ X³ + Y³ + 750Z³ (Jacobian of a diagonal cubic (recall)). With the flex origin O = [1:−1:0], a point P satisfies 2P = 0 iff the tangent at P passes through O. The polar of O is X² = Y², and X = Y gives (X/Z)³ = −375 = −3·5³. Since 3 ∤ 5 − 1, every unit of ℤ₅ is a cube, so this point is ℚ₅-rational.
- *Existence of the tensor.* Br(C/K) is killed by 3 (C has points over a cubic extension; Ishitsuka, op. cit., Lemma 4.2), and L = 3L for 2-torsion L. So the obstruction δ(L) = 3δ(L) vanishes and L is a ℚ₅-rational line bundle. Ishitsuka's Thm 5.2 then gives T ∈ ℚ₅³⊗ℚ₅³⊗ℚ₅³ with C_T = C and L_T = L.

By Theorem 6.3(b), T ∈ σ₄, so its border rank over ℚ̄₅ is ≤ 4. By Proposition 6.2, rank_{ℚ₅} T ≥ 5. *Status:* PROVED MODULO the equality in 6.3(b) and the cited facts. Over ℚ the same curve has no rational 2-torsion (−3 is not a rational cube), so this mechanism needs a different curve there.

**Conjecture 6.6.** For K-rational T with smooth C_T: rank_K T ≤ 4 ⟺ T ∈ σ₄ and C_T(K) ≠ ∅. If true, the cell (3×3×3, r = 4) of the rank chart over ℚ is Turing-reducible to rational points on genus-one curves with a rational 2-torsion Jacobian point. A K-point of C_T gives a candidate edge point p_{kl}; what remains is to show that the 1-parameter family of decompositions through it has a K-point. Dimension count: the decompositions of T ∈ σ₄ form a surface, each gives 6 points of C_T, so the decompositions through a fixed point form a curve.

## 7. Forms of the identity found false or vacuous

1. **"Every phase chart is a pulled-back slice of the rank stratification."** True for Σ⁰₁ charts (Theorem 2.1), but vacuous as a distinguishing claim: it holds for every Diophantine-universal family (Proposition 2.2).
2. **"The chart can be read from tensor-native parameters"** (format class, sparsity, border rank, gap). False: the compiler image lies in a single stratum (Proposition 2.3). Only the instance-level bit carries the phase.
3. **"Tensor geometry locates unknown arithmetic boundaries."** False over ℚ: rank charts are exactly the ∃-definable sets, so they carry no geometry beyond Diophantine geometry (Theorem 3.1(4)). Over ℂ and ℝ the geometry is tame, but there the charts were decidable anyway.
4. **"Array CP rank = number of minimal hard cores."** True for two-valued charts on products of chains (Theorem 4.1). False for multi-level charts, where the correct value is the Dilworth width (Example after 4.2). False as an exact formula for non-chain degree lattices (Proposition 4.3). False for products of non-chains: on an antichain axis one box can contain two minimal elements.
5. **"The chart's rank is the carrier tensor's rank."** False: the two are independent (Proposition 4.7) and behave differently under direct sums (Proposition 4.4(a) against non-additivity of tensor rank).

What survives as a theorem is the order law (Section 1). Its content is that one ∃-block, cut out with single-occurrence parameters, is exactly what the third tensor factor adds over matrices, and that it lives in the rank/border-rank gap.

## 8. Open questions

1. Conjecture 6.6, and r*(ℚ): is rank_ℚ ≤ 4 decidable? Is it equivalent to a rational-point problem on genus-one curves?
2. A ℚ-rational 3×3×3 tensor with smooth C_T, C_T(ℚ) = ∅ and rational 2-torsion in Jac(C_T), giving border rank ≤ 4 < 5 ≤ rank_ℚ over ℚ itself.
3. Slice sparsity: binary tensors with ≤ k nonzero entries per slice have rank computable in polynomial time for k = 1 (rank = number of distinct positions) and Σ⁰₁-complete rank over ℚ for k = 4 (Ganz). What happens for k = 2, 3? The 2-sparse cell contains the matrix multiplication tensors ⟨n, 2, p⟩, whose ranks are unknown in general.
4. Exact mechanism counts: H10 over ℤ by (degree, unknowns), where rank ≥ 2 needs a decidability theorem in the trade-off region; and the incidence chart (Ganz's Question 8.5).
5. Theorem 1.5 written out in full over rings, including a polynomial bound on the retraction.
6. Is the partially symmetric (nets of conics) normal form available over K for every T with L_T ∈ Jac[2](K)? If so, rank-4 decompositions become pencils of conics in the apolar net with four K-rational base points.

## Credits

- D. Ganz, *Changing the Domain of a Mathematical Problem*, Hexagon 2612.03193: the gadget (Theorem "Four entries per slice"), the diagonal rank formula and the retraction theorem, extended here by one pin row. *The decidability frontier of Diophantine problems*, Hexagon 2612.00860: incidence thresholds (Thm 8.1–8.3, Question 8.5), the genus-one layer (Thm 3.3) and the threshold table.
- B. Bhargava and A. Burungale, arXiv 2611.16130 (ℤ is Diophantine in ℚ); P. Koymans and C. Pagano, and independently L. Alpöge, M. Bhargava, W. Ho and A. Shnidman (ℤ is Diophantine in every number field / O_K); Matiyasevich–Robinson–Davis–Putnam.
- Z.-W. Sun, *Further results on Hilbert's tenth problem*, arXiv 1704.03504 (11 unknowns over ℤ; 1 unknown decidable). J. P. Jones, universal Diophantine equation (recall). C. L. Siegel (quadratic equations, recall).
- Y. Ishitsuka, *A positive proportion of cubic curves over ℚ admit linear determinantal representations*, arXiv 1512.05167: Thm 5.2 (determinantal representations ↔ non-effective degree-0 line bundles), Lemma 4.2, Prop. 7.1, Cor. 7.4.
- L. G. Valiant (determinants and branching programs); C. Chevalley; A. Tarski and A. Seidenberg; R. P. Dilworth; L. E. Dickson.
- V. Strassen (the degree-9 hypersurface σ₄ for 3×3×3, recall); Y. Shitov (rank over integral domains, arXiv 1611.01559; counterexample to the additivity conjecture, recall); J. Håstad; M. Schaefer and D. Štefankovič.
- E. S. Selmer and J. W. S. Cassels (Jacobians of diagonal cubics, recall). Roy (preprint, cited in Hexagon 2612.00860 as [169]) for the pairs (3,5) and (5,3).
- Companion packages: FixedFormatRationalTensorRankIsUndecidable, ExplicitCeilingsCompilersAndThePhaseDiagram, TensorLocalGlobalAndPadicClosures, TensorHasseDefectAndAsymptoticInvariants, TensorRankTwoCompletionIsUndecidable, UniversalEngineReductions, PhaseDiagramsInCoordinates.

## Correction to a companion package

FixedFormatRationalTensorRankIsUndecidable, Result 5 lists "decidability of rank_ℚ ≤ 3" as open. Theorem 6.1 settles it: decidable over ℚ, every number field and every field with root-finding. The smallest undecidable rank threshold over ℚ therefore satisfies r*(ℚ) ≥ 4.
