# Proofs

QZ = Qiao–Zhang manuscript (3 Nov 2026). The black boxes are stated in the form we use. The statements were checked against the manuscript text.

- **QZ Thm 9.1.** For groups G, H of order N given by Cayley tables, the coset Iso(G,H) can be computed in poly(N). The output is one isomorphism and generators of Aut(G), as permutations of G.
- **QZ Thm 9.3 (Def 27, Algorithm 9.13 output convention).** Input:
  - a prime p and a table group Q of order n;
  - F_p-spaces M, M′ of dimension a, with representations ρ, ρ′ given on a generating set of Q;
  - a permutation group Γ ≤ Sym(Ω) given by generators, with a homomorphism ψ: Γ → Aut(Q) given on those generators.

  Output: either emptiness, or (φ₀, g₀) and generators of the full source stabiliser K = {(u,g) ∈ GL(M) × Γ : uρ(q) = ρ(ψ_g q)u for all q ∈ Q}. The set of all pairs (φ, g) with φρ(q) = ρ′(ψ_g q)φ for all q is then (φ₀, g₀)K. Time p^{O(a)}·poly(InSize). Here InSize includes the table of Q, so it is poly(n, a, |Ω|, number of generators).
- **QZ Thm 7.3.** Given G₁, G₂ ≤ GL(W) by generators and u, v ∈ GL(W), it computes uG₁ ∩ vG₂ as emptiness or w(G₁ ∩ G₂) (a witness and generators). Time p^{O(d)}·poly(InSize), and q^{O(n)}·poly for W = F_q^n.

Throughout, N = |G|.

## Preprocessing

From generators g₁,…,g_s of G ≤ GL_a(q), list all elements by closure. Breadth-first search multiplies by the generators and stores the matrices in a dictionary. This takes N·s matrix products, and from it we read off the Cayley table of G. Do the same for H. If |G| ≠ |H|, then G and H are not conjugate.

## Theorem A

**Claim.** Over F_p, the transporter T(G,H) = {x ∈ GL_a(p) : xGx⁻¹ = H} and N_{GL_a(p)}(G) are computable in p^{O(a)}·poly(N, s).

*Proof.*

1. Apply QZ 9.1 to the tables of G and H. If G ≇ H, then T(G,H) = ∅. Otherwise we obtain an isomorphism β: G → H and generators of Aut(G) as permutations of the set G.
2. Set up a 9.3 instance:
   - Q = G with its table;
   - M = M′ = F_p^a;
   - ρ = the inclusion G ↪ GL_a(p);
   - ρ′ = (inclusion of H) ∘ β;
   - Γ = Aut(G) ≤ Sym(G), with ψ the identity.

   All data have size poly(N, a, log p).
3. **Correctness.**
   - (⇐) Let (x, α) be a solution, so xgx⁻¹ = β(α(g)) for all g ∈ G. Since β∘α: G → H is a bijection, xGx⁻¹ = H.
   - (⇒) Let xGx⁻¹ = H. Then c_x: g ↦ xgx⁻¹ is an isomorphism G → H. Hence α := β⁻¹∘c_x ∈ Aut(G), and (x, α) is a solution.

   So T(G,H) is the projection of the solution set to the GL(M) factor. Projecting the coset (φ₀, α₀)K gives φ₀·π₁(K).
4. **The projected group.** π₁(K) = {u : ∃ α ∈ Aut(G), ugu⁻¹ = α(g) ∀g} = {u : uGu⁻¹ = G} = N_{GL_a(p)}(G). The second equality uses that conjugation by u, restricted to G, is then an automorphism. The projections of the returned generators of K generate π₁(K).
5. **Time.** p^{O(a)}·poly(InSize) by QZ 9.3, plus poly(N) for QZ 9.1 and the preprocessing. ∎

## Theorem A′ (over F_q, q = p^f)

View F_q^a as F_p^{fa}. Let ω ∈ GL_{fa}(p) be multiplication by a primitive element of F_q^×. Let C = ⟨c⟩ be cyclic of order q−1.

**Instance.**
- Q = G × C, with its table of order (q−1)N.
- ρ(g, c^i) = g ω^i and ρ′(g, c^i) = β(g) ω^i. Both are homomorphisms into GL_{fa}(p), because G and H consist of F_q-linear maps, which commute with ω.
- Γ = Aut(G) ≤ Sym(G), extended to Sym(Q) by acting trivially on the C coordinate, with ψ_α = α × id_C.

**Solutions.** A pair (φ, α) is a solution iff φ g ω^i φ⁻¹ = β(α(g)) ω^i for all g, i.
- Taking g = 1, i = 1 gives φωφ⁻¹ = ω. So φ commutes with ω, hence φ is F_q-linear: φ ∈ GL_a(q).
- Taking i = 0 gives the conjugacy condition of Theorem A.
- Conversely, an F_q-linear x with xGx⁻¹ = H gives the solution (x, β⁻¹∘c_x).

So the projection to the first factor is the GL_a(q)-transporter, and π₁(K) = N_{GL_a(q)}(G).

**Time.** p^{O(fa)}·poly((q−1)N) = q^{O(a)}·poly(N), using q ≤ q^a. ∎

## Theorem C (conjugacy inside a prescribed K ≤ GL_a(q))

By A′, T(G,H) = x₀·N with N = N_{GL_a(q)}(G) given by generators. The K-transporter is

  {x ∈ K : xGx⁻¹ = H} = x₀N ∩ K = x₀N ∩ 1·K.

QZ 7.3 computes this coset intersection in q^{O(a)}·poly, as emptiness or w(N ∩ K). Here N ∩ K = N_K(G). ∎

Examples. For K = Sp_a(q), O_a(q), the monomial group, or a parabolic, generators of K are written down directly.

## Theorem B (TI-hardness)

**Construction.** Let T ∈ F^{n₁}⊗F^{n₂}⊗F^{k} be a 3-tensor over F = F_q. By Grochow–Qiao (1907.00309, Observation 6.2) we may assume T is non-degenerate in all three modes, at polynomial cost. Let X₁,…,X_k ∈ M_{n₁×n₂}(F) be its slices along the third mode, and S = S_T their span. Non-degeneracy gives:
- dim S = k;
- Σ_{X∈S} im X = F^{n₁};
- ∩_{X∈S} ker X = 0.

For non-degenerate T, T′ of the same format, T ≅ T′ iff L S_T R⁻¹ = S_{T′} for some L ∈ GL_{n₁}, R ∈ GL_{n₂}. Indeed, the third-mode change of basis is exactly a change of basis of the slice space.

Put a = n₁ + n₂ and N(X) = [[0, X],[0, 0]] ∈ M_a(F). Note N(X)N(Y) = 0. Let

  A_T = {I + N(X) : X ∈ S_T} = ⟨I + N(X₁), …, I + N(X_k)⟩.

Since (I + N(X))(I + N(Y)) = I + N(X+Y), this is an elementary abelian p-group of order q^k. Its generators are computed in polynomial time.

**(⇐)** If L S_T R⁻¹ = S_{T′}, then x = diag(L, R) satisfies x(I + N(X))x⁻¹ = I + N(LXR⁻¹), so xA_T x⁻¹ = A_{T′}.

**(⇒)** For a subgroup A of this shape, define W_A = Σ_{a∈A} im(a − I) and K_A = ∩_{a∈A} ker(a − I).
- W_A = (Σ im X) ⊕ 0 = F^{n₁} ⊕ 0.
- K_A = F^{n₁} ⊕ (∩ ker X) = F^{n₁} ⊕ 0.

If xA_T x⁻¹ = A_{T′}, then x(a − I)x⁻¹ = xax⁻¹ − I, so x W_{A_T} = W_{A_{T′}}. Hence x preserves U = F^{n₁}⊕0 and has the form x = [[L, Y],[0, R]] with L, R invertible. A direct product gives

  x N(X) x⁻¹ = [[0, LXR⁻¹],[0, 0]].

So x A_T x⁻¹ = A_{T′} forces L S_T R⁻¹ = S_{T′}, that is, T ≅ T′. ∎

**Relation to Grochow–Qiao.** The F-span of A_T is the algebra F·I + N(S_T). Its radical N(S_T) squares to zero and its semisimple quotient is F. Moreover A_T = {b ∈ span : b − I ∈ rad}. So x conjugates A_T to A_{T′} iff x conjugates the two algebras. This is the one-dimensional-semisimple-part case of their matrix algebra conjugacy, and Theorem B is its group form.

## Theorem D (codes)

**Monomial equivalence.** Let C, C′ ≤ F_q^n have the same dimension k.
- Let Mon_n(q) ≤ GL_n(q) be the monomial group. It is generated by two permutation matrices and diag(ω, 1, …, 1).
- Choose h ∈ GL_n(q) with hC = C′ (extend bases). Then {g ∈ GL_n(q) : gC = C′} = h·P_C, where P_C is the stabiliser of C. P_C is a parabolic subgroup, and its generators are written down in an adapted basis.
- The monomial transporter is Mon_n(q) ∩ hP_C = 1·Mon_n(q) ∩ h·P_C. QZ 7.3 computes it in q^{O(n)}·poly, with the intersection Mon_n(q) ∩ P_C (the monomial automorphism group) as stabiliser.

**Permutation equivalence.** Replace Mon_n(q) by the permutation matrices.

**Semilinear equivalence.** Work over F_p in GL_{fn}(p). Use the group generated by Mon_n(q) and the coordinatewise Frobenius, and the F_p-stabiliser of C. All of these are F_p-linear. The cost is p^{O(fn)} = q^{O(n)}.

**Alternative.** QZ Cor 7.10 with M trivial and H = Mon_n(q) transports im f = C to im g = C′ directly. ∎

## What was checked in QZ

- Thm 7.3's proof from Thm 7.1 was read in full. It is correct as a reduction.
- Def 27 and the output convention of Algorithm 9.13 match the use above, including the full source stabiliser in GL(M) × Γ.
- The radical-layer recursion (B1–B2, R1–R3) is the standard argument. A twisted intertwiner preserves the module radical, the diagonal blocks are compared first, and the off-diagonal block changes by a coboundary. Our results take Prop 9.17 (semisimple terminal case) and Thm 9.2 (first-cohomology transport) on trust.
