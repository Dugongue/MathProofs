# Isomorphism of Diophantine and bilinear instances under relabelling: proofs

Written proof, not independently audited.

Throughout, "≤" is polynomial-time many-one reduction. A **coloured directed hypergraph** has coloured vertices, coloured hyperedges (sets of vertices) and coloured arcs; isomorphism must preserve all colours. Its isomorphism problem reduces to GI by the standard gadgets (incidence graph with a node per hyperedge; arcs u → v replaced by paths u – a – b – v with fresh colours on a, b; colours by attached pendant paths of distinct lengths). We use this without further comment.

## 1. Polynomial systems up to relabelling

A *sparse system* over a ring R ∈ {ℤ, ℚ, F_q} is a finite list of polynomials f_1, …, f_s ∈ R[x_1, …, x_n], each given as a list of terms (coefficient ≠ 0, exponent vector), read as the equations f_e = 0. Two systems are **relabelling-equivalent** if there are σ ∈ S_n, τ ∈ S_s and units λ_e ∈ R^× with f′_{τ(e)} = λ_e · f_e(x_{σ(1)}, …, x_{σ(n)}) for all e. (Units: ±1 for ℤ, all nonzero elements for a field.) The variant without scaling fixes λ_e = 1.

**Theorem 1.1.** For R ∈ {ℤ, ℚ, F_q}, relabelling-equivalence of sparse systems, with or without scaling, is GI-complete.

*Proof.* Upper bound. Build a coloured graph H(f): a vertex for each variable (colour VAR), each equation (colour EQ) and each term (colour TERM). Join each term to its equation, and to each variable x_i occurring in it by an edge coloured by the exponent of x_i. Without scaling, colour each term vertex by its coefficient. With scaling over a field, join every two terms t, t′ of the same equation by an arc t → t′ coloured by the ratio c_{t′}/c_t. Over ℤ with scaling, do the same and also colour each term by |c_t|.

An equivalence (σ, τ, λ) induces an isomorphism H(f) → H(f′) (variables by σ, equations by τ, terms by the induced bijection of monomials; ratios are unchanged by a common scalar, and |λ_e c| = |c| over ℤ). Conversely, an isomorphism maps variables to variables (σ), equations to equations (τ), and the terms of e bijectively to the terms of τ(e); the exponent-coloured edges say that the monomial of the image term is the σ-image of the monomial. Ratios agree, so c′_{t′} = λ_e c_t for one λ_e per equation (take λ_e = c′_{t′₀}/c_{t′₀} for any term t₀); over ℤ, |c′| = |c| forces λ_e = ±1. Without scaling the coefficient colours give λ_e = 1. So the systems are equivalent.

Hardness. Send a graph X on [n] to the single polynomial p_X = Σ_{ij ∈ E(X)} x_i x_j. All coefficients are 1, so any scalar is 1, and p_{X′} = p_X ∘ σ says exactly that σ maps edges onto edges. ∎

## 2. Signed relabelling over ℤ

Over ℤ the natural change of variables preserving the box and integrality is x_i ↦ ε_i x_{σ(i)}, ε_i = ±1 (the monomial subgroup of GL_n(ℤ)). For a term with exponent vector a, its *odd support* is O(a) = {i : a_i odd}; the sign change multiplies its coefficient by ∏_{i∈O(a)} ε_i.

**Theorem 2.1.** Equivalence of sparse systems over ℤ under signed relabelling of variables, permutation of equations and multiplication of equations by ±1 is GI-hard; restricted to systems in which every term has odd support of size ≤ k, it reduces to GI in time 2^{k} · poly, so it is GI-complete for every fixed k (in particular for every fixed degree).

*Proof.* Hardness: p_X from Theorem 1.1. Sign changes do not change supports, so an equivalence again maps edges onto edges.

Upper bound. Each variable gives two vertices x_i^+, x_i^- joined by an edge of colour FIBRE-VAR; each equation gives e^+, e^- joined by FIBRE-EQ. Each term t of equation e with coefficient c and exponent a gives a term vertex t, joined to both x_i^± by edges coloured a_i for i ∉ O(a) with a_i > 0, and, for each sign vector ε ∈ {±}^{O(a)} and η ∈ {±}, a lift vertex ℓ(t, ε, η) joined to t, to e^η, and to x_i^{ε_i} (edge colour a_i) for i ∈ O(a), and coloured by the integer η · c · ∏ε_i. There are at most 2^{k+1} lifts per term.

An equivalence (σ, ε, τ, η) induces an isomorphism: x_i^s ↦ x_{σ(i)}^{s ε_i}, e^s ↦ τ(e)^{s η_e}, terms to the corresponding terms, lifts to lifts; the lift colour η·c·∏ε matches because the image coefficient is η_e c ∏_{O(a)} ε_i. Conversely an isomorphism preserves the fibre edges, so it induces σ, signs ε_i (whether x_i^+ ↦ x_{σ(i)}^+), τ and signs η_e; it maps term vertices to term vertices with the σ-image exponent vector (the exponent-coloured edges and the lifts determine all exponents), and lift ℓ(t, (+…+), +), of colour c, maps to a lift of the image term t′ whose signs are (ε_i)_{i∈O} and η_e; equality of colours gives c = η_e c′ ∏ ε_i, i.e. c′ = η_e c ∏_{O(a)} ε_i (signs are ±1). So the systems are equivalent. ∎

For unbounded odd support the lift construction is exponential; we do not know whether the problem is in GI (open).

## 3. Bilinear-system instances (3-way arrays)

A homogeneous B-system with r left unknowns, r′ right unknowns and s rows is a 3-way array A = (A_1, …, A_s), A_k ∈ K^{r × r′} (companion package BilinearSystemInstanceEquivalence). For subgroups G_1 ≤ GL_r, G_2 ≤ GL_{r′}, G_3 ≤ GL_s, the (G_1, G_2, G_3)-equivalence is the action A′_k = Σ_l R_{kl} P A_l Qᵀ with (P, Q, R) ∈ G_1 × G_2 × G_3. S = permutation matrices, Mon = monomial matrices, GL = all. Right-hand sides, when present, are vectors c_k ∈ K^p attached to rows and transformed by the row action; they only add colours in the constructions below and we suppress them.

**Theorem 3.1 (all-permutation).** (S, S, S)-equivalence is GI-complete over every ring.

*Proof.* Upper bound: the coloured 3-partite 3-uniform hypergraph with a vertex per index of each mode and a hyperedge {i, j, k} coloured A_k(i, j) for each nonzero entry. Hardness: the vertex–edge incidence matrix M_X ∈ {0, 1}^{n × |E|} of a graph X, as an array with s = 1. Row and column permutations P M_X Q = M_Y map vertices to vertices and edges to edges preserving incidence; since every column has exactly two ones, this is a graph isomorphism X → Y (for graphs with the same numbers of vertices and edges), and conversely. ∎

**Theorem 3.2 (all-monomial over F_q and over ℤ).** (a) Over F_q, with q given in unary, (Mon, Mon, Mon)-equivalence is GI-complete. (b) Over ℤ, equivalence under signed permutations in all three modes (the monomial subgroups of GL(ℤ)) is GI-complete.

*Proof.* Hardness: M_X as in Theorem 3.1; scalings do not change supports.

(a) Let g be a generator of F_q^× (found by brute force, q being unary). Vertices: (i, x) for each index i of mode 1 and x ∈ F_q^×, coloured MODE1; likewise MODE2, MODE3. Arcs (i, x) → (i, gx) of colour CYC. For each nonzero entry t = A_k(i, j), hyperedges {(i, x), (j, y), (k, z)} for all x, y, z with x y z t = 1 (that is (q − 1)² hyperedges). Colour-preserving automorphisms of the directed cycle x → gx on F_q^× are exactly the maps x ↦ μx; so an isomorphism of the hypergraphs maps fibres to fibres of the same mode, inducing permutations of the three index sets and scalars μ on each fibre. A hyperedge over (i, j, k) exists iff the entry is nonzero, and the hyperedge set {xyz t = 1} is mapped to {x′y′z′ t′ = 1} with x′ = μ_i x etc. iff t′ = t/(μ_i μ_j μ_k). This is exactly a monomial equivalence (scalars μ^{-1} in each mode), and conversely a monomial equivalence gives such a hypergraph isomorphism. With right-hand sides, colour the vertex (k, z) by the vector z · c_k; a row scaling c′ = γ c with z′ = z/γ keeps z c fixed.

(b) The same with F_q^× replaced by {±1}: fibres {i^+, i^-} joined by an edge of the mode's colour, and for a nonzero entry t the four hyperedges {i^ε, j^δ, k^η} with εδη = sign(t), coloured |t|. ∎

Over ℚ (scalings by ℚ^×) the problem is GI-hard by the same incidence arrays; whether it is in GI we leave open (the cover construction needs a finite quotient of ℚ^× that is faithful on all relevant coboundary classes).

**Proposition 3.3 (one permutation mode).** Over every field K, (GL, GL, S)-equivalence reduces to (GL, GL, Mon)-equivalence. Over F_q with q in unary, the converse also holds, so the two problems are equivalent.

*Proof.* (S ≤ Mon.) Let m = min(r, r′) + 1 and pad Â_k = A_k ⊕ I_m. If (P, Q, τ) is an (S)-equivalence, (P ⊕ I, Q ⊕ I, τ) is one for the pads. Conversely suppose P̂ Â_k Q̂ᵀ = λ_k Â′_{τ(k)} for all k. For two indices k, l,

  P̂ ((A_k − A_l) ⊕ 0) Q̂ᵀ = (λ_k A′_{τ(k)} − λ_l A′_{τ(l)}) ⊕ (λ_k − λ_l) I_m;

the left side has rank ≤ min(r, r′) < m, so λ_k = λ_l. With the common value λ, (P̂, λ^{-1} Q̂, τ) is an (S)-equivalence of the pads. Read a tuple as a representation of the s-arrow Kronecker quiver (two vertices, arrow k acting by the k-th matrix). Then Â = A ⊕ S_0^m, where S_0 is the representation with K at both vertices and every arrow 1, and an (S)-equivalence of pads is an isomorphism A ⊕ S_0^m ≅ A′^τ ⊕ S_0^m, where A′^τ = (A′_{τ(k)})_k and S_0^τ = S_0. By the Krull–Remak–Schmidt theorem for finite-dimensional representations, A ≅ A′^τ, which is an (S)-equivalence of the original tuples.

(Mon ≤ S over F_q.) Let B_1, …, B_s be new blocks of size m on both sides, E_k the identity on B_k and zero elsewhere, and Ã_{(k, λ)} = λ (A_k ⊕ E_k) for k ≤ s, λ ∈ F_q^×: s(q − 1) slices. If (P, Q, τ, γ) is a monomial equivalence (P A_k Qᵀ = γ_k A′_{τ(k)}), extend P by the block permutation B_k → B_{τ(k)} scaled by γ_k and Q by the identity block permutation; then (k, λ) ↦ (τ(k), λγ_k) is an (S)-equivalence. Conversely, let (P̂, Q̂, π) be an (S)-equivalence of the expanded tuples. Slices (k, λ), (k, λ′) are proportional, so their images are; since E_j ≠ 0 and the blocks differ, proportional slices of the target have the same index j; so π induces a permutation τ of [s] with P̂(A_k ⊕ E_k)Q̂ᵀ = γ_k (A′_{τ(k)} ⊕ E_{τ(k)}). As representations, (A_k ⊕ E_k)_k = A ⊕ ⊕_k S_k^m, where S_k has K at both vertices, arrow k equal to 1 and the others 0. The right side is (γ·A′)^τ ⊕ ⊕_k (γ_k S_{τ(k)})^m, and γ_k S_j ≅ S_j (rescale one vertex), so ⊕_k (γ_k S_{τ(k)})^m ≅ ⊕_j S_j^m. Krull–Remak–Schmidt gives A ≅ (γ·A′)^τ, a monomial equivalence. ∎

**Proposition 3.4 (position of the one-permutation cells).** Over F_q:
(a) Permutation code equivalence ≤ (GL, GL, S)-equivalence, and linear (monomial) code equivalence ≤ (GL, GL, Mon)-equivalence. In particular both are GI-hard (Petrank–Roth; Grochow–Qiao arXiv:1907.00309 §3.2).
(b) (GL, GL, Mon)-equivalence ≤ 3-TI. Hence both cells lie in NP ∩ coAM.

*Proof.* (a) A rank-k generator matrix G ∈ F_q^{k × n} with columns g_1, …, g_n becomes the k × 1 × n array (g_1, …, g_n). An (S)-equivalence is P g_{τ(j)} μ = g′_j with P ∈ GL_k, μ ∈ GL_1, i.e. G′ = μ P G Π, which says that the codes are permutation-equivalent (μP is invertible); conversely μ = 1 works. With monomial third mode, G′ = μ P G D Π, the monomial case. (b) D'Alconzo (Des. Codes Cryptogr. 2024; ePrint 2023/396), Theorem 8: d-tensor isomorphism with one monomial mode reduces to (2d − 1)-tensor isomorphism; d-TI reduces to 3-TI (Grochow–Qiao, quoted there as Theorem 1). TI is in NP ∩ coAM (Grochow–Qiao, Remark 3.4 as cited in our companion package). ∎

Whether 3-TI reduces to (GL, GL, Mon)-equivalence is **open**. D'Alconzo obtains TI-hardness of the one-monomial-mode problem only for d ≥ 4 (by T ↦ T ⊗ 1, Theorem 8 and the remark after it).

The remaining cells: (GL, GL, GL) is TI-complete (companion package BilinearSystemInstanceEquivalence, Theorem 1.1, with Grochow–Qiao); (GL, GL, 1), i.e. simultaneous equivalence of matrix tuples, is in P (Chistov–Ivanyos–Karpinski; Brooksbank–Luks), with or without right-hand sides (companion package, Proposition 2.1).

## 4. Lexicographic leaders in the one-permutation cells

Read a k × 1 × n array as the k × n matrix G and read G row by row; order F_q with 0 least and ω largest. LL(A) is the least word in the orbit.

**Theorem 4.1.** For every F_q, deciding LL(A) ≤_lex w for (GL, GL, S)-equivalence, and for (GL, GL, Mon)-equivalence, is NP-complete.

*Proof.* NP: guess the group element. Hardness from minimum distance (NP-complete over every F_q: Vardy for F_2, Austrin–Khot in general; these are the sources used in the companion package TensorLexLeaderNPComplete). For a code with rank-k generator matrix G, the first row of μ P G Π is μ times an arbitrary nonzero codeword (the first row of P is an arbitrary nonzero vector and G has independent rows), permuted; the number of leading zeros is at most n − wt(c), with equality for a suitable Π. So LL(G) begins with exactly n − d(C) zeros, and LL(G) ≤ 0^{n−w} ω^{kn − n + w} iff d(C) ≤ w. Monomial scalings do not change weights. ∎

So in these cells the lexicographic canonical form is NP-hard while the equivalence problem lies in NP ∩ coAM; as in the companion package, a polynomial-time Turing reduction from LL to the equivalence problem would collapse PH to Σ₂ᵖ (Schöning's lowness). For the all-permutation cell (graphs), the NP-hardness of the lexicographically first adjacency matrix is attributed to Babai and Luks (STOC 1983); we did not re-open it and claim nothing new there.

## 5. Point–line schemes at the degree-3 wall

A *scheme* is a finite incidence structure (points, declared lines, incidence). Isomorphism is incidence-preserving bijection of points and of lines.

**Proposition 5.1.**
(a) If every point lies on ≤ Δ lines and every declared line has ≤ ℓ points, with Δ, ℓ fixed, scheme isomorphism is in P. In particular the schemes of the degree-3 wall (every point on exactly 3 lines, lines of ≤ 8 points) have isomorphism in P.
(b) With point degree ≤ 2 and unbounded line size, scheme isomorphism (even restricted to schemes realisable in P²(K) over any infinite field K) is GI-complete.
(c) Given two realised configurations (finite point sets X, X′ ⊂ P²(K), K = ℚ or F_q, with their declared lines), deciding whether some g ∈ PGL_3(K) maps X onto X′ and declared lines onto declared lines is in P.

*Proof.* (a) The incidence graph (bipartite, with sides coloured) has valence ≤ max(Δ, ℓ); isomorphism of graphs of bounded valence is in P (Luks 1982). (b) Send a graph X to the scheme with a line L_v for each vertex and a point P_e for each edge, P_e ∈ L_v iff v ∈ e. Each point is on exactly 2 lines and two lines share at most one point; a point together with its two lines is an edge with its endpoints, so scheme isomorphisms are exactly graph isomorphisms. (Membership: incidence graphs.) Realisation: take lines L_v in general position (no three concurrent) over an infinite field and P_{uv} = L_u ∩ L_v. (c) If X has four points in general position, fix such a frame F ⊆ X; for each of the ≤ |X′|⁴ ordered 4-tuples of X′ in general position there is exactly one g sending F to it; test g(X) = X′ and the lines. Otherwise all points of X but at most one lie on one line ℓ (if a, b, c are non-collinear and two further points lie on two different side lines, or one lies off all three side lines, a frame appears). Then g is determined on ℓ by the images of three points of X ∩ ℓ (≤ |X′|³ choices) up to a remaining choice that does not move ℓ pointwise, and any such map on ℓ, together with the image of the extra point, extends to PGL_3(K); test each. ∎

Contrast: at the same wall, faithful realisability is equivalent to the existential theory of K (companion package DesarguesForcingAndTheConcurrenceWallAtThree). So the wall is invisible to isomorphism: hard realisability, polynomial-time isomorphism.

## 6. Self-check

- Theorem 1.1, ratio arcs: equations with one term have no ratio arc; their scalar is free, which is correct for both ℤ (colour |c|) and fields.
- Theorem 2.1: the exponent of every variable of a term is recorded either on the term vertex (even exponents) or on the lifts (odd exponents), so the image term has the σ-image exponent vector.
- Theorem 3.2(a): the hyperedge sets of different entries can coincide only if the entries are at the same position, since the fibres are distinct; so entries are recovered.
- Proposition 3.3: Krull–Remak–Schmidt holds for finite-dimensional representations of a quiver over any field. In the second part the expanded tuple has repeated proportional slices on purpose; the S-equivalence permutes all s(q − 1) slices.
- Proposition 3.4(a) needs rank-k generator matrices (standard input).
- Weakest points: Proposition 5.1(c), case analysis for degenerate configurations (only the near-pencil and collinear cases remain; both are low-dimensional); and the imported minimum-distance hardness in Theorem 4.1.

## References

L. Babai, E. M. Luks, Canonical labeling of graphs, STOC 1983. P. A. Brooksbank, E. M. Luks, Testing isomorphism of modules, J. Algebra 320 (2008). A. Chistov, G. Ivanyos, M. Karpinski, ISSAC 1997. G. D'Alconzo, Monomial isomorphism for tensors and applications to code equivalence problems, Des. Codes Cryptogr. (2024), ePrint 2023/396, Theorem 8. J. A. Grochow, Y. Qiao, Isomorphism problems for tensors, groups, and cubic forms: completeness and reductions, arXiv:1907.00309, §3.2. E. M. Luks, Isomorphism of graphs of bounded valence can be tested in polynomial time, J. Comput. System Sci. 25 (1982). E. Petrank, R. M. Roth, Is code equivalence easy to decide?, IEEE Trans. Inform. Theory 43 (1997). A. Vardy, IEEE Trans. Inform. Theory 43 (1997). P. Austrin, S. Khot, arXiv:1010.1481.
