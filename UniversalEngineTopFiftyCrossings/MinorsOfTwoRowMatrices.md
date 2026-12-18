# Exact cost of all two-by-two minors of a 2×m matrix

## Headline

For every m >= 2 and every field, computing all C(m,2) two-by-two minors of a generic 2 x m matrix (the wedge product x ∧ y of two vectors in K^m, i.e. the Plücker coordinates of the row space, the cross product when m = 3) costs exactly **C(m,2) + m − 1 = (m−1)(m+2)/2** nonscalar multiplications and divisions. The same holds division-free over every nonzero commutative ring and for bilinear algorithms. This is the complete-graph companion to the repository's exact count mn + m + n − 1 for 2-inner-dimension matrix products (HexagonCrossoverTheoremsDec2026/InnerTwoMatrixProducts.md, ranked #28). Here the lower bound needs only the first, "slice", half of that argument, because the zero locus of the minors is irreducible.

Around it: a universal algorithm with |E| + |V| − c(G) products for the edge determinants of any graph; a matching lower bound for forests, disjoint unions of cliques, and every graph whose 2-core is one of these or is complete bipartite; a general lower bound |E| + |V| − α(G); and a sign dichotomy. Replacing the determinant by the symmetric pairing (dot products) leaves the cost unchanged on bipartite graphs but drops K_m to C(m,2) + 1.

Honest ranking: Theorem 1 is a clean exact formula for a natural infinite family, at the level of #28 and with an easier proof. It probably ranks around 25–35, not in the top 20. The top-20 statement would be Conjecture A (exact cost |E| + |V| − c(G) for every graph). It is proved here for the classes above and is open in general; the smallest open cases are C_5, the bowtie and K_4 minus an edge.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | All 2x2 minors of a generic 2 x m matrix: exact cost C(m,2)+m−1 over every field (with divisions); division-free optimal over every nonzero commutative ring; same bilinear rank | PROVED |
| 2 | Every graph G, and every pairing β_λ(z,z') = u w' + λ w u' (λ in any commutative ring; λ=−1 is the determinant, λ=1 the split symmetric form): the edge outputs are computed with |E| + |V| − c(G) bilinear products | PROVED |
| 3 | Slice lemma; for every graph, the cost of the edge determinants is at least |E| + |V| − α(G); equality for every disjoint union of cliques | PROVED |
| 4 | Vertex substitution: f(G) ≥ f(G−v) + 2 for every non-isolated v (all β_λ, λ ≠ 0), with equality for pendant v. Hence f(G) = f(core₂ G) + 2(|E(G)| − |E(core₂ G)|); exact value |E|+|V|−c(G) for forests, for graphs whose 2-core is a disjoint union of cliques, and for graphs whose 2-core is one complete bipartite graph | PROVED (last case uses #28) |
| 5 | Sign dichotomy: symmetric and skew costs coincide on bipartite graphs; on K_m the symmetric cost is C(m,2)+1 (char ≠ 2) against C(m,2)+m−1; general symmetric upper bound |E| + (minimum rank over clique partitions); strict gap 6 < 7 on the paw | PROVED |
| A | f(G) = |E| + |V| − c(G) for every graph | OPEN (proved for the classes in 1, 3, 4; consistent with all enumeration) |

### Conventions used throughout

Fix a field F and let K be an algebraic closure of F. A graph G = (V, E) is simple; isolated vertices are discarded, so V is the set of non-isolated vertices, and c(G) is the number of connected components. To each vertex a attach two indeterminates z_a = (x_a, y_a). The **edge determinants** of G are

  p_ab = det(z_a, z_b) = x_a y_b − x_b y_a,  ab ∈ E

(for a fixed vertex order a < b). Y_G = span_K{p_ab : ab ∈ E} has dimension |E| because the p_ab have disjoint monomial supports. For a nonzero λ, β_λ(z, z') = x y' + λ y x', and the β_λ-edge outputs are β_λ(z_a, z_b) for ab ∈ E, a < b. Then λ = −1 gives the determinant and λ = 1 gives the split symmetric form. Over a field containing √−1 with char ≠ 2, the substitution x = (s+it), y = (s−it) turns the dot products s_a s_b + t_a t_b into β_1(z_a, z_b)/2.

The cost model is the one of the repository note HexagonCrossoverTheoremsDec2026/InnerTwoMatrixProducts.md ("#28"): a scalar straight-line program has free affine operations over F and pays one unit per nonscalar multiplication or division; the outputs are formal polynomials.

For a space Y of quadratic forms over K define **q(Y)** to be the least N such that Y ⊆ span{L_1M_1, …, L_NM_N} for linear forms L_j, M_j over K. Write f(G) = q(Y_G).

**Reduction (from #28, §1).** If a program over F computes a basis of a space Y of homogeneous quadratics with N paid operations, then q(Y) ≤ N. Proof as in #28 §1: pass to K, translate to a point where all divisors are nonzero, and note that the quadratic part of a product UV is U_0V_2 + U_1V_1 + U_2V_0 and that of a quotient W = U/V is (U_2 − V_2W_0 − V_1W_1)/V_0. Each paid gate therefore adds at most one product U_1V_1 of linear forms to the span of quadratic parts, and the outputs are their own quadratic parts. Conversely, every construction below is a division-free bilinear program. Hence when q(Y) equals the number of products in a construction, that number is the exact cost for programs with divisions over F, for division-free programs over every nonzero commutative ring (reduce modulo a maximal ideal, as in #28 §5), and for bilinear algorithms.

---

### Theorem 2 (universal upper bound). PROVED.

**Statement.** Let R be a commutative ring, λ ∈ R, and G a graph. The outputs β_λ(z_a, z_b) (ab ∈ E, a < b) are computed by a division-free bilinear program (each product is an x-form times a y-form) with |E| + |V| − c(G) multiplications and all coefficients in {0, ±1, ±λ}.

**Proof.** Treat each component separately and let r be its least vertex. For v ≠ r in the component put

  U_v = x_v (y_v + y_r).

For a non-root edge a < b (a, b ≠ r),

  β_λ(z_a, z_b) = (x_a + λ x_b)(y_a + y_b + y_r) − U_a − λ U_b.

Expanding the product gives x_a y_a + x_a y_b + x_a y_r + λ x_b y_a + λ x_b y_b + λ x_b y_r. Subtracting U_a = x_a y_a + x_a y_r and λ U_b = λ x_b y_b + λ x_b y_r leaves x_a y_b + λ y_a x_b. For a root edge r < j,

  β_λ(z_r, z_j) = y_j (x_r − λ x_j) + λ U_j,

since y_j x_r − λ x_j y_j + λ x_j y_j + λ x_j y_r = x_r y_j + λ y_r x_j. Each component uses |V_comp| − 1 vertex products and one product per edge. ∎

For λ = −1 this reads p_ab = (x_a − x_b)(y_a + y_b + y_r) − U_a + U_b and p_rj = y_j(x_r + x_j) − U_j. On K_{m,n} it is a different schedule from #28 §5 with the same count mn + m + n − 1.

---

### The slice lemma (general tool). PROVED.

**Lemma S.** Let Y be a space of quadratic forms on K^n with q(Y) = dim Y + k. Let (Ω_θ)_{θ∈Θ} be linear subspaces of dimension s, indexed by an infinite set Θ, with Y|_{Ω_θ} = 0 for every θ. Suppose that for every linear subspace F ⊆ K^n on which every element of Y vanishes, dim(F ∩ Ω_θ) ≤ δ holds for all but finitely many θ. Then k ≥ s − δ.

**Proof.** Take products P_j = L_jM_j (1 ≤ j ≤ N), with N = q(Y), whose span W contains Y. Minimality makes them independent. For each of the 2^N choices σ of one factor per product, let F_σ be the common kernel of the chosen factors. Let Σ be the set of σ for which every element of W, and hence of Y, vanishes on F_σ. Fix θ outside the finitely many exceptional values of the F_σ, σ ∈ Σ. The classes P_j + Y span W/Y, which has dimension k; choose B with |B| = k such that these classes form a basis for j ∈ B. Then W = span(P_B) ⊕ Y. For j ∈ B choose a factor of P_j, and let K_0 ⊆ Ω_θ be the common zero set of these k forms on Ω_θ, so dim K_0 ≥ s − k. Every P_i equals Σ_{j∈B} μ_{ij} P_j + y_i with y_i ∈ Y. On K_0 the P_j with j ∈ B vanish, and so does y_i because K_0 ⊆ Ω_θ. Hence every P_i vanishes on K_0: at each point of K_0 some factor of each P_i vanishes, so K_0 is covered by the finitely many subspaces F_σ. A vector space over an infinite field is not a finite union of proper subspaces, so K_0 ⊆ F_σ for one σ. All products vanish on that F_σ, so σ ∈ Σ, and dim K_0 ≤ dim(F_σ ∩ Ω_θ) ≤ δ. ∎

This is the first step of #28 §2, isolated as a statement about arbitrary quadratic spaces.

**Lemma R (linear spaces of rank-one matrices).** A linear space of p x 2 matrices of rank at most one is contained either in λ ⊗ K^2 for a fixed column vector λ, or in K^p ⊗ ℓ for a fixed row line ℓ. (This is the lemma quoted in #28 §2. Proof: two nonzero rank-one matrices with different column lines and different row lines sum to rank two. If not all members share a column line, two of them, Z_1 and Z_2, have different column lines and so share a row line w. Any other member Z_3 differs in column line from Z_1 or from Z_2, and therefore has row line w.)

---

### Theorem 1 (all minors of a 2 x m matrix). PROVED.

**Statement.** For m ≥ 2 and every field F, the exact cost of computing {x_a y_b − x_b y_a : 1 ≤ a < b ≤ m} is C(m,2) + m − 1. The same value is the division-free optimum over every nonzero commutative ring and the bilinear rank (x-forms times y-forms) of the wedge map K^m × K^m → Λ²K^m. Values: 5, 9, 14, 20, 27 for m = 3, …, 7.

**Proof.** The upper bound is Theorem 2 for G = K_m. For the lower bound write Z for the m x 2 matrix with rows z_a. Then Y = Y_{K_m} is spanned by all 2x2 minors of Z, so its common zero set is the irreducible variety {rank Z ≤ 1}. Index slices by lines ℓ = K·e of K^2:

  Ω_ℓ = {Z : every row z_a ∈ ℓ} = K^m ⊗ e,  dim Ω_ℓ = m,

on which every minor vanishes. Let F be a linear subspace on which all of Y vanishes. F consists of matrices of rank at most one, so Lemma R applies. If F ⊆ λ ⊗ K^2, then F ∩ Ω_ℓ ⊆ λ ⊗ ℓ has dimension at most 1 for every ℓ. If F ⊆ K^m ⊗ ℓ_F and F is not of the first kind, then F ∩ Ω_ℓ = 0 for every ℓ ≠ ℓ_F. Thus δ = 1 with one exceptional ℓ per F. Lemma S gives k ≥ m − 1, so q(Y) ≥ C(m,2) + m − 1. The Reduction transfers this to programs over F, division-free programs over rings, and bilinear algorithms. ∎

No polar form is used, so the argument is characteristic-free. In characteristic 2 the outputs are x_a y_b + x_b y_a and the zero locus is still {rank Z ≤ 1}.

---

### Theorem 3 (independence-number bound; cliques). PROVED.

**Statement.** For every graph G, f(G) ≥ |E| + |V| − α(G), where α is the independence number. For every disjoint union of cliques K_{m_1} ⊔ … ⊔ K_{m_c} (all m_i ≥ 2) the cost is exactly Σ_i (C(m_i,2) + m_i − 1). Equality between this bound and Theorem 2, α(G) = c(G), holds exactly for disjoint unions of cliques (P_3-free graphs).

**Proof.** Use the slices Ω_ℓ = K^V ⊗ e again, of dimension |V|, on which every p_ab vanishes. Let F be a linear subspace on which Y_G vanishes and let T be the set of vertices a with z_a ≡ 0 on F. A generic point of F has z_a ≠ 0 for every a ∉ T, because F is not a finite union of proper subspaces. At such a point, along each edge of G − T the two rows are nonzero and parallel, so on each component C of G − T all rows are parallel. The restriction F|_C therefore lies in the closed set of rank ≤ 1 matrices on a dense subset of F, hence on all of F. By Lemma R, F|_C is of fixed-column or fixed-row type. Excluding the finitely many row lines ℓ_C that occur, F ∩ Ω_ℓ projects into a space of dimension at most 1 on each component and to 0 on T. So dim(F ∩ Ω_ℓ) ≤ c(G − T). Choosing one vertex from each component of G − T gives an independent set, so c(G − T) ≤ α(G). Lemma S gives k ≥ |V| − α(G).

For a disjoint union of c cliques, any set meeting each clique at most once is independent, so α = c and the bound equals Theorem 2. If a component is not complete, it contains an induced path a–b–d. Taking T to be that component minus {a, d} gives c(G − T) > c(G), so α(G) > c(G) and the bound is not sharp. ∎

---

### Theorem 4 (vertex substitution; pendant reduction). PROVED.

**Statement.** Fix λ ≠ 0 and write f for q of the β_λ-edge outputs. For every graph G and every non-isolated vertex v, f(G) ≥ f(G − v) + 2. If v has degree 1, then f(G) = f(G − v) + 2. Consequently, if H is the 2-core of G (obtained by repeatedly deleting vertices of degree 1), then f(G) = f(H) + 2(|E(G)| − |E(H)|). In the determinant case λ = −1 this gives the exact value |E| + |V| − c(G) for:
(a) every forest: f = 2|E|; this also holds for every λ ≠ 0;
(b) every graph whose 2-core is a disjoint union of cliques (Theorem 3), for example a clique or the triangle with pendant trees;
(c) every graph whose 2-core is a single complete bipartite graph K_{m,n}, using #28.

**Proof of the inequality.** Let u be a neighbour of v and let P_j = L_jM_j (j ≤ N = f(G)) span W ⊇ Y_G. Split every linear form as L = L′ + L″, where L″ is its part in the two coordinates of z_v and L′ is its part in the other coordinates z′. For a linear map ζ from the z′-space to K^2, restrict everything to the graph Γ_ζ = {z_v = ζ(z′)}. Outputs of G − v do not involve z_v, so they are unchanged on Γ_ζ and lie in span{P_j|_{Γ_ζ}}. Suppose two distinct products P_1 and P_2 have factors F_1 and F_2 whose parts F_1″ and F_2″ are linearly independent functionals on K^2. Then ζ = (F_1″, F_2″)^{-1} ∘ (−F_1′, −F_2′) makes both factors vanish identically on Γ_ζ, and q(Y_{G−v}) ≤ N − 2.

It remains to show that such a pair exists. Let 𝒫 be the set of products with some factor having a nonzero z_v-part.
- If |𝒫| ≥ 2 and no pair exists, then all nonzero z_v-parts of all factors lie on one line K·φ. Indeed, pick j ≠ j′ in 𝒫. Any factor of a third product, or of P_j itself, must be dependent on a nonzero part taken from a product other than its own, and all of these are proportional. Then every element of W is a polynomial in z′ and t = φ(z_v). But b = β_λ(z_u, z_v) = A(z_u)φ(z_v) + B(z_u)ψ(z_v) for a functional ψ independent of φ and a nonzero linear form B, because the bilinear form β_λ is nondegenerate. So b ∉ W, a contradiction.
- If 𝒫 = {j}, then b = μP_j + (terms free of z_v). Comparing z_v-degrees gives L_j″M_j″ = 0; say M_j″ = 0. Then b = μ L_j″ M_j′, a bilinear form of rank one between z_v and z′. But b has rank two in (z_u, z_v).
- If 𝒫 = ∅, then b cannot lie in W at all.

**Equality for pendant v.** Compute G − v optimally and add β_λ(z_u, z_v) with its own two products: x_u y_v and λ y_u x_v.

**Consequences.** Deleting a pendant vertex lowers |E| + |V| − c(G) by exactly 2: either by 1 + 1, or by 1 + 2 − 1 when an isolated edge disappears. So f(G) = |E| + |V| − c(G) holds for G exactly when it holds for its 2-core. Case (a) has empty 2-core. Case (b) is Theorem 3. For case (c), #28 proves q ≥ mn + m + n − 1 for the entries of AB with A of size m x 2 and B of size 2 x n (its §§1–4 work in exactly the span model). Since (AB)_ij = det((A_i1, A_i2), (−B_2j, B_1j)), these entries are the edge determinants of K_{m,n} after an invertible linear change of variables. ∎

---

### Theorem 5 (sign dichotomy: determinant versus symmetric pairing). PROVED.

Write f_λ for q of the β_λ-edge outputs.

(a) **Bipartite gauge.** If G is bipartite with sides P and Q, then f_1(G) = f_{−1}(G). The invertible substitution y_b ↦ −y_b for b ∈ Q sends β_1(z_a, z_b) to ±β_{−1}(z_a, z_b) on every edge, in either orientation. In the language of the repository note UniversalEngineTransport/Signs.md, the edge sign −1 is removed by a vertex character, which is possible exactly when the sign cocycle is a coboundary, i.e. when G has no odd cycle. In particular the dot products between the two sides of K_{m,n} cost mn + m + n − 1 by #28, and forests cost 2|E| for every λ.

(b) **Complete graphs.** In characteristic ≠ 2, f_1(K_m) = C(m,2) + 1, whereas f_{−1}(K_m) = C(m,2) + m − 1 by Theorem 1. For the upper bound take the 2^{m−1} sign vectors ε ∈ {±1}^m with ε_1 = 1 and the products

  (Σ_a ε_a x_a)(Σ_a ε_a y_a) = Σ_a x_a y_a + Σ_{a<b} ε_aε_b β_1(z_a, z_b).

The functions ε ↦ 1 and ε ↦ ε_aε_b (a < b) are distinct characters of {±1}^m/{±1} with values ±1 ≠ ∓1. They are therefore linearly independent, so the products span Y_{K_m} ⊕ K·Σ_a x_a y_a, and C(m,2) + 1 of them form a basis. For the lower bound, an element x^T S y of Y_{K_m} has S symmetric with zero diagonal, so its polar form has rank 2·rank S ≥ 4 when S ≠ 0, while a product of two linear forms has polar rank at most 2. So no basis of Y lies among products, and k ≥ 1. Over fields containing √−1 the same count, C(m,2) + 1, holds for the dot products of m plane vectors.

(c) **General graphs.** In characteristic ≠ 2, f_1(G) ≤ |E| + δ(G). Here δ(G) is the minimum, over partitions of E into cliques Q_1, …, Q_t and over V x t matrices Δ whose i-th column has support exactly Q_i and nonzero square entries, of rank Δ. For the proof apply (b) on each Q_i with weights r^{(i)}, using products (Σ_{a∈Q_i} ε_a r_a x_a)(Σ ε_a r_a y_a). Clique i contributes Y_{Q_i} + K·Σ_a (r_a^{(i)})² x_a y_a. The union of all these products spans Y_G ⊕ span{columns of Δ read as Σ_a Δ_{ai} x_a y_a}, and a basis can be extracted from the union.

(d) **A strict gap.** On the paw (triangle 123 with pendant edge 34), Theorem 4(b) gives f_{−1} = 7. The columns (1,1,1,0) and (0,0,1,1) give δ ≤ 2, so f_1 ≤ 6. ∎

---

## What is new relative to the sources

- Theorem 1: the exact multiplicative complexity of all minors of a 2 x m matrix for every m and every field. #28 treats only the bipartite products AB. For m = 3 the value 5 agrees with the classical bilinear rank of the cross product.
- Theorem 2: a single bilinear scheme with |E| + |V| − c products for every graph and every pairing β_λ. It specializes to a new schedule for #28's rectangles.
- Lemma S and Theorem 3: the first step of #28 §2 abstracted to arbitrary quadratic spaces, giving the bound |E| + |V| − α(G) and the exact answer for disjoint unions of cliques (a direct-sum theorem for these systems).
- Theorem 4: a vertex-substitution inequality and the exact pendant reduction, giving exact costs for forests and for the stated 2-core classes.
- Theorem 5: the determinant/symmetric dichotomy. Sign-gauge invariance on bipartite graphs (the vertex-character idea of UniversalEngineTransport/Signs.md applied to bilinear complexity), the collapse to C(m,2)+1 on K_m, and the clique-partition upper bound.
- No step of the cited sources was found to be wrong. Only #28 §1 (reduction), §2 (rank-one lemma) and its main theorem were used.

## Enumeration-only data

Programs are beside this report: bilin2.cpp (bilinear x/y rank over F_2 via quotient-line buckets) and comm1.cpp (commutative span model over F_p, testing whether dim Y + 1 products suffice). Each run takes under two minutes.

- Bilinear rank over F_2 (where the determinant and symmetric versions coincide), "> N" meaning no algorithm of size N exists:
  K_3 > 4, = 5; K_4 > 8, = 9; K_5 > 13; P_4 > 5, = 6; C_4 = K_{2,2} > 6; paw > 6, = 7; K_4 minus an edge > 7, = 8; C_5 > 8 (so = 9); bowtie > 9 (so = 10); wheel W_4 > 11.
  All of these agree with |E| + |V| − c(G). C_5, the bowtie, K_4 minus an edge and W_4 are not covered by the proofs.
- Commutative span model, triangle, 4 products (k = 1):
  - Determinant over F_3 and F_5: impossible (agrees with Theorem 1).
  - Split symmetric form β_1 over F_5: possible (agrees with Theorem 5b).
  - β_λ for λ = 2, 3 over F_5: impossible.
  - Anisotropic dot product x_ax_b + y_ay_b over F_3: impossible. So over F_3 no division-free program computes the three pairwise dot products of three plane vectors with 4 multiplications, although 4 suffice over F_5 and over ℂ.

## Open questions

1. **Conjecture A.** Is f(G) = |E| + |V| − c(G) for every graph, i.e. f(G) ≥ f(G − v) + deg(v) + 1 whenever G − v has the same number of components? Smallest open cases: C_5 (lower bound proved 8, conjectured 9), the bowtie (9 versus 10), K_4 minus an edge (7 versus 8). A proof for all bipartite graphs would already extend #28.
2. For λ ∉ {−1, 0, 1} over K, is f_λ(K_m) = C(m,2) + m − 1? The slice lemma fails because only the two lines {x = 0} and {y = 0} carry vanishing slices.
3. Is the symmetric cost f_1(G) = |E| + δ(G) for every graph? In particular, is f_1(paw) = 6, and is f_1(C_5) = 9?
4. Over a field where x² + y² is anisotropic (F_3, ℚ, ℝ), what is the exact cost of the C(m,2) pairwise dot products of m plane vectors?
5. Border rank: is the border rank of the wedge tensor K^m ⊗ K^m → Λ²K^m also C(m,2) + m − 1, or does it drop as for some matrix-product tensors?
