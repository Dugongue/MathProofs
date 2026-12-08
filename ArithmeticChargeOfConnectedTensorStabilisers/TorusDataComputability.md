# Computability of the coradical torus data, rational components, and the resulting class over Q

Status: informal, for review. Written proof, not independently audited. Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (arXiv 2306.03135) remains open. No announced statement is used.

This update addresses the weakest step of Theorem 3′ and Corollary 3b in [Proof.md](Proof.md). Those results assumed explicit data: a splitting field of the coradical torus D̃ with its Galois lattice, the real sign characters, and representatives of the components of Aut T that carry K-points. Here we determine which of these data are computable in deterministic polynomial time, which depend on a splitting degree, where integer factoring (Rónyai's barrier) enters and where it does not, and what is left.

Notation follows Proof.md. K is a number field given by a power basis, and N is the input size. G = Stab(T) ⊆ GL(V) × GL(W) × GL(Z) =: GL^3 acts on 𝒱 := V ⊕ W ⊕ Z. G^0 = U ⋊ L with Levi subgroup L, and Z_L := Z(L)^0 is the central torus of L. Write L' = [L, L], D = L/L' (the coradical torus), Γ = Gal(K̄/K), and δ for the determinant triple.

## Summary

| # | Statement | Status |
|---|---|---|
| L1 | **Lie data in deterministic polynomial time, no integer factoring.** Der T; its radical; the Lie algebra u of R_u(G^0); a Levi subalgebra s; the Lie algebra z of the central torus of a Levi subgroup; a Cartan subalgebra of l = s ⊕ z (a maximal K-torus H ⊇ Z_L of L); the étale algebra E = K[z] and its field factors; the K-simple ideals of s and their centroids; the associative envelope A of l in End 𝒱, its simple components A_k and their centres Z_k; for each real place, the real type of each A_k (by trace-form signatures); and the lattice Λ^0. | PROVED (cited algorithms) |
| L2 | **Canonical splitting field.** The splitting field of D equals that of Z_L. It is the Galois closure M_Z of the field factors of E = K[z]. One can decide e_Z := [M_Z : K] ≤ B, and compute M_Z when it holds, in time poly(N, B). Always e_Z ≤ ∏_j (dim E_j)!, and e_Z ≤ 2^r r! for r = dim Z_L ≥ 11. The bound m! is attained by field multiplication tensors with Galois group S_m. | PROVED |
| L3 | **Full torus data in time poly(N, e_H).** Given any maximal K-torus H of L with splitting field M_H, e_H = [M_H : K], the Γ-root datum of (L, H), an explicit z-extension L̃ = (L^{sc} × Z_L × P)/μ̂, the Γ-lattice X^*(D̃), the character δ̃ and a Galois splitting field of D̃ of degree ≤ e_H are computable in time poly(N, e_H). So Theorem 3′ holds with "explicit data" replaced by "a maximal K-torus with e_H ≤ poly(N)", apart from the real sign subgroups (L5). Always e_H ≥ e_Z. e_H can exceed the canonical data size super-polynomially: for a GL_n in hidden coordinates the canonical data are trivial, while a generic Cartan subalgebra has e_H = n!. | PROVED |
| L4 | **Torus-free class.** Suppose L is the image of B = ∏_i GL_1(A_i) (A_i explicit semisimple algebras) under a homomorphism with quasi-trivial toral kernel, and δ is a monomial in N_{Z_{ik}/K} ∘ Nrd. Examples: L equal to the unit group of its own envelope, a decidable condition, and matrix-multiplication tensors over central simple algebras. Then δ(G^0(K)) is one TI query over the Galois closure of the centres. The real conditions follow from Hasse–Schilling–Maass plus signatures. No maximal torus, no splitting of any A_i, and no integer factoring are needed. | PROVED |
| L5 | **Real sign subgroups.** H_v is trivial if K is totally imaginary or G^0 is solvable, and is given by L4 in the torus-free class. In general it is a finite computation in an elementary abelian 2-group of rank ≤ dim D̃ (Borel–Tits, Borovoi), with polynomial running time not established. | PARTIAL |
| L6 | **Where integer factoring enters.** Nowhere in L1–L5. Rónyai's barrier (zero divisors and explicit isomorphisms with matrix algebras) enters only (i) to shrink e_H by finding split or small maximal tori, which L4 makes unnecessary in its class, and (ii) to produce explicit transporters or component representatives for algebra-type tensors (search). | PROVED (as a statement about the algorithms) |
| L7 | **Rational components.** Π_K = ker(π_0(G)(K) → H^1(K, G^0)). (a) With a rigidifier (a K-rational mark X with Stab_G(X) = G^0, together with the translates γX), each component is one TI query. (b) Producing component representatives contains TI search as a special case (swap components), so Corollary 3b's input is at least as hard as search. (c) Only Q_Π := δ(G(K))/δ(G^0(K)) matters: a finite abelian quotient of Π_K with ≤ log_2 \|Π_K\| generators, giving \|Q_Π\| queries. \|Π_K\| itself is not polynomially bounded (T^{⊕k} has S_k). (d) Over Q, for strongly rigid tensors (the generic core), given one ordinary transporter, TI_SL is an n-th-power test. So over Q the generic core of OQ 1.9 is exactly TI search, unlike over F_q. | PROVED (a, b at the level of tensor systems; c, d) |
| L8 | **Resulting class over Q.** Deterministic TI_SL ≤ TI with \|Q_Π\| queries, with no integer factoring, holds for every T with: [S] an ordinary transporter computable (or supplied by a TI search oracle); [C] Q_Π representatives computable, e.g. G connected, or a rigidifier with translates plus [S]; [D] e_H ≤ poly(N) for a computed maximal K-torus, or G^0 solvable with e_Z ≤ poly(N), or the torus-free class with centre closures of poly degree; [R] K totally imaginary, or G^0 solvable, or the torus-free class. The remaining hinges are exactly: search over Q, rational components without a rigidifier, the splitting degree (which contains the non-Galois norm question of the norm-chain package), and the real-form computation. | PROVED relative to the stated hypotheses |

## 1. Lie data (L1)

Every step below is linear algebra over K, polynomial factorization over number fields, or real root isolation. Polynomial factorization over number fields is deterministic polynomial time (A. K. Lenstra 1983; Landau 1985) and needs no integer factoring.

1. **Der T.** A linear system in (A, B, C). In characteristic 0, Der T = Lie G, so Der T is an *algebraic* Lie algebra.
2. **Radical.** For a Lie algebra in characteristic 0, rad g is the orthogonal complement of [g, g] for the Killing form (Bourbaki, Lie I §5.5). This is linear algebra.
3. **u = Lie R_u(G^0).** For an algebraic linear Lie algebra, Lie R_u(G) is the set of nilpotent elements of rad g. Let A_r be the associative algebra generated by rad g and 1. By Lie's theorem rad g is triangularisable over K̄. Hence A_r/J(A_r) is commutative, and the nilpotent elements of rad g are rad g ∩ J(A_r). In characteristic 0, J(A_r) is the radical of the trace form (Dickson's criterion), again linear algebra.
4. **Levi subalgebra s.** de Graaf's algorithm solves a sequence of linear systems (de Graaf, *Lie Algebras: Theory and Algorithms*, 2000, §4.13). It runs in polynomial time over K.
5. **The central torus z.** Let c = c_{rad g}(s). Since s acts completely reducibly on rad g, rad g = c ⊕ [s, rad g] with [s, rad g] ⊆ u. Hence c + u = rad g. Next, c is algebraic, being the centraliser of an algebraic subalgebra. Take a Cartan subalgebra h_c of c (de Graaf–Ivanyos–Rónyai 1996: deterministic polynomial time over large fields, in particular over number fields). Put t = span{(b)_s : b in a basis of h_c}, where x ↦ x_s is the semisimple part. On a nilpotent linear Lie algebra, x ↦ x_s is linear, because x_s acts on each generalised weight space by a linear function of x. Since h_c is algebraic, t ⊆ h_c, and t is the maximal torus of c. Semisimple parts are computed by Newton iteration on the squarefree part of the minimal polynomial (Chevalley–Dunford). This is deterministic and needs no factoring. Then c = t ⊕ (c ∩ u), so g = s ⊕ t ⊕ u. Let S and T_t be the connected subgroups with these Lie algebras; then L := S·T_t is a reductive subgroup of dimension dim g − dim u, hence a Levi subgroup (Mostow). Its centre has Lie algebra z = t.
6. **E = K[z].** The associative algebra generated by z is commutative and generated by commuting semisimple elements, hence étale. Its primitive idempotents and field factors E_j are found by factoring minimal polynomials over K.
7. **Maximal K-torus H ⊇ Z_L.** A Cartan subalgebra of the reductive algebra l = s ⊕ z, found by the same algorithm. It is a torus containing z.
8. **Simple ideals of s and centroids K_i**, and **the envelope A** of l in End V × End W × End Z. A is semisimple because L is reductive and 𝒱 is completely reducible. Compute its centre (linear algebra) and the field factors Z_k of the centre (polynomial factoring). This gives A = ∏ A_k with A_k central simple over Z_k. We do **not** split any A_k.
9. **Real types.** For a real place w of Z_k, A_k ⊗_{Z_k} R is M_d(R) or M_{d/2}(ℍ). They are distinguished by the signature of the reduced trace form x ↦ trd(x²): it is d for M_d(R) and −d for M_{d/2}(ℍ). The signature is computed by real root isolation of the characteristic polynomial of the Gram matrix under the embedding w.
10. **Λ^0** as in Theorem 1 of Proof.md.

## 2. The canonical splitting field (L2)

**Lemma 2.1.** split(D) = split(Z_L) = M_Z, the Galois closure of the field factors of E = K[z].

*Proof.* Z_L → D is an isogeny (its kernel Z_L ∩ L' is finite), and isogenous tori have the same splitting field. If Z_L splits over a field M, then z ⊗ M is simultaneously diagonalisable over M, so E ⊗ M is split, and hence M ⊇ M_Z. Conversely Z_L ⊆ R_{E/K} G_m, whose character module is the permutation module ⊕_j Z[Hom(E_j, K̄)], and Gal(K̄/M_Z) acts trivially on it. ∎

*Computation.* The character lattice is X^*(Z_L) = (⊕_j Z[Hom(E_j, K̄)])/X_0, where X_0 = {χ : dχ|_z = 0} is a saturated Γ-submodule. Given M_Z, the eigenvalue functionals of z are explicit in M_Z, and X_0 is the integer kernel of a matrix over M_Z, computed by expanding in a Q-basis of M_Z and taking a Hermite normal form. Landau's algorithm computes M_Z by iterated factoring in time poly(N, [M_Z : K]). Stopping once the degree exceeds B decides e_Z ≤ B in time poly(N, B).

*Bounds.* Γ acts on X^*(Z_L) ≅ Z^r faithfully through Gal(M_Z/K). This gives e_Z ≤ max\|finite subgroup of GL_r(Z)\|, which is 2^r r! for r ≥ 11 (Feit; Friedland 1997). Also Gal(M_Z/K) embeds in ∏_j S_{dim E_j}.

*Attained.* Let T be the multiplication tensor of a degree-m field F/K with Galois group S_m. Its self-transporters include (a, b, ab) for a, b ∈ F^×. The Levi subgroup is the torus R_{F/K}G_m², so E ≅ F × F and e_Z = m!. Hence the splitting degree hinge contains the open non-Galois case of the norm-chain package.

## 3. Torus data from any maximal K-torus (L3)

**Theorem 3.1.** Let H ⊆ L be a maximal K-torus with splitting field M_H, e_H = [M_H : K]. In time poly(N, e_H) one can compute: the Γ-root datum (X^*(H), Φ, X_*(H), Φ^∨); the Γ-module π_1(L) = X_*(H)/ZΦ^∨; a z-extension L̃ → L with derived group L^{sc}; X^*(D̃) as a Γ-lattice, split over a subfield of M_H; and δ̃.

*Proof.* (1) Compute M_H (Landau) and diagonalise h ⊗ M_H on 𝒱 and on l. The weights of 𝒱 span X^*(H), because 𝒱 is faithful. The roots are the nonzero weights on l. Integer relations among weights come from linear algebra over M_H, expanded in a Q-basis, followed by a Hermite normal form. For each root α, root vectors e_{±α} give h_α = [e_α, e_{−α}], normalised by α(h_α) = 2; this is the coroot. σ ∈ Gal(M_H/K) acts on functionals by σ(λ)(x) = σ(λ(x)) for x ∈ h. All of this is polynomial in N·e_H.

(2) *z-extension.* Let ψ : L^{sc} × Z_L → L, (s, z) ↦ s̄z. It is a central isogeny with kernel μ̂, a finite group of multiplicative type. On cocharacters it is the injective map ZΦ^∨ ⊕ X_*(Z_L) → X_*(H) with finite cokernel. So X^*(μ̂) and its Γ-action follow from a Smith normal form. Choose a quasi-trivial torus P with X^*(P) = Z[Gal(M_H/K)]^g surjecting Γ-equivariantly onto X^*(μ̂); this gives an embedding j : μ̂ ↪ P. Put L̃ = (L^{sc} × Z_L × P)/μ̂, with m ↦ (m, j(m)). Then L̃ → L, (s, z, p) ↦ s̄z, is surjective, and its kernel {(m, p)}/μ̂ ≅ P is quasi-trivial. L^{sc} injects into L̃ because j is injective, so L̃' = L^{sc} is simply connected. The coradical is D̃ = (Z_L × P)/μ̂', where μ̂' is the image of μ̂ under m = (s, z) ↦ (z, j(m)). Hence X^*(D̃) = {(χ, π) ∈ X^*(Z_L) ⊕ X^*(P) : χ|_{μ̂} · (π ∘ j) = 1} and δ̃(z, p) = δ(z). Everything splits over M_H. ∎

*Consequence.* Theorem 3′ applies with M = M_H whenever e_H ≤ poly(N), provided the real sign subgroups are supplied (§5).

*e_H versus canonical size.* H ⊇ Z_L gives M_H ⊇ M_Z, so e_H ≥ e_Z. The converse fails badly. Suppose L = GL_n acts on 𝒱 = K^n ⊗ K^m in hidden coordinates, i.e. L' = SL_n is visible only through an algebra isomorphic to M_n(K) given by structure constants. Then the canonical data are trivial: D = G_m via det, μ̂ is computable, and there are no sign conditions. But a generic Cartan subalgebra has Galois group S_n, so e_H = n!. A split Cartan subalgebra exists, and finding one is equivalent to finding an explicit isomorphism with M_n(K). For n = 2 that is at least as hard as factoring integers (Rónyai: randomised reduction from integer factoring to zero divisors in quaternion algebras over Q). With an integer-factoring oracle, explicit isomorphisms are computable for bounded parameters (Ivanyos–Rónyai–Schicho 2012; Kutas 2019 over quadratic fields). §4 shows this detour is unnecessary in such cases.

## 4. A torus-free class (L4)

**Theorem 4.1.** Suppose there are explicit semisimple K-algebras A_i, with simple components A_{ik} central over fields Z_{ik}, and a homomorphism ρ : B = ∏_i GL_1(A_i) → L with these properties: ρ is surjective; ker ρ is a quasi-trivial torus (a product of R_{F/K}G_m); and each coordinate of δ ∘ ρ is a monomial ∏_{i,k} N_{Z_{ik}/K}(Nrd_{ik}(b_{ik}))^{m_{ik}} with integer m_{ik}. Then

  δ(G^0(K)) = { ( ∏ N_{Z_{ik}/K}(y_{ik})^{m^{(1)}_{ik}}, …, … ) : y_{ik} ∈ Z_{ik}^×, y_{ik} >_w 0 at every real place w of Z_{ik} where A_{ik} ⊗ R ≅ M(ℍ) }.

If the Galois closure M_c of the Z_{ik} has degree ≤ poly(N), membership is one TI query over K (Theorem 2 of Proof.md, sign constraints included). The real places in question come from signatures (§1, item 9).

*Proof.* δ(G^0(K)) = δ(L(K)) (unipotent transparency). H^1(K, ker ρ) = 0 by Shapiro and Hilbert 90, so L(K) = ρ(B(K)). By the Hasse–Schilling–Maass norm theorem, Nrd(A_{ik}^×) is exactly the set of y ∈ Z_{ik}^× that are positive at the real places where A_{ik} ramifies. Substituting gives the displayed set. It is a Galois-monomial system with sign constraints over M_c, hence one query. ∎

*Members of the class.*

- **Envelope class:** L = A^× for the envelope A of l. This holds iff dim l = dim A (L ⊆ A^× since l ⊆ A, both connected), so it is decidable in polynomial time. Here ker ρ = 1, m_{ik} is the multiplicity of the simple A_{ik}-module in V, W and Z respectively, and these are computable from dimensions.
- **Matrix multiplication over central simple algebras.** Take the tensor M_{a×b}(Δ) × M_{b×c}(Δ) → M_{a×c}(Δ), with Δ central simple over F. Its connected automorphism group is the image of GL_a(Δ) × GL_b(Δ) × GL_c(Δ), by the K̄-form of the de Groote–Burichenko description. The kernel is the diagonal R_{F/K}G_m, which is quasi-trivial.

In both cases Δ, or A_{ik}, may be a non-split division algebra whose splitting is Rónyai-hard. The theorem never splits it. The canonical data here are the centres Z_{ik} and real types only.

*Remark (the norm-chain package's second open question).* For semisimple algebras with non-split centre, the connected part of the charge consists of products of N_{Z/K} ∘ Nrd. By Hasse–Schilling–Maass these are sign-constrained norms, so the circuit gadget decides them in one query when Z has a Galois closure of polynomial degree. No Pfaffian or block-volume construction is needed for the connected part. Components and search are not covered by this remark.

## 5. Real sign subgroups (L5)

Recall H_v = image(L̃(K_v) → D̃(K_v)), which contains D̃(K_v)^0 (Theorem 3 of Proof.md). Since L̃' = L^{sc} is simply connected, L^{sc}(R) is connected and H_v = ker(D̃(R) → H^1(R, L^{sc})).

- If K is totally imaginary there are no real places. If G^0 is solvable, then L^{sc} = 1 and H_v = D̃(R). In the torus-free class, H_v is given explicitly by Theorem 4.1.
- In general H_v/D̃(R)^0 is a subgroup of π_0(D̃(R)) ≅ {±1}^α with α ≤ dim D̃. It equals the image of π_0 of a maximal R-split torus of L̃_R (Borel–Tits, Groupes réductifs, Thm 14.4: L̃(R) = L̃(R)^0 · S(R)). Equivalently it is described by Borovoi's H^1(R, G) = H^1(R, T_f)/W_f for a fundamental torus T_f. Both descriptions give a finite algorithm from the root datum over M_H together with complex conjugation at v. Finding a maximally split real Cartan subalgebra needs Cayley transforms that depend on compactness of imaginary roots. We have not shown that this runs in polynomial time. **This is the one data item whose polynomial-time status remains open** (for non-solvable G^0 over fields with real places, outside the torus-free class).

## 6. Integer factoring (L6)

- L1–L4 use only linear algebra over K and over M_H, polynomial factorization over number fields, and real root isolation. None of these uses integer factoring or the factorization of discriminants.
- The reason finite places of the semisimple part never matter: by Kneser's theorem, H^1(K_v, L^{sc}) = 0 for finite v, and the Hasse principle of Kneser, Harder and Chernousov reduces global H^1(K, L^{sc}) to real places. Local invariants of the A_k at finite primes, which are what Rónyai's problems compute, never enter the charge of the connected group.
- Rónyai's barrier enters only (i) to shrink e_H by finding split or small maximal tori (§3; unnecessary in the class of §4); and (ii) in search-type inputs for algebra-type tensors: an ordinary transporter between two multiplication or matrix-multiplication tensors over central simple algebras is an explicit algebra isomorphism. That is the explicit-isomorphism problem (Rónyai; Ivanyos–Rónyai–Schicho). The same applies to representatives of components realised by semilinear algebra automorphisms.

## 7. Rational components (L7)

Write π_0 = π_0(G), a finite étale K-group, and Π_K = image(G(K) → π_0(K)). From 1 → G^0 → G → π_0 → 1 we get Π_K = ker(π_0(K) → H^1(K, G^0)), and H^1(K, G^0) = H^1(K, L) because U is split unipotent.

**Proposition 7.1 (rigidifier ⇒ one query per component).** Let X be a K-rational vector in a representation of GL^3 that can be attached to T as a mark in a fixed-signature tensor system. Suppose Stab_G(X) = G^0. For γ ∈ π_0(K) and any g ∈ G(K̄) in the component γ, the vector γX := gX is well defined and K-rational, and (T, X) ≅ (T, γX) iff γ ∈ Π_K. So given the translates γX, each component costs one TI query (via the fixed-signature compiler).

*Proof.* G^0 is normal, so G^0 gX = g G^0 X = gX; hence γX does not depend on g. For σ ∈ Γ, σ(g) ∈ G^0 g because γ is Galois-fixed, so σ(gX) = σ(g)X = gX. An isomorphism (T, X) → (T, γX) is an h ∈ G(K) with hX = gX, i.e. h ∈ g·Stab_G(X) = gG^0. Such an h exists iff the component γ has a K-point. ∎

The translates γX are available when X is part of finite covariant data computed from T: rank-locus points, isotypic components of 𝒱 under G^0, simple ideals of Der T. This recovers the earlier remark that marks suffice when π_0 acts faithfully on covariant data.

**Proposition 7.2 (representatives contain search).** Let T and T' be tensors that are isomorphic over K̄. Consider the fixed-signature system 𝒮 consisting of T on (V_1, W_1, Z_1), T' on (V_2, W_2, Z_2), and an *unmarked* algebra C = K × K acting on each V_1 ⊕ V_2, W_1 ⊕ W_2 and Z_1 ⊕ Z_2 by its two idempotents. Then Aut 𝒮 = (Aut T × Aut T') ⊔ (Isom(T, T') × Isom(T', T)). The swap coset is a Galois-stable union of components. It has a K-point iff T ≅_K T', and a representative contains an explicit transporter T → T'. So any procedure that outputs component representatives (Corollary 3b) solves TI search on pairs, and any procedure that decides which components are rational solves TI decision.

*Proof.* φ_C is an algebra automorphism of K × K, so it is the identity or the swap. Intertwining the C-actions shows that φ preserves the idempotent decomposition when φ_C = id and exchanges the blocks when φ_C is the swap. In the first case the remaining structure gives Aut T × Aut T'; in the second it gives pairs of isomorphisms. ∎

(This holds at the level of tensor systems. Transferring it to the compiled 3-tensor uses the constructive direction of the fixed-signature compiler, which recovers a system isomorphism from a tensor isomorphism.)

**Proposition 7.3 (only Q_Π matters).** Put Q_Π := δ(G(K))/δ(G^0(K)). It is a quotient of Π_K, hence finite. It is abelian, being a subquotient of (K^×)^3, and generated by the images of any generating set of Π_K, so by ≤ log_2 \|Π_K\| elements. DCM is c ∈ ⋃_{q ∈ Q_Π} q·δ(G^0(K)), which costs \|Q_Π\| ≤ \|Π_K\| connected-part queries. \|Π_K\| is not polynomially bounded: if T is indecomposable, π_0(Aut T^{⊕k}) contains S_k. In that example Q_Π is tiny, since a block permutation has determinant ±1 in each mode. We do not know whether \|Q_Π\| is polynomially bounded in general.

*Why components cannot simply be added to the circuit.* A circuit computes images of K-points of tori, and of similitude groups, under characters. A union N ∪ aN with a² ∈ N, coming from a two-element component group whose non-identity component has determinant class a, is not of that form in general. We do not see how to write ⟨2⟩·Q^{×2} as a torus image or as a multiplier group of a quadratic form. This is an observation, not a theorem.

**Proposition 7.4 (over Q the generic core is search).** Let T be n × n × n and strongly rigid, i.e. G = {(aI, bI, cI) : abc = 1}, which holds for random tensors with n ≥ 8 by the rigidity count in TensorStructureQueriesSeeOnlyDeterminants. Let g_0 : T → T' be any transporter, with determinant triple (d_1, d_2, d_3). Then T ≅_{SL} T' iff d_1, d_2 ∈ K^{×n} and d_1 d_2 d_3 = 1. This is decidable in deterministic polynomial time over a number field.

*Proof.* Every transporter is g_0·(a, b, (ab)^{−1}), with determinants (d_1 a^n, d_2 b^n, d_3 (ab)^{−n}). All three equal 1 iff a^n = d_1^{−1}, b^n = d_2^{−1} and d_3 = (ab)^n = (d_1 d_2)^{−1}. Testing n-th powers in K is polynomial: factor X^n − d over K. ∎

Over F_q the same core carries a Kummer part invisible to every polynomial semi-invariant (RigidTensorSpecialLinearCharge). Over Q there is no such charge. On this core, OQ 1.9 over Q is equivalent to obtaining one ordinary transporter from a TI decision oracle. Search-to-decision methods based on enumeration do not apply over infinite fields.

## 8. The resulting class over Q (L8)

**Theorem 8.1.** Let K be a number field. There is a deterministic Turing reduction from TI_SL to TI over K, with \|Q_Π\| queries and no integer factoring, valid for every input (T, T') such that:

- **[S]** an ordinary transporter T → T' is computable in polynomial time, or is supplied by a TI search oracle;
- **[C]** representatives of Q_Π are available: G is connected, or Proposition 7.1 applies (rigidifier with computable translates) together with [S] for the representatives;
- **[D]** one of: a computed maximal K-torus H has e_H ≤ poly(N) (decidable by L2/L3); G^0 is solvable and e_Z ≤ poly(N); or L is in the torus-free class of §4 with centre closures of polynomial degree;
- **[R]** K is totally imaginary, or G^0 is solvable, or L is in the torus-free class.

*Proof.* Compute g_0 by [S] and c = δ*·δ(g_0)^{−1}. Compute the data by L1 and then L2, L3 or L4 under [D], with the real data by [R] and §5. For each representative from [C], ask the one query of Theorem 3′ or Theorem 4.1. Correctness is Corollary 3b of Proof.md together with Proposition 7.3. ∎

**Remaining hinges over Q (exact).**

1. *Search:* an ordinary transporter from TI decision over an infinite field. Over Q this is the entire generic core (Proposition 7.4).
2. *Rational components without a rigidifier:* deciding and representing Π_K. Representatives contain search (Proposition 7.2).
3. *Splitting degree:* e_Z super-polynomial. This contains TI_SL for multiplication tensors of fields with S_m closure, the norm-chain package's open case. The Lie-theoretic data are still polynomial here; only the Galois lattice is not.
4. *Real forms:* polynomial-time computation of H_v for non-solvable G^0 at real places outside the torus-free class.

Integer factoring is not a hinge for the connected charge. It enters only through hinges 1 and 2 for algebra-type tensors.

## 9. Self-check

- *z = Lie of the central torus of a Levi subgroup* (§1, item 5). This relies on: [s, rad g] ⊆ u, which holds because [g, rad g] consists of nilpotent elements for algebraic g; c being algebraic; and t = (h_c)_s being the maximal torus of c. Each is standard for algebraic Lie algebras in characteristic 0.
- *Theorem 3.1, z-extension.* The proof checks injectivity of L^{sc} → L̃ and that the kernel is quasi-trivial. These are the two properties Theorem 3 of Proof.md uses.
- *Theorem 4.1.* L(K) = ρ(B(K)) needs ker ρ to be quasi-trivial, not merely a torus. For the matrix-multiplication example the kernel is R_{F/K}G_m, so this holds.
- *Proposition 7.4* depends only on Aut T being the scalar torus. The exact form of the rigidity theorem for n ≥ 8 is quoted from the barrier package.
- **Weakest step:** §5. Real sign subgroups for non-solvable G^0 with real places are reduced to a finite computation, but no polynomial bound is proved. Second weakest: L1 cites the polynomial-time claims of de Graaf–Ivanyos–Rónyai (Cartan subalgebras) and de Graaf (Levi subalgebras) from their abstracts and books, not re-derived. Third: Proposition 7.2 is stated for tensor systems and transferred to compiled tensors through the constructive direction of the compiler.

## References

- W. A. de Graaf, *Lie Algebras: Theory and Algorithms*, North-Holland 2000 (radical, Levi subalgebras, decompositions).
- W. A. de Graaf, G. Ivanyos, L. Rónyai, Computing Cartan subalgebras of Lie algebras, AAECC 7 (1996) 339–349.
- A. K. Lenstra, Factoring polynomials over algebraic number fields, 1983; S. Landau, Factoring polynomials over algebraic number fields, SIAM J. Comput. 1985 (splitting fields in time polynomial in their degree).
- L. Rónyai, Zero divisors in quaternion algebras, J. Algorithms 1988; Computing the structure of finite algebras, J. Symbolic Comput. 1990.
- G. Ivanyos, L. Rónyai, J. Schicho, Splitting full matrix algebras over algebraic number fields, J. Algebra 2012; P. Kutas, Splitting quaternion algebras over quadratic number fields, J. Symbolic Comput. 2019.
- A. Borel, J. Tits, Groupes réductifs, Publ. IHÉS 27 (1965), Thm 14.4; M. Borovoi, Galois cohomology of real reductive groups (H^1(R, G) via a fundamental torus).
- H. Hasse, O. Schilling, H. Maass (reduced norm theorem); M. Kneser, G. Harder, V. I. Chernousov (Hasse principle), as in Platonov–Rapinchuk, *Algebraic Groups and Number Theory*.
- S. Friedland, The maximal orders of finite subgroups in GL_n(Q), Proc. AMS 1997; W. Feit.
- H. F. de Groote; V. P. Burichenko (automorphism groups of matrix multiplication tensors).
