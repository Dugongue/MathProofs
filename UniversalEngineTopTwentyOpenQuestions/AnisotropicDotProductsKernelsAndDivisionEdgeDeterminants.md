# Four plane vectors' six dot products cost 9, kernels on Z for every direction set, and Conjecture A with divisions for small graphs

## Headline

The anisotropic K_4 question is settled: over every field of characteristic ≠ 2 the six dot products of four plane vectors cost exactly **9** multiplications. An explicit 9-product formula with coefficients in ℤ[1/2] meets the lower bound C(4,2)+3. On ℤ with directions {2, −3} the Schreier digraph has **no kernel at all**, measurable or not, and there is an exact criterion for every direction set in ℤ. In the model with divisions, Conjecture A now holds for all three smallest open graphs (K_4 minus an edge, C_5, the bowtie) and for the wheel W_4.

## Results

| # | What was obtained | Status |
|---|---|---|
| Q16 | Commutative (division) Conjecture A for K_4−e (=8), C_5 (=9), bowtie (=10), W_4 (=12), by a slice argument with exceptional separators and a tensor-rank substitution. General graphs not done | PARTIAL (four new graphs; general case OPEN) |
| Q17 | Anisotropic K_4 costs exactly 9 over every field of char ≠ 2 (Q, R, F_3, …): explicit 9-product formula. K_m for m ≥ 5 still between C(m,2)+m−1 and C(m,2)+m | PROVED for m = 4; OPEN for m ≥ 5 |
| Q18 | Rigidity for {a, b, ab} in F_2 holds by recoding to the basis {a, b}. This was **already proved** in the repository note ArxivCrossoverTheoremsDecemberII/ForwardRulesOnBernoulliShiftsOfArbitraryGroups.md (Lemma 4, Corollary 4′). New here: {a, b, [a,b]} is acyclic but lies in the positive cone of no free basis of any free subgroup, which answers that note's Open question 2 negatively and gives a first open case inside F_2 itself | Question as posed: ALREADY SOLVED. Side result: PROVED. General rigidity: OPEN |
| Q19 | {2, −3} on ℤ: no kernel exists on any free orbit, so no measurable kernel. Trichotomy for every finite D ⊂ ℤ∖{0} (and every cyclic direction group in any group): a measurable kernel exists iff the kernel shift of finite type has a component of period 1. Examples of all three cases | PROVED |
| Q20 | Larsson–Wästlund Q3 (three heaps, also two heaps) | OPEN (no progress beyond the sources) |

Conventions follow the repository notes UniversalEngineTopFiftyCrossings/MinorsOfTwoRowMatrices.md (cited as [MTR]), UniversalEngineTopFiftyCrossingsII/EdgeDeterminantsBilinearRank.md ([EDB]) and UniversalEngineTopFiftyCrossings/ForwardRulesAmenableDirections.md ([FRA]). K is an algebraic closure of the ground field F. For a space Y of quadratic forms, q(Y) is the least N such that Y lies in the span of N products L_jM_j of linear forms over K. By the Reduction of [MTR] (from HexagonCrossoverTheoremsDec2026/InnerTwoMatrixProducts.md §1), q(Y) bounds from below the number of nonscalar multiplications and divisions of every straight-line program over F. Over a finite F, pass to an extension as in [EDB], Theorem 3. For division-free programs over a nonzero commutative ring, reduce modulo a maximal ideal. f(G) = q(Y_G), where Y_G is spanned by the edge determinants p_ab = x_a y_b − x_b y_a.

---

## Q17 Anisotropic K_m: K_4 costs exactly 9

**Setting.** F is a field with char F ≠ 2. For z_a = (x_a, y_a), 1 ≤ a ≤ m, put q_ab = x_a x_b + y_a y_b. [EDB] Theorem 3 (PROVED there): if −1 is not a square in F, every program over F computing all q_ab needs at least C(m,2)+m−1 multiplications and divisions. [EDB] Theorem 4(a) gives C(m,2)+m over every commutative ring. The open question was whether K_4 costs 9 or 10.

**Theorem Q17-A.** For every commutative ring in which 2 is invertible, the six dot products q_ab of four plane vectors are computed by a division-free program with 9 multiplications. Hence, over every field of characteristic ≠ 2 in which −1 is not a square (ℚ, ℝ, F_3, F_7, …), the exact cost is 9 = C(4,2)+4−1, for programs with divisions and for division-free programs. **PROVED.**

*The nine products.* Put η = (1, 1, −1, −1). For a sign vector ε ∈ {±1}^4, let

  L_ε = Σ_a ε_a x_a + Σ_a ε_a η_a y_a,  M_ε = Σ_a ε_a x_a − Σ_a ε_a η_a y_a,  D_ε = L_ε M_ε = (Σ ε_a x_a)² − (Σ ε_a η_a y_a)².

The products are x_1x_2, y_1y_2, x_3x_4, y_3y_4, and D_ε for the five vectors ε = (1, e_2, e_3, e_4) with (e_2, e_3, e_4) ∈ {(1,1,1), (1,1,−1), (1,−1,1), (−1,1,1), (−1,1,−1)}. Call these D_1, …, D_5 in this order.

*Proof.* Write s = Σ_a (x_a² − y_a²) and r_ab = x_a x_b − y_a y_b. Expanding the squares,

  D_ε = s + 2 Σ_{a<b} ε_aε_b x_a x_b − 2 Σ_{a<b} ε_aε_b η_aη_b y_a y_b.

For the four cut pairs ab ∈ {13, 14, 23, 24} we have η_aη_b = −1, so the pair contributes 2ε_aε_b q_ab. For the two pairs 12 and 34 we have η_aη_b = 1, so the pair contributes 2ε_aε_b r_ab. The four monomial products give q_12 = x_1x_2 + y_1y_2, q_34 = x_3x_4 + y_3y_4, r_12 and r_34 directly. Put G_k = D_k − 2e_2 r_12 − 2e_3e_4 r_34 (with ε_1 = 1, ε_1ε_2 = e_2). Then

  G_k = s + 2(e_3 q_13 + e_4 q_14 + e_2e_3 q_23 + e_2e_4 q_24).

The 5 × 5 coefficient matrix of (s, q_13, q_14, q_23, q_24) in G_1, …, G_5 has rows (1,1,1,1,1), (1,1,−1,1,−1), (1,−1,1,−1,1), (1,1,1,−1,−1), (1,1,−1,−1,1). Subtracting the first row from the others and expanding gives determinant 2^5 = 32, a unit when 2 is. Explicitly:

  8q_14 = (G_4 − G_2) + (G_1 − G_5),  8q_23 = (G_1 − G_5) − (G_4 − G_2),
  8q_24 = 2(G_1 − G_2) − 8q_14,  8q_13 = 2(G_1 − G_3) − 8q_23.

So all six q_ab lie in the span of the nine products. The lower bound is [EDB] Theorem 3. ∎

The identities were also checked by exact integer expansion (k4_nine.cpp, below).

**Remarks.** (1) None of the D_ε contains a monomial x_a y_b. The algorithm uses factors of the form X ± Y with X an x-form and Y a y-form, which no bilinear or vertex-scalar scheme does. (2) It contains no 5-product sub-algorithm for any triangle. This agrees with the F_3 enumeration in [EDB], which found that no optimal triangle algorithm extends to K_4 with 4 more products. (3) [EDB] Open question 3 asked whether a non-bipartite component costs one more once it contains K_4. For K_4 itself it does not.

**How it was found (a reduction proved here, then a finite search over F_3).** Suppose W, of dimension 9 over F_3, is spanned by products and contains Y = span{q_ab}. Let Ω = {z_a = t_a(1, i)} over F_9 = F_3(i). The chain argument of [EDB] Theorem 3 shows that W ⊗ K restricted to Ω has dimension 3. Call this restriction R. It is a net of quadrics in t, spanned by the restricted products. Its base locus Z ⊂ P³ is finite. Indeed, every line Kλ on which all of W vanishes satisfies [EDB] (∗), λ_aσ(λ_b) + λ_bσ(λ_a) = 0 for all a ≠ b. With σ the Frobenius this forces λ to lie in the 16-point set 𝒜 = {e_a} ∪ {e_a ± i e_b}, by the support argument of [EDB] (∗) together with σ(ρ) = −ρ ⇒ ρ = ±i. So R is a complete intersection of three quadrics of degree 8 supported in 𝒜. If Z is reduced, R = I_2(Z), and each product splits Z into two coplanar 4-sets. Program k4_reduced.cpp runs through the 8-subsets of 𝒜. It finds exactly three nets (the three bipartitions of {1,2,3,4}), and each carries a 9-product algorithm. The formula above is the one for the bipartition {12 | 34}, rewritten over ℤ[1/2]. The search was only a way to find the formula: Theorem Q17-A is proved by the identities above, not by the search.

**Open (m ≥ 5).** For m ≥ 5 the bounds are still C(m,2)+m−1 ≤ cost ≤ C(m,2)+m. The same sign-product idea with a bipartition of sizes p, m−p gives 1 + C(m,2) + C(p,2) + C(m−p,2). That equals 9 for m = 4 but is no better than C(m,2)+m for m ≥ 5. The question for general graphs also stays open.

---

## Q16 Conjecture A with divisions: K_4 − e, C_5, the bowtie and W_4

**Statement (Conjecture A, commutative model).** f(G) = |E| + |V| − c(G) for every graph. Known before: the upper bound for all graphs ([MTR] Theorem 2), the bilinear model for all graphs ([EDB] Theorem 1), and in this model forests, unions of cliques and graphs whose 2-core is a clique union or one K_{m,n} ([MTR] Theorems 1, 3, 4). The smallest open cases named in [MTR] were C_5, the bowtie and K_4 minus an edge.

**Theorem Q16-A.** Over every field: f(K_4 − e) = 8, f(C_5) = 9, f(bowtie) = 10, and f(W_4) = 12, where W_4 is a hub joined to a 4-cycle. These are the exact costs for programs with divisions, for division-free programs over every nonzero commutative ring, and for bilinear algorithms. **PROVED.** The W_4 case uses Alekseyev's theorem that the tensor rank of 2×2 by 2×3 matrix multiplication is 11 (V. B. Alekseyev, J. Algorithms 6 (1985) 71–85).

The upper bounds are [MTR] Theorem 2. The lower bounds use three tools.

**Tool 1 (slices; the proof of [MTR] Lemma S, run with exceptions).** Let products P_1, …, P_N span W ⊇ Y_G, with k = N − |E|. For a line ℓ ⊂ K² let Ω_ℓ = K^V ⊗ ℓ, a space of dimension n = |V| on which Y_G vanishes. Choose B with |B| = dim W − |E| ≤ k such that the classes P_j + Y_G (j ∈ B) form a basis of W/Y_G, and one factor of each P_j, j ∈ B. Let K_0(ℓ) ⊆ Ω_ℓ be the common zero set of these factors. Then dim K_0(ℓ) ≥ n − k. Every P_i vanishes on K_0(ℓ), so K_0(ℓ) ⊆ F_σ for one of the finitely many spaces F_σ, each the common kernel of one chosen factor of every product. All products vanish on that F_σ. (All of this is the proof of [MTR] Lemma S, quoted.)

**Tool 2 (shape of F_σ; the proof of [MTR] Theorem 3, quoted).** Let F be a linear space on which Y_G vanishes, and let T be the set of vertices with z_a ≡ 0 on F. On each component C of G − T, the restriction F|_C is either of column type λ_C ⊗ K², with all entries of λ_C nonzero, or of row type K^C ⊗ ℓ_C. Choose ℓ outside the finitely many row lines ℓ_C occurring for the finitely many F_σ. Then F_σ ∩ Ω_ℓ ⊆ ⊕_C (F_σ|_C ∩ K^C ⊗ ℓ), and each summand has dimension at most 1. Hence dim(F_σ ∩ Ω_ℓ) ≤ c(G − T).

**Tool 3 (mixed projection and substitution).** Suppose every product has a factor in a space A* of linear forms. Complete A* by a space B* to a basis of all linear forms, and let π be the projection of quadratic forms onto the part of degree (1,1) in (A*, B*). A product L·M with L ∈ A* projects to L ⊗ M_B, which has rank at most one. Hence π(Y_G) lies in the span of at most N rank-one bilinear forms. That span has dimension at most N − dim(Y_G ∩ ker π), so it is spanned by that many of the rank-one forms. Therefore

  N ≥ R(π(Y_G)) + dim(Y_G ∩ ker π),  (★)

where R is the tensor rank of the space of bilinear forms (A*, B*-split).

*Substitution lemma.* Let T ∈ A ⊗ B ⊗ C, with A = A_0 ⊕ A_1 and C = C_0 ⊕ C_1, and suppose T = T_0 + T_1 with T_0 ∈ A_0 ⊗ B ⊗ C_0 and T_1 ∈ A_1 ⊗ B ⊗ C_1. Let r_1 be the rank of the A_1-flattening of T_1. Then R(T) ≥ R(T_0) + r_1. *Proof.* Take T = Σ_{j≤R} a_j ⊗ b_j ⊗ c_j. Projecting onto A_1 ⊗ B ⊗ C_1 shows that the A_1-components a_j^1 span a space of dimension at least r_1. Pick r_1 indices with a_j^1 independent. Define ψ : A → A_0 as the identity on A_0, with ψ(a_j^1) = −a_j^0 for the chosen j. Then ψ(a_j) = 0 for the chosen j. Applying ψ ⊗ 1 ⊗ (projection onto C_0) gives T_0 as a sum of R − r_1 rank-one terms. ∎ In our use, A_1 is the two coordinates of one A-vertex u, and C_1 is the outputs at u. Here r_1 = 2, because det(u, z_b) = u_x y_b − u_y x_b has independent slices.

**Proof for K_4 − e** (vertices 1–4, missing edge 14). Suppose N ≤ 7, so k ≤ 2 and dim K_0(ℓ) ≥ 2. By Tool 2, the space F_σ containing K_0(ℓ) has c(G − T) ≥ 2. The only such T is {2, 3}, with components {1}, {4}. Then K_0(ℓ) = F_σ ∩ Ω_ℓ = {z_2 = z_3 = 0, z_1, z_4 ∈ ℓ}. There are infinitely many ℓ and finitely many σ, so one σ* serves two lines, and F_{σ*} ⊇ F* = {z_2 = z_3 = 0}. All products vanish on F*, so every product has a factor in A* = span(coordinates of z_2, z_3). Let B* be the coordinates of z_1, z_4. Then p_23 ∈ ker π, and π(Y) = span{p_12, p_13, p_42, p_43}. Its edge determinants between {1,4} and {2,3} are, after an invertible change of the B-variables, the entries of a 2×2 by 2×2 matrix product. Their tensor rank is 7 over every field (S. Winograd, Linear Algebra Appl. 4 (1971) 381–388; Hopcroft–Kerr 1971). By (★), N ≥ 7 + 1 = 8, a contradiction. So f ≥ 8. ∎

**Proof for C_5** (cycle 1-2-3-4-5). Suppose N ≤ 8, so k ≤ 3 and dim K_0 ≥ 2. The sets T with c(C_5 − T) ≥ 2 are of two kinds: (i) T = {a, a+2}, with components {a+1} and {a+3, a+4}; (ii) T equal to the complement of a non-adjacent pair, with two singleton components. As above, both components are of column type, K_0(ℓ) fills F_σ ∩ Ω_ℓ, and some σ* has F_{σ*} ⊇ F*.
- Case (i), T = {1,3}: F* = {z_1 = z_3 = 0, (z_4, z_5) ∈ λ ⊗ K²} with λ_4, λ_5 ≠ 0. Take A* = coordinates of z_1, z_3, u (u = λ_5z_4 − λ_4z_5) and B* = coordinates of z_2, z_4. Substituting z_5 = (λ_5z_4 − u)/λ_4, the mixed parts of p_12, p_23, p_34, p_45, p_51 are det(z_1,z_2), det(z_3,z_2), det(z_3,z_4), −det(z_4,u)/λ_4 and (λ_5/λ_4)det(z_4,z_1). These are independent, so ker π ∩ Y = 0. The substitution lemma removes u (r_1 = 2). What remains is the full K_{2,2} between {1,3} and {2,4}, a 2×2 matrix product of rank 7. So R ≥ 9 and N ≥ 9.
- Case (ii), T = {1,3,5}: F* = {z_1 = z_3 = z_5 = 0}, A* = coordinates of z_1, z_3, z_5, B* = coordinates of z_2, z_4. Here p_51 ∈ ker π, and π(Y) = {det(z_1,z_2), det(z_3,z_2), det(z_3,z_4), det(z_5,z_4)}. Remove z_1 (2) and z_5 (2). What remains is det(z_3,z_2), det(z_3,z_4), whose B-flattening has rank 4. So R ≥ 8 and N ≥ 8 + 1 = 9.
Both cases contradict N ≤ 8. By symmetry this covers all T. ∎

**Proof for the bowtie** (centre 0, triangles 0-1-2 and 0-3-4). Suppose N ≤ 9, so k ≤ 3 and dim K_0 ≥ 2. Every T with c(G − T) ≥ 2 contains 0. Up to symmetry the cases are (a) T = {0}, (b) T = {0,1}, (c) T = {0,1,3}, each with exactly two components. In each case F* has the form above. One takes A* = coordinates of the T-vertices together with the difference vectors u = λ_2z_1 − λ_1z_2 and u′ = μ_2z_3 − μ_1z_4 of any two-vertex column-type component, and B* = coordinates of one vertex from each component.
- (a): π(Y) = {det(z_0,z_1), det(u,z_1), det(z_0,z_3), det(u′,z_3)} with dim(ker π ∩ Y) = 2 (p_02 − (λ_2/λ_1)p_01 and its partner). Remove u, then u′ (2 + 2). The remainder det(z_0,z_1), det(z_0,z_3) has B-flattening rank 4. So R ≥ 8 and N ≥ 10.
- (b): π(Y) = {det(z_0,z_2), det(z_1,z_2), det(z_0,z_3), det(u′,z_3)} with p_01 and p_04 − (μ_2/μ_1)p_03 in ker π. The same count gives N ≥ 8 + 2 = 10.
- (c): π(Y) = {det(z_0,z_2), det(z_1,z_2), det(z_0,z_4), det(z_3,z_4)} with p_01, p_03 ∈ ker π. Again N ≥ 8 + 2 = 10.
Each contradicts N ≤ 9. ∎

**Proof for W_4** (hub h, rim 1-2-3-4). Suppose N ≤ 11, so k ≤ 3 and dim K_0 ≥ 2. The only T with two components are {h,1,3} and {h,2,4}, with singleton components. For T = {h,1,3}: F* = {z_h = z_1 = z_3 = 0}, A* = coordinates of z_h, z_1, z_3 and B* = coordinates of z_2, z_4. Then p_h1, p_h3 ∈ ker π. π(Y) is the complete K_{3,2} between {h,1,3} and {2,4}, i.e. a 3×2 by 2×2 matrix product, whose rank is 11 by Alekseyev. So N ≥ 11 + 2 = 13, a contradiction. Hence f(W_4) ≥ 12. ∎

**Where the general case stops.** The method excludes N = |E| + |V| − 2 whenever every separating set leaves exactly two components and the projected tensors have large enough rank. It fails as stated when some T leaves three or more components. Then K_0(ℓ) is a 2-dimensional subspace of a larger space Λ ⊗ ℓ, and the pigeonhole step no longer gives a product-shaped F*. It also gives no information about N ≤ |E| + |V| − 3 except through the same chain. Conjecture A for all graphs stays **OPEN**. The configuration isolated in [EDB] Open question 1 (all products of the form κ(w)λ_aλ_b at cut vertices) is not excluded here.

**Flag on sources.** I found no error in [MTR] Lemma S, Lemma R or the proof of Theorem 3, which are all used above.

---

## Q18 Forward rules on F_2 with directions a, b, ab

**Statement.** Let Γ be a countable group, (Ω, μ) a standard probability space with μ not a point mass, and X = Ω^Γ with the shift of [FRA] §1. A rule is F : A^d → A with A finite. A solution is a measurable Z with Z(ω) = F(Z(s_1ω), …, Z(s_dω)) a.e. A tuple S is *rigid* if every solution of every rule is a.s. constant. The question: is S = (a, b, ab) in F_2 rigid?

**Status of the question: ALREADY SOLVED in the repository.** The repository note ArxivCrossoverTheoremsDecemberII/ForwardRulesOnBernoulliShiftsOfArbitraryGroups.md proves it (Lemma 4 and Corollary 4′, with (a, b, ab) as its own example). The list entry overlooked this. I re-derived the same argument independently, in a form without that note's distinctness hypothesis.

**Lemma Q18-A (recoding).** Let T = (t_1, …, t_k) be rigid, and let every s_i be a nonempty positive word in T. Then S is rigid. **PROVED.**

*Proof.* Rigidity of T forces e ∉ T⁺ (otherwise [FRA] Theorem A(a) gives a nonconstant solution). Let L be the maximal word length and P the set of elements represented by positive T-words of length at most L − 1, including e. For p ≠ e fix such a word, written r_p t_{d(p)}, so that r_p ∈ P. For each i write s_i = q_i t_{c(i)} with q_i ∈ P. Put Y(ω) = (Z(p·ω))_{p∈P} ∈ A^P. On the conull set where the rule holds along the whole orbit, Y(t·ω)_r = Z((rt)·ω) gives Y(ω)_p = Y(t_{d(p)}·ω)_{r_p} for p ≠ e, and Y(ω)_e = F((Y(t_{c(i)}·ω)_{q_i})_i). So Y solves a rule with directions T and is a.s. constant, hence so is Z = Y_e. ∎

With T = (a, b) and [FRA] Theorem A(c), the free-basis theorem, (a, b, ab) is rigid. So there is no measurable kernel for these directions.

**Proposition Q18-B (new).** In F_2 = ⟨a, b⟩, the tuple S = (a, b, [a,b]) with [a,b] = a⁻¹b⁻¹ab satisfies e ∉ S⁺. It is contained in the positive cone of no free basis of any free subgroup of any group containing F_2, and in no tuple generating an amenable group. **PROVED.**

*Proof.* Under the abelianization F_2 → ℤ², a ↦ (1,0), b ↦ (0,1), [a,b] ↦ 0. A nonempty positive S-word equal to e must use only [a,b], and [a,b]^n ≠ e. Suppose S ⊂ T⁺ with T a free basis of a free subgroup H. Then [a,b] is a commutator of two elements of H, so it maps to 0 in H^{ab} = ℤ^T. But a nonempty positive T-word maps to a nonzero vector with nonnegative coordinates. A tuple generating an amenable group cannot contain a and b. ∎

This answers Open question 2 of the note above ("is every finitely generated acyclic subsemigroup of a free group contained in the positive cone of a free basis of some free subgroup?") negatively. It also shows that recoding cannot settle that note's Conjecture 5.1, even inside F_2. **Rigidity of (a, b, [a,b]) is OPEN.** It is now the first open case of [FRA] Open question 1.

---

## Q19 Measurable kernels on ℤ: directions {2, −3}, and the full answer for ℤ

**Setting.** Let g ∈ Γ have infinite order and let D ⊂ ℤ ∖ {0} be finite, with directions s_d = g^d. A kernel of the Schreier digraph ω → s_d·ω is a set K with no arc between two of its points, such that every point outside K has an arc into K. Equivalently, 1_K solves the NOR rule. As in [FRA] A(c), the action of ⟨g⟩ on Ω^Γ is a Bernoulli ℤ-shift with a base that is not a point mass. So it is mixing, hence weakly mixing, and a.e. free. On a free orbit the digraph is the Cayley digraph of ℤ with arcs n → n + d (d ∈ D). There a kernel is x ∈ {0,1}^ℤ with x_n = NOR(x_{n+d} : d ∈ D) for all n. These x form a one-dimensional shift of finite type X_D. Present it by the graph 𝒢_D whose vertices are words of length 2M (M = max|d|) and whose edges are admissible words of length 2M+1. Points of X_D are bi-infinite paths.

**Theorem Q19-A.** (a) If X_D = ∅, no orbit carries a kernel, measurable or not. (b) If X_D ≠ ∅ but every strongly connected component of 𝒢_D has period at least 2, kernels exist on every orbit but no measurable kernel exists. (c) If some component has period 1, a measurable kernel exists. **PROVED.**

*Proof.* (a) is immediate.
(b) Let Z be a measurable kernel and Φ(ω) = (Z(g^nω))_n. This is a measurable equivariant map into X_D, and ν = Φ_*μ is shift-invariant and ergodic. Let f(x) be the rank of the component of the vertex of x at time 0 in a linear extension of the reachability order. Then f∘σ ≥ f, f is bounded, and ∫f∘σ dν = ∫f dν. So f∘σ = f ν-a.e., and ν-a.e. path stays in one component C. A transient vertex cannot be repeated, so C is a genuine component; by ergodicity it is the same C a.e. Let p ≥ 2 be its period and h(x) ∈ ℤ/p the cyclic class of the time-0 vertex. Then h∘σ = h + 1. So exp(2πi h(Φ(ω))/p) is a nonconstant eigenfunction of g with eigenvalue e^{2πi/p} ≠ 1. That contradicts weak mixing.
(c) Fix a vertex s in a primitive component. There is N_0 such that for every L ≥ N_0 there is a closed path at s of length L; fix one, W_L, for each L. By the Rokhlin lemma (the action is aperiodic) there is a set B of positive measure with B, gB, …, g^{N_0−1}B pairwise disjoint. Then return times to B are at least N_0. By Poincaré recurrence and ergodicity, a.e. orbit meets B infinitely often in both directions. Between consecutive visits at distance L, write W_L. The concatenation is a bi-infinite path, hence a kernel on the orbit. It depends measurably and equivariantly on ω. ∎

**Theorem Q19-B (the case {2, −3}).** For D = {2, −3}, X_D = ∅. So the Schreier digraph on the Bernoulli shift has no kernel at all, and in particular no measurable kernel. **PROVED.**

*Proof by hand.* Here x_n = 1 iff x_{n+2} = x_{n−3} = 0. So no two 1s are at distance 2 or 3, and x_n = 0 forces x_{n+2} = 1 or x_{n−3} = 1.
- *No adjacent 1s.* If x_n = x_{n−1} = 1, then x_{n+1} = 0 (it is at distance 2 from n−1), so x_{n+3} = 1 or x_{n−2} = 1. Both are at distance 3 or 2 from n, a contradiction.
- Now let x_n = 1. Then x_{n−3} = 0, so x_{n−1} = 1 or x_{n−6} = 1. Since x_{n−1} = 0 by the first point, x_{n−6} = 1.
- Apply the same reasoning at m = n−6. From x_{m+2} = 0 we get x_{m+4} = 1 or x_{m−1} = 1, and x_{m−1} = 0, so x_{m+4} = x_{n−2} = 1. But n−2 is at distance 2 from n.
So x has no 1s. Then x_n = NOR(0, 0) = 1, a contradiction. ∎

**Examples of the other cases.** For {1, −1}, case (c) holds: the greedy kernel of [FRA], with periods 2 and 3 in one component. For {1, −3}, case (b) holds. Here no two 1s are at distance 1 or 3, and two consecutive 0s at n, n+1 force x_{n−3} = 1, hence x_{n−2} = 0; then x_{n−1} = 0 (if x_{n−1} = 1, then x_{n+2} = 0 and x_{n+1} = 0 would have no 1 at n+2 or n−2), so x_{n−5} = 1, and so two consecutive 0s at n−1, n, which forces x_{n−4} = 1, next to x_{n−3} = 1. So the only kernels are the two alternating ones, and Z∘g = 1 − Z would give the eigenvalue −1. For one-signed D, case (b) or (a) holds, consistent with [FRA] A′. The criterion is decidable from 𝒢_D.

---

## Q20 Larsson–Wästlund Q3 (three-heap, and two-heap, invariant games)

**Statement.** Is there a finite M ⊂ ℤ³ (or ℤ²) whose invariant game has an uncomputable outcome function? (U. Larsson, J. Wästlund, "From heaps of matches to the limits of computability", Electron. J. Combin. 20(3) (2013) P41, arXiv 1202.0664.)

**Status: OPEN.** I obtained nothing beyond the repository note UniversalEngineTopFiftyCrossingsII/ThreeHeapGamesExptimeHard.md, which proves EXPTIME-hardness of the uniform 3-heap problem, computability under a conserved positive weight, and the two-heap "pumping pair" criterion. The obstacle is as stated in that note's Remark 3. Equality tests on the state need two complementary bounded heaps, which leaves one heap for counters, and the live part is then a one-counter game, which is decidable (Serre). No construction storing a second counter was found.

---

## What is new relative to the sources

- Q17-A: the exact anisotropic cost of K_4 (9), with an explicit ℤ[1/2] formula. This answers [EDB] Open question 2 for m = 4 and [MTR] Open question 4 for m = 4, and answers [EDB] Open question 3 negatively for K_4.
- Q17 reduction: a 9-product algorithm over F_3 yields a net of quadrics with base locus in a 16-point set. This is new and used only for the search.
- Q16-A: Conjecture A in the division model for K_4 − e, C_5, the bowtie (the three smallest open cases of [MTR]) and W_4. The new method combines slices with exceptional separators, a mixed projection and tensor-rank substitution.
- Q18-A: not new; it is Lemma 4 of ArxivCrossoverTheoremsDecemberII/ForwardRulesOnBernoulliShiftsOfArbitraryGroups.md, re-derived here without its distinctness hypothesis.
- Q18-B: new. The counterexample (a, b, [a,b]) answers that note's Open question 2.
- Q19-A/B: new. There is no kernel for {2, −3}, and the measurable-kernel trichotomy holds for every direction set in a cyclic direction group. This answers [FRA] Open question 3 for ℤ completely.
- Q20: nothing new.

## Programs and enumeration-only data

All programs are C++ (`g++ -O2 -std=c++17`), and each runs in a few seconds or less.

- `k4_nine.cpp`: checks the identities of Theorem Q17-A by exact integer expansion. Output: VERIFIED. This is a check of a proof that is already complete by hand.
- `k4_reduced.cpp`: the F_3 search over reduced base loci (Q17 reduction). Of the 8-subsets of 𝒜, 1383 have no three collinear points, 87 of these have dim I_2 = 3, 3 are spanned by products with finite base locus, and all 3 carry a 9-product algorithm. Non-reduced base loci were not searched. The search is not needed for the theorem.
- `k3_f3_control.cpp`: control of the same method for the triangle. It finds 5-product algorithms over F_3 as expected: 39 of 5436 pencils carry one.
- `kernel_sft.cpp`: builds 𝒢_D, its components and periods. For {2, −3}: no nontrivial component, and no periodic kernel of period ≤ 20 (agreeing with the hand proof). For {1, −3}: one component of period 2. Sweep over primitive two-signed D ⊆ [−M, M]: M = 3: 47 sets (19 mixing, 10 empty, 18 only periodic); M = 4: 215 (87, 50, 78); M = 5: 950 (366, 180, 404). Each sweep is a finite computation of the trichotomy class of each listed D, so it is a proof for those finitely many D.
- K_4 − e, commutative span model over F_2 (the program comm2.cpp of the repository package UniversalEngineTopFiftyCrossingsII, run as `comm2 2 4 s 0 1 0 2 1 2 1 3 2 3`, log `k4e_f2.log`): 1666 first-product orbit representatives, no 7-product algorithm. This agrees with Theorem Q16-A, which holds over every field.

## Questions that remain open

1. Conjecture A in the division model for every graph. Next targets: graphs with a separating set leaving three components, e.g. K_{2,3} plus an edge on the two-side, and the configuration of [EDB] Open question 1.
2. Anisotropic K_m for m ≥ 5: is the cost C(m,2)+m−1 or C(m,2)+m? For K_5 the bounds are 14 and 15.
3. Anisotropic general graphs ([EDB] Open question 3): is the cost |E| + |V| − c(G) for every graph?
4. Is (a, b, [a,b]) in F_2 rigid for forward rules on the Bernoulli shift? More generally, Conjecture 5.1 of the note named in Q18.
5. Measurable kernels with relations in non-cyclic direction groups, e.g. ℤ² with {(1,0), (0,1), (−1,−1)}. Here the kernel shift is two-dimensional and the period argument does not apply.
6. Larsson–Wästlund Q3 for three heaps, and the two-heap pumping-pair class.

Authored by AI; not verified by humans.
