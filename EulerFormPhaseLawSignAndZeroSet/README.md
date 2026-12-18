# The Euler-form phase law: the form fixes the walls, the problem picks the colours

**Status line.** Informal, for review.

## Summary

We test the proposal that the phase chart of a family of tensor shapes (finite / tame / wild, and the complexity and decidability attached to each phase) is the sign chart of an Euler (Tits) form, and that through weighted projective lines the same chart governs arithmetic. For **systems of tensors** in the sense of Futorny–Grochow–Sergeichuk (each tensor on its own vector spaces, spaces shared between tensors) we define the Euler polynomial q_H(n) = Σ n_v² − Σ_e Π_{v∈e} n_v. It is the index of the deformation complex of every representation (Prop. 1). It is invariant under a reflection group that contains both Bernstein–Gelfand–Ponomarev reflections and Sato–Kimura castling, and the reflections preserve orbits, stabilisers and moduli on concise loci (Thm 2). Its values on the positive orthant decide the finite / tame / wild trichotomy for every shape (Thm 3; Gabriel and Donovan–Freislich–Nazarova for quivers, Belitskii–Sergeichuk for order three). Its degree is the growth exponent of the number of moduli, which takes the values 0, 1, 2 or k (Thm 4), and this gives a size lower bound Ω(N^{d/3}) for every algebraic reduction from d-tensor isomorphism to 3-tensor isomorphism (Thm 5). For star quivers with loops, an explicit harmonic vector h satisfies 2q(h) = χ, the orbifold Euler characteristic of the matching weighted curve, and the least eigenvalue of 2I − A equals χ·y_c/⟨y,h⟩ (Thm 6). Over one orbifold we compare six charts (Thm 7). Representation type and decidability of the theory of modules follow the **sign** of χ, decidable exactly when χ ≥ 0 (Gregory; Prest; Geisler). Arithmetic finiteness also follows the sign (Darmon–Granville, Faltings, Siegel). Arithmetic **decidability**, conditional on effective abc, is open only on the **zero set** χ = 0 (Thm 8). The group algebra of the orbifold fundamental group follows neither. So the Euler form fixes the walls, which are common to all these charts, but not the values on either side of them. Several forms of the proposal are false or vacuous, and §9 lists them.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Deformation identity: q_H(dim M) = dim aut(M) − dim Def(M) for every representation of every shape. q_H is a quadratic (2-tensor) form only when every tensor has order 2 | PROVED |
| 2 | Reflection–castling law: s_v(n)_v = L_v(n) − n_v preserves q_H and gives a bijection of orbits on v-concise loci that keeps stabilisers and codimensions | PROVED (BGP and Sato–Kimura are the two special cases) |
| 3 | Trichotomy for systems of tensors: finite ⇔ q_H > 0 on ℕ^V∖0 ⇔ Dynkin quiver; tame ⇔ q_H ≥ 0 on ℕ^V and not finite ⇔ extended Dynkin quiver; wild ⇔ q_H < 0 somewhere on ℕ^V. Spectral form: finite / tame / wild ⇔ no tensor of order ≥ 3 and λ_max(A) < 2 / = 2 / otherwise | PROVED MODULO Gabriel, Donovan–Freislich–Nazarova, Drozd, Smith, Belitskii–Sergeichuk Thm 4.2 |
| 4 | The growth of modality is identically 0, then Θ(N), Θ(N²), Θ(N^k) as the shape is Dynkin, extended Dynkin, a wild quiver, or has largest tensor order k ≥ 3. For the format family m × a × b (m fixed) the exponents are 0, 1, 2 for m = 1, 2, ≥ 3, which are the signs of the Kronecker form a² + b² − mab | PROVED (tame upper bound modulo Donovan–Freislich–Nazarova) |
| 5 | Reduction blow-up: an algebraic reduction that reflects isomorphism, from shapes of top order k to shapes of top order k′ < k, needs output size Ω(N^{k/k′}). So d-TI → 3-TI needs Ω(N^{d/3}), and 3-tensors → any quiver needs Ω(N^{3/2}) | PROVED |
| 6 | Harmonic-vector identity: 2q_S(h) = χ = 2 − 2g − Σ(1 − 1/p_i), (2I − A)h = χ·e_c, λ_min(2I − A) = χ·y_c/⟨y,h⟩, for the star with g loops and arms of lengths p_i − 1 | PROVED (the trichotomy itself is classical) |
| 7 | Six charts over one orbifold: rep type of coh 𝕏 and decidability of Th(Λ-Mod) follow the sign of χ; finiteness of primitive solutions of Ax^p + By^q = Cz^r follows the sign of χ; the group algebra ℂ[π₁^orb] is finite / wild / wild, so it does not follow the sign | rows assembled PROVED MODULO cited results; group-algebra row PROVED here |
| 8 | Zero law. Under effective abc, deciding primitive solvability of Ax^p + By^q = Cz^r is open only for χ = 0 (p, q, r ∈ {(3,3,3), (2,4,4), (2,3,6)}), and deciding rational points on curves is open only for genus 1. Representation theory puts the undecidable phase on χ < 0, so the two decidability charts disagree there | PROVED MODULO effective abc (an announced input), Beukers, Darmon–Granville, Elkies |
| 9 | False or vacuous forms of the proposal: pointwise sign law, the "2-tensor" claim, isomorphism complexity, decidability of integral points, the hypersurface frontier, "zero set of some form" | PROVED (counterexamples) |
| 10 | Bilinear systems BLINᵣ: the sign law predicts β* = 3 | CONJECTURE (a real test: it fails if the residual pieces of BLIN₃ are decidable) |

---

## 0. Setting and conventions

A **shape** H = (V, E) is a finite set V of vertices (vector spaces) and a finite family E of hyperedges (tensors). Each e ⊆ V has |e| ≥ 2 distinct vertices, and repetition of hyperedges is allowed. Optionally each incidence (v, e) carries a variance ±. A representation of dimension n ∈ ℕ^V over a field K consists of U_v = K^{n_v} and tensors T_e ∈ R_e(n) = ⊗_{v∈e} U_v^{±}. We write Rep_H(n) = ⊕_e R_e(n) and G(n) = Π_v GL(U_v), and isomorphism is the G(n)-orbit relation.

- **Quivers** are the shapes in which every hyperedge has two vertices, with variances (−, +): an arrow s → t is Hom(U_s, U_t) = U_s^* ⊗ U_t. Loops are excluded except in §6, where they are treated separately.
- **Tensor formats** n₁ × ⋯ × n_d are the shapes with one hyperedge V = {1, …, d}.
- **Systems of tensors** in the sense of Futorny–Grochow–Sergeichuk (arXiv 1810.09219; directed bipartite graphs of tensors and spaces) are exactly these shapes.
- **Tensor diagrams** in the sense of Turner (arXiv 1705.03448) are the shapes in which every vertex (a wire) lies in at most two hyperedges (tensors).

The **Euler polynomial** is

  q_H(n) = Σ_v n_v² − Σ_e Π_{v∈e} n_v = dim G(n) − dim Rep_H(n).

Write a_k(n) = Σ_{|e|=k} Π_{v∈e} n_v. This is the diagonal value of the symmetric adjacency k-tensor of the hypergraph, so q_H = ‖n‖² − Σ_k a_k(n). For quivers a_2(n) = ½ nᵀAn, where A is the symmetric multi-adjacency matrix, and q_H is the Tits form ½ nᵀ(2I − A)n.

Let κ(n) be the dimension of the kernel of G(n) → GL(Rep_H(n)). It contains the scalars λ_v with Π_{v∈e} λ_v^{±1} = 1 on every hyperedge inside supp n. For a connected quiver support κ = 1. For a d-format with all n_i ≥ 1, κ = d − 1.

**Modality.** Following Vinberg, mod(n) = max_t (dim Rep_(t) − t), where Rep_(t) is the union of the orbits of dimension t. The growth function is Γ_H(N) = max_{|n| ≤ N} mod(n), with |n| = Σ n_v.

**Wild** means, as in Belitskii–Sergeichuk and Futorny–Grochow–Sergeichuk, that the problem contains the classification of pairs of square matrices up to simultaneous similarity. For quivers, finite, tame and wild are the classical notions over an algebraically closed field.

---

## 1. The Euler polynomial is the index of the deformation complex

**Proposition 1 (PROVED).** Let M ∈ Rep_H(n) and let 𝔤 = ⊕_v 𝔤𝔩(U_v). The infinitesimal action gives an exact sequence

  0 → aut(M) → 𝔤 → Rep_H(n) → Def(M) → 0,

where aut(M) is the kernel (the Lie algebra of Stab(M) in characteristic 0) and Def(M) is the normal space to the orbit. Hence

  dim aut(M) − dim Def(M) = q_H(n).

*Proof.* Apply rank–nullity to the middle map. ∎

For quivers, aut(M) = End(M) and Def(M) ≅ Ext¹(M, M), which is Ringel's identity q(dim M) = dim End M − dim Ext¹(M, M). So "q is the Ext-pairing of the category whose objects are the tensors" holds on the diagonal for every shape.

**Corollary 1.1.** mod(n) ≥ dim Def(M_generic) ≥ κ(n) − q_H(n).

**Proposition 1.2 (PROVED; the "2-tensor" form of the proposal is false beyond quivers).** If some hyperedge has k ≥ 3 vertices, q_H is not B(n, n) for any bilinear form B on ℤ^V, because along the ray t·1_e it is a polynomial of degree k in t. The object that governs the phases is the polynomial ‖n‖² − Σ_k a_k(n). Its top part is the symmetric adjacency k-tensor of the shape, so the Euler form of a tensor shape is itself a tensor of order max |e|, not a 2-tensor.

---

## 2. One reflection law for BGP reflections and castling

Call v **admissible** if all incidences at v have the same variance. This is automatic for unoriented shapes; for quivers it means v is a sink or a source. Put

  L_v(n) = Σ_{e∋v} Π_{u∈e∖v} n_u, s_v(n) = n with n_v replaced by L_v(n) − n_v.

Let H^v be H with the variances of every incidence of every hyperedge through v reversed. For quivers this reverses the arrows at v.

**Theorem 2 (PROVED).**
(a) q_H(s_v n) = q_H(n). So the group W_H generated by the s_v preserves q_H.
(b) Let 𝒰_n ⊆ Rep_H(n) be the open set of v-concise representations, those for which the map φ_v below is injective. There is a bijection between G(n)-orbits in 𝒰_n and G(s_v n)-orbits in 𝒰_{s_v n}(H^v). It preserves stabilisers up to isomorphism and codimensions of orbits. Hence generic modality, prehomogeneity, generic stabiliser dimension and the number of orbits on the concise locus are W_H-invariant.

*Proof.* (a) Each hyperedge contains v at most once, so q_H(n) = n_v² − n_v L_v(n) + R(n_{−v}), where L_v and R do not involve n_v. The substitution n_v ↦ L − n_v preserves n_v(n_v − L).

(b) Write X_e = ⊗_{u∈e∖v} U_u^{±} and W = ⊕_{e∋v} X_e, so dim W = L_v(n). The tensors at v together form one linear map φ_v : (U_v^{ε})^* → W, and Rep_H(n) = Hom((U_v^ε)^*, W) ⊕ R′, where R′ collects the hyperedges not through v. With G(n) = GL(U_v) × G′, the group GL(U_v) acts freely on the injective maps, so 𝒰_n / GL(U_v) ≅ Gr(n_v, W) × R′, G′-equivariantly. Hence G(n)-orbits in 𝒰_n correspond to G′-orbits in Gr(n_v, W) × R′. The projection Stab_{G(n)}(M) → G′ is injective (freeness) onto the stabiliser of the image, and codimensions agree because both sides differ by the free n_v²-dimensional factor. Taking annihilators is a G′-equivariant isomorphism Gr(n_v, W) ≅ Gr(L − n_v, W^*). The right-hand side is 𝒰_{s_v n}(H^v) / GL(K^{L−n_v}) × R′, since an injective map K^{L−n_v} → W^* = ⊕ X_e^* is precisely a v-concise representation of H^v at v. ∎

For a quiver at a sink or source this is the Bernstein–Gelfand–Ponomarev reflection (1973). For a single tensor format it is Sato–Kimura castling (1977): (n₁, …, n_d) ↦ (n₁, …, Π_{i<d} n_i − n_d). That castling preserves dim G − dim V is classical. What we add is only the common formulation for arbitrary shapes, at any admissible vertex, including vertices that lie in several tensors of different orders. We did not find it stated in this generality.

**Example.** For the 2 × 4 × 4 format, L₂ = 8, so s₂ fixes it (8 − 4 = 4). It is reflection-reduced, q = 4, κ = 2. It reappears in §9 as a counterexample.

---

## 3. The trichotomy for systems of tensors is the sign of q_H on the orthant

**Theorem 3.** Let K be algebraically closed and let H be a shape without loops. Exactly one of the following holds.

- **(F)** H is a disjoint union of Dynkin quivers (ADE) ⇔ q_H(n) > 0 for all 0 ≠ n ∈ ℕ^V ⇔ finitely many isomorphism classes in every dimension.
- **(T)** Every hyperedge has two vertices, every component is Dynkin or extended Dynkin, and at least one is extended ⇔ q_H ≥ 0 on ℕ^V and q_H(n) = 0 for some n ≠ 0 ⇔ tame and not finite.
- **(W)** Otherwise ⇔ q_H(n) < 0 for some n ∈ ℕ^V ⇔ wild.

**Spectral form.** Let A be the multi-adjacency matrix of the 2-element hyperedges. Then (F) ⇔ there is no tensor of order ≥ 3 and λ_max(A) < 2; (T) ⇔ there is no tensor of order ≥ 3 and λ_max(A) = 2; (W) ⇔ some tensor has order ≥ 3 or λ_max(A) > 2.

Status: PROVED MODULO Gabriel (finite ⇔ Dynkin), Donovan–Freislich and Nazarova (tame ⇔ extended Dynkin), Drozd (tame xor wild for quivers), Smith (graphs with λ_max ≤ 2), and Belitskii–Sergeichuk, Thm 4.2 (m × n × 3 arrays are wild; arXiv 0709.2488, checked in the source).

*Proof.*

*Order ≥ 3 makes q_H negative.* If |e| = k ≥ 3, take n = t·1_e. Then q_H(n) ≤ k t² − t^k, which is negative at t = 4, since 16k < 4^k for k ≥ 3.

*Quivers.* Here q_H(n) = ½ nᵀ(2I − A)n. Work componentwise; q is additive over components with disjoint supports. If λ_max(A) < 2, then 2I − A is positive definite, so q > 0 on every nonzero vector. If λ_max = 2, the component is extended Dynkin (Smith), and its null root δ ∈ ℕ^V satisfies q(δ) = 0. If λ_max > 2, the Perron vector x > 0 gives q(x) = ½(2 − λ)‖x‖² < 0. A positive rational approximation, scaled up, gives an integer n ∈ ℕ^V with q(n) < 0. With Smith's theorem, the three q-conditions match Dynkin, extended Dynkin and the rest. Gabriel, Donovan–Freislich–Nazarova and Drozd then give the representation types.

*Wildness for tensors of order ≥ 3.* Pick e with |e| = k ≥ 3 and three vertices v₁, v₂, v₃ ∈ e. Put n_{v₁} = a, n_{v₂} = b, n_{v₃} = 3, n_u = 1 on the other vertices of e, and n_u = 0 off e. Every hyperedge not inside e has a zero factor. Let Z be the class of representations with T_{e′} = 0 for every e′ ≠ e. Z is closed under G(n). Two members of Z are isomorphic iff their T_e are equivalent under GL_a × GL_b × GL_3 × (K^×)^{k−3}, and the extra scalars are absorbed into GL_3. So the classification of Z is the classification of a × b × 3 arrays up to equivalence, which is wild by Belitskii–Sergeichuk Thm 4.2. ∎

**Corollary 3.1 (consistency with Turner).** In a tensor diagram every space lies in at most two tensors. The order-2 part is then a quiver of maximal degree ≤ 2, hence of type A_n or Ã_n. Theorem 3 therefore gives: wild ⇔ some tensor has order ≥ 3. This is Turner's main theorem (arXiv 1705.03448). Turner also treats dangling wires and loops, and we have checked only the wild criterion against his paper.

**What Theorem 3 says about the proposal.** Across shapes the phase chart is the sign chart of the Euler polynomial on the positive orthant. Equivalently, it is the chart of (presence of order-≥3 tensors, sign of 2 − λ_max(A)). The only tame wall is the quiver wall λ_max = 2. As soon as a tensor of order ≥ 3 is present the shape is wild, so in shape space the tame wall exists only inside the quiver stratum.

---

## 4. Moduli growth: the degree of q_H is the exponent

**Theorem 4.** For H without loops, as N → ∞:
(F) Γ_H ≡ 0.
(T) N/c ≤ Γ_H(N) ≤ N (c = |δ| for an extended component).
(W, quiver) c₁N² ≤ Γ_H(N) ≤ |E|N².
(top order k ≥ 3) c₁N^k ≤ Γ_H(N) ≤ |E|N^k.

*Proof.*

*Upper bounds.* mod(n) ≤ dim Rep_H(n) = Σ_e Π_{v∈e} n_v ≤ |E|·N^{max|e|}.

*Lower bounds.* For (W) use Corollary 1.1: mod(n) ≥ −q_H(n). For a wild quiver Theorem 3 gives n₀ with q(n₀) < 0, so mod(t n₀) ≥ −t² q(n₀). For a hyperedge of order k, mod(t·1_e) ≥ t^k − k t².

*(T).* Lower bound: the representations ⊕_{i=1}^t R_{λ_i}, with R_λ the homogeneous regular simple of dimension δ and the λ_i distinct, form a t-parameter family of pairwise non-isomorphic representations of dimension tδ, so mod(tδ) ≥ t. Upper bound: by Donovan–Freislich–Nazarova, for each dimension β the indecomposables of an extended Dynkin quiver form finitely many points and one-parameter families. A representation of dimension n has at most |n| summands. So each Rep_(t) is covered by finitely many sets G·(image of a family of dimension ≤ |n|), and mod(n) ≤ |n|.

*(F).* There are finitely many orbits in each dimension, so mod = 0. ∎

**Corollary 4.1 (format families; the Kronecker wall).** Take the 3-format m × a × b with m fixed and a, b free.
- m = 1: finitely many orbits (rank). Exponent 0.
- m = 2: linear growth. Upper bound: by the Kronecker canonical form, orbits of pencils under GL_a × GL_b are given by discrete minimal indices and Jordan data together with at most min(a, b) eigenvalues. GL_2 only merges these orbits (Möbius action on eigenvalues), so mod ≤ min(a, b). Lower bound: the pencils (I, diag(λ₁, …, λ_n)) with distinct λ_i give n − 3 parameters modulo PGL_2.
- m ≥ 3: dim Rep − dim G = m t² − 2t² − m² at a = b = t, so growth is quadratic. For m = 3 the family is wild (Belitskii–Sergeichuk Thm 4.2).

The exponents 0, 1, 2 are the signs of the Kronecker form q_m(a, b) = a² + b² − mab on ℕ² (positive definite, semidefinite, indefinite). Adding GL_m to the group, which turns Kronecker modules into tensors, does not move the wall. **Complexity in each phase:** over 𝔽_q, isomorphism in m × a × b is in P for every fixed m. Enumerate GL_m(𝔽_q) (q^{m²} elements) and decide module isomorphism for the m-Kronecker quiver in deterministic polynomial time (Brooksbank–Luks; Chistov–Ivanyos–Karpinski, recall). So the isomorphism-complexity chart is constant while the classification chart has two walls. This "wild ≠ hard" point is folklore and is not claimed as new.

---

## 5. The degree of q_H obstructs reductions of small size

**Theorem 5 (PROVED).** Let K be algebraically closed. Let F : Rep_H(n) → Rep_{H′}(n′) be a morphism of varieties with F(M) ≅ F(M′) ⇒ M ≅ M′. Then mod_{H′}(n′) ≥ κ(n) − q_H(n). Consequently, if H has a hyperedge of order k, H′ has top order k′ < k, and |n| ≤ N, then |n′| ≥ c·N^{k/k′}. In particular:
- every algebraic reduction of d-tensor isomorphism to 3-tensor isomorphism that reflects isomorphism (Grochow–Qiao's gadget reductions are of this kind, recall) has output size Ω(N^{d/3});
- every such reduction of 3-tensors to representations of any quiver, matrix pairs included, has size Ω(N^{3/2}).

*Proof.* Let s = κ(n) − q_H(n). On a dense open Z₀ ⊆ Rep_H(n), G-orbits have dimension ≤ dim Rep_H(n) − s, and the G′-orbits of F(z) have constant dimension t′. Consider μ : G′ × Z₀ → Rep_{H′}(n′), (g, z) ↦ g·F(z). If g′F(z′) = gF(z), then F(z′) ≅ F(z), so z′ ∈ G·z. The fibre of μ therefore has dimension ≤ dim G·z + dim Stab_{G′}(F(z)) = dim G·z + dim G′ − t′. So the image S, a union of t′-dimensional orbits, has dim S ≥ dim Z₀ − dim G·z + t′ ≥ s + t′, which gives mod_{H′}(n′) ≥ s. Theorem 4 gives s ≥ N^k − kN² along n = t·1_e, and mod_{H′}(n′) ≤ |E′|·|n′|^{k′}. ∎

Belitskii–Sergeichuk prove that 3-tensors are not contained in matrix pairs at all. The second bullet is a quantitative weakening of their result by a two-line argument. The first bullet is, to our knowledge, a new size lower bound for the order-reduction step of the tensor-isomorphism class.

---

## 6. The harmonic vector: 2q(h) = χ

Let S = S_{g;p} be the star quiver: a centre c with g loops and t arms, arm i consisting of p_i − 1 vertices a_{i,1}, …, a_{i,p_i−1}, with p_i ≥ 2, any orientation. Its Tits form is q_S(x) = Σ_v x_v² − g x_c² − Σ_{edges} x_u x_w = ½ xᵀ(2I − A)x, where A_cc = 2g. Define

  h(c) = 1, h(a_{i,k}) = (p_i − k)/p_i, χ = χ_{g;p} = 2 − 2g − Σ_i (1 − 1/p_i).

**Theorem 6 (PROVED).**
(i) (2I − A)h = χ·e_c.
(ii) 2q_S(h) = χ.
(iii) With y > 0 the Perron eigenvector of A, λ_min(2I − A) = χ·y_c/⟨y, h⟩. So sign λ_min = sign χ. When χ = 0, ℓh with ℓ = lcm(p_i) is the integral null root.
(iv) Consequently (classical): S is Dynkin ⇔ χ > 0. S is extended Dynkin or the Jordan quiver ⇔ χ = 0, that is weights (2,2,2,2) → D̃₄, (3,3,3) → Ẽ₆, (2,4,4) → Ẽ₇, (2,3,6) → Ẽ₈, or g = 1 with t = 0. S is wild ⇔ χ < 0.

*Proof.* (i) The entries of h are affine along each arm, so (2I − A)h vanishes at interior arm vertices. At a tip, 2/p_i − 2/p_i = 0; when p_i = 2 the tip's neighbour is c, and 2·½ − 1 = 0. At the centre, (2 − 2g)·1 − Σ_i (p_i − 1)/p_i = χ.
(ii) hᵀ(2I − A)h = χ·h_c = χ. As a check, the identity 2q(x) = Σ_{edges}(x_u − x_w)² + Σ_v (2 − deg v)x_v² − 2g x_c² gives Σ_i [(p_i − 1)/p_i² + 1/p_i²] + 2 − t − 2g = χ.
(iii) A is nonnegative and irreducible, so its Perron vector y > 0 has eigenvalue Λ = λ_max(A), and λ_min(2I − A) = 2 − Λ. Then yᵀ(2I − A)h = (2 − Λ)⟨y, h⟩ = χ·y_c, and ⟨y, h⟩ > 0.
(iv) follows from (iii), Theorem 3, and, for loops, the representation type of quivers with loops (one vertex with one loop is tame; anything larger containing a loop is wild; Kac, recall). ∎

**The bridge.** For a weighted curve 𝕏 of genus g with weights p, Lenzing (arXiv 1612.02960, eqs. (2.2)–(2.3), checked in the source) shows that χ_𝕏 = 2⟨⟨𝒪, 𝒪⟩⟩, twice the averaged Euler form of coh 𝕏 at the structure sheaf, and that the sign of χ_𝕏 is spherical / parabolic / hyperbolic ↔ coh 𝕏 tame domestic / tame tubular / wild (for g = 0 this is Geigle–Lenzing). Theorem 6 is the combinatorial half: the same number is twice the Tits form of the star at an explicit vector. The spectral gap of the star is χ up to a positive factor.

---

## 7. Six charts over one orbifold: common walls, different colours

Fix weights (g; p), and for arithmetic take g = 0, t = 3, p = (p, q, r).

| Chart | χ > 0 | χ = 0 | χ < 0 | Source |
|---|---|---|---|---|
| R1. representation type of coh 𝕏 (canonical algebra) | tame domestic | tame tubular | wild | Geigle–Lenzing; Lenzing 1612.02960 |
| R2. Th(Λ-Mod), Λ concealed canonical of type p, k recursive algebraically closed | decidable | decidable | undecidable | Gregory, arXiv 1603.03284, Cor. 9.3 (tubular decidable; domestic via Prest; wild via Lenzing–Meltzer strictly wild + Prest 1996) |
| R2′. Th of modules over the star / loop quiver S_{g;p} | decidable | decidable | undecidable | Prest, Geisler (tame hereditary); Prest 1996 (wild hereditary); Baur (4-subspace decidable, 5-subspace undecidable: χ = 2 − t/2); k⟨x,y⟩ undecidable (Baur, Prest; as quoted in arXiv 1612.02497) |
| R3. ℂ[π₁^orb]-modules | finite | wild | wild | Proposition 7.1 |
| A1. primitive solutions of Ax^p + By^q = Cz^r | none or infinitely many | both occur | always finitely many | Beukers 1998; Darmon–Granville 1995 (recall); (3,3,3): C = 1 none, 17³ + 37³ = 6·21³ |
| A2. decidability of A1 (input A, B, C) | decidable | open (genus one) | decidable under effective abc | Beukers (recall); Theorem 8 |

**Proposition 7.1 (PROVED; the group-algebra chart is not the sign chart).** Let Γ = π₁^orb.
- χ > 0: Γ is finite, so ℂ[Γ] is semisimple with finitely many simples (finite type).
- χ = 0: Γ contains ℤ² with finite index (Bieberbach, recall). ℂ[ℤ²]-modules supported at (1, 1), via x ↦ 1 + A and y ↦ 1 + B, are exactly the pairs of commuting nilpotent matrices up to simultaneous similarity. Gelfand–Ponomarev proved this problem contains the classification of matrix pairs (as quoted in Futorny–Grochow–Sergeichuk §1.1).
- χ < 0: Γ contains a finite-index surface group π₁(Σ_h), h ≥ 2 (Bundgaard–Nielsen, Fox; quoted in Lenzing 1612.02960, Prop. 8). It surjects onto the free group F₂, and inflation is fully faithful. F₂-modules contain the pairs (I + X, I + Y) with X, Y nilpotent, which already contain all matrix pairs by the nilpotent construction in Futorny–Grochow–Sergeichuk, Example 1.1.
- From a normal finite-index subgroup Γ′ to Γ: Ind multiplies dimension by [Γ : Γ′], and Res Ind M ≅ ⊕_{g∈Γ/Γ′} M^g (Mackey). With Krull–Schmidt over Γ′, Ind is finite-to-one on isomorphism classes. The argument of Theorem 5, with finite fibres, carries the r² + 1-parameter family of r × r matrix pairs into Γ-modules of dimension O(r). So ℂ[Γ] has quadratic modality growth: it is not tame, and it contains matrix pairs up to finite ambiguity. ∎

**Reading.** All six rows are constant on the three strata of sign χ. Where a row is not fully known, the known values are still constant on each stratum. The Euler form therefore fixes the **walls** of every chart. The **colouring** depends on the problem:
- R1 and R2 use the sign law: the hard phase is χ < 0.
- R3 is hard on χ ≤ 0: it is finite only where χ > 0.
- A1 uses the sign law for finiteness.
- A2 uses the zero law: the hard phase is χ = 0 (§8).

The orbifold Euler characteristic also controls R3 (finite group / virtually ℤ² / contains a surface group), but on module categories that gives finite / wild / wild. Only the derived category of the curve, coh 𝕏, has the tame–tame–wild colouring.

---

## 8. The zero law for arithmetic decidability

**Theorem 8 (PROVED MODULO an effective abc inequality with explicit constants; this is an announced input, not an established theorem).**

(a) For p, q, r ≥ 2 with s := 1/p + 1/q + 1/r < 1 there is a computable bound on all primitive solutions of Ax^p + By^q = Cz^r. So primitive solvability is decidable for every hyperbolic signature.

(b) The genus chart for rational points on curves over ℚ: genus 0 is decidable unconditionally (Hasse–Minkowski plus the conic case). Genus ≥ 2 is decidable under effective abc over number fields (Elkies's Belyi-map argument needs abc over the field of definition of the Belyi map, recall). Genus 1 is open. So the undecided set is {χ = 2 − 2g = 0}.

(c) Together with Beukers for χ > 0 (recall): under effective abc, the undecided signatures (p, q, r) of the generalised Fermat family are contained in χ = 0, namely {(3,3,3), (2,4,4), (2,3,6)}, and each of those instances is a genus-one rational-point problem.

*Proof of (a).* Put a = Ax^p, b = By^q, c = Cz^r, with gcd(x, y, z) = 1, and g = gcd(a, b). Take a prime ℓ | g. If ℓ ∤ ABC, then ℓ divides x, y and z, which is impossible. If ℓ | ABC, then one of x, y, z, say x, is prime to ℓ, so v_ℓ(g) ≤ v_ℓ(a) = v_ℓ(A); similarly in the other cases. Hence g ≤ |ABC|. Apply abc to a/g + b/g = c/g with M = max(|a|, |b|, |c|):

  M/g ≤ K(ε)·rad(abc)^{1+ε} ≤ K(ε)·(|ABC|·|xyz|)^{1+ε} ≤ K(ε)·(|ABC|·M^{s})^{1+ε},

using |x| ≤ M^{1/p} and the analogous bounds. Choose ε with s(1 + ε) < 1. Then M^{1−s(1+ε)} ≤ K(ε)·|ABC|^{2+ε}, which is an effective bound. A finite search decides solvability. ∎

**Comparison.** On χ < 0, representation theory is undecidable (R2) while arithmetic is decidable under effective abc (A2). On χ = 0 the roles reverse: tubular module theory is decidable (Gregory) while genus-one arithmetic is open. The proposal "the decidability chart of the arithmetic family is the decidability chart of the category" is therefore **false** on both non-positive strata. The weaker statement "the arithmetic decidability frontier lies on the zero set of the Euler form" holds for curves and the generalised Fermat family, conditionally on effective abc. Heuristically: wild means too many objects, which interprets arithmetic; hyperbolic means too few points, which gives finiteness and hence decidability once heights are effective; the zero set is where a finitely generated group of unknown rank lives, on both sides of the dictionary (the tubes of a tubular family are indexed by slopes in ℚ ∪ {∞}).

**Further evidence (from earlier published analyses; not proved here).** The residual undecided cores reported for quadratic systems in four unknowns and for BLIN₃ under effective abc are genus-one or log Calabi–Yau pieces, that is, K = 0. This is consistent with the zero law beyond curves. We state that extension only as Conjecture Z below.

---

## 9. Forms of the proposal that are false or vacuous

**F1. Pointwise sign law (FALSE).** For a fixed shape, the phase of a dimension vector is not the sign of q_H(n). Three counterexamples:
- Kronecker quiver Ã₁: q(1,1) = q(2,2) = 0, but the generic modality is 1 and 2 respectively.
- D̃₄ with a path c–a₁–u–w attached: n = δ + e_w has q = 1 > 0 and modality 1.
- The 2 × 4 × 4 format has κ − q = 2 − 4 < 0, which predicts no moduli, yet a generic pencil det(sA + tB) has four roots, so there is one modulus (cross-ratio) and the format is not even prehomogeneous, although dim G_eff = 34 > 32 = dim V.

The law of Theorem 3 is global over the orthant, not pointwise.

**F2. "The Euler form is a 2-tensor" (FALSE beyond quivers).** See Proposition 1.2. The correct object has the order of the largest tensor in the shape.

**F3. Isomorphism complexity (FALSE; folklore).** Quiver isomorphism is in P in every phase. The jump to TI-completeness is at order 3 (Grochow–Qiao, recall), so it follows the **degree** of q_H, not its sign.

**F4. Decidability of integral points (FALSE as a sign law).** For an affine curve of genus g with s points at infinity, finiteness is exactly χ° = 2 − 2g − s < 0 (Siegel), a sign law. But decidability holds unconditionally for g ≤ 1 (Baker; Baker–Coates, recall), across χ° = 1, 0, −1, …, and is open for g ≥ 2. The level χ° = −2 contains both (0, 4) (decidable) and (2, 0) (open), so the known chart is not even a function of χ°.

**F5. Hypersurfaces.** The sign of K for degree d in n variables changes at d = n. The known decidability frontier (Birch's circle method, n > (d − 1)2^d for nonsingular forms) is exponentially deep inside the Fano region. Cubic surfaces (d = 3, n = 4) are Fano and still undecided. The zero law is a statement about curves.

**F6. "The frontier is the zero set of an Euler-type form" (VACUOUS without a fixed form).** Any one-parameter threshold t* is the zero set of n − t*. Any finite set of cells {c_j} ⊂ ℤ^k is the zero set of Π_j Σ_i (n_i − c_{j,i})². So the statement has content only when the form is the Euler form of a category attached to the problem independently of the chart.

Applied to the decidability frontier of D. Ganz, Hexagon 2612.00860:
- All rows except point–line realisability are one-parameter, so the question is vacuous for them.
- **Point degree Δ ≤ 2 | Δ = 3.** Concurrence of three lines is the vanishing of the 3 × 3 determinant, a trilinear form. So the wall Δ = 2 | 3 is the wall where the incidence shape acquires a tensor of order 3, the **degree** wall of q_H. It is the same wall that separates quivers from 3-tensors in Theorems 3–5. This is an observation that renames the content of Mnëv–Sturmfels universality, not a new theorem.
- **Function rings and real dimension, d = 1 | 2.** These are global-dimension 1 | 2 walls (where an Euler form has two terms versus three), not sign walls. Again an observation.
- **BLINᵣ.** See Conjecture B.

---

## 10. Conjectures and open questions

**Conjecture B (sign law for bilinear systems).** For bilinear systems over ℤ with r left unknowns, the decidability threshold is β* = 3. This is the Kronecker wild threshold: q_r(a, b) = a² + b² − rab is indefinite exactly when r ≥ 3. Known: r = 1 (finite phase, linear algebra over ℤ) and r = 2 (tame phase, Kronecker pencils; decidable, NP-hard) are decidable; r ≥ 12 is undecidable (Ganz 2612.00860); r = 4 is undecidable under Sun's Conjecture 1.1. This is a genuine test. Earlier analyses reduce BLIN₃ under effective abc to log-special pieces ⊕ the genus-one oracle. If those pieces are decidable, the conjecture fails and the zero law wins for this row.

**Conjecture Z (zero law beyond curves).** For Diophantine families whose members have bounded dimension, under effective abc, the undecided cells lie on K = 0 (genus one, log Calabi–Yau). F5 shows this needs more than abc in dimension ≥ 2, so the conjecture is meant relative to the known height machinery.

**Open questions.**
1. Prest's conjecture (decidable ⇔ tame for finite-dimensional algebras over suitably recursive fields) remains open in general. A search of arXiv to December 2026 found no resolution. Known: hereditary algebras; concealed canonical algebras (Gregory); controlled wild ⇒ undecidable (Gregory–Prest, J. LMS 2016); a cartesian-logic reformulation of "wild ⇒ undecidable" (Lambert, arXiv 1612.02497).
2. What is the first-order theory of representations of a shape with a 3-tensor, as a multi-sorted structure with a trilinear map? Is it undecidable, interpreting 3-Kronecker modules?
3. Is the bound Ω(N^{d/3}) of Theorem 5 attained by any reduction from d-TI to 3-TI?
4. Does the harmonic vector h of Theorem 6 lift to Lenzing's averaged structure sheaf, as an identity in K₀(coh 𝕏)?
5. Does Theorem 2 give a Kac-type theorem for systems of tensors: is the set of dimension vectors with a dense orbit a union of W_H-orbits of reflection-reduced vectors, with an explicit fundamental region?

---

## Credits

- P. Gabriel; P. Donovan and M. R. Freislich; L. A. Nazarova; Yu. A. Drozd; J. H. Smith (graphs with spectral radius ≤ 2); V. Kac (root systems and quivers, including loops).
- I. N. Bernstein, I. M. Gelfand and V. A. Ponomarev (reflection functors); M. Sato and T. Kimura (castling).
- G. R. Belitskii and V. V. Sergeichuk, *Complexity of matrix problems*, arXiv 0709.2488; V. Futorny, J. A. Grochow and V. V. Sergeichuk, *Wildness for tensors*, arXiv 1810.09219; J. Turner, *A finite-tame-wild trichotomy theorem for tensor diagrams*, arXiv 1705.03448; I. M. Gelfand and V. A. Ponomarev (commuting nilpotent pairs).
- W. Geigle and H. Lenzing (weighted projective lines); H. Lenzing, *Weighted projective lines and Riemann surfaces*, arXiv 1612.02960; H. Lenzing and H. Meltzer; H. Lenzing and J. A. de la Peña.
- W. Baur; M. Prest; G. Geisler; L. Gregory, *Decidability of theories of modules over tubular algebras*, arXiv 1603.03284 (Proc. LMS); L. Gregory and M. Prest, arXiv 1411.3221; M. Lambert, arXiv 1612.02497.
- J. A. Grochow and Y. Qiao (tensor isomorphism completeness); P. A. Brooksbank and E. M. Luks; A. Chistov, G. Ivanyos and M. Karpinski.
- H. Darmon and A. Granville; F. Beukers; N. Elkies (abc ⇒ Mordell); A. Baker and J. Coates; C. L. Siegel; G. Faltings; B. J. Birch.
- D. Ganz, Hexagon 2612.00860 (decidability frontier) and Hexagon 2612.03193 (changing the domain).
- Effective abc is used only as an announced input and is named wherever it is used.
