# Bilinear rank of edge determinants for every graph

## Headline

For every graph G and every field, the tensor rank (bilinear complexity) of the edge-determinant map (x, y) ↦ (x_a y_b − x_b y_a)_{ab∈E} is exactly |E| + |V| − c(G). This settles Conjecture A of the repository note UniversalEngineTopFiftyCrossings/MinorsOfTwoRowMatrices.md in the bilinear model, for all graphs at once, including the open cases C_5, the bowtie and K_4 minus an edge. The proof is a short induction: restrict every product to the variety of rank-one matrices and delete a non-cut vertex by a scalar substitution. A second result is that over any field of characteristic ≠ 2 in which −1 is not a square (ℚ, ℝ, F_3, …), the C(m,2) pairwise dot products of m plane vectors need at least C(m,2) + m − 1 multiplications or divisions. Over fields containing √−1 they need only C(m,2) + 1. The triangle costs exactly 5 against 4.

Honest ranking: Theorem 1 is an exact tensor-rank formula for an infinite family of tensors indexed by all graphs, valid over every field, and it answers a named conjecture in one of its two models. That places it around 20–30. The model with divisions (general commutative quadratic algorithms) is still open for graphs outside the classes proved before; with that model it would rank in the top 20. Theorems 3–4 are around 35–45.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | For every graph G and every field F, the bilinear rank (tensor rank) of the edge determinants of G is exactly \|E\| + \|V\| − c(G). The same holds division-free over every nonzero commutative ring. Adding an edge inside a component always costs exactly one more product | PROVED |
| 2 | The same lower bound holds in the commutative span model for vertex-scalar algorithms, i.e. those whose factors are all of the form φ(Σ_a d_a z_a) | PROVED |
| 3 | If char F ≠ 2 and −1 is not a square in F, every program over F computing the C(m,2) dot products ⟨z_a, z_b⟩ of m plane vectors uses ≥ C(m,2) + m − 1 multiplications/divisions | PROVED |
| 4 | Dot-product upper bounds: C(m,2) + m over every commutative ring; \|E\| + \|V\| − c for bipartite graphs; an explicit 5-product formula for the triangle over ℤ. Hence the exact cost is 2 for m = 2 and 5 for m = 3 over every field in #3, against C(3,2) + 1 = 4 when √−1 ∈ F | PROVED |
| 5 | Conjecture A in the commutative model (programs with divisions) for all graphs | OPEN (reduced to one configuration, described in Open question 1) |
| 6 | Anisotropic K_4: is the cost 9 or 10? | OPEN (enumeration: over F_3 no 9-product algorithm extends an optimal triangle algorithm) |

### Conventions

F is a field and K an algebraic closure of F. A graph G = (V, E) is finite and simple, and c(G) is its number of connected components. In Lemma 1.3 isolated vertices are kept and each counts as a component; for the final statements isolated vertices are irrelevant. Each vertex a carries z_a = (x_a, y_a). Let Z be the V × 2 matrix with rows z_a. The edge determinants are p_ab = x_a y_b − x_b y_a (ab ∈ E), and Y_G = span_K{p_ab}, of dimension |E| because the supports are disjoint. Write Y_K for the span of all C(|V|,2) minors of Z.

A **bilinear algorithm** with N products is a list of products L_j(x)M_j(y), L_j linear in x = (x_a) only and M_j linear in y = (y_a) only, whose span contains Y_G. The least such N is the bilinear rank, which is also the tensor rank of T_G = Σ_{ab∈E} (e_a ⊗ e_b − e_b ⊗ e_a) ⊗ e_ab^* ∈ K^V ⊗ K^V ⊗ (K^E)^*. The **commutative span model** allows products L_jM_j of arbitrary linear forms in all 2|V| variables. By the reduction in §1 of the repository note HexagonCrossoverTheoremsDec2026/InnerTwoMatrixProducts.md ("#28"), the least N in that model lower-bounds every program with divisions.

R_1 ⊂ K^{V×2} denotes the set of matrices of rank at most one, R_1 = {λ w^T : λ ∈ K^V, w ∈ K^2}.

---

### Theorem 1 (exact bilinear rank for every graph). PROVED.

**Statement.** For every graph G, every field F and every bilinear algorithm over F for Y_G, N ≥ |E| + |V| − c(G). With the upper bound of Theorem 2 of UniversalEngineTopFiftyCrossings/MinorsOfTwoRowMatrices.md (a division-free bilinear scheme with |E| + |V| − c(G) products and coefficients in {0, ±1} for λ = −1), the bilinear rank is exactly |E| + |V| − c(G) over every field. It is also the division-free bilinear optimum over every nonzero commutative ring: reduce modulo a maximal ideal.

A bilinear algorithm over F is one over K, so it suffices to work over K. Write n = |V|.

**Lemma 1.1.** A quadratic form on K^{V×2} vanishes on R_1 if and only if it lies in Y_K.

*Proof.* Minors vanish on rank-one matrices. Conversely, the map q ↦ ((λ, w) ↦ q(λ w^T)) sends the n(2n+1)-dimensional space of quadratic forms onto the space of polynomials of bidegree (2, 2) in (λ, w), since the monomial z_{a,s} z_{b,t} goes to λ_aλ_b w_s w_t. That space has dimension C(n+1, 2)·3. The kernel therefore has dimension n(2n+1) − 3n(n+1)/2 = C(n,2). It contains the C(n,2) independent minors, so it equals Y_K. Polynomial functions on K^V × K^2 are polynomials because K is infinite. ∎

**Lemma 1.2.** A nonzero product of two linear forms does not vanish identically on R_1.

*Proof.* A nonzero linear form L(Z) = tr(A^T Z) restricts to λ^T A w, a nonzero polynomial in (λ, w). A product of two nonzero polynomials is nonzero. ∎

For a subspace W of quadratic forms write W|_{R_1} for the space of restrictions of its elements to R_1, as functions.

**Lemma 1.3 (main induction).** Let H be a graph on a finite vertex set U, isolated vertices allowed, and let W be spanned by bilinear products L(x)M(y) with Y_H ⊆ W. Then dim W|_{R_1(U)} ≥ |U| − c(H).

*Proof.* Induct on r(H) = |U| − c(H), the rank of the cycle matroid. If r(H) = 0, H has no edges and there is nothing to prove. Otherwise choose a component with at least two vertices, a spanning tree T of it, a leaf v of T, and its T-neighbour u. Then H − v, on U ∖ {v}, has c(H) components: a K_2 component leaves u as an isolated vertex, which still counts.

Drop zero products from a spanning set of W. The output p_uv ∈ W contains the monomial x_v y_u. Each product L(x)M(y) contributes monomials x_a y_b with x_a taken from L. So some product P = L(x)M(y) of the spanning set has L = Σ_b d_b x_b with d_v ≠ 0.

Define the linear map ι : K^{(U∖v)×2} → K^{U×2} by keeping z_b (b ≠ v) and setting z_v = Σ_{b≠v} c_b z_b, with c_b = −d_b/d_v. The same scalars act on the x- and y-coordinates, so ι maps x-forms to x-forms and y-forms to y-forms, and L∘ι = 0.

Put W′ = ι^*W = {q∘ι : q ∈ W}. It is spanned by the bilinear products (L_i∘ι)(M_i∘ι), and it contains ι^*p_ab = p_ab for every edge ab of H − v. So Y_{H−v} ⊆ W′. By induction, dim W′|_{R_1(U∖v)} ≥ |U| − 1 − c(H).

Now ι(λ′ w^T) = (Cλ′) w^T, with C the |U| × |U∖v| matrix of the substitution, so ι maps R_1(U∖v) into R_1(U). The map r : W|_{R_1(U)} → W′|_{R_1(U∖v)}, f ↦ f∘ι, is well defined and surjective. P|_{R_1(U)} ≠ 0 by Lemma 1.2, while r(P|_{R_1(U)}) = (P∘ι)|_{R_1(U∖v)} = 0 because L∘ι = 0. So r has a nonzero kernel, and dim W|_{R_1(U)} ≥ dim W′|_{R_1(U∖v)} + 1 ≥ |U| − c(H). ∎

**Proof of Theorem 1.** Let W be the span of the N products, so Y_G ⊆ W. By Lemma 1.1 the kernel of restriction to R_1 on W is W ∩ Y_K, which contains Y_G. Hence

N ≥ dim W = dim(W ∩ Y_K) + dim W|_{R_1} ≥ |E| + (|V| − c(G)),

by Lemma 1.3 with U = V. ∎

**Corollaries.**
(a) The bilinear rank minus |E| equals the rank function of the cycle matroid of G. Adding an edge between two vertices of one component raises the bilinear rank by exactly 1; adding an edge that joins two components raises it by 2.
(b) For the open cases of the source note: C_5 = 9, bowtie = 10, K_4 minus an edge = 8, wheel W_4 = 12, Petersen graph = 15 + 10 − 1 = 24, the d-cube = d2^{d−1} + 2^d − 1.
(c) For K_m this is a new two-paragraph proof of the bilinear part of Theorem 1 of the source note, C(m,2) + m − 1. For K_{m,n} the edge determinants are, after a linear change of variables, the entries of an m×2 by 2×n matrix product. Here the bilinear split is (x-coordinates, y-coordinates), not (entries of A, entries of B). The (x,y)-bilinear rank is mn + m + n − 1, which agrees with the commutative count of #28. Under the (A, B) split the Hopcroft–Kerr value ⌈(3mn + max(m,n))/2⌉ applies instead, so no contradiction arises.

### Theorem 2 (vertex-scalar commutative algorithms). PROVED.

Call a linear form on K^{U×2} **vertex-scalar** if it equals φ(Σ_a d_a z_a) for some functional φ on K^2 and scalars d_a. Equivalently, its coefficient matrix A (L = tr(A^T Z)) has rank one. If W is spanned by products of two vertex-scalar forms and Y_G ⊆ W, then dim W ≥ |E| + |V| − c(G).

*Proof.* Repeat Lemma 1.3. Some factor φ(Σ d_b z_b) of a product in the spanning set has d_v ≠ 0; otherwise no element of W involves z_v. The scalar substitution z_v = −Σ_{b≠v}(d_b/d_v) z_b kills that factor, maps vertex-scalar forms to vertex-scalar forms, and maps R_1 into R_1. Lemmas 1.1 and 1.2 hold for arbitrary products. ∎

This covers bilinear algorithms (φ = x^* or y^*), all their images under GL_2 acting on the two coordinates, and every construction in the source note: Theorem 2 there, the clique-partition schemes of Theorem 5, and the matrix-product scheme of #28 §5. It explains why every known optimal algorithm attains |E| + |V| − c: none of them uses factors of coefficient rank two.

---

### Theorem 3 (dot products over anisotropic fields: lower bound). PROVED.

**Statement.** Let F have characteristic ≠ 2 with −1 not a square in F. Let m ≥ 2, z_a = (x_a, y_a) for 1 ≤ a ≤ m, and q_ab = ⟨z_a, z_b⟩ = x_a x_b + y_a y_b. Every scalar straight-line program over F computing all q_ab (a < b) uses at least C(m,2) + m − 1 nonscalar multiplications and divisions. This holds for programs with divisions when F is infinite, and for division-free programs and programs with divisions over every such finite F.

**Reduction to products over F.** If F is infinite, choose an F-rational point at which all divisors of the program are nonzero. Translating it to the origin as in #28 §1 gives products U_1V_1 of F-linear forms. Their K-span W, N in number, contains Y = span{q_ab}, which has dimension C(m,2) because the supports are disjoint. If F = F_q is finite, then q ≡ 3 (mod 4). The odd-degree extensions F_{q^d} still have −1 a non-square, and for d large enough a polynomial of bounded degree has a nonvanishing point. Run the argument over such an extension, which can only lower the count. A division-free program is expanded at the origin directly.

Let i ∈ K with i² = −1 and choose σ ∈ Aut(K/F) with σ(i) = −i. It exists because i ∉ F, and automorphisms of F(i)/F extend to the algebraic closure. σ acts on K^{2m} coordinatewise. A subspace cut out by F-rational linear forms is σ-stable.

Let Ω = {z_a = t_a(1, i) for all a} ≅ K^m. Every q_ab vanishes on Ω because 1 + i² = 0. So Y lies in the kernel of restriction to Ω, and

N ≥ dim W ≥ C(m,2) + dim W|_Ω.

**Chain.** Put X_0 = Ω. While W|_{X_s} ≠ 0, some product P = LM of the spanning set is nonzero on the linear space X_s. Then L|_{X_s} ≠ 0; put X_{s+1} = X_s ∩ ker L, a hyperplane of X_s. Let the chain stop at X_r. The chosen products restrict to linearly independent functions on Ω. In a vanishing combination, take the last chosen product with nonzero coefficient and restrict to its own stage, on which all earlier chosen products already vanish. Hence dim W|_Ω ≥ r and dim X_r ≥ m − r.

**End.** W vanishes on X_r. Every point of X_r is a zero of every product, so X_r lies in the finite union of the spaces F_τ, each the common kernel of one chosen factor from every product. A vector space over an infinite field is not a finite union of proper subspaces, so X_r ⊆ F_τ for one τ. F_τ is cut out by F-rational forms, so σ(X_r) ⊆ F_τ as well. All products vanish on F_τ, hence so does Y, and so does the polar form of each q_ab on F_τ × F_τ.

Write X_r = Λ ⊗ (1, i) with Λ ⊆ K^m. Then σ(X_r) = σ(Λ) ⊗ (1, −i). For λ ∈ Λ and μ ∈ σ(Λ), the polar form of q_ab at (λ⊗(1,i), μ⊗(1,−i)) is (λ_aμ_b + λ_bμ_a)(1 + i(−i)) = 2(λ_aμ_b + λ_bμ_a). Since char ≠ 2,

λ_a σ(λ′_b) + λ_b σ(λ′_a) = 0 for all λ, λ′ ∈ Λ and all a ≠ b. (∗)

Fix a ≠ b and let π_a, π_b be the coordinate functionals restricted to Λ. If they were linearly independent, choose λ with (π_a, π_b)(λ) = (1, 0) and λ′ with (0, 1); then (∗) gives 1 = 0. So π_a and π_b are dependent on Λ for every pair. All coordinate functionals of K^m therefore restrict to multiples of a single functional on Λ. Since they jointly separate points, dim Λ ≤ 1. Hence r ≥ m − 1 and N ≥ C(m,2) + m − 1. ∎

Over a field containing √−1 the end space F_τ need not be σ-stable, and the bound fails: Theorem 5(b) of the source note computes the same outputs with C(m,2) + 1 products. The Galois step is the whole difference. (Relation (∗) also forces the ratio π_b/π_a to have trace zero, which on a general graph rules out odd cycles. For K_m the pairwise dependence alone suffices.)

### Theorem 4 (dot products: upper bounds and exact small values). PROVED.

(a) Over every commutative ring, for every graph G: with U_v = x_v y_v and E_ab = (x_a + y_b)(y_a + x_b),

E_ab − U_a − U_b = x_a x_b + y_a y_b,

so |E| + |V| products suffice; for K_m this is C(m,2) + m.

(b) Bipartite G with sides P, Q: with J(x, y) = (−y, x), ⟨z_a, z_b⟩ = det(z_a, J z_b). Replacing z_b by Jz_b for b ∈ Q is an invertible F-rational change of variables, and it turns the edge outputs into edge determinants. Theorem 2 of the source note then gives |E| + |V| − c(G).

(c) Triangle over ℤ, with five products:
A = x_1(x_2 + y_2), B = (x_1 − y_1) y_2,
C = y_3(x_1 + y_1 − x_2 − y_2 − x_3 + y_3),
D = (x_1 + y_3)(x_2 + y_2 + x_3 − y_3),
E = (x_1 − x_2 + y_3)(x_3 − y_3).
Then ⟨z_1,z_2⟩ = A − B, ⟨z_1,z_3⟩ = C + D − A, ⟨z_2,z_3⟩ = D − E − A. To check, expand: C + D = x_1x_3 + y_1y_3 + x_1x_2 + x_1y_2, and D − E = x_1x_2 + x_1y_2 + x_2x_3 + y_2y_3.

(d) Hence, over every field with char ≠ 2 and −1 a non-square, the cost is exactly 2 for m = 2 and exactly 5 for m = 3 (Theorem 3). Over fields containing √−1 and of characteristic ≠ 2 the triangle costs 4 (source note, Theorem 5(b)). The three dot products of three plane vectors thus detect whether −1 is a square.

---

## What is new relative to the sources

- Theorem 1: Conjecture A of UniversalEngineTopFiftyCrossings/MinorsOfTwoRowMatrices.md for every graph in the bilinear model, over every field. The source had forests, clique unions and K_{m,n}-cores; C_5, the bowtie and K_4 − e were open. The method is new: restriction to R_1 plus scalar deletion of non-cut vertices. It does not use the slice lemma, which is limited to |V| − α(G).
- Theorem 2: identifies the exact class of commutative algorithms (vertex-scalar factors) for which the same proof works; all known optimal schemes lie in it.
- Theorem 3: answers open question 4 of the source for complete graphs (lower bound). The new ingredient is the Galois-stable end space, which the slice method lacks over closed fields.
- Theorem 4: the 5-product triangle formula and the exact values for m ≤ 3; the general C(m,2) + m scheme and the bipartite J-gauge.
- No step of #28 or of the source note was found to be wrong. Only #28 §1 (reduction to products) and Theorem 2 of the source note (upper bound) are used.

## Enumeration-only data

Programs beside this report: comm2.cpp (commutative span model over F_p, k = 2, i.e. dim Y + 2 products, with symmetry reduction of the first product) and ext4.cpp (F_3: does an optimal triangle algorithm extend by 4 products to K_4?). All runs finish in under two minutes.

- Triangle, dot products over F_3, 5 products: achievable. 18 hits up to symmetry from 491 orbit representatives of the first product. One hit led to the ℤ-formula of Theorem 4(c).
- ext4, determinant mode (control): every one of the 81 triangle algorithm spans tested was followed by extensions; 2187 extensions found, as Theorem 2 of the source predicts.
- ext4, dot-product mode over F_3: none of the 18 optimal triangle algorithm spans extends to K_4 with 4 further products. So a 9-product K_4 algorithm over F_3, if it exists, contains no optimal triangle sub-algorithm.
- Earlier F_2 bilinear data in the source note (C_5 > 8, bowtie > 9, K_4 − e > 7, W_4 > 11) agrees with Theorem 1.

## Open questions

1. **Commutative Conjecture A.** Is q(Y_G) = |E| + |V| − c(G) for programs with divisions and arbitrary products? The proof of Lemma 1.3 extends to a twisted version. If a factor L = tr(A^TZ) has coefficient rank 2, cut R_1 by {λ^T A w = 0}; this is a scalar substitution λ_v = c(w)·λ′ depending rationally on w. The nonvanishing step still holds: a stage X = {λ⊗w : λ ∈ Λ(w)} on which W vanishes forces Y_G to vanish on span X, which fails while two free adjacent vertices remain. The cut keeps all coordinate functionals nonzero unless L restricted to X is κ(w)·λ_a for a single vertex a. The open configuration is a stage at which every product nonzero on X has the form κ(w)λ_aλ_b with a and b cut vertices of the remaining support graph. Exclude it, or show that it costs an extra product elsewhere, and Conjecture A follows in full.
2. **Anisotropic K_m for m ≥ 4.** Is the cost C(m,2) + m − 1 or C(m,2) + m? The data above shows that any 9-product K_4 algorithm over F_3 has no optimal triangle inside it.
3. **Anisotropic general graphs.** Theorem 3's argument gives |E| + |V| − b(G) for general G, where b(G) is the largest number of components of an induced subgraph whose components are bipartite (at least α(G)). Is the exact value |E| + |V| − c(G) for every graph, as it is for K_2 and K_3, with the bipartite upper bound of Theorem 4(b)? Or does a non-bipartite component cost one more once it contains K_4? A negative answer to question 2 would decide this.
4. Border rank of T_G: is it also |E| + |V| − c(G)?
